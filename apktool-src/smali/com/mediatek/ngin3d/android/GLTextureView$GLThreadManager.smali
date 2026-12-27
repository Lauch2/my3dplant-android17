.class Lcom/mediatek/ngin3d/android/GLTextureView$GLThreadManager;
.super Ljava/lang/Object;
.source "GLTextureView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/ngin3d/android/GLTextureView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "GLThreadManager"
.end annotation


# static fields
.field private static final GLES20:I = 0x20000

.field private static final LIMITED_GLES_CONTEXTS:Z = true

.field private static final TAG:Ljava/lang/String; = "GLThreadManager"


# instance fields
.field private mEglOwner:Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;

.field private mGLESVersion:I

.field private mGLESVersionCheckComplete:Z

.field private mMultipleGLESContextsAllowed:Z


# direct methods
.method private constructor <init>()V
    .locals 0

    .prologue
    .line 1269
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/mediatek/ngin3d/android/GLTextureView$GLThreadManager;)V
    .locals 0

    .prologue
    .line 1269
    invoke-direct {p0}, Lcom/mediatek/ngin3d/android/GLTextureView$GLThreadManager;-><init>()V

    return-void
.end method

.method private checkGLESVersion()V
    .locals 4

    .prologue
    const/4 v3, 0x1

    .line 1346
    iget-boolean v0, p0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThreadManager;->mGLESVersionCheckComplete:Z

    if-nez v0, :cond_1

    .line 1348
    const-string v0, "ro.opengles.version"

    .line 1349
    const/4 v1, 0x0

    .line 1347
    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThreadManager;->mGLESVersion:I

    .line 1350
    iget v0, p0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThreadManager;->mGLESVersion:I

    const/high16 v1, 0x20000

    if-lt v0, v1, :cond_0

    .line 1351
    iput-boolean v3, p0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThreadManager;->mMultipleGLESContextsAllowed:Z

    .line 1354
    :cond_0
    const-string v0, "GLThreadManager"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "checkGLESVersion mGLESVersion = "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1355
    iget v2, p0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThreadManager;->mGLESVersion:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 1356
    const-string v2, " mMultipleGLESContextsAllowed = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 1357
    iget-boolean v2, p0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThreadManager;->mMultipleGLESContextsAllowed:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1354
    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1359
    iput-boolean v3, p0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThreadManager;->mGLESVersionCheckComplete:Z

    .line 1361
    :cond_1
    return-void
.end method


# virtual methods
.method public releaseEglContextLocked(Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;)V
    .locals 1
    .param p1, "thread"    # Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;

    .prologue
    .line 1320
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThreadManager;->mEglOwner:Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;

    if-ne v0, p1, :cond_0

    .line 1321
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThreadManager;->mEglOwner:Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;

    .line 1323
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V

    .line 1324
    return-void
.end method

.method public shouldReleaseEGLContextWhenPausing()Z
    .locals 1

    .prologue
    .line 1330
    monitor-enter p0

    .line 1331
    :try_start_0
    monitor-exit p0

    const/4 v0, 0x1

    return v0

    .line 1330
    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public shouldTerminateEGLWhenPausing()Z
    .locals 1

    .prologue
    .line 1336
    monitor-enter p0

    .line 1337
    :try_start_0
    invoke-direct {p0}, Lcom/mediatek/ngin3d/android/GLTextureView$GLThreadManager;->checkGLESVersion()V

    .line 1338
    iget-boolean v0, p0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThreadManager;->mMultipleGLESContextsAllowed:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    :goto_0
    monitor-exit p0

    return v0

    :cond_0
    const/4 v0, 0x1

    goto :goto_0

    .line 1336
    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public threadExiting(Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;)V
    .locals 1
    .param p1, "thread"    # Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;

    .prologue
    .line 1274
    monitor-enter p0

    .line 1278
    const/4 v0, 0x1

    :try_start_0
    invoke-static {p1, v0}, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->access$0(Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;Z)V

    .line 1279
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThreadManager;->mEglOwner:Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;

    if-ne v0, p1, :cond_0

    .line 1280
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThreadManager;->mEglOwner:Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;

    .line 1282
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V

    .line 1274
    monitor-exit p0

    .line 1284
    return-void

    .line 1274
    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public tryAcquireEglContextLocked(Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;)Z
    .locals 2
    .param p1, "thread"    # Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;

    .prologue
    const/4 v0, 0x1

    .line 1295
    iget-object v1, p0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThreadManager;->mEglOwner:Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;

    if-eq v1, p1, :cond_0

    iget-object v1, p0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThreadManager;->mEglOwner:Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;

    if-nez v1, :cond_2

    .line 1296
    :cond_0
    iput-object p1, p0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThreadManager;->mEglOwner:Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;

    .line 1297
    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V

    .line 1311
    :cond_1
    :goto_0
    return v0

    .line 1300
    :cond_2
    invoke-direct {p0}, Lcom/mediatek/ngin3d/android/GLTextureView$GLThreadManager;->checkGLESVersion()V

    .line 1301
    iget-boolean v1, p0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThreadManager;->mMultipleGLESContextsAllowed:Z

    if-nez v1, :cond_1

    .line 1308
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThreadManager;->mEglOwner:Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;

    if-eqz v0, :cond_3

    .line 1309
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThreadManager;->mEglOwner:Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;

    invoke-virtual {v0}, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->requestReleaseEglContextLocked()V

    .line 1311
    :cond_3
    const/4 v0, 0x0

    goto :goto_0
.end method
