.class public Lcom/mediatek/ngin3d/j3m/ActorNodePresentation;
.super Ljava/lang/Object;
.source "ActorNodePresentation.java"

# interfaces
.implements Lcom/mediatek/ngin3d/presentation/IActorNodePresentation;


# static fields
.field static final synthetic $assertionsDisabled:Z

.field private static final TAG:Ljava/lang/String; = "ActorNodePresentation"


# instance fields
.field private mCollisionType:I

.field private mCollisionVisible:Z

.field private mDebugSolid:Lcom/mediatek/j3m/Solid;

.field private mEngine:Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;

.field private mNode:Lcom/mediatek/j3m/SceneNode;

.field private mOpacity:F

.field private mOwner:Ljava/lang/Object;

.field private mParentOpacity:F

.field private mShape:Lcom/mediatek/j3m/Shape;

.field private final mShapeNode:Lcom/mediatek/j3m/SceneNode;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 59
    const-class v0, Lcom/mediatek/ngin3d/j3m/ActorNodePresentation;

    invoke-virtual {v0}, Ljava/lang/Class;->desiredAssertionStatus()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    sput-boolean v0, Lcom/mediatek/ngin3d/j3m/ActorNodePresentation;->$assertionsDisabled:Z

    return-void

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public constructor <init>(Lcom/mediatek/ngin3d/j3m/ActorPresentation;Ljava/lang/String;)V
    .locals 4
    .param p1, "actorPresentation"    # Lcom/mediatek/ngin3d/j3m/ActorPresentation;
    .param p2, "nodeName"    # Ljava/lang/String;

    .prologue
    const/4 v1, 0x1

    const/high16 v0, 0x3f800000    # 1.0f

    const/4 v2, 0x0

    .line 73
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 65
    iput v0, p0, Lcom/mediatek/ngin3d/j3m/ActorNodePresentation;->mOpacity:F

    .line 66
    iput v0, p0, Lcom/mediatek/ngin3d/j3m/ActorNodePresentation;->mParentOpacity:F

    .line 70
    iput v2, p0, Lcom/mediatek/ngin3d/j3m/ActorNodePresentation;->mCollisionType:I

    .line 77
    invoke-virtual {p1}, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->getEngine()Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/ngin3d/j3m/ActorNodePresentation;->mEngine:Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;

    .line 78
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/ActorNodePresentation;->mEngine:Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;

    invoke-virtual {v0}, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->getJ3m()Lcom/mediatek/j3m/J3m;

    move-result-object v0

    invoke-interface {v0}, Lcom/mediatek/j3m/J3m;->createSceneNode()Lcom/mediatek/j3m/SceneNode;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/ngin3d/j3m/ActorNodePresentation;->mShapeNode:Lcom/mediatek/j3m/SceneNode;

    .line 79
    invoke-virtual {p1}, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->getSceneNode()Lcom/mediatek/j3m/SceneNode;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/ngin3d/j3m/ActorNodePresentation;->mNode:Lcom/mediatek/j3m/SceneNode;

    .line 81
    if-eqz p2, :cond_2

    move v0, v1

    :goto_0
    iget-object v3, p0, Lcom/mediatek/ngin3d/j3m/ActorNodePresentation;->mNode:Lcom/mediatek/j3m/SceneNode;

    if-eqz v3, :cond_3

    :goto_1
    and-int/2addr v0, v1

    if-eqz v0, :cond_0

    .line 82
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/ActorNodePresentation;->mNode:Lcom/mediatek/j3m/SceneNode;

    invoke-interface {v0, p2}, Lcom/mediatek/j3m/SceneNode;->find(Ljava/lang/String;)Lcom/mediatek/j3m/SceneNode;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/ngin3d/j3m/ActorNodePresentation;->mNode:Lcom/mediatek/j3m/SceneNode;

    .line 85
    :cond_0
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/ActorNodePresentation;->mNode:Lcom/mediatek/j3m/SceneNode;

    if-eqz v0, :cond_1

    .line 86
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/ActorNodePresentation;->mShapeNode:Lcom/mediatek/j3m/SceneNode;

    iget-object v1, p0, Lcom/mediatek/ngin3d/j3m/ActorNodePresentation;->mNode:Lcom/mediatek/j3m/SceneNode;

    invoke-interface {v0, v1}, Lcom/mediatek/j3m/SceneNode;->setParent(Lcom/mediatek/j3m/SceneNode;)V

    .line 88
    :cond_1
    return-void

    :cond_2
    move v0, v2

    .line 81
    goto :goto_0

    :cond_3
    move v1, v2

    goto :goto_1
