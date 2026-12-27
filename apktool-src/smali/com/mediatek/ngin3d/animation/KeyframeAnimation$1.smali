.class Lcom/mediatek/ngin3d/animation/KeyframeAnimation$1;
.super Ljava/lang/Object;
.source "KeyframeAnimation.java"

# interfaces
.implements Lcom/mediatek/ngin3d/animation/Timeline$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mediatek/ngin3d/animation/KeyframeAnimation;->setupTimelineListener()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mediatek/ngin3d/animation/KeyframeAnimation;


# direct methods
.method constructor <init>(Lcom/mediatek/ngin3d/animation/KeyframeAnimation;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/mediatek/ngin3d/animation/KeyframeAnimation$1;->this$0:Lcom/mediatek/ngin3d/animation/KeyframeAnimation;

    .line 82
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCompleted(Lcom/mediatek/ngin3d/animation/Timeline;)V
    .locals 9
    .param p1, "timeline"    # Lcom/mediatek/ngin3d/animation/Timeline;

    .prologue
    const/4 v8, 0x0

    .line 120
    iget-object v1, p0, Lcom/mediatek/ngin3d/animation/KeyframeAnimation$1;->this$0:Lcom/mediatek/ngin3d/animation/KeyframeAnimation;

    iget v1, v1, Lcom/mediatek/ngin3d/animation/KeyframeAnimation;->mOptions:I

    const v2, 0x8000

    and-int/2addr v1, v2

    if-eqz v1, :cond_0

    .line 121
    const-string v1, "KeyframeAnimation"

    const-string v2, "%d: Animation %s is completed, target is %s"

    const/4 v3, 0x3

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    invoke-static {}, Lcom/mediatek/ngin3d/animation/MasterClock;->getTime()J

    move-result-wide v6

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    aput-object v5, v3, v4

    const/4 v4, 0x1

    iget-object v5, p0, Lcom/mediatek/ngin3d/animation/KeyframeAnimation$1;->this$0:Lcom/mediatek/ngin3d/animation/KeyframeAnimation;

    aput-object v5, v3, v4

    const/4 v4, 0x2

    iget-object v5, p0, Lcom/mediatek/ngin3d/animation/KeyframeAnimation$1;->this$0:Lcom/mediatek/ngin3d/animation/KeyframeAnimation;

    invoke-static {v5}, Lcom/mediatek/ngin3d/animation/KeyframeAnimation;->access$1(Lcom/mediatek/ngin3d/animation/KeyframeAnimation;)Ljava/util/List;

    move-result-object v5

    aput-object v5, v3, v4

    invoke-static {v2, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 123
    :cond_0
    iget-object v1, p0, Lcom/mediatek/ngin3d/animation/KeyframeAnimation$1;->this$0:Lcom/mediatek/ngin3d/animation/KeyframeAnimation;

    iget v1, v1, Lcom/mediatek/ngin3d/animation/KeyframeAnimation;->mOptions:I

    and-int/lit8 v1, v1, 0x20

    if-nez v1, :cond_3

    .line 124
    iget-object v1, p0, Lcom/mediatek/ngin3d/animation/KeyframeAnimation$1;->this$0:Lcom/mediatek/ngin3d/animation/KeyframeAnimation;

    invoke-virtual {v1}, Lcom/mediatek/ngin3d/animation/KeyframeAnimation;->getDirection()I

    move-result v1

    if-nez v1, :cond_2

    .line 125
    iget-object v1, p0, Lcom/mediatek/ngin3d/animation/KeyframeAnimation$1;->this$0:Lcom/mediatek/ngin3d/animation/KeyframeAnimation;

    invoke-virtual {p1}, Lcom/mediatek/ngin3d/animation/Timeline;->getOriginalDuration()I

    move-result v2

    int-to-float v2, v2

    invoke-static {v1, v2}, Lcom/mediatek/ngin3d/animation/KeyframeAnimation;->access$2(Lcom/mediatek/ngin3d/animation/KeyframeAnimation;F)V

    .line 136
    :goto_0
    iget-object v1, p0, Lcom/mediatek/ngin3d/animation/KeyframeAnimation$1;->this$0:Lcom/mediatek/ngin3d/animation/KeyframeAnimation;

    invoke-static {v1}, Lcom/mediatek/ngin3d/animation/KeyframeAnimation;->access$1(Lcom/mediatek/ngin3d/animation/KeyframeAnimation;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    .line 137
    iget-object v1, p0, Lcom/mediatek/ngin3d/animation/KeyframeAnimation$1;->this$0:Lcom/mediatek/ngin3d/animation/KeyframeAnimation;

    invoke-static {v1}, Lcom/mediatek/ngin3d/animation/KeyframeAnimation;->access$1(Lcom/mediatek/ngin3d/animation/KeyframeAnimation;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_5

    .line 142
    :cond_1
    return-void

    .line 127
    :cond_2
    iget-object v1, p0, Lcom/mediatek/ngin3d/animation/KeyframeAnimation$1;->this$0:Lcom/mediatek/ngin3d/animation/KeyframeAnimation;

    invoke-static {v1, v8}, Lcom/mediatek/ngin3d/animation/KeyframeAnimation;->access$2(Lcom/mediatek/ngin3d/animation/KeyframeAnimation;F)V

    goto :goto_0

    .line 130
    :cond_3
    iget-object v1, p0, Lcom/mediatek/ngin3d/animation/KeyframeAnimation$1;->this$0:Lcom/mediatek/ngin3d/animation/KeyframeAnimation;

    invoke-virtual {v1}, Lcom/mediatek/ngin3d/animation/KeyframeAnimation;->getDirection()I

    move-result v1

    if-nez v1, :cond_4

    .line 131
    iget-object v1, p0, Lcom/mediatek/ngin3d/animation/KeyframeAnimation$1;->this$0:Lcom/mediatek/ngin3d/animation/KeyframeAnimation;

    invoke-static {v1, v8}, Lcom/mediatek/ngin3d/animation/KeyframeAnimation;->access$2(Lcom/mediatek/ngin3d/animation/KeyframeAnimation;F)V

    goto :goto_0

    .line 133
    :cond_4
    iget-object v1, p0, Lcom/mediatek/ngin3d/animation/KeyframeAnimation$1;->this$0:Lcom/mediatek/ngin3d/animation/KeyframeAnimation;

    invoke-virtual {p1}, Lcom/mediatek/ngin3d/animation/Timeline;->getOriginalDuration()I

    move-result v2

    int-to-float v2, v2

    invoke-static {v1, v2}, Lcom/mediatek/ngin3d/animation/KeyframeAnimation;->access$2(Lcom/mediatek/ngin3d/animation/KeyframeAnimation;F)V

    goto :goto_0

    .line 137
    :cond_5
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mediatek/ngin3d/Actor;

    .line 138
    .local v0, "actor":Lcom/mediatek/ngin3d/Actor;
    const-string v2, "Keyframe"

    invoke-virtual {v0, v2}, Lcom/mediatek/ngin3d/Actor;->onAnimationStopped(Ljava/lang/String;)V

    goto :goto_1
.end method

.method public onLooped(Lcom/mediatek/ngin3d/animation/Timeline;)V
    .locals 0
    .param p1, "timeline"    # Lcom/mediatek/ngin3d/animation/Timeline;

    .prologue
    .line 146
    return-void
.end method

.method public onMarkerReached(Lcom/mediatek/ngin3d/animation/Timeline;ILjava/lang/String;I)V
    .locals 0
    .param p1, "timeline"    # Lcom/mediatek/ngin3d/animation/Timeline;
    .param p2, "elapsedMsecs"    # I
    .param p3, "marker"    # Ljava/lang/String;
    .param p4, "direction"    # I

    .prologue
    .line 109
    return-void
.end method

.method public onNewFrame(Lcom/mediatek/ngin3d/animation/Timeline;I)V
    .locals 2
    .param p1, "timeline"    # Lcom/mediatek/ngin3d/animation/Timeline;
    .param p2, "elapsedMsecs"    # I

    .prologue
    .line 104
    iget-object v0, p0, Lcom/mediatek/ngin3d/animation/KeyframeAnimation$1;->this$0:Lcom/mediatek/ngin3d/animation/KeyframeAnimation;

    int-to-float v1, p2

    invoke-static {v0, v1}, Lcom/mediatek/ngin3d/animation/KeyframeAnimation;->access$2(Lcom/mediatek/ngin3d/animation/KeyframeAnimation;F)V

    .line 105
    return-void
.end method

.method public onPaused(Lcom/mediatek/ngin3d/animation/Timeline;)V
    .locals 3
    .param p1, "timeline"    # Lcom/mediatek/ngin3d/animation/Timeline;

    .prologue
    .line 112
    iget-object v1, p0, Lcom/mediatek/ngin3d/animation/KeyframeAnimation$1;->this$0:Lcom/mediatek/ngin3d/animation/KeyframeAnimation;

    invoke-static {v1}, Lcom/mediatek/ngin3d/animation/KeyframeAnimation;->access$1(Lcom/mediatek/ngin3d/animation/KeyframeAnimation;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    .line 113
    iget-object v1, p0, Lcom/mediatek/ngin3d/animation/KeyframeAnimation$1;->this$0:Lcom/mediatek/ngin3d/animation/KeyframeAnimation;

    invoke-static {v1}, Lcom/mediatek/ngin3d/animation/KeyframeAnimation;->access$1(Lcom/mediatek/ngin3d/animation/KeyframeAnimation;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_1

    .line 117
    :cond_0
    return-void

    .line 113
    :cond_1
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mediatek/ngin3d/Actor;

    .line 114
    .local v0, "actor":Lcom/mediatek/ngin3d/Actor;
    const-string v2, "Keyframe"

    invoke-virtual {v0, v2}, Lcom/mediatek/ngin3d/Actor;->onAnimationStopped(Ljava/lang/String;)V

    goto :goto_0
.end method

.method public onStarted(Lcom/mediatek/ngin3d/animation/Timeline;)V
    .locals 8
    .param p1, "timeline"    # Lcom/mediatek/ngin3d/animation/Timeline;

    .prologue
    .line 84
    iget-object v1, p0, Lcom/mediatek/ngin3d/animation/KeyframeAnimation$1;->this$0:Lcom/mediatek/ngin3d/animation/KeyframeAnimation;

    iget v1, v1, Lcom/mediatek/ngin3d/animation/KeyframeAnimation;->mOptions:I

    const v2, 0x8000

    and-int/2addr v1, v2

    if-eqz v1, :cond_0

    .line 85
    const-string v1, "KeyframeAnimation"

    const-string v2, "%d: Animation %s is started"

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    invoke-static {}, Lcom/mediatek/ngin3d/animation/MasterClock;->getTime()J

    move-result-wide v6

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    aput-object v5, v3, v4

    const/4 v4, 0x1

    iget-object v5, p0, Lcom/mediatek/ngin3d/animation/KeyframeAnimation$1;->this$0:Lcom/mediatek/ngin3d/animation/KeyframeAnimation;

    aput-object v5, v3, v4

    invoke-static {v2, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 88
    :cond_0
    iget-object v1, p0, Lcom/mediatek/ngin3d/animation/KeyframeAnimation$1;->this$0:Lcom/mediatek/ngin3d/animation/KeyframeAnimation;

    invoke-static {v1}, Lcom/mediatek/ngin3d/animation/KeyframeAnimation;->access$1(Lcom/mediatek/ngin3d/animation/KeyframeAnimation;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    .line 89
    iget-object v1, p0, Lcom/mediatek/ngin3d/animation/KeyframeAnimation$1;->this$0:Lcom/mediatek/ngin3d/animation/KeyframeAnimation;

    invoke-static {v1}, Lcom/mediatek/ngin3d/animation/KeyframeAnimation;->access$1(Lcom/mediatek/ngin3d/animation/KeyframeAnimation;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_3

    .line 94
    :cond_1
    iget-object v1, p0, Lcom/mediatek/ngin3d/animation/KeyframeAnimation$1;->this$0:Lcom/mediatek/ngin3d/animation/KeyframeAnimation;

    iget v1, v1, Lcom/mediatek/ngin3d/animation/KeyframeAnimation;->mOptions:I

    and-int/lit16 v1, v1, 0x80

    if-eqz v1, :cond_2

    .line 95
    iget-object v1, p0, Lcom/mediatek/ngin3d/animation/KeyframeAnimation$1;->this$0:Lcom/mediatek/ngin3d/animation/KeyframeAnimation;

    invoke-virtual {v1}, Lcom/mediatek/ngin3d/animation/KeyframeAnimation;->getDirection()I

    move-result v1

    if-nez v1, :cond_4

    .line 96
    iget-object v1, p0, Lcom/mediatek/ngin3d/animation/KeyframeAnimation$1;->this$0:Lcom/mediatek/ngin3d/animation/KeyframeAnimation;

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/mediatek/ngin3d/animation/KeyframeAnimation;->access$2(Lcom/mediatek/ngin3d/animation/KeyframeAnimation;F)V

    .line 101
    :cond_2
    :goto_1
    return-void

    .line 89
    :cond_3
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mediatek/ngin3d/Actor;

    .line 90
    .local v0, "actor":Lcom/mediatek/ngin3d/Actor;
    const-string v2, "Keyframe"

    iget-object v3, p0, Lcom/mediatek/ngin3d/animation/KeyframeAnimation$1;->this$0:Lcom/mediatek/ngin3d/animation/KeyframeAnimation;

    invoke-virtual {v0, v2, v3}, Lcom/mediatek/ngin3d/Actor;->onAnimationStarted(Ljava/lang/String;Lcom/mediatek/ngin3d/animation/Animation;)V

    goto :goto_0

    .line 98
    .end local v0    # "actor":Lcom/mediatek/ngin3d/Actor;
    :cond_4
    iget-object v1, p0, Lcom/mediatek/ngin3d/animation/KeyframeAnimation$1;->this$0:Lcom/mediatek/ngin3d/animation/KeyframeAnimation;

    invoke-virtual {p1}, Lcom/mediatek/ngin3d/animation/Timeline;->getOriginalDuration()I

    move-result v2

    int-to-float v2, v2

    invoke-static {v1, v2}, Lcom/mediatek/ngin3d/animation/KeyframeAnimation;->access$2(Lcom/mediatek/ngin3d/animation/KeyframeAnimation;F)V

    goto :goto_1
.end method
