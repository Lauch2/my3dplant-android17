.class public Lcom/mediatek/ngin3d/animation/KeyframeAnimation;
.super Lcom/mediatek/ngin3d/animation/BasicAnimation;
.source "KeyframeAnimation.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "KeyframeAnimation"


# instance fields
.field private mAppliedRotation:Lcom/mediatek/ngin3d/Rotation;

.field private mInterpolatorSet:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Lcom/mediatek/ngin3d/animation/KeyframeInterpolator;",
            ">;"
        }
    .end annotation
.end field

.field private mKfDataSet:Lcom/mediatek/ngin3d/animation/KeyframeDataSet;

.field private mOrientation:Lcom/mediatek/ngin3d/Rotation;

.field private mTarget:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Lcom/mediatek/ngin3d/Actor;",
            ">;"
        }
    .end annotation
.end field

.field private mXRotation:F

.field private mXYZRotation:Lcom/mediatek/ngin3d/Rotation;

.field private mYRotation:F

.field private mZRotation:F


# direct methods
.method public constructor <init>(Lcom/mediatek/ngin3d/Actor;Lcom/mediatek/ngin3d/animation/KeyframeDataSet;)V
    .locals 1
    .param p1, "target"    # Lcom/mediatek/ngin3d/Actor;
    .param p2, "kfDataSet"    # Lcom/mediatek/ngin3d/animation/KeyframeDataSet;

    .prologue
    const/4 v0, 0x0

    .line 75
    invoke-direct {p0}, Lcom/mediatek/ngin3d/animation/BasicAnimation;-><init>()V

    .line 61
    iput v0, p0, Lcom/mediatek/ngin3d/animation/KeyframeAnimation;->mXRotation:F

    .line 62
    iput v0, p0, Lcom/mediatek/ngin3d/animation/KeyframeAnimation;->mYRotation:F

    .line 63
    iput v0, p0, Lcom/mediatek/ngin3d/animation/KeyframeAnimation;->mZRotation:F

    .line 65
    new-instance v0, Lcom/mediatek/ngin3d/Rotation;

    invoke-direct {v0}, Lcom/mediatek/ngin3d/Rotation;-><init>()V

    iput-object v0, p0, Lcom/mediatek/ngin3d/animation/KeyframeAnimation;->mXYZRotation:Lcom/mediatek/ngin3d/Rotation;

    .line 66
    new-instance v0, Lcom/mediatek/ngin3d/Rotation;

    invoke-direct {v0}, Lcom/mediatek/ngin3d/Rotation;-><init>()V

    iput-object v0, p0, Lcom/mediatek/ngin3d/animation/KeyframeAnimation;->mAppliedRotation:Lcom/mediatek/ngin3d/Rotation;

    .line 69
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/ngin3d/animation/KeyframeAnimation;->mTarget:Ljava/util/List;

    .line 76
    iput-object p2, p0, Lcom/mediatek/ngin3d/animation/KeyframeAnimation;->mKfDataSet:Lcom/mediatek/ngin3d/animation/KeyframeDataSet;

    .line 77
    invoke-virtual {p0, p1}, Lcom/mediatek/ngin3d/animation/KeyframeAnimation;->setTarget(Lcom/mediatek/ngin3d/Actor;)Lcom/mediatek/ngin3d/animation/Animation;

    .line 78
    invoke-direct {p0}, Lcom/mediatek/ngin3d/animation/KeyframeAnimation;->setupTimelineListener()V

    .line 79
    return-void
.end method

.method public constructor <init>(Lcom/mediatek/ngin3d/animation/KeyframeDataSet;)V
    .locals 1
    .param p1, "kfDataSet"    # Lcom/mediatek/ngin3d/animation/KeyframeDataSet;

    .prologue
    .line 72
    const/4 v0, 0x0

    invoke-direct {p0, v0, p1}, Lcom/mediatek/ngin3d/animation/KeyframeAnimation;-><init>(Lcom/mediatek/ngin3d/Actor;Lcom/mediatek/ngin3d/animation/KeyframeDataSet;)V

    .line 73
    return-void
.end method

