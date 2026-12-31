.class public Lcom/android/bips/p2p/P2pMonitor;
.super Ljava/lang/Object;
.source "P2pMonitor.java"


# instance fields
.field private mConnectedInterface:Ljava/lang/String;

.field private mConnection:Lcom/android/bips/p2p/P2pConnectionProcedure;

.field private final mP2pManager:Landroid/net/wifi/p2p/WifiP2pManager;

.field private mPeerDiscovery:Lcom/android/bips/p2p/P2pDiscoveryProcedure;

.field private final mService:Lcom/android/bips/BuiltInPrintService;


# direct methods
.method static bridge synthetic -$$Nest$fputmConnectedInterface(Lcom/android/bips/p2p/P2pMonitor;Ljava/lang/String;)V
    .locals 0

    .line 0
    iput-object p1, p0, Lcom/android/bips/p2p/P2pMonitor;->mConnectedInterface:Ljava/lang/String;

    return-void
.end method

.method static constructor <clinit>()V
    .locals 0

    .line 0
    return-void
.end method

.method public constructor <init>(Lcom/android/bips/BuiltInPrintService;)V
    .locals 1

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    iput-object p1, p0, Lcom/android/bips/p2p/P2pMonitor;->mService:Lcom/android/bips/BuiltInPrintService;

    .line 42
    const-string v0, "wifip2p"

    invoke-virtual {p1, v0}, Landroid/printservice/PrintService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/wifi/p2p/WifiP2pManager;

    iput-object p1, p0, Lcom/android/bips/p2p/P2pMonitor;->mP2pManager:Landroid/net/wifi/p2p/WifiP2pManager;

    return-void
.end method


