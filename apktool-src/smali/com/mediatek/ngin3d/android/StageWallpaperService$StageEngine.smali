.class public Lcom/mediatek/ngin3d/android/StageWallpaperService$StageEngine;
.super Lcom/mediatek/ngin3d/android/GLWallpaperService$GLEngine;
.source "StageWallpaperService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/ngin3d/android/StageWallpaperService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "StageEngine"
.end annotation


# instance fields
.field private mRenderer:Lcom/mediatek/ngin3d/android/StageWallpaperService$StageRenderer;

.field private mShowFPS:Z

.field private final mStage:Lcom/mediatek/ngin3d/Stage;

.field final synthetic this$0:Lcom/mediatek/ngin3d/android/StageWallpaperService;


# direct methods
.method public constructor <init>(Lcom/mediatek/ngin3d/android/StageWallpaperService;)V
    .locals 2

    .prologue
    .line 257
    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-direct {p0, p1, v0, v1}, Lcom/mediatek/ngin3d/android/StageWallpaperService$StageEngine;-><init>(Lcom/mediatek/ngin3d/android/StageWallpaperService;Lcom/mediatek/ngin3d/Stage;Z)V

    .line 258
    return-void
.end method

.method public constructor <init>(Lcom/mediatek/ngin3d/android/StageWallpaperService;Lcom/mediatek/ngin3d/Stage;)V
    .locals 1
    .param p2, "stage"    # Lcom/mediatek/ngin3d/Stage;

    .prologue
    .line 275
    const/4 v0, 0x1

    invoke-direct {p0, p1, p2, v0}, Lcom/mediatek/ngin3d/android/StageWallpaperService$StageEngine;-><init>(Lcom/mediatek/ngin3d/android/StageWallpaperService;Lcom/mediatek/ngin3d/Stage;Z)V

    .line 276
    return-void
.end method

.method public constructor <init>(Lcom/mediatek/ngin3d/android/StageWallpaperService;Lcom/mediatek/ngin3d/Stage;Z)V
    .locals 7
    .param p2, "stage"    # Lcom/mediatek/ngin3d/Stage;
    .param p3, "antiAlias"    # Z

    .prologue
    const/4 v3, 0x1

    const/4 v4, 0x0

    .line 284
    iput-object p1, p0, Lcom/mediatek/ngin3d/android/StageWallpaperService$StageEngine;->this$0:Lcom/mediatek/ngin3d/android/StageWallpaperService;

    .line 285
    invoke-direct {p0, p1}, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLEngine;-><init>(Lcom/mediatek/ngin3d/android/GLWallpaperService;)V

    .line 287
    if-nez p2, :cond_1

    .line 288
    new-instance v2, Lcom/mediatek/ngin3d/Stage;

    invoke-static {}, Lcom/mediatek/ngin3d/android/AndroidUiHandler;->create()Lcom/mediatek/ngin3d/UiHandler;

    move-result-object v5

    invoke-direct {v2, v5}, Lcom/mediatek/ngin3d/Stage;-><init>(Lcom/mediatek/ngin3d/UiHandler;)V

    iput-object v2, p0, Lcom/mediatek/ngin3d/android/StageWallpaperService$StageEngine;->mStage:Lcom/mediatek/ngin3d/Stage;

    .line 292
    :goto_0
    const-string v2, "debug.ngin3d.enable"

    invoke-static {v2, v4}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v0

    .line 293
    .local v0, "debugOptions":I
    and-int/lit8 v2, v0, 0x1

    if-eqz v2, :cond_2

    move v2, v3

    :goto_1
    iput-boolean v2, p0, Lcom/mediatek/ngin3d/android/StageWallpaperService$StageEngine;->mShowFPS:Z

    .line 294
    and-int/lit8 v2, v0, 0x4

    if-eqz v2, :cond_3

    move v2, v3

    :goto_2
    invoke-static {p1, v2}, Lcom/mediatek/ngin3d/android/StageWallpaperService;->access$2(Lcom/mediatek/ngin3d/android/StageWallpaperService;Z)V

    .line 295
    new-instance v1, Lcom/mediatek/ngin3d/android/StageWallpaperService$StageEngine$1;

    invoke-direct {v1, p0}, Lcom/mediatek/ngin3d/android/StageWallpaperService$StageEngine$1;-><init>(Lcom/mediatek/ngin3d/android/StageWallpaperService$StageEngine;)V

    .line 300
    .local v1, "mRenderCallback":Lcom/mediatek/ngin3d/presentation/PresentationEngine$RenderCallback;
    if-eqz p3, :cond_0

    .line 301
    new-instance v2, Lcom/mediatek/ngin3d/android/MultisampleConfigChooser;

    invoke-direct {v2}, Lcom/mediatek/ngin3d/android/MultisampleConfigChooser;-><init>()V

    invoke-virtual {p0, v2}, Lcom/mediatek/ngin3d/android/StageWallpaperService$StageEngine;->setEGLConfigChooser(Lcom/mediatek/ngin3d/android/EGLConfigChooser;)V

    .line 303
    :cond_0
    new-instance v2, Lcom/mediatek/ngin3d/android/StageWallpaperService$StageRenderer;

    iget-object v5, p0, Lcom/mediatek/ngin3d/android/StageWallpaperService$StageEngine;->mStage:Lcom/mediatek/ngin3d/Stage;

    iget-boolean v6, p0, Lcom/mediatek/ngin3d/android/StageWallpaperService$StageEngine;->mShowFPS:Z

    invoke-direct {v2, p1, v5, v1, v6}, Lcom/mediatek/ngin3d/android/StageWallpaperService$StageRenderer;-><init>(Lcom/mediatek/ngin3d/android/StageWallpaperService;Lcom/mediatek/ngin3d/Stage;Lcom/mediatek/ngin3d/presentation/PresentationEngine$RenderCallback;Z)V

    invoke-virtual {p0, v2}, Lcom/mediatek/ngin3d/android/StageWallpaperService$StageEngine;->setRenderer(Lcom/mediatek/ngin3d/android/StageWallpaperService$StageRenderer;)V

    .line 305
    iget-boolean v2, p0, Lcom/mediatek/ngin3d/android/StageWallpaperService$StageEngine;->mShowFPS:Z

    if-eqz v2, :cond_4

    .line 306
    invoke-virtual {p0, v3}, Lcom/mediatek/ngin3d/android/StageWallpaperService$StageEngine;->setRenderMode(I)V

    .line 310
    :goto_3
    return-void

    .line 290
    .end local v0    # "debugOptions":I
    .end local v1    # "mRenderCallback":Lcom/mediatek/ngin3d/presentation/PresentationEngine$RenderCallback;
    :cond_1
    iput-object p2, p0, Lcom/mediatek/ngin3d/android/StageWallpaperService$StageEngine;->mStage:Lcom/mediatek/ngin3d/Stage;

    goto :goto_0

    .restart local v0    # "debugOptions":I
    :cond_2
    move v2, v4

    .line 293
    goto :goto_1

    :cond_3
    move v2, v4

    .line 294
    goto :goto_2

    .line 308
    .restart local v1    # "mRenderCallback":Lcom/mediatek/ngin3d/presentation/PresentationEngine$RenderCallback;
    :cond_4
    invoke-virtual {p0, v4}, Lcom/mediatek/ngin3d/android/StageWallpaperService$StageEngine;->setRenderMode(I)V

    goto :goto_3
