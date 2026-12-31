.class Lcom/android/bips/p2p/P2pDiscoveryProcedure;
.super Ljava/lang/Object;
.source "P2pDiscoveryProcedure.java"


# static fields
.field private static final PRINTER_PATTERN:Ljava/util/regex/Pattern;


# instance fields
.field private mBroadcastMonitor:Lcom/android/bips/util/BroadcastMonitor;

.field private mChannel:Landroid/net/wifi/p2p/WifiP2pManager$Channel;

.field private final mListeners:Ljava/util/List;

.field private final mP2pManager:Landroid/net/wifi/p2p/WifiP2pManager;

.field private final mPeers:Ljava/util/List;


# direct methods
.method static bridge synthetic -$$Nest$fgetmChannel(Lcom/android/bips/p2p/P2pDiscoveryProcedure;)Landroid/net/wifi/p2p/WifiP2pManager$Channel;
    .locals 0

    .line 0
    iget-object p0, p0, Lcom/android/bips/p2p/P2pDiscoveryProcedure;->mChannel:Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmP2pManager(Lcom/android/bips/p2p/P2pDiscoveryProcedure;)Landroid/net/wifi/p2p/WifiP2pManager;
    .locals 0

    .line 0
    iget-object p0, p0, Lcom/android/bips/p2p/P2pDiscoveryProcedure;->mP2pManager:Landroid/net/wifi/p2p/WifiP2pManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mupdatePeers(Lcom/android/bips/p2p/P2pDiscoveryProcedure;Ljava/util/Collection;)V
    .locals 0

    .line 0
    invoke-direct {p0, p1}, Lcom/android/bips/p2p/P2pDiscoveryProcedure;->updatePeers(Ljava/util/Collection;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 1

    .line 49
    const-string v0, "^(^3-.+-[145])|(0003.+000[145])$"

    .line 50
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/android/bips/p2p/P2pDiscoveryProcedure;->PRINTER_PATTERN:Ljava/util/regex/Pattern;

    return-void
.end method

.method constructor <init>(Lcom/android/bips/BuiltInPrintService;Landroid/net/wifi/p2p/WifiP2pManager;Lcom/android/bips/p2p/P2pPeerListener;)V
    .locals 3

    .line 59
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 53
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/bips/p2p/P2pDiscoveryProcedure;->mListeners:Ljava/util/List;

    .line 54
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/android/bips/p2p/P2pDiscoveryProcedure;->mPeers:Ljava/util/List;

    .line 60
    iput-object p2, p0, Lcom/android/bips/p2p/P2pDiscoveryProcedure;->mP2pManager:Landroid/net/wifi/p2p/WifiP2pManager;

    .line 62
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {p2, p1, v1, v2}, Landroid/net/wifi/p2p/WifiP2pManager;->initialize(Landroid/content/Context;Landroid/os/Looper;Landroid/net/wifi/p2p/WifiP2pManager$ChannelListener;)Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    move-result-object v1

    iput-object v1, p0, Lcom/android/bips/p2p/P2pDiscoveryProcedure;->mChannel:Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    .line 63
    invoke-interface {v0, p3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 65
    new-instance p3, Lcom/android/bips/p2p/P2pDiscoveryProcedure$1;

    invoke-direct {p3, p0}, Lcom/android/bips/p2p/P2pDiscoveryProcedure$1;-><init>(Lcom/android/bips/p2p/P2pDiscoveryProcedure;)V

    .line 92
    const-string v0, "android.net.wifi.p2p.STATE_CHANGED"

    const-string v1, "android.net.wifi.p2p.PEERS_CHANGED"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, p3, v0}, Lcom/android/bips/BuiltInPrintService;->receiveBroadcasts(Landroid/content/BroadcastReceiver;[Ljava/lang/String;)Lcom/android/bips/util/BroadcastMonitor;

    move-result-object p1

    iput-object p1, p0, Lcom/android/bips/p2p/P2pDiscoveryProcedure;->mBroadcastMonitor:Lcom/android/bips/util/BroadcastMonitor;

    .line 95
    iget-object p0, p0, Lcom/android/bips/p2p/P2pDiscoveryProcedure;->mChannel:Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    invoke-virtual {p2, p0, v2}, Landroid/net/wifi/p2p/WifiP2pManager;->discoverPeers(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;)V

    return-void
.end method

.method private getDevice(Ljava/util/Collection;Ljava/lang/String;)Landroid/net/wifi/p2p/WifiP2pDevice;
    .locals 1

    .line 157
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/wifi/p2p/WifiP2pDevice;

    .line 158
    iget-object v0, p1, Landroid/net/wifi/p2p/WifiP2pDevice;->deviceAddress:Ljava/lang/String;

    invoke-virtual {v0, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-object p1

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method private updatePeers(Ljava/util/Collection;)V
    .locals 5

    .line 119
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/android/bips/p2p/P2pDiscoveryProcedure;->mPeers:Ljava/util/List;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 122
    iget-object v1, p0, Lcom/android/bips/p2p/P2pDiscoveryProcedure;->mPeers:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 123
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/p2p/WifiP2pDevice;

    .line 125
    iget-object v2, v1, Landroid/net/wifi/p2p/WifiP2pDevice;->primaryDeviceType:Ljava/lang/String;

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_0

    .line 129
    :cond_1
    sget-object v2, Lcom/android/bips/p2p/P2pDiscoveryProcedure;->PRINTER_PATTERN:Ljava/util/regex/Pattern;

    iget-object v3, v1, Landroid/net/wifi/p2p/WifiP2pDevice;->primaryDeviceType:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/regex/Matcher;->find()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 130
    iget-object v2, p0, Lcom/android/bips/p2p/P2pDiscoveryProcedure;->mPeers:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 135
    :cond_2
    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    .line 136
    iget-object v1, p0, Lcom/android/bips/p2p/P2pDiscoveryProcedure;->mPeers:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_3
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/wifi/p2p/WifiP2pDevice;

    .line 137
    iget-object v3, v2, Landroid/net/wifi/p2p/WifiP2pDevice;->deviceAddress:Ljava/lang/String;

    invoke-interface {p1, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 138
    iget-object v3, v2, Landroid/net/wifi/p2p/WifiP2pDevice;->deviceAddress:Ljava/lang/String;

    invoke-direct {p0, v0, v3}, Lcom/android/bips/p2p/P2pDiscoveryProcedure;->getDevice(Ljava/util/Collection;Ljava/lang/String;)Landroid/net/wifi/p2p/WifiP2pDevice;

    move-result-object v3

    if-eqz v3, :cond_4

    .line 139
    invoke-virtual {v3, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3

    .line 140
    :cond_4
    iget-object v3, p0, Lcom/android/bips/p2p/P2pDiscoveryProcedure;->mListeners:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/bips/p2p/P2pPeerListener;

    .line 141
    invoke-interface {v4, v2}, Lcom/android/bips/p2p/P2pPeerListener;->onPeerFound(Landroid/net/wifi/p2p/WifiP2pDevice;)V

    goto :goto_1

    .line 147
    :cond_5
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_7

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/p2p/WifiP2pDevice;

    .line 148
    iget-object v2, v1, Landroid/net/wifi/p2p/WifiP2pDevice;->deviceAddress:Ljava/lang/String;

    invoke-interface {p1, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_6

    .line 149
    iget-object v2, p0, Lcom/android/bips/p2p/P2pDiscoveryProcedure;->mListeners:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_6

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/bips/p2p/P2pPeerListener;

    .line 150
    invoke-interface {v3, v1}, Lcom/android/bips/p2p/P2pPeerListener;->onPeerLost(Landroid/net/wifi/p2p/WifiP2pDevice;)V

    goto :goto_2

    :cond_7
    return-void
.end method


# virtual methods
.method addListener(Lcom/android/bips/p2p/P2pPeerListener;)V
    .locals 1

    .line 99
    iget-object v0, p0, Lcom/android/bips/p2p/P2pDiscoveryProcedure;->mListeners:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 100
    iget-object v0, p0, Lcom/android/bips/p2p/P2pDiscoveryProcedure;->mPeers:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 101
    iget-object p0, p0, Lcom/android/bips/p2p/P2pDiscoveryProcedure;->mPeers:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/p2p/WifiP2pDevice;

    .line 102
    invoke-interface {p1, v0}, Lcom/android/bips/p2p/P2pPeerListener;->onPeerFound(Landroid/net/wifi/p2p/WifiP2pDevice;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public cancel()V
    .locals 3

    .line 168
    iget-object v0, p0, Lcom/android/bips/p2p/P2pDiscoveryProcedure;->mBroadcastMonitor:Lcom/android/bips/util/BroadcastMonitor;

    invoke-virtual {v0}, Lcom/android/bips/util/BroadcastMonitor;->close()V

    .line 169
    iget-object v0, p0, Lcom/android/bips/p2p/P2pDiscoveryProcedure;->mChannel:Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    if-eqz v0, :cond_0

    .line 170
    iget-object v1, p0, Lcom/android/bips/p2p/P2pDiscoveryProcedure;->mP2pManager:Landroid/net/wifi/p2p/WifiP2pManager;

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Landroid/net/wifi/p2p/WifiP2pManager;->stopPeerDiscovery(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;)V

    .line 171
    iget-object v0, p0, Lcom/android/bips/p2p/P2pDiscoveryProcedure;->mChannel:Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    invoke-virtual {v0}, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->close()V

    .line 172
    iput-object v2, p0, Lcom/android/bips/p2p/P2pDiscoveryProcedure;->mChannel:Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    :cond_0
    return-void
.end method

.method getListeners()Ljava/util/List;
    .locals 0

    .line 112
    iget-object p0, p0, Lcom/android/bips/p2p/P2pDiscoveryProcedure;->mListeners:Ljava/util/List;

    return-object p0
.end method

.method removeListener(Lcom/android/bips/p2p/P2pPeerListener;)V
    .locals 0

    .line 108
    iget-object p0, p0, Lcom/android/bips/p2p/P2pDiscoveryProcedure;->mListeners:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    return-void
.end method
