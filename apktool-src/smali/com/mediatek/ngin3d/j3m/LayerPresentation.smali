.class public Lcom/mediatek/ngin3d/j3m/LayerPresentation;
.super Lcom/mediatek/ngin3d/j3m/ActorPresentation;
.source "LayerPresentation.java"

# interfaces
.implements Lcom/mediatek/ngin3d/presentation/RenderLayer;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/ngin3d/j3m/LayerPresentation$PostProcessStage;
    }
.end annotation


# static fields
.field private static final FOCUS_RANGE_MIN:F = 0.001f

.field private static final TAG:Ljava/lang/String; = "LayerPresentation"


# instance fields
.field private mBlurFactor:F

.field private mCamera:Lcom/mediatek/j3m/Camera;

.field private mDepthOfFieldAppearance:Lcom/mediatek/j3m/Appearance;

.field private mDepthOfFieldGroup:Lcom/mediatek/j3m/RenderBlockGroup;

.field private mFocusDistance:F

.field private mFocusRange:F

.field private mMotionBlurAppearance:Lcom/mediatek/j3m/Appearance;

.field private mMotionBlurFactor:F

.field private mMotionBlurGroup:Lcom/mediatek/j3m/RenderBlockGroup;

.field private mMotionBlurQuality:I

.field private mMotionBlurRenderer:Lcom/mediatek/j3m/Renderer;

.field private mRenderBlock:Lcom/mediatek/j3m/RenderBlock;

.field private mRenderBlockGroup:Lcom/mediatek/j3m/RenderBlockGroup;

.field private final mRenderer:Lcom/mediatek/j3m/Renderer;


# direct methods
.method public constructor <init>(Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;Lcom/mediatek/j3m/Renderer;)V
    .locals 1
    .param p1, "engine"    # Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;
    .param p2, "renderer"    # Lcom/mediatek/j3m/Renderer;

    .prologue
    .line 99
    invoke-direct {p0, p1}, Lcom/mediatek/ngin3d/j3m/ActorPresentation;-><init>(Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;)V

    .line 79
    const v0, 0x448ae000    # 1111.0f

    iput v0, p0, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->mFocusDistance:F

    .line 80
    const/high16 v0, 0x43fa0000    # 500.0f

    iput v0, p0, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->mFocusRange:F

    .line 81
    const/high16 v0, 0x40800000    # 4.0f

    iput v0, p0, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->mBlurFactor:F

    .line 83
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->mMotionBlurFactor:F

    .line 84
    const/4 v0, 0x1

    iput v0, p0, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->mMotionBlurQuality:I

    .line 100
    iput-object p2, p0, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->mRenderer:Lcom/mediatek/j3m/Renderer;

    .line 101
    return-void
.end method

