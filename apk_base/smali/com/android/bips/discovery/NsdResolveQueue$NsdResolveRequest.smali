.class Lcom/android/bips/discovery/NsdResolveQueue$NsdResolveRequest;
.super Ljava/lang/Object;
.source "NsdResolveQueue.java"

# interfaces
.implements Landroid/net/nsd/NsdManager$ResolveListener;


# instance fields
.field private final mListener:Landroid/net/nsd/NsdManager$ResolveListener;

.field private final mNsdManager:Landroid/net/nsd/NsdManager;

.field private final mServiceInfo:Landroid/net/nsd/NsdServiceInfo;

.field private mStartTime:J

.field final synthetic this$0:Lcom/android/bips/discovery/NsdResolveQueue;


# direct methods
.method public static synthetic $r8$lambda$rvJ3icQPb2UoRupDYDIMurcgZBo(Lcom/android/bips/discovery/NsdResolveQueue$NsdResolveRequest;Landroid/net/nsd/NsdServiceInfo;)V
    .locals 0

    .line 0
    invoke-direct {p0, p1}, Lcom/android/bips/discovery/NsdResolveQueue$NsdResolveRequest;->lambda$onServiceResolved$1(Landroid/net/nsd/NsdServiceInfo;)V

    return-void
.end method

.method public static synthetic $r8$lambda$vc_N61Brr1tQbon-Q2awdAh_p-8(Lcom/android/bips/discovery/NsdResolveQueue$NsdResolveRequest;Landroid/net/nsd/NsdServiceInfo;I)V
    .locals 0

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/bips/discovery/NsdResolveQueue$NsdResolveRequest;->lambda$onResolveFailed$0(Landroid/net/nsd/NsdServiceInfo;I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mstart(Lcom/android/bips/discovery/NsdResolveQueue$NsdResolveRequest;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Lcom/android/bips/discovery/NsdResolveQueue$NsdResolveRequest;->start()V

    return-void
.end method

.method private constructor <init>(Lcom/android/bips/discovery/NsdResolveQueue;Landroid/net/nsd/NsdManager;Landroid/net/nsd/NsdServiceInfo;Landroid/net/nsd/NsdManager$ResolveListener;)V
    .locals 0

    .line 90
    iput-object p1, p0, Lcom/android/bips/discovery/NsdResolveQueue$NsdResolveRequest;->this$0:Lcom/android/bips/discovery/NsdResolveQueue;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 91
    iput-object p2, p0, Lcom/android/bips/discovery/NsdResolveQueue$NsdResolveRequest;->mNsdManager:Landroid/net/nsd/NsdManager;

    .line 92
    iput-object p3, p0, Lcom/android/bips/discovery/NsdResolveQueue$NsdResolveRequest;->mServiceInfo:Landroid/net/nsd/NsdServiceInfo;

    .line 93
    iput-object p4, p0, Lcom/android/bips/discovery/NsdResolveQueue$NsdResolveRequest;->mListener:Landroid/net/nsd/NsdManager$ResolveListener;

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/bips/discovery/NsdResolveQueue;Landroid/net/nsd/NsdManager;Landroid/net/nsd/NsdServiceInfo;Landroid/net/nsd/NsdManager$ResolveListener;Lcom/android/bips/discovery/NsdResolveQueue$NsdResolveRequest-IA;)V
    .locals 0

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/bips/discovery/NsdResolveQueue$NsdResolveRequest;-><init>(Lcom/android/bips/discovery/NsdResolveQueue;Landroid/net/nsd/NsdManager;Landroid/net/nsd/NsdServiceInfo;Landroid/net/nsd/NsdManager$ResolveListener;)V

    return-void
.end method

.method private synthetic lambda$onResolveFailed$0(Landroid/net/nsd/NsdServiceInfo;I)V
    .locals 1

    .line 116
    iget-object v0, p0, Lcom/android/bips/discovery/NsdResolveQueue$NsdResolveRequest;->mListener:Landroid/net/nsd/NsdManager$ResolveListener;

    invoke-interface {v0, p1, p2}, Landroid/net/nsd/NsdManager$ResolveListener;->onResolveFailed(Landroid/net/nsd/NsdServiceInfo;I)V

    .line 117
    iget-object p1, p0, Lcom/android/bips/discovery/NsdResolveQueue$NsdResolveRequest;->this$0:Lcom/android/bips/discovery/NsdResolveQueue;

    invoke-static {p1}, Lcom/android/bips/discovery/NsdResolveQueue;->-$$Nest$fgetmResolveRequests(Lcom/android/bips/discovery/NsdResolveQueue;)Ljava/util/LinkedList;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/LinkedList;->pop()Ljava/lang/Object;

    .line 118
    iget-object p0, p0, Lcom/android/bips/discovery/NsdResolveQueue$NsdResolveRequest;->this$0:Lcom/android/bips/discovery/NsdResolveQueue;

    invoke-static {p0}, Lcom/android/bips/discovery/NsdResolveQueue;->-$$Nest$mresolveNextRequest(Lcom/android/bips/discovery/NsdResolveQueue;)V

    return-void
.end method

.method private synthetic lambda$onServiceResolved$1(Landroid/net/nsd/NsdServiceInfo;)V
    .locals 1

    .line 129
    iget-object v0, p0, Lcom/android/bips/discovery/NsdResolveQueue$NsdResolveRequest;->mListener:Landroid/net/nsd/NsdManager$ResolveListener;

    invoke-interface {v0, p1}, Landroid/net/nsd/NsdManager$ResolveListener;->onServiceResolved(Landroid/net/nsd/NsdServiceInfo;)V

    .line 130
    iget-object p1, p0, Lcom/android/bips/discovery/NsdResolveQueue$NsdResolveRequest;->this$0:Lcom/android/bips/discovery/NsdResolveQueue;

    invoke-static {p1}, Lcom/android/bips/discovery/NsdResolveQueue;->-$$Nest$fgetmResolveRequests(Lcom/android/bips/discovery/NsdResolveQueue;)Ljava/util/LinkedList;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/LinkedList;->pop()Ljava/lang/Object;

    .line 131
    iget-object p0, p0, Lcom/android/bips/discovery/NsdResolveQueue$NsdResolveRequest;->this$0:Lcom/android/bips/discovery/NsdResolveQueue;

    invoke-static {p0}, Lcom/android/bips/discovery/NsdResolveQueue;->-$$Nest$mresolveNextRequest(Lcom/android/bips/discovery/NsdResolveQueue;)V

    return-void
.end method

.method private start()V
    .locals 2

    .line 97
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/bips/discovery/NsdResolveQueue$NsdResolveRequest;->mStartTime:J

    .line 99
    iget-object v0, p0, Lcom/android/bips/discovery/NsdResolveQueue$NsdResolveRequest;->mNsdManager:Landroid/net/nsd/NsdManager;

    iget-object v1, p0, Lcom/android/bips/discovery/NsdResolveQueue$NsdResolveRequest;->mServiceInfo:Landroid/net/nsd/NsdServiceInfo;

    invoke-virtual {v0, v1, p0}, Landroid/net/nsd/NsdManager;->resolveService(Landroid/net/nsd/NsdServiceInfo;Landroid/net/nsd/NsdManager$ResolveListener;)V

    return-void
.end method


# virtual methods
.method cancel()V
    .locals 2

    .line 104
    iget-object v0, p0, Lcom/android/bips/discovery/NsdResolveQueue$NsdResolveRequest;->this$0:Lcom/android/bips/discovery/NsdResolveQueue;

    invoke-static {v0}, Lcom/android/bips/discovery/NsdResolveQueue;->-$$Nest$fgetmResolveRequests(Lcom/android/bips/discovery/NsdResolveQueue;)Ljava/util/LinkedList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/LinkedList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/android/bips/discovery/NsdResolveQueue$NsdResolveRequest;->this$0:Lcom/android/bips/discovery/NsdResolveQueue;

    invoke-static {v0}, Lcom/android/bips/discovery/NsdResolveQueue;->-$$Nest$fgetmResolveRequests(Lcom/android/bips/discovery/NsdResolveQueue;)Ljava/util/LinkedList;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v0

    if-eq v0, p0, :cond_0

    .line 105
    iget-object v0, p0, Lcom/android/bips/discovery/NsdResolveQueue$NsdResolveRequest;->this$0:Lcom/android/bips/discovery/NsdResolveQueue;

    invoke-static {v0}, Lcom/android/bips/discovery/NsdResolveQueue;->-$$Nest$fgetmResolveRequests(Lcom/android/bips/discovery/NsdResolveQueue;)Ljava/util/LinkedList;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/util/LinkedList;->remove(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method public onResolveFailed(Landroid/net/nsd/NsdServiceInfo;I)V
    .locals 2

    .line 115
    iget-object v0, p0, Lcom/android/bips/discovery/NsdResolveQueue$NsdResolveRequest;->this$0:Lcom/android/bips/discovery/NsdResolveQueue;

    invoke-static {v0}, Lcom/android/bips/discovery/NsdResolveQueue;->-$$Nest$fgetmMainHandler(Lcom/android/bips/discovery/NsdResolveQueue;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/android/bips/discovery/NsdResolveQueue$NsdResolveRequest$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1, p2}, Lcom/android/bips/discovery/NsdResolveQueue$NsdResolveRequest$$ExternalSyntheticLambda1;-><init>(Lcom/android/bips/discovery/NsdResolveQueue$NsdResolveRequest;Landroid/net/nsd/NsdServiceInfo;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onServiceResolved(Landroid/net/nsd/NsdServiceInfo;)V
    .locals 2

    .line 128
    iget-object v0, p0, Lcom/android/bips/discovery/NsdResolveQueue$NsdResolveRequest;->this$0:Lcom/android/bips/discovery/NsdResolveQueue;

    invoke-static {v0}, Lcom/android/bips/discovery/NsdResolveQueue;->-$$Nest$fgetmMainHandler(Lcom/android/bips/discovery/NsdResolveQueue;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/android/bips/discovery/NsdResolveQueue$NsdResolveRequest$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lcom/android/bips/discovery/NsdResolveQueue$NsdResolveRequest$$ExternalSyntheticLambda0;-><init>(Lcom/android/bips/discovery/NsdResolveQueue$NsdResolveRequest;Landroid/net/nsd/NsdServiceInfo;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
