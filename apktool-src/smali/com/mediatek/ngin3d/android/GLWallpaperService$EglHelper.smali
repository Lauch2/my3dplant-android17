.class Lcom/mediatek/ngin3d/android/GLWallpaperService$EglHelper;
.super Ljava/lang/Object;
.source "GLWallpaperService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/ngin3d/android/GLWallpaperService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "EglHelper"
.end annotation


# instance fields
.field private final mEGLConfigChooser:Lcom/mediatek/ngin3d/android/EGLConfigChooser;

.field private final mEGLContextFactory:Lcom/mediatek/ngin3d/android/GLWallpaperService$EGLContextFactory;

.field private final mEGLWindowSurfaceFactory:Lcom/mediatek/ngin3d/android/GLWallpaperService$EGLWindowSurfaceFactory;

.field private mEgl:Ljavax/microedition/khronos/egl/EGL10;

.field mEglConfig:Ljavax/microedition/khronos/egl/EGLConfig;

.field private mEglContext:Ljavax/microedition/khronos/egl/EGLContext;

.field private mEglDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

.field private mEglSurface:Ljavax/microedition/khronos/egl/EGLSurface;

.field private final mGLWrapper:Lcom/mediatek/ngin3d/android/GLWallpaperService$GLWrapper;

.field final synthetic this$0:Lcom/mediatek/ngin3d/android/GLWallpaperService;


# direct methods
.method public constructor <init>(Lcom/mediatek/ngin3d/android/GLWallpaperService;Lcom/mediatek/ngin3d/android/EGLConfigChooser;Lcom/mediatek/ngin3d/android/GLWallpaperService$EGLContextFactory;Lcom/mediatek/ngin3d/android/GLWallpaperService$EGLWindowSurfaceFactory;Lcom/mediatek/ngin3d/android/GLWallpaperService$GLWrapper;)V
    .locals 0
    .param p2, "chooser"    # Lcom/mediatek/ngin3d/android/EGLConfigChooser;
    .param p3, "contextFactory"    # Lcom/mediatek/ngin3d/android/GLWallpaperService$EGLContextFactory;
    .param p4, "surfaceFactory"    # Lcom/mediatek/ngin3d/android/GLWallpaperService$EGLWindowSurfaceFactory;
    .param p5, "wrapper"    # Lcom/mediatek/ngin3d/android/GLWallpaperService$GLWrapper;

    .prologue
    .line 380
    iput-object p1, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$EglHelper;->this$0:Lcom/mediatek/ngin3d/android/GLWallpaperService;

    .line 379
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 381
    iput-object p2, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$EglHelper;->mEGLConfigChooser:Lcom/mediatek/ngin3d/android/EGLConfigChooser;

    .line 382
    iput-object p3, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$EglHelper;->mEGLContextFactory:Lcom/mediatek/ngin3d/android/GLWallpaperService$EGLContextFactory;

    .line 383
    iput-object p4, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$EglHelper;->mEGLWindowSurfaceFactory:Lcom/mediatek/ngin3d/android/GLWallpaperService$EGLWindowSurfaceFactory;

    .line 384
    iput-object p5, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$EglHelper;->mGLWrapper:Lcom/mediatek/ngin3d/android/GLWallpaperService$GLWrapper;

    .line 385
    return-void
.end method


