.class Lcom/android/bips/util/WifiMonitor$1;
.super Landroid/content/BroadcastReceiver;
.source "WifiMonitor.java"


# instance fields
.field final synthetic this$0:Lcom/android/bips/util/WifiMonitor;

.field final synthetic val$connectivityManager:Landroid/net/ConnectivityManager;


# direct methods
.method constructor <init>(Lcom/android/bips/util/WifiMonitor;Landroid/net/ConnectivityManager;)V
    .locals 0

    .line 56
    iput-object p1, p0, Lcom/android/bips/util/WifiMonitor$1;->this$0:Lcom/android/bips/util/WifiMonitor;

    iput-object p2, p0, Lcom/android/bips/util/WifiMonitor$1;->val$connectivityManager:Landroid/net/ConnectivityManager;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 0

    .line 59
    const-string p1, "android.net.conn.CONNECTIVITY_CHANGE"

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 60
    iget-object p1, p0, Lcom/android/bips/util/WifiMonitor$1;->val$connectivityManager:Landroid/net/ConnectivityManager;

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Landroid/net/ConnectivityManager;->getNetworkInfo(I)Landroid/net/NetworkInfo;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 62
    invoke-virtual {p1}, Landroid/net/NetworkInfo;->isConnected()Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    .line 63
    :goto_0
    iget-object p1, p0, Lcom/android/bips/util/WifiMonitor$1;->this$0:Lcom/android/bips/util/WifiMonitor;

    invoke-static {p1}, Lcom/android/bips/util/WifiMonitor;->-$$Nest$fgetmListener(Lcom/android/bips/util/WifiMonitor;)Lcom/android/bips/util/WifiMonitor$Listener;

    move-result-object p1

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/android/bips/util/WifiMonitor$1;->this$0:Lcom/android/bips/util/WifiMonitor;

    invoke-static {p1}, Lcom/android/bips/util/WifiMonitor;->-$$Nest$fgetmConnected(Lcom/android/bips/util/WifiMonitor;)Ljava/lang/Boolean;

    move-result-object p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/android/bips/util/WifiMonitor$1;->this$0:Lcom/android/bips/util/WifiMonitor;

    invoke-static {p1}, Lcom/android/bips/util/WifiMonitor;->-$$Nest$fgetmConnected(Lcom/android/bips/util/WifiMonitor;)Ljava/lang/Boolean;

    move-result-object p1

    .line 64
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eq p1, p2, :cond_2

    .line 65
    :cond_1
    iget-object p1, p0, Lcom/android/bips/util/WifiMonitor$1;->this$0:Lcom/android/bips/util/WifiMonitor;

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/android/bips/util/WifiMonitor;->-$$Nest$fputmConnected(Lcom/android/bips/util/WifiMonitor;Ljava/lang/Boolean;)V

    .line 66
    iget-object p1, p0, Lcom/android/bips/util/WifiMonitor$1;->this$0:Lcom/android/bips/util/WifiMonitor;

    invoke-static {p1}, Lcom/android/bips/util/WifiMonitor;->-$$Nest$fgetmListener(Lcom/android/bips/util/WifiMonitor;)Lcom/android/bips/util/WifiMonitor$Listener;

    move-result-object p1

    iget-object p0, p0, Lcom/android/bips/util/WifiMonitor$1;->this$0:Lcom/android/bips/util/WifiMonitor;

    invoke-static {p0}, Lcom/android/bips/util/WifiMonitor;->-$$Nest$fgetmConnected(Lcom/android/bips/util/WifiMonitor;)Ljava/lang/Boolean;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    invoke-interface {p1, p0}, Lcom/android/bips/util/WifiMonitor$Listener;->onConnectionStateChanged(Z)V

    :cond_2
    return-void
.end method
