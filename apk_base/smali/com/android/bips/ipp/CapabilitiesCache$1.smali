.class Lcom/android/bips/ipp/CapabilitiesCache$1;
.super Landroid/content/BroadcastReceiver;
.source "CapabilitiesCache.java"


# instance fields
.field final synthetic this$0:Lcom/android/bips/ipp/CapabilitiesCache;


# direct methods
.method constructor <init>(Lcom/android/bips/ipp/CapabilitiesCache;)V
    .locals 0

    .line 90
    iput-object p1, p0, Lcom/android/bips/ipp/CapabilitiesCache$1;->this$0:Lcom/android/bips/ipp/CapabilitiesCache;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 1

    .line 93
    const-string p1, "networkInfo"

    invoke-virtual {p2, p1}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Landroid/net/NetworkInfo;

    .line 94
    invoke-virtual {p1}, Landroid/net/NetworkInfo;->isConnected()Z

    move-result p1

    if-nez p1, :cond_1

    .line 97
    iget-object p1, p0, Lcom/android/bips/ipp/CapabilitiesCache$1;->this$0:Lcom/android/bips/ipp/CapabilitiesCache;

    invoke-static {p1}, Lcom/android/bips/ipp/CapabilitiesCache;->-$$Nest$fgetmToEvictP2p(Lcom/android/bips/ipp/CapabilitiesCache;)Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/net/Uri;

    .line 98
    iget-object v0, p0, Lcom/android/bips/ipp/CapabilitiesCache$1;->this$0:Lcom/android/bips/ipp/CapabilitiesCache;

    invoke-static {v0}, Lcom/android/bips/ipp/CapabilitiesCache;->-$$Nest$fgetmCache(Lcom/android/bips/ipp/CapabilitiesCache;)Landroid/util/LruCache;

    move-result-object v0

    invoke-virtual {v0, p2}, Landroid/util/LruCache;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 100
    :cond_0
    iget-object p0, p0, Lcom/android/bips/ipp/CapabilitiesCache$1;->this$0:Lcom/android/bips/ipp/CapabilitiesCache;

    invoke-static {p0}, Lcom/android/bips/ipp/CapabilitiesCache;->-$$Nest$fgetmToEvictP2p(Lcom/android/bips/ipp/CapabilitiesCache;)Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->clear()V

    :cond_1
    return-void
.end method