# virtual methods
.method public createSurface(Landroid/view/SurfaceHolder;)Ljavax/microedition/khronos/opengles/GL;
    .locals 6
    .param p1, "holder"    # Landroid/view/SurfaceHolder;

    .prologue
    .line 441
    const-string v1, "GLThread"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "createSurface()  tid="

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

    .line 447
    iget-object v1, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$EglHelper;->mEglSurface:Ljavax/microedition/khronos/egl/EGLSurface;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$EglHelper;->mEglSurface:Ljavax/microedition/khronos/egl/EGLSurface;

    sget-object v2, Ljavax/microedition/khronos/egl/EGL10;->EGL_NO_SURFACE:Ljavax/microedition/khronos/egl/EGLSurface;

    if-eq v1, v2, :cond_0

    .line 451
    iget-object v1, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$EglHelper;->mEgl:Ljavax/microedition/khronos/egl/EGL10;

    iget-object v2, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$EglHelper;->mEglDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    sget-object v3, Ljavax/microedition/khronos/egl/EGL10;->EGL_NO_SURFACE:Ljavax/microedition/khronos/egl/EGLSurface;

    sget-object v4, Ljavax/microedition/khronos/egl/EGL10;->EGL_NO_SURFACE:Ljavax/microedition/khronos/egl/EGLSurface;

    sget-object v5, Ljavax/microedition/khronos/egl/EGL10;->EGL_NO_CONTEXT:Ljavax/microedition/khronos/egl/EGLContext;

    invoke-interface {v1, v2, v3, v4, v5}, Ljavax/microedition/khronos/egl/EGL10;->eglMakeCurrent(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLSurface;Ljavax/microedition/khronos/egl/EGLSurface;Ljavax/microedition/khronos/egl/EGLContext;)Z

    .line 452
    iget-object v1, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$EglHelper;->mEGLWindowSurfaceFactory:Lcom/mediatek/ngin3d/android/GLWallpaperService$EGLWindowSurfaceFactory;

    iget-object v2, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$EglHelper;->mEgl:Ljavax/microedition/khronos/egl/EGL10;

    iget-object v3, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$EglHelper;->mEglDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    iget-object v4, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$EglHelper;->mEglSurface:Ljavax/microedition/khronos/egl/EGLSurface;

    invoke-interface {v1, v2, v3, v4}, Lcom/mediatek/ngin3d/android/GLWallpaperService$EGLWindowSurfaceFactory;->destroySurface(Ljavax/microedition/khronos/egl/EGL10;Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLSurface;)V

    .line 458
    :cond_0
    iget-object v1, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$EglHelper;->mEGLWindowSurfaceFactory:Lcom/mediatek/ngin3d/android/GLWallpaperService$EGLWindowSurfaceFactory;

    iget-object v2, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$EglHelper;->mEgl:Ljavax/microedition/khronos/egl/EGL10;

    iget-object v3, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$EglHelper;->mEglDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    iget-object v4, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$EglHelper;->mEglConfig:Ljavax/microedition/khronos/egl/EGLConfig;

    invoke-interface {v1, v2, v3, v4, p1}, Lcom/mediatek/ngin3d/android/GLWallpaperService$EGLWindowSurfaceFactory;->createWindowSurface(Ljavax/microedition/khronos/egl/EGL10;Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLConfig;Ljava/lang/Object;)Ljavax/microedition/khronos/egl/EGLSurface;

    move-result-object v1

    iput-object v1, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$EglHelper;->mEglSurface:Ljavax/microedition/khronos/egl/EGLSurface;

    .line 460
    iget-object v1, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$EglHelper;->mEglSurface:Ljavax/microedition/khronos/egl/EGLSurface;

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$EglHelper;->mEglSurface:Ljavax/microedition/khronos/egl/EGLSurface;

    sget-object v2, Ljavax/microedition/khronos/egl/EGL10;->EGL_NO_SURFACE:Ljavax/microedition/khronos/egl/EGLSurface;

    if-ne v1, v2, :cond_2

    .line 461
    :cond_1
    new-instance v1, Ljava/lang/RuntimeException;

    const-string v2, "createWindowSurface failed"

    invoke-direct {v1, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 467
    :cond_2
    iget-object v1, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$EglHelper;->mEgl:Ljavax/microedition/khronos/egl/EGL10;

    iget-object v2, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$EglHelper;->mEglDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    iget-object v3, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$EglHelper;->mEglSurface:Ljavax/microedition/khronos/egl/EGLSurface;

    iget-object v4, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$EglHelper;->mEglSurface:Ljavax/microedition/khronos/egl/EGLSurface;

    iget-object v5, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$EglHelper;->mEglContext:Ljavax/microedition/khronos/egl/EGLContext;

    invoke-interface {v1, v2, v3, v4, v5}, Ljavax/microedition/khronos/egl/EGL10;->eglMakeCurrent(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLSurface;Ljavax/microedition/khronos/egl/EGLSurface;Ljavax/microedition/khronos/egl/EGLContext;)Z

    move-result v1

    if-nez v1, :cond_3

    .line 468
    new-instance v1, Ljava/lang/RuntimeException;

    const-string v2, "eglMakeCurrent failed."

    invoke-direct {v1, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 471
    :cond_3
    iget-object v1, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$EglHelper;->mEglContext:Ljavax/microedition/khronos/egl/EGLContext;

    invoke-virtual {v1}, Ljavax/microedition/khronos/egl/EGLContext;->getGL()Ljavax/microedition/khronos/opengles/GL;

    move-result-object v0

    .line 472
    .local v0, "gl":Ljavax/microedition/khronos/opengles/GL;
    iget-object v1, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$EglHelper;->mGLWrapper:Lcom/mediatek/ngin3d/android/GLWallpaperService$GLWrapper;

    if-eqz v1, :cond_4

    .line 473
    iget-object v1, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$EglHelper;->mGLWrapper:Lcom/mediatek/ngin3d/android/GLWallpaperService$GLWrapper;

    invoke-interface {v1, v0}, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLWrapper;->wrap(Ljavax/microedition/khronos/opengles/GL;)Ljavax/microedition/khronos/opengles/GL;

    move-result-object v0

    .line 476
    :cond_4
    return-object v0
.end method

.method public destroySurface()V
    .locals 5

    .prologue
    .line 499
    const-string v0, "GLThread"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "destroySurface()  tid="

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

    .line 501
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$EglHelper;->mEglSurface:Ljavax/microedition/khronos/egl/EGLSurface;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$EglHelper;->mEglSurface:Ljavax/microedition/khronos/egl/EGLSurface;

    sget-object v1, Ljavax/microedition/khronos/egl/EGL10;->EGL_NO_SURFACE:Ljavax/microedition/khronos/egl/EGLSurface;

    if-eq v0, v1, :cond_0

    .line 502
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$EglHelper;->mEgl:Ljavax/microedition/khronos/egl/EGL10;

    iget-object v1, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$EglHelper;->mEglDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    sget-object v2, Ljavax/microedition/khronos/egl/EGL10;->EGL_NO_SURFACE:Ljavax/microedition/khronos/egl/EGLSurface;

    sget-object v3, Ljavax/microedition/khronos/egl/EGL10;->EGL_NO_SURFACE:Ljavax/microedition/khronos/egl/EGLSurface;

    sget-object v4, Ljavax/microedition/khronos/egl/EGL10;->EGL_NO_CONTEXT:Ljavax/microedition/khronos/egl/EGLContext;

    invoke-interface {v0, v1, v2, v3, v4}, Ljavax/microedition/khronos/egl/EGL10;->eglMakeCurrent(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLSurface;Ljavax/microedition/khronos/egl/EGLSurface;Ljavax/microedition/khronos/egl/EGLContext;)Z

    .line 503
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$EglHelper;->mEGLWindowSurfaceFactory:Lcom/mediatek/ngin3d/android/GLWallpaperService$EGLWindowSurfaceFactory;

    iget-object v1, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$EglHelper;->mEgl:Ljavax/microedition/khronos/egl/EGL10;

    iget-object v2, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$EglHelper;->mEglDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    iget-object v3, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$EglHelper;->mEglSurface:Ljavax/microedition/khronos/egl/EGLSurface;

    invoke-interface {v0, v1, v2, v3}, Lcom/mediatek/ngin3d/android/GLWallpaperService$EGLWindowSurfaceFactory;->destroySurface(Ljavax/microedition/khronos/egl/EGL10;Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLSurface;)V

    .line 504
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$EglHelper;->mEglSurface:Ljavax/microedition/khronos/egl/EGLSurface;

    .line 506
    :cond_0
    return-void
.end method

.method public finish()V
    .locals 5

    .prologue
    const/4 v4, 0x0

    .line 510
    const-string v0, "GLThread"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "finish()  tid="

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

    .line 512
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$EglHelper;->mEglContext:Ljavax/microedition/khronos/egl/EGLContext;

    if-eqz v0, :cond_0

    .line 513
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$EglHelper;->mEGLContextFactory:Lcom/mediatek/ngin3d/android/GLWallpaperService$EGLContextFactory;

    iget-object v1, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$EglHelper;->mEgl:Ljavax/microedition/khronos/egl/EGL10;

    iget-object v2, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$EglHelper;->mEglDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    iget-object v3, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$EglHelper;->mEglContext:Ljavax/microedition/khronos/egl/EGLContext;

    invoke-interface {v0, v1, v2, v3}, Lcom/mediatek/ngin3d/android/GLWallpaperService$EGLContextFactory;->destroyContext(Ljavax/microedition/khronos/egl/EGL10;Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLContext;)V

    .line 514
    iput-object v4, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$EglHelper;->mEglContext:Ljavax/microedition/khronos/egl/EGLContext;

    .line 516
    :cond_0
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$EglHelper;->mEglDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    if-eqz v0, :cond_1

    .line 517
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$EglHelper;->mEgl:Ljavax/microedition/khronos/egl/EGL10;

    iget-object v1, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$EglHelper;->mEglDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    invoke-interface {v0, v1}, Ljavax/microedition/khronos/egl/EGL10;->eglTerminate(Ljavax/microedition/khronos/egl/EGLDisplay;)Z

    .line 518
    iput-object v4, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$EglHelper;->mEglDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    .line 520
    :cond_1
    return-void
.end method

.method public start()V
    .locals 6

    .prologue
    .line 392
    const-string v1, "GLThread"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "start()  tid="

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

    .line 395
    iget-object v1, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$EglHelper;->mEgl:Ljavax/microedition/khronos/egl/EGL10;

    if-nez v1, :cond_0

    .line 400
    invoke-static {}, Ljavax/microedition/khronos/egl/EGLContext;->getEGL()Ljavax/microedition/khronos/egl/EGL;

    move-result-object v1

    check-cast v1, Ljavax/microedition/khronos/egl/EGL10;

    iput-object v1, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$EglHelper;->mEgl:Ljavax/microedition/khronos/egl/EGL10;

    .line 403
    :cond_0
    iget-object v1, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$EglHelper;->mEglDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    if-nez v1, :cond_1

    .line 408
    iget-object v1, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$EglHelper;->mEgl:Ljavax/microedition/khronos/egl/EGL10;

    sget-object v2, Ljavax/microedition/khronos/egl/EGL10;->EGL_DEFAULT_DISPLAY:Ljava/lang/Object;

    invoke-interface {v1, v2}, Ljavax/microedition/khronos/egl/EGL10;->eglGetDisplay(Ljava/lang/Object;)Ljavax/microedition/khronos/egl/EGLDisplay;

    move-result-object v1

    iput-object v1, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$EglHelper;->mEglDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    .line 411
    :cond_1
    iget-object v1, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$EglHelper;->mEglConfig:Ljavax/microedition/khronos/egl/EGLConfig;

    if-nez v1, :cond_2

    .line 416
    const/4 v1, 0x2

    new-array v0, v1, [I

    .line 417
    .local v0, "version":[I
    iget-object v1, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$EglHelper;->mEgl:Ljavax/microedition/khronos/egl/EGL10;

    iget-object v2, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$EglHelper;->mEglDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    invoke-interface {v1, v2, v0}, Ljavax/microedition/khronos/egl/EGL10;->eglInitialize(Ljavax/microedition/khronos/egl/EGLDisplay;[I)Z

    .line 418
    iget-object v1, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$EglHelper;->mEGLConfigChooser:Lcom/mediatek/ngin3d/android/EGLConfigChooser;

    iget-object v2, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$EglHelper;->mEgl:Ljavax/microedition/khronos/egl/EGL10;

    iget-object v3, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$EglHelper;->mEglDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    invoke-interface {v1, v2, v3}, Lcom/mediatek/ngin3d/android/EGLConfigChooser;->chooseConfig(Ljavax/microedition/khronos/egl/EGL10;Ljavax/microedition/khronos/egl/EGLDisplay;)Ljavax/microedition/khronos/egl/EGLConfig;

    move-result-object v1

    iput-object v1, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$EglHelper;->mEglConfig:Ljavax/microedition/khronos/egl/EGLConfig;

    .line 421
    .end local v0    # "version":[I
    :cond_2
    iget-object v1, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$EglHelper;->mEglContext:Ljavax/microedition/khronos/egl/EGLContext;

    if-nez v1, :cond_4

    .line 426
    iget-object v1, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$EglHelper;->mEGLContextFactory:Lcom/mediatek/ngin3d/android/GLWallpaperService$EGLContextFactory;

    iget-object v2, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$EglHelper;->mEgl:Ljavax/microedition/khronos/egl/EGL10;

    iget-object v3, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$EglHelper;->mEglDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    iget-object v4, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$EglHelper;->mEglConfig:Ljavax/microedition/khronos/egl/EGLConfig;

    invoke-interface {v1, v2, v3, v4}, Lcom/mediatek/ngin3d/android/GLWallpaperService$EGLContextFactory;->createContext(Ljavax/microedition/khronos/egl/EGL10;Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLConfig;)Ljavax/microedition/khronos/egl/EGLContext;

    move-result-object v1

    iput-object v1, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$EglHelper;->mEglContext:Ljavax/microedition/khronos/egl/EGLContext;

    .line 427
    iget-object v1, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$EglHelper;->mEglContext:Ljavax/microedition/khronos/egl/EGLContext;

    if-eqz v1, :cond_3

    iget-object v1, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$EglHelper;->mEglContext:Ljavax/microedition/khronos/egl/EGLContext;

    sget-object v2, Ljavax/microedition/khronos/egl/EGL10;->EGL_NO_CONTEXT:Ljavax/microedition/khronos/egl/EGLContext;

    if-ne v1, v2, :cond_4

    .line 428
    :cond_3
    new-instance v1, Ljava/lang/RuntimeException;

    const-string v2, "createContext failed"

    invoke-direct {v1, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 432
    :cond_4
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$EglHelper;->mEglSurface:Ljavax/microedition/khronos/egl/EGLSurface;

    .line 433
    return-void
.end method

.method public swap()Z
    .locals 4

    .prologue
    .line 486
    const-string v0, "GLThread"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "swap()  tid="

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

    .line 488
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$EglHelper;->mEgl:Ljavax/microedition/khronos/egl/EGL10;

    iget-object v1, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$EglHelper;->mEglDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    iget-object v2, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$EglHelper;->mEglSurface:Ljavax/microedition/khronos/egl/EGLSurface;

    invoke-interface {v0, v1, v2}, Ljavax/microedition/khronos/egl/EGL10;->eglSwapBuffers(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLSurface;)Z

    .line 494
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$EglHelper;->mEgl:Ljavax/microedition/khronos/egl/EGL10;

    invoke-interface {v0}, Ljavax/microedition/khronos/egl/EGL10;->eglGetError()I

    move-result v0

    const/16 v1, 0x300e

    if-eq v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method
