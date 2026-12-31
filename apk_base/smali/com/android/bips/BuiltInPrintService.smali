.class public Lcom/android/bips/BuiltInPrintService;
.super Landroid/printservice/PrintService;
.source "BuiltInPrintService.java"


# static fields
.field private static final ACTION_CERTIFICATE_ACCEPT:Ljava/lang/String;

.field private static final ACTION_CERTIFICATE_REJECT:Ljava/lang/String;

.field public static final ACTION_P2P_DISABLE:Ljava/lang/String;

.field public static final ACTION_P2P_PERMISSION_CANCEL:Ljava/lang/String;

.field private static final TAG:Ljava/lang/String;

.field private static final TAG_CERTIFICATE_REQUEST:Ljava/lang/String;

.field private static sInstance:Ljava/lang/ref/WeakReference;


# instance fields
.field private mAllDiscovery:Lcom/android/bips/discovery/MultiDiscovery;

.field private mBackend:Lcom/android/bips/ipp/Backend;

.field private mCapabilitiesCache:Lcom/android/bips/ipp/CapabilitiesCache;

.field private mCertificateStore:Lcom/android/bips/ipp/CertificateStore;

.field private mJobQueue:Lcom/android/bips/JobQueue;

.field private mMainHandler:Landroid/os/Handler;

.field private mManualDiscovery:Lcom/android/bips/discovery/ManualDiscovery;

.field private mMdnsDiscovery:Lcom/android/bips/discovery/Discovery;

.field private mNsdResolveQueue:Lcom/android/bips/discovery/NsdResolveQueue;

.field private mP2pDiscovery:Lcom/android/bips/discovery/P2pDiscovery;

.field private mP2pMonitor:Lcom/android/bips/p2p/P2pMonitor;

.field private mP2pPermissionManager:Lcom/android/bips/P2pPermissionManager;

.field private mWifiLock:Landroid/net/wifi/WifiManager$WifiLock;


