.class public Lcom/mediatek/ngin3d/android/StageWallpaperService$StageRenderer;
.super Ljava/lang/Object;
.source "StageWallpaperService.java"

# interfaces
.implements Lcom/mediatek/ngin3d/android/GLWallpaperService$Renderer;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/ngin3d/android/StageWallpaperService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "StageRenderer"
.end annotation


# instance fields
.field private mFPSLayer:Lcom/mediatek/ngin3d/Layer;

.field private mPresentationEngine:Lcom/mediatek/ngin3d/presentation/PresentationEngine;

.field private final mRenderCallback:Lcom/mediatek/ngin3d/presentation/PresentationEngine$RenderCallback;

.field protected mShowFPS:Z

.field private final mStage:Lcom/mediatek/ngin3d/Stage;

.field private final mSurfaceReadyLock:Ljava/lang/Object;

.field private mTextFPS:Lcom/mediatek/ngin3d/Text;

.field final synthetic this$0:Lcom/mediatek/ngin3d/android/StageWallpaperService;


# direct methods
.method public constructor <init>(Lcom/mediatek/ngin3d/android/StageWallpaperService;Lcom/mediatek/ngin3d/Stage;)V
    .locals 1
    .param p2, "stage"    # Lcom/mediatek/ngin3d/Stage;

    .prologue
    .line 76
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Lcom/mediatek/ngin3d/android/StageWallpaperService$StageRenderer;-><init>(Lcom/mediatek/ngin3d/android/StageWallpaperService;Lcom/mediatek/ngin3d/Stage;Lcom/mediatek/ngin3d/presentation/PresentationEngine$RenderCallback;)V

    .line 77
    return-void
.end method

.method public constructor <init>(Lcom/mediatek/ngin3d/android/StageWallpaperService;Lcom/mediatek/ngin3d/Stage;Lcom/mediatek/ngin3d/presentation/PresentationEngine$RenderCallback;)V
    .locals 1
    .param p2, "stage"    # Lcom/mediatek/ngin3d/Stage;
    .param p3, "renderCallback"    # Lcom/mediatek/ngin3d/presentation/PresentationEngine$RenderCallback;

    .prologue
    .line 80
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, p3, v0}, Lcom/mediatek/ngin3d/android/StageWallpaperService$StageRenderer;-><init>(Lcom/mediatek/ngin3d/android/StageWallpaperService;Lcom/mediatek/ngin3d/Stage;Lcom/mediatek/ngin3d/presentation/PresentationEngine$RenderCallback;Z)V

    .line 81
    return-void
.end method

.method public constructor <init>(Lcom/mediatek/ngin3d/android/StageWallpaperService;Lcom/mediatek/ngin3d/Stage;Lcom/mediatek/ngin3d/presentation/PresentationEngine$RenderCallback;Z)V
    .locals 1
    .param p2, "stage"    # Lcom/mediatek/ngin3d/Stage;
    .param p3, "renderCallback"    # Lcom/mediatek/ngin3d/presentation/PresentationEngine$RenderCallback;
    .param p4, "showFPS"    # Z

    .prologue
    .line 83
    iput-object p1, p0, Lcom/mediatek/ngin3d/android/StageWallpaperService$StageRenderer;->this$0:Lcom/mediatek/ngin3d/android/StageWallpaperService;

    .line 84
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 104
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/mediatek/ngin3d/android/StageWallpaperService$StageRenderer;->mSurfaceReadyLock:Ljava/lang/Object;

    .line 85
    iput-object p2, p0, Lcom/mediatek/ngin3d/android/StageWallpaperService$StageRenderer;->mStage:Lcom/mediatek/ngin3d/Stage;

    .line 86
    iput-object p3, p0, Lcom/mediatek/ngin3d/android/StageWallpaperService$StageRenderer;->mRenderCallback:Lcom/mediatek/ngin3d/presentation/PresentationEngine$RenderCallback;

    .line 87
    iput-boolean p4, p0, Lcom/mediatek/ngin3d/android/StageWallpaperService$StageRenderer;->mShowFPS:Z

    .line 88
    return-void
