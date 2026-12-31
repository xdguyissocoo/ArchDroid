.class public final synthetic Lcom/android/bips/ipp/CapabilitiesCache$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public final synthetic f$0:Lcom/android/bips/ipp/CapabilitiesCache;

.field public final synthetic f$1:Lcom/android/bips/discovery/DiscoveredPrinter;

.field public final synthetic f$2:Z


# direct methods
.method public synthetic constructor <init>(Lcom/android/bips/ipp/CapabilitiesCache;Lcom/android/bips/discovery/DiscoveredPrinter;Z)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/bips/ipp/CapabilitiesCache$$ExternalSyntheticLambda0;->f$0:Lcom/android/bips/ipp/CapabilitiesCache;

    iput-object p2, p0, Lcom/android/bips/ipp/CapabilitiesCache$$ExternalSyntheticLambda0;->f$1:Lcom/android/bips/discovery/DiscoveredPrinter;

    iput-boolean p3, p0, Lcom/android/bips/ipp/CapabilitiesCache$$ExternalSyntheticLambda0;->f$2:Z

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/android/bips/ipp/CapabilitiesCache$$ExternalSyntheticLambda0;->f$0:Lcom/android/bips/ipp/CapabilitiesCache;

    iget-object v1, p0, Lcom/android/bips/ipp/CapabilitiesCache$$ExternalSyntheticLambda0;->f$1:Lcom/android/bips/discovery/DiscoveredPrinter;

    iget-boolean p0, p0, Lcom/android/bips/ipp/CapabilitiesCache$$ExternalSyntheticLambda0;->f$2:Z

    check-cast p1, Landroid/net/Uri;

    invoke-static {v0, v1, p0, p1}, Lcom/android/bips/ipp/CapabilitiesCache;->$r8$lambda$CA86nmHt9L1PmeliWWqt9L7IyL0(Lcom/android/bips/ipp/CapabilitiesCache;Lcom/android/bips/discovery/DiscoveredPrinter;ZLandroid/net/Uri;)Lcom/android/bips/ipp/CapabilitiesCache$Request;

    move-result-object p0

    return-object p0
.end method