.end method

.method private updateDebugSolid()V
    .locals 3

    .prologue
    const/4 v2, 0x0

    const/16 v1, 0xa

    .line 260
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/ActorNodePresentation;->mDebugSolid:Lcom/mediatek/j3m/Solid;

    if-eqz v0, :cond_0

    .line 261
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/ActorNodePresentation;->mDebugSolid:Lcom/mediatek/j3m/Solid;

    invoke-interface {v0, v2}, Lcom/mediatek/j3m/Solid;->setParent(Lcom/mediatek/j3m/SceneNode;)V

    .line 262
    iput-object v2, p0, Lcom/mediatek/ngin3d/j3m/ActorNodePresentation;->mDebugSolid:Lcom/mediatek/j3m/Solid;

    .line 265
    :cond_0
    iget-boolean v0, p0, Lcom/mediatek/ngin3d/j3m/ActorNodePresentation;->mCollisionVisible:Z

    if-eqz v0, :cond_1

    .line 267
    iget v0, p0, Lcom/mediatek/ngin3d/j3m/ActorNodePresentation;->mCollisionType:I

    packed-switch v0, :pswitch_data_0

    .line 285
    sget-boolean v0, Lcom/mediatek/ngin3d/j3m/ActorNodePresentation;->$assertionsDisabled:Z

    if-nez v0, :cond_1

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    .line 276
    :pswitch_0
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/ActorNodePresentation;->mEngine:Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;

    invoke-virtual {v0}, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->getAssetPool()Lcom/mediatek/j3m/AssetPool;

    move-result-object v0

    invoke-interface {v0}, Lcom/mediatek/j3m/AssetPool;->createSquare()Lcom/mediatek/j3m/Solid;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/ngin3d/j3m/ActorNodePresentation;->mDebugSolid:Lcom/mediatek/j3m/Solid;

    .line 291
    :cond_1
    :goto_0
    :pswitch_1
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/ActorNodePresentation;->mDebugSolid:Lcom/mediatek/j3m/Solid;

    if-eqz v0, :cond_2

    .line 292
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/ActorNodePresentation;->mDebugSolid:Lcom/mediatek/j3m/Solid;

    iget-object v1, p0, Lcom/mediatek/ngin3d/j3m/ActorNodePresentation;->mEngine:Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;

    invoke-virtual {v1}, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->getRenderFlags()Lcom/mediatek/ngin3d/j3m/RenderFlags;

    move-result-object v1

    iget-object v1, v1, Lcom/mediatek/ngin3d/j3m/RenderFlags;->DEBUG:Lcom/mediatek/j3m/FlagMask;

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Lcom/mediatek/j3m/Solid;->setFlags(Lcom/mediatek/j3m/FlagMask;Z)V

    .line 293
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/ActorNodePresentation;->mDebugSolid:Lcom/mediatek/j3m/Solid;

    iget-object v1, p0, Lcom/mediatek/ngin3d/j3m/ActorNodePresentation;->mShapeNode:Lcom/mediatek/j3m/SceneNode;

    invoke-interface {v0, v1}, Lcom/mediatek/j3m/Solid;->setParent(Lcom/mediatek/j3m/SceneNode;)V

    .line 295
    :cond_2
    return-void

    .line 280
    :pswitch_2
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/ActorNodePresentation;->mEngine:Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;

    invoke-virtual {v0}, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->getAssetPool()Lcom/mediatek/j3m/AssetPool;

    move-result-object v0

    invoke-interface {v0, v1, v1}, Lcom/mediatek/j3m/AssetPool;->createSphere(II)Lcom/mediatek/j3m/Solid;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/ngin3d/j3m/ActorNodePresentation;->mDebugSolid:Lcom/mediatek/j3m/Solid;

    goto :goto_0

    .line 267
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
        :pswitch_0
        :pswitch_2
    .end packed-switch
