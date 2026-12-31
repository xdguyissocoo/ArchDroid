.class public abstract Lcom/android/bips/ipp/GetCapabilitiesTask;
.super Landroid/os/AsyncTask;
.source "GetCapabilitiesTask.java"


# static fields
.field private static final TAG:Ljava/lang/String;

.field private static final sLock:Lcom/android/bips/util/PriorityLock;


# instance fields
.field private final mBackend:Lcom/android/bips/ipp/Backend;

.field private final mPriority:Z

.field private volatile mSocket:Ljava/net/Socket;

.field private final mTimeout:J

.field private final mUri:Landroid/net/Uri;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 36
    const-class v0, Lcom/android/bips/ipp/GetCapabilitiesTask;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/bips/ipp/GetCapabilitiesTask;->TAG:Ljava/lang/String;

    .line 40
    new-instance v0, Lcom/android/bips/util/PriorityLock;

    invoke-direct {v0}, Lcom/android/bips/util/PriorityLock;-><init>()V

    sput-object v0, Lcom/android/bips/ipp/GetCapabilitiesTask;->sLock:Lcom/android/bips/util/PriorityLock;

    return-void
.end method

.method constructor <init>(Lcom/android/bips/ipp/Backend;Landroid/net/Uri;JZ)V
    .locals 0

    .line 48
    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    .line 49
    iput-object p2, p0, Lcom/android/bips/ipp/GetCapabilitiesTask;->mUri:Landroid/net/Uri;

    .line 50
    iput-object p1, p0, Lcom/android/bips/ipp/GetCapabilitiesTask;->mBackend:Lcom/android/bips/ipp/Backend;

    .line 51
    iput-wide p3, p0, Lcom/android/bips/ipp/GetCapabilitiesTask;->mTimeout:J

    .line 52
    iput-boolean p5, p0, Lcom/android/bips/ipp/GetCapabilitiesTask;->mPriority:Z

    return-void
.end method

