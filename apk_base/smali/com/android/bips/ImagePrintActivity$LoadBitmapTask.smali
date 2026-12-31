.class Lcom/android/bips/ImagePrintActivity$LoadBitmapTask;
.super Landroid/os/AsyncTask;
.source "ImagePrintActivity.java"


# instance fields
.field final synthetic this$0:Lcom/android/bips/ImagePrintActivity;


# direct methods
.method private constructor <init>(Lcom/android/bips/ImagePrintActivity;)V
    .locals 0

    .line 111
    iput-object p1, p0, Lcom/android/bips/ImagePrintActivity$LoadBitmapTask;->this$0:Lcom/android/bips/ImagePrintActivity;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/bips/ImagePrintActivity;Lcom/android/bips/ImagePrintActivity$LoadBitmapTask-IA;)V
    .locals 0

    .line 0
    invoke-direct {p0, p1}, Lcom/android/bips/ImagePrintActivity$LoadBitmapTask;-><init>(Lcom/android/bips/ImagePrintActivity;)V

    return-void
.end method

.method private loadBitmap(Landroid/net/Uri;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;
    .locals 1

    const/4 v0, 0x0

    .line 137
    :try_start_0
    iget-object p0, p0, Lcom/android/bips/ImagePrintActivity$LoadBitmapTask;->this$0:Lcom/android/bips/ImagePrintActivity;

    invoke-virtual {p0}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    .line 138
    :try_start_1
    invoke-static {p0, v0, p2}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz p0, :cond_0

    .line 141
    :try_start_2
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0
    .catch Ljava/lang/SecurityException; {:try_start_2 .. :try_end_2} :catch_0
    .catch Ljava/lang/NullPointerException; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    goto :goto_2

    :cond_0
    :goto_0
    return-object p1

    :catchall_0
    move-exception p1

    if-eqz p0, :cond_1

    .line 137
    :try_start_3
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p0

    :try_start_4
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_1
    :goto_1
    throw p1
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0
    .catch Ljava/lang/SecurityException; {:try_start_4 .. :try_end_4} :catch_0
    .catch Ljava/lang/NullPointerException; {:try_start_4 .. :try_end_4} :catch_0

    .line 143
    :goto_2
    invoke-static {}, Lcom/android/bips/ImagePrintActivity;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p1

    const-string p2, "Failed to load bitmap"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-object v0
.end method


# virtual methods
.method protected varargs doInBackground([Landroid/net/Uri;)Landroid/graphics/Bitmap;
    .locals 5

    .line 115
    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v1, 0x1

    .line 116
    iput-boolean v1, v0, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    const/4 v2, 0x0

    .line 117
    aget-object v3, p1, v2

    invoke-direct {p0, v3, v0}, Lcom/android/bips/ImagePrintActivity$LoadBitmapTask;->loadBitmap(Landroid/net/Uri;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    .line 118
    iget v3, v0, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    const/4 v4, 0x0

    if-lez v3, :cond_3

    iget v3, v0, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    if-gtz v3, :cond_0

    goto :goto_1

    .line 122
    :cond_0
    iget-object v3, p0, Lcom/android/bips/ImagePrintActivity$LoadBitmapTask;->this$0:Lcom/android/bips/ImagePrintActivity;

    invoke-static {v3}, Lcom/android/bips/ImagePrintActivity;->-$$Nest$fgetmCancellationSignal(Lcom/android/bips/ImagePrintActivity;)Landroid/os/CancellationSignal;

    move-result-object v3

    invoke-virtual {v3}, Landroid/os/CancellationSignal;->isCanceled()Z

    move-result v3

    if-eqz v3, :cond_1

    return-object v4

    .line 126
    :cond_1
    iget v3, v0, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    iget v4, v0, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    if-le v3, v4, :cond_2

    goto :goto_0

    :cond_2
    move v1, v2

    :goto_0
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {p0, v1}, Landroid/os/AsyncTask;->publishProgress([Ljava/lang/Object;)V

    .line 127
    iput-boolean v2, v0, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 128
    sget-object v1, Landroid/graphics/ColorSpace$Named;->SRGB:Landroid/graphics/ColorSpace$Named;

    invoke-static {v1}, Landroid/graphics/ColorSpace;->get(Landroid/graphics/ColorSpace$Named;)Landroid/graphics/ColorSpace;

    move-result-object v1

    iput-object v1, v0, Landroid/graphics/BitmapFactory$Options;->inPreferredColorSpace:Landroid/graphics/ColorSpace;

    .line 129
    aget-object p1, p1, v2

    invoke-direct {p0, p1, v0}, Lcom/android/bips/ImagePrintActivity$LoadBitmapTask;->loadBitmap(Landroid/net/Uri;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0

    .line 119
    :cond_3
    :goto_1
    invoke-static {}, Lcom/android/bips/ImagePrintActivity;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p0

    const-string p1, "Failed to load bitmap"

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-object v4
.end method

.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 111
    check-cast p1, [Landroid/net/Uri;

    invoke-virtual {p0, p1}, Lcom/android/bips/ImagePrintActivity$LoadBitmapTask;->doInBackground([Landroid/net/Uri;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method protected onPostExecute(Landroid/graphics/Bitmap;)V
    .locals 2

    .line 176
    iget-object v0, p0, Lcom/android/bips/ImagePrintActivity$LoadBitmapTask;->this$0:Lcom/android/bips/ImagePrintActivity;

    invoke-static {v0}, Lcom/android/bips/ImagePrintActivity;->-$$Nest$fgetmCancellationSignal(Lcom/android/bips/ImagePrintActivity;)Landroid/os/CancellationSignal;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/CancellationSignal;->isCanceled()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    if-nez p1, :cond_2

    .line 179
    iget-object p1, p0, Lcom/android/bips/ImagePrintActivity$LoadBitmapTask;->this$0:Lcom/android/bips/ImagePrintActivity;

    invoke-static {p1}, Lcom/android/bips/ImagePrintActivity;->-$$Nest$fgetmPrintJob(Lcom/android/bips/ImagePrintActivity;)Landroid/print/PrintJob;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 180
    iget-object p1, p0, Lcom/android/bips/ImagePrintActivity$LoadBitmapTask;->this$0:Lcom/android/bips/ImagePrintActivity;

    invoke-static {p1}, Lcom/android/bips/ImagePrintActivity;->-$$Nest$fgetmPrintJob(Lcom/android/bips/ImagePrintActivity;)Landroid/print/PrintJob;

    move-result-object p1

    invoke-virtual {p1}, Landroid/print/PrintJob;->cancel()V

    .line 182
    :cond_1
    iget-object p1, p0, Lcom/android/bips/ImagePrintActivity$LoadBitmapTask;->this$0:Lcom/android/bips/ImagePrintActivity;

    const v0, 0x7f08003e

    const/4 v1, 0x1

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    .line 183
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 184
    iget-object p0, p0, Lcom/android/bips/ImagePrintActivity$LoadBitmapTask;->this$0:Lcom/android/bips/ImagePrintActivity;

    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    goto :goto_0

    .line 187
    :cond_2
    iget-object v0, p0, Lcom/android/bips/ImagePrintActivity$LoadBitmapTask;->this$0:Lcom/android/bips/ImagePrintActivity;

    invoke-static {v0, p1}, Lcom/android/bips/ImagePrintActivity;->-$$Nest$fputmBitmap(Lcom/android/bips/ImagePrintActivity;Landroid/graphics/Bitmap;)V

    .line 188
    iget-object p1, p0, Lcom/android/bips/ImagePrintActivity$LoadBitmapTask;->this$0:Lcom/android/bips/ImagePrintActivity;

    invoke-static {p1}, Lcom/android/bips/ImagePrintActivity;->-$$Nest$fgetmOnBitmapLoaded(Lcom/android/bips/ImagePrintActivity;)Ljava/lang/Runnable;

    move-result-object p1

    if-eqz p1, :cond_3

    .line 189
    iget-object p0, p0, Lcom/android/bips/ImagePrintActivity$LoadBitmapTask;->this$0:Lcom/android/bips/ImagePrintActivity;

    invoke-static {p0}, Lcom/android/bips/ImagePrintActivity;->-$$Nest$fgetmOnBitmapLoaded(Lcom/android/bips/ImagePrintActivity;)Ljava/lang/Runnable;

    move-result-object p0

    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    :cond_3
    :goto_0
    return-void
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 111
    check-cast p1, Landroid/graphics/Bitmap;

    invoke-virtual {p0, p1}, Lcom/android/bips/ImagePrintActivity$LoadBitmapTask;->onPostExecute(Landroid/graphics/Bitmap;)V

    return-void
.end method

.method protected varargs onProgressUpdate([Ljava/lang/Boolean;)V
    .locals 6

    const/4 v0, 0x0

    .line 151
    aget-object p1, p1, v0

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    .line 153
    iget-object v0, p0, Lcom/android/bips/ImagePrintActivity$LoadBitmapTask;->this$0:Lcom/android/bips/ImagePrintActivity;

    const-string v1, "print"

    invoke-virtual {v0, v1}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/print/PrintManager;

    if-nez v0, :cond_0

    .line 155
    iget-object p0, p0, Lcom/android/bips/ImagePrintActivity$LoadBitmapTask;->this$0:Lcom/android/bips/ImagePrintActivity;

    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    return-void

    .line 159
    :cond_0
    iget-object v1, p0, Lcom/android/bips/ImagePrintActivity$LoadBitmapTask;->this$0:Lcom/android/bips/ImagePrintActivity;

    invoke-virtual {v1}, Landroid/app/Activity;->isFinishing()Z

    move-result v1

    .line 160
    iget-object v2, p0, Lcom/android/bips/ImagePrintActivity$LoadBitmapTask;->this$0:Lcom/android/bips/ImagePrintActivity;

    invoke-static {v2}, Lcom/android/bips/ImagePrintActivity;->-$$Nest$fgetmCancellationSignal(Lcom/android/bips/ImagePrintActivity;)Landroid/os/CancellationSignal;

    move-result-object v2

    invoke-virtual {v2}, Landroid/os/CancellationSignal;->isCanceled()Z

    move-result v2

    if-nez v2, :cond_3

    if-eqz v1, :cond_1

    goto :goto_1

    .line 165
    :cond_1
    new-instance v1, Landroid/print/PrintAttributes$Builder;

    invoke-direct {v1}, Landroid/print/PrintAttributes$Builder;-><init>()V

    if-eqz p1, :cond_2

    .line 166
    iget-object p1, p0, Lcom/android/bips/ImagePrintActivity$LoadBitmapTask;->this$0:Lcom/android/bips/ImagePrintActivity;

    invoke-static {p1}, Lcom/android/bips/ImagePrintActivity;->-$$Nest$mgetLocaleDefaultMediaSize(Lcom/android/bips/ImagePrintActivity;)Landroid/print/PrintAttributes$MediaSize;

    move-result-object p1

    goto :goto_0

    .line 167
    :cond_2
    iget-object p1, p0, Lcom/android/bips/ImagePrintActivity$LoadBitmapTask;->this$0:Lcom/android/bips/ImagePrintActivity;

    invoke-static {p1}, Lcom/android/bips/ImagePrintActivity;->-$$Nest$mgetLocaleDefaultMediaSize(Lcom/android/bips/ImagePrintActivity;)Landroid/print/PrintAttributes$MediaSize;

    move-result-object p1

    invoke-virtual {p1}, Landroid/print/PrintAttributes$MediaSize;->asLandscape()Landroid/print/PrintAttributes$MediaSize;

    move-result-object p1

    .line 166
    :goto_0
    invoke-virtual {v1, p1}, Landroid/print/PrintAttributes$Builder;->setMediaSize(Landroid/print/PrintAttributes$MediaSize;)Landroid/print/PrintAttributes$Builder;

    move-result-object p1

    const/4 v1, 0x2

    .line 168
    invoke-virtual {p1, v1}, Landroid/print/PrintAttributes$Builder;->setColorMode(I)Landroid/print/PrintAttributes$Builder;

    move-result-object p1

    .line 169
    invoke-virtual {p1}, Landroid/print/PrintAttributes$Builder;->build()Landroid/print/PrintAttributes;

    move-result-object p1

    .line 170
    iget-object v1, p0, Lcom/android/bips/ImagePrintActivity$LoadBitmapTask;->this$0:Lcom/android/bips/ImagePrintActivity;

    invoke-static {v1}, Lcom/android/bips/ImagePrintActivity;->-$$Nest$fgetmJobName(Lcom/android/bips/ImagePrintActivity;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lcom/android/bips/ImagePrintActivity$ImageAdapter;

    iget-object v4, p0, Lcom/android/bips/ImagePrintActivity$LoadBitmapTask;->this$0:Lcom/android/bips/ImagePrintActivity;

    const/4 v5, 0x0

    invoke-direct {v3, v4, v5}, Lcom/android/bips/ImagePrintActivity$ImageAdapter;-><init>(Lcom/android/bips/ImagePrintActivity;Lcom/android/bips/ImagePrintActivity$ImageAdapter-IA;)V

    invoke-virtual {v0, v2, v3, p1}, Landroid/print/PrintManager;->print(Ljava/lang/String;Landroid/print/PrintDocumentAdapter;Landroid/print/PrintAttributes;)Landroid/print/PrintJob;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/android/bips/ImagePrintActivity;->-$$Nest$fputmPrintJob(Lcom/android/bips/ImagePrintActivity;Landroid/print/PrintJob;)V

    .line 171
    iget-object p0, p0, Lcom/android/bips/ImagePrintActivity$LoadBitmapTask;->this$0:Lcom/android/bips/ImagePrintActivity;

    invoke-static {p0}, Lcom/android/bips/ImagePrintActivity;->-$$Nest$fgetmPrintJob(Lcom/android/bips/ImagePrintActivity;)Landroid/print/PrintJob;

    move-result-object p0

    invoke-virtual {p0}, Landroid/print/PrintJob;->getId()Landroid/print/PrintJobId;

    move-result-object p0

    sput-object p0, Lcom/android/bips/ImagePrintActivity;->sPrintJobId:Landroid/print/PrintJobId;

    return-void

    .line 161
    :cond_3
    :goto_1
    invoke-static {}, Lcom/android/bips/ImagePrintActivity;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onProgressUpdate: mCancellationSignal.isCanceled() = "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/bips/ImagePrintActivity$LoadBitmapTask;->this$0:Lcom/android/bips/ImagePrintActivity;

    invoke-static {p0}, Lcom/android/bips/ImagePrintActivity;->-$$Nest$fgetmCancellationSignal(Lcom/android/bips/ImagePrintActivity;)Landroid/os/CancellationSignal;

    move-result-object p0

    invoke-virtual {p0}, Landroid/os/CancellationSignal;->isCanceled()Z

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p0, ",isFinishing = "

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method protected bridge synthetic onProgressUpdate([Ljava/lang/Object;)V
    .locals 0

    .line 111
    check-cast p1, [Ljava/lang/Boolean;

    invoke-virtual {p0, p1}, Lcom/android/bips/ImagePrintActivity$LoadBitmapTask;->onProgressUpdate([Ljava/lang/Boolean;)V

    return-void
.end method
