.class public final enum Lcom/android/bips/P2pPermissionManager$State;
.super Ljava/lang/Enum;
.source "P2pPermissionManager.java"


# static fields
.field private static final synthetic $VALUES:[Lcom/android/bips/P2pPermissionManager$State;

.field public static final enum ALLOWED:Lcom/android/bips/P2pPermissionManager$State;

.field public static final enum DENIED:Lcom/android/bips/P2pPermissionManager$State;

.field public static final enum DISABLED:Lcom/android/bips/P2pPermissionManager$State;

.field public static final enum TEMPORARILY_DISABLED:Lcom/android/bips/P2pPermissionManager$State;


# direct methods
.method private static synthetic $values()[Lcom/android/bips/P2pPermissionManager$State;
    .locals 4

    .line 306
    sget-object v0, Lcom/android/bips/P2pPermissionManager$State;->DENIED:Lcom/android/bips/P2pPermissionManager$State;

    sget-object v1, Lcom/android/bips/P2pPermissionManager$State;->TEMPORARILY_DISABLED:Lcom/android/bips/P2pPermissionManager$State;

    sget-object v2, Lcom/android/bips/P2pPermissionManager$State;->DISABLED:Lcom/android/bips/P2pPermissionManager$State;

    sget-object v3, Lcom/android/bips/P2pPermissionManager$State;->ALLOWED:Lcom/android/bips/P2pPermissionManager$State;

    filled-new-array {v0, v1, v2, v3}, [Lcom/android/bips/P2pPermissionManager$State;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 308
    new-instance v0, Lcom/android/bips/P2pPermissionManager$State;

    const-string v1, "DENIED"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/android/bips/P2pPermissionManager$State;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/bips/P2pPermissionManager$State;->DENIED:Lcom/android/bips/P2pPermissionManager$State;

    .line 310
    new-instance v0, Lcom/android/bips/P2pPermissionManager$State;

    const-string v1, "TEMPORARILY_DISABLED"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/android/bips/P2pPermissionManager$State;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/bips/P2pPermissionManager$State;->TEMPORARILY_DISABLED:Lcom/android/bips/P2pPermissionManager$State;

    .line 312
    new-instance v0, Lcom/android/bips/P2pPermissionManager$State;

    const-string v1, "DISABLED"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/android/bips/P2pPermissionManager$State;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/bips/P2pPermissionManager$State;->DISABLED:Lcom/android/bips/P2pPermissionManager$State;

    .line 314
    new-instance v0, Lcom/android/bips/P2pPermissionManager$State;

    const-string v1, "ALLOWED"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/android/bips/P2pPermissionManager$State;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/bips/P2pPermissionManager$State;->ALLOWED:Lcom/android/bips/P2pPermissionManager$State;

    .line 306
    invoke-static {}, Lcom/android/bips/P2pPermissionManager$State;->$values()[Lcom/android/bips/P2pPermissionManager$State;

    move-result-object v0

    sput-object v0, Lcom/android/bips/P2pPermissionManager$State;->$VALUES:[Lcom/android/bips/P2pPermissionManager$State;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0

    .line 306
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/android/bips/P2pPermissionManager$State;
    .locals 1

    .line 306
    const-class v0, Lcom/android/bips/P2pPermissionManager$State;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/android/bips/P2pPermissionManager$State;

    return-object p0
.end method

.method public static values()[Lcom/android/bips/P2pPermissionManager$State;
    .locals 1

    .line 306
    sget-object v0, Lcom/android/bips/P2pPermissionManager$State;->$VALUES:[Lcom/android/bips/P2pPermissionManager$State;

    invoke-virtual {v0}, [Lcom/android/bips/P2pPermissionManager$State;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/android/bips/P2pPermissionManager$State;

    return-object v0
.end method


# virtual methods
.method public isTerminal()Z
    .locals 1

    .line 318
    sget-object v0, Lcom/android/bips/P2pPermissionManager$State;->DENIED:Lcom/android/bips/P2pPermissionManager$State;

    if-eq p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method
