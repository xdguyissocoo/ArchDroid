.class public Lcom/android/bips/discovery/DelayedDiscovery;
.super Lcom/android/bips/discovery/Discovery;
.source "DelayedDiscovery.java"


# instance fields
.field private final mChild:Lcom/android/bips/discovery/Discovery;

.field private final mChildListener:Lcom/android/bips/discovery/Discovery$Listener;

.field private mDelayedStart:Lcom/android/bips/DelayedAction;

.field private final mPending:Ljava/util/Map;

.field private final mStartDelay:I


# direct methods
.method public static synthetic $r8$lambda$KVPaw4B2W9sZQPcRs6hDY6Ib8eE(Lcom/android/bips/discovery/DelayedDiscovery;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Lcom/android/bips/discovery/DelayedDiscovery;->lambda$onStart$0()V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmPending(Lcom/android/bips/discovery/DelayedDiscovery;)Ljava/util/Map;
    .locals 0

    .line 0
    iget-object p0, p0, Lcom/android/bips/discovery/DelayedDiscovery;->mPending:Ljava/util/Map;

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 0

    .line 0
    return-void
.end method

.method public constructor <init>(Lcom/android/bips/discovery/Discovery;II)V
    .locals 1

    .line 49
    invoke-virtual {p1}, Lcom/android/bips/discovery/Discovery;->getPrintService()Lcom/android/bips/BuiltInPrintService;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/bips/discovery/Discovery;-><init>(Lcom/android/bips/BuiltInPrintService;)V

    .line 39
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/bips/discovery/DelayedDiscovery;->mPending:Ljava/util/Map;

    .line 50
    iput-object p1, p0, Lcom/android/bips/discovery/DelayedDiscovery;->mChild:Lcom/android/bips/discovery/Discovery;

    .line 51
    iput p2, p0, Lcom/android/bips/discovery/DelayedDiscovery;->mStartDelay:I

    .line 52
    new-instance p1, Lcom/android/bips/discovery/DelayedDiscovery$1;

    invoke-direct {p1, p0, p3}, Lcom/android/bips/discovery/DelayedDiscovery$1;-><init>(Lcom/android/bips/discovery/DelayedDiscovery;I)V

    iput-object p1, p0, Lcom/android/bips/discovery/DelayedDiscovery;->mChildListener:Lcom/android/bips/discovery/Discovery$Listener;

    return-void
.end method

.method private synthetic lambda$onStart$0()V
    .locals 1

    .line 86
    invoke-virtual {p0}, Lcom/android/bips/discovery/Discovery;->isStarted()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 89
    :cond_0
    iget-object v0, p0, Lcom/android/bips/discovery/DelayedDiscovery;->mChild:Lcom/android/bips/discovery/Discovery;

    iget-object p0, p0, Lcom/android/bips/discovery/DelayedDiscovery;->mChildListener:Lcom/android/bips/discovery/Discovery$Listener;

    invoke-virtual {v0, p0}, Lcom/android/bips/discovery/Discovery;->start(Lcom/android/bips/discovery/Discovery$Listener;)V

    return-void
.end method


# virtual methods
.method getChildren()Ljava/util/Collection;
    .locals 0

    .line 105
    iget-object p0, p0, Lcom/android/bips/discovery/DelayedDiscovery;->mChild:Lcom/android/bips/discovery/Discovery;

    invoke-static {p0}, Ljava/util/Collections;->singleton(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object p0

    return-object p0
.end method

.method onStart()V
    .locals 3

    .line 82
    iget v0, p0, Lcom/android/bips/discovery/DelayedDiscovery;->mStartDelay:I

    if-nez v0, :cond_0

    .line 83
    iget-object v0, p0, Lcom/android/bips/discovery/DelayedDiscovery;->mChild:Lcom/android/bips/discovery/Discovery;

    iget-object p0, p0, Lcom/android/bips/discovery/DelayedDiscovery;->mChildListener:Lcom/android/bips/discovery/Discovery$Listener;

    invoke-virtual {v0, p0}, Lcom/android/bips/discovery/Discovery;->start(Lcom/android/bips/discovery/Discovery$Listener;)V

    goto :goto_0

    .line 85
    :cond_0
    invoke-virtual {p0}, Lcom/android/bips/discovery/Discovery;->getPrintService()Lcom/android/bips/BuiltInPrintService;

    move-result-object v0

    iget v1, p0, Lcom/android/bips/discovery/DelayedDiscovery;->mStartDelay:I

    new-instance v2, Lcom/android/bips/discovery/DelayedDiscovery$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0}, Lcom/android/bips/discovery/DelayedDiscovery$$ExternalSyntheticLambda0;-><init>(Lcom/android/bips/discovery/DelayedDiscovery;)V

    invoke-virtual {v0, v1, v2}, Lcom/android/bips/BuiltInPrintService;->delay(ILjava/lang/Runnable;)Lcom/android/bips/DelayedAction;

    move-result-object v0

    iput-object v0, p0, Lcom/android/bips/discovery/DelayedDiscovery;->mDelayedStart:Lcom/android/bips/DelayedAction;

    :goto_0
    return-void
.end method

.method onStop()V
    .locals 2

    .line 96
    iget-object v0, p0, Lcom/android/bips/discovery/DelayedDiscovery;->mDelayedStart:Lcom/android/bips/DelayedAction;

    if-eqz v0, :cond_0

    .line 97
    invoke-interface {v0}, Lcom/android/bips/DelayedAction;->cancel()V

    .line 99
    :cond_0
    iget-object v0, p0, Lcom/android/bips/discovery/DelayedDiscovery;->mChild:Lcom/android/bips/discovery/Discovery;

    iget-object v1, p0, Lcom/android/bips/discovery/DelayedDiscovery;->mChildListener:Lcom/android/bips/discovery/Discovery$Listener;

    invoke-virtual {v0, v1}, Lcom/android/bips/discovery/Discovery;->stop(Lcom/android/bips/discovery/Discovery$Listener;)V

    .line 100
    iget-object p0, p0, Lcom/android/bips/discovery/DelayedDiscovery;->mPending:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->clear()V

    return-void
.end method
