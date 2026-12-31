.class public Lcom/android/bips/p2p/P2pPrinterConnection;
.super Ljava/lang/Object;
.source "P2pPrinterConnection.java"

# interfaces
.implements Lcom/android/bips/discovery/Discovery$Listener;
.implements Lcom/android/bips/p2p/P2pConnectionListener;
.implements Lcom/android/bips/p2p/P2pPeerListener;


# instance fields
.field private mInterface:Ljava/net/NetworkInterface;

.field private mListener:Lcom/android/bips/discovery/ConnectionListener;

.field private final mMdnsDiscovery:Lcom/android/bips/discovery/Discovery;

.field private mMdnsDiscoveryTimeout:Lcom/android/bips/DelayedAction;

.field private mPeer:Landroid/net/wifi/p2p/WifiP2pDevice;

.field private mPrinter:Lcom/android/bips/discovery/DiscoveredPrinter;

.field private final mService:Lcom/android/bips/BuiltInPrintService;


# direct methods
.method public static synthetic $r8$lambda$bCIAb-pPq0Ar4nvAvGF5mkUVgKE(Lcom/android/bips/p2p/P2pPrinterConnection;Lcom/android/bips/discovery/DiscoveredPrinter;Lcom/android/bips/jni/LocalPrinterCapabilities;)V
    .locals 0

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/bips/p2p/P2pPrinterConnection;->lambda$onPrinterFound$1(Lcom/android/bips/discovery/DiscoveredPrinter;Lcom/android/bips/jni/LocalPrinterCapabilities;)V

    return-void
.end method

