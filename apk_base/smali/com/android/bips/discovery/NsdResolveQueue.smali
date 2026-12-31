.class public Lcom/android/bips/discovery/NsdResolveQueue;
.super Ljava/lang/Object;
.source "NsdResolveQueue.java"


# instance fields
.field private final mMainHandler:Landroid/os/Handler;

.field private final mNsdManager:Landroid/net/nsd/NsdManager;

.field private mResolveRequests:Ljava/util/LinkedList;


# direct methods
.method static bridge synthetic -$$Nest$fgetmMainHandler(Lcom/android/bips/discovery/NsdResolveQueue;)Landroid/os/Handler;
    .locals 0

    .line 0
    iget-object p0, p0, Lcom/android/bips/discovery/NsdResolveQueue;->mMainHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmResolveRequests(Lcom/android/bips/discovery/NsdResolveQueue;)Ljava/util/LinkedList;
    .locals 0

    .line 0
    iget-object p0, p0, Lcom/android/bips/discovery/NsdResolveQueue;->mResolveRequests:Ljava/util/LinkedList;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mresolveNextRequest(Lcom/android/bips/discovery/NsdResolveQueue;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Lcom/android/bips/discovery/NsdResolveQueue;->resolveNextRequest()V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 0

    .line 0
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/net/nsd/NsdManager;)V
    .locals 1

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lcom/android/bips/discovery/NsdResolveQueue;->mResolveRequests:Ljava/util/LinkedList;

    .line 41
    iput-object p2, p0, Lcom/android/bips/discovery/NsdResolveQueue;->mNsdManager:Landroid/net/nsd/NsdManager;

    .line 42
    new-instance p2, Landroid/os/Handler;

    invoke-virtual {p1}, Landroid/content/Context;->getMainLooper()Landroid/os/Looper;

    move-result-object p1

    invoke-direct {p2, p1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p2, p0, Lcom/android/bips/discovery/NsdResolveQueue;->mMainHandler:Landroid/os/Handler;

    return-void
.end method

.method private resolveNextRequest()V
    .locals 1

    .line 74
    iget-object v0, p0, Lcom/android/bips/discovery/NsdResolveQueue;->mResolveRequests:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 75
    iget-object p0, p0, Lcom/android/bips/discovery/NsdResolveQueue;->mResolveRequests:Ljava/util/LinkedList;

    invoke-virtual {p0}, Ljava/util/LinkedList;->getFirst()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/bips/discovery/NsdResolveQueue$NsdResolveRequest;

    invoke-static {p0}, Lcom/android/bips/discovery/NsdResolveQueue$NsdResolveRequest;->-$$Nest$mstart(Lcom/android/bips/discovery/NsdResolveQueue$NsdResolveRequest;)V

    :cond_0
    return-void
.end method


# virtual methods
.method getNsdManager()Landroid/net/nsd/NsdManager;
    .locals 0

    .line 47
    iget-object p0, p0, Lcom/android/bips/discovery/NsdResolveQueue;->mNsdManager:Landroid/net/nsd/NsdManager;

    return-object p0
.end method

.method public resolve(Landroid/net/nsd/NsdServiceInfo;Landroid/net/nsd/NsdManager$ResolveListener;)Lcom/android/bips/discovery/NsdResolveQueue$NsdResolveRequest;
    .locals 7

    .line 62
    new-instance v6, Lcom/android/bips/discovery/NsdResolveQueue$NsdResolveRequest;

    iget-object v2, p0, Lcom/android/bips/discovery/NsdResolveQueue;->mNsdManager:Landroid/net/nsd/NsdManager;

    const/4 v5, 0x0

    move-object v0, v6

    move-object v1, p0

    move-object v3, p1

    move-object v4, p2

    invoke-direct/range {v0 .. v5}, Lcom/android/bips/discovery/NsdResolveQueue$NsdResolveRequest;-><init>(Lcom/android/bips/discovery/NsdResolveQueue;Landroid/net/nsd/NsdManager;Landroid/net/nsd/NsdServiceInfo;Landroid/net/nsd/NsdManager$ResolveListener;Lcom/android/bips/discovery/NsdResolveQueue$NsdResolveRequest-IA;)V

    .line 63
    iget-object p1, p0, Lcom/android/bips/discovery/NsdResolveQueue;->mResolveRequests:Ljava/util/LinkedList;

    invoke-virtual {p1, v6}, Ljava/util/LinkedList;->addLast(Ljava/lang/Object;)V

    .line 64
    iget-object p1, p0, Lcom/android/bips/discovery/NsdResolveQueue;->mResolveRequests:Ljava/util/LinkedList;

    invoke-virtual {p1}, Ljava/util/LinkedList;->size()I

    move-result p1

    const/4 p2, 0x1

    if-ne p1, p2, :cond_0

    .line 65
    invoke-direct {p0}, Lcom/android/bips/discovery/NsdResolveQueue;->resolveNextRequest()V

    :cond_0
    return-object v6
.end method
