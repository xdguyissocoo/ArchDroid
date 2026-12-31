.class public Lcom/android/bips/ipp/CapabilitiesCache;
.super Ljava/lang/Object;
.source "CapabilitiesCache.java"

# interfaces
.implements Ljava/lang/AutoCloseable;


# static fields
.field private static final TAG:Ljava/lang/String;


# instance fields
.field private final mBackend:Lcom/android/bips/ipp/Backend;

.field private final mCache:Landroid/util/LruCache;

.field private mIsStopped:Z

.field private final mMaxConcurrent:I

.field private final mP2pMonitor:Lcom/android/bips/util/BroadcastMonitor;

.field private final mRequests:Ljava/util/Map;

.field private final mService:Lcom/android/bips/BuiltInPrintService;

.field private final mToEvict:Ljava/util/Set;

.field private final mToEvictP2p:Ljava/util/Set;

.field private final mWifiMonitor:Lcom/android/bips/util/WifiMonitor;


# direct methods
.method public static synthetic $r8$lambda$5ns6yeHClh9_Kfkr2PSH0teQiWw(Lcom/android/bips/ipp/CapabilitiesCache;Z)V
    .locals 0

    .line 0
    invoke-direct {p0, p1}, Lcom/android/bips/ipp/CapabilitiesCache;->lambda$new$0(Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$CA86nmHt9L1PmeliWWqt9L7IyL0(Lcom/android/bips/ipp/CapabilitiesCache;Lcom/android/bips/discovery/DiscoveredPrinter;ZLandroid/net/Uri;)Lcom/android/bips/ipp/CapabilitiesCache$Request;
    .locals 0

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/bips/ipp/CapabilitiesCache;->lambda$request$1(Lcom/android/bips/discovery/DiscoveredPrinter;ZLandroid/net/Uri;)Lcom/android/bips/ipp/CapabilitiesCache$Request;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmBackend(Lcom/android/bips/ipp/CapabilitiesCache;)Lcom/android/bips/ipp/Backend;
    .locals 0

    .line 0
    iget-object p0, p0, Lcom/android/bips/ipp/CapabilitiesCache;->mBackend:Lcom/android/bips/ipp/Backend;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmCache(Lcom/android/bips/ipp/CapabilitiesCache;)Landroid/util/LruCache;
    .locals 0

    .line 0
    iget-object p0, p0, Lcom/android/bips/ipp/CapabilitiesCache;->mCache:Landroid/util/LruCache;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmIsStopped(Lcom/android/bips/ipp/CapabilitiesCache;)Z
    .locals 0

    .line 0
    iget-boolean p0, p0, Lcom/android/bips/ipp/CapabilitiesCache;->mIsStopped:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmRequests(Lcom/android/bips/ipp/CapabilitiesCache;)Ljava/util/Map;
    .locals 0

    .line 0
    iget-object p0, p0, Lcom/android/bips/ipp/CapabilitiesCache;->mRequests:Ljava/util/Map;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmService(Lcom/android/bips/ipp/CapabilitiesCache;)Lcom/android/bips/BuiltInPrintService;
    .locals 0

    .line 0
    iget-object p0, p0, Lcom/android/bips/ipp/CapabilitiesCache;->mService:Lcom/android/bips/BuiltInPrintService;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmToEvictP2p(Lcom/android/bips/ipp/CapabilitiesCache;)Ljava/util/Set;
    .locals 0

    .line 0
    iget-object p0, p0, Lcom/android/bips/ipp/CapabilitiesCache;->mToEvictP2p:Ljava/util/Set;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mstartNextRequest(Lcom/android/bips/ipp/CapabilitiesCache;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Lcom/android/bips/ipp/CapabilitiesCache;->startNextRequest()V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetTAG()Ljava/lang/String;
    .locals 1

    .line 0
    sget-object v0, Lcom/android/bips/ipp/CapabilitiesCache;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 1

    .line 50
    const-class v0, Lcom/android/bips/ipp/CapabilitiesCache;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/bips/ipp/CapabilitiesCache;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lcom/android/bips/BuiltInPrintService;Lcom/android/bips/ipp/Backend;I)V
    .locals 2

    .line 83
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 67
    new-instance v0, Landroid/util/LruCache;

    const/16 v1, 0x64

    invoke-direct {v0, v1}, Landroid/util/LruCache;-><init>(I)V

    iput-object v0, p0, Lcom/android/bips/ipp/CapabilitiesCache;->mCache:Landroid/util/LruCache;

    .line 70
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/bips/ipp/CapabilitiesCache;->mRequests:Ljava/util/Map;

    .line 71
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/android/bips/ipp/CapabilitiesCache;->mToEvict:Ljava/util/Set;

    .line 72
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/android/bips/ipp/CapabilitiesCache;->mToEvictP2p:Ljava/util/Set;

    const/4 v0, 0x0

    .line 78
    iput-boolean v0, p0, Lcom/android/bips/ipp/CapabilitiesCache;->mIsStopped:Z

    .line 86
    iput-object p1, p0, Lcom/android/bips/ipp/CapabilitiesCache;->mService:Lcom/android/bips/BuiltInPrintService;

    .line 87
    iput-object p2, p0, Lcom/android/bips/ipp/CapabilitiesCache;->mBackend:Lcom/android/bips/ipp/Backend;

    .line 88
    iput p3, p0, Lcom/android/bips/ipp/CapabilitiesCache;->mMaxConcurrent:I

    .line 90
    new-instance p2, Lcom/android/bips/ipp/CapabilitiesCache$1;

    invoke-direct {p2, p0}, Lcom/android/bips/ipp/CapabilitiesCache$1;-><init>(Lcom/android/bips/ipp/CapabilitiesCache;)V

    const-string p3, "android.net.wifi.p2p.CONNECTION_STATE_CHANGE"

    filled-new-array {p3}, [Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p2, p3}, Lcom/android/bips/BuiltInPrintService;->receiveBroadcasts(Landroid/content/BroadcastReceiver;[Ljava/lang/String;)Lcom/android/bips/util/BroadcastMonitor;

    move-result-object p2

    iput-object p2, p0, Lcom/android/bips/ipp/CapabilitiesCache;->mP2pMonitor:Lcom/android/bips/util/BroadcastMonitor;

    .line 105
    new-instance p2, Lcom/android/bips/util/WifiMonitor;

    new-instance p3, Lcom/android/bips/ipp/CapabilitiesCache$$ExternalSyntheticLambda1;

    invoke-direct {p3, p0}, Lcom/android/bips/ipp/CapabilitiesCache$$ExternalSyntheticLambda1;-><init>(Lcom/android/bips/ipp/CapabilitiesCache;)V

    invoke-direct {p2, p1, p3}, Lcom/android/bips/util/WifiMonitor;-><init>(Lcom/android/bips/BuiltInPrintService;Lcom/android/bips/util/WifiMonitor$Listener;)V

    iput-object p2, p0, Lcom/android/bips/ipp/CapabilitiesCache;->mWifiMonitor:Lcom/android/bips/util/WifiMonitor;

    return-void
.end method

.method private getNextRequest()Lcom/android/bips/ipp/CapabilitiesCache$Request;
    .locals 9

    .line 223
    iget-object v0, p0, Lcom/android/bips/ipp/CapabilitiesCache;->mRequests:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    move-object v3, v1

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/bips/ipp/CapabilitiesCache$Request;

    .line 224
    iget-object v5, v4, Lcom/android/bips/ipp/CapabilitiesCache$Request;->mQuery:Lcom/android/bips/ipp/GetCapabilitiesTask;

    if-eqz v5, :cond_1

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    if-eqz v3, :cond_3

    .line 226
    iget-boolean v5, v3, Lcom/android/bips/ipp/CapabilitiesCache$Request;->mHighPriority:Z

    if-nez v5, :cond_2

    iget-boolean v6, v4, Lcom/android/bips/ipp/CapabilitiesCache$Request;->mHighPriority:Z

    if-nez v6, :cond_3

    :cond_2
    iget-boolean v6, v4, Lcom/android/bips/ipp/CapabilitiesCache$Request;->mHighPriority:Z

    if-ne v5, v6, :cond_0

    iget-wide v5, v4, Lcom/android/bips/ipp/CapabilitiesCache$Request;->mTimeout:J

    iget-wide v7, v3, Lcom/android/bips/ipp/CapabilitiesCache$Request;->mTimeout:J

    cmp-long v5, v5, v7

    if-gez v5, :cond_0

    :cond_3
    move-object v3, v4

    goto :goto_0

    .line 234
    :cond_4
    iget p0, p0, Lcom/android/bips/ipp/CapabilitiesCache;->mMaxConcurrent:I

    if-lt v2, p0, :cond_5

    return-object v1

    :cond_5
    return-object v3
.end method

.method private synthetic lambda$new$0(Z)V
    .locals 2

    if-nez p1, :cond_1

    .line 109
    iget-object p1, p0, Lcom/android/bips/ipp/CapabilitiesCache;->mToEvict:Ljava/util/Set;

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/Uri;

    .line 110
    iget-object v1, p0, Lcom/android/bips/ipp/CapabilitiesCache;->mCache:Landroid/util/LruCache;

    invoke-virtual {v1, v0}, Landroid/util/LruCache;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 112
    :cond_0
    iget-object p0, p0, Lcom/android/bips/ipp/CapabilitiesCache;->mToEvict:Ljava/util/Set;

    invoke-interface {p0}, Ljava/util/Set;->clear()V

    :cond_1
    return-void
.end method

.method private synthetic lambda$request$1(Lcom/android/bips/discovery/DiscoveredPrinter;ZLandroid/net/Uri;)Lcom/android/bips/ipp/CapabilitiesCache$Request;
    .locals 2

    .line 160
    new-instance p3, Lcom/android/bips/ipp/CapabilitiesCache$Request;

    if-eqz p2, :cond_0

    const-wide/16 v0, 0x1f40

    goto :goto_0

    :cond_0
    const-wide/16 v0, 0x1f4

    :goto_0
    invoke-direct {p3, p0, p1, v0, v1}, Lcom/android/bips/ipp/CapabilitiesCache$Request;-><init>(Lcom/android/bips/ipp/CapabilitiesCache;Lcom/android/bips/discovery/DiscoveredPrinter;J)V

    return-object p3
.end method

.method private startNextRequest()V
    .locals 0

    .line 211
    invoke-direct {p0}, Lcom/android/bips/ipp/CapabilitiesCache;->getNextRequest()Lcom/android/bips/ipp/CapabilitiesCache$Request;

    move-result-object p0

    if-nez p0, :cond_0

    return-void

    .line 216
    :cond_0
    invoke-static {p0}, Lcom/android/bips/ipp/CapabilitiesCache$Request;->-$$Nest$mstart(Lcom/android/bips/ipp/CapabilitiesCache$Request;)V

    return-void
.end method


# virtual methods
.method public cancel(Lcom/android/bips/ipp/CapabilitiesCache$OnLocalPrinterCapabilities;)V
    .locals 5

    .line 195
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 196
    iget-object v1, p0, Lcom/android/bips/ipp/CapabilitiesCache;->mRequests:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 197
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/bips/ipp/CapabilitiesCache$Request;

    .line 198
    iget-object v4, v3, Lcom/android/bips/ipp/CapabilitiesCache$Request;->mCallbacks:Ljava/util/List;

    invoke-interface {v4, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 199
    iget-object v4, v3, Lcom/android/bips/ipp/CapabilitiesCache$Request;->mCallbacks:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_0

    .line 200
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/Uri;

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 201
    invoke-static {v3}, Lcom/android/bips/ipp/CapabilitiesCache$Request;->-$$Nest$mcancel(Lcom/android/bips/ipp/CapabilitiesCache$Request;)V

    goto :goto_0

    .line 204
    :cond_1
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/Uri;

    .line 205
    iget-object v1, p0, Lcom/android/bips/ipp/CapabilitiesCache;->mRequests:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    :cond_2
    return-void
.end method

.method public close()V
    .locals 1

    const/4 v0, 0x1

    .line 120
    iput-boolean v0, p0, Lcom/android/bips/ipp/CapabilitiesCache;->mIsStopped:Z

    .line 121
    iget-object v0, p0, Lcom/android/bips/ipp/CapabilitiesCache;->mWifiMonitor:Lcom/android/bips/util/WifiMonitor;

    invoke-virtual {v0}, Lcom/android/bips/util/WifiMonitor;->close()V

    .line 122
    iget-object p0, p0, Lcom/android/bips/ipp/CapabilitiesCache;->mP2pMonitor:Lcom/android/bips/util/BroadcastMonitor;

    invoke-virtual {p0}, Lcom/android/bips/util/BroadcastMonitor;->close()V

    return-void
.end method

.method public get(Lcom/android/bips/discovery/DiscoveredPrinter;)Lcom/android/bips/jni/LocalPrinterCapabilities;
    .locals 1

    .line 175
    iget-object v0, p0, Lcom/android/bips/ipp/CapabilitiesCache;->mCache:Landroid/util/LruCache;

    iget-object p1, p1, Lcom/android/bips/discovery/DiscoveredPrinter;->path:Landroid/net/Uri;

    invoke-virtual {v0, p1}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/bips/jni/LocalPrinterCapabilities;

    if-eqz p1, :cond_0

    .line 178
    iget-object p0, p0, Lcom/android/bips/ipp/CapabilitiesCache;->mService:Lcom/android/bips/BuiltInPrintService;

    invoke-virtual {p0}, Lcom/android/bips/BuiltInPrintService;->getCertificateStore()Lcom/android/bips/ipp/CertificateStore;

    move-result-object p0

    iget-object v0, p1, Lcom/android/bips/jni/LocalPrinterCapabilities;->uuid:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/android/bips/ipp/CertificateStore;->get(Ljava/lang/String;)[B

    move-result-object p0

    iput-object p0, p1, Lcom/android/bips/jni/LocalPrinterCapabilities;->certificate:[B

    :cond_0
    return-object p1
.end method

.method public remove(Landroid/net/Uri;)Lcom/android/bips/jni/LocalPrinterCapabilities;
    .locals 0

    .line 188
    iget-object p0, p0, Lcom/android/bips/ipp/CapabilitiesCache;->mCache:Landroid/util/LruCache;

    invoke-virtual {p0, p1}, Landroid/util/LruCache;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/bips/jni/LocalPrinterCapabilities;

    return-object p0
.end method

.method public request(Lcom/android/bips/discovery/DiscoveredPrinter;ZLcom/android/bips/ipp/CapabilitiesCache$OnLocalPrinterCapabilities;)V
    .locals 3

    .line 144
    invoke-virtual {p0, p1}, Lcom/android/bips/ipp/CapabilitiesCache;->get(Lcom/android/bips/discovery/DiscoveredPrinter;)Lcom/android/bips/jni/LocalPrinterCapabilities;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 145
    iget-object v1, v0, Lcom/android/bips/jni/LocalPrinterCapabilities;->nativeData:[B

    if-eqz v1, :cond_0

    .line 146
    invoke-interface {p3, v0}, Lcom/android/bips/ipp/CapabilitiesCache$OnLocalPrinterCapabilities;->onCapabilities(Lcom/android/bips/jni/LocalPrinterCapabilities;)V

    return-void

    .line 150
    :cond_0
    iget-object v0, p0, Lcom/android/bips/ipp/CapabilitiesCache;->mService:Lcom/android/bips/BuiltInPrintService;

    invoke-static {v0, p1}, Lcom/android/bips/p2p/P2pUtils;->isOnConnectedInterface(Lcom/android/bips/BuiltInPrintService;Lcom/android/bips/discovery/DiscoveredPrinter;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 152
    iget-object v0, p0, Lcom/android/bips/ipp/CapabilitiesCache;->mToEvictP2p:Ljava/util/Set;

    iget-object v1, p1, Lcom/android/bips/discovery/DiscoveredPrinter;->path:Landroid/net/Uri;

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 155
    :cond_1
    iget-object v0, p0, Lcom/android/bips/ipp/CapabilitiesCache;->mToEvict:Ljava/util/Set;

    iget-object v1, p1, Lcom/android/bips/discovery/DiscoveredPrinter;->path:Landroid/net/Uri;

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 159
    :goto_0
    iget-object v0, p0, Lcom/android/bips/ipp/CapabilitiesCache;->mRequests:Ljava/util/Map;

    iget-object v1, p1, Lcom/android/bips/discovery/DiscoveredPrinter;->path:Landroid/net/Uri;

    new-instance v2, Lcom/android/bips/ipp/CapabilitiesCache$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, p1, p2}, Lcom/android/bips/ipp/CapabilitiesCache$$ExternalSyntheticLambda0;-><init>(Lcom/android/bips/ipp/CapabilitiesCache;Lcom/android/bips/discovery/DiscoveredPrinter;Z)V

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/bips/ipp/CapabilitiesCache$Request;

    if-eqz p2, :cond_2

    const/4 p2, 0x1

    .line 163
    iput-boolean p2, p1, Lcom/android/bips/ipp/CapabilitiesCache$Request;->mHighPriority:Z

    .line 166
    :cond_2
    iget-object p1, p1, Lcom/android/bips/ipp/CapabilitiesCache$Request;->mCallbacks:Ljava/util/List;

    invoke-interface {p1, p3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 168
    invoke-direct {p0}, Lcom/android/bips/ipp/CapabilitiesCache;->startNextRequest()V

    return-void
.end method
