.class public Lcom/android/bips/ipp/JobStatus;
.super Ljava/lang/Object;
.source "JobStatus.java"


# static fields
.field private static final sBlockReasonsMap:Ljava/util/Map;


# instance fields
.field private final mBlockedReasons:Ljava/util/Set;

.field private mCertificate:[B

.field private mId:I

.field private mJobResult:Ljava/lang/String;

.field private mJobState:Ljava/lang/String;


# direct methods
.method static bridge synthetic -$$Nest$fgetmBlockedReasons(Lcom/android/bips/ipp/JobStatus;)Ljava/util/Set;
    .locals 0

    .line 0
    iget-object p0, p0, Lcom/android/bips/ipp/JobStatus;->mBlockedReasons:Ljava/util/Set;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmCertificate(Lcom/android/bips/ipp/JobStatus;[B)V
    .locals 0

    .line 0
    iput-object p1, p0, Lcom/android/bips/ipp/JobStatus;->mCertificate:[B

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmId(Lcom/android/bips/ipp/JobStatus;I)V
    .locals 0

    .line 0
    iput p1, p0, Lcom/android/bips/ipp/JobStatus;->mId:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmJobResult(Lcom/android/bips/ipp/JobStatus;Ljava/lang/String;)V
    .locals 0

    .line 0
    iput-object p1, p0, Lcom/android/bips/ipp/JobStatus;->mJobResult:Ljava/lang/String;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmJobState(Lcom/android/bips/ipp/JobStatus;Ljava/lang/String;)V
    .locals 0

    .line 0
    iput-object p1, p0, Lcom/android/bips/ipp/JobStatus;->mJobState:Ljava/lang/String;

    return-void
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 34
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/android/bips/ipp/JobStatus;->sBlockReasonsMap:Ljava/util/Map;

    const v1, 0x7f080028

    .line 38
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 37
    const-string v2, "cover-open"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const v1, 0x7f080029

    .line 39
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "jam"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const v1, 0x7f080030

    .line 41
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 40
    const-string v2, "input-media-supply-empty"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const v1, 0x7f080026

    .line 43
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 42
    const-string v2, "service-request"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const v1, 0x7f08002f

    .line 45
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 44
    const-string v2, "marker-ink-empty"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const v1, 0x7f080031

    .line 47
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 46
    const-string v2, "marker-toner-empty"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const v1, 0x7f08002a

    .line 49
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 48
    const-string v2, "marker-ink-almost-empty"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 50
    const-string v2, "marker-ink-really-low"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const v1, 0x7f08002b

    .line 53
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 52
    const-string v2, "marker-toner-almost-empty"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const v1, 0x7f080025

    .line 54
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "device-busy"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const v1, 0x7f08002e

    .line 55
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "device-offline"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const v1, 0x7f080024

    .line 57
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 56
    const-string v2, "bad-certificate"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 67
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 68
    iput v0, p0, Lcom/android/bips/ipp/JobStatus;->mId:I

    .line 69
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    iput-object v0, p0, Lcom/android/bips/ipp/JobStatus;->mBlockedReasons:Ljava/util/Set;

    return-void
.end method

.method private constructor <init>(Lcom/android/bips/ipp/JobStatus;)V
    .locals 1

    .line 73
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 74
    iget v0, p1, Lcom/android/bips/ipp/JobStatus;->mId:I

    iput v0, p0, Lcom/android/bips/ipp/JobStatus;->mId:I

    .line 75
    iget-object v0, p1, Lcom/android/bips/ipp/JobStatus;->mJobState:Ljava/lang/String;

    iput-object v0, p0, Lcom/android/bips/ipp/JobStatus;->mJobState:Ljava/lang/String;

    .line 76
    iget-object v0, p1, Lcom/android/bips/ipp/JobStatus;->mJobResult:Ljava/lang/String;

    iput-object v0, p0, Lcom/android/bips/ipp/JobStatus;->mJobResult:Ljava/lang/String;

    .line 77
    iget-object v0, p1, Lcom/android/bips/ipp/JobStatus;->mBlockedReasons:Ljava/util/Set;

    iput-object v0, p0, Lcom/android/bips/ipp/JobStatus;->mBlockedReasons:Ljava/util/Set;

    .line 78
    iget-object p1, p1, Lcom/android/bips/ipp/JobStatus;->mCertificate:[B

    iput-object p1, p0, Lcom/android/bips/ipp/JobStatus;->mCertificate:[B

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/bips/ipp/JobStatus;Lcom/android/bips/ipp/JobStatus-IA;)V
    .locals 0

    .line 0
    invoke-direct {p0, p1}, Lcom/android/bips/ipp/JobStatus;-><init>(Lcom/android/bips/ipp/JobStatus;)V

    return-void
.end method


# virtual methods
.method public getBlockedReasonId()I
    .locals 3

    .line 83
    iget-object p0, p0, Lcom/android/bips/ipp/JobStatus;->mBlockedReasons:Ljava/util/Set;

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 84
    sget-object v1, Lcom/android/bips/ipp/JobStatus;->sBlockReasonsMap:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 85
    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public getBlockedReasons()Ljava/util/Set;
    .locals 0

    .line 118
    iget-object p0, p0, Lcom/android/bips/ipp/JobStatus;->mBlockedReasons:Ljava/util/Set;

    return-object p0
.end method

.method public getCertificate()[B
    .locals 0

    .line 113
    iget-object p0, p0, Lcom/android/bips/ipp/JobStatus;->mCertificate:[B

    return-object p0
.end method

.method public getId()I
    .locals 0

    .line 103
    iget p0, p0, Lcom/android/bips/ipp/JobStatus;->mId:I

    return p0
.end method

.method public getJobResult()Ljava/lang/String;
    .locals 0

    .line 98
    iget-object p0, p0, Lcom/android/bips/ipp/JobStatus;->mJobResult:Ljava/lang/String;

    return-object p0
.end method

.method public getJobState()Ljava/lang/String;
    .locals 0

    .line 93
    iget-object p0, p0, Lcom/android/bips/ipp/JobStatus;->mJobState:Ljava/lang/String;

    return-object p0
.end method

.method isJobDone()Z
    .locals 0

    .line 108
    iget-object p0, p0, Lcom/android/bips/ipp/JobStatus;->mJobResult:Ljava/lang/String;

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 123
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "JobStatus{id="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/bips/ipp/JobStatus;->mId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", jobState="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/bips/ipp/JobStatus;->mJobState:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", jobResult="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/bips/ipp/JobStatus;->mJobResult:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", blockedReasons="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/bips/ipp/JobStatus;->mBlockedReasons:Ljava/util/Set;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", certificate="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/bips/ipp/JobStatus;->mCertificate:[B

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
