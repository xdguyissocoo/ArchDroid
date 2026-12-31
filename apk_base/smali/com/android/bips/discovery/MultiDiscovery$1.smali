.class Lcom/android/bips/discovery/MultiDiscovery$1;
.super Ljava/lang/Object;
.source "MultiDiscovery.java"

# interfaces
.implements Lcom/android/bips/discovery/Discovery$Listener;


# instance fields
.field final synthetic this$0:Lcom/android/bips/discovery/MultiDiscovery;


# direct methods
.method constructor <init>(Lcom/android/bips/discovery/MultiDiscovery;)V
    .locals 0

    .line 44
    iput-object p1, p0, Lcom/android/bips/discovery/MultiDiscovery$1;->this$0:Lcom/android/bips/discovery/MultiDiscovery;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPrinterFound(Lcom/android/bips/discovery/DiscoveredPrinter;)V
    .locals 0

    .line 47
    iget-object p0, p0, Lcom/android/bips/discovery/MultiDiscovery$1;->this$0:Lcom/android/bips/discovery/MultiDiscovery;

    invoke-virtual {p1}, Lcom/android/bips/discovery/DiscoveredPrinter;->getUri()Landroid/net/Uri;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/android/bips/discovery/MultiDiscovery;->-$$Nest$mmerged(Lcom/android/bips/discovery/MultiDiscovery;Landroid/net/Uri;)Lcom/android/bips/discovery/DiscoveredPrinter;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/bips/discovery/Discovery;->printerFound(Lcom/android/bips/discovery/DiscoveredPrinter;)V

    return-void
.end method

.method public onPrinterLost(Lcom/android/bips/discovery/DiscoveredPrinter;)V
    .locals 2

    .line 53
    iget-object v0, p0, Lcom/android/bips/discovery/MultiDiscovery$1;->this$0:Lcom/android/bips/discovery/MultiDiscovery;

    invoke-virtual {p1}, Lcom/android/bips/discovery/DiscoveredPrinter;->getUri()Landroid/net/Uri;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/android/bips/discovery/MultiDiscovery;->-$$Nest$mmerged(Lcom/android/bips/discovery/MultiDiscovery;Landroid/net/Uri;)Lcom/android/bips/discovery/DiscoveredPrinter;

    move-result-object v0

    if-nez v0, :cond_0

    .line 55
    iget-object p0, p0, Lcom/android/bips/discovery/MultiDiscovery$1;->this$0:Lcom/android/bips/discovery/MultiDiscovery;

    invoke-virtual {p1}, Lcom/android/bips/discovery/DiscoveredPrinter;->getUri()Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/bips/discovery/Discovery;->printerLost(Landroid/net/Uri;)V

    goto :goto_0

    .line 57
    :cond_0
    iget-object p0, p0, Lcom/android/bips/discovery/MultiDiscovery$1;->this$0:Lcom/android/bips/discovery/MultiDiscovery;

    invoke-virtual {p0, v0}, Lcom/android/bips/discovery/Discovery;->printerFound(Lcom/android/bips/discovery/DiscoveredPrinter;)V

    :goto_0
    return-void
.end method
