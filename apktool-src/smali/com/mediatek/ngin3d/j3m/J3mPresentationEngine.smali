.class public Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;
.super Ljava/lang/Object;
.source "J3mPresentationEngine.java"

# interfaces
.implements Lcom/mediatek/ngin3d/presentation/PresentationEngine;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine$FpsLimiter;
    }
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z

.field private static final MINIMUM_A3M_VERSION:[I

.field private static final NANOSECS_PER_SECOND:I = 0x3b9aca00

.field private static final RENDER_LAYER_COUNT:I = 0x4

.field private static final STEREO_EYE_DIST_FACTOR:F = 30.0f

.field private static final TAG:Ljava/lang/String; = "J3mPresentationEngine"


# instance fields
.field private final mAnimationControllers:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set",
            "<",
            "Lcom/mediatek/j3m/AnimationController;",
            ">;"
        }
    .end annotation
.end field

.field private mAssetPool:Lcom/mediatek/j3m/AssetPool;

.field private mCamera:Lcom/mediatek/j3m/Camera;

.field private mCameraEyeSeparation:F

.field private mCameraFocalLength:F

.field private mCameraFov:F

.field private mCameraLookAt:Lcom/mediatek/ngin3d/Point;

.field private mCameraPos:Lcom/mediatek/ngin3d/Point;

.field private mCameraWidth:F

.field private mFPS:D

.field private mFpsLimiter:Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine$FpsLimiter;

.field private mFrameCount:I

.field private mFrameCountingStartTimeNs:J

.field private mHeight:I

.field private mHitTestRay:Lcom/mediatek/j3m/Ray;

.field private mIsReady:Z

.field private mJ3m:Lcom/mediatek/j3m/J3m;

.field private mLastTime:J

.field private mMaxFPS:I

.field private mProjectionMode:I

.field private mRenderBlockGroup:Lcom/mediatek/j3m/RenderBlockGroup;

