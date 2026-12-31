.class Lcom/android/bips/ipp/CancelJobTask;
.super Landroid/os/AsyncTask;
.source "CancelJobTask.java"


# static fields
.field private static final TAG:Ljava/lang/String;


# instance fields
.field private final mBackend:Lcom/android/bips/ipp/Backend;

.field private final mJobId:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 25
    const-class v0, Lcom/android/bips/ipp/CancelJobTask;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/bips/ipp/CancelJobTask;->TAG:Ljava/lang/String;

    return-void
.end method

.method constructor <init>(Lcom/android/bips/ipp/Backend;I)V
    .locals 0

    .line 31
    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    .line 32
    iput-object p1, p0, Lcom/android/bips/ipp/CancelJobTask;->mBackend:Lcom/android/bips/ipp/Backend;

    .line 33
    iput p2, p0, Lcom/android/bips/ipp/CancelJobTask;->mJobId:I

    return-void
.end method


# virtual methods
.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 24
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/android/bips/ipp/CancelJobTask;->doInBackground([Ljava/lang/Void;)Ljava/lang/Void;

    move-result-object p0

    return-object p0
.end method

.method protected varargs doInBackground([Ljava/lang/Void;)Ljava/lang/Void;
    .locals 0

    .line 41
    iget-object p1, p0, Lcom/android/bips/ipp/CancelJobTask;->mBackend:Lcom/android/bips/ipp/Backend;

    iget p0, p0, Lcom/android/bips/ipp/CancelJobTask;->mJobId:I

    invoke-virtual {p1, p0}, Lcom/android/bips/ipp/Backend;->nativeCancelJob(I)I

    const/4 p0, 0x0

    return-object p0
.end method
