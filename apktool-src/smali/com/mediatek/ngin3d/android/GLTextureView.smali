.class Lcom/mediatek/ngin3d/android/GLTextureView;
.super Landroid/view/TextureView;
.source "GLTextureView.java"

# interfaces
.implements Landroid/view/TextureView$SurfaceTextureListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/ngin3d/android/GLTextureView$DefaultContextFactory;,
        Lcom/mediatek/ngin3d/android/GLTextureView$DefaultWindowSurfaceFactory;,
        Lcom/mediatek/ngin3d/android/GLTextureView$EGLContextFactory;,
        Lcom/mediatek/ngin3d/android/GLTextureView$EGLWindowSurfaceFactory;,
        Lcom/mediatek/ngin3d/android/GLTextureView$EglHelper;,
        Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;,
        Lcom/mediatek/ngin3d/android/GLTextureView$GLThreadManager;,
        Lcom/mediatek/ngin3d/android/GLTextureView$GLWrapper;,
        Lcom/mediatek/ngin3d/android/GLTextureView$Renderer;
    }
.end annotation


# static fields
.field private static final DRAW_TWICE_AFTER_SIZE_CHANGED:Z = true

.field private static final GL_THREAD_MANAGER:Lcom/mediatek/ngin3d/android/GLTextureView$GLThreadManager;

.field private static final LOG_ATTACH_DETACH:Z = true

.field private static final LOG_EGL:Z = true

.field private static final LOG_PAUSE_RESUME:Z = true

.field private static final LOG_RENDERER:Z = true

.field private static final LOG_RENDERER_DRAW_FRAME:Z = false

.field private static final LOG_SURFACE:Z = true

.field private static final LOG_TEXTURE_UPDATE_FRAME:Z = false

.field private static final LOG_TEXTURE_VIEW:Z = true

.field private static final LOG_THREADS:Z = false

.field public static final RENDERMODE_CONTINUOUSLY:I = 0x1

.field public static final RENDERMODE_WHEN_DIRTY:I = 0x0

.field private static final TAG:Ljava/lang/String; = "GLTextureView"


# instance fields
.field private mDetached:Z

.field private mEGLConfigChooser:Lcom/mediatek/ngin3d/android/EGLConfigChooser;

.field private mEGLContextClientVersion:I

.field private mEGLContextFactory:Lcom/mediatek/ngin3d/android/GLTextureView$EGLContextFactory;

.field private mEGLWindowSurfaceFactory:Lcom/mediatek/ngin3d/android/GLTextureView$EGLWindowSurfaceFactory;

.field private mGLThread:Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;

.field protected mPresentationEngine:Lcom/mediatek/ngin3d/presentation/PresentationEngine;

.field private mRenderer:Lcom/mediatek/ngin3d/android/GLTextureView$Renderer;

.field private mSizeChanged:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .prologue
    .line 1371
    new-instance v0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThreadManager;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/mediatek/ngin3d/android/GLTextureView$GLThreadManager;-><init>(Lcom/mediatek/ngin3d/android/GLTextureView$GLThreadManager;)V

    sput-object v0, Lcom/mediatek/ngin3d/android/GLTextureView;->GL_THREAD_MANAGER:Lcom/mediatek/ngin3d/android/GLTextureView$GLThreadManager;

    .line 64
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    .line 92
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/mediatek/ngin3d/android/GLTextureView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 93
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;

    .prologue
    .line 96
    invoke-direct {p0, p1, p2}, Landroid/view/TextureView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 1372
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/mediatek/ngin3d/android/GLTextureView;->mSizeChanged:Z

    .line 97
    invoke-virtual {p0, p0}, Lcom/mediatek/ngin3d/android/GLTextureView;->setSurfaceTextureListener(Landroid/view/TextureView$SurfaceTextureListener;)V

    .line 98
    return-void
.end method

