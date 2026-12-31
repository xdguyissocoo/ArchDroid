.class Lcom/android/bips/ui/FindP2pPrintersFragment$P2pListener;
.super Ljava/lang/Object;
.source "FindP2pPrintersFragment.java"

# interfaces
.implements Lcom/android/bips/p2p/P2pPeerListener;


# instance fields
.field final synthetic this$0:Lcom/android/bips/ui/FindP2pPrintersFragment;


# direct methods
.method public static synthetic $r8$lambda$nLSOKjr7gQWzYTgRUrIp4Det2wc(Lcom/android/bips/ui/FindP2pPrintersFragment$P2pListener;Landroid/net/wifi/p2p/WifiP2pDevice;Landroid/preference/Preference;)Z
    .locals 0

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/bips/ui/FindP2pPrintersFragment$P2pListener;->lambda$onPeerFound$0(Landroid/net/wifi/p2p/WifiP2pDevice;Landroid/preference/Preference;)Z

    move-result p0

    return p0
.end method

.method private constructor <init>(Lcom/android/bips/ui/FindP2pPrintersFragment;)V
    .locals 0

    .line 107
    iput-object p1, p0, Lcom/android/bips/ui/FindP2pPrintersFragment$P2pListener;->this$0:Lcom/android/bips/ui/FindP2pPrintersFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/bips/ui/FindP2pPrintersFragment;Lcom/android/bips/ui/FindP2pPrintersFragment$P2pListener-IA;)V
    .locals 0

    .line 0
    invoke-direct {p0, p1}, Lcom/android/bips/ui/FindP2pPrintersFragment$P2pListener;-><init>(Lcom/android/bips/ui/FindP2pPrintersFragment;)V

    return-void
.end method