.method static synthetic access$1(Lcom/mediatek/ngin3d/animation/KeyframeAnimation;)Ljava/util/List;
    .locals 1

    .prologue
    .line 69
    iget-object v0, p0, Lcom/mediatek/ngin3d/animation/KeyframeAnimation;->mTarget:Ljava/util/List;

    return-object v0
.end method

.method static synthetic access$2(Lcom/mediatek/ngin3d/animation/KeyframeAnimation;F)V
    .locals 0

    .prologue
    .line 150
    invoke-direct {p0, p1}, Lcom/mediatek/ngin3d/animation/KeyframeAnimation;->onAnimate(F)V

    return-void
.end method

.method private animateTarget(ILjava/lang/Object;Z)V
    .locals 4
    .param p1, "type"    # I
    .param p2, "value"    # Ljava/lang/Object;
    .param p3, "normalized"    # Z

    .prologue
    .line 168
    packed-switch p1, :pswitch_data_0

    .line 218
    .end local p2    # "value":Ljava/lang/Object;
    :cond_0
    :goto_0
    return-void

    .line 170
    .restart local p2    # "value":Ljava/lang/Object;
    :pswitch_0
    iget-object v2, p0, Lcom/mediatek/ngin3d/animation/KeyframeAnimation;->mTarget:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_1
    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mediatek/ngin3d/Actor;

    .line 171
    .local v0, "actor":Lcom/mediatek/ngin3d/Actor;
    instance-of v2, v0, Lcom/mediatek/ngin3d/Plane;

    if-eqz v2, :cond_2

    .line 172
    check-cast v0, Lcom/mediatek/ngin3d/Plane;

    .end local v0    # "actor":Lcom/mediatek/ngin3d/Actor;
    move-object v2, p2

    check-cast v2, Lcom/mediatek/ngin3d/Point;

    invoke-virtual {v0, v2}, Lcom/mediatek/ngin3d/Plane;->setAnchorPoint(Lcom/mediatek/ngin3d/Point;)V

    goto :goto_1

    .line 173
    .restart local v0    # "actor":Lcom/mediatek/ngin3d/Actor;
    :cond_2
    instance-of v2, v0, Lcom/mediatek/ngin3d/BitmapText;

    if-eqz v2, :cond_1

    .line 174
    check-cast v0, Lcom/mediatek/ngin3d/BitmapText;

    .end local v0    # "actor":Lcom/mediatek/ngin3d/Actor;
    move-object v2, p2

    check-cast v2, Lcom/mediatek/ngin3d/Point;

    invoke-virtual {v0, v2}, Lcom/mediatek/ngin3d/BitmapText;->setAnchorPoint(Lcom/mediatek/ngin3d/Point;)V

    goto :goto_1

    .line 179
    :pswitch_1
    if-eqz p3, :cond_3

    move-object v2, p2

    .line 180
    check-cast v2, Lcom/mediatek/ngin3d/Point;

    const/4 v3, 0x1

    iput-boolean v3, v2, Lcom/mediatek/ngin3d/Point;->isNormalized:Z

    .line 182
    :cond_3
    iget-object v2, p0, Lcom/mediatek/ngin3d/animation/KeyframeAnimation;->mTarget:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_2
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mediatek/ngin3d/Actor;

    .restart local v0    # "actor":Lcom/mediatek/ngin3d/Actor;
    move-object v2, p2

    .line 183
    check-cast v2, Lcom/mediatek/ngin3d/Point;

    invoke-virtual {v0, v2}, Lcom/mediatek/ngin3d/Actor;->setPosition(Lcom/mediatek/ngin3d/Point;)V

    goto :goto_2

    .line 187
    .end local v0    # "actor":Lcom/mediatek/ngin3d/Actor;
    :pswitch_2
    check-cast p2, Lcom/mediatek/ngin3d/Rotation;

    .end local p2    # "value":Ljava/lang/Object;
    iput-object p2, p0, Lcom/mediatek/ngin3d/animation/KeyframeAnimation;->mOrientation:Lcom/mediatek/ngin3d/Rotation;

    .line 188
    invoke-direct {p0}, Lcom/mediatek/ngin3d/animation/KeyframeAnimation;->updateTargetRotation()V

    goto :goto_0

    .line 191
    .restart local p2    # "value":Ljava/lang/Object;
    :pswitch_3
    check-cast p2, Ljava/lang/Float;

    .end local p2    # "value":Ljava/lang/Object;
    invoke-virtual {p2}, Ljava/lang/Float;->floatValue()F

    move-result v2

    iput v2, p0, Lcom/mediatek/ngin3d/animation/KeyframeAnimation;->mXRotation:F

    .line 192
    invoke-direct {p0}, Lcom/mediatek/ngin3d/animation/KeyframeAnimation;->updateTargetRotation()V

    goto :goto_0

    .line 195
    .restart local p2    # "value":Ljava/lang/Object;
    :pswitch_4
    check-cast p2, Ljava/lang/Float;

    .end local p2    # "value":Ljava/lang/Object;
    invoke-virtual {p2}, Ljava/lang/Float;->floatValue()F

    move-result v2

    iput v2, p0, Lcom/mediatek/ngin3d/animation/KeyframeAnimation;->mYRotation:F

    .line 196
    invoke-direct {p0}, Lcom/mediatek/ngin3d/animation/KeyframeAnimation;->updateTargetRotation()V

    goto :goto_0

    .line 199
    .restart local p2    # "value":Ljava/lang/Object;
    :pswitch_5
    check-cast p2, Ljava/lang/Float;

    .end local p2    # "value":Ljava/lang/Object;
    invoke-virtual {p2}, Ljava/lang/Float;->floatValue()F

    move-result v2

    iput v2, p0, Lcom/mediatek/ngin3d/animation/KeyframeAnimation;->mZRotation:F

    .line 200
    invoke-direct {p0}, Lcom/mediatek/ngin3d/animation/KeyframeAnimation;->updateTargetRotation()V

    goto :goto_0

    .line 203
    .restart local p2    # "value":Ljava/lang/Object;
    :pswitch_6
    iget-object v2, p0, Lcom/mediatek/ngin3d/animation/KeyframeAnimation;->mTarget:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_3
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mediatek/ngin3d/Actor;

    .restart local v0    # "actor":Lcom/mediatek/ngin3d/Actor;
    move-object v2, p2

    .line 204
    check-cast v2, Lcom/mediatek/ngin3d/Scale;

    invoke-virtual {v0, v2}, Lcom/mediatek/ngin3d/Actor;->setScale(Lcom/mediatek/ngin3d/Scale;)V

    goto :goto_3

    .line 208
    .end local v0    # "actor":Lcom/mediatek/ngin3d/Actor;
    :pswitch_7
    const v2, 0x40233333    # 2.55f

    check-cast p2, Ljava/lang/Float;

    .end local p2    # "value":Ljava/lang/Object;
    invoke-virtual {p2}, Ljava/lang/Float;->floatValue()F

    move-result v3

    mul-float/2addr v2, v3

    float-to-int v1, v2

    .line 209
    .local v1, "opacity":I
    iget-object v2, p0, Lcom/mediatek/ngin3d/animation/KeyframeAnimation;->mTarget:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_4
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mediatek/ngin3d/Actor;

    .line 210
    .restart local v0    # "actor":Lcom/mediatek/ngin3d/Actor;
    invoke-virtual {v0, v1}, Lcom/mediatek/ngin3d/Actor;->setOpacity(I)V

    goto :goto_4

    .line 168
    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_2
        :pswitch_6
        :pswitch_7
        :pswitch_3
        :pswitch_4
        :pswitch_5
        :pswitch_0
    .end packed-switch
