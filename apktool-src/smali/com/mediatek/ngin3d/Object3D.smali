.class public abstract Lcom/mediatek/ngin3d/Object3D;
.super Lcom/mediatek/ngin3d/Actor;
.source "Object3D.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/ngin3d/Object3D$Object3DAnimation;
    }
.end annotation


# static fields
.field public static final DEFAULT:Ljava/lang/String; = "default"

.field public static final PROPNAME_NODE_ROTATION:Ljava/lang/String; = "node_rotation"

.field public static final PROP_ANIMATION_LOOP_ENABLED:Lcom/mediatek/ngin3d/Property;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mediatek/ngin3d/Property",
            "<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field public static final PROP_ANIMATION_PLAYING:Lcom/mediatek/ngin3d/Property;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mediatek/ngin3d/Property",
            "<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field public static final PROP_ANIMATION_PROGRESS:Lcom/mediatek/ngin3d/Property;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mediatek/ngin3d/Property",
            "<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field public static final PROP_ANIMATION_SPEED:Lcom/mediatek/ngin3d/Property;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mediatek/ngin3d/Property",
            "<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field static final PROP_OBJ_SRC:Lcom/mediatek/ngin3d/Property;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mediatek/ngin3d/Property",
            "<",
            "Lcom/mediatek/ngin3d/presentation/ObjectSource;",
            ">;"
        }
    .end annotation
.end field

.field public static final TAG:Ljava/lang/String; = "Object3D"


# instance fields
.field private mAnimation:Lcom/mediatek/ngin3d/Object3D$Object3DAnimation;


