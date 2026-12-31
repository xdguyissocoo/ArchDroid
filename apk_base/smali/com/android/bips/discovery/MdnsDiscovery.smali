.class public Lcom/android/bips/discovery/MdnsDiscovery;
.super Lcom/android/bips/discovery/Discovery;
.source "MdnsDiscovery.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "MdnsDiscovery"


# instance fields
.field private mMulticastLock:Landroid/net/wifi/WifiManager$MulticastLock;

.field private final mNsdResolveQueue:Lcom/android/bips/discovery/NsdResolveQueue;

.field private final mResolvers:Ljava/util/List;

.field private final mServiceListeners:Ljava/util/List;

.field private final mServiceName:Ljava/lang/String;


# direct methods
.method static bridge synthetic -$$Nest$fgetmNsdResolveQueue(Lcom/android/bips/discovery/MdnsDiscovery;)Lcom/android/bips/discovery/NsdResolveQueue;
    .locals 0

    .line 0
    iget-object p0, p0, Lcom/android/bips/discovery/MdnsDiscovery;->mNsdResolveQueue:Lcom/android/bips/discovery/NsdResolveQueue;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmResolvers(Lcom/android/bips/discovery/MdnsDiscovery;)Ljava/util/List;
    .locals 0

    .line 0
    iget-object p0, p0, Lcom/android/bips/discovery/MdnsDiscovery;->mResolvers:Ljava/util/List;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$sfgetTAG()Ljava/lang/String;
    .locals 1

    .line 0
    sget-object v0, Lcom/android/bips/discovery/MdnsDiscovery;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$smtoNetworkPrinter(Landroid/net/nsd/NsdServiceInfo;)Lcom/android/bips/discovery/DiscoveredPrinter;
    .locals 0

    .line 0
    invoke-static {p0}, Lcom/android/bips/discovery/MdnsDiscovery;->toNetworkPrinter(Landroid/net/nsd/NsdServiceInfo;)Lcom/android/bips/discovery/DiscoveredPrinter;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 0

    .line 0
    return-void
.end method

