.class public Lcom/mediatek/ngin3d/android/StageTextureView;
.super Lcom/mediatek/ngin3d/android/GLTextureView;
.source "StageTextureView.java"

# interfaces
.implements Lcom/mediatek/ngin3d/android/GLTextureView$Renderer;


# static fields
.field private static final TAG:Ljava/lang/String; = "StageTextureView"


# instance fields
.field private mCacheDir:Ljava/lang/String;

.field private mFPSLayer:Lcom/mediatek/ngin3d/Layer;

.field private mLibDir:Ljava/lang/String;

.field private mResources:Landroid/content/res/Resources;

.field private mShowFPS:Z

.field protected mStage:Lcom/mediatek/ngin3d/Stage;

.field private final mSurfaceReadyLock:Ljava/lang/Object;

.field private mTextFPS:Lcom/mediatek/ngin3d/Text;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    .line 75
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/mediatek/ngin3d/android/StageTextureView;-><init>(Landroid/content/Context;Lcom/mediatek/ngin3d/Stage;)V

    .line 76
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;

    .prologue
    .line 79
    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-direct {p0, p1, p2, v0, v1}, Lcom/mediatek/ngin3d/android/StageTextureView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;Lcom/mediatek/ngin3d/Stage;Z)V

    .line 80
    return-void
.end method

.method private constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;Lcom/mediatek/ngin3d/Stage;Z)V
    .locals 5
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;
    .param p3, "stage"    # Lcom/mediatek/ngin3d/Stage;
    .param p4, "antiAlias"    # Z

    .prologue
    const/4 v2, 0x1

    const/4 v3, 0x0

    .line 109
    invoke-direct {p0, p1, p2}, Lcom/mediatek/ngin3d/android/GLTextureView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 378
    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object v1, p0, Lcom/mediatek/ngin3d/android/StageTextureView;->mSurfaceReadyLock:Ljava/lang/Object;

    .line 111
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    iput-object v1, p0, Lcom/mediatek/ngin3d/android/StageTextureView;->mResources:Landroid/content/res/Resources;

    .line 112
    invoke-virtual {p1}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 113
    invoke-virtual {p1}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/mediatek/ngin3d/android/StageTextureView;->mCacheDir:Ljava/lang/String;

    .line 116
    :cond_0
    if-nez p3, :cond_2

    .line 117
    new-instance v1, Lcom/mediatek/ngin3d/Stage;

    invoke-static {}, Lcom/mediatek/ngin3d/android/AndroidUiHandler;->create()Lcom/mediatek/ngin3d/UiHandler;

    move-result-object v4

    invoke-direct {v1, v4}, Lcom/mediatek/ngin3d/Stage;-><init>(Lcom/mediatek/ngin3d/UiHandler;)V

    iput-object v1, p0, Lcom/mediatek/ngin3d/android/StageTextureView;->mStage:Lcom/mediatek/ngin3d/Stage;

    .line 122
    :goto_0
    const/4 v1, 0x2

    invoke-virtual {p0, v1}, Lcom/mediatek/ngin3d/android/StageTextureView;->setEGLContextClientVersion(I)V

    .line 123
    if-eqz p4, :cond_1

    .line 124
    new-instance v1, Lcom/mediatek/ngin3d/android/MultisampleConfigChooser;

    invoke-direct {v1}, Lcom/mediatek/ngin3d/android/MultisampleConfigChooser;-><init>()V

    invoke-virtual {p0, v1}, Lcom/mediatek/ngin3d/android/StageTextureView;->setEGLConfigChooser(Lcom/mediatek/ngin3d/android/EGLConfigChooser;)V

    .line 127
    :cond_1
    invoke-virtual {p0, p0}, Lcom/mediatek/ngin3d/android/StageTextureView;->setRenderer(Lcom/mediatek/ngin3d/android/GLTextureView$Renderer;)V

    .line 129
    const-string v1, "debug.ngin3d.enable"

    invoke-static {v1, v3}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v0

    .line 130
    .local v0, "debugOptions":I
    and-int/lit8 v1, v0, 0x1

    if-eqz v1, :cond_3

    move v1, v2

    :goto_1
    iput-boolean v1, p0, Lcom/mediatek/ngin3d/android/StageTextureView;->mShowFPS:Z

    .line 132
    iget-boolean v1, p0, Lcom/mediatek/ngin3d/android/StageTextureView;->mShowFPS:Z

    if-eqz v1, :cond_4

    .line 133
    invoke-virtual {p0, v2}, Lcom/mediatek/ngin3d/android/StageTextureView;->setRenderMode(I)V

    .line 134
    invoke-direct {p0}, Lcom/mediatek/ngin3d/android/StageTextureView;->setupFPSText()V

    .line 138
    :goto_2
    return-void

    .line 119
    .end local v0    # "debugOptions":I
    :cond_2
    iput-object p3, p0, Lcom/mediatek/ngin3d/android/StageTextureView;->mStage:Lcom/mediatek/ngin3d/Stage;

    goto :goto_0

    .restart local v0    # "debugOptions":I
    :cond_3
    move v1, v3

    .line 130
    goto :goto_1

    .line 136
    :cond_4
    invoke-virtual {p0, v3}, Lcom/mediatek/ngin3d/android/StageTextureView;->setRenderMode(I)V

    goto :goto_2
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;Z)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;
    .param p3, "antiAlias"    # Z

    .prologue
    .line 83
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0, p3}, Lcom/mediatek/ngin3d/android/StageTextureView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;Lcom/mediatek/ngin3d/Stage;Z)V

    .line 84
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/mediatek/ngin3d/Stage;)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "stage"    # Lcom/mediatek/ngin3d/Stage;

    .prologue
    .line 93
    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-direct {p0, p1, v0, p2, v1}, Lcom/mediatek/ngin3d/android/StageTextureView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;Lcom/mediatek/ngin3d/Stage;Z)V

    .line 94
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/mediatek/ngin3d/Stage;Z)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "stage"    # Lcom/mediatek/ngin3d/Stage;
    .param p3, "antiAlias"    # Z

    .prologue
    .line 105
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0, p2, p3}, Lcom/mediatek/ngin3d/android/StageTextureView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;Lcom/mediatek/ngin3d/Stage;Z)V

    .line 106
    return-void