.end method

.method private updateOpacity()V
    .locals 4

    .prologue
    .line 194
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/ActorNodePresentation;->mEngine:Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;

    iget-object v1, p0, Lcom/mediatek/ngin3d/j3m/ActorNodePresentation;->mNode:Lcom/mediatek/j3m/SceneNode;

    iget v2, p0, Lcom/mediatek/ngin3d/j3m/ActorNodePresentation;->mOpacity:F

    iget v3, p0, Lcom/mediatek/ngin3d/j3m/ActorNodePresentation;->mParentOpacity:F

    mul-float/2addr v2, v3

    invoke-static {v0, v1, v2}, Lcom/mediatek/ngin3d/j3m/Utility;->setOpacityRecursive(Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;Lcom/mediatek/j3m/SceneNode;F)V

    .line 195
    return-void
.end method


# virtual methods
.method public getOwner()Ljava/lang/Object;
    .locals 1

    .prologue
    .line 111
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/ActorNodePresentation;->mOwner:Ljava/lang/Object;

    return-object v0
.end method

.method getShape()Lcom/mediatek/j3m/Shape;
    .locals 2

    .prologue
    .line 313
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/ActorNodePresentation;->mShape:Lcom/mediatek/j3m/Shape;

    if-eqz v0, :cond_0

    .line 314
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/ActorNodePresentation;->mShape:Lcom/mediatek/j3m/Shape;

    iget-object v1, p0, Lcom/mediatek/ngin3d/j3m/ActorNodePresentation;->mShapeNode:Lcom/mediatek/j3m/SceneNode;

    invoke-interface {v0, v1}, Lcom/mediatek/j3m/Shape;->setTransform(Lcom/mediatek/j3m/SceneNode;)V

    .line 317
    :cond_0
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/ActorNodePresentation;->mShape:Lcom/mediatek/j3m/Shape;

    return-object v0
.end method

.method public initialize(Ljava/lang/Object;)V
    .locals 0
    .param p1, "owner"    # Ljava/lang/Object;

    .prologue
    .line 94
    iput-object p1, p0, Lcom/mediatek/ngin3d/j3m/ActorNodePresentation;->mOwner:Ljava/lang/Object;

    .line 95
    return-void
.end method

.method notifyOfParentOpacity(F)V
    .locals 0
    .param p1, "opacity"    # F

    .prologue
    .line 186
    iput p1, p0, Lcom/mediatek/ngin3d/j3m/ActorNodePresentation;->mParentOpacity:F

    .line 187
    invoke-direct {p0}, Lcom/mediatek/ngin3d/j3m/ActorNodePresentation;->updateOpacity()V

    .line 188
    return-void
.end method

.method public requestRender()V
    .locals 1

    .prologue
    .line 324
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/ActorNodePresentation;->mEngine:Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;

    invoke-virtual {v0}, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->requestRender()V

    .line 325
    return-void
.end method

.method public setCollisionPosition(Lcom/mediatek/ngin3d/Point;)V
    .locals 4
    .param p1, "position"    # Lcom/mediatek/ngin3d/Point;

    .prologue
    .line 235
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/ActorNodePresentation;->mShapeNode:Lcom/mediatek/j3m/SceneNode;

    iget v1, p1, Lcom/mediatek/ngin3d/Point;->x:F

    iget v2, p1, Lcom/mediatek/ngin3d/Point;->y:F

    iget v3, p1, Lcom/mediatek/ngin3d/Point;->z:F

    invoke-interface {v0, v1, v2, v3}, Lcom/mediatek/j3m/SceneNode;->setPosition(FFF)V

    .line 236
    return-void
.end method