.method private getPrinterPreference(Landroid/net/Uri;)Lcom/android/bips/ui/PrinterPreference;
    .locals 3

    const/4 v0, 0x0

    .line 160
    :goto_0
    iget-object v1, p0, Lcom/android/bips/ui/FindP2pPrintersFragment$P2pListener;->this$0:Lcom/android/bips/ui/FindP2pPrintersFragment;

    invoke-static {v1}, Lcom/android/bips/ui/FindP2pPrintersFragment;->-$$Nest$fgetmAvailableCategory(Lcom/android/bips/ui/FindP2pPrintersFragment;)Landroid/preference/PreferenceCategory;

    move-result-object v1

    invoke-virtual {v1}, Landroid/preference/PreferenceCategory;->getPreferenceCount()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 161
    iget-object v1, p0, Lcom/android/bips/ui/FindP2pPrintersFragment$P2pListener;->this$0:Lcom/android/bips/ui/FindP2pPrintersFragment;

    invoke-static {v1}, Lcom/android/bips/ui/FindP2pPrintersFragment;->-$$Nest$fgetmAvailableCategory(Lcom/android/bips/ui/FindP2pPrintersFragment;)Landroid/preference/PreferenceCategory;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/preference/PreferenceCategory;->getPreference(I)Landroid/preference/Preference;

    move-result-object v1

    .line 162
    instance-of v2, v1, Lcom/android/bips/ui/PrinterPreference;

    if-eqz v2, :cond_0

    check-cast v1, Lcom/android/bips/ui/PrinterPreference;

    .line 163
    invoke-virtual {v1}, Lcom/android/bips/ui/PrinterPreference;->getPrinter()Lcom/android/bips/discovery/DiscoveredPrinter;

    move-result-object v2

    iget-object v2, v2, Lcom/android/bips/discovery/DiscoveredPrinter;->path:Landroid/net/Uri;

    invoke-virtual {v2, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    return-object v1

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method private synthetic lambda$onPeerFound$0(Landroid/net/wifi/p2p/WifiP2pDevice;Landroid/preference/Preference;)Z
    .locals 1

    .line 133
    new-instance p2, Lcom/android/bips/ui/AddP2pPrinterDialog;

    iget-object p0, p0, Lcom/android/bips/ui/FindP2pPrintersFragment$P2pListener;->this$0:Lcom/android/bips/ui/FindP2pPrintersFragment;

    invoke-static {p0}, Lcom/android/bips/ui/FindP2pPrintersFragment;->-$$Nest$fgetmPrintService(Lcom/android/bips/ui/FindP2pPrintersFragment;)Lcom/android/bips/BuiltInPrintService;

    move-result-object v0

    invoke-direct {p2, p0, v0, p1}, Lcom/android/bips/ui/AddP2pPrinterDialog;-><init>(Landroid/app/Fragment;Lcom/android/bips/BuiltInPrintService;Landroid/net/wifi/p2p/WifiP2pDevice;)V

    .line 134
    invoke-virtual {p2}, Landroid/app/AlertDialog;->show()V

    .line 135
    invoke-static {p2}, Lcom/android/bips/util/DialogUtils;->adapterDialogCutOutMode(Landroid/app/Dialog;)V

    const/4 p0, 0x1

    return p0
.end method


# virtual methods
.method public onPeerFound(Landroid/net/wifi/p2p/WifiP2pDevice;)V
    .locals 5

    .line 111
    iget-object v0, p0, Lcom/android/bips/ui/FindP2pPrintersFragment$P2pListener;->this$0:Lcom/android/bips/ui/FindP2pPrintersFragment;

    invoke-static {v0}, Lcom/android/bips/ui/FindP2pPrintersFragment;->-$$Nest$fgetmPrintService(Lcom/android/bips/ui/FindP2pPrintersFragment;)Lcom/android/bips/BuiltInPrintService;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 115
    :cond_0
    invoke-static {p1}, Lcom/android/bips/discovery/P2pDiscovery;->toPrinter(Landroid/net/wifi/p2p/WifiP2pDevice;)Lcom/android/bips/discovery/DiscoveredPrinter;

    move-result-object v0

    .line 118
    iget-object v1, p0, Lcom/android/bips/ui/FindP2pPrintersFragment$P2pListener;->this$0:Lcom/android/bips/ui/FindP2pPrintersFragment;

    invoke-static {v1}, Lcom/android/bips/ui/FindP2pPrintersFragment;->-$$Nest$fgetmPrintService(Lcom/android/bips/ui/FindP2pPrintersFragment;)Lcom/android/bips/BuiltInPrintService;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/bips/BuiltInPrintService;->getP2pDiscovery()Lcom/android/bips/discovery/P2pDiscovery;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/bips/discovery/SavedDiscovery;->getSavedPrinters()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/bips/discovery/DiscoveredPrinter;

    .line 119
    iget-object v2, v2, Lcom/android/bips/discovery/DiscoveredPrinter;->path:Landroid/net/Uri;

    iget-object v3, v0, Lcom/android/bips/discovery/DiscoveredPrinter;->path:Landroid/net/Uri;

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    return-void

    .line 125
    :cond_2
    invoke-virtual {v0}, Lcom/android/bips/discovery/DiscoveredPrinter;->getUri()Landroid/net/Uri;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/bips/ui/FindP2pPrintersFragment$P2pListener;->getPrinterPreference(Landroid/net/Uri;)Lcom/android/bips/ui/PrinterPreference;

    move-result-object v1

    if-eqz v1, :cond_3

    .line 127
    invoke-virtual {v1, v0}, Lcom/android/bips/ui/PrinterPreference;->updatePrinter(Lcom/android/bips/discovery/DiscoveredPrinter;)V

    goto :goto_0

    .line 129
    :cond_3
    new-instance v1, Lcom/android/bips/ui/PrinterPreference;

    iget-object v2, p0, Lcom/android/bips/ui/FindP2pPrintersFragment$P2pListener;->this$0:Lcom/android/bips/ui/FindP2pPrintersFragment;

    invoke-virtual {v2}, Landroid/preference/PreferenceFragment;->getContext()Landroid/content/Context;

    move-result-object v2

    iget-object v3, p0, Lcom/android/bips/ui/FindP2pPrintersFragment$P2pListener;->this$0:Lcom/android/bips/ui/FindP2pPrintersFragment;

    invoke-static {v3}, Lcom/android/bips/ui/FindP2pPrintersFragment;->-$$Nest$fgetmPrintService(Lcom/android/bips/ui/FindP2pPrintersFragment;)Lcom/android/bips/BuiltInPrintService;

    move-result-object v3

    const/4 v4, 0x1

    invoke-direct {v1, v2, v3, v0, v4}, Lcom/android/bips/ui/PrinterPreference;-><init>(Landroid/content/Context;Lcom/android/bips/BuiltInPrintService;Lcom/android/bips/discovery/DiscoveredPrinter;Z)V

    .line 130
    new-instance v0, Lcom/android/bips/ui/FindP2pPrintersFragment$P2pListener$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p1}, Lcom/android/bips/ui/FindP2pPrintersFragment$P2pListener$$ExternalSyntheticLambda0;-><init>(Lcom/android/bips/ui/FindP2pPrintersFragment$P2pListener;Landroid/net/wifi/p2p/WifiP2pDevice;)V

    invoke-virtual {v1, v0}, Landroid/preference/Preference;->setOnPreferenceClickListener(Landroid/preference/Preference$OnPreferenceClickListener;)V

    .line 139
    iget-object p0, p0, Lcom/android/bips/ui/FindP2pPrintersFragment$P2pListener;->this$0:Lcom/android/bips/ui/FindP2pPrintersFragment;

    invoke-static {p0}, Lcom/android/bips/ui/FindP2pPrintersFragment;->-$$Nest$fgetmAvailableCategory(Lcom/android/bips/ui/FindP2pPrintersFragment;)Landroid/preference/PreferenceCategory;

    move-result-object p0

    invoke-virtual {p0, v1}, Landroid/preference/PreferenceCategory;->addPreference(Landroid/preference/Preference;)Z

    :goto_0
    return-void
