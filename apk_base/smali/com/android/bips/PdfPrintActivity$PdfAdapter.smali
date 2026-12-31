.class Lcom/android/bips/PdfPrintActivity$PdfAdapter;
.super Landroid/print/PrintDocumentAdapter;
.source "PdfPrintActivity.java"


# instance fields
.field final synthetic this$0:Lcom/android/bips/PdfPrintActivity;


# direct methods
.method private constructor <init>(Lcom/android/bips/PdfPrintActivity;)V
    .locals 0

    .line 88
    iput-object p1, p0, Lcom/android/bips/PdfPrintActivity$PdfAdapter;->this$0:Lcom/android/bips/PdfPrintActivity;

    invoke-direct {p0}, Landroid/print/PrintDocumentAdapter;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/bips/PdfPrintActivity;Lcom/android/bips/PdfPrintActivity$PdfAdapter-IA;)V
    .locals 0

    .line 0
    invoke-direct {p0, p1}, Lcom/android/bips/PdfPrintActivity$PdfAdapter;-><init>(Lcom/android/bips/PdfPrintActivity;)V

    return-void
.end method


# virtual methods
.method public onFinish()V
    .locals 0

    .line 113
    iget-object p0, p0, Lcom/android/bips/PdfPrintActivity$PdfAdapter;->this$0:Lcom/android/bips/PdfPrintActivity;

    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    return-void
.end method

.method public onLayout(Landroid/print/PrintAttributes;Landroid/print/PrintAttributes;Landroid/os/CancellationSignal;Landroid/print/PrintDocumentAdapter$LayoutResultCallback;Landroid/os/Bundle;)V
    .locals 0

    .line 95
    new-instance p1, Landroid/print/PrintDocumentInfo$Builder;

    iget-object p0, p0, Lcom/android/bips/PdfPrintActivity$PdfAdapter;->this$0:Lcom/android/bips/PdfPrintActivity;

    invoke-static {p0}, Lcom/android/bips/PdfPrintActivity;->-$$Nest$fgetmJobName(Lcom/android/bips/PdfPrintActivity;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Landroid/print/PrintDocumentInfo$Builder;-><init>(Ljava/lang/String;)V

    const/4 p0, 0x0

    .line 96
    invoke-virtual {p1, p0}, Landroid/print/PrintDocumentInfo$Builder;->setContentType(I)Landroid/print/PrintDocumentInfo$Builder;

    move-result-object p1

    const/4 p2, -0x1

    .line 97
    invoke-virtual {p1, p2}, Landroid/print/PrintDocumentInfo$Builder;->setPageCount(I)Landroid/print/PrintDocumentInfo$Builder;

    move-result-object p1

    .line 98
    invoke-virtual {p1}, Landroid/print/PrintDocumentInfo$Builder;->build()Landroid/print/PrintDocumentInfo;

    move-result-object p1

    .line 99
    invoke-virtual {p4, p1, p0}, Landroid/print/PrintDocumentAdapter$LayoutResultCallback;->onLayoutFinished(Landroid/print/PrintDocumentInfo;Z)V

    return-void
.end method

.method public onWrite([Landroid/print/PageRange;Landroid/os/ParcelFileDescriptor;Landroid/os/CancellationSignal;Landroid/print/PrintDocumentAdapter$WriteResultCallback;)V
    .locals 0

    .line 106
    iget-object p1, p0, Lcom/android/bips/PdfPrintActivity$PdfAdapter;->this$0:Lcom/android/bips/PdfPrintActivity;

    invoke-static {p1, p3}, Lcom/android/bips/PdfPrintActivity;->-$$Nest$fputmCancellationSignal(Lcom/android/bips/PdfPrintActivity;Landroid/os/CancellationSignal;)V

    .line 107
    new-instance p1, Lcom/android/bips/PdfPrintActivity$PdfDeliverTask;

    iget-object p0, p0, Lcom/android/bips/PdfPrintActivity$PdfAdapter;->this$0:Lcom/android/bips/PdfPrintActivity;

    invoke-direct {p1, p0, p2, p4}, Lcom/android/bips/PdfPrintActivity$PdfDeliverTask;-><init>(Lcom/android/bips/PdfPrintActivity;Landroid/os/ParcelFileDescriptor;Landroid/print/PrintDocumentAdapter$WriteResultCallback;)V

    const/4 p0, 0x0

    new-array p0, p0, [Ljava/lang/Void;

    invoke-virtual {p1, p0}, Landroid/os/AsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-void
.end method
