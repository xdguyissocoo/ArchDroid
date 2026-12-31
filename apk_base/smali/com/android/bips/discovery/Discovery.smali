.class public abstract Lcom/android/bips/discovery/Discovery;
.super Ljava/lang/Object;
.source "Discovery.java"


# instance fields
.field private final mHandler:Landroid/os/Handler;

.field private final mListeners:Ljava/util/List;

.field private final mPrintService:Lcom/android/bips/BuiltInPrintService;

.field private final mPrinters:Ljava/util/Map;

.field private mStarted:Z


# direct methods
.method static constructor <clinit>()V
    .locals 0

    .line 0
    return-void
.end method

.method constructor <init>(Lcom/android/bips/BuiltInPrintService;)V
    .locals 2

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 47
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/bips/discovery/Discovery;->mListeners:Ljava/util/List;

    .line 48
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/bips/discovery/Discovery;->mPrinters:Ljava/util/Map;

    .line 49
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/android/bips/discovery/Discovery;->mHandler:Landroid/os/Handler;

    const/4 v0, 0x0

    .line 51
    iput-boolean v0, p0, Lcom/android/bips/discovery/Discovery;->mStarted:Z

    .line 54
    iput-object p1, p0, Lcom/android/bips/discovery/Discovery;->mPrintService:Lcom/android/bips/BuiltInPrintService;

    return-void
.end method

.method private start()V
    .locals 1

    .line 114
    iget-boolean v0, p0, Lcom/android/bips/discovery/Discovery;->mStarted:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    .line 115
    iput-boolean v0, p0, Lcom/android/bips/discovery/Discovery;->mStarted:Z

    .line 116
    invoke-virtual {p0}, Lcom/android/bips/discovery/Discovery;->onStart()V

    :cond_0
    return-void
.end method

.method private stop()V
    .locals 1

    .line 124
    iget-boolean v0, p0, Lcom/android/bips/discovery/Discovery;->mStarted:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 125
    iput-boolean v0, p0, Lcom/android/bips/discovery/Discovery;->mStarted:Z

    .line 126
    invoke-virtual {p0}, Lcom/android/bips/discovery/Discovery;->onStop()V

    .line 127
    iget-object v0, p0, Lcom/android/bips/discovery/Discovery;->mPrinters:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 128
    iget-object p0, p0, Lcom/android/bips/discovery/Discovery;->mHandler:Landroid/os/Handler;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    :cond_0
    return-void
.end method


