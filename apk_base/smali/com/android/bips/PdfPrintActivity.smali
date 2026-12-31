.class public Lcom/android/bips/PdfPrintActivity;
.super Landroid/app/Activity;
.source "PdfPrintActivity.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "PdfPrintActivity"


# instance fields
.field private mCancellationSignal:Landroid/os/CancellationSignal;

.field mContentUri:Landroid/net/Uri;

.field private mJobName:Ljava/lang/String;


# direct methods
.method static bridge synthetic -$$Nest$fgetmCancellationSignal(Lcom/android/bips/PdfPrintActivity;)Landroid/os/CancellationSignal;
    .locals 0

    .line 0
    iget-object p0, p0, Lcom/android/bips/PdfPrintActivity;->mCancellationSignal:Landroid/os/CancellationSignal;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmJobName(Lcom/android/bips/PdfPrintActivity;)Ljava/lang/String;
    .locals 0

    .line 0
    iget-object p0, p0, Lcom/android/bips/PdfPrintActivity;->mJobName:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmCancellationSignal(Lcom/android/bips/PdfPrintActivity;Landroid/os/CancellationSignal;)V
    .locals 0

    .line 0
    iput-object p1, p0, Lcom/android/bips/PdfPrintActivity;->mCancellationSignal:Landroid/os/CancellationSignal;

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetTAG()Ljava/lang/String;
    .locals 1

    .line 0
    sget-object v0, Lcom/android/bips/PdfPrintActivity;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 0

    .line 0
    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 43
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    const/4 v0, 0x0

    .line 49
    iput-object v0, p0, Lcom/android/bips/PdfPrintActivity;->mContentUri:Landroid/net/Uri;

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 4

    .line 53
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 54
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    .line 55
    const-string v0, "android.intent.action.SEND"

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 56
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "android.intent.extra.STREAM"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Landroid/net/Uri;

    iput-object p1, p0, Lcom/android/bips/PdfPrintActivity;->mContentUri:Landroid/net/Uri;

    goto :goto_0

    .line 57
    :cond_0
    const-string v0, "android.intent.action.VIEW"

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 58
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    iput-object p1, p0, Lcom/android/bips/PdfPrintActivity;->mContentUri:Landroid/net/Uri;

    .line 60
    :cond_1
    :goto_0
    iget-object p1, p0, Lcom/android/bips/PdfPrintActivity;->mContentUri:Landroid/net/Uri;

    if-nez p1, :cond_2

    .line 61
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    .line 63
    :cond_2
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "android.intent.extra.TEXT"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 64
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/content/Intent;->resolveType(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    .line 63
    invoke-static {p1, v1, v0}, Landroid/webkit/URLUtil;->guessFileName(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/bips/PdfPrintActivity;->mJobName:Ljava/lang/String;

    .line 67
    const-string p1, "print"

    invoke-virtual {p0, p1}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/print/PrintManager;

    if-nez p1, :cond_3

    .line 69
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    return-void

    .line 73
    :cond_3
    new-instance v0, Landroid/print/PrintAttributes$Builder;

    invoke-direct {v0}, Landroid/print/PrintAttributes$Builder;-><init>()V

    const/4 v2, 0x2

    .line 74
    invoke-virtual {v0, v2}, Landroid/print/PrintAttributes$Builder;->setColorMode(I)Landroid/print/PrintAttributes$Builder;

    move-result-object v0

    .line 75
    invoke-virtual {v0}, Landroid/print/PrintAttributes$Builder;->build()Landroid/print/PrintAttributes;

    move-result-object v0

    .line 76
    iget-object v2, p0, Lcom/android/bips/PdfPrintActivity;->mJobName:Ljava/lang/String;

    new-instance v3, Lcom/android/bips/PdfPrintActivity$PdfAdapter;

    invoke-direct {v3, p0, v1}, Lcom/android/bips/PdfPrintActivity$PdfAdapter;-><init>(Lcom/android/bips/PdfPrintActivity;Lcom/android/bips/PdfPrintActivity$PdfAdapter-IA;)V

    invoke-virtual {p1, v2, v3, v0}, Landroid/print/PrintManager;->print(Ljava/lang/String;Landroid/print/PrintDocumentAdapter;Landroid/print/PrintAttributes;)Landroid/print/PrintJob;

    return-void
.end method

.method protected onDestroy()V
    .locals 1

    .line 82
    iget-object v0, p0, Lcom/android/bips/PdfPrintActivity;->mCancellationSignal:Landroid/os/CancellationSignal;

    if-eqz v0, :cond_0

    .line 83
    invoke-virtual {v0}, Landroid/os/CancellationSignal;->cancel()V

    .line 85
    :cond_0
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    return-void
.end method
