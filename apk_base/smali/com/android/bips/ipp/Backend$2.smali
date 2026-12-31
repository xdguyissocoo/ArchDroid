.class Lcom/android/bips/ipp/Backend$2;
.super Lcom/android/bips/ipp/StartJobTask;
.source "Backend.java"


# instance fields
.field final synthetic this$0:Lcom/android/bips/ipp/Backend;


# direct methods
.method constructor <init>(Lcom/android/bips/ipp/Backend;Landroid/content/Context;Lcom/android/bips/ipp/Backend;Landroid/net/Uri;Landroid/printservice/PrintJob;Lcom/android/bips/jni/LocalPrinterCapabilities;)V
    .locals 6

    .line 124
    iput-object p1, p0, Lcom/android/bips/ipp/Backend$2;->this$0:Lcom/android/bips/ipp/Backend;

    move-object v0, p0

    move-object v1, p2

    move-object v2, p3

    move-object v3, p4

    move-object v4, p5

    move-object v5, p6

    invoke-direct/range {v0 .. v5}, Lcom/android/bips/ipp/StartJobTask;-><init>(Landroid/content/Context;Lcom/android/bips/ipp/Backend;Landroid/net/Uri;Landroid/printservice/PrintJob;Lcom/android/bips/jni/LocalPrinterCapabilities;)V

    return-void
.end method


# virtual methods
.method public onCancelled(Ljava/lang/Integer;)V
    .locals 0

    const/4 p1, -0x2

    .line 128
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/bips/ipp/Backend$2;->onPostExecute(Ljava/lang/Integer;)V

    return-void
.end method

.method public bridge synthetic onCancelled(Ljava/lang/Object;)V
    .locals 0

    .line 124
    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p0, p1}, Lcom/android/bips/ipp/Backend$2;->onCancelled(Ljava/lang/Integer;)V

    return-void
.end method

.method protected onPostExecute(Ljava/lang/Integer;)V
    .locals 4

    .line 134
    iget-object v0, p0, Lcom/android/bips/ipp/Backend$2;->this$0:Lcom/android/bips/ipp/Backend;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/android/bips/ipp/Backend;->-$$Nest$fputmStartTask(Lcom/android/bips/ipp/Backend;Landroid/os/AsyncTask;)V

    .line 135
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-lez v0, :cond_0

    .line 136
    iget-object p0, p0, Lcom/android/bips/ipp/Backend$2;->this$0:Lcom/android/bips/ipp/Backend;

    new-instance v0, Lcom/android/bips/ipp/JobStatus$Builder;

    invoke-static {p0}, Lcom/android/bips/ipp/Backend;->-$$Nest$fgetmCurrentJobStatus(Lcom/android/bips/ipp/Backend;)Lcom/android/bips/ipp/JobStatus;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/android/bips/ipp/JobStatus$Builder;-><init>(Lcom/android/bips/ipp/JobStatus;)V

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/android/bips/ipp/JobStatus$Builder;->setId(I)Lcom/android/bips/ipp/JobStatus$Builder;

    move-result-object p1

    .line 137
    invoke-virtual {p1}, Lcom/android/bips/ipp/JobStatus$Builder;->build()Lcom/android/bips/ipp/JobStatus;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/android/bips/ipp/Backend;->-$$Nest$fputmCurrentJobStatus(Lcom/android/bips/ipp/Backend;Lcom/android/bips/ipp/JobStatus;)V

    goto :goto_1

    .line 138
    :cond_0
    iget-object v0, p0, Lcom/android/bips/ipp/Backend$2;->this$0:Lcom/android/bips/ipp/Backend;

    invoke-static {v0}, Lcom/android/bips/ipp/Backend;->-$$Nest$fgetmJobStatusListener(Lcom/android/bips/ipp/Backend;)Ljava/util/function/Consumer;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 140
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/4 v2, -0x2

    if-ne v0, v2, :cond_1

    .line 141
    const-string p1, "job-cancelled"

    goto :goto_0

    .line 142
    :cond_1
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    const/4 v0, -0x1

    if-ne p1, v0, :cond_2

    .line 143
    const-string p1, "job-corrupt"

    goto :goto_0

    .line 142
    :cond_2
    const-string p1, "job-failed"

    .line 147
    :goto_0
    iget-object v0, p0, Lcom/android/bips/ipp/Backend$2;->this$0:Lcom/android/bips/ipp/Backend;

    new-instance v2, Lcom/android/bips/ipp/JobStatus$Builder;

    invoke-direct {v2}, Lcom/android/bips/ipp/JobStatus$Builder;-><init>()V

    const-string v3, "print-job-complete"

    .line 148
    invoke-virtual {v2, v3}, Lcom/android/bips/ipp/JobStatus$Builder;->setJobState(Ljava/lang/String;)Lcom/android/bips/ipp/JobStatus$Builder;

    move-result-object v2

    .line 149
    invoke-virtual {v2, p1}, Lcom/android/bips/ipp/JobStatus$Builder;->setJobResult(Ljava/lang/String;)Lcom/android/bips/ipp/JobStatus$Builder;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/bips/ipp/JobStatus$Builder;->build()Lcom/android/bips/ipp/JobStatus;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/android/bips/ipp/Backend;->-$$Nest$fputmCurrentJobStatus(Lcom/android/bips/ipp/Backend;Lcom/android/bips/ipp/JobStatus;)V

    .line 150
    iget-object p1, p0, Lcom/android/bips/ipp/Backend$2;->this$0:Lcom/android/bips/ipp/Backend;

    invoke-static {p1}, Lcom/android/bips/ipp/Backend;->-$$Nest$fgetmJobStatusListener(Lcom/android/bips/ipp/Backend;)Ljava/util/function/Consumer;

    move-result-object p1

    iget-object v0, p0, Lcom/android/bips/ipp/Backend$2;->this$0:Lcom/android/bips/ipp/Backend;

    invoke-static {v0}, Lcom/android/bips/ipp/Backend;->-$$Nest$fgetmCurrentJobStatus(Lcom/android/bips/ipp/Backend;)Lcom/android/bips/ipp/JobStatus;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 151
    iget-object p0, p0, Lcom/android/bips/ipp/Backend$2;->this$0:Lcom/android/bips/ipp/Backend;

    invoke-static {p0, v1}, Lcom/android/bips/ipp/Backend;->-$$Nest$fputmJobStatusListener(Lcom/android/bips/ipp/Backend;Ljava/util/function/Consumer;)V

    :cond_3
    :goto_1
    return-void
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 124
    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p0, p1}, Lcom/android/bips/ipp/Backend$2;->onPostExecute(Ljava/lang/Integer;)V

    return-void
.end method