.method static synthetic access$0(Lcom/mediatek/ngin3d/android/GLTextureView;)I
    .locals 1

    .prologue
    .line 1380
    iget v0, p0, Lcom/mediatek/ngin3d/android/GLTextureView;->mEGLContextClientVersion:I

    return v0
.end method

.method static synthetic access$1(Lcom/mediatek/ngin3d/android/GLTextureView;)Lcom/mediatek/ngin3d/android/EGLConfigChooser;
    .locals 1

    .prologue
    .line 1377
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/GLTextureView;->mEGLConfigChooser:Lcom/mediatek/ngin3d/android/EGLConfigChooser;

    return-object v0
.end method

.method static synthetic access$2(Lcom/mediatek/ngin3d/android/GLTextureView;)Lcom/mediatek/ngin3d/android/GLTextureView$EGLContextFactory;
    .locals 1

    .prologue
    .line 1378
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/GLTextureView;->mEGLContextFactory:Lcom/mediatek/ngin3d/android/GLTextureView$EGLContextFactory;

    return-object v0
.end method

.method static synthetic access$3(Lcom/mediatek/ngin3d/android/GLTextureView;)Lcom/mediatek/ngin3d/android/GLTextureView$EGLWindowSurfaceFactory;
    .locals 1

    .prologue
    .line 1379
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/GLTextureView;->mEGLWindowSurfaceFactory:Lcom/mediatek/ngin3d/android/GLTextureView$EGLWindowSurfaceFactory;

    return-object v0
.end method

.method static synthetic access$4()Lcom/mediatek/ngin3d/android/GLTextureView$GLThreadManager;
    .locals 1

    .prologue
    .line 1371
    sget-object v0, Lcom/mediatek/ngin3d/android/GLTextureView;->GL_THREAD_MANAGER:Lcom/mediatek/ngin3d/android/GLTextureView$GLThreadManager;

    return-object v0
.end method

.method static synthetic access$5(Lcom/mediatek/ngin3d/android/GLTextureView;)Z
    .locals 1

    .prologue
    .line 1372
    iget-boolean v0, p0, Lcom/mediatek/ngin3d/android/GLTextureView;->mSizeChanged:Z

    return v0
.end method

.method static synthetic access$6(Lcom/mediatek/ngin3d/android/GLTextureView;Z)V
    .locals 0

    .prologue
    .line 1372
    iput-boolean p1, p0, Lcom/mediatek/ngin3d/android/GLTextureView;->mSizeChanged:Z

    return-void
.end method

.method static synthetic access$7(Lcom/mediatek/ngin3d/android/GLTextureView;)Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;
    .locals 1

    .prologue
    .line 1374
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/GLTextureView;->mGLThread:Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;

    return-object v0
.end method

.method private checkRenderThreadState()V
    .locals 2

    .prologue
    .line 1263
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/GLTextureView;->mGLThread:Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;

    if-eqz v0, :cond_0

    .line 1264
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 1265
    const-string v1, "setRenderer has already been called for this instance."

    .line 1264
    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1267
    :cond_0
    return-void
.end method


# virtual methods
.method public getRenderMode()I
    .locals 1

    .prologue
    .line 378
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/GLTextureView;->mGLThread:Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;

    invoke-virtual {v0}, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->getRenderMode()I

    move-result v0

    return v0
.end method

