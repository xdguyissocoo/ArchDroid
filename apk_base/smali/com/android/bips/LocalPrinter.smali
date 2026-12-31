.class Lcom/android/bips/LocalPrinter;
.super Ljava/lang/Object;
.source "LocalPrinter.java"

# interfaces
.implements Lcom/android/bips/ipp/CapabilitiesCache$OnLocalPrinterCapabilities;


# instance fields
.field private mCapabilities:Lcom/android/bips/jni/LocalPrinterCapabilities;

.field private mDiscoveredPrinter:Lcom/android/bips/discovery/DiscoveredPrinter;

.field private mFound:Z

.field private mLastSeenTime:J

.field private final mPrintService:Lcom/android/bips/BuiltInPrintService;

.field private final mPrinterId:Landroid/print/PrinterId;

.field private final mSession:Lcom/android/bips/LocalDiscoverySession;

.field private mTracking:Z

.field private mTrackingConnection:Lcom/android/bips/p2p/P2pPrinterConnection;


# direct methods
.method static bridge synthetic -$$Nest$fgetmPrintService(Lcom/android/bips/LocalPrinter;)Lcom/android/bips/BuiltInPrintService;
    .locals 0

    .line 0
    iget-object p0, p0, Lcom/android/bips/LocalPrinter;->mPrintService:Lcom/android/bips/BuiltInPrintService;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmTrackingConnection(Lcom/android/bips/LocalPrinter;Lcom/android/bips/p2p/P2pPrinterConnection;)V
    .locals 0

    .line 0
    iput-object p1, p0, Lcom/android/bips/LocalPrinter;->mTrackingConnection:Lcom/android/bips/p2p/P2pPrinterConnection;

    return-void
.end method

.method static constructor <clinit>()V
    .locals 0

    .line 0
    return-void
.end method

.method constructor <init>(Lcom/android/bips/BuiltInPrintService;Lcom/android/bips/LocalDiscoverySession;Lcom/android/bips/discovery/DiscoveredPrinter;)V
    .locals 2

    .line 59
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 51
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/bips/LocalPrinter;->mLastSeenTime:J

    const/4 v0, 0x1

    .line 52
    iput-boolean v0, p0, Lcom/android/bips/LocalPrinter;->mFound:Z

    const/4 v0, 0x0

    .line 53
    iput-boolean v0, p0, Lcom/android/bips/LocalPrinter;->mTracking:Z

    .line 60
    iput-object p1, p0, Lcom/android/bips/LocalPrinter;->mPrintService:Lcom/android/bips/BuiltInPrintService;

    .line 61
    iput-object p2, p0, Lcom/android/bips/LocalPrinter;->mSession:Lcom/android/bips/LocalDiscoverySession;

    .line 62
    iput-object p3, p0, Lcom/android/bips/LocalPrinter;->mDiscoveredPrinter:Lcom/android/bips/discovery/DiscoveredPrinter;

    .line 63
    invoke-virtual {p3, p1}, Lcom/android/bips/discovery/DiscoveredPrinter;->getId(Landroid/printservice/PrintService;)Landroid/print/PrinterId;

    move-result-object p1

    iput-object p1, p0, Lcom/android/bips/LocalPrinter;->mPrinterId:Landroid/print/PrinterId;

    return-void
.end method

