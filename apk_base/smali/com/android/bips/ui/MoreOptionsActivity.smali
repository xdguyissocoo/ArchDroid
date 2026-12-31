.class public Lcom/android/bips/ui/MoreOptionsActivity;
.super Landroid/app/Activity;
.source "MoreOptionsActivity.java"

# interfaces
.implements Landroid/content/ServiceConnection;
.implements Lcom/android/bips/discovery/Discovery$Listener;


# static fields
.field private static final TAG:Ljava/lang/String;


# instance fields
.field private final mExecutorService:Ljava/util/concurrent/ExecutorService;

.field private mPrintService:Lcom/android/bips/BuiltInPrintService;

.field mPrinter:Lcom/android/bips/discovery/DiscoveredPrinter;

.field mPrinterAddress:Ljava/net/InetAddress;

.field mPrinterId:Landroid/print/PrinterId;


# direct methods
.method public static synthetic $r8$lambda$CPI0MwJ0iM0zfsa8h46leiy0oeA(Landroid/view/View;Landroidx/core/view/WindowInsetsCompat;)Landroidx/core/view/WindowInsetsCompat;
    .locals 0

    .line 0
    invoke-static {p0, p1}, Lcom/android/bips/ui/MoreOptionsActivity;->lambda$onCreate$0(Landroid/view/View;Landroidx/core/view/WindowInsetsCompat;)Landroidx/core/view/WindowInsetsCompat;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$GecQMiN-XT3J0DdHFcbviPXIPsA(Lcom/android/bips/ui/MoreOptionsActivity;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Lcom/android/bips/ui/MoreOptionsActivity;->lambda$onPrinterFound$2()V

    return-void
.end method

.method public static synthetic $r8$lambda$S-Aq1ibio-CoS5tRKWzw7uVTq0c(Lcom/android/bips/ui/MoreOptionsActivity;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Lcom/android/bips/ui/MoreOptionsActivity;->lambda$onPrinterFound$1()V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 1

    .line 52
    const-class v0, Lcom/android/bips/ui/MoreOptionsActivity;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/bips/ui/MoreOptionsActivity;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 51
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 61
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/android/bips/ui/MoreOptionsActivity;->mExecutorService:Ljava/util/concurrent/ExecutorService;

    return-void
.end method

.method private static synthetic lambda$onCreate$0(Landroid/view/View;Landroidx/core/view/WindowInsetsCompat;)Landroidx/core/view/WindowInsetsCompat;
    .locals 2

    .line 83
    invoke-static {}, Landroidx/core/view/WindowInsetsCompat$Type;->statusBars()I

    move-result v0

    invoke-virtual {p1, v0}, Landroidx/core/view/WindowInsetsCompat;->getInsets(I)Landroidx/core/graphics/Insets;

    move-result-object v0

    iget v0, v0, Landroidx/core/graphics/Insets;->top:I

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0, v1, v1}, Landroid/view/View;->setPadding(IIII)V

    return-object p1
.end method

.method private synthetic lambda$onPrinterFound$1()V
    .locals 3

    .line 146
    invoke-virtual {p0}, Landroid/app/Activity;->getFragmentManager()Landroid/app/FragmentManager;

    move-result-object v0

    sget-object v1, Lcom/android/bips/ui/MoreOptionsActivity;->TAG:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/app/FragmentManager;->findFragmentByTag(Ljava/lang/String;)Landroid/app/Fragment;

    move-result-object v0

    if-nez v0, :cond_0

    .line 147
    new-instance v0, Lcom/android/bips/ui/MoreOptionsFragment;

    invoke-direct {v0}, Lcom/android/bips/ui/MoreOptionsFragment;-><init>()V

    .line 148
    invoke-virtual {p0}, Landroid/app/Activity;->getFragmentManager()Landroid/app/FragmentManager;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/FragmentManager;->beginTransaction()Landroid/app/FragmentTransaction;

    move-result-object p0

    const v2, 0x1020002

    .line 149
    invoke-virtual {p0, v2, v0, v1}, Landroid/app/FragmentTransaction;->replace(ILandroid/app/Fragment;Ljava/lang/String;)Landroid/app/FragmentTransaction;

    move-result-object p0

    .line 150
    invoke-virtual {p0}, Landroid/app/FragmentTransaction;->commit()I

    :cond_0
    return-void
.end method

.method private synthetic lambda$onPrinterFound$2()V
    .locals 2

    .line 141
    :try_start_0
    iget-object v0, p0, Lcom/android/bips/ui/MoreOptionsActivity;->mPrinter:Lcom/android/bips/discovery/DiscoveredPrinter;

    iget-object v0, v0, Lcom/android/bips/discovery/DiscoveredPrinter;->path:Landroid/net/Uri;

    invoke-virtual {v0}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/net/InetAddress;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v0

    iput-object v0, p0, Lcom/android/bips/ui/MoreOptionsActivity;->mPrinterAddress:Ljava/net/InetAddress;

    .line 143
    iget-object v0, p0, Lcom/android/bips/ui/MoreOptionsActivity;->mPrintService:Lcom/android/bips/BuiltInPrintService;

    invoke-virtual {v0}, Lcom/android/bips/BuiltInPrintService;->getDiscovery()Lcom/android/bips/discovery/Discovery;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/android/bips/discovery/Discovery;->stop(Lcom/android/bips/discovery/Discovery$Listener;)V

    .line 144
    iget-object v0, p0, Lcom/android/bips/ui/MoreOptionsActivity;->mExecutorService:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->isShutdown()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/android/bips/ui/MoreOptionsActivity;->mPrintService:Lcom/android/bips/BuiltInPrintService;

    if-eqz v0, :cond_0

    .line 145
    invoke-virtual {v0}, Lcom/android/bips/BuiltInPrintService;->getMainHandler()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/android/bips/ui/MoreOptionsActivity$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Lcom/android/bips/ui/MoreOptionsActivity$$ExternalSyntheticLambda2;-><init>(Lcom/android/bips/ui/MoreOptionsActivity;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catch Ljava/net/UnknownHostException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 65
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 66
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "android.intent.extra.print.PRINT_JOB_INFO"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 68
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Landroid/print/PrintJobInfo;

    .line 69
    invoke-virtual {p1}, Landroid/print/PrintJobInfo;->getPrinterId()Landroid/print/PrinterId;

    move-result-object p1

    iput-object p1, p0, Lcom/android/bips/ui/MoreOptionsActivity;->mPrinterId:Landroid/print/PrinterId;

    goto :goto_0

    .line 70
    :cond_0
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "EXTRA_PRINTER_ID"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 71
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Landroid/print/PrinterId;

    iput-object p1, p0, Lcom/android/bips/ui/MoreOptionsActivity;->mPrinterId:Landroid/print/PrinterId;

    .line 77
    :goto_0
    invoke-virtual {p0}, Landroid/app/Activity;->getActionBar()Landroid/app/ActionBar;

    move-result-object p1

    const/4 v0, 0x1

    if-eqz p1, :cond_1

    .line 79
    invoke-virtual {p1, v0}, Landroid/app/ActionBar;->setDisplayHomeAsUpEnabled(Z)V

    :cond_1
    const p1, 0x1020002

    .line 82
    invoke-virtual {p0, p1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v1, Lcom/android/bips/ui/MoreOptionsActivity$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lcom/android/bips/ui/MoreOptionsActivity$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {p1, v1}, Landroidx/core/view/ViewCompat;->setOnApplyWindowInsetsListener(Landroid/view/View;Landroidx/core/view/OnApplyWindowInsetsListener;)V

    .line 87
    invoke-virtual {p0}, Landroid/app/Activity;->getFragmentManager()Landroid/app/FragmentManager;

    move-result-object p0

    const/4 p1, 0x0

    invoke-virtual {p0, p1, v0}, Landroid/app/FragmentManager;->popBackStack(Ljava/lang/String;I)V

    return-void

    .line 74
    :cond_2
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    return-void
.end method

.method protected onDestroy()V
    .locals 0

    .line 118
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 119
    iget-object p0, p0, Lcom/android/bips/ui/MoreOptionsActivity;->mExecutorService:Ljava/util/concurrent/ExecutorService;

    invoke-interface {p0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    return-void
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .locals 2

    .line 92
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    const v1, 0x102002c

    if-eq v0, v1, :cond_0

    .line 97
    invoke-super {p0, p1}, Landroid/app/Activity;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    move-result p0

    return p0

    .line 94
    :cond_0
    invoke-virtual {p0}, Landroid/app/Activity;->onBackPressed()V

    const/4 p0, 0x1

    return p0
.end method

.method public onPrinterFound(Lcom/android/bips/discovery/DiscoveredPrinter;)V
    .locals 2

    .line 135
    invoke-virtual {p1}, Lcom/android/bips/discovery/DiscoveredPrinter;->getUri()Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/android/bips/ui/MoreOptionsActivity;->mPrinterId:Landroid/print/PrinterId;

    invoke-virtual {v1}, Landroid/print/PrinterId;->getLocalId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 137
    iput-object p1, p0, Lcom/android/bips/ui/MoreOptionsActivity;->mPrinter:Lcom/android/bips/discovery/DiscoveredPrinter;

    .line 138
    iget-object p1, p1, Lcom/android/bips/discovery/DiscoveredPrinter;->name:Ljava/lang/String;

    invoke-virtual {p0, p1}, Landroid/app/Activity;->setTitle(Ljava/lang/CharSequence;)V

    .line 139
    iget-object p1, p0, Lcom/android/bips/ui/MoreOptionsActivity;->mExecutorService:Ljava/util/concurrent/ExecutorService;

    new-instance v0, Lcom/android/bips/ui/MoreOptionsActivity$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/android/bips/ui/MoreOptionsActivity$$ExternalSyntheticLambda1;-><init>(Lcom/android/bips/ui/MoreOptionsActivity;)V

    invoke-interface {p1, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method

.method public onPrinterLost(Lcom/android/bips/discovery/DiscoveredPrinter;)V
    .locals 0

    .line 0
    return-void
.end method

.method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .locals 0

    .line 124
    invoke-static {}, Lcom/android/bips/BuiltInPrintService;->getInstance()Lcom/android/bips/BuiltInPrintService;

    move-result-object p1

    iput-object p1, p0, Lcom/android/bips/ui/MoreOptionsActivity;->mPrintService:Lcom/android/bips/BuiltInPrintService;

    .line 125
    invoke-virtual {p1}, Lcom/android/bips/BuiltInPrintService;->getDiscovery()Lcom/android/bips/discovery/Discovery;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/android/bips/discovery/Discovery;->start(Lcom/android/bips/discovery/Discovery$Listener;)V

    return-void
.end method

.method public onServiceDisconnected(Landroid/content/ComponentName;)V
    .locals 0

    const/4 p1, 0x0

    .line 130
    iput-object p1, p0, Lcom/android/bips/ui/MoreOptionsActivity;->mPrintService:Lcom/android/bips/BuiltInPrintService;

    return-void
.end method

.method protected onStart()V
    .locals 2

    .line 102
    invoke-super {p0}, Landroid/app/Activity;->onStart()V

    .line 103
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/android/bips/BuiltInPrintService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/4 v1, 0x1

    invoke-virtual {p0, v0, p0, v1}, Landroid/app/Activity;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    return-void
.end method

.method protected onStop()V
    .locals 1

    .line 109
    invoke-super {p0}, Landroid/app/Activity;->onStop()V

    .line 110
    iget-object v0, p0, Lcom/android/bips/ui/MoreOptionsActivity;->mPrintService:Lcom/android/bips/BuiltInPrintService;

    if-eqz v0, :cond_0

    .line 111
    invoke-virtual {v0}, Lcom/android/bips/BuiltInPrintService;->getDiscovery()Lcom/android/bips/discovery/Discovery;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/android/bips/discovery/Discovery;->stop(Lcom/android/bips/discovery/Discovery$Listener;)V

    .line 113
    :cond_0
    invoke-virtual {p0, p0}, Landroid/app/Activity;->unbindService(Landroid/content/ServiceConnection;)V

    return-void
.end method
