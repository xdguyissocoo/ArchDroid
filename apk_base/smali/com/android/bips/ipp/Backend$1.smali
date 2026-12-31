.class Lcom/android/bips/ipp/Backend$1;
.super Lcom/android/bips/ipp/GetCapabilitiesTask;
.source "Backend.java"


# instance fields
.field final synthetic this$0:Lcom/android/bips/ipp/Backend;

.field final synthetic val$capabilitiesConsumer:Ljava/util/function/Consumer;


# direct methods
.method constructor <init>(Lcom/android/bips/ipp/Backend;Lcom/android/bips/ipp/Backend;Landroid/net/Uri;JZLjava/util/function/Consumer;)V
    .locals 6

    .line 103
    iput-object p1, p0, Lcom/android/bips/ipp/Backend$1;->this$0:Lcom/android/bips/ipp/Backend;

    iput-object p7, p0, Lcom/android/bips/ipp/Backend$1;->val$capabilitiesConsumer:Ljava/util/function/Consumer;

    move-object v0, p0

    move-object v1, p2

    move-object v2, p3

    move-wide v3, p4

    move v5, p6

    invoke-direct/range {v0 .. v5}, Lcom/android/bips/ipp/GetCapabilitiesTask;-><init>(Lcom/android/bips/ipp/Backend;Landroid/net/Uri;JZ)V

    return-void
.end method


# virtual methods
.method protected onPostExecute(Lcom/android/bips/jni/LocalPrinterCapabilities;)V
    .locals 0

    .line 106
    iget-object p0, p0, Lcom/android/bips/ipp/Backend$1;->val$capabilitiesConsumer:Ljava/util/function/Consumer;

    invoke-interface {p0, p1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    return-void
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 103
    check-cast p1, Lcom/android/bips/jni/LocalPrinterCapabilities;

    invoke-virtual {p0, p1}, Lcom/android/bips/ipp/Backend$1;->onPostExecute(Lcom/android/bips/jni/LocalPrinterCapabilities;)V

    return-void
.end method
