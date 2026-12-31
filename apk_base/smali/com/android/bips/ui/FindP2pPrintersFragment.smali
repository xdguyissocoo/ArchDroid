.class public Lcom/android/bips/ui/FindP2pPrintersFragment;
.super Landroid/preference/PreferenceFragment;
.source "FindP2pPrintersFragment.java"

# interfaces
.implements Landroid/content/ServiceConnection;


# static fields
.field private static final TAG:Ljava/lang/String;


# instance fields
.field private mAvailableCategory:Landroid/preference/PreferenceCategory;

.field private mPeerDiscoveryListener:Lcom/android/bips/ui/FindP2pPrintersFragment$P2pListener;

.field private mPrintService:Lcom/android/bips/BuiltInPrintService;


# direct methods
.method static bridge synthetic -$$Nest$fgetmAvailableCategory(Lcom/android/bips/ui/FindP2pPrintersFragment;)Landroid/preference/PreferenceCategory;
    .locals 0

    .line 0
    iget-object p0, p0, Lcom/android/bips/ui/FindP2pPrintersFragment;->mAvailableCategory:Landroid/preference/PreferenceCategory;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmPrintService(Lcom/android/bips/ui/FindP2pPrintersFragment;)Lcom/android/bips/BuiltInPrintService;
    .locals 0

    .line 0
    iget-object p0, p0, Lcom/android/bips/ui/FindP2pPrintersFragment;->mPrintService:Lcom/android/bips/BuiltInPrintService;

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 1

    .line 49
    const-class v0, Lcom/android/bips/ui/FindP2pPrintersFragment;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/bips/ui/FindP2pPrintersFragment;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 48
    invoke-direct {p0}, Landroid/preference/PreferenceFragment;-><init>()V

    return-void
.end method


# virtual methods
.method public onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 60
    invoke-super {p0, p1}, Landroid/preference/PreferenceFragment;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0b0001

    .line 61
    invoke-virtual {p0, p1}, Landroid/preference/PreferenceFragment;->addPreferencesFromResource(I)V

    .line 62
    invoke-virtual {p0}, Landroid/preference/PreferenceFragment;->getPreferenceScreen()Landroid/preference/PreferenceScreen;

    move-result-object p1

    const-string v0, "available"

    .line 63
    invoke-virtual {p1, v0}, Landroid/preference/PreferenceScreen;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object p1

    check-cast p1, Landroid/preference/PreferenceCategory;

    iput-object p1, p0, Lcom/android/bips/ui/FindP2pPrintersFragment;->mAvailableCategory:Landroid/preference/PreferenceCategory;

    return-void
.end method

.method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .locals 0

    .line 90
    invoke-static {}, Lcom/android/bips/BuiltInPrintService;->getInstance()Lcom/android/bips/BuiltInPrintService;

    move-result-object p1

    iput-object p1, p0, Lcom/android/bips/ui/FindP2pPrintersFragment;->mPrintService:Lcom/android/bips/BuiltInPrintService;

    if-nez p1, :cond_0

    return-void

    .line 95
    :cond_0
    iget-object p1, p0, Lcom/android/bips/ui/FindP2pPrintersFragment;->mPeerDiscoveryListener:Lcom/android/bips/ui/FindP2pPrintersFragment$P2pListener;

    if-nez p1, :cond_1

    .line 96
    new-instance p1, Lcom/android/bips/ui/FindP2pPrintersFragment$P2pListener;

    const/4 p2, 0x0

    invoke-direct {p1, p0, p2}, Lcom/android/bips/ui/FindP2pPrintersFragment$P2pListener;-><init>(Lcom/android/bips/ui/FindP2pPrintersFragment;Lcom/android/bips/ui/FindP2pPrintersFragment$P2pListener-IA;)V

    iput-object p1, p0, Lcom/android/bips/ui/FindP2pPrintersFragment;->mPeerDiscoveryListener:Lcom/android/bips/ui/FindP2pPrintersFragment$P2pListener;

    .line 97
    iget-object p1, p0, Lcom/android/bips/ui/FindP2pPrintersFragment;->mPrintService:Lcom/android/bips/BuiltInPrintService;

    invoke-virtual {p1}, Lcom/android/bips/BuiltInPrintService;->getP2pMonitor()Lcom/android/bips/p2p/P2pMonitor;

    move-result-object p1

    iget-object p0, p0, Lcom/android/bips/ui/FindP2pPrintersFragment;->mPeerDiscoveryListener:Lcom/android/bips/ui/FindP2pPrintersFragment$P2pListener;

    invoke-virtual {p1, p0}, Lcom/android/bips/p2p/P2pMonitor;->discover(Lcom/android/bips/p2p/P2pPeerListener;)V

    :cond_1
    return-void
.end method

.method public onServiceDisconnected(Landroid/content/ComponentName;)V
    .locals 0

    const/4 p1, 0x0

    .line 103
    iput-object p1, p0, Lcom/android/bips/ui/FindP2pPrintersFragment;->mPrintService:Lcom/android/bips/BuiltInPrintService;

    return-void
.end method

.method public onStart()V
    .locals 4

    .line 68
    invoke-super {p0}, Landroid/preference/PreferenceFragment;->onStart()V

    .line 70
    invoke-virtual {p0}, Landroid/preference/PreferenceFragment;->getActivity()Landroid/app/Activity;

    move-result-object v0

    const v1, 0x7f080042

    invoke-virtual {v0, v1}, Landroid/app/Activity;->setTitle(I)V

    .line 71
    invoke-virtual {p0}, Landroid/preference/PreferenceFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    new-instance v1, Landroid/content/Intent;

    invoke-virtual {p0}, Landroid/preference/PreferenceFragment;->getContext()Landroid/content/Context;

    move-result-object v2

    const-class v3, Lcom/android/bips/BuiltInPrintService;

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/4 v2, 0x1

    invoke-virtual {v0, v1, p0, v2}, Landroid/content/Context;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    return-void
.end method

.method public onStop()V
    .locals 3

    .line 77
    invoke-super {p0}, Landroid/preference/PreferenceFragment;->onStop()V

    .line 79
    iget-object v0, p0, Lcom/android/bips/ui/FindP2pPrintersFragment;->mPeerDiscoveryListener:Lcom/android/bips/ui/FindP2pPrintersFragment$P2pListener;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 80
    iget-object v0, p0, Lcom/android/bips/ui/FindP2pPrintersFragment;->mPrintService:Lcom/android/bips/BuiltInPrintService;

    invoke-virtual {v0}, Lcom/android/bips/BuiltInPrintService;->getP2pMonitor()Lcom/android/bips/p2p/P2pMonitor;

    move-result-object v0

    iget-object v2, p0, Lcom/android/bips/ui/FindP2pPrintersFragment;->mPeerDiscoveryListener:Lcom/android/bips/ui/FindP2pPrintersFragment$P2pListener;

    invoke-virtual {v0, v2}, Lcom/android/bips/p2p/P2pMonitor;->stopDiscover(Lcom/android/bips/p2p/P2pPeerListener;)V

    .line 81
    iput-object v1, p0, Lcom/android/bips/ui/FindP2pPrintersFragment;->mPeerDiscoveryListener:Lcom/android/bips/ui/FindP2pPrintersFragment$P2pListener;

    .line 83
    :cond_0
    invoke-virtual {p0}, Landroid/preference/PreferenceFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V

    .line 84
    iput-object v1, p0, Lcom/android/bips/ui/FindP2pPrintersFragment;->mPrintService:Lcom/android/bips/BuiltInPrintService;

    return-void
.end method
