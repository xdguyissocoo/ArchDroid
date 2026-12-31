.class public Lcom/android/bips/jni/PdfRender;
.super Ljava/lang/Object;
.source "PdfRender.java"


# static fields
.field private static final DEBUG:Z = false

.field private static final TAG:Ljava/lang/String; = "PdfRender"

.field private static sInstance:Lcom/android/bips/jni/PdfRender;

.field private static final sLock:Ljava/lang/Object;


# instance fields
.field private mConnection:Landroid/content/ServiceConnection;

.field private final mContext:Landroid/content/Context;

.field private mCurrentFile:Ljava/lang/String;

.field private final mIntent:Landroid/content/Intent;

.field private mService:Lcom/android/bips/render/IPdfRender;


# direct methods
.method static bridge synthetic -$$Nest$fgetmContext(Lcom/android/bips/jni/PdfRender;)Landroid/content/Context;
    .locals 0

    .line 0
    iget-object p0, p0, Lcom/android/bips/jni/PdfRender;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmIntent(Lcom/android/bips/jni/PdfRender;)Landroid/content/Intent;
    .locals 0

    .line 0
    iget-object p0, p0, Lcom/android/bips/jni/PdfRender;->mIntent:Landroid/content/Intent;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmService(Lcom/android/bips/jni/PdfRender;Lcom/android/bips/render/IPdfRender;)V
    .locals 0

    .line 0
    iput-object p1, p0, Lcom/android/bips/jni/PdfRender;->mService:Lcom/android/bips/render/IPdfRender;

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetTAG()Ljava/lang/String;
    .locals 1

    .line 0
    sget-object v0, Lcom/android/bips/jni/PdfRender;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 1

    .line 47
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/android/bips/jni/PdfRender;->sLock:Ljava/lang/Object;

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 82
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 69
    new-instance v0, Lcom/android/bips/jni/PdfRender$1;

    invoke-direct {v0, p0}, Lcom/android/bips/jni/PdfRender$1;-><init>(Lcom/android/bips/jni/PdfRender;)V

    iput-object v0, p0, Lcom/android/bips/jni/PdfRender;->mConnection:Landroid/content/ServiceConnection;

    .line 83
    iput-object p1, p0, Lcom/android/bips/jni/PdfRender;->mContext:Landroid/content/Context;

    .line 84
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/android/bips/render/PdfRenderService;

    invoke-direct {v0, p1, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    iput-object v0, p0, Lcom/android/bips/jni/PdfRender;->mIntent:Landroid/content/Intent;

    .line 85
    iget-object p0, p0, Lcom/android/bips/jni/PdfRender;->mConnection:Landroid/content/ServiceConnection;

    const/4 v1, 0x1

    invoke-virtual {p1, v0, p0, v1}, Landroid/content/Context;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    return-void
.end method

.method public static getInstance(Landroid/content/Context;)Lcom/android/bips/jni/PdfRender;
    .locals 2

    .line 60
    sget-object v0, Lcom/android/bips/jni/PdfRender;->sLock:Ljava/lang/Object;

    monitor-enter v0

    .line 61
    :try_start_0
    sget-object v1, Lcom/android/bips/jni/PdfRender;->sInstance:Lcom/android/bips/jni/PdfRender;

    if-nez v1, :cond_0

    if-eqz p0, :cond_0

    .line 62
    new-instance v1, Lcom/android/bips/jni/PdfRender;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-direct {v1, p0}, Lcom/android/bips/jni/PdfRender;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/android/bips/jni/PdfRender;->sInstance:Lcom/android/bips/jni/PdfRender;

    goto :goto_0

    :catchall_0
    move-exception p0

    goto :goto_1

    .line 65
    :cond_0
    :goto_0
    sget-object p0, Lcom/android/bips/jni/PdfRender;->sInstance:Lcom/android/bips/jni/PdfRender;

    monitor-exit v0

    return-object p0

    .line 66
    :goto_1
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method


# virtual methods
.method public close()V
    .locals 2

    .line 90
    iget-object v0, p0, Lcom/android/bips/jni/PdfRender;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/android/bips/jni/PdfRender;->mConnection:Landroid/content/ServiceConnection;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V

    const/4 v0, 0x0

    .line 91
    iput-object v0, p0, Lcom/android/bips/jni/PdfRender;->mService:Lcom/android/bips/render/IPdfRender;

    .line 93
    sget-object p0, Lcom/android/bips/jni/PdfRender;->sLock:Ljava/lang/Object;

    monitor-enter p0

    .line 94
    :try_start_0
    sput-object v0, Lcom/android/bips/jni/PdfRender;->sInstance:Lcom/android/bips/jni/PdfRender;

    .line 95
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public closeDocument()V
    .locals 0

    .line 217
    iget-object p0, p0, Lcom/android/bips/jni/PdfRender;->mService:Lcom/android/bips/render/IPdfRender;

    if-nez p0, :cond_0

    return-void

    .line 222
    :cond_0
    :try_start_0
    invoke-interface {p0}, Lcom/android/bips/render/IPdfRender;->closeDocument()V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method public getPageSize(I)Lcom/android/bips/jni/SizeD;
    .locals 2

    .line 129
    iget-object p0, p0, Lcom/android/bips/jni/PdfRender;->mService:Lcom/android/bips/render/IPdfRender;

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    add-int/lit8 p1, p1, -0x1

    .line 134
    :try_start_0
    invoke-interface {p0, p1}, Lcom/android/bips/render/IPdfRender;->getPageSize(I)Lcom/android/bips/jni/SizeD;

    move-result-object p0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    .line 136
    sget-object p1, Lcom/android/bips/jni/PdfRender;->TAG:Ljava/lang/String;

    const-string v1, "getPageWidth failed"

    invoke-static {p1, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-object v0
.end method

.method public openDocument(Ljava/lang/String;)I
    .locals 4

    .line 104
    iget-object v0, p0, Lcom/android/bips/jni/PdfRender;->mService:Lcom/android/bips/render/IPdfRender;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 108
    :cond_0
    iget-object v0, p0, Lcom/android/bips/jni/PdfRender;->mCurrentFile:Ljava/lang/String;

    if-eqz v0, :cond_1

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 109
    invoke-virtual {p0}, Lcom/android/bips/jni/PdfRender;->closeDocument()V

    .line 113
    :cond_1
    :try_start_0
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const/high16 v2, 0x10000000

    invoke-static {v0, v2}, Landroid/os/ParcelFileDescriptor;->open(Ljava/io/File;I)Landroid/os/ParcelFileDescriptor;

    move-result-object v0

    .line 115
    iget-object p0, p0, Lcom/android/bips/jni/PdfRender;->mService:Lcom/android/bips/render/IPdfRender;

    invoke-interface {p0, v0}, Lcom/android/bips/render/IPdfRender;->openDocument(Landroid/os/ParcelFileDescriptor;)I

    move-result p0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    move-exception p0

    .line 117
    sget-object v0, Lcom/android/bips/jni/PdfRender;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Failed to open "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return v1
.end method

.method public renderPage(III)Landroid/graphics/Bitmap;
    .locals 2

    .line 201
    iget-object p0, p0, Lcom/android/bips/jni/PdfRender;->mService:Lcom/android/bips/render/IPdfRender;

    const/4 v0, 0x0

    if-eqz p0, :cond_1

    const/4 v1, 0x1

    if-ge p1, v1, :cond_0

    goto :goto_0

    :cond_0
    sub-int/2addr p1, v1

    .line 205
    :try_start_0
    invoke-interface {p0, p1, p2, p3}, Lcom/android/bips/render/IPdfRender;->renderPage(III)Landroid/graphics/Bitmap;

    move-result-object p0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    .line 207
    sget-object p1, Lcom/android/bips/jni/PdfRender;->TAG:Ljava/lang/String;

    const-string p2, "Render failed"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_1
    :goto_0
    return-object v0
.end method

.method public renderPageStripe(IIIIDLjava/nio/ByteBuffer;)Z
    .locals 10

    move-object v0, p0

    .line 157
    iget-object v1, v0, Lcom/android/bips/jni/PdfRender;->mService:Lcom/android/bips/render/IPdfRender;

    const/4 v2, 0x0

    if-nez v1, :cond_0

    return v2

    .line 162
    :cond_0
    :try_start_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 163
    iget-object v3, v0, Lcom/android/bips/jni/PdfRender;->mService:Lcom/android/bips/render/IPdfRender;

    const/4 v0, 0x1

    add-int/lit8 v4, p1, -0x1

    move v5, p2

    move v6, p3

    move v7, p4

    move-wide v8, p5

    invoke-interface/range {v3 .. v9}, Lcom/android/bips/render/IPdfRender;->renderPageStripe(IIIID)Landroid/os/ParcelFileDescriptor;

    move-result-object v1

    mul-int v3, p3, p4

    mul-int/lit8 v3, v3, 0x3

    const/high16 v4, 0x20000

    .line 168
    new-array v5, v4, [B

    .line 169
    new-instance v6, Landroid/os/ParcelFileDescriptor$AutoCloseInputStream;

    invoke-direct {v6, v1}, Landroid/os/ParcelFileDescriptor$AutoCloseInputStream;-><init>(Landroid/os/ParcelFileDescriptor;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_0} :catch_0

    .line 171
    :goto_0
    :try_start_1
    invoke-virtual {v6, v5, v2, v4}, Ljava/io/InputStream;->read([BII)I

    move-result v1

    if-lez v1, :cond_1

    move-object/from16 v7, p7

    .line 172
    invoke-virtual {v7, v5, v2, v1}, Ljava/nio/ByteBuffer;->put([BII)Ljava/nio/ByteBuffer;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    move-object v1, v0

    goto :goto_1

    :cond_1
    move-object/from16 v7, p7

    .line 174
    :try_start_2
    invoke-virtual {v6}, Ljava/io/InputStream;->close()V

    .line 175
    invoke-virtual/range {p7 .. p7}, Ljava/nio/ByteBuffer;->position()I

    move-result v1

    if-eq v1, v3, :cond_2

    .line 176
    sget-object v0, Lcom/android/bips/jni/PdfRender;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Render failed: expected "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {p7 .. p7}, Ljava/nio/ByteBuffer;->position()I

    move-result v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ", got "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " bytes"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catch Landroid/os/RemoteException; {:try_start_2 .. :try_end_2} :catch_0
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_2 .. :try_end_2} :catch_0
    .catch Ljava/lang/OutOfMemoryError; {:try_start_2 .. :try_end_2} :catch_0

    return v2

    :catch_0
    move-exception v0

    goto :goto_3

    :cond_2
    return v0

    .line 169
    :goto_1
    :try_start_3
    invoke-virtual {v6}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v0

    move-object v3, v0

    :try_start_4
    invoke-virtual {v1, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2
    throw v1
    :try_end_4
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_4} :catch_0
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_4 .. :try_end_4} :catch_0
    .catch Ljava/lang/OutOfMemoryError; {:try_start_4 .. :try_end_4} :catch_0

    .line 184
    :goto_3
    sget-object v1, Lcom/android/bips/jni/PdfRender;->TAG:Ljava/lang/String;

    const-string v3, "Render failed"

    invoke-static {v1, v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return v2
.end method
