.class abstract Lcom/android/bips/ImageToPdfTask;
.super Landroid/os/AsyncTask;
.source "ImageToPdfTask.java"


# static fields
.field private static final TAG:Ljava/lang/String;


# instance fields
.field private final mAttributes:Landroid/print/PrintAttributes;

.field private final mBitmap:Landroid/graphics/Bitmap;

.field private final mCancellationSignal:Landroid/os/CancellationSignal;

.field private final mDocument:Landroid/print/pdf/PrintedPdfDocument;

.field private final mDpi:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 40
    const-class v0, Lcom/android/bips/ImageToPdfTask;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/bips/ImageToPdfTask;->TAG:Ljava/lang/String;

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Landroid/graphics/Bitmap;Landroid/print/PrintAttributes;ILandroid/os/CancellationSignal;)V
    .locals 0

    .line 51
    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    .line 52
    iput-object p2, p0, Lcom/android/bips/ImageToPdfTask;->mBitmap:Landroid/graphics/Bitmap;

    .line 53
    iput-object p3, p0, Lcom/android/bips/ImageToPdfTask;->mAttributes:Landroid/print/PrintAttributes;

    .line 54
    iput-object p5, p0, Lcom/android/bips/ImageToPdfTask;->mCancellationSignal:Landroid/os/CancellationSignal;

    .line 55
    iput p4, p0, Lcom/android/bips/ImageToPdfTask;->mDpi:I

    .line 56
    new-instance p2, Landroid/print/pdf/PrintedPdfDocument;

    invoke-direct {p2, p1, p3}, Landroid/print/pdf/PrintedPdfDocument;-><init>(Landroid/content/Context;Landroid/print/PrintAttributes;)V

    iput-object p2, p0, Lcom/android/bips/ImageToPdfTask;->mDocument:Landroid/print/pdf/PrintedPdfDocument;

    return-void
.end method

