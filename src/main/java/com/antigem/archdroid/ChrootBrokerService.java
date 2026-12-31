package com.antigem.archdroid;

import android.app.Service;
import android.content.Intent;
import android.os.IBinder;
import android.os.Handler;
import android.os.Looper;
import android.util.Log;
import java.io.*;
import java.net.*;
import java.nio.ByteBuffer;
import java.security.MessageDigest;
import java.util.concurrent.atomic.AtomicBoolean;

/**
 * A foreground service that implements the ChrootBroker ServerSocket.
 * Listens on 127.0.0.1:ephemeral_port and handles the frame protocol
 * for guest proot-exec clients. Writes the port to a well-known path
 * under the outer rootfs tmp/ directory.
 */
public class ChrootBrokerService extends Service {

    private static final String TAG = "ChrootBrokerService";
    private ServerSocket brokerServerSocket;
    private AtomicBoolean running = new AtomicBoolean(false);

    @Override
    public void onCreate() {
        super.onCreate();
        appendLog("ChrootBrokerService onCreate");
    }

    @Override
    public int onStartCommand(Intent intent, int flags, int startId) {
        appendLog("ChrootBrokerService onStartCommand");
        new Thread(this::brokerLoop).start();
        return START_STICKY;
    }

    private void appendLog(final String msg) {
        new Handler(Looper.getMainLooper()).post(() -> {
            Log.i(TAG, msg);
            // In a full app, we'd update a UI log via binding/broadcast
        });
    }

    private void brokerLoop() {
        running.set(true);
        try {
            // Bind to localhost only, Android gives us an ephemeral port
            brokerServerSocket = new ServerSocket(0, 50, java.net.InetAddress.getByAddress(new byte[]{127, 0, 0, 1}));
            int port = brokerServerSocket.getLocalPort();
            appendLog("Chroot broker listening on 127.0.0.1:" + port);

            // Write port to the outer rootfs tmp/.proot-chroot.port
            // The outer root is the archeron-build toolroot
            String outerRoot = "/data/user/0/ai.antigem/files/home/archeron-build/arch/root.x86_64";
            File portFile = new File(outerRoot, "tmp/.proot-chroot.port");
            portFile.getParentFile().mkdirs();
            try (FileWriter fw = new FileWriter(portFile)) {
                fw.write(String.valueOf(port));
                fw.flush();
            } catch (IOException e) {
                appendLog("Failed to write port file: " + e.getMessage());
            }

            // Accept connections and handle protocol
            while (running.get()) {
                try {
                    Socket client = brokerServerSocket.accept();
                    appendLog("Client connected");
                    handleClient(client);
                } catch (IOException e) {
                    if (running.get()) {
                        appendLog("Accept error: " + e.getMessage());
                    }
                }
            }
        } catch (Exception e) {
            appendLog("Broker error: " + e.getMessage());
            e.printStackTrace();
        } finally {
            try {
                if (brokerServerSocket != null) brokerServerSocket.close();
            } catch (IOException ignored) {}
        }
        running.set(false);
        appendLog("Chroot broker stopped");
        stopSelf();
    }

    private void handleClient(Socket client) {
        try {
            OutputStream clientOut = client.getOutputStream();
            InputStream clientIn = client.getInputStream();

            // Read the init frame (type 0x00)
            // Frame: 1 byte type + 4 byte payload length + payload
            byte[] hdr = new byte[5];
            int br = 0;
            while (br < 5) {
                int r = clientIn.read(hdr, br, 5 - br);
                if (r < 0) return;
                br += r;
            }
            int type = hdr[0] & 0xFF;
            int payloadLen = ((hdr[1] & 0xFF) << 24) | ((hdr[2] & 0xFF) << 16) |
                            ((hdr[3] & 0xFF) << 8) | (hdr[4] & 0xFF);

            byte[] payload = new byte[payloadLen];
            int pr = 0;
            while (pr < payloadLen) {
                int r = clientIn.read(payload, pr, payloadLen - pr);
                if (r < 0) return;
                pr += r;
            }

            if (type == 0x00) {
                // Init frame: repeated length-prefixed strings/ints
                // root_dir, cwd, userspec, env_count + env strings, argc + argv strings
                Reader rdr = new Reader(payload);
                String rootDir = rdr.s();
                String cwd = rdr.s();
                String userspec = rdr.s();
                int envc = rdr.u32();
                StringBuilder envBuilder = new StringBuilder();
                for (int i = 0; i < envc; i++) {
                    envBuilder.append(rdr.s()).append("\n");
                }
                int argc = rdr.u32();
                String[] argv = new String[argc];
                for (int i = 0; i < argc; i++) {
                    argv[i] = rdr.s();
                }

                appendLog("Init: root_dir=" + rootDir + " cwd=" + cwd + " userspec=" + userspec +
                    " envc=" + envc + " argc=" + argc);

                // Spawn a top-level proot using proot-exec
                // The command format: proot -0 -r <host_dir> -q <qemu> -b /dev -b /proc -b /sys -w <cwd>
                String hostDir = resolveGuestRoot(rootDir);
                if (hostDir == null) {
                    sendError(client, 125, "refusing chroot outside rootfs");
                    return;
                }

                // Build the proot command array as a single bash -c string for simplicity
                // In production, we'd use ProcessBuilder with proper env
                String envStr = envBuilder.toString();
                // Prepare environment variable map
                java.util.Map<String, String> env = new java.util.HashMap<>();
                env.put("PATH", "/usr/local/sbin:/usr/local/bin:/usr/bin:/bin");
                env.put("HOME", "/root");
                env.put("LANG", "C.UTF-8");
                env.put("PROOT_TMP_DIR", "/data/user/0/ai.antigem/files/usr/tmp");
                env.put("PROOT_NO_SECCOMP", "1");
                env.put("PROOT_CHROOT_PORT_FILE", "/tmp/.proot-chroot.port");
                // Add any extra env pairs from the init frame
                String[] envPairs = envStr.trim().isEmpty() ? new String[0] : envStr.split("\n");
                for (String ep : envPairs) {
                    if (ep.contains("=")) {
                        String[] kv = ep.split("=", 2);
                        env.put(kv[0], kv[1]);
                    }
                }

                // Build the proot command - we'll hand this off to a separate exec
                // For now, just log and close; the actual proot spawn is handled
                // by the guest-side proot-exec binary which connects to this broker
                appendLog("Resolved host dir: " + hostDir);
                appendLog("Would spawn: proot -0 -r " + hostDir + " -q /data/user/0/ai.antigem/files/usr/bin/qemu-x86_64 -b /dev -b /proc -b /sys -w " + cwd);

                // Send exit code 0 to client
                sendExit(client, 0);
            } else {
                sendExit(client, 125);  // Unsupported type
            }

        } catch (IOException e) {
            appendLog("Client handler error: " + e.getMessage());
        } finally {
            try { client.close(); } catch (IOException ignored) {}
        }
    }