.method protected onAttachedToWindow()V
    .locals 4

    .prologue
    .line 102
    invoke-super {p0}, Landroid/view/TextureView;->onAttachedToWindow()V

    .line 104
    const-string v1, "GLTextureView"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "onAttachedToWindow reattach ="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v3, p0, Lcom/mediatek/ngin3d/android/GLTextureView;->mDetached:Z

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "this: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 107
    iget-boolean v1, p0, Lcom/mediatek/ngin3d/android/GLTextureView;->mDetached:Z

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/mediatek/ngin3d/android/GLTextureView;->mRenderer:Lcom/mediatek/ngin3d/android/GLTextureView$Renderer;

    if-eqz v1, :cond_2

    .line 109
    const/4 v0, 0x1

    .line 110
    .local v0, "renderMode":I
    iget-object v1, p0, Lcom/mediatek/ngin3d/android/GLTextureView;->mGLThread:Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;

    if-eqz v1, :cond_0

    .line 111
    iget-object v1, p0, Lcom/mediatek/ngin3d/android/GLTextureView;->mGLThread:Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;

    invoke-virtual {v1}, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->getRenderMode()I

    move-result v0

    .line 113
    :cond_0
    new-instance v1, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;

    iget-object v2, p0, Lcom/mediatek/ngin3d/android/GLTextureView;->mRenderer:Lcom/mediatek/ngin3d/android/GLTextureView$Renderer;

    invoke-direct {v1, p0, v2}, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;-><init>(Lcom/mediatek/ngin3d/android/GLTextureView;Lcom/mediatek/ngin3d/android/GLTextureView$Renderer;)V

    iput-object v1, p0, Lcom/mediatek/ngin3d/android/GLTextureView;->mGLThread:Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;

    .line 114
    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    .line 115
    iget-object v1, p0, Lcom/mediatek/ngin3d/android/GLTextureView;->mGLThread:Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;

    invoke-virtual {v1, v0}, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->setRenderMode(I)V

    .line 117
    :cond_1
    iget-object v1, p0, Lcom/mediatek/ngin3d/android/GLTextureView;->mGLThread:Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;

    invoke-virtual {v1}, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->start()V

    .line 120
    .end local v0    # "renderMode":I
    :cond_2
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/mediatek/ngin3d/android/GLTextureView;->mDetached:Z

    .line 121
    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 2

    .prologue
    .line 126
    const-string v0, "GLTextureView"

    const-string v1, "onDetachedFromWindow"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 129
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/GLTextureView;->mGLThread:Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;

    if-eqz v0, :cond_0

    .line 130
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/GLTextureView;->mGLThread:Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;

    invoke-virtual {v0}, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->requestExitAndWait()V

    .line 132
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/mediatek/ngin3d/android/GLTextureView;->mDetached:Z

    .line 133
    invoke-super {p0}, Landroid/view/TextureView;->onDetachedFromWindow()V

    .line 134
    return-void
.end method

.method public onPause()V
    .locals 2

    .prologue
    .line 212
    const-string v0, "GLTextureView"

    const-string v1, "onPause from activity"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 214
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/GLTextureView;->mGLThread:Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;

    invoke-virtual {v0}, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->onPause()V

    .line 215
    return-void
.end method

.method public onResume()V
    .locals 2

    .prologue
    .line 226
    const-string v0, "GLTextureView"

    const-string v1, "onResume from activity"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 228
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/GLTextureView;->mGLThread:Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;

    invoke-virtual {v0}, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->onResume()V

    .line 229
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 3
    .param p1, "w"    # I
    .param p2, "h"    # I
    .param p3, "oldw"    # I
    .param p4, "oldh"    # I

    .prologue
    .line 138
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/TextureView;->onSizeChanged(IIII)V

    .line 139
    const-string v0, "GLTextureView"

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

    .line 140
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/GLTextureView;->mGLThread:Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;

    invoke-virtual {v0, p1, p2}, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->onWindowResize(II)V

    .line 141
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/GLTextureView;->mGLThread:Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;

    invoke-virtual {v0}, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->setSurfaceTextureReady()V

    .line 142
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/GLTextureView;->mGLThread:Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;

    invoke-virtual {v0}, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->requestRender()V

    .line 143
    return-void
.end method

