.class Lcom/android/bips/ImagePrintActivity$ImageAdapter$1;
.super Lcom/android/bips/ImageToPdfTask;
.source "ImagePrintActivity.java"


# instance fields
.field final synthetic this$1:Lcom/android/bips/ImagePrintActivity$ImageAdapter;

.field final synthetic val$callback:Landroid/print/PrintDocumentAdapter$WriteResultCallback;

.field final synthetic val$cancellationSignal:Landroid/os/CancellationSignal;


# direct methods
.method constructor <init>(Lcom/android/bips/ImagePrintActivity$ImageAdapter;Landroid/content/Context;Landroid/graphics/Bitmap;Landroid/print/PrintAttributes;ILandroid/os/CancellationSignal;Landroid/os/CancellationSignal;Landroid/print/PrintDocumentAdapter$WriteResultCallback;)V
    .locals 6

    .line 282
    iput-object p1, p0, Lcom/android/bips/ImagePrintActivity$ImageAdapter$1;->this$1:Lcom/android/bips/ImagePrintActivity$ImageAdapter;

    iput-object p7, p0, Lcom/android/bips/ImagePrintActivity$ImageAdapter$1;->val$cancellationSignal:Landroid/os/CancellationSignal;

    iput-object p8, p0, Lcom/android/bips/ImagePrintActivity$ImageAdapter$1;->val$callback:Landroid/print/PrintDocumentAdapter$WriteResultCallback;

    move-object v0, p0

    move-object v1, p2

    move-object v2, p3

    move-object v3, p4

    move v4, p5

    move-object v5, p6

    invoke-direct/range {v0 .. v5}, Lcom/android/bips/ImageToPdfTask;-><init>(Landroid/content/Context;Landroid/graphics/Bitmap;Landroid/print/PrintAttributes;ILandroid/os/CancellationSignal;)V

    return-void
.end method


# virtual methods
.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 282
    check-cast p1, Ljava/lang/Throwable;

    invoke-virtual {p0, p1}, Lcom/android/bips/ImagePrintActivity$ImageAdapter$1;->onPostExecute(Ljava/lang/Throwable;)V

    return-void
.end method

.method protected onPostExecute(Ljava/lang/Throwable;)V
    .locals 4

    .line 285
    iget-object v0, p0, Lcom/android/bips/ImagePrintActivity$ImageAdapter$1;->val$cancellationSignal:Landroid/os/CancellationSignal;

    invoke-virtual {v0}, Landroid/os/CancellationSignal;->isCanceled()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 287
    iget-object p1, p0, Lcom/android/bips/ImagePrintActivity$ImageAdapter$1;->val$callback:Landroid/print/PrintDocumentAdapter$WriteResultCallback;

    invoke-virtual {p1}, Landroid/print/PrintDocumentAdapter$WriteResultCallback;->onWriteCancelled()V

    goto :goto_0

    :cond_0
    if-eqz p1, :cond_1

    .line 289
    invoke-static {}, Lcom/android/bips/ImagePrintActivity;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    const-string v2, "Failed to write bitmap"

    invoke-static {v0, v2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 290
    iget-object p1, p0, Lcom/android/bips/ImagePrintActivity$ImageAdapter$1;->val$callback:Landroid/print/PrintDocumentAdapter$WriteResultCallback;

    invoke-virtual {p1, v1}, Landroid/print/PrintDocumentAdapter$WriteResultCallback;->onWriteFailed(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 293
    :cond_1
    iget-object p1, p0, Lcom/android/bips/ImagePrintActivity$ImageAdapter$1;->val$callback:Landroid/print/PrintDocumentAdapter$WriteResultCallback;

    const/4 v0, 0x1

    new-array v0, v0, [Landroid/print/PageRange;

    const/4 v2, 0x0

    sget-object v3, Landroid/print/PageRange;->ALL_PAGES:Landroid/print/PageRange;

    aput-object v3, v0, v2

    invoke-virtual {p1, v0}, Landroid/print/PrintDocumentAdapter$WriteResultCallback;->onWriteFinished([Landroid/print/PageRange;)V

    .line 295
    :goto_0
    iget-object p0, p0, Lcom/android/bips/ImagePrintActivity$ImageAdapter$1;->this$1:Lcom/android/bips/ImagePrintActivity$ImageAdapter;

    iget-object p0, p0, Lcom/android/bips/ImagePrintActivity$ImageAdapter;->this$0:Lcom/android/bips/ImagePrintActivity;

    invoke-static {p0, v1}, Lcom/android/bips/ImagePrintActivity;->-$$Nest$fputmTask(Lcom/android/bips/ImagePrintActivity;Landroid/os/AsyncTask;)V

    return-void
.end method