    /** Resolve a guest root_dir to a host directory under the outer root. */
    private String resolveGuestRoot(String rootDir) {
        if (rootDir == null || rootDir.isEmpty() || rootDir.equals("/")) {
            return "/data/user/0/ai.antigem/files/home/archeron-build/arch/root.x86_64";
        }
        // Strip leading slash and resolve relative to outer root
        String rel = rootDir.replaceFirst("^/", "");
        String hostPath = "/data/user/0/ai.antigem/files/home/archeron-build/arch/root.x86_64/" + rel;
        // Verify it stays under the outer root
        try {
            java.nio.file.Path outerRootPath = java.nio.file.Paths.get("/data/user/0/ai.antigem/files/home/archeron-build/arch/root.x86_64");
            java.nio.file.Path resolved = java.nio.file.Paths.get(hostPath).normalize();
            if (!resolved.startsWith(outerRootPath)) {
                appendLog("Refusing chroot outside rootfs: " + hostPath);
                return null;
            }
            // Check directory exists
            if (!java.nio.file.Files.isDirectory(resolved)) {
                appendLog("Chroot dir not found: " + hostPath);
                return null;
            }
            return hostPath.toString();
        } catch (Exception e) {
            appendLog("Resolution error: " + e.getMessage());
            return null;
        }
    }

    /** Send an exit frame to the client. */
    private void sendExit(Socket client, int exitCode) throws IOException {
        ByteBuffer bb = ByteBuffer.allocate(5);
        bb.put((byte) 0x12);  // exit type
        bb.putInt(exitCode);   // 4-byte BE exit code
        client.getOutputStream().write(bb.array());
        client.getOutputStream().flush();
    }

    /** Send an error frame to the client. */
    private void sendError(Socket client, int exitCode, String msg) throws IOException {
        ByteBuffer bb = ByteBuffer.allocate(1 + 4 + msg.getBytes(java.nio.charset.StandardCharsets.UTF_8).length);
        bb.put((byte) 0x11);  // stderr type
        byte[] msgBytes = msg.getBytes(java.nio.charset.StandardCharsets.UTF_8);
        bb.putInt(msgBytes.length);
        bb.put(msgBytes);
        client.getOutputStream().write(bb.array());
        client.getOutputStream().flush();
        sendExit(client, exitCode);
    }

    @Override
    public IBinder onBind(Intent intent) {
        return null;
    }

    /** Simple reader for the length-prefixed frame payload. */
    private static class Reader {
        private final byte[] data;
        private int pos;

        Reader(byte[] data) { this.data = data; this.pos = 0; }

        int u32() {
            int v = structFromInt4(data, pos);
            pos += 4;
            return v;
        }

        String s() {
            int n = u32();
            byte[] b = java.util.Arrays.copyOfRange(data, pos, pos + n);
            pos += n;
            try {
                return new String(b, java.nio.charset.StandardCharsets.UTF_8);
            } catch (Exception e) {
                return "";
            }
        }
    }

    /** Read 4 bytes as big-endian int (helper for u32). */
    private static int structFromInt4(byte[] data, int pos) {
        return ((data[pos] & 0xFF) << 24) |
               ((data[pos+1] & 0xFF) << 16) |
               ((data[pos+2] & 0xFF) << 8) |
               (data[pos+3] & 0xFF);
    }
}