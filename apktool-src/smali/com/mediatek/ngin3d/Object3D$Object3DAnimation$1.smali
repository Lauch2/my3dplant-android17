.class Lcom/mediatek/ngin3d/Object3D$Object3DAnimation$1;
.super Ljava/lang/Object;
.source "Object3D.java"

# interfaces
.implements Lcom/mediatek/ngin3d/animation/Timeline$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mediatek/ngin3d/Object3D$Object3DAnimation;-><init>(Lcom/mediatek/ngin3d/Object3D;Lcom/mediatek/ngin3d/Object3D;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/mediatek/ngin3d/Object3D$Object3DAnimation;


# direct methods
.method constructor <init>(Lcom/mediatek/ngin3d/Object3D$Object3DAnimation;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/mediatek/ngin3d/Object3D$Object3DAnimation$1;->this$1:Lcom/mediatek/ngin3d/Object3D$Object3DAnimation;

    .line 445
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCompleted(Lcom/mediatek/ngin3d/animation/Timeline;)V
    .locals 4
    .param p1, "timeline"    # Lcom/mediatek/ngin3d/animation/Timeline;

    .prologue
    .line 463
    iget-object v1, p0, Lcom/mediatek/ngin3d/Object3D$Object3DAnimation$1;->this$1:Lcom/mediatek/ngin3d/Object3D$Object3DAnimation;

    invoke-static {v1}, Lcom/mediatek/ngin3d/Object3D$Object3DAnimation;->access$4(Lcom/mediatek/ngin3d/Object3D$Object3DAnimation;)Lcom/mediatek/ngin3d/Object3D;

    move-result-object v1

    invoke-static {v1}, Lcom/mediatek/ngin3d/Object3D;->access$10(Lcom/mediatek/ngin3d/Object3D;)Lcom/mediatek/ngin3d/Object3D$Object3DAnimation;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mediatek/ngin3d/Object3D$Object3DAnimation;->getLoop()Z

    move-result v1

    if-nez v1, :cond_0

    .line 464
    iget-object v1, p0, Lcom/mediatek/ngin3d/Object3D$Object3DAnimation$1;->this$1:Lcom/mediatek/ngin3d/Object3D$Object3DAnimation;

    invoke-static {v1}, Lcom/mediatek/ngin3d/Object3D$Object3DAnimation;->access$2(Lcom/mediatek/ngin3d/Object3D$Object3DAnimation;)Lcom/mediatek/ngin3d/animation/Timeline;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mediatek/ngin3d/animation/Timeline;->getOriginalDuration()I

    move-result v1

    int-to-float v0, v1

    .line 465
    .local v0, "duration":F
    iget-object v1, p0, Lcom/mediatek/ngin3d/Object3D$Object3DAnimation$1;->this$1:Lcom/mediatek/ngin3d/Object3D$Object3DAnimation;

    invoke-static {v1}, Lcom/mediatek/ngin3d/Object3D$Object3DAnimation;->access$0(Lcom/mediatek/ngin3d/Object3D$Object3DAnimation;)Lcom/mediatek/ngin3d/Object3D;

    move-result-object v1

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v1, v2}, Lcom/mediatek/ngin3d/Object3D;->setAnimationProgress(F)V

    .line 466
    const-string v1, "Object3D"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Completed: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 468
    .end local v0    # "duration":F
    :cond_0
    return-void
.end method

.method public onLooped(Lcom/mediatek/ngin3d/animation/Timeline;)V
    .locals 6
    .param p1, "timeline"    # Lcom/mediatek/ngin3d/animation/Timeline;

    .prologue
    .line 471
    iget-object v0, p0, Lcom/mediatek/ngin3d/Object3D$Object3DAnimation$1;->this$1:Lcom/mediatek/ngin3d/Object3D$Object3DAnimation;

    invoke-static {v0}, Lcom/mediatek/ngin3d/Object3D$Object3DAnimation;->access$1(Lcom/mediatek/ngin3d/Object3D$Object3DAnimation;)J

    move-result-wide v2

    iget-object v1, p0, Lcom/mediatek/ngin3d/Object3D$Object3DAnimation$1;->this$1:Lcom/mediatek/ngin3d/Object3D$Object3DAnimation;

    invoke-static {v1}, Lcom/mediatek/ngin3d/Object3D$Object3DAnimation;->access$2(Lcom/mediatek/ngin3d/Object3D$Object3DAnimation;)Lcom/mediatek/ngin3d/animation/Timeline;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mediatek/ngin3d/animation/Timeline;->getDuration()I

    move-result v1

    int-to-long v4, v1

    add-long/2addr v2, v4

    invoke-static {v0, v2, v3}, Lcom/mediatek/ngin3d/Object3D$Object3DAnimation;->access$3(Lcom/mediatek/ngin3d/Object3D$Object3DAnimation;J)V

    .line 472
    return-void
.end method

.method public onMarkerReached(Lcom/mediatek/ngin3d/animation/Timeline;ILjava/lang/String;I)V
    .locals 0
    .param p1, "timeline"    # Lcom/mediatek/ngin3d/animation/Timeline;
    .param p2, "elapsedMsecs"    # I
    .param p3, "marker"    # Ljava/lang/String;
    .param p4, "direction"    # I

    .prologue
    .line 456
    return-void
.end method

.method public onNewFrame(Lcom/mediatek/ngin3d/animation/Timeline;I)V
    .locals 6
    .param p1, "timeline"    # Lcom/mediatek/ngin3d/animation/Timeline;
    .param p2, "elapsedMsecs"    # I

    .prologue
    .line 451
    iget-object v0, p0, Lcom/mediatek/ngin3d/Object3D$Object3DAnimation$1;->this$1:Lcom/mediatek/ngin3d/Object3D$Object3DAnimation;

    invoke-static {v0}, Lcom/mediatek/ngin3d/Object3D$Object3DAnimation;->access$0(Lcom/mediatek/ngin3d/Object3D$Object3DAnimation;)Lcom/mediatek/ngin3d/Object3D;

    move-result-object v0

    iget-object v1, p0, Lcom/mediatek/ngin3d/Object3D$Object3DAnimation$1;->this$1:Lcom/mediatek/ngin3d/Object3D$Object3DAnimation;

    invoke-static {v1}, Lcom/mediatek/ngin3d/Object3D$Object3DAnimation;->access$1(Lcom/mediatek/ngin3d/Object3D$Object3DAnimation;)J

    move-result-wide v2

    int-to-long v4, p2

    add-long/2addr v2, v4

    long-to-float v1, v2

    const/high16 v2, 0x447a0000    # 1000.0f

    div-float/2addr v1, v2

    invoke-static {v0, v1}, Lcom/mediatek/ngin3d/Object3D;->access$9(Lcom/mediatek/ngin3d/Object3D;F)V

    .line 452
    return-void
.end method

.method public onPaused(Lcom/mediatek/ngin3d/animation/Timeline;)V
    .locals 2
    .param p1, "timeline"    # Lcom/mediatek/ngin3d/animation/Timeline;

    .prologue
    .line 459
    iget-object v0, p0, Lcom/mediatek/ngin3d/Object3D$Object3DAnimation$1;->this$1:Lcom/mediatek/ngin3d/Object3D$Object3DAnimation;

    invoke-static {v0}, Lcom/mediatek/ngin3d/Object3D$Object3DAnimation;->access$0(Lcom/mediatek/ngin3d/Object3D$Object3DAnimation;)Lcom/mediatek/ngin3d/Object3D;

    move-result-object v0

    iget-object v1, p0, Lcom/mediatek/ngin3d/Object3D$Object3DAnimation$1;->this$1:Lcom/mediatek/ngin3d/Object3D$Object3DAnimation;

    invoke-virtual {v1}, Lcom/mediatek/ngin3d/Object3D$Object3DAnimation;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mediatek/ngin3d/Object3D;->onAnimationStopped(Ljava/lang/String;)V

    .line 460
    return-void
.end method

.method public onStarted(Lcom/mediatek/ngin3d/animation/Timeline;)V
    .locals 3
    .param p1, "timeline"    # Lcom/mediatek/ngin3d/animation/Timeline;

    .prologue
    .line 447
    iget-object v0, p0, Lcom/mediatek/ngin3d/Object3D$Object3DAnimation$1;->this$1:Lcom/mediatek/ngin3d/Object3D$Object3DAnimation;

    invoke-static {v0}, Lcom/mediatek/ngin3d/Object3D$Object3DAnimation;->access$0(Lcom/mediatek/ngin3d/Object3D$Object3DAnimation;)Lcom/mediatek/ngin3d/Object3D;

    move-result-object v0

    iget-object v1, p0, Lcom/mediatek/ngin3d/Object3D$Object3DAnimation$1;->this$1:Lcom/mediatek/ngin3d/Object3D$Object3DAnimation;

    invoke-virtual {v1}, Lcom/mediatek/ngin3d/Object3D$Object3DAnimation;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/mediatek/ngin3d/Object3D$Object3DAnimation$1;->this$1:Lcom/mediatek/ngin3d/Object3D$Object3DAnimation;

    invoke-virtual {v0, v1, v2}, Lcom/mediatek/ngin3d/Object3D;->onAnimationStarted(Ljava/lang/String;Lcom/mediatek/ngin3d/animation/Animation;)V

    .line 448
    return-void
.end method
