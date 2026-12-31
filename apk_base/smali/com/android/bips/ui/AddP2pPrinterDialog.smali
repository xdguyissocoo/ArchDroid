.class public Lcom/android/bips/ui/AddP2pPrinterDialog;
.super Landroid/app/AlertDialog;
.source "AddP2pPrinterDialog.java"

# interfaces
.implements Lcom/android/bips/discovery/ConnectionListener;


# instance fields
.field private final mFragment:Landroid/app/Fragment;

.field private final mPeer:Landroid/net/wifi/p2p/WifiP2pDevice;

.field private final mPrintService:Lcom/android/bips/BuiltInPrintService;

.field private mValidating:Lcom/android/bips/p2p/P2pPrinterConnection;


# direct methods
.method public static synthetic $r8$lambda$IVir7zzYkwZsSNnsmH-oFYoT0zo(Lcom/android/bips/ui/AddP2pPrinterDialog;Lcom/android/bips/discovery/DiscoveredPrinter;)V
    .locals 0

    .line 0
    invoke-direct {p0, p1}, Lcom/android/bips/ui/AddP2pPrinterDialog;->lambda$onConnectionComplete$1(Lcom/android/bips/discovery/DiscoveredPrinter;)V

    return-void
.end method

.method public static synthetic $r8$lambda$NSpnKclCBqgUbOCHnW4KGdfMYlo(Lcom/android/bips/ui/AddP2pPrinterDialog;Landroid/content/DialogInterface;)V
    .locals 0

    .line 0
    invoke-direct {p0, p1}, Lcom/android/bips/ui/AddP2pPrinterDialog;->lambda$onCreate$0(Landroid/content/DialogInterface;)V

    return-void
.end method

.method constructor <init>(Landroid/app/Fragment;Lcom/android/bips/BuiltInPrintService;Landroid/net/wifi/p2p/WifiP2pDevice;)V
    .locals 1

    .line 46
    invoke-virtual {p1}, Landroid/app/Fragment;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/app/AlertDialog;-><init>(Landroid/content/Context;)V

    .line 47
    iput-object p1, p0, Lcom/android/bips/ui/AddP2pPrinterDialog;->mFragment:Landroid/app/Fragment;

    .line 48
    iput-object p2, p0, Lcom/android/bips/ui/AddP2pPrinterDialog;->mPrintService:Lcom/android/bips/BuiltInPrintService;

    .line 49
    iput-object p3, p0, Lcom/android/bips/ui/AddP2pPrinterDialog;->mPeer:Landroid/net/wifi/p2p/WifiP2pDevice;

    return-void
.end method

