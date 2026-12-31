.class Lcom/android/bips/p2p/P2pMonitor$1;
.super Ljava/lang/Object;
.source "P2pMonitor.java"

# interfaces
.implements Lcom/android/bips/p2p/P2pConnectionListener;


# instance fields
.field final synthetic this$0:Lcom/android/bips/p2p/P2pMonitor;


# direct methods
.method constructor <init>(Lcom/android/bips/p2p/P2pMonitor;)V
    .locals 0

    .line 134
    iput-object p1, p0, Lcom/android/bips/p2p/P2pMonitor$1;->this$0:Lcom/android/bips/p2p/P2pMonitor;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onConnectionClosed()V
    .locals 1

    .line 142
    iget-object p0, p0, Lcom/android/bips/p2p/P2pMonitor$1;->this$0:Lcom/android/bips/p2p/P2pMonitor;

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/android/bips/p2p/P2pMonitor;->-$$Nest$fputmConnectedInterface(Lcom/android/bips/p2p/P2pMonitor;Ljava/lang/String;)V

    return-void
.end method

.method public onConnectionDelayed(Z)V
    .locals 0

    .line 0
    return-void
.end method

.method public onConnectionOpen(Ljava/lang/String;Landroid/net/wifi/p2p/WifiP2pInfo;)V
    .locals 0

    .line 137
    iget-object p0, p0, Lcom/android/bips/p2p/P2pMonitor$1;->this$0:Lcom/android/bips/p2p/P2pMonitor;

    invoke-static {p0, p1}, Lcom/android/bips/p2p/P2pMonitor;->-$$Nest$fputmConnectedInterface(Lcom/android/bips/p2p/P2pMonitor;Ljava/lang/String;)V

    return-void
.end method
