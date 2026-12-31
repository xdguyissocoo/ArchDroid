.class Lcom/android/bips/PdfPrintActivity$PdfDeliverTask;
.super Landroid/os/AsyncTask;
.source "PdfPrintActivity.java"


# instance fields
.field mCallback:Landroid/print/PrintDocumentAdapter$WriteResultCallback;

.field mDescriptor:Landroid/os/ParcelFileDescriptor;

.field final synthetic this$0:Lcom/android/bips/PdfPrintActivity;


# direct methods
.method constructor <init>(Lcom/android/bips/PdfPrintActivity;Landroid/os/ParcelFileDescriptor;Landroid/print/PrintDocumentAdapter$WriteResultCallback;)V
    .locals 0

    .line 122
    iput-object p1, p0, Lcom/android/bips/PdfPrintActivity$PdfDeliverTask;->this$0:Lcom/android/bips/PdfPrintActivity;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    .line 123
    iput-object p2, p0, Lcom/android/bips/PdfPrintActivity$PdfDeliverTask;->mDescriptor:Landroid/os/ParcelFileDescriptor;

    .line 124
    iput-object p3, p0, Lcom/android/bips/PdfPrintActivity$PdfDeliverTask;->mCallback:Landroid/print/PrintDocumentAdapter$WriteResultCallback;

    return-void
.end method


# virtual methods
.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 117
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/android/bips/PdfPrintActivity$PdfDeliverTask;->doInBackground([Ljava/lang/Void;)Ljava/lang/Void;

    move-result-object p0

    return-object p0
.end method

.method protected varargs doInBackground([Ljava/lang/Void;)Ljava/lang/Void;
    .locals 5

    .line 129
    :try_start_0
    iget-object p1, p0, Lcom/android/bips/PdfPrintActivity$PdfDeliverTask;->this$0:Lcom/android/bips/PdfPrintActivity;

    invoke-virtual {p1}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    iget-object v0, p0, Lcom/android/bips/PdfPrintActivity$PdfDeliverTask;->this$0:Lcom/android/bips/PdfPrintActivity;

    iget-object v0, v0, Lcom/android/bips/PdfPrintActivity;->mContentUri:Landroid/net/Uri;

    invoke-virtual {p1, v0}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz p1, :cond_2

    .line 133
    :try_start_1
    new-instance v0, Ljava/io/FileOutputStream;

    iget-object v1, p0, Lcom/android/bips/PdfPrintActivity$PdfDeliverTask;->mDescriptor:Landroid/os/ParcelFileDescriptor;

    invoke-virtual {v1}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/FileDescriptor;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    const/16 v1, 0x2800

    .line 134
    :try_start_2
    new-array v1, v1, [B

    .line 136
    :goto_0
    invoke-virtual {p1, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    const/4 v3, 0x0

    if-ltz v2, :cond_0

    iget-object v4, p0, Lcom/android/bips/PdfPrintActivity$PdfDeliverTask;->this$0:Lcom/android/bips/PdfPrintActivity;

    invoke-static {v4}, Lcom/android/bips/PdfPrintActivity;->-$$Nest$fgetmCancellationSignal(Lcom/android/bips/PdfPrintActivity;)Landroid/os/CancellationSignal;

    move-result-object v4

    invoke-virtual {v4}, Landroid/os/CancellationSignal;->isCanceled()Z

    move-result v4

    if-nez v4, :cond_0

    .line 137
    invoke-virtual {v0, v1, v3, v2}, Ljava/io/OutputStream;->write([BII)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    goto :goto_2

    .line 139
    :cond_0
    :try_start_3
    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V

    .line 140
    iget-object v0, p0, Lcom/android/bips/PdfPrintActivity$PdfDeliverTask;->this$0:Lcom/android/bips/PdfPrintActivity;

    invoke-static {v0}, Lcom/android/bips/PdfPrintActivity;->-$$Nest$fgetmCancellationSignal(Lcom/android/bips/PdfPrintActivity;)Landroid/os/CancellationSignal;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/CancellationSignal;->isCanceled()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 141
    iget-object v0, p0, Lcom/android/bips/PdfPrintActivity$PdfDeliverTask;->mCallback:Landroid/print/PrintDocumentAdapter$WriteResultCallback;

    invoke-virtual {v0}, Landroid/print/PrintDocumentAdapter$WriteResultCallback;->onWriteCancelled()V

    goto :goto_1

    :catchall_1
    move-exception v0

    goto :goto_4

    .line 143
    :cond_1
    iget-object v0, p0, Lcom/android/bips/PdfPrintActivity$PdfDeliverTask;->mCallback:Landroid/print/PrintDocumentAdapter$WriteResultCallback;

    const/4 v1, 0x1

    new-array v1, v1, [Landroid/print/PageRange;

    sget-object v2, Landroid/print/PageRange;->ALL_PAGES:Landroid/print/PageRange;

    aput-object v2, v1, v3

    invoke-virtual {v0, v1}, Landroid/print/PrintDocumentAdapter$WriteResultCallback;->onWriteFinished([Landroid/print/PageRange;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 146
    :goto_1
    :try_start_4
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0
    .catch Ljava/lang/SecurityException; {:try_start_4 .. :try_end_4} :catch_0

    goto :goto_7

    :catch_0
    move-exception p1

    goto :goto_6

    .line 133
    :goto_2
    :try_start_5
    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    goto :goto_3

    :catchall_2
    move-exception v0

    :try_start_6
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_3
    throw v1

    .line 131
    :cond_2
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Failed to open input stream"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    :goto_4
    if-eqz p1, :cond_3

    .line 129
    :try_start_7
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    goto :goto_5

    :catchall_3
    move-exception p1

    :try_start_8
    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_3
    :goto_5
    throw v0
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_0
    .catch Ljava/lang/SecurityException; {:try_start_8 .. :try_end_8} :catch_0

    .line 148
    :goto_6
    invoke-static {}, Lcom/android/bips/PdfPrintActivity;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Failed to deliver content"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 149
    iget-object p0, p0, Lcom/android/bips/PdfPrintActivity$PdfDeliverTask;->mCallback:Landroid/print/PrintDocumentAdapter$WriteResultCallback;

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/print/PrintDocumentAdapter$WriteResultCallback;->onWriteFailed(Ljava/lang/CharSequence;)V

    :goto_7
    const/4 p0, 0x0

    return-object p0
.end method
