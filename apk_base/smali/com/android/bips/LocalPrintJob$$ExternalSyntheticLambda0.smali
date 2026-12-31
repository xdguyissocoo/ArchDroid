.class public final synthetic Lcom/android/bips/LocalPrintJob$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Lcom/android/bips/LocalPrintJob;


# direct methods
.method public synthetic constructor <init>(Lcom/android/bips/LocalPrintJob;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/bips/LocalPrintJob$$ExternalSyntheticLambda0;->f$0:Lcom/android/bips/LocalPrintJob;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 0

    .line 0
    iget-object p0, p0, Lcom/android/bips/LocalPrintJob$$ExternalSyntheticLambda0;->f$0:Lcom/android/bips/LocalPrintJob;

    check-cast p1, Lcom/android/bips/ipp/JobStatus;

    invoke-static {p0, p1}, Lcom/android/bips/LocalPrintJob;->$r8$lambda$s33cCrCDKjUL91x_GK1olTuKUKM(Lcom/android/bips/LocalPrintJob;Lcom/android/bips/ipp/JobStatus;)V

    return-void
.end method
