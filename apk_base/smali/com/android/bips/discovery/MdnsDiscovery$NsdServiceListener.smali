.class abstract Lcom/android/bips/discovery/MdnsDiscovery$NsdServiceListener;
.super Ljava/lang/Object;
.source "MdnsDiscovery.java"

# interfaces
.implements Landroid/net/nsd/NsdManager$DiscoveryListener;


# instance fields
.field final synthetic this$0:Lcom/android/bips/discovery/MdnsDiscovery;


# direct methods
.method public static synthetic $r8$lambda$DXQzhjMHSNehP36aTRE81VpDQG4(Lcom/android/bips/discovery/MdnsDiscovery$NsdServiceListener;Landroid/net/nsd/NsdServiceInfo;)V
    .locals 0

    .line 0
    invoke-direct {p0, p1}, Lcom/android/bips/discovery/MdnsDiscovery$NsdServiceListener;->lambda$onServiceLost$1(Landroid/net/nsd/NsdServiceInfo;)V

    return-void
.end method

.method public static synthetic $r8$lambda$OaMHG8Y0MV9IXLlnXBcpMq7RcVU(Lcom/android/bips/discovery/MdnsDiscovery$NsdServiceListener;Landroid/net/nsd/NsdServiceInfo;)V
    .locals 0

    .line 0
    invoke-direct {p0, p1}, Lcom/android/bips/discovery/MdnsDiscovery$NsdServiceListener;->lambda$onServiceFound$0(Landroid/net/nsd/NsdServiceInfo;)V

    return-void
.end method

.method private constructor <init>(Lcom/android/bips/discovery/MdnsDiscovery;)V
    .locals 0

    .line 179
    iput-object p1, p0, Lcom/android/bips/discovery/MdnsDiscovery$NsdServiceListener;->this$0:Lcom/android/bips/discovery/MdnsDiscovery;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/bips/discovery/MdnsDiscovery;Lcom/android/bips/discovery/MdnsDiscovery$NsdServiceListener-IA;)V
    .locals 0

    .line 0
    invoke-direct {p0, p1}, Lcom/android/bips/discovery/MdnsDiscovery$NsdServiceListener;-><init>(Lcom/android/bips/discovery/MdnsDiscovery;)V

    return-void
.end method

.method private synthetic lambda$onServiceFound$0(Landroid/net/nsd/NsdServiceInfo;)V
    .locals 2

    .line 198
    iget-object v0, p0, Lcom/android/bips/discovery/MdnsDiscovery$NsdServiceListener;->this$0:Lcom/android/bips/discovery/MdnsDiscovery;

    invoke-static {v0}, Lcom/android/bips/discovery/MdnsDiscovery;->-$$Nest$fgetmResolvers(Lcom/android/bips/discovery/MdnsDiscovery;)Ljava/util/List;

    move-result-object v0

    new-instance v1, Lcom/android/bips/discovery/MdnsDiscovery$Resolver;

    iget-object p0, p0, Lcom/android/bips/discovery/MdnsDiscovery$NsdServiceListener;->this$0:Lcom/android/bips/discovery/MdnsDiscovery;

    invoke-direct {v1, p0, p1}, Lcom/android/bips/discovery/MdnsDiscovery$Resolver;-><init>(Lcom/android/bips/discovery/MdnsDiscovery;Landroid/net/nsd/NsdServiceInfo;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private synthetic lambda$onServiceLost$1(Landroid/net/nsd/NsdServiceInfo;)V
    .locals 4

    .line 207
    iget-object v0, p0, Lcom/android/bips/discovery/MdnsDiscovery$NsdServiceListener;->this$0:Lcom/android/bips/discovery/MdnsDiscovery;

    invoke-virtual {v0}, Lcom/android/bips/discovery/Discovery;->getPrinters()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/bips/discovery/DiscoveredPrinter;

    .line 208
    iget-object v2, v1, Lcom/android/bips/discovery/DiscoveredPrinter;->name:Ljava/lang/String;

    invoke-virtual {p1}, Landroid/net/nsd/NsdServiceInfo;->getServiceName()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 209
    iget-object p0, p0, Lcom/android/bips/discovery/MdnsDiscovery$NsdServiceListener;->this$0:Lcom/android/bips/discovery/MdnsDiscovery;

    invoke-virtual {v1}, Lcom/android/bips/discovery/DiscoveredPrinter;->getUri()Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/bips/discovery/Discovery;->printerLost(Landroid/net/Uri;)V

    :cond_1
    return-void
.end method


# virtual methods
.method public onDiscoveryStarted(Ljava/lang/String;)V
    .locals 0

    .line 0
    return-void
.end method

.method public onDiscoveryStopped(Ljava/lang/String;)V
    .locals 1

    .line 192
    iget-object p1, p0, Lcom/android/bips/discovery/MdnsDiscovery$NsdServiceListener;->this$0:Lcom/android/bips/discovery/MdnsDiscovery;

    invoke-virtual {p1}, Lcom/android/bips/discovery/Discovery;->getHandler()Landroid/os/Handler;

    move-result-object p1

    iget-object p0, p0, Lcom/android/bips/discovery/MdnsDiscovery$NsdServiceListener;->this$0:Lcom/android/bips/discovery/MdnsDiscovery;

    new-instance v0, Lcom/android/bips/discovery/MdnsDiscovery$NsdServiceListener$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/android/bips/discovery/MdnsDiscovery$NsdServiceListener$$ExternalSyntheticLambda1;-><init>(Lcom/android/bips/discovery/MdnsDiscovery;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onServiceFound(Landroid/net/nsd/NsdServiceInfo;)V
    .locals 2

    .line 198
    iget-object v0, p0, Lcom/android/bips/discovery/MdnsDiscovery$NsdServiceListener;->this$0:Lcom/android/bips/discovery/MdnsDiscovery;

    invoke-virtual {v0}, Lcom/android/bips/discovery/Discovery;->getHandler()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/android/bips/discovery/MdnsDiscovery$NsdServiceListener$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lcom/android/bips/discovery/MdnsDiscovery$NsdServiceListener$$ExternalSyntheticLambda0;-><init>(Lcom/android/bips/discovery/MdnsDiscovery$NsdServiceListener;Landroid/net/nsd/NsdServiceInfo;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onServiceLost(Landroid/net/nsd/NsdServiceInfo;)V
    .locals 2

    .line 206
    iget-object v0, p0, Lcom/android/bips/discovery/MdnsDiscovery$NsdServiceListener;->this$0:Lcom/android/bips/discovery/MdnsDiscovery;

    invoke-virtual {v0}, Lcom/android/bips/discovery/Discovery;->getHandler()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/android/bips/discovery/MdnsDiscovery$NsdServiceListener$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0, p1}, Lcom/android/bips/discovery/MdnsDiscovery$NsdServiceListener$$ExternalSyntheticLambda2;-><init>(Lcom/android/bips/discovery/MdnsDiscovery$NsdServiceListener;Landroid/net/nsd/NsdServiceInfo;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onStopDiscoveryFailed(Ljava/lang/String;I)V
    .locals 1

    .line 182
    invoke-static {}, Lcom/android/bips/discovery/MdnsDiscovery;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "onStopDiscoveryFailed: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
