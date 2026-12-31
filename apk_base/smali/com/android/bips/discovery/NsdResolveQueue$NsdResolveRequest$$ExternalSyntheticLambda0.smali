.class public final synthetic Lcom/android/bips/discovery/NsdResolveQueue$NsdResolveRequest$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/bips/discovery/NsdResolveQueue$NsdResolveRequest;

.field public final synthetic f$1:Landroid/net/nsd/NsdServiceInfo;


# direct methods
.method public synthetic constructor <init>(Lcom/android/bips/discovery/NsdResolveQueue$NsdResolveRequest;Landroid/net/nsd/NsdServiceInfo;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/bips/discovery/NsdResolveQueue$NsdResolveRequest$$ExternalSyntheticLambda0;->f$0:Lcom/android/bips/discovery/NsdResolveQueue$NsdResolveRequest;

    iput-object p2, p0, Lcom/android/bips/discovery/NsdResolveQueue$NsdResolveRequest$$ExternalSyntheticLambda0;->f$1:Landroid/net/nsd/NsdServiceInfo;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/android/bips/discovery/NsdResolveQueue$NsdResolveRequest$$ExternalSyntheticLambda0;->f$0:Lcom/android/bips/discovery/NsdResolveQueue$NsdResolveRequest;

    iget-object p0, p0, Lcom/android/bips/discovery/NsdResolveQueue$NsdResolveRequest$$ExternalSyntheticLambda0;->f$1:Landroid/net/nsd/NsdServiceInfo;

    invoke-static {v0, p0}, Lcom/android/bips/discovery/NsdResolveQueue$NsdResolveRequest;->$r8$lambda$rvJ3icQPb2UoRupDYDIMurcgZBo(Lcom/android/bips/discovery/NsdResolveQueue$NsdResolveRequest;Landroid/net/nsd/NsdServiceInfo;)V

    return-void
.end method
