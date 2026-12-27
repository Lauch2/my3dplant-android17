.class Lcom/mediatek/ngin3d/animation/AnimationGroup$1;
.super Ljava/lang/Object;
.source "AnimationGroup.java"

# interfaces
.implements Lcom/mediatek/ngin3d/animation/Timeline$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mediatek/ngin3d/animation/AnimationGroup;->setupTimelineListener()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mediatek/ngin3d/animation/AnimationGroup;


# direct methods
.method constructor <init>(Lcom/mediatek/ngin3d/animation/AnimationGroup;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/mediatek/ngin3d/animation/AnimationGroup$1;->this$0:Lcom/mediatek/ngin3d/animation/AnimationGroup;

    .line 75
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$0(Lcom/mediatek/ngin3d/animation/AnimationGroup$1;)Lcom/mediatek/ngin3d/animation/AnimationGroup;
    .locals 1

    .prologue
    .line 75
    iget-object v0, p0, Lcom/mediatek/ngin3d/animation/AnimationGroup$1;->this$0:Lcom/mediatek/ngin3d/animation/AnimationGroup;

    return-object v0
.end method


# virtual methods
.method public onCompleted(Lcom/mediatek/ngin3d/animation/Timeline;)V
    .locals 8
    .param p1, "timeline"    # Lcom/mediatek/ngin3d/animation/Timeline;

    .prologue
    .line 111
    iget-object v1, p0, Lcom/mediatek/ngin3d/animation/AnimationGroup$1;->this$0:Lcom/mediatek/ngin3d/animation/AnimationGroup;

    iget v1, v1, Lcom/mediatek/ngin3d/animation/AnimationGroup;->mOptions:I

    const v2, 0x8000

    and-int/2addr v1, v2

    if-eqz v1, :cond_0

    .line 112
    const-string v1, "AnimationGroup"

    const-string v2, "%d: AnimationGroup %s is completed"

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    invoke-static {}, Lcom/mediatek/ngin3d/animation/MasterClock;->getTime()J

    move-result-wide v6

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    aput-object v5, v3, v4

    const/4 v4, 0x1

    iget-object v5, p0, Lcom/mediatek/ngin3d/animation/AnimationGroup$1;->this$0:Lcom/mediatek/ngin3d/animation/AnimationGroup;

    aput-object v5, v3, v4

    invoke-static {v2, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 114
    :cond_0
    iget-object v1, p0, Lcom/mediatek/ngin3d/animation/AnimationGroup$1;->this$0:Lcom/mediatek/ngin3d/animation/AnimationGroup;

    iget v1, v1, Lcom/mediatek/ngin3d/animation/AnimationGroup;->mOptions:I

    and-int/lit8 v1, v1, 0x20

    if-eqz v1, :cond_1

    .line 115
    iget-object v1, p0, Lcom/mediatek/ngin3d/animation/AnimationGroup$1;->this$0:Lcom/mediatek/ngin3d/animation/AnimationGroup;

    invoke-static {v1}, Lcom/mediatek/ngin3d/animation/AnimationGroup;->access$2(Lcom/mediatek/ngin3d/animation/AnimationGroup;)Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_2

    .line 119
    :cond_1
    iget-object v1, p0, Lcom/mediatek/ngin3d/animation/AnimationGroup$1;->this$0:Lcom/mediatek/ngin3d/animation/AnimationGroup;

    invoke-virtual {v1}, Lcom/mediatek/ngin3d/animation/AnimationGroup;->applyOnCompletedFlags()V

    .line 120
    return-void

    .line 115
    :cond_2
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mediatek/ngin3d/animation/Animation;

    .line 116
    .local v0, "animation":Lcom/mediatek/ngin3d/animation/Animation;
    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Lcom/mediatek/ngin3d/animation/Animation;->setProgress(F)V

    goto :goto_0
.end method

.method public onLooped(Lcom/mediatek/ngin3d/animation/Timeline;)V
    .locals 2
    .param p1, "timeline"    # Lcom/mediatek/ngin3d/animation/Timeline;

    .prologue
    .line 123
    new-instance v0, Lcom/mediatek/ngin3d/animation/AnimationGroup$1$1;

    invoke-direct {v0, p0}, Lcom/mediatek/ngin3d/animation/AnimationGroup$1$1;-><init>(Lcom/mediatek/ngin3d/animation/AnimationGroup$1;)V

    .line 135
    .local v0, "runnable":Ljava/lang/Runnable;
    iget-object v1, p0, Lcom/mediatek/ngin3d/animation/AnimationGroup$1;->this$0:Lcom/mediatek/ngin3d/animation/AnimationGroup;

    invoke-virtual {v1, v0}, Lcom/mediatek/ngin3d/animation/AnimationGroup;->runCallback(Ljava/lang/Runnable;)V

    .line 136
    return-void
.end method

.method public onMarkerReached(Lcom/mediatek/ngin3d/animation/Timeline;ILjava/lang/String;I)V
    .locals 4
    .param p1, "timeline"    # Lcom/mediatek/ngin3d/animation/Timeline;
    .param p2, "elapsedMsecs"    # I
    .param p3, "marker"    # Ljava/lang/String;
    .param p4, "direction"    # I

    .prologue
    .line 91
    const-string v2, "{Stop}"

    invoke-virtual {p3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 v2, 0x1

    if-ne p4, v2, :cond_1

    .line 92
    iget-object v2, p0, Lcom/mediatek/ngin3d/animation/AnimationGroup$1;->this$0:Lcom/mediatek/ngin3d/animation/AnimationGroup;

    invoke-static {v2}, Lcom/mediatek/ngin3d/animation/AnimationGroup;->access$2(Lcom/mediatek/ngin3d/animation/AnimationGroup;)Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_2

    .line 99
    :cond_1
    return-void

    .line 92
    :cond_2
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mediatek/ngin3d/animation/Animation;

    .line 93
    .local v0, "animation":Lcom/mediatek/ngin3d/animation/Animation;
    invoke-virtual {v0}, Lcom/mediatek/ngin3d/animation/Animation;->getDuration()I

    move-result v1

    .line 94
    .local v1, "duration":I
    if-lt v1, p2, :cond_0

    .line 95
    iget-object v3, p0, Lcom/mediatek/ngin3d/animation/AnimationGroup$1;->this$0:Lcom/mediatek/ngin3d/animation/AnimationGroup;

    invoke-static {v3, v0, p2, p4}, Lcom/mediatek/ngin3d/animation/AnimationGroup;->access$3(Lcom/mediatek/ngin3d/animation/AnimationGroup;Lcom/mediatek/ngin3d/animation/Animation;II)V

    goto :goto_0
.end method

.method public onNewFrame(Lcom/mediatek/ngin3d/animation/Timeline;I)V
    .locals 0
    .param p1, "timeline"    # Lcom/mediatek/ngin3d/animation/Timeline;
    .param p2, "elapsedMsecs"    # I

    .prologue
    .line 88
    return-void
.end method

.method public onPaused(Lcom/mediatek/ngin3d/animation/Timeline;)V
    .locals 6
    .param p1, "timeline"    # Lcom/mediatek/ngin3d/animation/Timeline;

    .prologue
    .line 102
    iget-object v0, p0, Lcom/mediatek/ngin3d/animation/AnimationGroup$1;->this$0:Lcom/mediatek/ngin3d/animation/AnimationGroup;

    iget v0, v0, Lcom/mediatek/ngin3d/animation/AnimationGroup;->mOptions:I

    const v1, 0x8000

    and-int/2addr v0, v1

    if-eqz v0, :cond_0

    .line 103
    const-string v0, "AnimationGroup"

    const-string v1, "%d: AnimationGroup %s is paused"

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    invoke-static {}, Lcom/mediatek/ngin3d/animation/MasterClock;->getTime()J

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    aput-object v4, v2, v3

    const/4 v3, 0x1

    iget-object v4, p0, Lcom/mediatek/ngin3d/animation/AnimationGroup$1;->this$0:Lcom/mediatek/ngin3d/animation/AnimationGroup;

    aput-object v4, v2, v3

    invoke-static {v1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 105
    :cond_0
    iget-object v0, p0, Lcom/mediatek/ngin3d/animation/AnimationGroup$1;->this$0:Lcom/mediatek/ngin3d/animation/AnimationGroup;

    invoke-static {v0}, Lcom/mediatek/ngin3d/animation/AnimationGroup;->access$1(Lcom/mediatek/ngin3d/animation/AnimationGroup;)Lcom/mediatek/ngin3d/Actor;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 106
    iget-object v0, p0, Lcom/mediatek/ngin3d/animation/AnimationGroup$1;->this$0:Lcom/mediatek/ngin3d/animation/AnimationGroup;

    invoke-static {v0}, Lcom/mediatek/ngin3d/animation/AnimationGroup;->access$1(Lcom/mediatek/ngin3d/animation/AnimationGroup;)Lcom/mediatek/ngin3d/Actor;

    move-result-object v0

    iget-object v1, p0, Lcom/mediatek/ngin3d/animation/AnimationGroup$1;->this$0:Lcom/mediatek/ngin3d/animation/AnimationGroup;

    invoke-virtual {v1}, Lcom/mediatek/ngin3d/animation/AnimationGroup;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mediatek/ngin3d/Actor;->onAnimationStopped(Ljava/lang/String;)V

    .line 108
    :cond_1
    return-void
.end method

.method public onStarted(Lcom/mediatek/ngin3d/animation/Timeline;)V
    .locals 6
    .param p1, "timeline"    # Lcom/mediatek/ngin3d/animation/Timeline;

    .prologue
    .line 77
    iget-object v0, p0, Lcom/mediatek/ngin3d/animation/AnimationGroup$1;->this$0:Lcom/mediatek/ngin3d/animation/AnimationGroup;

    iget v0, v0, Lcom/mediatek/ngin3d/animation/AnimationGroup;->mOptions:I

    const v1, 0x8000

    and-int/2addr v0, v1

    if-eqz v0, :cond_0

    .line 78
    const-string v0, "AnimationGroup"

    const-string v1, "%d: AnimationGroup %s is started"

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    invoke-static {}, Lcom/mediatek/ngin3d/animation/MasterClock;->getTime()J

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    aput-object v4, v2, v3

    const/4 v3, 0x1

    iget-object v4, p0, Lcom/mediatek/ngin3d/animation/AnimationGroup$1;->this$0:Lcom/mediatek/ngin3d/animation/AnimationGroup;

    aput-object v4, v2, v3

    invoke-static {v1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 80
    :cond_0
    iget-object v0, p0, Lcom/mediatek/ngin3d/animation/AnimationGroup$1;->this$0:Lcom/mediatek/ngin3d/animation/AnimationGroup;

    invoke-virtual {v0}, Lcom/mediatek/ngin3d/animation/AnimationGroup;->applyOnStartedFlags()V

    .line 81
    iget-object v0, p0, Lcom/mediatek/ngin3d/animation/AnimationGroup$1;->this$0:Lcom/mediatek/ngin3d/animation/AnimationGroup;

    invoke-static {v0}, Lcom/mediatek/ngin3d/animation/AnimationGroup;->access$1(Lcom/mediatek/ngin3d/animation/AnimationGroup;)Lcom/mediatek/ngin3d/Actor;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 82
    iget-object v0, p0, Lcom/mediatek/ngin3d/animation/AnimationGroup$1;->this$0:Lcom/mediatek/ngin3d/animation/AnimationGroup;

    invoke-static {v0}, Lcom/mediatek/ngin3d/animation/AnimationGroup;->access$1(Lcom/mediatek/ngin3d/animation/AnimationGroup;)Lcom/mediatek/ngin3d/Actor;

    move-result-object v0

    iget-object v1, p0, Lcom/mediatek/ngin3d/animation/AnimationGroup$1;->this$0:Lcom/mediatek/ngin3d/animation/AnimationGroup;

    invoke-virtual {v1}, Lcom/mediatek/ngin3d/animation/AnimationGroup;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/mediatek/ngin3d/animation/AnimationGroup$1;->this$0:Lcom/mediatek/ngin3d/animation/AnimationGroup;

    invoke-virtual {v0, v1, v2}, Lcom/mediatek/ngin3d/Actor;->onAnimationStarted(Ljava/lang/String;Lcom/mediatek/ngin3d/animation/Animation;)V

    .line 84
    :cond_1
    return-void
.end method
