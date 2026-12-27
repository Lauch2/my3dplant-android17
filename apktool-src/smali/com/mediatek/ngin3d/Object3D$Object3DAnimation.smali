.class Lcom/mediatek/ngin3d/Object3D$Object3DAnimation;
.super Lcom/mediatek/ngin3d/animation/BasicAnimation;
.source "Object3D.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/ngin3d/Object3D;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "Object3DAnimation"
.end annotation


# instance fields
.field private mLoopTime:J

.field private final mTarget:Lcom/mediatek/ngin3d/Object3D;

.field final synthetic this$0:Lcom/mediatek/ngin3d/Object3D;


# direct methods
.method constructor <init>(Lcom/mediatek/ngin3d/Object3D;Lcom/mediatek/ngin3d/Object3D;I)V
    .locals 2
    .param p2, "target"    # Lcom/mediatek/ngin3d/Object3D;
    .param p3, "duration"    # I

    .prologue
    .line 441
    iput-object p1, p0, Lcom/mediatek/ngin3d/Object3D$Object3DAnimation;->this$0:Lcom/mediatek/ngin3d/Object3D;

    invoke-direct {p0}, Lcom/mediatek/ngin3d/animation/BasicAnimation;-><init>()V

    .line 442
    iput-object p2, p0, Lcom/mediatek/ngin3d/Object3D$Object3DAnimation;->mTarget:Lcom/mediatek/ngin3d/Object3D;

    .line 443
    iget-object v0, p0, Lcom/mediatek/ngin3d/Object3D$Object3DAnimation;->mTimeline:Lcom/mediatek/ngin3d/animation/Timeline;

    invoke-virtual {v0, p3}, Lcom/mediatek/ngin3d/animation/Timeline;->setDuration(I)V

    .line 445
    iget-object v0, p0, Lcom/mediatek/ngin3d/Object3D$Object3DAnimation;->mTimeline:Lcom/mediatek/ngin3d/animation/Timeline;

    new-instance v1, Lcom/mediatek/ngin3d/Object3D$Object3DAnimation$1;

    invoke-direct {v1, p0}, Lcom/mediatek/ngin3d/Object3D$Object3DAnimation$1;-><init>(Lcom/mediatek/ngin3d/Object3D$Object3DAnimation;)V

    invoke-virtual {v0, v1}, Lcom/mediatek/ngin3d/animation/Timeline;->addListener(Lcom/mediatek/ngin3d/animation/Timeline$Listener;)V

    .line 474
    return-void
.end method

.method static synthetic access$0(Lcom/mediatek/ngin3d/Object3D$Object3DAnimation;)Lcom/mediatek/ngin3d/Object3D;
    .locals 1

    .prologue
    .line 438
    iget-object v0, p0, Lcom/mediatek/ngin3d/Object3D$Object3DAnimation;->mTarget:Lcom/mediatek/ngin3d/Object3D;

    return-object v0
.end method

.method static synthetic access$1(Lcom/mediatek/ngin3d/Object3D$Object3DAnimation;)J
    .locals 2

    .prologue
    .line 439
    iget-wide v0, p0, Lcom/mediatek/ngin3d/Object3D$Object3DAnimation;->mLoopTime:J

    return-wide v0
.end method

.method static synthetic access$2(Lcom/mediatek/ngin3d/Object3D$Object3DAnimation;)Lcom/mediatek/ngin3d/animation/Timeline;
    .locals 1

    .prologue
    .line 437
    iget-object v0, p0, Lcom/mediatek/ngin3d/Object3D$Object3DAnimation;->mTimeline:Lcom/mediatek/ngin3d/animation/Timeline;

    return-object v0
.end method

.method static synthetic access$3(Lcom/mediatek/ngin3d/Object3D$Object3DAnimation;J)V
    .locals 1

    .prologue
    .line 439
    iput-wide p1, p0, Lcom/mediatek/ngin3d/Object3D$Object3DAnimation;->mLoopTime:J

    return-void
.end method

.method static synthetic access$4(Lcom/mediatek/ngin3d/Object3D$Object3DAnimation;)Lcom/mediatek/ngin3d/Object3D;
    .locals 1

    .prologue
    .line 437
    iget-object v0, p0, Lcom/mediatek/ngin3d/Object3D$Object3DAnimation;->this$0:Lcom/mediatek/ngin3d/Object3D;

    return-object v0
.end method


