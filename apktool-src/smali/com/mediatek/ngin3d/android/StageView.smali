.class public Lcom/mediatek/ngin3d/android/StageView;
.super Landroid/opengl/GLSurfaceView;
.source "StageView.java"

# interfaces
.implements Landroid/opengl/GLSurfaceView$Renderer;


# static fields
.field private static final DEFAULT_CAM_DIST:F = 1111.0f

.field public static final INVALID_TIME:J = -0x1L

.field private static final TAG:Ljava/lang/String; = "StageView"

.field private static sPixelDensity:F


# instance fields
.field private mCacheDir:Ljava/lang/String;

.field private mFPSLayer:Lcom/mediatek/ngin3d/Layer;

.field private mFirstOnDrawFrameTime:J

.field private mGLThread:Ljava/lang/Thread;

.field private mLibDir:Ljava/lang/String;

.field private final mPresentationEngine:Lcom/mediatek/ngin3d/presentation/PresentationEngine;

.field private mResources:Landroid/content/res/Resources;

.field private mShowFPS:Z

.field protected final mStage:Lcom/mediatek/ngin3d/Stage;

.field private final mSurfaceReadyLock:Ljava/lang/Object;

.field private mTextFPS:Lcom/mediatek/ngin3d/Text;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 87
    const/high16 v0, -0x40800000    # -1.0f

    sput v0, Lcom/mediatek/ngin3d/android/StageView;->sPixelDensity:F

    .line 76
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    .line 97
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/mediatek/ngin3d/android/StageView;-><init>(Landroid/content/Context;Lcom/mediatek/ngin3d/Stage;)V

    .line 98
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;

    .prologue
    .line 107
    new-instance v0, Lcom/mediatek/ngin3d/Stage;

    invoke-direct {v0}, Lcom/mediatek/ngin3d/Stage;-><init>()V

    const/4 v1, 0x1

    invoke-direct {p0, p1, p2, v0, v1}, Lcom/mediatek/ngin3d/android/StageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;Lcom/mediatek/ngin3d/Stage;Z)V

    .line 108
    return-void
.end method