.method public onSurfaceTextureAvailable(Landroid/graphics/SurfaceTexture;II)V
    .locals 2
    .param p1, "surface"    # Landroid/graphics/SurfaceTexture;
    .param p2, "width"    # I
    .param p3, "height"    # I

    .prologue
    .line 171
    const-string v0, "GLTextureView"

    const-string v1, "onSurfaceTextureAvailable"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 173
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/GLTextureView;->mGLThread:Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;

    invoke-virtual {v0, p1, p2, p3}, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->surfaceCreated(Landroid/graphics/SurfaceTexture;II)V

    .line 175
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/GLTextureView;->mGLThread:Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;

    invoke-virtual {v0}, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->onResume()V

    .line 177
    return-void
.end method

.method public onSurfaceTextureDestroyed(Landroid/graphics/SurfaceTexture;)Z
    .locals 2
    .param p1, "surface"    # Landroid/graphics/SurfaceTexture;

    .prologue
    .line 187
    const-string v0, "GLTextureView"

    const-string v1, "onSurfaceTextureDestroyed"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 191
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/GLTextureView;->mGLThread:Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;

    invoke-virtual {v0}, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->onPause()V

    .line 192
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/GLTextureView;->mGLThread:Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;

    invoke-virtual {v0}, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->surfaceDestroyed()V

    .line 193
    const/4 v0, 0x0

    return v0
.end method

.method public onSurfaceTextureSizeChanged(Landroid/graphics/SurfaceTexture;II)V
    .locals 2
    .param p1, "surface"    # Landroid/graphics/SurfaceTexture;
    .param p2, "width"    # I
    .param p3, "height"    # I

    .prologue
    .line 181
    const-string v0, "GLTextureView"

    const-string v1, "onSurfaceTextureSizeChanged"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 183
    return-void
.end method

.method public onSurfaceTextureUpdated(Landroid/graphics/SurfaceTexture;)V
    .locals 1
    .param p1, "surface"    # Landroid/graphics/SurfaceTexture;

    .prologue
    .line 201
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/GLTextureView;->mGLThread:Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;

    invoke-virtual {v0}, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->setSurfaceTextureReady()V

    .line 202
    return-void
.end method

.method protected onVisibilityChanged(Landroid/view/View;I)V
    .locals 3
    .param p1, "changedView"    # Landroid/view/View;
    .param p2, "visibility"    # I

    .prologue
    .line 154
    invoke-super {p0, p1, p2}, Landroid/view/TextureView;->onVisibilityChanged(Landroid/view/View;I)V

    .line 155
    if-nez p2, :cond_0

    .line 156
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/GLTextureView;->mGLThread:Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;

    invoke-virtual {v0}, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->requestRender()V

    .line 158
    :cond_0
    const-string v0, "GLTextureView"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onVisibilityChanged, visibility is:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 159
    return-void
.end method

.method public queueEvent(Ljava/lang/Runnable;)V
    .locals 1
    .param p1, "r"    # Ljava/lang/Runnable;

    .prologue
    .line 238
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/GLTextureView;->mGLThread:Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;

    invoke-virtual {v0, p1}, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->queueEvent(Ljava/lang/Runnable;)V

    .line 239
    return-void
.end method

.method public requestRender()V
    .locals 1

    .prologue
    .line 389
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/GLTextureView;->mGLThread:Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;

    invoke-virtual {v0}, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->requestRender()V

    .line 390
    return-void
.end method

.method public runInGLThread(Ljava/lang/Runnable;)V
    .locals 2
    .param p1, "runnable"    # Ljava/lang/Runnable;

    .prologue
    .line 162
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    iget-object v1, p0, Lcom/mediatek/ngin3d/android/GLTextureView;->mGLThread:Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;

    if-ne v0, v1, :cond_0

    .line 163
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 167
    :goto_0
    return-void

    .line 165
    :cond_0
    invoke-virtual {p0, p1}, Lcom/mediatek/ngin3d/android/GLTextureView;->queueEvent(Ljava/lang/Runnable;)V

    goto :goto_0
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
    .line 337
    new-instance v0, Lcom/mediatek/ngin3d/android/ComponentSizeChooser;

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    move v6, p6

    .line 338
    invoke-direct/range {v0 .. v6}, Lcom/mediatek/ngin3d/android/ComponentSizeChooser;-><init>(IIIIII)V

    .line 337
    invoke-virtual {p0, v0}, Lcom/mediatek/ngin3d/android/GLTextureView;->setEGLConfigChooser(Lcom/mediatek/ngin3d/android/EGLConfigChooser;)V

    .line 339
    return-void
