.class Lcom/mediatek/ngin3d/animation/AnimationGroup$1$1;
.super Ljava/lang/Object;
.source "AnimationGroup.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mediatek/ngin3d/animation/AnimationGroup$1;->onLooped(Lcom/mediatek/ngin3d/animation/Timeline;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/mediatek/ngin3d/animation/AnimationGroup$1;


# direct methods
.method constructor <init>(Lcom/mediatek/ngin3d/animation/AnimationGroup$1;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/mediatek/ngin3d/animation/AnimationGroup$1$1;->this$1:Lcom/mediatek/ngin3d/animation/AnimationGroup$1;

    .line 123
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .prologue
    .line 125
    iget-object v1, p0, Lcom/mediatek/ngin3d/animation/AnimationGroup$1$1;->this$1:Lcom/mediatek/ngin3d/animation/AnimationGroup$1;

    invoke-static {v1}, Lcom/mediatek/ngin3d/animation/AnimationGroup$1;->access$0(Lcom/mediatek/ngin3d/animation/AnimationGroup$1;)Lcom/mediatek/ngin3d/animation/AnimationGroup;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mediatek/ngin3d/animation/AnimationGroup;->isStarted()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 127
    iget-object v1, p0, Lcom/mediatek/ngin3d/animation/AnimationGroup$1$1;->this$1:Lcom/mediatek/ngin3d/animation/AnimationGroup$1;

    invoke-static {v1}, Lcom/mediatek/ngin3d/animation/AnimationGroup$1;->access$0(Lcom/mediatek/ngin3d/animation/AnimationGroup$1;)Lcom/mediatek/ngin3d/animation/AnimationGroup;

    move-result-object v1

    invoke-static {v1}, Lcom/mediatek/ngin3d/animation/AnimationGroup;->access$4(Lcom/mediatek/ngin3d/animation/AnimationGroup;)V

    .line 128
    iget-object v1, p0, Lcom/mediatek/ngin3d/animation/AnimationGroup$1$1;->this$1:Lcom/mediatek/ngin3d/animation/AnimationGroup$1;

    invoke-static {v1}, Lcom/mediatek/ngin3d/animation/AnimationGroup$1;->access$0(Lcom/mediatek/ngin3d/animation/AnimationGroup$1;)Lcom/mediatek/ngin3d/animation/AnimationGroup;

    move-result-object v1

    invoke-static {v1}, Lcom/mediatek/ngin3d/animation/AnimationGroup;->access$2(Lcom/mediatek/ngin3d/animation/AnimationGroup;)Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_1

    .line 131
    iget-object v1, p0, Lcom/mediatek/ngin3d/animation/AnimationGroup$1$1;->this$1:Lcom/mediatek/ngin3d/animation/AnimationGroup$1;

    invoke-static {v1}, Lcom/mediatek/ngin3d/animation/AnimationGroup$1;->access$0(Lcom/mediatek/ngin3d/animation/AnimationGroup$1;)Lcom/mediatek/ngin3d/animation/AnimationGroup;

    move-result-object v1

    invoke-static {v1}, Lcom/mediatek/ngin3d/animation/AnimationGroup;->access$5(Lcom/mediatek/ngin3d/animation/AnimationGroup;)V

    .line 133
    :cond_0
    return-void

    .line 128
    :cond_1
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mediatek/ngin3d/animation/Animation;

    .line 129
    .local v0, "animation":Lcom/mediatek/ngin3d/animation/Animation;
    iget-object v2, p0, Lcom/mediatek/ngin3d/animation/AnimationGroup$1$1;->this$1:Lcom/mediatek/ngin3d/animation/AnimationGroup$1;

    invoke-static {v2}, Lcom/mediatek/ngin3d/animation/AnimationGroup$1;->access$0(Lcom/mediatek/ngin3d/animation/AnimationGroup$1;)Lcom/mediatek/ngin3d/animation/AnimationGroup;

    move-result-object v2

    invoke-virtual {v2}, Lcom/mediatek/ngin3d/animation/AnimationGroup;->getDirection()I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/mediatek/ngin3d/animation/Animation;->setDirection(I)V

    goto :goto_0
.end method
