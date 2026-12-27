.class public Lcom/mediatek/ngin3d/BatchPropertyModification;
.super Lcom/mediatek/ngin3d/Transaction;
.source "BatchPropertyModification.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/ngin3d/BatchPropertyModification$PropertyModification;
    }
.end annotation


# static fields
.field private static final MAX_OPERATIONS:I = 0xbb8


# instance fields
.field private mDone:Z


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 48
    invoke-direct {p0}, Lcom/mediatek/ngin3d/Transaction;-><init>()V

    return-void
.end method

.method static synthetic access$0(Lcom/mediatek/ngin3d/BatchPropertyModification;Z)V
    .locals 0

    .prologue
    .line 51
    iput-boolean p1, p0, Lcom/mediatek/ngin3d/BatchPropertyModification;->mDone:Z

    return-void
.end method


# virtual methods
.method public addPropertyModification(Lcom/mediatek/ngin3d/Actor;Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;)V
    .locals 2
    .param p1, "target"    # Lcom/mediatek/ngin3d/Actor;
    .param p2, "property"    # Lcom/mediatek/ngin3d/Property;
    .param p3, "value"    # Ljava/lang/Object;

    .prologue
    .line 78
    invoke-static {}, Lcom/mediatek/ngin3d/BatchPropertyModification;->getModificationList()Ljava/util/List;

    move-result-object v0

    new-instance v1, Lcom/mediatek/ngin3d/BatchPropertyModification$PropertyModification;

    invoke-direct {v1, p0, p1, p2}, Lcom/mediatek/ngin3d/BatchPropertyModification$PropertyModification;-><init>(Lcom/mediatek/ngin3d/BatchPropertyModification;Lcom/mediatek/ngin3d/Actor;Lcom/mediatek/ngin3d/Property;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 79
    invoke-static {}, Lcom/mediatek/ngin3d/BatchPropertyModification;->getModificationList()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/16 v1, 0xbb8

    if-le v0, v1, :cond_0

    .line 80
    new-instance v0, Lcom/mediatek/ngin3d/utils/Ngin3dException;

    const-string v1, "Too many operations in Transaction"

    invoke-direct {v0, v1}, Lcom/mediatek/ngin3d/utils/Ngin3dException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 81
    :cond_0
    invoke-static {}, Lcom/mediatek/ngin3d/BatchPropertyModification;->getModificationList()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/16 v1, 0x5dc

    if-le v0, v1, :cond_2

    .line 82
    const-string v0, "ngin3d"

    const-string v1, "Warning, there are more than 1500 operations in Transaction"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 87
    :cond_1
    :goto_0
    return-void

    .line 83
    :cond_2
    invoke-static {}, Lcom/mediatek/ngin3d/BatchPropertyModification;->getModificationList()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/16 v1, 0x3e8

    if-le v0, v1, :cond_1

    .line 84
    const-string v0, "ngin3d"

    const-string v1, "Warning, there are more than 1000 operations in Transaction"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0
.end method

.method public waitForCompletion()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .prologue
    .line 90
    monitor-enter p0

    .line 91
    :goto_0
    :try_start_0
    iget-boolean v0, p0, Lcom/mediatek/ngin3d/BatchPropertyModification;->mDone:Z

    if-eqz v0, :cond_0

    .line 90
    monitor-exit p0

    .line 95
    return-void

    .line 92
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->wait()V

    goto :goto_0

    .line 90
    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method
