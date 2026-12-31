.class public final synthetic Lcom/android/bips/ui/FindP2pPrintersFragment$P2pListener$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Landroid/preference/Preference$OnPreferenceClickListener;


# instance fields
.field public final synthetic f$0:Lcom/android/bips/ui/FindP2pPrintersFragment$P2pListener;

.field public final synthetic f$1:Landroid/net/wifi/p2p/WifiP2pDevice;


# direct methods
.method public synthetic constructor <init>(Lcom/android/bips/ui/FindP2pPrintersFragment$P2pListener;Landroid/net/wifi/p2p/WifiP2pDevice;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/bips/ui/FindP2pPrintersFragment$P2pListener$$ExternalSyntheticLambda0;->f$0:Lcom/android/bips/ui/FindP2pPrintersFragment$P2pListener;

    iput-object p2, p0, Lcom/android/bips/ui/FindP2pPrintersFragment$P2pListener$$ExternalSyntheticLambda0;->f$1:Landroid/net/wifi/p2p/WifiP2pDevice;

    return-void
.end method


# virtual methods
.method public final onPreferenceClick(Landroid/preference/Preference;)Z
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/android/bips/ui/FindP2pPrintersFragment$P2pListener$$ExternalSyntheticLambda0;->f$0:Lcom/android/bips/ui/FindP2pPrintersFragment$P2pListener;

    iget-object p0, p0, Lcom/android/bips/ui/FindP2pPrintersFragment$P2pListener$$ExternalSyntheticLambda0;->f$1:Landroid/net/wifi/p2p/WifiP2pDevice;

    invoke-static {v0, p0, p1}, Lcom/android/bips/ui/FindP2pPrintersFragment$P2pListener;->$r8$lambda$nLSOKjr7gQWzYTgRUrIp4Det2wc(Lcom/android/bips/ui/FindP2pPrintersFragment$P2pListener;Landroid/net/wifi/p2p/WifiP2pDevice;Landroid/preference/Preference;)Z

    move-result p0

    return p0
.end method