.end method

.method public setEGLConfigChooser(Lcom/mediatek/ngin3d/android/EGLConfigChooser;)V
    .locals 0
    .param p1, "configChooser"    # Lcom/mediatek/ngin3d/android/EGLConfigChooser;

    .prologue
    .line 300
    invoke-direct {p0}, Lcom/mediatek/ngin3d/android/GLTextureView;->checkRenderThreadState()V

    .line 301
    iput-object p1, p0, Lcom/mediatek/ngin3d/android/GLTextureView;->mEGLConfigChooser:Lcom/mediatek/ngin3d/android/EGLConfigChooser;

    .line 302
    return-void
.end method

.method public setEGLConfigChooser(Z)V
    .locals 1
    .param p1, "needDepth"    # Z

    .prologue
    .line 319
    new-instance v0, Lcom/mediatek/ngin3d/android/SimpleEGLConfigChooser;

    invoke-direct {v0, p1}, Lcom/mediatek/ngin3d/android/SimpleEGLConfigChooser;-><init>(Z)V

    invoke-virtual {p0, v0}, Lcom/mediatek/ngin3d/android/GLTextureView;->setEGLConfigChooser(Lcom/mediatek/ngin3d/android/EGLConfigChooser;)V

    .line 320
    return-void
.end method

.method public setEGLContextClientVersion(I)V
    .locals 0
    .param p1, "version"    # I

    .prologue
    .line 347
    invoke-direct {p0}, Lcom/mediatek/ngin3d/android/GLTextureView;->checkRenderThreadState()V

    .line 348
    iput p1, p0, Lcom/mediatek/ngin3d/android/GLTextureView;->mEGLContextClientVersion:I

    .line 349
    return-void
.end method

.method public setEGLContextFactory(Lcom/mediatek/ngin3d/android/GLTextureView$EGLContextFactory;)V
    .locals 0
    .param p1, "factory"    # Lcom/mediatek/ngin3d/android/GLTextureView$EGLContextFactory;

    .prologue
    .line 269
    invoke-direct {p0}, Lcom/mediatek/ngin3d/android/GLTextureView;->checkRenderThreadState()V

    .line 270
    iput-object p1, p0, Lcom/mediatek/ngin3d/android/GLTextureView;->mEGLContextFactory:Lcom/mediatek/ngin3d/android/GLTextureView$EGLContextFactory;

    .line 271
    return-void
.end method

.method public setEGLWindowSurfaceFactory(Lcom/mediatek/ngin3d/android/GLTextureView$EGLWindowSurfaceFactory;)V
    .locals 0
    .param p1, "factory"    # Lcom/mediatek/ngin3d/android/GLTextureView$EGLWindowSurfaceFactory;

    .prologue
    .line 283
    invoke-direct {p0}, Lcom/mediatek/ngin3d/android/GLTextureView;->checkRenderThreadState()V

    .line 284
    iput-object p1, p0, Lcom/mediatek/ngin3d/android/GLTextureView;->mEGLWindowSurfaceFactory:Lcom/mediatek/ngin3d/android/GLTextureView$EGLWindowSurfaceFactory;

    .line 285
    return-void
.end method

.method public setRenderMode(I)V
    .locals 1
    .param p1, "renderMode"    # I

    .prologue
    .line 367
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/GLTextureView;->mGLThread:Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;

    invoke-virtual {v0, p1}, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->setRenderMode(I)V

    .line 368
    return-void
.end method

