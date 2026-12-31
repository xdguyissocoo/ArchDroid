.class public Lcom/android/bips/ui/AddPrintersFragment;
.super Landroid/preference/PreferenceFragment;
.source "AddPrintersFragment.java"

# interfaces
.implements Landroid/content/ServiceConnection;


# static fields
.field private static final TAG:Ljava/lang/String;


# instance fields
.field private mAddPrinterByIpPreference:Landroid/preference/Preference;

.field private mFindP2pPrintersPreference:Landroid/preference/Preference;

.field private mP2pEnablePreference:Landroid/preference/SwitchPreference;

.field private mP2pPermissionManager:Lcom/android/bips/P2pPermissionManager;

.field private mPrintService:Lcom/android/bips/BuiltInPrintService;

.field private mSavedPrintersCategory:Landroid/preference/PreferenceCategory;


# direct methods
.method public static synthetic $r8$lambda$3G2M5gblHcifdM5Pe65NwHFbXJc(Lcom/android/bips/ui/AddPrintersFragment;Landroid/preference/Preference;)Z
    .locals 0

    .line 0
    invoke-direct {p0, p1}, Lcom/android/bips/ui/AddPrintersFragment;->lambda$onCreate$0(Landroid/preference/Preference;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$3nTtHePqUa_lQRq0GMTTVSlMgK4(Lcom/android/bips/ui/AddPrintersFragment;Lcom/android/bips/discovery/DiscoveredPrinter;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/bips/ui/AddPrintersFragment;->lambda$showRemovalDialog$7(Lcom/android/bips/discovery/DiscoveredPrinter;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$GwaGuzKgVOsm-5tJa7M2mZj_jgM(Lcom/android/bips/ui/AddPrintersFragment;Landroid/preference/Preference;)Z
    .locals 0

    .line 0
    invoke-direct {p0, p1}, Lcom/android/bips/ui/AddPrintersFragment;->lambda$onStart$3(Landroid/preference/Preference;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$_hCHsB0zlZmohc_1cctQwL3btXo(Lcom/android/bips/ui/AddPrintersFragment;Z)V
    .locals 0

    .line 0
    invoke-direct {p0, p1}, Lcom/android/bips/ui/AddPrintersFragment;->lambda$onStart$2(Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$azBxPosV4fHw_6uWYVWw1qgYeRI(Lcom/android/bips/ui/AddPrintersFragment;Landroid/content/DialogInterface;)V
    .locals 0

    .line 0
    invoke-direct {p0, p1}, Lcom/android/bips/ui/AddPrintersFragment;->lambda$onServiceConnected$4(Landroid/content/DialogInterface;)V

    return-void
.end method

.method public static synthetic $r8$lambda$n4kgMlygMiJLrFIQKOMViMFw7gY(Lcom/android/bips/ui/AddPrintersFragment;Z)V
    .locals 0

    .line 0
    invoke-direct {p0, p1}, Lcom/android/bips/ui/AddPrintersFragment;->lambda$onStart$1(Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$v73JD08wfTUy8Np_Nc-bwWDGjAw(Lcom/android/bips/ui/AddPrintersFragment;Lcom/android/bips/discovery/DiscoveredPrinter;Landroid/preference/Preference;)Z
    .locals 0

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/bips/ui/AddPrintersFragment;->lambda$updateSavedPrinters$6(Lcom/android/bips/discovery/DiscoveredPrinter;Landroid/preference/Preference;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$vlWuxYH3N54OIQo-8ExMcP-z7MQ(Lcom/android/bips/ui/AddPrintersFragment;Landroid/preference/Preference;)Z
    .locals 0

    .line 0
    invoke-direct {p0, p1}, Lcom/android/bips/ui/AddPrintersFragment;->lambda$onServiceConnected$5(Landroid/preference/Preference;)Z

    move-result p0

    return p0
.end method

.method static constructor <clinit>()V
    .locals 1

    .line 46
    const-class v0, Lcom/android/bips/ui/AddPrintersFragment;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/bips/ui/AddPrintersFragment;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 45
    invoke-direct {p0}, Landroid/preference/PreferenceFragment;-><init>()V

    return-void
.end method

.method private synthetic lambda$onCreate$0(Landroid/preference/Preference;)Z
    .locals 1

    .line 74
    invoke-virtual {p0}, Landroid/preference/PreferenceFragment;->getFragmentManager()Landroid/app/FragmentManager;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/FragmentManager;->beginTransaction()Landroid/app/FragmentTransaction;

    move-result-object p0

    new-instance p1, Lcom/android/bips/ui/FindP2pPrintersFragment;

    invoke-direct {p1}, Lcom/android/bips/ui/FindP2pPrintersFragment;-><init>()V

    const v0, 0x1020002

    .line 75
    invoke-virtual {p0, v0, p1}, Landroid/app/FragmentTransaction;->replace(ILandroid/app/Fragment;)Landroid/app/FragmentTransaction;

    move-result-object p0

    const/4 p1, 0x0

    .line 76
    invoke-virtual {p0, p1}, Landroid/app/FragmentTransaction;->addToBackStack(Ljava/lang/String;)Landroid/app/FragmentTransaction;

    move-result-object p0

    .line 77
    invoke-virtual {p0}, Landroid/app/FragmentTransaction;->commit()I

    const/4 p0, 0x1

    return p0
.end method

.method private synthetic lambda$onServiceConnected$4(Landroid/content/DialogInterface;)V
    .locals 0

    .line 143
    invoke-direct {p0}, Lcom/android/bips/ui/AddPrintersFragment;->updateSavedPrinters()V

    return-void
.end method

.method private synthetic lambda$onServiceConnected$5(Landroid/preference/Preference;)Z
    .locals 2

    .line 141
    new-instance p1, Lcom/android/bips/ui/AddManualPrinterDialog;

    invoke-virtual {p0}, Landroid/preference/PreferenceFragment;->getActivity()Landroid/app/Activity;

    move-result-object v0

    iget-object v1, p0, Lcom/android/bips/ui/AddPrintersFragment;->mPrintService:Lcom/android/bips/BuiltInPrintService;

    .line 142
    invoke-virtual {v1}, Lcom/android/bips/BuiltInPrintService;->getManualDiscovery()Lcom/android/bips/discovery/ManualDiscovery;

    move-result-object v1

    invoke-direct {p1, v0, v1}, Lcom/android/bips/ui/AddManualPrinterDialog;-><init>(Landroid/app/Activity;Lcom/android/bips/discovery/ManualDiscovery;)V

    .line 143
    new-instance v0, Lcom/android/bips/ui/AddPrintersFragment$$ExternalSyntheticLambda6;

    invoke-direct {v0, p0}, Lcom/android/bips/ui/AddPrintersFragment$$ExternalSyntheticLambda6;-><init>(Lcom/android/bips/ui/AddPrintersFragment;)V

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 144
    invoke-virtual {p1}, Landroid/app/AlertDialog;->show()V

    .line 146
    invoke-static {p1}, Lcom/android/bips/util/DialogUtils;->adapterDialogCutOutMode(Landroid/app/Dialog;)V

    const/4 p0, 0x1

    return p0
.end method

.method private synthetic lambda$onStart$1(Z)V
    .locals 0

    .line 101
    invoke-direct {p0}, Lcom/android/bips/ui/AddPrintersFragment;->updateP2pPreferences()V

    if-nez p1, :cond_0

    .line 104
    iget-object p0, p0, Lcom/android/bips/ui/AddPrintersFragment;->mP2pPermissionManager:Lcom/android/bips/P2pPermissionManager;

    sget-object p1, Lcom/android/bips/P2pPermissionManager$State;->TEMPORARILY_DISABLED:Lcom/android/bips/P2pPermissionManager$State;

    invoke-virtual {p0, p1}, Lcom/android/bips/P2pPermissionManager;->setState(Lcom/android/bips/P2pPermissionManager$State;)V

    :cond_0
    return-void
.end method

.method private synthetic lambda$onStart$2(Z)V
    .locals 0

    .line 117
    invoke-direct {p0}, Lcom/android/bips/ui/AddPrintersFragment;->updateP2pPreferences()V

    return-void
.end method

.method private synthetic lambda$onStart$3(Landroid/preference/Preference;)Z
    .locals 2

    .line 110
    iget-object p1, p0, Lcom/android/bips/ui/AddPrintersFragment;->mP2pEnablePreference:Landroid/preference/SwitchPreference;

    invoke-virtual {p1}, Landroid/preference/SwitchPreference;->isChecked()Z

    move-result p1

    const/4 v0, 0x1

    if-eqz p1, :cond_1

    .line 111
    iget-object p1, p0, Lcom/android/bips/ui/AddPrintersFragment;->mP2pEnablePreference:Landroid/preference/SwitchPreference;

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Landroid/preference/SwitchPreference;->setChecked(Z)V

    .line 112
    iget-object p1, p0, Lcom/android/bips/ui/AddPrintersFragment;->mP2pPermissionManager:Lcom/android/bips/P2pPermissionManager;

    invoke-virtual {p1}, Lcom/android/bips/P2pPermissionManager;->getState()Lcom/android/bips/P2pPermissionManager$State;

    move-result-object p1

    sget-object v1, Lcom/android/bips/P2pPermissionManager$State;->DISABLED:Lcom/android/bips/P2pPermissionManager$State;

    if-ne p1, v1, :cond_0

    .line 114
    iget-object p1, p0, Lcom/android/bips/ui/AddPrintersFragment;->mP2pPermissionManager:Lcom/android/bips/P2pPermissionManager;

    sget-object v1, Lcom/android/bips/P2pPermissionManager$State;->DENIED:Lcom/android/bips/P2pPermissionManager$State;

    invoke-virtual {p1, v1}, Lcom/android/bips/P2pPermissionManager;->setState(Lcom/android/bips/P2pPermissionManager$State;)V

    .line 116
    :cond_0
    iget-object p1, p0, Lcom/android/bips/ui/AddPrintersFragment;->mP2pPermissionManager:Lcom/android/bips/P2pPermissionManager;

    invoke-virtual {p1}, Lcom/android/bips/P2pPermissionManager;->reset()V

    .line 117
    iget-object p1, p0, Lcom/android/bips/ui/AddPrintersFragment;->mP2pPermissionManager:Lcom/android/bips/P2pPermissionManager;

    new-instance v1, Lcom/android/bips/ui/AddPrintersFragment$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0}, Lcom/android/bips/ui/AddPrintersFragment$$ExternalSyntheticLambda4;-><init>(Lcom/android/bips/ui/AddPrintersFragment;)V

    invoke-virtual {p1, v0, v1}, Lcom/android/bips/P2pPermissionManager;->request(ZLcom/android/bips/P2pPermissionManager$P2pPermissionListener;)Lcom/android/bips/P2pPermissionManager$P2pPermissionRequest;

    goto :goto_0

    .line 120
    :cond_1
    iget-object p1, p0, Lcom/android/bips/ui/AddPrintersFragment;->mP2pPermissionManager:Lcom/android/bips/P2pPermissionManager;

    sget-object v1, Lcom/android/bips/P2pPermissionManager$State;->DISABLED:Lcom/android/bips/P2pPermissionManager$State;

    invoke-virtual {p1, v1}, Lcom/android/bips/P2pPermissionManager;->setState(Lcom/android/bips/P2pPermissionManager$State;)V

    .line 121
    invoke-direct {p0}, Lcom/android/bips/ui/AddPrintersFragment;->updateP2pPreferences()V

    :goto_0
    return v0
.end method

.method private synthetic lambda$showRemovalDialog$7(Lcom/android/bips/discovery/DiscoveredPrinter;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 226
    iget-object p2, p0, Lcom/android/bips/ui/AddPrintersFragment;->mPrintService:Lcom/android/bips/BuiltInPrintService;

    invoke-virtual {p2}, Lcom/android/bips/BuiltInPrintService;->getDiscovery()Lcom/android/bips/discovery/Discovery;

    move-result-object p2

    iget-object p1, p1, Lcom/android/bips/discovery/DiscoveredPrinter;->path:Landroid/net/Uri;

    invoke-virtual {p2, p1}, Lcom/android/bips/discovery/Discovery;->removeSavedPrinter(Landroid/net/Uri;)V

    .line 227
    invoke-direct {p0}, Lcom/android/bips/ui/AddPrintersFragment;->updateSavedPrinters()V

    return-void
.end method

.method private synthetic lambda$updateSavedPrinters$6(Lcom/android/bips/discovery/DiscoveredPrinter;Landroid/preference/Preference;)Z
    .locals 0

    .line 205
    invoke-direct {p0, p1}, Lcom/android/bips/ui/AddPrintersFragment;->showRemovalDialog(Lcom/android/bips/discovery/DiscoveredPrinter;)V

    const/4 p0, 0x1

    return p0
.end method

.method private showRemovalDialog(Lcom/android/bips/discovery/DiscoveredPrinter;)V
    .locals 3

    .line 215
    invoke-static {p1}, Lcom/android/bips/p2p/P2pUtils;->isP2p(Lcom/android/bips/discovery/DiscoveredPrinter;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 216
    iget-object v0, p0, Lcom/android/bips/ui/AddPrintersFragment;->mPrintService:Lcom/android/bips/BuiltInPrintService;

    const v1, 0x7f080012

    invoke-virtual {v0, v1}, Landroid/printservice/PrintService;->getString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 218
    :cond_0
    iget-object v0, p0, Lcom/android/bips/ui/AddPrintersFragment;->mPrintService:Lcom/android/bips/BuiltInPrintService;

    iget-object v1, p1, Lcom/android/bips/discovery/DiscoveredPrinter;->path:Landroid/net/Uri;

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const v2, 0x7f080011

    invoke-virtual {v0, v2, v1}, Landroid/printservice/PrintService;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 221
    :goto_0
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Landroid/preference/PreferenceFragment;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    iget-object v2, p1, Lcom/android/bips/discovery/DiscoveredPrinter;->name:Ljava/lang/String;

    .line 222
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 223
    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const/high16 v1, 0x1040000

    const/4 v2, 0x0

    .line 224
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/android/bips/ui/AddPrintersFragment$$ExternalSyntheticLambda7;

    invoke-direct {v1, p0, p1}, Lcom/android/bips/ui/AddPrintersFragment$$ExternalSyntheticLambda7;-><init>(Lcom/android/bips/ui/AddPrintersFragment;Lcom/android/bips/discovery/DiscoveredPrinter;)V

    const p0, 0x7f080018

    .line 225
    invoke-virtual {v0, p0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 228
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object p0

    .line 229
    invoke-static {p0}, Lcom/android/bips/util/DialogUtils;->adapterDialogCutOutMode(Landroid/app/Dialog;)V

    return-void
.end method

.method private updateP2pPreferences()V
    .locals 4

    .line 156
    iget-object v0, p0, Lcom/android/bips/ui/AddPrintersFragment;->mP2pPermissionManager:Lcom/android/bips/P2pPermissionManager;

    invoke-virtual {v0}, Lcom/android/bips/P2pPermissionManager;->isP2pEnabled()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 157
    iget-object v0, p0, Lcom/android/bips/ui/AddPrintersFragment;->mP2pEnablePreference:Landroid/preference/SwitchPreference;

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/preference/SwitchPreference;->setChecked(Z)V

    .line 158
    invoke-virtual {p0}, Landroid/preference/PreferenceFragment;->getPreferenceScreen()Landroid/preference/PreferenceScreen;

    move-result-object v0

    iget-object v2, p0, Lcom/android/bips/ui/AddPrintersFragment;->mFindP2pPrintersPreference:Landroid/preference/Preference;

    invoke-virtual {v0, v2}, Landroid/preference/PreferenceScreen;->addPreference(Landroid/preference/Preference;)Z

    .line 159
    invoke-virtual {p0}, Landroid/preference/PreferenceFragment;->getActivity()Landroid/app/Activity;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 160
    invoke-virtual {v0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v2

    const-string v3, "fix_p2p_permission"

    invoke-virtual {v2, v3, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 163
    invoke-virtual {v0}, Landroid/app/Activity;->finish()V

    goto :goto_0

    .line 166
    :cond_0
    iget-object v0, p0, Lcom/android/bips/ui/AddPrintersFragment;->mP2pEnablePreference:Landroid/preference/SwitchPreference;

    invoke-virtual {v0, v1}, Landroid/preference/SwitchPreference;->setChecked(Z)V

    .line 167
    invoke-virtual {p0}, Landroid/preference/PreferenceFragment;->getPreferenceScreen()Landroid/preference/PreferenceScreen;

    move-result-object v0

    iget-object v1, p0, Lcom/android/bips/ui/AddPrintersFragment;->mFindP2pPrintersPreference:Landroid/preference/Preference;

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 170
    :cond_1
    :goto_0
    invoke-direct {p0}, Lcom/android/bips/ui/AddPrintersFragment;->updateSavedPrinters()V

    return-void
.end method

.method private updateSavedPrinters()V
    .locals 7

    .line 179
    iget-object v0, p0, Lcom/android/bips/ui/AddPrintersFragment;->mPrintService:Lcom/android/bips/BuiltInPrintService;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Lcom/android/bips/BuiltInPrintService;->getDiscovery()Lcom/android/bips/discovery/Discovery;

    move-result-object v0

    .line 180
    invoke-virtual {v0}, Lcom/android/bips/discovery/Discovery;->getSavedPrinters()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->size()I

    move-result v0

    :goto_0
    if-nez v0, :cond_1

    .line 183
    invoke-virtual {p0}, Landroid/preference/PreferenceFragment;->getPreferenceScreen()Landroid/preference/PreferenceScreen;

    move-result-object v0

    iget-object v1, p0, Lcom/android/bips/ui/AddPrintersFragment;->mSavedPrintersCategory:Landroid/preference/PreferenceCategory;

    invoke-virtual {v1}, Landroid/preference/PreferenceCategory;->getKey()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 184
    invoke-virtual {p0}, Landroid/preference/PreferenceFragment;->getPreferenceScreen()Landroid/preference/PreferenceScreen;

    move-result-object v0

    iget-object p0, p0, Lcom/android/bips/ui/AddPrintersFragment;->mSavedPrintersCategory:Landroid/preference/PreferenceCategory;

    invoke-virtual {v0, p0}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    goto :goto_2

    .line 187
    :cond_1
    invoke-virtual {p0}, Landroid/preference/PreferenceFragment;->getPreferenceScreen()Landroid/preference/PreferenceScreen;

    move-result-object v0

    iget-object v2, p0, Lcom/android/bips/ui/AddPrintersFragment;->mSavedPrintersCategory:Landroid/preference/PreferenceCategory;

    invoke-virtual {v2}, Landroid/preference/PreferenceCategory;->getKey()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/preference/PreferenceScreen;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    if-nez v0, :cond_2

    .line 188
    invoke-virtual {p0}, Landroid/preference/PreferenceFragment;->getPreferenceScreen()Landroid/preference/PreferenceScreen;

    move-result-object v0

    iget-object v2, p0, Lcom/android/bips/ui/AddPrintersFragment;->mSavedPrintersCategory:Landroid/preference/PreferenceCategory;

    invoke-virtual {v0, v2}, Landroid/preference/PreferenceScreen;->addPreference(Landroid/preference/Preference;)Z

    .line 191
    :cond_2
    iget-object v0, p0, Lcom/android/bips/ui/AddPrintersFragment;->mSavedPrintersCategory:Landroid/preference/PreferenceCategory;

    invoke-virtual {v0}, Landroid/preference/PreferenceCategory;->removeAll()V

    .line 194
    iget-object v0, p0, Lcom/android/bips/ui/AddPrintersFragment;->mP2pPermissionManager:Lcom/android/bips/P2pPermissionManager;

    invoke-virtual {v0}, Lcom/android/bips/P2pPermissionManager;->isP2pEnabled()Z

    move-result v0

    .line 195
    iget-object v2, p0, Lcom/android/bips/ui/AddPrintersFragment;->mPrintService:Lcom/android/bips/BuiltInPrintService;

    invoke-virtual {v2}, Lcom/android/bips/BuiltInPrintService;->getDiscovery()Lcom/android/bips/discovery/Discovery;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/bips/discovery/Discovery;->getSavedPrinters()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/bips/discovery/DiscoveredPrinter;

    .line 197
    invoke-static {v3}, Lcom/android/bips/p2p/P2pUtils;->isP2p(Lcom/android/bips/discovery/DiscoveredPrinter;)Z

    move-result v4

    if-eqz v4, :cond_3

    if-nez v0, :cond_3

    goto :goto_1

    .line 201
    :cond_3
    new-instance v4, Lcom/android/bips/ui/PrinterPreference;

    invoke-virtual {p0}, Landroid/preference/PreferenceFragment;->getContext()Landroid/content/Context;

    move-result-object v5

    iget-object v6, p0, Lcom/android/bips/ui/AddPrintersFragment;->mPrintService:Lcom/android/bips/BuiltInPrintService;

    invoke-direct {v4, v5, v6, v3, v1}, Lcom/android/bips/ui/PrinterPreference;-><init>(Landroid/content/Context;Lcom/android/bips/BuiltInPrintService;Lcom/android/bips/discovery/DiscoveredPrinter;Z)V

    const/4 v5, 0x2

    .line 203
    invoke-virtual {v4, v5}, Landroid/preference/Preference;->setOrder(I)V

    .line 204
    new-instance v5, Lcom/android/bips/ui/AddPrintersFragment$$ExternalSyntheticLambda5;

    invoke-direct {v5, p0, v3}, Lcom/android/bips/ui/AddPrintersFragment$$ExternalSyntheticLambda5;-><init>(Lcom/android/bips/ui/AddPrintersFragment;Lcom/android/bips/discovery/DiscoveredPrinter;)V

    invoke-virtual {v4, v5}, Landroid/preference/Preference;->setOnPreferenceClickListener(Landroid/preference/Preference$OnPreferenceClickListener;)V

    .line 208
    iget-object v3, p0, Lcom/android/bips/ui/AddPrintersFragment;->mSavedPrintersCategory:Landroid/preference/PreferenceCategory;

    invoke-virtual {v3, v4}, Landroid/preference/PreferenceCategory;->addPreference(Landroid/preference/Preference;)Z

    goto :goto_1

    :cond_4
    :goto_2
    return-void
.end method


# virtual methods
.method public onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 67
    invoke-super {p0, p1}, Landroid/preference/PreferenceFragment;->onCreate(Landroid/os/Bundle;)V

    const/high16 p1, 0x7f0b0000

    .line 68
    invoke-virtual {p0, p1}, Landroid/preference/PreferenceFragment;->addPreferencesFromResource(I)V

    .line 69
    invoke-virtual {p0}, Landroid/preference/PreferenceFragment;->getPreferenceScreen()Landroid/preference/PreferenceScreen;

    move-result-object p1

    const-string v0, "add_by_ip"

    invoke-virtual {p1, v0}, Landroid/preference/PreferenceScreen;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object p1

    iput-object p1, p0, Lcom/android/bips/ui/AddPrintersFragment;->mAddPrinterByIpPreference:Landroid/preference/Preference;

    .line 71
    invoke-virtual {p0}, Landroid/preference/PreferenceFragment;->getPreferenceScreen()Landroid/preference/PreferenceScreen;

    move-result-object p1

    const-string v0, "find_wifi_direct"

    invoke-virtual {p1, v0}, Landroid/preference/PreferenceScreen;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object p1

    iput-object p1, p0, Lcom/android/bips/ui/AddPrintersFragment;->mFindP2pPrintersPreference:Landroid/preference/Preference;

    .line 73
    new-instance v0, Lcom/android/bips/ui/AddPrintersFragment$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0}, Lcom/android/bips/ui/AddPrintersFragment$$ExternalSyntheticLambda3;-><init>(Lcom/android/bips/ui/AddPrintersFragment;)V

    invoke-virtual {p1, v0}, Landroid/preference/Preference;->setOnPreferenceClickListener(Landroid/preference/Preference$OnPreferenceClickListener;)V

    .line 80
    invoke-virtual {p0}, Landroid/preference/PreferenceFragment;->getPreferenceScreen()Landroid/preference/PreferenceScreen;

    move-result-object p1

    const-string v0, "wifi_direct_printing"

    .line 81
    invoke-virtual {p1, v0}, Landroid/preference/PreferenceScreen;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object p1

    check-cast p1, Landroid/preference/SwitchPreference;

    iput-object p1, p0, Lcom/android/bips/ui/AddPrintersFragment;->mP2pEnablePreference:Landroid/preference/SwitchPreference;

    .line 82
    invoke-virtual {p0}, Landroid/preference/PreferenceFragment;->getPreferenceScreen()Landroid/preference/PreferenceScreen;

    move-result-object p1

    const-string v0, "saved_printers"

    .line 83
    invoke-virtual {p1, v0}, Landroid/preference/PreferenceScreen;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object p1

    check-cast p1, Landroid/preference/PreferenceCategory;

    iput-object p1, p0, Lcom/android/bips/ui/AddPrintersFragment;->mSavedPrintersCategory:Landroid/preference/PreferenceCategory;

    return-void
.end method

.method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .locals 0

    .line 138
    invoke-static {}, Lcom/android/bips/BuiltInPrintService;->getInstance()Lcom/android/bips/BuiltInPrintService;

    move-result-object p1

    iput-object p1, p0, Lcom/android/bips/ui/AddPrintersFragment;->mPrintService:Lcom/android/bips/BuiltInPrintService;

    .line 140
    iget-object p1, p0, Lcom/android/bips/ui/AddPrintersFragment;->mAddPrinterByIpPreference:Landroid/preference/Preference;

    new-instance p2, Lcom/android/bips/ui/AddPrintersFragment$$ExternalSyntheticLambda2;

    invoke-direct {p2, p0}, Lcom/android/bips/ui/AddPrintersFragment$$ExternalSyntheticLambda2;-><init>(Lcom/android/bips/ui/AddPrintersFragment;)V

    invoke-virtual {p1, p2}, Landroid/preference/Preference;->setOnPreferenceClickListener(Landroid/preference/Preference$OnPreferenceClickListener;)V

    .line 151
    invoke-direct {p0}, Lcom/android/bips/ui/AddPrintersFragment;->updateSavedPrinters()V

    return-void
.end method

.method public onServiceDisconnected(Landroid/content/ComponentName;)V
    .locals 0

    const/4 p1, 0x0

    .line 175
    iput-object p1, p0, Lcom/android/bips/ui/AddPrintersFragment;->mPrintService:Lcom/android/bips/BuiltInPrintService;

    return-void
.end method

.method public onStart()V
    .locals 4

    .line 88
    invoke-super {p0}, Landroid/preference/PreferenceFragment;->onStart()V

    .line 91
    invoke-virtual {p0}, Landroid/preference/PreferenceFragment;->getActivity()Landroid/app/Activity;

    move-result-object v0

    const v1, 0x7f08003d

    invoke-virtual {v0, v1}, Landroid/app/Activity;->setTitle(I)V

    .line 92
    invoke-virtual {p0}, Landroid/preference/PreferenceFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    new-instance v1, Landroid/content/Intent;

    invoke-virtual {p0}, Landroid/preference/PreferenceFragment;->getContext()Landroid/content/Context;

    move-result-object v2

    const-class v3, Lcom/android/bips/BuiltInPrintService;

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/4 v2, 0x1

    invoke-virtual {v0, v1, p0, v2}, Landroid/content/Context;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    .line 95
    new-instance v0, Lcom/android/bips/P2pPermissionManager;

    invoke-virtual {p0}, Landroid/preference/PreferenceFragment;->getActivity()Landroid/app/Activity;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/android/bips/P2pPermissionManager;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/android/bips/ui/AddPrintersFragment;->mP2pPermissionManager:Lcom/android/bips/P2pPermissionManager;

    .line 96
    invoke-direct {p0}, Lcom/android/bips/ui/AddPrintersFragment;->updateP2pPreferences()V

    .line 98
    invoke-virtual {p0}, Landroid/preference/PreferenceFragment;->getActivity()Landroid/app/Activity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "fix_p2p_permission"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 100
    iget-object v0, p0, Lcom/android/bips/ui/AddPrintersFragment;->mP2pPermissionManager:Lcom/android/bips/P2pPermissionManager;

    new-instance v1, Lcom/android/bips/ui/AddPrintersFragment$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/android/bips/ui/AddPrintersFragment$$ExternalSyntheticLambda0;-><init>(Lcom/android/bips/ui/AddPrintersFragment;)V

    invoke-virtual {v0, v2, v1}, Lcom/android/bips/P2pPermissionManager;->request(ZLcom/android/bips/P2pPermissionManager$P2pPermissionListener;)Lcom/android/bips/P2pPermissionManager$P2pPermissionRequest;

    .line 109
    :cond_0
    iget-object v0, p0, Lcom/android/bips/ui/AddPrintersFragment;->mP2pEnablePreference:Landroid/preference/SwitchPreference;

    new-instance v1, Lcom/android/bips/ui/AddPrintersFragment$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/android/bips/ui/AddPrintersFragment$$ExternalSyntheticLambda1;-><init>(Lcom/android/bips/ui/AddPrintersFragment;)V

    invoke-virtual {v0, v1}, Landroid/preference/SwitchPreference;->setOnPreferenceClickListener(Landroid/preference/Preference$OnPreferenceClickListener;)V

    return-void
.end method

.method public onStop()V
    .locals 1

    .line 129
    invoke-super {p0}, Landroid/preference/PreferenceFragment;->onStop()V

    .line 132
    invoke-virtual {p0}, Landroid/preference/PreferenceFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V

    return-void
.end method
