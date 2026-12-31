.class Lcom/android/bips/ImagePrintActivity$ImageAdapter;
.super Landroid/print/PrintDocumentAdapter;
.source "ImagePrintActivity.java"


# instance fields
.field private mAttributes:Landroid/print/PrintAttributes;

.field private mDpi:I

.field final synthetic this$0:Lcom/android/bips/ImagePrintActivity;


# direct methods
.method public static synthetic $r8$lambda$PrOhfUd9OJVvHNyVSlT9yzgmTdE(Lcom/android/bips/ImagePrintActivity$ImageAdapter;Landroid/print/PrintAttributes;Landroid/print/PrintAttributes;Landroid/os/CancellationSignal;Landroid/print/PrintDocumentAdapter$LayoutResultCallback;Landroid/os/Bundle;)V
    .locals 0

    .line 0
    invoke-direct/range {p0 .. p5}, Lcom/android/bips/ImagePrintActivity$ImageAdapter;->lambda$onLayout$0(Landroid/print/PrintAttributes;Landroid/print/PrintAttributes;Landroid/os/CancellationSignal;Landroid/print/PrintDocumentAdapter$LayoutResultCallback;Landroid/os/Bundle;)V

    return-void
.end method

.method private constructor <init>(Lcom/android/bips/ImagePrintActivity;)V
    .locals 0

    .line 237
    iput-object p1, p0, Lcom/android/bips/ImagePrintActivity$ImageAdapter;->this$0:Lcom/android/bips/ImagePrintActivity;

    invoke-direct {p0}, Landroid/print/PrintDocumentAdapter;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/bips/ImagePrintActivity;Lcom/android/bips/ImagePrintActivity$ImageAdapter-IA;)V
    .locals 0

    .line 0
    invoke-direct {p0, p1}, Lcom/android/bips/ImagePrintActivity$ImageAdapter;-><init>(Lcom/android/bips/ImagePrintActivity;)V

    return-void
.end method

.method private synthetic lambda$onLayout$0(Landroid/print/PrintAttributes;Landroid/print/PrintAttributes;Landroid/os/CancellationSignal;Landroid/print/PrintDocumentAdapter$LayoutResultCallback;Landroid/os/Bundle;)V
    .locals 0

    .line 250
    invoke-virtual/range {p0 .. p5}, Lcom/android/bips/ImagePrintActivity$ImageAdapter;->onLayout(Landroid/print/PrintAttributes;Landroid/print/PrintAttributes;Landroid/os/CancellationSignal;Landroid/print/PrintDocumentAdapter$LayoutResultCallback;Landroid/os/Bundle;)V

    return-void
.end method


# virtual methods
.method public onFinish()V
    .locals 0

    .line 303
    iget-object p0, p0, Lcom/android/bips/ImagePrintActivity$ImageAdapter;->this$0:Lcom/android/bips/ImagePrintActivity;

    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    return-void
.end method

