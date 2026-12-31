.class public final synthetic Lcom/android/bips/ui/AddPrintersFragment$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Landroid/preference/Preference$OnPreferenceClickListener;


# instance fields
.field public final synthetic f$0:Lcom/android/bips/ui/AddPrintersFragment;

.field public final synthetic f$1:Lcom/android/bips/discovery/DiscoveredPrinter;


# direct methods
.method public synthetic constructor <init>(Lcom/android/bips/ui/AddPrintersFragment;Lcom/android/bips/discovery/DiscoveredPrinter;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/bips/ui/AddPrintersFragment$$ExternalSyntheticLambda5;->f$0:Lcom/android/bips/ui/AddPrintersFragment;

    iput-object p2, p0, Lcom/android/bips/ui/AddPrintersFragment$$ExternalSyntheticLambda5;->f$1:Lcom/android/bips/discovery/DiscoveredPrinter;

    return-void
.end method


# virtual methods
.method public final onPreferenceClick(Landroid/preference/Preference;)Z
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/android/bips/ui/AddPrintersFragment$$ExternalSyntheticLambda5;->f$0:Lcom/android/bips/ui/AddPrintersFragment;

    iget-object p0, p0, Lcom/android/bips/ui/AddPrintersFragment$$ExternalSyntheticLambda5;->f$1:Lcom/android/bips/discovery/DiscoveredPrinter;

    invoke-static {v0, p0, p1}, Lcom/android/bips/ui/AddPrintersFragment;->$r8$lambda$v73JD08wfTUy8Np_Nc-bwWDGjAw(Lcom/android/bips/ui/AddPrintersFragment;Lcom/android/bips/discovery/DiscoveredPrinter;Landroid/preference/Preference;)Z

    move-result p0

    return p0
.end method