.method public static synthetic $r8$lambda$g3XwKJO6N1qrhnowjbgbqrlxIME(Lcom/android/bips/p2p/P2pPrinterConnection;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Lcom/android/bips/p2p/P2pPrinterConnection;->lambda$onConnectionOpen$0()V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 0

    .line 0
    return-void
.end method

.method public constructor <init>(Lcom/android/bips/BuiltInPrintService;Landroid/net/wifi/p2p/WifiP2pDevice;Lcom/android/bips/discovery/ConnectionListener;)V
    .locals 0

    .line 64
    invoke-direct {p0, p1, p3}, Lcom/android/bips/p2p/P2pPrinterConnection;-><init>(Lcom/android/bips/BuiltInPrintService;Lcom/android/bips/discovery/ConnectionListener;)V

    .line 66
    invoke-direct {p0, p2}, Lcom/android/bips/p2p/P2pPrinterConnection;->connectToPeer(Landroid/net/wifi/p2p/WifiP2pDevice;)V

    return-void
.end method

.method private constructor <init>(Lcom/android/bips/BuiltInPrintService;Lcom/android/bips/discovery/ConnectionListener;)V
    .locals 0

    .line 55
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 56
    iput-object p1, p0, Lcom/android/bips/p2p/P2pPrinterConnection;->mService:Lcom/android/bips/BuiltInPrintService;

    .line 57
    iput-object p2, p0, Lcom/android/bips/p2p/P2pPrinterConnection;->mListener:Lcom/android/bips/discovery/ConnectionListener;

    .line 58
    invoke-virtual {p1}, Lcom/android/bips/BuiltInPrintService;->getMdnsDiscovery()Lcom/android/bips/discovery/Discovery;

    move-result-object p1

    iput-object p1, p0, Lcom/android/bips/p2p/P2pPrinterConnection;->mMdnsDiscovery:Lcom/android/bips/discovery/Discovery;

    return-void
.end method

.method public constructor <init>(Lcom/android/bips/BuiltInPrintService;Lcom/android/bips/discovery/DiscoveredPrinter;Lcom/android/bips/discovery/ConnectionListener;)V
    .locals 0

    .line 72
    invoke-direct {p0, p1, p3}, Lcom/android/bips/p2p/P2pPrinterConnection;-><init>(Lcom/android/bips/BuiltInPrintService;Lcom/android/bips/discovery/ConnectionListener;)V

    .line 74
    invoke-static {p1, p2}, Lcom/android/bips/p2p/P2pUtils;->isOnConnectedInterface(Lcom/android/bips/BuiltInPrintService;Lcom/android/bips/discovery/DiscoveredPrinter;)Z

    move-result p3

    if-eqz p3, :cond_0

    .line 75
    invoke-virtual {p1}, Lcom/android/bips/BuiltInPrintService;->getP2pMonitor()Lcom/android/bips/p2p/P2pMonitor;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/bips/p2p/P2pMonitor;->getConnection()Lcom/android/bips/p2p/P2pConnectionProcedure;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/bips/p2p/P2pConnectionProcedure;->getPeer()Landroid/net/wifi/p2p/WifiP2pDevice;

    move-result-object p1

    .line 76
    invoke-direct {p0, p1}, Lcom/android/bips/p2p/P2pPrinterConnection;->connectToPeer(Landroid/net/wifi/p2p/WifiP2pDevice;)V

    return-void

    .line 80
    :cond_0
    iput-object p2, p0, Lcom/android/bips/p2p/P2pPrinterConnection;->mPrinter:Lcom/android/bips/discovery/DiscoveredPrinter;

    .line 81
    invoke-virtual {p1}, Lcom/android/bips/BuiltInPrintService;->getP2pMonitor()Lcom/android/bips/p2p/P2pMonitor;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/android/bips/p2p/P2pMonitor;->discover(Lcom/android/bips/p2p/P2pPeerListener;)V

    return-void
.end method

.method private connectToPeer(Landroid/net/wifi/p2p/WifiP2pDevice;)V
    .locals 1

    .line 85
    iput-object p1, p0, Lcom/android/bips/p2p/P2pPrinterConnection;->mPeer:Landroid/net/wifi/p2p/WifiP2pDevice;

    .line 86
    iget-object p1, p0, Lcom/android/bips/p2p/P2pPrinterConnection;->mService:Lcom/android/bips/BuiltInPrintService;

    invoke-virtual {p1}, Lcom/android/bips/BuiltInPrintService;->getP2pMonitor()Lcom/android/bips/p2p/P2pMonitor;

    move-result-object p1

    iget-object v0, p0, Lcom/android/bips/p2p/P2pPrinterConnection;->mPeer:Landroid/net/wifi/p2p/WifiP2pDevice;

    invoke-virtual {p1, v0, p0}, Lcom/android/bips/p2p/P2pMonitor;->connect(Landroid/net/wifi/p2p/WifiP2pDevice;Lcom/android/bips/p2p/P2pConnectionListener;)V

    return-void
.end method

.method private synthetic lambda$onConnectionOpen$0()V
    .locals 2

    .line 131
    iget-object v0, p0, Lcom/android/bips/p2p/P2pPrinterConnection;->mMdnsDiscovery:Lcom/android/bips/discovery/Discovery;

    invoke-virtual {v0, p0}, Lcom/android/bips/discovery/Discovery;->stop(Lcom/android/bips/discovery/Discovery$Listener;)V

    .line 132
    iget-object v0, p0, Lcom/android/bips/p2p/P2pPrinterConnection;->mListener:Lcom/android/bips/discovery/ConnectionListener;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 133
    invoke-interface {v0, v1}, Lcom/android/bips/discovery/ConnectionListener;->onConnectionComplete(Lcom/android/bips/discovery/DiscoveredPrinter;)V

    .line 135
    :cond_0
    invoke-virtual {p0}, Lcom/android/bips/p2p/P2pPrinterConnection;->close()V

    return-void
.end method

.method private synthetic lambda$onPrinterFound$1(Lcom/android/bips/discovery/DiscoveredPrinter;Lcom/android/bips/jni/LocalPrinterCapabilities;)V
    .locals 0

    .line 177
    invoke-direct {p0, p1, p2}, Lcom/android/bips/p2p/P2pPrinterConnection;->onCapabilities(Lcom/android/bips/discovery/DiscoveredPrinter;Lcom/android/bips/jni/LocalPrinterCapabilities;)V

    return-void
.end method

.method private onCapabilities(Lcom/android/bips/discovery/DiscoveredPrinter;Lcom/android/bips/jni/LocalPrinterCapabilities;)V
    .locals 3

    .line 182
    iget-object v0, p0, Lcom/android/bips/p2p/P2pPrinterConnection;->mListener:Lcom/android/bips/discovery/ConnectionListener;

    if-nez v0, :cond_0

    return-void

    :cond_0
    if-nez p2, :cond_1

    const/4 p1, 0x0

    .line 188
    invoke-interface {v0, p1}, Lcom/android/bips/discovery/ConnectionListener;->onConnectionComplete(Lcom/android/bips/discovery/DiscoveredPrinter;)V

    .line 189
    invoke-virtual {p0}, Lcom/android/bips/p2p/P2pPrinterConnection;->close()V

    goto :goto_0

    .line 192
    :cond_1
    new-instance p2, Lcom/android/bips/discovery/DiscoveredPrinter;

    iget-object v0, p1, Lcom/android/bips/discovery/DiscoveredPrinter;->uuid:Landroid/net/Uri;

    iget-object v1, p1, Lcom/android/bips/discovery/DiscoveredPrinter;->name:Ljava/lang/String;

    iget-object v2, p0, Lcom/android/bips/p2p/P2pPrinterConnection;->mPeer:Landroid/net/wifi/p2p/WifiP2pDevice;

    .line 193
    invoke-static {v2}, Lcom/android/bips/discovery/P2pDiscovery;->toPath(Landroid/net/wifi/p2p/WifiP2pDevice;)Landroid/net/Uri;

    move-result-object v2

    iget-object p1, p1, Lcom/android/bips/discovery/DiscoveredPrinter;->location:Ljava/lang/String;

    invoke-direct {p2, v0, v1, v2, p1}, Lcom/android/bips/discovery/DiscoveredPrinter;-><init>(Landroid/net/Uri;Ljava/lang/String;Landroid/net/Uri;Ljava/lang/String;)V

    .line 194
    iget-object p0, p0, Lcom/android/bips/p2p/P2pPrinterConnection;->mListener:Lcom/android/bips/discovery/ConnectionListener;

    invoke-interface {p0, p2}, Lcom/android/bips/discovery/ConnectionListener;->onConnectionComplete(Lcom/android/bips/discovery/DiscoveredPrinter;)V

    :goto_0
    return-void
.end method


# virtual methods
.method public close()V
    .locals 1

    .line 205
    iget-object v0, p0, Lcom/android/bips/p2p/P2pPrinterConnection;->mMdnsDiscovery:Lcom/android/bips/discovery/Discovery;

    invoke-virtual {v0, p0}, Lcom/android/bips/discovery/Discovery;->stop(Lcom/android/bips/discovery/Discovery$Listener;)V

    .line 206
    iget-object v0, p0, Lcom/android/bips/p2p/P2pPrinterConnection;->mMdnsDiscoveryTimeout:Lcom/android/bips/DelayedAction;

    if-eqz v0, :cond_0

    .line 207
    invoke-interface {v0}, Lcom/android/bips/DelayedAction;->cancel()V

    .line 209
    :cond_0
    iget-object v0, p0, Lcom/android/bips/p2p/P2pPrinterConnection;->mService:Lcom/android/bips/BuiltInPrintService;

    invoke-virtual {v0}, Lcom/android/bips/BuiltInPrintService;->getP2pMonitor()Lcom/android/bips/p2p/P2pMonitor;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/android/bips/p2p/P2pMonitor;->stopDiscover(Lcom/android/bips/p2p/P2pPeerListener;)V

    .line 210
    iget-object v0, p0, Lcom/android/bips/p2p/P2pPrinterConnection;->mService:Lcom/android/bips/BuiltInPrintService;

    invoke-virtual {v0}, Lcom/android/bips/BuiltInPrintService;->getP2pMonitor()Lcom/android/bips/p2p/P2pMonitor;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/android/bips/p2p/P2pMonitor;->stopConnect(Lcom/android/bips/p2p/P2pConnectionListener;)V

    const/4 v0, 0x0

    .line 213
    iput-object v0, p0, Lcom/android/bips/p2p/P2pPrinterConnection;->mListener:Lcom/android/bips/discovery/ConnectionListener;

    return-void
.end method

.method public onConnectionClosed()V
    .locals 2

    .line 144
    iget-object v0, p0, Lcom/android/bips/p2p/P2pPrinterConnection;->mListener:Lcom/android/bips/discovery/ConnectionListener;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 145
    invoke-interface {v0, v1}, Lcom/android/bips/discovery/ConnectionListener;->onConnectionComplete(Lcom/android/bips/discovery/DiscoveredPrinter;)V

    .line 147
    :cond_0
    invoke-virtual {p0}, Lcom/android/bips/p2p/P2pPrinterConnection;->close()V

    return-void
.end method

.method public onConnectionDelayed(Z)V
    .locals 0

    .line 152
    iget-object p0, p0, Lcom/android/bips/p2p/P2pPrinterConnection;->mListener:Lcom/android/bips/discovery/ConnectionListener;

    if-nez p0, :cond_0

    return-void

    .line 155
    :cond_0
    invoke-interface {p0, p1}, Lcom/android/bips/discovery/ConnectionListener;->onConnectionDelayed(Z)V

    return-void
.end method

.method public onConnectionOpen(Ljava/lang/String;Landroid/net/wifi/p2p/WifiP2pInfo;)V
    .locals 1

    .line 111
    iget-object p2, p0, Lcom/android/bips/p2p/P2pPrinterConnection;->mListener:Lcom/android/bips/discovery/ConnectionListener;

    if-nez p2, :cond_0

    return-void

    .line 116
    :cond_0
    :try_start_0
    invoke-static {p1}, Ljava/net/NetworkInterface;->getByName(Ljava/lang/String;)Ljava/net/NetworkInterface;

    move-result-object p1

    iput-object p1, p0, Lcom/android/bips/p2p/P2pPrinterConnection;->mInterface:Ljava/net/NetworkInterface;
    :try_end_0
    .catch Ljava/net/SocketException; {:try_start_0 .. :try_end_0} :catch_0

    .line 120
    :catch_0
    iget-object p1, p0, Lcom/android/bips/p2p/P2pPrinterConnection;->mInterface:Ljava/net/NetworkInterface;

    if-nez p1, :cond_1

    .line 122
    iget-object p1, p0, Lcom/android/bips/p2p/P2pPrinterConnection;->mListener:Lcom/android/bips/discovery/ConnectionListener;

    const/4 p2, 0x0

    invoke-interface {p1, p2}, Lcom/android/bips/discovery/ConnectionListener;->onConnectionComplete(Lcom/android/bips/discovery/DiscoveredPrinter;)V

    .line 123
    invoke-virtual {p0}, Lcom/android/bips/p2p/P2pPrinterConnection;->close()V

    return-void

    .line 130
    :cond_1
    iget-object p1, p0, Lcom/android/bips/p2p/P2pPrinterConnection;->mService:Lcom/android/bips/BuiltInPrintService;

    new-instance p2, Lcom/android/bips/p2p/P2pPrinterConnection$$ExternalSyntheticLambda1;

    invoke-direct {p2, p0}, Lcom/android/bips/p2p/P2pPrinterConnection$$ExternalSyntheticLambda1;-><init>(Lcom/android/bips/p2p/P2pPrinterConnection;)V

    const/16 v0, 0x3a98

    invoke-virtual {p1, v0, p2}, Lcom/android/bips/BuiltInPrintService;->delay(ILjava/lang/Runnable;)Lcom/android/bips/DelayedAction;

    move-result-object p1

    iput-object p1, p0, Lcom/android/bips/p2p/P2pPrinterConnection;->mMdnsDiscoveryTimeout:Lcom/android/bips/DelayedAction;

    .line 138
    iget-object p1, p0, Lcom/android/bips/p2p/P2pPrinterConnection;->mMdnsDiscovery:Lcom/android/bips/discovery/Discovery;

    invoke-virtual {p1, p0}, Lcom/android/bips/discovery/Discovery;->start(Lcom/android/bips/discovery/Discovery$Listener;)V

    return-void
.end method

.method public onPeerFound(Landroid/net/wifi/p2p/WifiP2pDevice;)V
    .locals 3

    .line 91
    iget-object v0, p0, Lcom/android/bips/p2p/P2pPrinterConnection;->mListener:Lcom/android/bips/discovery/ConnectionListener;

    if-nez v0, :cond_0

    return-void

    .line 95
    :cond_0
    iget-object v0, p0, Lcom/android/bips/p2p/P2pPrinterConnection;->mPrinter:Lcom/android/bips/discovery/DiscoveredPrinter;

    iget-object v0, v0, Lcom/android/bips/discovery/DiscoveredPrinter;->path:Landroid/net/Uri;

    invoke-virtual {v0}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v0

    const-string v1, "-"

    const-string v2, ":"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 97
    iget-object v1, p1, Landroid/net/wifi/p2p/WifiP2pDevice;->deviceAddress:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 98
    iget-object v0, p0, Lcom/android/bips/p2p/P2pPrinterConnection;->mService:Lcom/android/bips/BuiltInPrintService;

    invoke-virtual {v0}, Lcom/android/bips/BuiltInPrintService;->getP2pMonitor()Lcom/android/bips/p2p/P2pMonitor;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/android/bips/p2p/P2pMonitor;->stopDiscover(Lcom/android/bips/p2p/P2pPeerListener;)V

    .line 100
    invoke-direct {p0, p1}, Lcom/android/bips/p2p/P2pPrinterConnection;->connectToPeer(Landroid/net/wifi/p2p/WifiP2pDevice;)V

    :cond_1
    return-void
.end method

.method public onPeerLost(Landroid/net/wifi/p2p/WifiP2pDevice;)V
    .locals 0

    .line 0
    return-void
.end method

.method public onPrinterFound(Lcom/android/bips/discovery/DiscoveredPrinter;)V
    .locals 2

    .line 161
    iget-object v0, p0, Lcom/android/bips/p2p/P2pPrinterConnection;->mListener:Lcom/android/bips/discovery/ConnectionListener;

    if-nez v0, :cond_0

    return-void

    .line 167
    :cond_0
    :try_start_0
    iget-object v0, p1, Lcom/android/bips/discovery/DiscoveredPrinter;->path:Landroid/net/Uri;

    invoke-virtual {v0}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/net/Inet4Address;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v0

    check-cast v0, Ljava/net/Inet4Address;
    :try_end_0
    .catch Ljava/net/UnknownHostException; {:try_start_0 .. :try_end_0} :catch_0

    .line 172
    iget-object v1, p0, Lcom/android/bips/p2p/P2pPrinterConnection;->mInterface:Ljava/net/NetworkInterface;

    if-eqz v1, :cond_1

    invoke-static {v1, v0}, Lcom/android/bips/p2p/P2pUtils;->isOnInterface(Ljava/net/NetworkInterface;Ljava/net/Inet4Address;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 174
    iget-object v0, p0, Lcom/android/bips/p2p/P2pPrinterConnection;->mMdnsDiscovery:Lcom/android/bips/discovery/Discovery;

    invoke-virtual {v0, p0}, Lcom/android/bips/discovery/Discovery;->stop(Lcom/android/bips/discovery/Discovery$Listener;)V

    .line 175
    iget-object v0, p0, Lcom/android/bips/p2p/P2pPrinterConnection;->mMdnsDiscoveryTimeout:Lcom/android/bips/DelayedAction;

    invoke-interface {v0}, Lcom/android/bips/DelayedAction;->cancel()V

    .line 176
    iget-object v0, p0, Lcom/android/bips/p2p/P2pPrinterConnection;->mService:Lcom/android/bips/BuiltInPrintService;

    invoke-virtual {v0}, Lcom/android/bips/BuiltInPrintService;->getCapabilitiesCache()Lcom/android/bips/ipp/CapabilitiesCache;

    move-result-object v0

    new-instance v1, Lcom/android/bips/p2p/P2pPrinterConnection$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lcom/android/bips/p2p/P2pPrinterConnection$$ExternalSyntheticLambda0;-><init>(Lcom/android/bips/p2p/P2pPrinterConnection;Lcom/android/bips/discovery/DiscoveredPrinter;)V

    const/4 p0, 0x1

    invoke-virtual {v0, p1, p0, v1}, Lcom/android/bips/ipp/CapabilitiesCache;->request(Lcom/android/bips/discovery/DiscoveredPrinter;ZLcom/android/bips/ipp/CapabilitiesCache$OnLocalPrinterCapabilities;)V

    :catch_0
    :cond_1
    return-void
.end method

.method public onPrinterLost(Lcom/android/bips/discovery/DiscoveredPrinter;)V
    .locals 0

    .line 0
    return-void
.end method