.field private mRenderBlocks:[Lcom/mediatek/j3m/RenderBlock;

.field protected mRenderCallback:Lcom/mediatek/ngin3d/presentation/PresentationEngine$RenderCallback;

.field private mRenderContext:Lcom/mediatek/j3m/RenderContext;

.field private mRenderFlags:Lcom/mediatek/ngin3d/j3m/RenderFlags;

.field private mRenderer:Lcom/mediatek/j3m/Renderer;

.field private mRenderingPaused:Z

.field private mResources:Landroid/content/res/Resources;

.field private mRootNode:Lcom/mediatek/j3m/SceneNode;

.field private final mStage:Lcom/mediatek/ngin3d/Stage;

.field private final mTextureCache:Lcom/mediatek/ngin3d/j3m/TextureCache;

.field private mTimeOrigin:J

.field private mTrueRootNode:Lcom/mediatek/j3m/SceneNode;

.field private mWidth:I

.field private mZFar:F

.field private mZNear:F


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 88
    const-class v0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;

    invoke-virtual {v0}, Ljava/lang/Class;->desiredAssertionStatus()Z

    move-result v0

    if-nez v0, :cond_0

    move v0, v1

    :goto_0
    sput-boolean v0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->$assertionsDisabled:Z

    .line 92
    const/4 v0, 0x3

    new-array v0, v0, [I

    aput v1, v0, v2

    sput-object v0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->MINIMUM_A3M_VERSION:[I

    return-void

    :cond_0
    move v0, v2

    .line 88
    goto :goto_0
.end method

.method public constructor <init>(Lcom/mediatek/ngin3d/Stage;)V
    .locals 3
    .param p1, "stage"    # Lcom/mediatek/ngin3d/Stage;

    .prologue
    const/4 v2, 0x0

    .line 154
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 101
    const/4 v0, 0x4

    new-array v0, v0, [Lcom/mediatek/j3m/RenderBlock;

    iput-object v0, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mRenderBlocks:[Lcom/mediatek/j3m/RenderBlock;

    .line 110
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mAnimationControllers:Ljava/util/Set;

    .line 114
    new-instance v0, Lcom/mediatek/ngin3d/Point;

    invoke-direct {v0, v2, v2, v2}, Lcom/mediatek/ngin3d/Point;-><init>(FFF)V

    iput-object v0, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mCameraPos:Lcom/mediatek/ngin3d/Point;

    .line 115
    new-instance v0, Lcom/mediatek/ngin3d/Point;

    const/high16 v1, -0x40800000    # -1.0f

    invoke-direct {v0, v2, v2, v1}, Lcom/mediatek/ngin3d/Point;-><init>(FFF)V

    iput-object v0, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mCameraLookAt:Lcom/mediatek/ngin3d/Point;

    .line 116
    const/high16 v0, 0x42200000    # 40.0f

    iput v0, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mCameraFov:F

    .line 123
    const/4 v0, 0x2

    iput v0, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mProjectionMode:I

    .line 126
    const/high16 v0, 0x40000000    # 2.0f

    iput v0, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mZNear:F

    .line 127
    const v0, 0x453b8000    # 3000.0f

    iput v0, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mZFar:F

    .line 155
    iput-object p1, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mStage:Lcom/mediatek/ngin3d/Stage;

    .line 156
    new-instance v0, Lcom/mediatek/ngin3d/j3m/TextureCache;

    invoke-direct {v0, p0}, Lcom/mediatek/ngin3d/j3m/TextureCache;-><init>(Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;)V

    iput-object v0, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mTextureCache:Lcom/mediatek/ngin3d/j3m/TextureCache;

    .line 157
    return-void
.end method

.method static synthetic access$0(Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;)Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine$FpsLimiter;
    .locals 1

    .prologue
    .line 142
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mFpsLimiter:Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine$FpsLimiter;

    return-object v0
.end method

.method static synthetic access$1(Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;)I
    .locals 1

    .prologue
    .line 141
    iget v0, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mMaxFPS:I

    return v0
.end method

.method private applyProjection()V
    .locals 2

    .prologue
    .line 335
    iget v0, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mProjectionMode:I

    packed-switch v0, :pswitch_data_0

    .line 353
    :goto_0
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mCamera:Lcom/mediatek/j3m/Camera;

    iget v1, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mZNear:F

    invoke-interface {v0, v1}, Lcom/mediatek/j3m/Camera;->setNear(F)V

    .line 354
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mCamera:Lcom/mediatek/j3m/Camera;

    iget v1, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mZFar:F

    invoke-interface {v0, v1}, Lcom/mediatek/j3m/Camera;->setFar(F)V

    .line 355
    return-void

    .line 337
    :pswitch_0
    invoke-direct {p0}, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->setOrthographicProjection()V

    goto :goto_0

    .line 341
    :pswitch_1
    invoke-direct {p0}, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->setClassicPerspectiveProjection()V

    goto :goto_0

    .line 345
    :pswitch_2
    invoke-direct {p0}, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->setUiPerspectiveProjection()V

    goto :goto_0

    .line 335
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
        :pswitch_2
    .end packed-switch
.end method

.method private compileDebugCameraNames(Ljava/util/List;Lcom/mediatek/j3m/SceneNode;)V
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

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .prologue
    .line 572
    .local p1, "names":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-interface {p2}, Lcom/mediatek/j3m/SceneNode;->getChildCount()I

    move-result v1

    .line 573
    .local v1, "childCount":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    if-lt v2, v1, :cond_0

    .line 583
    return-void

    .line 574
    :cond_0
    invoke-interface {p2, v2}, Lcom/mediatek/j3m/SceneNode;->getChild(I)Lcom/mediatek/j3m/SceneNode;

    move-result-object v0

    .line 576
    .local v0, "child":Lcom/mediatek/j3m/SceneNode;
    invoke-interface {v0}, Lcom/mediatek/j3m/SceneNode;->getName()Ljava/lang/String;

    move-result-object v3

    .line 577
    .local v3, "name":Ljava/lang/String;
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_1

    const-class v4, Lcom/mediatek/j3m/Camera;

    invoke-virtual {v4, v0}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 578
    invoke-interface {p1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 581
    :cond_1
    invoke-direct {p0, p1, v0}, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->compileDebugCameraNames(Ljava/util/List;Lcom/mediatek/j3m/SceneNode;)V

    .line 573
    add-int/lit8 v2, v2, 0x1

    goto :goto_0
.end method

.method private setClassicPerspectiveProjection()V
    .locals 3

    .prologue
    .line 442
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mCamera:Lcom/mediatek/j3m/Camera;

    const/4 v1, 0x0

    iget v2, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mCameraFov:F

    invoke-interface {v0, v1, v2}, Lcom/mediatek/j3m/Camera;->setFov(IF)V

    .line 443
    return-void
.end method

.method private setOrthographicProjection()V
    .locals 3

    .prologue
    .line 400
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mCamera:Lcom/mediatek/j3m/Camera;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Lcom/mediatek/j3m/Camera;->setProjectionType(I)V

    .line 404
    iget-object v1, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mCamera:Lcom/mediatek/j3m/Camera;

    iget v0, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mCameraWidth:F

    const/4 v2, 0x0

    cmpl-float v0, v0, v2

    if-lez v0, :cond_0

    iget v0, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mCameraWidth:F

    :goto_0
    invoke-interface {v1, v0}, Lcom/mediatek/j3m/Camera;->setWidth(F)V

    .line 405
    return-void

    .line 404
    :cond_0
    iget v0, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mWidth:I

    int-to-float v0, v0

    goto :goto_0
.end method

.method private setUiPerspectiveProjection()V
    .locals 8

    .prologue
    .line 415
    iget-object v3, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mCamera:Lcom/mediatek/j3m/Camera;

    if-nez v3, :cond_0

    .line 416
    const-string v3, "J3mPresentationEngine"

    const-string v4, "No camera defined in setUiPerspectiveProjection"

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 435
    :goto_0
    return-void

    .line 421
    :cond_0
    iget v3, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mWidth:I

    int-to-float v2, v3

    .line 424
    .local v2, "smallerDim":F
    iget v3, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mWidth:I

    iget v4, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mHeight:I

    if-le v3, v4, :cond_1

    .line 425
    iget v3, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mHeight:I

    int-to-float v2, v3

    .line 428
    :cond_1
    iget-object v3, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mCameraPos:Lcom/mediatek/ngin3d/Point;

    iget v3, v3, Lcom/mediatek/ngin3d/Point;->z:F

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v0

    .line 430
    .local v0, "distToScreen":F
    const/high16 v3, 0x40000000    # 2.0f

    div-float v3, v2, v3

    .line 431
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v4

    .line 430
    div-float/2addr v3, v4

    float-to-double v4, v3

    invoke-static {v4, v5}, Ljava/lang/Math;->atan(D)D

    move-result-wide v4

    .line 431
    const-wide/high16 v6, 0x4000000000000000L    # 2.0

    .line 430
    mul-double/2addr v4, v6

    double-to-float v1, v4

    .line 433
    .local v1, "fov":F
    iget-object v3, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mCamera:Lcom/mediatek/j3m/Camera;

    const/4 v4, 0x1

    invoke-interface {v3, v4}, Lcom/mediatek/j3m/Camera;->setProjectionType(I)V

    .line 434
    iget-object v3, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mCamera:Lcom/mediatek/j3m/Camera;

    const/4 v4, 0x0

    invoke-interface {v3, v4, v1}, Lcom/mediatek/j3m/Camera;->setFov(IF)V

    goto :goto_0
.end method

.method private updateCamera()V
    .locals 15

    .prologue
    const/high16 v1, 0x40000000    # 2.0f

    .line 451
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mCamera:Lcom/mediatek/j3m/Camera;

    if-nez v0, :cond_0

    .line 452
    const-string v0, "J3mPresentationEngine"

    const-string v1, "No camera defined in updateCamera"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 507
    :goto_0
    return-void

    .line 456
    :cond_0
    const/4 v7, 0x0

    .line 457
    .local v7, "cameraPositionX":F
    const/4 v8, 0x0

    .line 458
    .local v8, "cameraPositionY":F
    const/4 v9, 0x0

    .line 459
    .local v9, "cameraPositionZ":F
    const/4 v12, 0x0

    .line 460
    .local v12, "targetPositionX":F
    const/4 v13, 0x0

    .line 461
    .local v13, "targetPositionY":F
    const/4 v14, 0x0

    .line 462
    .local v14, "targetPositionZ":F
    const/4 v4, 0x0

    .line 463
    .local v4, "cameraUpX":F
    const/high16 v5, 0x3f800000    # 1.0f

    .line 464
    .local v5, "cameraUpY":F
    const/4 v6, 0x0

    .line 466
    .local v6, "cameraUpZ":F
    iget v0, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mProjectionMode:I

    packed-switch v0, :pswitch_data_0

    .line 498
    :goto_1
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mCamera:Lcom/mediatek/j3m/Camera;

    invoke-interface {v0, v7, v8, v9}, Lcom/mediatek/j3m/Camera;->setPosition(FFF)V

    .line 499
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mCamera:Lcom/mediatek/j3m/Camera;

    .line 500
    sub-float v1, v12, v7

    .line 501
    sub-float v2, v13, v8

    .line 502
    sub-float v3, v14, v9

    .line 499
    invoke-interface/range {v0 .. v6}, Lcom/mediatek/j3m/Camera;->point(FFFFFF)V

    .line 506
    invoke-direct {p0}, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->applyProjection()V

    goto :goto_0

    .line 470
    :pswitch_0
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mCameraPos:Lcom/mediatek/ngin3d/Point;

    iget v7, v0, Lcom/mediatek/ngin3d/Point;->x:F

    .line 471
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mCameraPos:Lcom/mediatek/ngin3d/Point;

    iget v8, v0, Lcom/mediatek/ngin3d/Point;->y:F

    .line 472
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mCameraPos:Lcom/mediatek/ngin3d/Point;

    iget v9, v0, Lcom/mediatek/ngin3d/Point;->z:F

    .line 473
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mCameraLookAt:Lcom/mediatek/ngin3d/Point;

    iget v12, v0, Lcom/mediatek/ngin3d/Point;->x:F

    .line 474
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mCameraLookAt:Lcom/mediatek/ngin3d/Point;

    iget v13, v0, Lcom/mediatek/ngin3d/Point;->y:F

    .line 475
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mCameraLookAt:Lcom/mediatek/ngin3d/Point;

    iget v14, v0, Lcom/mediatek/ngin3d/Point;->z:F

    .line 476
    goto :goto_1

    .line 480
    :pswitch_1
    iget v0, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mWidth:I

    int-to-float v0, v0

    div-float v10, v0, v1

    .line 481
    .local v10, "centX":F
    iget v0, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mHeight:I

    int-to-float v0, v0

    div-float v11, v0, v1

    .line 483
    .local v11, "centY":F
    move v7, v10

    .line 484
    move v8, v11

    .line 485
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mCameraPos:Lcom/mediatek/ngin3d/Point;

    iget v9, v0, Lcom/mediatek/ngin3d/Point;->z:F

    .line 486
    move v12, v10

    .line 487
    move v13, v11

    .line 488
    const/4 v14, 0x0

    .line 491
    const/high16 v5, -0x40800000    # -1.0f

    .line 492
    goto :goto_1

    .line 466
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method


# virtual methods
.method public addAnimationController(Lcom/mediatek/j3m/AnimationController;)V
    .locals 1
    .param p1, "controller"    # Lcom/mediatek/j3m/AnimationController;

    .prologue
    .line 607
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mAnimationControllers:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 608
    return-void
.end method

.method public addAssetPath(Ljava/lang/String;)V
    .locals 1
    .param p1, "path"    # Ljava/lang/String;

    .prologue
    .line 324
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mAssetPool:Lcom/mediatek/j3m/AssetPool;

    invoke-interface {v0, p1}, Lcom/mediatek/j3m/AssetPool;->registerSource(Ljava/lang/String;)V

    .line 325
    return-void
.end method

.method public addRenderLayer(Lcom/mediatek/ngin3d/presentation/Presentation;)V
    .locals 3
    .param p1, "presentation"    # Lcom/mediatek/ngin3d/presentation/Presentation;

    .prologue
    .line 1121
    sget-boolean v1, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->$assertionsDisabled:Z

    if-nez v1, :cond_0

    instance-of v1, p1, Lcom/mediatek/ngin3d/j3m/LayerPresentation;

    if-nez v1, :cond_0

    new-instance v1, Ljava/lang/AssertionError;

    invoke-direct {v1}, Ljava/lang/AssertionError;-><init>()V

    throw v1

    :cond_0
    move-object v0, p1

    .line 1123
    check-cast v0, Lcom/mediatek/ngin3d/j3m/LayerPresentation;

    .line 1124
    .local v0, "layerPresentation":Lcom/mediatek/ngin3d/j3m/LayerPresentation;
    iget-object v1, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mRenderBlockGroup:Lcom/mediatek/j3m/RenderBlockGroup;

    invoke-virtual {v0}, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->getRenderBlock()Lcom/mediatek/j3m/RenderBlockBase;

    move-result-object v2

    invoke-interface {v1, v2}, Lcom/mediatek/j3m/RenderBlockGroup;->addBlock(Lcom/mediatek/j3m/RenderBlockBase;)V

    .line 1125
    invoke-virtual {v0}, Lcom/mediatek/ngin3d/j3m/LayerPresentation;->getRootSceneNode()Lcom/mediatek/j3m/SceneNode;

    move-result-object v1

    iget-object v2, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mTrueRootNode:Lcom/mediatek/j3m/SceneNode;

    invoke-interface {v1, v2}, Lcom/mediatek/j3m/SceneNode;->setParent(Lcom/mediatek/j3m/SceneNode;)V

    .line 1126
    return-void
.end method

.method public createContainer()Lcom/mediatek/ngin3d/presentation/Presentation;
    .locals 1

    .prologue
    .line 878
    new-instance v0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;

    invoke-direct {v0, p0}, Lcom/mediatek/ngin3d/j3m/ActorPresentation;-><init>(Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;)V

    return-object v0
.end method

.method public createEmpty()Lcom/mediatek/ngin3d/presentation/Presentation;
    .locals 1

    .prologue
    .line 869
    new-instance v0, Lcom/mediatek/ngin3d/j3m/ActorPresentation;

    invoke-direct {v0, p0}, Lcom/mediatek/ngin3d/j3m/ActorPresentation;-><init>(Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;)V

    return-object v0
.end method

.method public createGraphics2d(Z)Lcom/mediatek/ngin3d/presentation/Graphics2d;
    .locals 1
    .param p1, "isYUp"    # Z

    .prologue
    .line 924
    new-instance v0, Lcom/mediatek/ngin3d/j3m/Canvas2dPresentation;

    invoke-direct {v0, p0, p1}, Lcom/mediatek/ngin3d/j3m/Canvas2dPresentation;-><init>(Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;Z)V

    return-object v0
.end method

.method public createGraphics3d()Lcom/mediatek/ngin3d/presentation/Graphics3d;
    .locals 1

    .prologue
    .line 933
    new-instance v0, Lcom/mediatek/ngin3d/j3m/Canvas3dPresentation;

    invoke-direct {v0, p0}, Lcom/mediatek/ngin3d/j3m/Canvas3dPresentation;-><init>(Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;)V

    return-object v0
.end method

.method public createImageDisplay(Z)Lcom/mediatek/ngin3d/presentation/ImageDisplay;
    .locals 1
    .param p1, "isYUp"    # Z

    .prologue
    .line 887
    new-instance v0, Lcom/mediatek/ngin3d/j3m/PlanePresentation;

    invoke-direct {v0, p0, p1}, Lcom/mediatek/ngin3d/j3m/PlanePresentation;-><init>(Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;Z)V

    return-object v0
.end method

.method public createLight()Lcom/mediatek/ngin3d/presentation/ILightPresentation;
    .locals 1

    .prologue
    .line 952
    new-instance v0, Lcom/mediatek/ngin3d/j3m/LightPresentation;

    invoke-direct {v0, p0}, Lcom/mediatek/ngin3d/j3m/LightPresentation;-><init>(Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;)V

    return-object v0
.end method

.method public createModel3d(IZ)Lcom/mediatek/ngin3d/presentation/Model3d;
    .locals 1
    .param p1, "type"    # I
    .param p2, "isYUp"    # Z

    .prologue
    .line 906
    new-instance v0, Lcom/mediatek/ngin3d/j3m/Basic3dPresentation;

    invoke-direct {v0, p0, p1, p2}, Lcom/mediatek/ngin3d/j3m/Basic3dPresentation;-><init>(Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;IZ)V

    return-object v0
.end method

.method public createObject3d()Lcom/mediatek/ngin3d/presentation/IObject3d;
    .locals 1

    .prologue
    .line 915
    new-instance v0, Lcom/mediatek/ngin3d/j3m/Object3dPresentation;

    invoke-direct {v0, p0}, Lcom/mediatek/ngin3d/j3m/Object3dPresentation;-><init>(Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;)V

    return-object v0
.end method

.method public createRenderLayer()Lcom/mediatek/ngin3d/presentation/RenderLayer;
    .locals 2

    .prologue
    .line 942
    new-instance v0, Lcom/mediatek/ngin3d/j3m/LayerPresentation;

    iget-object v1, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mRenderer:Lcom/mediatek/j3m/Renderer;

    invoke-direct {v0, p0, v1}, Lcom/mediatek/ngin3d/j3m/LayerPresentation;-><init>(Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;Lcom/mediatek/j3m/Renderer;)V

    return-object v0
.end method

.method public createVideoDisplay(Z)Lcom/mediatek/ngin3d/presentation/VideoDisplay;
    .locals 1
    .param p1, "isYUp"    # Z

    .prologue
    .line 896
    new-instance v0, Lcom/mediatek/ngin3d/j3m/VideoPresentation;

    invoke-direct {v0, p0, p1}, Lcom/mediatek/ngin3d/j3m/VideoPresentation;-><init>(Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;Z)V

    return-object v0
.end method

.method public dump()V
    .locals 0

    .prologue
    .line 824
    return-void
.end method

.method public enableMipMaps(Z)V
    .locals 0
    .param p1, "enable"    # Z

    .prologue
    .line 983
    return-void
.end method

.method public enableStereoscopic3D(ZFF)V
    .locals 3
    .param p1, "enable"    # Z
    .param p2, "focalDistance"    # F
    .param p3, "intensity"    # F

    .prologue
    .line 1022
    if-eqz p1, :cond_0

    .line 1023
    iput p2, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mCameraFocalLength:F

    .line 1024
    const/high16 v0, 0x41f00000    # 30.0f

    div-float v0, p2, v0

    mul-float/2addr v0, p3

    iput v0, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mCameraEyeSeparation:F

    .line 1030
    :goto_0
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mRenderBlockGroup:Lcom/mediatek/j3m/RenderBlockGroup;

    iget v1, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mCameraFocalLength:F

    iget v2, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mCameraEyeSeparation:F

    invoke-interface {v0, v1, v2}, Lcom/mediatek/j3m/RenderBlockGroup;->setStereo(FF)V

    .line 1031
    return-void

    .line 1026
    :cond_0
    const/4 v0, 0x0

    iput v0, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mCameraEyeSeparation:F

    goto :goto_0
.end method

.method public getAssetPool()Lcom/mediatek/j3m/AssetPool;
    .locals 1

    .prologue
    .line 809
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mAssetPool:Lcom/mediatek/j3m/AssetPool;

    return-object v0
.end method

.method public getCamera()Lcom/mediatek/j3m/Camera;
    .locals 1

    .prologue
    .line 781
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mCamera:Lcom/mediatek/j3m/Camera;

    return-object v0
.end method

.method public getDebugCameraNames()[Ljava/lang/String;
    .locals 3
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .prologue
    .line 555
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 556
    .local v0, "names":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    iget-object v2, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mRootNode:Lcom/mediatek/j3m/SceneNode;

    invoke-direct {p0, v0, v2}, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->compileDebugCameraNames(Ljava/util/List;Lcom/mediatek/j3m/SceneNode;)V

    .line 557
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    new-array v1, v2, [Ljava/lang/String;

    .line 558
    .local v1, "namesArray":[Ljava/lang/String;
    invoke-interface {v0, v1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 559
    return-object v1
.end method

.method public getFPS()D
    .locals 2

    .prologue
    .line 1054
    iget-wide v0, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mFPS:D

    return-wide v0
.end method

.method public getFrameInterval()I
    .locals 1

    .prologue
    .line 1072
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mFpsLimiter:Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine$FpsLimiter;

    invoke-virtual {v0}, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine$FpsLimiter;->waitForFrameTime()I

    move-result v0

    return v0
.end method

.method public getHeight()I
    .locals 1

    .prologue
    .line 841
    iget v0, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mHeight:I

    return v0
.end method

.method public getHitTestRay()Lcom/mediatek/j3m/Ray;
    .locals 1

    .prologue
    .line 774
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mHitTestRay:Lcom/mediatek/j3m/Ray;

    return-object v0
.end method

.method public getJ3m()Lcom/mediatek/j3m/J3m;
    .locals 1

    .prologue
    .line 760
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mJ3m:Lcom/mediatek/j3m/J3m;

    return-object v0
.end method

.method public getLightZOrder()I
    .locals 1

    .prologue
    .line 1129
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mJ3m:Lcom/mediatek/j3m/J3m;

    invoke-interface {v0}, Lcom/mediatek/j3m/J3m;->getLightZOrder()I

    move-result v0

    return v0
.end method

.method public getRenderBlockParent()Lcom/mediatek/j3m/SceneNode;
    .locals 1

    .prologue
    .line 795
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mTrueRootNode:Lcom/mediatek/j3m/SceneNode;

    return-object v0
.end method

.method public getRenderContext()Lcom/mediatek/j3m/RenderContext;
    .locals 1

    .prologue
    .line 802
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mRenderContext:Lcom/mediatek/j3m/RenderContext;

    return-object v0
.end method

.method public getRenderFlags()Lcom/mediatek/ngin3d/j3m/RenderFlags;
    .locals 1

    .prologue
    .line 767
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mRenderFlags:Lcom/mediatek/ngin3d/j3m/RenderFlags;

    return-object v0
.end method

.method protected getResources()Landroid/content/res/Resources;
    .locals 1

    .prologue
    .line 860
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mResources:Landroid/content/res/Resources;

    return-object v0
.end method

.method public getRootNode()Lcom/mediatek/j3m/SceneNode;
    .locals 1

    .prologue
    .line 788
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mRootNode:Lcom/mediatek/j3m/SceneNode;

    return-object v0
.end method

.method public getScreenShot()Ljava/lang/Object;
    .locals 11

    .prologue
    const/4 v9, 0x0

    const/high16 v10, 0x3f000000    # 0.5f

    .line 957
    iget-object v6, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mJ3m:Lcom/mediatek/j3m/J3m;

    iget v7, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mWidth:I

    iget v8, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mHeight:I

    invoke-interface {v6, v9, v9, v7, v8}, Lcom/mediatek/j3m/J3m;->getPixels(IIII)[B

    move-result-object v5

    .line 960
    .local v5, "pixels":[B
    array-length v6, v5

    invoke-static {v6}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v1

    .line 961
    .local v1, "buffer":Ljava/nio/ByteBuffer;
    invoke-virtual {v1, v5}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 962
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    .line 965
    iget v6, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mWidth:I

    iget v7, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mHeight:I

    .line 966
    sget-object v8, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    .line 965
    invoke-static {v6, v7, v8}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 967
    .local v0, "bitmap":Landroid/graphics/Bitmap;
    invoke-virtual {v0, v1}, Landroid/graphics/Bitmap;->copyPixelsFromBuffer(Ljava/nio/Buffer;)V

    .line 971
    new-instance v4, Landroid/graphics/Matrix;

    invoke-direct {v4}, Landroid/graphics/Matrix;-><init>()V

    .line 972
    .local v4, "matrix":Landroid/graphics/Matrix;
    const/high16 v6, 0x3f800000    # 1.0f

    const/high16 v7, -0x40800000    # -1.0f

    iget v8, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mWidth:I

    int-to-float v8, v8

    mul-float/2addr v8, v10

    iget v9, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mHeight:I

    int-to-float v9, v9

    mul-float/2addr v9, v10

    invoke-virtual {v4, v6, v7, v8, v9}, Landroid/graphics/Matrix;->setScale(FFFF)V

    .line 973
    iget v6, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mWidth:I

    iget v7, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mHeight:I

    .line 974
    sget-object v8, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    .line 973
    invoke-static {v6, v7, v8}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v3

    .line 975
    .local v3, "flipBitmap":Landroid/graphics/Bitmap;
    new-instance v2, Landroid/graphics/Canvas;

    invoke-direct {v2, v3}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 976
    .local v2, "canvas":Landroid/graphics/Canvas;
    new-instance v6, Landroid/graphics/Paint;

    invoke-direct {v6}, Landroid/graphics/Paint;-><init>()V

    invoke-virtual {v2, v0, v4, v6}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V

    .line 978
    return-object v3
.end method

.method public getTextureCache()Lcom/mediatek/ngin3d/j3m/TextureCache;
    .locals 1

    .prologue
    .line 816
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mTextureCache:Lcom/mediatek/ngin3d/j3m/TextureCache;

    return-object v0
.end method

.method public getTotalCImageBytes()I
    .locals 1

    .prologue
    .line 846
    const/4 v0, 0x0

    return v0
.end method

.method public getTotalTextureBytes()I
    .locals 1

    .prologue
    .line 851
    const/4 v0, 0x0

    return v0
.end method

.method public getWidth()I
    .locals 1

    .prologue
    .line 832
    iget v0, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mWidth:I

    return v0
.end method

.method public initialize(II)V
    .locals 1
    .param p1, "width"    # I
    .param p2, "height"    # I

    .prologue
    const/4 v0, 0x0

    .line 283
    invoke-virtual {p0, p1, p2, v0, v0}, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->initialize(IILandroid/content/res/Resources;Ljava/lang/String;)V

    .line 284
    return-void
.end method

.method public initialize(IILandroid/content/res/Resources;)V
    .locals 1
    .param p1, "width"    # I
    .param p2, "height"    # I
    .param p3, "resources"    # Landroid/content/res/Resources;

    .prologue
    .line 287
    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, p3, v0}, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->initialize(IILandroid/content/res/Resources;Ljava/lang/String;)V

    .line 288
    return-void
.end method

.method public initialize(IILandroid/content/res/Resources;Ljava/lang/String;)V
    .locals 6
    .param p1, "width"    # I
    .param p2, "height"    # I
    .param p3, "resources"    # Landroid/content/res/Resources;
    .param p4, "cacheDir"    # Ljava/lang/String;

    .prologue
    .line 291
    const/4 v5, 0x0

    move-object v0, p0

    move v1, p1

    move v2, p2

    move-object v3, p3

    move-object v4, p4

    invoke-virtual/range {v0 .. v5}, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->initialize(IILandroid/content/res/Resources;Ljava/lang/String;Ljava/lang/String;)V

    .line 292
    return-void
.end method

.method public initialize(IILandroid/content/res/Resources;Ljava/lang/String;Ljava/lang/String;)V
    .locals 8
    .param p1, "width"    # I
    .param p2, "height"    # I
    .param p3, "resources"    # Landroid/content/res/Resources;
    .param p4, "cacheDir"    # Ljava/lang/String;
    .param p5, "libDir"    # Ljava/lang/String;

    .prologue
    .line 170
    const-string v3, "J3mPresentationEngine"

    const-string v4, "J3mPresentationEngine initialize"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 171
    if-nez p5, :cond_3

    .line 172
    const-string v3, "ja3m"

    invoke-static {v3}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    .line 177
    :goto_0
    iput p1, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mWidth:I

    .line 178
    iput p2, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mHeight:I

    .line 180
    new-instance v3, Lcom/mediatek/ja3m/A3mJ3m;

    invoke-direct {v3}, Lcom/mediatek/ja3m/A3mJ3m;-><init>()V

    iput-object v3, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mJ3m:Lcom/mediatek/j3m/J3m;

    .line 182
    iget-object v3, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mJ3m:Lcom/mediatek/j3m/J3m;

    .line 183
    sget-object v4, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->MINIMUM_A3M_VERSION:[I

    const/4 v5, 0x0

    aget v4, v4, v5

    .line 184
    sget-object v5, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->MINIMUM_A3M_VERSION:[I

    const/4 v6, 0x1

    aget v5, v5, v6

    .line 185
    sget-object v6, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->MINIMUM_A3M_VERSION:[I

    const/4 v7, 0x2

    aget v6, v6, v7

    .line 182
    invoke-interface {v3, v4, v5, v6}, Lcom/mediatek/j3m/J3m;->createVersion(III)Lcom/mediatek/j3m/Version;

    move-result-object v2

    .line 187
    .local v2, "minimumVersion":Lcom/mediatek/j3m/Version;
    iget-object v3, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mJ3m:Lcom/mediatek/j3m/J3m;

    invoke-interface {v3}, Lcom/mediatek/j3m/J3m;->getVersion()Lcom/mediatek/j3m/Version;

    move-result-object v0

    .line 189
    .local v0, "currentVersion":Lcom/mediatek/j3m/Version;
    invoke-interface {v0, v2}, Lcom/mediatek/j3m/Version;->isLessThan(Lcom/mediatek/j3m/Version;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 190
    const-string v3, "J3mPresentationEngine"

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "A3M version is out-of-date: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 191
    invoke-interface {v0}, Lcom/mediatek/j3m/Version;->getMajor()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "."

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 192
    invoke-interface {v0}, Lcom/mediatek/j3m/Version;->getMinor()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "."

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 193
    invoke-interface {v0}, Lcom/mediatek/j3m/Version;->getPatch()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " < "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 194
    invoke-interface {v2}, Lcom/mediatek/j3m/Version;->getMajor()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "."

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 195
    invoke-interface {v2}, Lcom/mediatek/j3m/Version;->getMinor()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "."

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 196
    invoke-interface {v2}, Lcom/mediatek/j3m/Version;->getPatch()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 190
    invoke-static {v3, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 199
    :cond_0
    const-string v3, "J3mPresentationEngine"

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Using A3M version: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 200
    invoke-interface {v0}, Lcom/mediatek/j3m/Version;->getMajor()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "."

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 201
    invoke-interface {v0}, Lcom/mediatek/j3m/Version;->getMinor()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "."

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 202
    invoke-interface {v0}, Lcom/mediatek/j3m/Version;->getPatch()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " ("

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 203
    invoke-interface {v0}, Lcom/mediatek/j3m/Version;->getExtra()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ")"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 199
    invoke-static {v3, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 205
    const-string v3, "J3mPresentationEngine"

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "A3M Build Information:\n"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v5, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mJ3m:Lcom/mediatek/j3m/J3m;

    invoke-interface {v5}, Lcom/mediatek/j3m/J3m;->getBuildInfo()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 207
    new-instance v3, Lcom/mediatek/ngin3d/j3m/RenderFlags;

    iget-object v4, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mJ3m:Lcom/mediatek/j3m/J3m;

    invoke-direct {v3, v4}, Lcom/mediatek/ngin3d/j3m/RenderFlags;-><init>(Lcom/mediatek/j3m/J3m;)V

    iput-object v3, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mRenderFlags:Lcom/mediatek/ngin3d/j3m/RenderFlags;

    .line 208
    iget-object v3, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mJ3m:Lcom/mediatek/j3m/J3m;

    invoke-interface {v3}, Lcom/mediatek/j3m/J3m;->createAssetPool()Lcom/mediatek/j3m/AssetPool;

    move-result-object v3

    iput-object v3, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mAssetPool:Lcom/mediatek/j3m/AssetPool;

    .line 209
    iget-object v3, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mJ3m:Lcom/mediatek/j3m/J3m;

    invoke-interface {v3}, Lcom/mediatek/j3m/J3m;->createRay()Lcom/mediatek/j3m/Ray;

    move-result-object v3

    iput-object v3, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mHitTestRay:Lcom/mediatek/j3m/Ray;

    .line 211
    new-instance v3, Lcom/mediatek/ngin3d/Point;

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/high16 v6, -0x40800000    # -1.0f

    invoke-direct {v3, v4, v5, v6}, Lcom/mediatek/ngin3d/Point;-><init>(FFF)V

    iput-object v3, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mCameraPos:Lcom/mediatek/ngin3d/Point;

    .line 214
    if-eqz p3, :cond_1

    .line 215
    iget-object v3, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mAssetPool:Lcom/mediatek/j3m/AssetPool;

    invoke-interface {v3, p3}, Lcom/mediatek/j3m/AssetPool;->registerSource(Landroid/content/res/Resources;)V

    .line 216
    iget-object v3, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mAssetPool:Lcom/mediatek/j3m/AssetPool;

    invoke-virtual {p3}, Landroid/content/res/Resources;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v4

    invoke-interface {v3, v4}, Lcom/mediatek/j3m/AssetPool;->registerSource(Landroid/content/res/AssetManager;)V

    .line 218
    iput-object p3, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mResources:Landroid/content/res/Resources;

    .line 221
    :cond_1
    if-eqz p4, :cond_2

    .line 222
    iget-object v3, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mAssetPool:Lcom/mediatek/j3m/AssetPool;

    invoke-interface {v3, p4}, Lcom/mediatek/j3m/AssetPool;->setCacheSource(Ljava/lang/String;)V

    .line 225
    :cond_2
    new-instance v3, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine$FpsLimiter;

    invoke-direct {v3, p0}, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine$FpsLimiter;-><init>(Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;)V

    iput-object v3, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mFpsLimiter:Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine$FpsLimiter;

    .line 230
    iget-object v3, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mJ3m:Lcom/mediatek/j3m/J3m;

    invoke-interface {v3}, Lcom/mediatek/j3m/J3m;->createSceneNode()Lcom/mediatek/j3m/SceneNode;

    move-result-object v3

    iput-object v3, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mTrueRootNode:Lcom/mediatek/j3m/SceneNode;

    .line 231
    iget-object v3, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mJ3m:Lcom/mediatek/j3m/J3m;

    invoke-interface {v3}, Lcom/mediatek/j3m/J3m;->createSceneNode()Lcom/mediatek/j3m/SceneNode;

    move-result-object v3

    iput-object v3, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mRootNode:Lcom/mediatek/j3m/SceneNode;

    .line 232
    iget-object v3, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mRootNode:Lcom/mediatek/j3m/SceneNode;

    iget-object v4, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mTrueRootNode:Lcom/mediatek/j3m/SceneNode;

    invoke-interface {v3, v4}, Lcom/mediatek/j3m/SceneNode;->setParent(Lcom/mediatek/j3m/SceneNode;)V

    .line 236
    iget-object v3, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mJ3m:Lcom/mediatek/j3m/J3m;

    invoke-interface {v3}, Lcom/mediatek/j3m/J3m;->createCamera()Lcom/mediatek/j3m/Camera;

    move-result-object v3

    iput-object v3, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mCamera:Lcom/mediatek/j3m/Camera;

    .line 237
    iget-object v3, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mCamera:Lcom/mediatek/j3m/Camera;

    iget-object v4, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mRootNode:Lcom/mediatek/j3m/SceneNode;

    invoke-interface {v3, v4}, Lcom/mediatek/j3m/Camera;->setParent(Lcom/mediatek/j3m/SceneNode;)V

    .line 239
    iget-object v3, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mJ3m:Lcom/mediatek/j3m/J3m;

    invoke-interface {v3}, Lcom/mediatek/j3m/J3m;->createRenderContext()Lcom/mediatek/j3m/RenderContext;

    move-result-object v3

    iput-object v3, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mRenderContext:Lcom/mediatek/j3m/RenderContext;

    .line 240
    iget-object v3, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mJ3m:Lcom/mediatek/j3m/J3m;

    iget-object v4, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mRenderContext:Lcom/mediatek/j3m/RenderContext;

    iget-object v5, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mAssetPool:Lcom/mediatek/j3m/AssetPool;

    invoke-interface {v3, v4, v5}, Lcom/mediatek/j3m/J3m;->createRenderer(Lcom/mediatek/j3m/RenderContext;Lcom/mediatek/j3m/AssetPool;)Lcom/mediatek/j3m/Renderer;

    move-result-object v3

    iput-object v3, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mRenderer:Lcom/mediatek/j3m/Renderer;

    .line 241
    iget-object v3, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mJ3m:Lcom/mediatek/j3m/J3m;

    invoke-interface {v3}, Lcom/mediatek/j3m/J3m;->createRenderBlockGroup()Lcom/mediatek/j3m/RenderBlockGroup;

    move-result-object v3

    iput-object v3, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mRenderBlockGroup:Lcom/mediatek/j3m/RenderBlockGroup;

    .line 244
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_1
    const/4 v3, 0x4

    if-lt v1, v3, :cond_4

    .line 254
    iget-object v3, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mRenderBlocks:[Lcom/mediatek/j3m/RenderBlock;

    const/4 v4, 0x0

    aget-object v3, v3, v4

    iget-object v4, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mRenderFlags:Lcom/mediatek/ngin3d/j3m/RenderFlags;

    iget-object v4, v4, Lcom/mediatek/ngin3d/j3m/RenderFlags;->VISIBLE:Lcom/mediatek/j3m/FlagMask;

    .line 255
    iget-object v5, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mRenderFlags:Lcom/mediatek/ngin3d/j3m/RenderFlags;

    iget-object v5, v5, Lcom/mediatek/ngin3d/j3m/RenderFlags;->RENDER_LAYER_BIT_0:Lcom/mediatek/j3m/FlagMask;

    invoke-interface {v5}, Lcom/mediatek/j3m/FlagMask;->inverse()Lcom/mediatek/j3m/FlagMask;

    move-result-object v5

    .line 254
    invoke-interface {v4, v5}, Lcom/mediatek/j3m/FlagMask;->or(Lcom/mediatek/j3m/FlagMask;)Lcom/mediatek/j3m/FlagMask;

    move-result-object v4

    .line 256
    iget-object v5, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mRenderFlags:Lcom/mediatek/ngin3d/j3m/RenderFlags;

    iget-object v5, v5, Lcom/mediatek/ngin3d/j3m/RenderFlags;->RENDER_LAYER_BIT_1:Lcom/mediatek/j3m/FlagMask;

    invoke-interface {v5}, Lcom/mediatek/j3m/FlagMask;->inverse()Lcom/mediatek/j3m/FlagMask;

    move-result-object v5

    .line 255
    invoke-interface {v4, v5}, Lcom/mediatek/j3m/FlagMask;->or(Lcom/mediatek/j3m/FlagMask;)Lcom/mediatek/j3m/FlagMask;

    move-result-object v4

    .line 256
    iget-object v5, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mRenderFlags:Lcom/mediatek/ngin3d/j3m/RenderFlags;

    iget-object v5, v5, Lcom/mediatek/ngin3d/j3m/RenderFlags;->VISIBLE:Lcom/mediatek/j3m/FlagMask;

    .line 254
    invoke-interface {v3, v4, v5}, Lcom/mediatek/j3m/RenderBlock;->setRenderFlags(Lcom/mediatek/j3m/FlagMask;Lcom/mediatek/j3m/FlagMask;)V

    .line 258
    iget-object v3, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mRenderBlocks:[Lcom/mediatek/j3m/RenderBlock;

    const/4 v4, 0x1

    aget-object v3, v3, v4

    iget-object v4, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mRenderFlags:Lcom/mediatek/ngin3d/j3m/RenderFlags;

    iget-object v4, v4, Lcom/mediatek/ngin3d/j3m/RenderFlags;->VISIBLE:Lcom/mediatek/j3m/FlagMask;

    .line 259
    iget-object v5, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mRenderFlags:Lcom/mediatek/ngin3d/j3m/RenderFlags;

    iget-object v5, v5, Lcom/mediatek/ngin3d/j3m/RenderFlags;->RENDER_LAYER_BIT_0:Lcom/mediatek/j3m/FlagMask;

    .line 258
    invoke-interface {v4, v5}, Lcom/mediatek/j3m/FlagMask;->or(Lcom/mediatek/j3m/FlagMask;)Lcom/mediatek/j3m/FlagMask;

    move-result-object v4

    .line 260
    iget-object v5, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mRenderFlags:Lcom/mediatek/ngin3d/j3m/RenderFlags;

    iget-object v5, v5, Lcom/mediatek/ngin3d/j3m/RenderFlags;->RENDER_LAYER_BIT_1:Lcom/mediatek/j3m/FlagMask;

    invoke-interface {v5}, Lcom/mediatek/j3m/FlagMask;->inverse()Lcom/mediatek/j3m/FlagMask;

    move-result-object v5

    .line 259
    invoke-interface {v4, v5}, Lcom/mediatek/j3m/FlagMask;->or(Lcom/mediatek/j3m/FlagMask;)Lcom/mediatek/j3m/FlagMask;

    move-result-object v4

    .line 260
    iget-object v5, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mRenderFlags:Lcom/mediatek/ngin3d/j3m/RenderFlags;

    iget-object v5, v5, Lcom/mediatek/ngin3d/j3m/RenderFlags;->VISIBLE:Lcom/mediatek/j3m/FlagMask;

    .line 258
    invoke-interface {v3, v4, v5}, Lcom/mediatek/j3m/RenderBlock;->setRenderFlags(Lcom/mediatek/j3m/FlagMask;Lcom/mediatek/j3m/FlagMask;)V

    .line 262
    iget-object v3, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mRenderBlocks:[Lcom/mediatek/j3m/RenderBlock;

    const/4 v4, 0x2

    aget-object v3, v3, v4

    iget-object v4, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mRenderFlags:Lcom/mediatek/ngin3d/j3m/RenderFlags;

    iget-object v4, v4, Lcom/mediatek/ngin3d/j3m/RenderFlags;->VISIBLE:Lcom/mediatek/j3m/FlagMask;

    .line 263
    iget-object v5, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mRenderFlags:Lcom/mediatek/ngin3d/j3m/RenderFlags;

    iget-object v5, v5, Lcom/mediatek/ngin3d/j3m/RenderFlags;->RENDER_LAYER_BIT_0:Lcom/mediatek/j3m/FlagMask;

    invoke-interface {v5}, Lcom/mediatek/j3m/FlagMask;->inverse()Lcom/mediatek/j3m/FlagMask;

    move-result-object v5

    .line 262
    invoke-interface {v4, v5}, Lcom/mediatek/j3m/FlagMask;->or(Lcom/mediatek/j3m/FlagMask;)Lcom/mediatek/j3m/FlagMask;

    move-result-object v4

    .line 264
    iget-object v5, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mRenderFlags:Lcom/mediatek/ngin3d/j3m/RenderFlags;

    iget-object v5, v5, Lcom/mediatek/ngin3d/j3m/RenderFlags;->RENDER_LAYER_BIT_1:Lcom/mediatek/j3m/FlagMask;

    .line 263
    invoke-interface {v4, v5}, Lcom/mediatek/j3m/FlagMask;->or(Lcom/mediatek/j3m/FlagMask;)Lcom/mediatek/j3m/FlagMask;

    move-result-object v4

    .line 264
    iget-object v5, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mRenderFlags:Lcom/mediatek/ngin3d/j3m/RenderFlags;

    iget-object v5, v5, Lcom/mediatek/ngin3d/j3m/RenderFlags;->VISIBLE:Lcom/mediatek/j3m/FlagMask;

    .line 262
    invoke-interface {v3, v4, v5}, Lcom/mediatek/j3m/RenderBlock;->setRenderFlags(Lcom/mediatek/j3m/FlagMask;Lcom/mediatek/j3m/FlagMask;)V

    .line 266
    iget-object v3, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mRenderBlocks:[Lcom/mediatek/j3m/RenderBlock;

    const/4 v4, 0x3

    aget-object v3, v3, v4

    iget-object v4, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mRenderFlags:Lcom/mediatek/ngin3d/j3m/RenderFlags;

    iget-object v4, v4, Lcom/mediatek/ngin3d/j3m/RenderFlags;->VISIBLE:Lcom/mediatek/j3m/FlagMask;

    .line 267
    iget-object v5, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mRenderFlags:Lcom/mediatek/ngin3d/j3m/RenderFlags;

    iget-object v5, v5, Lcom/mediatek/ngin3d/j3m/RenderFlags;->RENDER_LAYER_BIT_0:Lcom/mediatek/j3m/FlagMask;

    .line 266
    invoke-interface {v4, v5}, Lcom/mediatek/j3m/FlagMask;->or(Lcom/mediatek/j3m/FlagMask;)Lcom/mediatek/j3m/FlagMask;

    move-result-object v4

    .line 268
    iget-object v5, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mRenderFlags:Lcom/mediatek/ngin3d/j3m/RenderFlags;

    iget-object v5, v5, Lcom/mediatek/ngin3d/j3m/RenderFlags;->RENDER_LAYER_BIT_1:Lcom/mediatek/j3m/FlagMask;

    .line 267
    invoke-interface {v4, v5}, Lcom/mediatek/j3m/FlagMask;->or(Lcom/mediatek/j3m/FlagMask;)Lcom/mediatek/j3m/FlagMask;

    move-result-object v4

    .line 268
    iget-object v5, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mRenderFlags:Lcom/mediatek/ngin3d/j3m/RenderFlags;

    iget-object v5, v5, Lcom/mediatek/ngin3d/j3m/RenderFlags;->VISIBLE:Lcom/mediatek/j3m/FlagMask;

    .line 266
    invoke-interface {v3, v4, v5}, Lcom/mediatek/j3m/RenderBlock;->setRenderFlags(Lcom/mediatek/j3m/FlagMask;Lcom/mediatek/j3m/FlagMask;)V

    .line 271
    invoke-direct {p0}, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->updateCamera()V

    .line 273
    const/4 v3, 0x1

    invoke-virtual {p0, v3}, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->enableMipMaps(Z)V

    .line 274
    iget-object v3, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mStage:Lcom/mediatek/ngin3d/Stage;

    invoke-virtual {v3, p0}, Lcom/mediatek/ngin3d/Stage;->realize(Lcom/mediatek/ngin3d/presentation/PresentationEngine;)V

    .line 276
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v4

    iput-wide v4, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mTimeOrigin:J

    .line 277
    iget-wide v4, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mTimeOrigin:J

    iput-wide v4, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mLastTime:J

    .line 279
    const/4 v3, 0x1

    iput-boolean v3, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mIsReady:Z

    .line 280
    return-void

    .line 174
    .end local v0    # "currentVersion":Lcom/mediatek/j3m/Version;
    .end local v1    # "i":I
    .end local v2    # "minimumVersion":Lcom/mediatek/j3m/Version;
    :cond_3
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-static {p5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v4, "/libja3m.so"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/System;->load(Ljava/lang/String;)V

    goto/16 :goto_0

    .line 245
    .restart local v0    # "currentVersion":Lcom/mediatek/j3m/Version;
    .restart local v1    # "i":I
    .restart local v2    # "minimumVersion":Lcom/mediatek/j3m/Version;
    :cond_4
    iget-object v3, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mRenderBlocks:[Lcom/mediatek/j3m/RenderBlock;

    iget-object v4, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mJ3m:Lcom/mediatek/j3m/J3m;

    .line 246
    iget-object v5, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mRenderer:Lcom/mediatek/j3m/Renderer;

    iget-object v6, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mRootNode:Lcom/mediatek/j3m/SceneNode;

    iget-object v7, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mCamera:Lcom/mediatek/j3m/Camera;

    .line 245
    invoke-interface {v4, v5, v6, v7}, Lcom/mediatek/j3m/J3m;->createRenderBlock(Lcom/mediatek/j3m/Renderer;Lcom/mediatek/j3m/SceneNode;Lcom/mediatek/j3m/Camera;)Lcom/mediatek/j3m/RenderBlock;

    move-result-object v4

    aput-object v4, v3, v1

    .line 247
    iget-object v3, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mRenderBlockGroup:Lcom/mediatek/j3m/RenderBlockGroup;

    iget-object v4, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mRenderBlocks:[Lcom/mediatek/j3m/RenderBlock;

    aget-object v4, v4, v1

    invoke-interface {v3, v4}, Lcom/mediatek/j3m/RenderBlockGroup;->addBlock(Lcom/mediatek/j3m/RenderBlockBase;)V

    .line 249
    if-lez v1, :cond_5

    .line 250
    iget-object v3, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mRenderBlocks:[Lcom/mediatek/j3m/RenderBlock;

    aget-object v3, v3, v1

    const/4 v4, 0x0

    invoke-interface {v3, v4}, Lcom/mediatek/j3m/RenderBlock;->setColourClear(Z)V

    .line 244
    :cond_5
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_1
.end method

.method public isReady()Z
    .locals 1

    .prologue
    .line 1043
    iget-boolean v0, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mIsReady:Z

    return v0
.end method

.method public isRenderingPaused()Z
    .locals 1

    .prologue
    .line 735
    iget-boolean v0, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mRenderingPaused:Z

    return v0
.end method

.method public isStereo3dMode()Z
    .locals 2

    .prologue
    .line 1034
    iget v0, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mCameraEyeSeparation:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public pauseRendering()V
    .locals 1

    .prologue
    .line 716
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mRenderingPaused:Z

    .line 717
    invoke-static {}, Lcom/mediatek/ngin3d/animation/MasterClock;->getDefault()Lcom/mediatek/ngin3d/animation/MasterClock;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mediatek/ngin3d/animation/MasterClock;->pause()V

    .line 718
    return-void
.end method

.method public removeAnimationController(Lcom/mediatek/j3m/AnimationController;)V
    .locals 1
    .param p1, "controller"    # Lcom/mediatek/j3m/AnimationController;

    .prologue
    .line 614
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mAnimationControllers:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 615
    return-void
.end method

.method public render()Z
    .locals 15

    .prologue
    .line 651
    iget-boolean v9, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mRenderingPaused:Z

    if-eqz v9, :cond_0

    .line 652
    const/4 v2, 0x0

    .line 709
    :goto_0
    return v2

    .line 656
    :cond_0
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v6

    .line 657
    .local v6, "time":J
    iget-wide v10, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mLastTime:J

    sub-long v10, v6, v10

    long-to-float v9, v10

    const v10, 0x4e6e6b28    # 1.0E9f

    div-float v3, v9, v10

    .line 658
    .local v3, "dt":F
    iput-wide v6, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mLastTime:J

    .line 661
    invoke-static {}, Lcom/mediatek/ngin3d/animation/MasterClock;->getDefault()Lcom/mediatek/ngin3d/animation/MasterClock;

    move-result-object v9

    invoke-virtual {v9}, Lcom/mediatek/ngin3d/animation/MasterClock;->tick()V

    .line 664
    iget-object v9, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mAnimationControllers:Ljava/util/Set;

    invoke-interface {v9}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :cond_1
    :goto_1
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-nez v10, :cond_3

    .line 674
    invoke-static {}, Lcom/mediatek/ngin3d/Transaction;->applyOperations()V

    .line 677
    iget-object v9, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mStage:Lcom/mediatek/ngin3d/Stage;

    invoke-virtual {v9}, Lcom/mediatek/ngin3d/Stage;->isDirty()Z

    move-result v9

    if-nez v9, :cond_4

    iget-object v9, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mStage:Lcom/mediatek/ngin3d/Stage;

    invoke-virtual {v9}, Lcom/mediatek/ngin3d/Stage;->isAnimationStarted()Z

    move-result v9

    if-nez v9, :cond_4

    const/4 v2, 0x0

    .line 680
    .local v2, "dirty":Z
    :goto_2
    iget-object v9, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mStage:Lcom/mediatek/ngin3d/Stage;

    invoke-virtual {v9, p0}, Lcom/mediatek/ngin3d/Stage;->applyChanges(Lcom/mediatek/ngin3d/presentation/PresentationEngine;)V

    .line 683
    iget-object v9, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mAssetPool:Lcom/mediatek/j3m/AssetPool;

    invoke-interface {v9}, Lcom/mediatek/j3m/AssetPool;->flush()V

    .line 685
    iget-object v9, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mStage:Lcom/mediatek/ngin3d/Stage;

    invoke-virtual {v9}, Lcom/mediatek/ngin3d/Stage;->getBackgroundColor()Lcom/mediatek/ngin3d/Color;

    move-result-object v0

    .line 687
    .local v0, "bkgColor":Lcom/mediatek/ngin3d/Color;
    iget-object v9, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mRenderBlocks:[Lcom/mediatek/j3m/RenderBlock;

    const/4 v10, 0x0

    aget-object v9, v9, v10

    .line 688
    iget v10, v0, Lcom/mediatek/ngin3d/Color;->red:I

    int-to-float v10, v10

    const/high16 v11, 0x437f0000    # 255.0f

    div-float/2addr v10, v11

    iget v11, v0, Lcom/mediatek/ngin3d/Color;->green:I

    int-to-float v11, v11

    const/high16 v12, 0x437f0000    # 255.0f

    div-float/2addr v11, v12

    .line 689
    iget v12, v0, Lcom/mediatek/ngin3d/Color;->blue:I

    int-to-float v12, v12

    const/high16 v13, 0x437f0000    # 255.0f

    div-float/2addr v12, v13

    iget v13, v0, Lcom/mediatek/ngin3d/Color;->alpha:I

    int-to-float v13, v13

    const/high16 v14, 0x437f0000    # 255.0f

    div-float/2addr v13, v14

    .line 687
    invoke-interface {v9, v10, v11, v12, v13}, Lcom/mediatek/j3m/RenderBlock;->setBackgroundColour(FFFF)V

    .line 691
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v10

    iget-wide v12, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mTimeOrigin:J

    sub-long/2addr v10, v12

    long-to-float v9, v10

    .line 692
    const v10, 0x4e6e6b28    # 1.0E9f

    .line 691
    div-float v8, v9, v10

    .line 693
    .local v8, "updateTime":F
    iget-object v9, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mRenderBlockGroup:Lcom/mediatek/j3m/RenderBlockGroup;

    invoke-interface {v9, v8}, Lcom/mediatek/j3m/RenderBlockGroup;->update(F)V

    .line 694
    iget-object v9, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mRenderBlockGroup:Lcom/mediatek/j3m/RenderBlockGroup;

    invoke-interface {v9}, Lcom/mediatek/j3m/RenderBlockGroup;->render()V

    .line 697
    iget-object v9, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mFpsLimiter:Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine$FpsLimiter;

    invoke-static {v9}, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine$FpsLimiter;->access$0(Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine$FpsLimiter;)V

    .line 699
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v4

    .line 700
    .local v4, "now":J
    iget-wide v10, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mFrameCountingStartTimeNs:J

    const-wide/16 v12, 0x0

    cmp-long v9, v10, v12

    if-nez v9, :cond_5

    .line 701
    iput-wide v4, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mFrameCountingStartTimeNs:J

    .line 707
    :cond_2
    :goto_3
    iget v9, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mFrameCount:I

    add-int/lit8 v9, v9, 0x1

    iput v9, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mFrameCount:I

    goto/16 :goto_0

    .line 664
    .end local v0    # "bkgColor":Lcom/mediatek/ngin3d/Color;
    .end local v2    # "dirty":Z
    .end local v4    # "now":J
    .end local v8    # "updateTime":F
    :cond_3
    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mediatek/j3m/AnimationController;

    .line 665
    .local v1, "controller":Lcom/mediatek/j3m/AnimationController;
    invoke-interface {v1, v3}, Lcom/mediatek/j3m/AnimationController;->update(F)V

    .line 667
    invoke-interface {v1}, Lcom/mediatek/j3m/AnimationController;->getEnabled()Z

    move-result v10

    if-eqz v10, :cond_1

    invoke-interface {v1}, Lcom/mediatek/j3m/AnimationController;->isFinished()Z

    move-result v10

    if-eqz v10, :cond_1

    .line 669
    const/4 v10, 0x0

    invoke-interface {v1, v10}, Lcom/mediatek/j3m/AnimationController;->stop(Z)V

    goto/16 :goto_1

    .line 677
    .end local v1    # "controller":Lcom/mediatek/j3m/AnimationController;
    :cond_4
    const/4 v2, 0x1

    goto :goto_2

    .line 702
    .restart local v0    # "bkgColor":Lcom/mediatek/ngin3d/Color;
    .restart local v2    # "dirty":Z
    .restart local v4    # "now":J
    .restart local v8    # "updateTime":F
    :cond_5
    iget-wide v10, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mFrameCountingStartTimeNs:J

    sub-long v10, v4, v10

    const-wide/32 v12, 0x3b9aca00

    cmp-long v9, v10, v12

    if-lez v9, :cond_2

    .line 703
    iget v9, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mFrameCount:I

    int-to-double v10, v9

    const-wide v12, 0x41cdcd6500000000L    # 1.0E9

    mul-double/2addr v10, v12

    iget-wide v12, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mFrameCountingStartTimeNs:J

    sub-long v12, v4, v12

    long-to-double v12, v12

    div-double/2addr v10, v12

    iput-wide v10, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mFPS:D

    .line 704
    iput-wide v4, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mFrameCountingStartTimeNs:J

    .line 705
    const/4 v9, 0x0

    iput v9, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mFrameCount:I

    goto :goto_3
.end method

.method public requestRender()V
    .locals 1

    .prologue
    .line 747
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mRenderCallback:Lcom/mediatek/ngin3d/presentation/PresentationEngine$RenderCallback;

    if-eqz v0, :cond_0

    .line 748
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mRenderCallback:Lcom/mediatek/ngin3d/presentation/PresentationEngine$RenderCallback;

    invoke-interface {v0}, Lcom/mediatek/ngin3d/presentation/PresentationEngine$RenderCallback;->requestRender()V

    .line 750
    :cond_0
    return-void
.end method

.method public resize(II)V
    .locals 7
    .param p1, "width"    # I
    .param p2, "height"    # I

    .prologue
    const/4 v6, 0x0

    .line 593
    iput p1, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mWidth:I

    .line 594
    iput p2, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mHeight:I

    .line 595
    invoke-direct {p0}, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->updateCamera()V

    .line 598
    iget-object v2, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mRenderBlocks:[Lcom/mediatek/j3m/RenderBlock;

    array-length v3, v2

    const/4 v1, 0x0

    :goto_0
    if-lt v1, v3, :cond_0

    .line 601
    return-void

    .line 598
    :cond_0
    aget-object v0, v2, v1

    .line 599
    .local v0, "block":Lcom/mediatek/j3m/RenderBlock;
    iget v4, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mWidth:I

    int-to-float v4, v4

    iget v5, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mHeight:I

    int-to-float v5, v5

    invoke-interface {v0, v6, v6, v4, v5}, Lcom/mediatek/j3m/RenderBlock;->setViewport(FFFF)V

    .line 598
    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method

.method public resumeRendering()V
    .locals 2

    .prologue
    .line 724
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mRenderingPaused:Z

    .line 725
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mLastTime:J

    .line 726
    invoke-static {}, Lcom/mediatek/ngin3d/animation/MasterClock;->getDefault()Lcom/mediatek/ngin3d/animation/MasterClock;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mediatek/ngin3d/animation/MasterClock;->resume()V

    .line 727
    return-void
.end method

.method public setCamera(Lcom/mediatek/ngin3d/Point;Lcom/mediatek/ngin3d/Point;)V
    .locals 0
    .param p1, "pos"    # Lcom/mediatek/ngin3d/Point;
    .param p2, "lookAt"    # Lcom/mediatek/ngin3d/Point;

    .prologue
    .line 517
    iput-object p1, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mCameraPos:Lcom/mediatek/ngin3d/Point;

    .line 518
    iput-object p2, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mCameraLookAt:Lcom/mediatek/ngin3d/Point;

    .line 520
    invoke-direct {p0}, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->updateCamera()V

    .line 521
    return-void
.end method

.method public setCameraFov(F)V
    .locals 2
    .param p1, "fov"    # F

    .prologue
    .line 387
    float-to-double v0, p1

    invoke-static {v0, v1}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v0

    double-to-float v0, v0

    iput v0, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mCameraFov:F

    .line 388
    invoke-direct {p0}, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->updateCamera()V

    .line 389
    return-void
.end method

.method public setCameraWidth(F)V
    .locals 0
    .param p1, "width"    # F

    .prologue
    .line 395
    iput p1, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mCameraWidth:F

    .line 396
    invoke-direct {p0}, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->updateCamera()V

    .line 397
    return-void
.end method

.method public setCameraZ(F)V
    .locals 1
    .param p1, "zCamera"    # F

    .prologue
    .line 379
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mCameraPos:Lcom/mediatek/ngin3d/Point;

    iput p1, v0, Lcom/mediatek/ngin3d/Point;->z:F

    .line 380
    invoke-direct {p0}, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->updateCamera()V

    .line 381
    return-void
.end method

.method public setClipDistances(FF)V
    .locals 0
    .param p1, "zNear"    # F
    .param p2, "zFar"    # F

    .prologue
    .line 369
    iput p1, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mZNear:F

    .line 370
    iput p2, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mZFar:F

    .line 371
    invoke-direct {p0}, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->updateCamera()V

    .line 372
    return-void
.end method

.method public setDebugCamera(Ljava/lang/String;)V
    .locals 6
    .param p1, "name"    # Ljava/lang/String;

    .prologue
    const/4 v2, 0x0

    .line 531
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 532
    iget-object v3, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mRenderBlocks:[Lcom/mediatek/j3m/RenderBlock;

    array-length v4, v3

    :goto_0
    if-lt v2, v4, :cond_1

    .line 544
    :cond_0
    return-void

    .line 532
    :cond_1
    aget-object v0, v3, v2

    .line 533
    .local v0, "block":Lcom/mediatek/j3m/RenderBlock;
    iget-object v5, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mCamera:Lcom/mediatek/j3m/Camera;

    invoke-interface {v0, v5}, Lcom/mediatek/j3m/RenderBlock;->setCamera(Lcom/mediatek/j3m/Camera;)V

    .line 532
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 536
    .end local v0    # "block":Lcom/mediatek/j3m/RenderBlock;
    :cond_2
    iget-object v3, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mRootNode:Lcom/mediatek/j3m/SceneNode;

    invoke-interface {v3, p1}, Lcom/mediatek/j3m/SceneNode;->find(Ljava/lang/String;)Lcom/mediatek/j3m/SceneNode;

    move-result-object v1

    .line 538
    .local v1, "node":Lcom/mediatek/j3m/SceneNode;
    const-class v3, Lcom/mediatek/j3m/Camera;

    invoke-virtual {v3, v1}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 539
    iget-object v4, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mRenderBlocks:[Lcom/mediatek/j3m/RenderBlock;

    array-length v5, v4

    move v3, v2

    :goto_1
    if-ge v3, v5, :cond_0

    aget-object v0, v4, v3

    .restart local v0    # "block":Lcom/mediatek/j3m/RenderBlock;
    move-object v2, v1

    .line 540
    check-cast v2, Lcom/mediatek/j3m/Camera;

    invoke-interface {v0, v2}, Lcom/mediatek/j3m/RenderBlock;->setCamera(Lcom/mediatek/j3m/Camera;)V

    .line 539
    add-int/lit8 v2, v3, 0x1

    move v3, v2

    goto :goto_1
.end method

.method public setFogColor(Lcom/mediatek/ngin3d/Color;)V
    .locals 7
    .param p1, "color"    # Lcom/mediatek/ngin3d/Color;

    .prologue
    const/high16 v6, 0x437f0000    # 255.0f

    .line 636
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mRenderer:Lcom/mediatek/j3m/Renderer;

    const-string v1, "FOG_COLOUR"

    .line 637
    iget v2, p1, Lcom/mediatek/ngin3d/Color;->red:I

    int-to-float v2, v2

    div-float/2addr v2, v6

    iget v3, p1, Lcom/mediatek/ngin3d/Color;->green:I

    int-to-float v3, v3

    div-float/2addr v3, v6

    .line 638
    iget v4, p1, Lcom/mediatek/ngin3d/Color;->blue:I

    int-to-float v4, v4

    div-float/2addr v4, v6

    iget v5, p1, Lcom/mediatek/ngin3d/Color;->alpha:I

    int-to-float v5, v5

    div-float/2addr v5, v6

    .line 636
    invoke-interface/range {v0 .. v5}, Lcom/mediatek/j3m/Renderer;->setProperty(Ljava/lang/String;FFFF)V

    .line 639
    return-void
.end method

.method public setFogDensity(F)V
    .locals 2
    .param p1, "density"    # F

    .prologue
    .line 627
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mRenderer:Lcom/mediatek/j3m/Renderer;

    const-string v1, "FOG_DENSITY"

    invoke-interface {v0, v1, p1}, Lcom/mediatek/j3m/Renderer;->setProperty(Ljava/lang/String;F)V

    .line 628
    return-void
.end method

.method public setMaxFPS(I)V
    .locals 0
    .param p1, "fps"    # I

    .prologue
    .line 1063
    iput p1, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mMaxFPS:I

    .line 1064
    return-void
.end method

.method public setProjectionMode(I)V
    .locals 0
    .param p1, "mode"    # I

    .prologue
    .line 361
    iput p1, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mProjectionMode:I

    .line 362
    invoke-direct {p0}, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->updateCamera()V

    .line 363
    return-void
.end method

.method public setRenderCallback(Lcom/mediatek/ngin3d/presentation/PresentationEngine$RenderCallback;)V
    .locals 0
    .param p1, "render"    # Lcom/mediatek/ngin3d/presentation/PresentationEngine$RenderCallback;

    .prologue
    .line 739
    invoke-static {p1}, Lcom/mediatek/ngin3d/Transaction;->setRenderCallback(Lcom/mediatek/ngin3d/presentation/PresentationEngine$RenderCallback;)V

    .line 740
    iput-object p1, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mRenderCallback:Lcom/mediatek/ngin3d/presentation/PresentationEngine$RenderCallback;

    .line 741
    return-void
.end method

.method public uninitialize()V
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 298
    const-string v0, "J3mPresentationEngine"

    const-string v1, "J3mPresentationEngine uninitialize "

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 299
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mIsReady:Z

    .line 300
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mStage:Lcom/mediatek/ngin3d/Stage;

    invoke-virtual {v0}, Lcom/mediatek/ngin3d/Stage;->unrealize()V

    .line 303
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mAssetPool:Lcom/mediatek/j3m/AssetPool;

    if-eqz v0, :cond_0

    .line 304
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mAssetPool:Lcom/mediatek/j3m/AssetPool;

    invoke-interface {v0}, Lcom/mediatek/j3m/AssetPool;->release()V

    .line 308
    :cond_0
    invoke-static {}, Lcom/mediatek/ngin3d/animation/MasterClock;->getDefault()Lcom/mediatek/ngin3d/animation/MasterClock;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mediatek/ngin3d/animation/MasterClock;->tick()V

    .line 311
    invoke-virtual {p0, v2}, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->setRenderCallback(Lcom/mediatek/ngin3d/presentation/PresentationEngine$RenderCallback;)V

    .line 312
    iput-object v2, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mRenderer:Lcom/mediatek/j3m/Renderer;

    .line 313
    iput-object v2, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mAssetPool:Lcom/mediatek/j3m/AssetPool;

    .line 314
    iput-object v2, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mTrueRootNode:Lcom/mediatek/j3m/SceneNode;

    .line 315
    iput-object v2, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mRootNode:Lcom/mediatek/j3m/SceneNode;

    .line 316
    iput-object v2, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mCamera:Lcom/mediatek/j3m/Camera;

    .line 317
    iput-object v2, p0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->mCameraPos:Lcom/mediatek/ngin3d/Point;

    .line 318
    return-void
.end method