.end method

.method public onPeerLost(Landroid/net/wifi/p2p/WifiP2pDevice;)V
    .locals 1

    .line 146
    iget-object v0, p0, Lcom/android/bips/ui/FindP2pPrintersFragment$P2pListener;->this$0:Lcom/android/bips/ui/FindP2pPrintersFragment;

    invoke-static {v0}, Lcom/android/bips/ui/FindP2pPrintersFragment;->-$$Nest$fgetmPrintService(Lcom/android/bips/ui/FindP2pPrintersFragment;)Lcom/android/bips/BuiltInPrintService;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 150
    :cond_0
    invoke-static {p1}, Lcom/android/bips/discovery/P2pDiscovery;->toPrinter(Landroid/net/wifi/p2p/WifiP2pDevice;)Lcom/android/bips/discovery/DiscoveredPrinter;

    move-result-object p1

    .line 153
    iget-object p1, p1, Lcom/android/bips/discovery/DiscoveredPrinter;->path:Landroid/net/Uri;

    invoke-direct {p0, p1}, Lcom/android/bips/ui/FindP2pPrintersFragment$P2pListener;->getPrinterPreference(Landroid/net/Uri;)Lcom/android/bips/ui/PrinterPreference;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 155
    iget-object p0, p0, Lcom/android/bips/ui/FindP2pPrintersFragment$P2pListener;->this$0:Lcom/android/bips/ui/FindP2pPrintersFragment;

    invoke-static {p0}, Lcom/android/bips/ui/FindP2pPrintersFragment;->-$$Nest$fgetmAvailableCategory(Lcom/android/bips/ui/FindP2pPrintersFragment;)Landroid/preference/PreferenceCategory;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/preference/PreferenceCategory;->removePreference(Landroid/preference/Preference;)Z

    :cond_1
    return-void
.end method