.method private constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;Lcom/mediatek/ngin3d/Stage;Z)V
    .locals 10
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;
    .param p3, "stage"    # Lcom/mediatek/ngin3d/Stage;
    .param p4, "antiAlias"    # Z

    .prologue
    const/4 v8, 0x1

    const/4 v9, 0x0

    const/16 v1, 0x8

    .line 151
    invoke-direct {p0, p1, p2}, Landroid/opengl/GLSurfaceView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 525
    const-wide/16 v2, -0x1

    iput-wide v2, p0, Lcom/mediatek/ngin3d/android/StageView;->mFirstOnDrawFrameTime:J

    .line 624
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/mediatek/ngin3d/android/StageView;->mSurfaceReadyLock:Ljava/lang/Object;

    .line 152
    if-nez p3, :cond_1

    .line 153
    new-instance v0, Lcom/mediatek/ngin3d/Stage;

    invoke-static {}, Lcom/mediatek/ngin3d/android/AndroidUiHandler;->create()Lcom/mediatek/ngin3d/UiHandler;

    move-result-object v2

    invoke-direct {v0, v2}, Lcom/mediatek/ngin3d/Stage;-><init>(Lcom/mediatek/ngin3d/UiHandler;)V

    iput-object v0, p0, Lcom/mediatek/ngin3d/android/StageView;->mStage:Lcom/mediatek/ngin3d/Stage;

    .line 158
    :goto_0
    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Lcom/mediatek/ngin3d/android/StageView;->setEGLContextClientVersion(I)V

    .line 159
    if-eqz p4, :cond_2

    .line 160
    new-instance v0, Lcom/mediatek/ngin3d/android/MultisampleConfigChooser;

    invoke-direct {v0}, Lcom/mediatek/ngin3d/android/MultisampleConfigChooser;-><init>()V

    invoke-virtual {p0, v0}, Lcom/mediatek/ngin3d/android/StageView;->setEGLConfigChooser(Landroid/opengl/GLSurfaceView$EGLConfigChooser;)V

    .line 165
    :goto_1
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/android/StageView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v0

    const/4 v1, -0x3

    invoke-interface {v0, v1}, Landroid/view/SurfaceHolder;->setFormat(I)V

    .line 166
    invoke-virtual {p0, v8}, Lcom/mediatek/ngin3d/android/StageView;->setZOrderOnTop(Z)V

    .line 168
    invoke-virtual {p0, p0}, Lcom/mediatek/ngin3d/android/StageView;->setRenderer(Landroid/opengl/GLSurfaceView$Renderer;)V

    .line 169
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/ngin3d/android/StageView;->mResources:Landroid/content/res/Resources;

    .line 170
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/StageView;->mStage:Lcom/mediatek/ngin3d/Stage;

    invoke-static {v0}, Lcom/mediatek/ngin3d/Ngin3d;->createPresentationEngine(Lcom/mediatek/ngin3d/Stage;)Lcom/mediatek/ngin3d/presentation/PresentationEngine;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/ngin3d/android/StageView;->mPresentationEngine:Lcom/mediatek/ngin3d/presentation/PresentationEngine;

    .line 172
    invoke-virtual {p1}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 173
    invoke-virtual {p1}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/ngin3d/android/StageView;->mCacheDir:Ljava/lang/String;

    .line 175
    :cond_0
    const-string v0, "debug.ngin3d.enable"

    invoke-static {v0, v9}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v7

    .line 176
    .local v7, "debugOptions":I
    and-int/lit8 v0, v7, 0x1

    if-eqz v0, :cond_3

    move v0, v8

    :goto_2
    iput-boolean v0, p0, Lcom/mediatek/ngin3d/android/StageView;->mShowFPS:Z

    .line 179
    iget-boolean v0, p0, Lcom/mediatek/ngin3d/android/StageView;->mShowFPS:Z

    if-eqz v0, :cond_4

    .line 180
    invoke-virtual {p0, v8}, Lcom/mediatek/ngin3d/android/StageView;->setRenderMode(I)V

    .line 181
    invoke-direct {p0}, Lcom/mediatek/ngin3d/android/StageView;->setupFPSText()V

    .line 185
    :goto_3
    return-void

    .line 155
    .end local v7    # "debugOptions":I
    :cond_1
    iput-object p3, p0, Lcom/mediatek/ngin3d/android/StageView;->mStage:Lcom/mediatek/ngin3d/Stage;

    goto :goto_0

    .line 162
    :cond_2
    const/16 v5, 0x10

    move-object v0, p0

    move v2, v1

    move v3, v1

    move v4, v1

    move v6, v1

    invoke-virtual/range {v0 .. v6}, Lcom/mediatek/ngin3d/android/StageView;->setEGLConfigChooser(IIIIII)V

    goto :goto_1

    .restart local v7    # "debugOptions":I
    :cond_3
    move v0, v9

    .line 176
    goto :goto_2

    .line 183
    :cond_4
    invoke-virtual {p0, v9}, Lcom/mediatek/ngin3d/android/StageView;->setRenderMode(I)V

    goto :goto_3
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;Z)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;
    .param p3, "antiAlias"    # Z

    .prologue
    .line 118
    new-instance v0, Lcom/mediatek/ngin3d/Stage;

    invoke-direct {v0}, Lcom/mediatek/ngin3d/Stage;-><init>()V

    invoke-direct {p0, p1, p2, v0, p3}, Lcom/mediatek/ngin3d/android/StageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;Lcom/mediatek/ngin3d/Stage;Z)V

    .line 119
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/mediatek/ngin3d/Stage;)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "stage"    # Lcom/mediatek/ngin3d/Stage;

    .prologue
    .line 128
    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-direct {p0, p1, v0, p2, v1}, Lcom/mediatek/ngin3d/android/StageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;Lcom/mediatek/ngin3d/Stage;Z)V

    .line 129
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/mediatek/ngin3d/Stage;Z)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "stage"    # Lcom/mediatek/ngin3d/Stage;
    .param p3, "antiAlias"    # Z

    .prologue
    .line 139
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0, p2, p3}, Lcom/mediatek/ngin3d/android/StageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;Lcom/mediatek/ngin3d/Stage;Z)V

    .line 140
    return-void
.end method

.method static synthetic access$0(Lcom/mediatek/ngin3d/android/StageView;)Lcom/mediatek/ngin3d/presentation/PresentationEngine;
    .locals 1

    .prologue
    .line 82
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/StageView;->mPresentationEngine:Lcom/mediatek/ngin3d/presentation/PresentationEngine;

    return-object v0
.end method

