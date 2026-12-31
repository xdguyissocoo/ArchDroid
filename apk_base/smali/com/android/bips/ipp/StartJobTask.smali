.class abstract Lcom/android/bips/ipp/StartJobTask;
.super Landroid/os/AsyncTask;
.source "StartJobTask.java"


# static fields
.field private static final TAG:Ljava/lang/String;


# instance fields
.field private final mBackend:Lcom/android/bips/ipp/Backend;

.field private final mCapabilities:Lcom/android/bips/jni/LocalPrinterCapabilities;

.field private final mContext:Landroid/content/Context;

.field private final mDestination:Landroid/net/Uri;

.field private final mDocInfo:Landroid/print/PrintDocumentInfo;

.field private final mJobId:Ljava/lang/String;

.field private final mJobInfo:Landroid/print/PrintJobInfo;

.field private final mJobParams:Lcom/android/bips/jni/LocalJobParams;

.field private final mMediaSizes:Lcom/android/bips/jni/MediaSizes;

.field private final mSourceFileDescriptor:Landroid/os/ParcelFileDescriptor;

.field private final mZoomFactor:D


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 60
    const-class v0, Lcom/android/bips/ipp/StartJobTask;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/bips/ipp/StartJobTask;->TAG:Ljava/lang/String;

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Lcom/android/bips/ipp/Backend;Landroid/net/Uri;Landroid/printservice/PrintJob;Lcom/android/bips/jni/LocalPrinterCapabilities;)V
    .locals 2

    .line 97
    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    const-wide v0, 0x4010aaaaa0000000L    # 4.166666507720947

    .line 84
    iput-wide v0, p0, Lcom/android/bips/ipp/StartJobTask;->mZoomFactor:D

    .line 98
    iput-object p1, p0, Lcom/android/bips/ipp/StartJobTask;->mContext:Landroid/content/Context;

    .line 99
    iput-object p2, p0, Lcom/android/bips/ipp/StartJobTask;->mBackend:Lcom/android/bips/ipp/Backend;

    .line 100
    iput-object p3, p0, Lcom/android/bips/ipp/StartJobTask;->mDestination:Landroid/net/Uri;

    .line 101
    iput-object p5, p0, Lcom/android/bips/ipp/StartJobTask;->mCapabilities:Lcom/android/bips/jni/LocalPrinterCapabilities;

    .line 102
    new-instance p2, Lcom/android/bips/jni/LocalJobParams;

    invoke-direct {p2}, Lcom/android/bips/jni/LocalJobParams;-><init>()V

    iput-object p2, p0, Lcom/android/bips/ipp/StartJobTask;->mJobParams:Lcom/android/bips/jni/LocalJobParams;

    .line 103
    invoke-virtual {p4}, Landroid/printservice/PrintJob;->getId()Landroid/print/PrintJobId;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/android/bips/ipp/StartJobTask;->mJobId:Ljava/lang/String;

    .line 104
    invoke-virtual {p4}, Landroid/printservice/PrintJob;->getInfo()Landroid/print/PrintJobInfo;

    move-result-object p2

    iput-object p2, p0, Lcom/android/bips/ipp/StartJobTask;->mJobInfo:Landroid/print/PrintJobInfo;

    .line 105
    invoke-virtual {p4}, Landroid/printservice/PrintJob;->getDocument()Landroid/printservice/PrintDocument;

    move-result-object p2

    invoke-virtual {p2}, Landroid/printservice/PrintDocument;->getInfo()Landroid/print/PrintDocumentInfo;

    move-result-object p2

    iput-object p2, p0, Lcom/android/bips/ipp/StartJobTask;->mDocInfo:Landroid/print/PrintDocumentInfo;

    .line 106
    invoke-virtual {p4}, Landroid/printservice/PrintJob;->getDocument()Landroid/printservice/PrintDocument;

    move-result-object p2

    invoke-virtual {p2}, Landroid/printservice/PrintDocument;->getData()Landroid/os/ParcelFileDescriptor;

    move-result-object p2

    iput-object p2, p0, Lcom/android/bips/ipp/StartJobTask;->mSourceFileDescriptor:Landroid/os/ParcelFileDescriptor;

    .line 107
    invoke-static {p1}, Lcom/android/bips/jni/MediaSizes;->getInstance(Landroid/content/Context;)Lcom/android/bips/jni/MediaSizes;

    move-result-object p1

    iput-object p1, p0, Lcom/android/bips/ipp/StartJobTask;->mMediaSizes:Lcom/android/bips/jni/MediaSizes;

    return-void
