.class public Lcom/mediatek/ngin3d/j3m/ActorPresentation;
.super Ljava/lang/Object;
.source "ActorPresentation.java"

# interfaces
.implements Lcom/mediatek/ngin3d/presentation/Presentation;


# static fields
.field static final synthetic $assertionsDisabled:Z

.field private static final MAX_RENDER_LAYER:I = 0x3

.field private static final TAG:Ljava/lang/String; = "ActorPresentation"


# instance fields
.field private mAnchorSceneNode:Lcom/mediatek/j3m/SceneNode;

.field private final mChildren:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Lcom/mediatek/ngin3d/j3m/ActorPresentation;",
            ">;"
        }
    .end annotation
.end field

.field private final mColor:Lcom/mediatek/ngin3d/Color;

.field private mEngine:Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;

.field private mHasDynamicMaterial:Z

.field private mHasDynamicMaterialDirty:Z

.field private mName:Ljava/lang/String;

.field private final mNodes:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Lcom/mediatek/ngin3d/j3m/ActorNodePresentation;",
            ">;"
        }
    .end annotation
.end field

.field private mOpacity:F

.field private mOwner:Ljava/lang/Object;

.field private mParent:Lcom/mediatek/ngin3d/j3m/ActorPresentation;

.field private mParentOpacity:F

.field private mRenderLayer:I

.field private mRootSceneNode:Lcom/mediatek/j3m/SceneNode;

.field private mSceneNode:Lcom/mediatek/j3m/SceneNode;

.field private mShape:Lcom/mediatek/j3m/Shape;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 70
    const-class v0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;

    invoke-virtual {v0}, Ljava/lang/Class;->desiredAssertionStatus()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    sput-boolean v0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->$assertionsDisabled:Z

    return-void

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public constructor <init>(Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;)V
    .locals 3
    .param p1, "engine"    # Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;

    .prologue
    const/high16 v2, 0x3f800000    # 1.0f

    const/16 v1, 0xff

    .line 97
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 84
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mHasDynamicMaterialDirty:Z

    .line 88
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mChildren:Ljava/util/List;

    .line 90
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mNodes:Ljava/util/List;

    .line 93
    new-instance v0, Lcom/mediatek/ngin3d/Color;

    invoke-direct {v0, v1, v1, v1, v1}, Lcom/mediatek/ngin3d/Color;-><init>(IIII)V

    iput-object v0, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mColor:Lcom/mediatek/ngin3d/Color;

    .line 94
    iput v2, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mOpacity:F

    .line 95
    iput v2, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mParentOpacity:F

    .line 98
    iput-object p1, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mEngine:Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;

    .line 99
    return-void
.end method

.method private getSceneNode(Ljava/lang/String;)Lcom/mediatek/j3m/SceneNode;
    .locals 4
    .param p1, "name"    # Ljava/lang/String;

    .prologue
    .line 250
    iget-object v1, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mSceneNode:Lcom/mediatek/j3m/SceneNode;

    invoke-interface {v1, p1}, Lcom/mediatek/j3m/SceneNode;->find(Ljava/lang/String;)Lcom/mediatek/j3m/SceneNode;

    move-result-object v0

    .line 252
    .local v0, "node":Lcom/mediatek/j3m/SceneNode;
    if-nez v0, :cond_0

    .line 253
    const-string v1, "ActorPresentation"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Cannot find node with name \""

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\"."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 256
    :cond_0
    return-object v0
.end method

.method private getTexture2D(Ljava/lang/String;)Lcom/mediatek/j3m/Texture2D;
    .locals 4
    .param p1, "name"    # Ljava/lang/String;

    .prologue
    .line 379
    iget-object v1, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mEngine:Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;

    invoke-virtual {v1}, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->getAssetPool()Lcom/mediatek/j3m/AssetPool;

    move-result-object v1

    invoke-interface {v1, p1}, Lcom/mediatek/j3m/AssetPool;->getTexture2D(Ljava/lang/String;)Lcom/mediatek/j3m/Texture2D;

    move-result-object v0

    .line 381
    .local v0, "texture":Lcom/mediatek/j3m/Texture2D;
    if-nez v0, :cond_0

    .line 382
    const-string v1, "ActorPresentation"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Texture \""

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\" cannot be found."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 385
    :cond_0
    return-object v0
.end method

.method private raycast(Lcom/mediatek/j3m/Ray;Lcom/mediatek/ngin3d/presentation/PresentationHitTestResult;)V
    .locals 5
    .param p1, "ray"    # Lcom/mediatek/j3m/Ray;
    .param p2, "nearest"    # Lcom/mediatek/ngin3d/presentation/PresentationHitTestResult;

    .prologue
    .line 755
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->getVisible()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 757
    const/4 v3, 0x0

    invoke-direct {p0, p1, p2, v3}, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->raycast(Lcom/mediatek/j3m/Ray;Lcom/mediatek/ngin3d/presentation/PresentationHitTestResult;Lcom/mediatek/ngin3d/j3m/ActorNodePresentation;)V

    .line 760
    iget-object v3, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mNodes:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-nez v4, :cond_1

    .line 765
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_1
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->getChildrenCount()I

    move-result v3

    if-lt v1, v3, :cond_2

    .line 770
    .end local v1    # "i":I
    :cond_0
    return-void

    .line 760
    :cond_1
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mediatek/ngin3d/j3m/ActorNodePresentation;

    .line 761
    .local v2, "subActor":Lcom/mediatek/ngin3d/j3m/ActorNodePresentation;
    invoke-direct {p0, p1, p2, v2}, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->raycast(Lcom/mediatek/j3m/Ray;Lcom/mediatek/ngin3d/presentation/PresentationHitTestResult;Lcom/mediatek/ngin3d/j3m/ActorNodePresentation;)V

    goto :goto_0

    .line 766
    .end local v2    # "subActor":Lcom/mediatek/ngin3d/j3m/ActorNodePresentation;
    .restart local v1    # "i":I
    :cond_2
    invoke-virtual {p0, v1}, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->getChild(I)Lcom/mediatek/ngin3d/presentation/Presentation;

    move-result-object v0

    check-cast v0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;

    .line 767
    .local v0, "child":Lcom/mediatek/ngin3d/j3m/ActorPresentation;
    invoke-direct {v0, p1, p2}, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->raycast(Lcom/mediatek/j3m/Ray;Lcom/mediatek/ngin3d/presentation/PresentationHitTestResult;)V

    .line 765
    add-int/lit8 v1, v1, 0x1

    goto :goto_1
.end method

.method private raycast(Lcom/mediatek/j3m/Ray;Lcom/mediatek/ngin3d/presentation/PresentationHitTestResult;Lcom/mediatek/ngin3d/j3m/ActorNodePresentation;)V
    .locals 9
    .param p1, "ray"    # Lcom/mediatek/j3m/Ray;
    .param p2, "nearest"    # Lcom/mediatek/ngin3d/presentation/PresentationHitTestResult;
    .param p3, "subActor"    # Lcom/mediatek/ngin3d/j3m/ActorNodePresentation;

    .prologue
    .line 777
    if-nez p3, :cond_1

    invoke-virtual {p0}, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->getShape()Lcom/mediatek/j3m/Shape;

    move-result-object v6

    .line 780
    .local v6, "shape":Lcom/mediatek/j3m/Shape;
    :goto_0
    if-eqz v6, :cond_0

    .line 781
    invoke-interface {v6, p1}, Lcom/mediatek/j3m/Shape;->raycast(Lcom/mediatek/j3m/Ray;)Z

    move-result v8

    if-eqz v8, :cond_0

    .line 783
    invoke-virtual {p2}, Lcom/mediatek/ngin3d/presentation/PresentationHitTestResult;->getActorPresentation()Lcom/mediatek/ngin3d/presentation/Presentation;

    move-result-object v8

    if-nez v8, :cond_2

    .line 784
    invoke-virtual {p2, p0}, Lcom/mediatek/ngin3d/presentation/PresentationHitTestResult;->setActorPresentation(Lcom/mediatek/ngin3d/presentation/Presentation;)V

    .line 785
    invoke-virtual {p2, p3}, Lcom/mediatek/ngin3d/presentation/PresentationHitTestResult;->setActorNodePresentation(Lcom/mediatek/ngin3d/presentation/IActorNodePresentation;)V

    .line 818
    :cond_0
    :goto_1
    return-void

    .line 777
    .end local v6    # "shape":Lcom/mediatek/j3m/Shape;
    :cond_1
    invoke-virtual {p3}, Lcom/mediatek/ngin3d/j3m/ActorNodePresentation;->getShape()Lcom/mediatek/j3m/Shape;

    move-result-object v6

    goto :goto_0

    .line 787
    .restart local v6    # "shape":Lcom/mediatek/j3m/Shape;
    :cond_2
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->getRenderLayer()I

    move-result v2

    .line 788
    .local v2, "layer":I
    invoke-interface {v6}, Lcom/mediatek/j3m/Shape;->getRaycastDistance()F

    move-result v1

    .line 791
    .local v1, "distance":F
    invoke-virtual {p2}, Lcom/mediatek/ngin3d/presentation/PresentationHitTestResult;->getActorPresentation()Lcom/mediatek/ngin3d/presentation/Presentation;

    move-result-object v0

    check-cast v0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;

    .line 793
    .local v0, "actorPresentation":Lcom/mediatek/ngin3d/j3m/ActorPresentation;
    invoke-virtual {p2}, Lcom/mediatek/ngin3d/presentation/PresentationHitTestResult;->getActorNodePresentation()Lcom/mediatek/ngin3d/presentation/IActorNodePresentation;

    move-result-object v7

    check-cast v7, Lcom/mediatek/ngin3d/j3m/ActorNodePresentation;

    .line 795
    .local v7, "subActorPresentation":Lcom/mediatek/ngin3d/j3m/ActorNodePresentation;
    invoke-virtual {v0}, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->getRenderLayer()I

    move-result v4

    .line 798
    .local v4, "nearestLayer":I
    if-nez v7, :cond_3

    .line 799
    invoke-virtual {v0}, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->getShape()Lcom/mediatek/j3m/Shape;

    move-result-object v5

    .line 804
    .local v5, "nearestShape":Lcom/mediatek/j3m/Shape;
    :goto_2
    sget-boolean v8, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->$assertionsDisabled:Z

    if-nez v8, :cond_4

    if-nez v5, :cond_4

    new-instance v8, Ljava/lang/AssertionError;

    invoke-direct {v8}, Ljava/lang/AssertionError;-><init>()V

    throw v8

    .line 801
    .end local v5    # "nearestShape":Lcom/mediatek/j3m/Shape;
    :cond_3
    invoke-virtual {v7}, Lcom/mediatek/ngin3d/j3m/ActorNodePresentation;->getShape()Lcom/mediatek/j3m/Shape;

    move-result-object v5

    .restart local v5    # "nearestShape":Lcom/mediatek/j3m/Shape;
    goto :goto_2

    .line 805
    :cond_4
    invoke-interface {v5}, Lcom/mediatek/j3m/Shape;->getRaycastDistance()F

    move-result v3

    .line 809
    .local v3, "nearestDistance":F
    if-lt v2, v4, :cond_0

    .line 810
    if-gt v2, v4, :cond_5

    .line 811
    cmpg-float v8, v1, v3

    if-gez v8, :cond_0

    .line 812
    :cond_5
    invoke-virtual {p2, p0}, Lcom/mediatek/ngin3d/presentation/PresentationHitTestResult;->setActorPresentation(Lcom/mediatek/ngin3d/presentation/Presentation;)V

    .line 813
    invoke-virtual {p2, p3}, Lcom/mediatek/ngin3d/presentation/PresentationHitTestResult;->setActorNodePresentation(Lcom/mediatek/ngin3d/presentation/IActorNodePresentation;)V

    goto :goto_1
