.class public Lcom/android/bips/util/BroadcastMonitor;
.super Landroid/content/BroadcastReceiver;
.source "BroadcastMonitor.java"


# instance fields
.field mContext:Landroid/content/Context;

.field mReceiver:Landroid/content/BroadcastReceiver;


# direct methods
.method public varargs constructor <init>(Landroid/content/Context;Landroid/content/BroadcastReceiver;[Ljava/lang/String;)V
    .locals 4

    .line 37
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    .line 38
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 39
    array-length v1, p3

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, p3, v2

    .line 40
    invoke-virtual {v0, v3}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 42
    :cond_0
    iput-object p1, p0, Lcom/android/bips/util/BroadcastMonitor;->mContext:Landroid/content/Context;

    .line 43
    iput-object p2, p0, Lcom/android/bips/util/BroadcastMonitor;->mReceiver:Landroid/content/BroadcastReceiver;

    const/4 p2, 0x2

    .line 44
    invoke-virtual {p1, p0, v0, p2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    return-void
.end method


# virtual methods
.method public close()V
    .locals 2

    .line 49
    iget-object v0, p0, Lcom/android/bips/util/BroadcastMonitor;->mReceiver:Landroid/content/BroadcastReceiver;

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 50
    iput-object v0, p0, Lcom/android/bips/util/BroadcastMonitor;->mReceiver:Landroid/content/BroadcastReceiver;

    .line 54
    :try_start_0
    iget-object v0, p0, Lcom/android/bips/util/BroadcastMonitor;->mContext:Landroid/content/Context;

    invoke-virtual {v0, p0}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 56
    const-string v0, "BroadcastMonitor"

    const-string v1, "close: mContext.unregisterReceiver fail"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_0
    :goto_0
    return-void
.end method

.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 1

    .line 64
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/android/bips/util/BroadcastMonitor;->mReceiver:Landroid/content/BroadcastReceiver;

    if-eqz p0, :cond_0

    .line 65
    invoke-virtual {p0, p1, p2}, Landroid/content/BroadcastReceiver;->onReceive(Landroid/content/Context;Landroid/content/Intent;)V

    :cond_0
    return-void
.end method