.method private fail()V
    .locals 3

    .line 94
    invoke-virtual {p0}, Landroid/app/AlertDialog;->cancel()V

    .line 96
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Landroid/app/AlertDialog;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 97
    invoke-virtual {p0}, Landroid/app/AlertDialog;->getContext()Landroid/content/Context;

    move-result-object v1

    iget-object p0, p0, Lcom/android/bips/ui/AddP2pPrinterDialog;->mPeer:Landroid/net/wifi/p2p/WifiP2pDevice;

    iget-object p0, p0, Landroid/net/wifi/p2p/WifiP2pDevice;->deviceName:Ljava/lang/String;

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const v2, 0x7f080014

    invoke-virtual {v1, v2, p0}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    const v0, 0x104000a

    const/4 v1, 0x0

    .line 99
    invoke-virtual {p0, v0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 100
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object p0

    .line 101
    invoke-static {p0}, Lcom/android/bips/util/DialogUtils;->adapterDialogCutOutMode(Landroid/app/Dialog;)V

    return-void
.end method

.method private synthetic lambda$onConnectionComplete$1(Lcom/android/bips/discovery/DiscoveredPrinter;)V
    .locals 1

    .line 77
    iget-object v0, p0, Lcom/android/bips/ui/AddP2pPrinterDialog;->mValidating:Lcom/android/bips/p2p/P2pPrinterConnection;

    invoke-virtual {v0}, Lcom/android/bips/p2p/P2pPrinterConnection;->close()V

    .line 78
    iget-object v0, p0, Lcom/android/bips/ui/AddP2pPrinterDialog;->mPrintService:Lcom/android/bips/BuiltInPrintService;

    invoke-virtual {v0}, Lcom/android/bips/BuiltInPrintService;->getP2pDiscovery()Lcom/android/bips/discovery/P2pDiscovery;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/android/bips/discovery/P2pDiscovery;->addValidPrinter(Lcom/android/bips/discovery/DiscoveredPrinter;)V

    .line 79
    iget-object p0, p0, Lcom/android/bips/ui/AddP2pPrinterDialog;->mFragment:Landroid/app/Fragment;

    invoke-virtual {p0}, Landroid/app/Fragment;->getActivity()Landroid/app/Activity;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    return-void
.end method

.method private synthetic lambda$onCreate$0(Landroid/content/DialogInterface;)V
    .locals 0

    .line 66
    iget-object p0, p0, Lcom/android/bips/ui/AddP2pPrinterDialog;->mValidating:Lcom/android/bips/p2p/P2pPrinterConnection;

    invoke-virtual {p0}, Lcom/android/bips/p2p/P2pPrinterConnection;->close()V

    return-void
.end method


# virtual methods
.method public onConnectionComplete(Lcom/android/bips/discovery/DiscoveredPrinter;)V
    .locals 2

    if-eqz p1, :cond_0

    .line 76
    iget-object v0, p0, Lcom/android/bips/ui/AddP2pPrinterDialog;->mPrintService:Lcom/android/bips/BuiltInPrintService;

    invoke-virtual {v0}, Lcom/android/bips/BuiltInPrintService;->getMainHandler()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/android/bips/ui/AddP2pPrinterDialog$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lcom/android/bips/ui/AddP2pPrinterDialog$$ExternalSyntheticLambda0;-><init>(Lcom/android/bips/ui/AddP2pPrinterDialog;Lcom/android/bips/discovery/DiscoveredPrinter;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 81
    invoke-virtual {p0}, Landroid/app/AlertDialog;->dismiss()V

    goto :goto_0

    .line 83
    :cond_0
    invoke-direct {p0}, Lcom/android/bips/ui/AddP2pPrinterDialog;->fail()V

    :goto_0
    return-void
.end method

.method public onConnectionDelayed(Z)V
    .locals 1

    const v0, 0x7f050029

    .line 89
    invoke-virtual {p0, v0}, Landroid/app/AlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object p0

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    const/16 p1, 0x8

    :goto_0
    invoke-virtual {p0, p1}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 4

    .line 56
    invoke-virtual {p0}, Landroid/app/AlertDialog;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f070003

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/app/AlertDialog;->setView(Landroid/view/View;)V

    .line 57
    invoke-virtual {p0}, Landroid/app/AlertDialog;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/android/bips/ui/AddP2pPrinterDialog;->mPeer:Landroid/net/wifi/p2p/WifiP2pDevice;

    iget-object v1, v1, Landroid/net/wifi/p2p/WifiP2pDevice;->deviceName:Ljava/lang/String;

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const v3, 0x7f08000f

    invoke-virtual {v0, v3, v1}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/app/AlertDialog;->setTitle(Ljava/lang/CharSequence;)V

    .line 58
    invoke-virtual {p0}, Landroid/app/AlertDialog;->getContext()Landroid/content/Context;

    move-result-object v0

    const/high16 v1, 0x1040000

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/4 v1, -0x2

    invoke-virtual {p0, v1, v0, v2}, Landroid/app/AlertDialog;->setButton(ILjava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V

    .line 60
    invoke-super {p0, p1}, Landroid/app/AlertDialog;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f050033

    .line 62
    invoke-virtual {p0, p1}, Landroid/app/AlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    const p1, 0x7f05002e

    .line 63
    invoke-virtual {p0, p1}, Landroid/app/AlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    const p1, 0x7f05003a

    .line 64
    invoke-virtual {p0, p1}, Landroid/app/AlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 66
    new-instance p1, Lcom/android/bips/ui/AddP2pPrinterDialog$$ExternalSyntheticLambda1;

    invoke-direct {p1, p0}, Lcom/android/bips/ui/AddP2pPrinterDialog$$ExternalSyntheticLambda1;-><init>(Lcom/android/bips/ui/AddP2pPrinterDialog;)V

    invoke-virtual {p0, p1}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 69
    new-instance p1, Lcom/android/bips/p2p/P2pPrinterConnection;

    iget-object v0, p0, Lcom/android/bips/ui/AddP2pPrinterDialog;->mPrintService:Lcom/android/bips/BuiltInPrintService;

    iget-object v1, p0, Lcom/android/bips/ui/AddP2pPrinterDialog;->mPeer:Landroid/net/wifi/p2p/WifiP2pDevice;

    invoke-direct {p1, v0, v1, p0}, Lcom/android/bips/p2p/P2pPrinterConnection;-><init>(Lcom/android/bips/BuiltInPrintService;Landroid/net/wifi/p2p/WifiP2pDevice;Lcom/android/bips/discovery/ConnectionListener;)V

    iput-object p1, p0, Lcom/android/bips/ui/AddP2pPrinterDialog;->mValidating:Lcom/android/bips/p2p/P2pPrinterConnection;

    return-void
.end method
