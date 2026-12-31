.class public Lcom/android/bips/discovery/ManualDiscovery;
.super Lcom/android/bips/discovery/SavedDiscovery;
.source "ManualDiscovery.java"


# static fields
.field private static final IPP_URIS:[Landroid/net/Uri;


# instance fields
.field private mAddRequests:Ljava/util/List;

.field private mCapabilitiesCache:Lcom/android/bips/ipp/CapabilitiesCache;

.field private mWifiMonitor:Lcom/android/bips/util/WifiMonitor;


# direct methods
.method public static synthetic $r8$lambda$0vxhj7zxtYI7AXktXxzafl8xCqE(Lcom/android/bips/discovery/ManualDiscovery;Z)V
    .locals 0

    .line 0
    invoke-direct {p0, p1}, Lcom/android/bips/discovery/ManualDiscovery;->lambda$onStart$1(Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$96RpvSiLI3nn2RiVKDNL-uSI51o(Lcom/android/bips/discovery/ManualDiscovery;Lcom/android/bips/discovery/DiscoveredPrinter;Lcom/android/bips/jni/LocalPrinterCapabilities;)V
    .locals 0

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/bips/discovery/ManualDiscovery;->lambda$onStart$0(Lcom/android/bips/discovery/DiscoveredPrinter;Lcom/android/bips/jni/LocalPrinterCapabilities;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmAddRequests(Lcom/android/bips/discovery/ManualDiscovery;)Ljava/util/List;
    .locals 0

    .line 0
    iget-object p0, p0, Lcom/android/bips/discovery/ManualDiscovery;->mAddRequests:Ljava/util/List;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmCapabilitiesCache(Lcom/android/bips/discovery/ManualDiscovery;)Lcom/android/bips/ipp/CapabilitiesCache;
    .locals 0

    .line 0
    iget-object p0, p0, Lcom/android/bips/discovery/ManualDiscovery;->mCapabilitiesCache:Lcom/android/bips/ipp/CapabilitiesCache;

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 3

    const/16 v0, 0x8

    .line 43
    new-array v0, v0, [Landroid/net/Uri;

    const-string v1, "ipp://host:631/ipp/print"

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const-string v1, "ipp://host:80/ipp/print"

    .line 44
    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, v0, v2

    const-string v1, "ipp://host:631/ipp/printer"

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    const/4 v2, 0x2

    aput-object v1, v0, v2

    const-string v1, "ipp://host:631/ipp"

    .line 45
    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    const/4 v2, 0x3

    aput-object v1, v0, v2

    const-string v1, "ipp://host:631/"

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    const/4 v2, 0x4

    aput-object v1, v0, v2

    const-string v1, "ipps://host:631/ipp/print"

    .line 46
    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    const/4 v2, 0x5

    aput-object v1, v0, v2

    const-string v1, "ipps://host:443/ipp/print"

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    const/4 v2, 0x6

    aput-object v1, v0, v2

    const-string v1, "ipps://host:10443/ipp/print"

    .line 47
    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    const/4 v2, 0x7

    aput-object v1, v0, v2

    sput-object v0, Lcom/android/bips/discovery/ManualDiscovery;->IPP_URIS:[Landroid/net/Uri;

    return-void
.end method

.method public constructor <init>(Lcom/android/bips/BuiltInPrintService;)V
    .locals 0

    .line 54
    invoke-direct {p0, p1}, Lcom/android/bips/discovery/SavedDiscovery;-><init>(Lcom/android/bips/BuiltInPrintService;)V

    .line 51
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/android/bips/discovery/ManualDiscovery;->mAddRequests:Ljava/util/List;

    .line 55
    invoke-virtual {p0}, Lcom/android/bips/discovery/Discovery;->getPrintService()Lcom/android/bips/BuiltInPrintService;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/bips/BuiltInPrintService;->getCapabilitiesCache()Lcom/android/bips/ipp/CapabilitiesCache;

    move-result-object p1

    iput-object p1, p0, Lcom/android/bips/discovery/ManualDiscovery;->mCapabilitiesCache:Lcom/android/bips/ipp/CapabilitiesCache;

    return-void
.end method

.method private synthetic lambda$onStart$0(Lcom/android/bips/discovery/DiscoveredPrinter;Lcom/android/bips/jni/LocalPrinterCapabilities;)V
    .locals 0

    if-eqz p2, :cond_0

    .line 68
    invoke-virtual {p0, p1}, Lcom/android/bips/discovery/Discovery;->printerFound(Lcom/android/bips/discovery/DiscoveredPrinter;)V

    :cond_0
    return-void
.end method

.method private synthetic lambda$onStart$1(Z)V
    .locals 4

    if-eqz p1, :cond_0

    .line 65
    invoke-virtual {p0}, Lcom/android/bips/discovery/SavedDiscovery;->getSavedPrinters()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/bips/discovery/DiscoveredPrinter;

    .line 66
    iget-object v1, p0, Lcom/android/bips/discovery/ManualDiscovery;->mCapabilitiesCache:Lcom/android/bips/ipp/CapabilitiesCache;

    new-instance v2, Lcom/android/bips/discovery/ManualDiscovery$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0, v0}, Lcom/android/bips/discovery/ManualDiscovery$$ExternalSyntheticLambda1;-><init>(Lcom/android/bips/discovery/ManualDiscovery;Lcom/android/bips/discovery/DiscoveredPrinter;)V

    const/4 v3, 0x0

    invoke-virtual {v1, v0, v3, v2}, Lcom/android/bips/ipp/CapabilitiesCache;->request(Lcom/android/bips/discovery/DiscoveredPrinter;ZLcom/android/bips/ipp/CapabilitiesCache$OnLocalPrinterCapabilities;)V

    goto :goto_0

    .line 73
    :cond_0
    invoke-virtual {p0}, Lcom/android/bips/discovery/Discovery;->allPrintersLost()V

    :cond_1
    return-void
.end method


# virtual methods
.method public addManualPrinter(Landroid/net/Uri;Lcom/android/bips/discovery/ManualDiscovery$PrinterAddCallback;)V
    .locals 11

    .line 99
    invoke-virtual {p1}, Landroid/net/Uri;->getPort()I

    move-result v0

    .line 100
    invoke-virtual {p1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v1

    .line 101
    invoke-virtual {p1}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v2

    .line 102
    invoke-virtual {p1}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object p1

    .line 105
    new-instance v3, Ljava/util/LinkedHashSet;

    invoke-direct {v3}, Ljava/util/LinkedHashSet;-><init>()V

    .line 106
    sget-object v4, Lcom/android/bips/discovery/ManualDiscovery;->IPP_URIS:[Landroid/net/Uri;

    array-length v5, v4

    const/4 v6, 0x0

    :goto_0
    if-ge v6, v5, :cond_3

    aget-object v7, v4, v6

    .line 107
    invoke-virtual {v7}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v8

    .line 108
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_0

    invoke-virtual {v8, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_0

    goto :goto_3

    .line 112
    :cond_0
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, ":"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v10, -0x1

    if-ne v0, v10, :cond_1

    invoke-virtual {v7}, Landroid/net/Uri;->getPort()I

    move-result v10

    goto :goto_1

    :cond_1
    move v10, v0

    :goto_1
    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 113
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v10

    if-eqz v10, :cond_2

    invoke-virtual {v7}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v10

    goto :goto_2

    :cond_2
    move-object v10, v1

    .line 114
    :goto_2
    invoke-virtual {v7}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object v7

    invoke-virtual {v7, v8}, Landroid/net/Uri$Builder;->scheme(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v7

    invoke-virtual {v7, v9}, Landroid/net/Uri$Builder;->encodedAuthority(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v7

    invoke-virtual {v7, v10}, Landroid/net/Uri$Builder;->path(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v7

    .line 115
    invoke-virtual {v7}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v7

    .line 116
    invoke-interface {v3, v7}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :goto_3
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 119
    :cond_3
    iget-object p1, p0, Lcom/android/bips/discovery/ManualDiscovery;->mAddRequests:Ljava/util/List;

    new-instance v0, Lcom/android/bips/discovery/ManualDiscovery$CapabilitiesFinder;

    invoke-direct {v0, p0, v3, p2}, Lcom/android/bips/discovery/ManualDiscovery$CapabilitiesFinder;-><init>(Lcom/android/bips/discovery/ManualDiscovery;Ljava/util/Collection;Lcom/android/bips/discovery/ManualDiscovery$PrinterAddCallback;)V

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public cancelAddManualPrinter(Lcom/android/bips/discovery/ManualDiscovery$PrinterAddCallback;)V
    .locals 3

    .line 127
    iget-object v0, p0, Lcom/android/bips/discovery/ManualDiscovery;->mAddRequests:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/bips/discovery/ManualDiscovery$CapabilitiesFinder;

    .line 128
    invoke-static {v1}, Lcom/android/bips/discovery/ManualDiscovery$CapabilitiesFinder;->-$$Nest$fgetmFinalCallback(Lcom/android/bips/discovery/ManualDiscovery$CapabilitiesFinder;)Lcom/android/bips/discovery/ManualDiscovery$PrinterAddCallback;

    move-result-object v2

    if-ne v2, p1, :cond_0

    .line 129
    iget-object p0, p0, Lcom/android/bips/discovery/ManualDiscovery;->mAddRequests:Ljava/util/List;

    invoke-interface {p0, v1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 130
    invoke-virtual {v1}, Lcom/android/bips/discovery/ManualDiscovery$CapabilitiesFinder;->cancel()V

    :cond_1
    return-void
.end method

.method onStart()V
    .locals 3

    .line 63
    new-instance v0, Lcom/android/bips/util/WifiMonitor;

    invoke-virtual {p0}, Lcom/android/bips/discovery/Discovery;->getPrintService()Lcom/android/bips/BuiltInPrintService;

    move-result-object v1

    new-instance v2, Lcom/android/bips/discovery/ManualDiscovery$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0}, Lcom/android/bips/discovery/ManualDiscovery$$ExternalSyntheticLambda0;-><init>(Lcom/android/bips/discovery/ManualDiscovery;)V

    invoke-direct {v0, v1, v2}, Lcom/android/bips/util/WifiMonitor;-><init>(Lcom/android/bips/BuiltInPrintService;Lcom/android/bips/util/WifiMonitor$Listener;)V

    iput-object v0, p0, Lcom/android/bips/discovery/ManualDiscovery;->mWifiMonitor:Lcom/android/bips/util/WifiMonitor;

    return-void
.end method

.method onStop()V
    .locals 1

    .line 81
    iget-object v0, p0, Lcom/android/bips/discovery/ManualDiscovery;->mWifiMonitor:Lcom/android/bips/util/WifiMonitor;

    invoke-virtual {v0}, Lcom/android/bips/util/WifiMonitor;->close()V

    .line 82
    invoke-virtual {p0}, Lcom/android/bips/discovery/Discovery;->allPrintersLost()V

    return-void
.end method