.end method

.method private cmmToPixels(I)I
    .locals 0

    int-to-float p0, p1

    const p1, 0x451ec000    # 2540.0f

    div-float/2addr p0, p1

    const/high16 p1, 0x43960000    # 300.0f

    mul-float/2addr p0, p1

    .line 231
    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method private getColorSpace()I
    .locals 1

    .line 347
    iget-object p0, p0, Lcom/android/bips/ipp/StartJobTask;->mJobInfo:Landroid/print/PrintJobInfo;

    invoke-virtual {p0}, Landroid/print/PrintJobInfo;->getAttributes()Landroid/print/PrintAttributes;

    move-result-object p0

    invoke-virtual {p0}, Landroid/print/PrintAttributes;->getColorMode()I

    move-result p0

    const/4 v0, 0x2

    if-eq p0, v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method private getDocumentCategory()Ljava/lang/String;
    .locals 1

    .line 357
    iget-object p0, p0, Lcom/android/bips/ipp/StartJobTask;->mDocInfo:Landroid/print/PrintDocumentInfo;

    invoke-virtual {p0}, Landroid/print/PrintDocumentInfo;->getContentType()I

    move-result p0

    const/4 v0, 0x1

    if-eq p0, v0, :cond_0

    .line 363
    const-string p0, "Doc"

    return-object p0

    .line 359
    :cond_0
    const-string p0, "Photo"

    return-object p0
.end method

.method private getFillPage()Z
    .locals 1

    .line 320
    iget-object p0, p0, Lcom/android/bips/ipp/StartJobTask;->mDocInfo:Landroid/print/PrintDocumentInfo;

    invoke-virtual {p0}, Landroid/print/PrintDocumentInfo;->getContentType()I

    move-result p0

    const/4 v0, 0x1

    if-eq p0, v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    return v0
.end method