.method public setCollisionRotation(Lcom/mediatek/ngin3d/Rotation;)V
    .locals 6
    .param p1, "rotation"    # Lcom/mediatek/ngin3d/Rotation;

    .prologue
    .line 243
    invoke-virtual {p1}, Lcom/mediatek/ngin3d/Rotation;->getQuaternion()Lcom/mediatek/ngin3d/Quaternion;

    move-result-object v0

    .line 244
    .local v0, "q":Lcom/mediatek/ngin3d/Quaternion;
    iget-object v1, p0, Lcom/mediatek/ngin3d/j3m/ActorNodePresentation;->mShapeNode:Lcom/mediatek/j3m/SceneNode;

    invoke-virtual {v0}, Lcom/mediatek/ngin3d/Quaternion;->getQ0()F

    move-result v2

    invoke-virtual {v0}, Lcom/mediatek/ngin3d/Quaternion;->getQ1()F

    move-result v3

    invoke-virtual {v0}, Lcom/mediatek/ngin3d/Quaternion;->getQ2()F

    move-result v4

    invoke-virtual {v0}, Lcom/mediatek/ngin3d/Quaternion;->getQ3()F

    move-result v5

    invoke-interface {v1, v2, v3, v4, v5}, Lcom/mediatek/j3m/SceneNode;->setRotation(FFFF)V

    .line 245
    return-void
.end method

.method public setCollisionScale(Lcom/mediatek/ngin3d/Scale;)V
    .locals 4
    .param p1, "scale"    # Lcom/mediatek/ngin3d/Scale;

    .prologue
    .line 252
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/ActorNodePresentation;->mShapeNode:Lcom/mediatek/j3m/SceneNode;

    iget v1, p1, Lcom/mediatek/ngin3d/Scale;->x:F

    iget v2, p1, Lcom/mediatek/ngin3d/Scale;->y:F

    iget v3, p1, Lcom/mediatek/ngin3d/Scale;->z:F

    invoke-interface {v0, v1, v2, v3}, Lcom/mediatek/j3m/SceneNode;->setScale(FFF)V

    .line 253
    return-void
.end method

.method public setCollisionShape(I)V
    .locals 3
    .param p1, "type"    # I

    .prologue
    .line 202
    iget v0, p0, Lcom/mediatek/ngin3d/j3m/ActorNodePresentation;->mCollisionType:I

    if-eq p1, v0, :cond_0

    .line 203
    packed-switch p1, :pswitch_data_0

    .line 221
    const-string v0, "ActorNodePresentation"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Invalid collision shape type: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 228
    :cond_0
    :goto_0
    return-void

    .line 205
    :pswitch_0
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/ngin3d/j3m/ActorNodePresentation;->mShape:Lcom/mediatek/j3m/Shape;

    .line 225
    :goto_1
    iput p1, p0, Lcom/mediatek/ngin3d/j3m/ActorNodePresentation;->mCollisionType:I

    .line 226
    invoke-direct {p0}, Lcom/mediatek/ngin3d/j3m/ActorNodePresentation;->updateDebugSolid()V

    goto :goto_0

    .line 209
    :pswitch_1
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/ActorNodePresentation;->mEngine:Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;

    invoke-virtual {v0}, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->getJ3m()Lcom/mediatek/j3m/J3m;

    move-result-object v0

    invoke-interface {v0}, Lcom/mediatek/j3m/J3m;->createPlane()Lcom/mediatek/j3m/Plane;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/ngin3d/j3m/ActorNodePresentation;->mShape:Lcom/mediatek/j3m/Shape;

    goto :goto_1

    .line 213
    :pswitch_2
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/ActorNodePresentation;->mEngine:Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;

    invoke-virtual {v0}, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->getJ3m()Lcom/mediatek/j3m/J3m;

    move-result-object v0

    invoke-interface {v0}, Lcom/mediatek/j3m/J3m;->createSquare()Lcom/mediatek/j3m/Square;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/ngin3d/j3m/ActorNodePresentation;->mShape:Lcom/mediatek/j3m/Shape;

    goto :goto_1

    .line 217
    :pswitch_3
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/ActorNodePresentation;->mEngine:Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;

    invoke-virtual {v0}, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->getJ3m()Lcom/mediatek/j3m/J3m;

    move-result-object v0

    invoke-interface {v0}, Lcom/mediatek/j3m/J3m;->createSphere()Lcom/mediatek/j3m/Sphere;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/ngin3d/j3m/ActorNodePresentation;->mShape:Lcom/mediatek/j3m/Shape;

    goto :goto_1

    .line 203
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_3
    .end packed-switch