.end method

.method public constructor <init>(Lcom/mediatek/ngin3d/android/StageWallpaperService;Z)V
    .locals 1
    .param p2, "antiAlias"    # Z

    .prologue
    .line 266
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0, p2}, Lcom/mediatek/ngin3d/android/StageWallpaperService$StageEngine;-><init>(Lcom/mediatek/ngin3d/android/StageWallpaperService;Lcom/mediatek/ngin3d/Stage;Z)V

    .line 267
    return-void
.end method


# virtual methods
.method public getPresentationEngine()Lcom/mediatek/ngin3d/presentation/PresentationEngine;
    .locals 1

    .prologue
    .line 378
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/StageWallpaperService$StageEngine;->mRenderer:Lcom/mediatek/ngin3d/android/StageWallpaperService$StageRenderer;

    invoke-virtual {v0}, Lcom/mediatek/ngin3d/android/StageWallpaperService$StageRenderer;->getPresentationEngine()Lcom/mediatek/ngin3d/presentation/PresentationEngine;

    move-result-object v0

    return-object v0
.end method

.method public getStage()Lcom/mediatek/ngin3d/Stage;
    .locals 1

    .prologue
    .line 356
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/StageWallpaperService$StageEngine;->mStage:Lcom/mediatek/ngin3d/Stage;

    return-object v0
.end method

