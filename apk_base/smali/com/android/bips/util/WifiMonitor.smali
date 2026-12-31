.class public Lcom/android/bips/util/WifiMonitor;
.super Ljava/lang/Object;
.source "WifiMonitor.java"


# static fields
.field private static mIsRegister:Ljava/lang/Boolean;


# instance fields
.field private mBroadcasts:Lcom/android/bips/util/BroadcastMonitor;

.field private mConnected:Ljava/lang/Boolean;

.field private mListener:Lcom/android/bips/util/WifiMonitor$Listener;


# direct methods
.method static bridge synthetic -$$Nest$fgetmConnected(Lcom/android/bips/util/WifiMonitor;)Ljava/lang/Boolean;
    .locals 0

    .line 0
    iget-object p0, p0, Lcom/android/bips/util/WifiMonitor;->mConnected:Ljava/lang/Boolean;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmListener(Lcom/android/bips/util/WifiMonitor;)Lcom/android/bips/util/WifiMonitor$Listener;
    .locals 0

    .line 0
    iget-object p0, p0, Lcom/android/bips/util/WifiMonitor;->mListener:Lcom/android/bips/util/WifiMonitor$Listener;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmConnected(Lcom/android/bips/util/WifiMonitor;Ljava/lang/Boolean;)V
    .locals 0

    .line 0
    iput-object p1, p0, Lcom/android/bips/util/WifiMonitor;->mConnected:Ljava/lang/Boolean;

    return-void
.end method

.method static constructor <clinit>()V
    .locals 1

    .line 40
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    sput-object v0, Lcom/android/bips/util/WifiMonitor;->mIsRegister:Ljava/lang/Boolean;

    return-void
.end method

.method public constructor <init>(Lcom/android/bips/BuiltInPrintService;Lcom/android/bips/util/WifiMonitor$Listener;)V
    .locals 1

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 48
    const-string v0, "connectivity"

    .line 49
    invoke-virtual {p1, v0}, Landroid/printservice/PrintService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    if-nez v0, :cond_0

    return-void

    .line 54
    :cond_0
    iput-object p2, p0, Lcom/android/bips/util/WifiMonitor;->mListener:Lcom/android/bips/util/WifiMonitor$Listener;

    .line 55
    sget-object p2, Lcom/android/bips/util/WifiMonitor;->mIsRegister:Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    if-nez p2, :cond_1

    .line 56
    new-instance p2, Lcom/android/bips/util/WifiMonitor$1;

    invoke-direct {p2, p0, v0}, Lcom/android/bips/util/WifiMonitor$1;-><init>(Lcom/android/bips/util/WifiMonitor;Landroid/net/ConnectivityManager;)V

    const-string v0, "android.net.conn.CONNECTIVITY_CHANGE"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, p2, v0}, Lcom/android/bips/BuiltInPrintService;->receiveBroadcasts(Landroid/content/BroadcastReceiver;[Ljava/lang/String;)Lcom/android/bips/util/BroadcastMonitor;

    move-result-object p1

    iput-object p1, p0, Lcom/android/bips/util/WifiMonitor;->mBroadcasts:Lcom/android/bips/util/BroadcastMonitor;

    .line 71
    sget-object p0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    sput-object p0, Lcom/android/bips/util/WifiMonitor;->mIsRegister:Ljava/lang/Boolean;

    :cond_1
    return-void
.end method


# virtual methods
.method public close()V
    .locals 1

    .line 78
    sget-object v0, Lcom/android/bips/util/WifiMonitor;->mIsRegister:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/bips/util/WifiMonitor;->mBroadcasts:Lcom/android/bips/util/BroadcastMonitor;

    if-eqz v0, :cond_0

    .line 79
    invoke-virtual {v0}, Lcom/android/bips/util/BroadcastMonitor;->close()V

    .line 80
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    sput-object v0, Lcom/android/bips/util/WifiMonitor;->mIsRegister:Ljava/lang/Boolean;

    :cond_0
    const/4 v0, 0x0

    .line 82
    iput-object v0, p0, Lcom/android/bips/util/WifiMonitor;->mListener:Lcom/android/bips/util/WifiMonitor$Listener;

    return-void
.end method
