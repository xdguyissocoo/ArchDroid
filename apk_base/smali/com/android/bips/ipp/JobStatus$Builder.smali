.class Lcom/android/bips/ipp/JobStatus$Builder;
.super Ljava/lang/Object;
.source "JobStatus.java"


# instance fields
.field final mPrototype:Lcom/android/bips/ipp/JobStatus;


# direct methods
.method constructor <init>()V
    .locals 1

    .line 134
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 135
    new-instance v0, Lcom/android/bips/ipp/JobStatus;

    invoke-direct {v0}, Lcom/android/bips/ipp/JobStatus;-><init>()V

    iput-object v0, p0, Lcom/android/bips/ipp/JobStatus$Builder;->mPrototype:Lcom/android/bips/ipp/JobStatus;

    return-void
.end method

.method constructor <init>(Lcom/android/bips/ipp/JobStatus;)V
    .locals 2

    .line 138
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 139
    new-instance v0, Lcom/android/bips/ipp/JobStatus;

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1}, Lcom/android/bips/ipp/JobStatus;-><init>(Lcom/android/bips/ipp/JobStatus;Lcom/android/bips/ipp/JobStatus-IA;)V

    iput-object v0, p0, Lcom/android/bips/ipp/JobStatus$Builder;->mPrototype:Lcom/android/bips/ipp/JobStatus;

    return-void
.end method


# virtual methods
.method addBlockedReason(Ljava/lang/String;)Lcom/android/bips/ipp/JobStatus$Builder;
    .locals 1

    .line 168
    iget-object v0, p0, Lcom/android/bips/ipp/JobStatus$Builder;->mPrototype:Lcom/android/bips/ipp/JobStatus;

    invoke-static {v0}, Lcom/android/bips/ipp/JobStatus;->-$$Nest$fgetmBlockedReasons(Lcom/android/bips/ipp/JobStatus;)Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public build()Lcom/android/bips/ipp/JobStatus;
    .locals 2

    .line 173
    new-instance v0, Lcom/android/bips/ipp/JobStatus;

    iget-object p0, p0, Lcom/android/bips/ipp/JobStatus$Builder;->mPrototype:Lcom/android/bips/ipp/JobStatus;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/android/bips/ipp/JobStatus;-><init>(Lcom/android/bips/ipp/JobStatus;Lcom/android/bips/ipp/JobStatus-IA;)V

    return-object v0
.end method

.method clearBlockedReasons()Lcom/android/bips/ipp/JobStatus$Builder;
    .locals 1

    .line 163
    iget-object v0, p0, Lcom/android/bips/ipp/JobStatus$Builder;->mPrototype:Lcom/android/bips/ipp/JobStatus;

    invoke-static {v0}, Lcom/android/bips/ipp/JobStatus;->-$$Nest$fgetmBlockedReasons(Lcom/android/bips/ipp/JobStatus;)Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    return-object p0
.end method

.method setCertificate([B)Lcom/android/bips/ipp/JobStatus$Builder;
    .locals 1

    .line 158
    iget-object v0, p0, Lcom/android/bips/ipp/JobStatus$Builder;->mPrototype:Lcom/android/bips/ipp/JobStatus;

    invoke-static {v0, p1}, Lcom/android/bips/ipp/JobStatus;->-$$Nest$fputmCertificate(Lcom/android/bips/ipp/JobStatus;[B)V

    return-object p0
.end method

.method public setId(I)Lcom/android/bips/ipp/JobStatus$Builder;
    .locals 1

    .line 143
    iget-object v0, p0, Lcom/android/bips/ipp/JobStatus$Builder;->mPrototype:Lcom/android/bips/ipp/JobStatus;

    invoke-static {v0, p1}, Lcom/android/bips/ipp/JobStatus;->-$$Nest$fputmId(Lcom/android/bips/ipp/JobStatus;I)V

    return-object p0
.end method

.method setJobResult(Ljava/lang/String;)Lcom/android/bips/ipp/JobStatus$Builder;
    .locals 1

    .line 153
    iget-object v0, p0, Lcom/android/bips/ipp/JobStatus$Builder;->mPrototype:Lcom/android/bips/ipp/JobStatus;

    invoke-static {v0, p1}, Lcom/android/bips/ipp/JobStatus;->-$$Nest$fputmJobResult(Lcom/android/bips/ipp/JobStatus;Ljava/lang/String;)V

    return-object p0
.end method

.method setJobState(Ljava/lang/String;)Lcom/android/bips/ipp/JobStatus$Builder;
    .locals 1

    .line 148
    iget-object v0, p0, Lcom/android/bips/ipp/JobStatus$Builder;->mPrototype:Lcom/android/bips/ipp/JobStatus;

    invoke-static {v0, p1}, Lcom/android/bips/ipp/JobStatus;->-$$Nest$fputmJobState(Lcom/android/bips/ipp/JobStatus;Ljava/lang/String;)V

    return-object p0
.end method
