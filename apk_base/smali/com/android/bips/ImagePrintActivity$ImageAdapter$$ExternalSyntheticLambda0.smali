.class public final synthetic Lcom/android/bips/ImagePrintActivity$ImageAdapter$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/bips/ImagePrintActivity$ImageAdapter;

.field public final synthetic f$1:Landroid/print/PrintAttributes;

.field public final synthetic f$2:Landroid/print/PrintAttributes;

.field public final synthetic f$3:Landroid/os/CancellationSignal;

.field public final synthetic f$4:Landroid/print/PrintDocumentAdapter$LayoutResultCallback;

.field public final synthetic f$5:Landroid/os/Bundle;


# direct methods
.method public synthetic constructor <init>(Lcom/android/bips/ImagePrintActivity$ImageAdapter;Landroid/print/PrintAttributes;Landroid/print/PrintAttributes;Landroid/os/CancellationSignal;Landroid/print/PrintDocumentAdapter$LayoutResultCallback;Landroid/os/Bundle;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/bips/ImagePrintActivity$ImageAdapter$$ExternalSyntheticLambda0;->f$0:Lcom/android/bips/ImagePrintActivity$ImageAdapter;

    iput-object p2, p0, Lcom/android/bips/ImagePrintActivity$ImageAdapter$$ExternalSyntheticLambda0;->f$1:Landroid/print/PrintAttributes;

    iput-object p3, p0, Lcom/android/bips/ImagePrintActivity$ImageAdapter$$ExternalSyntheticLambda0;->f$2:Landroid/print/PrintAttributes;

    iput-object p4, p0, Lcom/android/bips/ImagePrintActivity$ImageAdapter$$ExternalSyntheticLambda0;->f$3:Landroid/os/CancellationSignal;

    iput-object p5, p0, Lcom/android/bips/ImagePrintActivity$ImageAdapter$$ExternalSyntheticLambda0;->f$4:Landroid/print/PrintDocumentAdapter$LayoutResultCallback;

    iput-object p6, p0, Lcom/android/bips/ImagePrintActivity$ImageAdapter$$ExternalSyntheticLambda0;->f$5:Landroid/os/Bundle;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 6

    .line 0
    iget-object v0, p0, Lcom/android/bips/ImagePrintActivity$ImageAdapter$$ExternalSyntheticLambda0;->f$0:Lcom/android/bips/ImagePrintActivity$ImageAdapter;

    iget-object v1, p0, Lcom/android/bips/ImagePrintActivity$ImageAdapter$$ExternalSyntheticLambda0;->f$1:Landroid/print/PrintAttributes;

    iget-object v2, p0, Lcom/android/bips/ImagePrintActivity$ImageAdapter$$ExternalSyntheticLambda0;->f$2:Landroid/print/PrintAttributes;

    iget-object v3, p0, Lcom/android/bips/ImagePrintActivity$ImageAdapter$$ExternalSyntheticLambda0;->f$3:Landroid/os/CancellationSignal;

    iget-object v4, p0, Lcom/android/bips/ImagePrintActivity$ImageAdapter$$ExternalSyntheticLambda0;->f$4:Landroid/print/PrintDocumentAdapter$LayoutResultCallback;

    iget-object v5, p0, Lcom/android/bips/ImagePrintActivity$ImageAdapter$$ExternalSyntheticLambda0;->f$5:Landroid/os/Bundle;

    invoke-static/range {v0 .. v5}, Lcom/android/bips/ImagePrintActivity$ImageAdapter;->$r8$lambda$PrOhfUd9OJVvHNyVSlT9yzgmTdE(Lcom/android/bips/ImagePrintActivity$ImageAdapter;Landroid/print/PrintAttributes;Landroid/print/PrintAttributes;Landroid/os/CancellationSignal;Landroid/print/PrintDocumentAdapter$LayoutResultCallback;Landroid/os/Bundle;)V

    return-void
.end method
