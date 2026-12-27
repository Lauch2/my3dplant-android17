.class public Lcom/mediatek/ngin3d/animation/KeyframeAnimator;
.super Landroid/animation/ValueAnimator;
.source "KeyframeAnimator.java"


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

.field private mTarget:Lcom/mediatek/ngin3d/Actor;

.field private mXRotation:F

.field private mXYZRotation:Lcom/mediatek/ngin3d/Rotation;

.field private mYRotation:F

.field private mZRotation:F


# direct methods
.method public constructor <init>(Lcom/mediatek/ngin3d/Actor;Lcom/mediatek/ngin3d/animation/KeyframeDataSet;)V
    .locals 4
    .param p1, "target"    # Lcom/mediatek/ngin3d/Actor;
    .param p2, "kfDataSet"    # Lcom/mediatek/ngin3d/animation/KeyframeDataSet;

    .prologue
    const/4 v2, 0x0

    .line 72
    invoke-direct {p0}, Landroid/animation/ValueAnimator;-><init>()V

    .line 59
    iput v2, p0, Lcom/mediatek/ngin3d/animation/KeyframeAnimator;->mXRotation:F

    .line 60
    iput v2, p0, Lcom/mediatek/ngin3d/animation/KeyframeAnimator;->mYRotation:F

    .line 61
    iput v2, p0, Lcom/mediatek/ngin3d/animation/KeyframeAnimator;->mZRotation:F

    .line 63
    new-instance v0, Lcom/mediatek/ngin3d/Rotation;

    invoke-direct {v0}, Lcom/mediatek/ngin3d/Rotation;-><init>()V

    iput-object v0, p0, Lcom/mediatek/ngin3d/animation/KeyframeAnimator;->mXYZRotation:Lcom/mediatek/ngin3d/Rotation;

    .line 64
    new-instance v0, Lcom/mediatek/ngin3d/Rotation;

    invoke-direct {v0}, Lcom/mediatek/ngin3d/Rotation;-><init>()V

    iput-object v0, p0, Lcom/mediatek/ngin3d/animation/KeyframeAnimator;->mAppliedRotation:Lcom/mediatek/ngin3d/Rotation;

    .line 73
    iput-object p2, p0, Lcom/mediatek/ngin3d/animation/KeyframeAnimator;->mKfDataSet:Lcom/mediatek/ngin3d/animation/KeyframeDataSet;

    .line 74
    invoke-virtual {p0, p1}, Lcom/mediatek/ngin3d/animation/KeyframeAnimator;->setTarget(Lcom/mediatek/ngin3d/Actor;)V

    .line 75
    const/4 v0, 0x2

    new-array v0, v0, [F

    const/4 v1, 0x0

    aput v2, v0, v1

    const/4 v1, 0x1

    invoke-virtual {p0}, Lcom/mediatek/ngin3d/animation/KeyframeAnimator;->getDuration()J

    move-result-wide v2

    long-to-float v2, v2

    aput v2, v0, v1

    invoke-virtual {p0, v0}, Lcom/mediatek/ngin3d/animation/KeyframeAnimator;->setFloatValues([F)V

    .line 77
    new-instance v0, Lcom/mediatek/ngin3d/animation/KeyframeAnimator$1;

    invoke-direct {v0, p0}, Lcom/mediatek/ngin3d/animation/KeyframeAnimator$1;-><init>(Lcom/mediatek/ngin3d/animation/KeyframeAnimator;)V

    invoke-virtual {p0, v0}, Lcom/mediatek/ngin3d/animation/KeyframeAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 82
    return-void
.end method

.method public constructor <init>(Lcom/mediatek/ngin3d/animation/KeyframeDataSet;)V
    .locals 1
    .param p1, "kfDataSet"    # Lcom/mediatek/ngin3d/animation/KeyframeDataSet;

    .prologue
    .line 69
    const/4 v0, 0x0

    invoke-direct {p0, v0, p1}, Lcom/mediatek/ngin3d/animation/KeyframeAnimator;-><init>(Lcom/mediatek/ngin3d/Actor;Lcom/mediatek/ngin3d/animation/KeyframeDataSet;)V

    .line 70
    return-void
.end method

.method static synthetic access$1(Lcom/mediatek/ngin3d/animation/KeyframeAnimator;F)V
    .locals 0

    .prologue
    .line 84
    invoke-direct {p0, p1}, Lcom/mediatek/ngin3d/animation/KeyframeAnimator;->onAnimate(F)V

    return-void
.end method

.method private animateTarget(ILjava/lang/Object;Z)V
    .locals 3
    .param p1, "type"    # I
    .param p2, "value"    # Ljava/lang/Object;
    .param p3, "normalized"    # Z

    .prologue
    .line 101
    packed-switch p1, :pswitch_data_0

    .line 143
    .end local p2    # "value":Ljava/lang/Object;
    :cond_0
    :goto_0
    return-void

    .line 103
    .restart local p2    # "value":Ljava/lang/Object;
    :pswitch_0
    iget-object v1, p0, Lcom/mediatek/ngin3d/animation/KeyframeAnimator;->mTarget:Lcom/mediatek/ngin3d/Actor;

    instance-of v1, v1, Lcom/mediatek/ngin3d/Plane;

    if-eqz v1, :cond_1

    .line 104
    iget-object v1, p0, Lcom/mediatek/ngin3d/animation/KeyframeAnimator;->mTarget:Lcom/mediatek/ngin3d/Actor;

    check-cast v1, Lcom/mediatek/ngin3d/Plane;

    check-cast p2, Lcom/mediatek/ngin3d/Point;

    .end local p2    # "value":Ljava/lang/Object;
    invoke-virtual {v1, p2}, Lcom/mediatek/ngin3d/Plane;->setAnchorPoint(Lcom/mediatek/ngin3d/Point;)V

    goto :goto_0

    .line 105
    .restart local p2    # "value":Ljava/lang/Object;
    :cond_1
    iget-object v1, p0, Lcom/mediatek/ngin3d/animation/KeyframeAnimator;->mTarget:Lcom/mediatek/ngin3d/Actor;

    instance-of v1, v1, Lcom/mediatek/ngin3d/BitmapText;

    if-eqz v1, :cond_0

    .line 106
    iget-object v1, p0, Lcom/mediatek/ngin3d/animation/KeyframeAnimator;->mTarget:Lcom/mediatek/ngin3d/Actor;

    check-cast v1, Lcom/mediatek/ngin3d/BitmapText;

    check-cast p2, Lcom/mediatek/ngin3d/Point;

    .end local p2    # "value":Ljava/lang/Object;
    invoke-virtual {v1, p2}, Lcom/mediatek/ngin3d/BitmapText;->setAnchorPoint(Lcom/mediatek/ngin3d/Point;)V

    goto :goto_0

    .line 110
    .restart local p2    # "value":Ljava/lang/Object;
    :pswitch_1
    if-eqz p3, :cond_2

    move-object v1, p2

    .line 111
    check-cast v1, Lcom/mediatek/ngin3d/Point;

    const/4 v2, 0x1

    iput-boolean v2, v1, Lcom/mediatek/ngin3d/Point;->isNormalized:Z

    .line 113
    :cond_2
    iget-object v1, p0, Lcom/mediatek/ngin3d/animation/KeyframeAnimator;->mTarget:Lcom/mediatek/ngin3d/Actor;

    check-cast p2, Lcom/mediatek/ngin3d/Point;

    .end local p2    # "value":Ljava/lang/Object;
    invoke-virtual {v1, p2}, Lcom/mediatek/ngin3d/Actor;->setPosition(Lcom/mediatek/ngin3d/Point;)V

    goto :goto_0

    .line 116
    .restart local p2    # "value":Ljava/lang/Object;
    :pswitch_2
    check-cast p2, Lcom/mediatek/ngin3d/Rotation;

    .end local p2    # "value":Ljava/lang/Object;
    iput-object p2, p0, Lcom/mediatek/ngin3d/animation/KeyframeAnimator;->mOrientation:Lcom/mediatek/ngin3d/Rotation;

    .line 117
    invoke-direct {p0}, Lcom/mediatek/ngin3d/animation/KeyframeAnimator;->updateTargetRotation()V

    goto :goto_0

    .line 120
    .restart local p2    # "value":Ljava/lang/Object;
    :pswitch_3
    check-cast p2, Ljava/lang/Float;

    .end local p2    # "value":Ljava/lang/Object;
    invoke-virtual {p2}, Ljava/lang/Float;->floatValue()F

    move-result v1

    iput v1, p0, Lcom/mediatek/ngin3d/animation/KeyframeAnimator;->mXRotation:F

    .line 121
    invoke-direct {p0}, Lcom/mediatek/ngin3d/animation/KeyframeAnimator;->updateTargetRotation()V

    goto :goto_0

    .line 124
    .restart local p2    # "value":Ljava/lang/Object;
    :pswitch_4
    check-cast p2, Ljava/lang/Float;

    .end local p2    # "value":Ljava/lang/Object;
    invoke-virtual {p2}, Ljava/lang/Float;->floatValue()F

    move-result v1

    iput v1, p0, Lcom/mediatek/ngin3d/animation/KeyframeAnimator;->mYRotation:F

    .line 125
    invoke-direct {p0}, Lcom/mediatek/ngin3d/animation/KeyframeAnimator;->updateTargetRotation()V

    goto :goto_0

    .line 128
    .restart local p2    # "value":Ljava/lang/Object;
    :pswitch_5
    check-cast p2, Ljava/lang/Float;

    .end local p2    # "value":Ljava/lang/Object;
    invoke-virtual {p2}, Ljava/lang/Float;->floatValue()F

    move-result v1

    iput v1, p0, Lcom/mediatek/ngin3d/animation/KeyframeAnimator;->mZRotation:F

    .line 129
    invoke-direct {p0}, Lcom/mediatek/ngin3d/animation/KeyframeAnimator;->updateTargetRotation()V

    goto :goto_0

    .line 132
    .restart local p2    # "value":Ljava/lang/Object;
    :pswitch_6
    iget-object v1, p0, Lcom/mediatek/ngin3d/animation/KeyframeAnimator;->mTarget:Lcom/mediatek/ngin3d/Actor;

    check-cast p2, Lcom/mediatek/ngin3d/Scale;

    .end local p2    # "value":Ljava/lang/Object;
    invoke-virtual {v1, p2}, Lcom/mediatek/ngin3d/Actor;->setScale(Lcom/mediatek/ngin3d/Scale;)V

    goto :goto_0

    .line 135
    .restart local p2    # "value":Ljava/lang/Object;
    :pswitch_7
    const v1, 0x40233333    # 2.55f

    check-cast p2, Ljava/lang/Float;

    .end local p2    # "value":Ljava/lang/Object;
    invoke-virtual {p2}, Ljava/lang/Float;->floatValue()F

    move-result v2

    mul-float/2addr v1, v2

    float-to-int v0, v1

    .line 136
    .local v0, "opacity":I
    iget-object v1, p0, Lcom/mediatek/ngin3d/animation/KeyframeAnimator;->mTarget:Lcom/mediatek/ngin3d/Actor;

    invoke-virtual {v1, v0}, Lcom/mediatek/ngin3d/Actor;->setOpacity(I)V

    goto :goto_0

    .line 101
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
    .line 85
    iget-object v5, p0, Lcom/mediatek/ngin3d/animation/KeyframeAnimator;->mTarget:Lcom/mediatek/ngin3d/Actor;

    if-nez v5, :cond_1

    .line 98
    :cond_0
    return-void

    .line 88
    :cond_1
    const/high16 v5, 0x447a0000    # 1000.0f

    div-float v0, p1, v5

    .line 89
    .local v0, "currTime":F
    iget-object v5, p0, Lcom/mediatek/ngin3d/animation/KeyframeAnimator;->mInterpolatorSet:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v3

    .line 90
    .local v3, "size":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    if-ge v1, v3, :cond_0

    .line 91
    iget-object v5, p0, Lcom/mediatek/ngin3d/animation/KeyframeAnimator;->mInterpolatorSet:Ljava/util/ArrayList;

    invoke-virtual {v5, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mediatek/ngin3d/animation/KeyframeInterpolator;

    .line 92
    .local v2, "interpolator":Lcom/mediatek/ngin3d/animation/KeyframeInterpolator;
    invoke-virtual {v2, v0}, Lcom/mediatek/ngin3d/animation/KeyframeInterpolator;->getValue(F)Ljava/lang/Object;

    move-result-object v4

    .line 93
    .local v4, "value":Ljava/lang/Object;
    if-nez v4, :cond_2

    .line 90
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 96
    :cond_2
    invoke-virtual {v2}, Lcom/mediatek/ngin3d/animation/KeyframeInterpolator;->getType()I

    move-result v5

    invoke-virtual {v2}, Lcom/mediatek/ngin3d/animation/KeyframeInterpolator;->isNormalized()Z

    move-result v6

    invoke-direct {p0, v5, v4, v6}, Lcom/mediatek/ngin3d/animation/KeyframeAnimator;->animateTarget(ILjava/lang/Object;Z)V

    goto :goto_1
.end method

.method private updateTargetRotation()V
    .locals 7

    .prologue
    .line 163
    iget-object v2, p0, Lcom/mediatek/ngin3d/animation/KeyframeAnimator;->mAppliedRotation:Lcom/mediatek/ngin3d/Rotation;

    invoke-virtual {v2}, Lcom/mediatek/ngin3d/Rotation;->getQuaternion()Lcom/mediatek/ngin3d/Quaternion;

    move-result-object v0

    .line 164
    .local v0, "appliedQ":Lcom/mediatek/ngin3d/Quaternion;
    iget-object v2, p0, Lcom/mediatek/ngin3d/animation/KeyframeAnimator;->mXYZRotation:Lcom/mediatek/ngin3d/Rotation;

    invoke-virtual {v2}, Lcom/mediatek/ngin3d/Rotation;->getQuaternion()Lcom/mediatek/ngin3d/Quaternion;

    move-result-object v1

    .line 165
    .local v1, "xyzQ":Lcom/mediatek/ngin3d/Quaternion;
    iget-object v2, p0, Lcom/mediatek/ngin3d/animation/KeyframeAnimator;->mXYZRotation:Lcom/mediatek/ngin3d/Rotation;

    sget-object v3, Lcom/mediatek/ngin3d/EulerOrder;->ZYX:Lcom/mediatek/ngin3d/EulerOrder;

    iget v4, p0, Lcom/mediatek/ngin3d/animation/KeyframeAnimator;->mXRotation:F

    iget v5, p0, Lcom/mediatek/ngin3d/animation/KeyframeAnimator;->mYRotation:F

    iget v6, p0, Lcom/mediatek/ngin3d/animation/KeyframeAnimator;->mZRotation:F

    invoke-virtual {v2, v3, v4, v5, v6}, Lcom/mediatek/ngin3d/Rotation;->set(Lcom/mediatek/ngin3d/EulerOrder;FFF)V

    .line 166
    invoke-virtual {v0, v1}, Lcom/mediatek/ngin3d/Quaternion;->set(Lcom/mediatek/ngin3d/Quaternion;)Lcom/mediatek/ngin3d/Quaternion;

    .line 167
    iget-object v2, p0, Lcom/mediatek/ngin3d/animation/KeyframeAnimator;->mOrientation:Lcom/mediatek/ngin3d/Rotation;

    invoke-virtual {v2}, Lcom/mediatek/ngin3d/Rotation;->getQuaternion()Lcom/mediatek/ngin3d/Quaternion;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/mediatek/ngin3d/Quaternion;->multiply(Lcom/mediatek/ngin3d/Quaternion;)Lcom/mediatek/ngin3d/Quaternion;

    .line 168
    iget-object v2, p0, Lcom/mediatek/ngin3d/animation/KeyframeAnimator;->mTarget:Lcom/mediatek/ngin3d/Actor;

    iget-object v3, p0, Lcom/mediatek/ngin3d/animation/KeyframeAnimator;->mAppliedRotation:Lcom/mediatek/ngin3d/Rotation;

    invoke-virtual {v2, v3}, Lcom/mediatek/ngin3d/Actor;->setRotation(Lcom/mediatek/ngin3d/Rotation;)V

    .line 169
    return-void
.end method


# virtual methods
.method public bridge synthetic clone()Landroid/animation/ValueAnimator;
    .locals 1

    .prologue
    .line 1
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/animation/KeyframeAnimator;->clone()Lcom/mediatek/ngin3d/animation/KeyframeAnimator;

    move-result-object v0

    return-object v0
.end method

.method public clone()Lcom/mediatek/ngin3d/animation/KeyframeAnimator;
    .locals 2

    .prologue
    .line 183
    invoke-super {p0}, Landroid/animation/ValueAnimator;->clone()Landroid/animation/ValueAnimator;

    move-result-object v0

    check-cast v0, Lcom/mediatek/ngin3d/animation/KeyframeAnimator;

    .line 184
    .local v0, "animation":Lcom/mediatek/ngin3d/animation/KeyframeAnimator;
    const/4 v1, 0x0

    iput-object v1, v0, Lcom/mediatek/ngin3d/animation/KeyframeAnimator;->mTarget:Lcom/mediatek/ngin3d/Actor;

    .line 185
    return-object v0
.end method

.method public getTarget()Lcom/mediatek/ngin3d/Actor;
    .locals 1

    .prologue
    .line 172
    iget-object v0, p0, Lcom/mediatek/ngin3d/animation/KeyframeAnimator;->mTarget:Lcom/mediatek/ngin3d/Actor;

    return-object v0
.end method

.method public final setTarget(Lcom/mediatek/ngin3d/Actor;)V
    .locals 8
    .param p1, "target"    # Lcom/mediatek/ngin3d/Actor;

    .prologue
    .line 146
    iput-object p1, p0, Lcom/mediatek/ngin3d/animation/KeyframeAnimator;->mTarget:Lcom/mediatek/ngin3d/Actor;

    .line 149
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Lcom/mediatek/ngin3d/animation/KeyframeAnimator;->mInterpolatorSet:Ljava/util/ArrayList;

    .line 151
    iget-object v2, p0, Lcom/mediatek/ngin3d/animation/KeyframeAnimator;->mKfDataSet:Lcom/mediatek/ngin3d/animation/KeyframeDataSet;

    invoke-virtual {v2}, Lcom/mediatek/ngin3d/animation/KeyframeDataSet;->getList()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_1

    .line 160
    return-void

    .line 151
    :cond_1
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mediatek/ngin3d/animation/KeyframeData;

    .line 153
    .local v1, "kfData":Lcom/mediatek/ngin3d/animation/KeyframeData;
    new-instance v0, Lcom/mediatek/ngin3d/animation/KeyframeInterpolator;

    invoke-virtual {v1}, Lcom/mediatek/ngin3d/animation/KeyframeData;->getSamples()Lcom/mediatek/ngin3d/animation/Samples;

    move-result-object v3

    invoke-direct {v0, v3}, Lcom/mediatek/ngin3d/animation/KeyframeInterpolator;-><init>(Lcom/mediatek/ngin3d/animation/Samples;)V

    .line 154
    .local v0, "interpolator":Lcom/mediatek/ngin3d/animation/KeyframeInterpolator;
    invoke-virtual {v1}, Lcom/mediatek/ngin3d/animation/KeyframeData;->isNormalized()Z

    move-result v3

    invoke-virtual {v0, v3}, Lcom/mediatek/ngin3d/animation/KeyframeInterpolator;->setNormalized(Z)V

    .line 155
    iget-object v3, p0, Lcom/mediatek/ngin3d/animation/KeyframeAnimator;->mInterpolatorSet:Ljava/util/ArrayList;

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 156
    invoke-virtual {v0}, Lcom/mediatek/ngin3d/animation/KeyframeInterpolator;->getDuration()I

    move-result v3

    int-to-long v4, v3

    invoke-virtual {p0}, Lcom/mediatek/ngin3d/animation/KeyframeAnimator;->getDuration()J

    move-result-wide v6

    cmp-long v3, v4, v6

    if-lez v3, :cond_0

    .line 157
    invoke-virtual {v0}, Lcom/mediatek/ngin3d/animation/KeyframeInterpolator;->getDuration()I

    move-result v3

    int-to-long v4, v3

    invoke-virtual {p0, v4, v5}, Lcom/mediatek/ngin3d/animation/KeyframeAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    goto :goto_0
.end method