.end method

.method public setCollisionVisible(Z)V
    .locals 1
    .param p1, "visible"    # Z

    .prologue
    .line 302
    iget-boolean v0, p0, Lcom/mediatek/ngin3d/j3m/ActorNodePresentation;->mCollisionVisible:Z

    if-eq p1, v0, :cond_0

    .line 303
    iput-boolean p1, p0, Lcom/mediatek/ngin3d/j3m/ActorNodePresentation;->mCollisionVisible:Z

    .line 304
    invoke-direct {p0}, Lcom/mediatek/ngin3d/j3m/ActorNodePresentation;->updateDebugSolid()V

    .line 306
    :cond_0
    return-void
.end method

.method public setColor(Lcom/mediatek/ngin3d/Color;)V
    .locals 7
    .param p1, "color"    # Lcom/mediatek/ngin3d/Color;

    .prologue
    const/high16 v6, 0x437f0000    # 255.0f

    .line 163
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/ActorNodePresentation;->mEngine:Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;

    iget-object v1, p0, Lcom/mediatek/ngin3d/j3m/ActorNodePresentation;->mNode:Lcom/mediatek/j3m/SceneNode;

    .line 164
    iget v2, p1, Lcom/mediatek/ngin3d/Color;->red:I

    int-to-float v2, v2

    div-float/2addr v2, v6

    .line 165
    iget v3, p1, Lcom/mediatek/ngin3d/Color;->green:I

    int-to-float v3, v3

    div-float/2addr v3, v6

    .line 166
    iget v4, p1, Lcom/mediatek/ngin3d/Color;->blue:I

    int-to-float v4, v4

    div-float/2addr v4, v6

    .line 167
    iget v5, p1, Lcom/mediatek/ngin3d/Color;->alpha:I

    int-to-float v5, v5

    div-float/2addr v5, v6

    .line 162
    invoke-static/range {v0 .. v5}, Lcom/mediatek/ngin3d/j3m/Utility;->setColorRecursive(Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;Lcom/mediatek/j3m/SceneNode;FFFF)V

    .line 168
    return-void
.end method

.method public setOpacity(I)V
    .locals 2
    .param p1, "opacity"    # I

    .prologue
    .line 176
    int-to-float v0, p1

    const/high16 v1, 0x437f0000    # 255.0f

    div-float/2addr v0, v1

    iput v0, p0, Lcom/mediatek/ngin3d/j3m/ActorNodePresentation;->mOpacity:F

    .line 177
    invoke-direct {p0}, Lcom/mediatek/ngin3d/j3m/ActorNodePresentation;->updateOpacity()V

    .line 178
    return-void
.end method

.method public setPosition(Lcom/mediatek/ngin3d/Point;)V
    .locals 4
    .param p1, "position"    # Lcom/mediatek/ngin3d/Point;

    .prologue
    .line 119
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/ActorNodePresentation;->mNode:Lcom/mediatek/j3m/SceneNode;

    if-eqz v0, :cond_0

    .line 120
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/ActorNodePresentation;->mNode:Lcom/mediatek/j3m/SceneNode;

    iget v1, p1, Lcom/mediatek/ngin3d/Point;->x:F

    iget v2, p1, Lcom/mediatek/ngin3d/Point;->y:F

    iget v3, p1, Lcom/mediatek/ngin3d/Point;->z:F

    invoke-interface {v0, v1, v2, v3}, Lcom/mediatek/j3m/SceneNode;->setPosition(FFF)V

    .line 122
    :cond_0
    return-void
.end method

