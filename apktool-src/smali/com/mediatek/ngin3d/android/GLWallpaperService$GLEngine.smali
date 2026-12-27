.class public Lcom/mediatek/ngin3d/android/GLWallpaperService$GLEngine;
.super Landroid/service/wallpaper/WallpaperService$Engine;
.source "GLWallpaperService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/ngin3d/android/GLWallpaperService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "GLEngine"
.end annotation


# static fields
.field public static final RENDERMODE_CONTINUOUSLY:I = 0x1

.field public static final RENDERMODE_WHEN_DIRTY:I


# instance fields
.field private mDebugFlags:I

.field private mEGLConfigChooser:Lcom/mediatek/ngin3d/android/EGLConfigChooser;

.field private mEGLContextFactory:Lcom/mediatek/ngin3d/android/GLWallpaperService$EGLContextFactory;

.field private mEGLWindowSurfaceFactory:Lcom/mediatek/ngin3d/android/GLWallpaperService$EGLWindowSurfaceFactory;

.field private mGLThread:Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;

.field private mGLWrapper:Lcom/mediatek/ngin3d/android/GLWallpaperService$GLWrapper;

.field private mSurfaceChanged:Z

.field final synthetic this$0:Lcom/mediatek/ngin3d/android/GLWallpaperService;


# direct methods
.method public constructor <init>(Lcom/mediatek/ngin3d/android/GLWallpaperService;)V
    .locals 0

    .prologue
    .line 95
    iput-object p1, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLEngine;->this$0:Lcom/mediatek/ngin3d/android/GLWallpaperService;

    .line 96
    invoke-direct {p0, p1}, Landroid/service/wallpaper/WallpaperService$Engine;-><init>(Landroid/service/wallpaper/WallpaperService;)V

    .line 97
    return-void
.end method

.method private checkRenderThreadState()V
    .locals 2

    .prologue
    .line 272
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLEngine;->mGLThread:Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;

    if-eqz v0, :cond_0

    .line 273
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "setRenderer has already been called for this instance."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 275
    :cond_0
    return-void
.end method


# virtual methods
.method public getRenderMode()I
    .locals 1

    .prologue
    .line 252
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLEngine;->mGLThread:Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;

    invoke-virtual {v0}, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->getRenderMode()I

    move-result v0

    return v0
.end method

.method public onCreate(Landroid/view/SurfaceHolder;)V
    .locals 0
    .param p1, "surfaceHolder"    # Landroid/view/SurfaceHolder;

    .prologue
    .line 122
    invoke-super {p0, p1}, Landroid/service/wallpaper/WallpaperService$Engine;->onCreate(Landroid/view/SurfaceHolder;)V

    .line 123
    return-void
.end method

.method public onDestroy()V
    .locals 4

    .prologue
    .line 127
    const-string v0, "GLWallpaperService"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onDestroy() tid:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Thread;->getId()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 128
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLEngine;->mGLThread:Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;

    invoke-virtual {v0}, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->onPause()V

    .line 129
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLEngine;->mGLThread:Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;

    invoke-virtual {v0}, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->requestExitAndWait()V

    .line 130
    invoke-super {p0}, Landroid/service/wallpaper/WallpaperService$Engine;->onDestroy()V

    .line 131
    return-void
.end method

.method public onPause()V
    .locals 1

    .prologue
    .line 260
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLEngine;->mGLThread:Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;

    invoke-virtual {v0}, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->onPause()V

    .line 261
    return-void
.end method

.method public onResume()V
    .locals 1

    .prologue
    .line 264
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLEngine;->mGLThread:Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;

    invoke-virtual {v0}, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->onResume()V

    .line 265
    return-void
.end method

