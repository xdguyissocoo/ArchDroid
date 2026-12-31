.class public Lcom/android/bips/ImagePrintActivity;
.super Landroid/app/Activity;
.source "ImagePrintActivity.java"


# static fields
.field private static final DEFAULT_PHOTO_MEDIA:Landroid/print/PrintAttributes$MediaSize;

.field private static final ISO_A5_COUNTRY_CODES:[Ljava/lang/String;

.field private static final TAG:Ljava/lang/String; = "ImagePrintActivity"

.field public static sPrintJobId:Landroid/print/PrintJobId;


# instance fields
.field private mBitmap:Landroid/graphics/Bitmap;

.field private mCancellationSignal:Landroid/os/CancellationSignal;

.field private mDefaultMediaSize:Landroid/print/PrintAttributes$MediaSize;

.field private mDisplayMetrics:Landroid/util/DisplayMetrics;

.field private mJobName:Ljava/lang/String;

.field private mOnBitmapLoaded:Ljava/lang/Runnable;

.field private mPrintJob:Landroid/print/PrintJob;

.field private mTask:Landroid/os/AsyncTask;


# direct methods
.method static bridge synthetic -$$Nest$fgetmBitmap(Lcom/android/bips/ImagePrintActivity;)Landroid/graphics/Bitmap;
    .locals 0

    .line 0
    iget-object p0, p0, Lcom/android/bips/ImagePrintActivity;->mBitmap:Landroid/graphics/Bitmap;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmCancellationSignal(Lcom/android/bips/ImagePrintActivity;)Landroid/os/CancellationSignal;
    .locals 0

    .line 0
    iget-object p0, p0, Lcom/android/bips/ImagePrintActivity;->mCancellationSignal:Landroid/os/CancellationSignal;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmDisplayMetrics(Lcom/android/bips/ImagePrintActivity;)Landroid/util/DisplayMetrics;
    .locals 0

    .line 0
    iget-object p0, p0, Lcom/android/bips/ImagePrintActivity;->mDisplayMetrics:Landroid/util/DisplayMetrics;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmJobName(Lcom/android/bips/ImagePrintActivity;)Ljava/lang/String;
    .locals 0

    .line 0
    iget-object p0, p0, Lcom/android/bips/ImagePrintActivity;->mJobName:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmOnBitmapLoaded(Lcom/android/bips/ImagePrintActivity;)Ljava/lang/Runnable;
    .locals 0

    .line 0
    iget-object p0, p0, Lcom/android/bips/ImagePrintActivity;->mOnBitmapLoaded:Ljava/lang/Runnable;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmPrintJob(Lcom/android/bips/ImagePrintActivity;)Landroid/print/PrintJob;
    .locals 0

    .line 0
    iget-object p0, p0, Lcom/android/bips/ImagePrintActivity;->mPrintJob:Landroid/print/PrintJob;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmBitmap(Lcom/android/bips/ImagePrintActivity;Landroid/graphics/Bitmap;)V
    .locals 0

    .line 0
    iput-object p1, p0, Lcom/android/bips/ImagePrintActivity;->mBitmap:Landroid/graphics/Bitmap;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmCancellationSignal(Lcom/android/bips/ImagePrintActivity;Landroid/os/CancellationSignal;)V
    .locals 0

    .line 0
    iput-object p1, p0, Lcom/android/bips/ImagePrintActivity;->mCancellationSignal:Landroid/os/CancellationSignal;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmOnBitmapLoaded(Lcom/android/bips/ImagePrintActivity;Ljava/lang/Runnable;)V
    .locals 0

    .line 0
    iput-object p1, p0, Lcom/android/bips/ImagePrintActivity;->mOnBitmapLoaded:Ljava/lang/Runnable;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmPrintJob(Lcom/android/bips/ImagePrintActivity;Landroid/print/PrintJob;)V
    .locals 0

    .line 0
    iput-object p1, p0, Lcom/android/bips/ImagePrintActivity;->mPrintJob:Landroid/print/PrintJob;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmTask(Lcom/android/bips/ImagePrintActivity;Landroid/os/AsyncTask;)V
    .locals 0

    .line 0
    iput-object p1, p0, Lcom/android/bips/ImagePrintActivity;->mTask:Landroid/os/AsyncTask;

    return-void
.end method

.method static bridge synthetic -$$Nest$mgetBitmap(Lcom/android/bips/ImagePrintActivity;Landroid/print/PrintAttributes;)Landroid/graphics/Bitmap;
    .locals 0

    .line 0
    invoke-direct {p0, p1}, Lcom/android/bips/ImagePrintActivity;->getBitmap(Landroid/print/PrintAttributes;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mgetLocaleDefaultMediaSize(Lcom/android/bips/ImagePrintActivity;)Landroid/print/PrintAttributes$MediaSize;
    .locals 0

    .line 0
    invoke-direct {p0}, Lcom/android/bips/ImagePrintActivity;->getLocaleDefaultMediaSize()Landroid/print/PrintAttributes$MediaSize;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$sfgetTAG()Ljava/lang/String;
    .locals 1

    .line 0
    sget-object v0, Lcom/android/bips/ImagePrintActivity;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 5

    .line 62
    sget-object v0, Landroid/print/PrintAttributes$MediaSize;->NA_INDEX_4X6:Landroid/print/PrintAttributes$MediaSize;

    sput-object v0, Lcom/android/bips/ImagePrintActivity;->DEFAULT_PHOTO_MEDIA:Landroid/print/PrintAttributes$MediaSize;

    .line 66
    const-string v0, "VN"

    const-string v1, "MA"

    const-string v2, "IQ"

    const-string v3, "SY"

    const-string v4, "YE"

    filled-new-array {v2, v3, v4, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/bips/ImagePrintActivity;->ISO_A5_COUNTRY_CODES:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 58
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 72
    new-instance v0, Landroid/os/CancellationSignal;

    invoke-direct {v0}, Landroid/os/CancellationSignal;-><init>()V

    iput-object v0, p0, Lcom/android/bips/ImagePrintActivity;->mCancellationSignal:Landroid/os/CancellationSignal;

    .line 75
    new-instance v0, Landroid/util/DisplayMetrics;

    invoke-direct {v0}, Landroid/util/DisplayMetrics;-><init>()V

    iput-object v0, p0, Lcom/android/bips/ImagePrintActivity;->mDisplayMetrics:Landroid/util/DisplayMetrics;

    const/4 v0, 0x0

    .line 76
    iput-object v0, p0, Lcom/android/bips/ImagePrintActivity;->mOnBitmapLoaded:Ljava/lang/Runnable;

    .line 77
    iput-object v0, p0, Lcom/android/bips/ImagePrintActivity;->mTask:Landroid/os/AsyncTask;

    .line 83
    iput-object v0, p0, Lcom/android/bips/ImagePrintActivity;->mDefaultMediaSize:Landroid/print/PrintAttributes$MediaSize;

    return-void
.end method

.method private getBitmap(Landroid/print/PrintAttributes;)Landroid/graphics/Bitmap;
    .locals 5

    .line 328
    invoke-virtual {p1}, Landroid/print/PrintAttributes;->getColorMode()I

    move-result p1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    .line 329
    iget-object p1, p0, Lcom/android/bips/ImagePrintActivity;->mBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p1

    iget-object v0, p0, Lcom/android/bips/ImagePrintActivity;->mBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    sget-object v1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {p1, v0, v1}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 331
    new-instance v0, Landroid/graphics/Canvas;

    invoke-direct {v0, p1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 332
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1}, Landroid/graphics/Paint;-><init>()V

    .line 333
    new-instance v2, Landroid/graphics/ColorMatrix;

    invoke-direct {v2}, Landroid/graphics/ColorMatrix;-><init>()V

    const/4 v3, 0x0

    .line 334
    invoke-virtual {v2, v3}, Landroid/graphics/ColorMatrix;->setSaturation(F)V

    .line 335
    new-instance v4, Landroid/graphics/ColorMatrixColorFilter;

    invoke-direct {v4, v2}, Landroid/graphics/ColorMatrixColorFilter;-><init>(Landroid/graphics/ColorMatrix;)V

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 336
    iget-object p0, p0, Lcom/android/bips/ImagePrintActivity;->mBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v0, p0, v3, v3, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    return-object p1

    .line 339
    :cond_0
    iget-object p0, p0, Lcom/android/bips/ImagePrintActivity;->mBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object p1

    invoke-virtual {p0, p1, v0}, Landroid/graphics/Bitmap;->copy(Landroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method public static getLastPrintJobId()Landroid/print/PrintJobId;
    .locals 1

    .line 350
    sget-object v0, Lcom/android/bips/ImagePrintActivity;->sPrintJobId:Landroid/print/PrintJobId;

    return-object v0
.end method

.method private getLocaleDefaultMediaSize()Landroid/print/PrintAttributes$MediaSize;
    .locals 5

    .line 196
    iget-object v0, p0, Lcom/android/bips/ImagePrintActivity;->mDefaultMediaSize:Landroid/print/PrintAttributes$MediaSize;

    if-nez v0, :cond_2

    .line 197
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Configuration;->getLocales()Landroid/os/LocaleList;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/LocaleList;->get(I)Ljava/util/Locale;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Locale;->getCountry()Ljava/lang/String;

    move-result-object v0

    .line 198
    new-instance v1, Ljava/util/HashSet;

    sget-object v2, Lcom/android/bips/ImagePrintActivity;->ISO_A5_COUNTRY_CODES:[Ljava/lang/String;

    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 199
    sget-object v2, Ljava/util/Locale;->JAPAN:Ljava/util/Locale;

    invoke-virtual {v2}, Ljava/util/Locale;->getCountry()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 201
    new-instance v0, Landroid/print/PrintAttributes$MediaSize;

    const v1, 0x7f080020

    .line 202
    invoke-virtual {p0, v1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0xdac

    const/16 v3, 0x1388

    const-string v4, "oe_photo-l_3.5x5in"

    invoke-direct {v0, v4, v1, v2, v3}, Landroid/print/PrintAttributes$MediaSize;-><init>(Ljava/lang/String;Ljava/lang/String;II)V

    iput-object v0, p0, Lcom/android/bips/ImagePrintActivity;->mDefaultMediaSize:Landroid/print/PrintAttributes$MediaSize;

    goto :goto_0

    .line 203
    :cond_0
    invoke-interface {v1, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 204
    sget-object v0, Landroid/print/PrintAttributes$MediaSize;->ISO_A5:Landroid/print/PrintAttributes$MediaSize;

    iput-object v0, p0, Lcom/android/bips/ImagePrintActivity;->mDefaultMediaSize:Landroid/print/PrintAttributes$MediaSize;

    goto :goto_0

    .line 206
    :cond_1
    sget-object v0, Lcom/android/bips/ImagePrintActivity;->DEFAULT_PHOTO_MEDIA:Landroid/print/PrintAttributes$MediaSize;

    iput-object v0, p0, Lcom/android/bips/ImagePrintActivity;->mDefaultMediaSize:Landroid/print/PrintAttributes$MediaSize;

    .line 209
    :cond_2
    :goto_0
    iget-object p0, p0, Lcom/android/bips/ImagePrintActivity;->mDefaultMediaSize:Landroid/print/PrintAttributes$MediaSize;

    return-object p0
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 3

    .line 87
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 88
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    .line 90
    const-string v0, "android.intent.action.SEND"

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 91
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "android.intent.extra.STREAM"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Landroid/net/Uri;

    goto :goto_0

    .line 92
    :cond_0
    const-string v0, "android.intent.action.VIEW"

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 93
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    goto :goto_0

    :cond_1
    move-object p1, v1

    :goto_0
    if-nez p1, :cond_2

    .line 96
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    .line 98
    :cond_2
    invoke-virtual {p0}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v0

    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    iget-object v2, p0, Lcom/android/bips/ImagePrintActivity;->mDisplayMetrics:Landroid/util/DisplayMetrics;

    invoke-virtual {v0, v2}, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V

    .line 99
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v2, "android.intent.extra.TEXT"

    invoke-virtual {v0, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 100
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v2

    invoke-virtual {v2, p0}, Landroid/content/Intent;->resolveType(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    .line 99
    invoke-static {v0, v1, v2}, Landroid/webkit/URLUtil;->guessFileName(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/bips/ImagePrintActivity;->mJobName:Ljava/lang/String;

    .line 105
    new-instance v0, Lcom/android/bips/ImagePrintActivity$LoadBitmapTask;

    invoke-direct {v0, p0, v1}, Lcom/android/bips/ImagePrintActivity$LoadBitmapTask;-><init>(Lcom/android/bips/ImagePrintActivity;Lcom/android/bips/ImagePrintActivity$LoadBitmapTask-IA;)V

    const/4 v1, 0x1

    new-array v1, v1, [Landroid/net/Uri;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-virtual {v0, v1}, Landroid/os/AsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    move-result-object p1

    iput-object p1, p0, Lcom/android/bips/ImagePrintActivity;->mTask:Landroid/os/AsyncTask;

    return-void
.end method

.method protected onDestroy()V
    .locals 3

    .line 215
    iget-object v0, p0, Lcom/android/bips/ImagePrintActivity;->mCancellationSignal:Landroid/os/CancellationSignal;

    invoke-virtual {v0}, Landroid/os/CancellationSignal;->cancel()V

    .line 216
    iget-object v0, p0, Lcom/android/bips/ImagePrintActivity;->mTask:Landroid/os/AsyncTask;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    const/4 v2, 0x1

    .line 217
    invoke-virtual {v0, v2}, Landroid/os/AsyncTask;->cancel(Z)Z

    .line 218
    iput-object v1, p0, Lcom/android/bips/ImagePrintActivity;->mTask:Landroid/os/AsyncTask;

    .line 220
    :cond_0
    iget-object v0, p0, Lcom/android/bips/ImagePrintActivity;->mBitmap:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_1

    .line 221
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 222
    iput-object v1, p0, Lcom/android/bips/ImagePrintActivity;->mBitmap:Landroid/graphics/Bitmap;

    .line 231
    :cond_1
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    return-void
.end method