.end method

.method private onAnimate(F)V
    .locals 7
    .param p1, "timeMs"    # F

    .prologue
    .line 151
    iget-object v5, p0, Lcom/mediatek/ngin3d/animation/KeyframeAnimation;->mTarget:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_1

    .line 165
    :cond_0
    return-void

    .line 155
    :cond_1
    const/high16 v5, 0x447a0000    # 1000.0f

    div-float v0, p1, v5

    .line 156
    .local v0, "currTime":F
    iget-object v5, p0, Lcom/mediatek/ngin3d/animation/KeyframeAnimation;->mInterpolatorSet:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v3

    .line 157
    .local v3, "size":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    if-ge v1, v3, :cond_0

    .line 158
    iget-object v5, p0, Lcom/mediatek/ngin3d/animation/KeyframeAnimation;->mInterpolatorSet:Ljava/util/ArrayList;

    invoke-virtual {v5, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mediatek/ngin3d/animation/KeyframeInterpolator;

    .line 159
    .local v2, "interpolator":Lcom/mediatek/ngin3d/animation/KeyframeInterpolator;
    invoke-virtual {v2, v0}, Lcom/mediatek/ngin3d/animation/KeyframeInterpolator;->getValue(F)Ljava/lang/Object;

    move-result-object v4

    .line 160
    .local v4, "value":Ljava/lang/Object;
    if-nez v4, :cond_2

    .line 157
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 163
    :cond_2
    invoke-virtual {v2}, Lcom/mediatek/ngin3d/animation/KeyframeInterpolator;->getType()I

    move-result v5

    invoke-virtual {v2}, Lcom/mediatek/ngin3d/animation/KeyframeInterpolator;->isNormalized()Z

    move-result v6

    invoke-direct {p0, v5, v4, v6}, Lcom/mediatek/ngin3d/animation/KeyframeAnimation;->animateTarget(ILjava/lang/Object;Z)V

    goto :goto_1
.end method

.method private setupTimelineListener()V
    .locals 2

    .prologue
    .line 82
    iget-object v0, p0, Lcom/mediatek/ngin3d/animation/KeyframeAnimation;->mTimeline:Lcom/mediatek/ngin3d/animation/Timeline;

    new-instance v1, Lcom/mediatek/ngin3d/animation/KeyframeAnimation$1;

    invoke-direct {v1, p0}, Lcom/mediatek/ngin3d/animation/KeyframeAnimation$1;-><init>(Lcom/mediatek/ngin3d/animation/KeyframeAnimation;)V

    invoke-virtual {v0, v1}, Lcom/mediatek/ngin3d/animation/Timeline;->addListener(Lcom/mediatek/ngin3d/animation/Timeline$Listener;)V

    .line 148
    return-void
.end method

.method private updateTargetRotation()V
    .locals 8

    .prologue
    .line 264
    iget-object v3, p0, Lcom/mediatek/ngin3d/animation/KeyframeAnimation;->mAppliedRotation:Lcom/mediatek/ngin3d/Rotation;

    invoke-virtual {v3}, Lcom/mediatek/ngin3d/Rotation;->getQuaternion()Lcom/mediatek/ngin3d/Quaternion;

    move-result-object v1

    .line 265
    .local v1, "appliedQ":Lcom/mediatek/ngin3d/Quaternion;
    iget-object v3, p0, Lcom/mediatek/ngin3d/animation/KeyframeAnimation;->mXYZRotation:Lcom/mediatek/ngin3d/Rotation;

    invoke-virtual {v3}, Lcom/mediatek/ngin3d/Rotation;->getQuaternion()Lcom/mediatek/ngin3d/Quaternion;

    move-result-object v2

    .line 266
    .local v2, "xyzQ":Lcom/mediatek/ngin3d/Quaternion;
    iget-object v3, p0, Lcom/mediatek/ngin3d/animation/KeyframeAnimation;->mXYZRotation:Lcom/mediatek/ngin3d/Rotation;

    sget-object v4, Lcom/mediatek/ngin3d/EulerOrder;->ZYX:Lcom/mediatek/ngin3d/EulerOrder;

    iget v5, p0, Lcom/mediatek/ngin3d/animation/KeyframeAnimation;->mXRotation:F

    iget v6, p0, Lcom/mediatek/ngin3d/animation/KeyframeAnimation;->mYRotation:F

    iget v7, p0, Lcom/mediatek/ngin3d/animation/KeyframeAnimation;->mZRotation:F

    invoke-virtual {v3, v4, v5, v6, v7}, Lcom/mediatek/ngin3d/Rotation;->set(Lcom/mediatek/ngin3d/EulerOrder;FFF)V

    .line 267
    invoke-virtual {v1, v2}, Lcom/mediatek/ngin3d/Quaternion;->set(Lcom/mediatek/ngin3d/Quaternion;)Lcom/mediatek/ngin3d/Quaternion;

    .line 268
    iget-object v3, p0, Lcom/mediatek/ngin3d/animation/KeyframeAnimation;->mOrientation:Lcom/mediatek/ngin3d/Rotation;

    invoke-virtual {v3}, Lcom/mediatek/ngin3d/Rotation;->getQuaternion()Lcom/mediatek/ngin3d/Quaternion;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/mediatek/ngin3d/Quaternion;->multiply(Lcom/mediatek/ngin3d/Quaternion;)Lcom/mediatek/ngin3d/Quaternion;

    .line 269
    iget-object v3, p0, Lcom/mediatek/ngin3d/animation/KeyframeAnimation;->mTarget:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-nez v4, :cond_0

    .line 272
    return-void

    .line 269
    :cond_0
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mediatek/ngin3d/Actor;

    .line 270
    .local v0, "actor":Lcom/mediatek/ngin3d/Actor;
    iget-object v4, p0, Lcom/mediatek/ngin3d/animation/KeyframeAnimation;->mAppliedRotation:Lcom/mediatek/ngin3d/Rotation;

    invoke-virtual {v0, v4}, Lcom/mediatek/ngin3d/Actor;->setRotation(Lcom/mediatek/ngin3d/Rotation;)V

    goto :goto_0
.end method


# virtual methods
.method public bridge synthetic clone()Lcom/mediatek/ngin3d/animation/BasicAnimation;
    .locals 1

    .prologue
    .line 1
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/animation/KeyframeAnimation;->clone()Lcom/mediatek/ngin3d/animation/KeyframeAnimation;

    move-result-object v0

    return-object v0
.end method

.method public clone()Lcom/mediatek/ngin3d/animation/KeyframeAnimation;
    .locals 2

    .prologue
    .line 317
    invoke-super {p0}, Lcom/mediatek/ngin3d/animation/BasicAnimation;->clone()Lcom/mediatek/ngin3d/animation/BasicAnimation;

    move-result-object v0

    check-cast v0, Lcom/mediatek/ngin3d/animation/KeyframeAnimation;

    .line 318
    .local v0, "animation":Lcom/mediatek/ngin3d/animation/KeyframeAnimation;
    invoke-direct {v0}, Lcom/mediatek/ngin3d/animation/KeyframeAnimation;->setupTimelineListener()V

    .line 319
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, v0, Lcom/mediatek/ngin3d/animation/KeyframeAnimation;->mTarget:Ljava/util/List;

    .line 320
    return-object v0
.end method

.method public complete()Lcom/mediatek/ngin3d/animation/Animation;
    .locals 1

    .prologue
    .line 300
    invoke-super {p0}, Lcom/mediatek/ngin3d/animation/BasicAnimation;->complete()Lcom/mediatek/ngin3d/animation/Animation;

    .line 301
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/animation/KeyframeAnimation;->getDirection()I

    move-result v0

    if-nez v0, :cond_0

    .line 302
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/animation/KeyframeAnimation;->getOriginalDuration()I

    move-result v0

    int-to-float v0, v0

    invoke-direct {p0, v0}, Lcom/mediatek/ngin3d/animation/KeyframeAnimation;->onAnimate(F)V

    .line 306
    :goto_0
    return-object p0

    .line 304
    :cond_0
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/mediatek/ngin3d/animation/KeyframeAnimation;->onAnimate(F)V

    goto :goto_0
.end method

.method public getAllTargets()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List",
            "<",
            "Lcom/mediatek/ngin3d/Actor;",
            ">;"
        }
    .end annotation

    .prologue
    .line 283
    iget-object v0, p0, Lcom/mediatek/ngin3d/animation/KeyframeAnimation;->mTarget:Ljava/util/List;

    return-object v0
