.class public final synthetic Lcom/android/bips/discovery/ManualDiscovery$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/android/bips/ipp/CapabilitiesCache$OnLocalPrinterCapabilities;


# instance fields
.field public final synthetic f$0:Lcom/android/bips/discovery/ManualDiscovery;

.field public final synthetic f$1:Lcom/android/bips/discovery/DiscoveredPrinter;


# direct methods
.method public synthetic constructor <init>(Lcom/android/bips/discovery/ManualDiscovery;Lcom/android/bips/discovery/DiscoveredPrinter;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/bips/discovery/ManualDiscovery$$ExternalSyntheticLambda1;->f$0:Lcom/android/bips/discovery/ManualDiscovery;

    iput-object p2, p0, Lcom/android/bips/discovery/ManualDiscovery$$ExternalSyntheticLambda1;->f$1:Lcom/android/bips/discovery/DiscoveredPrinter;

    return-void
.end method


# virtual methods
.method public final onCapabilities(Lcom/android/bips/jni/LocalPrinterCapabilities;)V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/android/bips/discovery/ManualDiscovery$$ExternalSyntheticLambda1;->f$0:Lcom/android/bips/discovery/ManualDiscovery;

    iget-object p0, p0, Lcom/android/bips/discovery/ManualDiscovery$$ExternalSyntheticLambda1;->f$1:Lcom/android/bips/discovery/DiscoveredPrinter;

    invoke-static {v0, p0, p1}, Lcom/android/bips/discovery/ManualDiscovery;->$r8$lambda$96RpvSiLI3nn2RiVKDNL-uSI51o(Lcom/android/bips/discovery/ManualDiscovery;Lcom/android/bips/discovery/DiscoveredPrinter;Lcom/android/bips/jni/LocalPrinterCapabilities;)V

    return-void
.end method
