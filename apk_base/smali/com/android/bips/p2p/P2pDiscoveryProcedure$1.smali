.class Lcom/android/bips/p2p/P2pDiscoveryProcedure$1;
.super Landroid/content/BroadcastReceiver;
.source "P2pDiscoveryProcedure.java"


# instance fields
.field final synthetic this$0:Lcom/android/bips/p2p/P2pDiscoveryProcedure;


# direct methods
.method constructor <init>(Lcom/android/bips/p2p/P2pDiscoveryProcedure;)V
    .locals 0

    .line 65
    iput-object p1, p0, Lcom/android/bips/p2p/P2pDiscoveryProcedure$1;->this$0:Lcom/android/bips/p2p/P2pDiscoveryProcedure;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 2

    .line 68
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    .line 69
    const-string v0, "android.net.wifi.p2p.STATE_CHANGED"

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 70
    const-string p1, "wifi_p2p_state"

    const/4 v0, -0x1

    invoke-virtual {p2, p1, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    const/4 p2, 0x2

    if-ne p1, p2, :cond_1

    .line 74
    iget-object p1, p0, Lcom/android/bips/p2p/P2pDiscoveryProcedure$1;->this$0:Lcom/android/bips/p2p/P2pDiscoveryProcedure;

    invoke-static {p1}, Lcom/android/bips/p2p/P2pDiscoveryProcedure;->-$$Nest$fgetmP2pManager(Lcom/android/bips/p2p/P2pDiscoveryProcedure;)Landroid/net/wifi/p2p/WifiP2pManager;

    move-result-object p1

    iget-object p2, p0, Lcom/android/bips/p2p/P2pDiscoveryProcedure$1;->this$0:Lcom/android/bips/p2p/P2pDiscoveryProcedure;

    invoke-static {p2}, Lcom/android/bips/p2p/P2pDiscoveryProcedure;->-$$Nest$fgetmChannel(Lcom/android/bips/p2p/P2pDiscoveryProcedure;)Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    move-result-object p2

    invoke-virtual {p1, p2, v1}, Landroid/net/wifi/p2p/WifiP2pManager;->stopPeerDiscovery(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;)V

    .line 75
    iget-object p1, p0, Lcom/android/bips/p2p/P2pDiscoveryProcedure$1;->this$0:Lcom/android/bips/p2p/P2pDiscoveryProcedure;

    invoke-static {p1}, Lcom/android/bips/p2p/P2pDiscoveryProcedure;->-$$Nest$fgetmP2pManager(Lcom/android/bips/p2p/P2pDiscoveryProcedure;)Landroid/net/wifi/p2p/WifiP2pManager;

    move-result-object p1

    iget-object p0, p0, Lcom/android/bips/p2p/P2pDiscoveryProcedure$1;->this$0:Lcom/android/bips/p2p/P2pDiscoveryProcedure;

    invoke-static {p0}, Lcom/android/bips/p2p/P2pDiscoveryProcedure;->-$$Nest$fgetmChannel(Lcom/android/bips/p2p/P2pDiscoveryProcedure;)Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    move-result-object p0

    invoke-virtual {p1, p0, v1}, Landroid/net/wifi/p2p/WifiP2pManager;->discoverPeers(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;)V

    goto :goto_0

    .line 77
    :cond_0
    const-string v0, "android.net.wifi.p2p.PEERS_CHANGED"

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 78
    const-string p1, "wifiP2pDeviceList"

    invoke-virtual {p2, p1}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Landroid/net/wifi/p2p/WifiP2pDeviceList;

    .line 80
    invoke-virtual {p1}, Landroid/net/wifi/p2p/WifiP2pDeviceList;->getDeviceList()Ljava/util/Collection;

    move-result-object p1

    .line 81
    iget-object p2, p0, Lcom/android/bips/p2p/P2pDiscoveryProcedure$1;->this$0:Lcom/android/bips/p2p/P2pDiscoveryProcedure;

    invoke-static {p2, p1}, Lcom/android/bips/p2p/P2pDiscoveryProcedure;->-$$Nest$mupdatePeers(Lcom/android/bips/p2p/P2pDiscoveryProcedure;Ljava/util/Collection;)V

    .line 83
    invoke-interface {p1}, Ljava/util/Collection;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 85
    iget-object p1, p0, Lcom/android/bips/p2p/P2pDiscoveryProcedure$1;->this$0:Lcom/android/bips/p2p/P2pDiscoveryProcedure;

    invoke-static {p1}, Lcom/android/bips/p2p/P2pDiscoveryProcedure;->-$$Nest$fgetmP2pManager(Lcom/android/bips/p2p/P2pDiscoveryProcedure;)Landroid/net/wifi/p2p/WifiP2pManager;

    move-result-object p1

    iget-object p2, p0, Lcom/android/bips/p2p/P2pDiscoveryProcedure$1;->this$0:Lcom/android/bips/p2p/P2pDiscoveryProcedure;

    invoke-static {p2}, Lcom/android/bips/p2p/P2pDiscoveryProcedure;->-$$Nest$fgetmChannel(Lcom/android/bips/p2p/P2pDiscoveryProcedure;)Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    move-result-object p2

    invoke-virtual {p1, p2, v1}, Landroid/net/wifi/p2p/WifiP2pManager;->stopPeerDiscovery(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;)V

    .line 86
    iget-object p1, p0, Lcom/android/bips/p2p/P2pDiscoveryProcedure$1;->this$0:Lcom/android/bips/p2p/P2pDiscoveryProcedure;

    invoke-static {p1}, Lcom/android/bips/p2p/P2pDiscoveryProcedure;->-$$Nest$fgetmP2pManager(Lcom/android/bips/p2p/P2pDiscoveryProcedure;)Landroid/net/wifi/p2p/WifiP2pManager;

    move-result-object p1

    iget-object p0, p0, Lcom/android/bips/p2p/P2pDiscoveryProcedure$1;->this$0:Lcom/android/bips/p2p/P2pDiscoveryProcedure;

    invoke-static {p0}, Lcom/android/bips/p2p/P2pDiscoveryProcedure;->-$$Nest$fgetmChannel(Lcom/android/bips/p2p/P2pDiscoveryProcedure;)Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    move-result-object p0

    invoke-virtual {p1, p0, v1}, Landroid/net/wifi/p2p/WifiP2pManager;->discoverPeers(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;)V

    :cond_1
    :goto_0
    return-void
.end method
