.class public Lcom/android/bips/util/PriorityLock;
.super Ljava/lang/Object;
.source "PriorityLock.java"


# instance fields
.field private mLocked:Z

.field private mPriorities:Ljava/util/List;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 27
    iput-boolean v0, p0, Lcom/android/bips/util/PriorityLock;->mLocked:Z

    .line 28
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/bips/util/PriorityLock;->mPriorities:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public declared-synchronized lock(I)V
    .locals 3

    monitor-enter p0

    .line 34
    :try_start_0
    iget-boolean v0, p0, Lcom/android/bips/util/PriorityLock;->mLocked:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_2

    .line 35
    iget-object v0, p0, Lcom/android/bips/util/PriorityLock;->mPriorities:Ljava/util/List;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 36
    iget-object v0, p0, Lcom/android/bips/util/PriorityLock;->mPriorities:Ljava/util/List;

    invoke-static {v0}, Ljava/util/Collections;->sort(Ljava/util/List;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 38
    :goto_0
    :try_start_1
    iget-boolean v0, p0, Lcom/android/bips/util/PriorityLock;->mLocked:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/android/bips/util/PriorityLock;->mPriorities:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    sub-int/2addr v2, v1

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-ge p1, v0, :cond_0

    goto :goto_1

    .line 42
    :cond_0
    :try_start_2
    iget-object v0, p0, Lcom/android/bips/util/PriorityLock;->mPriorities:Ljava/util/List;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_3

    :catchall_0
    move-exception p1

    goto :goto_4

    :catchall_1
    move-exception v0

    goto :goto_2

    .line 39
    :cond_1
    :goto_1
    :try_start_3
    invoke-virtual {p0}, Ljava/lang/Object;->wait()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    .line 42
    :goto_2
    :try_start_4
    iget-object v1, p0, Lcom/android/bips/util/PriorityLock;->mPriorities:Ljava/util/List;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v1, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 43
    throw v0

    .line 45
    :cond_2
    :goto_3
    iput-boolean v1, p0, Lcom/android/bips/util/PriorityLock;->mLocked:Z
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 46
    monitor-exit p0

    return-void

    :goto_4
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized unlock()V
    .locals 2

    monitor-enter p0

    .line 52
    :try_start_0
    iget-boolean v0, p0, Lcom/android/bips/util/PriorityLock;->mLocked:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 55
    iput-boolean v0, p0, Lcom/android/bips/util/PriorityLock;->mLocked:Z

    .line 56
    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 57
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    goto :goto_0

    .line 53
    :cond_0
    :try_start_1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "not locked"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 57
    :goto_0
    monitor-exit p0

    throw v0
.end method
