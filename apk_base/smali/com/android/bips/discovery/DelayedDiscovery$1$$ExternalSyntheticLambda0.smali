.class public final synthetic Lcom/android/bips/discovery/DelayedDiscovery$1$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/bips/discovery/DelayedDiscovery$1;

.field public final synthetic f$1:Lcom/android/bips/discovery/DiscoveredPrinter;


# direct methods
.method public synthetic constructor <init>(Lcom/android/bips/discovery/DelayedDiscovery$1;Lcom/android/bips/discovery/DiscoveredPrinter;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/bips/discovery/DelayedDiscovery$1$$ExternalSyntheticLambda0;->f$0:Lcom/android/bips/discovery/DelayedDiscovery$1;

    iput-object p2, p0, Lcom/android/bips/discovery/DelayedDiscovery$1$$ExternalSyntheticLambda0;->f$1:Lcom/android/bips/discovery/DiscoveredPrinter;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/android/bips/discovery/DelayedDiscovery$1$$ExternalSyntheticLambda0;->f$0:Lcom/android/bips/discovery/DelayedDiscovery$1;

    iget-object p0, p0, Lcom/android/bips/discovery/DelayedDiscovery$1$$ExternalSyntheticLambda0;->f$1:Lcom/android/bips/discovery/DiscoveredPrinter;

    invoke-static {v0, p0}, Lcom/android/bips/discovery/DelayedDiscovery$1;->$r8$lambda$qv5yhLZEEUOSH80qDJu3Ttvbm5A(Lcom/android/bips/discovery/DelayedDiscovery$1;Lcom/android/bips/discovery/DiscoveredPrinter;)V

    return-void
.end method