.method public onDestroy()V
    .locals 4

    .prologue
    .line 314
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/StageWallpaperService$StageEngine;->this$0:Lcom/mediatek/ngin3d/android/StageWallpaperService;

    invoke-static {v0}, Lcom/mediatek/ngin3d/android/StageWallpaperService;->access$1(Lcom/mediatek/ngin3d/android/StageWallpaperService;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 315
    const-string v0, "StageWallpaper"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "StageEngine onDestroy, this: "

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

    .line 317
    :cond_0
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/StageWallpaperService$StageEngine;->mRenderer:Lcom/mediatek/ngin3d/android/StageWallpaperService$StageRenderer;

    if-eqz v0, :cond_1

    .line 318
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/StageWallpaperService$StageEngine;->mRenderer:Lcom/mediatek/ngin3d/android/StageWallpaperService$StageRenderer;

    invoke-virtual {v0}, Lcom/mediatek/ngin3d/android/StageWallpaperService$StageRenderer;->onDestroy()V

    .line 319
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/ngin3d/android/StageWallpaperService$StageEngine;->mRenderer:Lcom/mediatek/ngin3d/android/StageWallpaperService$StageRenderer;

    .line 321
    :cond_1
    invoke-super {p0}, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLEngine;->onDestroy()V

    .line 323
    return-void
.end method

.method public onPause()V
    .locals 4

    .prologue
    .line 327
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/StageWallpaperService$StageEngine;->this$0:Lcom/mediatek/ngin3d/android/StageWallpaperService;

    invoke-static {v0}, Lcom/mediatek/ngin3d/android/StageWallpaperService;->access$1(Lcom/mediatek/ngin3d/android/StageWallpaperService;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 328
    const-string v0, "StageWallpaper"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "StageEngine onPause, this: "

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

    .line 330
    :cond_0
    iget-boolean v0, p0, Lcom/mediatek/ngin3d/android/StageWallpaperService$StageEngine;->mShowFPS:Z

    if-eqz v0, :cond_1

    .line 331
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/mediatek/ngin3d/android/StageWallpaperService$StageEngine;->setRenderMode(I)V

    .line 333
    :cond_1
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/StageWallpaperService$StageEngine;->mRenderer:Lcom/mediatek/ngin3d/android/StageWallpaperService$StageRenderer;

    if-eqz v0, :cond_2

    .line 334
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/StageWallpaperService$StageEngine;->mRenderer:Lcom/mediatek/ngin3d/android/StageWallpaperService$StageRenderer;

    invoke-virtual {v0}, Lcom/mediatek/ngin3d/android/StageWallpaperService$StageRenderer;->pauseRendering()V

    .line 336
    :cond_2
    invoke-super {p0}, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLEngine;->onPause()V

    .line 337
    return-void
.end method

.method public onResume()V
    .locals 4

    .prologue
    .line 341
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/StageWallpaperService$StageEngine;->this$0:Lcom/mediatek/ngin3d/android/StageWallpaperService;

    invoke-static {v0}, Lcom/mediatek/ngin3d/android/StageWallpaperService;->access$1(Lcom/mediatek/ngin3d/android/StageWallpaperService;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 342
    const-string v0, "StageWallpaper"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "StageEngine onResume, this: "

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

    .line 344
    :cond_0
    invoke-super {p0}, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLEngine;->onResume()V

    .line 345
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/StageWallpaperService$StageEngine;->mRenderer:Lcom/mediatek/ngin3d/android/StageWallpaperService$StageRenderer;

    if-eqz v0, :cond_1

    .line 347
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/StageWallpaperService$StageEngine;->mRenderer:Lcom/mediatek/ngin3d/android/StageWallpaperService$StageRenderer;

    invoke-virtual {v0}, Lcom/mediatek/ngin3d/android/StageWallpaperService$StageRenderer;->resumeRendering()V

    .line 349
    :cond_1
    iget-boolean v0, p0, Lcom/mediatek/ngin3d/android/StageWallpaperService$StageEngine;->mShowFPS:Z

    if-eqz v0, :cond_2

    .line 350
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/mediatek/ngin3d/android/StageWallpaperService$StageEngine;->setRenderMode(I)V

    .line 352
    :cond_2
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/android/StageWallpaperService$StageEngine;->requestRender()V

    .line 353
    return-void
.end method

.method public final setRenderer(Lcom/mediatek/ngin3d/android/StageWallpaperService$StageRenderer;)V
    .locals 3
    .param p1, "renderer"    # Lcom/mediatek/ngin3d/android/StageWallpaperService$StageRenderer;

    .prologue
    .line 363
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/StageWallpaperService$StageEngine;->this$0:Lcom/mediatek/ngin3d/android/StageWallpaperService;

    invoke-static {v0}, Lcom/mediatek/ngin3d/android/StageWallpaperService;->access$1(Lcom/mediatek/ngin3d/android/StageWallpaperService;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 364
    const-string v0, "StageWallpaper"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "setRenderer: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 366
    :cond_0
    invoke-super {p0, p1}, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLEngine;->setRenderer(Lcom/mediatek/ngin3d/android/GLWallpaperService$Renderer;)V

    .line 367
    iput-object p1, p0, Lcom/mediatek/ngin3d/android/StageWallpaperService$StageEngine;->mRenderer:Lcom/mediatek/ngin3d/android/StageWallpaperService$StageRenderer;

    .line 368
    return-void
.end method

.method public waitSurfaceReady()V
    .locals 2

    .prologue
    .line 382
    const-string v0, "StageWallpaper"

    const-string v1, "waitSurfaceReady"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 383
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/StageWallpaperService$StageEngine;->mRenderer:Lcom/mediatek/ngin3d/android/StageWallpaperService$StageRenderer;

    invoke-virtual {v0}, Lcom/mediatek/ngin3d/android/StageWallpaperService$StageRenderer;->waitSurfaceReady()V

    .line 384
    return-void
.end method