.method private isDeviceOnline(Landroid/net/Uri;)Z
    .locals 5

    const/4 v0, 0x0

    .line 56
    :try_start_0
    new-instance v1, Ljava/net/Socket;

    invoke-direct {v1}, Ljava/net/Socket;-><init>()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 57
    :try_start_1
    iput-object v1, p0, Lcom/android/bips/ipp/GetCapabilitiesTask;->mSocket:Ljava/net/Socket;

    .line 58
    new-instance v2, Ljava/net/InetSocketAddress;

    invoke-virtual {p1}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1}, Landroid/net/Uri;->getPort()I

    move-result p1

    invoke-direct {v2, v3, p1}, Ljava/net/InetSocketAddress;-><init>(Ljava/lang/String;I)V

    .line 59
    iget-wide v3, p0, Lcom/android/bips/ipp/GetCapabilitiesTask;->mTimeout:J

    long-to-int p1, v3

    invoke-virtual {v1, v2, p1}, Ljava/net/Socket;->connect(Ljava/net/SocketAddress;I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 61
    :try_start_2
    invoke-virtual {v1}, Ljava/net/Socket;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 64
    iput-object v0, p0, Lcom/android/bips/ipp/GetCapabilitiesTask;->mSocket:Ljava/net/Socket;

    const/4 p0, 0x1

    return p0

    :catchall_0
    move-exception p1

    goto :goto_1

    :catchall_1
    move-exception p1

    .line 56
    :try_start_3
    invoke-virtual {v1}, Ljava/net/Socket;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    goto :goto_0

    :catchall_2
    move-exception v1

    :try_start_4
    invoke-virtual {p1, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw p1
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 64
    :goto_1
    iput-object v0, p0, Lcom/android/bips/ipp/GetCapabilitiesTask;->mSocket:Ljava/net/Socket;

    .line 65
    throw p1

    .line 64
    :catch_0
    iput-object v0, p0, Lcom/android/bips/ipp/GetCapabilitiesTask;->mSocket:Ljava/net/Socket;

    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method protected varargs doInBackground([Ljava/lang/Void;)Lcom/android/bips/jni/LocalPrinterCapabilities;
    .locals 10

    .line 83
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 85
    new-instance p1, Lcom/android/bips/jni/LocalPrinterCapabilities;

    invoke-direct {p1}, Lcom/android/bips/jni/LocalPrinterCapabilities;-><init>()V

    const/4 v8, 0x0

    .line 87
    :try_start_0
    iget-object v0, p0, Lcom/android/bips/ipp/GetCapabilitiesTask;->mUri:Landroid/net/Uri;

    invoke-virtual {v0}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/net/InetAddress;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v0

    iput-object v0, p1, Lcom/android/bips/jni/LocalPrinterCapabilities;->inetAddress:Ljava/net/InetAddress;
    :try_end_0
    .catch Ljava/net/UnknownHostException; {:try_start_0 .. :try_end_0} :catch_0

    .line 92
    iget-object v0, p0, Lcom/android/bips/ipp/GetCapabilitiesTask;->mUri:Landroid/net/Uri;

    invoke-direct {p0, v0}, Lcom/android/bips/ipp/GetCapabilitiesTask;->isDeviceOnline(Landroid/net/Uri;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 98
    invoke-virtual {p0}, Landroid/os/AsyncTask;->isCancelled()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 105
    :cond_0
    :try_start_1
    sget-object v9, Lcom/android/bips/ipp/GetCapabilitiesTask;->sLock:Lcom/android/bips/util/PriorityLock;

    iget-boolean v0, p0, Lcom/android/bips/ipp/GetCapabilitiesTask;->mPriority:Z

    invoke-virtual {v9, v0}, Lcom/android/bips/util/PriorityLock;->lock(I)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0

    .line 110
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 112
    :try_start_2
    invoke-virtual {p0}, Landroid/os/AsyncTask;->isCancelled()Z

    move-result v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eqz v0, :cond_1

    .line 118
    invoke-virtual {v9}, Lcom/android/bips/util/PriorityLock;->unlock()V

    return-object v8

    .line 115
    :cond_1
    :try_start_3
    iget-object v0, p0, Lcom/android/bips/ipp/GetCapabilitiesTask;->mBackend:Lcom/android/bips/ipp/Backend;

    iget-object v1, p0, Lcom/android/bips/ipp/GetCapabilitiesTask;->mUri:Landroid/net/Uri;

    invoke-virtual {v1}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/android/bips/ipp/Backend;->getIp(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/android/bips/ipp/GetCapabilitiesTask;->mUri:Landroid/net/Uri;

    .line 116
    invoke-virtual {v2}, Landroid/net/Uri;->getPort()I

    move-result v2

    iget-object v3, p0, Lcom/android/bips/ipp/GetCapabilitiesTask;->mUri:Landroid/net/Uri;

    invoke-virtual {v3}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/android/bips/ipp/GetCapabilitiesTask;->mUri:Landroid/net/Uri;

    invoke-virtual {v4}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v4

    iget-wide v5, p0, Lcom/android/bips/ipp/GetCapabilitiesTask;->mTimeout:J

    move-object v7, p1

    .line 115
    invoke-virtual/range {v0 .. v7}, Lcom/android/bips/ipp/Backend;->nativeGetCapabilities(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;JLcom/android/bips/jni/LocalPrinterCapabilities;)I

    move-result p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 118
    invoke-virtual {v9}, Lcom/android/bips/util/PriorityLock;->unlock()V

    if-nez p0, :cond_2

    goto :goto_0

    :cond_2
    move-object p1, v8

    :goto_0
    return-object p1

    :catchall_0
    move-exception p0

    sget-object p1, Lcom/android/bips/ipp/GetCapabilitiesTask;->sLock:Lcom/android/bips/util/PriorityLock;

    invoke-virtual {p1}, Lcom/android/bips/util/PriorityLock;->unlock()V

    .line 119
    throw p0

    :catch_0
    :cond_3
    :goto_1
    return-object v8
.end method

.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 35
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/android/bips/ipp/GetCapabilitiesTask;->doInBackground([Ljava/lang/Void;)Lcom/android/bips/jni/LocalPrinterCapabilities;

    move-result-object p0

    return-object p0
.end method

.method public forceCancel()V
    .locals 1

    const/4 v0, 0x1

    .line 70
    invoke-virtual {p0, v0}, Landroid/os/AsyncTask;->cancel(Z)Z

    .line 71
    iget-object p0, p0, Lcom/android/bips/ipp/GetCapabilitiesTask;->mSocket:Ljava/net/Socket;

    if-eqz p0, :cond_0

    .line 74
    :try_start_0
    invoke-virtual {p0}, Ljava/net/Socket;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    return-void
.end method
