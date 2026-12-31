.class public final synthetic Lcom/android/bips/ui/AddPrintersFragment$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/android/bips/ui/AddPrintersFragment;

.field public final synthetic f$1:Lcom/android/bips/discovery/DiscoveredPrinter;


# direct methods
.method public synthetic constructor <init>(Lcom/android/bips/ui/AddPrintersFragment;Lcom/android/bips/discovery/DiscoveredPrinter;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/bips/ui/AddPrintersFragment$$ExternalSyntheticLambda7;->f$0:Lcom/android/bips/ui/AddPrintersFragment;

    iput-object p2, p0, Lcom/android/bips/ui/AddPrintersFragment$$ExternalSyntheticLambda7;->f$1:Lcom/android/bips/discovery/DiscoveredPrinter;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/android/bips/ui/AddPrintersFragment$$ExternalSyntheticLambda7;->f$0:Lcom/android/bips/ui/AddPrintersFragment;

    iget-object p0, p0, Lcom/android/bips/ui/AddPrintersFragment$$ExternalSyntheticLambda7;->f$1:Lcom/android/bips/discovery/DiscoveredPrinter;

    invoke-static {v0, p0, p1, p2}, Lcom/android/bips/ui/AddPrintersFragment;->$r8$lambda$3nTtHePqUa_lQRq0GMTTVSlMgK4(Lcom/android/bips/ui/AddPrintersFragment;Lcom/android/bips/discovery/DiscoveredPrinter;Landroid/content/DialogInterface;I)V

    return-void
.end method
