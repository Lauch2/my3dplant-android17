.class public Lcom/mediatek/ngin3d/ImplicitAnimation;
.super Lcom/mediatek/ngin3d/Transaction;
.source "ImplicitAnimation.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/ngin3d/ImplicitAnimation$PropertyModification;
    }
.end annotation


# instance fields
.field private mDone:Z


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 47
    invoke-direct {p0}, Lcom/mediatek/ngin3d/Transaction;-><init>()V

    return-void
.end method

.method static synthetic access$0(Lcom/mediatek/ngin3d/ImplicitAnimation;Z)V
    .locals 0

    .prologue
    .line 49
    iput-boolean p1, p0, Lcom/mediatek/ngin3d/ImplicitAnimation;->mDone:Z

    return-void
.end method


# virtual methods
.method public addPropertyModification(Lcom/mediatek/ngin3d/Actor;Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;)V
    .locals 2
    .param p1, "target"    # Lcom/mediatek/ngin3d/Actor;
    .param p2, "property"    # Lcom/mediatek/ngin3d/Property;
    .param p3, "value"    # Ljava/lang/Object;

    .prologue
    .line 106
    invoke-static {}, Lcom/mediatek/ngin3d/ImplicitAnimation;->getModificationList()Ljava/util/List;

    move-result-object v0

    new-instance v1, Lcom/mediatek/ngin3d/ImplicitAnimation$PropertyModification;

    invoke-direct {v1, p0, p1, p2, p3}, Lcom/mediatek/ngin3d/ImplicitAnimation$PropertyModification;-><init>(Lcom/mediatek/ngin3d/ImplicitAnimation;Lcom/mediatek/ngin3d/Actor;Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 107
    return-void
.end method

.method public waitForCompletion()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .prologue
    .line 110
    monitor-enter p0

    .line 111
    :goto_0
    :try_start_0
    iget-boolean v0, p0, Lcom/mediatek/ngin3d/ImplicitAnimation;->mDone:Z

    if-eqz v0, :cond_0

    .line 110
    monitor-exit p0

    .line 115
    return-void

    .line 112
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->wait()V

    goto :goto_0

    .line 110
    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method
