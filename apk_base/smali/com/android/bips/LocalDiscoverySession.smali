.class Lcom/android/bips/LocalDiscoverySession;
.super Landroid/printservice/PrinterDiscoverySession;
.source "LocalDiscoverySession.java"

# interfaces
.implements Lcom/android/bips/discovery/Discovery$Listener;
.implements Landroid/print/PrintManager$PrintServiceRecommendationsChangeListener;
.implements Landroid/print/PrintManager$PrintServicesChangeListener;


# static fields
.field private static final TAG:Ljava/lang/String;


# instance fields
.field private mEnabledServices:Landroid/util/ArraySet;

.field private mExpirePrinters:Lcom/android/bips/DelayedAction;

.field private final mInfo:Lcom/android/bips/LocalDiscoverySessionInfo;

.field private mPrintManager:Landroid/print/PrintManager;

.field private final mPrintService:Lcom/android/bips/BuiltInPrintService;

.field private final mPrinters:Ljava/util/Map;

.field private final mPrintersOfOtherService:Landroid/util/ArrayMap;

.field private final mTrackingIds:Ljava/util/Set;


# direct methods
.method public static synthetic $r8$lambda$VMy9Hw0eLOD972UJ7KuyAvqdybE(Lcom/android/bips/LocalDiscoverySession;Lcom/android/bips/discovery/DiscoveredPrinter;Landroid/print/PrinterId;)Lcom/android/bips/LocalPrinter;
    .locals 0

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/bips/LocalDiscoverySession;->lambda$onPrinterFound$0(Lcom/android/bips/discovery/DiscoveredPrinter;Landroid/print/PrinterId;)Lcom/android/bips/LocalPrinter;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$rAuxU6gv4alvXCd60y6mgOGoHcI(Lcom/android/bips/LocalDiscoverySession;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Lcom/android/bips/LocalDiscoverySession;->lambda$monitorExpiredPrinters$1()V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 1

    .line 45
    const-class v0, Lcom/android/bips/LocalDiscoverySession;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/bips/LocalDiscoverySession;->TAG:Ljava/lang/String;

    return-void
.end method

.method constructor <init>(Lcom/android/bips/BuiltInPrintService;)V
    .locals 1

    .line 71
    invoke-direct {p0}, Landroid/printservice/PrinterDiscoverySession;-><init>()V

    .line 52
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/bips/LocalDiscoverySession;->mPrinters:Ljava/util/Map;

    .line 53
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/android/bips/LocalDiscoverySession;->mTrackingIds:Ljava/util/Set;

    .line 59
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    iput-object v0, p0, Lcom/android/bips/LocalDiscoverySession;->mEnabledServices:Landroid/util/ArraySet;

    .line 68
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Lcom/android/bips/LocalDiscoverySession;->mPrintersOfOtherService:Landroid/util/ArrayMap;

    .line 72
    iput-object p1, p0, Lcom/android/bips/LocalDiscoverySession;->mPrintService:Lcom/android/bips/BuiltInPrintService;

    .line 73
    const-class v0, Landroid/print/PrintManager;

    invoke-virtual {p1, v0}, Landroid/printservice/PrintService;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/print/PrintManager;

    iput-object v0, p0, Lcom/android/bips/LocalDiscoverySession;->mPrintManager:Landroid/print/PrintManager;

    .line 74
    new-instance v0, Lcom/android/bips/LocalDiscoverySessionInfo;

    invoke-direct {v0, p1}, Lcom/android/bips/LocalDiscoverySessionInfo;-><init>(Landroid/printservice/PrintService;)V

    iput-object v0, p0, Lcom/android/bips/LocalDiscoverySession;->mInfo:Lcom/android/bips/LocalDiscoverySessionInfo;

    return-void
.end method

.method private isHandledByOtherService(Lcom/android/bips/LocalPrinter;)Z
    .locals 5

    .line 268
    invoke-virtual {p1}, Lcom/android/bips/LocalPrinter;->getAddress()Ljava/net/InetAddress;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 273
    :cond_0
    iget-object v0, p0, Lcom/android/bips/LocalDiscoverySession;->mPrintersOfOtherService:Landroid/util/ArrayMap;

    invoke-virtual {p1}, Lcom/android/bips/LocalPrinter;->getAddress()Ljava/net/InetAddress;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/ArrayList;

    if-eqz p1, :cond_2

    .line 276
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_2

    .line 278
    iget-object v3, p0, Lcom/android/bips/LocalDiscoverySession;->mEnabledServices:Landroid/util/ArraySet;

    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/util/ArraySet;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    return v1
.end method

.method private synthetic lambda$monitorExpiredPrinters$1()V
    .locals 5

    const/4 v0, 0x0

    .line 189
    iput-object v0, p0, Lcom/android/bips/LocalDiscoverySession;->mExpirePrinters:Lcom/android/bips/DelayedAction;

    .line 191
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 193
    iget-object v1, p0, Lcom/android/bips/LocalDiscoverySession;->mPrinters:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v2, 0x1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/bips/LocalPrinter;

    .line 194
    invoke-virtual {v3}, Lcom/android/bips/LocalPrinter;->isExpired()Z

    move-result v4

    if-eqz v4, :cond_1

    .line 196
    invoke-virtual {v3}, Lcom/android/bips/LocalPrinter;->getPrinterId()Landroid/print/PrinterId;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 198
    :cond_1
    invoke-virtual {v3}, Lcom/android/bips/LocalPrinter;->isFound()Z

    move-result v3

    if-nez v3, :cond_0

    const/4 v2, 0x0

    goto :goto_0

    .line 202
    :cond_2
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/print/PrinterId;

    .line 203
    iget-object v4, p0, Lcom/android/bips/LocalDiscoverySession;->mPrinters:Ljava/util/Map;

    invoke-interface {v4, v3}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 205
    :cond_3
    invoke-virtual {p0, v0}, Landroid/printservice/PrinterDiscoverySession;->removePrinters(Ljava/util/List;)V

    if-nez v2, :cond_4

    .line 207
    invoke-direct {p0}, Lcom/android/bips/LocalDiscoverySession;->monitorExpiredPrinters()V

    :cond_4
    return-void
.end method

.method private synthetic lambda$onPrinterFound$0(Lcom/android/bips/discovery/DiscoveredPrinter;Landroid/print/PrinterId;)Lcom/android/bips/LocalPrinter;
    .locals 1

    .line 158
    new-instance p2, Lcom/android/bips/LocalPrinter;

    iget-object v0, p0, Lcom/android/bips/LocalDiscoverySession;->mPrintService:Lcom/android/bips/BuiltInPrintService;

    invoke-direct {p2, v0, p0, p1}, Lcom/android/bips/LocalPrinter;-><init>(Lcom/android/bips/BuiltInPrintService;Lcom/android/bips/LocalDiscoverySession;Lcom/android/bips/discovery/DiscoveredPrinter;)V

    return-object p2
.end method

.method private monitorExpiredPrinters()V
    .locals 3

    .line 187
    iget-object v0, p0, Lcom/android/bips/LocalDiscoverySession;->mExpirePrinters:Lcom/android/bips/DelayedAction;

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/android/bips/LocalDiscoverySession;->mPrinters:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 188
    iget-object v0, p0, Lcom/android/bips/LocalDiscoverySession;->mPrintService:Lcom/android/bips/BuiltInPrintService;

    new-instance v1, Lcom/android/bips/LocalDiscoverySession$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/android/bips/LocalDiscoverySession$$ExternalSyntheticLambda0;-><init>(Lcom/android/bips/LocalDiscoverySession;)V

    const/16 v2, 0xbb8

    invoke-virtual {v0, v2, v1}, Lcom/android/bips/BuiltInPrintService;->delay(ILjava/lang/Runnable;)Lcom/android/bips/DelayedAction;

    move-result-object v0

    iput-object v0, p0, Lcom/android/bips/LocalDiscoverySession;->mExpirePrinters:Lcom/android/bips/DelayedAction;

    :cond_0
    return-void
.end method

.method private onPrintServicesStateUpdated()V
    .locals 6

    .line 292
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 293
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 294
    iget-object v2, p0, Lcom/android/bips/LocalDiscoverySession;->mPrinters:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/bips/LocalPrinter;

    .line 295
    iget-object v4, p0, Lcom/android/bips/LocalDiscoverySession;->mInfo:Lcom/android/bips/LocalDiscoverySessionInfo;

    invoke-virtual {v3}, Lcom/android/bips/LocalPrinter;->getPrinterId()Landroid/print/PrinterId;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/android/bips/LocalDiscoverySessionInfo;->isKnownGood(Landroid/print/PrinterId;)Z

    move-result v4

    .line 296
    invoke-virtual {v3, v4}, Lcom/android/bips/LocalPrinter;->createPrinterInfo(Z)Landroid/print/PrinterInfo;

    move-result-object v4

    .line 298
    invoke-virtual {v3}, Lcom/android/bips/LocalPrinter;->getCapabilities()Lcom/android/bips/jni/LocalPrinterCapabilities;

    move-result-object v5

    if-eqz v5, :cond_0

    invoke-virtual {v3}, Lcom/android/bips/LocalPrinter;->isFound()Z

    move-result v5

    if-eqz v5, :cond_0

    .line 299
    invoke-direct {p0, v3}, Lcom/android/bips/LocalDiscoverySession;->isHandledByOtherService(Lcom/android/bips/LocalPrinter;)Z

    move-result v5

    if-nez v5, :cond_0

    if-eqz v4, :cond_0

    .line 300
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 302
    :cond_0
    invoke-virtual {v3}, Lcom/android/bips/LocalPrinter;->getPrinterId()Landroid/print/PrinterId;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 306
    :cond_1
    invoke-virtual {p0, v1}, Landroid/printservice/PrinterDiscoverySession;->removePrinters(Ljava/util/List;)V

    .line 307
    invoke-virtual {p0, v0}, Landroid/printservice/PrinterDiscoverySession;->addPrinters(Ljava/util/List;)V

    return-void
.end method


# virtual methods
.method handlePrinter(Lcom/android/bips/LocalPrinter;)V
    .locals 4

    .line 217
    iget-object v0, p0, Lcom/android/bips/LocalDiscoverySession;->mInfo:Lcom/android/bips/LocalDiscoverySessionInfo;

    invoke-virtual {p1}, Lcom/android/bips/LocalPrinter;->getPrinterId()Landroid/print/PrinterId;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/bips/LocalDiscoverySessionInfo;->isKnownGood(Landroid/print/PrinterId;)Z

    move-result v0

    .line 218
    invoke-virtual {p1, v0}, Lcom/android/bips/LocalPrinter;->createPrinterInfo(Z)Landroid/print/PrinterInfo;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 223
    :cond_0
    invoke-virtual {v0}, Landroid/print/PrinterInfo;->getStatus()I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_1

    invoke-virtual {p1}, Lcom/android/bips/LocalPrinter;->getUuid()Landroid/net/Uri;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 225
    iget-object v1, p0, Lcom/android/bips/LocalDiscoverySession;->mInfo:Lcom/android/bips/LocalDiscoverySessionInfo;

    invoke-virtual {p1}, Lcom/android/bips/LocalPrinter;->getPrinterId()Landroid/print/PrinterId;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/android/bips/LocalDiscoverySessionInfo;->setKnownGood(Landroid/print/PrinterId;)V

    .line 228
    :cond_1
    invoke-virtual {p0}, Landroid/printservice/PrinterDiscoverySession;->getPrinters()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/print/PrinterInfo;

    .line 229
    invoke-virtual {v2}, Landroid/print/PrinterInfo;->getId()Landroid/print/PrinterId;

    move-result-object v2

    invoke-virtual {v0}, Landroid/print/PrinterInfo;->getId()Landroid/print/PrinterId;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-virtual {v0}, Landroid/print/PrinterInfo;->getCapabilities()Landroid/print/PrinterCapabilitiesInfo;

    move-result-object v2

    if-nez v2, :cond_2

    return-void

    .line 241
    :cond_3
    invoke-direct {p0, p1}, Lcom/android/bips/LocalDiscoverySession;->isHandledByOtherService(Lcom/android/bips/LocalPrinter;)Z

    move-result p1

    if-nez p1, :cond_4

    .line 242
    invoke-static {v0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/printservice/PrinterDiscoverySession;->addPrinters(Ljava/util/List;)V

    :cond_4
    return-void
.end method

.method isKnown(Landroid/print/PrinterId;)Z
    .locals 0

    .line 257
    iget-object p0, p0, Lcom/android/bips/LocalDiscoverySession;->mPrinters:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method isPriority(Landroid/print/PrinterId;)Z
    .locals 0

    .line 250
    iget-object p0, p0, Lcom/android/bips/LocalDiscoverySession;->mTrackingIds:Ljava/util/Set;

    invoke-interface {p0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public onDestroy()V
    .locals 0

    .line 142
    iget-object p0, p0, Lcom/android/bips/LocalDiscoverySession;->mInfo:Lcom/android/bips/LocalDiscoverySessionInfo;

    invoke-virtual {p0}, Lcom/android/bips/LocalDiscoverySessionInfo;->save()V

    return-void
.end method

.method public onPrintServiceRecommendationsChanged()V
    .locals 8

    .line 312
    iget-object v0, p0, Lcom/android/bips/LocalDiscoverySession;->mPrintersOfOtherService:Landroid/util/ArrayMap;

    invoke-virtual {v0}, Landroid/util/ArrayMap;->clear()V

    .line 314
    iget-object v0, p0, Lcom/android/bips/LocalDiscoverySession;->mPrintManager:Landroid/print/PrintManager;

    invoke-virtual {v0}, Landroid/print/PrintManager;->getPrintServiceRecommendations()Ljava/util/List;

    move-result-object v0

    .line 316
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    .line 318
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/printservice/recommendation/RecommendationInfo;

    .line 319
    invoke-virtual {v3}, Landroid/printservice/recommendation/RecommendationInfo;->getPackageName()Ljava/lang/CharSequence;

    move-result-object v4

    invoke-interface {v4}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v4

    .line 321
    iget-object v5, p0, Lcom/android/bips/LocalDiscoverySession;->mPrintService:Lcom/android/bips/BuiltInPrintService;

    invoke-virtual {v5}, Landroid/printservice/PrintService;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1

    .line 322
    invoke-virtual {v3}, Landroid/printservice/recommendation/RecommendationInfo;->getDiscoveredPrinters()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/net/InetAddress;

    .line 323
    iget-object v6, p0, Lcom/android/bips/LocalDiscoverySession;->mPrintersOfOtherService:Landroid/util/ArrayMap;

    invoke-virtual {v6, v5}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/ArrayList;

    if-nez v6, :cond_0

    .line 326
    new-instance v6, Ljava/util/ArrayList;

    const/4 v7, 0x1

    invoke-direct {v6, v7}, Ljava/util/ArrayList;-><init>(I)V

    .line 327
    iget-object v7, p0, Lcom/android/bips/LocalDiscoverySession;->mPrintersOfOtherService:Landroid/util/ArrayMap;

    invoke-virtual {v7, v5, v6}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 330
    :cond_0
    invoke-virtual {v6, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 335
    :cond_2
    invoke-direct {p0}, Lcom/android/bips/LocalDiscoverySession;->onPrintServicesStateUpdated()V

    return-void
.end method

.method public onPrintServicesChanged()V
    .locals 5

    .line 340
    iget-object v0, p0, Lcom/android/bips/LocalDiscoverySession;->mEnabledServices:Landroid/util/ArraySet;

    invoke-virtual {v0}, Landroid/util/ArraySet;->clear()V

    .line 342
    iget-object v0, p0, Lcom/android/bips/LocalDiscoverySession;->mPrintManager:Landroid/print/PrintManager;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/print/PrintManager;->getPrintServices(I)Ljava/util/List;

    move-result-object v0

    .line 345
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    .line 347
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/printservice/PrintServiceInfo;

    .line 348
    invoke-virtual {v3}, Landroid/printservice/PrintServiceInfo;->getComponentName()Landroid/content/ComponentName;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v3

    .line 350
    iget-object v4, p0, Lcom/android/bips/LocalDiscoverySession;->mPrintService:Lcom/android/bips/BuiltInPrintService;

    invoke-virtual {v4}, Landroid/printservice/PrintService;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_0

    .line 351
    iget-object v4, p0, Lcom/android/bips/LocalDiscoverySession;->mEnabledServices:Landroid/util/ArraySet;

    invoke-virtual {v4, v3}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 355
    :cond_1
    invoke-direct {p0}, Lcom/android/bips/LocalDiscoverySession;->onPrintServicesStateUpdated()V

    return-void
.end method

.method public onPrinterFound(Lcom/android/bips/discovery/DiscoveredPrinter;)V
    .locals 3

    .line 151
    invoke-virtual {p0}, Landroid/printservice/PrinterDiscoverySession;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 152
    sget-object p0, Lcom/android/bips/LocalDiscoverySession;->TAG:Ljava/lang/String;

    const-string p1, "Destroyed; ignoring"

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 156
    :cond_0
    iget-object v0, p0, Lcom/android/bips/LocalDiscoverySession;->mPrintService:Lcom/android/bips/BuiltInPrintService;

    invoke-virtual {p1, v0}, Lcom/android/bips/discovery/DiscoveredPrinter;->getId(Landroid/printservice/PrintService;)Landroid/print/PrinterId;

    move-result-object v0

    .line 157
    iget-object v1, p0, Lcom/android/bips/LocalDiscoverySession;->mPrinters:Ljava/util/Map;

    new-instance v2, Lcom/android/bips/LocalDiscoverySession$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0, p1}, Lcom/android/bips/LocalDiscoverySession$$ExternalSyntheticLambda1;-><init>(Lcom/android/bips/LocalDiscoverySession;Lcom/android/bips/discovery/DiscoveredPrinter;)V

    invoke-interface {v1, v0, v2}, Ljava/util/Map;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/bips/LocalPrinter;

    .line 160
    invoke-virtual {v1, p1}, Lcom/android/bips/LocalPrinter;->found(Lcom/android/bips/discovery/DiscoveredPrinter;)V

    .line 161
    iget-object p0, p0, Lcom/android/bips/LocalDiscoverySession;->mTrackingIds:Ljava/util/Set;

    invoke-interface {p0, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    .line 162
    invoke-virtual {v1}, Lcom/android/bips/LocalPrinter;->track()V

    :cond_1
    return-void
.end method

.method public onPrinterLost(Lcom/android/bips/discovery/DiscoveredPrinter;)V
    .locals 2

    .line 173
    iget-object v0, p0, Lcom/android/bips/LocalDiscoverySession;->mPrintService:Lcom/android/bips/BuiltInPrintService;

    invoke-virtual {v0}, Lcom/android/bips/BuiltInPrintService;->getCapabilitiesCache()Lcom/android/bips/ipp/CapabilitiesCache;

    move-result-object v0

    iget-object v1, p1, Lcom/android/bips/discovery/DiscoveredPrinter;->path:Landroid/net/Uri;

    invoke-virtual {v0, v1}, Lcom/android/bips/ipp/CapabilitiesCache;->remove(Landroid/net/Uri;)Lcom/android/bips/jni/LocalPrinterCapabilities;

    .line 175
    iget-object v0, p0, Lcom/android/bips/LocalDiscoverySession;->mPrintService:Lcom/android/bips/BuiltInPrintService;

    invoke-virtual {p1, v0}, Lcom/android/bips/discovery/DiscoveredPrinter;->getId(Landroid/printservice/PrintService;)Landroid/print/PrinterId;

    move-result-object p1

    .line 176
    iget-object v0, p0, Lcom/android/bips/LocalDiscoverySession;->mPrinters:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/bips/LocalPrinter;

    if-nez p1, :cond_0

    return-void

    .line 181
    :cond_0
    invoke-virtual {p1}, Lcom/android/bips/LocalPrinter;->notFound()V

    .line 182
    invoke-virtual {p0, p1}, Lcom/android/bips/LocalDiscoverySession;->handlePrinter(Lcom/android/bips/LocalPrinter;)V

    .line 183
    invoke-direct {p0}, Lcom/android/bips/LocalDiscoverySession;->monitorExpiredPrinters()V

    return-void
.end method

.method public onStartPrinterDiscovery(Ljava/util/List;)V
    .locals 1

    .line 82
    iget-object p1, p0, Lcom/android/bips/LocalDiscoverySession;->mPrinters:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/bips/LocalPrinter;

    .line 83
    invoke-virtual {v0}, Lcom/android/bips/LocalPrinter;->notFound()V

    goto :goto_0

    .line 85
    :cond_0
    invoke-direct {p0}, Lcom/android/bips/LocalDiscoverySession;->monitorExpiredPrinters()V

    .line 87
    iget-object p1, p0, Lcom/android/bips/LocalDiscoverySession;->mPrintService:Lcom/android/bips/BuiltInPrintService;

    invoke-virtual {p1}, Lcom/android/bips/BuiltInPrintService;->getDiscovery()Lcom/android/bips/discovery/Discovery;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/android/bips/discovery/Discovery;->start(Lcom/android/bips/discovery/Discovery$Listener;)V

    .line 89
    iget-object p1, p0, Lcom/android/bips/LocalDiscoverySession;->mPrintManager:Landroid/print/PrintManager;

    const/4 v0, 0x0

    invoke-virtual {p1, p0, v0}, Landroid/print/PrintManager;->addPrintServicesChangeListener(Landroid/print/PrintManager$PrintServicesChangeListener;Landroid/os/Handler;)V

    .line 90
    invoke-virtual {p0}, Lcom/android/bips/LocalDiscoverySession;->onPrintServicesChanged()V

    .line 92
    iget-object p1, p0, Lcom/android/bips/LocalDiscoverySession;->mPrintManager:Landroid/print/PrintManager;

    invoke-virtual {p1, p0, v0}, Landroid/print/PrintManager;->addPrintServiceRecommendationsChangeListener(Landroid/print/PrintManager$PrintServiceRecommendationsChangeListener;Landroid/os/Handler;)V

    .line 93
    invoke-virtual {p0}, Lcom/android/bips/LocalDiscoverySession;->onPrintServiceRecommendationsChanged()V

    return-void
.end method

.method public onStartPrinterStateTracking(Landroid/print/PrinterId;)V
    .locals 1

    .line 119
    iget-object v0, p0, Lcom/android/bips/LocalDiscoverySession;->mPrinters:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/bips/LocalPrinter;

    .line 120
    iget-object p0, p0, Lcom/android/bips/LocalDiscoverySession;->mTrackingIds:Ljava/util/Set;

    invoke-interface {p0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    if-eqz v0, :cond_1

    .line 123
    invoke-virtual {v0}, Lcom/android/bips/LocalPrinter;->isFound()Z

    move-result p0

    if-nez p0, :cond_0

    goto :goto_0

    .line 126
    :cond_0
    invoke-virtual {v0}, Lcom/android/bips/LocalPrinter;->track()V

    :cond_1
    :goto_0
    return-void
.end method

.method public onStopPrinterDiscovery()V
    .locals 2

    .line 99
    iget-object v0, p0, Lcom/android/bips/LocalDiscoverySession;->mPrintService:Lcom/android/bips/BuiltInPrintService;

    invoke-virtual {v0}, Lcom/android/bips/BuiltInPrintService;->getDiscovery()Lcom/android/bips/discovery/Discovery;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/android/bips/discovery/Discovery;->stop(Lcom/android/bips/discovery/Discovery$Listener;)V

    .line 101
    iget-object v0, p0, Lcom/android/bips/LocalDiscoverySession;->mPrintService:Lcom/android/bips/BuiltInPrintService;

    const-class v1, Landroid/print/PrintManager;

    invoke-virtual {v0, v1}, Landroid/printservice/PrintService;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/print/PrintManager;

    .line 102
    invoke-virtual {v0, p0}, Landroid/print/PrintManager;->removePrintServicesChangeListener(Landroid/print/PrintManager$PrintServicesChangeListener;)V

    .line 103
    invoke-virtual {v0, p0}, Landroid/print/PrintManager;->removePrintServiceRecommendationsChangeListener(Landroid/print/PrintManager$PrintServiceRecommendationsChangeListener;)V

    .line 105
    iget-object v0, p0, Lcom/android/bips/LocalDiscoverySession;->mExpirePrinters:Lcom/android/bips/DelayedAction;

    if-eqz v0, :cond_0

    .line 106
    invoke-interface {v0}, Lcom/android/bips/DelayedAction;->cancel()V

    const/4 v0, 0x0

    .line 107
    iput-object v0, p0, Lcom/android/bips/LocalDiscoverySession;->mExpirePrinters:Lcom/android/bips/DelayedAction;

    :cond_0
    return-void
.end method

.method public onStopPrinterStateTracking(Landroid/print/PrinterId;)V
    .locals 1

    .line 132
    iget-object v0, p0, Lcom/android/bips/LocalDiscoverySession;->mPrinters:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/bips/LocalPrinter;

    if-eqz v0, :cond_0

    .line 134
    invoke-virtual {v0}, Lcom/android/bips/LocalPrinter;->stopTracking()V

    .line 136
    :cond_0
    iget-object p0, p0, Lcom/android/bips/LocalDiscoverySession;->mTrackingIds:Ljava/util/Set;

    invoke-interface {p0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public onValidatePrinters(Ljava/util/List;)V
    .locals 0

    .line 0
    return-void
.end method