# virtual methods
.method allPrintersLost()V
    .locals 2

    .line 172
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/android/bips/discovery/Discovery;->mPrinters:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/Uri;

    .line 173
    invoke-virtual {p0, v1}, Lcom/android/bips/discovery/Discovery;->printerLost(Landroid/net/Uri;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method getChildren()Ljava/util/Collection;
    .locals 0

    .line 196
    invoke-static {p0}, Ljava/util/Collections;->singleton(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object p0

    return-object p0
.end method

.method getHandler()Landroid/os/Handler;
    .locals 0

    .line 107
    iget-object p0, p0, Lcom/android/bips/discovery/Discovery;->mHandler:Landroid/os/Handler;

    return-object p0
.end method

.method getPrintService()Lcom/android/bips/BuiltInPrintService;
    .locals 0

    .line 99
    iget-object p0, p0, Lcom/android/bips/discovery/Discovery;->mPrintService:Lcom/android/bips/BuiltInPrintService;

    return-object p0
.end method

.method public getPrinter(Landroid/net/Uri;)Lcom/android/bips/discovery/DiscoveredPrinter;
    .locals 0

    .line 188
    iget-object p0, p0, Lcom/android/bips/discovery/Discovery;->mPrinters:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/bips/discovery/DiscoveredPrinter;

    return-object p0
.end method

.method public getPrinters()Ljava/util/Collection;
    .locals 0

    .line 181
    iget-object p0, p0, Lcom/android/bips/discovery/Discovery;->mPrinters:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p0

    return-object p0
.end method

.method public getSavedPrinters()Ljava/util/Collection;
    .locals 3

    .line 204
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 205
    invoke-virtual {p0}, Lcom/android/bips/discovery/Discovery;->getChildren()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/bips/discovery/Discovery;

    if-eq v2, p0, :cond_0

    .line 207
    invoke-virtual {v2}, Lcom/android/bips/discovery/Discovery;->getSavedPrinters()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method isStarted()Z
    .locals 0

    .line 92
    iget-boolean p0, p0, Lcom/android/bips/discovery/Discovery;->mStarted:Z

    return p0
.end method

.method abstract onStart()V
.end method

.method abstract onStop()V
.end method

.method printerFound(Lcom/android/bips/discovery/DiscoveredPrinter;)V
    .locals 2

    .line 146
    iget-object v0, p0, Lcom/android/bips/discovery/Discovery;->mPrinters:Ljava/util/Map;

    invoke-virtual {p1}, Lcom/android/bips/discovery/DiscoveredPrinter;->getUri()Landroid/net/Uri;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/bips/discovery/DiscoveredPrinter;

    .line 147
    invoke-static {v0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 151
    :cond_0
    iget-object v0, p0, Lcom/android/bips/discovery/Discovery;->mPrinters:Ljava/util/Map;

    invoke-virtual {p1}, Lcom/android/bips/discovery/DiscoveredPrinter;->getUri()Landroid/net/Uri;

    move-result-object v1

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 152
    iget-object p0, p0, Lcom/android/bips/discovery/Discovery;->mListeners:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/bips/discovery/Discovery$Listener;

    .line 153
    invoke-interface {v0, p1}, Lcom/android/bips/discovery/Discovery$Listener;->onPrinterFound(Lcom/android/bips/discovery/DiscoveredPrinter;)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method printerLost(Landroid/net/Uri;)V
    .locals 1

    .line 161
    iget-object v0, p0, Lcom/android/bips/discovery/Discovery;->mPrinters:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/bips/discovery/DiscoveredPrinter;

    if-nez p1, :cond_0

    return-void

    .line 165
    :cond_0
    iget-object p0, p0, Lcom/android/bips/discovery/Discovery;->mListeners:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/bips/discovery/Discovery$Listener;

    .line 166
    invoke-interface {v0, p1}, Lcom/android/bips/discovery/Discovery$Listener;->onPrinterLost(Lcom/android/bips/discovery/DiscoveredPrinter;)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method public removeSavedPrinter(Landroid/net/Uri;)V
    .locals 2

    .line 218
    invoke-virtual {p0}, Lcom/android/bips/discovery/Discovery;->getChildren()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/bips/discovery/Discovery;

    if-eq v1, p0, :cond_0

    .line 220
    invoke-virtual {v1, p1}, Lcom/android/bips/discovery/Discovery;->removeSavedPrinter(Landroid/net/Uri;)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method public start(Lcom/android/bips/discovery/Discovery$Listener;)V
    .locals 2

    .line 62
    iget-object v0, p0, Lcom/android/bips/discovery/Discovery;->mListeners:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 65
    iget-object v0, p0, Lcom/android/bips/discovery/Discovery;->mPrinters:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    .line 66
    iget-object v0, p0, Lcom/android/bips/discovery/Discovery;->mListeners:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 69
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/android/bips/discovery/Discovery;->mPrinters:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/bips/discovery/DiscoveredPrinter;

    .line 70
    invoke-interface {p1, v1}, Lcom/android/bips/discovery/Discovery$Listener;->onPrinterFound(Lcom/android/bips/discovery/DiscoveredPrinter;)V

    goto :goto_0

    .line 74
    :cond_1
    invoke-direct {p0}, Lcom/android/bips/discovery/Discovery;->start()V

    return-void
.end method

.method public stop(Lcom/android/bips/discovery/Discovery$Listener;)V
    .locals 1

    .line 82
    iget-object v0, p0, Lcom/android/bips/discovery/Discovery;->mListeners:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 83
    iget-object p1, p0, Lcom/android/bips/discovery/Discovery;->mListeners:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 84
    invoke-direct {p0}, Lcom/android/bips/discovery/Discovery;->stop()V

    :cond_0
    return-void
.end method