.end method

.method private setMaterialPropertyRecursive(Lcom/mediatek/j3m/SceneNode;Ljava/lang/String;Ljava/lang/Object;)V
    .locals 9
    .param p1, "sceneNode"    # Lcom/mediatek/j3m/SceneNode;
    .param p2, "name"    # Ljava/lang/String;
    .param p3, "value"    # Ljava/lang/Object;

    .prologue
    .line 1071
    if-eqz p1, :cond_0

    iget-object v5, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mEngine:Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;

    invoke-virtual {v5}, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->getRenderFlags()Lcom/mediatek/ngin3d/j3m/RenderFlags;

    move-result-object v5

    iget-object v5, v5, Lcom/mediatek/ngin3d/j3m/RenderFlags;->DEBUG:Lcom/mediatek/j3m/FlagMask;

    invoke-interface {p1, v5}, Lcom/mediatek/j3m/SceneNode;->getFlags(Lcom/mediatek/j3m/FlagMask;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 1110
    :cond_0
    return-void

    .line 1075
    :cond_1
    const-class v5, Lcom/mediatek/j3m/Solid;

    invoke-virtual {v5, p1}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    move-object v4, p1

    .line 1076
    check-cast v4, Lcom/mediatek/j3m/Solid;

    .line 1082
    .local v4, "solid":Lcom/mediatek/j3m/Solid;
    const-class v5, Ljava/lang/Float;

    invoke-virtual {v5, p3}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3

    .line 1083
    invoke-interface {v4}, Lcom/mediatek/j3m/Solid;->getAppearance()Lcom/mediatek/j3m/Appearance;

    move-result-object v6

    move-object v5, p3

    check-cast v5, Ljava/lang/Float;

    invoke-virtual {v5}, Ljava/lang/Float;->floatValue()F

    move-result v5

    invoke-interface {v6, p2, v5}, Lcom/mediatek/j3m/Appearance;->setFloat(Ljava/lang/String;F)V

    .line 1105
    .end local v4    # "solid":Lcom/mediatek/j3m/Solid;
    :cond_2
    :goto_0
    invoke-interface {p1}, Lcom/mediatek/j3m/SceneNode;->getChildCount()I

    move-result v2

    .line 1106
    .local v2, "numChildren":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_1
    if-ge v1, v2, :cond_0

    .line 1107
    invoke-interface {p1, v1}, Lcom/mediatek/j3m/SceneNode;->getChild(I)Lcom/mediatek/j3m/SceneNode;

    move-result-object v0

    .line 1108
    .local v0, "childSceneNode":Lcom/mediatek/j3m/SceneNode;
    invoke-direct {p0, v0, p2, p3}, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->setMaterialPropertyRecursive(Lcom/mediatek/j3m/SceneNode;Ljava/lang/String;Ljava/lang/Object;)V

    .line 1106
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 1085
    .end local v0    # "childSceneNode":Lcom/mediatek/j3m/SceneNode;
    .end local v1    # "i":I
    .end local v2    # "numChildren":I
    .restart local v4    # "solid":Lcom/mediatek/j3m/Solid;
    :cond_3
    const-class v5, Lcom/mediatek/ngin3d/Point;

    invoke-virtual {v5, p3}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_4

    move-object v3, p3

    .line 1086
    check-cast v3, Lcom/mediatek/ngin3d/Point;

    .line 1087
    .local v3, "point":Lcom/mediatek/ngin3d/Point;
    invoke-interface {v4}, Lcom/mediatek/j3m/Solid;->getAppearance()Lcom/mediatek/j3m/Appearance;

    move-result-object v5

    .line 1088
    iget v6, v3, Lcom/mediatek/ngin3d/Point;->x:F

    iget v7, v3, Lcom/mediatek/ngin3d/Point;->y:F

    iget v8, v3, Lcom/mediatek/ngin3d/Point;->z:F

    .line 1087
    invoke-interface {v5, p2, v6, v7, v8}, Lcom/mediatek/j3m/Appearance;->setVector3f(Ljava/lang/String;FFF)V

    goto :goto_0

    .line 1090
    .end local v3    # "point":Lcom/mediatek/ngin3d/Point;
    :cond_4
    const-class v5, Ljava/lang/Boolean;

    invoke-virtual {v5, p3}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_5

    .line 1091
    invoke-interface {v4}, Lcom/mediatek/j3m/Solid;->getAppearance()Lcom/mediatek/j3m/Appearance;

    move-result-object v6

    move-object v5, p3

    check-cast v5, Ljava/lang/Boolean;

    invoke-virtual {v5}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    invoke-interface {v6, p2, v5}, Lcom/mediatek/j3m/Appearance;->setBoolean(Ljava/lang/String;Z)V

    goto :goto_0

    .line 1093
    :cond_5
    const-class v5, Ljava/lang/Integer;

    invoke-virtual {v5, p3}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_6

    .line 1094
    invoke-interface {v4}, Lcom/mediatek/j3m/Solid;->getAppearance()Lcom/mediatek/j3m/Appearance;

    move-result-object v6

    move-object v5, p3

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    invoke-interface {v6, p2, v5}, Lcom/mediatek/j3m/Appearance;->setInt(Ljava/lang/String;I)V

    goto :goto_0

    .line 1096
    :cond_6
    const-class v5, Lcom/mediatek/j3m/Texture2D;

    invoke-virtual {v5, p3}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_7

    .line 1097
    invoke-interface {v4}, Lcom/mediatek/j3m/Solid;->getAppearance()Lcom/mediatek/j3m/Appearance;

    move-result-object v6

    move-object v5, p3

    check-cast v5, Lcom/mediatek/j3m/Texture2D;

    invoke-interface {v6, p2, v5}, Lcom/mediatek/j3m/Appearance;->setTexture2D(Ljava/lang/String;Lcom/mediatek/j3m/Texture2D;)V

    goto :goto_0

    .line 1100
    :cond_7
    const-string v5, "ActorPresentation"

    const-string v6, "Unrecognised property type."

    invoke-static {v5, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0
.end method

.method private setMaterialRecursive(Lcom/mediatek/j3m/SceneNode;Ljava/lang/String;)V
    .locals 6
    .param p1, "sceneNode"    # Lcom/mediatek/j3m/SceneNode;
    .param p2, "name"    # Ljava/lang/String;

    .prologue
    .line 1050
    if-eqz p1, :cond_0

    iget-object v4, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mEngine:Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;

    invoke-virtual {v4}, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->getRenderFlags()Lcom/mediatek/ngin3d/j3m/RenderFlags;

    move-result-object v4

    iget-object v4, v4, Lcom/mediatek/ngin3d/j3m/RenderFlags;->DEBUG:Lcom/mediatek/j3m/FlagMask;

    invoke-interface {p1, v4}, Lcom/mediatek/j3m/SceneNode;->getFlags(Lcom/mediatek/j3m/FlagMask;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 1065
    :cond_0
    return-void

    .line 1054
    :cond_1
    const-class v4, Lcom/mediatek/j3m/Solid;

    invoke-virtual {v4, p1}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    move-object v3, p1

    .line 1055
    check-cast v3, Lcom/mediatek/j3m/Solid;

    .line 1056
    .local v3, "solid":Lcom/mediatek/j3m/Solid;
    iget-object v4, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mEngine:Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;

    invoke-virtual {v4}, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->getAssetPool()Lcom/mediatek/j3m/AssetPool;

    move-result-object v4

    invoke-interface {v3}, Lcom/mediatek/j3m/Solid;->getAppearance()Lcom/mediatek/j3m/Appearance;

    move-result-object v5

    invoke-interface {v4, v5, p2}, Lcom/mediatek/j3m/AssetPool;->applyAppearance(Lcom/mediatek/j3m/Appearance;Ljava/lang/String;)V

    .line 1060
    .end local v3    # "solid":Lcom/mediatek/j3m/Solid;
    :cond_2
    invoke-interface {p1}, Lcom/mediatek/j3m/SceneNode;->getChildCount()I

    move-result v2

    .line 1061
    .local v2, "numChildren":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    if-ge v1, v2, :cond_0

    .line 1062
    invoke-interface {p1, v1}, Lcom/mediatek/j3m/SceneNode;->getChild(I)Lcom/mediatek/j3m/SceneNode;

    move-result-object v0

    .line 1063
    .local v0, "childSceneNode":Lcom/mediatek/j3m/SceneNode;
    invoke-direct {p0, v0, p2}, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->setMaterialRecursive(Lcom/mediatek/j3m/SceneNode;Ljava/lang/String;)V

    .line 1061
    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method

.method private updateHasDynamicMaterial(Lcom/mediatek/j3m/SceneNode;)V
    .locals 6
    .param p1, "node"    # Lcom/mediatek/j3m/SceneNode;

    .prologue
    .line 455
    const-class v4, Lcom/mediatek/j3m/Solid;

    invoke-virtual {v4, p1}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    move-object v3, p1

    .line 456
    check-cast v3, Lcom/mediatek/j3m/Solid;

    .line 459
    .local v3, "solid":Lcom/mediatek/j3m/Solid;
    invoke-interface {v3}, Lcom/mediatek/j3m/Solid;->getAppearance()Lcom/mediatek/j3m/Appearance;

    move-result-object v4

    const-string v5, "DYNAMIC"

    invoke-interface {v4, v5}, Lcom/mediatek/j3m/Appearance;->getBoolean(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 460
    const/4 v4, 0x1

    iput-boolean v4, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mHasDynamicMaterial:Z

    .line 464
    .end local v3    # "solid":Lcom/mediatek/j3m/Solid;
    :cond_0
    invoke-interface {p1}, Lcom/mediatek/j3m/SceneNode;->getChildCount()I

    move-result v0

    .line 468
    .local v0, "childCount":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    if-ge v2, v0, :cond_1

    iget-boolean v4, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mHasDynamicMaterial:Z

    if-eqz v4, :cond_2

    .line 472
    :cond_1
    return-void

    .line 469
    :cond_2
    invoke-interface {p1, v2}, Lcom/mediatek/j3m/SceneNode;->getChild(I)Lcom/mediatek/j3m/SceneNode;

    move-result-object v1

    .line 470
    .local v1, "childNode":Lcom/mediatek/j3m/SceneNode;
    invoke-direct {p0, v1}, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->updateHasDynamicMaterial(Lcom/mediatek/j3m/SceneNode;)V

    .line 468
    add-int/lit8 v2, v2, 0x1

    goto :goto_0
.end method

.method private updateOpacity()V
    .locals 4

    .prologue
    .line 643
    iget v2, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mParentOpacity:F

    iget v3, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mOpacity:F

    mul-float v1, v2, v3

    .line 648
    .local v1, "opacity":F
    iget-object v2, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mChildren:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 649
    iget-object v2, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mEngine:Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;

    iget-object v3, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mSceneNode:Lcom/mediatek/j3m/SceneNode;

    invoke-static {v2, v3, v1}, Lcom/mediatek/ngin3d/j3m/Utility;->setOpacityRecursive(Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;Lcom/mediatek/j3m/SceneNode;F)V

    .line 658
    :cond_0
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v2, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mNodes:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-lt v0, v2, :cond_2

    .line 661
    return-void

    .line 651
    .end local v0    # "i":I
    :cond_1
    const/4 v0, 0x0

    .restart local v0    # "i":I
    :goto_1
    iget-object v2, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mChildren:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v0, v2, :cond_0

    .line 652
    iget-object v2, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mChildren:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mediatek/ngin3d/j3m/ActorPresentation;

    invoke-virtual {v2, v1}, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->notifyOfParentOpacity(F)V

    .line 651
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 659
    :cond_2
    iget-object v2, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mNodes:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mediatek/ngin3d/j3m/ActorNodePresentation;

    invoke-virtual {v2, v1}, Lcom/mediatek/ngin3d/j3m/ActorNodePresentation;->notifyOfParentOpacity(F)V

    .line 658
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method


# virtual methods
.method public addChild(Lcom/mediatek/ngin3d/presentation/Presentation;)V
    .locals 3
    .param p1, "presentation"    # Lcom/mediatek/ngin3d/presentation/Presentation;

    .prologue
    .line 845
    sget-boolean v1, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->$assertionsDisabled:Z

    if-nez v1, :cond_0

    instance-of v1, p1, Lcom/mediatek/ngin3d/j3m/ActorPresentation;

    if-nez v1, :cond_0

    new-instance v1, Ljava/lang/AssertionError;

    invoke-direct {v1}, Ljava/lang/AssertionError;-><init>()V

    throw v1

    :cond_0
    move-object v0, p1

    .line 847
    check-cast v0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;

    .line 848
    .local v0, "actorPresentation":Lcom/mediatek/ngin3d/j3m/ActorPresentation;
    iget-object v1, v0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mRootSceneNode:Lcom/mediatek/j3m/SceneNode;

    iget-object v2, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mRootSceneNode:Lcom/mediatek/j3m/SceneNode;

    invoke-interface {v1, v2}, Lcom/mediatek/j3m/SceneNode;->setParent(Lcom/mediatek/j3m/SceneNode;)V

    .line 849
    iget-object v1, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mChildren:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 850
    iput-object p0, v0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mParent:Lcom/mediatek/ngin3d/j3m/ActorPresentation;

    .line 853
    iget v1, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mOpacity:F

    iget v2, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mParentOpacity:F

    mul-float/2addr v1, v2

    invoke-virtual {v0, v1}, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->notifyOfParentOpacity(F)V

    .line 854
    return-void
.end method

.method public createActorNodePresentation(Ljava/lang/String;)Lcom/mediatek/ngin3d/presentation/IActorNodePresentation;
    .locals 2
    .param p1, "nodeName"    # Ljava/lang/String;

    .prologue
    .line 909
    new-instance v0, Lcom/mediatek/ngin3d/j3m/ActorNodePresentation;

    invoke-direct {v0, p0, p1}, Lcom/mediatek/ngin3d/j3m/ActorNodePresentation;-><init>(Lcom/mediatek/ngin3d/j3m/ActorPresentation;Ljava/lang/String;)V

    .line 911
    .local v0, "presentation":Lcom/mediatek/ngin3d/j3m/ActorNodePresentation;
    iget-object v1, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mNodes:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 912
    return-object v0
.end method

.method public getAnchorPoint()Lcom/mediatek/ngin3d/Point;
    .locals 4

    .prologue
    .line 572
    new-instance v0, Lcom/mediatek/ngin3d/Point;

    .line 573
    iget-object v1, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mAnchorSceneNode:Lcom/mediatek/j3m/SceneNode;

    invoke-interface {v1}, Lcom/mediatek/j3m/SceneNode;->getPositionX()F

    move-result v1

    neg-float v1, v1

    .line 574
    iget-object v2, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mAnchorSceneNode:Lcom/mediatek/j3m/SceneNode;

    invoke-interface {v2}, Lcom/mediatek/j3m/SceneNode;->getPositionY()F

    move-result v2

    neg-float v2, v2

    .line 575
    iget-object v3, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mAnchorSceneNode:Lcom/mediatek/j3m/SceneNode;

    invoke-interface {v3}, Lcom/mediatek/j3m/SceneNode;->getPositionZ()F

    move-result v3

    neg-float v3, v3

    .line 572
    invoke-direct {v0, v1, v2, v3}, Lcom/mediatek/ngin3d/Point;-><init>(FFF)V

    return-object v0
.end method

.method protected getAnchorSceneNode()Lcom/mediatek/j3m/SceneNode;
    .locals 1

    .prologue
    .line 958
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mAnchorSceneNode:Lcom/mediatek/j3m/SceneNode;

    return-object v0
.end method

.method public getChild(I)Lcom/mediatek/ngin3d/presentation/Presentation;
    .locals 1
    .param p1, "index"    # I

    .prologue
    .line 891
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mChildren:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mediatek/ngin3d/presentation/Presentation;

    return-object v0
.end method

.method public getChildrenCount()I
    .locals 1

    .prologue
    .line 900
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mChildren:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public getColor()Lcom/mediatek/ngin3d/Color;
    .locals 1

    .prologue
    .line 607
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mColor:Lcom/mediatek/ngin3d/Color;

    return-object v0
.end method

.method protected getEngine()Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;
    .locals 1

    .prologue
    .line 921
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mEngine:Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .prologue
    .line 506
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mName:Ljava/lang/String;

    return-object v0
.end method

.method public getOpacity()I
    .locals 2

    .prologue
    .line 626
    iget v0, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mOpacity:F

    const/high16 v1, 0x437f0000    # 255.0f

    mul-float/2addr v0, v1

    float-to-int v0, v0

    return v0
.end method

.method public getOwner()Ljava/lang/Object;
    .locals 1

    .prologue
    .line 102
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mOwner:Ljava/lang/Object;

    return-object v0
.end method

.method public getPosition(Z)Lcom/mediatek/ngin3d/Point;
    .locals 4
    .param p1, "normalized"    # Z

    .prologue
    .line 195
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->isInitialized()Z

    move-result v1

    if-nez v1, :cond_1

    .line 196
    const/4 v0, 0x0

    .line 210
    :cond_0
    :goto_0
    return-object v0

    .line 199
    :cond_1
    new-instance v0, Lcom/mediatek/ngin3d/Point;

    .line 200
    iget-object v1, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mRootSceneNode:Lcom/mediatek/j3m/SceneNode;

    invoke-interface {v1}, Lcom/mediatek/j3m/SceneNode;->getPositionX()F

    move-result v1

    .line 201
    iget-object v2, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mRootSceneNode:Lcom/mediatek/j3m/SceneNode;

    invoke-interface {v2}, Lcom/mediatek/j3m/SceneNode;->getPositionY()F

    move-result v2

    .line 202
    iget-object v3, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mRootSceneNode:Lcom/mediatek/j3m/SceneNode;

    invoke-interface {v3}, Lcom/mediatek/j3m/SceneNode;->getPositionZ()F

    move-result v3

    .line 199
    invoke-direct {v0, v1, v2, v3}, Lcom/mediatek/ngin3d/Point;-><init>(FFF)V

    .line 204
    .local v0, "pos":Lcom/mediatek/ngin3d/Point;
    if-eqz p1, :cond_0

    .line 205
    iget v1, v0, Lcom/mediatek/ngin3d/Point;->x:F

    iget-object v2, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mEngine:Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;

    invoke-virtual {v2}, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->getWidth()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v1, v2

    iput v1, v0, Lcom/mediatek/ngin3d/Point;->x:F

    .line 206
    iget v1, v0, Lcom/mediatek/ngin3d/Point;->y:F

    iget-object v2, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mEngine:Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;

    invoke-virtual {v2}, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->getHeight()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v1, v2

    iput v1, v0, Lcom/mediatek/ngin3d/Point;->y:F

    .line 207
    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/mediatek/ngin3d/Point;->isNormalized:Z

    goto :goto_0
.end method

.method public getRenderLayer()I
    .locals 1

    .prologue
    .line 1010
    iget v0, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mRenderLayer:I

    return v0
.end method

.method public getRenderZOrder()I
    .locals 2

    .prologue
    .line 993
    iget v0, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mRenderLayer:I

    .line 995
    .local v0, "zOrder":I
    rsub-int/lit8 v0, v0, 0x4

    .line 997
    const/4 v1, 0x4

    if-ne v0, v1, :cond_0

    .line 998
    const/4 v0, -0x1

    .line 1001
    :cond_0
    return v0
.end method

.method protected getRootSceneNode()Lcom/mediatek/j3m/SceneNode;
    .locals 1

    .prologue
    .line 949
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mRootSceneNode:Lcom/mediatek/j3m/SceneNode;

    return-object v0
.end method

.method public getRotation()Lcom/mediatek/ngin3d/Rotation;
    .locals 6

    .prologue
    .line 526
    new-instance v0, Lcom/mediatek/ngin3d/Rotation;

    .line 527
    iget-object v1, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mRootSceneNode:Lcom/mediatek/j3m/SceneNode;

    invoke-interface {v1}, Lcom/mediatek/j3m/SceneNode;->getRotationA()F

    move-result v1

    .line 528
    iget-object v2, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mRootSceneNode:Lcom/mediatek/j3m/SceneNode;

    invoke-interface {v2}, Lcom/mediatek/j3m/SceneNode;->getRotationB()F

    move-result v2

    .line 529
    iget-object v3, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mRootSceneNode:Lcom/mediatek/j3m/SceneNode;

    invoke-interface {v3}, Lcom/mediatek/j3m/SceneNode;->getRotationC()F

    move-result v3

    .line 530
    iget-object v4, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mRootSceneNode:Lcom/mediatek/j3m/SceneNode;

    invoke-interface {v4}, Lcom/mediatek/j3m/SceneNode;->getRotationD()F

    move-result v4

    .line 531
    const/4 v5, 0x0

    .line 526
    invoke-direct/range {v0 .. v5}, Lcom/mediatek/ngin3d/Rotation;-><init>(FFFFZ)V

    return-object v0
.end method

.method public getScale()Lcom/mediatek/ngin3d/Scale;
    .locals 4

    .prologue
    .line 550
    new-instance v0, Lcom/mediatek/ngin3d/Scale;

    .line 551
    iget-object v1, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mRootSceneNode:Lcom/mediatek/j3m/SceneNode;

    invoke-interface {v1}, Lcom/mediatek/j3m/SceneNode;->getScaleX()F

    move-result v1

    .line 552
    iget-object v2, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mRootSceneNode:Lcom/mediatek/j3m/SceneNode;

    invoke-interface {v2}, Lcom/mediatek/j3m/SceneNode;->getScaleY()F

    move-result v2

    .line 553
    iget-object v3, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mRootSceneNode:Lcom/mediatek/j3m/SceneNode;

    invoke-interface {v3}, Lcom/mediatek/j3m/SceneNode;->getScaleZ()F

    move-result v3

    .line 550
    invoke-direct {v0, v1, v2, v3}, Lcom/mediatek/ngin3d/Scale;-><init>(FFF)V

    return-object v0
.end method

.method protected getSceneNode()Lcom/mediatek/j3m/SceneNode;
    .locals 1

    .prologue
    .line 930
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mSceneNode:Lcom/mediatek/j3m/SceneNode;

    return-object v0
.end method

.method protected getShape()Lcom/mediatek/j3m/Shape;
    .locals 2

    .prologue
    .line 832
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mShape:Lcom/mediatek/j3m/Shape;

    if-eqz v0, :cond_0

    .line 833
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mShape:Lcom/mediatek/j3m/Shape;

    iget-object v1, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mSceneNode:Lcom/mediatek/j3m/SceneNode;

    invoke-interface {v0, v1}, Lcom/mediatek/j3m/Shape;->setTransform(Lcom/mediatek/j3m/SceneNode;)V

    .line 836
    :cond_0
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mShape:Lcom/mediatek/j3m/Shape;

    return-object v0
.end method

.method public getTrulyVisible()Z
    .locals 2

    .prologue
    .line 239
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mRootSceneNode:Lcom/mediatek/j3m/SceneNode;

    iget-object v1, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mEngine:Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;

    invoke-virtual {v1}, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->getRenderFlags()Lcom/mediatek/ngin3d/j3m/RenderFlags;

    move-result-object v1

    iget-object v1, v1, Lcom/mediatek/ngin3d/j3m/RenderFlags;->VISIBLE:Lcom/mediatek/j3m/FlagMask;

    invoke-interface {v0, v1}, Lcom/mediatek/j3m/SceneNode;->getDerivedFlags(Lcom/mediatek/j3m/FlagMask;)Z

    move-result v0

    return v0
.end method

.method public getVisible()Z
    .locals 2

    .prologue
    .line 228
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mRootSceneNode:Lcom/mediatek/j3m/SceneNode;

    iget-object v1, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mEngine:Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;

    invoke-virtual {v1}, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->getRenderFlags()Lcom/mediatek/ngin3d/j3m/RenderFlags;

    move-result-object v1

    iget-object v1, v1, Lcom/mediatek/ngin3d/j3m/RenderFlags;->VISIBLE:Lcom/mediatek/j3m/FlagMask;

    invoke-interface {v0, v1}, Lcom/mediatek/j3m/SceneNode;->getFlags(Lcom/mediatek/j3m/FlagMask;)Z

    move-result v0

    return v0
.end method

.method public hitTest(Lcom/mediatek/ngin3d/Point;Lcom/mediatek/ngin3d/presentation/RenderLayer;)Lcom/mediatek/ngin3d/presentation/PresentationHitTestResult;
    .locals 16
    .param p1, "screenPoint"    # Lcom/mediatek/ngin3d/Point;
    .param p2, "layer"    # Lcom/mediatek/ngin3d/presentation/RenderLayer;

    .prologue
    .line 674
    invoke-virtual/range {p0 .. p0}, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->getTrulyVisible()Z

    move-result v3

    if-nez v3, :cond_1

    .line 675
    const/4 v9, 0x0

    .line 741
    .end local p2    # "layer":Lcom/mediatek/ngin3d/presentation/RenderLayer;
    :cond_0
    :goto_0
    return-object v9

    .line 679
    .restart local p2    # "layer":Lcom/mediatek/ngin3d/presentation/RenderLayer;
    :cond_1
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mEngine:Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;

    invoke-virtual {v3}, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->getHitTestRay()Lcom/mediatek/j3m/Ray;

    move-result-object v1

    .line 682
    .local v1, "ray":Lcom/mediatek/j3m/Ray;
    if-nez p2, :cond_2

    .line 683
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mEngine:Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;

    invoke-virtual {v3}, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->getCamera()Lcom/mediatek/j3m/Camera;

    move-result-object v2

    .line 691
    .end local p2    # "layer":Lcom/mediatek/ngin3d/presentation/RenderLayer;
    .local v2, "camera":Lcom/mediatek/j3m/Camera;
    :goto_1
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mEngine:Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;

    invoke-virtual {v3}, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->getWidth()I

    move-result v3

    int-to-float v3, v3

    .line 692
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mEngine:Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;

    invoke-virtual {v4}, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->getHeight()I

    move-result v4

    int-to-float v4, v4

    .line 693
    move-object/from16 v0, p1

    iget v5, v0, Lcom/mediatek/ngin3d/Point;->x:F

    .line 694
    move-object/from16 v0, p1

    iget v6, v0, Lcom/mediatek/ngin3d/Point;->y:F

    .line 689
    invoke-interface/range {v1 .. v6}, Lcom/mediatek/j3m/Ray;->setToCameraRay(Lcom/mediatek/j3m/Camera;FFFF)V

    .line 696
    new-instance v9, Lcom/mediatek/ngin3d/presentation/PresentationHitTestResult;

    invoke-direct {v9}, Lcom/mediatek/ngin3d/presentation/PresentationHitTestResult;-><init>()V

    .line 697
    .local v9, "nearest":Lcom/mediatek/ngin3d/presentation/PresentationHitTestResult;
    move-object/from16 v0, p0

    invoke-direct {v0, v1, v9}, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->raycast(Lcom/mediatek/j3m/Ray;Lcom/mediatek/ngin3d/presentation/PresentationHitTestResult;)V

    .line 701
    invoke-virtual {v9}, Lcom/mediatek/ngin3d/presentation/PresentationHitTestResult;->getActorPresentation()Lcom/mediatek/ngin3d/presentation/Presentation;

    move-result-object v7

    check-cast v7, Lcom/mediatek/ngin3d/j3m/ActorPresentation;

    .line 703
    .local v7, "actorPresentation":Lcom/mediatek/ngin3d/j3m/ActorPresentation;
    if-eqz v7, :cond_0

    .line 705
    invoke-virtual {v9}, Lcom/mediatek/ngin3d/presentation/PresentationHitTestResult;->getActorNodePresentation()Lcom/mediatek/ngin3d/presentation/IActorNodePresentation;

    move-result-object v15

    check-cast v15, Lcom/mediatek/ngin3d/j3m/ActorNodePresentation;

    .line 709
    .local v15, "subActorPresentation":Lcom/mediatek/ngin3d/j3m/ActorNodePresentation;
    if-nez v15, :cond_3

    .line 710
    invoke-virtual {v7}, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->getShape()Lcom/mediatek/j3m/Shape;

    move-result-object v14

    .line 716
    .local v14, "shape":Lcom/mediatek/j3m/Shape;
    :goto_2
    new-instance v13, Lcom/mediatek/ngin3d/Point;

    .line 717
    invoke-interface {v1}, Lcom/mediatek/j3m/Ray;->getPositionX()F

    move-result v3

    .line 718
    invoke-interface {v1}, Lcom/mediatek/j3m/Ray;->getPositionY()F

    move-result v4

    .line 719
    invoke-interface {v1}, Lcom/mediatek/j3m/Ray;->getPositionZ()F

    move-result v5

    .line 716
    invoke-direct {v13, v3, v4, v5}, Lcom/mediatek/ngin3d/Point;-><init>(FFF)V

    .line 721
    .local v13, "rayStart":Lcom/mediatek/ngin3d/Point;
    new-instance v10, Lcom/mediatek/ngin3d/Point;

    .line 722
    invoke-interface {v1}, Lcom/mediatek/j3m/Ray;->getDirectionX()F

    move-result v3

    .line 723
    invoke-interface {v1}, Lcom/mediatek/j3m/Ray;->getDirectionY()F

    move-result v4

    .line 724
    invoke-interface {v1}, Lcom/mediatek/j3m/Ray;->getDirectionZ()F

    move-result v5

    .line 721
    invoke-direct {v10, v3, v4, v5}, Lcom/mediatek/ngin3d/Point;-><init>(FFF)V

    .line 726
    .local v10, "rayDirection":Lcom/mediatek/ngin3d/Point;
    invoke-interface {v14}, Lcom/mediatek/j3m/Shape;->getRaycastDistance()F

    move-result v8

    .line 728
    .local v8, "distance":F
    new-instance v11, Lcom/mediatek/ngin3d/Point;

    .line 729
    iget v3, v13, Lcom/mediatek/ngin3d/Point;->x:F

    iget v4, v10, Lcom/mediatek/ngin3d/Point;->x:F

    mul-float/2addr v4, v8

    add-float/2addr v3, v4

    .line 730
    iget v4, v13, Lcom/mediatek/ngin3d/Point;->y:F

    iget v5, v10, Lcom/mediatek/ngin3d/Point;->y:F

    mul-float/2addr v5, v8

    add-float/2addr v4, v5

    .line 731
    iget v5, v13, Lcom/mediatek/ngin3d/Point;->z:F

    iget v6, v10, Lcom/mediatek/ngin3d/Point;->z:F

    mul-float/2addr v6, v8

    add-float/2addr v5, v6

    .line 728
    invoke-direct {v11, v3, v4, v5}, Lcom/mediatek/ngin3d/Point;-><init>(FFF)V

    .line 733
    .local v11, "rayHit":Lcom/mediatek/ngin3d/Point;
    new-instance v12, Lcom/mediatek/ngin3d/Point;

    .line 734
    invoke-interface {v14}, Lcom/mediatek/j3m/Shape;->getRaycastNormalX()F

    move-result v3

    .line 735
    invoke-interface {v14}, Lcom/mediatek/j3m/Shape;->getRaycastNormalY()F

    move-result v4

    .line 736
    invoke-interface {v14}, Lcom/mediatek/j3m/Shape;->getRaycastNormalZ()F

    move-result v5

    .line 733
    invoke-direct {v12, v3, v4, v5}, Lcom/mediatek/ngin3d/Point;-><init>(FFF)V

    .line 738
    .local v12, "rayHitNormal":Lcom/mediatek/ngin3d/Point;
    invoke-virtual {v9, v13, v10, v11, v12}, Lcom/mediatek/ngin3d/presentation/PresentationHitTestResult;->setRay(Lcom/mediatek/ngin3d/Point;Lcom/mediatek/ngin3d/Point;Lcom/mediatek/ngin3d/Point;Lcom/mediatek/ngin3d/Point;)V

    goto/16 :goto_0

    .line 685
    .end local v2    # "camera":Lcom/mediatek/j3m/Camera;
    .end local v7    # "actorPresentation":Lcom/mediatek/ngin3d/j3m/ActorPresentation;
    .end local v8    # "distance":F
    .end local v9    # "nearest":Lcom/mediatek/ngin3d/presentation/PresentationHitTestResult;
    .end local v10    # "rayDirection":Lcom/mediatek/ngin3d/Point;
    .end local v11    # "rayHit":Lcom/mediatek/ngin3d/Point;
    .end local v12    # "rayHitNormal":Lcom/mediatek/ngin3d/Point;
    .end local v13    # "rayStart":Lcom/mediatek/ngin3d/Point;
    .end local v14    # "shape":Lcom/mediatek/j3m/Shape;
    .end local v15    # "subActorPresentation":Lcom/mediatek/ngin3d/j3m/ActorNodePresentation;
    .restart local p2    # "layer":Lcom/mediatek/ngin3d/presentation/RenderLayer;
    :cond_2
    check-cast p2, Lcom/mediatek/ngin3d/j3m/LayerPresentation;

    .end local p2    # "layer":Lcom/mediatek/ngin3d/presentation/RenderLayer;
    invoke-virtual/range {p2 .. p2}, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->getCamera()Lcom/mediatek/j3m/Camera;

    move-result-object v2

    .restart local v2    # "camera":Lcom/mediatek/j3m/Camera;
    goto/16 :goto_1

    .line 712
    .restart local v7    # "actorPresentation":Lcom/mediatek/ngin3d/j3m/ActorPresentation;
    .restart local v9    # "nearest":Lcom/mediatek/ngin3d/presentation/PresentationHitTestResult;
    .restart local v15    # "subActorPresentation":Lcom/mediatek/ngin3d/j3m/ActorNodePresentation;
    :cond_3
    invoke-virtual {v15}, Lcom/mediatek/ngin3d/j3m/ActorNodePresentation;->getShape()Lcom/mediatek/j3m/Shape;

    move-result-object v14

    .restart local v14    # "shape":Lcom/mediatek/j3m/Shape;
    goto :goto_2
.end method

.method public initialize(Ljava/lang/Object;)V
    .locals 0
    .param p1, "owner"    # Ljava/lang/Object;

    .prologue
    .line 111
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->onInitialize()V

    .line 112
    iput-object p1, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mOwner:Ljava/lang/Object;

    .line 113
    return-void
.end method

.method public isDynamic()Z
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 482
    iget-boolean v0, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mHasDynamicMaterialDirty:Z

    if-eqz v0, :cond_0

    .line 483
    iput-boolean v1, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mHasDynamicMaterial:Z

    .line 484
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mSceneNode:Lcom/mediatek/j3m/SceneNode;

    invoke-direct {p0, v0}, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->updateHasDynamicMaterial(Lcom/mediatek/j3m/SceneNode;)V

    .line 485
    iput-boolean v1, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mHasDynamicMaterialDirty:Z

    .line 488
    :cond_0
    iget-boolean v0, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mHasDynamicMaterial:Z

    return v0
.end method

.method public isInitialized()Z
    .locals 1

    .prologue
    .line 140
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mSceneNode:Lcom/mediatek/j3m/SceneNode;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method notifyOfParentOpacity(F)V
    .locals 0
    .param p1, "opacity"    # F

    .prologue
    .line 635
    iput p1, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mParentOpacity:F

    .line 636
    invoke-direct {p0}, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->updateOpacity()V

    .line 637
    return-void
.end method

.method protected onInitialize()V
    .locals 2

    .prologue
    .line 116
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mAnchorSceneNode:Lcom/mediatek/j3m/SceneNode;

    if-nez v0, :cond_0

    .line 118
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mEngine:Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;

    invoke-virtual {v0}, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->getJ3m()Lcom/mediatek/j3m/J3m;

    move-result-object v0

    invoke-interface {v0}, Lcom/mediatek/j3m/J3m;->createSceneNode()Lcom/mediatek/j3m/SceneNode;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mRootSceneNode:Lcom/mediatek/j3m/SceneNode;

    .line 119
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mRootSceneNode:Lcom/mediatek/j3m/SceneNode;

    iget-object v1, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mEngine:Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;

    invoke-virtual {v1}, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->getRootNode()Lcom/mediatek/j3m/SceneNode;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/mediatek/j3m/SceneNode;->setParent(Lcom/mediatek/j3m/SceneNode;)V

    .line 123
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mEngine:Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;

    invoke-virtual {v0}, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->getJ3m()Lcom/mediatek/j3m/J3m;

    move-result-object v0

    invoke-interface {v0}, Lcom/mediatek/j3m/J3m;->createSceneNode()Lcom/mediatek/j3m/SceneNode;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mAnchorSceneNode:Lcom/mediatek/j3m/SceneNode;

    .line 124
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mAnchorSceneNode:Lcom/mediatek/j3m/SceneNode;

    iget-object v1, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mRootSceneNode:Lcom/mediatek/j3m/SceneNode;

    invoke-interface {v0, v1}, Lcom/mediatek/j3m/SceneNode;->setParent(Lcom/mediatek/j3m/SceneNode;)V

    .line 129
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mEngine:Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;

    invoke-virtual {v0}, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->getJ3m()Lcom/mediatek/j3m/J3m;

    move-result-object v0

    invoke-interface {v0}, Lcom/mediatek/j3m/J3m;->createSceneNode()Lcom/mediatek/j3m/SceneNode;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->setSceneNode(Lcom/mediatek/j3m/SceneNode;)V

    .line 130
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mSceneNode:Lcom/mediatek/j3m/SceneNode;

    iget-object v1, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mAnchorSceneNode:Lcom/mediatek/j3m/SceneNode;

    invoke-interface {v0, v1}, Lcom/mediatek/j3m/SceneNode;->setParent(Lcom/mediatek/j3m/SceneNode;)V

    .line 132
    :cond_0
    return-void
.end method

.method protected onUninitialize()V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 151
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mParent:Lcom/mediatek/ngin3d/j3m/ActorPresentation;

    if-eqz v0, :cond_0

    .line 152
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mParent:Lcom/mediatek/ngin3d/j3m/ActorPresentation;

    invoke-virtual {v0, p0}, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->removeChild(Lcom/mediatek/ngin3d/presentation/Presentation;)V

    .line 155
    :cond_0
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mRootSceneNode:Lcom/mediatek/j3m/SceneNode;

    if-eqz v0, :cond_1

    .line 157
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mRootSceneNode:Lcom/mediatek/j3m/SceneNode;

    invoke-interface {v0, v1}, Lcom/mediatek/j3m/SceneNode;->setParent(Lcom/mediatek/j3m/SceneNode;)V

    .line 158
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mAnchorSceneNode:Lcom/mediatek/j3m/SceneNode;

    invoke-interface {v0, v1}, Lcom/mediatek/j3m/SceneNode;->setParent(Lcom/mediatek/j3m/SceneNode;)V

    .line 159
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mSceneNode:Lcom/mediatek/j3m/SceneNode;

    invoke-interface {v0, v1}, Lcom/mediatek/j3m/SceneNode;->setParent(Lcom/mediatek/j3m/SceneNode;)V

    .line 162
    :cond_1
    iput-object v1, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mEngine:Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;

    .line 163
    iput-object v1, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mRootSceneNode:Lcom/mediatek/j3m/SceneNode;

    .line 164
    iput-object v1, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mAnchorSceneNode:Lcom/mediatek/j3m/SceneNode;

    .line 165
    iput-object v1, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mSceneNode:Lcom/mediatek/j3m/SceneNode;

    .line 166
    iput-object v1, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mOwner:Ljava/lang/Object;

    .line 167
    iput-object v1, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mName:Ljava/lang/String;

    .line 168
    return-void
.end method

.method public removeAllChildren()V
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 876
    iget-object v1, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mChildren:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_0

    .line 881
    iget-object v1, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mChildren:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 882
    return-void

    .line 876
    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;

    .line 877
    .local v0, "actorPresentation":Lcom/mediatek/ngin3d/j3m/ActorPresentation;
    iget-object v2, v0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mRootSceneNode:Lcom/mediatek/j3m/SceneNode;

    invoke-interface {v2, v3}, Lcom/mediatek/j3m/SceneNode;->setParent(Lcom/mediatek/j3m/SceneNode;)V

    .line 878
    iput-object v3, v0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mParent:Lcom/mediatek/ngin3d/j3m/ActorPresentation;

    goto :goto_0
.end method

.method public removeChild(Lcom/mediatek/ngin3d/presentation/Presentation;)V
    .locals 3
    .param p1, "presentation"    # Lcom/mediatek/ngin3d/presentation/Presentation;

    .prologue
    const/4 v2, 0x0

    .line 862
    sget-boolean v1, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->$assertionsDisabled:Z

    if-nez v1, :cond_0

    instance-of v1, p1, Lcom/mediatek/ngin3d/j3m/ActorPresentation;

    if-nez v1, :cond_0

    new-instance v1, Ljava/lang/AssertionError;

    invoke-direct {v1}, Ljava/lang/AssertionError;-><init>()V

    throw v1

    :cond_0
    move-object v0, p1

    .line 864
    check-cast v0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;

    .line 866
    .local v0, "actorPresentation":Lcom/mediatek/ngin3d/j3m/ActorPresentation;
    iget-object v1, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mChildren:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 867
    iget-object v1, v0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mRootSceneNode:Lcom/mediatek/j3m/SceneNode;

    invoke-interface {v1, v2}, Lcom/mediatek/j3m/SceneNode;->setParent(Lcom/mediatek/j3m/SceneNode;)V

    .line 868
    iput-object v2, v0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mParent:Lcom/mediatek/ngin3d/j3m/ActorPresentation;

    .line 870
    :cond_1
    return-void
.end method

.method public requestRender()V
    .locals 1

    .prologue
    .line 1045
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mEngine:Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;

    invoke-virtual {v0}, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->requestRender()V

    .line 1046
    return-void
.end method

.method public setAnchorPoint(Lcom/mediatek/ngin3d/Point;)V
    .locals 4
    .param p1, "point"    # Lcom/mediatek/ngin3d/Point;

    .prologue
    .line 563
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mAnchorSceneNode:Lcom/mediatek/j3m/SceneNode;

    iget v1, p1, Lcom/mediatek/ngin3d/Point;->x:F

    neg-float v1, v1

    iget v2, p1, Lcom/mediatek/ngin3d/Point;->y:F

    neg-float v2, v2

    iget v3, p1, Lcom/mediatek/ngin3d/Point;->z:F

    neg-float v3, v3

    invoke-interface {v0, v1, v2, v3}, Lcom/mediatek/j3m/SceneNode;->setPosition(FFF)V

    .line 564
    return-void
.end method

.method public setColor(Lcom/mediatek/ngin3d/Color;)V
    .locals 7
    .param p1, "color"    # Lcom/mediatek/ngin3d/Color;

    .prologue
    const/high16 v6, 0x437f0000    # 255.0f

    .line 589
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mColor:Lcom/mediatek/ngin3d/Color;

    invoke-virtual {v0, p1}, Lcom/mediatek/ngin3d/Color;->set(Lcom/mediatek/ngin3d/Color;)V

    .line 592
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mEngine:Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;

    iget-object v1, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mSceneNode:Lcom/mediatek/j3m/SceneNode;

    .line 593
    iget v2, p1, Lcom/mediatek/ngin3d/Color;->red:I

    int-to-float v2, v2

    div-float/2addr v2, v6

    .line 594
    iget v3, p1, Lcom/mediatek/ngin3d/Color;->green:I

    int-to-float v3, v3

    div-float/2addr v3, v6

    .line 595
    iget v4, p1, Lcom/mediatek/ngin3d/Color;->blue:I

    int-to-float v4, v4

    div-float/2addr v4, v6

    .line 596
    iget v5, p1, Lcom/mediatek/ngin3d/Color;->alpha:I

    int-to-float v5, v5

    div-float/2addr v5, v6

    .line 591
    invoke-static/range {v0 .. v5}, Lcom/mediatek/ngin3d/j3m/Utility;->setColorRecursive(Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;Lcom/mediatek/j3m/SceneNode;FFFF)V

    .line 597
    return-void
.end method

.method public setDisplayArea(Lcom/mediatek/ngin3d/Box;)V
    .locals 7
    .param p1, "area"    # Lcom/mediatek/ngin3d/Box;

    .prologue
    .line 1019
    const-class v2, Lcom/mediatek/j3m/Solid;

    iget-object v3, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mSceneNode:Lcom/mediatek/j3m/SceneNode;

    invoke-virtual {v2, v3}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 1020
    iget-object v1, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mSceneNode:Lcom/mediatek/j3m/SceneNode;

    check-cast v1, Lcom/mediatek/j3m/Solid;

    .line 1021
    .local v1, "solid":Lcom/mediatek/j3m/Solid;
    invoke-interface {v1}, Lcom/mediatek/j3m/Solid;->getAppearance()Lcom/mediatek/j3m/Appearance;

    move-result-object v0

    .line 1023
    .local v0, "appearance":Lcom/mediatek/j3m/Appearance;
    if-nez p1, :cond_1

    .line 1024
    const/4 v2, 0x0

    invoke-interface {v0, v2}, Lcom/mediatek/j3m/Appearance;->setScissorTestEnabled(Z)V

    .line 1039
    .end local v0    # "appearance":Lcom/mediatek/j3m/Appearance;
    .end local v1    # "solid":Lcom/mediatek/j3m/Solid;
    :cond_0
    :goto_0
    return-void

    .line 1031
    .restart local v0    # "appearance":Lcom/mediatek/j3m/Appearance;
    .restart local v1    # "solid":Lcom/mediatek/j3m/Solid;
    :cond_1
    const/4 v2, 0x1

    invoke-interface {v0, v2}, Lcom/mediatek/j3m/Appearance;->setScissorTestEnabled(Z)V

    .line 1033
    iget v2, p1, Lcom/mediatek/ngin3d/Box;->x1:F

    float-to-int v2, v2

    .line 1034
    iget-object v3, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mEngine:Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;

    invoke-virtual {v3}, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->getHeight()I

    move-result v3

    int-to-float v3, v3

    iget v4, p1, Lcom/mediatek/ngin3d/Box;->y2:F

    sub-float/2addr v3, v4

    float-to-int v3, v3

    .line 1035
    iget v4, p1, Lcom/mediatek/ngin3d/Box;->x2:F

    iget v5, p1, Lcom/mediatek/ngin3d/Box;->x1:F

    sub-float/2addr v4, v5

    float-to-int v4, v4

    .line 1036
    iget v5, p1, Lcom/mediatek/ngin3d/Box;->y2:F

    iget v6, p1, Lcom/mediatek/ngin3d/Box;->y1:F

    sub-float/2addr v5, v6

    float-to-int v5, v5

    .line 1032
    invoke-interface {v0, v2, v3, v4, v5}, Lcom/mediatek/j3m/Appearance;->setScissorBox(IIII)V

    goto :goto_0
.end method

.method public setMaterial(Ljava/lang/String;)V
    .locals 1
    .param p1, "name"    # Ljava/lang/String;

    .prologue
    .line 265
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mSceneNode:Lcom/mediatek/j3m/SceneNode;

    invoke-direct {p0, v0, p1}, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->setMaterialRecursive(Lcom/mediatek/j3m/SceneNode;Ljava/lang/String;)V

    .line 266
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mHasDynamicMaterialDirty:Z

    .line 267
    return-void
.end method

.method public setMaterial(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .param p1, "nodeName"    # Ljava/lang/String;
    .param p2, "name"    # Ljava/lang/String;

    .prologue
    .line 276
    invoke-direct {p0, p1}, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->getSceneNode(Ljava/lang/String;)Lcom/mediatek/j3m/SceneNode;

    move-result-object v0

    invoke-direct {p0, v0, p2}, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->setMaterialRecursive(Lcom/mediatek/j3m/SceneNode;Ljava/lang/String;)V

    .line 277
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mHasDynamicMaterialDirty:Z

    .line 278
    return-void
.end method

.method public setMaterialProperty(Ljava/lang/String;F)V
    .locals 2
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "value"    # F

    .prologue
    .line 308
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mSceneNode:Lcom/mediatek/j3m/SceneNode;

    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-direct {p0, v0, p1, v1}, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->setMaterialPropertyRecursive(Lcom/mediatek/j3m/SceneNode;Ljava/lang/String;Ljava/lang/Object;)V

    .line 309
    return-void
.end method

.method public setMaterialProperty(Ljava/lang/String;I)V
    .locals 2
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "value"    # I

    .prologue
    .line 287
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mSceneNode:Lcom/mediatek/j3m/SceneNode;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-direct {p0, v0, p1, v1}, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->setMaterialPropertyRecursive(Lcom/mediatek/j3m/SceneNode;Ljava/lang/String;Ljava/lang/Object;)V

    .line 288
    return-void
.end method

.method public setMaterialProperty(Ljava/lang/String;Landroid/graphics/Bitmap;)V
    .locals 2
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "bitmap"    # Landroid/graphics/Bitmap;

    .prologue
    .line 425
    iget-object v1, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mEngine:Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;

    invoke-virtual {v1}, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->getTextureCache()Lcom/mediatek/ngin3d/j3m/TextureCache;

    move-result-object v1

    invoke-virtual {v1, p2}, Lcom/mediatek/ngin3d/j3m/TextureCache;->getTexture(Landroid/graphics/Bitmap;)Lcom/mediatek/j3m/Texture2D;

    move-result-object v0

    .line 427
    .local v0, "texture":Lcom/mediatek/j3m/Texture2D;
    if-eqz v0, :cond_0

    .line 428
    iget-object v1, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mSceneNode:Lcom/mediatek/j3m/SceneNode;

    invoke-direct {p0, v1, p1, v0}, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->setMaterialPropertyRecursive(Lcom/mediatek/j3m/SceneNode;Ljava/lang/String;Ljava/lang/Object;)V

    .line 430
    :cond_0
    return-void
.end method

.method public setMaterialProperty(Ljava/lang/String;Lcom/mediatek/ngin3d/Point;)V
    .locals 1
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "value"    # Lcom/mediatek/ngin3d/Point;

    .prologue
    .line 357
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mSceneNode:Lcom/mediatek/j3m/SceneNode;

    invoke-direct {p0, v0, p1, p2}, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->setMaterialPropertyRecursive(Lcom/mediatek/j3m/SceneNode;Ljava/lang/String;Ljava/lang/Object;)V

    .line 358
    return-void
.end method

.method public setMaterialProperty(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "textureName"    # Ljava/lang/String;

    .prologue
    .line 395
    invoke-direct {p0, p2}, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->getTexture2D(Ljava/lang/String;)Lcom/mediatek/j3m/Texture2D;

    move-result-object v0

    .line 397
    .local v0, "texture":Lcom/mediatek/j3m/Texture2D;
    if-eqz v0, :cond_0

    .line 398
    iget-object v1, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mSceneNode:Lcom/mediatek/j3m/SceneNode;

    invoke-direct {p0, v1, p1, v0}, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->setMaterialPropertyRecursive(Lcom/mediatek/j3m/SceneNode;Ljava/lang/String;Ljava/lang/Object;)V

    .line 400
    :cond_0
    return-void
.end method

.method public setMaterialProperty(Ljava/lang/String;Ljava/lang/String;F)V
    .locals 2
    .param p1, "nodeName"    # Ljava/lang/String;
    .param p2, "name"    # Ljava/lang/String;
    .param p3, "value"    # F

    .prologue
    .line 320
    invoke-direct {p0, p1}, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->getSceneNode(Ljava/lang/String;)Lcom/mediatek/j3m/SceneNode;

    move-result-object v0

    invoke-static {p3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-direct {p0, v0, p2, v1}, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->setMaterialPropertyRecursive(Lcom/mediatek/j3m/SceneNode;Ljava/lang/String;Ljava/lang/Object;)V

    .line 321
    return-void
.end method

.method public setMaterialProperty(Ljava/lang/String;Ljava/lang/String;I)V
    .locals 2
    .param p1, "nodeName"    # Ljava/lang/String;
    .param p2, "name"    # Ljava/lang/String;
    .param p3, "value"    # I

    .prologue
    .line 298
    invoke-direct {p0, p1}, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->getSceneNode(Ljava/lang/String;)Lcom/mediatek/j3m/SceneNode;

    move-result-object v0

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-direct {p0, v0, p2, v1}, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->setMaterialPropertyRecursive(Lcom/mediatek/j3m/SceneNode;Ljava/lang/String;Ljava/lang/Object;)V

    .line 299
    return-void
.end method

.method public setMaterialProperty(Ljava/lang/String;Ljava/lang/String;Landroid/graphics/Bitmap;)V
    .locals 2
    .param p1, "nodeName"    # Ljava/lang/String;
    .param p2, "name"    # Ljava/lang/String;
    .param p3, "bitmap"    # Landroid/graphics/Bitmap;

    .prologue
    .line 441
    iget-object v1, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mEngine:Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;

    invoke-virtual {v1}, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->getTextureCache()Lcom/mediatek/ngin3d/j3m/TextureCache;

    move-result-object v1

    invoke-virtual {v1, p3}, Lcom/mediatek/ngin3d/j3m/TextureCache;->getTexture(Landroid/graphics/Bitmap;)Lcom/mediatek/j3m/Texture2D;

    move-result-object v0

    .line 443
    .local v0, "texture":Lcom/mediatek/j3m/Texture2D;
    if-eqz v0, :cond_0

    .line 444
    invoke-direct {p0, p1}, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->getSceneNode(Ljava/lang/String;)Lcom/mediatek/j3m/SceneNode;

    move-result-object v1

    invoke-direct {p0, v1, p2, v0}, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->setMaterialPropertyRecursive(Lcom/mediatek/j3m/SceneNode;Ljava/lang/String;Ljava/lang/Object;)V

    .line 446
    :cond_0
    return-void
.end method

.method public setMaterialProperty(Ljava/lang/String;Ljava/lang/String;Lcom/mediatek/ngin3d/Point;)V
    .locals 1
    .param p1, "nodeName"    # Ljava/lang/String;
    .param p2, "name"    # Ljava/lang/String;
    .param p3, "value"    # Lcom/mediatek/ngin3d/Point;

    .prologue
    .line 368
    invoke-direct {p0, p1}, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->getSceneNode(Ljava/lang/String;)Lcom/mediatek/j3m/SceneNode;

    move-result-object v0

    invoke-direct {p0, v0, p2, p3}, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->setMaterialPropertyRecursive(Lcom/mediatek/j3m/SceneNode;Ljava/lang/String;Ljava/lang/Object;)V

    .line 369
    return-void
.end method

.method public setMaterialProperty(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2
    .param p1, "nodeName"    # Ljava/lang/String;
    .param p2, "name"    # Ljava/lang/String;
    .param p3, "textureName"    # Ljava/lang/String;

    .prologue
    .line 411
    invoke-direct {p0, p3}, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->getTexture2D(Ljava/lang/String;)Lcom/mediatek/j3m/Texture2D;

    move-result-object v0

    .line 413
    .local v0, "texture":Lcom/mediatek/j3m/Texture2D;
    if-eqz v0, :cond_0

    .line 414
    invoke-direct {p0, p1}, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->getSceneNode(Ljava/lang/String;)Lcom/mediatek/j3m/SceneNode;

    move-result-object v1

    invoke-direct {p0, v1, p2, v0}, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->setMaterialPropertyRecursive(Lcom/mediatek/j3m/SceneNode;Ljava/lang/String;Ljava/lang/Object;)V

    .line 416
    :cond_0
    return-void
.end method

.method public setMaterialProperty(Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 2
    .param p1, "nodeName"    # Ljava/lang/String;
    .param p2, "name"    # Ljava/lang/String;
    .param p3, "value"    # Z

    .prologue
    .line 344
    invoke-direct {p0, p1}, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->getSceneNode(Ljava/lang/String;)Lcom/mediatek/j3m/SceneNode;

    move-result-object v0

    invoke-static {p3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-direct {p0, v0, p2, v1}, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->setMaterialPropertyRecursive(Lcom/mediatek/j3m/SceneNode;Ljava/lang/String;Ljava/lang/Object;)V

    .line 347
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mHasDynamicMaterialDirty:Z

    .line 348
    return-void
.end method

.method public setMaterialProperty(Ljava/lang/String;Z)V
    .locals 2
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "value"    # Z

    .prologue
    .line 330
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mSceneNode:Lcom/mediatek/j3m/SceneNode;

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-direct {p0, v0, p1, v1}, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->setMaterialPropertyRecursive(Lcom/mediatek/j3m/SceneNode;Ljava/lang/String;Ljava/lang/Object;)V

    .line 333
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mHasDynamicMaterialDirty:Z

    .line 334
    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .locals 0
    .param p1, "name"    # Ljava/lang/String;

    .prologue
    .line 497
    iput-object p1, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mName:Ljava/lang/String;

    .line 498
    return-void
.end method

.method public setOpacity(I)V
    .locals 2
    .param p1, "opacity"    # I

    .prologue
    .line 616
    int-to-float v0, p1

    const/high16 v1, 0x437f0000    # 255.0f

    div-float/2addr v0, v1

    iput v0, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mOpacity:F

    .line 617
    invoke-direct {p0}, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->updateOpacity()V

    .line 618
    return-void
.end method

.method public setPosition(Lcom/mediatek/ngin3d/Point;)V
    .locals 4
    .param p1, "pos"    # Lcom/mediatek/ngin3d/Point;

    .prologue
    .line 176
    iget-boolean v0, p1, Lcom/mediatek/ngin3d/Point;->isNormalized:Z

    if-eqz v0, :cond_0

    .line 177
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mRootSceneNode:Lcom/mediatek/j3m/SceneNode;

    .line 178
    iget v1, p1, Lcom/mediatek/ngin3d/Point;->x:F

    iget-object v2, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mEngine:Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;

    invoke-virtual {v2}, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->getWidth()I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v1, v2

    .line 179
    iget v2, p1, Lcom/mediatek/ngin3d/Point;->y:F

    iget-object v3, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mEngine:Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;

    invoke-virtual {v3}, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->getHeight()I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v2, v3

    .line 180
    iget v3, p1, Lcom/mediatek/ngin3d/Point;->z:F

    .line 177
    invoke-interface {v0, v1, v2, v3}, Lcom/mediatek/j3m/SceneNode;->setPosition(FFF)V

    .line 184
    :goto_0
    return-void

    .line 182
    :cond_0
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mRootSceneNode:Lcom/mediatek/j3m/SceneNode;

    iget v1, p1, Lcom/mediatek/ngin3d/Point;->x:F

    iget v2, p1, Lcom/mediatek/ngin3d/Point;->y:F

    iget v3, p1, Lcom/mediatek/ngin3d/Point;->z:F

    invoke-interface {v0, v1, v2, v3}, Lcom/mediatek/j3m/SceneNode;->setPosition(FFF)V

    goto :goto_0
.end method

.method public setRenderZOrder(I)V
    .locals 5
    .param p1, "zOrder"    # I

    .prologue
    const/4 v3, 0x0

    const/4 v2, 0x1

    .line 970
    iput p1, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mRenderLayer:I

    .line 972
    iget v4, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mRenderLayer:I

    if-gez v4, :cond_0

    .line 973
    const/4 v4, 0x4

    iput v4, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mRenderLayer:I

    .line 976
    :cond_0
    iget v4, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mRenderLayer:I

    rsub-int/lit8 v4, v4, 0x4

    iput v4, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mRenderLayer:I

    .line 978
    iget v4, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mRenderLayer:I

    rem-int/lit8 v4, v4, 0x2

    if-ne v2, v4, :cond_1

    move v0, v2

    .line 979
    .local v0, "bit0":Z
    :goto_0
    iget v4, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mRenderLayer:I

    shr-int/lit8 v4, v4, 0x1

    rem-int/lit8 v4, v4, 0x2

    if-ne v2, v4, :cond_2

    move v1, v2

    .line 981
    .local v1, "bit1":Z
    :goto_1
    iget-object v2, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mSceneNode:Lcom/mediatek/j3m/SceneNode;

    .line 982
    iget-object v3, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mEngine:Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;

    invoke-virtual {v3}, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->getRenderFlags()Lcom/mediatek/ngin3d/j3m/RenderFlags;

    move-result-object v3

    iget-object v3, v3, Lcom/mediatek/ngin3d/j3m/RenderFlags;->RENDER_LAYER_BIT_0:Lcom/mediatek/j3m/FlagMask;

    .line 981
    invoke-interface {v2, v3, v0}, Lcom/mediatek/j3m/SceneNode;->setFlags(Lcom/mediatek/j3m/FlagMask;Z)V

    .line 983
    iget-object v2, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mSceneNode:Lcom/mediatek/j3m/SceneNode;

    .line 984
    iget-object v3, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mEngine:Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;

    invoke-virtual {v3}, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->getRenderFlags()Lcom/mediatek/ngin3d/j3m/RenderFlags;

    move-result-object v3

    iget-object v3, v3, Lcom/mediatek/ngin3d/j3m/RenderFlags;->RENDER_LAYER_BIT_1:Lcom/mediatek/j3m/FlagMask;

    .line 983
    invoke-interface {v2, v3, v1}, Lcom/mediatek/j3m/SceneNode;->setFlags(Lcom/mediatek/j3m/FlagMask;Z)V

    .line 985
    return-void

    .end local v0    # "bit0":Z
    .end local v1    # "bit1":Z
    :cond_1
    move v0, v3

    .line 978
    goto :goto_0

    .restart local v0    # "bit0":Z
    :cond_2
    move v1, v3

    .line 979
    goto :goto_1
.end method

.method public setRotation(Lcom/mediatek/ngin3d/Rotation;)V
    .locals 6
    .param p1, "rotation"    # Lcom/mediatek/ngin3d/Rotation;

    .prologue
    .line 516
    invoke-virtual {p1}, Lcom/mediatek/ngin3d/Rotation;->getQuaternion()Lcom/mediatek/ngin3d/Quaternion;

    move-result-object v0

    .line 517
    .local v0, "q":Lcom/mediatek/ngin3d/Quaternion;
    iget-object v1, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mRootSceneNode:Lcom/mediatek/j3m/SceneNode;

    invoke-virtual {v0}, Lcom/mediatek/ngin3d/Quaternion;->getQ0()F

    move-result v2

    invoke-virtual {v0}, Lcom/mediatek/ngin3d/Quaternion;->getQ1()F

    move-result v3

    invoke-virtual {v0}, Lcom/mediatek/ngin3d/Quaternion;->getQ2()F

    move-result v4

    invoke-virtual {v0}, Lcom/mediatek/ngin3d/Quaternion;->getQ3()F

    move-result v5

    invoke-interface {v1, v2, v3, v4, v5}, Lcom/mediatek/j3m/SceneNode;->setRotation(FFFF)V

    .line 518
    return-void
.end method

.method public setScale(Lcom/mediatek/ngin3d/Scale;)V
    .locals 4
    .param p1, "scale"    # Lcom/mediatek/ngin3d/Scale;

    .prologue
    .line 541
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mRootSceneNode:Lcom/mediatek/j3m/SceneNode;

    iget v1, p1, Lcom/mediatek/ngin3d/Scale;->x:F

    iget v2, p1, Lcom/mediatek/ngin3d/Scale;->y:F

    iget v3, p1, Lcom/mediatek/ngin3d/Scale;->z:F

    invoke-interface {v0, v1, v2, v3}, Lcom/mediatek/j3m/SceneNode;->setScale(FFF)V

    .line 542
    return-void
.end method

.method protected setSceneNode(Lcom/mediatek/j3m/SceneNode;)V
    .locals 1
    .param p1, "node"    # Lcom/mediatek/j3m/SceneNode;

    .prologue
    .line 937
    iput-object p1, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mSceneNode:Lcom/mediatek/j3m/SceneNode;

    .line 940
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->getRenderZOrder()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->setRenderZOrder(I)V

    .line 941
    return-void
.end method

.method protected setShape(Lcom/mediatek/j3m/Shape;)V
    .locals 0
    .param p1, "shape"    # Lcom/mediatek/j3m/Shape;

    .prologue
    .line 824
    iput-object p1, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mShape:Lcom/mediatek/j3m/Shape;

    .line 825
    return-void
.end method

.method public setVisible(Z)V
    .locals 2
    .param p1, "visible"    # Z

    .prologue
    .line 219
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mRootSceneNode:Lcom/mediatek/j3m/SceneNode;

    iget-object v1, p0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->mEngine:Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;

    invoke-virtual {v1}, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->getRenderFlags()Lcom/mediatek/ngin3d/j3m/RenderFlags;

    move-result-object v1

    iget-object v1, v1, Lcom/mediatek/ngin3d/j3m/RenderFlags;->VISIBLE:Lcom/mediatek/j3m/FlagMask;

    invoke-interface {v0, v1, p1}, Lcom/mediatek/j3m/SceneNode;->setFlags(Lcom/mediatek/j3m/FlagMask;Z)V

    .line 220
    return-void
.end method

.method public uninitialize()V
    .locals 0

    .prologue
    .line 147
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->onUninitialize()V

    .line 148
    return-void
.end method
