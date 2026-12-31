.class public Lcom/android/bips/jni/SizeD;
.super Ljava/lang/Object;
.source "SizeD.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;


# instance fields
.field private final mHeight:D

.field private final mWidth:D


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 67
    new-instance v0, Lcom/android/bips/jni/SizeD$1;

    invoke-direct {v0}, Lcom/android/bips/jni/SizeD$1;-><init>()V

    sput-object v0, Lcom/android/bips/jni/SizeD;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>(DD)V
    .locals 1

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    const-string v0, "width"

    invoke-direct {p0, v0, p1, p2}, Lcom/android/bips/jni/SizeD;->validate(Ljava/lang/String;D)V

    .line 32
    const-string v0, "height"

    invoke-direct {p0, v0, p3, p4}, Lcom/android/bips/jni/SizeD;->validate(Ljava/lang/String;D)V

    .line 33
    iput-wide p1, p0, Lcom/android/bips/jni/SizeD;->mWidth:D

    .line 34
    iput-wide p3, p0, Lcom/android/bips/jni/SizeD;->mHeight:D

    return-void
.end method

.method public constructor <init>(Landroid/os/Parcel;)V
    .locals 4

    .line 45
    invoke-virtual {p1}, Landroid/os/Parcel;->readDouble()D

    move-result-wide v0

    invoke-virtual {p1}, Landroid/os/Parcel;->readDouble()D

    move-result-wide v2

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/android/bips/jni/SizeD;-><init>(DD)V

    return-void
.end method

.method private validate(Ljava/lang/String;D)V
    .locals 2

    const-wide/16 v0, 0x0

    cmpg-double p0, p2, v0

    if-ltz p0, :cond_0

    .line 39
    invoke-static {p2, p3}, Ljava/lang/Double;->isFinite(D)Z

    move-result p0

    if-eqz p0, :cond_0

    return-void

    .line 40
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "invalid "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ": "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2, p3}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public describeContents()I
    .locals 0

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public getHeight()D
    .locals 2

    .line 53
    iget-wide v0, p0, Lcom/android/bips/jni/SizeD;->mHeight:D

    return-wide v0
.end method

.method public getWidth()D
    .locals 2

    .line 49
    iget-wide v0, p0, Lcom/android/bips/jni/SizeD;->mWidth:D

    return-wide v0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 2

    .line 63
    iget-wide v0, p0, Lcom/android/bips/jni/SizeD;->mWidth:D

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeDouble(D)V

    .line 64
    iget-wide v0, p0, Lcom/android/bips/jni/SizeD;->mHeight:D

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeDouble(D)V

    return-void
.end method