# virtual methods
.method public getTarget()Lcom/mediatek/ngin3d/Actor;
    .locals 1

    .prologue
    .line 478
    iget-object v0, p0, Lcom/mediatek/ngin3d/Object3D$Object3DAnimation;->mTarget:Lcom/mediatek/ngin3d/Object3D;

    return-object v0
.end method

.method public setLoop(Z)Lcom/mediatek/ngin3d/animation/BasicAnimation;
    .locals 1
    .param p1, "loop"    # Z

    .prologue
    .line 500
    iget-object v0, p0, Lcom/mediatek/ngin3d/Object3D$Object3DAnimation;->this$0:Lcom/mediatek/ngin3d/Object3D;

    invoke-virtual {v0}, Lcom/mediatek/ngin3d/Object3D;->isRealized()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 502
    iget-object v0, p0, Lcom/mediatek/ngin3d/Object3D$Object3DAnimation;->this$0:Lcom/mediatek/ngin3d/Object3D;

    invoke-static {v0}, Lcom/mediatek/ngin3d/Object3D;->access$10(Lcom/mediatek/ngin3d/Object3D;)Lcom/mediatek/ngin3d/Object3D$Object3DAnimation;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mediatek/ngin3d/Object3D$Object3DAnimation;->getDuration()I

    move-result v0

    if-nez v0, :cond_0

    .line 508
    :goto_0
    return-object p0

    .line 506
    :cond_0
    invoke-super {p0, p1}, Lcom/mediatek/ngin3d/animation/BasicAnimation;->setLoop(Z)Lcom/mediatek/ngin3d/animation/BasicAnimation;

    .line 507
    iget-object v0, p0, Lcom/mediatek/ngin3d/Object3D$Object3DAnimation;->mTarget:Lcom/mediatek/ngin3d/Object3D;

    invoke-virtual {v0, p1}, Lcom/mediatek/ngin3d/Object3D;->setAnimationLoopEnabled(Z)V

    goto :goto_0
.end method

.method public final setTarget(Lcom/mediatek/ngin3d/Actor;)Lcom/mediatek/ngin3d/animation/Animation;
    .locals 2
    .param p1, "target"    # Lcom/mediatek/ngin3d/Actor;

    .prologue
    .line 513
    new-instance v0, Lcom/mediatek/ngin3d/utils/Ngin3dException;

    const-string v1, "Object3DAnimation can not change target."

    invoke-direct {v0, v1}, Lcom/mediatek/ngin3d/utils/Ngin3dException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public start()Lcom/mediatek/ngin3d/animation/Animation;
    .locals 1

    .prologue
    .line 483
    invoke-super {p0}, Lcom/mediatek/ngin3d/animation/BasicAnimation;->start()Lcom/mediatek/ngin3d/animation/Animation;

    .line 484
    iget-object v0, p0, Lcom/mediatek/ngin3d/Object3D$Object3DAnimation;->mTarget:Lcom/mediatek/ngin3d/Object3D;

    invoke-virtual {v0}, Lcom/mediatek/ngin3d/Object3D;->rewind()V

    .line 485
    iget-object v0, p0, Lcom/mediatek/ngin3d/Object3D$Object3DAnimation;->mTarget:Lcom/mediatek/ngin3d/Object3D;

    invoke-virtual {v0}, Lcom/mediatek/ngin3d/Object3D;->play()V

    .line 486
    iget-object v0, p0, Lcom/mediatek/ngin3d/Object3D$Object3DAnimation;->mTarget:Lcom/mediatek/ngin3d/Object3D;

    invoke-virtual {v0}, Lcom/mediatek/ngin3d/Object3D;->requestRender()V

    .line 487
    return-object p0
.end method

.method public stop()Lcom/mediatek/ngin3d/animation/Animation;
    .locals 2

    .prologue
    .line 492
    invoke-super {p0}, Lcom/mediatek/ngin3d/animation/BasicAnimation;->stop()Lcom/mediatek/ngin3d/animation/Animation;

    .line 493
    iget-object v0, p0, Lcom/mediatek/ngin3d/Object3D$Object3DAnimation;->mTarget:Lcom/mediatek/ngin3d/Object3D;

    invoke-virtual {v0}, Lcom/mediatek/ngin3d/Object3D;->stop()V

    .line 494
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/mediatek/ngin3d/Object3D$Object3DAnimation;->mLoopTime:J

    .line 495
    return-object p0
.end method