# direct methods
.method public static synthetic $r8$lambda$uwJb0X8-_aI7UsoYky9pcm0c4JY(Lcom/android/bips/BuiltInPrintService;Ljava/lang/Runnable;)V
    .locals 0

    .line 0
    invoke-direct {p0, p1}, Lcom/android/bips/BuiltInPrintService;->lambda$delay$0(Ljava/lang/Runnable;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 2

    .line 58
    const-class v0, Lcom/android/bips/BuiltInPrintService;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/bips/BuiltInPrintService;->TAG:Ljava/lang/String;

    .line 63
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-class v1, Lcom/android/bips/BuiltInPrintService;

    .line 64
    invoke-virtual {v1}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ".CERTIFICATE_REQUEST"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/bips/BuiltInPrintService;->TAG_CERTIFICATE_REQUEST:Ljava/lang/String;

    .line 65
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-class v1, Lcom/android/bips/BuiltInPrintService;

    .line 66
    invoke-virtual {v1}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ".CERTIFICATE_ACCEPT"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/bips/BuiltInPrintService;->ACTION_CERTIFICATE_ACCEPT:Ljava/lang/String;

    .line 67
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-class v1, Lcom/android/bips/BuiltInPrintService;

    .line 68
    invoke-virtual {v1}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ".CERTIFICATE_REJECT"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/bips/BuiltInPrintService;->ACTION_CERTIFICATE_REJECT:Ljava/lang/String;

    .line 69
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-class v1, Lcom/android/bips/BuiltInPrintService;

    .line 70
    invoke-virtual {v1}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ".P2P_PERMISSION_CANCEL"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/bips/BuiltInPrintService;->ACTION_P2P_PERMISSION_CANCEL:Ljava/lang/String;

    .line 71
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-class v1, Lcom/android/bips/BuiltInPrintService;

    .line 72
    invoke-virtual {v1}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ".ACTION_P2P_DISABLE"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/bips/BuiltInPrintService;->ACTION_P2P_DISABLE:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 57
    invoke-direct {p0}, Landroid/printservice/PrintService;-><init>()V

    return-void
.end method

.method private createNotificationChannel()V
    .locals 4

    .line 294
    new-instance v0, Landroid/app/NotificationChannel;

    const v1, 0x7f08003b

    .line 295
    invoke-virtual {p0, v1}, Landroid/printservice/PrintService;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x4

    const-string v3, "security"

    invoke-direct {v0, v3, v1, v2}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    .line 297
    const-string v1, "notification"

    invoke-virtual {p0, v1}, Landroid/printservice/PrintService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/NotificationManager;

    .line 299
    invoke-virtual {p0, v0}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    return-void
.end method

.method public static getInstance()Lcom/android/bips/BuiltInPrintService;
    .locals 1

    .line 100
    sget-object v0, Lcom/android/bips/BuiltInPrintService;->sInstance:Ljava/lang/ref/WeakReference;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/bips/BuiltInPrintService;

    :goto_0
    return-object v0
.end method

.method private synthetic lambda$delay$0(Ljava/lang/Runnable;)V
    .locals 0

    .line 257
    iget-object p0, p0, Lcom/android/bips/BuiltInPrintService;->mMainHandler:Landroid/os/Handler;

    invoke-virtual {p0, p1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    return-void
.end method


# virtual methods
.method public delay(ILjava/lang/Runnable;)Lcom/android/bips/DelayedAction;
    .locals 3

    .line 256
    iget-object v0, p0, Lcom/android/bips/BuiltInPrintService;->mMainHandler:Landroid/os/Handler;

    int-to-long v1, p1

    invoke-virtual {v0, p2, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 257
    new-instance p1, Lcom/android/bips/BuiltInPrintService$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0, p2}, Lcom/android/bips/BuiltInPrintService$$ExternalSyntheticLambda0;-><init>(Lcom/android/bips/BuiltInPrintService;Ljava/lang/Runnable;)V

    return-object p1
.end method

.method public getCapabilitiesCache()Lcom/android/bips/ipp/CapabilitiesCache;
    .locals 0

    .line 237
    iget-object p0, p0, Lcom/android/bips/BuiltInPrintService;->mCapabilitiesCache:Lcom/android/bips/ipp/CapabilitiesCache;

    return-object p0
.end method

.method public getCertificateStore()Lcom/android/bips/ipp/CertificateStore;
    .locals 0

    .line 244
    iget-object p0, p0, Lcom/android/bips/BuiltInPrintService;->mCertificateStore:Lcom/android/bips/ipp/CertificateStore;

    return-object p0
.end method

.method public getDescription(Lcom/android/bips/discovery/DiscoveredPrinter;)Ljava/lang/String;
    .locals 2

    .line 264
    invoke-static {p1}, Lcom/android/bips/p2p/P2pUtils;->isP2p(Lcom/android/bips/discovery/DiscoveredPrinter;)Z

    move-result v0

    if-nez v0, :cond_2

    invoke-static {p0, p1}, Lcom/android/bips/p2p/P2pUtils;->isOnConnectedInterface(Lcom/android/bips/BuiltInPrintService;Lcom/android/bips/discovery/DiscoveredPrinter;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 268
    :cond_0
    invoke-virtual {p1}, Lcom/android/bips/discovery/DiscoveredPrinter;->getHost()Ljava/lang/String;

    move-result-object v0

    .line 269
    iget-object v1, p1, Lcom/android/bips/discovery/DiscoveredPrinter;->location:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 270
    iget-object p1, p1, Lcom/android/bips/discovery/DiscoveredPrinter;->location:Ljava/lang/String;

    filled-new-array {v0, p1}, [Ljava/lang/Object;

    move-result-object p1

    const v0, 0x7f080027

    invoke-virtual {p0, v0, p1}, Landroid/printservice/PrintService;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    return-object v0

    :cond_2
    :goto_0
    const p1, 0x7f080040

    .line 265
    invoke-virtual {p0, p1}, Landroid/printservice/PrintService;->getString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getDiscovery()Lcom/android/bips/discovery/Discovery;
    .locals 0

    .line 181
    iget-object p0, p0, Lcom/android/bips/BuiltInPrintService;->mAllDiscovery:Lcom/android/bips/discovery/MultiDiscovery;

    return-object p0
.end method

.method public getMainHandler()Landroid/os/Handler;
    .locals 0

    .line 251
    iget-object p0, p0, Lcom/android/bips/BuiltInPrintService;->mMainHandler:Landroid/os/Handler;

    return-object p0
.end method

.method public getManualDiscovery()Lcom/android/bips/discovery/ManualDiscovery;
    .locals 0

    .line 195
    iget-object p0, p0, Lcom/android/bips/BuiltInPrintService;->mManualDiscovery:Lcom/android/bips/discovery/ManualDiscovery;

    return-object p0
.end method

.method public getMdnsDiscovery()Lcom/android/bips/discovery/Discovery;
    .locals 0

    .line 188
    iget-object p0, p0, Lcom/android/bips/BuiltInPrintService;->mMdnsDiscovery:Lcom/android/bips/discovery/Discovery;

    return-object p0
.end method

.method public getNsdResolveQueue()Lcom/android/bips/discovery/NsdResolveQueue;
    .locals 0

    .line 216
    iget-object p0, p0, Lcom/android/bips/BuiltInPrintService;->mNsdResolveQueue:Lcom/android/bips/discovery/NsdResolveQueue;

    return-object p0
.end method

.method public getP2pDiscovery()Lcom/android/bips/discovery/P2pDiscovery;
    .locals 0

    .line 202
    iget-object p0, p0, Lcom/android/bips/BuiltInPrintService;->mP2pDiscovery:Lcom/android/bips/discovery/P2pDiscovery;

    return-object p0
.end method

.method public getP2pMonitor()Lcom/android/bips/p2p/P2pMonitor;
    .locals 0

    .line 209
    iget-object p0, p0, Lcom/android/bips/BuiltInPrintService;->mP2pMonitor:Lcom/android/bips/p2p/P2pMonitor;

    return-object p0
.end method

.method public getP2pPermissionManager()Lcom/android/bips/P2pPermissionManager;
    .locals 0

    .line 223
    iget-object p0, p0, Lcom/android/bips/BuiltInPrintService;->mP2pPermissionManager:Lcom/android/bips/P2pPermissionManager;

    return-object p0
.end method

.method public lockWifi()V
    .locals 1

    .line 278
    iget-object v0, p0, Lcom/android/bips/BuiltInPrintService;->mWifiLock:Landroid/net/wifi/WifiManager$WifiLock;

    invoke-virtual {v0}, Landroid/net/wifi/WifiManager$WifiLock;->isHeld()Z

    move-result v0

    if-nez v0, :cond_0

    .line 279
    iget-object p0, p0, Lcom/android/bips/BuiltInPrintService;->mWifiLock:Landroid/net/wifi/WifiManager$WifiLock;

    invoke-virtual {p0}, Landroid/net/wifi/WifiManager$WifiLock;->acquire()V

    :cond_0
    return-void
.end method

.method notifyCertificateChange(Ljava/lang/String;Landroid/print/PrinterId;Ljava/lang/String;[B)V
    .locals 10

    if-nez p4, :cond_0

    const v0, 0x7f080022

    .line 311
    invoke-virtual {p0, v0}, Landroid/printservice/PrintService;->getString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const v0, 0x7f08000d

    .line 313
    invoke-virtual {p0, v0}, Landroid/printservice/PrintService;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 316
    :goto_0
    new-instance v1, Landroid/content/Intent;

    const-class v2, Lcom/android/bips/BuiltInPrintService;

    invoke-direct {v1, p0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    sget-object v2, Lcom/android/bips/BuiltInPrintService;->ACTION_CERTIFICATE_REJECT:Ljava/lang/String;

    .line 317
    invoke-virtual {v1, v2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    .line 318
    const-string v2, "printer-id"

    invoke-virtual {v1, v2, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    move-result-object v1

    const/16 v3, 0x3e8

    const/high16 v4, 0xc000000

    .line 319
    invoke-static {p0, v3, v1, v4}, Landroid/app/PendingIntent;->getService(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v5

    .line 321
    new-instance v6, Landroid/app/Notification$Action$Builder;

    const v7, 0x7f04000b

    .line 322
    invoke-static {p0, v7}, Landroid/graphics/drawable/Icon;->createWithResource(Landroid/content/Context;I)Landroid/graphics/drawable/Icon;

    move-result-object v8

    const v9, 0x7f080037

    .line 323
    invoke-virtual {p0, v9}, Landroid/printservice/PrintService;->getString(I)Ljava/lang/String;

    move-result-object v9

    invoke-direct {v6, v8, v9, v5}, Landroid/app/Notification$Action$Builder;-><init>(Landroid/graphics/drawable/Icon;Ljava/lang/CharSequence;Landroid/app/PendingIntent;)V

    invoke-virtual {v6}, Landroid/app/Notification$Action$Builder;->build()Landroid/app/Notification$Action;

    move-result-object v5

    const/high16 v6, 0x4000000

    .line 325
    invoke-static {p0, v3, v1, v6}, Landroid/app/PendingIntent;->getService(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v1

    .line 328
    new-instance v6, Landroid/content/Intent;

    const-class v8, Lcom/android/bips/BuiltInPrintService;

    invoke-direct {v6, p0, v8}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    sget-object v8, Lcom/android/bips/BuiltInPrintService;->ACTION_CERTIFICATE_ACCEPT:Ljava/lang/String;

    .line 329
    invoke-virtual {v6, v8}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v6

    const-string v8, "printer-uuid"

    .line 330
    invoke-virtual {v6, v8, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p3

    .line 331
    invoke-virtual {p3, v2, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    move-result-object p2

    if-eqz p4, :cond_1

    .line 333
    const-string p3, "certificate"

    invoke-virtual {p2, p3, p4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[B)Landroid/content/Intent;

    .line 335
    :cond_1
    invoke-static {p0, v3, p2, v4}, Landroid/app/PendingIntent;->getService(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p2

    .line 337
    new-instance p3, Landroid/app/Notification$Action$Builder;

    .line 338
    invoke-static {p0, v7}, Landroid/graphics/drawable/Icon;->createWithResource(Landroid/content/Context;I)Landroid/graphics/drawable/Icon;

    move-result-object p4

    const/high16 v2, 0x7f080000

    .line 339
    invoke-virtual {p0, v2}, Landroid/printservice/PrintService;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {p3, p4, v2, p2}, Landroid/app/Notification$Action$Builder;-><init>(Landroid/graphics/drawable/Icon;Ljava/lang/CharSequence;Landroid/app/PendingIntent;)V

    invoke-virtual {p3}, Landroid/app/Notification$Action$Builder;->build()Landroid/app/Notification$Action;

    move-result-object p2

    .line 341
    new-instance p3, Landroid/app/Notification$Builder;

    const-string p4, "security"

    invoke-direct {p3, p0, p4}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 342
    invoke-virtual {p3, p1}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 343
    invoke-virtual {p1, v7}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object p1

    new-instance p3, Landroid/app/Notification$BigTextStyle;

    invoke-direct {p3}, Landroid/app/Notification$BigTextStyle;-><init>()V

    .line 344
    invoke-virtual {p3, v0}, Landroid/app/Notification$BigTextStyle;->bigText(Ljava/lang/CharSequence;)Landroid/app/Notification$BigTextStyle;

    move-result-object p3

    invoke-virtual {p1, p3}, Landroid/app/Notification$Builder;->setStyle(Landroid/app/Notification$Style;)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 345
    invoke-virtual {p1, v0}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object p1

    const/4 p3, 0x1

    .line 346
    invoke-virtual {p1, p3}, Landroid/app/Notification$Builder;->setAutoCancel(Z)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 347
    invoke-virtual {p1, v5}, Landroid/app/Notification$Builder;->addAction(Landroid/app/Notification$Action;)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 348
    invoke-virtual {p1, p2}, Landroid/app/Notification$Builder;->addAction(Landroid/app/Notification$Action;)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 349
    invoke-virtual {p1, v1}, Landroid/app/Notification$Builder;->setDeleteIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 350
    invoke-virtual {p1}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object p1

    .line 352
    const-string p2, "notification"

    invoke-virtual {p0, p2}, Landroid/printservice/PrintService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/NotificationManager;

    .line 354
    sget-object p2, Lcom/android/bips/BuiltInPrintService;->TAG_CERTIFICATE_REQUEST:Ljava/lang/String;

    invoke-virtual {p0, p2, v3, p1}, Landroid/app/NotificationManager;->notify(Ljava/lang/String;ILandroid/app/Notification;)V

    return-void
.end method

.method public onCreate()V
    .locals 7

    .line 113
    invoke-super {p0}, Landroid/printservice/PrintService;->onCreate()V

    .line 114
    invoke-direct {p0}, Lcom/android/bips/BuiltInPrintService;->createNotificationChannel()V

    .line 115
    new-instance v0, Lcom/android/bips/P2pPermissionManager;

    invoke-direct {v0, p0}, Lcom/android/bips/P2pPermissionManager;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/android/bips/BuiltInPrintService;->mP2pPermissionManager:Lcom/android/bips/P2pPermissionManager;

    .line 116
    invoke-virtual {v0}, Lcom/android/bips/P2pPermissionManager;->reset()V

    .line 118
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/android/bips/BuiltInPrintService;->sInstance:Ljava/lang/ref/WeakReference;

    .line 119
    new-instance v0, Lcom/android/bips/ipp/Backend;

    invoke-direct {v0, p0}, Lcom/android/bips/ipp/Backend;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/android/bips/BuiltInPrintService;->mBackend:Lcom/android/bips/ipp/Backend;

    .line 120
    new-instance v0, Lcom/android/bips/ipp/CertificateStore;

    invoke-direct {v0, p0}, Lcom/android/bips/ipp/CertificateStore;-><init>(Lcom/android/bips/BuiltInPrintService;)V

    iput-object v0, p0, Lcom/android/bips/BuiltInPrintService;->mCertificateStore:Lcom/android/bips/ipp/CertificateStore;

    .line 121
    new-instance v0, Lcom/android/bips/ipp/CapabilitiesCache;

    iget-object v1, p0, Lcom/android/bips/BuiltInPrintService;->mBackend:Lcom/android/bips/ipp/Backend;

    const/4 v2, 0x3

    invoke-direct {v0, p0, v1, v2}, Lcom/android/bips/ipp/CapabilitiesCache;-><init>(Lcom/android/bips/BuiltInPrintService;Lcom/android/bips/ipp/Backend;I)V

    iput-object v0, p0, Lcom/android/bips/BuiltInPrintService;->mCapabilitiesCache:Lcom/android/bips/ipp/CapabilitiesCache;

    .line 123
    new-instance v0, Lcom/android/bips/p2p/P2pMonitor;

    invoke-direct {v0, p0}, Lcom/android/bips/p2p/P2pMonitor;-><init>(Lcom/android/bips/BuiltInPrintService;)V

    iput-object v0, p0, Lcom/android/bips/BuiltInPrintService;->mP2pMonitor:Lcom/android/bips/p2p/P2pMonitor;

    .line 125
    const-string v0, "servicediscovery"

    invoke-virtual {p0, v0}, Landroid/printservice/PrintService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/nsd/NsdManager;

    .line 126
    new-instance v1, Lcom/android/bips/discovery/NsdResolveQueue;

    invoke-direct {v1, p0, v0}, Lcom/android/bips/discovery/NsdResolveQueue;-><init>(Landroid/content/Context;Landroid/net/nsd/NsdManager;)V

    iput-object v1, p0, Lcom/android/bips/BuiltInPrintService;->mNsdResolveQueue:Lcom/android/bips/discovery/NsdResolveQueue;

    .line 129
    new-instance v0, Lcom/android/bips/discovery/MdnsDiscovery;

    const-string v1, "ipp"

    invoke-direct {v0, p0, v1}, Lcom/android/bips/discovery/MdnsDiscovery;-><init>(Lcom/android/bips/BuiltInPrintService;Ljava/lang/String;)V

    .line 130
    new-instance v1, Lcom/android/bips/discovery/MdnsDiscovery;

    const-string v2, "ipps"

    invoke-direct {v1, p0, v2}, Lcom/android/bips/discovery/MdnsDiscovery;-><init>(Lcom/android/bips/BuiltInPrintService;Ljava/lang/String;)V

    .line 131
    new-instance v2, Lcom/android/bips/discovery/MultiDiscovery;

    new-instance v3, Lcom/android/bips/discovery/DelayedDiscovery;

    const/16 v4, 0x96

    const/4 v5, 0x0

    invoke-direct {v3, v1, v5, v4}, Lcom/android/bips/discovery/DelayedDiscovery;-><init>(Lcom/android/bips/discovery/Discovery;II)V

    filled-new-array {v3}, [Lcom/android/bips/discovery/Discovery;

    move-result-object v1

    invoke-direct {v2, v0, v1}, Lcom/android/bips/discovery/MultiDiscovery;-><init>(Lcom/android/bips/discovery/Discovery;[Lcom/android/bips/discovery/Discovery;)V

    iput-object v2, p0, Lcom/android/bips/BuiltInPrintService;->mMdnsDiscovery:Lcom/android/bips/discovery/Discovery;

    .line 133
    new-instance v0, Lcom/android/bips/discovery/P2pDiscovery;

    invoke-direct {v0, p0}, Lcom/android/bips/discovery/P2pDiscovery;-><init>(Lcom/android/bips/BuiltInPrintService;)V

    iput-object v0, p0, Lcom/android/bips/BuiltInPrintService;->mP2pDiscovery:Lcom/android/bips/discovery/P2pDiscovery;

    .line 134
    new-instance v0, Lcom/android/bips/discovery/ManualDiscovery;

    invoke-direct {v0, p0}, Lcom/android/bips/discovery/ManualDiscovery;-><init>(Lcom/android/bips/BuiltInPrintService;)V

    iput-object v0, p0, Lcom/android/bips/BuiltInPrintService;->mManualDiscovery:Lcom/android/bips/discovery/ManualDiscovery;

    .line 137
    new-instance v0, Lcom/android/bips/discovery/MultiDiscovery;

    iget-object v1, p0, Lcom/android/bips/BuiltInPrintService;->mMdnsDiscovery:Lcom/android/bips/discovery/Discovery;

    iget-object v2, p0, Lcom/android/bips/BuiltInPrintService;->mManualDiscovery:Lcom/android/bips/discovery/ManualDiscovery;

    new-instance v3, Lcom/android/bips/discovery/DelayedDiscovery;

    iget-object v4, p0, Lcom/android/bips/BuiltInPrintService;->mP2pDiscovery:Lcom/android/bips/discovery/P2pDiscovery;

    const/16 v6, 0x3e8

    invoke-direct {v3, v4, v6, v5}, Lcom/android/bips/discovery/DelayedDiscovery;-><init>(Lcom/android/bips/discovery/Discovery;II)V

    filled-new-array {v2, v3}, [Lcom/android/bips/discovery/Discovery;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lcom/android/bips/discovery/MultiDiscovery;-><init>(Lcom/android/bips/discovery/Discovery;[Lcom/android/bips/discovery/Discovery;)V

    iput-object v0, p0, Lcom/android/bips/BuiltInPrintService;->mAllDiscovery:Lcom/android/bips/discovery/MultiDiscovery;

    .line 140
    new-instance v0, Lcom/android/bips/JobQueue;

    invoke-direct {v0}, Lcom/android/bips/JobQueue;-><init>()V

    iput-object v0, p0, Lcom/android/bips/BuiltInPrintService;->mJobQueue:Lcom/android/bips/JobQueue;

    .line 141
    new-instance v0, Landroid/os/Handler;

    invoke-virtual {p0}, Landroid/printservice/PrintService;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/android/bips/BuiltInPrintService;->mMainHandler:Landroid/os/Handler;

    .line 142
    const-string v0, "wifi"

    invoke-virtual {p0, v0}, Landroid/printservice/PrintService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/WifiManager;

    const/4 v1, 0x1

    .line 143
    sget-object v2, Lcom/android/bips/BuiltInPrintService;->TAG:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/net/wifi/WifiManager;->createWifiLock(ILjava/lang/String;)Landroid/net/wifi/WifiManager$WifiLock;

    move-result-object v0

    iput-object v0, p0, Lcom/android/bips/BuiltInPrintService;->mWifiLock:Landroid/net/wifi/WifiManager$WifiLock;

    return-void
.end method

.method protected onCreatePrinterDiscoverySession()Landroid/printservice/PrinterDiscoverySession;
    .locals 1

    .line 162
    new-instance v0, Lcom/android/bips/LocalDiscoverySession;

    invoke-direct {v0, p0}, Lcom/android/bips/LocalDiscoverySession;-><init>(Lcom/android/bips/BuiltInPrintService;)V

    return-object v0
.end method

.method public onDestroy()V
    .locals 2

    .line 149
    iget-object v0, p0, Lcom/android/bips/BuiltInPrintService;->mP2pPermissionManager:Lcom/android/bips/P2pPermissionManager;

    invoke-virtual {v0}, Lcom/android/bips/P2pPermissionManager;->closeNotification()V

    .line 150
    iget-object v0, p0, Lcom/android/bips/BuiltInPrintService;->mCapabilitiesCache:Lcom/android/bips/ipp/CapabilitiesCache;

    invoke-virtual {v0}, Lcom/android/bips/ipp/CapabilitiesCache;->close()V

    .line 151
    iget-object v0, p0, Lcom/android/bips/BuiltInPrintService;->mP2pMonitor:Lcom/android/bips/p2p/P2pMonitor;

    invoke-virtual {v0}, Lcom/android/bips/p2p/P2pMonitor;->stopAll()V

    .line 152
    iget-object v0, p0, Lcom/android/bips/BuiltInPrintService;->mBackend:Lcom/android/bips/ipp/Backend;

    invoke-virtual {v0}, Lcom/android/bips/ipp/Backend;->close()V

    .line 153
    invoke-virtual {p0}, Lcom/android/bips/BuiltInPrintService;->unlockWifi()V

    const/4 v0, 0x0

    .line 154
    sput-object v0, Lcom/android/bips/BuiltInPrintService;->sInstance:Ljava/lang/ref/WeakReference;

    .line 155
    iget-object v1, p0, Lcom/android/bips/BuiltInPrintService;->mMainHandler:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 156
    invoke-super {p0}, Landroid/printservice/PrintService;->onDestroy()V

    return-void
.end method

.method protected onPrintJobQueued(Landroid/printservice/PrintJob;)V
    .locals 3

    .line 168
    iget-object v0, p0, Lcom/android/bips/BuiltInPrintService;->mJobQueue:Lcom/android/bips/JobQueue;

    new-instance v1, Lcom/android/bips/LocalPrintJob;

    iget-object v2, p0, Lcom/android/bips/BuiltInPrintService;->mBackend:Lcom/android/bips/ipp/Backend;

    invoke-direct {v1, p0, v2, p1}, Lcom/android/bips/LocalPrintJob;-><init>(Lcom/android/bips/BuiltInPrintService;Lcom/android/bips/ipp/Backend;Landroid/printservice/PrintJob;)V

    invoke-virtual {v0, v1}, Lcom/android/bips/JobQueue;->print(Lcom/android/bips/LocalPrintJob;)V

    return-void
.end method

.method protected onRequestCancelPrintJob(Landroid/printservice/PrintJob;)V
    .locals 0

    .line 174
    iget-object p0, p0, Lcom/android/bips/BuiltInPrintService;->mJobQueue:Lcom/android/bips/JobQueue;

    invoke-virtual {p1}, Landroid/printservice/PrintJob;->getId()Landroid/print/PrintJobId;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/bips/JobQueue;->cancel(Landroid/print/PrintJobId;)V

    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .locals 3

    .line 360
    const-string p2, "notification"

    invoke-virtual {p0, p2}, Landroid/printservice/PrintService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/app/NotificationManager;

    .line 362
    sget-object p3, Lcom/android/bips/BuiltInPrintService;->ACTION_CERTIFICATE_ACCEPT:Ljava/lang/String;

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p3

    const/16 v0, 0x3e8

    const-string v1, "printer-id"

    if-eqz p3, :cond_1

    .line 363
    const-string p3, "certificate"

    invoke-virtual {p1, p3}, Landroid/content/Intent;->getByteArrayExtra(Ljava/lang/String;)[B

    move-result-object p3

    .line 364
    invoke-virtual {p1, v1}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v1

    check-cast v1, Landroid/print/PrinterId;

    .line 365
    const-string v2, "printer-uuid"

    invoke-virtual {p1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p3, :cond_0

    .line 367
    iget-object v2, p0, Lcom/android/bips/BuiltInPrintService;->mCertificateStore:Lcom/android/bips/ipp/CertificateStore;

    invoke-virtual {v2, p1, p3}, Lcom/android/bips/ipp/CertificateStore;->put(Ljava/lang/String;[B)V

    goto :goto_0

    .line 369
    :cond_0
    iget-object p3, p0, Lcom/android/bips/BuiltInPrintService;->mCertificateStore:Lcom/android/bips/ipp/CertificateStore;

    invoke-virtual {p3, p1}, Lcom/android/bips/ipp/CertificateStore;->remove(Ljava/lang/String;)V

    .line 372
    :goto_0
    iget-object p0, p0, Lcom/android/bips/BuiltInPrintService;->mJobQueue:Lcom/android/bips/JobQueue;

    invoke-virtual {p0, v1}, Lcom/android/bips/JobQueue;->restart(Landroid/print/PrinterId;)V

    .line 373
    sget-object p0, Lcom/android/bips/BuiltInPrintService;->TAG_CERTIFICATE_REQUEST:Ljava/lang/String;

    invoke-virtual {p2, p0, v0}, Landroid/app/NotificationManager;->cancel(Ljava/lang/String;I)V

    goto :goto_1

    .line 374
    :cond_1
    sget-object p3, Lcom/android/bips/BuiltInPrintService;->ACTION_CERTIFICATE_REJECT:Ljava/lang/String;

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p3, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_2

    .line 376
    invoke-virtual {p1, v1}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Landroid/print/PrinterId;

    .line 377
    iget-object p0, p0, Lcom/android/bips/BuiltInPrintService;->mJobQueue:Lcom/android/bips/JobQueue;

    invoke-virtual {p0, p1}, Lcom/android/bips/JobQueue;->cancel(Landroid/print/PrinterId;)V

    .line 378
    sget-object p0, Lcom/android/bips/BuiltInPrintService;->TAG_CERTIFICATE_REQUEST:Ljava/lang/String;

    invoke-virtual {p2, p0, v0}, Landroid/app/NotificationManager;->cancel(Ljava/lang/String;I)V

    goto :goto_1

    .line 379
    :cond_2
    sget-object p2, Lcom/android/bips/BuiltInPrintService;->ACTION_P2P_PERMISSION_CANCEL:Ljava/lang/String;

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_3

    .line 381
    iget-object p0, p0, Lcom/android/bips/BuiltInPrintService;->mP2pPermissionManager:Lcom/android/bips/P2pPermissionManager;

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/android/bips/P2pPermissionManager;->applyPermissionChange(Z)V

    goto :goto_1

    .line 382
    :cond_3
    sget-object p2, Lcom/android/bips/BuiltInPrintService;->ACTION_P2P_DISABLE:Ljava/lang/String;

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 383
    iget-object p0, p0, Lcom/android/bips/BuiltInPrintService;->mP2pPermissionManager:Lcom/android/bips/P2pPermissionManager;

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lcom/android/bips/P2pPermissionManager;->applyPermissionChange(Z)V

    :cond_4
    :goto_1
    const/4 p0, 0x2

    return p0
.end method

.method public varargs receiveBroadcasts(Landroid/content/BroadcastReceiver;[Ljava/lang/String;)Lcom/android/bips/util/BroadcastMonitor;
    .locals 1

    .line 230
    new-instance v0, Lcom/android/bips/util/BroadcastMonitor;

    invoke-direct {v0, p0, p1, p2}, Lcom/android/bips/util/BroadcastMonitor;-><init>(Landroid/content/Context;Landroid/content/BroadcastReceiver;[Ljava/lang/String;)V

    return-object v0
.end method

.method public unlockWifi()V
    .locals 1

    .line 285
    iget-object v0, p0, Lcom/android/bips/BuiltInPrintService;->mWifiLock:Landroid/net/wifi/WifiManager$WifiLock;

    invoke-virtual {v0}, Landroid/net/wifi/WifiManager$WifiLock;->isHeld()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 286
    iget-object p0, p0, Lcom/android/bips/BuiltInPrintService;->mWifiLock:Landroid/net/wifi/WifiManager$WifiLock;

    invoke-virtual {p0}, Landroid/net/wifi/WifiManager$WifiLock;->release()V

    :cond_0
    return-void
.end method