.method public onSurfaceChanged(Landroid/view/SurfaceHolder;III)V
    .locals 4
    .param p1, "holder"    # Landroid/view/SurfaceHolder;
    .param p2, "format"    # I
    .param p3, "width"    # I
    .param p4, "height"    # I

    .prologue
    .line 135
    const-string v0, "GLWallpaperService"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onSurfaceChanged() tid:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Thread;->getId()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 136
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLEngine;->mSurfaceChanged:Z

    .line 137
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLEngine;->mGLThread:Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;

    invoke-virtual {v0, p3, p4}, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->onWindowResize(II)V

    .line 138
    invoke-super {p0, p1, p2, p3, p4}, Landroid/service/wallpaper/WallpaperService$Engine;->onSurfaceChanged(Landroid/view/SurfaceHolder;III)V

    .line 139
    return-void
.end method

.method public onSurfaceCreated(Landroid/view/SurfaceHolder;)V
    .locals 4
    .param p1, "holder"    # Landroid/view/SurfaceHolder;

    .prologue
    .line 143
    const-string v0, "GLWallpaperService"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onSurfaceCreated() tid:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Thread;->getId()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 144
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLEngine;->mGLThread:Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;

    invoke-virtual {v0, p1}, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->surfaceCreated(Landroid/view/SurfaceHolder;)V

    .line 145
    invoke-super {p0, p1}, Landroid/service/wallpaper/WallpaperService$Engine;->onSurfaceCreated(Landroid/view/SurfaceHolder;)V

    .line 146
    return-void
.end method