.method private final addPostProcessStage(IILcom/mediatek/j3m/RenderBlockGroup;)Lcom/mediatek/ngin3d/j3m/LayerPresentation$PostProcessStage;
    .locals 11
    .param p1, "xRes"    # I
    .param p2, "yRes"    # I
    .param p3, "group"    # Lcom/mediatek/j3m/RenderBlockGroup;

    .prologue
    const/4 v10, 0x0

    const/4 v3, 0x0

    .line 448
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->getEngine()Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->getAssetPool()Lcom/mediatek/j3m/AssetPool;

    move-result-object v0

    .line 450
    mul-int v1, p1, p2

    mul-int/lit8 v1, v1, 0x4

    new-array v5, v1, [B

    move v1, p1

    move v2, p2

    move v4, v3

    .line 448
    invoke-interface/range {v0 .. v5}, Lcom/mediatek/j3m/AssetPool;->createTexture2D(IIII[B)Lcom/mediatek/j3m/Texture2D;

    move-result-object v9

    .line 452
    .local v9, "targetTexture":Lcom/mediatek/j3m/Texture2D;
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->getEngine()Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->getJ3m()Lcom/mediatek/j3m/J3m;

    move-result-object v0

    invoke-interface {v0, v9, v10, v3, v3}, Lcom/mediatek/j3m/J3m;->createRenderTarget(Lcom/mediatek/j3m/Texture2D;Lcom/mediatek/j3m/Texture2D;ZZ)Lcom/mediatek/j3m/RenderTarget;

    move-result-object v8

    .line 455
    .local v8, "target":Lcom/mediatek/j3m/RenderTarget;
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->getEngine()Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->getAssetPool()Lcom/mediatek/j3m/AssetPool;

    move-result-object v0

    invoke-interface {v0}, Lcom/mediatek/j3m/AssetPool;->createSquare()Lcom/mediatek/j3m/Solid;

    move-result-object v7

    .line 457
    .local v7, "quad":Lcom/mediatek/j3m/Solid;
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->getEngine()Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->getJ3m()Lcom/mediatek/j3m/J3m;

    move-result-object v0

    .line 458
    iget-object v1, p0, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->mRenderer:Lcom/mediatek/j3m/Renderer;

    .line 457
    invoke-interface {v0, v1, v7, v10}, Lcom/mediatek/j3m/J3m;->createRenderBlock(Lcom/mediatek/j3m/Renderer;Lcom/mediatek/j3m/SceneNode;Lcom/mediatek/j3m/Camera;)Lcom/mediatek/j3m/RenderBlock;

    move-result-object v6

    .line 459
    .local v6, "block":Lcom/mediatek/j3m/RenderBlock;
    invoke-interface {v6, v8}, Lcom/mediatek/j3m/RenderBlock;->setRenderTarget(Lcom/mediatek/j3m/RenderTarget;)V

    .line 461
    invoke-interface {p3, v6}, Lcom/mediatek/j3m/RenderBlockGroup;->addBlock(Lcom/mediatek/j3m/RenderBlockBase;)V

    .line 463
    new-instance v0, Lcom/mediatek/ngin3d/j3m/LayerPresentation$PostProcessStage;

    invoke-interface {v7}, Lcom/mediatek/j3m/Solid;->getAppearance()Lcom/mediatek/j3m/Appearance;

    move-result-object v1

    invoke-direct {v0, p0, v1, v9}, Lcom/mediatek/ngin3d/j3m/LayerPresentation$PostProcessStage;-><init>(Lcom/mediatek/ngin3d/j3m/LayerPresentation;Lcom/mediatek/j3m/Appearance;Lcom/mediatek/j3m/Texture2D;)V

    return-object v0
.end method

.method private compileGloCameraNames(Ljava/util/List;Lcom/mediatek/j3m/SceneNode;)V
    .locals 5
    .param p2, "node"    # Lcom/mediatek/j3m/SceneNode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;",
            "Lcom/mediatek/j3m/SceneNode;",
            ")V"
        }
    .end annotation

    .prologue
    .line 273
    .local p1, "names":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-interface {p2}, Lcom/mediatek/j3m/SceneNode;->getChildCount()I

    move-result v1

    .line 274
    .local v1, "childCount":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    if-lt v2, v1, :cond_0

    .line 284
    return-void

    .line 275
    :cond_0
    invoke-interface {p2, v2}, Lcom/mediatek/j3m/SceneNode;->getChild(I)Lcom/mediatek/j3m/SceneNode;

    move-result-object v0

    .line 277
    .local v0, "child":Lcom/mediatek/j3m/SceneNode;
    invoke-interface {v0}, Lcom/mediatek/j3m/SceneNode;->getName()Ljava/lang/String;

    move-result-object v3

    .line 278
    .local v3, "name":Ljava/lang/String;
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_1

    const-class v4, Lcom/mediatek/j3m/Camera;

    invoke-virtual {v4, v0}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 279
    invoke-interface {p1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 282
    :cond_1
    invoke-direct {p0, p1, v0}, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->compileGloCameraNames(Ljava/util/List;Lcom/mediatek/j3m/SceneNode;)V

    .line 274
    add-int/lit8 v2, v2, 0x1

    goto :goto_0
.end method

.method private initDepthOfFieldEffect()V
    .locals 17

    .prologue
    .line 468
    invoke-virtual/range {p0 .. p0}, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->getEngine()Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->getJ3m()Lcom/mediatek/j3m/J3m;

    move-result-object v1

    invoke-interface {v1}, Lcom/mediatek/j3m/J3m;->createRenderBlockGroup()Lcom/mediatek/j3m/RenderBlockGroup;

    move-result-object v1

    move-object/from16 v0, p0

    iput-object v1, v0, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->mDepthOfFieldGroup:Lcom/mediatek/j3m/RenderBlockGroup;

    .line 470
    invoke-virtual/range {p0 .. p0}, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->getEngine()Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->getWidth()I

    move-result v2

    .line 471
    .local v2, "width":I
    invoke-virtual/range {p0 .. p0}, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->getEngine()Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->getHeight()I

    move-result v3

    .line 472
    .local v3, "height":I
    int-to-float v1, v2

    move-object/from16 v0, p0

    iget v4, v0, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->mBlurFactor:F

    div-float/2addr v1, v4

    float-to-int v15, v1

    .line 473
    .local v15, "widthLowRes":I
    int-to-float v1, v3

    move-object/from16 v0, p0

    iget v4, v0, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->mBlurFactor:F

    div-float/2addr v1, v4

    float-to-int v10, v1

    .line 482
    .local v10, "heightLowRes":I
    invoke-virtual/range {p0 .. p0}, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->getEngine()Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->getAssetPool()Lcom/mediatek/j3m/AssetPool;

    move-result-object v1

    .line 483
    const/4 v4, 0x5

    const/4 v5, 0x1

    .line 484
    mul-int v6, v2, v3

    mul-int/lit8 v6, v6, 0x2

    new-array v6, v6, [B

    .line 482
    invoke-interface/range {v1 .. v6}, Lcom/mediatek/j3m/AssetPool;->createTexture2D(IIII[B)Lcom/mediatek/j3m/Texture2D;

    move-result-object v8

    .line 485
    .local v8, "depthTexture":Lcom/mediatek/j3m/Texture2D;
    invoke-virtual/range {p0 .. p0}, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->getEngine()Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->getAssetPool()Lcom/mediatek/j3m/AssetPool;

    move-result-object v1

    .line 486
    const/4 v4, 0x0

    const/4 v5, 0x0

    .line 487
    mul-int v6, v2, v3

    mul-int/lit8 v6, v6, 0x4

    new-array v6, v6, [B

    .line 485
    invoke-interface/range {v1 .. v6}, Lcom/mediatek/j3m/AssetPool;->createTexture2D(IIII[B)Lcom/mediatek/j3m/Texture2D;

    move-result-object v13

    .line 488
    .local v13, "sharpTexture":Lcom/mediatek/j3m/Texture2D;
    invoke-virtual/range {p0 .. p0}, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->getEngine()Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->getJ3m()Lcom/mediatek/j3m/J3m;

    move-result-object v1

    .line 489
    const/4 v4, 0x1

    const/4 v5, 0x0

    .line 488
    invoke-interface {v1, v13, v8, v4, v5}, Lcom/mediatek/j3m/J3m;->createRenderTarget(Lcom/mediatek/j3m/Texture2D;Lcom/mediatek/j3m/Texture2D;ZZ)Lcom/mediatek/j3m/RenderTarget;

    move-result-object v12

    .line 490
    .local v12, "sharpTarget":Lcom/mediatek/j3m/RenderTarget;
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->mRenderBlock:Lcom/mediatek/j3m/RenderBlock;

    invoke-interface {v1, v12}, Lcom/mediatek/j3m/RenderBlock;->setRenderTarget(Lcom/mediatek/j3m/RenderTarget;)V

    .line 497
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->mDepthOfFieldGroup:Lcom/mediatek/j3m/RenderBlockGroup;

    move-object/from16 v0, p0

    invoke-direct {v0, v15, v10, v1}, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->addPostProcessStage(IILcom/mediatek/j3m/RenderBlockGroup;)Lcom/mediatek/ngin3d/j3m/LayerPresentation$PostProcessStage;

    move-result-object v9

    .line 499
    .local v9, "hStage":Lcom/mediatek/ngin3d/j3m/LayerPresentation$PostProcessStage;
    invoke-virtual/range {p0 .. p0}, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->getEngine()Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->getAssetPool()Lcom/mediatek/j3m/AssetPool;

    move-result-object v1

    iget-object v4, v9, Lcom/mediatek/ngin3d/j3m/LayerPresentation$PostProcessStage;->appearance:Lcom/mediatek/j3m/Appearance;

    const-string v5, "ngin3d#blur.mat"

    invoke-interface {v1, v4, v5}, Lcom/mediatek/j3m/AssetPool;->applyAppearance(Lcom/mediatek/j3m/Appearance;Ljava/lang/String;)V

    .line 500
    iget-object v1, v9, Lcom/mediatek/ngin3d/j3m/LayerPresentation$PostProcessStage;->appearance:Lcom/mediatek/j3m/Appearance;

    const-string v4, "M_DIFFUSE_TEXTURE"

    invoke-interface {v1, v4, v13}, Lcom/mediatek/j3m/Appearance;->setTexture2D(Ljava/lang/String;Lcom/mediatek/j3m/Texture2D;)V

    .line 501
    iget-object v1, v9, Lcom/mediatek/ngin3d/j3m/LayerPresentation$PostProcessStage;->appearance:Lcom/mediatek/j3m/Appearance;

    const-string v4, "M_SAMPLE_MULT"

    const/high16 v5, 0x3f800000    # 1.0f

    int-to-float v6, v15

    div-float/2addr v5, v6

    const/4 v6, 0x0

    invoke-interface {v1, v4, v5, v6}, Lcom/mediatek/j3m/Appearance;->setVector2f(Ljava/lang/String;FF)V

    .line 508
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->mDepthOfFieldGroup:Lcom/mediatek/j3m/RenderBlockGroup;

    move-object/from16 v0, p0

    invoke-direct {v0, v15, v10, v1}, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->addPostProcessStage(IILcom/mediatek/j3m/RenderBlockGroup;)Lcom/mediatek/ngin3d/j3m/LayerPresentation$PostProcessStage;

    move-result-object v14

    .line 510
    .local v14, "vStage":Lcom/mediatek/ngin3d/j3m/LayerPresentation$PostProcessStage;
    invoke-virtual/range {p0 .. p0}, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->getEngine()Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->getAssetPool()Lcom/mediatek/j3m/AssetPool;

    move-result-object v1

    iget-object v4, v14, Lcom/mediatek/ngin3d/j3m/LayerPresentation$PostProcessStage;->appearance:Lcom/mediatek/j3m/Appearance;

    const-string v5, "ngin3d#blur.mat"

    invoke-interface {v1, v4, v5}, Lcom/mediatek/j3m/AssetPool;->applyAppearance(Lcom/mediatek/j3m/Appearance;Ljava/lang/String;)V

    .line 511
    iget-object v1, v14, Lcom/mediatek/ngin3d/j3m/LayerPresentation$PostProcessStage;->appearance:Lcom/mediatek/j3m/Appearance;

    const-string v4, "M_DIFFUSE_TEXTURE"

    iget-object v5, v9, Lcom/mediatek/ngin3d/j3m/LayerPresentation$PostProcessStage;->texture:Lcom/mediatek/j3m/Texture2D;

    invoke-interface {v1, v4, v5}, Lcom/mediatek/j3m/Appearance;->setTexture2D(Ljava/lang/String;Lcom/mediatek/j3m/Texture2D;)V

    .line 512
    iget-object v1, v14, Lcom/mediatek/ngin3d/j3m/LayerPresentation$PostProcessStage;->appearance:Lcom/mediatek/j3m/Appearance;

    const-string v4, "M_SAMPLE_MULT"

    const/4 v5, 0x0

    const/high16 v6, 0x3f800000    # 1.0f

    int-to-float v0, v10

    move/from16 v16, v0

    div-float v6, v6, v16

    invoke-interface {v1, v4, v5, v6}, Lcom/mediatek/j3m/Appearance;->setVector2f(Ljava/lang/String;FF)V

    .line 519
    invoke-virtual/range {p0 .. p0}, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->getEngine()Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->getAssetPool()Lcom/mediatek/j3m/AssetPool;

    move-result-object v1

    invoke-interface {v1}, Lcom/mediatek/j3m/AssetPool;->createSquare()Lcom/mediatek/j3m/Solid;

    move-result-object v11

    .line 520
    .local v11, "quadDepthOfField":Lcom/mediatek/j3m/Solid;
    invoke-virtual/range {p0 .. p0}, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->getEngine()Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->getAssetPool()Lcom/mediatek/j3m/AssetPool;

    move-result-object v1

    invoke-interface {v11}, Lcom/mediatek/j3m/Solid;->getAppearance()Lcom/mediatek/j3m/Appearance;

    move-result-object v4

    .line 521
    const-string v5, "ngin3d#depthoffield.mat"

    .line 520
    invoke-interface {v1, v4, v5}, Lcom/mediatek/j3m/AssetPool;->applyAppearance(Lcom/mediatek/j3m/Appearance;Ljava/lang/String;)V

    .line 522
    invoke-interface {v11}, Lcom/mediatek/j3m/Solid;->getAppearance()Lcom/mediatek/j3m/Appearance;

    move-result-object v1

    move-object/from16 v0, p0

    iput-object v1, v0, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->mDepthOfFieldAppearance:Lcom/mediatek/j3m/Appearance;

    .line 523
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->mDepthOfFieldAppearance:Lcom/mediatek/j3m/Appearance;

    const-string v4, "M_SHARP_TEXTURE"

    invoke-interface {v1, v4, v13}, Lcom/mediatek/j3m/Appearance;->setTexture2D(Ljava/lang/String;Lcom/mediatek/j3m/Texture2D;)V

    .line 524
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->mDepthOfFieldAppearance:Lcom/mediatek/j3m/Appearance;

    const-string v4, "M_BLURRED_TEXTURE"

    iget-object v5, v14, Lcom/mediatek/ngin3d/j3m/LayerPresentation$PostProcessStage;->texture:Lcom/mediatek/j3m/Texture2D;

    invoke-interface {v1, v4, v5}, Lcom/mediatek/j3m/Appearance;->setTexture2D(Ljava/lang/String;Lcom/mediatek/j3m/Texture2D;)V

    .line 525
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->mDepthOfFieldAppearance:Lcom/mediatek/j3m/Appearance;

    const-string v4, "M_DEPTH_TEXTURE"

    invoke-interface {v1, v4, v8}, Lcom/mediatek/j3m/Appearance;->setTexture2D(Ljava/lang/String;Lcom/mediatek/j3m/Texture2D;)V

    .line 527
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->mDepthOfFieldAppearance:Lcom/mediatek/j3m/Appearance;

    .line 528
    const/4 v4, 0x4

    .line 529
    const/16 v5, 0xe

    .line 530
    const/16 v6, 0x9

    .line 531
    const/16 v16, 0x4

    .line 527
    move/from16 v0, v16

    invoke-interface {v1, v4, v5, v6, v0}, Lcom/mediatek/j3m/Appearance;->setBlendFactors(IIII)V

    .line 533
    invoke-virtual/range {p0 .. p0}, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->getEngine()Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->getJ3m()Lcom/mediatek/j3m/J3m;

    move-result-object v1

    .line 534
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->mRenderer:Lcom/mediatek/j3m/Renderer;

    const/4 v5, 0x0

    .line 533
    invoke-interface {v1, v4, v11, v5}, Lcom/mediatek/j3m/J3m;->createRenderBlock(Lcom/mediatek/j3m/Renderer;Lcom/mediatek/j3m/SceneNode;Lcom/mediatek/j3m/Camera;)Lcom/mediatek/j3m/RenderBlock;

    move-result-object v7

    .line 535
    .local v7, "depthOfFieldBlock":Lcom/mediatek/j3m/RenderBlock;
    const/4 v1, 0x0

    invoke-interface {v7, v1}, Lcom/mediatek/j3m/RenderBlock;->setColourClear(Z)V

    .line 537
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->mDepthOfFieldGroup:Lcom/mediatek/j3m/RenderBlockGroup;

    invoke-interface {v1, v7}, Lcom/mediatek/j3m/RenderBlockGroup;->addBlock(Lcom/mediatek/j3m/RenderBlockBase;)V

    .line 539
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->mRenderBlockGroup:Lcom/mediatek/j3m/RenderBlockGroup;

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->mDepthOfFieldGroup:Lcom/mediatek/j3m/RenderBlockGroup;

    invoke-interface {v1, v4}, Lcom/mediatek/j3m/RenderBlockGroup;->addBlock(Lcom/mediatek/j3m/RenderBlockBase;)V

    .line 540
    return-void
.end method

.method private initMotionBlurEffect()V
    .locals 14

    .prologue
    .line 556
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->getEngine()Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->getJ3m()Lcom/mediatek/j3m/J3m;

    move-result-object v0

    invoke-interface {v0}, Lcom/mediatek/j3m/J3m;->createRenderBlockGroup()Lcom/mediatek/j3m/RenderBlockGroup;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->mMotionBlurGroup:Lcom/mediatek/j3m/RenderBlockGroup;

    .line 558
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->getEngine()Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->getWidth()I

    move-result v1

    .line 559
    .local v1, "width":I
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->getEngine()Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->getHeight()I

    move-result v2

    .line 566
    .local v2, "height":I
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->getEngine()Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->getAssetPool()Lcom/mediatek/j3m/AssetPool;

    move-result-object v0

    .line 567
    const/4 v3, 0x0

    const/4 v4, 0x0

    .line 568
    mul-int v5, v1, v2

    mul-int/lit8 v5, v5, 0x4

    new-array v5, v5, [B

    .line 566
    invoke-interface/range {v0 .. v5}, Lcom/mediatek/j3m/AssetPool;->createTexture2D(IIII[B)Lcom/mediatek/j3m/Texture2D;

    move-result-object v9

    .line 569
    .local v9, "sharpTexture":Lcom/mediatek/j3m/Texture2D;
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->getEngine()Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->getJ3m()Lcom/mediatek/j3m/J3m;

    move-result-object v0

    .line 570
    const/4 v3, 0x0

    const/4 v4, 0x1

    const/4 v5, 0x0

    .line 569
    invoke-interface {v0, v9, v3, v4, v5}, Lcom/mediatek/j3m/J3m;->createRenderTarget(Lcom/mediatek/j3m/Texture2D;Lcom/mediatek/j3m/Texture2D;ZZ)Lcom/mediatek/j3m/RenderTarget;

    move-result-object v8

    .line 571
    .local v8, "sharpTarget":Lcom/mediatek/j3m/RenderTarget;
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->mRenderBlock:Lcom/mediatek/j3m/RenderBlock;

    invoke-interface {v0, v8}, Lcom/mediatek/j3m/RenderBlock;->setRenderTarget(Lcom/mediatek/j3m/RenderTarget;)V

    .line 572
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->mRenderBlock:Lcom/mediatek/j3m/RenderBlock;

    const/4 v3, 0x1

    invoke-interface {v0, v3}, Lcom/mediatek/j3m/RenderBlock;->setColourClear(Z)V

    .line 573
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->mRenderBlock:Lcom/mediatek/j3m/RenderBlock;

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v13, 0x0

    invoke-interface {v0, v3, v4, v5, v13}, Lcom/mediatek/j3m/RenderBlock;->setBackgroundColour(FFFF)V

    .line 578
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->getEngine()Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->getAssetPool()Lcom/mediatek/j3m/AssetPool;

    move-result-object v0

    .line 579
    const/4 v3, 0x0

    const/4 v4, 0x0

    .line 580
    mul-int v5, v1, v2

    mul-int/lit8 v5, v5, 0x4

    new-array v5, v5, [B

    .line 578
    invoke-interface/range {v0 .. v5}, Lcom/mediatek/j3m/AssetPool;->createTexture2D(IIII[B)Lcom/mediatek/j3m/Texture2D;

    move-result-object v12

    .line 582
    .local v12, "velocityTexture":Lcom/mediatek/j3m/Texture2D;
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->getEngine()Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->getJ3m()Lcom/mediatek/j3m/J3m;

    move-result-object v0

    .line 583
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->getEngine()Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;

    move-result-object v3

    invoke-virtual {v3}, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->getRenderContext()Lcom/mediatek/j3m/RenderContext;

    move-result-object v3

    invoke-virtual {p0}, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->getEngine()Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;

    move-result-object v4

    invoke-virtual {v4}, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->getAssetPool()Lcom/mediatek/j3m/AssetPool;

    move-result-object v4

    .line 582
    invoke-interface {v0, v3, v4}, Lcom/mediatek/j3m/J3m;->createMotionBlurRenderer(Lcom/mediatek/j3m/RenderContext;Lcom/mediatek/j3m/AssetPool;)Lcom/mediatek/j3m/Renderer;

    move-result-object v0

    .line 581
    iput-object v0, p0, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->mMotionBlurRenderer:Lcom/mediatek/j3m/Renderer;

    .line 584
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->getEngine()Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->getJ3m()Lcom/mediatek/j3m/J3m;

    move-result-object v0

    .line 585
    iget-object v3, p0, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->mMotionBlurRenderer:Lcom/mediatek/j3m/Renderer;

    invoke-virtual {p0}, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->getRootSceneNode()Lcom/mediatek/j3m/SceneNode;

    move-result-object v4

    iget-object v5, p0, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->mCamera:Lcom/mediatek/j3m/Camera;

    .line 584
    invoke-interface {v0, v3, v4, v5}, Lcom/mediatek/j3m/J3m;->createRenderBlock(Lcom/mediatek/j3m/Renderer;Lcom/mediatek/j3m/SceneNode;Lcom/mediatek/j3m/Camera;)Lcom/mediatek/j3m/RenderBlock;

    move-result-object v10

    .line 586
    .local v10, "velocityBlock":Lcom/mediatek/j3m/RenderBlock;
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->getEngine()Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->getJ3m()Lcom/mediatek/j3m/J3m;

    move-result-object v0

    .line 587
    const/4 v3, 0x0

    const/4 v4, 0x1

    const/4 v5, 0x0

    .line 586
    invoke-interface {v0, v12, v3, v4, v5}, Lcom/mediatek/j3m/J3m;->createRenderTarget(Lcom/mediatek/j3m/Texture2D;Lcom/mediatek/j3m/Texture2D;ZZ)Lcom/mediatek/j3m/RenderTarget;

    move-result-object v11

    .line 588
    .local v11, "velocityTarget":Lcom/mediatek/j3m/RenderTarget;
    invoke-interface {v10, v11}, Lcom/mediatek/j3m/RenderBlock;->setRenderTarget(Lcom/mediatek/j3m/RenderTarget;)V

    .line 589
    const/4 v0, 0x1

    invoke-interface {v10, v0}, Lcom/mediatek/j3m/RenderBlock;->setColourClear(Z)V

    .line 590
    const/high16 v0, 0x3f000000    # 0.5f

    const/high16 v3, 0x3f000000    # 0.5f

    const/4 v4, 0x0

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-interface {v10, v0, v3, v4, v5}, Lcom/mediatek/j3m/RenderBlock;->setBackgroundColour(FFFF)V

    .line 592
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->mMotionBlurGroup:Lcom/mediatek/j3m/RenderBlockGroup;

    invoke-interface {v0, v10}, Lcom/mediatek/j3m/RenderBlockGroup;->addBlock(Lcom/mediatek/j3m/RenderBlockBase;)V

    .line 598
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->getEngine()Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->getAssetPool()Lcom/mediatek/j3m/AssetPool;

    move-result-object v0

    invoke-interface {v0}, Lcom/mediatek/j3m/AssetPool;->createSquare()Lcom/mediatek/j3m/Solid;

    move-result-object v7

    .line 599
    .local v7, "quad":Lcom/mediatek/j3m/Solid;
    invoke-interface {v7}, Lcom/mediatek/j3m/Solid;->getAppearance()Lcom/mediatek/j3m/Appearance;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->mMotionBlurAppearance:Lcom/mediatek/j3m/Appearance;

    .line 600
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->mMotionBlurAppearance:Lcom/mediatek/j3m/Appearance;

    .line 601
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->getEngine()Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;

    move-result-object v3

    invoke-virtual {v3}, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->getAssetPool()Lcom/mediatek/j3m/AssetPool;

    move-result-object v3

    const-string v4, "a3m#motionblur.sp$HQMB"

    invoke-interface {v3, v4}, Lcom/mediatek/j3m/AssetPool;->getShaderProgram(Ljava/lang/String;)Lcom/mediatek/j3m/ShaderProgram;

    move-result-object v3

    .line 600
    invoke-interface {v0, v3}, Lcom/mediatek/j3m/Appearance;->setShaderProgram(Lcom/mediatek/j3m/ShaderProgram;)V

    .line 602
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->mMotionBlurAppearance:Lcom/mediatek/j3m/Appearance;

    const-string v3, "M_SHARP_TEXTURE"

    invoke-interface {v0, v3, v9}, Lcom/mediatek/j3m/Appearance;->setTexture2D(Ljava/lang/String;Lcom/mediatek/j3m/Texture2D;)V

    .line 603
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->mMotionBlurAppearance:Lcom/mediatek/j3m/Appearance;

    const-string v3, "M_VELOCITY_TEXTURE"

    invoke-interface {v0, v3, v12}, Lcom/mediatek/j3m/Appearance;->setTexture2D(Ljava/lang/String;Lcom/mediatek/j3m/Texture2D;)V

    .line 605
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->mMotionBlurAppearance:Lcom/mediatek/j3m/Appearance;

    .line 606
    const/4 v3, 0x4

    .line 607
    const/16 v4, 0xe

    .line 608
    const/16 v5, 0x9

    .line 609
    const/4 v13, 0x4

    .line 605
    invoke-interface {v0, v3, v4, v5, v13}, Lcom/mediatek/j3m/Appearance;->setBlendFactors(IIII)V

    .line 611
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->getEngine()Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->getJ3m()Lcom/mediatek/j3m/J3m;

    move-result-object v0

    .line 612
    iget-object v3, p0, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->mRenderer:Lcom/mediatek/j3m/Renderer;

    const/4 v4, 0x0

    .line 611
    invoke-interface {v0, v3, v7, v4}, Lcom/mediatek/j3m/J3m;->createRenderBlock(Lcom/mediatek/j3m/Renderer;Lcom/mediatek/j3m/SceneNode;Lcom/mediatek/j3m/Camera;)Lcom/mediatek/j3m/RenderBlock;

    move-result-object v6

    .line 613
    .local v6, "block":Lcom/mediatek/j3m/RenderBlock;
    const/4 v0, 0x0

    invoke-interface {v6, v0}, Lcom/mediatek/j3m/RenderBlock;->setColourClear(Z)V

    .line 615
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->mMotionBlurGroup:Lcom/mediatek/j3m/RenderBlockGroup;

    invoke-interface {v0, v6}, Lcom/mediatek/j3m/RenderBlockGroup;->addBlock(Lcom/mediatek/j3m/RenderBlockBase;)V

    .line 617
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->mRenderBlockGroup:Lcom/mediatek/j3m/RenderBlockGroup;

    iget-object v3, p0, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->mMotionBlurGroup:Lcom/mediatek/j3m/RenderBlockGroup;

    invoke-interface {v0, v3}, Lcom/mediatek/j3m/RenderBlockGroup;->addBlock(Lcom/mediatek/j3m/RenderBlockBase;)V

    .line 618
    return-void
.end method

.method private setDepthOfFieldParams()V
    .locals 7

    .prologue
    .line 543
    iget-object v2, p0, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->mDepthOfFieldAppearance:Lcom/mediatek/j3m/Appearance;

    if-eqz v2, :cond_0

    .line 544
    iget-object v2, p0, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->mDepthOfFieldAppearance:Lcom/mediatek/j3m/Appearance;

    const-string v3, "M_FOCUS_DISTANCE"

    iget v4, p0, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->mFocusDistance:F

    invoke-interface {v2, v3, v4}, Lcom/mediatek/j3m/Appearance;->setFloat(Ljava/lang/String;F)V

    .line 545
    iget-object v2, p0, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->mDepthOfFieldAppearance:Lcom/mediatek/j3m/Appearance;

    const-string v3, "M_FOCUS_RANGE_RECIPROCAL"

    .line 546
    const/high16 v4, 0x40000000    # 2.0f

    iget v5, p0, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->mFocusRange:F

    const v6, 0x3a83126f    # 0.001f

    invoke-static {v5, v6}, Ljava/lang/Math;->max(FF)F

    move-result v5

    div-float/2addr v4, v5

    .line 545
    invoke-interface {v2, v3, v4}, Lcom/mediatek/j3m/Appearance;->setFloat(Ljava/lang/String;F)V

    .line 547
    iget-object v2, p0, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->mCamera:Lcom/mediatek/j3m/Camera;

    invoke-interface {v2}, Lcom/mediatek/j3m/Camera;->getNear()F

    move-result v1

    .line 548
    .local v1, "near":F
    iget-object v2, p0, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->mCamera:Lcom/mediatek/j3m/Camera;

    invoke-interface {v2}, Lcom/mediatek/j3m/Camera;->getFar()F

    move-result v0

    .line 549
    .local v0, "far":F
    iget-object v2, p0, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->mDepthOfFieldAppearance:Lcom/mediatek/j3m/Appearance;

    const-string v3, "M_NEAR_X_FAR"

    mul-float v4, v1, v0

    invoke-interface {v2, v3, v4}, Lcom/mediatek/j3m/Appearance;->setFloat(Ljava/lang/String;F)V

    .line 550
    iget-object v2, p0, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->mDepthOfFieldAppearance:Lcom/mediatek/j3m/Appearance;

    const-string v3, "M_FAR"

    invoke-interface {v2, v3, v0}, Lcom/mediatek/j3m/Appearance;->setFloat(Ljava/lang/String;F)V

    .line 551
    iget-object v2, p0, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->mDepthOfFieldAppearance:Lcom/mediatek/j3m/Appearance;

    const-string v3, "M_NEAR_MINUS_FAR"

    sub-float v4, v1, v0

    invoke-interface {v2, v3, v4}, Lcom/mediatek/j3m/Appearance;->setFloat(Ljava/lang/String;F)V

    .line 553
    .end local v0    # "far":F
    .end local v1    # "near":F
    :cond_0
    return-void
.end method

.method private setMotionBlurParams()V
    .locals 3

    .prologue
    .line 621
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->mMotionBlurRenderer:Lcom/mediatek/j3m/Renderer;

    if-eqz v0, :cond_0

    .line 622
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->mMotionBlurRenderer:Lcom/mediatek/j3m/Renderer;

    const-string v1, "MOTION_BLUR_FACTOR"

    iget v2, p0, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->mMotionBlurFactor:F

    invoke-interface {v0, v1, v2}, Lcom/mediatek/j3m/Renderer;->setProperty(Ljava/lang/String;F)V

    .line 624
    :cond_0
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->mMotionBlurAppearance:Lcom/mediatek/j3m/Appearance;

    if-eqz v0, :cond_1

    .line 625
    iget v0, p0, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->mMotionBlurQuality:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_2

    .line 626
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->mMotionBlurAppearance:Lcom/mediatek/j3m/Appearance;

    .line 627
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->getEngine()Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->getAssetPool()Lcom/mediatek/j3m/AssetPool;

    move-result-object v1

    const-string v2, "a3m#motionblur.sp$HQMB"

    invoke-interface {v1, v2}, Lcom/mediatek/j3m/AssetPool;->getShaderProgram(Ljava/lang/String;)Lcom/mediatek/j3m/ShaderProgram;

    move-result-object v1

    .line 626
    invoke-interface {v0, v1}, Lcom/mediatek/j3m/Appearance;->setShaderProgram(Lcom/mediatek/j3m/ShaderProgram;)V

    .line 633
    :cond_1
    :goto_0
    return-void

    .line 629
    :cond_2
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->mMotionBlurAppearance:Lcom/mediatek/j3m/Appearance;

    .line 630
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->getEngine()Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->getAssetPool()Lcom/mediatek/j3m/AssetPool;

    move-result-object v1

    const-string v2, "a3m#motionblur.sp"

    invoke-interface {v1, v2}, Lcom/mediatek/j3m/AssetPool;->getShaderProgram(Ljava/lang/String;)Lcom/mediatek/j3m/ShaderProgram;

    move-result-object v1

    .line 629
    invoke-interface {v0, v1}, Lcom/mediatek/j3m/Appearance;->setShaderProgram(Lcom/mediatek/j3m/ShaderProgram;)V

    goto :goto_0
.end method


# virtual methods
.method public enableDepthOfField(Z)V
    .locals 4
    .param p1, "enable"    # Z

    .prologue
    const/4 v1, 0x0

    const/4 v3, 0x0

    const/4 v2, 0x0

    .line 349
    if-eqz p1, :cond_1

    .line 350
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->mDepthOfFieldGroup:Lcom/mediatek/j3m/RenderBlockGroup;

    if-nez v0, :cond_0

    .line 351
    invoke-virtual {p0, v1}, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->enableMotionBlur(Z)V

    .line 352
    invoke-direct {p0}, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->initDepthOfFieldEffect()V

    .line 353
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->mRenderBlock:Lcom/mediatek/j3m/RenderBlock;

    const/4 v1, 0x1

    invoke-interface {v0, v1}, Lcom/mediatek/j3m/RenderBlock;->setColourClear(Z)V

    .line 354
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->mRenderBlock:Lcom/mediatek/j3m/RenderBlock;

    invoke-interface {v0, v2, v2, v2, v2}, Lcom/mediatek/j3m/RenderBlock;->setBackgroundColour(FFFF)V

    .line 355
    invoke-direct {p0}, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->setDepthOfFieldParams()V

    .line 366
    :cond_0
    :goto_0
    return-void

    .line 358
    :cond_1
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->mDepthOfFieldGroup:Lcom/mediatek/j3m/RenderBlockGroup;

    if-eqz v0, :cond_0

    .line 359
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->mRenderBlock:Lcom/mediatek/j3m/RenderBlock;

    invoke-interface {v0, v3}, Lcom/mediatek/j3m/RenderBlock;->setRenderTarget(Lcom/mediatek/j3m/RenderTarget;)V

    .line 360
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->mRenderBlock:Lcom/mediatek/j3m/RenderBlock;

    invoke-interface {v0, v1}, Lcom/mediatek/j3m/RenderBlock;->setColourClear(Z)V

    .line 361
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->mRenderBlockGroup:Lcom/mediatek/j3m/RenderBlockGroup;

    iget-object v1, p0, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->mDepthOfFieldGroup:Lcom/mediatek/j3m/RenderBlockGroup;

    invoke-interface {v0, v1}, Lcom/mediatek/j3m/RenderBlockGroup;->removeBlock(Lcom/mediatek/j3m/RenderBlockBase;)V

    .line 362
    iput-object v3, p0, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->mDepthOfFieldGroup:Lcom/mediatek/j3m/RenderBlockGroup;

    .line 363
    iput-object v3, p0, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->mDepthOfFieldAppearance:Lcom/mediatek/j3m/Appearance;

    goto :goto_0
.end method

.method public enableMotionBlur(Z)V
    .locals 3
    .param p1, "enable"    # Z

    .prologue
    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 374
    if-eqz p1, :cond_1

    .line 375
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->mMotionBlurGroup:Lcom/mediatek/j3m/RenderBlockGroup;

    if-nez v0, :cond_0

    .line 376
    invoke-virtual {p0, v1}, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->enableDepthOfField(Z)V

    .line 377
    invoke-direct {p0}, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->initMotionBlurEffect()V

    .line 378
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->mRenderBlock:Lcom/mediatek/j3m/RenderBlock;

    const/4 v1, 0x1

    invoke-interface {v0, v1}, Lcom/mediatek/j3m/RenderBlock;->setColourClear(Z)V

    .line 379
    invoke-direct {p0}, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->setMotionBlurParams()V

    .line 391
    :cond_0
    :goto_0
    return-void

    .line 382
    :cond_1
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->mMotionBlurGroup:Lcom/mediatek/j3m/RenderBlockGroup;

    if-eqz v0, :cond_0

    .line 383
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->mRenderBlock:Lcom/mediatek/j3m/RenderBlock;

    invoke-interface {v0, v2}, Lcom/mediatek/j3m/RenderBlock;->setRenderTarget(Lcom/mediatek/j3m/RenderTarget;)V

    .line 384
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->mRenderBlock:Lcom/mediatek/j3m/RenderBlock;

    invoke-interface {v0, v1}, Lcom/mediatek/j3m/RenderBlock;->setColourClear(Z)V

    .line 385
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->mRenderBlockGroup:Lcom/mediatek/j3m/RenderBlockGroup;

    iget-object v1, p0, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->mMotionBlurGroup:Lcom/mediatek/j3m/RenderBlockGroup;

    invoke-interface {v0, v1}, Lcom/mediatek/j3m/RenderBlockGroup;->removeBlock(Lcom/mediatek/j3m/RenderBlockBase;)V

    .line 386
    iput-object v2, p0, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->mMotionBlurGroup:Lcom/mediatek/j3m/RenderBlockGroup;

    .line 387
    iput-object v2, p0, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->mMotionBlurRenderer:Lcom/mediatek/j3m/Renderer;

    .line 388
    iput-object v2, p0, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->mMotionBlurAppearance:Lcom/mediatek/j3m/Appearance;

    goto :goto_0
.end method

.method public getCamera()Lcom/mediatek/j3m/Camera;
    .locals 1

    .prologue
    .line 133
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->mCamera:Lcom/mediatek/j3m/Camera;

    return-object v0
.end method

.method public getGloCameraNames()[Ljava/lang/String;
    .locals 3

    .prologue
    .line 261
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 262
    .local v0, "names":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->getRootSceneNode()Lcom/mediatek/j3m/SceneNode;

    move-result-object v2

    invoke-direct {p0, v0, v2}, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->compileGloCameraNames(Ljava/util/List;Lcom/mediatek/j3m/SceneNode;)V

    .line 263
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    new-array v1, v2, [Ljava/lang/String;

    .line 264
    .local v1, "namesArray":[Ljava/lang/String;
    invoke-interface {v0, v1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 265
    return-object v1
.end method

.method public getRenderBlock()Lcom/mediatek/j3m/RenderBlockBase;
    .locals 1

    .prologue
    .line 129
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->mRenderBlockGroup:Lcom/mediatek/j3m/RenderBlockGroup;

    return-object v0
.end method

.method public onInitialize()V
    .locals 4

    .prologue
    .line 105
    invoke-super {p0}, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->onInitialize()V

    .line 106
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->getRootSceneNode()Lcom/mediatek/j3m/SceneNode;

    move-result-object v0

    invoke-virtual {p0}, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->getEngine()Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->getRenderBlockParent()Lcom/mediatek/j3m/SceneNode;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/mediatek/j3m/SceneNode;->setParent(Lcom/mediatek/j3m/SceneNode;)V

    .line 108
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->getEngine()Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->getJ3m()Lcom/mediatek/j3m/J3m;

    move-result-object v0

    invoke-interface {v0}, Lcom/mediatek/j3m/J3m;->createCamera()Lcom/mediatek/j3m/Camera;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->mCamera:Lcom/mediatek/j3m/Camera;

    .line 109
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->getEngine()Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->getJ3m()Lcom/mediatek/j3m/J3m;

    move-result-object v0

    invoke-interface {v0}, Lcom/mediatek/j3m/J3m;->createRenderBlockGroup()Lcom/mediatek/j3m/RenderBlockGroup;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->mRenderBlockGroup:Lcom/mediatek/j3m/RenderBlockGroup;

    .line 110
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->getEngine()Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->getJ3m()Lcom/mediatek/j3m/J3m;

    move-result-object v0

    .line 111
    iget-object v1, p0, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->mRenderer:Lcom/mediatek/j3m/Renderer;

    invoke-virtual {p0}, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->getRootSceneNode()Lcom/mediatek/j3m/SceneNode;

    move-result-object v2

    iget-object v3, p0, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->mCamera:Lcom/mediatek/j3m/Camera;

    .line 110
    invoke-interface {v0, v1, v2, v3}, Lcom/mediatek/j3m/J3m;->createRenderBlock(Lcom/mediatek/j3m/Renderer;Lcom/mediatek/j3m/SceneNode;Lcom/mediatek/j3m/Camera;)Lcom/mediatek/j3m/RenderBlock;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->mRenderBlock:Lcom/mediatek/j3m/RenderBlock;

    .line 112
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->mRenderBlockGroup:Lcom/mediatek/j3m/RenderBlockGroup;

    iget-object v1, p0, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->mRenderBlock:Lcom/mediatek/j3m/RenderBlock;

    invoke-interface {v0, v1}, Lcom/mediatek/j3m/RenderBlockGroup;->addBlock(Lcom/mediatek/j3m/RenderBlockBase;)V

    .line 113
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->mRenderBlock:Lcom/mediatek/j3m/RenderBlock;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Lcom/mediatek/j3m/RenderBlock;->setColourClear(Z)V

    .line 114
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->mRenderBlock:Lcom/mediatek/j3m/RenderBlock;

    const/4 v1, 0x1

    invoke-interface {v0, v1}, Lcom/mediatek/j3m/RenderBlock;->setDepthClear(Z)V

    .line 115
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->mRenderBlock:Lcom/mediatek/j3m/RenderBlock;

    invoke-virtual {p0}, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->getEngine()Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->getRenderFlags()Lcom/mediatek/ngin3d/j3m/RenderFlags;

    move-result-object v1

    iget-object v1, v1, Lcom/mediatek/ngin3d/j3m/RenderFlags;->VISIBLE:Lcom/mediatek/j3m/FlagMask;

    .line 116
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->getEngine()Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;

    move-result-object v2

    invoke-virtual {v2}, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->getRenderFlags()Lcom/mediatek/ngin3d/j3m/RenderFlags;

    move-result-object v2

    iget-object v2, v2, Lcom/mediatek/ngin3d/j3m/RenderFlags;->VISIBLE:Lcom/mediatek/j3m/FlagMask;

    .line 115
    invoke-interface {v0, v1, v2}, Lcom/mediatek/j3m/RenderBlock;->setRenderFlags(Lcom/mediatek/j3m/FlagMask;Lcom/mediatek/j3m/FlagMask;)V

    .line 117
    return-void
.end method

.method public onUninitialize()V
    .locals 1

    .prologue
    const/4 v0, 0x0

    .line 121
    iput-object v0, p0, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->mCamera:Lcom/mediatek/j3m/Camera;

    .line 122
    iput-object v0, p0, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->mRenderBlockGroup:Lcom/mediatek/j3m/RenderBlockGroup;

    .line 123
    iput-object v0, p0, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->mRenderBlock:Lcom/mediatek/j3m/RenderBlock;

    .line 125
    invoke-super {p0}, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->onUninitialize()V

    .line 126
    return-void
.end method

.method public setCameraFar(F)V
    .locals 1
    .param p1, "far"    # F

    .prologue
    .line 201
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->mCamera:Lcom/mediatek/j3m/Camera;

    invoke-interface {v0, p1}, Lcom/mediatek/j3m/Camera;->setFar(F)V

    .line 202
    invoke-direct {p0}, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->setDepthOfFieldParams()V

    .line 203
    return-void
.end method

.method public setCameraFov(F)V
    .locals 2
    .param p1, "fov"    # F

    .prologue
    .line 167
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->mCamera:Lcom/mediatek/j3m/Camera;

    const/4 v1, 0x1

    invoke-interface {v0, v1, p1}, Lcom/mediatek/j3m/Camera;->setFov(IF)V

    .line 168
    return-void
.end method

.method public setCameraNear(F)V
    .locals 1
    .param p1, "near"    # F

    .prologue
    .line 191
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->mCamera:Lcom/mediatek/j3m/Camera;

    invoke-interface {v0, p1}, Lcom/mediatek/j3m/Camera;->setNear(F)V

    .line 192
    invoke-direct {p0}, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->setDepthOfFieldParams()V

    .line 193
    return-void
.end method

.method public setCameraPosition(Lcom/mediatek/ngin3d/Point;)V
    .locals 4
    .param p1, "pos"    # Lcom/mediatek/ngin3d/Point;

    .prologue
    .line 142
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->mCamera:Lcom/mediatek/j3m/Camera;

    iget v1, p1, Lcom/mediatek/ngin3d/Point;->x:F

    iget v2, p1, Lcom/mediatek/ngin3d/Point;->y:F

    iget v3, p1, Lcom/mediatek/ngin3d/Point;->z:F

    invoke-interface {v0, v1, v2, v3}, Lcom/mediatek/j3m/Camera;->setPosition(FFF)V

    .line 143
    return-void
.end method

.method public setCameraRotation(Lcom/mediatek/ngin3d/Rotation;)V
    .locals 6
    .param p1, "rot"    # Lcom/mediatek/ngin3d/Rotation;

    .prologue
    .line 151
    invoke-virtual {p1}, Lcom/mediatek/ngin3d/Rotation;->getQuaternion()Lcom/mediatek/ngin3d/Quaternion;

    move-result-object v0

    .line 152
    .local v0, "q":Lcom/mediatek/ngin3d/Quaternion;
    iget-object v1, p0, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->mCamera:Lcom/mediatek/j3m/Camera;

    invoke-virtual {v0}, Lcom/mediatek/ngin3d/Quaternion;->getQ0()F

    move-result v2

    invoke-virtual {v0}, Lcom/mediatek/ngin3d/Quaternion;->getQ1()F

    move-result v3

    invoke-virtual {v0}, Lcom/mediatek/ngin3d/Quaternion;->getQ2()F

    move-result v4

    invoke-virtual {v0}, Lcom/mediatek/ngin3d/Quaternion;->getQ3()F

    move-result v5

    invoke-interface {v1, v2, v3, v4, v5}, Lcom/mediatek/j3m/Camera;->setRotation(FFFF)V

    .line 153
    return-void
.end method

.method public setCameraWidth(F)V
    .locals 1
    .param p1, "width"    # F

    .prologue
    .line 225
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->mCamera:Lcom/mediatek/j3m/Camera;

    invoke-interface {v0, p1}, Lcom/mediatek/j3m/Camera;->setWidth(F)V

    .line 226
    return-void
.end method

.method public setClipDistances(FF)V
    .locals 1
    .param p1, "near"    # F
    .param p2, "far"    # F

    .prologue
    .line 180
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->mCamera:Lcom/mediatek/j3m/Camera;

    invoke-interface {v0, p1}, Lcom/mediatek/j3m/Camera;->setNear(F)V

    .line 181
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->mCamera:Lcom/mediatek/j3m/Camera;

    invoke-interface {v0, p2}, Lcom/mediatek/j3m/Camera;->setFar(F)V

    .line 182
    invoke-direct {p0}, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->setDepthOfFieldParams()V

    .line 183
    return-void
.end method

.method public setDepthClear(Z)V
    .locals 1
    .param p1, "clear"    # Z

    .prologue
    .line 253
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->mRenderBlock:Lcom/mediatek/j3m/RenderBlock;

    invoke-interface {v0, p1}, Lcom/mediatek/j3m/RenderBlock;->setDepthClear(Z)V

    .line 254
    return-void
.end method

.method public setFocusBlurFactor(F)V
    .locals 2
    .param p1, "blurFactor"    # F

    .prologue
    .line 334
    const/high16 v0, 0x41800000    # 16.0f

    invoke-static {p1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const/high16 v1, 0x40000000    # 2.0f

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iput v0, p0, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->mBlurFactor:F

    .line 337
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->mDepthOfFieldGroup:Lcom/mediatek/j3m/RenderBlockGroup;

    if-eqz v0, :cond_0

    .line 338
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->enableDepthOfField(Z)V

    .line 339
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->enableDepthOfField(Z)V

    .line 341
    :cond_0
    return-void
.end method

.method public setFocusDistance(F)V
    .locals 0
    .param p1, "focusDistance"    # F

    .prologue
    .line 302
    iput p1, p0, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->mFocusDistance:F

    .line 303
    invoke-direct {p0}, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->setDepthOfFieldParams()V

    .line 304
    return-void
.end method

.method public setFocusRange(F)V
    .locals 0
    .param p1, "focusRange"    # F

    .prologue
    .line 312
    iput p1, p0, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->mFocusRange:F

    .line 313
    invoke-direct {p0}, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->setDepthOfFieldParams()V

    .line 314
    return-void
.end method

.method public setMotionBlurFactor(F)V
    .locals 0
    .param p1, "blurFactor"    # F

    .prologue
    .line 405
    iput p1, p0, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->mMotionBlurFactor:F

    .line 406
    invoke-direct {p0}, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->setMotionBlurParams()V

    .line 407
    return-void
.end method

.method public setMotionBlurQuality(I)V
    .locals 0
    .param p1, "quality"    # I

    .prologue
    .line 419
    iput p1, p0, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->mMotionBlurQuality:I

    .line 420
    invoke-direct {p0}, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->setMotionBlurParams()V

    .line 421
    return-void
.end method

.method public setProjectionMode(I)V
    .locals 1
    .param p1, "mode"    # I

    .prologue
    .line 211
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->mCamera:Lcom/mediatek/j3m/Camera;

    invoke-interface {v0, p1}, Lcom/mediatek/j3m/Camera;->setProjectionType(I)V

    .line 212
    return-void
.end method

.method public setRenderTarget(Lcom/mediatek/ngin3d/presentation/ImageDisplay;)V
    .locals 2
    .param p1, "imageDisplay"    # Lcom/mediatek/ngin3d/presentation/ImageDisplay;

    .prologue
    .line 292
    move-object v0, p1

    check-cast v0, Lcom/mediatek/ngin3d/j3m/PlanePresentation;

    .line 293
    .local v0, "pp":Lcom/mediatek/ngin3d/j3m/PlanePresentation;
    iget-object v1, p0, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->mRenderBlock:Lcom/mediatek/j3m/RenderBlock;

    invoke-virtual {v0, v1}, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->attachToRenderBlock(Lcom/mediatek/j3m/RenderBlock;)V

    .line 294
    return-void
.end method

.method public setViewport(FFFF)V
    .locals 1
    .param p1, "left"    # F
    .param p2, "bottom"    # F
    .param p3, "width"    # F
    .param p4, "height"    # F

    .prologue
    .line 433
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->mRenderBlock:Lcom/mediatek/j3m/RenderBlock;

    invoke-interface {v0, p1, p2, p3, p4}, Lcom/mediatek/j3m/RenderBlock;->setViewport(FFFF)V

    .line 434
    return-void
.end method

.method public useNamedCamera(Ljava/lang/String;)V
    .locals 3
    .param p1, "name"    # Ljava/lang/String;

    .prologue
    .line 234
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 235
    iget-object v1, p0, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->mRenderBlock:Lcom/mediatek/j3m/RenderBlock;

    iget-object v2, p0, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->mCamera:Lcom/mediatek/j3m/Camera;

    invoke-interface {v1, v2}, Lcom/mediatek/j3m/RenderBlock;->setCamera(Lcom/mediatek/j3m/Camera;)V

    .line 243
    :cond_0
    :goto_0
    return-void

    .line 237
    :cond_1
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->getRootSceneNode()Lcom/mediatek/j3m/SceneNode;

    move-result-object v1

    invoke-interface {v1, p1}, Lcom/mediatek/j3m/SceneNode;->find(Ljava/lang/String;)Lcom/mediatek/j3m/SceneNode;

    move-result-object v0

    .line 239
    .local v0, "node":Lcom/mediatek/j3m/SceneNode;
    const-class v1, Lcom/mediatek/j3m/Camera;

    invoke-virtual {v1, v0}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 240
    iget-object v1, p0, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->mRenderBlock:Lcom/mediatek/j3m/RenderBlock;

    check-cast v0, Lcom/mediatek/j3m/Camera;

    .end local v0    # "node":Lcom/mediatek/j3m/SceneNode;
    invoke-interface {v1, v0}, Lcom/mediatek/j3m/RenderBlock;->setCamera(Lcom/mediatek/j3m/Camera;)V

    goto :goto_0
.end method
