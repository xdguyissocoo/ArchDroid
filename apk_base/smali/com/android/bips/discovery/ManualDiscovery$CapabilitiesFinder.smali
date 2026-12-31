.class Lcom/android/bips/discovery/ManualDiscovery$CapabilitiesFinder;
.super Ljava/lang/Object;
.source "ManualDiscovery.java"


# instance fields
.field private final mFinalCallback:Lcom/android/bips/discovery/ManualDiscovery$PrinterAddCallback;

.field private final mRequests:Ljava/util/List;

.field final synthetic this$0:Lcom/android/bips/discovery/ManualDiscovery;


# direct methods
.method static bridge synthetic -$$Nest$fgetmFinalCallback(Lcom/android/bips/discovery/ManualDiscovery$CapabilitiesFinder;)Lcom/android/bips/discovery/ManualDiscovery$PrinterAddCallback;
    .locals 0

    .line 0
    iget-object p0, p0, Lcom/android/bips/discovery/ManualDiscovery$CapabilitiesFinder;->mFinalCallback:Lcom/android/bips/discovery/ManualDiscovery$PrinterAddCallback;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmRequests(Lcom/android/bips/discovery/ManualDiscovery$CapabilitiesFinder;)Ljava/util/List;
    .locals 0

    .line 0
    iget-object p0, p0, Lcom/android/bips/discovery/ManualDiscovery$CapabilitiesFinder;->mRequests:Ljava/util/List;

    return-object p0
.end method

