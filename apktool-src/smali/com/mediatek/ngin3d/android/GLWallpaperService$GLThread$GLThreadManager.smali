.class Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread$GLThreadManager;
.super Ljava/lang/Object;
.source "GLWallpaperService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "GLThreadManager"
.end annotation


# instance fields
.field final synthetic this$1:Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;


# direct methods
.method private constructor <init>(Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;)V
    .locals 0

    .prologue
    .line 915
    iput-object p1, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread$GLThreadManager;->this$1:Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread$GLThreadManager;)V
    .locals 0

    .prologue
    .line 915
    invoke-direct {p0, p1}, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread$GLThreadManager;-><init>(Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;)V

    return-void
.end method


# virtual methods
.method public releaseEglSurface(Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;)V
    .locals 2
    .param p1, "thread"    # Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;

    .prologue
    .line 950
    monitor-enter p0

    .line 951
    :try_start_0
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread$GLThreadManager;->this$1:Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;

    invoke-static {v0}, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->access$0(Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;)Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;

    move-result-object v0

    if-ne v0, p1, :cond_0

    .line 952
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread$GLThreadManager;->this$1:Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->access$1(Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;)V

    .line 954
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V

    .line 950
    monitor-exit p0

    .line 956
    return-void

    .line 950
    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public threadExiting(Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;)V
    .locals 4
    .param p1, "thread"    # Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;

    .prologue
    .line 918
    monitor-enter p0

    .line 920
    :try_start_0
    const-string v0, "GLThread"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "exiting tid="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->getId()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 922
    const/4 v0, 0x1

    iput-boolean v0, p1, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mDone:Z

    .line 924
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread$GLThreadManager;->this$1:Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;

    invoke-static {v0}, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->access$0(Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;)Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;

    move-result-object v0

    if-ne v0, p1, :cond_0

    .line 925
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread$GLThreadManager;->this$1:Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->access$1(Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;)V

    .line 927
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V

    .line 918
    monitor-exit p0

    .line 929
    return-void

    .line 918
    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public tryAcquireEglSurface(Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;)Z
    .locals 1
    .param p1, "thread"    # Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;

    .prologue
    .line 938
    monitor-enter p0

    .line 939
    :try_start_0
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread$GLThreadManager;->this$1:Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;

    invoke-static {v0}, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->access$0(Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;)Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;

    move-result-object v0

    if-eq v0, p1, :cond_0

    iget-object v0, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread$GLThreadManager;->this$1:Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;

    invoke-static {v0}, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->access$0(Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;)Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;

    move-result-object v0

    if-nez v0, :cond_1

    .line 940
    :cond_0
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread$GLThreadManager;->this$1:Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;

    invoke-static {v0, p1}, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->access$1(Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;)V

    .line 941
    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V

    .line 942
    monitor-exit p0

    const/4 v0, 0x1

    .line 944
    :goto_0
    return v0

    :cond_1
    monitor-exit p0

    const/4 v0, 0x0

    goto :goto_0

    .line 938
    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method