.method public onSurfaceDestroyed(Landroid/view/SurfaceHolder;)V
    .locals 6
    .param p1, "holder"    # Landroid/view/SurfaceHolder;

    .prologue
    .line 150
    const-string v1, "GLWallpaperService"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "onSurfaceDestroyed() tid:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Thread;->getId()J

    move-result-wide v4

    invoke-virtual {v2, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 151
    iget-object v1, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLEngine;->mGLThread:Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;

    invoke-virtual {v1}, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->onPause()V

    .line 152
    iget-object v1, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLEngine;->mGLThread:Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;

    invoke-virtual {v1}, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->surfaceDestroyed()V

    .line 155
    const-wide/16 v2, 0x64

    :try_start_0
    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 159
    :goto_0
    invoke-super {p0, p1}, Landroid/service/wallpaper/WallpaperService$Engine;->onSurfaceDestroyed(Landroid/view/SurfaceHolder;)V

    .line 160
    return-void

    .line 156
    :catch_0
    move-exception v0

    .line 157
    .local v0, "e":Ljava/lang/InterruptedException;
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto :goto_0
.end method

.method public onVisibilityChanged(Z)V
    .locals 4
    .param p1, "visible"    # Z

    .prologue
    .line 101
    const-string v0, "GLWallpaperService"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onVisibilityChanged()"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 102
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " tid:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 103
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Thread;->getId()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 101
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 105
    if-eqz p1, :cond_0

    .line 106
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLEngine;->onResume()V

    .line 117
    :goto_0
    invoke-super {p0, p1}, Landroid/service/wallpaper/WallpaperService$Engine;->onVisibilityChanged(Z)V

    .line 118
    return-void

    .line 110
    :cond_0
    iget-boolean v0, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLEngine;->mSurfaceChanged:Z

    if-eqz v0, :cond_1

    .line 111
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLEngine;->mSurfaceChanged:Z

    goto :goto_0

    .line 113
    :cond_1
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLEngine;->onPause()V

    goto :goto_0
.end method

.method public queueEvent(Ljava/lang/Runnable;)V
    .locals 1
    .param p1, "r"    # Ljava/lang/Runnable;

    .prologue
    .line 268
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLEngine;->mGLThread:Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;

    invoke-virtual {v0, p1}, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->queueEvent(Ljava/lang/Runnable;)V

    .line 269
    return-void
.end method

.method public requestRender()V
    .locals 1

    .prologue
    .line 256
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLEngine;->mGLThread:Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;

    invoke-virtual {v0}, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->requestRender()V

    .line 257
    return-void
.end method

.method public setEGLConfigChooser(IIIIII)V
    .locals 7
    .param p1, "redSize"    # I
    .param p2, "greenSize"    # I
    .param p3, "blueSize"    # I
    .param p4, "alphaSize"    # I
    .param p5, "depthSize"    # I
    .param p6, "stencilSize"    # I

    .prologue
    .line 243
    new-instance v0, Lcom/mediatek/ngin3d/android/ComponentSizeChooser;

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    move v6, p6

    .line 244
    invoke-direct/range {v0 .. v6}, Lcom/mediatek/ngin3d/android/ComponentSizeChooser;-><init>(IIIIII)V

    .line 243
    invoke-virtual {p0, v0}, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLEngine;->setEGLConfigChooser(Lcom/mediatek/ngin3d/android/EGLConfigChooser;)V

    .line 245
    return-void
.end method

.method public setEGLConfigChooser(Lcom/mediatek/ngin3d/android/EGLConfigChooser;)V
    .locals 0
    .param p1, "configChooser"    # Lcom/mediatek/ngin3d/android/EGLConfigChooser;

    .prologue
    .line 225
    invoke-direct {p0}, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLEngine;->checkRenderThreadState()V

    .line 226
    iput-object p1, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLEngine;->mEGLConfigChooser:Lcom/mediatek/ngin3d/android/EGLConfigChooser;

    .line 227
    return-void
.end method

.method public setEGLConfigChooser(Z)V
    .locals 1
    .param p1, "needDepth"    # Z

    .prologue
    .line 221
    new-instance v0, Lcom/mediatek/ngin3d/android/SimpleEGLConfigChooser;

    invoke-direct {v0, p1}, Lcom/mediatek/ngin3d/android/SimpleEGLConfigChooser;-><init>(Z)V

    invoke-virtual {p0, v0}, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLEngine;->setEGLConfigChooser(Lcom/mediatek/ngin3d/android/EGLConfigChooser;)V

    .line 222
    return-void
.end method

.method public setEGLContextFactory(Lcom/mediatek/ngin3d/android/GLWallpaperService$EGLContextFactory;)V
    .locals 0
    .param p1, "factory"    # Lcom/mediatek/ngin3d/android/GLWallpaperService$EGLContextFactory;

    .prologue
    .line 202
    invoke-direct {p0}, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLEngine;->checkRenderThreadState()V

    .line 203
    iput-object p1, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLEngine;->mEGLContextFactory:Lcom/mediatek/ngin3d/android/GLWallpaperService$EGLContextFactory;

    .line 204
    return-void
.end method

.method public setEGLWindowSurfaceFactory(Lcom/mediatek/ngin3d/android/GLWallpaperService$EGLWindowSurfaceFactory;)V
    .locals 0
    .param p1, "factory"    # Lcom/mediatek/ngin3d/android/GLWallpaperService$EGLWindowSurfaceFactory;

    .prologue
    .line 187
    invoke-direct {p0}, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLEngine;->checkRenderThreadState()V

    .line 188
    iput-object p1, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLEngine;->mEGLWindowSurfaceFactory:Lcom/mediatek/ngin3d/android/GLWallpaperService$EGLWindowSurfaceFactory;

    .line 189
    return-void
.end method

.method public setRenderMode(I)V
    .locals 1
    .param p1, "renderMode"    # I

    .prologue
    .line 248
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLEngine;->mGLThread:Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;

    invoke-virtual {v0, p1}, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->setRenderMode(I)V

    .line 249
    return-void
.end method

.method public setRenderer(Lcom/mediatek/ngin3d/android/GLWallpaperService$Renderer;)V
    .locals 7
    .param p1, "renderer"    # Lcom/mediatek/ngin3d/android/GLWallpaperService$Renderer;

    .prologue
    .line 163
    invoke-direct {p0}, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLEngine;->checkRenderThreadState()V

    .line 164
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLEngine;->mEGLConfigChooser:Lcom/mediatek/ngin3d/android/EGLConfigChooser;

    if-nez v0, :cond_0

    .line 165
    new-instance v0, Lcom/mediatek/ngin3d/android/SimpleEGLConfigChooser;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lcom/mediatek/ngin3d/android/SimpleEGLConfigChooser;-><init>(Z)V

    iput-object v0, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLEngine;->mEGLConfigChooser:Lcom/mediatek/ngin3d/android/EGLConfigChooser;

    .line 167
    :cond_0
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLEngine;->mEGLContextFactory:Lcom/mediatek/ngin3d/android/GLWallpaperService$EGLContextFactory;

    if-nez v0, :cond_1

    .line 168
    new-instance v0, Lcom/mediatek/ngin3d/android/GLWallpaperService$DefaultContextFactory;

    iget-object v1, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLEngine;->this$0:Lcom/mediatek/ngin3d/android/GLWallpaperService;

    invoke-direct {v0, v1}, Lcom/mediatek/ngin3d/android/GLWallpaperService$DefaultContextFactory;-><init>(Lcom/mediatek/ngin3d/android/GLWallpaperService;)V

    iput-object v0, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLEngine;->mEGLContextFactory:Lcom/mediatek/ngin3d/android/GLWallpaperService$EGLContextFactory;

    .line 170
    :cond_1
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLEngine;->mEGLWindowSurfaceFactory:Lcom/mediatek/ngin3d/android/GLWallpaperService$EGLWindowSurfaceFactory;

    if-nez v0, :cond_2

    .line 171
    new-instance v0, Lcom/mediatek/ngin3d/android/GLWallpaperService$DefaultWindowSurfaceFactory;

    iget-object v1, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLEngine;->this$0:Lcom/mediatek/ngin3d/android/GLWallpaperService;

    invoke-direct {v0, v1}, Lcom/mediatek/ngin3d/android/GLWallpaperService$DefaultWindowSurfaceFactory;-><init>(Lcom/mediatek/ngin3d/android/GLWallpaperService;)V

    iput-object v0, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLEngine;->mEGLWindowSurfaceFactory:Lcom/mediatek/ngin3d/android/GLWallpaperService$EGLWindowSurfaceFactory;

    .line 173
    :cond_2
    new-instance v0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;

    iget-object v1, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLEngine;->this$0:Lcom/mediatek/ngin3d/android/GLWallpaperService;

    iget-object v3, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLEngine;->mEGLConfigChooser:Lcom/mediatek/ngin3d/android/EGLConfigChooser;

    iget-object v4, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLEngine;->mEGLContextFactory:Lcom/mediatek/ngin3d/android/GLWallpaperService$EGLContextFactory;

    iget-object v5, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLEngine;->mEGLWindowSurfaceFactory:Lcom/mediatek/ngin3d/android/GLWallpaperService$EGLWindowSurfaceFactory;

    iget-object v6, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLEngine;->mGLWrapper:Lcom/mediatek/ngin3d/android/GLWallpaperService$GLWrapper;

    move-object v2, p1

    invoke-direct/range {v0 .. v6}, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;-><init>(Lcom/mediatek/ngin3d/android/GLWallpaperService;Lcom/mediatek/ngin3d/android/GLWallpaperService$Renderer;Lcom/mediatek/ngin3d/android/EGLConfigChooser;Lcom/mediatek/ngin3d/android/GLWallpaperService$EGLContextFactory;Lcom/mediatek/ngin3d/android/GLWallpaperService$EGLWindowSurfaceFactory;Lcom/mediatek/ngin3d/android/GLWallpaperService$GLWrapper;)V

    iput-object v0, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLEngine;->mGLThread:Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;

    .line 174
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLEngine;->mGLThread:Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;

    invoke-virtual {v0}, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->start()V

    .line 175
    return-void
.end method