.method constructor <init>(Lcom/android/bips/discovery/ManualDiscovery;Ljava/util/Collection;Lcom/android/bips/discovery/ManualDiscovery$PrinterAddCallback;)V
    .locals 5

    .line 169
    iput-object p1, p0, Lcom/android/bips/discovery/ManualDiscovery$CapabilitiesFinder;->this$0:Lcom/android/bips/discovery/ManualDiscovery;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 159
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/bips/discovery/ManualDiscovery$CapabilitiesFinder;->mRequests:Ljava/util/List;

    .line 170
    iput-object p3, p0, Lcom/android/bips/discovery/ManualDiscovery$CapabilitiesFinder;->mFinalCallback:Lcom/android/bips/discovery/ManualDiscovery$PrinterAddCallback;

    .line 171
    invoke-interface {p2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_0

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Landroid/net/Uri;

    .line 172
    new-instance v0, Lcom/android/bips/discovery/ManualDiscovery$CapabilitiesFinder$1;

    invoke-direct {v0, p0, p1, p3}, Lcom/android/bips/discovery/ManualDiscovery$CapabilitiesFinder$1;-><init>(Lcom/android/bips/discovery/ManualDiscovery$CapabilitiesFinder;Lcom/android/bips/discovery/ManualDiscovery;Landroid/net/Uri;)V

    .line 180
    iget-object v1, p0, Lcom/android/bips/discovery/ManualDiscovery$CapabilitiesFinder;->mRequests:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 183
    invoke-static {p1}, Lcom/android/bips/discovery/ManualDiscovery;->-$$Nest$fgetmCapabilitiesCache(Lcom/android/bips/discovery/ManualDiscovery;)Lcom/android/bips/ipp/CapabilitiesCache;

    move-result-object v1

    invoke-virtual {v1, p3}, Lcom/android/bips/ipp/CapabilitiesCache;->remove(Landroid/net/Uri;)Lcom/android/bips/jni/LocalPrinterCapabilities;

    .line 184
    invoke-static {p1}, Lcom/android/bips/discovery/ManualDiscovery;->-$$Nest$fgetmCapabilitiesCache(Lcom/android/bips/discovery/ManualDiscovery;)Lcom/android/bips/ipp/CapabilitiesCache;

    move-result-object v1

    new-instance v2, Lcom/android/bips/discovery/DiscoveredPrinter;

    const-string v3, ""

    const/4 v4, 0x0

    invoke-direct {v2, v4, v3, p3, v4}, Lcom/android/bips/discovery/DiscoveredPrinter;-><init>(Landroid/net/Uri;Ljava/lang/String;Landroid/net/Uri;Ljava/lang/String;)V

    const/4 p3, 0x1

    invoke-virtual {v1, v2, p3, v0}, Lcom/android/bips/ipp/CapabilitiesCache;->request(Lcom/android/bips/discovery/DiscoveredPrinter;ZLcom/android/bips/ipp/CapabilitiesCache$OnLocalPrinterCapabilities;)V

    goto :goto_0

    :cond_0
    return-void
.end method


# virtual methods
.method public cancel()V
    .locals 3

    .line 227
    iget-object v0, p0, Lcom/android/bips/discovery/ManualDiscovery$CapabilitiesFinder;->mRequests:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/bips/ipp/CapabilitiesCache$OnLocalPrinterCapabilities;

    .line 228
    iget-object v2, p0, Lcom/android/bips/discovery/ManualDiscovery$CapabilitiesFinder;->this$0:Lcom/android/bips/discovery/ManualDiscovery;

    invoke-static {v2}, Lcom/android/bips/discovery/ManualDiscovery;->-$$Nest$fgetmCapabilitiesCache(Lcom/android/bips/discovery/ManualDiscovery;)Lcom/android/bips/ipp/CapabilitiesCache;

    move-result-object v2

    invoke-virtual {v2, v1}, Lcom/android/bips/ipp/CapabilitiesCache;->cancel(Lcom/android/bips/ipp/CapabilitiesCache$OnLocalPrinterCapabilities;)V

    goto :goto_0

    .line 230
    :cond_0
    iget-object p0, p0, Lcom/android/bips/discovery/ManualDiscovery$CapabilitiesFinder;->mRequests:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->clear()V

    return-void
.end method

.method handleCapabilities(Landroid/net/Uri;Lcom/android/bips/jni/LocalPrinterCapabilities;)V
    .locals 4

    if-nez p2, :cond_1

    .line 194
    iget-object p1, p0, Lcom/android/bips/discovery/ManualDiscovery$CapabilitiesFinder;->mRequests:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 195
    iget-object p1, p0, Lcom/android/bips/discovery/ManualDiscovery$CapabilitiesFinder;->this$0:Lcom/android/bips/discovery/ManualDiscovery;

    invoke-static {p1}, Lcom/android/bips/discovery/ManualDiscovery;->-$$Nest$fgetmAddRequests(Lcom/android/bips/discovery/ManualDiscovery;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1, p0}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 196
    iget-object p0, p0, Lcom/android/bips/discovery/ManualDiscovery$CapabilitiesFinder;->mFinalCallback:Lcom/android/bips/discovery/ManualDiscovery$PrinterAddCallback;

    invoke-interface {p0}, Lcom/android/bips/discovery/ManualDiscovery$PrinterAddCallback;->onNotFound()V

    :cond_0
    return-void

    .line 202
    :cond_1
    iget-object v0, p0, Lcom/android/bips/discovery/ManualDiscovery$CapabilitiesFinder;->mRequests:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/bips/ipp/CapabilitiesCache$OnLocalPrinterCapabilities;

    .line 203
    iget-object v2, p0, Lcom/android/bips/discovery/ManualDiscovery$CapabilitiesFinder;->this$0:Lcom/android/bips/discovery/ManualDiscovery;

    invoke-static {v2}, Lcom/android/bips/discovery/ManualDiscovery;->-$$Nest$fgetmCapabilitiesCache(Lcom/android/bips/discovery/ManualDiscovery;)Lcom/android/bips/ipp/CapabilitiesCache;

    move-result-object v2

    invoke-virtual {v2, v1}, Lcom/android/bips/ipp/CapabilitiesCache;->cancel(Lcom/android/bips/ipp/CapabilitiesCache$OnLocalPrinterCapabilities;)V

    goto :goto_0

    .line 205
    :cond_2
    iget-object v0, p0, Lcom/android/bips/discovery/ManualDiscovery$CapabilitiesFinder;->mRequests:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 208
    iget-object v0, p2, Lcom/android/bips/jni/LocalPrinterCapabilities;->uuid:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_3

    const/4 v0, 0x0

    goto :goto_1

    :cond_3
    iget-object v0, p2, Lcom/android/bips/jni/LocalPrinterCapabilities;->uuid:Ljava/lang/String;

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 209
    :goto_1
    iget-object v1, p2, Lcom/android/bips/jni/LocalPrinterCapabilities;->name:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-virtual {p1}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v1

    goto :goto_2

    .line 210
    :cond_4
    iget-object v1, p2, Lcom/android/bips/jni/LocalPrinterCapabilities;->name:Ljava/lang/String;

    .line 212
    :goto_2
    new-instance v2, Lcom/android/bips/discovery/DiscoveredPrinter;

    iget-object v3, p2, Lcom/android/bips/jni/LocalPrinterCapabilities;->location:Ljava/lang/String;

    invoke-direct {v2, v0, v1, p1, v3}, Lcom/android/bips/discovery/DiscoveredPrinter;-><init>(Landroid/net/Uri;Ljava/lang/String;Landroid/net/Uri;Ljava/lang/String;)V

    .line 216
    iget-boolean p1, p2, Lcom/android/bips/jni/LocalPrinterCapabilities;->isSupported:Z

    if-eqz p1, :cond_5

    .line 217
    iget-object p1, p0, Lcom/android/bips/discovery/ManualDiscovery$CapabilitiesFinder;->this$0:Lcom/android/bips/discovery/ManualDiscovery;

    invoke-virtual {p1, v2}, Lcom/android/bips/discovery/SavedDiscovery;->addSavedPrinter(Lcom/android/bips/discovery/DiscoveredPrinter;)Z

    move-result p1

    if-eqz p1, :cond_5

    .line 218
    iget-object p1, p0, Lcom/android/bips/discovery/ManualDiscovery$CapabilitiesFinder;->this$0:Lcom/android/bips/discovery/ManualDiscovery;

    invoke-virtual {p1, v2}, Lcom/android/bips/discovery/Discovery;->printerFound(Lcom/android/bips/discovery/DiscoveredPrinter;)V

    .line 221
    :cond_5
    iget-object p1, p0, Lcom/android/bips/discovery/ManualDiscovery$CapabilitiesFinder;->this$0:Lcom/android/bips/discovery/ManualDiscovery;

    invoke-static {p1}, Lcom/android/bips/discovery/ManualDiscovery;->-$$Nest$fgetmAddRequests(Lcom/android/bips/discovery/ManualDiscovery;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1, p0}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 222
    iget-object p0, p0, Lcom/android/bips/discovery/ManualDiscovery$CapabilitiesFinder;->mFinalCallback:Lcom/android/bips/discovery/ManualDiscovery$PrinterAddCallback;

    iget-boolean p1, p2, Lcom/android/bips/jni/LocalPrinterCapabilities;->isSupported:Z

    invoke-interface {p0, v2, p1}, Lcom/android/bips/discovery/ManualDiscovery$PrinterAddCallback;->onFound(Lcom/android/bips/discovery/DiscoveredPrinter;Z)V

    return-void
.end method
