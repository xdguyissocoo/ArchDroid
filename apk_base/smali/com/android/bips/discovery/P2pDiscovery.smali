.class public Lcom/android/bips/discovery/P2pDiscovery;
.super Lcom/android/bips/discovery/SavedDiscovery;
.source "P2pDiscovery.java"

# interfaces
.implements Lcom/android/bips/p2p/P2pPeerListener;


# instance fields
.field private mDiscoveringPeers:Z

.field private mP2pPermissionRequest:Lcom/android/bips/P2pPermissionManager$P2pPermissionRequest;


# direct methods
.method public static synthetic $r8$lambda$MGWXjtKAalPtNxatv5IfrQ3GH9I(Lcom/android/bips/discovery/P2pDiscovery;Z)V
    .locals 0

    .line 0
    invoke-direct {p0, p1}, Lcom/android/bips/discovery/P2pDiscovery;->lambda$startPeerDiscovery$0(Z)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 0

    .line 0
    return-void
.end method

.method public constructor <init>(Lcom/android/bips/BuiltInPrintService;)V
    .locals 0

    .line 39
    invoke-direct {p0, p1}, Lcom/android/bips/discovery/SavedDiscovery;-><init>(Lcom/android/bips/BuiltInPrintService;)V

    const/4 p1, 0x0

    .line 35
    iput-boolean p1, p0, Lcom/android/bips/discovery/P2pDiscovery;->mDiscoveringPeers:Z

    return-void
.end method

.method private synthetic lambda$startPeerDiscovery$0(Z)V
    .locals 0

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    .line 87
    iput-boolean p1, p0, Lcom/android/bips/discovery/P2pDiscovery;->mDiscoveringPeers:Z

    .line 88
    invoke-virtual {p0}, Lcom/android/bips/discovery/Discovery;->getPrintService()Lcom/android/bips/BuiltInPrintService;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/bips/BuiltInPrintService;->getP2pMonitor()Lcom/android/bips/p2p/P2pMonitor;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/android/bips/p2p/P2pMonitor;->discover(Lcom/android/bips/p2p/P2pPeerListener;)V

    :cond_0
    const/4 p1, 0x0

    .line 90
    iput-object p1, p0, Lcom/android/bips/discovery/P2pDiscovery;->mP2pPermissionRequest:Lcom/android/bips/P2pPermissionManager$P2pPermissionRequest;

    return-void
.end method

.method private startPeerDiscovery()V
    .locals 3

    .line 79
    iget-boolean v0, p0, Lcom/android/bips/discovery/P2pDiscovery;->mDiscoveringPeers:Z

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/android/bips/discovery/SavedDiscovery;->getSavedPrinters()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 84
    :cond_0
    invoke-virtual {p0}, Lcom/android/bips/discovery/Discovery;->getPrintService()Lcom/android/bips/BuiltInPrintService;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/bips/BuiltInPrintService;->getP2pPermissionManager()Lcom/android/bips/P2pPermissionManager;

    move-result-object v0

    .line 85
    new-instance v1, Lcom/android/bips/discovery/P2pDiscovery$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/android/bips/discovery/P2pDiscovery$$ExternalSyntheticLambda0;-><init>(Lcom/android/bips/discovery/P2pDiscovery;)V

    const/4 v2, 0x1

    invoke-virtual {v0, v2, v1}, Lcom/android/bips/P2pPermissionManager;->request(ZLcom/android/bips/P2pPermissionManager$P2pPermissionListener;)Lcom/android/bips/P2pPermissionManager$P2pPermissionRequest;

    move-result-object v0

    iput-object v0, p0, Lcom/android/bips/discovery/P2pDiscovery;->mP2pPermissionRequest:Lcom/android/bips/P2pPermissionManager$P2pPermissionRequest;

    :cond_1
    :goto_0
    return-void
.end method

.method public static toPath(Landroid/net/wifi/p2p/WifiP2pDevice;)Landroid/net/Uri;
    .locals 3

    .line 54
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "p2p://"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Landroid/net/wifi/p2p/WifiP2pDevice;->deviceAddress:Ljava/lang/String;

    const-string v1, ":"

    const-string v2, "-"

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p0

    return-object p0
.end method

.method public static toPrinter(Landroid/net/wifi/p2p/WifiP2pDevice;)Lcom/android/bips/discovery/DiscoveredPrinter;
    .locals 3

    .line 44
    invoke-static {p0}, Lcom/android/bips/discovery/P2pDiscovery;->toPath(Landroid/net/wifi/p2p/WifiP2pDevice;)Landroid/net/Uri;

    move-result-object v0

    .line 45
    iget-object v1, p0, Landroid/net/wifi/p2p/WifiP2pDevice;->deviceName:Ljava/lang/String;

    .line 46
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 47
    iget-object v1, p0, Landroid/net/wifi/p2p/WifiP2pDevice;->deviceAddress:Ljava/lang/String;

    .line 49
    :cond_0
    new-instance p0, Lcom/android/bips/discovery/DiscoveredPrinter;

    const/4 v2, 0x0

    invoke-direct {p0, v0, v1, v0, v2}, Lcom/android/bips/discovery/DiscoveredPrinter;-><init>(Landroid/net/Uri;Ljava/lang/String;Landroid/net/Uri;Ljava/lang/String;)V

    return-object p0