.method private getMediaType()I
    .locals 7

    .line 332
    iget-object v0, p0, Lcom/android/bips/ipp/StartJobTask;->mCapabilities:Lcom/android/bips/jni/LocalPrinterCapabilities;

    iget-object v0, v0, Lcom/android/bips/jni/LocalPrinterCapabilities;->supportedMediaTypes:[I

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v2, v1, :cond_2

    aget v4, v0, v2

    const/16 v5, 0x62

    if-ne v4, v5, :cond_0

    move v3, v5

    goto :goto_1

    .line 337
    :cond_0
    iget-object v5, p0, Lcom/android/bips/ipp/StartJobTask;->mDocInfo:Landroid/print/PrintDocumentInfo;

    invoke-virtual {v5}, Landroid/print/PrintDocumentInfo;->getContentType()I

    move-result v5

    const/4 v6, 0x1

    if-ne v5, v6, :cond_1

    if-le v4, v3, :cond_1

    move v3, v4

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    return v3
.end method

.method private getSides()I
    .locals 3

    .line 304
    iget-object v0, p0, Lcom/android/bips/ipp/StartJobTask;->mDocInfo:Landroid/print/PrintDocumentInfo;

    invoke-virtual {v0}, Landroid/print/PrintDocumentInfo;->getContentType()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_0

    return v1

    .line 308
    :cond_0
    iget-object p0, p0, Lcom/android/bips/ipp/StartJobTask;->mJobInfo:Landroid/print/PrintJobInfo;

    invoke-virtual {p0}, Landroid/print/PrintJobInfo;->getAttributes()Landroid/print/PrintAttributes;

    move-result-object p0

    invoke-virtual {p0}, Landroid/print/PrintAttributes;->getDuplexMode()I

    move-result p0

    const/4 v0, 0x2

    if-eq p0, v0, :cond_2

    const/4 v2, 0x4

    if-eq p0, v2, :cond_1

    return v1

    :cond_1
    return v0

    :cond_2
    return v2
.end method

.method private isBorderless()Z
    .locals 1

    .line 298
    iget-object v0, p0, Lcom/android/bips/ipp/StartJobTask;->mCapabilities:Lcom/android/bips/jni/LocalPrinterCapabilities;

    iget-boolean v0, v0, Lcom/android/bips/jni/LocalPrinterCapabilities;->borderless:Z

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/android/bips/ipp/StartJobTask;->mDocInfo:Landroid/print/PrintDocumentInfo;

    .line 299
    invoke-virtual {p0}, Landroid/print/PrintDocumentInfo;->getContentType()I

    move-result p0

    const/4 v0, 0x1

    if-ne p0, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private isContentAtMarginsEmpty(Lcom/android/bips/jni/PdfRender;II)Z
    .locals 7

    .line 243
    iget-object v0, p0, Lcom/android/bips/ipp/StartJobTask;->mCapabilities:Lcom/android/bips/jni/LocalPrinterCapabilities;

    iget v0, v0, Lcom/android/bips/jni/LocalPrinterCapabilities;->printerTopMargin:I

    invoke-direct {p0, v0}, Lcom/android/bips/ipp/StartJobTask;->cmmToPixels(I)I

    move-result v3

    .line 244
    iget-object v0, p0, Lcom/android/bips/ipp/StartJobTask;->mCapabilities:Lcom/android/bips/jni/LocalPrinterCapabilities;

    iget v0, v0, Lcom/android/bips/jni/LocalPrinterCapabilities;->printerBottomMargin:I

    invoke-direct {p0, v0}, Lcom/android/bips/ipp/StartJobTask;->cmmToPixels(I)I

    move-result v4

    .line 245
    iget-object v0, p0, Lcom/android/bips/ipp/StartJobTask;->mCapabilities:Lcom/android/bips/jni/LocalPrinterCapabilities;

    iget v0, v0, Lcom/android/bips/jni/LocalPrinterCapabilities;->printerLeftMargin:I

    invoke-direct {p0, v0}, Lcom/android/bips/ipp/StartJobTask;->cmmToPixels(I)I

    move-result v5

    .line 246
    iget-object v0, p0, Lcom/android/bips/ipp/StartJobTask;->mCapabilities:Lcom/android/bips/jni/LocalPrinterCapabilities;

    iget v0, v0, Lcom/android/bips/jni/LocalPrinterCapabilities;->printerRightMargin:I

    invoke-direct {p0, v0}, Lcom/android/bips/ipp/StartJobTask;->cmmToPixels(I)I

    move-result v6

    const/4 v0, 0x0

    if-nez v3, :cond_0

    if-nez v4, :cond_0

    if-nez v5, :cond_0

    if-nez v6, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x1

    .line 253
    invoke-virtual {p1, v1, p3, p2}, Lcom/android/bips/jni/PdfRender;->renderPage(III)Landroid/graphics/Bitmap;

    move-result-object v2

    if-eqz v2, :cond_1

    move-object v1, p0

    .line 255
    invoke-direct/range {v1 .. v6}, Lcom/android/bips/ipp/StartJobTask;->overlayBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 257
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getByteCount()I

    move-result p2

    invoke-static {p2}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object p2

    .line 258
    invoke-virtual {p1, p2}, Landroid/graphics/Bitmap;->copyPixelsToBuffer(Ljava/nio/Buffer;)V

    .line 259
    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p2

    invoke-direct {p0, p2}, Lcom/android/bips/ipp/StartJobTask;->isEmptyByteArray([B)Z

    move-result v0

    .line 260
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->recycle()V

    :cond_1
    return v0
.end method

.method private isEmptyByteArray([B)Z
    .locals 3

    .line 266
    array-length p0, p1

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    if-ge v1, p0, :cond_1

    aget-byte v2, p1, v1

    if-lez v2, :cond_0

    return v0

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x1

    return p0
.end method

.method private isSharedPhoto()Z
    .locals 1

    .line 368
    iget-object p0, p0, Lcom/android/bips/ipp/StartJobTask;->mJobInfo:Landroid/print/PrintJobInfo;

    invoke-virtual {p0}, Landroid/print/PrintJobInfo;->getId()Landroid/print/PrintJobId;

    move-result-object p0

    invoke-static {}, Lcom/android/bips/ImagePrintActivity;->getLastPrintJobId()Landroid/print/PrintJobId;

    move-result-object v0

    invoke-static {p0, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private overlayBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;
    .locals 10

    .line 276
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p0

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v1

    invoke-static {p0, v0, v1}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p0

    .line 277
    new-instance v0, Landroid/graphics/Canvas;

    invoke-direct {v0, p0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 278
    new-instance v1, Landroid/graphics/Matrix;

    invoke-direct {v1}, Landroid/graphics/Matrix;-><init>()V

    const/4 v2, 0x0

    invoke-virtual {v0, p1, v1, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V

    .line 280
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    add-int/2addr p5, p4

    sub-int/2addr v1, p5

    .line 281
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p5

    add-int/2addr p3, p2

    sub-int/2addr p5, p3

    .line 285
    new-instance p3, Landroid/graphics/Paint;

    const/4 v2, 0x1

    invoke-direct {p3, v2}, Landroid/graphics/Paint;-><init>(I)V

    .line 286
    new-instance v2, Landroid/graphics/PorterDuffXfermode;

    sget-object v3, Landroid/graphics/PorterDuff$Mode;->CLEAR:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v2, v3}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {p3, v2}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 288
    new-instance v2, Landroid/graphics/Path;

    invoke-direct {v2}, Landroid/graphics/Path;-><init>()V

    int-to-float v5, p4

    int-to-float v6, p2

    add-int/2addr p4, v1

    int-to-float v7, p4

    add-int/2addr p2, p5

    int-to-float v8, p2

    .line 289
    sget-object v9, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    move-object v4, v2

    invoke-virtual/range {v4 .. v9}, Landroid/graphics/Path;->addRect(FFFFLandroid/graphics/Path$Direction;)V

    .line 291
    invoke-virtual {v0, v2, p3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 293
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->recycle()V

    return-object p0
.end method

.method private pointsToPixels(D)I
    .locals 2

    const-wide v0, 0x4010aaaaa0000000L    # 4.166666507720947

    mul-double/2addr p1, v0

    .line 236
    invoke-static {p1, p2}, Ljava/lang/Math;->round(D)J

    move-result-wide p0

    long-to-int p0, p0

    return p0
.end method

.method private populateJobParams()V
    .locals 5

    .line 111
    iget-object v0, p0, Lcom/android/bips/ipp/StartJobTask;->mJobInfo:Landroid/print/PrintJobInfo;

    invoke-virtual {v0}, Landroid/print/PrintJobInfo;->getAttributes()Landroid/print/PrintAttributes;

    move-result-object v0

    invoke-virtual {v0}, Landroid/print/PrintAttributes;->getMediaSize()Landroid/print/PrintAttributes$MediaSize;

    move-result-object v0

    .line 113
    iget-object v1, p0, Lcom/android/bips/ipp/StartJobTask;->mJobParams:Lcom/android/bips/jni/LocalJobParams;

    invoke-direct {p0}, Lcom/android/bips/ipp/StartJobTask;->isBorderless()Z

    move-result v2

    iput v2, v1, Lcom/android/bips/jni/LocalJobParams;->borderless:I

    .line 114
    iget-object v1, p0, Lcom/android/bips/ipp/StartJobTask;->mJobParams:Lcom/android/bips/jni/LocalJobParams;

    invoke-direct {p0}, Lcom/android/bips/ipp/StartJobTask;->getSides()I

    move-result v2

    iput v2, v1, Lcom/android/bips/jni/LocalJobParams;->duplex:I

    .line 115
    iget-object v1, p0, Lcom/android/bips/ipp/StartJobTask;->mJobParams:Lcom/android/bips/jni/LocalJobParams;

    iget-object v2, p0, Lcom/android/bips/ipp/StartJobTask;->mJobInfo:Landroid/print/PrintJobInfo;

    invoke-virtual {v2}, Landroid/print/PrintJobInfo;->getCopies()I

    move-result v2

    iput v2, v1, Lcom/android/bips/jni/LocalJobParams;->num_copies:I

    .line 116
    iget-object v1, p0, Lcom/android/bips/ipp/StartJobTask;->mJobParams:Lcom/android/bips/jni/LocalJobParams;

    const/16 v2, 0x12c

    iput v2, v1, Lcom/android/bips/jni/LocalJobParams;->pdf_render_resolution:I

    .line 117
    invoke-direct {p0}, Lcom/android/bips/ipp/StartJobTask;->getFillPage()Z

    move-result v2

    const/4 v3, 0x1

    xor-int/2addr v2, v3

    iput-boolean v2, v1, Lcom/android/bips/jni/LocalJobParams;->fit_to_page:Z

    .line 118
    iget-object v1, p0, Lcom/android/bips/ipp/StartJobTask;->mJobParams:Lcom/android/bips/jni/LocalJobParams;

    invoke-direct {p0}, Lcom/android/bips/ipp/StartJobTask;->getFillPage()Z

    move-result v2

    iput-boolean v2, v1, Lcom/android/bips/jni/LocalJobParams;->fill_page:Z

    .line 119
    iget-object v1, p0, Lcom/android/bips/ipp/StartJobTask;->mJobParams:Lcom/android/bips/jni/LocalJobParams;

    iget-object v2, p0, Lcom/android/bips/ipp/StartJobTask;->mJobInfo:Landroid/print/PrintJobInfo;

    invoke-virtual {v2}, Landroid/print/PrintJobInfo;->getLabel()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lcom/android/bips/jni/LocalJobParams;->job_name:Ljava/lang/String;

    .line 120
    iget-object v1, p0, Lcom/android/bips/ipp/StartJobTask;->mJobParams:Lcom/android/bips/jni/LocalJobParams;

    sget-object v2, Landroid/os/Build;->MODEL:Ljava/lang/String;

    iput-object v2, v1, Lcom/android/bips/jni/LocalJobParams;->job_originating_user_name:Ljava/lang/String;

    const/4 v2, 0x0

    .line 121
    iput-boolean v2, v1, Lcom/android/bips/jni/LocalJobParams;->auto_rotate:Z

    if-eqz v0, :cond_0

    .line 122
    invoke-virtual {v0}, Landroid/print/PrintAttributes$MediaSize;->isPortrait()Z

    move-result v4

    if-eqz v4, :cond_1

    :cond_0
    move v2, v3

    :cond_1
    iput-boolean v2, v1, Lcom/android/bips/jni/LocalJobParams;->portrait_mode:Z

    .line 123
    iget-object v1, p0, Lcom/android/bips/ipp/StartJobTask;->mJobParams:Lcom/android/bips/jni/LocalJobParams;

    iget-boolean v2, v1, Lcom/android/bips/jni/LocalJobParams;->portrait_mode:Z

    xor-int/2addr v2, v3

    iput-boolean v2, v1, Lcom/android/bips/jni/LocalJobParams;->landscape_mode:Z

    .line 124
    iget-object v2, p0, Lcom/android/bips/ipp/StartJobTask;->mMediaSizes:Lcom/android/bips/jni/MediaSizes;

    invoke-virtual {v2, v0}, Lcom/android/bips/jni/MediaSizes;->toMediaCode(Landroid/print/PrintAttributes$MediaSize;)I

    move-result v0

    iput v0, v1, Lcom/android/bips/jni/LocalJobParams;->media_size:I

    .line 125
    iget-object v0, p0, Lcom/android/bips/ipp/StartJobTask;->mJobParams:Lcom/android/bips/jni/LocalJobParams;

    invoke-direct {p0}, Lcom/android/bips/ipp/StartJobTask;->getMediaType()I

    move-result v1

    iput v1, v0, Lcom/android/bips/jni/LocalJobParams;->media_type:I

    .line 126
    iget-object v0, p0, Lcom/android/bips/ipp/StartJobTask;->mJobParams:Lcom/android/bips/jni/LocalJobParams;

    invoke-direct {p0}, Lcom/android/bips/ipp/StartJobTask;->getColorSpace()I

    move-result v1

    iput v1, v0, Lcom/android/bips/jni/LocalJobParams;->color_space:I

    .line 127
    iget-object v0, p0, Lcom/android/bips/ipp/StartJobTask;->mJobParams:Lcom/android/bips/jni/LocalJobParams;

    invoke-direct {p0}, Lcom/android/bips/ipp/StartJobTask;->getDocumentCategory()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/android/bips/jni/LocalJobParams;->document_category:Ljava/lang/String;

    .line 128
    iget-object v0, p0, Lcom/android/bips/ipp/StartJobTask;->mJobParams:Lcom/android/bips/jni/LocalJobParams;

    invoke-direct {p0}, Lcom/android/bips/ipp/StartJobTask;->isSharedPhoto()Z

    move-result v1

    iput-boolean v1, v0, Lcom/android/bips/jni/LocalJobParams;->shared_photo:Z

    .line 130
    iget-object v0, p0, Lcom/android/bips/ipp/StartJobTask;->mJobParams:Lcom/android/bips/jni/LocalJobParams;

    iget v1, v0, Lcom/android/bips/jni/LocalJobParams;->job_margin_top:F

    const/4 v2, 0x0

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v1

    iput v1, v0, Lcom/android/bips/jni/LocalJobParams;->job_margin_top:F

    .line 131
    iget-object v0, p0, Lcom/android/bips/ipp/StartJobTask;->mJobParams:Lcom/android/bips/jni/LocalJobParams;

    iget v1, v0, Lcom/android/bips/jni/LocalJobParams;->job_margin_left:F

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v1

    iput v1, v0, Lcom/android/bips/jni/LocalJobParams;->job_margin_left:F

    .line 132
    iget-object v0, p0, Lcom/android/bips/ipp/StartJobTask;->mJobParams:Lcom/android/bips/jni/LocalJobParams;

    iget v1, v0, Lcom/android/bips/jni/LocalJobParams;->job_margin_right:F

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v1

    iput v1, v0, Lcom/android/bips/jni/LocalJobParams;->job_margin_right:F

    .line 133
    iget-object v0, p0, Lcom/android/bips/ipp/StartJobTask;->mJobParams:Lcom/android/bips/jni/LocalJobParams;

    iget v1, v0, Lcom/android/bips/jni/LocalJobParams;->job_margin_bottom:F

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v1

    iput v1, v0, Lcom/android/bips/jni/LocalJobParams;->job_margin_bottom:F

    .line 135
    iget-object p0, p0, Lcom/android/bips/ipp/StartJobTask;->mJobParams:Lcom/android/bips/jni/LocalJobParams;

    const/16 v0, 0x11

    iput v0, p0, Lcom/android/bips/jni/LocalJobParams;->alignment:I

    return-void
.end method


# virtual methods
.method protected varargs doInBackground([Ljava/lang/Void;)Ljava/lang/Integer;
    .locals 13

    .line 141
    new-instance p1, Ljava/io/File;

    iget-object v0, p0, Lcom/android/bips/ipp/StartJobTask;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v0

    const-string v1, "jobs"

    invoke-direct {p1, v0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 142
    invoke-static {p1}, Lcom/android/bips/util/FileUtils;->makeDirectory(Ljava/io/File;)Z

    move-result v0

    const/4 v1, -0x1

    .line 144
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    if-nez v0, :cond_0

    .line 143
    sget-object p0, Lcom/android/bips/ipp/StartJobTask;->TAG:Ljava/lang/String;

    const-string p1, "makeDirectory failure"

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    .line 147
    :cond_0
    new-instance v0, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/android/bips/ipp/StartJobTask;->mJobId:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ".pdf"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, p1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 150
    :try_start_0
    new-instance p1, Landroid/os/ParcelFileDescriptor$AutoCloseInputStream;

    iget-object v2, p0, Lcom/android/bips/ipp/StartJobTask;->mSourceFileDescriptor:Landroid/os/ParcelFileDescriptor;

    invoke-direct {p1, v2}, Landroid/os/ParcelFileDescriptor$AutoCloseInputStream;-><init>(Landroid/os/ParcelFileDescriptor;)V

    new-instance v2, Ljava/io/BufferedOutputStream;

    new-instance v3, Ljava/io/FileOutputStream;

    invoke-direct {v3, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v2, v3}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V

    invoke-static {p1, v2}, Lcom/android/bips/util/FileUtils;->copy(Ljava/io/InputStream;Ljava/io/OutputStream;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 156
    :try_start_1
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object v7

    .line 159
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/android/bips/ipp/StartJobTask;->mDestination:Landroid/net/Uri;

    invoke-virtual {v1}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/bips/ipp/StartJobTask;->mDestination:Landroid/net/Uri;

    invoke-virtual {v1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 161
    invoke-virtual {p0}, Landroid/os/AsyncTask;->isCancelled()Z

    move-result v1

    const/4 v2, -0x2

    if-eqz v1, :cond_1

    .line 162
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 224
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    return-object p0

    :catchall_0
    move-exception p0

    goto/16 :goto_2

    .line 166
    :cond_1
    :try_start_2
    iget-object v1, p0, Lcom/android/bips/ipp/StartJobTask;->mBackend:Lcom/android/bips/ipp/Backend;

    iget-object v3, p0, Lcom/android/bips/ipp/StartJobTask;->mJobParams:Lcom/android/bips/jni/LocalJobParams;

    invoke-virtual {v1, v3}, Lcom/android/bips/ipp/Backend;->nativeGetDefaultJobParameters(Lcom/android/bips/jni/LocalJobParams;)I

    move-result v1

    const/4 v10, -0x3

    if-eqz v1, :cond_2

    .line 169
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 224
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    return-object p0

    .line 172
    :cond_2
    :try_start_3
    invoke-virtual {p0}, Landroid/os/AsyncTask;->isCancelled()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 173
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 224
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    return-object p0

    .line 177
    :cond_3
    :try_start_4
    invoke-direct {p0}, Lcom/android/bips/ipp/StartJobTask;->populateJobParams()V

    .line 178
    iget-object v1, p0, Lcom/android/bips/ipp/StartJobTask;->mContext:Landroid/content/Context;

    invoke-static {v1}, Lcom/android/bips/jni/PdfRender;->getInstance(Landroid/content/Context;)Lcom/android/bips/jni/PdfRender;

    move-result-object v1

    .line 179
    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/android/bips/jni/PdfRender;->openDocument(Ljava/lang/String;)I

    move-result v3

    if-lez v3, :cond_7

    const/4 v4, 0x1

    .line 181
    invoke-virtual {v1, v4}, Lcom/android/bips/jni/PdfRender;->getPageSize(I)Lcom/android/bips/jni/SizeD;

    move-result-object v5

    .line 182
    iget-object v6, p0, Lcom/android/bips/ipp/StartJobTask;->mJobParams:Lcom/android/bips/jni/LocalJobParams;

    iget-boolean v8, v6, Lcom/android/bips/jni/LocalJobParams;->portrait_mode:Z

    const/high16 v9, 0x42900000    # 72.0f

    if-eqz v8, :cond_4

    .line 183
    invoke-virtual {v5}, Lcom/android/bips/jni/SizeD;->getHeight()D

    move-result-wide v11

    double-to-float v8, v11

    div-float/2addr v8, v9

    iput v8, v6, Lcom/android/bips/jni/LocalJobParams;->source_height:F

    .line 184
    iget-object v6, p0, Lcom/android/bips/ipp/StartJobTask;->mJobParams:Lcom/android/bips/jni/LocalJobParams;

    invoke-virtual {v5}, Lcom/android/bips/jni/SizeD;->getWidth()D

    move-result-wide v11

    double-to-float v8, v11

    div-float/2addr v8, v9

    iput v8, v6, Lcom/android/bips/jni/LocalJobParams;->source_width:F

    goto :goto_0

    .line 186
    :cond_4
    invoke-virtual {v5}, Lcom/android/bips/jni/SizeD;->getHeight()D

    move-result-wide v11

    double-to-float v8, v11

    div-float/2addr v8, v9

    iput v8, v6, Lcom/android/bips/jni/LocalJobParams;->source_width:F

    .line 187
    iget-object v6, p0, Lcom/android/bips/ipp/StartJobTask;->mJobParams:Lcom/android/bips/jni/LocalJobParams;

    invoke-virtual {v5}, Lcom/android/bips/jni/SizeD;->getWidth()D

    move-result-wide v11

    double-to-float v8, v11

    div-float/2addr v8, v9

    iput v8, v6, Lcom/android/bips/jni/LocalJobParams;->source_height:F

    :goto_0
    if-ne v3, v4, :cond_6

    .line 192
    iget-object v3, p0, Lcom/android/bips/ipp/StartJobTask;->mJobParams:Lcom/android/bips/jni/LocalJobParams;

    invoke-direct {p0}, Lcom/android/bips/ipp/StartJobTask;->getDocumentCategory()Ljava/lang/String;

    move-result-object v6

    const-string v8, "Photo"

    invoke-virtual {v6, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_5

    .line 194
    invoke-virtual {v5}, Lcom/android/bips/jni/SizeD;->getHeight()D

    move-result-wide v8

    invoke-direct {p0, v8, v9}, Lcom/android/bips/ipp/StartJobTask;->pointsToPixels(D)I

    move-result v6

    .line 195
    invoke-virtual {v5}, Lcom/android/bips/jni/SizeD;->getWidth()D

    move-result-wide v8

    invoke-direct {p0, v8, v9}, Lcom/android/bips/ipp/StartJobTask;->pointsToPixels(D)I

    move-result v5

    .line 194
    invoke-direct {p0, v1, v6, v5}, Lcom/android/bips/ipp/StartJobTask;->isContentAtMarginsEmpty(Lcom/android/bips/jni/PdfRender;II)Z

    move-result v5

    if-eqz v5, :cond_5

    goto :goto_1

    :cond_5
    const/4 v4, 0x0

    :goto_1
    iput-boolean v4, v3, Lcom/android/bips/jni/LocalJobParams;->print_at_scale:Z

    .line 197
    :cond_6
    invoke-virtual {v1}, Lcom/android/bips/jni/PdfRender;->closeDocument()V

    .line 201
    :cond_7
    iget-object v1, p0, Lcom/android/bips/ipp/StartJobTask;->mBackend:Lcom/android/bips/ipp/Backend;

    iget-object v3, p0, Lcom/android/bips/ipp/StartJobTask;->mJobParams:Lcom/android/bips/jni/LocalJobParams;

    iget-object v4, p0, Lcom/android/bips/ipp/StartJobTask;->mCapabilities:Lcom/android/bips/jni/LocalPrinterCapabilities;

    invoke-virtual {v1, v3, v4}, Lcom/android/bips/ipp/Backend;->nativeGetFinalJobParameters(Lcom/android/bips/jni/LocalJobParams;Lcom/android/bips/jni/LocalPrinterCapabilities;)I

    .line 203
    invoke-virtual {p0}, Landroid/os/AsyncTask;->isCancelled()Z

    move-result v1

    if-eqz v1, :cond_8

    .line 204
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 224
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    return-object p0

    .line 212
    :cond_8
    :try_start_5
    iget-object v1, p0, Lcom/android/bips/ipp/StartJobTask;->mBackend:Lcom/android/bips/ipp/Backend;

    invoke-static {p1}, Lcom/android/bips/ipp/Backend;->getIp(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iget-object p1, p0, Lcom/android/bips/ipp/StartJobTask;->mDestination:Landroid/net/Uri;

    invoke-virtual {p1}, Landroid/net/Uri;->getPort()I

    move-result v3

    const-string v4, "application/pdf"

    iget-object v5, p0, Lcom/android/bips/ipp/StartJobTask;->mJobParams:Lcom/android/bips/jni/LocalJobParams;

    iget-object v6, p0, Lcom/android/bips/ipp/StartJobTask;->mCapabilities:Lcom/android/bips/jni/LocalPrinterCapabilities;

    iget-object p0, p0, Lcom/android/bips/ipp/StartJobTask;->mDestination:Landroid/net/Uri;

    .line 214
    invoke-virtual {p0}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v9

    const/4 v8, 0x0

    .line 212
    invoke-virtual/range {v1 .. v9}, Lcom/android/bips/ipp/Backend;->nativeStartJob(Ljava/lang/String;ILjava/lang/String;Lcom/android/bips/jni/LocalJobParams;Lcom/android/bips/jni/LocalPrinterCapabilities;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    if-gez p0, :cond_9

    .line 216
    sget-object p1, Lcom/android/bips/ipp/StartJobTask;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "nativeStartJob failure: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 217
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 224
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    return-object p0

    .line 221
    :cond_9
    :try_start_6
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    return-object p0

    :catchall_1
    move-exception p0

    const/4 v0, 0x0

    goto :goto_2

    :catch_0
    move-exception p0

    .line 153
    :try_start_7
    sget-object p1, Lcom/android/bips/ipp/StartJobTask;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Error while copying to "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p1, v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    .line 224
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    return-object v1

    :goto_2
    if-eqz v0, :cond_a

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 226
    :cond_a
    throw p0
.end method

.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 59
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/android/bips/ipp/StartJobTask;->doInBackground([Ljava/lang/Void;)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method
