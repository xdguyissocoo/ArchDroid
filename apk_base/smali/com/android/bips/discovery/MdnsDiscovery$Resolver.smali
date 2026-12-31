.class Lcom/android/bips/discovery/MdnsDiscovery$Resolver;
.super Ljava/lang/Object;
.source "MdnsDiscovery.java"

# interfaces
.implements Landroid/net/nsd/NsdManager$ResolveListener;


# instance fields
.field private final mResolveAttempt:Lcom/android/bips/discovery/NsdResolveQueue$NsdResolveRequest;

.field final synthetic this$0:Lcom/android/bips/discovery/MdnsDiscovery;


# direct methods
.method constructor <init>(Lcom/android/bips/discovery/MdnsDiscovery;Landroid/net/nsd/NsdServiceInfo;)V
    .locals 0

    .line 223
    iput-object p1, p0, Lcom/android/bips/discovery/MdnsDiscovery$Resolver;->this$0:Lcom/android/bips/discovery/MdnsDiscovery;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 224
    invoke-static {p1}, Lcom/android/bips/discovery/MdnsDiscovery;->-$$Nest$fgetmNsdResolveQueue(Lcom/android/bips/discovery/MdnsDiscovery;)Lcom/android/bips/discovery/NsdResolveQueue;

    move-result-object p1

    invoke-virtual {p1, p2, p0}, Lcom/android/bips/discovery/NsdResolveQueue;->resolve(Landroid/net/nsd/NsdServiceInfo;Landroid/net/nsd/NsdManager$ResolveListener;)Lcom/android/bips/discovery/NsdResolveQueue$NsdResolveRequest;

    move-result-object p1

    iput-object p1, p0, Lcom/android/bips/discovery/MdnsDiscovery$Resolver;->mResolveAttempt:Lcom/android/bips/discovery/NsdResolveQueue$NsdResolveRequest;

    return-void
.end method


# virtual methods
.method cancel()V
    .locals 0

    .line 248
    iget-object p0, p0, Lcom/android/bips/discovery/MdnsDiscovery$Resolver;->mResolveAttempt:Lcom/android/bips/discovery/NsdResolveQueue$NsdResolveRequest;

    invoke-virtual {p0}, Lcom/android/bips/discovery/NsdResolveQueue$NsdResolveRequest;->cancel()V

    return-void
.end method

.method public onResolveFailed(Landroid/net/nsd/NsdServiceInfo;I)V
    .locals 0

    .line 229
    iget-object p1, p0, Lcom/android/bips/discovery/MdnsDiscovery$Resolver;->this$0:Lcom/android/bips/discovery/MdnsDiscovery;

    invoke-static {p1}, Lcom/android/bips/discovery/MdnsDiscovery;->-$$Nest$fgetmResolvers(Lcom/android/bips/discovery/MdnsDiscovery;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1, p0}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public onServiceResolved(Landroid/net/nsd/NsdServiceInfo;)V
    .locals 1

    .line 234
    iget-object v0, p0, Lcom/android/bips/discovery/MdnsDiscovery$Resolver;->this$0:Lcom/android/bips/discovery/MdnsDiscovery;

    invoke-static {v0}, Lcom/android/bips/discovery/MdnsDiscovery;->-$$Nest$fgetmResolvers(Lcom/android/bips/discovery/MdnsDiscovery;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p0}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 235
    iget-object v0, p0, Lcom/android/bips/discovery/MdnsDiscovery$Resolver;->this$0:Lcom/android/bips/discovery/MdnsDiscovery;

    invoke-virtual {v0}, Lcom/android/bips/discovery/Discovery;->isStarted()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 239
    :cond_0
    invoke-static {p1}, Lcom/android/bips/discovery/MdnsDiscovery;->-$$Nest$smtoNetworkPrinter(Landroid/net/nsd/NsdServiceInfo;)Lcom/android/bips/discovery/DiscoveredPrinter;

    move-result-object p1

    if-nez p1, :cond_1

    return-void

    .line 244
    :cond_1
    iget-object p0, p0, Lcom/android/bips/discovery/MdnsDiscovery$Resolver;->this$0:Lcom/android/bips/discovery/MdnsDiscovery;

    invoke-virtual {p0, p1}, Lcom/android/bips/discovery/Discovery;->printerFound(Lcom/android/bips/discovery/DiscoveredPrinter;)V

    return-void
.end method
