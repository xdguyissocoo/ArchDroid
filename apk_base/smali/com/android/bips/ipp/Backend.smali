.class public Lcom/android/bips/ipp/Backend;
.super Ljava/lang/Object;
.source "Backend.java"

# interfaces
.implements Lcom/android/bips/jni/JobCallback;


# static fields
.field private static final TAG:Ljava/lang/String; = "Backend"


# instance fields
.field private isInit:Z

.field private final mContext:Landroid/content/Context;

.field private mCurrentJobStatus:Lcom/android/bips/ipp/JobStatus;

.field private mJobStatusListener:Ljava/util/function/Consumer;

.field private final mMainHandler:Landroid/os/Handler;

.field private mStartTask:Landroid/os/AsyncTask;


# direct methods
.method public static synthetic $r8$lambda$8mE-rweYxorYNR46OLK9kqN0d14(Lcom/android/bips/ipp/Backend;ILcom/android/bips/jni/JobCallbackParams;)V
    .locals 0

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/bips/ipp/Backend;->lambda$jobCallback$0(ILcom/android/bips/jni/JobCallbackParams;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmCurrentJobStatus(Lcom/android/bips/ipp/Backend;)Lcom/android/bips/ipp/JobStatus;
    .locals 0

    .line 0
    iget-object p0, p0, Lcom/android/bips/ipp/Backend;->mCurrentJobStatus:Lcom/android/bips/ipp/JobStatus;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmJobStatusListener(Lcom/android/bips/ipp/Backend;)Ljava/util/function/Consumer;
    .locals 0

    .line 0
    iget-object p0, p0, Lcom/android/bips/ipp/Backend;->mJobStatusListener:Ljava/util/function/Consumer;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmCurrentJobStatus(Lcom/android/bips/ipp/Backend;Lcom/android/bips/ipp/JobStatus;)V
    .locals 0

    .line 0
    iput-object p1, p0, Lcom/android/bips/ipp/Backend;->mCurrentJobStatus:Lcom/android/bips/ipp/JobStatus;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmJobStatusListener(Lcom/android/bips/ipp/Backend;Ljava/util/function/Consumer;)V
    .locals 0

    .line 0
    iput-object p1, p0, Lcom/android/bips/ipp/Backend;->mJobStatusListener:Ljava/util/function/Consumer;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmStartTask(Lcom/android/bips/ipp/Backend;Landroid/os/AsyncTask;)V
    .locals 0

    .line 0
    iput-object p1, p0, Lcom/android/bips/ipp/Backend;->mStartTask:Landroid/os/AsyncTask;

    return-void
.end method

.method static constructor <clinit>()V
    .locals 0

    .line 0
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 3

    .line 64
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 62
    iput-boolean v0, p0, Lcom/android/bips/ipp/Backend;->isInit:Z

    .line 67
    iput-object p1, p0, Lcom/android/bips/ipp/Backend;->mContext:Landroid/content/Context;

    .line 68
    new-instance v0, Landroid/os/Handler;

    invoke-virtual {p1}, Landroid/content/Context;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/android/bips/ipp/Backend;->mMainHandler:Landroid/os/Handler;

    .line 69
    monitor-enter p0

    .line 70
    :try_start_0
    iget-boolean v0, p0, Lcom/android/bips/ipp/Backend;->isInit:Z

    if-eqz v0, :cond_0

    .line 71
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    goto :goto_0

    .line 73
    :cond_0
    invoke-static {p1}, Lcom/android/bips/jni/PdfRender;->getInstance(Landroid/content/Context;)Lcom/android/bips/jni/PdfRender;

    .line 76
    const-string v0, "wfds"

    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    .line 79
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    iget-object v0, v0, Landroid/content/pm/ApplicationInfo;->dataDir:Ljava/lang/String;

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-virtual {p0, p0, v0, v1}, Lcom/android/bips/ipp/Backend;->nativeInit(Lcom/android/bips/jni/JobCallback;Ljava/lang/String;I)I

    const v0, 0x7f080005

    .line 80
    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    .line 81
    invoke-direct {p0, p1}, Lcom/android/bips/ipp/Backend;->getApplicationVersion(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    const-string v2, "Android"

    .line 82
    invoke-virtual {v2, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    .line 80
    invoke-virtual {p0, v0, p1, v1}, Lcom/android/bips/ipp/Backend;->nativeSetSourceInfo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x1

    .line 83
    iput-boolean p1, p0, Lcom/android/bips/ipp/Backend;->isInit:Z

    .line 84
    monitor-exit p0

    return-void

    :goto_0
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method private getApplicationVersion(Landroid/content/Context;)Ljava/lang/String;
    .locals 1

    .line 90
    :try_start_0
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    .line 91
    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p0

    .line 92
    iget-object p0, p0, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 94
    :catch_0
    const-string p0, "(unknown)"

    return-object p0
.end method

.method static getIp(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    const/16 v0, 0x2f

    .line 257
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 258
    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method private synthetic lambda$jobCallback$0(ILcom/android/bips/jni/JobCallbackParams;)V
    .locals 2

    .line 204
    new-instance v0, Lcom/android/bips/ipp/JobStatus$Builder;

    iget-object v1, p0, Lcom/android/bips/ipp/Backend;->mCurrentJobStatus:Lcom/android/bips/ipp/JobStatus;

    invoke-direct {v0, v1}, Lcom/android/bips/ipp/JobStatus$Builder;-><init>(Lcom/android/bips/ipp/JobStatus;)V

    .line 206
    iget v1, p2, Lcom/android/bips/jni/JobCallbackParams;->jobId:I

    invoke-virtual {v0, v1}, Lcom/android/bips/ipp/JobStatus$Builder;->setId(I)Lcom/android/bips/ipp/JobStatus$Builder;

    .line 208
    iget-object v1, p2, Lcom/android/bips/jni/JobCallbackParams;->certificate:[B

    if-eqz v1, :cond_0

    .line 209
    invoke-virtual {v0, v1}, Lcom/android/bips/ipp/JobStatus$Builder;->setCertificate([B)Lcom/android/bips/ipp/JobStatus$Builder;

    .line 212
    :cond_0
    iget-object v1, p2, Lcom/android/bips/jni/JobCallbackParams;->printerState:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 213
    invoke-direct {p0, v0, p2}, Lcom/android/bips/ipp/Backend;->updateBlockedReasons(Lcom/android/bips/ipp/JobStatus$Builder;Lcom/android/bips/jni/JobCallbackParams;)V

    goto :goto_0

    .line 214
    :cond_1
    iget-object v1, p2, Lcom/android/bips/jni/JobCallbackParams;->jobState:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_3

    .line 215
    iget-object v1, p2, Lcom/android/bips/jni/JobCallbackParams;->jobState:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/android/bips/ipp/JobStatus$Builder;->setJobState(Ljava/lang/String;)Lcom/android/bips/ipp/JobStatus$Builder;

    .line 216
    iget-object v1, p2, Lcom/android/bips/jni/JobCallbackParams;->jobDoneResult:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 217
    iget-object v1, p2, Lcom/android/bips/jni/JobCallbackParams;->jobDoneResult:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/android/bips/ipp/JobStatus$Builder;->setJobResult(Ljava/lang/String;)Lcom/android/bips/ipp/JobStatus$Builder;

    .line 219
    :cond_2
    invoke-direct {p0, v0, p2}, Lcom/android/bips/ipp/Backend;->updateBlockedReasons(Lcom/android/bips/ipp/JobStatus$Builder;Lcom/android/bips/jni/JobCallbackParams;)V

    .line 221
    :cond_3
    :goto_0
    invoke-virtual {v0}, Lcom/android/bips/ipp/JobStatus$Builder;->build()Lcom/android/bips/ipp/JobStatus;

    move-result-object p2

    iput-object p2, p0, Lcom/android/bips/ipp/Backend;->mCurrentJobStatus:Lcom/android/bips/ipp/JobStatus;

    .line 223
    iget-object v0, p0, Lcom/android/bips/ipp/Backend;->mJobStatusListener:Ljava/util/function/Consumer;

    if-eqz v0, :cond_4

    .line 224
    invoke-interface {v0, p2}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 227
    :cond_4
    iget-object p2, p0, Lcom/android/bips/ipp/Backend;->mCurrentJobStatus:Lcom/android/bips/ipp/JobStatus;

    invoke-virtual {p2}, Lcom/android/bips/ipp/JobStatus;->isJobDone()Z

    move-result p2

    if-eqz p2, :cond_5

    .line 228
    invoke-virtual {p0, p1}, Lcom/android/bips/ipp/Backend;->nativeEndJob(I)I

    .line 230
    new-instance p1, Lcom/android/bips/ipp/JobStatus;

    invoke-direct {p1}, Lcom/android/bips/ipp/JobStatus;-><init>()V

    iput-object p1, p0, Lcom/android/bips/ipp/Backend;->mCurrentJobStatus:Lcom/android/bips/ipp/JobStatus;

    const/4 p1, 0x0

    .line 231
    iput-object p1, p0, Lcom/android/bips/ipp/Backend;->mJobStatusListener:Ljava/util/function/Consumer;

    .line 233
    new-instance p1, Ljava/io/File;

    iget-object p0, p0, Lcom/android/bips/ipp/Backend;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    const-string p2, "jobs"

    invoke-direct {p1, p0, p2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {p1}, Lcom/android/bips/util/FileUtils;->deleteAll(Ljava/io/File;)V

    :cond_5
    return-void
.end method

.method private updateBlockedReasons(Lcom/android/bips/ipp/JobStatus$Builder;Lcom/android/bips/jni/JobCallbackParams;)V
    .locals 3

    .line 240
    iget-object p0, p2, Lcom/android/bips/jni/JobCallbackParams;->blockedReasons:[Ljava/lang/String;

    if-eqz p0, :cond_1

    array-length p0, p0

    if-lez p0, :cond_1

    .line 241
    invoke-virtual {p1}, Lcom/android/bips/ipp/JobStatus$Builder;->clearBlockedReasons()Lcom/android/bips/ipp/JobStatus$Builder;

    .line 242
    iget-object p0, p2, Lcom/android/bips/jni/JobCallbackParams;->blockedReasons:[Ljava/lang/String;

    array-length p2, p0

    const/4 v0, 0x0

    :goto_0
    if-ge v0, p2, :cond_1

    aget-object v1, p0, v0

    .line 243
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 244
    invoke-virtual {p1, v1}, Lcom/android/bips/ipp/JobStatus$Builder;->addBlockedReason(Ljava/lang/String;)Lcom/android/bips/ipp/JobStatus$Builder;

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method


# virtual methods
.method public cancel()V
    .locals 2

    .line 162
    iget-object v0, p0, Lcom/android/bips/ipp/Backend;->mStartTask:Landroid/os/AsyncTask;

    if-eqz v0, :cond_0

    const/4 p0, 0x1

    .line 164
    invoke-virtual {v0, p0}, Landroid/os/AsyncTask;->cancel(Z)Z

    goto :goto_0

    .line 165
    :cond_0
    iget-object v0, p0, Lcom/android/bips/ipp/Backend;->mCurrentJobStatus:Lcom/android/bips/ipp/JobStatus;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/android/bips/ipp/JobStatus;->getId()I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_1

    .line 167
    new-instance v0, Lcom/android/bips/ipp/CancelJobTask;

    iget-object v1, p0, Lcom/android/bips/ipp/Backend;->mCurrentJobStatus:Lcom/android/bips/ipp/JobStatus;

    invoke-virtual {v1}, Lcom/android/bips/ipp/JobStatus;->getId()I

    move-result v1

    invoke-direct {v0, p0, v1}, Lcom/android/bips/ipp/CancelJobTask;-><init>(Lcom/android/bips/ipp/Backend;I)V

    sget-object p0, Landroid/os/AsyncTask;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Void;

    .line 168
    invoke-virtual {v0, p0, v1}, Landroid/os/AsyncTask;->executeOnExecutor(Ljava/util/concurrent/Executor;[Ljava/lang/Object;)Landroid/os/AsyncTask;

    :cond_1
    :goto_0
    return-void
.end method

.method public close()V
    .locals 2

    .line 187
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "MTK_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Lcom/android/bips/ipp/Backend;->TAG:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/Throwable;

    invoke-direct {v1}, Ljava/lang/Throwable;-><init>()V

    invoke-static {v1}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 188
    monitor-enter p0

    .line 189
    :try_start_0
    iget-boolean v0, p0, Lcom/android/bips/ipp/Backend;->isInit:Z

    if-nez v0, :cond_0

    .line 190
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 192
    iput-boolean v0, p0, Lcom/android/bips/ipp/Backend;->isInit:Z

    .line 193
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/android/bips/ipp/Backend$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/android/bips/ipp/Backend$$ExternalSyntheticLambda1;-><init>(Lcom/android/bips/ipp/Backend;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 194
    iget-object v0, p0, Lcom/android/bips/ipp/Backend;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/android/bips/jni/PdfRender;->getInstance(Landroid/content/Context;)Lcom/android/bips/jni/PdfRender;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/bips/jni/PdfRender;->close()V

    .line 195
    monitor-exit p0

    return-void

    :goto_0
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public closeDocument()V
    .locals 0

    .line 179
    iget-object p0, p0, Lcom/android/bips/ipp/Backend;->mContext:Landroid/content/Context;

    invoke-static {p0}, Lcom/android/bips/jni/PdfRender;->getInstance(Landroid/content/Context;)Lcom/android/bips/jni/PdfRender;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/bips/jni/PdfRender;->closeDocument()V

    return-void
.end method

.method public getCapabilities(Landroid/net/Uri;JZLjava/util/function/Consumer;)Lcom/android/bips/ipp/GetCapabilitiesTask;
    .locals 9

    .line 103
    new-instance v8, Lcom/android/bips/ipp/Backend$1;

    move-object v0, v8

    move-object v1, p0

    move-object v2, p0

    move-object v3, p1

    move-wide v4, p2

    move v6, p4

    move-object v7, p5

    invoke-direct/range {v0 .. v7}, Lcom/android/bips/ipp/Backend$1;-><init>(Lcom/android/bips/ipp/Backend;Lcom/android/bips/ipp/Backend;Landroid/net/Uri;JZLjava/util/function/Consumer;)V

    .line 109
    sget-object p0, Landroid/os/AsyncTask;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;

    const/4 p1, 0x0

    new-array p1, p1, [Ljava/lang/Void;

    invoke-virtual {v8, p0, p1}, Landroid/os/AsyncTask;->executeOnExecutor(Ljava/util/concurrent/Executor;[Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-object v8
.end method

.method public jobCallback(ILcom/android/bips/jni/JobCallbackParams;)V
    .locals 2

    .line 201
    iget-object v0, p0, Lcom/android/bips/ipp/Backend;->mMainHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/bips/ipp/Backend$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1, p2}, Lcom/android/bips/ipp/Backend$$ExternalSyntheticLambda0;-><init>(Lcom/android/bips/ipp/Backend;ILcom/android/bips/jni/JobCallbackParams;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method native nativeCancelJob(I)I
.end method

.method native nativeEndJob(I)I
.end method

.method native nativeExit()I
.end method

.method native nativeGetCapabilities(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;JLcom/android/bips/jni/LocalPrinterCapabilities;)I
.end method

.method native nativeGetDefaultJobParameters(Lcom/android/bips/jni/LocalJobParams;)I
.end method

.method native nativeGetFinalJobParameters(Lcom/android/bips/jni/LocalJobParams;Lcom/android/bips/jni/LocalPrinterCapabilities;)I
.end method

.method native nativeInit(Lcom/android/bips/jni/JobCallback;Ljava/lang/String;I)I
.end method

.method native nativeSetSourceInfo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
.end method

.method native nativeStartJob(Ljava/lang/String;ILjava/lang/String;Lcom/android/bips/jni/LocalJobParams;Lcom/android/bips/jni/LocalPrinterCapabilities;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
.end method

.method public print(Landroid/net/Uri;Landroid/printservice/PrintJob;Lcom/android/bips/jni/LocalPrinterCapabilities;Ljava/util/function/Consumer;)V
    .locals 7

    .line 121
    iput-object p4, p0, Lcom/android/bips/ipp/Backend;->mJobStatusListener:Ljava/util/function/Consumer;

    .line 122
    new-instance p4, Lcom/android/bips/ipp/JobStatus;

    invoke-direct {p4}, Lcom/android/bips/ipp/JobStatus;-><init>()V

    iput-object p4, p0, Lcom/android/bips/ipp/Backend;->mCurrentJobStatus:Lcom/android/bips/ipp/JobStatus;

    .line 124
    new-instance p4, Lcom/android/bips/ipp/Backend$2;

    iget-object v2, p0, Lcom/android/bips/ipp/Backend;->mContext:Landroid/content/Context;

    move-object v0, p4

    move-object v1, p0

    move-object v3, p0

    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    invoke-direct/range {v0 .. v6}, Lcom/android/bips/ipp/Backend$2;-><init>(Lcom/android/bips/ipp/Backend;Landroid/content/Context;Lcom/android/bips/ipp/Backend;Landroid/net/Uri;Landroid/printservice/PrintJob;Lcom/android/bips/jni/LocalPrinterCapabilities;)V

    iput-object p4, p0, Lcom/android/bips/ipp/Backend;->mStartTask:Landroid/os/AsyncTask;

    .line 155
    sget-object p0, Landroid/os/AsyncTask;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;

    const/4 p1, 0x0

    new-array p1, p1, [Ljava/lang/Void;

    invoke-virtual {p4, p0, p1}, Landroid/os/AsyncTask;->executeOnExecutor(Ljava/util/concurrent/Executor;[Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-void
.end method