.end method


# virtual methods
.method public addValidPrinter(Lcom/android/bips/discovery/DiscoveredPrinter;)V
    .locals 1

    .line 116
    invoke-virtual {p0, p1}, Lcom/android/bips/discovery/SavedDiscovery;->addSavedPrinter(Lcom/android/bips/discovery/DiscoveredPrinter;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 117
    invoke-virtual {p0, p1}, Lcom/android/bips/discovery/Discovery;->printerFound(Lcom/android/bips/discovery/DiscoveredPrinter;)V

    .line 118
    invoke-virtual {p0}, Lcom/android/bips/discovery/Discovery;->isStarted()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 119
    invoke-direct {p0}, Lcom/android/bips/discovery/P2pDiscovery;->startPeerDiscovery()V

    :cond_0
    return-void
.end method

.method public onPeerFound(Landroid/net/wifi/p2p/WifiP2pDevice;)V
    .locals 4

    .line 96
    invoke-static {p1}, Lcom/android/bips/discovery/P2pDiscovery;->toPrinter(Landroid/net/wifi/p2p/WifiP2pDevice;)Lcom/android/bips/discovery/DiscoveredPrinter;

    move-result-object p1

    .line 100
    invoke-virtual {p0}, Lcom/android/bips/discovery/SavedDiscovery;->getSavedPrinters()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/bips/discovery/DiscoveredPrinter;

    .line 101
    iget-object v2, v1, Lcom/android/bips/discovery/DiscoveredPrinter;->path:Landroid/net/Uri;

    iget-object v3, p1, Lcom/android/bips/discovery/DiscoveredPrinter;->path:Landroid/net/Uri;

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 102
    invoke-virtual {p0, v1}, Lcom/android/bips/discovery/Discovery;->printerFound(Lcom/android/bips/discovery/DiscoveredPrinter;)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method public onPeerLost(Landroid/net/wifi/p2p/WifiP2pDevice;)V
    .locals 0

    .line 109
    invoke-static {p1}, Lcom/android/bips/discovery/P2pDiscovery;->toPrinter(Landroid/net/wifi/p2p/WifiP2pDevice;)Lcom/android/bips/discovery/DiscoveredPrinter;

    move-result-object p1

    .line 111
    invoke-virtual {p1}, Lcom/android/bips/discovery/DiscoveredPrinter;->getUri()Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/bips/discovery/Discovery;->printerLost(Landroid/net/Uri;)V

    return-void
.end method

.method onStart()V
    .locals 0

    .line 60
    invoke-direct {p0}, Lcom/android/bips/discovery/P2pDiscovery;->startPeerDiscovery()V

    return-void
.end method

.method onStop()V
    .locals 1

    .line 66
    iget-object v0, p0, Lcom/android/bips/discovery/P2pDiscovery;->mP2pPermissionRequest:Lcom/android/bips/P2pPermissionManager$P2pPermissionRequest;

    if-eqz v0, :cond_0

    .line 67
    invoke-interface {v0}, Lcom/android/bips/P2pPermissionManager$P2pPermissionRequest;->close()V

    const/4 v0, 0x0

    .line 68
    iput-object v0, p0, Lcom/android/bips/discovery/P2pDiscovery;->mP2pPermissionRequest:Lcom/android/bips/P2pPermissionManager$P2pPermissionRequest;

    .line 70
    :cond_0
    iget-boolean v0, p0, Lcom/android/bips/discovery/P2pDiscovery;->mDiscoveringPeers:Z

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    .line 71
    iput-boolean v0, p0, Lcom/android/bips/discovery/P2pDiscovery;->mDiscoveringPeers:Z

    .line 72
    invoke-virtual {p0}, Lcom/android/bips/discovery/Discovery;->getPrintService()Lcom/android/bips/BuiltInPrintService;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/bips/BuiltInPrintService;->getP2pMonitor()Lcom/android/bips/p2p/P2pMonitor;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/android/bips/p2p/P2pMonitor;->stopDiscover(Lcom/android/bips/p2p/P2pPeerListener;)V

    .line 73
    invoke-virtual {p0}, Lcom/android/bips/discovery/Discovery;->allPrintersLost()V

    :cond_1
    return-void
.end method