.method private startTracking()V
    .locals 4

    const/4 v0, 0x1

    .line 192
    iput-boolean v0, p0, Lcom/android/bips/LocalPrinter;->mTracking:Z

    .line 193
    iget-object v0, p0, Lcom/android/bips/LocalPrinter;->mTrackingConnection:Lcom/android/bips/p2p/P2pPrinterConnection;

    if-eqz v0, :cond_0

    return-void

    .line 198
    :cond_0
    iget-object v0, p0, Lcom/android/bips/LocalPrinter;->mDiscoveredPrinter:Lcom/android/bips/discovery/DiscoveredPrinter;

    invoke-static {v0}, Lcom/android/bips/p2p/P2pUtils;->isP2p(Lcom/android/bips/discovery/DiscoveredPrinter;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/android/bips/LocalPrinter;->mPrintService:Lcom/android/bips/BuiltInPrintService;

    iget-object v1, p0, Lcom/android/bips/LocalPrinter;->mDiscoveredPrinter:Lcom/android/bips/discovery/DiscoveredPrinter;

    .line 199
    invoke-static {v0, v1}, Lcom/android/bips/p2p/P2pUtils;->isOnConnectedInterface(Lcom/android/bips/BuiltInPrintService;Lcom/android/bips/discovery/DiscoveredPrinter;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 200
    :cond_1
    new-instance v0, Lcom/android/bips/LocalPrinter$1;

    invoke-direct {v0, p0}, Lcom/android/bips/LocalPrinter$1;-><init>(Lcom/android/bips/LocalPrinter;)V

    .line 218
    new-instance v1, Lcom/android/bips/p2p/P2pPrinterConnection;

    iget-object v2, p0, Lcom/android/bips/LocalPrinter;->mPrintService:Lcom/android/bips/BuiltInPrintService;

    iget-object v3, p0, Lcom/android/bips/LocalPrinter;->mDiscoveredPrinter:Lcom/android/bips/discovery/DiscoveredPrinter;

    invoke-direct {v1, v2, v3, v0}, Lcom/android/bips/p2p/P2pPrinterConnection;-><init>(Lcom/android/bips/BuiltInPrintService;Lcom/android/bips/discovery/DiscoveredPrinter;Lcom/android/bips/discovery/ConnectionListener;)V

    iput-object v1, p0, Lcom/android/bips/LocalPrinter;->mTrackingConnection:Lcom/android/bips/p2p/P2pPrinterConnection;

    :cond_2
    return-void
.end method


# virtual methods
.method createPrinterInfo(Z)Landroid/print/PrinterInfo;
    .locals 5

    .line 87
    iget-object v0, p0, Lcom/android/bips/LocalPrinter;->mCapabilities:Lcom/android/bips/jni/LocalPrinterCapabilities;

    const v1, 0x7f04000a

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-nez v0, :cond_1

    .line 88
    iget-object v0, p0, Lcom/android/bips/LocalPrinter;->mDiscoveredPrinter:Lcom/android/bips/discovery/DiscoveredPrinter;

    invoke-static {v0}, Lcom/android/bips/p2p/P2pUtils;->isP2p(Lcom/android/bips/discovery/DiscoveredPrinter;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 90
    new-instance p1, Landroid/print/PrinterInfo$Builder;

    iget-object v0, p0, Lcom/android/bips/LocalPrinter;->mPrinterId:Landroid/print/PrinterId;

    iget-object v2, p0, Lcom/android/bips/LocalPrinter;->mDiscoveredPrinter:Lcom/android/bips/discovery/DiscoveredPrinter;

    iget-object v2, v2, Lcom/android/bips/discovery/DiscoveredPrinter;->name:Ljava/lang/String;

    invoke-direct {p1, v0, v2, v3}, Landroid/print/PrinterInfo$Builder;-><init>(Landroid/print/PrinterId;Ljava/lang/String;I)V

    .line 93
    invoke-virtual {p1, v1}, Landroid/print/PrinterInfo$Builder;->setIconResourceId(I)Landroid/print/PrinterInfo$Builder;

    move-result-object p1

    iget-object v0, p0, Lcom/android/bips/LocalPrinter;->mPrintService:Lcom/android/bips/BuiltInPrintService;

    iget-object v1, p0, Lcom/android/bips/LocalPrinter;->mDiscoveredPrinter:Lcom/android/bips/discovery/DiscoveredPrinter;

    .line 94
    invoke-virtual {v0, v1}, Lcom/android/bips/BuiltInPrintService;->getDescription(Lcom/android/bips/discovery/DiscoveredPrinter;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/print/PrinterInfo$Builder;->setDescription(Ljava/lang/String;)Landroid/print/PrinterInfo$Builder;

    move-result-object p1

    .line 95
    invoke-virtual {p0}, Lcom/android/bips/LocalPrinter;->getMoreOptionsActivityPendingIntent()Landroid/app/PendingIntent;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/print/PrinterInfo$Builder;->setInfoIntent(Landroid/app/PendingIntent;)Landroid/print/PrinterInfo$Builder;

    move-result-object p0

    .line 96
    invoke-virtual {p0}, Landroid/print/PrinterInfo$Builder;->build()Landroid/print/PrinterInfo;

    move-result-object p0

    return-object p0

    :cond_0
    if-nez p1, :cond_2

    return-object v2

    .line 101
    :cond_1
    iget-boolean p1, v0, Lcom/android/bips/jni/LocalPrinterCapabilities;->isSupported:Z

    if-nez p1, :cond_2

    return-object v2

    .line 107
    :cond_2
    iget-object p1, p0, Lcom/android/bips/LocalPrinter;->mPrintService:Lcom/android/bips/BuiltInPrintService;

    invoke-virtual {p1}, Lcom/android/bips/BuiltInPrintService;->getDiscovery()Lcom/android/bips/discovery/Discovery;

    move-result-object p1

    iget-object v0, p0, Lcom/android/bips/LocalPrinter;->mDiscoveredPrinter:Lcom/android/bips/discovery/DiscoveredPrinter;

    .line 108
    invoke-virtual {v0}, Lcom/android/bips/discovery/DiscoveredPrinter;->getUri()Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/android/bips/discovery/Discovery;->getPrinter(Landroid/net/Uri;)Lcom/android/bips/discovery/DiscoveredPrinter;

    move-result-object p1

    if-nez p1, :cond_3

    return-object v2

    .line 113
    :cond_3
    iget-boolean v0, p0, Lcom/android/bips/LocalPrinter;->mFound:Z

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/android/bips/LocalPrinter;->mCapabilities:Lcom/android/bips/jni/LocalPrinterCapabilities;

    if-eqz v0, :cond_4

    move v0, v3

    goto :goto_0

    :cond_4
    const/4 v0, 0x0

    .line 114
    :goto_0
    new-instance v2, Landroid/print/PrinterInfo$Builder;

    iget-object v4, p0, Lcom/android/bips/LocalPrinter;->mPrinterId:Landroid/print/PrinterId;

    iget-object p1, p1, Lcom/android/bips/discovery/DiscoveredPrinter;->name:Ljava/lang/String;

    if-eqz v0, :cond_5

    goto :goto_1

    :cond_5
    const/4 v3, 0x3

    .line 116
    :goto_1
    invoke-direct {v2, v4, p1, v3}, Landroid/print/PrinterInfo$Builder;-><init>(Landroid/print/PrinterId;Ljava/lang/String;I)V

    .line 117
    invoke-virtual {v2, v1}, Landroid/print/PrinterInfo$Builder;->setIconResourceId(I)Landroid/print/PrinterInfo$Builder;

    move-result-object p1

    iget-object v0, p0, Lcom/android/bips/LocalPrinter;->mPrintService:Lcom/android/bips/BuiltInPrintService;

    iget-object v1, p0, Lcom/android/bips/LocalPrinter;->mDiscoveredPrinter:Lcom/android/bips/discovery/DiscoveredPrinter;

    .line 118
    invoke-virtual {v0, v1}, Lcom/android/bips/BuiltInPrintService;->getDescription(Lcom/android/bips/discovery/DiscoveredPrinter;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/print/PrinterInfo$Builder;->setDescription(Ljava/lang/String;)Landroid/print/PrinterInfo$Builder;

    move-result-object p1

    .line 119
    invoke-virtual {p0}, Lcom/android/bips/LocalPrinter;->getMoreOptionsActivityPendingIntent()Landroid/app/PendingIntent;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/print/PrinterInfo$Builder;->setInfoIntent(Landroid/app/PendingIntent;)Landroid/print/PrinterInfo$Builder;

    move-result-object p1

    .line 121
    iget-object v0, p0, Lcom/android/bips/LocalPrinter;->mCapabilities:Lcom/android/bips/jni/LocalPrinterCapabilities;

    if-eqz v0, :cond_6

    .line 123
    new-instance v0, Landroid/print/PrinterCapabilitiesInfo$Builder;

    iget-object v1, p0, Lcom/android/bips/LocalPrinter;->mPrinterId:Landroid/print/PrinterId;

    invoke-direct {v0, v1}, Landroid/print/PrinterCapabilitiesInfo$Builder;-><init>(Landroid/print/PrinterId;)V

    .line 125
    iget-object v1, p0, Lcom/android/bips/LocalPrinter;->mCapabilities:Lcom/android/bips/jni/LocalPrinterCapabilities;

    iget-object p0, p0, Lcom/android/bips/LocalPrinter;->mPrintService:Lcom/android/bips/BuiltInPrintService;

    invoke-virtual {v1, p0, v0}, Lcom/android/bips/jni/LocalPrinterCapabilities;->buildCapabilities(Lcom/android/bips/BuiltInPrintService;Landroid/print/PrinterCapabilitiesInfo$Builder;)V

    .line 126
    invoke-virtual {v0}, Landroid/print/PrinterCapabilitiesInfo$Builder;->build()Landroid/print/PrinterCapabilitiesInfo;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/print/PrinterInfo$Builder;->setCapabilities(Landroid/print/PrinterCapabilitiesInfo;)Landroid/print/PrinterInfo$Builder;

    .line 129
    :cond_6
    invoke-virtual {p1}, Landroid/print/PrinterInfo$Builder;->build()Landroid/print/PrinterInfo;

    move-result-object p0

    return-object p0
.end method

.method found(Lcom/android/bips/discovery/DiscoveredPrinter;)V
    .locals 3

    .line 160
    iput-object p1, p0, Lcom/android/bips/LocalPrinter;->mDiscoveredPrinter:Lcom/android/bips/discovery/DiscoveredPrinter;

    .line 161
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/bips/LocalPrinter;->mLastSeenTime:J

    const/4 p1, 0x1

    .line 162
    iput-boolean p1, p0, Lcom/android/bips/LocalPrinter;->mFound:Z

    .line 165
    iget-object p1, p0, Lcom/android/bips/LocalPrinter;->mPrintService:Lcom/android/bips/BuiltInPrintService;

    invoke-virtual {p1}, Lcom/android/bips/BuiltInPrintService;->getCapabilitiesCache()Lcom/android/bips/ipp/CapabilitiesCache;

    move-result-object p1

    iget-object v0, p0, Lcom/android/bips/LocalPrinter;->mDiscoveredPrinter:Lcom/android/bips/discovery/DiscoveredPrinter;

    .line 166
    invoke-virtual {p1, v0}, Lcom/android/bips/ipp/CapabilitiesCache;->get(Lcom/android/bips/discovery/DiscoveredPrinter;)Lcom/android/bips/jni/LocalPrinterCapabilities;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 170
    invoke-virtual {p0, p1}, Lcom/android/bips/LocalPrinter;->onCapabilities(Lcom/android/bips/jni/LocalPrinterCapabilities;)V

    goto :goto_0

    .line 173
    :cond_0
    iget-object p1, p0, Lcom/android/bips/LocalPrinter;->mSession:Lcom/android/bips/LocalDiscoverySession;

    invoke-virtual {p1, p0}, Lcom/android/bips/LocalDiscoverySession;->handlePrinter(Lcom/android/bips/LocalPrinter;)V

    .line 174
    iget-object p1, p0, Lcom/android/bips/LocalPrinter;->mDiscoveredPrinter:Lcom/android/bips/discovery/DiscoveredPrinter;

    invoke-static {p1}, Lcom/android/bips/p2p/P2pUtils;->isP2p(Lcom/android/bips/discovery/DiscoveredPrinter;)Z

    move-result p1

    if-nez p1, :cond_1

    .line 175
    iget-object p1, p0, Lcom/android/bips/LocalPrinter;->mPrintService:Lcom/android/bips/BuiltInPrintService;

    invoke-virtual {p1}, Lcom/android/bips/BuiltInPrintService;->getCapabilitiesCache()Lcom/android/bips/ipp/CapabilitiesCache;

    move-result-object p1

    iget-object v0, p0, Lcom/android/bips/LocalPrinter;->mDiscoveredPrinter:Lcom/android/bips/discovery/DiscoveredPrinter;

    iget-object v1, p0, Lcom/android/bips/LocalPrinter;->mSession:Lcom/android/bips/LocalDiscoverySession;

    iget-object v2, p0, Lcom/android/bips/LocalPrinter;->mPrinterId:Landroid/print/PrinterId;

    .line 176
    invoke-virtual {v1, v2}, Lcom/android/bips/LocalDiscoverySession;->isPriority(Landroid/print/PrinterId;)Z

    move-result v1

    .line 175
    invoke-virtual {p1, v0, v1, p0}, Lcom/android/bips/ipp/CapabilitiesCache;->request(Lcom/android/bips/discovery/DiscoveredPrinter;ZLcom/android/bips/ipp/CapabilitiesCache$OnLocalPrinterCapabilities;)V

    goto :goto_0

    .line 177
    :cond_1
    iget-boolean p1, p0, Lcom/android/bips/LocalPrinter;->mTracking:Z

    if-eqz p1, :cond_2

    .line 178
    invoke-direct {p0}, Lcom/android/bips/LocalPrinter;->startTracking()V

    :cond_2
    :goto_0
    return-void
.end method

.method public getAddress()Ljava/net/InetAddress;
    .locals 0

    .line 68
    iget-object p0, p0, Lcom/android/bips/LocalPrinter;->mCapabilities:Lcom/android/bips/jni/LocalPrinterCapabilities;

    if-eqz p0, :cond_0

    .line 69
    iget-object p0, p0, Lcom/android/bips/jni/LocalPrinterCapabilities;->inetAddress:Ljava/net/InetAddress;

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method getCapabilities()Lcom/android/bips/jni/LocalPrinterCapabilities;
    .locals 0

    .line 82
    iget-object p0, p0, Lcom/android/bips/LocalPrinter;->mCapabilities:Lcom/android/bips/jni/LocalPrinterCapabilities;

    return-object p0
.end method

.method public getMoreOptionsActivityPendingIntent()Landroid/app/PendingIntent;
    .locals 5

    .line 257
    iget-object v0, p0, Lcom/android/bips/LocalPrinter;->mPrintService:Lcom/android/bips/BuiltInPrintService;

    iget-object v1, p0, Lcom/android/bips/LocalPrinter;->mPrinterId:Landroid/print/PrinterId;

    .line 259
    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    new-instance v2, Landroid/content/Intent;

    iget-object v3, p0, Lcom/android/bips/LocalPrinter;->mPrintService:Lcom/android/bips/BuiltInPrintService;

    const-class v4, Lcom/android/bips/ui/MoreOptionsActivity;

    invoke-direct {v2, v3, v4}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 261
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/content/Intent;->setIdentifier(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v2

    const-string v3, "EXTRA_PRINTER_ID"

    iget-object p0, p0, Lcom/android/bips/LocalPrinter;->mPrinterId:Landroid/print/PrinterId;

    .line 262
    invoke-virtual {v2, v3, p0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    move-result-object p0

    const/high16 v2, 0xc000000

    .line 257
    invoke-static {v0, v1, p0, v2}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p0

    return-object p0
.end method

.method getPrinterId()Landroid/print/PrinterId;
    .locals 0

    .line 148
    iget-object p0, p0, Lcom/android/bips/LocalPrinter;->mPrinterId:Landroid/print/PrinterId;

    return-object p0
.end method

.method public getUuid()Landroid/net/Uri;
    .locals 0

    .line 244
    iget-object p0, p0, Lcom/android/bips/LocalPrinter;->mDiscoveredPrinter:Lcom/android/bips/discovery/DiscoveredPrinter;

    iget-object p0, p0, Lcom/android/bips/discovery/DiscoveredPrinter;->uuid:Landroid/net/Uri;

    return-object p0
.end method

.method isExpired()Z
    .locals 4

    .line 76
    iget-boolean v0, p0, Lcom/android/bips/LocalPrinter;->mFound:Z

    if-nez v0, :cond_0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/android/bips/LocalPrinter;->mLastSeenTime:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0xbb8

    cmp-long p0, v0, v2

    if-lez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method isFound()Z
    .locals 0

    .line 153
    iget-boolean p0, p0, Lcom/android/bips/LocalPrinter;->mFound:Z

    return p0
.end method

.method notFound()V
    .locals 2

    const/4 v0, 0x0

    .line 238
    iput-boolean v0, p0, Lcom/android/bips/LocalPrinter;->mFound:Z

    .line 239
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/bips/LocalPrinter;->mLastSeenTime:J

    return-void
.end method

.method public onCapabilities(Lcom/android/bips/jni/LocalPrinterCapabilities;)V
    .locals 2

    .line 134
    iget-object v0, p0, Lcom/android/bips/LocalPrinter;->mSession:Lcom/android/bips/LocalDiscoverySession;

    invoke-virtual {v0}, Landroid/printservice/PrinterDiscoverySession;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/android/bips/LocalPrinter;->mSession:Lcom/android/bips/LocalDiscoverySession;

    iget-object v1, p0, Lcom/android/bips/LocalPrinter;->mPrinterId:Landroid/print/PrinterId;

    invoke-virtual {v0, v1}, Lcom/android/bips/LocalDiscoverySession;->isKnown(Landroid/print/PrinterId;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    if-nez p1, :cond_1

    .line 140
    iget-object p1, p0, Lcom/android/bips/LocalPrinter;->mSession:Lcom/android/bips/LocalDiscoverySession;

    iget-object p0, p0, Lcom/android/bips/LocalPrinter;->mPrinterId:Landroid/print/PrinterId;

    invoke-static {p0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/printservice/PrinterDiscoverySession;->removePrinters(Ljava/util/List;)V

    goto :goto_0

    .line 142
    :cond_1
    iput-object p1, p0, Lcom/android/bips/LocalPrinter;->mCapabilities:Lcom/android/bips/jni/LocalPrinterCapabilities;

    .line 143
    iget-object p1, p0, Lcom/android/bips/LocalPrinter;->mSession:Lcom/android/bips/LocalDiscoverySession;

    invoke-virtual {p1, p0}, Lcom/android/bips/LocalDiscoverySession;->handlePrinter(Lcom/android/bips/LocalPrinter;)V

    :cond_2
    :goto_0
    return-void
.end method

.method stopTracking()V
    .locals 1

    .line 227
    iget-object v0, p0, Lcom/android/bips/LocalPrinter;->mTrackingConnection:Lcom/android/bips/p2p/P2pPrinterConnection;

    if-eqz v0, :cond_0

    .line 228
    invoke-virtual {v0}, Lcom/android/bips/p2p/P2pPrinterConnection;->close()V

    const/4 v0, 0x0

    .line 229
    iput-object v0, p0, Lcom/android/bips/LocalPrinter;->mTrackingConnection:Lcom/android/bips/p2p/P2pPrinterConnection;

    :cond_0
    const/4 v0, 0x0

    .line 231
    iput-boolean v0, p0, Lcom/android/bips/LocalPrinter;->mTracking:Z

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    .line 249
    iget-object p0, p0, Lcom/android/bips/LocalPrinter;->mDiscoveredPrinter:Lcom/android/bips/discovery/DiscoveredPrinter;

    invoke-virtual {p0}, Lcom/android/bips/discovery/DiscoveredPrinter;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public track()V
    .locals 0

    .line 188
    invoke-direct {p0}, Lcom/android/bips/LocalPrinter;->startTracking()V

    return-void
.end method
