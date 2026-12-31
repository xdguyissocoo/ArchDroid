.class public Lcom/android/bips/ipp/CapabilitiesCache$Request;
.super Ljava/lang/Object;
.source "CapabilitiesCache.java"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field final mCallbacks:Ljava/util/List;

.field mHighPriority:Z

.field final mPrinter:Lcom/android/bips/discovery/DiscoveredPrinter;

.field mQuery:Lcom/android/bips/ipp/GetCapabilitiesTask;

.field mTimeout:J

.field final synthetic this$0:Lcom/android/bips/ipp/CapabilitiesCache;


# direct methods
.method static bridge synthetic -$$Nest$mcancel(Lcom/android/bips/ipp/CapabilitiesCache$Request;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Lcom/android/bips/ipp/CapabilitiesCache$Request;->cancel()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mstart(Lcom/android/bips/ipp/CapabilitiesCache$Request;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Lcom/android/bips/ipp/CapabilitiesCache$Request;->start()V

    return-void
.end method

.method constructor <init>(Lcom/android/bips/ipp/CapabilitiesCache;Lcom/android/bips/discovery/DiscoveredPrinter;J)V
    .locals 0

    .line 249
    iput-object p1, p0, Lcom/android/bips/ipp/CapabilitiesCache$Request;->this$0:Lcom/android/bips/ipp/CapabilitiesCache;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 244
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/android/bips/ipp/CapabilitiesCache$Request;->mCallbacks:Ljava/util/List;

    const/4 p1, 0x0

    .line 246
    iput-boolean p1, p0, Lcom/android/bips/ipp/CapabilitiesCache$Request;->mHighPriority:Z

    .line 250
    iput-object p2, p0, Lcom/android/bips/ipp/CapabilitiesCache$Request;->mPrinter:Lcom/android/bips/discovery/DiscoveredPrinter;

    .line 251
    iput-wide p3, p0, Lcom/android/bips/ipp/CapabilitiesCache$Request;->mTimeout:J

    return-void
.end method

.method private cancel()V
    .locals 1

    .line 259
    iget-object v0, p0, Lcom/android/bips/ipp/CapabilitiesCache$Request;->mQuery:Lcom/android/bips/ipp/GetCapabilitiesTask;

    if-eqz v0, :cond_0

    .line 260
    invoke-virtual {v0}, Lcom/android/bips/ipp/GetCapabilitiesTask;->forceCancel()V

    const/4 v0, 0x0

    .line 261
    iput-object v0, p0, Lcom/android/bips/ipp/CapabilitiesCache$Request;->mQuery:Lcom/android/bips/ipp/GetCapabilitiesTask;

    :cond_0
    return-void
.end method

.method private start()V
    .locals 7

    .line 255
    iget-object v0, p0, Lcom/android/bips/ipp/CapabilitiesCache$Request;->this$0:Lcom/android/bips/ipp/CapabilitiesCache;

    invoke-static {v0}, Lcom/android/bips/ipp/CapabilitiesCache;->-$$Nest$fgetmBackend(Lcom/android/bips/ipp/CapabilitiesCache;)Lcom/android/bips/ipp/Backend;

    move-result-object v1

    iget-object v0, p0, Lcom/android/bips/ipp/CapabilitiesCache$Request;->mPrinter:Lcom/android/bips/discovery/DiscoveredPrinter;

    iget-object v2, v0, Lcom/android/bips/discovery/DiscoveredPrinter;->path:Landroid/net/Uri;

    iget-wide v3, p0, Lcom/android/bips/ipp/CapabilitiesCache$Request;->mTimeout:J

    iget-boolean v5, p0, Lcom/android/bips/ipp/CapabilitiesCache$Request;->mHighPriority:Z

    move-object v6, p0

    invoke-virtual/range {v1 .. v6}, Lcom/android/bips/ipp/Backend;->getCapabilities(Landroid/net/Uri;JZLjava/util/function/Consumer;)Lcom/android/bips/ipp/GetCapabilitiesTask;

    move-result-object v0

    iput-object v0, p0, Lcom/android/bips/ipp/CapabilitiesCache$Request;->mQuery:Lcom/android/bips/ipp/GetCapabilitiesTask;

    return-void
.end method


# virtual methods
.method public accept(Lcom/android/bips/jni/LocalPrinterCapabilities;)V
    .locals 6

    .line 267
    iget-object v0, p0, Lcom/android/bips/ipp/CapabilitiesCache$Request;->mPrinter:Lcom/android/bips/discovery/DiscoveredPrinter;

    .line 270
    iget-object v1, p0, Lcom/android/bips/ipp/CapabilitiesCache$Request;->this$0:Lcom/android/bips/ipp/CapabilitiesCache;

    invoke-static {v1}, Lcom/android/bips/ipp/CapabilitiesCache;->-$$Nest$fgetmIsStopped(Lcom/android/bips/ipp/CapabilitiesCache;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-void

    .line 273
    :cond_0
    iget-object v1, p0, Lcom/android/bips/ipp/CapabilitiesCache$Request;->this$0:Lcom/android/bips/ipp/CapabilitiesCache;

    invoke-static {v1}, Lcom/android/bips/ipp/CapabilitiesCache;->-$$Nest$fgetmRequests(Lcom/android/bips/ipp/CapabilitiesCache;)Ljava/util/Map;

    move-result-object v1

    iget-object v2, v0, Lcom/android/bips/discovery/DiscoveredPrinter;->path:Landroid/net/Uri;

    invoke-interface {v1, v2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v1, 0x0

    if-eqz p1, :cond_2

    .line 278
    iget-object v2, p1, Lcom/android/bips/jni/LocalPrinterCapabilities;->uuid:Ljava/lang/String;

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 279
    iget-object v2, p1, Lcom/android/bips/jni/LocalPrinterCapabilities;->uuid:Ljava/lang/String;

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    goto :goto_0

    :cond_1
    move-object v2, v1

    .line 281
    :goto_0
    iget-object v3, v0, Lcom/android/bips/discovery/DiscoveredPrinter;->uuid:Landroid/net/Uri;

    if-eqz v3, :cond_2

    invoke-virtual {v3, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    .line 282
    invoke-static {}, Lcom/android/bips/ipp/CapabilitiesCache;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "UUID mismatch for "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, "; rejecting capabilities"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    move-object p1, v1

    :cond_2
    if-nez p1, :cond_4

    .line 288
    iget-wide v2, p0, Lcom/android/bips/ipp/CapabilitiesCache$Request;->mTimeout:J

    const-wide/16 v4, 0x1f4

    cmp-long v2, v2, v4

    if-nez v2, :cond_3

    const-wide/16 v2, 0x1f40

    .line 290
    iput-wide v2, p0, Lcom/android/bips/ipp/CapabilitiesCache$Request;->mTimeout:J

    .line 291
    iput-object v1, p0, Lcom/android/bips/ipp/CapabilitiesCache$Request;->mQuery:Lcom/android/bips/ipp/GetCapabilitiesTask;

    .line 292
    iget-object p1, p0, Lcom/android/bips/ipp/CapabilitiesCache$Request;->this$0:Lcom/android/bips/ipp/CapabilitiesCache;

    invoke-static {p1}, Lcom/android/bips/ipp/CapabilitiesCache;->-$$Nest$fgetmRequests(Lcom/android/bips/ipp/CapabilitiesCache;)Ljava/util/Map;

    move-result-object p1

    iget-object v0, v0, Lcom/android/bips/discovery/DiscoveredPrinter;->path:Landroid/net/Uri;

    invoke-interface {p1, v0, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 293
    iget-object p0, p0, Lcom/android/bips/ipp/CapabilitiesCache$Request;->this$0:Lcom/android/bips/ipp/CapabilitiesCache;

    invoke-static {p0}, Lcom/android/bips/ipp/CapabilitiesCache;->-$$Nest$mstartNextRequest(Lcom/android/bips/ipp/CapabilitiesCache;)V

    return-void

    .line 296
    :cond_3
    iget-object v1, p0, Lcom/android/bips/ipp/CapabilitiesCache$Request;->this$0:Lcom/android/bips/ipp/CapabilitiesCache;

    invoke-static {v1}, Lcom/android/bips/ipp/CapabilitiesCache;->-$$Nest$fgetmCache(Lcom/android/bips/ipp/CapabilitiesCache;)Landroid/util/LruCache;

    move-result-object v1

    invoke-virtual {v0}, Lcom/android/bips/discovery/DiscoveredPrinter;->getUri()Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/util/LruCache;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 299
    :cond_4
    iget-object v1, p0, Lcom/android/bips/ipp/CapabilitiesCache$Request;->this$0:Lcom/android/bips/ipp/CapabilitiesCache;

    invoke-static {v1}, Lcom/android/bips/ipp/CapabilitiesCache;->-$$Nest$fgetmService(Lcom/android/bips/ipp/CapabilitiesCache;)Lcom/android/bips/BuiltInPrintService;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/bips/BuiltInPrintService;->getCertificateStore()Lcom/android/bips/ipp/CertificateStore;

    move-result-object v1

    iget-object v2, p1, Lcom/android/bips/jni/LocalPrinterCapabilities;->uuid:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/android/bips/ipp/CertificateStore;->get(Ljava/lang/String;)[B

    move-result-object v1

    iput-object v1, p1, Lcom/android/bips/jni/LocalPrinterCapabilities;->certificate:[B

    .line 300
    iget-object v1, p0, Lcom/android/bips/ipp/CapabilitiesCache$Request;->this$0:Lcom/android/bips/ipp/CapabilitiesCache;

    invoke-static {v1}, Lcom/android/bips/ipp/CapabilitiesCache;->-$$Nest$fgetmCache(Lcom/android/bips/ipp/CapabilitiesCache;)Landroid/util/LruCache;

    move-result-object v1

    iget-object v0, v0, Lcom/android/bips/discovery/DiscoveredPrinter;->path:Landroid/net/Uri;

    invoke-virtual {v1, v0, p1}, Landroid/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 304
    :goto_1
    iget-object v0, p0, Lcom/android/bips/ipp/CapabilitiesCache$Request;->mCallbacks:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/bips/ipp/CapabilitiesCache$OnLocalPrinterCapabilities;

    .line 305
    invoke-interface {v1, p1}, Lcom/android/bips/ipp/CapabilitiesCache$OnLocalPrinterCapabilities;->onCapabilities(Lcom/android/bips/jni/LocalPrinterCapabilities;)V

    goto :goto_2

    .line 307
    :cond_5
    iget-object p0, p0, Lcom/android/bips/ipp/CapabilitiesCache$Request;->this$0:Lcom/android/bips/ipp/CapabilitiesCache;

    invoke-static {p0}, Lcom/android/bips/ipp/CapabilitiesCache;->-$$Nest$mstartNextRequest(Lcom/android/bips/ipp/CapabilitiesCache;)V

    return-void
.end method

.method public bridge synthetic accept(Ljava/lang/Object;)V
    .locals 0

    .line 242
    check-cast p1, Lcom/android/bips/jni/LocalPrinterCapabilities;

    invoke-virtual {p0, p1}, Lcom/android/bips/ipp/CapabilitiesCache$Request;->accept(Lcom/android/bips/jni/LocalPrinterCapabilities;)V

    return-void
.end method