.end method

.method public getTarget()Lcom/mediatek/ngin3d/Actor;
    .locals 2

    .prologue
    .line 276
    iget-object v0, p0, Lcom/mediatek/ngin3d/animation/KeyframeAnimation;->mTarget:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 277
    const/4 v0, 0x0

    .line 279
    :goto_0
    return-object v0

    :cond_0
    iget-object v0, p0, Lcom/mediatek/ngin3d/animation/KeyframeAnimation;->mTarget:Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mediatek/ngin3d/Actor;

    goto :goto_0
.end method

.method public reset()Lcom/mediatek/ngin3d/animation/Animation;
    .locals 1

    .prologue
    .line 288
    invoke-super {p0}, Lcom/mediatek/ngin3d/animation/BasicAnimation;->reset()Lcom/mediatek/ngin3d/animation/Animation;

    .line 289
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/animation/KeyframeAnimation;->getDirection()I

    move-result v0

    if-nez v0, :cond_0

    .line 290
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/mediatek/ngin3d/animation/KeyframeAnimation;->onAnimate(F)V

    .line 295
    :goto_0
    return-object p0

    .line 292
    :cond_0
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/animation/KeyframeAnimation;->getOriginalDuration()I

    move-result v0

    int-to-float v0, v0

    invoke-direct {p0, v0}, Lcom/mediatek/ngin3d/animation/KeyframeAnimation;->onAnimate(F)V

    goto :goto_0
