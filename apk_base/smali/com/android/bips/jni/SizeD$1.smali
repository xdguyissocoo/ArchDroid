.class Lcom/android/bips/jni/SizeD$1;
.super Ljava/lang/Object;
.source "SizeD.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# direct methods
.method constructor <init>()V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createFromParcel(Landroid/os/Parcel;)Lcom/android/bips/jni/SizeD;
    .locals 0

    .line 69
    new-instance p0, Lcom/android/bips/jni/SizeD;

    invoke-direct {p0, p1}, Lcom/android/bips/jni/SizeD;-><init>(Landroid/os/Parcel;)V

    return-object p0
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .locals 0

    .line 67
    invoke-virtual {p0, p1}, Lcom/android/bips/jni/SizeD$1;->createFromParcel(Landroid/os/Parcel;)Lcom/android/bips/jni/SizeD;

    move-result-object p0

    return-object p0
.end method

.method public newArray(I)[Lcom/android/bips/jni/SizeD;
    .locals 0

    .line 73
    new-array p0, p1, [Lcom/android/bips/jni/SizeD;

    return-object p0
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .locals 0

    .line 67
    invoke-virtual {p0, p1}, Lcom/android/bips/jni/SizeD$1;->newArray(I)[Lcom/android/bips/jni/SizeD;

    move-result-object p0

    return-object p0
.end method