.method public setRotation(Lcom/mediatek/ngin3d/Rotation;)V
    .locals 6
    .param p1, "rotation"    # Lcom/mediatek/ngin3d/Rotation;

    .prologue
    .line 129
    iget-object v1, p0, Lcom/mediatek/ngin3d/j3m/ActorNodePresentation;->mNode:Lcom/mediatek/j3m/SceneNode;

    if-eqz v1, :cond_0

    .line 130
    invoke-virtual {p1}, Lcom/mediatek/ngin3d/Rotation;->getQuaternion()Lcom/mediatek/ngin3d/Quaternion;

    move-result-object v0

    .line 131
    .local v0, "q":Lcom/mediatek/ngin3d/Quaternion;
    iget-object v1, p0, Lcom/mediatek/ngin3d/j3m/ActorNodePresentation;->mNode:Lcom/mediatek/j3m/SceneNode;

    invoke-virtual {v0}, Lcom/mediatek/ngin3d/Quaternion;->getQ0()F

    move-result v2

    invoke-virtual {v0}, Lcom/mediatek/ngin3d/Quaternion;->getQ1()F

    move-result v3

    invoke-virtual {v0}, Lcom/mediatek/ngin3d/Quaternion;->getQ2()F

    move-result v4

    invoke-virtual {v0}, Lcom/mediatek/ngin3d/Quaternion;->getQ3()F

    move-result v5

    invoke-interface {v1, v2, v3, v4, v5}, Lcom/mediatek/j3m/SceneNode;->setRotation(FFFF)V

    .line 133
    .end local v0    # "q":Lcom/mediatek/ngin3d/Quaternion;
    :cond_0
    return-void
.end method

.method public setScale(Lcom/mediatek/ngin3d/Scale;)V
    .locals 4
    .param p1, "scale"    # Lcom/mediatek/ngin3d/Scale;

    .prologue
    .line 140
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/ActorNodePresentation;->mNode:Lcom/mediatek/j3m/SceneNode;

    if-eqz v0, :cond_0

    .line 141
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/ActorNodePresentation;->mNode:Lcom/mediatek/j3m/SceneNode;

    iget v1, p1, Lcom/mediatek/ngin3d/Scale;->x:F

    iget v2, p1, Lcom/mediatek/ngin3d/Scale;->y:F

    iget v3, p1, Lcom/mediatek/ngin3d/Scale;->z:F

    invoke-interface {v0, v1, v2, v3}, Lcom/mediatek/j3m/SceneNode;->setScale(FFF)V

    .line 143
    :cond_0
    return-void
.end method

.method public setVisible(Z)V
    .locals 2
    .param p1, "visible"    # Z

    .prologue
    .line 151
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/ActorNodePresentation;->mNode:Lcom/mediatek/j3m/SceneNode;

    if-eqz v0, :cond_0

    .line 152
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/ActorNodePresentation;->mNode:Lcom/mediatek/j3m/SceneNode;

    iget-object v1, p0, Lcom/mediatek/ngin3d/j3m/ActorNodePresentation;->mEngine:Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;

    invoke-virtual {v1}, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->getRenderFlags()Lcom/mediatek/ngin3d/j3m/RenderFlags;

    move-result-object v1

    iget-object v1, v1, Lcom/mediatek/ngin3d/j3m/RenderFlags;->VISIBLE:Lcom/mediatek/j3m/FlagMask;

    invoke-interface {v0, v1, p1}, Lcom/mediatek/j3m/SceneNode;->setFlags(Lcom/mediatek/j3m/FlagMask;Z)V

    .line 154
    :cond_0
    return-void
.end method

.method public uninitialize()V
    .locals 1

    .prologue
    const/4 v0, 0x0

    .line 101
    iput-object v0, p0, Lcom/mediatek/ngin3d/j3m/ActorNodePresentation;->mOwner:Ljava/lang/Object;

    .line 102
    iput-object v0, p0, Lcom/mediatek/ngin3d/j3m/ActorNodePresentation;->mEngine:Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;

    .line 103
    iput-object v0, p0, Lcom/mediatek/ngin3d/j3m/ActorNodePresentation;->mNode:Lcom/mediatek/j3m/SceneNode;

    .line 104
    return-void
.end method
