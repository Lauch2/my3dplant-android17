.class Lcom/mediatek/ngin3d/android/GLWallpaperService$DefaultWindowSurfaceFactory;
.super Ljava/lang/Object;
.source "GLWallpaperService.java"

# interfaces
.implements Lcom/mediatek/ngin3d/android/GLWallpaperService$EGLWindowSurfaceFactory;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/ngin3d/android/GLWallpaperService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "DefaultWindowSurfaceFactory"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mediatek/ngin3d/android/GLWallpaperService;


# direct methods
.method constructor <init>(Lcom/mediatek/ngin3d/android/GLWallpaperService;)V
    .locals 0

    .prologue
    .line 326
    iput-object p1, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$DefaultWindowSurfaceFactory;->this$0:Lcom/mediatek/ngin3d/android/GLWallpaperService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createWindowSurface(Ljavax/microedition/khronos/egl/EGL10;Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLConfig;Ljava/lang/Object;)Ljavax/microedition/khronos/egl/EGLSurface;
    .locals 6
    .param p1, "egl"    # Ljavax/microedition/khronos/egl/EGL10;
    .param p2, "display"    # Ljavax/microedition/khronos/egl/EGLDisplay;
    .param p3, "config"    # Ljavax/microedition/khronos/egl/EGLConfig;
    .param p4, "nativeWindow"    # Ljava/lang/Object;

    .prologue
    .line 331
    const/4 v1, 0x0

    .line 332
    .local v1, "eglSurface":Ljavax/microedition/khronos/egl/EGLSurface;
    :cond_0
    :goto_0
    if-eqz v1, :cond_1

    .line 348
    return-object v1

    .line 335
    :cond_1
    const/4 v3, 0x0

    .line 334
    :try_start_0
    invoke-interface {p1, p2, p3, p4, v3}, Ljavax/microedition/khronos/egl/EGL10;->eglCreateWindowSurface(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLConfig;Ljava/lang/Object;[I)Ljavax/microedition/khronos/egl/EGLSurface;
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-result-object v1

    .line 339
    if-nez v1, :cond_0

    .line 341
    const-wide/16 v4, 0xa

    :try_start_1
    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    .line 342
    :catch_0
    move-exception v2

    .line 343
    .local v2, "t":Ljava/lang/InterruptedException;
    invoke-virtual {v2}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto :goto_0

    .line 336
    .end local v2    # "t":Ljava/lang/InterruptedException;
    :catch_1
    move-exception v0

    .line 337
    .local v0, "e":Ljava/lang/IllegalArgumentException;
    :try_start_2
    invoke-virtual {v0}, Ljava/lang/IllegalArgumentException;->printStackTrace()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 339
    if-nez v1, :cond_0

    .line 341
    const-wide/16 v4, 0xa

    :try_start_3
    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V
    :try_end_3
    .catch Ljava/lang/InterruptedException; {:try_start_3 .. :try_end_3} :catch_2

    goto :goto_0

    .line 342
    :catch_2
    move-exception v2

    .line 343
    .restart local v2    # "t":Ljava/lang/InterruptedException;
    invoke-virtual {v2}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto :goto_0

    .line 338
    .end local v0    # "e":Ljava/lang/IllegalArgumentException;
    .end local v2    # "t":Ljava/lang/InterruptedException;
    :catchall_0
    move-exception v3

    .line 339
    if-nez v1, :cond_2

    .line 341
    const-wide/16 v4, 0xa

    :try_start_4
    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V
    :try_end_4
    .catch Ljava/lang/InterruptedException; {:try_start_4 .. :try_end_4} :catch_3

    .line 346
    :cond_2
    :goto_1
    throw v3

    .line 342
    :catch_3
    move-exception v2

    .line 343
    .restart local v2    # "t":Ljava/lang/InterruptedException;
    invoke-virtual {v2}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto :goto_1
.end method

.method public destroySurface(Ljavax/microedition/khronos/egl/EGL10;Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLSurface;)V
    .locals 0
    .param p1, "egl"    # Ljavax/microedition/khronos/egl/EGL10;
    .param p2, "display"    # Ljavax/microedition/khronos/egl/EGLDisplay;
    .param p3, "surface"    # Ljavax/microedition/khronos/egl/EGLSurface;

    .prologue
    .line 352
    invoke-interface {p1, p2, p3}, Ljavax/microedition/khronos/egl/EGL10;->eglDestroySurface(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLSurface;)Z

    .line 353
    return-void
.end method
