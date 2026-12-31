.class public Lcom/android/bips/discovery/MultiDiscovery;
.super Lcom/android/bips/discovery/Discovery;
.source "MultiDiscovery.java"


# instance fields
.field private final mChildListener:Lcom/android/bips/discovery/Discovery$Listener;

.field private final mDiscoveries:Ljava/util/List;

.field private final mStartedDiscoveries:Ljava/util/List;


# direct methods
.method static bridge synthetic -$$Nest$mmerged(Lcom/android/bips/discovery/MultiDiscovery;Landroid/net/Uri;)Lcom/android/bips/discovery/DiscoveredPrinter;
    .locals 0

    .line 0
    invoke-direct {p0, p1}, Lcom/android/bips/discovery/MultiDiscovery;->merged(Landroid/net/Uri;)Lcom/android/bips/discovery/DiscoveredPrinter;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 0

    .line 0
    return-void
.end method

.method public varargs constructor <init>(Lcom/android/bips/discovery/Discovery;[Lcom/android/bips/discovery/Discovery;)V
    .locals 2

    .line 41
    invoke-virtual {p1}, Lcom/android/bips/discovery/Discovery;->getPrintService()Lcom/android/bips/BuiltInPrintService;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/bips/discovery/Discovery;-><init>(Lcom/android/bips/BuiltInPrintService;)V

    .line 33
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/bips/discovery/MultiDiscovery;->mDiscoveries:Ljava/util/List;

    .line 34
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/android/bips/discovery/MultiDiscovery;->mStartedDiscoveries:Ljava/util/List;

    .line 42
    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 43
    invoke-static {p2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 44
    new-instance p1, Lcom/android/bips/discovery/MultiDiscovery$1;

    invoke-direct {p1, p0}, Lcom/android/bips/discovery/MultiDiscovery$1;-><init>(Lcom/android/bips/discovery/MultiDiscovery;)V

    iput-object p1, p0, Lcom/android/bips/discovery/MultiDiscovery;->mChildListener:Lcom/android/bips/discovery/Discovery$Listener;

    return-void
.end method

.method private merged(Landroid/net/Uri;)Lcom/android/bips/discovery/DiscoveredPrinter;
    .locals 5

    .line 70
    invoke-virtual {p0}, Lcom/android/bips/discovery/MultiDiscovery;->getChildren()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/bips/discovery/Discovery;

    .line 71
    invoke-virtual {v1, p1}, Lcom/android/bips/discovery/Discovery;->getPrinter(Landroid/net/Uri;)Lcom/android/bips/discovery/DiscoveredPrinter;

    move-result-object v1

    if-eqz v1, :cond_0

    if-nez v0, :cond_1

    move-object v0, v1

    goto :goto_0

    .line 77
    :cond_1
    new-instance v2, Ljava/util/ArrayList;

    iget-object v0, v0, Lcom/android/bips/discovery/DiscoveredPrinter;->paths:Ljava/util/List;

    invoke-direct {v2, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 78
    iget-object v0, v1, Lcom/android/bips/discovery/DiscoveredPrinter;->paths:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2
    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/Uri;

    .line 79
    invoke-interface {v2, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2

    .line 80
    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 84
    :cond_3
    new-instance v0, Lcom/android/bips/discovery/DiscoveredPrinter;

    iget-object v3, v1, Lcom/android/bips/discovery/DiscoveredPrinter;->uuid:Landroid/net/Uri;

    iget-object v4, v1, Lcom/android/bips/discovery/DiscoveredPrinter;->name:Ljava/lang/String;

    iget-object v1, v1, Lcom/android/bips/discovery/DiscoveredPrinter;->location:Ljava/lang/String;

    invoke-direct {v0, v3, v4, v2, v1}, Lcom/android/bips/discovery/DiscoveredPrinter;-><init>(Landroid/net/Uri;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;)V

    goto :goto_0

    :cond_4
    return-object v0
.end method

.method private stopAndClearAll()V
    .locals 3

    .line 103
    iget-object v0, p0, Lcom/android/bips/discovery/MultiDiscovery;->mStartedDiscoveries:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/bips/discovery/Discovery;

    .line 104
    iget-object v2, p0, Lcom/android/bips/discovery/MultiDiscovery;->mChildListener:Lcom/android/bips/discovery/Discovery$Listener;

    invoke-virtual {v1, v2}, Lcom/android/bips/discovery/Discovery;->stop(Lcom/android/bips/discovery/Discovery$Listener;)V

    goto :goto_0

    .line 106
    :cond_0
    iget-object v0, p0, Lcom/android/bips/discovery/MultiDiscovery;->mStartedDiscoveries:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 107
    invoke-virtual {p0}, Lcom/android/bips/discovery/Discovery;->allPrintersLost()V

    return-void
.end method


# virtual methods
.method getChildren()Ljava/util/Collection;
    .locals 2

    .line 118
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 119
    iget-object p0, p0, Lcom/android/bips/discovery/MultiDiscovery;->mDiscoveries:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/bips/discovery/Discovery;

    .line 120
    invoke-virtual {v1}, Lcom/android/bips/discovery/Discovery;->getChildren()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method onStart()V
    .locals 3

    .line 96
    iget-object v0, p0, Lcom/android/bips/discovery/MultiDiscovery;->mDiscoveries:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/bips/discovery/Discovery;

    .line 97
    iget-object v2, p0, Lcom/android/bips/discovery/MultiDiscovery;->mChildListener:Lcom/android/bips/discovery/Discovery$Listener;

    invoke-virtual {v1, v2}, Lcom/android/bips/discovery/Discovery;->start(Lcom/android/bips/discovery/Discovery$Listener;)V

    .line 98
    iget-object v2, p0, Lcom/android/bips/discovery/MultiDiscovery;->mStartedDiscoveries:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    return-void
.end method

.method onStop()V
    .locals 0

    .line 113
    invoke-direct {p0}, Lcom/android/bips/discovery/MultiDiscovery;->stopAndClearAll()V

    return-void
.end method