# virtual methods
.method public connect(Landroid/net/wifi/p2p/WifiP2pDevice;Lcom/android/bips/p2p/P2pConnectionListener;)V
    .locals 4

    .line 110
    iget-object v0, p0, Lcom/android/bips/p2p/P2pMonitor;->mP2pManager:Landroid/net/wifi/p2p/WifiP2pManager;

    if-nez v0, :cond_0

    .line 112
    iget-object p0, p0, Lcom/android/bips/p2p/P2pMonitor;->mService:Lcom/android/bips/BuiltInPrintService;

    invoke-virtual {p0}, Lcom/android/bips/BuiltInPrintService;->getMainHandler()Landroid/os/Handler;

    move-result-object p0

    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance p1, Lcom/android/bips/p2p/P2pMonitor$$ExternalSyntheticLambda0;

    invoke-direct {p1, p2}, Lcom/android/bips/p2p/P2pMonitor$$ExternalSyntheticLambda0;-><init>(Lcom/android/bips/p2p/P2pConnectionListener;)V

    invoke-virtual {p0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 117
    :cond_0
    iget-object v0, p0, Lcom/android/bips/p2p/P2pMonitor;->mConnection:Lcom/android/bips/p2p/P2pConnectionProcedure;

    if-eqz v0, :cond_2

    iget-object v1, p1, Landroid/net/wifi/p2p/WifiP2pDevice;->deviceAddress:Ljava/lang/String;

    invoke-virtual {v0}, Lcom/android/bips/p2p/P2pConnectionProcedure;->getPeer()Landroid/net/wifi/p2p/WifiP2pDevice;

    move-result-object v0

    iget-object v0, v0, Landroid/net/wifi/p2p/WifiP2pDevice;->deviceAddress:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 119
    iget-object v0, p0, Lcom/android/bips/p2p/P2pMonitor;->mConnection:Lcom/android/bips/p2p/P2pConnectionProcedure;

    invoke-virtual {v0}, Lcom/android/bips/p2p/P2pConnectionProcedure;->getListenerCount()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    .line 121
    iget-object v0, p0, Lcom/android/bips/p2p/P2pMonitor;->mConnection:Lcom/android/bips/p2p/P2pConnectionProcedure;

    invoke-virtual {v0}, Lcom/android/bips/p2p/P2pConnectionProcedure;->close()V

    const/4 v0, 0x0

    .line 122
    iput-object v0, p0, Lcom/android/bips/p2p/P2pMonitor;->mConnection:Lcom/android/bips/p2p/P2pConnectionProcedure;

    goto :goto_0

    .line 125
    :cond_1
    iget-object p0, p0, Lcom/android/bips/p2p/P2pMonitor;->mService:Lcom/android/bips/BuiltInPrintService;

    invoke-virtual {p0}, Lcom/android/bips/BuiltInPrintService;->getMainHandler()Landroid/os/Handler;

    move-result-object p0

    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance p1, Lcom/android/bips/p2p/P2pMonitor$$ExternalSyntheticLambda0;

    invoke-direct {p1, p2}, Lcom/android/bips/p2p/P2pMonitor$$ExternalSyntheticLambda0;-><init>(Lcom/android/bips/p2p/P2pConnectionListener;)V

    invoke-virtual {p0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 131
    :cond_2
    :goto_0
    iget-object v0, p0, Lcom/android/bips/p2p/P2pMonitor;->mConnection:Lcom/android/bips/p2p/P2pConnectionProcedure;

    if-nez v0, :cond_3

    .line 133
    new-instance v0, Lcom/android/bips/p2p/P2pConnectionProcedure;

    iget-object v1, p0, Lcom/android/bips/p2p/P2pMonitor;->mService:Lcom/android/bips/BuiltInPrintService;

    iget-object v2, p0, Lcom/android/bips/p2p/P2pMonitor;->mP2pManager:Landroid/net/wifi/p2p/WifiP2pManager;

    new-instance v3, Lcom/android/bips/p2p/P2pMonitor$1;

    invoke-direct {v3, p0}, Lcom/android/bips/p2p/P2pMonitor$1;-><init>(Lcom/android/bips/p2p/P2pMonitor;)V

    invoke-direct {v0, v1, v2, p1, v3}, Lcom/android/bips/p2p/P2pConnectionProcedure;-><init>(Lcom/android/bips/BuiltInPrintService;Landroid/net/wifi/p2p/WifiP2pManager;Landroid/net/wifi/p2p/WifiP2pDevice;Lcom/android/bips/p2p/P2pConnectionListener;)V

    iput-object v0, p0, Lcom/android/bips/p2p/P2pMonitor;->mConnection:Lcom/android/bips/p2p/P2pConnectionProcedure;

    .line 150
    :cond_3
    iget-object p0, p0, Lcom/android/bips/p2p/P2pMonitor;->mConnection:Lcom/android/bips/p2p/P2pConnectionProcedure;

    invoke-virtual {p0, p2}, Lcom/android/bips/p2p/P2pConnectionProcedure;->addListener(Lcom/android/bips/p2p/P2pConnectionListener;)V

    return-void
.end method

.method public discover(Lcom/android/bips/p2p/P2pPeerListener;)V
    .locals 3

    .line 78
    iget-object v0, p0, Lcom/android/bips/p2p/P2pMonitor;->mP2pManager:Landroid/net/wifi/p2p/WifiP2pManager;

    if-nez v0, :cond_0

    return-void

    .line 81
    :cond_0
    iget-object v0, p0, Lcom/android/bips/p2p/P2pMonitor;->mPeerDiscovery:Lcom/android/bips/p2p/P2pDiscoveryProcedure;

    if-nez v0, :cond_1

    .line 82
    new-instance v0, Lcom/android/bips/p2p/P2pDiscoveryProcedure;

    iget-object v1, p0, Lcom/android/bips/p2p/P2pMonitor;->mService:Lcom/android/bips/BuiltInPrintService;

    iget-object v2, p0, Lcom/android/bips/p2p/P2pMonitor;->mP2pManager:Landroid/net/wifi/p2p/WifiP2pManager;

    invoke-direct {v0, v1, v2, p1}, Lcom/android/bips/p2p/P2pDiscoveryProcedure;-><init>(Lcom/android/bips/BuiltInPrintService;Landroid/net/wifi/p2p/WifiP2pManager;Lcom/android/bips/p2p/P2pPeerListener;)V

    iput-object v0, p0, Lcom/android/bips/p2p/P2pMonitor;->mPeerDiscovery:Lcom/android/bips/p2p/P2pDiscoveryProcedure;

    goto :goto_0

    .line 84
    :cond_1
    invoke-virtual {v0, p1}, Lcom/android/bips/p2p/P2pDiscoveryProcedure;->addListener(Lcom/android/bips/p2p/P2pPeerListener;)V

    :goto_0
    return-void
.end method

.method public getConnectedInterface()Ljava/lang/String;
    .locals 0

    .line 180
    iget-object p0, p0, Lcom/android/bips/p2p/P2pMonitor;->mConnectedInterface:Ljava/lang/String;

    return-object p0
.end method

.method getConnection()Lcom/android/bips/p2p/P2pConnectionProcedure;
    .locals 0

    .line 175
    iget-object p0, p0, Lcom/android/bips/p2p/P2pMonitor;->mConnection:Lcom/android/bips/p2p/P2pConnectionProcedure;

    return-object p0
.end method

.method public stopAll()V
    .locals 2

    .line 185
    iget-object v0, p0, Lcom/android/bips/p2p/P2pMonitor;->mConnection:Lcom/android/bips/p2p/P2pConnectionProcedure;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 186
    invoke-virtual {v0}, Lcom/android/bips/p2p/P2pConnectionProcedure;->close()V

    .line 187
    iput-object v1, p0, Lcom/android/bips/p2p/P2pMonitor;->mConnection:Lcom/android/bips/p2p/P2pConnectionProcedure;

    .line 188
    iput-object v1, p0, Lcom/android/bips/p2p/P2pMonitor;->mConnectedInterface:Ljava/lang/String;

    .line 190
    :cond_0
    iget-object v0, p0, Lcom/android/bips/p2p/P2pMonitor;->mPeerDiscovery:Lcom/android/bips/p2p/P2pDiscoveryProcedure;

    if-eqz v0, :cond_1

    .line 191
    invoke-virtual {v0}, Lcom/android/bips/p2p/P2pDiscoveryProcedure;->cancel()V

    .line 192
    iput-object v1, p0, Lcom/android/bips/p2p/P2pMonitor;->mPeerDiscovery:Lcom/android/bips/p2p/P2pDiscoveryProcedure;

    :cond_1
    return-void
.end method

.method stopConnect(Lcom/android/bips/p2p/P2pConnectionListener;)V
    .locals 1

    .line 158
    iget-object v0, p0, Lcom/android/bips/p2p/P2pMonitor;->mConnection:Lcom/android/bips/p2p/P2pConnectionProcedure;

    if-eqz v0, :cond_1

    invoke-virtual {v0, p1}, Lcom/android/bips/p2p/P2pConnectionProcedure;->hasListener(Lcom/android/bips/p2p/P2pConnectionListener;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 163
    :cond_0
    iget-object v0, p0, Lcom/android/bips/p2p/P2pMonitor;->mConnection:Lcom/android/bips/p2p/P2pConnectionProcedure;

    invoke-virtual {v0, p1}, Lcom/android/bips/p2p/P2pConnectionProcedure;->removeListener(Lcom/android/bips/p2p/P2pConnectionListener;)V

    .line 166
    iget-object p1, p0, Lcom/android/bips/p2p/P2pMonitor;->mConnection:Lcom/android/bips/p2p/P2pConnectionProcedure;

    invoke-virtual {p1}, Lcom/android/bips/p2p/P2pConnectionProcedure;->getListenerCount()I

    move-result p1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_1

    iget-object p1, p0, Lcom/android/bips/p2p/P2pMonitor;->mConnectedInterface:Ljava/lang/String;

    if-nez p1, :cond_1

    .line 168
    iget-object p1, p0, Lcom/android/bips/p2p/P2pMonitor;->mConnection:Lcom/android/bips/p2p/P2pConnectionProcedure;

    invoke-virtual {p1}, Lcom/android/bips/p2p/P2pConnectionProcedure;->close()V

    const/4 p1, 0x0

    .line 169
    iput-object p1, p0, Lcom/android/bips/p2p/P2pMonitor;->mConnection:Lcom/android/bips/p2p/P2pConnectionProcedure;

    :cond_1
    :goto_0
    return-void
.end method

.method public stopDiscover(Lcom/android/bips/p2p/P2pPeerListener;)V
    .locals 1

    .line 94
    iget-object v0, p0, Lcom/android/bips/p2p/P2pMonitor;->mPeerDiscovery:Lcom/android/bips/p2p/P2pDiscoveryProcedure;

    if-eqz v0, :cond_0

    .line 95
    invoke-virtual {v0, p1}, Lcom/android/bips/p2p/P2pDiscoveryProcedure;->removeListener(Lcom/android/bips/p2p/P2pPeerListener;)V

    .line 96
    iget-object p1, p0, Lcom/android/bips/p2p/P2pMonitor;->mPeerDiscovery:Lcom/android/bips/p2p/P2pDiscoveryProcedure;

    invoke-virtual {p1}, Lcom/android/bips/p2p/P2pDiscoveryProcedure;->getListeners()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 97
    iget-object p1, p0, Lcom/android/bips/p2p/P2pMonitor;->mPeerDiscovery:Lcom/android/bips/p2p/P2pDiscoveryProcedure;

    invoke-virtual {p1}, Lcom/android/bips/p2p/P2pDiscoveryProcedure;->cancel()V

    const/4 p1, 0x0

    .line 98
    iput-object p1, p0, Lcom/android/bips/p2p/P2pMonitor;->mPeerDiscovery:Lcom/android/bips/p2p/P2pDiscoveryProcedure;

    :cond_0
    return-void
.end method