.end method

.method public final setTarget(Lcom/mediatek/ngin3d/Actor;)Lcom/mediatek/ngin3d/animation/Animation;
    .locals 5
    .param p1, "target"    # Lcom/mediatek/ngin3d/Actor;

    .prologue
    .line 222
    iget-object v2, p0, Lcom/mediatek/ngin3d/animation/KeyframeAnimation;->mTarget:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->clear()V

    .line 223
    if-eqz p1, :cond_0

    .line 224
    iget-object v2, p0, Lcom/mediatek/ngin3d/animation/KeyframeAnimation;->mTarget:Ljava/util/List;

    invoke-interface {v2, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 229
    :cond_0
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Lcom/mediatek/ngin3d/animation/KeyframeAnimation;->mInterpolatorSet:Ljava/util/ArrayList;

    .line 230
    const/4 v2, 0x0

    invoke-virtual {p0, v2}, Lcom/mediatek/ngin3d/animation/KeyframeAnimation;->setDuration(I)Lcom/mediatek/ngin3d/animation/BasicAnimation;

    .line 231
    iget-object v2, p0, Lcom/mediatek/ngin3d/animation/KeyframeAnimation;->mKfDataSet:Lcom/mediatek/ngin3d/animation/KeyframeDataSet;

    invoke-virtual {v2}, Lcom/mediatek/ngin3d/animation/KeyframeDataSet;->getList()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_2

    .line 240
    return-object p0

    .line 231
    :cond_2
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mediatek/ngin3d/animation/KeyframeData;

    .line 233
    .local v1, "kfData":Lcom/mediatek/ngin3d/animation/KeyframeData;
    new-instance v0, Lcom/mediatek/ngin3d/animation/KeyframeInterpolator;

    invoke-virtual {v1}, Lcom/mediatek/ngin3d/animation/KeyframeData;->getSamples()Lcom/mediatek/ngin3d/animation/Samples;

    move-result-object v3

    invoke-direct {v0, v3}, Lcom/mediatek/ngin3d/animation/KeyframeInterpolator;-><init>(Lcom/mediatek/ngin3d/animation/Samples;)V

    .line 234
    .local v0, "interpolator":Lcom/mediatek/ngin3d/animation/KeyframeInterpolator;
    invoke-virtual {v1}, Lcom/mediatek/ngin3d/animation/KeyframeData;->isNormalized()Z

    move-result v3

    invoke-virtual {v0, v3}, Lcom/mediatek/ngin3d/animation/KeyframeInterpolator;->setNormalized(Z)V

    .line 235
    iget-object v3, p0, Lcom/mediatek/ngin3d/animation/KeyframeAnimation;->mInterpolatorSet:Ljava/util/ArrayList;

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 236
    invoke-virtual {v0}, Lcom/mediatek/ngin3d/animation/KeyframeInterpolator;->getDuration()I

    move-result v3

    invoke-virtual {p0}, Lcom/mediatek/ngin3d/animation/KeyframeAnimation;->getDuration()I

    move-result v4

    if-le v3, v4, :cond_1

    .line 237
    invoke-virtual {v0}, Lcom/mediatek/ngin3d/animation/KeyframeInterpolator;->getDuration()I

    move-result v3

    invoke-virtual {p0, v3}, Lcom/mediatek/ngin3d/animation/KeyframeAnimation;->setDuration(I)Lcom/mediatek/ngin3d/animation/BasicAnimation;

    goto :goto_0
.end method

.method public final varargs setTarget([Lcom/mediatek/ngin3d/Actor;)Lcom/mediatek/ngin3d/animation/Animation;
    .locals 5
    .param p1, "target"    # [Lcom/mediatek/ngin3d/Actor;

    .prologue
    .line 244
    iget-object v2, p0, Lcom/mediatek/ngin3d/animation/KeyframeAnimation;->mTarget:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->clear()V

    .line 245
    iget-object v2, p0, Lcom/mediatek/ngin3d/animation/KeyframeAnimation;->mTarget:Ljava/util/List;

    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 249
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Lcom/mediatek/ngin3d/animation/KeyframeAnimation;->mInterpolatorSet:Ljava/util/ArrayList;

    .line 250
    const/4 v2, 0x0

    invoke-virtual {p0, v2}, Lcom/mediatek/ngin3d/animation/KeyframeAnimation;->setDuration(I)Lcom/mediatek/ngin3d/animation/BasicAnimation;

    .line 251
    iget-object v2, p0, Lcom/mediatek/ngin3d/animation/KeyframeAnimation;->mKfDataSet:Lcom/mediatek/ngin3d/animation/KeyframeDataSet;

    invoke-virtual {v2}, Lcom/mediatek/ngin3d/animation/KeyframeDataSet;->getList()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_1

    .line 260
    return-object p0

    .line 251
    :cond_1
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mediatek/ngin3d/animation/KeyframeData;

    .line 253
    .local v1, "kfData":Lcom/mediatek/ngin3d/animation/KeyframeData;
    new-instance v0, Lcom/mediatek/ngin3d/animation/KeyframeInterpolator;

    invoke-virtual {v1}, Lcom/mediatek/ngin3d/animation/KeyframeData;->getSamples()Lcom/mediatek/ngin3d/animation/Samples;

    move-result-object v3

    invoke-direct {v0, v3}, Lcom/mediatek/ngin3d/animation/KeyframeInterpolator;-><init>(Lcom/mediatek/ngin3d/animation/Samples;)V

    .line 254
    .local v0, "interpolator":Lcom/mediatek/ngin3d/animation/KeyframeInterpolator;
    invoke-virtual {v1}, Lcom/mediatek/ngin3d/animation/KeyframeData;->isNormalized()Z

    move-result v3

    invoke-virtual {v0, v3}, Lcom/mediatek/ngin3d/animation/KeyframeInterpolator;->setNormalized(Z)V

    .line 255
    iget-object v3, p0, Lcom/mediatek/ngin3d/animation/KeyframeAnimation;->mInterpolatorSet:Ljava/util/ArrayList;

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 256
    invoke-virtual {v0}, Lcom/mediatek/ngin3d/animation/KeyframeInterpolator;->getDuration()I

    move-result v3

    invoke-virtual {p0}, Lcom/mediatek/ngin3d/animation/KeyframeAnimation;->getDuration()I

    move-result v4

    if-le v3, v4, :cond_0

    .line 257
    invoke-virtual {v0}, Lcom/mediatek/ngin3d/animation/KeyframeInterpolator;->getDuration()I

    move-result v3

    invoke-virtual {p0, v3}, Lcom/mediatek/ngin3d/animation/KeyframeAnimation;->setDuration(I)Lcom/mediatek/ngin3d/animation/BasicAnimation;

    goto :goto_0
.end method
