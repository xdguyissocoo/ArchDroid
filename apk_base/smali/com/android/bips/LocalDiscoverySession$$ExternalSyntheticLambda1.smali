.class public final synthetic Lcom/android/bips/LocalDiscoverySession$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public final synthetic f$0:Lcom/android/bips/LocalDiscoverySession;

.field public final synthetic f$1:Lcom/android/bips/discovery/DiscoveredPrinter;


# direct methods
.method public synthetic constructor <init>(Lcom/android/bips/LocalDiscoverySession;Lcom/android/bips/discovery/DiscoveredPrinter;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/bips/LocalDiscoverySession$$ExternalSyntheticLambda1;->f$0:Lcom/android/bips/LocalDiscoverySession;

    iput-object p2, p0, Lcom/android/bips/LocalDiscoverySession$$ExternalSyntheticLambda1;->f$1:Lcom/android/bips/discovery/DiscoveredPrinter;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/android/bips/LocalDiscoverySession$$ExternalSyntheticLambda1;->f$0:Lcom/android/bips/LocalDiscoverySession;

    iget-object p0, p0, Lcom/android/bips/LocalDiscoverySession$$ExternalSyntheticLambda1;->f$1:Lcom/android/bips/discovery/DiscoveredPrinter;

    check-cast p1, Landroid/print/PrinterId;

    invoke-static {v0, p0, p1}, Lcom/android/bips/LocalDiscoverySession;->$r8$lambda$VMy9Hw0eLOD972UJ7KuyAvqdybE(Lcom/android/bips/LocalDiscoverySession;Lcom/android/bips/discovery/DiscoveredPrinter;Landroid/print/PrinterId;)Lcom/android/bips/LocalPrinter;

    move-result-object p0

    return-object p0
.end method
