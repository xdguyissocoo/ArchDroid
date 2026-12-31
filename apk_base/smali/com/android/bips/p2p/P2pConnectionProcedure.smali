.class public Lcom/android/bips/p2p/P2pConnectionProcedure;
.super Landroid/content/BroadcastReceiver;
.source "P2pConnectionProcedure.java"


# static fields
.field private static final TAG:Ljava/lang/String;


# instance fields
.field private mChannel:Landroid/net/wifi/p2p/WifiP2pManager$Channel;

.field private final mConnectionMonitor:Lcom/android/bips/util/BroadcastMonitor;

.field private mDelayed:Z

.field private mDetectDelayed:Lcom/android/bips/DelayedAction;

.field private mInfo:Landroid/net/wifi/p2p/WifiP2pInfo;

.field private mInvited:Z

.field private final mListeners:Ljava/util/List;

.field private mNetwork:Ljava/lang/String;

.field private final mP2pManager:Landroid/net/wifi/p2p/WifiP2pManager;

.field private final mPeer:Landroid/net/wifi/p2p/WifiP2pDevice;

.field private final mService:Lcom/android/bips/BuiltInPrintService;


# direct methods
.method public static synthetic $r8$lambda$WlhF07FiV0x4gSsfsGGnm4wdf_A(Lcom/android/bips/p2p/P2pConnectionProcedure;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Lcom/android/bips/p2p/P2pConnectionProcedure;->lambda$onReceive$0()V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 1

    .line 44
    const-class v0, Lcom/android/bips/p2p/P2pConnectionProcedure;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/bips/p2p/P2pConnectionProcedure;->TAG:Ljava/lang/String;

    return-void
.end method

.method constructor <init>(Lcom/android/bips/BuiltInPrintService;Landroid/net/wifi/p2p/WifiP2pManager;Landroid/net/wifi/p2p/WifiP2pDevice;Lcom/android/bips/p2p/P2pConnectionListener;)V
    .locals 3

    .line 62
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    .line 53
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/bips/p2p/P2pConnectionProcedure;->mListeners:Ljava/util/List;

    const/4 v1, 0x0

    .line 57
    iput-boolean v1, p0, Lcom/android/bips/p2p/P2pConnectionProcedure;->mInvited:Z

    .line 58
    iput-boolean v1, p0, Lcom/android/bips/p2p/P2pConnectionProcedure;->mDelayed:Z

    .line 63
    iput-object p1, p0, Lcom/android/bips/p2p/P2pConnectionProcedure;->mService:Lcom/android/bips/BuiltInPrintService;

    .line 64
    iput-object p2, p0, Lcom/android/bips/p2p/P2pConnectionProcedure;->mP2pManager:Landroid/net/wifi/p2p/WifiP2pManager;

    .line 65
    iput-object p3, p0, Lcom/android/bips/p2p/P2pConnectionProcedure;->mPeer:Landroid/net/wifi/p2p/WifiP2pDevice;

    .line 66
    const-string v1, "android.net.wifi.p2p.CONNECTION_STATE_CHANGE"

    const-string v2, "android.net.wifi.p2p.PEERS_CHANGED"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, p0, v1}, Lcom/android/bips/BuiltInPrintService;->receiveBroadcasts(Landroid/content/BroadcastReceiver;[Ljava/lang/String;)Lcom/android/bips/util/BroadcastMonitor;

    move-result-object v1

    iput-object v1, p0, Lcom/android/bips/p2p/P2pConnectionProcedure;->mConnectionMonitor:Lcom/android/bips/util/BroadcastMonitor;

    .line 70
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {p2, p1, v1, v2}, Landroid/net/wifi/p2p/WifiP2pManager;->initialize(Landroid/content/Context;Landroid/os/Looper;Landroid/net/wifi/p2p/WifiP2pManager$ChannelListener;)Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    move-result-object p1

    iput-object p1, p0, Lcom/android/bips/p2p/P2pConnectionProcedure;->mChannel:Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    .line 71
    invoke-interface {v0, p4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 72
    iget-object p1, p0, Lcom/android/bips/p2p/P2pConnectionProcedure;->mChannel:Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    invoke-direct {p0, p3}, Lcom/android/bips/p2p/P2pConnectionProcedure;->configForPeer(Landroid/net/wifi/p2p/WifiP2pDevice;)Landroid/net/wifi/p2p/WifiP2pConfig;

    move-result-object p0

    invoke-virtual {p2, p1, p0, v2}, Landroid/net/wifi/p2p/WifiP2pManager;->connect(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/WifiP2pConfig;Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;)V

    return-void
.end method

.method private configForPeer(Landroid/net/wifi/p2p/WifiP2pDevice;)Landroid/net/wifi/p2p/WifiP2pConfig;
    .locals 1

    .line 76
    new-instance p0, Landroid/net/wifi/p2p/WifiP2pConfig;

    invoke-direct {p0}, Landroid/net/wifi/p2p/WifiP2pConfig;-><init>()V

    .line 77
    iget-object v0, p1, Landroid/net/wifi/p2p/WifiP2pDevice;->deviceAddress:Ljava/lang/String;

    iput-object v0, p0, Landroid/net/wifi/p2p/WifiP2pConfig;->deviceAddress:Ljava/lang/String;

    .line 78
    invoke-virtual {p1}, Landroid/net/wifi/p2p/WifiP2pDevice;->wpsPbcSupported()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 79
    iget-object p1, p0, Landroid/net/wifi/p2p/WifiP2pConfig;->wps:Landroid/net/wifi/WpsInfo;

    const/4 v0, 0x0

    iput v0, p1, Landroid/net/wifi/WpsInfo;->setup:I

    goto :goto_0

    .line 80
    :cond_0
    invoke-virtual {p1}, Landroid/net/wifi/p2p/WifiP2pDevice;->wpsKeypadSupported()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 81
    iget-object p1, p0, Landroid/net/wifi/p2p/WifiP2pConfig;->wps:Landroid/net/wifi/WpsInfo;

    const/4 v0, 0x2

    iput v0, p1, Landroid/net/wifi/WpsInfo;->setup:I

    goto :goto_0

    .line 83
    :cond_1
    iget-object p1, p0, Landroid/net/wifi/p2p/WifiP2pConfig;->wps:Landroid/net/wifi/WpsInfo;

    const/4 v0, 0x1

    iput v0, p1, Landroid/net/wifi/WpsInfo;->setup:I

    :goto_0
    return-object p0
.end method

.method private isConnectedToPeer(Landroid/net/wifi/p2p/WifiP2pGroup;)Z
    .locals 3

    .line 187
    invoke-virtual {p1}, Landroid/net/wifi/p2p/WifiP2pGroup;->getOwner()Landroid/net/wifi/p2p/WifiP2pDevice;

    move-result-object v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 188
    iget-object v0, v0, Landroid/net/wifi/p2p/WifiP2pDevice;->deviceAddress:Ljava/lang/String;

    iget-object v2, p0, Lcom/android/bips/p2p/P2pConnectionProcedure;->mPeer:Landroid/net/wifi/p2p/WifiP2pDevice;

    iget-object v2, v2, Landroid/net/wifi/p2p/WifiP2pDevice;->deviceAddress:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return v1

    .line 191
    :cond_0
    invoke-virtual {p1}, Landroid/net/wifi/p2p/WifiP2pGroup;->getClientList()Ljava/util/Collection;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/p2p/WifiP2pDevice;

    .line 192
    iget-object v0, v0, Landroid/net/wifi/p2p/WifiP2pDevice;->deviceAddress:Ljava/lang/String;

    iget-object v2, p0, Lcom/android/bips/p2p/P2pConnectionProcedure;->mPeer:Landroid/net/wifi/p2p/WifiP2pDevice;

    iget-object v2, v2, Landroid/net/wifi/p2p/WifiP2pDevice;->deviceAddress:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    return v1

    :cond_2
    const/4 p0, 0x0

    return p0
.end method

.method private synthetic lambda$onReceive$0()V
    .locals 2

    const/4 v0, 0x1

    .line 176
    iput-boolean v0, p0, Lcom/android/bips/p2p/P2pConnectionProcedure;->mDelayed:Z

    .line 177
    iget-object p0, p0, Lcom/android/bips/p2p/P2pConnectionProcedure;->mListeners:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/bips/p2p/P2pConnectionListener;

    .line 178
    invoke-interface {v1, v0}, Lcom/android/bips/p2p/P2pConnectionListener;->onConnectionDelayed(Z)V

    goto :goto_0

    :cond_0
    return-void
.end method


# virtual methods
.method addListener(Lcom/android/bips/p2p/P2pConnectionListener;)V
    .locals 2

    .line 99
    iget-object v0, p0, Lcom/android/bips/p2p/P2pConnectionProcedure;->mInfo:Landroid/net/wifi/p2p/WifiP2pInfo;

    if-eqz v0, :cond_0

    .line 100
    iget-object v1, p0, Lcom/android/bips/p2p/P2pConnectionProcedure;->mNetwork:Ljava/lang/String;

    invoke-interface {p1, v1, v0}, Lcom/android/bips/p2p/P2pConnectionListener;->onConnectionOpen(Ljava/lang/String;Landroid/net/wifi/p2p/WifiP2pInfo;)V

    .line 102
    :cond_0
    iget-object p0, p0, Lcom/android/bips/p2p/P2pConnectionProcedure;->mListeners:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public close()V
    .locals 3

    .line 116
    iget-object v0, p0, Lcom/android/bips/p2p/P2pConnectionProcedure;->mListeners:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 117
    iget-object v0, p0, Lcom/android/bips/p2p/P2pConnectionProcedure;->mConnectionMonitor:Lcom/android/bips/util/BroadcastMonitor;

    invoke-virtual {v0}, Lcom/android/bips/util/BroadcastMonitor;->close()V

    .line 118
    iget-object v0, p0, Lcom/android/bips/p2p/P2pConnectionProcedure;->mDetectDelayed:Lcom/android/bips/DelayedAction;

    if-eqz v0, :cond_0

    .line 119
    invoke-interface {v0}, Lcom/android/bips/DelayedAction;->cancel()V

    .line 121
    :cond_0
    iget-object v0, p0, Lcom/android/bips/p2p/P2pConnectionProcedure;->mChannel:Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    if-eqz v0, :cond_1

    .line 122
    iget-object v1, p0, Lcom/android/bips/p2p/P2pConnectionProcedure;->mP2pManager:Landroid/net/wifi/p2p/WifiP2pManager;

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Landroid/net/wifi/p2p/WifiP2pManager;->cancelConnect(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;)V

    .line 123
    iget-object v0, p0, Lcom/android/bips/p2p/P2pConnectionProcedure;->mP2pManager:Landroid/net/wifi/p2p/WifiP2pManager;

    iget-object v1, p0, Lcom/android/bips/p2p/P2pConnectionProcedure;->mChannel:Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    invoke-virtual {v0, v1, v2}, Landroid/net/wifi/p2p/WifiP2pManager;->removeGroup(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;)V

    .line 124
    iget-object v0, p0, Lcom/android/bips/p2p/P2pConnectionProcedure;->mChannel:Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    invoke-virtual {v0}, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->close()V

    .line 125
    iput-object v2, p0, Lcom/android/bips/p2p/P2pConnectionProcedure;->mChannel:Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    :cond_1
    return-void
.end method

.method getListenerCount()I
    .locals 0

    .line 110
    iget-object p0, p0, Lcom/android/bips/p2p/P2pConnectionProcedure;->mListeners:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    return p0
.end method

.method public getPeer()Landroid/net/wifi/p2p/WifiP2pDevice;
    .locals 0

    .line 90
    iget-object p0, p0, Lcom/android/bips/p2p/P2pConnectionProcedure;->mPeer:Landroid/net/wifi/p2p/WifiP2pDevice;

    return-object p0
.end method

.method hasListener(Lcom/android/bips/p2p/P2pConnectionListener;)Z
    .locals 0

    .line 95
    iget-object p0, p0, Lcom/android/bips/p2p/P2pConnectionProcedure;->mListeners:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 3

    .line 131
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string v0, "android.net.wifi.p2p.CONNECTION_STATE_CHANGE"

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 132
    const-string p1, "networkInfo"

    invoke-virtual {p2, p1}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Landroid/net/NetworkInfo;

    .line 133
    const-string v0, "p2pGroupInfo"

    invoke-virtual {p2, v0}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/p2p/WifiP2pGroup;

    .line 134
    const-string v1, "wifiP2pInfo"

    invoke-virtual {p2, v1}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p2

    check-cast p2, Landroid/net/wifi/p2p/WifiP2pInfo;

    .line 138
    invoke-virtual {p1}, Landroid/net/NetworkInfo;->isConnected()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 139
    invoke-direct {p0, v0}, Lcom/android/bips/p2p/P2pConnectionProcedure;->isConnectedToPeer(Landroid/net/wifi/p2p/WifiP2pGroup;)Z

    move-result p1

    if-eqz p1, :cond_5

    .line 141
    iget-boolean p1, p0, Lcom/android/bips/p2p/P2pConnectionProcedure;->mDelayed:Z

    if-eqz p1, :cond_0

    .line 143
    iget-object p1, p0, Lcom/android/bips/p2p/P2pConnectionProcedure;->mListeners:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/bips/p2p/P2pConnectionListener;

    const/4 v2, 0x0

    .line 144
    invoke-interface {v1, v2}, Lcom/android/bips/p2p/P2pConnectionListener;->onConnectionDelayed(Z)V

    goto :goto_0

    .line 148
    :cond_0
    iget-object p1, p0, Lcom/android/bips/p2p/P2pConnectionProcedure;->mDetectDelayed:Lcom/android/bips/DelayedAction;

    if-eqz p1, :cond_1

    .line 149
    invoke-interface {p1}, Lcom/android/bips/DelayedAction;->cancel()V

    .line 153
    :cond_1
    invoke-virtual {v0}, Landroid/net/wifi/p2p/WifiP2pGroup;->getInterface()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/bips/p2p/P2pConnectionProcedure;->mNetwork:Ljava/lang/String;

    .line 154
    iput-object p2, p0, Lcom/android/bips/p2p/P2pConnectionProcedure;->mInfo:Landroid/net/wifi/p2p/WifiP2pInfo;

    .line 155
    iget-object p1, p0, Lcom/android/bips/p2p/P2pConnectionProcedure;->mListeners:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_5

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/android/bips/p2p/P2pConnectionListener;

    .line 156
    iget-object v0, p0, Lcom/android/bips/p2p/P2pConnectionProcedure;->mNetwork:Ljava/lang/String;

    iget-object v1, p0, Lcom/android/bips/p2p/P2pConnectionProcedure;->mInfo:Landroid/net/wifi/p2p/WifiP2pInfo;

    invoke-interface {p2, v0, v1}, Lcom/android/bips/p2p/P2pConnectionListener;->onConnectionOpen(Ljava/lang/String;Landroid/net/wifi/p2p/WifiP2pInfo;)V

    goto :goto_1

    .line 159
    :cond_2
    iget-boolean p2, p0, Lcom/android/bips/p2p/P2pConnectionProcedure;->mInvited:Z

    if-eqz p2, :cond_5

    invoke-virtual {p1}, Landroid/net/NetworkInfo;->isConnectedOrConnecting()Z

    move-result p1

    if-nez p1, :cond_5

    .line 161
    iget-object p1, p0, Lcom/android/bips/p2p/P2pConnectionProcedure;->mListeners:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/android/bips/p2p/P2pConnectionListener;

    .line 162
    invoke-interface {p2}, Lcom/android/bips/p2p/P2pConnectionListener;->onConnectionClosed()V

    goto :goto_2

    .line 164
    :cond_3
    invoke-virtual {p0}, Lcom/android/bips/p2p/P2pConnectionProcedure;->close()V

    goto :goto_3

    .line 166
    :cond_4
    const-string p1, "android.net.wifi.p2p.PEERS_CHANGED"

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    .line 167
    const-string p1, "wifiP2pDeviceList"

    invoke-virtual {p2, p1}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Landroid/net/wifi/p2p/WifiP2pDeviceList;

    .line 169
    iget-object p2, p0, Lcom/android/bips/p2p/P2pConnectionProcedure;->mPeer:Landroid/net/wifi/p2p/WifiP2pDevice;

    iget-object p2, p2, Landroid/net/wifi/p2p/WifiP2pDevice;->deviceAddress:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/net/wifi/p2p/WifiP2pDeviceList;->get(Ljava/lang/String;)Landroid/net/wifi/p2p/WifiP2pDevice;

    move-result-object p1

    .line 172
    iget-boolean p2, p0, Lcom/android/bips/p2p/P2pConnectionProcedure;->mInvited:Z

    if-nez p2, :cond_5

    if-eqz p1, :cond_5

    iget p1, p1, Landroid/net/wifi/p2p/WifiP2pDevice;->status:I

    const/4 p2, 0x1

    if-ne p1, p2, :cond_5

    .line 174
    iput-boolean p2, p0, Lcom/android/bips/p2p/P2pConnectionProcedure;->mInvited:Z

    .line 175
    iget-object p1, p0, Lcom/android/bips/p2p/P2pConnectionProcedure;->mService:Lcom/android/bips/BuiltInPrintService;

    new-instance p2, Lcom/android/bips/p2p/P2pConnectionProcedure$$ExternalSyntheticLambda0;

    invoke-direct {p2, p0}, Lcom/android/bips/p2p/P2pConnectionProcedure$$ExternalSyntheticLambda0;-><init>(Lcom/android/bips/p2p/P2pConnectionProcedure;)V

    const/16 v0, 0xbb8

    invoke-virtual {p1, v0, p2}, Lcom/android/bips/BuiltInPrintService;->delay(ILjava/lang/Runnable;)Lcom/android/bips/DelayedAction;

    move-result-object p1

    iput-object p1, p0, Lcom/android/bips/p2p/P2pConnectionProcedure;->mDetectDelayed:Lcom/android/bips/DelayedAction;

    :cond_5
    :goto_3
    return-void
.end method

.method removeListener(Lcom/android/bips/p2p/P2pConnectionListener;)V
    .locals 0

    .line 106
    iget-object p0, p0, Lcom/android/bips/p2p/P2pConnectionProcedure;->mListeners:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    return-void
.end method