.method public onLayout(Landroid/print/PrintAttributes;Landroid/print/PrintAttributes;Landroid/os/CancellationSignal;Landroid/print/PrintDocumentAdapter$LayoutResultCallback;Landroid/os/Bundle;)V
    .locals 9

    .line 247
    iget-object v0, p0, Lcom/android/bips/ImagePrintActivity$ImageAdapter;->this$0:Lcom/android/bips/ImagePrintActivity;

    invoke-static {v0}, Lcom/android/bips/ImagePrintActivity;->-$$Nest$fgetmBitmap(Lcom/android/bips/ImagePrintActivity;)Landroid/graphics/Bitmap;

    move-result-object v0

    if-nez v0, :cond_0

    .line 250
    iget-object v0, p0, Lcom/android/bips/ImagePrintActivity$ImageAdapter;->this$0:Lcom/android/bips/ImagePrintActivity;

    new-instance v8, Lcom/android/bips/ImagePrintActivity$ImageAdapter$$ExternalSyntheticLambda0;

    move-object v1, v8

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    move-object v7, p5

    invoke-direct/range {v1 .. v7}, Lcom/android/bips/ImagePrintActivity$ImageAdapter$$ExternalSyntheticLambda0;-><init>(Lcom/android/bips/ImagePrintActivity$ImageAdapter;Landroid/print/PrintAttributes;Landroid/print/PrintAttributes;Landroid/os/CancellationSignal;Landroid/print/PrintDocumentAdapter$LayoutResultCallback;Landroid/os/Bundle;)V

    invoke-static {v0, v8}, Lcom/android/bips/ImagePrintActivity;->-$$Nest$fputmOnBitmapLoaded(Lcom/android/bips/ImagePrintActivity;Ljava/lang/Runnable;)V

    return-void

    .line 255
    :cond_0
    iget p3, p0, Lcom/android/bips/ImagePrintActivity$ImageAdapter;->mDpi:I

    .line 256
    iput-object p2, p0, Lcom/android/bips/ImagePrintActivity$ImageAdapter;->mAttributes:Landroid/print/PrintAttributes;

    .line 259
    const-string v0, "EXTRA_PRINT_PREVIEW"

    const/4 v1, 0x0

    invoke-virtual {p5, v0, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result p5

    if-eqz p5, :cond_1

    .line 260
    iget-object p5, p0, Lcom/android/bips/ImagePrintActivity$ImageAdapter;->mAttributes:Landroid/print/PrintAttributes;

    invoke-virtual {p5}, Landroid/print/PrintAttributes;->getMediaSize()Landroid/print/PrintAttributes$MediaSize;

    move-result-object p5

    .line 261
    iget-object v0, p0, Lcom/android/bips/ImagePrintActivity$ImageAdapter;->this$0:Lcom/android/bips/ImagePrintActivity;

    invoke-static {v0}, Lcom/android/bips/ImagePrintActivity;->-$$Nest$fgetmDisplayMetrics(Lcom/android/bips/ImagePrintActivity;)Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    mul-int/lit16 v0, v0, 0x3e8

    .line 262
    invoke-virtual {p5}, Landroid/print/PrintAttributes$MediaSize;->getWidthMils()I

    move-result v2

    div-int/2addr v0, v2

    iget-object v2, p0, Lcom/android/bips/ImagePrintActivity$ImageAdapter;->this$0:Lcom/android/bips/ImagePrintActivity;

    invoke-static {v2}, Lcom/android/bips/ImagePrintActivity;->-$$Nest$fgetmDisplayMetrics(Lcom/android/bips/ImagePrintActivity;)Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->heightPixels:I

    mul-int/lit16 v2, v2, 0x3e8

    .line 263
    invoke-virtual {p5}, Landroid/print/PrintAttributes$MediaSize;->getHeightMils()I

    move-result p5

    div-int/2addr v2, p5

    .line 261
    invoke-static {v0, v2}, Ljava/lang/Math;->min(II)I

    move-result p5

    iput p5, p0, Lcom/android/bips/ImagePrintActivity$ImageAdapter;->mDpi:I

    goto :goto_0

    :cond_1
    const/16 p5, 0x12c

    .line 265
    iput p5, p0, Lcom/android/bips/ImagePrintActivity$ImageAdapter;->mDpi:I

    .line 268
    :goto_0
    new-instance p5, Landroid/print/PrintDocumentInfo$Builder;

    iget-object v0, p0, Lcom/android/bips/ImagePrintActivity$ImageAdapter;->this$0:Lcom/android/bips/ImagePrintActivity;

    invoke-static {v0}, Lcom/android/bips/ImagePrintActivity;->-$$Nest$fgetmJobName(Lcom/android/bips/ImagePrintActivity;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p5, v0}, Landroid/print/PrintDocumentInfo$Builder;-><init>(Ljava/lang/String;)V

    const/4 v0, 0x1

    .line 269
    invoke-virtual {p5, v0}, Landroid/print/PrintDocumentInfo$Builder;->setContentType(I)Landroid/print/PrintDocumentInfo$Builder;

    move-result-object p5

    .line 270
    invoke-virtual {p5, v0}, Landroid/print/PrintDocumentInfo$Builder;->setPageCount(I)Landroid/print/PrintDocumentInfo$Builder;

    move-result-object p5

    .line 271
    invoke-virtual {p5}, Landroid/print/PrintDocumentInfo$Builder;->build()Landroid/print/PrintDocumentInfo;

    move-result-object p5

    .line 272
    invoke-virtual {p2, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    iget p0, p0, Lcom/android/bips/ImagePrintActivity$ImageAdapter;->mDpi:I

    if-eq p3, p0, :cond_3

    :cond_2
    move v1, v0

    :cond_3
    invoke-virtual {p4, p5, v1}, Landroid/print/PrintDocumentAdapter$LayoutResultCallback;->onLayoutFinished(Landroid/print/PrintDocumentInfo;Z)V

    return-void
.end method

.method public onWrite([Landroid/print/PageRange;Landroid/os/ParcelFileDescriptor;Landroid/os/CancellationSignal;Landroid/print/PrintDocumentAdapter$WriteResultCallback;)V
    .locals 10

    .line 279
    iget-object p1, p0, Lcom/android/bips/ImagePrintActivity$ImageAdapter;->this$0:Lcom/android/bips/ImagePrintActivity;

    invoke-static {p1, p3}, Lcom/android/bips/ImagePrintActivity;->-$$Nest$fputmCancellationSignal(Lcom/android/bips/ImagePrintActivity;Landroid/os/CancellationSignal;)V

    .line 281
    iget-object p1, p0, Lcom/android/bips/ImagePrintActivity$ImageAdapter;->this$0:Lcom/android/bips/ImagePrintActivity;

    new-instance v9, Lcom/android/bips/ImagePrintActivity$ImageAdapter$1;

    iget-object v2, p0, Lcom/android/bips/ImagePrintActivity$ImageAdapter;->this$0:Lcom/android/bips/ImagePrintActivity;

    iget-object v0, p0, Lcom/android/bips/ImagePrintActivity$ImageAdapter;->mAttributes:Landroid/print/PrintAttributes;

    invoke-static {v2, v0}, Lcom/android/bips/ImagePrintActivity;->-$$Nest$mgetBitmap(Lcom/android/bips/ImagePrintActivity;Landroid/print/PrintAttributes;)Landroid/graphics/Bitmap;

    move-result-object v3

    iget-object v4, p0, Lcom/android/bips/ImagePrintActivity$ImageAdapter;->mAttributes:Landroid/print/PrintAttributes;

    iget v5, p0, Lcom/android/bips/ImagePrintActivity$ImageAdapter;->mDpi:I

    move-object v0, v9

    move-object v1, p0

    move-object v6, p3

    move-object v7, p3

    move-object v8, p4

    invoke-direct/range {v0 .. v8}, Lcom/android/bips/ImagePrintActivity$ImageAdapter$1;-><init>(Lcom/android/bips/ImagePrintActivity$ImageAdapter;Landroid/content/Context;Landroid/graphics/Bitmap;Landroid/print/PrintAttributes;ILandroid/os/CancellationSignal;Landroid/os/CancellationSignal;Landroid/print/PrintDocumentAdapter$WriteResultCallback;)V

    const/4 p0, 0x1

    new-array p0, p0, [Landroid/os/ParcelFileDescriptor;

    const/4 p3, 0x0

    aput-object p2, p0, p3

    .line 297
    invoke-virtual {v9, p0}, Landroid/os/AsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    move-result-object p0

    invoke-static {p1, p0}, Lcom/android/bips/ImagePrintActivity;->-$$Nest$fputmTask(Lcom/android/bips/ImagePrintActivity;Landroid/os/AsyncTask;)V

    return-void
.end method
