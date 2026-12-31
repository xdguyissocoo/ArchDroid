.class Lcom/android/bips/render/PdfRenderService$RenderThread;
.super Ljava/lang/Thread;
.source "PdfRenderService.java"


# instance fields
.field private final mBuffer:Ljava/nio/ByteBuffer;

.field private final mHeight:I

.field private final mOutput:Landroid/os/ParcelFileDescriptor;

.field private final mPage:Landroid/graphics/pdf/PdfRenderer$Page;

.field private final mRowsPerStripe:I

.field private final mWidth:I

.field private final mYOffset:I

.field private final mZoomFactor:D

.field final synthetic this$0:Lcom/android/bips/render/PdfRenderService;


# direct methods
.method constructor <init>(Lcom/android/bips/render/PdfRenderService;Landroid/graphics/pdf/PdfRenderer$Page;IIIDLandroid/os/ParcelFileDescriptor;)V
    .locals 0

    .line 197
    iput-object p1, p0, Lcom/android/bips/render/PdfRenderService$RenderThread;->this$0:Lcom/android/bips/render/PdfRenderService;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    .line 198
    iput-object p2, p0, Lcom/android/bips/render/PdfRenderService$RenderThread;->mPage:Landroid/graphics/pdf/PdfRenderer$Page;

    .line 199
    iput p4, p0, Lcom/android/bips/render/PdfRenderService$RenderThread;->mWidth:I

    .line 200
    iput p3, p0, Lcom/android/bips/render/PdfRenderService$RenderThread;->mYOffset:I

    .line 201
    iput p5, p0, Lcom/android/bips/render/PdfRenderService$RenderThread;->mHeight:I

    .line 202
    iput-wide p6, p0, Lcom/android/bips/render/PdfRenderService$RenderThread;->mZoomFactor:D

    .line 203
    iput-object p8, p0, Lcom/android/bips/render/PdfRenderService$RenderThread;->mOutput:Landroid/os/ParcelFileDescriptor;

    const/high16 p1, 0x500000

    .line 206
    div-int/2addr p1, p4

    div-int/lit8 p1, p1, 0x4

    iput p1, p0, Lcom/android/bips/render/PdfRenderService$RenderThread;->mRowsPerStripe:I

    mul-int/2addr p4, p1

    mul-int/lit8 p4, p4, 0x4

    .line 207
    invoke-static {p4}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object p1

    iput-object p1, p0, Lcom/android/bips/render/PdfRenderService$RenderThread;->mBuffer:Ljava/nio/ByteBuffer;

    return-void
.end method

.method private renderToBitmap(ILandroid/graphics/Bitmap;)V
    .locals 4

    .line 245
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    .line 247
    iget-wide v1, p0, Lcom/android/bips/render/PdfRenderService$RenderThread;->mZoomFactor:D

    double-to-float v3, v1

    double-to-float v1, v1

    invoke-virtual {v0, v3, v1}, Landroid/graphics/Matrix;->setScale(FF)V

    rsub-int/lit8 p1, p1, 0x0

    int-to-float p1, p1

    const/4 v1, 0x0

    .line 249
    invoke-virtual {v0, v1, p1}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    const/4 p1, -0x1

    .line 250
    invoke-virtual {p2, p1}, Landroid/graphics/Bitmap;->eraseColor(I)V

    .line 252
    iget-object p0, p0, Lcom/android/bips/render/PdfRenderService$RenderThread;->mPage:Landroid/graphics/pdf/PdfRenderer$Page;

    const/4 p1, 0x0

    const/4 v1, 0x2

    invoke-virtual {p0, p2, p1, v0, v1}, Landroid/graphics/pdf/PdfRenderer$Page;->render(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Matrix;I)V

    return-void
.end method

