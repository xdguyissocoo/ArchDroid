.class Lcom/android/bips/discovery/DelayedDiscovery$1;
.super Ljava/lang/Object;
.source "DelayedDiscovery.java"

# interfaces
.implements Lcom/android/bips/discovery/Discovery$Listener;


# instance fields
.field final synthetic this$0:Lcom/android/bips/discovery/DelayedDiscovery;

.field final synthetic val$findDelay:I


# direct methods
.method public static synthetic $r8$lambda$qv5yhLZEEUOSH80qDJu3Ttvbm5A(Lcom/android/bips/discovery/DelayedDiscovery$1;Lcom/android/bips/discovery/DiscoveredPrinter;)V
    .locals 0

    .line 0
    invoke-direct {p0, p1}, Lcom/android/bips/discovery/DelayedDiscovery$1;->lambda$onPrinterFound$0(Lcom/android/bips/discovery/DiscoveredPrinter;)V

    return-void
.end method

.method constructor <init>(Lcom/android/bips/discovery/DelayedDiscovery;I)V
    .locals 0

    .line 52
    iput-object p1, p0, Lcom/android/bips/discovery/DelayedDiscovery$1;->this$0:Lcom/android/bips/discovery/DelayedDiscovery;

    iput p2, p0, Lcom/android/bips/discovery/DelayedDiscovery$1;->val$findDelay:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private synthetic lambda$onPrinterFound$0(Lcom/android/bips/discovery/DiscoveredPrinter;)V
    .locals 1

    .line 63
    iget-object v0, p0, Lcom/android/bips/discovery/DelayedDiscovery$1;->this$0:Lcom/android/bips/discovery/DelayedDiscovery;

    invoke-static {v0}, Lcom/android/bips/discovery/DelayedDiscovery;->-$$Nest$fgetmPending(Lcom/android/bips/discovery/DelayedDiscovery;)Ljava/util/Map;

    move-result-object v0

    invoke-virtual {p1}, Lcom/android/bips/discovery/DiscoveredPrinter;->getUri()Landroid/net/Uri;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/bips/discovery/DiscoveredPrinter;

    if-eqz p1, :cond_0

    .line 66
    iget-object p0, p0, Lcom/android/bips/discovery/DelayedDiscovery$1;->this$0:Lcom/android/bips/discovery/DelayedDiscovery;

    invoke-virtual {p0, p1}, Lcom/android/bips/discovery/Discovery;->printerFound(Lcom/android/bips/discovery/DiscoveredPrinter;)V

    :cond_0
    return-void
.end method


# virtual methods
.method public onPrinterFound(Lcom/android/bips/discovery/DiscoveredPrinter;)V
    .locals 2

    .line 55
    iget v0, p0, Lcom/android/bips/discovery/DelayedDiscovery$1;->val$findDelay:I

    if-gtz v0, :cond_0

    .line 56
    iget-object p0, p0, Lcom/android/bips/discovery/DelayedDiscovery$1;->this$0:Lcom/android/bips/discovery/DelayedDiscovery;

    invoke-virtual {p0, p1}, Lcom/android/bips/discovery/Discovery;->printerFound(Lcom/android/bips/discovery/DiscoveredPrinter;)V

    return-void

    .line 60
    :cond_0
    iget-object v0, p0, Lcom/android/bips/discovery/DelayedDiscovery$1;->this$0:Lcom/android/bips/discovery/DelayedDiscovery;

    invoke-static {v0}, Lcom/android/bips/discovery/DelayedDiscovery;->-$$Nest$fgetmPending(Lcom/android/bips/discovery/DelayedDiscovery;)Ljava/util/Map;

    move-result-object v0

    invoke-virtual {p1}, Lcom/android/bips/discovery/DiscoveredPrinter;->getUri()Landroid/net/Uri;

    move-result-object v1

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/bips/discovery/DiscoveredPrinter;

    if-nez v0, :cond_1

    .line 62
    iget-object v0, p0, Lcom/android/bips/discovery/DelayedDiscovery$1;->this$0:Lcom/android/bips/discovery/DelayedDiscovery;

    invoke-virtual {v0}, Lcom/android/bips/discovery/Discovery;->getHandler()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/android/bips/discovery/DelayedDiscovery$1$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lcom/android/bips/discovery/DelayedDiscovery$1$$ExternalSyntheticLambda0;-><init>(Lcom/android/bips/discovery/DelayedDiscovery$1;Lcom/android/bips/discovery/DiscoveredPrinter;)V

    iget p0, p0, Lcom/android/bips/discovery/DelayedDiscovery$1;->val$findDelay:I

    int-to-long p0, p0

    invoke-virtual {v0, v1, p0, p1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_1
    return-void
.end method

.method public onPrinterLost(Lcom/android/bips/discovery/DiscoveredPrinter;)V
    .locals 2

    .line 74
    iget-object v0, p0, Lcom/android/bips/discovery/DelayedDiscovery$1;->this$0:Lcom/android/bips/discovery/DelayedDiscovery;

    invoke-static {v0}, Lcom/android/bips/discovery/DelayedDiscovery;->-$$Nest$fgetmPending(Lcom/android/bips/discovery/DelayedDiscovery;)Ljava/util/Map;

    move-result-object v0

    invoke-virtual {p1}, Lcom/android/bips/discovery/DiscoveredPrinter;->getUri()Landroid/net/Uri;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 75
    iget-object p0, p0, Lcom/android/bips/discovery/DelayedDiscovery$1;->this$0:Lcom/android/bips/discovery/DelayedDiscovery;

    invoke-virtual {p1}, Lcom/android/bips/discovery/DiscoveredPrinter;->getUri()Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/bips/discovery/Discovery;->printerLost(Landroid/net/Uri;)V

    return-void
.end method