.method public static dpToPixel(Landroid/content/Context;F)F
    .locals 4
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "dp"    # F

    .prologue
    .line 220
    const-class v2, Lcom/mediatek/ngin3d/android/StageView;

    monitor-enter v2

    .line 221
    :try_start_0
    sget v1, Lcom/mediatek/ngin3d/android/StageView;->sPixelDensity:F

    const/4 v3, 0x0

    cmpg-float v1, v1, v3

    if-gez v1, :cond_0

    .line 222
    new-instance v0, Landroid/util/DisplayMetrics;

    invoke-direct {v0}, Landroid/util/DisplayMetrics;-><init>()V

    .line 223
    .local v0, "metrics":Landroid/util/DisplayMetrics;
    check-cast p0, Landroid/app/Activity;

    .end local p0    # "context":Landroid/content/Context;
    invoke-virtual {p0}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v1

    .line 224
    invoke-interface {v1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V

    .line 225
    iget v1, v0, Landroid/util/DisplayMetrics;->density:F

    sput v1, Lcom/mediatek/ngin3d/android/StageView;->sPixelDensity:F

    .line 227
    .end local v0    # "metrics":Landroid/util/DisplayMetrics;
    :cond_0
    sget v1, Lcom/mediatek/ngin3d/android/StageView;->sPixelDensity:F

    mul-float/2addr v1, p1

    monitor-exit v2

    return v1

    .line 220
    :catchall_0
    move-exception v1

    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public static dpToPixel(Landroid/content/Context;I)I
    .locals 2
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "dp"    # I

    .prologue
    .line 239
    int-to-float v0, p1

    invoke-static {p0, v0}, Lcom/mediatek/ngin3d/android/StageView;->dpToPixel(Landroid/content/Context;F)F

    move-result v0

    const/high16 v1, 0x3f000000    # 0.5f

    add-float/2addr v0, v1

    float-to-int v0, v0

    return v0
.end method

.method private setupFPSText()V
    .locals 5

    .prologue
    const/4 v4, 0x0

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v3, 0x1

    .line 191
    new-instance v0, Lcom/mediatek/ngin3d/Text;

    const-string v1, ""

    invoke-direct {v0, v1, v3}, Lcom/mediatek/ngin3d/Text;-><init>(Ljava/lang/String;Z)V

    iput-object v0, p0, Lcom/mediatek/ngin3d/android/StageView;->mTextFPS:Lcom/mediatek/ngin3d/Text;

    .line 192
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/StageView;->mTextFPS:Lcom/mediatek/ngin3d/Text;

    new-instance v1, Lcom/mediatek/ngin3d/Point;

    invoke-direct {v1, v2, v2}, Lcom/mediatek/ngin3d/Point;-><init>(FF)V

    invoke-virtual {v0, v1}, Lcom/mediatek/ngin3d/Text;->setAnchorPoint(Lcom/mediatek/ngin3d/Point;)V

    .line 193
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/StageView;->mTextFPS:Lcom/mediatek/ngin3d/Text;

    sget-object v1, Lcom/mediatek/ngin3d/Color;->YELLOW:Lcom/mediatek/ngin3d/Color;

    invoke-virtual {v0, v1}, Lcom/mediatek/ngin3d/Text;->setTextColor(Lcom/mediatek/ngin3d/Color;)V

    .line 194
    new-instance v0, Lcom/mediatek/ngin3d/Layer;

    invoke-direct {v0}, Lcom/mediatek/ngin3d/Layer;-><init>()V

    iput-object v0, p0, Lcom/mediatek/ngin3d/android/StageView;->mFPSLayer:Lcom/mediatek/ngin3d/Layer;

    .line 195
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/StageView;->mFPSLayer:Lcom/mediatek/ngin3d/Layer;

    new-array v1, v3, [Lcom/mediatek/ngin3d/Actor;

    iget-object v2, p0, Lcom/mediatek/ngin3d/android/StageView;->mTextFPS:Lcom/mediatek/ngin3d/Text;

    aput-object v2, v1, v4

    invoke-virtual {v0, v1}, Lcom/mediatek/ngin3d/Layer;->add([Lcom/mediatek/ngin3d/Actor;)V

    .line 196
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/StageView;->mStage:Lcom/mediatek/ngin3d/Stage;

    new-array v1, v3, [Lcom/mediatek/ngin3d/Actor;

    iget-object v2, p0, Lcom/mediatek/ngin3d/android/StageView;->mFPSLayer:Lcom/mediatek/ngin3d/Layer;

    aput-object v2, v1, v4

    invoke-virtual {v0, v1}, Lcom/mediatek/ngin3d/Stage;->add([Lcom/mediatek/ngin3d/Actor;)V

    .line 197
    return-void
.end method


# virtual methods
.method public enableStereoscopic3D(Z)V
    .locals 2
    .param p1, "enable"    # Z

    .prologue
    .line 348
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/StageView;->mStage:Lcom/mediatek/ngin3d/Stage;

    const v1, 0x448ae000    # 1111.0f

    invoke-virtual {v0, p1, v1}, Lcom/mediatek/ngin3d/Stage;->setStereo3D(ZF)V

    .line 349
    return-void
.end method

.method public enableStereoscopic3D(ZF)V
    .locals 1
    .param p1, "enable"    # Z
    .param p2, "focalDistance"    # F

    .prologue
    .line 359
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/StageView;->mStage:Lcom/mediatek/ngin3d/Stage;

    invoke-virtual {v0, p1, p2}, Lcom/mediatek/ngin3d/Stage;->setStereo3D(ZF)V

    .line 360
    return-void
.end method

.method public enableStereoscopic3D(ZFF)V
    .locals 1
    .param p1, "enable"    # Z
    .param p2, "focalDistance"    # F
    .param p3, "intensity"    # F

    .prologue
    .line 372
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/StageView;->mStage:Lcom/mediatek/ngin3d/Stage;

    invoke-virtual {v0, p1, p2, p3}, Lcom/mediatek/ngin3d/Stage;->setStereo3D(ZFF)V

    .line 373
    return-void
.end method

.method public getFPS()D
    .locals 2

    .prologue
    .line 325
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/StageView;->mPresentationEngine:Lcom/mediatek/ngin3d/presentation/PresentationEngine;

    invoke-interface {v0}, Lcom/mediatek/ngin3d/presentation/PresentationEngine;->getFPS()D

    move-result-wide v0

    return-wide v0
.end method

.method public getFirstOnDrawTime()J
    .locals 2

    .prologue
    .line 533
    iget-wide v0, p0, Lcom/mediatek/ngin3d/android/StageView;->mFirstOnDrawFrameTime:J

    return-wide v0
.end method

.method public getPresentationEngine()Lcom/mediatek/ngin3d/presentation/PresentationEngine;
    .locals 1

    .prologue
    .line 335
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/StageView;->mPresentationEngine:Lcom/mediatek/ngin3d/presentation/PresentationEngine;

    return-object v0
.end method

.method public getScreenShot()Landroid/graphics/Bitmap;
    .locals 4

    .prologue
    .line 418
    new-instance v2, Ljava/util/concurrent/FutureTask;

    new-instance v3, Lcom/mediatek/ngin3d/android/StageView$1;

    invoke-direct {v3, p0}, Lcom/mediatek/ngin3d/android/StageView$1;-><init>(Lcom/mediatek/ngin3d/android/StageView;)V

    invoke-direct {v2, v3}, Ljava/util/concurrent/FutureTask;-><init>(Ljava/util/concurrent/Callable;)V

    .line 424
    .local v2, "task":Ljava/util/concurrent/FutureTask;, "Ljava/util/concurrent/FutureTask<Ljava/lang/Object;>;"
    invoke-virtual {p0, v2}, Lcom/mediatek/ngin3d/android/StageView;->runInGLThread(Ljava/lang/Runnable;)V

    .line 425
    const/4 v1, 0x0

    .line 427
    .local v1, "obj":Ljava/lang/Object;
    :try_start_0
    invoke-virtual {v2}, Ljava/util/concurrent/FutureTask;->get()Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_0 .. :try_end_0} :catch_1

    move-result-object v1

    .line 434
    .end local v1    # "obj":Ljava/lang/Object;
    :goto_0
    instance-of v3, v1, Landroid/graphics/Bitmap;

    if-eqz v3, :cond_0

    .line 435
    check-cast v1, Landroid/graphics/Bitmap;

    .line 437
    :goto_1
    return-object v1

    .line 428
    .restart local v1    # "obj":Ljava/lang/Object;
    :catch_0
    move-exception v0

    .line 429
    .local v0, "e":Ljava/lang/InterruptedException;
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto :goto_0

    .line 430
    .end local v0    # "e":Ljava/lang/InterruptedException;
    :catch_1
    move-exception v0

    .line 431
    .local v0, "e":Ljava/util/concurrent/ExecutionException;
    invoke-virtual {v0}, Ljava/util/concurrent/ExecutionException;->printStackTrace()V

    goto :goto_0

    .line 437
    .end local v0    # "e":Ljava/util/concurrent/ExecutionException;
    .end local v1    # "obj":Ljava/lang/Object;
    :cond_0
    const/4 v1, 0x0

    goto :goto_1
.end method

.method public final getStage()Lcom/mediatek/ngin3d/Stage;
    .locals 1

    .prologue
    .line 316
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/StageView;->mStage:Lcom/mediatek/ngin3d/Stage;

    return-object v0
.end method

.method public isSurfaceReady()Ljava/lang/Boolean;
    .locals 1

    .prologue
    .line 621
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/StageView;->mPresentationEngine:Lcom/mediatek/ngin3d/presentation/PresentationEngine;

    invoke-interface {v0}, Lcom/mediatek/ngin3d/presentation/PresentationEngine;->isReady()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method

.method public onDrawFrame(Ljavax/microedition/khronos/opengles/GL10;)V
    .locals 7
    .param p1, "gl"    # Ljavax/microedition/khronos/opengles/GL10;

    .prologue
    const/4 v6, 0x0

    .line 546
    iget-wide v2, p0, Lcom/mediatek/ngin3d/android/StageView;->mFirstOnDrawFrameTime:J

    const-wide/16 v4, -0x1

    cmp-long v1, v2, v4

    if-nez v1, :cond_0

    .line 547
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    iput-wide v2, p0, Lcom/mediatek/ngin3d/android/StageView;->mFirstOnDrawFrameTime:J

    .line 548
    const-string v1, "StageView"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "onDrawFrame() invoked @"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v4, p0, Lcom/mediatek/ngin3d/android/StageView;->mFirstOnDrawFrameTime:J

    invoke-virtual {v2, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 551
    :cond_0
    iget-boolean v1, p0, Lcom/mediatek/ngin3d/android/StageView;->mShowFPS:Z

    if-eqz v1, :cond_3

    .line 552
    iget-object v1, p0, Lcom/mediatek/ngin3d/android/StageView;->mTextFPS:Lcom/mediatek/ngin3d/Text;

    const-string v2, "FPS: %.2f"

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    iget-object v4, p0, Lcom/mediatek/ngin3d/android/StageView;->mPresentationEngine:Lcom/mediatek/ngin3d/presentation/PresentationEngine;

    invoke-interface {v4}, Lcom/mediatek/ngin3d/presentation/PresentationEngine;->getFPS()D

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v4

    aput-object v4, v3, v6

    invoke-static {v2, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/mediatek/ngin3d/Text;->setText(Ljava/lang/String;)V

    .line 553
    iget-object v1, p0, Lcom/mediatek/ngin3d/android/StageView;->mPresentationEngine:Lcom/mediatek/ngin3d/presentation/PresentationEngine;

    invoke-interface {v1}, Lcom/mediatek/ngin3d/presentation/PresentationEngine;->render()Z

    .line 561
    :cond_1
    :goto_0
    const-string v1, "debug.ngin3d.enable"

    invoke-static {v1, v6}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v0

    .line 562
    .local v0, "debugOptions":I
    and-int/lit8 v1, v0, 0x2

    if-eqz v1, :cond_2

    .line 563
    iget-object v1, p0, Lcom/mediatek/ngin3d/android/StageView;->mStage:Lcom/mediatek/ngin3d/Stage;

    invoke-virtual {v1}, Lcom/mediatek/ngin3d/Stage;->dump()Ljava/lang/String;

    .line 565
    :cond_2
    return-void

    .line 555
    .end local v0    # "debugOptions":I
    :cond_3
    iget-object v1, p0, Lcom/mediatek/ngin3d/android/StageView;->mPresentationEngine:Lcom/mediatek/ngin3d/presentation/PresentationEngine;

    invoke-interface {v1}, Lcom/mediatek/ngin3d/presentation/PresentationEngine;->render()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 556
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/android/StageView;->requestRender()V

    goto :goto_0
.end method

.method public onPause()V
    .locals 2

    .prologue
    .line 570
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/android/StageView;->pauseRendering()V

    .line 572
    new-instance v0, Ljava/util/concurrent/FutureTask;

    new-instance v1, Lcom/mediatek/ngin3d/android/StageView$3;

    invoke-direct {v1, p0}, Lcom/mediatek/ngin3d/android/StageView$3;-><init>(Lcom/mediatek/ngin3d/android/StageView;)V

    invoke-direct {v0, v1}, Ljava/util/concurrent/FutureTask;-><init>(Ljava/util/concurrent/Callable;)V

    .line 578
    .local v0, "task":Ljava/util/concurrent/FutureTask;, "Ljava/util/concurrent/FutureTask<Ljava/lang/Void;>;"
    invoke-virtual {p0, v0}, Lcom/mediatek/ngin3d/android/StageView;->runInGLThread(Ljava/lang/Runnable;)V

    .line 579
    invoke-super {p0}, Landroid/opengl/GLSurfaceView;->onPause()V

    .line 580
    return-void
.end method

.method public onResume()V
    .locals 2

    .prologue
    .line 584
    invoke-super {p0}, Landroid/opengl/GLSurfaceView;->onResume()V

    .line 585
    const-string v0, "StageView"

    const-string v1, "onResume from activity"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 587
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/android/StageView;->resumeRendering()V

    .line 588
    return-void
.end method

.method public onSurfaceChanged(Ljavax/microedition/khronos/opengles/GL10;II)V
    .locals 6
    .param p1, "gl"    # Ljavax/microedition/khronos/opengles/GL10;
    .param p2, "width"    # I
    .param p3, "height"    # I

    .prologue
    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v4, 0x0

    .line 494
    const-string v0, "StageView"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onSurfaceChanged(width = "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", height = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 496
    invoke-interface {p1, v4, v4, p2, p3}, Ljavax/microedition/khronos/opengles/GL10;->glViewport(IIII)V

    .line 503
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/StageView;->mStage:Lcom/mediatek/ngin3d/Stage;

    const-string v1, "position"

    invoke-virtual {v0, v1}, Lcom/mediatek/ngin3d/Stage;->touchProperty(Ljava/lang/String;)V

    .line 507
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/StageView;->mStage:Lcom/mediatek/ngin3d/Stage;

    const-string v1, "display_area"

    invoke-virtual {v0, v1}, Lcom/mediatek/ngin3d/Stage;->touchProperty(Ljava/lang/String;)V

    .line 509
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/StageView;->mPresentationEngine:Lcom/mediatek/ngin3d/presentation/PresentationEngine;

    invoke-interface {v0, p2, p3}, Lcom/mediatek/ngin3d/presentation/PresentationEngine;->resize(II)V

    .line 511
    iget-boolean v0, p0, Lcom/mediatek/ngin3d/android/StageView;->mShowFPS:Z

    if-eqz v0, :cond_0

    .line 512
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/StageView;->mTextFPS:Lcom/mediatek/ngin3d/Text;

    new-instance v1, Lcom/mediatek/ngin3d/Point;

    int-to-float v2, p2

    int-to-float v3, p3

    invoke-direct {v1, v2, v3}, Lcom/mediatek/ngin3d/Point;-><init>(FF)V

    invoke-virtual {v0, v1}, Lcom/mediatek/ngin3d/Text;->setPosition(Lcom/mediatek/ngin3d/Point;)V

    .line 513
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/StageView;->mFPSLayer:Lcom/mediatek/ngin3d/Layer;

    invoke-virtual {v0, v4}, Lcom/mediatek/ngin3d/Layer;->setProjectionMode(I)V

    .line 514
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/StageView;->mFPSLayer:Lcom/mediatek/ngin3d/Layer;

    new-instance v1, Lcom/mediatek/ngin3d/Point;

    div-int/lit8 v2, p2, 0x2

    int-to-float v2, v2

    div-int/lit8 v3, p3, 0x2

    int-to-float v3, v3

    invoke-direct {v1, v2, v3, v5}, Lcom/mediatek/ngin3d/Point;-><init>(FFF)V

    invoke-virtual {v0, v1}, Lcom/mediatek/ngin3d/Layer;->setCameraPosition(Lcom/mediatek/ngin3d/Point;)V

    .line 515
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/StageView;->mFPSLayer:Lcom/mediatek/ngin3d/Layer;

    new-instance v1, Lcom/mediatek/ngin3d/Point;

    div-int/lit8 v2, p2, 0x2

    int-to-float v2, v2

    div-int/lit8 v3, p3, 0x2

    int-to-float v3, v3

    const/high16 v4, -0x40800000    # -1.0f

    invoke-direct {v1, v2, v3, v4}, Lcom/mediatek/ngin3d/Point;-><init>(FFF)V

    invoke-virtual {v0, v1}, Lcom/mediatek/ngin3d/Layer;->setCameraLookAt(Lcom/mediatek/ngin3d/Point;)V

    .line 516
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/StageView;->mFPSLayer:Lcom/mediatek/ngin3d/Layer;

    invoke-virtual {v0, v5}, Lcom/mediatek/ngin3d/Layer;->setCameraNear(F)V

    .line 517
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/StageView;->mFPSLayer:Lcom/mediatek/ngin3d/Layer;

    const/high16 v1, 0x41200000    # 10.0f

    invoke-virtual {v0, v1}, Lcom/mediatek/ngin3d/Layer;->setCameraFar(F)V

    .line 518
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/StageView;->mFPSLayer:Lcom/mediatek/ngin3d/Layer;

    int-to-float v1, p2

    invoke-virtual {v0, v1}, Lcom/mediatek/ngin3d/Layer;->setCameraWidth(F)V

    .line 522
    :goto_0
    return-void

    .line 520
    :cond_0
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/android/StageView;->requestRender()V

    goto :goto_0
.end method

.method public onSurfaceCreated(Ljavax/microedition/khronos/opengles/GL10;Ljavax/microedition/khronos/egl/EGLConfig;)V
    .locals 6
    .param p1, "gl"    # Ljavax/microedition/khronos/opengles/GL10;
    .param p2, "config"    # Ljavax/microedition/khronos/egl/EGLConfig;

    .prologue
    .line 454
    const-string v0, "StageView"

    const-string v3, "onSurfaceCreated()"

    invoke-static {v0, v3}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 457
    const/4 v0, -0x4

    invoke-static {v0}, Landroid/os/Process;->setThreadPriority(I)V

    .line 458
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/ngin3d/android/StageView;->mGLThread:Ljava/lang/Thread;

    .line 460
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/android/StageView;->getWidth()I

    move-result v1

    .line 461
    .local v1, "w":I
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/android/StageView;->getHeight()I

    move-result v2

    .line 464
    .local v2, "h":I
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/StageView;->mPresentationEngine:Lcom/mediatek/ngin3d/presentation/PresentationEngine;

    new-instance v3, Lcom/mediatek/ngin3d/android/StageView$2;

    invoke-direct {v3, p0}, Lcom/mediatek/ngin3d/android/StageView$2;-><init>(Lcom/mediatek/ngin3d/android/StageView;)V

    invoke-interface {v0, v3}, Lcom/mediatek/ngin3d/presentation/PresentationEngine;->setRenderCallback(Lcom/mediatek/ngin3d/presentation/PresentationEngine$RenderCallback;)V

    .line 470
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/StageView;->mPresentationEngine:Lcom/mediatek/ngin3d/presentation/PresentationEngine;

    iget-object v3, p0, Lcom/mediatek/ngin3d/android/StageView;->mResources:Landroid/content/res/Resources;

    iget-object v4, p0, Lcom/mediatek/ngin3d/android/StageView;->mCacheDir:Ljava/lang/String;

    iget-object v5, p0, Lcom/mediatek/ngin3d/android/StageView;->mLibDir:Ljava/lang/String;

    invoke-interface/range {v0 .. v5}, Lcom/mediatek/ngin3d/presentation/PresentationEngine;->initialize(IILandroid/content/res/Resources;Ljava/lang/String;Ljava/lang/String;)V

    .line 472
    iget-object v3, p0, Lcom/mediatek/ngin3d/android/StageView;->mSurfaceReadyLock:Ljava/lang/Object;

    monitor-enter v3

    .line 473
    :try_start_0
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/StageView;->mSurfaceReadyLock:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    .line 472
    monitor-exit v3

    .line 479
    return-void

    .line 472
    :catchall_0
    move-exception v0

    monitor-exit v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public pauseRendering()V
    .locals 1

    .prologue
    .line 594
    iget-boolean v0, p0, Lcom/mediatek/ngin3d/android/StageView;->mShowFPS:Z

    if-eqz v0, :cond_0

    .line 595
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/mediatek/ngin3d/android/StageView;->setRenderMode(I)V

    .line 598
    :cond_0
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/StageView;->mPresentationEngine:Lcom/mediatek/ngin3d/presentation/PresentationEngine;

    invoke-interface {v0}, Lcom/mediatek/ngin3d/presentation/PresentationEngine;->pauseRendering()V

    .line 599
    return-void
.end method

.method public resumeRendering()V
    .locals 1

    .prologue
    .line 606
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/StageView;->mPresentationEngine:Lcom/mediatek/ngin3d/presentation/PresentationEngine;

    invoke-interface {v0}, Lcom/mediatek/ngin3d/presentation/PresentationEngine;->resumeRendering()V

    .line 608
    iget-boolean v0, p0, Lcom/mediatek/ngin3d/android/StageView;->mShowFPS:Z

    if-eqz v0, :cond_0

    .line 609
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/mediatek/ngin3d/android/StageView;->setRenderMode(I)V

    .line 613
    :goto_0
    return-void

    .line 611
    :cond_0
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/android/StageView;->requestRender()V

    goto :goto_0
.end method

.method public runInGLThread(Ljava/lang/Runnable;)V
    .locals 2
    .param p1, "runnable"    # Ljava/lang/Runnable;

    .prologue
    .line 205
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    iget-object v1, p0, Lcom/mediatek/ngin3d/android/StageView;->mGLThread:Ljava/lang/Thread;

    if-ne v0, v1, :cond_0

    .line 206
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 210
    :goto_0
    return-void

    .line 208
    :cond_0
    invoke-virtual {p0, p1}, Lcom/mediatek/ngin3d/android/StageView;->queueEvent(Ljava/lang/Runnable;)V

    goto :goto_0
.end method

.method public setCacheDir(Landroid/content/Context;Ljava/lang/String;)V
    .locals 7
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "cacheDir"    # Ljava/lang/String;

    .prologue
    .line 268
    if-nez p1, :cond_0

    .line 269
    new-instance v4, Lcom/mediatek/ngin3d/utils/Ngin3dException;

    const-string v5, "The context can not be null"

    invoke-direct {v4, v5}, Lcom/mediatek/ngin3d/utils/Ngin3dException;-><init>(Ljava/lang/String;)V

    throw v4

    .line 271
    :cond_0
    iput-object p2, p0, Lcom/mediatek/ngin3d/android/StageView;->mCacheDir:Ljava/lang/String;

    .line 274
    new-instance v4, Ljava/io/File;

    iget-object v5, p0, Lcom/mediatek/ngin3d/android/StageView;->mCacheDir:Ljava/lang/String;

    invoke-direct {v4, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v4}, Lcom/mediatek/ngin3d/animation/AnimationLoader;->setCacheDir(Ljava/io/File;)V

    .line 277
    new-instance v4, Ljava/lang/StringBuilder;

    iget-object v5, p0, Lcom/mediatek/ngin3d/android/StageView;->mCacheDir:Ljava/lang/String;

    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iput-object v4, p0, Lcom/mediatek/ngin3d/android/StageView;->mLibDir:Ljava/lang/String;

    .line 280
    new-instance v3, Ljava/io/File;

    new-instance v4, Ljava/lang/StringBuilder;

    iget-object v5, p0, Lcom/mediatek/ngin3d/android/StageView;->mLibDir:Ljava/lang/String;

    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v5, "/libja3m.so"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 281
    .local v3, "symbolic":Ljava/io/File;
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :cond_2

    .line 308
    :cond_1
    :goto_0
    return-void

    .line 285
    :cond_2
    new-instance v1, Ljava/io/File;

    iget-object v4, p0, Lcom/mediatek/ngin3d/android/StageView;->mLibDir:Ljava/lang/String;

    invoke-direct {v1, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 287
    .local v1, "libDir":Ljava/io/File;
    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    move-result v4

    if-eqz v4, :cond_3

    .line 290
    :try_start_0
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v4

    .line 291
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "ln -s /system/lib/libja3m.so "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v6, p0, Lcom/mediatek/ngin3d/android/StageView;->mLibDir:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "/libja3m.so"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/Runtime;->exec(Ljava/lang/String;)Ljava/lang/Process;

    move-result-object v2

    .line 294
    .local v2, "process":Ljava/lang/Process;
    invoke-virtual {v2}, Ljava/lang/Process;->waitFor()I
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_1

    goto :goto_0

    .line 295
    .end local v2    # "process":Ljava/lang/Process;
    :catch_0
    move-exception v0

    .line 296
    .local v0, "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_0

    .line 297
    .end local v0    # "e":Ljava/io/IOException;
    :catch_1
    move-exception v0

    .line 298
    .local v0, "e":Ljava/lang/InterruptedException;
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto :goto_0

    .line 301
    .end local v0    # "e":Ljava/lang/InterruptedException;
    :cond_3
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v4

    if-nez v4, :cond_1

    .line 305
    const/4 v4, 0x0

    iput-object v4, p0, Lcom/mediatek/ngin3d/android/StageView;->mLibDir:Ljava/lang/String;

    goto :goto_0
.end method

.method public setCacheDir(Ljava/lang/String;)V
    .locals 0
    .param p1, "cacheDir"    # Ljava/lang/String;

    .prologue
    .line 250
    iput-object p1, p0, Lcom/mediatek/ngin3d/android/StageView;->mCacheDir:Ljava/lang/String;

    .line 251
    return-void
.end method

.method public setStereoscopic3dFlags(II)V
    .locals 7
    .param p1, "flag"    # I
    .param p2, "mask"    # I

    .prologue
    .line 391
    :try_start_0
    const-string v4, "android.opengl.GLSurfaceView"

    invoke-static {v4}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 394
    .local v0, "cls":Ljava/lang/Class;
    const/4 v4, 0x2

    new-array v3, v4, [Ljava/lang/Class;

    .line 395
    .local v3, "paramInt":[Ljava/lang/Class;
    const/4 v4, 0x0

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v5, v3, v4

    .line 396
    const/4 v4, 0x1

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v5, v3, v4

    .line 399
    const-string v4, "setFlagsEx"

    invoke-virtual {v0, v4, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    .line 400
    .local v2, "method":Ljava/lang/reflect/Method;
    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v4, v5

    const/4 v5, 0x1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v4, v5

    invoke-virtual {v2, p0, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_3

    .line 410
    .end local v0    # "cls":Ljava/lang/Class;
    .end local v2    # "method":Ljava/lang/reflect/Method;
    .end local v3    # "paramInt":[Ljava/lang/Class;
    :goto_0
    return-void

    .line 401
    :catch_0
    move-exception v1

    .line 402
    .local v1, "ex":Ljava/lang/ClassNotFoundException;
    const-string v4, "StageView"

    const-string v5, "android.opengl.GLSurfaceView not found "

    invoke-static {v4, v5}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 403
    .end local v1    # "ex":Ljava/lang/ClassNotFoundException;
    :catch_1
    move-exception v1

    .line 404
    .local v1, "ex":Ljava/lang/NoSuchMethodException;
    const-string v4, "StageView"

    const-string v5, "setFlagsEx not found in GLSurfaceView"

    invoke-static {v4, v5}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 405
    .end local v1    # "ex":Ljava/lang/NoSuchMethodException;
    :catch_2
    move-exception v1

    .line 406
    .local v1, "ex":Ljava/lang/reflect/InvocationTargetException;
    const-string v4, "StageView"

    const-string v5, "Got exception when invoking setFlagsEx"

    invoke-static {v4, v5}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 407
    .end local v1    # "ex":Ljava/lang/reflect/InvocationTargetException;
    :catch_3
    move-exception v1

    .line 408
    .local v1, "ex":Ljava/lang/IllegalAccessException;
    const-string v4, "StageView"

    const-string v5, "Illegal to access setFlagsEx"

    invoke-static {v4, v5}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0
.end method

.method public waitSurfaceReady()V
    .locals 3

    .prologue
    .line 630
    iget-object v2, p0, Lcom/mediatek/ngin3d/android/StageView;->mSurfaceReadyLock:Ljava/lang/Object;

    monitor-enter v2

    .line 631
    :goto_0
    :try_start_0
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/android/StageView;->isSurfaceReady()Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 630
    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 639
    return-void

    .line 633
    :cond_0
    :try_start_1
    iget-object v1, p0, Lcom/mediatek/ngin3d/android/StageView;->mSurfaceReadyLock:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->wait()V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 634
    :catch_0
    move-exception v0

    .line 635
    .local v0, "e":Ljava/lang/InterruptedException;
    :try_start_2
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto :goto_0

    .line 630
    .end local v0    # "e":Ljava/lang/InterruptedException;
    :catchall_0
    move-exception v1

    monitor-exit v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1
.end method
