.class Lcom/android/bips/discovery/ManualDiscovery$CapabilitiesFinder$1;
.super Ljava/lang/Object;
.source "ManualDiscovery.java"

# interfaces
.implements Lcom/android/bips/ipp/CapabilitiesCache$OnLocalPrinterCapabilities;


# instance fields
.field final synthetic this$1:Lcom/android/bips/discovery/ManualDiscovery$CapabilitiesFinder;

.field final synthetic val$this$0:Lcom/android/bips/discovery/ManualDiscovery;

.field final synthetic val$uri:Landroid/net/Uri;


# direct methods
.method constructor <init>(Lcom/android/bips/discovery/ManualDiscovery$CapabilitiesFinder;Lcom/android/bips/discovery/ManualDiscovery;Landroid/net/Uri;)V
    .locals 0

    .line 173
    iput-object p1, p0, Lcom/android/bips/discovery/ManualDiscovery$CapabilitiesFinder$1;->this$1:Lcom/android/bips/discovery/ManualDiscovery$CapabilitiesFinder;

    iput-object p2, p0, Lcom/android/bips/discovery/ManualDiscovery$CapabilitiesFinder$1;->val$this$0:Lcom/android/bips/discovery/ManualDiscovery;

    iput-object p3, p0, Lcom/android/bips/discovery/ManualDiscovery$CapabilitiesFinder$1;->val$uri:Landroid/net/Uri;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCapabilities(Lcom/android/bips/jni/LocalPrinterCapabilities;)V
    .locals 1

    .line 176
    iget-object v0, p0, Lcom/android/bips/discovery/ManualDiscovery$CapabilitiesFinder$1;->this$1:Lcom/android/bips/discovery/ManualDiscovery$CapabilitiesFinder;

    invoke-static {v0}, Lcom/android/bips/discovery/ManualDiscovery$CapabilitiesFinder;->-$$Nest$fgetmRequests(Lcom/android/bips/discovery/ManualDiscovery$CapabilitiesFinder;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p0}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 177
    iget-object v0, p0, Lcom/android/bips/discovery/ManualDiscovery$CapabilitiesFinder$1;->this$1:Lcom/android/bips/discovery/ManualDiscovery$CapabilitiesFinder;

    iget-object p0, p0, Lcom/android/bips/discovery/ManualDiscovery$CapabilitiesFinder$1;->val$uri:Landroid/net/Uri;

    invoke-virtual {v0, p0, p1}, Lcom/android/bips/discovery/ManualDiscovery$CapabilitiesFinder;->handleCapabilities(Landroid/net/Uri;Lcom/android/bips/jni/LocalPrinterCapabilities;)V

    return-void
.end method