.method private writeRgb(Landroid/graphics/Bitmap;ILjava/io/OutputStream;)V
    .locals 5

    .line 258
    iget-object v0, p0, Lcom/android/bips/render/PdfRenderService$RenderThread;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    .line 259
    iget-object v0, p0, Lcom/android/bips/render/PdfRenderService$RenderThread;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {p1, v0}, Landroid/graphics/Bitmap;->copyPixelsToBuffer(Ljava/nio/Buffer;)V

    .line 260
    iget p1, p0, Lcom/android/bips/render/PdfRenderService$RenderThread;->mWidth:I

    mul-int/2addr p1, p2

    mul-int/lit8 p1, p1, 0x4

    .line 263
    iget-object p2, p0, Lcom/android/bips/render/PdfRenderService$RenderThread;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p2

    const/4 v0, 0x0

    move v1, v0

    move v2, v1

    :goto_0
    if-ge v1, p1, :cond_0

    .line 266
    aget-byte v3, p2, v1

    aput-byte v3, p2, v2

    add-int/lit8 v3, v2, 0x1

    add-int/lit8 v4, v1, 0x1

    .line 267
    aget-byte v4, p2, v4

    aput-byte v4, p2, v3

    add-int/lit8 v3, v2, 0x2

    add-int/lit8 v4, v1, 0x2

    .line 268
    aget-byte v4, p2, v4

    aput-byte v4, p2, v3

    add-int/lit8 v1, v1, 0x4

    add-int/lit8 v2, v2, 0x3

    goto :goto_0

    .line 272
    :cond_0
    iget-object p0, p0, Lcom/android/bips/render/PdfRenderService$RenderThread;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p0

    invoke-virtual {p3, p0, v0, v2}, Ljava/io/OutputStream;->write([BII)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    .line 215
    iget-object v0, p0, Lcom/android/bips/render/PdfRenderService$RenderThread;->this$0:Lcom/android/bips/render/PdfRenderService;

    invoke-static {v0}, Lcom/android/bips/render/PdfRenderService;->-$$Nest$fgetmPageOpenLock(Lcom/android/bips/render/PdfRenderService;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    const/4 v1, 0x0

    .line 216
    :try_start_0
    new-instance v2, Landroid/os/ParcelFileDescriptor$AutoCloseOutputStream;

    iget-object v3, p0, Lcom/android/bips/render/PdfRenderService$RenderThread;->mOutput:Landroid/os/ParcelFileDescriptor;

    invoke-direct {v2, v3}, Landroid/os/ParcelFileDescriptor$AutoCloseOutputStream;-><init>(Landroid/os/ParcelFileDescriptor;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 218
    :try_start_1
    iget-object v3, p0, Lcom/android/bips/render/PdfRenderService$RenderThread;->mPage:Landroid/graphics/pdf/PdfRenderer$Page;

    if-nez v3, :cond_0

    .line 220
    invoke-static {}, Lcom/android/bips/render/PdfRenderService;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p0

    const-string v3, "Page lost"

    invoke-static {p0, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 233
    :try_start_2
    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 237
    :try_start_3
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    return-void

    :catchall_0
    move-exception p0

    goto :goto_7

    :catchall_1
    move-exception p0

    goto :goto_6

    :catch_0
    move-exception p0

    goto :goto_4

    :catchall_2
    move-exception p0

    goto :goto_2

    .line 224
    :cond_0
    :try_start_4
    iget v3, p0, Lcom/android/bips/render/PdfRenderService$RenderThread;->mWidth:I

    iget v4, p0, Lcom/android/bips/render/PdfRenderService$RenderThread;->mRowsPerStripe:I

    sget-object v5, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v3, v4, v5}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 227
    iget v3, p0, Lcom/android/bips/render/PdfRenderService$RenderThread;->mYOffset:I

    :goto_0
    iget v4, p0, Lcom/android/bips/render/PdfRenderService$RenderThread;->mYOffset:I

    iget v5, p0, Lcom/android/bips/render/PdfRenderService$RenderThread;->mHeight:I

    add-int v6, v4, v5

    if-ge v3, v6, :cond_1

    .line 229
    iget v6, p0, Lcom/android/bips/render/PdfRenderService$RenderThread;->mRowsPerStripe:I

    add-int/2addr v4, v5

    sub-int/2addr v4, v3

    invoke-static {v6, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    .line 230
    invoke-direct {p0, v3, v1}, Lcom/android/bips/render/PdfRenderService$RenderThread;->renderToBitmap(ILandroid/graphics/Bitmap;)V

    .line 231
    invoke-direct {p0, v1, v4, v2}, Lcom/android/bips/render/PdfRenderService$RenderThread;->writeRgb(Landroid/graphics/Bitmap;ILjava/io/OutputStream;)V

    .line 227
    iget v4, p0, Lcom/android/bips/render/PdfRenderService$RenderThread;->mRowsPerStripe:I
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    add-int/2addr v3, v4

    goto :goto_0

    .line 233
    :cond_1
    :try_start_5
    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_0
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    if-eqz v1, :cond_2

    .line 237
    :goto_1
    :try_start_6
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    goto :goto_5

    .line 216
    :goto_2
    :try_start_7
    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    goto :goto_3

    :catchall_3
    move-exception v2

    :try_start_8
    invoke-virtual {p0, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_3
    throw p0
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_0
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    .line 234
    :goto_4
    :try_start_9
    invoke-static {}, Lcom/android/bips/render/PdfRenderService;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v2

    const-string v3, "Failed to write"

    invoke-static {v2, v3, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_1

    if-eqz v1, :cond_2

    goto :goto_1

    .line 240
    :cond_2
    :goto_5
    :try_start_a
    monitor-exit v0

    return-void

    :goto_6
    if-eqz v1, :cond_3

    .line 237
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    .line 239
    :cond_3
    throw p0

    .line 240
    :goto_7
    monitor-exit v0
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_0

    throw p0
.end method