.end method

.method private setupFPSText()V
    .locals 5

    .prologue
    const/4 v4, 0x0

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v3, 0x1

    .line 204
    new-instance v0, Lcom/mediatek/ngin3d/Text;

    const-string v1, ""

    invoke-direct {v0, v1, v3}, Lcom/mediatek/ngin3d/Text;-><init>(Ljava/lang/String;Z)V

    iput-object v0, p0, Lcom/mediatek/ngin3d/android/StageWallpaperService$StageRenderer;->mTextFPS:Lcom/mediatek/ngin3d/Text;

    .line 205
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/StageWallpaperService$StageRenderer;->mTextFPS:Lcom/mediatek/ngin3d/Text;

    new-instance v1, Lcom/mediatek/ngin3d/Point;

    invoke-direct {v1, v2, v2}, Lcom/mediatek/ngin3d/Point;-><init>(FF)V

    invoke-virtual {v0, v1}, Lcom/mediatek/ngin3d/Text;->setAnchorPoint(Lcom/mediatek/ngin3d/Point;)V

    .line 206
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/StageWallpaperService$StageRenderer;->mTextFPS:Lcom/mediatek/ngin3d/Text;

    sget-object v1, Lcom/mediatek/ngin3d/Color;->YELLOW:Lcom/mediatek/ngin3d/Color;

    invoke-virtual {v0, v1}, Lcom/mediatek/ngin3d/Text;->setTextColor(Lcom/mediatek/ngin3d/Color;)V

    .line 207
    new-instance v0, Lcom/mediatek/ngin3d/Layer;

    invoke-direct {v0}, Lcom/mediatek/ngin3d/Layer;-><init>()V

    iput-object v0, p0, Lcom/mediatek/ngin3d/android/StageWallpaperService$StageRenderer;->mFPSLayer:Lcom/mediatek/ngin3d/Layer;

    .line 208
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/StageWallpaperService$StageRenderer;->mFPSLayer:Lcom/mediatek/ngin3d/Layer;

    new-array v1, v3, [Lcom/mediatek/ngin3d/Actor;

    iget-object v2, p0, Lcom/mediatek/ngin3d/android/StageWallpaperService$StageRenderer;->mTextFPS:Lcom/mediatek/ngin3d/Text;

    aput-object v2, v1, v4

    invoke-virtual {v0, v1}, Lcom/mediatek/ngin3d/Layer;->add([Lcom/mediatek/ngin3d/Actor;)V

    .line 209
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/StageWallpaperService$StageRenderer;->mStage:Lcom/mediatek/ngin3d/Stage;

    new-array v1, v3, [Lcom/mediatek/ngin3d/Actor;

    iget-object v2, p0, Lcom/mediatek/ngin3d/android/StageWallpaperService$StageRenderer;->mFPSLayer:Lcom/mediatek/ngin3d/Layer;

    aput-object v2, v1, v4

    invoke-virtual {v0, v1}, Lcom/mediatek/ngin3d/Stage;->add([Lcom/mediatek/ngin3d/Actor;)V

    .line 210
    return-void
.end method


# virtual methods
.method public getPresentationEngine()Lcom/mediatek/ngin3d/presentation/PresentationEngine;
    .locals 1

    .prologue
    .line 220
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/StageWallpaperService$StageRenderer;->mPresentationEngine:Lcom/mediatek/ngin3d/presentation/PresentationEngine;

    return-object v0
.end method

.method public isSurfaceReady()Ljava/lang/Boolean;
    .locals 3

    .prologue
    .line 97
    const-string v0, "StageWallpaper"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "isSurfaceReady(), mPresentationEngine:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/mediatek/ngin3d/android/StageWallpaperService$StageRenderer;->mPresentationEngine:Lcom/mediatek/ngin3d/presentation/PresentationEngine;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 98
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/StageWallpaperService$StageRenderer;->mPresentationEngine:Lcom/mediatek/ngin3d/presentation/PresentationEngine;

    if-nez v0, :cond_0

    .line 99
    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    .line 101
    :goto_0
    return-object v0

    :cond_0
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/StageWallpaperService$StageRenderer;->mPresentationEngine:Lcom/mediatek/ngin3d/presentation/PresentationEngine;

    invoke-interface {v0}, Lcom/mediatek/ngin3d/presentation/PresentationEngine;->isReady()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    goto :goto_0
.end method

.method public onDestroy()V
    .locals 4

    .prologue
    .line 195
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/StageWallpaperService$StageRenderer;->this$0:Lcom/mediatek/ngin3d/android/StageWallpaperService;

    invoke-static {v0}, Lcom/mediatek/ngin3d/android/StageWallpaperService;->access$1(Lcom/mediatek/ngin3d/android/StageWallpaperService;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 196
    const-string v0, "StageWallpaper"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onDestroy, this: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " tid:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Thread;->getId()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 198
    :cond_0
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/StageWallpaperService$StageRenderer;->mPresentationEngine:Lcom/mediatek/ngin3d/presentation/PresentationEngine;

    if-eqz v0, :cond_1

    .line 199
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/StageWallpaperService$StageRenderer;->mPresentationEngine:Lcom/mediatek/ngin3d/presentation/PresentationEngine;

    invoke-interface {v0}, Lcom/mediatek/ngin3d/presentation/PresentationEngine;->uninitialize()V

    .line 201
    :cond_1
    return-void
.end method

.method public onDrawFrame(Ljavax/microedition/khronos/opengles/GL10;)V
    .locals 7
    .param p1, "gl"    # Ljavax/microedition/khronos/opengles/GL10;

    .prologue
    const/4 v6, 0x0

    .line 168
    iget-object v1, p0, Lcom/mediatek/ngin3d/android/StageWallpaperService$StageRenderer;->this$0:Lcom/mediatek/ngin3d/android/StageWallpaperService;

    invoke-static {v1}, Lcom/mediatek/ngin3d/android/StageWallpaperService;->access$1(Lcom/mediatek/ngin3d/android/StageWallpaperService;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 169
    const-string v1, "StageWallpaper"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "onDrawFrame , this: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " tid:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Thread;->getId()J

    move-result-wide v4

    invoke-virtual {v2, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 172
    :cond_0
    iget-object v1, p0, Lcom/mediatek/ngin3d/android/StageWallpaperService$StageRenderer;->this$0:Lcom/mediatek/ngin3d/android/StageWallpaperService;

    invoke-virtual {v1, p1}, Lcom/mediatek/ngin3d/android/StageWallpaperService;->onDrawFrame(Ljavax/microedition/khronos/opengles/GL10;)V

    .line 174
    iget-object v1, p0, Lcom/mediatek/ngin3d/android/StageWallpaperService$StageRenderer;->mPresentationEngine:Lcom/mediatek/ngin3d/presentation/PresentationEngine;

    if-nez v1, :cond_2

    .line 192
    :cond_1
    :goto_0
    return-void

    .line 177
    :cond_2
    iget-boolean v1, p0, Lcom/mediatek/ngin3d/android/StageWallpaperService$StageRenderer;->mShowFPS:Z

    if-eqz v1, :cond_4

    .line 178
    const-string v1, "StageWallpaper"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "StageWallpaperService FPS:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/mediatek/ngin3d/android/StageWallpaperService$StageRenderer;->mPresentationEngine:Lcom/mediatek/ngin3d/presentation/PresentationEngine;

    invoke-interface {v3}, Lcom/mediatek/ngin3d/presentation/PresentationEngine;->getFPS()D

    move-result-wide v4

    invoke-virtual {v2, v4, v5}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 179
    iget-object v1, p0, Lcom/mediatek/ngin3d/android/StageWallpaperService$StageRenderer;->mTextFPS:Lcom/mediatek/ngin3d/Text;

    const-string v2, "FPS: %.2f"

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    iget-object v4, p0, Lcom/mediatek/ngin3d/android/StageWallpaperService$StageRenderer;->mPresentationEngine:Lcom/mediatek/ngin3d/presentation/PresentationEngine;

    invoke-interface {v4}, Lcom/mediatek/ngin3d/presentation/PresentationEngine;->getFPS()D

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v4

    aput-object v4, v3, v6

    invoke-static {v2, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/mediatek/ngin3d/Text;->setText(Ljava/lang/String;)V

    .line 180
    iget-object v1, p0, Lcom/mediatek/ngin3d/android/StageWallpaperService$StageRenderer;->mPresentationEngine:Lcom/mediatek/ngin3d/presentation/PresentationEngine;

    invoke-interface {v1}, Lcom/mediatek/ngin3d/presentation/PresentationEngine;->render()Z

    .line 188
    :cond_3
    :goto_1
    const-string v1, "debug.ngin3d.enable"

    invoke-static {v1, v6}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v0

    .line 189
    .local v0, "debugOptions":I
    and-int/lit8 v1, v0, 0x2

    if-eqz v1, :cond_1

    .line 190
    iget-object v1, p0, Lcom/mediatek/ngin3d/android/StageWallpaperService$StageRenderer;->mStage:Lcom/mediatek/ngin3d/Stage;

    invoke-virtual {v1}, Lcom/mediatek/ngin3d/Stage;->dump()Ljava/lang/String;

    goto :goto_0

    .line 182
    .end local v0    # "debugOptions":I
    :cond_4
    iget-object v1, p0, Lcom/mediatek/ngin3d/android/StageWallpaperService$StageRenderer;->mPresentationEngine:Lcom/mediatek/ngin3d/presentation/PresentationEngine;

    invoke-interface {v1}, Lcom/mediatek/ngin3d/presentation/PresentationEngine;->render()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 183
    iget-object v1, p0, Lcom/mediatek/ngin3d/android/StageWallpaperService$StageRenderer;->mRenderCallback:Lcom/mediatek/ngin3d/presentation/PresentationEngine$RenderCallback;

    invoke-interface {v1}, Lcom/mediatek/ngin3d/presentation/PresentationEngine$RenderCallback;->requestRender()V

    goto :goto_1
.end method

.method public onSurfaceChanged(Ljavax/microedition/khronos/opengles/GL10;II)V
    .locals 8
    .param p1, "gl"    # Ljavax/microedition/khronos/opengles/GL10;
    .param p2, "width"    # I
    .param p3, "height"    # I

    .prologue
    const/high16 v7, 0x3f800000    # 1.0f

    const/4 v6, 0x0

    .line 119
    iget-object v1, p0, Lcom/mediatek/ngin3d/android/StageWallpaperService$StageRenderer;->this$0:Lcom/mediatek/ngin3d/android/StageWallpaperService;

    invoke-static {v1}, Lcom/mediatek/ngin3d/android/StageWallpaperService;->access$1(Lcom/mediatek/ngin3d/android/StageWallpaperService;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 120
    const-string v1, "StageWallpaper"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "onSurfaceChanged - width: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "height: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " id: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 121
    const-string v3, " tid:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Thread;->getId()J

    move-result-wide v4

    invoke-virtual {v2, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 120
    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 123
    :cond_0
    iget-object v1, p0, Lcom/mediatek/ngin3d/android/StageWallpaperService$StageRenderer;->mPresentationEngine:Lcom/mediatek/ngin3d/presentation/PresentationEngine;

    if-nez v1, :cond_4

    .line 124
    const/4 v0, 0x0

    .line 125
    .local v0, "cacheDir":Ljava/lang/String;
    iget-object v1, p0, Lcom/mediatek/ngin3d/android/StageWallpaperService$StageRenderer;->this$0:Lcom/mediatek/ngin3d/android/StageWallpaperService;

    invoke-virtual {v1}, Lcom/mediatek/ngin3d/android/StageWallpaperService;->getCacheDir()Ljava/io/File;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 126
    iget-object v1, p0, Lcom/mediatek/ngin3d/android/StageWallpaperService$StageRenderer;->this$0:Lcom/mediatek/ngin3d/android/StageWallpaperService;

    invoke-virtual {v1}, Lcom/mediatek/ngin3d/android/StageWallpaperService;->getCacheDir()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    .line 128
    :cond_1
    iget-object v1, p0, Lcom/mediatek/ngin3d/android/StageWallpaperService$StageRenderer;->mStage:Lcom/mediatek/ngin3d/Stage;

    invoke-static {v1}, Lcom/mediatek/ngin3d/Ngin3d;->createPresentationEngine(Lcom/mediatek/ngin3d/Stage;)Lcom/mediatek/ngin3d/presentation/PresentationEngine;

    move-result-object v1

    iput-object v1, p0, Lcom/mediatek/ngin3d/android/StageWallpaperService$StageRenderer;->mPresentationEngine:Lcom/mediatek/ngin3d/presentation/PresentationEngine;

    .line 129
    iget-object v1, p0, Lcom/mediatek/ngin3d/android/StageWallpaperService$StageRenderer;->mPresentationEngine:Lcom/mediatek/ngin3d/presentation/PresentationEngine;

    iget-object v2, p0, Lcom/mediatek/ngin3d/android/StageWallpaperService$StageRenderer;->this$0:Lcom/mediatek/ngin3d/android/StageWallpaperService;

    invoke-virtual {v2}, Lcom/mediatek/ngin3d/android/StageWallpaperService;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-interface {v1, p2, p3, v2, v0}, Lcom/mediatek/ngin3d/presentation/PresentationEngine;->initialize(IILandroid/content/res/Resources;Ljava/lang/String;)V

    .line 130
    iget-object v1, p0, Lcom/mediatek/ngin3d/android/StageWallpaperService$StageRenderer;->mPresentationEngine:Lcom/mediatek/ngin3d/presentation/PresentationEngine;

    iget-object v2, p0, Lcom/mediatek/ngin3d/android/StageWallpaperService$StageRenderer;->mRenderCallback:Lcom/mediatek/ngin3d/presentation/PresentationEngine$RenderCallback;

    invoke-interface {v1, v2}, Lcom/mediatek/ngin3d/presentation/PresentationEngine;->setRenderCallback(Lcom/mediatek/ngin3d/presentation/PresentationEngine$RenderCallback;)V

    .line 131
    iget-boolean v1, p0, Lcom/mediatek/ngin3d/android/StageWallpaperService$StageRenderer;->mShowFPS:Z

    if-eqz v1, :cond_2

    .line 132
    invoke-direct {p0}, Lcom/mediatek/ngin3d/android/StageWallpaperService$StageRenderer;->setupFPSText()V

    .line 134
    :cond_2
    iget-object v2, p0, Lcom/mediatek/ngin3d/android/StageWallpaperService$StageRenderer;->mSurfaceReadyLock:Ljava/lang/Object;

    monitor-enter v2

    .line 135
    :try_start_0
    iget-object v1, p0, Lcom/mediatek/ngin3d/android/StageWallpaperService$StageRenderer;->mSurfaceReadyLock:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V

    .line 134
    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 155
    .end local v0    # "cacheDir":Ljava/lang/String;
    :goto_0
    iget-boolean v1, p0, Lcom/mediatek/ngin3d/android/StageWallpaperService$StageRenderer;->mShowFPS:Z

    if-eqz v1, :cond_3

    .line 156
    iget-object v1, p0, Lcom/mediatek/ngin3d/android/StageWallpaperService$StageRenderer;->mTextFPS:Lcom/mediatek/ngin3d/Text;

    new-instance v2, Lcom/mediatek/ngin3d/Point;

    int-to-float v3, p2

    int-to-float v4, p3

    invoke-direct {v2, v3, v4}, Lcom/mediatek/ngin3d/Point;-><init>(FF)V

    invoke-virtual {v1, v2}, Lcom/mediatek/ngin3d/Text;->setPosition(Lcom/mediatek/ngin3d/Point;)V

    .line 157
    iget-object v1, p0, Lcom/mediatek/ngin3d/android/StageWallpaperService$StageRenderer;->mFPSLayer:Lcom/mediatek/ngin3d/Layer;

    invoke-virtual {v1, v6}, Lcom/mediatek/ngin3d/Layer;->setProjectionMode(I)V

    .line 158
    iget-object v1, p0, Lcom/mediatek/ngin3d/android/StageWallpaperService$StageRenderer;->mFPSLayer:Lcom/mediatek/ngin3d/Layer;

    new-instance v2, Lcom/mediatek/ngin3d/Point;

    div-int/lit8 v3, p2, 0x2

    int-to-float v3, v3

    div-int/lit8 v4, p3, 0x2

    int-to-float v4, v4

    invoke-direct {v2, v3, v4, v7}, Lcom/mediatek/ngin3d/Point;-><init>(FFF)V

    invoke-virtual {v1, v2}, Lcom/mediatek/ngin3d/Layer;->setCameraPosition(Lcom/mediatek/ngin3d/Point;)V

    .line 159
    iget-object v1, p0, Lcom/mediatek/ngin3d/android/StageWallpaperService$StageRenderer;->mFPSLayer:Lcom/mediatek/ngin3d/Layer;

    new-instance v2, Lcom/mediatek/ngin3d/Point;

    div-int/lit8 v3, p2, 0x2

    int-to-float v3, v3

    div-int/lit8 v4, p3, 0x2

    int-to-float v4, v4

    const/high16 v5, -0x40800000    # -1.0f

    invoke-direct {v2, v3, v4, v5}, Lcom/mediatek/ngin3d/Point;-><init>(FFF)V

    invoke-virtual {v1, v2}, Lcom/mediatek/ngin3d/Layer;->setCameraLookAt(Lcom/mediatek/ngin3d/Point;)V

    .line 160
    iget-object v1, p0, Lcom/mediatek/ngin3d/android/StageWallpaperService$StageRenderer;->mFPSLayer:Lcom/mediatek/ngin3d/Layer;

    invoke-virtual {v1, v7}, Lcom/mediatek/ngin3d/Layer;->setCameraNear(F)V

    .line 161
    iget-object v1, p0, Lcom/mediatek/ngin3d/android/StageWallpaperService$StageRenderer;->mFPSLayer:Lcom/mediatek/ngin3d/Layer;

    const/high16 v2, 0x41200000    # 10.0f

    invoke-virtual {v1, v2}, Lcom/mediatek/ngin3d/Layer;->setCameraFar(F)V

    .line 162
    iget-object v1, p0, Lcom/mediatek/ngin3d/android/StageWallpaperService$StageRenderer;->mFPSLayer:Lcom/mediatek/ngin3d/Layer;

    int-to-float v2, p2

    invoke-virtual {v1, v2}, Lcom/mediatek/ngin3d/Layer;->setCameraWidth(F)V

    .line 164
    :cond_3
    iget-object v1, p0, Lcom/mediatek/ngin3d/android/StageWallpaperService$StageRenderer;->mRenderCallback:Lcom/mediatek/ngin3d/presentation/PresentationEngine$RenderCallback;

    invoke-interface {v1}, Lcom/mediatek/ngin3d/presentation/PresentationEngine$RenderCallback;->requestRender()V

    .line 165
    return-void

    .line 134
    .restart local v0    # "cacheDir":Ljava/lang/String;
    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1

    .line 141
    .end local v0    # "cacheDir":Ljava/lang/String;
    :cond_4
    iget-object v1, p0, Lcom/mediatek/ngin3d/android/StageWallpaperService$StageRenderer;->mStage:Lcom/mediatek/ngin3d/Stage;

    const-string v2, "position"

    invoke-virtual {v1, v2}, Lcom/mediatek/ngin3d/Stage;->touchProperty(Ljava/lang/String;)V

    .line 145
    iget-object v1, p0, Lcom/mediatek/ngin3d/android/StageWallpaperService$StageRenderer;->mStage:Lcom/mediatek/ngin3d/Stage;

    const-string v2, "display_area"

    invoke-virtual {v1, v2}, Lcom/mediatek/ngin3d/Stage;->touchProperty(Ljava/lang/String;)V

    .line 149
    invoke-interface {p1, v6, v6, p2, p3}, Ljavax/microedition/khronos/opengles/GL10;->glViewport(IIII)V

    .line 152
    iget-object v1, p0, Lcom/mediatek/ngin3d/android/StageWallpaperService$StageRenderer;->mPresentationEngine:Lcom/mediatek/ngin3d/presentation/PresentationEngine;

    invoke-interface {v1, p2, p3}, Lcom/mediatek/ngin3d/presentation/PresentationEngine;->resize(II)V

    goto :goto_0
.end method

.method public onSurfaceCreated(Ljavax/microedition/khronos/opengles/GL10;Ljavax/microedition/khronos/egl/EGLConfig;)V
    .locals 4
    .param p1, "gl"    # Ljavax/microedition/khronos/opengles/GL10;
    .param p2, "config"    # Ljavax/microedition/khronos/egl/EGLConfig;

    .prologue
    .line 91
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/StageWallpaperService$StageRenderer;->this$0:Lcom/mediatek/ngin3d/android/StageWallpaperService;

    invoke-static {v0}, Lcom/mediatek/ngin3d/android/StageWallpaperService;->access$1(Lcom/mediatek/ngin3d/android/StageWallpaperService;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 92
    const-string v0, "StageWallpaper"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onSurfaceCreated, this: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " tid:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Thread;->getId()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 94
    :cond_0
    return-void
.end method

.method public pauseRendering()V
    .locals 1

    .prologue
    .line 227
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/StageWallpaperService$StageRenderer;->mPresentationEngine:Lcom/mediatek/ngin3d/presentation/PresentationEngine;

    if-eqz v0, :cond_0

    .line 228
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/StageWallpaperService$StageRenderer;->mPresentationEngine:Lcom/mediatek/ngin3d/presentation/PresentationEngine;

    invoke-interface {v0}, Lcom/mediatek/ngin3d/presentation/PresentationEngine;->pauseRendering()V

    .line 230
    :cond_0
    return-void
.end method

.method public resumeRendering()V
    .locals 1

    .prologue
    .line 237
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/StageWallpaperService$StageRenderer;->mPresentationEngine:Lcom/mediatek/ngin3d/presentation/PresentationEngine;

    if-eqz v0, :cond_0

    .line 238
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/StageWallpaperService$StageRenderer;->mPresentationEngine:Lcom/mediatek/ngin3d/presentation/PresentationEngine;

    invoke-interface {v0}, Lcom/mediatek/ngin3d/presentation/PresentationEngine;->resumeRendering()V

    .line 240
    :cond_0
    return-void
.end method

.method public waitSurfaceReady()V
    .locals 3

    .prologue
    .line 107
    iget-object v2, p0, Lcom/mediatek/ngin3d/android/StageWallpaperService$StageRenderer;->mSurfaceReadyLock:Ljava/lang/Object;

    monitor-enter v2

    .line 108
    :goto_0
    :try_start_0
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/android/StageWallpaperService$StageRenderer;->isSurfaceReady()Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 107
    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 116
    return-void

    .line 110
    :cond_0
    :try_start_1
    iget-object v1, p0, Lcom/mediatek/ngin3d/android/StageWallpaperService$StageRenderer;->mSurfaceReadyLock:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->wait()V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 111
    :catch_0
    move-exception v0

    .line 112
    .local v0, "e":Ljava/lang/InterruptedException;
    :try_start_2
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto :goto_0

    .line 107
    .end local v0    # "e":Ljava/lang/InterruptedException;
    :catchall_0
    move-exception v1

    monitor-exit v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1
.end method