.method public constructor <init>(Lcom/android/bips/BuiltInPrintService;Ljava/lang/String;)V
    .locals 3

    .line 68
    invoke-direct {p0, p1}, Lcom/android/bips/discovery/Discovery;-><init>(Lcom/android/bips/BuiltInPrintService;)V

    .line 60
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/bips/discovery/MdnsDiscovery;->mServiceListeners:Ljava/util/List;

    .line 61
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/bips/discovery/MdnsDiscovery;->mResolvers:Ljava/util/List;

    .line 70
    invoke-virtual {p2}, Ljava/lang/Object;->hashCode()I

    move-result v0

    const v1, 0x19829

    const/4 v2, 0x1

    if-eq v0, v1, :cond_1

    const v1, 0x316d6a

    if-eq v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, "ipps"

    invoke-virtual {p2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    move v0, v2

    goto :goto_1

    :cond_1
    const-string v0, "ipp"

    invoke-virtual {p2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 v0, 0x0

    goto :goto_1

    :cond_2
    :goto_0
    const/4 v0, -0x1

    :goto_1
    if-eqz v0, :cond_4

    if-ne v0, v2, :cond_3

    .line 75
    const-string p2, "_ipps._tcp"

    iput-object p2, p0, Lcom/android/bips/discovery/MdnsDiscovery;->mServiceName:Ljava/lang/String;

    goto :goto_2

    .line 78
    :cond_3
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "unrecognized scheme "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 72
    :cond_4
    const-string p2, "_ipp._tcp"

    iput-object p2, p0, Lcom/android/bips/discovery/MdnsDiscovery;->mServiceName:Ljava/lang/String;

    .line 80
    :goto_2
    invoke-virtual {p1}, Lcom/android/bips/BuiltInPrintService;->getNsdResolveQueue()Lcom/android/bips/discovery/NsdResolveQueue;

    move-result-object p1

    iput-object p1, p0, Lcom/android/bips/discovery/MdnsDiscovery;->mNsdResolveQueue:Lcom/android/bips/discovery/NsdResolveQueue;

    return-void
.end method

.method private static getStringAttribute(Landroid/net/nsd/NsdServiceInfo;Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 124
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    .line 125
    invoke-virtual {p0}, Landroid/net/nsd/NsdServiceInfo;->getAttributes()Ljava/util/Map;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 126
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 127
    new-instance p0, Ljava/lang/String;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [B

    invoke-direct {p0, p1}, Ljava/lang/String;-><init>([B)V

    return-object p0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method private static toNetworkPrinter(Landroid/net/nsd/NsdServiceInfo;)Lcom/android/bips/discovery/DiscoveredPrinter;
    .locals 6

    .line 86
    const-string v0, "print_wfds"

    invoke-static {p0, v0}, Lcom/android/bips/discovery/MdnsDiscovery;->getStringAttribute(Landroid/net/nsd/NsdServiceInfo;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "F"

    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return-object v1

    .line 92
    :cond_0
    const-string v0, "rp"

    invoke-static {p0, v0}, Lcom/android/bips/discovery/MdnsDiscovery;->getStringAttribute(Landroid/net/nsd/NsdServiceInfo;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 93
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1

    return-object v1

    .line 97
    :cond_1
    const-string v2, "/"

    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2

    const/4 v3, 0x1

    .line 98
    invoke-virtual {v0, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    .line 103
    :cond_2
    const-string v3, "UUID"

    invoke-static {p0, v3}, Lcom/android/bips/discovery/MdnsDiscovery;->getStringAttribute(Landroid/net/nsd/NsdServiceInfo;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 104
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_3

    .line 105
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "urn:uuid:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    goto :goto_0

    :cond_3
    move-object v3, v1

    .line 109
    :goto_0
    invoke-virtual {p0}, Landroid/net/nsd/NsdServiceInfo;->getHost()Ljava/net/InetAddress;

    move-result-object v4

    instance-of v4, v4, Ljava/net/Inet4Address;

    if-nez v4, :cond_4

    return-object v1

    .line 114
    :cond_4
    invoke-virtual {p0}, Landroid/net/nsd/NsdServiceInfo;->getServiceType()Ljava/lang/String;

    move-result-object v1

    const-string v4, "_ipps._tcp"

    invoke-virtual {v1, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_5

    const-string v1, "ipps"

    goto :goto_1

    :cond_5
    const-string v1, "ipp"

    .line 115
    :goto_1
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "://"

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Landroid/net/nsd/NsdServiceInfo;->getHost()Ljava/net/InetAddress;

    move-result-object v1

    invoke-virtual {v1}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ":"

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Landroid/net/nsd/NsdServiceInfo;->getPort()I

    move-result v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 117
    const-string v1, "note"

    invoke-static {p0, v1}, Lcom/android/bips/discovery/MdnsDiscovery;->getStringAttribute(Landroid/net/nsd/NsdServiceInfo;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 119
    new-instance v2, Lcom/android/bips/discovery/DiscoveredPrinter;

    invoke-virtual {p0}, Landroid/net/nsd/NsdServiceInfo;->getServiceName()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v2, v3, p0, v0, v1}, Lcom/android/bips/discovery/DiscoveredPrinter;-><init>(Landroid/net/Uri;Ljava/lang/String;Landroid/net/Uri;Ljava/lang/String;)V

    return-object v2
.end method


# virtual methods
.method onStart()V
    .locals 4

    .line 136
    new-instance v0, Lcom/android/bips/discovery/MdnsDiscovery$1;

    invoke-direct {v0, p0}, Lcom/android/bips/discovery/MdnsDiscovery$1;-><init>(Lcom/android/bips/discovery/MdnsDiscovery;)V

    .line 143
    invoke-virtual {p0}, Lcom/android/bips/discovery/Discovery;->getPrintService()Lcom/android/bips/BuiltInPrintService;

    move-result-object v1

    const-class v2, Landroid/net/wifi/WifiManager;

    invoke-virtual {v1, v2}, Landroid/printservice/PrintService;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/WifiManager;

    if-eqz v1, :cond_1

    .line 145
    iget-object v2, p0, Lcom/android/bips/discovery/MdnsDiscovery;->mMulticastLock:Landroid/net/wifi/WifiManager$MulticastLock;

    if-nez v2, :cond_0

    .line 146
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/net/wifi/WifiManager;->createMulticastLock(Ljava/lang/String;)Landroid/net/wifi/WifiManager$MulticastLock;

    move-result-object v1

    iput-object v1, p0, Lcom/android/bips/discovery/MdnsDiscovery;->mMulticastLock:Landroid/net/wifi/WifiManager$MulticastLock;

    .line 149
    :cond_0
    iget-object v1, p0, Lcom/android/bips/discovery/MdnsDiscovery;->mMulticastLock:Landroid/net/wifi/WifiManager$MulticastLock;

    invoke-virtual {v1}, Landroid/net/wifi/WifiManager$MulticastLock;->acquire()V

    .line 152
    :cond_1
    iget-object v1, p0, Lcom/android/bips/discovery/MdnsDiscovery;->mNsdResolveQueue:Lcom/android/bips/discovery/NsdResolveQueue;

    invoke-virtual {v1}, Lcom/android/bips/discovery/NsdResolveQueue;->getNsdManager()Landroid/net/nsd/NsdManager;

    move-result-object v1

    .line 153
    iget-object v2, p0, Lcom/android/bips/discovery/MdnsDiscovery;->mServiceName:Ljava/lang/String;

    const/4 v3, 0x1

    invoke-virtual {v1, v2, v3, v0}, Landroid/net/nsd/NsdManager;->discoverServices(Ljava/lang/String;ILandroid/net/nsd/NsdManager$DiscoveryListener;)V

    .line 154
    iget-object p0, p0, Lcom/android/bips/discovery/MdnsDiscovery;->mServiceListeners:Ljava/util/List;

    invoke-interface {p0, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method onStop()V
    .locals 3

    .line 160
    iget-object v0, p0, Lcom/android/bips/discovery/MdnsDiscovery;->mNsdResolveQueue:Lcom/android/bips/discovery/NsdResolveQueue;

    invoke-virtual {v0}, Lcom/android/bips/discovery/NsdResolveQueue;->getNsdManager()Landroid/net/nsd/NsdManager;

    move-result-object v0

    .line 161
    iget-object v1, p0, Lcom/android/bips/discovery/MdnsDiscovery;->mServiceListeners:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/bips/discovery/MdnsDiscovery$NsdServiceListener;

    .line 162
    invoke-virtual {v0, v2}, Landroid/net/nsd/NsdManager;->stopServiceDiscovery(Landroid/net/nsd/NsdManager$DiscoveryListener;)V

    goto :goto_0

    .line 164
    :cond_0
    iget-object v0, p0, Lcom/android/bips/discovery/MdnsDiscovery;->mServiceListeners:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 166
    iget-object v0, p0, Lcom/android/bips/discovery/MdnsDiscovery;->mResolvers:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/bips/discovery/MdnsDiscovery$Resolver;

    .line 167
    invoke-virtual {v1}, Lcom/android/bips/discovery/MdnsDiscovery$Resolver;->cancel()V

    goto :goto_1

    .line 169
    :cond_1
    iget-object v0, p0, Lcom/android/bips/discovery/MdnsDiscovery;->mResolvers:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 171
    iget-object p0, p0, Lcom/android/bips/discovery/MdnsDiscovery;->mMulticastLock:Landroid/net/wifi/WifiManager$MulticastLock;

    if-eqz p0, :cond_2

    .line 172
    invoke-virtual {p0}, Landroid/net/wifi/WifiManager$MulticastLock;->release()V

    :cond_2
    return-void
.end method
