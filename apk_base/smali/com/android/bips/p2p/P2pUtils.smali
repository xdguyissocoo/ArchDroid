.class public abstract Lcom/android/bips/p2p/P2pUtils;
.super Ljava/lang/Object;
.source "P2pUtils.java"


# static fields
.field private static final IPV4_PATTERN:Ljava/util/regex/Pattern;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 38
    const-string v0, "^(?:(?:25[0-5]|2[0-4][0-9]|[01]?[0-9][0-9]?)\\.){3}(?:25[0-5]|2[0-4][0-9]|[01]?[0-9][0-9]?)$"

    .line 39
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/android/bips/p2p/P2pUtils;->IPV4_PATTERN:Ljava/util/regex/Pattern;

    return-void
.end method

.method public static isOnConnectedInterface(Lcom/android/bips/BuiltInPrintService;Lcom/android/bips/discovery/DiscoveredPrinter;)Z
    .locals 0

    .line 86
    invoke-virtual {p0}, Lcom/android/bips/BuiltInPrintService;->getP2pMonitor()Lcom/android/bips/p2p/P2pMonitor;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/bips/p2p/P2pMonitor;->getConnectedInterface()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 87
    iget-object p1, p1, Lcom/android/bips/discovery/DiscoveredPrinter;->path:Landroid/net/Uri;

    .line 88
    invoke-static {p0, p1}, Lcom/android/bips/p2p/P2pUtils;->isOnInterface(Ljava/lang/String;Landroid/net/Uri;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method static isOnInterface(Ljava/lang/String;Landroid/net/Uri;)Z
    .locals 0

    .line 44
    invoke-static {p0}, Lcom/android/bips/p2p/P2pUtils;->toNetworkInterface(Ljava/lang/String;)Ljava/net/NetworkInterface;

    move-result-object p0

    .line 45
    invoke-static {p1}, Lcom/android/bips/p2p/P2pUtils;->toInet4Address(Landroid/net/Uri;)Ljava/net/Inet4Address;

    move-result-object p1

    if-eqz p0, :cond_0

    if-eqz p1, :cond_0

    .line 47
    invoke-static {p0, p1}, Lcom/android/bips/p2p/P2pUtils;->isOnInterface(Ljava/net/NetworkInterface;Ljava/net/Inet4Address;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method static isOnInterface(Ljava/net/NetworkInterface;Ljava/net/Inet4Address;)Z
    .locals 6

    .line 93
    invoke-static {p1}, Lcom/android/bips/p2p/P2pUtils;->toLong(Ljava/net/Inet4Address;)J

    move-result-wide v0

    .line 94
    invoke-virtual {p0}, Ljava/net/NetworkInterface;->getInterfaceAddresses()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    const/4 v2, 0x0

    if-eqz p1, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/net/InterfaceAddress;

    .line 95
    invoke-virtual {p1}, Ljava/net/InterfaceAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v3

    instance-of v3, v3, Ljava/net/Inet4Address;

    if-nez v3, :cond_1

    goto :goto_0

    .line 98
    :cond_1
    invoke-virtual {p1}, Ljava/net/InterfaceAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v3

    check-cast v3, Ljava/net/Inet4Address;

    .line 100
    new-instance v4, Ljava/util/BitSet;

    const/16 v5, 0x20

    invoke-direct {v4, v5}, Ljava/util/BitSet;-><init>(I)V

    .line 101
    invoke-virtual {p1}, Ljava/net/InterfaceAddress;->getNetworkPrefixLength()S

    move-result p1

    rsub-int/lit8 p1, p1, 0x20

    invoke-virtual {v4, p1, v5}, Ljava/util/BitSet;->set(II)V

    .line 102
    invoke-virtual {v4}, Ljava/util/BitSet;->toLongArray()[J

    move-result-object p1

    aget-wide v4, p1, v2

    .line 104
    invoke-static {v3}, Lcom/android/bips/p2p/P2pUtils;->toLong(Ljava/net/Inet4Address;)J

    move-result-wide v2

    and-long/2addr v2, v4

    and-long/2addr v4, v0

    cmp-long p1, v2, v4

    if-nez p1, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_2
    return v2
.end method

.method public static isP2p(Lcom/android/bips/discovery/DiscoveredPrinter;)Z
    .locals 1

    .line 78
    iget-object p0, p0, Lcom/android/bips/discovery/DiscoveredPrinter;->path:Landroid/net/Uri;

    invoke-virtual {p0}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object p0

    const-string v0, "p2p"

    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private static toInet4Address(Landroid/net/Uri;)Ljava/net/Inet4Address;
    .locals 2

    .line 52
    sget-object v0, Lcom/android/bips/p2p/P2pUtils;->IPV4_PATTERN:Ljava/util/regex/Pattern;

    invoke-virtual {p0}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 56
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/net/InetAddress;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object p0

    check-cast p0, Ljava/net/Inet4Address;
    :try_end_0
    .catch Ljava/net/UnknownHostException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    return-object v1
.end method

.method private static toLong(Ljava/net/Inet4Address;)J
    .locals 7

    .line 112
    invoke-virtual {p0}, Ljava/net/Inet4Address;->getAddress()[B

    move-result-object p0

    const/4 v0, 0x0

    .line 113
    aget-byte v0, p0, v0

    int-to-long v0, v0

    const-wide/16 v2, 0xff

    and-long/2addr v0, v2

    const/16 v4, 0x18

    shl-long/2addr v0, v4

    const/4 v4, 0x1

    aget-byte v4, p0, v4

    int-to-long v4, v4

    and-long/2addr v4, v2

    const/16 v6, 0x10

    shl-long/2addr v4, v6

    add-long/2addr v0, v4

    const/4 v4, 0x2

    aget-byte v4, p0, v4

    int-to-long v4, v4

    and-long/2addr v4, v2

    const/16 v6, 0x8

    shl-long/2addr v4, v6

    add-long/2addr v0, v4

    const/4 v4, 0x3

    aget-byte p0, p0, v4

    int-to-long v4, p0

    and-long/2addr v2, v4

    add-long/2addr v0, v2

    return-wide v0
.end method

.method private static toNetworkInterface(Ljava/lang/String;)Ljava/net/NetworkInterface;
    .locals 1

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 68
    :cond_0
    :try_start_0
    invoke-static {p0}, Ljava/net/NetworkInterface;->getByName(Ljava/lang/String;)Ljava/net/NetworkInterface;

    move-result-object p0
    :try_end_0
    .catch Ljava/net/SocketException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    return-object v0
.end method