.end method

.method private setupFPSText()V
    .locals 5

    .prologue
    const/4 v4, 0x0

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v3, 0x1

    .line 282
    new-instance v0, Lcom/mediatek/ngin3d/Text;

    const-string v1, ""

    invoke-direct {v0, v1, v3}, Lcom/mediatek/ngin3d/Text;-><init>(Ljava/lang/String;Z)V

    iput-object v0, p0, Lcom/mediatek/ngin3d/android/StageTextureView;->mTextFPS:Lcom/mediatek/ngin3d/Text;

    .line 283
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/StageTextureView;->mTextFPS:Lcom/mediatek/ngin3d/Text;

    new-instance v1, Lcom/mediatek/ngin3d/Point;

    invoke-direct {v1, v2, v2}, Lcom/mediatek/ngin3d/Point;-><init>(FF)V

    invoke-virtual {v0, v1}, Lcom/mediatek/ngin3d/Text;->setAnchorPoint(Lcom/mediatek/ngin3d/Point;)V

    .line 284
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/StageTextureView;->mTextFPS:Lcom/mediatek/ngin3d/Text;

    sget-object v1, Lcom/mediatek/ngin3d/Color;->YELLOW:Lcom/mediatek/ngin3d/Color;

    invoke-virtual {v0, v1}, Lcom/mediatek/ngin3d/Text;->setTextColor(Lcom/mediatek/ngin3d/Color;)V

    .line 285
    new-instance v0, Lcom/mediatek/ngin3d/Layer;

    invoke-direct {v0}, Lcom/mediatek/ngin3d/Layer;-><init>()V

    iput-object v0, p0, Lcom/mediatek/ngin3d/android/StageTextureView;->mFPSLayer:Lcom/mediatek/ngin3d/Layer;

    .line 286
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/StageTextureView;->mFPSLayer:Lcom/mediatek/ngin3d/Layer;

    new-array v1, v3, [Lcom/mediatek/ngin3d/Actor;

    iget-object v2, p0, Lcom/mediatek/ngin3d/android/StageTextureView;->mTextFPS:Lcom/mediatek/ngin3d/Text;

    aput-object v2, v1, v4

    invoke-virtual {v0, v1}, Lcom/mediatek/ngin3d/Layer;->add([Lcom/mediatek/ngin3d/Actor;)V

    .line 287
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/StageTextureView;->mStage:Lcom/mediatek/ngin3d/Stage;

    new-array v1, v3, [Lcom/mediatek/ngin3d/Actor;

    iget-object v2, p0, Lcom/mediatek/ngin3d/android/StageTextureView;->mFPSLayer:Lcom/mediatek/ngin3d/Layer;

    aput-object v2, v1, v4

    invoke-virtual {v0, v1}, Lcom/mediatek/ngin3d/Stage;->add([Lcom/mediatek/ngin3d/Actor;)V

    .line 288
    return-void
.end method


# virtual methods
.method public getFPS()D
    .locals 2

    .prologue
    .line 185
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/StageTextureView;->mPresentationEngine:Lcom/mediatek/ngin3d/presentation/PresentationEngine;

    invoke-interface {v0}, Lcom/mediatek/ngin3d/presentation/PresentationEngine;->getFPS()D

    move-result-wide v0

    return-wide v0
.end method

.method public getPresentationEngine()Lcom/mediatek/ngin3d/presentation/PresentationEngine;
    .locals 1

    .prologue
    .line 181
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/StageTextureView;->mPresentationEngine:Lcom/mediatek/ngin3d/presentation/PresentationEngine;

    return-object v0
.end method

.method public bridge synthetic getRenderMode()I
    .locals 1

    .prologue
    .line 1
    invoke-super {p0}, Lcom/mediatek/ngin3d/android/GLTextureView;->getRenderMode()I

    move-result v0

    return v0
.end method

.method public final getStage()Lcom/mediatek/ngin3d/Stage;
    .locals 1

    .prologue
    .line 170
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/StageTextureView;->mStage:Lcom/mediatek/ngin3d/Stage;

    return-object v0
.end method

.method public isSurfaceReady()Ljava/lang/Boolean;
    .locals 1

    .prologue
    .line 375
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/StageTextureView;->mPresentationEngine:Lcom/mediatek/ngin3d/presentation/PresentationEngine;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mediatek/ngin3d/android/StageTextureView;->mPresentationEngine:Lcom/mediatek/ngin3d/presentation/PresentationEngine;

    invoke-interface {v0}, Lcom/mediatek/ngin3d/presentation/PresentationEngine;->isReady()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    :goto_0
    return-object v0

    :cond_0
    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    goto :goto_0
.end method

.method protected onDetachedFromWindow()V
    .locals 2

    .prologue
    .line 150
    const-string v0, "StageTextureView"

    const-string v1, "onDetachedFromWindow"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 151
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/android/StageTextureView;->onPause()V

    .line 153
    invoke-super {p0}, Lcom/mediatek/ngin3d/android/GLTextureView;->onDetachedFromWindow()V

    .line 154
    return-void
.end method

.method public onDrawFrame(Ljavax/microedition/khronos/opengles/GL10;)V
    .locals 7
    .param p1, "gl"    # Ljavax/microedition/khronos/opengles/GL10;

    .prologue
    const/4 v6, 0x0

    .line 258
    iget-boolean v1, p0, Lcom/mediatek/ngin3d/android/StageTextureView;->mShowFPS:Z

    if-eqz v1, :cond_2

    .line 259
    iget-object v1, p0, Lcom/mediatek/ngin3d/android/StageTextureView;->mTextFPS:Lcom/mediatek/ngin3d/Text;

    const-string v2, "FPS: %.2f"

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    iget-object v4, p0, Lcom/mediatek/ngin3d/android/StageTextureView;->mPresentationEngine:Lcom/mediatek/ngin3d/presentation/PresentationEngine;

    invoke-interface {v4}, Lcom/mediatek/ngin3d/presentation/PresentationEngine;->getFPS()D

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v4

    aput-object v4, v3, v6

    invoke-static {v2, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/mediatek/ngin3d/Text;->setText(Ljava/lang/String;)V

    .line 260
    iget-object v1, p0, Lcom/mediatek/ngin3d/android/StageTextureView;->mPresentationEngine:Lcom/mediatek/ngin3d/presentation/PresentationEngine;

    invoke-interface {v1}, Lcom/mediatek/ngin3d/presentation/PresentationEngine;->render()Z

    .line 268
    :cond_0
    :goto_0
    const-string v1, "debug.ngin3d.enable"

    invoke-static {v1, v6}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v0

    .line 269
    .local v0, "debugOptions":I
    and-int/lit8 v1, v0, 0x2

    if-eqz v1, :cond_1

    .line 270
    iget-object v1, p0, Lcom/mediatek/ngin3d/android/StageTextureView;->mStage:Lcom/mediatek/ngin3d/Stage;

    invoke-virtual {v1}, Lcom/mediatek/ngin3d/Stage;->dump()Ljava/lang/String;

    .line 272
    :cond_1
    return-void

    .line 262
    .end local v0    # "debugOptions":I
    :cond_2
    iget-object v1, p0, Lcom/mediatek/ngin3d/android/StageTextureView;->mPresentationEngine:Lcom/mediatek/ngin3d/presentation/PresentationEngine;

    invoke-interface {v1}, Lcom/mediatek/ngin3d/presentation/PresentationEngine;->render()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 263
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/android/StageTextureView;->requestRender()V

    goto :goto_0
.end method

.method public onPause()V
    .locals 2

    .prologue
    .line 142
    const-string v0, "StageTextureView"

    const-string v1, "onPause from activity"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 144
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/android/StageTextureView;->pauseRendering()V

    .line 145
    invoke-super {p0}, Lcom/mediatek/ngin3d/android/GLTextureView;->onPause()V

    .line 146
    return-void
.end method

.method public onPaused()V
    .locals 1

    .prologue
    .line 275
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/StageTextureView;->mPresentationEngine:Lcom/mediatek/ngin3d/presentation/PresentationEngine;

    if-eqz v0, :cond_0

    .line 276
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/StageTextureView;->mPresentationEngine:Lcom/mediatek/ngin3d/presentation/PresentationEngine;

    invoke-interface {v0}, Lcom/mediatek/ngin3d/presentation/PresentationEngine;->uninitialize()V

    .line 277
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/ngin3d/android/StageTextureView;->mPresentationEngine:Lcom/mediatek/ngin3d/presentation/PresentationEngine;

    .line 279
    :cond_0
    return-void
.end method

.method public onResume()V
    .locals 2

    .prologue
    .line 157
    const-string v0, "StageTextureView"

    const-string v1, "onResume from activity"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 159
    invoke-super {p0}, Lcom/mediatek/ngin3d/android/GLTextureView;->onResume()V

    .line 161
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/android/StageTextureView;->resumeRendering()V

    .line 162
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 4
    .param p1, "w"    # I
    .param p2, "h"    # I
    .param p3, "oldw"    # I
    .param p4, "oldh"    # I

    .prologue
    .line 196
    invoke-super {p0, p1, p2, p3, p4}, Lcom/mediatek/ngin3d/android/GLTextureView;->onSizeChanged(IIII)V

    .line 197
    const-string v0, "StageTextureView"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onSizeChanged, w: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " h: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " oldw: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " oldh: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 198
    iget-boolean v0, p0, Lcom/mediatek/ngin3d/android/StageTextureView;->mShowFPS:Z

    if-eqz v0, :cond_0

    .line 199
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/StageTextureView;->mTextFPS:Lcom/mediatek/ngin3d/Text;

    new-instance v1, Lcom/mediatek/ngin3d/Point;

    int-to-float v2, p1

    const/4 v3, 0x0

    invoke-direct {v1, v2, v3}, Lcom/mediatek/ngin3d/Point;-><init>(FF)V

    invoke-virtual {v0, v1}, Lcom/mediatek/ngin3d/Text;->setPosition(Lcom/mediatek/ngin3d/Point;)V

    .line 203
    :goto_0
    return-void

    .line 201
    :cond_0
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/android/StageTextureView;->requestRender()V

    goto :goto_0
.end method

.method public onSurfaceChanged(Ljavax/microedition/khronos/opengles/GL10;II)V
    .locals 6
    .param p1, "gl"    # Ljavax/microedition/khronos/opengles/GL10;
    .param p2, "width"    # I
    .param p3, "height"    # I

    .prologue
    const/high16 v5, 0x3f800000    # 1.0f

    .line 232
    const-string v0, "StageTextureView"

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

    .line 237
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/StageTextureView;->mStage:Lcom/mediatek/ngin3d/Stage;

    const-string v1, "position"

    invoke-virtual {v0, v1}, Lcom/mediatek/ngin3d/Stage;->touchProperty(Ljava/lang/String;)V

    .line 241
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/StageTextureView;->mStage:Lcom/mediatek/ngin3d/Stage;

    const-string v1, "display_area"

    invoke-virtual {v0, v1}, Lcom/mediatek/ngin3d/Stage;->touchProperty(Ljava/lang/String;)V

    .line 243
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/StageTextureView;->mPresentationEngine:Lcom/mediatek/ngin3d/presentation/PresentationEngine;

    invoke-interface {v0, p2, p3}, Lcom/mediatek/ngin3d/presentation/PresentationEngine;->resize(II)V

    .line 244
    iget-boolean v0, p0, Lcom/mediatek/ngin3d/android/StageTextureView;->mShowFPS:Z

    if-eqz v0, :cond_0

    .line 245
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/StageTextureView;->mTextFPS:Lcom/mediatek/ngin3d/Text;

    new-instance v1, Lcom/mediatek/ngin3d/Point;

    int-to-float v2, p2

    int-to-float v3, p3

    invoke-direct {v1, v2, v3}, Lcom/mediatek/ngin3d/Point;-><init>(FF)V

    invoke-virtual {v0, v1}, Lcom/mediatek/ngin3d/Text;->setPosition(Lcom/mediatek/ngin3d/Point;)V

    .line 246
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/StageTextureView;->mFPSLayer:Lcom/mediatek/ngin3d/Layer;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/mediatek/ngin3d/Layer;->setProjectionMode(I)V

    .line 247
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/StageTextureView;->mFPSLayer:Lcom/mediatek/ngin3d/Layer;

    new-instance v1, Lcom/mediatek/ngin3d/Point;

    div-int/lit8 v2, p2, 0x2

    int-to-float v2, v2

    div-int/lit8 v3, p3, 0x2

    int-to-float v3, v3

    invoke-direct {v1, v2, v3, v5}, Lcom/mediatek/ngin3d/Point;-><init>(FFF)V

    invoke-virtual {v0, v1}, Lcom/mediatek/ngin3d/Layer;->setCameraPosition(Lcom/mediatek/ngin3d/Point;)V

    .line 248
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/StageTextureView;->mFPSLayer:Lcom/mediatek/ngin3d/Layer;

    new-instance v1, Lcom/mediatek/ngin3d/Point;

    div-int/lit8 v2, p2, 0x2

    int-to-float v2, v2

    div-int/lit8 v3, p3, 0x2

    int-to-float v3, v3

    const/high16 v4, -0x40800000    # -1.0f

    invoke-direct {v1, v2, v3, v4}, Lcom/mediatek/ngin3d/Point;-><init>(FFF)V

    invoke-virtual {v0, v1}, Lcom/mediatek/ngin3d/Layer;->setCameraLookAt(Lcom/mediatek/ngin3d/Point;)V

    .line 249
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/StageTextureView;->mFPSLayer:Lcom/mediatek/ngin3d/Layer;

    invoke-virtual {v0, v5}, Lcom/mediatek/ngin3d/Layer;->setCameraNear(F)V

    .line 250
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/StageTextureView;->mFPSLayer:Lcom/mediatek/ngin3d/Layer;

    const/high16 v1, 0x41200000    # 10.0f

    invoke-virtual {v0, v1}, Lcom/mediatek/ngin3d/Layer;->setCameraFar(F)V

    .line 251
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/StageTextureView;->mFPSLayer:Lcom/mediatek/ngin3d/Layer;

    int-to-float v1, p2

    invoke-virtual {v0, v1}, Lcom/mediatek/ngin3d/Layer;->setCameraWidth(F)V

    .line 255
    :goto_0
    return-void

    .line 253
    :cond_0
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/android/StageTextureView;->requestRender()V

    goto :goto_0
.end method

.method public onSurfaceCreated(Ljavax/microedition/khronos/opengles/GL10;Ljavax/microedition/khronos/egl/EGLConfig;)V
    .locals 6
    .param p1, "gl"    # Ljavax/microedition/khronos/opengles/GL10;
    .param p2, "config"    # Ljavax/microedition/khronos/egl/EGLConfig;

    .prologue
    .line 206
    const-string v0, "StageTextureView"

    const-string v1, "onSurfaceCreated"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 209
    const/4 v0, -0x4

    invoke-static {v0}, Landroid/os/Process;->setThreadPriority(I)V

    .line 210
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/StageTextureView;->mStage:Lcom/mediatek/ngin3d/Stage;

    invoke-static {v0}, Lcom/mediatek/ngin3d/Ngin3d;->createPresentationEngine(Lcom/mediatek/ngin3d/Stage;)Lcom/mediatek/ngin3d/presentation/PresentationEngine;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/ngin3d/android/StageTextureView;->mPresentationEngine:Lcom/mediatek/ngin3d/presentation/PresentationEngine;

    .line 211
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/StageTextureView;->mPresentationEngine:Lcom/mediatek/ngin3d/presentation/PresentationEngine;

    new-instance v1, Lcom/mediatek/ngin3d/android/StageTextureView$1;

    invoke-direct {v1, p0}, Lcom/mediatek/ngin3d/android/StageTextureView$1;-><init>(Lcom/mediatek/ngin3d/android/StageTextureView;)V

    invoke-interface {v0, v1}, Lcom/mediatek/ngin3d/presentation/PresentationEngine;->setRenderCallback(Lcom/mediatek/ngin3d/presentation/PresentationEngine$RenderCallback;)V

    .line 216
    const-string v0, "StageTextureView"

    const-string v1, "PresentationEngine initialize "

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 217
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/StageTextureView;->mPresentationEngine:Lcom/mediatek/ngin3d/presentation/PresentationEngine;

    invoke-virtual {p0}, Lcom/mediatek/ngin3d/android/StageTextureView;->getWidth()I

    move-result v1

    invoke-virtual {p0}, Lcom/mediatek/ngin3d/android/StageTextureView;->getHeight()I

    move-result v2

    iget-object v3, p0, Lcom/mediatek/ngin3d/android/StageTextureView;->mResources:Landroid/content/res/Resources;

    iget-object v4, p0, Lcom/mediatek/ngin3d/android/StageTextureView;->mCacheDir:Ljava/lang/String;

    iget-object v5, p0, Lcom/mediatek/ngin3d/android/StageTextureView;->mLibDir:Ljava/lang/String;

    invoke-interface/range {v0 .. v5}, Lcom/mediatek/ngin3d/presentation/PresentationEngine;->initialize(IILandroid/content/res/Resources;Ljava/lang/String;Ljava/lang/String;)V

    .line 220
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/android/StageTextureView;->resumeRendering()V

    .line 222
    iget-object v1, p0, Lcom/mediatek/ngin3d/android/StageTextureView;->mSurfaceReadyLock:Ljava/lang/Object;

    monitor-enter v1

    .line 223
    :try_start_0
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/StageTextureView;->mSurfaceReadyLock:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    .line 222
    monitor-exit v1

    .line 229
    return-void

    .line 222
    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public bridge synthetic onSurfaceTextureAvailable(Landroid/graphics/SurfaceTexture;II)V
    .locals 0

    .prologue
    .line 1
    invoke-super {p0, p1, p2, p3}, Lcom/mediatek/ngin3d/android/GLTextureView;->onSurfaceTextureAvailable(Landroid/graphics/SurfaceTexture;II)V

    return-void
.end method

.method public bridge synthetic onSurfaceTextureDestroyed(Landroid/graphics/SurfaceTexture;)Z
    .locals 1

    .prologue
    .line 1
    invoke-super {p0, p1}, Lcom/mediatek/ngin3d/android/GLTextureView;->onSurfaceTextureDestroyed(Landroid/graphics/SurfaceTexture;)Z

    move-result v0

    return v0
.end method

.method public bridge synthetic onSurfaceTextureSizeChanged(Landroid/graphics/SurfaceTexture;II)V
    .locals 0

    .prologue
    .line 1
    invoke-super {p0, p1, p2, p3}, Lcom/mediatek/ngin3d/android/GLTextureView;->onSurfaceTextureSizeChanged(Landroid/graphics/SurfaceTexture;II)V

    return-void
.end method

.method public bridge synthetic onSurfaceTextureUpdated(Landroid/graphics/SurfaceTexture;)V
    .locals 0

    .prologue
    .line 1
    invoke-super {p0, p1}, Lcom/mediatek/ngin3d/android/GLTextureView;->onSurfaceTextureUpdated(Landroid/graphics/SurfaceTexture;)V

    return-void
.end method

.method protected onVisibilityChanged(Landroid/view/View;I)V
    .locals 3
    .param p1, "changedView"    # Landroid/view/View;
    .param p2, "visibility"    # I

    .prologue
    .line 190
    invoke-super {p0, p1, p2}, Lcom/mediatek/ngin3d/android/GLTextureView;->onVisibilityChanged(Landroid/view/View;I)V

    .line 191
    const-string v0, "StageTextureView"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onVisibilityChanged, visibility is:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 192
    return-void
.end method

.method public pauseRendering()V
    .locals 1

    .prologue
    .line 347
    iget-boolean v0, p0, Lcom/mediatek/ngin3d/android/StageTextureView;->mShowFPS:Z

    if-eqz v0, :cond_0

    .line 348
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/mediatek/ngin3d/android/StageTextureView;->setRenderMode(I)V

    .line 351
    :cond_0
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/StageTextureView;->mPresentationEngine:Lcom/mediatek/ngin3d/presentation/PresentationEngine;

    if-eqz v0, :cond_1

    .line 352
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/StageTextureView;->mPresentationEngine:Lcom/mediatek/ngin3d/presentation/PresentationEngine;

    invoke-interface {v0}, Lcom/mediatek/ngin3d/presentation/PresentationEngine;->pauseRendering()V

    .line 354
    :cond_1
    return-void
.end method

.method public bridge synthetic queueEvent(Ljava/lang/Runnable;)V
    .locals 0

    .prologue
    .line 1
    invoke-super {p0, p1}, Lcom/mediatek/ngin3d/android/GLTextureView;->queueEvent(Ljava/lang/Runnable;)V

    return-void
.end method

.method public bridge synthetic requestRender()V
    .locals 0

    .prologue
    .line 1
    invoke-super {p0}, Lcom/mediatek/ngin3d/android/GLTextureView;->requestRender()V

    return-void
.end method

.method public resumeRendering()V
    .locals 1

    .prologue
    .line 361
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/StageTextureView;->mPresentationEngine:Lcom/mediatek/ngin3d/presentation/PresentationEngine;

    if-eqz v0, :cond_0

    .line 362
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/StageTextureView;->mPresentationEngine:Lcom/mediatek/ngin3d/presentation/PresentationEngine;

    invoke-interface {v0}, Lcom/mediatek/ngin3d/presentation/PresentationEngine;->resumeRendering()V

    .line 363
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/android/StageTextureView;->requestRender()V

    .line 366
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/android/StageTextureView;->setSurfaceTextureReady()V

    .line 367
    iget-boolean v0, p0, Lcom/mediatek/ngin3d/android/StageTextureView;->mShowFPS:Z

    if-eqz v0, :cond_0

    .line 368
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/mediatek/ngin3d/android/StageTextureView;->setRenderMode(I)V

    .line 372
    :cond_0
    return-void
.end method

.method public bridge synthetic runInGLThread(Ljava/lang/Runnable;)V
    .locals 0

    .prologue
    .line 1
    invoke-super {p0, p1}, Lcom/mediatek/ngin3d/android/GLTextureView;->runInGLThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public setCacheDir(Landroid/content/Context;Ljava/lang/String;)V
    .locals 7
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "cacheDir"    # Ljava/lang/String;

    .prologue
    .line 303
    if-nez p1, :cond_0

    .line 304
    new-instance v4, Lcom/mediatek/ngin3d/utils/Ngin3dException;

    const-string v5, "The context can not be null"

    invoke-direct {v4, v5}, Lcom/mediatek/ngin3d/utils/Ngin3dException;-><init>(Ljava/lang/String;)V

    throw v4

    .line 306
    :cond_0
    iput-object p2, p0, Lcom/mediatek/ngin3d/android/StageTextureView;->mCacheDir:Ljava/lang/String;

    .line 309
    new-instance v4, Ljava/io/File;

    iget-object v5, p0, Lcom/mediatek/ngin3d/android/StageTextureView;->mCacheDir:Ljava/lang/String;

    invoke-direct {v4, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v4}, Lcom/mediatek/ngin3d/animation/AnimationLoader;->setCacheDir(Ljava/io/File;)V

    .line 312
    new-instance v4, Ljava/lang/StringBuilder;

    iget-object v5, p0, Lcom/mediatek/ngin3d/android/StageTextureView;->mCacheDir:Ljava/lang/String;

    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iput-object v4, p0, Lcom/mediatek/ngin3d/android/StageTextureView;->mLibDir:Ljava/lang/String;

    .line 315
    new-instance v3, Ljava/io/File;

    new-instance v4, Ljava/lang/StringBuilder;

    iget-object v5, p0, Lcom/mediatek/ngin3d/android/StageTextureView;->mLibDir:Ljava/lang/String;

    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v5, "/libja3m.so"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 316
    .local v3, "symbolic":Ljava/io/File;
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :cond_2

    .line 341
    :cond_1
    :goto_0
    return-void

    .line 320
    :cond_2
    new-instance v1, Ljava/io/File;

    iget-object v4, p0, Lcom/mediatek/ngin3d/android/StageTextureView;->mLibDir:Ljava/lang/String;

    invoke-direct {v1, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 322
    .local v1, "libDir":Ljava/io/File;
    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    move-result v4

    if-eqz v4, :cond_3

    .line 325
    :try_start_0
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "ln -s /system/lib/libja3m.so "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v6, p0, Lcom/mediatek/ngin3d/android/StageTextureView;->mLibDir:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "/libja3m.so"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/Runtime;->exec(Ljava/lang/String;)Ljava/lang/Process;

    move-result-object v2

    .line 328
    .local v2, "process":Ljava/lang/Process;
    invoke-virtual {v2}, Ljava/lang/Process;->waitFor()I
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_1

    goto :goto_0

    .line 329
    .end local v2    # "process":Ljava/lang/Process;
    :catch_0
    move-exception v0

    .line 330
    .local v0, "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_0

    .line 331
    .end local v0    # "e":Ljava/io/IOException;
    :catch_1
    move-exception v0

    .line 332
    .local v0, "e":Ljava/lang/InterruptedException;
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto :goto_0

    .line 335
    .end local v0    # "e":Ljava/lang/InterruptedException;
    :cond_3
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v4

    if-nez v4, :cond_1

    .line 338
    const/4 v4, 0x0

    iput-object v4, p0, Lcom/mediatek/ngin3d/android/StageTextureView;->mLibDir:Ljava/lang/String;

    goto :goto_0
.end method

.method public bridge synthetic setEGLConfigChooser(IIIIII)V
    .locals 0

    .prologue
    .line 1
    invoke-super/range {p0 .. p6}, Lcom/mediatek/ngin3d/android/GLTextureView;->setEGLConfigChooser(IIIIII)V

    return-void
.end method

.method public bridge synthetic setEGLConfigChooser(Lcom/mediatek/ngin3d/android/EGLConfigChooser;)V
    .locals 0

    .prologue
    .line 1
    invoke-super {p0, p1}, Lcom/mediatek/ngin3d/android/GLTextureView;->setEGLConfigChooser(Lcom/mediatek/ngin3d/android/EGLConfigChooser;)V

    return-void
.end method

.method public bridge synthetic setEGLConfigChooser(Z)V
    .locals 0

    .prologue
    .line 1
    invoke-super {p0, p1}, Lcom/mediatek/ngin3d/android/GLTextureView;->setEGLConfigChooser(Z)V

    return-void
.end method

.method public bridge synthetic setEGLContextClientVersion(I)V
    .locals 0

    .prologue
    .line 1
    invoke-super {p0, p1}, Lcom/mediatek/ngin3d/android/GLTextureView;->setEGLContextClientVersion(I)V

    return-void
.end method

.method public bridge synthetic setEGLContextFactory(Lcom/mediatek/ngin3d/android/GLTextureView$EGLContextFactory;)V
    .locals 0

    .prologue
    .line 1
    invoke-super {p0, p1}, Lcom/mediatek/ngin3d/android/GLTextureView;->setEGLContextFactory(Lcom/mediatek/ngin3d/android/GLTextureView$EGLContextFactory;)V

    return-void
.end method

.method public bridge synthetic setEGLWindowSurfaceFactory(Lcom/mediatek/ngin3d/android/GLTextureView$EGLWindowSurfaceFactory;)V
    .locals 0

    .prologue
    .line 1
    invoke-super {p0, p1}, Lcom/mediatek/ngin3d/android/GLTextureView;->setEGLWindowSurfaceFactory(Lcom/mediatek/ngin3d/android/GLTextureView$EGLWindowSurfaceFactory;)V

    return-void
.end method

.method public bridge synthetic setRenderMode(I)V
    .locals 0

    .prologue
    .line 1
    invoke-super {p0, p1}, Lcom/mediatek/ngin3d/android/GLTextureView;->setRenderMode(I)V

    return-void
.end method

.method public bridge synthetic setRenderer(Lcom/mediatek/ngin3d/android/GLTextureView$Renderer;)V
    .locals 0

    .prologue
    .line 1
    invoke-super {p0, p1}, Lcom/mediatek/ngin3d/android/GLTextureView;->setRenderer(Lcom/mediatek/ngin3d/android/GLTextureView$Renderer;)V

    return-void
.end method

.method public bridge synthetic setVisibility(I)V
    .locals 0

    .prologue
    .line 1
    invoke-super {p0, p1}, Lcom/mediatek/ngin3d/android/GLTextureView;->setVisibility(I)V

    return-void
.end method

.method public waitSurfaceReady()V
    .locals 3

    .prologue
    .line 381
    iget-object v2, p0, Lcom/mediatek/ngin3d/android/StageTextureView;->mSurfaceReadyLock:Ljava/lang/Object;

    monitor-enter v2

    .line 382
    :goto_0
    :try_start_0
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/android/StageTextureView;->isSurfaceReady()Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 381
    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 390
    return-void

    .line 384
    :cond_0
    :try_start_1
    iget-object v1, p0, Lcom/mediatek/ngin3d/android/StageTextureView;->mSurfaceReadyLock:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->wait()V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 385
    :catch_0
    move-exception v0

    .line 386
    .local v0, "e":Ljava/lang/InterruptedException;
    :try_start_2
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto :goto_0

    .line 381
    .end local v0    # "e":Ljava/lang/InterruptedException;
    :catchall_0
    move-exception v1

    monitor-exit v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1
.end method
