.class public Lcom/android/bips/P2pPermissionManager;
.super Ljava/lang/Object;
.source "P2pPermissionManager.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "com.android.bips.P2pPermissionManager"

.field private static final sFinishedRequest:Lcom/android/bips/P2pPermissionManager$P2pPermissionRequest;


# instance fields
.field private final mContext:Landroid/content/Context;

.field private final mNotificationManager:Landroid/app/NotificationManager;

.field private final mPrefs:Landroid/content/SharedPreferences;


# direct methods
.method public static synthetic $r8$lambda$IEzRWYVJZFwtWpw_yKVWTQ5KTiU()V
    .locals 0

    .line 0
    invoke-static {}, Lcom/android/bips/P2pPermissionManager;->lambda$static$0()V

    return-void
.end method

.method public static synthetic $r8$lambda$ROSMJG0kqDgd6Ji92E_5T73MUkc(Lcom/android/bips/P2pPermissionManager;Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V
    .locals 0

    .line 0
    invoke-direct {p0, p1}, Lcom/android/bips/P2pPermissionManager;->lambda$request$1(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    return-void
.end method

.method public static synthetic $r8$lambda$VUh_NaJCpaYNxfCRZ4l-Eqcto2s(Lcom/android/bips/P2pPermissionManager;ZLandroid/app/Activity;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/bips/P2pPermissionManager;->lambda$explain$2(ZLandroid/app/Activity;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmPrefs(Lcom/android/bips/P2pPermissionManager;)Landroid/content/SharedPreferences;
    .locals 0

    .line 0
    iget-object p0, p0, Lcom/android/bips/P2pPermissionManager;->mPrefs:Landroid/content/SharedPreferences;

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 1

    .line 58
    new-instance v0, Lcom/android/bips/P2pPermissionManager$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/android/bips/P2pPermissionManager$$ExternalSyntheticLambda0;-><init>()V

    sput-object v0, Lcom/android/bips/P2pPermissionManager;->sFinishedRequest:Lcom/android/bips/P2pPermissionManager$P2pPermissionRequest;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 64
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 65
    iput-object p1, p0, Lcom/android/bips/P2pPermissionManager;->mContext:Landroid/content/Context;

    .line 66
    sget-object v0, Lcom/android/bips/P2pPermissionManager;->TAG:Ljava/lang/String;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    iput-object v0, p0, Lcom/android/bips/P2pPermissionManager;->mPrefs:Landroid/content/SharedPreferences;

    .line 67
    const-class v0, Landroid/app/NotificationManager;

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/NotificationManager;

    iput-object p1, p0, Lcom/android/bips/P2pPermissionManager;->mNotificationManager:Landroid/app/NotificationManager;

    return-void
.end method

.method private explain(Landroid/app/Activity;Z)V
    .locals 3

    .line 188
    new-instance v0, Landroid/app/AlertDialog$Builder;

    const v1, 0x10302d2

    invoke-direct {v0, p1, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    iget-object v1, p0, Lcom/android/bips/P2pPermissionManager;->mContext:Landroid/content/Context;

    const v2, 0x7f080041

    .line 189
    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/android/bips/P2pPermissionManager$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0, p2, p1}, Lcom/android/bips/P2pPermissionManager$$ExternalSyntheticLambda2;-><init>(Lcom/android/bips/P2pPermissionManager;ZLandroid/app/Activity;)V

    const p0, 0x7f080017

    .line 190
    invoke-virtual {v0, p0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 197
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object p0

    .line 198
    invoke-static {p0}, Lcom/android/bips/util/DialogUtils;->adapterDialogCutOutMode(Landroid/app/Dialog;)V

    return-void
.end method

.method private hasP2pPermission()Z
    .locals 1

    .line 117
    iget-object p0, p0, Lcom/android/bips/P2pPermissionManager;->mContext:Landroid/content/Context;

    const-string v0, "android.permission.NEARBY_WIFI_DEVICES"

    invoke-virtual {p0, v0}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private synthetic lambda$explain$2(ZLandroid/app/Activity;Landroid/content/DialogInterface;I)V
    .locals 0

    if-eqz p1, :cond_0

    .line 192
    invoke-direct {p0, p2}, Lcom/android/bips/P2pPermissionManager;->request(Landroid/app/Activity;)V

    goto :goto_0

    .line 194
    :cond_0
    invoke-direct {p0, p2}, Lcom/android/bips/P2pPermissionManager;->redirectToSettings(Landroid/app/Activity;)V

    :goto_0
    return-void
.end method

.method private synthetic lambda$request$1(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V
    .locals 0

    .line 166
    invoke-virtual {p0}, Lcom/android/bips/P2pPermissionManager;->closeNotification()V

    .line 167
    iget-object p0, p0, Lcom/android/bips/P2pPermissionManager;->mPrefs:Landroid/content/SharedPreferences;

    invoke-interface {p0, p1}, Landroid/content/SharedPreferences;->unregisterOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    return-void
.end method

.method private static synthetic lambda$static$0()V
    .locals 0

    .line 0
    return-void
.end method

.method private listenForPreferenceChanges(Lcom/android/bips/P2pPermissionManager$P2pPermissionListener;)Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;
    .locals 1

    .line 204
    new-instance v0, Lcom/android/bips/P2pPermissionManager$1;

    invoke-direct {v0, p0, p1}, Lcom/android/bips/P2pPermissionManager$1;-><init>(Lcom/android/bips/P2pPermissionManager;Lcom/android/bips/P2pPermissionManager$P2pPermissionListener;)V

    .line 219
    iget-object p0, p0, Lcom/android/bips/P2pPermissionManager;->mPrefs:Landroid/content/SharedPreferences;

    invoke-interface {p0, v0}, Landroid/content/SharedPreferences;->registerOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    return-object v0
.end method

.method private redirectToSettings(Landroid/app/Activity;)V
    .locals 3

    .line 180
    new-instance p0, Landroid/content/Intent;

    .line 181
    invoke-virtual {p1}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    const-string v2, "package"

    invoke-static {v2, v0, v1}, Landroid/net/Uri;->fromParts(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    const-string v1, "android.settings.APPLICATION_DETAILS_SETTINGS"

    invoke-direct {p0, v1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    const/16 v0, 0x3e9

    .line 182
    invoke-virtual {p1, p0, v0}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method

.method private request(Landroid/app/Activity;)V
    .locals 1

    .line 175
    const-string p0, "android.permission.NEARBY_WIFI_DEVICES"

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0x3e8

    invoke-virtual {p1, p0, v0}, Landroid/app/Activity;->requestPermissions([Ljava/lang/String;I)V

    return-void
.end method

.method private showNotification()V
    .locals 12

    .line 228
    iget-object v0, p0, Lcom/android/bips/P2pPermissionManager;->mNotificationManager:Landroid/app/NotificationManager;

    new-instance v1, Landroid/app/NotificationChannel;

    iget-object v2, p0, Lcom/android/bips/P2pPermissionManager;->mContext:Landroid/content/Context;

    const v3, 0x7f080010

    .line 229
    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x4

    const-string v4, "connections"

    invoke-direct {v1, v4, v2, v3}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    .line 228
    invoke-virtual {v0, v1}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    .line 232
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/android/bips/P2pPermissionManager;->mContext:Landroid/content/Context;

    const-class v2, Lcom/android/bips/ui/AddPrintersActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const v1, 0x10008000

    .line 233
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 234
    const-string v1, "fix_p2p_permission"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 235
    iget-object v1, p0, Lcom/android/bips/P2pPermissionManager;->mContext:Landroid/content/Context;

    const/4 v3, 0x0

    const/high16 v5, 0xc000000

    invoke-static {v1, v3, v0, v5}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    .line 237
    new-instance v1, Landroid/app/Notification$Action$Builder;

    iget-object v3, p0, Lcom/android/bips/P2pPermissionManager;->mContext:Landroid/content/Context;

    const v6, 0x7f04000b

    .line 238
    invoke-static {v3, v6}, Landroid/graphics/drawable/Icon;->createWithResource(Landroid/content/Context;I)Landroid/graphics/drawable/Icon;

    move-result-object v3

    iget-object v7, p0, Lcom/android/bips/P2pPermissionManager;->mContext:Landroid/content/Context;

    const v8, 0x7f080017

    .line 239
    invoke-virtual {v7, v8}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v1, v3, v7, v0}, Landroid/app/Notification$Action$Builder;-><init>(Landroid/graphics/drawable/Icon;Ljava/lang/CharSequence;Landroid/app/PendingIntent;)V

    invoke-virtual {v1}, Landroid/app/Notification$Action$Builder;->build()Landroid/app/Notification$Action;

    move-result-object v1

    .line 241
    new-instance v3, Landroid/content/Intent;

    iget-object v7, p0, Lcom/android/bips/P2pPermissionManager;->mContext:Landroid/content/Context;

    const-class v8, Lcom/android/bips/BuiltInPrintService;

    invoke-direct {v3, v7, v8}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    sget-object v7, Lcom/android/bips/BuiltInPrintService;->ACTION_P2P_PERMISSION_CANCEL:Ljava/lang/String;

    .line 242
    invoke-virtual {v3, v7}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v3

    .line 243
    iget-object v7, p0, Lcom/android/bips/P2pPermissionManager;->mContext:Landroid/content/Context;

    const/16 v8, 0x3e9

    invoke-static {v7, v8, v3, v5}, Landroid/app/PendingIntent;->getService(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v3

    .line 247
    new-instance v7, Landroid/content/Intent;

    iget-object v9, p0, Lcom/android/bips/P2pPermissionManager;->mContext:Landroid/content/Context;

    const-class v10, Lcom/android/bips/BuiltInPrintService;

    invoke-direct {v7, v9, v10}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    sget-object v9, Lcom/android/bips/BuiltInPrintService;->ACTION_P2P_DISABLE:Ljava/lang/String;

    .line 248
    invoke-virtual {v7, v9}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v7

    .line 249
    iget-object v9, p0, Lcom/android/bips/P2pPermissionManager;->mContext:Landroid/content/Context;

    invoke-static {v9, v8, v7, v5}, Landroid/app/PendingIntent;->getService(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v5

    .line 252
    new-instance v7, Landroid/app/Notification$Action$Builder;

    iget-object v9, p0, Lcom/android/bips/P2pPermissionManager;->mContext:Landroid/content/Context;

    .line 253
    invoke-static {v9, v6}, Landroid/graphics/drawable/Icon;->createWithResource(Landroid/content/Context;I)Landroid/graphics/drawable/Icon;

    move-result-object v9

    iget-object v10, p0, Lcom/android/bips/P2pPermissionManager;->mContext:Landroid/content/Context;

    const v11, 0x7f080013

    .line 254
    invoke-virtual {v10, v11}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v10

    invoke-direct {v7, v9, v10, v5}, Landroid/app/Notification$Action$Builder;-><init>(Landroid/graphics/drawable/Icon;Ljava/lang/CharSequence;Landroid/app/PendingIntent;)V

    invoke-virtual {v7}, Landroid/app/Notification$Action$Builder;->build()Landroid/app/Notification$Action;

    move-result-object v5

    .line 256
    new-instance v7, Landroid/app/Notification$Builder;

    iget-object v9, p0, Lcom/android/bips/P2pPermissionManager;->mContext:Landroid/content/Context;

    invoke-direct {v7, v9, v4}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 257
    invoke-virtual {v7, v6}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object v4

    iget-object v6, p0, Lcom/android/bips/P2pPermissionManager;->mContext:Landroid/content/Context;

    const v7, 0x7f080044

    .line 258
    invoke-virtual {v6, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v4

    new-instance v6, Landroid/app/Notification$BigTextStyle;

    invoke-direct {v6}, Landroid/app/Notification$BigTextStyle;-><init>()V

    iget-object v9, p0, Lcom/android/bips/P2pPermissionManager;->mContext:Landroid/content/Context;

    .line 260
    invoke-virtual {v9, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v7

    .line 259
    invoke-virtual {v6, v7}, Landroid/app/Notification$BigTextStyle;->bigText(Ljava/lang/CharSequence;)Landroid/app/Notification$BigTextStyle;

    move-result-object v6

    invoke-virtual {v4, v6}, Landroid/app/Notification$Builder;->setStyle(Landroid/app/Notification$Style;)Landroid/app/Notification$Builder;

    move-result-object v4

    .line 261
    invoke-virtual {v4, v2}, Landroid/app/Notification$Builder;->setAutoCancel(Z)Landroid/app/Notification$Builder;

    move-result-object v2

    .line 262
    invoke-virtual {v2, v0}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    move-result-object v0

    .line 263
    invoke-virtual {v0, v3}, Landroid/app/Notification$Builder;->setDeleteIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    move-result-object v0

    .line 264
    invoke-virtual {v0, v1}, Landroid/app/Notification$Builder;->addAction(Landroid/app/Notification$Action;)Landroid/app/Notification$Builder;

    move-result-object v0

    .line 265
    invoke-virtual {v0, v5}, Landroid/app/Notification$Builder;->addAction(Landroid/app/Notification$Action;)Landroid/app/Notification$Builder;

    move-result-object v0

    .line 266
    invoke-virtual {v0}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object v0

    .line 268
    iget-object p0, p0, Lcom/android/bips/P2pPermissionManager;->mNotificationManager:Landroid/app/NotificationManager;

    invoke-virtual {p0, v8, v0}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V

    return-void
.end method


# virtual methods
.method public applyPermissionChange(Z)V
    .locals 2

    .line 98
    invoke-virtual {p0}, Lcom/android/bips/P2pPermissionManager;->closeNotification()V

    .line 99
    invoke-direct {p0}, Lcom/android/bips/P2pPermissionManager;->hasP2pPermission()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 100
    sget-object p1, Lcom/android/bips/P2pPermissionManager$State;->ALLOWED:Lcom/android/bips/P2pPermissionManager$State;

    invoke-virtual {p0, p1}, Lcom/android/bips/P2pPermissionManager;->setState(Lcom/android/bips/P2pPermissionManager$State;)V

    goto :goto_0

    .line 101
    :cond_0
    invoke-virtual {p0}, Lcom/android/bips/P2pPermissionManager;->getState()Lcom/android/bips/P2pPermissionManager$State;

    move-result-object v0

    sget-object v1, Lcom/android/bips/P2pPermissionManager$State;->DISABLED:Lcom/android/bips/P2pPermissionManager$State;

    if-eq v0, v1, :cond_2

    if-eqz p1, :cond_1

    .line 103
    invoke-virtual {p0, v1}, Lcom/android/bips/P2pPermissionManager;->setState(Lcom/android/bips/P2pPermissionManager$State;)V

    goto :goto_0

    .line 106
    :cond_1
    sget-object p1, Lcom/android/bips/P2pPermissionManager$State;->TEMPORARILY_DISABLED:Lcom/android/bips/P2pPermissionManager$State;

    invoke-virtual {p0, p1}, Lcom/android/bips/P2pPermissionManager;->setState(Lcom/android/bips/P2pPermissionManager$State;)V

    .line 107
    iget-object p0, p0, Lcom/android/bips/P2pPermissionManager;->mContext:Landroid/content/Context;

    const p1, 0x7f080041

    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p0

    .line 108
    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    :cond_2
    :goto_0
    return-void
.end method

.method closeNotification()V
    .locals 1

    .line 300
    iget-object p0, p0, Lcom/android/bips/P2pPermissionManager;->mNotificationManager:Landroid/app/NotificationManager;

    const/16 v0, 0x3e9

    invoke-virtual {p0, v0}, Landroid/app/NotificationManager;->cancel(I)V

    return-void
.end method

.method public getState()Lcom/android/bips/P2pPermissionManager$State;
    .locals 4

    .line 276
    iget-object v0, p0, Lcom/android/bips/P2pPermissionManager;->mPrefs:Landroid/content/SharedPreferences;

    sget-object v1, Lcom/android/bips/P2pPermissionManager$State;->DENIED:Lcom/android/bips/P2pPermissionManager$State;

    invoke-virtual {v1}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object v2

    const-string v3, "state"

    invoke-interface {v0, v3, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 277
    invoke-static {v0}, Lcom/android/bips/P2pPermissionManager$State;->valueOf(Ljava/lang/String;)Lcom/android/bips/P2pPermissionManager$State;

    move-result-object v0

    .line 279
    sget-object v2, Lcom/android/bips/P2pPermissionManager$State;->DISABLED:Lcom/android/bips/P2pPermissionManager$State;

    if-ne v0, v2, :cond_0

    return-object v0

    .line 284
    :cond_0
    invoke-direct {p0}, Lcom/android/bips/P2pPermissionManager;->hasP2pPermission()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 285
    sget-object v3, Lcom/android/bips/P2pPermissionManager$State;->ALLOWED:Lcom/android/bips/P2pPermissionManager$State;

    if-eq v0, v3, :cond_1

    .line 288
    invoke-virtual {p0, v3}, Lcom/android/bips/P2pPermissionManager;->setState(Lcom/android/bips/P2pPermissionManager$State;)V

    move-object v1, v3

    goto :goto_0

    :cond_1
    if-nez v2, :cond_2

    .line 289
    sget-object v2, Lcom/android/bips/P2pPermissionManager$State;->ALLOWED:Lcom/android/bips/P2pPermissionManager$State;

    if-ne v0, v2, :cond_2

    .line 291
    invoke-virtual {p0, v1}, Lcom/android/bips/P2pPermissionManager;->setState(Lcom/android/bips/P2pPermissionManager$State;)V

    goto :goto_0

    :cond_2
    move-object v1, v0

    :goto_0
    return-object v1
.end method

.method public isP2pEnabled()Z
    .locals 1

    .line 91
    invoke-virtual {p0}, Lcom/android/bips/P2pPermissionManager;->getState()Lcom/android/bips/P2pPermissionManager$State;

    move-result-object p0

    sget-object v0, Lcom/android/bips/P2pPermissionManager$State;->ALLOWED:Lcom/android/bips/P2pPermissionManager$State;

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public request(ZLcom/android/bips/P2pPermissionManager$P2pPermissionListener;)Lcom/android/bips/P2pPermissionManager$P2pPermissionRequest;
    .locals 5

    .line 132
    invoke-virtual {p0}, Lcom/android/bips/P2pPermissionManager;->getState()Lcom/android/bips/P2pPermissionManager$State;

    move-result-object v0

    .line 136
    invoke-virtual {v0}, Lcom/android/bips/P2pPermissionManager$State;->isTerminal()Z

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_1

    .line 137
    sget-object p0, Lcom/android/bips/P2pPermissionManager$State;->ALLOWED:Lcom/android/bips/P2pPermissionManager$State;

    if-ne v0, p0, :cond_0

    move v2, v3

    :cond_0
    invoke-interface {p2, v2}, Lcom/android/bips/P2pPermissionManager$P2pPermissionListener;->onP2pPermissionComplete(Z)V

    .line 139
    sget-object p0, Lcom/android/bips/P2pPermissionManager;->sFinishedRequest:Lcom/android/bips/P2pPermissionManager$P2pPermissionRequest;

    return-object p0

    .line 143
    :cond_1
    invoke-direct {p0, p2}, Lcom/android/bips/P2pPermissionManager;->listenForPreferenceChanges(Lcom/android/bips/P2pPermissionManager$P2pPermissionListener;)Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;

    move-result-object p2

    .line 145
    iget-object v0, p0, Lcom/android/bips/P2pPermissionManager;->mContext:Landroid/content/Context;

    instance-of v1, v0, Landroid/app/Activity;

    if-eqz v1, :cond_4

    .line 146
    check-cast v0, Landroid/app/Activity;

    .line 147
    invoke-direct {p0}, Lcom/android/bips/P2pPermissionManager;->hasP2pPermission()Z

    move-result v1

    if-nez v1, :cond_5

    .line 148
    const-string v1, "android.permission.NEARBY_WIFI_DEVICES"

    invoke-virtual {v0, v1}, Landroid/app/Activity;->shouldShowRequestPermissionRationale(Ljava/lang/String;)Z

    move-result v1

    .line 150
    const-string v4, "permissionRationale"

    if-eqz p1, :cond_3

    if-nez v1, :cond_2

    iget-object p1, p0, Lcom/android/bips/P2pPermissionManager;->mPrefs:Landroid/content/SharedPreferences;

    invoke-interface {p1, v4, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 151
    :cond_2
    invoke-direct {p0, v0, v1}, Lcom/android/bips/P2pPermissionManager;->explain(Landroid/app/Activity;Z)V

    goto :goto_0

    .line 153
    :cond_3
    invoke-direct {p0, v0}, Lcom/android/bips/P2pPermissionManager;->request(Landroid/app/Activity;)V

    :goto_0
    if-eqz v1, :cond_5

    .line 157
    iget-object p1, p0, Lcom/android/bips/P2pPermissionManager;->mPrefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1, v4, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_1

    .line 161
    :cond_4
    invoke-direct {p0}, Lcom/android/bips/P2pPermissionManager;->showNotification()V

    .line 164
    :cond_5
    :goto_1
    new-instance p1, Lcom/android/bips/P2pPermissionManager$$ExternalSyntheticLambda1;

    invoke-direct {p1, p0, p2}, Lcom/android/bips/P2pPermissionManager$$ExternalSyntheticLambda1;-><init>(Lcom/android/bips/P2pPermissionManager;Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    return-object p1
.end method

.method public reset()V
    .locals 2

    .line 74
    invoke-virtual {p0}, Lcom/android/bips/P2pPermissionManager;->getState()Lcom/android/bips/P2pPermissionManager$State;

    move-result-object v0

    sget-object v1, Lcom/android/bips/P2pPermissionManager$State;->TEMPORARILY_DISABLED:Lcom/android/bips/P2pPermissionManager$State;

    if-ne v0, v1, :cond_0

    .line 75
    sget-object v0, Lcom/android/bips/P2pPermissionManager$State;->DENIED:Lcom/android/bips/P2pPermissionManager$State;

    invoke-virtual {p0, v0}, Lcom/android/bips/P2pPermissionManager;->setState(Lcom/android/bips/P2pPermissionManager$State;)V

    :cond_0
    return-void
.end method

.method public setState(Lcom/android/bips/P2pPermissionManager$State;)V
    .locals 1

    .line 84
    iget-object p0, p0, Lcom/android/bips/P2pPermissionManager;->mPrefs:Landroid/content/SharedPreferences;

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "state"

    invoke-virtual {p1}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method
