.class Lcom/android/bips/LocalPrintJob;
.super Ljava/lang/Object;
.source "LocalPrintJob.java"

# interfaces
.implements Lcom/android/bips/discovery/Discovery$Listener;
.implements Lcom/android/bips/discovery/ConnectionListener;
.implements Lcom/android/bips/ipp/CapabilitiesCache$OnLocalPrinterCapabilities;


# static fields
.field private static final TAG:Ljava/lang/String; = "LocalPrintJob"


# instance fields
.field private final mBackend:Lcom/android/bips/ipp/Backend;

.field private mBlockedReasons:Ljava/util/ArrayList;

.field private mCapabilities:Lcom/android/bips/jni/LocalPrinterCapabilities;

.field private mCertificateStore:Lcom/android/bips/ipp/CertificateStore;

.field private mCompleteConsumer:Ljava/util/function/Consumer;

.field private mConnection:Lcom/android/bips/p2p/P2pPrinterConnection;

.field private mDiscoveryTimeout:Lcom/android/bips/DelayedAction;

.field private mPath:Landroid/net/Uri;

.field private final mPrintJob:Landroid/printservice/PrintJob;

.field private final mPrintService:Lcom/android/bips/BuiltInPrintService;

.field private mStartTime:J

.field private mState:I


# direct methods
.method public static synthetic $r8$lambda$PhV89tKYoaO5m9q6rtju5ZEo_fE(Lcom/android/bips/LocalPrintJob;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Lcom/android/bips/LocalPrintJob;->lambda$start$0()V

    return-void
.end method

.method public static synthetic $r8$lambda$s33cCrCDKjUL91x_GK1olTuKUKM(Lcom/android/bips/LocalPrintJob;Lcom/android/bips/ipp/JobStatus;)V
    .locals 0

    .line 0
    invoke-direct {p0, p1}, Lcom/android/bips/LocalPrintJob;->handleJobStatus(Lcom/android/bips/ipp/JobStatus;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 0

    .line 0
    return-void
.end method

.method constructor <init>(Lcom/android/bips/BuiltInPrintService;Lcom/android/bips/ipp/Backend;Landroid/printservice/PrintJob;)V
    .locals 1

    .line 81
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 76
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/bips/LocalPrintJob;->mBlockedReasons:Ljava/util/ArrayList;

    .line 82
    iput-object p1, p0, Lcom/android/bips/LocalPrintJob;->mPrintService:Lcom/android/bips/BuiltInPrintService;

    .line 83
    iput-object p2, p0, Lcom/android/bips/LocalPrintJob;->mBackend:Lcom/android/bips/ipp/Backend;

    .line 84
    iput-object p3, p0, Lcom/android/bips/LocalPrintJob;->mPrintJob:Landroid/printservice/PrintJob;

    .line 85
    invoke-virtual {p1}, Lcom/android/bips/BuiltInPrintService;->getCertificateStore()Lcom/android/bips/ipp/CertificateStore;

    move-result-object p2

    iput-object p2, p0, Lcom/android/bips/LocalPrintJob;->mCertificateStore:Lcom/android/bips/ipp/CertificateStore;

    const/4 p2, 0x0

    .line 86
    iput p2, p0, Lcom/android/bips/LocalPrintJob;->mState:I

    .line 89
    invoke-virtual {p3}, Landroid/printservice/PrintJob;->start()Z

    const p0, 0x7f08003f

    .line 90
    invoke-virtual {p1, p0}, Landroid/printservice/PrintService;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p3, p0}, Landroid/printservice/PrintJob;->block(Ljava/lang/String;)Z

    return-void
.end method

.method private deliver()V
    .locals 5

    .line 260
    iget-object v0, p0, Lcom/android/bips/LocalPrintJob;->mCapabilities:Lcom/android/bips/jni/LocalPrinterCapabilities;

    iget-object v0, v0, Lcom/android/bips/jni/LocalPrinterCapabilities;->path:Ljava/lang/String;

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 261
    invoke-virtual {v0}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v1

    const-string v2, "ipps"

    invoke-virtual {v2, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Landroid/net/Uri;->getPort()I

    move-result v1

    if-lez v1, :cond_0

    iget-object v1, p0, Lcom/android/bips/LocalPrintJob;->mPath:Landroid/net/Uri;

    .line 262
    invoke-virtual {v1}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v1

    const-string v3, "ipp"

    invoke-virtual {v3, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 263
    iget-object v1, p0, Lcom/android/bips/LocalPrintJob;->mPath:Landroid/net/Uri;

    invoke-virtual {v1}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/net/Uri$Builder;->scheme(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lcom/android/bips/LocalPrintJob;->mPath:Landroid/net/Uri;

    invoke-virtual {v4}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ":"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 264
    invoke-virtual {v0}, Landroid/net/Uri;->getPort()I

    move-result v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 263
    invoke-virtual {v1, v0}, Landroid/net/Uri$Builder;->encodedAuthority(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    .line 264
    invoke-virtual {v0}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v0

    iput-object v0, p0, Lcom/android/bips/LocalPrintJob;->mPath:Landroid/net/Uri;

    .line 268
    :cond_0
    iget-object v0, p0, Lcom/android/bips/LocalPrintJob;->mCapabilities:Lcom/android/bips/jni/LocalPrinterCapabilities;

    iget-object v0, v0, Lcom/android/bips/jni/LocalPrinterCapabilities;->certificate:[B

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/android/bips/LocalPrintJob;->mPath:Landroid/net/Uri;

    invoke-virtual {v0}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const/4 v0, 0x4

    .line 269
    iput v0, p0, Lcom/android/bips/LocalPrintJob;->mState:I

    .line 270
    iget-object v0, p0, Lcom/android/bips/LocalPrintJob;->mPrintJob:Landroid/printservice/PrintJob;

    iget-object v1, p0, Lcom/android/bips/LocalPrintJob;->mPrintService:Lcom/android/bips/BuiltInPrintService;

    const v2, 0x7f08002c

    invoke-virtual {v1, v2}, Landroid/printservice/PrintService;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/printservice/PrintJob;->block(Ljava/lang/String;)Z

    .line 271
    iget-object v0, p0, Lcom/android/bips/LocalPrintJob;->mPrintService:Lcom/android/bips/BuiltInPrintService;

    iget-object v1, p0, Lcom/android/bips/LocalPrintJob;->mCapabilities:Lcom/android/bips/jni/LocalPrinterCapabilities;

    iget-object v1, v1, Lcom/android/bips/jni/LocalPrinterCapabilities;->name:Ljava/lang/String;

    iget-object v2, p0, Lcom/android/bips/LocalPrintJob;->mPrintJob:Landroid/printservice/PrintJob;

    .line 272
    invoke-virtual {v2}, Landroid/printservice/PrintJob;->getInfo()Landroid/print/PrintJobInfo;

    move-result-object v2

    invoke-virtual {v2}, Landroid/print/PrintJobInfo;->getPrinterId()Landroid/print/PrinterId;

    move-result-object v2

    iget-object p0, p0, Lcom/android/bips/LocalPrintJob;->mCapabilities:Lcom/android/bips/jni/LocalPrinterCapabilities;

    iget-object p0, p0, Lcom/android/bips/jni/LocalPrinterCapabilities;->uuid:Ljava/lang/String;

    const/4 v3, 0x0

    .line 271
    invoke-virtual {v0, v1, v2, p0, v3}, Lcom/android/bips/BuiltInPrintService;->notifyCertificateChange(Ljava/lang/String;Landroid/print/PrinterId;Ljava/lang/String;[B)V

    goto :goto_0

    :cond_1
    const/4 v0, 0x3

    .line 274
    iput v0, p0, Lcom/android/bips/LocalPrintJob;->mState:I

    .line 275
    iget-object v0, p0, Lcom/android/bips/LocalPrintJob;->mPrintJob:Landroid/printservice/PrintJob;

    invoke-virtual {v0}, Landroid/printservice/PrintJob;->start()Z

    .line 276
    iget-object v0, p0, Lcom/android/bips/LocalPrintJob;->mBackend:Lcom/android/bips/ipp/Backend;

    iget-object v1, p0, Lcom/android/bips/LocalPrintJob;->mPath:Landroid/net/Uri;

    iget-object v2, p0, Lcom/android/bips/LocalPrintJob;->mPrintJob:Landroid/printservice/PrintJob;

    iget-object v3, p0, Lcom/android/bips/LocalPrintJob;->mCapabilities:Lcom/android/bips/jni/LocalPrinterCapabilities;

    new-instance v4, Lcom/android/bips/LocalPrintJob$$ExternalSyntheticLambda0;

    invoke-direct {v4, p0}, Lcom/android/bips/LocalPrintJob$$ExternalSyntheticLambda0;-><init>(Lcom/android/bips/LocalPrintJob;)V

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/android/bips/ipp/Backend;->print(Landroid/net/Uri;Landroid/printservice/PrintJob;Lcom/android/bips/jni/LocalPrinterCapabilities;Ljava/util/function/Consumer;)V

    :goto_0
    return-void
.end method

.method private finish(ZLjava/lang/String;)V
    .locals 1

    .line 370
    iget-object v0, p0, Lcom/android/bips/LocalPrintJob;->mPrintService:Lcom/android/bips/BuiltInPrintService;

    invoke-virtual {v0}, Lcom/android/bips/BuiltInPrintService;->getDiscovery()Lcom/android/bips/discovery/Discovery;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/android/bips/discovery/Discovery;->stop(Lcom/android/bips/discovery/Discovery$Listener;)V

    .line 371
    iget-object v0, p0, Lcom/android/bips/LocalPrintJob;->mDiscoveryTimeout:Lcom/android/bips/DelayedAction;

    if-eqz v0, :cond_0

    .line 372
    invoke-interface {v0}, Lcom/android/bips/DelayedAction;->cancel()V

    .line 374
    :cond_0
    iget-object v0, p0, Lcom/android/bips/LocalPrintJob;->mConnection:Lcom/android/bips/p2p/P2pPrinterConnection;

    if-eqz v0, :cond_1

    .line 375
    invoke-virtual {v0}, Lcom/android/bips/p2p/P2pPrinterConnection;->close()V

    .line 377
    :cond_1
    iget-object v0, p0, Lcom/android/bips/LocalPrintJob;->mPrintService:Lcom/android/bips/BuiltInPrintService;

    invoke-virtual {v0}, Lcom/android/bips/BuiltInPrintService;->unlockWifi()V

    .line 378
    iget-object v0, p0, Lcom/android/bips/LocalPrintJob;->mBackend:Lcom/android/bips/ipp/Backend;

    invoke-virtual {v0}, Lcom/android/bips/ipp/Backend;->closeDocument()V

    if-eqz p1, :cond_2

    .line 381
    iget-object p1, p0, Lcom/android/bips/LocalPrintJob;->mPrintJob:Landroid/printservice/PrintJob;

    invoke-virtual {p1}, Landroid/printservice/PrintJob;->start()Z

    .line 382
    iget-object p1, p0, Lcom/android/bips/LocalPrintJob;->mPrintJob:Landroid/printservice/PrintJob;

    invoke-virtual {p1}, Landroid/printservice/PrintJob;->complete()Z

    goto :goto_0

    .line 383
    :cond_2
    iget p1, p0, Lcom/android/bips/LocalPrintJob;->mState:I

    const/4 v0, 0x5

    if-ne p1, v0, :cond_3

    .line 384
    iget-object p1, p0, Lcom/android/bips/LocalPrintJob;->mPrintJob:Landroid/printservice/PrintJob;

    invoke-virtual {p1}, Landroid/printservice/PrintJob;->cancel()Z

    goto :goto_0

    .line 386
    :cond_3
    iget-object p1, p0, Lcom/android/bips/LocalPrintJob;->mPrintJob:Landroid/printservice/PrintJob;

    invoke-virtual {p1, p2}, Landroid/printservice/PrintJob;->fail(Ljava/lang/String;)Z

    :goto_0
    const/4 p1, 0x6

    .line 388
    iput p1, p0, Lcom/android/bips/LocalPrintJob;->mState:I

    .line 389
    iget-object p1, p0, Lcom/android/bips/LocalPrintJob;->mCompleteConsumer:Ljava/util/function/Consumer;

    invoke-interface {p1, p0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    return-void
.end method

.method private getJobCompletedAnalyticsBundle(Ljava/lang/String;)Landroid/os/Bundle;
    .locals 4

    .line 411
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 412
    iget-object v1, p0, Lcom/android/bips/LocalPrintJob;->mPrintJob:Landroid/printservice/PrintJob;

    invoke-virtual {v1}, Landroid/printservice/PrintJob;->getId()Landroid/print/PrintJobId;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "job_id"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 413
    const-string v1, "date_time"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V

    .line 415
    const-string v1, "location"

    const-string v2, "United States"

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 417
    const-string v1, "user_id"

    const-string v2, "userid"

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 418
    const-string v1, "result"

    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 420
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iget-wide p0, p0, Lcom/android/bips/LocalPrintJob;->mStartTime:J

    sub-long/2addr v1, p0

    .line 419
    const-string p0, "elapsed_time_all"

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V

    return-object v0
.end method

.method private getStringifiedBlockedReasons()Ljava/lang/String;
    .locals 2

    .line 397
    new-instance v0, Ljava/util/StringJoiner;

    const-string v1, "|"

    invoke-direct {v0, v1}, Ljava/util/StringJoiner;-><init>(Ljava/lang/CharSequence;)V

    .line 398
    iget-object p0, p0, Lcom/android/bips/LocalPrintJob;->mBlockedReasons:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 399
    invoke-virtual {v0, v1}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    goto :goto_0

    .line 401
    :cond_0
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private handleBadCertificate(Lcom/android/bips/ipp/JobStatus;)V
    .locals 3

    .line 349
    invoke-virtual {p1}, Lcom/android/bips/ipp/JobStatus;->getCertificate()[B

    move-result-object p1

    const v0, 0x7f080024

    if-nez p1, :cond_0

    .line 352
    iget-object p1, p0, Lcom/android/bips/LocalPrintJob;->mPrintJob:Landroid/printservice/PrintJob;

    iget-object p0, p0, Lcom/android/bips/LocalPrintJob;->mPrintService:Lcom/android/bips/BuiltInPrintService;

    invoke-virtual {p0, v0}, Landroid/printservice/PrintService;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/printservice/PrintJob;->fail(Ljava/lang/String;)Z

    goto :goto_0

    :cond_0
    const/4 v1, 0x4

    .line 355
    iput v1, p0, Lcom/android/bips/LocalPrintJob;->mState:I

    .line 356
    iget-object v1, p0, Lcom/android/bips/LocalPrintJob;->mPrintJob:Landroid/printservice/PrintJob;

    iget-object v2, p0, Lcom/android/bips/LocalPrintJob;->mPrintService:Lcom/android/bips/BuiltInPrintService;

    invoke-virtual {v2, v0}, Landroid/printservice/PrintService;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/printservice/PrintJob;->block(Ljava/lang/String;)Z

    .line 357
    iget-object v0, p0, Lcom/android/bips/LocalPrintJob;->mPrintService:Lcom/android/bips/BuiltInPrintService;

    iget-object v1, p0, Lcom/android/bips/LocalPrintJob;->mCapabilities:Lcom/android/bips/jni/LocalPrinterCapabilities;

    iget-object v1, v1, Lcom/android/bips/jni/LocalPrinterCapabilities;->name:Ljava/lang/String;

    iget-object v2, p0, Lcom/android/bips/LocalPrintJob;->mPrintJob:Landroid/printservice/PrintJob;

    .line 358
    invoke-virtual {v2}, Landroid/printservice/PrintJob;->getInfo()Landroid/print/PrintJobInfo;

    move-result-object v2

    invoke-virtual {v2}, Landroid/print/PrintJobInfo;->getPrinterId()Landroid/print/PrinterId;

    move-result-object v2

    iget-object p0, p0, Lcom/android/bips/LocalPrintJob;->mCapabilities:Lcom/android/bips/jni/LocalPrinterCapabilities;

    iget-object p0, p0, Lcom/android/bips/jni/LocalPrinterCapabilities;->uuid:Ljava/lang/String;

    .line 357
    invoke-virtual {v0, v1, v2, p0, p1}, Lcom/android/bips/BuiltInPrintService;->notifyCertificateChange(Ljava/lang/String;Landroid/print/PrinterId;Ljava/lang/String;[B)V

    :goto_0
    return-void
.end method

.method private handleJobStatus(Lcom/android/bips/ipp/JobStatus;)V
    .locals 9

    .line 283
    invoke-virtual {p1}, Lcom/android/bips/ipp/JobStatus;->getCertificate()[B

    move-result-object v0

    if-eqz v0, :cond_0

    .line 284
    iget-object v1, p0, Lcom/android/bips/LocalPrintJob;->mCapabilities:Lcom/android/bips/jni/LocalPrinterCapabilities;

    if-eqz v1, :cond_0

    .line 286
    iget-object v2, p0, Lcom/android/bips/LocalPrintJob;->mCertificateStore:Lcom/android/bips/ipp/CertificateStore;

    iget-object v1, v1, Lcom/android/bips/jni/LocalPrinterCapabilities;->uuid:Ljava/lang/String;

    invoke-virtual {v2, v1}, Lcom/android/bips/ipp/CertificateStore;->get(Ljava/lang/String;)[B

    move-result-object v1

    if-nez v1, :cond_0

    .line 288
    iget-object v1, p0, Lcom/android/bips/LocalPrintJob;->mCertificateStore:Lcom/android/bips/ipp/CertificateStore;

    iget-object v2, p0, Lcom/android/bips/LocalPrintJob;->mCapabilities:Lcom/android/bips/jni/LocalPrinterCapabilities;

    iget-object v2, v2, Lcom/android/bips/jni/LocalPrinterCapabilities;->uuid:Ljava/lang/String;

    invoke-virtual {v1, v2, v0}, Lcom/android/bips/ipp/CertificateStore;->put(Ljava/lang/String;[B)V

    .line 292
    :cond_0
    iget-object v0, p0, Lcom/android/bips/LocalPrintJob;->mBlockedReasons:Ljava/util/ArrayList;

    invoke-virtual {p1}, Lcom/android/bips/ipp/JobStatus;->getBlockedReasons()Ljava/util/Set;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 294
    invoke-virtual {p1}, Lcom/android/bips/ipp/JobStatus;->getJobState()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v1

    const v2, -0x7ec30f97

    const/4 v3, -0x1

    const/4 v4, 0x2

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-eq v1, v2, :cond_3

    const v2, -0x56cb8344

    if-eq v1, v2, :cond_2

    const v2, 0x6eab08f

    if-eq v1, v2, :cond_1

    goto :goto_0

    :cond_1
    const-string v1, "print-job-running"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    move v0, v4

    goto :goto_1

    :cond_2
    const-string v1, "print-job-blocked"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    move v0, v6

    goto :goto_1

    :cond_3
    const-string v1, "print-job-complete"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    move v0, v5

    goto :goto_1

    :cond_4
    :goto_0
    move v0, v3

    :goto_1
    const/4 v1, 0x5

    if-eqz v0, :cond_a

    if-eq v0, v6, :cond_7

    if-eq v0, v4, :cond_5

    goto/16 :goto_3

    .line 340
    :cond_5
    iget p1, p0, Lcom/android/bips/LocalPrintJob;->mState:I

    if-ne p1, v1, :cond_6

    return-void

    .line 343
    :cond_6
    iget-object p0, p0, Lcom/android/bips/LocalPrintJob;->mPrintJob:Landroid/printservice/PrintJob;

    invoke-virtual {p0}, Landroid/printservice/PrintJob;->start()Z

    goto/16 :goto_3

    .line 330
    :cond_7
    iget v0, p0, Lcom/android/bips/LocalPrintJob;->mState:I

    if-ne v0, v1, :cond_8

    return-void

    .line 333
    :cond_8
    invoke-virtual {p1}, Lcom/android/bips/ipp/JobStatus;->getBlockedReasonId()I

    move-result p1

    if-nez p1, :cond_9

    const p1, 0x7f080026

    .line 335
    :cond_9
    iget-object v0, p0, Lcom/android/bips/LocalPrintJob;->mPrintService:Lcom/android/bips/BuiltInPrintService;

    invoke-virtual {v0, p1}, Landroid/printservice/PrintService;->getString(I)Ljava/lang/String;

    move-result-object p1

    .line 336
    iget-object p0, p0, Lcom/android/bips/LocalPrintJob;->mPrintJob:Landroid/printservice/PrintJob;

    invoke-virtual {p0, p1}, Landroid/printservice/PrintJob;->block(Ljava/lang/String;)Z

    goto/16 :goto_3

    .line 296
    :cond_a
    invoke-virtual {p1}, Lcom/android/bips/ipp/JobStatus;->getJobResult()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/bips/LocalPrintJob;->getJobCompletedAnalyticsBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v0

    .line 298
    invoke-virtual {p1}, Lcom/android/bips/ipp/JobStatus;->getJobResult()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v7

    const/4 v8, 0x3

    sparse-switch v7, :sswitch_data_0

    goto :goto_2

    :sswitch_0
    const-string v7, "job-success"

    invoke-virtual {v2, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_b

    move v3, v5

    goto :goto_2

    :sswitch_1
    const-string v7, "job-cancelled"

    invoke-virtual {v2, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_b

    move v3, v6

    goto :goto_2

    :sswitch_2
    const-string v7, "bad-certificate"

    invoke-virtual {v2, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_b

    move v3, v8

    goto :goto_2

    :sswitch_3
    const-string v7, "job-corrupt"

    invoke-virtual {v2, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_b

    move v3, v4

    :cond_b
    :goto_2
    const/4 v2, 0x0

    if-eqz v3, :cond_f

    const-string v7, "error_messages"

    if-eq v3, v6, :cond_e

    if-eq v3, v4, :cond_d

    if-eq v3, v8, :cond_c

    .line 320
    invoke-direct {p0, v5, v2}, Lcom/android/bips/LocalPrintJob;->finish(ZLjava/lang/String;)V

    .line 323
    invoke-direct {p0}, Lcom/android/bips/LocalPrintJob;->getStringifiedBlockedReasons()Ljava/lang/String;

    move-result-object p0

    .line 321
    invoke-virtual {v0, v7, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_3

    .line 316
    :cond_c
    invoke-direct {p0, p1}, Lcom/android/bips/LocalPrintJob;->handleBadCertificate(Lcom/android/bips/ipp/JobStatus;)V

    goto :goto_3

    .line 310
    :cond_d
    iget-object p1, p0, Lcom/android/bips/LocalPrintJob;->mPrintService:Lcom/android/bips/BuiltInPrintService;

    const v1, 0x7f08003e

    invoke-virtual {p1, v1}, Landroid/printservice/PrintService;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, v5, p1}, Lcom/android/bips/LocalPrintJob;->finish(ZLjava/lang/String;)V

    .line 313
    invoke-direct {p0}, Lcom/android/bips/LocalPrintJob;->getStringifiedBlockedReasons()Ljava/lang/String;

    move-result-object p0

    .line 311
    invoke-virtual {v0, v7, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_3

    .line 303
    :cond_e
    iput v1, p0, Lcom/android/bips/LocalPrintJob;->mState:I

    .line 304
    invoke-direct {p0, v5, v2}, Lcom/android/bips/LocalPrintJob;->finish(ZLjava/lang/String;)V

    .line 307
    invoke-direct {p0}, Lcom/android/bips/LocalPrintJob;->getStringifiedBlockedReasons()Ljava/lang/String;

    move-result-object p0

    .line 305
    invoke-virtual {v0, v7, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_3

    .line 300
    :cond_f
    invoke-direct {p0, v6, v2}, Lcom/android/bips/LocalPrintJob;->finish(ZLjava/lang/String;)V

    :goto_3
    return-void

    :sswitch_data_0
    .sparse-switch
        -0x2fbfa803 -> :sswitch_3
        -0xb301031 -> :sswitch_2
        0x2524df41 -> :sswitch_1
        0x2806b1f3 -> :sswitch_0
    .end sparse-switch
.end method

.method private synthetic lambda$start$0()V
    .locals 2

    .line 116
    iget v0, p0, Lcom/android/bips/LocalPrintJob;->mState:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 117
    iget-object v0, p0, Lcom/android/bips/LocalPrintJob;->mPrintService:Lcom/android/bips/BuiltInPrintService;

    const v1, 0x7f08002e

    invoke-virtual {v0, v1}, Landroid/printservice/PrintService;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-direct {p0, v1, v0}, Lcom/android/bips/LocalPrintJob;->finish(ZLjava/lang/String;)V

    :cond_0
    return-void
.end method


# virtual methods
.method cancel()V
    .locals 3

    .line 138
    iget v0, p0, Lcom/android/bips/LocalPrintJob;->mState:I

    const/4 v1, 0x1

    const/4 v2, 0x5

    if-eq v0, v1, :cond_1

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1

    const/4 v1, 0x3

    if-eq v0, v1, :cond_0

    const/4 v1, 0x4

    if-eq v0, v1, :cond_1

    goto :goto_0

    .line 149
    :cond_0
    iput v2, p0, Lcom/android/bips/LocalPrintJob;->mState:I

    .line 150
    iget-object v0, p0, Lcom/android/bips/LocalPrintJob;->mBackend:Lcom/android/bips/ipp/Backend;

    invoke-virtual {v0}, Lcom/android/bips/ipp/Backend;->cancel()V

    goto :goto_0

    .line 143
    :cond_1
    iput v2, p0, Lcom/android/bips/LocalPrintJob;->mState:I

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 144
    invoke-direct {p0, v0, v1}, Lcom/android/bips/LocalPrintJob;->finish(ZLjava/lang/String;)V

    .line 153
    :goto_0
    const-string v0, "job-cancelled"

    invoke-direct {p0, v0}, Lcom/android/bips/LocalPrintJob;->getJobCompletedAnalyticsBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v0

    .line 154
    const-string v1, "error_messages"

    invoke-direct {p0}, Lcom/android/bips/LocalPrintJob;->getStringifiedBlockedReasons()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, v1, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method getPrintJob()Landroid/printservice/PrintJob;
    .locals 0

    .line 236
    iget-object p0, p0, Lcom/android/bips/LocalPrintJob;->mPrintJob:Landroid/printservice/PrintJob;

    return-object p0
.end method

.method getPrintJobId()Landroid/print/PrintJobId;
    .locals 0

    .line 159
    iget-object p0, p0, Lcom/android/bips/LocalPrintJob;->mPrintJob:Landroid/printservice/PrintJob;

    invoke-virtual {p0}, Landroid/printservice/PrintJob;->getId()Landroid/print/PrintJobId;

    move-result-object p0

    return-object p0
.end method

.method public onCapabilities(Lcom/android/bips/jni/LocalPrinterCapabilities;)V
    .locals 2

    .line 242
    iget v0, p0, Lcom/android/bips/LocalPrintJob;->mState:I

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    return-void

    :cond_0
    if-nez p1, :cond_1

    .line 247
    iget-object p1, p0, Lcom/android/bips/LocalPrintJob;->mPrintService:Lcom/android/bips/BuiltInPrintService;

    const v0, 0x7f08002e

    invoke-virtual {p1, v0}, Landroid/printservice/PrintService;->getString(I)Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    invoke-direct {p0, v0, p1}, Lcom/android/bips/LocalPrintJob;->finish(ZLjava/lang/String;)V

    goto :goto_0

    .line 250
    :cond_1
    iget-object v0, p0, Lcom/android/bips/LocalPrintJob;->mDiscoveryTimeout:Lcom/android/bips/DelayedAction;

    if-eqz v0, :cond_2

    .line 251
    invoke-interface {v0}, Lcom/android/bips/DelayedAction;->cancel()V

    .line 253
    :cond_2
    iput-object p1, p0, Lcom/android/bips/LocalPrintJob;->mCapabilities:Lcom/android/bips/jni/LocalPrinterCapabilities;

    .line 254
    invoke-direct {p0}, Lcom/android/bips/LocalPrintJob;->deliver()V

    :goto_0
    return-void
.end method

.method public onConnectionComplete(Lcom/android/bips/discovery/DiscoveredPrinter;)V
    .locals 2

    .line 207
    iget v0, p0, Lcom/android/bips/LocalPrintJob;->mState:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    return-void

    :cond_0
    if-nez p1, :cond_1

    .line 212
    iget-object p1, p0, Lcom/android/bips/LocalPrintJob;->mPrintService:Lcom/android/bips/BuiltInPrintService;

    const v0, 0x7f080015

    invoke-virtual {p1, v0}, Landroid/printservice/PrintService;->getString(I)Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    invoke-direct {p0, v0, p1}, Lcom/android/bips/LocalPrintJob;->finish(ZLjava/lang/String;)V

    goto :goto_0

    .line 213
    :cond_1
    iget-object p1, p0, Lcom/android/bips/LocalPrintJob;->mPrintJob:Landroid/printservice/PrintJob;

    invoke-virtual {p1}, Landroid/printservice/PrintJob;->isBlocked()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 214
    iget-object p0, p0, Lcom/android/bips/LocalPrintJob;->mPrintJob:Landroid/printservice/PrintJob;

    invoke-virtual {p0}, Landroid/printservice/PrintJob;->start()Z

    :cond_2
    :goto_0
    return-void
.end method

.method public onConnectionDelayed(Z)V
    .locals 2

    .line 223
    iget v0, p0, Lcom/android/bips/LocalPrintJob;->mState:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    return-void

    :cond_0
    if-eqz p1, :cond_1

    .line 228
    iget-object p1, p0, Lcom/android/bips/LocalPrintJob;->mPrintJob:Landroid/printservice/PrintJob;

    iget-object p0, p0, Lcom/android/bips/LocalPrintJob;->mPrintService:Lcom/android/bips/BuiltInPrintService;

    const v0, 0x7f08000e

    invoke-virtual {p0, v0}, Landroid/printservice/PrintService;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/printservice/PrintJob;->block(Ljava/lang/String;)Z

    goto :goto_0

    .line 231
    :cond_1
    iget-object p0, p0, Lcom/android/bips/LocalPrintJob;->mPrintJob:Landroid/printservice/PrintJob;

    invoke-virtual {p0}, Landroid/printservice/PrintJob;->start()Z

    :goto_0
    return-void
.end method

.method public onPrinterFound(Lcom/android/bips/discovery/DiscoveredPrinter;)V
    .locals 5

    .line 164
    iget v0, p0, Lcom/android/bips/LocalPrintJob;->mState:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    return-void

    .line 167
    :cond_0
    iget-object v0, p0, Lcom/android/bips/LocalPrintJob;->mPrintService:Lcom/android/bips/BuiltInPrintService;

    invoke-virtual {p1, v0}, Lcom/android/bips/discovery/DiscoveredPrinter;->getId(Landroid/printservice/PrintService;)Landroid/print/PrinterId;

    move-result-object v0

    iget-object v2, p0, Lcom/android/bips/LocalPrintJob;->mPrintJob:Landroid/printservice/PrintJob;

    invoke-virtual {v2}, Landroid/printservice/PrintJob;->getInfo()Landroid/print/PrintJobInfo;

    move-result-object v2

    invoke-virtual {v2}, Landroid/print/PrintJobInfo;->getPrinterId()Landroid/print/PrinterId;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    return-void

    .line 173
    :cond_1
    invoke-static {p1}, Lcom/android/bips/p2p/P2pUtils;->isP2p(Lcom/android/bips/discovery/DiscoveredPrinter;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 175
    new-instance v0, Lcom/android/bips/p2p/P2pPrinterConnection;

    iget-object v1, p0, Lcom/android/bips/LocalPrintJob;->mPrintService:Lcom/android/bips/BuiltInPrintService;

    invoke-direct {v0, v1, p1, p0}, Lcom/android/bips/p2p/P2pPrinterConnection;-><init>(Lcom/android/bips/BuiltInPrintService;Lcom/android/bips/discovery/DiscoveredPrinter;Lcom/android/bips/discovery/ConnectionListener;)V

    iput-object v0, p0, Lcom/android/bips/LocalPrintJob;->mConnection:Lcom/android/bips/p2p/P2pPrinterConnection;

    return-void

    .line 179
    :cond_2
    iget-object v0, p0, Lcom/android/bips/LocalPrintJob;->mPrintService:Lcom/android/bips/BuiltInPrintService;

    invoke-static {v0, p1}, Lcom/android/bips/p2p/P2pUtils;->isOnConnectedInterface(Lcom/android/bips/BuiltInPrintService;Lcom/android/bips/discovery/DiscoveredPrinter;)Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/android/bips/LocalPrintJob;->mConnection:Lcom/android/bips/p2p/P2pPrinterConnection;

    if-nez v0, :cond_3

    .line 181
    new-instance v0, Lcom/android/bips/p2p/P2pPrinterConnection;

    iget-object v2, p0, Lcom/android/bips/LocalPrintJob;->mPrintService:Lcom/android/bips/BuiltInPrintService;

    invoke-direct {v0, v2, p1, p0}, Lcom/android/bips/p2p/P2pPrinterConnection;-><init>(Lcom/android/bips/BuiltInPrintService;Lcom/android/bips/discovery/DiscoveredPrinter;Lcom/android/bips/discovery/ConnectionListener;)V

    iput-object v0, p0, Lcom/android/bips/LocalPrintJob;->mConnection:Lcom/android/bips/p2p/P2pPrinterConnection;

    .line 185
    :cond_3
    iget-object v0, p0, Lcom/android/bips/LocalPrintJob;->mPrintService:Lcom/android/bips/BuiltInPrintService;

    invoke-virtual {v0}, Lcom/android/bips/BuiltInPrintService;->getDiscovery()Lcom/android/bips/discovery/Discovery;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/android/bips/discovery/Discovery;->stop(Lcom/android/bips/discovery/Discovery$Listener;)V

    const/4 v0, 0x2

    .line 186
    iput v0, p0, Lcom/android/bips/LocalPrintJob;->mState:I

    .line 187
    iget-object v0, p1, Lcom/android/bips/discovery/DiscoveredPrinter;->path:Landroid/net/Uri;

    iput-object v0, p0, Lcom/android/bips/LocalPrintJob;->mPath:Landroid/net/Uri;

    .line 189
    iget-object v0, p1, Lcom/android/bips/discovery/DiscoveredPrinter;->paths:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/Uri;

    .line 190
    invoke-virtual {v2}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v3

    const-string v4, "ipps"

    invoke-virtual {v4, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    .line 191
    iput-object v2, p0, Lcom/android/bips/LocalPrintJob;->mPath:Landroid/net/Uri;

    .line 196
    :cond_5
    iget-object v0, p0, Lcom/android/bips/LocalPrintJob;->mPrintService:Lcom/android/bips/BuiltInPrintService;

    invoke-virtual {v0}, Lcom/android/bips/BuiltInPrintService;->getCapabilitiesCache()Lcom/android/bips/ipp/CapabilitiesCache;

    move-result-object v0

    invoke-virtual {v0, p1, v1, p0}, Lcom/android/bips/ipp/CapabilitiesCache;->request(Lcom/android/bips/discovery/DiscoveredPrinter;ZLcom/android/bips/ipp/CapabilitiesCache$OnLocalPrinterCapabilities;)V

    return-void
.end method

.method public onPrinterLost(Lcom/android/bips/discovery/DiscoveredPrinter;)V
    .locals 0

    .line 0
    return-void
.end method

.method restart()V
    .locals 3

    .line 129
    iget v0, p0, Lcom/android/bips/LocalPrintJob;->mState:I

    const/4 v1, 0x4

    if-ne v0, v1, :cond_0

    .line 130
    iget-object v0, p0, Lcom/android/bips/LocalPrintJob;->mCapabilities:Lcom/android/bips/jni/LocalPrinterCapabilities;

    iget-object v1, p0, Lcom/android/bips/LocalPrintJob;->mCertificateStore:Lcom/android/bips/ipp/CertificateStore;

    iget-object v2, v0, Lcom/android/bips/jni/LocalPrinterCapabilities;->uuid:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/android/bips/ipp/CertificateStore;->get(Ljava/lang/String;)[B

    move-result-object v1

    iput-object v1, v0, Lcom/android/bips/jni/LocalPrinterCapabilities;->certificate:[B

    .line 131
    invoke-direct {p0}, Lcom/android/bips/LocalPrintJob;->deliver()V

    :cond_0
    return-void
.end method

.method start(Ljava/util/function/Consumer;)V
    .locals 2

    .line 100
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/bips/LocalPrintJob;->mStartTime:J

    .line 103
    iget v0, p0, Lcom/android/bips/LocalPrintJob;->mState:I

    if-eqz v0, :cond_0

    .line 104
    sget-object p1, Lcom/android/bips/LocalPrintJob;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Invalid start state "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Lcom/android/bips/LocalPrintJob;->mState:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 107
    :cond_0
    iget-object v0, p0, Lcom/android/bips/LocalPrintJob;->mPrintJob:Landroid/printservice/PrintJob;

    invoke-virtual {v0}, Landroid/printservice/PrintJob;->start()Z

    .line 110
    iget-object v0, p0, Lcom/android/bips/LocalPrintJob;->mPrintService:Lcom/android/bips/BuiltInPrintService;

    invoke-virtual {v0}, Lcom/android/bips/BuiltInPrintService;->lockWifi()V

    const/4 v0, 0x1

    .line 112
    iput v0, p0, Lcom/android/bips/LocalPrintJob;->mState:I

    .line 113
    iput-object p1, p0, Lcom/android/bips/LocalPrintJob;->mCompleteConsumer:Ljava/util/function/Consumer;

    .line 114
    iget-object p1, p0, Lcom/android/bips/LocalPrintJob;->mPrintService:Lcom/android/bips/BuiltInPrintService;

    new-instance v0, Lcom/android/bips/LocalPrintJob$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/android/bips/LocalPrintJob$$ExternalSyntheticLambda1;-><init>(Lcom/android/bips/LocalPrintJob;)V

    const v1, 0x1d4c0

    invoke-virtual {p1, v1, v0}, Lcom/android/bips/BuiltInPrintService;->delay(ILjava/lang/Runnable;)Lcom/android/bips/DelayedAction;

    move-result-object p1

    iput-object p1, p0, Lcom/android/bips/LocalPrintJob;->mDiscoveryTimeout:Lcom/android/bips/DelayedAction;

    .line 121
    iget-object p1, p0, Lcom/android/bips/LocalPrintJob;->mPrintService:Lcom/android/bips/BuiltInPrintService;

    invoke-virtual {p1}, Lcom/android/bips/BuiltInPrintService;->getDiscovery()Lcom/android/bips/discovery/Discovery;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/android/bips/discovery/Discovery;->start(Lcom/android/bips/discovery/Discovery$Listener;)V

    return-void
.end method
