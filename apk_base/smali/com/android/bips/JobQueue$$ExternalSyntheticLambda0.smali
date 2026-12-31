.class public final synthetic Lcom/android/bips/JobQueue$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Lcom/android/bips/JobQueue;


# direct methods
.method public synthetic constructor <init>(Lcom/android/bips/JobQueue;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/bips/JobQueue$$ExternalSyntheticLambda0;->f$0:Lcom/android/bips/JobQueue;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 0

    .line 0
    iget-object p0, p0, Lcom/android/bips/JobQueue$$ExternalSyntheticLambda0;->f$0:Lcom/android/bips/JobQueue;

    check-cast p1, Lcom/android/bips/LocalPrintJob;

    invoke-static {p0, p1}, Lcom/android/bips/JobQueue;->$r8$lambda$8qlTyfz4EktxMc_JWES4iuC-PfI(Lcom/android/bips/JobQueue;Lcom/android/bips/LocalPrintJob;)V

    return-void
.end method