# direct methods
.method static constructor <clinit>()V
    .locals 8

    .prologue
    const/4 v7, 0x0

    const/4 v6, 0x1

    const/4 v5, 0x0

    .line 73
    new-instance v0, Lcom/mediatek/ngin3d/Property;

    const-string v1, "image_source"

    new-array v2, v5, [Lcom/mediatek/ngin3d/Property;

    invoke-direct {v0, v1, v7, v2}, Lcom/mediatek/ngin3d/Property;-><init>(Ljava/lang/String;Ljava/lang/Object;[Lcom/mediatek/ngin3d/Property;)V

    .line 72
    sput-object v0, Lcom/mediatek/ngin3d/Object3D;->PROP_OBJ_SRC:Lcom/mediatek/ngin3d/Property;

    .line 77
    new-instance v0, Lcom/mediatek/ngin3d/Property;

    const-string v1, "animation_playing"

    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    new-array v3, v6, [Lcom/mediatek/ngin3d/Property;

    sget-object v4, Lcom/mediatek/ngin3d/Object3D;->PROP_OBJ_SRC:Lcom/mediatek/ngin3d/Property;

    aput-object v4, v3, v5

    invoke-direct {v0, v1, v2, v3}, Lcom/mediatek/ngin3d/Property;-><init>(Ljava/lang/String;Ljava/lang/Object;[Lcom/mediatek/ngin3d/Property;)V

    .line 76
    sput-object v0, Lcom/mediatek/ngin3d/Object3D;->PROP_ANIMATION_PLAYING:Lcom/mediatek/ngin3d/Property;

    .line 81
    new-instance v0, Lcom/mediatek/ngin3d/Property;

    const-string v1, "animation_progress"

    const/4 v2, 0x0

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    new-array v3, v6, [Lcom/mediatek/ngin3d/Property;

    sget-object v4, Lcom/mediatek/ngin3d/Object3D;->PROP_OBJ_SRC:Lcom/mediatek/ngin3d/Property;

    aput-object v4, v3, v5

    invoke-direct {v0, v1, v2, v3}, Lcom/mediatek/ngin3d/Property;-><init>(Ljava/lang/String;Ljava/lang/Object;[Lcom/mediatek/ngin3d/Property;)V

    .line 80
    sput-object v0, Lcom/mediatek/ngin3d/Object3D;->PROP_ANIMATION_PROGRESS:Lcom/mediatek/ngin3d/Property;

    .line 90
    new-instance v0, Lcom/mediatek/ngin3d/Property;

    const-string v1, "animation_loop_enabled"

    new-array v2, v6, [Lcom/mediatek/ngin3d/Property;

    sget-object v3, Lcom/mediatek/ngin3d/Object3D;->PROP_OBJ_SRC:Lcom/mediatek/ngin3d/Property;

    aput-object v3, v2, v5

    invoke-direct {v0, v1, v7, v2}, Lcom/mediatek/ngin3d/Property;-><init>(Ljava/lang/String;Ljava/lang/Object;[Lcom/mediatek/ngin3d/Property;)V

    .line 89
    sput-object v0, Lcom/mediatek/ngin3d/Object3D;->PROP_ANIMATION_LOOP_ENABLED:Lcom/mediatek/ngin3d/Property;

    .line 94
    new-instance v0, Lcom/mediatek/ngin3d/Property;

    const-string v1, "animation_speed"

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    new-array v3, v6, [Lcom/mediatek/ngin3d/Property;

    sget-object v4, Lcom/mediatek/ngin3d/Object3D;->PROP_OBJ_SRC:Lcom/mediatek/ngin3d/Property;

    aput-object v4, v3, v5

    invoke-direct {v0, v1, v2, v3}, Lcom/mediatek/ngin3d/Property;-><init>(Ljava/lang/String;Ljava/lang/Object;[Lcom/mediatek/ngin3d/Property;)V

    .line 93
    sput-object v0, Lcom/mediatek/ngin3d/Object3D;->PROP_ANIMATION_SPEED:Lcom/mediatek/ngin3d/Property;

    .line 54
    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .prologue
    .line 54
    invoke-direct {p0}, Lcom/mediatek/ngin3d/Actor;-><init>()V

    return-void
.end method

.method static synthetic access$10(Lcom/mediatek/ngin3d/Object3D;)Lcom/mediatek/ngin3d/Object3D$Object3DAnimation;
    .locals 1

    .prologue
    .line 64
    iget-object v0, p0, Lcom/mediatek/ngin3d/Object3D;->mAnimation:Lcom/mediatek/ngin3d/Object3D$Object3DAnimation;

    return-object v0
.end method

.method static synthetic access$9(Lcom/mediatek/ngin3d/Object3D;F)V
    .locals 0

    .prologue
    .line 427
    invoke-direct {p0, p1}, Lcom/mediatek/ngin3d/Object3D;->update(F)V

    return-void
.end method

.method private update(F)V
    .locals 1
    .param p1, "time"    # F

    .prologue
    .line 428
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/Object3D;->isRealized()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 429
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/Object3D;->getPresentation()Lcom/mediatek/ngin3d/presentation/IObject3d;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/mediatek/ngin3d/presentation/IObject3d;->update(F)V

    .line 431
    :cond_0
    return-void
.end method


# virtual methods
.method protected applyValue(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;)Z
    .locals 9
    .param p1, "property"    # Lcom/mediatek/ngin3d/Property;
    .param p2, "value"    # Ljava/lang/Object;

    .prologue
    const/4 v7, 0x0

    const/4 v6, 0x1

    .line 149
    invoke-super {p0, p1, p2}, Lcom/mediatek/ngin3d/Actor;->applyValue(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_1

    .line 205
    .end local p2    # "value":Ljava/lang/Object;
    :cond_0
    :goto_0
    return v6

    .line 153
    .restart local p2    # "value":Ljava/lang/Object;
    :cond_1
    instance-of v8, p1, Lcom/mediatek/ngin3d/KeyPathProperty;

    if-eqz v8, :cond_2

    move-object v0, p1

    .line 154
    check-cast v0, Lcom/mediatek/ngin3d/KeyPathProperty;

    .line 155
    .local v0, "kp":Lcom/mediatek/ngin3d/KeyPathProperty;
    invoke-virtual {v0, v7}, Lcom/mediatek/ngin3d/KeyPathProperty;->getKey(I)Ljava/lang/String;

    move-result-object v2

    .line 157
    .local v2, "propertyName":Ljava/lang/String;
    const-string v8, "node_rotation"

    invoke-virtual {v2, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_8

    .line 158
    invoke-virtual {v0, v6}, Lcom/mediatek/ngin3d/KeyPathProperty;->getKey(I)Ljava/lang/String;

    move-result-object v4

    .line 159
    .local v4, "sceneNodeName":Ljava/lang/String;
    if-eqz p2, :cond_0

    move-object v3, p2

    .line 160
    check-cast v3, Lcom/mediatek/ngin3d/Rotation;

    .line 161
    .local v3, "rotation":Lcom/mediatek/ngin3d/Rotation;
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/Object3D;->getPresentation()Lcom/mediatek/ngin3d/presentation/IObject3d;

    move-result-object v7

    invoke-interface {v7, v4, v3}, Lcom/mediatek/ngin3d/presentation/IObject3d;->setRotation(Ljava/lang/String;Lcom/mediatek/ngin3d/Rotation;)V

    goto :goto_0

    .line 166
    .end local v0    # "kp":Lcom/mediatek/ngin3d/KeyPathProperty;
    .end local v2    # "propertyName":Ljava/lang/String;
    .end local v3    # "rotation":Lcom/mediatek/ngin3d/Rotation;
    .end local v4    # "sceneNodeName":Ljava/lang/String;
    :cond_2
    sget-object v8, Lcom/mediatek/ngin3d/Object3D;->PROP_ANIMATION_PLAYING:Lcom/mediatek/ngin3d/Property;

    invoke-virtual {p1, v8}, Lcom/mediatek/ngin3d/Property;->sameInstance(Lcom/mediatek/ngin3d/Property;)Z

    move-result v8

    if-eqz v8, :cond_3

    .line 167
    if-eqz p2, :cond_0

    .line 168
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/Object3D;->getPresentation()Lcom/mediatek/ngin3d/presentation/IObject3d;

    move-result-object v7

    check-cast p2, Ljava/lang/Boolean;

    .end local p2    # "value":Ljava/lang/Object;
    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v8

    invoke-interface {v7, v8}, Lcom/mediatek/ngin3d/presentation/IObject3d;->setAnimationPlaying(Z)V

    goto :goto_0

    .line 171
    .restart local p2    # "value":Ljava/lang/Object;
    :cond_3
    sget-object v8, Lcom/mediatek/ngin3d/Object3D;->PROP_ANIMATION_PROGRESS:Lcom/mediatek/ngin3d/Property;

    invoke-virtual {p1, v8}, Lcom/mediatek/ngin3d/Property;->sameInstance(Lcom/mediatek/ngin3d/Property;)Z

    move-result v8

    if-eqz v8, :cond_4

    .line 172
    if-eqz p2, :cond_0

    .line 173
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/Object3D;->getPresentation()Lcom/mediatek/ngin3d/presentation/IObject3d;

    move-result-object v7

    check-cast p2, Ljava/lang/Float;

    .end local p2    # "value":Ljava/lang/Object;
    invoke-virtual {p2}, Ljava/lang/Float;->floatValue()F

    move-result v8

    invoke-interface {v7, v8}, Lcom/mediatek/ngin3d/presentation/IObject3d;->setAnimationProgress(F)V

    goto :goto_0

    .line 176
    .restart local p2    # "value":Ljava/lang/Object;
    :cond_4
    sget-object v8, Lcom/mediatek/ngin3d/Object3D;->PROP_ANIMATION_LOOP_ENABLED:Lcom/mediatek/ngin3d/Property;

    invoke-virtual {p1, v8}, Lcom/mediatek/ngin3d/Property;->sameInstance(Lcom/mediatek/ngin3d/Property;)Z

    move-result v8

    if-eqz v8, :cond_5

    .line 177
    if-eqz p2, :cond_0

    .line 178
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/Object3D;->getPresentation()Lcom/mediatek/ngin3d/presentation/IObject3d;

    move-result-object v7

    check-cast p2, Ljava/lang/Boolean;

    .end local p2    # "value":Ljava/lang/Object;
    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v8

    invoke-interface {v7, v8}, Lcom/mediatek/ngin3d/presentation/IObject3d;->setAnimationLoopEnabled(Z)V

    goto :goto_0

    .line 181
    .restart local p2    # "value":Ljava/lang/Object;
    :cond_5
    sget-object v8, Lcom/mediatek/ngin3d/Object3D;->PROP_ANIMATION_SPEED:Lcom/mediatek/ngin3d/Property;

    invoke-virtual {p1, v8}, Lcom/mediatek/ngin3d/Property;->sameInstance(Lcom/mediatek/ngin3d/Property;)Z

    move-result v8

    if-eqz v8, :cond_6

    .line 182
    if-eqz p2, :cond_0

    .line 183
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/Object3D;->getPresentation()Lcom/mediatek/ngin3d/presentation/IObject3d;

    move-result-object v7

    check-cast p2, Ljava/lang/Float;

    .end local p2    # "value":Ljava/lang/Object;
    invoke-virtual {p2}, Ljava/lang/Float;->floatValue()F

    move-result v8

    invoke-interface {v7, v8}, Lcom/mediatek/ngin3d/presentation/IObject3d;->setAnimationSpeed(F)V

    goto/16 :goto_0

    .line 186
    .restart local p2    # "value":Ljava/lang/Object;
    :cond_6
    sget-object v8, Lcom/mediatek/ngin3d/Object3D;->PROP_OBJ_SRC:Lcom/mediatek/ngin3d/Property;

    invoke-virtual {p1, v8}, Lcom/mediatek/ngin3d/Property;->sameInstance(Lcom/mediatek/ngin3d/Property;)Z

    move-result v8

    if-eqz v8, :cond_8

    move-object v5, p2

    .line 187
    check-cast v5, Lcom/mediatek/ngin3d/presentation/ObjectSource;

    .line 188
    .local v5, "src":Lcom/mediatek/ngin3d/presentation/ObjectSource;
    if-nez v5, :cond_7

    move v6, v7

    .line 189
    goto/16 :goto_0

    .line 191
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/Object3D;->getPresentation()Lcom/mediatek/ngin3d/presentation/IObject3d;

    move-result-object v7

    invoke-interface {v7, v5}, Lcom/mediatek/ngin3d/presentation/IObject3d;->setObjectSource(Lcom/mediatek/ngin3d/presentation/ObjectSource;)V

    .line 193
    iget-object v7, p0, Lcom/mediatek/ngin3d/Object3D;->mAnimation:Lcom/mediatek/ngin3d/Object3D$Object3DAnimation;

    if-eqz v7, :cond_0

    .line 194
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/Object3D;->getPresentation()Lcom/mediatek/ngin3d/presentation/IObject3d;

    move-result-object v7

    invoke-interface {v7}, Lcom/mediatek/ngin3d/presentation/IObject3d;->getAnimationLength()F

    move-result v7

    .line 195
    const/high16 v8, 0x447a0000    # 1000.0f

    .line 194
    mul-float/2addr v7, v8

    float-to-int v1, v7

    .line 196
    .local v1, "lengthMs":I
    iget-object v7, p0, Lcom/mediatek/ngin3d/Object3D;->mAnimation:Lcom/mediatek/ngin3d/Object3D$Object3DAnimation;

    invoke-virtual {v7, v1}, Lcom/mediatek/ngin3d/Object3D$Object3DAnimation;->setDuration(I)Lcom/mediatek/ngin3d/animation/BasicAnimation;

    .line 197
    iget-object v7, p0, Lcom/mediatek/ngin3d/Object3D;->mAnimation:Lcom/mediatek/ngin3d/Object3D$Object3DAnimation;

    invoke-virtual {p0}, Lcom/mediatek/ngin3d/Object3D;->getPresentation()Lcom/mediatek/ngin3d/presentation/IObject3d;

    move-result-object v8

    .line 198
    invoke-interface {v8}, Lcom/mediatek/ngin3d/presentation/IObject3d;->getAnimationLoopEnabled()Z

    move-result v8

    .line 197
    invoke-virtual {v7, v8}, Lcom/mediatek/ngin3d/Object3D$Object3DAnimation;->setLoop(Z)Lcom/mediatek/ngin3d/animation/BasicAnimation;

    .line 199
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/Object3D;->getPresentation()Lcom/mediatek/ngin3d/presentation/IObject3d;

    move-result-object v7

    invoke-interface {v7}, Lcom/mediatek/ngin3d/presentation/IObject3d;->disableNewAnimation()V

    goto/16 :goto_0

    .end local v1    # "lengthMs":I
    .end local v5    # "src":Lcom/mediatek/ngin3d/presentation/ObjectSource;
    :cond_8
    move v6, v7

    .line 205
    goto/16 :goto_0
.end method

.method protected createPresentation(Lcom/mediatek/ngin3d/presentation/PresentationEngine;)Lcom/mediatek/ngin3d/presentation/IObject3d;
    .locals 1
    .param p1, "engine"    # Lcom/mediatek/ngin3d/presentation/PresentationEngine;

    .prologue
    .line 101
    invoke-interface {p1}, Lcom/mediatek/ngin3d/presentation/PresentationEngine;->createObject3d()Lcom/mediatek/ngin3d/presentation/IObject3d;

    move-result-object v0

    return-object v0
.end method

.method protected bridge synthetic createPresentation(Lcom/mediatek/ngin3d/presentation/PresentationEngine;)Lcom/mediatek/ngin3d/presentation/Presentation;
    .locals 1

    .prologue
    .line 1
    invoke-virtual {p0, p1}, Lcom/mediatek/ngin3d/Object3D;->createPresentation(Lcom/mediatek/ngin3d/presentation/PresentationEngine;)Lcom/mediatek/ngin3d/presentation/IObject3d;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic dumpProperties()Ljava/lang/String;
    .locals 1

    .prologue
    .line 1
    invoke-super {p0}, Lcom/mediatek/ngin3d/Actor;->dumpProperties()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic dumpProperties(Z)Ljava/lang/String;
    .locals 1

    .prologue
    .line 1
    invoke-super {p0, p1}, Lcom/mediatek/ngin3d/Actor;->dumpProperties(Z)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getAnimation()Lcom/mediatek/ngin3d/animation/BasicAnimation;
    .locals 4
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .prologue
    .line 393
    iget-object v2, p0, Lcom/mediatek/ngin3d/Object3D;->mAnimation:Lcom/mediatek/ngin3d/Object3D$Object3DAnimation;

    if-nez v2, :cond_1

    .line 394
    const/4 v0, 0x0

    .line 395
    .local v0, "lengthMs":I
    const/4 v1, 0x0

    .line 397
    .local v1, "loopEnabled":Z
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/Object3D;->isRealized()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 398
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/Object3D;->getPresentation()Lcom/mediatek/ngin3d/presentation/IObject3d;

    move-result-object v2

    invoke-interface {v2}, Lcom/mediatek/ngin3d/presentation/IObject3d;->getAnimationLength()F

    move-result v2

    const/high16 v3, 0x447a0000    # 1000.0f

    mul-float/2addr v2, v3

    float-to-int v0, v2

    .line 399
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/Object3D;->getPresentation()Lcom/mediatek/ngin3d/presentation/IObject3d;

    move-result-object v2

    invoke-interface {v2}, Lcom/mediatek/ngin3d/presentation/IObject3d;->getAnimationLoopEnabled()Z

    move-result v1

    .line 400
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/Object3D;->getPresentation()Lcom/mediatek/ngin3d/presentation/IObject3d;

    move-result-object v2

    invoke-interface {v2}, Lcom/mediatek/ngin3d/presentation/IObject3d;->disableNewAnimation()V

    .line 403
    :cond_0
    new-instance v2, Lcom/mediatek/ngin3d/Object3D$Object3DAnimation;

    invoke-direct {v2, p0, p0, v0}, Lcom/mediatek/ngin3d/Object3D$Object3DAnimation;-><init>(Lcom/mediatek/ngin3d/Object3D;Lcom/mediatek/ngin3d/Object3D;I)V

    iput-object v2, p0, Lcom/mediatek/ngin3d/Object3D;->mAnimation:Lcom/mediatek/ngin3d/Object3D$Object3DAnimation;

    .line 404
    iget-object v2, p0, Lcom/mediatek/ngin3d/Object3D;->mAnimation:Lcom/mediatek/ngin3d/Object3D$Object3DAnimation;

    invoke-virtual {v2, v1}, Lcom/mediatek/ngin3d/Object3D$Object3DAnimation;->setLoop(Z)Lcom/mediatek/ngin3d/animation/BasicAnimation;

    .line 407
    .end local v0    # "lengthMs":I
    .end local v1    # "loopEnabled":Z
    :cond_1
    iget-object v2, p0, Lcom/mediatek/ngin3d/Object3D;->mAnimation:Lcom/mediatek/ngin3d/Object3D$Object3DAnimation;

    return-object v2
.end method

.method public getAnimation(Ljava/lang/String;)Lcom/mediatek/ngin3d/animation/BasicAnimation;
    .locals 1
    .param p1, "name"    # Ljava/lang/String;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .prologue
    .line 420
    const-string v0, "default"

    invoke-virtual {p1, v0}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_0

    .line 421
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/Object3D;->getAnimation()Lcom/mediatek/ngin3d/animation/BasicAnimation;

    move-result-object v0

    .line 423
    :goto_0
    return-object v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public getAnimationProgress()F
    .locals 1

    .prologue
    .line 338
    sget-object v0, Lcom/mediatek/ngin3d/Object3D;->PROP_ANIMATION_PROGRESS:Lcom/mediatek/ngin3d/Property;

    invoke-virtual {p0, v0}, Lcom/mediatek/ngin3d/Object3D;->getValue(Lcom/mediatek/ngin3d/Property;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    return v0
.end method

.method public bridge synthetic getKeyPathValue(Ljava/lang/String;)Ljava/lang/Object;
    .locals 1

    .prologue
    .line 1
    invoke-super {p0, p1}, Lcom/mediatek/ngin3d/Actor;->getKeyPathValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public getPresentation()Lcom/mediatek/ngin3d/presentation/IObject3d;
    .locals 1

    .prologue
    .line 113
    iget-object v0, p0, Lcom/mediatek/ngin3d/Object3D;->mPresentation:Lcom/mediatek/ngin3d/presentation/Presentation;

    check-cast v0, Lcom/mediatek/ngin3d/presentation/IObject3d;

    return-object v0
.end method

.method public bridge synthetic getPresentation()Lcom/mediatek/ngin3d/presentation/Presentation;
    .locals 1

    .prologue
    .line 1
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/Object3D;->getPresentation()Lcom/mediatek/ngin3d/presentation/IObject3d;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic getProperty(Ljava/lang/String;)Lcom/mediatek/ngin3d/Property;
    .locals 1

    .prologue
    .line 1
    invoke-super {p0, p1}, Lcom/mediatek/ngin3d/Actor;->getProperty(Ljava/lang/String;)Lcom/mediatek/ngin3d/Property;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic getValue(Lcom/mediatek/ngin3d/Property;)Ljava/lang/Object;
    .locals 1

    .prologue
    .line 1
    invoke-super {p0, p1}, Lcom/mediatek/ngin3d/Actor;->getValue(Lcom/mediatek/ngin3d/Property;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public isAnimationPlaying()Z
    .locals 1

    .prologue
    .line 317
    sget-object v0, Lcom/mediatek/ngin3d/Object3D;->PROP_ANIMATION_PLAYING:Lcom/mediatek/ngin3d/Property;

    invoke-virtual {p0, v0}, Lcom/mediatek/ngin3d/Object3D;->getValue(Lcom/mediatek/ngin3d/Property;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public pause()V
    .locals 2

    .prologue
    .line 288
    sget-object v0, Lcom/mediatek/ngin3d/Object3D;->PROP_ANIMATION_PLAYING:Lcom/mediatek/ngin3d/Property;

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/mediatek/ngin3d/Object3D;->setValue(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;)Z

    .line 289
    return-void
.end method

.method public play()V
    .locals 2

    .prologue
    .line 277
    sget-object v0, Lcom/mediatek/ngin3d/Object3D;->PROP_ANIMATION_PLAYING:Lcom/mediatek/ngin3d/Property;

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/mediatek/ngin3d/Object3D;->setValue(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;)Z

    .line 278
    return-void
.end method

.method public realize(Lcom/mediatek/ngin3d/presentation/PresentationEngine;)V
    .locals 1
    .param p1, "presentationEngine"    # Lcom/mediatek/ngin3d/presentation/PresentationEngine;

    .prologue
    .line 121
    invoke-super {p0, p1}, Lcom/mediatek/ngin3d/Actor;->realize(Lcom/mediatek/ngin3d/presentation/PresentationEngine;)V

    .line 127
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/Object3D;->getPresentation()Lcom/mediatek/ngin3d/presentation/IObject3d;

    move-result-object v0

    invoke-interface {v0}, Lcom/mediatek/ngin3d/presentation/IObject3d;->enableApplyProgress()V

    .line 128
    return-void
.end method

.method protected refreshState()V
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 213
    invoke-super {p0}, Lcom/mediatek/ngin3d/Actor;->refreshState()V

    .line 216
    sget-object v0, Lcom/mediatek/ngin3d/Object3D;->PROP_ANIMATION_PLAYING:Lcom/mediatek/ngin3d/Property;

    .line 217
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/Object3D;->getPresentation()Lcom/mediatek/ngin3d/presentation/IObject3d;

    move-result-object v1

    invoke-interface {v1}, Lcom/mediatek/ngin3d/presentation/IObject3d;->isAnimationPlaying()Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    .line 216
    invoke-virtual {p0, v0, v1, v2}, Lcom/mediatek/ngin3d/Object3D;->setValueIfNotDirty(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;Z)V

    .line 218
    sget-object v0, Lcom/mediatek/ngin3d/Object3D;->PROP_ANIMATION_PROGRESS:Lcom/mediatek/ngin3d/Property;

    .line 219
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/Object3D;->getPresentation()Lcom/mediatek/ngin3d/presentation/IObject3d;

    move-result-object v1

    invoke-interface {v1}, Lcom/mediatek/ngin3d/presentation/IObject3d;->getAnimationProgress()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    .line 218
    invoke-virtual {p0, v0, v1, v2}, Lcom/mediatek/ngin3d/Object3D;->setValueIfNotDirty(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;Z)V

    .line 220
    return-void
.end method

.method public rewind()V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 352
    sget-object v0, Lcom/mediatek/ngin3d/Object3D;->PROP_ANIMATION_SPEED:Lcom/mediatek/ngin3d/Property;

    invoke-virtual {p0, v0}, Lcom/mediatek/ngin3d/Object3D;->getValue(Lcom/mediatek/ngin3d/Property;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_0

    .line 353
    invoke-virtual {p0, v1}, Lcom/mediatek/ngin3d/Object3D;->setAnimationProgress(F)V

    .line 357
    :goto_0
    return-void

    .line 355
    :cond_0
    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p0, v0}, Lcom/mediatek/ngin3d/Object3D;->setAnimationProgress(F)V

    goto :goto_0
.end method

.method public setAnimationLoopEnabled(Z)V
    .locals 2
    .param p1, "flag"    # Z

    .prologue
    .line 364
    sget-object v0, Lcom/mediatek/ngin3d/Object3D;->PROP_ANIMATION_LOOP_ENABLED:Lcom/mediatek/ngin3d/Property;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/mediatek/ngin3d/Object3D;->setValue(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;)Z

    .line 365
    return-void
.end method

.method public setAnimationProgress(F)V
    .locals 2
    .param p1, "progress"    # F

    .prologue
    .line 329
    sget-object v0, Lcom/mediatek/ngin3d/Object3D;->PROP_ANIMATION_PROGRESS:Lcom/mediatek/ngin3d/Property;

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/mediatek/ngin3d/Object3D;->setValue(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;)Z

    .line 330
    return-void
.end method

.method public setAnimationSpeed(F)V
    .locals 2
    .param p1, "speed"    # F

    .prologue
    .line 377
    sget-object v0, Lcom/mediatek/ngin3d/Object3D;->PROP_ANIMATION_SPEED:Lcom/mediatek/ngin3d/Property;

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/mediatek/ngin3d/Object3D;->setValue(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;)Z

    .line 378
    return-void
.end method

.method public setKeyPathValue(Ljava/lang/String;Ljava/lang/Object;)Z
    .locals 1
    .param p1, "keyPath"    # Ljava/lang/String;
    .param p2, "value"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ")Z"
        }
    .end annotation

    .prologue
    .line 142
    sget-object v0, Lcom/mediatek/ngin3d/Object3D;->PROP_OBJ_SRC:Lcom/mediatek/ngin3d/Property;

    invoke-super {p0, p1, p2, v0}, Lcom/mediatek/ngin3d/Actor;->setKeyPathValue(Ljava/lang/String;Ljava/lang/Object;Lcom/mediatek/ngin3d/Property;)Z

    move-result v0

    return v0
.end method

.method public setObjectFromAsset(Ljava/lang/String;)V
    .locals 3
    .param p1, "assetName"    # Ljava/lang/String;

    .prologue
    .line 254
    if-nez p1, :cond_0

    .line 255
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "assetname cannot be null"

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 257
    :cond_0
    sget-object v0, Lcom/mediatek/ngin3d/Object3D;->PROP_OBJ_SRC:Lcom/mediatek/ngin3d/Property;

    new-instance v1, Lcom/mediatek/ngin3d/presentation/ObjectSource;

    const/4 v2, 0x3

    invoke-direct {v1, v2, p1}, Lcom/mediatek/ngin3d/presentation/ObjectSource;-><init>(ILjava/lang/Object;)V

    invoke-virtual {p0, v0, v1}, Lcom/mediatek/ngin3d/Object3D;->setValue(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;)Z

    .line 258
    return-void
.end method

.method public setObjectFromFile(Ljava/lang/String;)V
    .locals 3
    .param p1, "filename"    # Ljava/lang/String;

    .prologue
    .line 228
    if-nez p1, :cond_0

    .line 229
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "filename cannot be null"

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 231
    :cond_0
    sget-object v0, Lcom/mediatek/ngin3d/Object3D;->PROP_OBJ_SRC:Lcom/mediatek/ngin3d/Property;

    new-instance v1, Lcom/mediatek/ngin3d/presentation/ObjectSource;

    const/4 v2, 0x1

    invoke-direct {v1, v2, p1}, Lcom/mediatek/ngin3d/presentation/ObjectSource;-><init>(ILjava/lang/Object;)V

    invoke-virtual {p0, v0, v1}, Lcom/mediatek/ngin3d/Object3D;->setValue(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;)Z

    .line 232
    return-void
.end method

.method public setObjectFromResource(Landroid/content/res/Resources;I)V
    .locals 4
    .param p1, "resources"    # Landroid/content/res/Resources;
    .param p2, "resId"    # I

    .prologue
    .line 241
    if-nez p1, :cond_0

    .line 242
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "resources cannot be null"

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 244
    :cond_0
    sget-object v0, Lcom/mediatek/ngin3d/Object3D;->PROP_OBJ_SRC:Lcom/mediatek/ngin3d/Property;

    new-instance v1, Lcom/mediatek/ngin3d/presentation/ObjectSource;

    const/4 v2, 0x2

    .line 245
    new-instance v3, Lcom/mediatek/ngin3d/presentation/ImageDisplay$Resource;

    invoke-direct {v3, p1, p2}, Lcom/mediatek/ngin3d/presentation/ImageDisplay$Resource;-><init>(Landroid/content/res/Resources;I)V

    invoke-direct {v1, v2, v3}, Lcom/mediatek/ngin3d/presentation/ObjectSource;-><init>(ILjava/lang/Object;)V

    .line 244
    invoke-virtual {p0, v0, v1}, Lcom/mediatek/ngin3d/Object3D;->setValue(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;)Z

    .line 246
    return-void
.end method

.method public setRotation(Ljava/lang/String;Lcom/mediatek/ngin3d/Rotation;)V
    .locals 2
    .param p1, "sceneNodeName"    # Ljava/lang/String;
    .param p2, "rotation"    # Lcom/mediatek/ngin3d/Rotation;

    .prologue
    .line 261
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "node_rotation."

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0, p2}, Lcom/mediatek/ngin3d/Object3D;->setKeyPathValue(Ljava/lang/String;Ljava/lang/Object;)Z

    .line 262
    return-void
.end method

.method public stop()V
    .locals 0

    .prologue
    .line 297
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/Object3D;->pause()V

    .line 298
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/Object3D;->rewind()V

    .line 299
    return-void
.end method

.method public togglePlaying()V
    .locals 1

    .prologue
    .line 305
    sget-object v0, Lcom/mediatek/ngin3d/Object3D;->PROP_ANIMATION_PLAYING:Lcom/mediatek/ngin3d/Property;

    invoke-virtual {p0, v0}, Lcom/mediatek/ngin3d/Object3D;->getValue(Lcom/mediatek/ngin3d/Property;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 306
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/Object3D;->pause()V

    .line 310
    :goto_0
    return-void

    .line 308
    :cond_0
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/Object3D;->play()V

    goto :goto_0
.end method

.method public bridge synthetic touchProperty(Lcom/mediatek/ngin3d/Property;)V
    .locals 0

    .prologue
    .line 1
    invoke-super {p0, p1}, Lcom/mediatek/ngin3d/Actor;->touchProperty(Lcom/mediatek/ngin3d/Property;)V

    return-void
.end method

.method public bridge synthetic touchProperty(Ljava/lang/String;)V
    .locals 0

    .prologue
    .line 1
    invoke-super {p0, p1}, Lcom/mediatek/ngin3d/Actor;->touchProperty(Ljava/lang/String;)V

    return-void
.end method
