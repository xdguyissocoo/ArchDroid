.class Lcom/android/bips/JobQueue;
.super Ljava/lang/Object;
.source "JobQueue.java"


# instance fields
.field private mCurrent:Lcom/android/bips/LocalPrintJob;

.field private final mJobs:Ljava/util/List;


# direct methods
.method public static synthetic $r8$lambda$8qlTyfz4EktxMc_JWES4iuC-PfI(Lcom/android/bips/JobQueue;Lcom/android/bips/LocalPrintJob;)V
    .locals 0

    .line 0
    invoke-direct {p0, p1}, Lcom/android/bips/JobQueue;->lambda$startNextJob$0(Lcom/android/bips/LocalPrintJob;)V

    return-void
.end method

.method constructor <init>()V
    .locals 1

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/bips/JobQueue;->mJobs:Ljava/util/List;

    return-void
.end method

.method private synthetic lambda$startNextJob$0(Lcom/android/bips/LocalPrintJob;)V
    .locals 0

    const/4 p1, 0x0

    .line 83
    iput-object p1, p0, Lcom/android/bips/JobQueue;->mCurrent:Lcom/android/bips/LocalPrintJob;

    .line 84
    invoke-direct {p0}, Lcom/android/bips/JobQueue;->startNextJob()V

    return-void
.end method

.method private startNextJob()V
    .locals 2

    .line 77
    iget-object v0, p0, Lcom/android/bips/JobQueue;->mJobs:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/android/bips/JobQueue;->mCurrent:Lcom/android/bips/LocalPrintJob;

    if-eqz v0, :cond_0

    goto :goto_0

    .line 81
    :cond_0
    iget-object v0, p0, Lcom/android/bips/JobQueue;->mJobs:Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/bips/LocalPrintJob;

    iput-object v0, p0, Lcom/android/bips/JobQueue;->mCurrent:Lcom/android/bips/LocalPrintJob;

    .line 82
    new-instance v1, Lcom/android/bips/JobQueue$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/android/bips/JobQueue$$ExternalSyntheticLambda0;-><init>(Lcom/android/bips/JobQueue;)V

    invoke-virtual {v0, v1}, Lcom/android/bips/LocalPrintJob;->start(Ljava/util/function/Consumer;)V

    :cond_1
    :goto_0
    return-void
.end method


# virtual methods
.method cancel(Landroid/print/PrintJobId;)V
    .locals 3

    .line 62
    iget-object v0, p0, Lcom/android/bips/JobQueue;->mJobs:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/bips/LocalPrintJob;

    .line 63
    invoke-virtual {v1}, Lcom/android/bips/LocalPrintJob;->getPrintJobId()Landroid/print/PrintJobId;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 64
    iget-object p0, p0, Lcom/android/bips/JobQueue;->mJobs:Ljava/util/List;

    invoke-interface {p0, v1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 65
    invoke-virtual {v1}, Lcom/android/bips/LocalPrintJob;->getPrintJob()Landroid/printservice/PrintJob;

    move-result-object p0

    invoke-virtual {p0}, Landroid/printservice/PrintJob;->cancel()Z

    return-void

    .line 70
    :cond_1
    iget-object v0, p0, Lcom/android/bips/JobQueue;->mCurrent:Lcom/android/bips/LocalPrintJob;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lcom/android/bips/LocalPrintJob;->getPrintJobId()Landroid/print/PrintJobId;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 71
    iget-object p0, p0, Lcom/android/bips/JobQueue;->mCurrent:Lcom/android/bips/LocalPrintJob;

    invoke-virtual {p0}, Lcom/android/bips/LocalPrintJob;->cancel()V

    :cond_2
    return-void
.end method

.method cancel(Landroid/print/PrinterId;)V
    .locals 3

    .line 41
    iget-object v0, p0, Lcom/android/bips/JobQueue;->mJobs:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/bips/LocalPrintJob;

    .line 42
    invoke-virtual {v1}, Lcom/android/bips/LocalPrintJob;->getPrintJob()Landroid/printservice/PrintJob;

    move-result-object v2

    invoke-virtual {v2}, Landroid/printservice/PrintJob;->getInfo()Landroid/print/PrintJobInfo;

    move-result-object v2

    invoke-virtual {v2}, Landroid/print/PrintJobInfo;->getPrinterId()Landroid/print/PrinterId;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 43
    invoke-virtual {v1}, Lcom/android/bips/LocalPrintJob;->getPrintJobId()Landroid/print/PrintJobId;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/android/bips/JobQueue;->cancel(Landroid/print/PrintJobId;)V

    goto :goto_0

    .line 47
    :cond_1
    iget-object v0, p0, Lcom/android/bips/JobQueue;->mCurrent:Lcom/android/bips/LocalPrintJob;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lcom/android/bips/LocalPrintJob;->getPrintJob()Landroid/printservice/PrintJob;

    move-result-object v0

    invoke-virtual {v0}, Landroid/printservice/PrintJob;->getInfo()Landroid/print/PrintJobInfo;

    move-result-object v0

    invoke-virtual {v0}, Landroid/print/PrintJobInfo;->getPrinterId()Landroid/print/PrinterId;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 48
    iget-object p1, p0, Lcom/android/bips/JobQueue;->mCurrent:Lcom/android/bips/LocalPrintJob;

    invoke-virtual {p1}, Lcom/android/bips/LocalPrintJob;->getPrintJobId()Landroid/print/PrintJobId;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/bips/JobQueue;->cancel(Landroid/print/PrintJobId;)V

    :cond_2
    return-void
.end method

.method print(Lcom/android/bips/LocalPrintJob;)V
    .locals 1

    .line 35
    iget-object v0, p0, Lcom/android/bips/JobQueue;->mJobs:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 36
    invoke-direct {p0}, Lcom/android/bips/JobQueue;->startNextJob()V

    return-void
.end method

.method restart(Landroid/print/PrinterId;)V
    .locals 1

    .line 54
    iget-object v0, p0, Lcom/android/bips/JobQueue;->mCurrent:Lcom/android/bips/LocalPrintJob;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/android/bips/LocalPrintJob;->getPrintJob()Landroid/printservice/PrintJob;

    move-result-object v0

    invoke-virtual {v0}, Landroid/printservice/PrintJob;->getInfo()Landroid/print/PrintJobInfo;

    move-result-object v0

    invoke-virtual {v0}, Landroid/print/PrintJobInfo;->getPrinterId()Landroid/print/PrinterId;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 55
    iget-object p0, p0, Lcom/android/bips/JobQueue;->mCurrent:Lcom/android/bips/LocalPrintJob;

    invoke-virtual {p0}, Lcom/android/bips/LocalPrintJob;->restart()V

    :cond_0
    return-void
.end method
