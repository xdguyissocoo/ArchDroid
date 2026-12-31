.class Lcom/android/bips/LocalPrinter$1;
.super Ljava/lang/Object;
.source "LocalPrinter.java"

# interfaces
.implements Lcom/android/bips/discovery/ConnectionListener;


# instance fields
.field final synthetic this$0:Lcom/android/bips/LocalPrinter;


# direct methods
.method constructor <init>(Lcom/android/bips/LocalPrinter;)V
    .locals 0

    .line 200
    iput-object p1, p0, Lcom/android/bips/LocalPrinter$1;->this$0:Lcom/android/bips/LocalPrinter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onConnectionComplete(Lcom/android/bips/discovery/DiscoveredPrinter;)V
    .locals 0

    if-nez p1, :cond_0

    .line 205
    iget-object p0, p0, Lcom/android/bips/LocalPrinter$1;->this$0:Lcom/android/bips/LocalPrinter;

    const/4 p1, 0x0

    invoke-static {p0, p1}, Lcom/android/bips/LocalPrinter;->-$$Nest$fputmTrackingConnection(Lcom/android/bips/LocalPrinter;Lcom/android/bips/p2p/P2pPrinterConnection;)V

    :cond_0
    return-void
.end method

.method public onConnectionDelayed(Z)V
    .locals 1

    if-eqz p1, :cond_0

    .line 213
    iget-object p0, p0, Lcom/android/bips/LocalPrinter$1;->this$0:Lcom/android/bips/LocalPrinter;

    invoke-static {p0}, Lcom/android/bips/LocalPrinter;->-$$Nest$fgetmPrintService(Lcom/android/bips/LocalPrinter;)Lcom/android/bips/BuiltInPrintService;

    move-result-object p0

    const p1, 0x7f08000e

    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p0

    .line 214
    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    :cond_0
    return-void
.end method