.method private drawDirect(Landroid/graphics/pdf/PdfDocument$Page;Landroid/graphics/RectF;ZZ)V
    .locals 6

    if-eqz p3, :cond_0

    .line 126
    invoke-virtual {p2}, Landroid/graphics/RectF;->height()F

    move-result p3

    iget-object v0, p0, Lcom/android/bips/ImageToPdfTask;->mBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    int-to-float v0, v0

    div-float/2addr p3, v0

    .line 127
    invoke-virtual {p2}, Landroid/graphics/RectF;->width()F

    move-result v0

    iget-object v1, p0, Lcom/android/bips/ImageToPdfTask;->mBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v0, v1

    .line 126
    invoke-static {p3, v0}, Ljava/lang/Math;->max(FF)F

    move-result p3

    goto :goto_0

    .line 129
    :cond_0
    invoke-virtual {p2}, Landroid/graphics/RectF;->height()F

    move-result p3

    iget-object v0, p0, Lcom/android/bips/ImageToPdfTask;->mBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    int-to-float v0, v0

    div-float/2addr p3, v0

    .line 130
    invoke-virtual {p2}, Landroid/graphics/RectF;->width()F

    move-result v0

    iget-object v1, p0, Lcom/android/bips/ImageToPdfTask;->mBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v0, v1

    .line 129
    invoke-static {p3, v0}, Ljava/lang/Math;->min(FF)F

    move-result p3

    .line 133
    :goto_0
    invoke-virtual {p2}, Landroid/graphics/RectF;->width()F

    move-result v0

    iget-object v1, p0, Lcom/android/bips/ImageToPdfTask;->mBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v1, p3

    sub-float/2addr v0, v1

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    .line 134
    invoke-virtual {p2}, Landroid/graphics/RectF;->height()F

    move-result v2

    iget-object v3, p0, Lcom/android/bips/ImageToPdfTask;->mBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v3, p3

    sub-float/2addr v2, v3

    div-float/2addr v2, v1

    .line 136
    new-instance v1, Landroid/graphics/Matrix;

    invoke-direct {v1}, Landroid/graphics/Matrix;-><init>()V

    const/4 v3, 0x2

    if-eqz p4, :cond_1

    .line 138
    iget-object p4, p0, Lcom/android/bips/ImageToPdfTask;->mBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {p4}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p4

    div-int/2addr p4, v3

    int-to-float p4, p4

    iget-object v4, p0, Lcom/android/bips/ImageToPdfTask;->mBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    div-int/2addr v4, v3

    int-to-float v4, v4

    const/high16 v5, 0x42b40000    # 90.0f

    invoke-virtual {v1, v5, p4, v4}, Landroid/graphics/Matrix;->postRotate(FFF)Z

    .line 140
    :cond_1
    invoke-virtual {v1, p3, p3}, Landroid/graphics/Matrix;->postScale(FF)Z

    .line 141
    invoke-virtual {v1, v0, v2}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 142
    invoke-virtual {p1}, Landroid/graphics/pdf/PdfDocument$Page;->getCanvas()Landroid/graphics/Canvas;

    move-result-object p3

    invoke-virtual {p3, p2}, Landroid/graphics/Canvas;->clipRect(Landroid/graphics/RectF;)Z

    .line 143
    invoke-virtual {p1}, Landroid/graphics/pdf/PdfDocument$Page;->getCanvas()Landroid/graphics/Canvas;

    move-result-object p1

    iget-object p0, p0, Lcom/android/bips/ImageToPdfTask;->mBitmap:Landroid/graphics/Bitmap;

    new-instance p2, Landroid/graphics/Paint;

    invoke-direct {p2, v3}, Landroid/graphics/Paint;-><init>(I)V

    invoke-virtual {p1, p0, v1, p2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V

    return-void
.end method

.method private drawOptimized(Landroid/graphics/pdf/PdfDocument$Page;Landroid/graphics/RectF;FZ)V
    .locals 8

    .line 150
    invoke-virtual {p2}, Landroid/graphics/RectF;->width()F

    move-result v0

    const/high16 v1, 0x42900000    # 72.0f

    div-float/2addr v0, v1

    iget v2, p0, Lcom/android/bips/ImageToPdfTask;->mDpi:I

    int-to-float v2, v2

    mul-float/2addr v0, v2

    .line 151
    invoke-virtual {p2}, Landroid/graphics/RectF;->height()F

    move-result v2

    div-float/2addr v2, v1

    iget v1, p0, Lcom/android/bips/ImageToPdfTask;->mDpi:I

    int-to-float v1, v1

    mul-float/2addr v2, v1

    div-float v1, v0, p3

    .line 152
    iget-object v3, p0, Lcom/android/bips/ImageToPdfTask;->mBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    int-to-float v3, v3

    sub-float/2addr v1, v3

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v1, v3

    div-float v4, v2, p3

    .line 153
    iget-object v5, p0, Lcom/android/bips/ImageToPdfTask;->mBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    int-to-float v5, v5

    sub-float/2addr v4, v5

    div-float/2addr v4, v3

    float-to-int v5, v0

    float-to-int v6, v2

    .line 155
    sget-object v7, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v5, v6, v7}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v5

    .line 157
    new-instance v6, Landroid/graphics/Canvas;

    invoke-direct {v6, v5}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 158
    new-instance v7, Landroid/graphics/Matrix;

    invoke-direct {v7}, Landroid/graphics/Matrix;-><init>()V

    .line 159
    invoke-virtual {v7, p3, p3}, Landroid/graphics/Matrix;->postScale(FF)Z

    if-eqz p4, :cond_0

    div-float/2addr v0, v3

    div-float/2addr v2, v3

    const/high16 p3, 0x42b40000    # 90.0f

    .line 161
    invoke-virtual {v7, p3, v0, v2}, Landroid/graphics/Matrix;->postRotate(FFF)Z

    .line 163
    :cond_0
    invoke-virtual {v6, v7}, Landroid/graphics/Canvas;->setMatrix(Landroid/graphics/Matrix;)V

    .line 164
    iget-object p0, p0, Lcom/android/bips/ImageToPdfTask;->mBitmap:Landroid/graphics/Bitmap;

    new-instance p3, Landroid/graphics/Paint;

    const/4 p4, 0x2

    invoke-direct {p3, p4}, Landroid/graphics/Paint;-><init>(I)V

    invoke-virtual {v6, p0, v1, v4, p3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 165
    invoke-virtual {p1}, Landroid/graphics/pdf/PdfDocument$Page;->getCanvas()Landroid/graphics/Canvas;

    move-result-object p0

    const/4 p1, 0x0

    invoke-virtual {p0, v5, p1, p2, p1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 166
    invoke-virtual {v5}, Landroid/graphics/Bitmap;->recycle()V

    return-void
.end method

.method private writeBitmapToDocument()V
    .locals 6

    .line 85
    iget-object v0, p0, Lcom/android/bips/ImageToPdfTask;->mDocument:Landroid/print/pdf/PrintedPdfDocument;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/print/pdf/PrintedPdfDocument;->startPage(I)Landroid/graphics/pdf/PdfDocument$Page;

    move-result-object v0

    .line 86
    iget-object v2, p0, Lcom/android/bips/ImageToPdfTask;->mAttributes:Landroid/print/PrintAttributes;

    invoke-virtual {v2}, Landroid/print/PrintAttributes;->getMediaSize()Landroid/print/PrintAttributes$MediaSize;

    move-result-object v2

    invoke-virtual {v2}, Landroid/print/PrintAttributes$MediaSize;->isPortrait()Z

    move-result v2

    iget-object v3, p0, Lcom/android/bips/ImageToPdfTask;->mBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    iget-object v4, p0, Lcom/android/bips/ImageToPdfTask;->mBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    const/4 v5, 0x0

    if-ge v3, v4, :cond_0

    move v3, v1

    goto :goto_0

    :cond_0
    move v3, v5

    :goto_0
    if-ne v2, v3, :cond_1

    .line 87
    invoke-direct {p0, v0, v1}, Lcom/android/bips/ImageToPdfTask;->writeBitmapToPage(Landroid/graphics/pdf/PdfDocument$Page;Z)V

    goto :goto_1

    .line 90
    :cond_1
    invoke-direct {p0, v0, v5}, Lcom/android/bips/ImageToPdfTask;->writeBitmapToPage(Landroid/graphics/pdf/PdfDocument$Page;Z)V

    .line 92
    :goto_1
    iget-object p0, p0, Lcom/android/bips/ImageToPdfTask;->mDocument:Landroid/print/pdf/PrintedPdfDocument;

    invoke-virtual {p0, v0}, Landroid/print/pdf/PrintedPdfDocument;->finishPage(Landroid/graphics/pdf/PdfDocument$Page;)V

    return-void
.end method

.method private writeBitmapToPage(Landroid/graphics/pdf/PdfDocument$Page;Z)V
    .locals 4

    .line 96
    new-instance v0, Landroid/graphics/RectF;

    invoke-virtual {p1}, Landroid/graphics/pdf/PdfDocument$Page;->getInfo()Landroid/graphics/pdf/PdfDocument$PageInfo;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/pdf/PdfDocument$PageInfo;->getContentRect()Landroid/graphics/Rect;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/graphics/RectF;-><init>(Landroid/graphics/Rect;)V

    const/high16 v1, 0x42900000    # 72.0f

    if-eqz p2, :cond_0

    .line 101
    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v2

    div-float/2addr v2, v1

    iget v3, p0, Lcom/android/bips/ImageToPdfTask;->mDpi:I

    int-to-float v3, v3

    mul-float/2addr v2, v3

    iget-object v3, p0, Lcom/android/bips/ImageToPdfTask;->mBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v2, v3

    .line 102
    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v3

    div-float/2addr v3, v1

    iget v1, p0, Lcom/android/bips/ImageToPdfTask;->mDpi:I

    int-to-float v1, v1

    mul-float/2addr v3, v1

    iget-object v1, p0, Lcom/android/bips/ImageToPdfTask;->mBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v3, v1

    .line 101
    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v1

    const/4 v2, 0x0

    goto :goto_0

    .line 106
    :cond_0
    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v2

    div-float/2addr v2, v1

    iget v3, p0, Lcom/android/bips/ImageToPdfTask;->mDpi:I

    int-to-float v3, v3

    mul-float/2addr v2, v3

    iget-object v3, p0, Lcom/android/bips/ImageToPdfTask;->mBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v2, v3

    .line 107
    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v3

    div-float/2addr v3, v1

    iget v1, p0, Lcom/android/bips/ImageToPdfTask;->mDpi:I

    int-to-float v1, v1

    mul-float/2addr v3, v1

    iget-object v1, p0, Lcom/android/bips/ImageToPdfTask;->mBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v3, v1

    .line 106
    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v1

    const/4 v2, 0x1

    :goto_0
    const/high16 v3, 0x3f800000    # 1.0f

    cmpl-float v3, v1, v3

    if-ltz v3, :cond_1

    .line 113
    invoke-direct {p0, p1, v0, p2, v2}, Lcom/android/bips/ImageToPdfTask;->drawDirect(Landroid/graphics/pdf/PdfDocument$Page;Landroid/graphics/RectF;ZZ)V

    goto :goto_1

    .line 116
    :cond_1
    invoke-direct {p0, p1, v0, v1, v2}, Lcom/android/bips/ImageToPdfTask;->drawOptimized(Landroid/graphics/pdf/PdfDocument$Page;Landroid/graphics/RectF;FZ)V

    :goto_1
    return-void
.end method


# virtual methods
.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 39
    check-cast p1, [Landroid/os/ParcelFileDescriptor;

    invoke-virtual {p0, p1}, Lcom/android/bips/ImageToPdfTask;->doInBackground([Landroid/os/ParcelFileDescriptor;)Ljava/lang/Throwable;

    move-result-object p0

    return-object p0
.end method

.method protected varargs doInBackground([Landroid/os/ParcelFileDescriptor;)Ljava/lang/Throwable;
    .locals 3

    const/4 v0, 0x0

    .line 61
    :try_start_0
    aget-object p1, p1, v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 63
    :try_start_1
    iget-object v0, p0, Lcom/android/bips/ImageToPdfTask;->mCancellationSignal:Landroid/os/CancellationSignal;

    invoke-virtual {v0}, Landroid/os/CancellationSignal;->throwIfCanceled()V

    .line 65
    invoke-direct {p0}, Lcom/android/bips/ImageToPdfTask;->writeBitmapToDocument()V

    .line 66
    iget-object v0, p0, Lcom/android/bips/ImageToPdfTask;->mCancellationSignal:Landroid/os/CancellationSignal;

    invoke-virtual {v0}, Landroid/os/CancellationSignal;->throwIfCanceled()V

    .line 68
    iget-object v0, p0, Lcom/android/bips/ImageToPdfTask;->mDocument:Landroid/print/pdf/PrintedPdfDocument;

    new-instance v1, Ljava/io/FileOutputStream;

    invoke-virtual {p1}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/FileDescriptor;)V

    invoke-virtual {v0, v1}, Landroid/print/pdf/PrintedPdfDocument;->writeTo(Ljava/io/OutputStream;)V

    .line 69
    iget-object v0, p0, Lcom/android/bips/ImageToPdfTask;->mDocument:Landroid/print/pdf/PrintedPdfDocument;

    invoke-virtual {v0}, Landroid/print/pdf/PrintedPdfDocument;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 72
    :try_start_2
    invoke-virtual {p1}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 76
    iget-object p1, p0, Lcom/android/bips/ImageToPdfTask;->mBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result p1

    if-nez p1, :cond_0

    .line 77
    iget-object p0, p0, Lcom/android/bips/ImageToPdfTask;->mBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->recycle()V

    :cond_0
    const/4 p0, 0x0

    return-object p0

    :catchall_0
    move-exception p1

    goto :goto_1

    :catchall_1
    move-exception v0

    if-eqz p1, :cond_1

    .line 61
    :try_start_3
    invoke-virtual {p1}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    goto :goto_0

    :catchall_2
    move-exception p1

    :try_start_4
    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_1
    :goto_0
    throw v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 76
    :goto_1
    iget-object v0, p0, Lcom/android/bips/ImageToPdfTask;->mBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_2

    .line 77
    iget-object p0, p0, Lcom/android/bips/ImageToPdfTask;->mBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->recycle()V

    :cond_2
    return-object p1
.end method