.method public setRenderer(Lcom/mediatek/ngin3d/android/GLTextureView$Renderer;)V
    .locals 3
    .param p1, "renderer"    # Lcom/mediatek/ngin3d/android/GLTextureView$Renderer;

    .prologue
    const/4 v2, 0x0

    .line 242
    invoke-direct {p0}, Lcom/mediatek/ngin3d/android/GLTextureView;->checkRenderThreadState()V

    .line 243
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/GLTextureView;->mEGLConfigChooser:Lcom/mediatek/ngin3d/android/EGLConfigChooser;

    if-nez v0, :cond_0

    .line 244
    new-instance v0, Lcom/mediatek/ngin3d/android/SimpleEGLConfigChooser;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lcom/mediatek/ngin3d/android/SimpleEGLConfigChooser;-><init>(Z)V

    iput-object v0, p0, Lcom/mediatek/ngin3d/android/GLTextureView;->mEGLConfigChooser:Lcom/mediatek/ngin3d/android/EGLConfigChooser;

    .line 246
    :cond_0
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/GLTextureView;->mEGLContextFactory:Lcom/mediatek/ngin3d/android/GLTextureView$EGLContextFactory;

    if-nez v0, :cond_1

    .line 247
    new-instance v0, Lcom/mediatek/ngin3d/android/GLTextureView$DefaultContextFactory;

    invoke-direct {v0, p0, v2}, Lcom/mediatek/ngin3d/android/GLTextureView$DefaultContextFactory;-><init>(Lcom/mediatek/ngin3d/android/GLTextureView;Lcom/mediatek/ngin3d/android/GLTextureView$DefaultContextFactory;)V

    iput-object v0, p0, Lcom/mediatek/ngin3d/android/GLTextureView;->mEGLContextFactory:Lcom/mediatek/ngin3d/android/GLTextureView$EGLContextFactory;

    .line 249
    :cond_1
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/GLTextureView;->mEGLWindowSurfaceFactory:Lcom/mediatek/ngin3d/android/GLTextureView$EGLWindowSurfaceFactory;

    if-nez v0, :cond_2

    .line 250
    new-instance v0, Lcom/mediatek/ngin3d/android/GLTextureView$DefaultWindowSurfaceFactory;

    invoke-direct {v0, v2}, Lcom/mediatek/ngin3d/android/GLTextureView$DefaultWindowSurfaceFactory;-><init>(Lcom/mediatek/ngin3d/android/GLTextureView$DefaultWindowSurfaceFactory;)V

    iput-object v0, p0, Lcom/mediatek/ngin3d/android/GLTextureView;->mEGLWindowSurfaceFactory:Lcom/mediatek/ngin3d/android/GLTextureView$EGLWindowSurfaceFactory;

    .line 253
    :cond_2
    iput-object p1, p0, Lcom/mediatek/ngin3d/android/GLTextureView;->mRenderer:Lcom/mediatek/ngin3d/android/GLTextureView$Renderer;

    .line 254
    new-instance v0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;

    invoke-direct {v0, p0, p1}, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;-><init>(Lcom/mediatek/ngin3d/android/GLTextureView;Lcom/mediatek/ngin3d/android/GLTextureView$Renderer;)V

    iput-object v0, p0, Lcom/mediatek/ngin3d/android/GLTextureView;->mGLThread:Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;

    .line 255
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/GLTextureView;->mGLThread:Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;

    invoke-virtual {v0}, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->start()V

    .line 256
    return-void
.end method

.method protected setSurfaceTextureReady()V
    .locals 1

    .prologue
    .line 394
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/GLTextureView;->mGLThread:Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;

    invoke-virtual {v0}, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->setSurfaceTextureReady()V

    .line 395
    return-void
.end method

.method public setVisibility(I)V
    .locals 3
    .param p1, "visibility"    # I

    .prologue
    .line 148
    invoke-super {p0, p1}, Landroid/view/TextureView;->setVisibility(I)V

    .line 149
    const-string v0, "GLTextureView"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "setVisibility, visibility is:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 150
    return-void
.end method
