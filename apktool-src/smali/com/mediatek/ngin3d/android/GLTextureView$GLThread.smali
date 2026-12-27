.class Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;
.super Ljava/lang/Thread;
.source "GLTextureView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/ngin3d/android/GLTextureView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "GLThread"
.end annotation


# static fields
.field private static final LOG_TAG:Ljava/lang/String; = "GLThread"


# instance fields
.field private mEglHelper:Lcom/mediatek/ngin3d/android/GLTextureView$EglHelper;

.field private final mEventQueue:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Ljava/lang/Runnable;",
            ">;"
        }
    .end annotation
.end field

.field private mExited:Z

.field private mHasSurface:Z

.field private mHaveEglContext:Z

.field private mHaveEglSurface:Z

.field private mHeight:I

.field private mPaused:Z

.field private mRenderComplete:Z

.field private mRenderMode:I

.field private final mRenderer:Lcom/mediatek/ngin3d/android/GLTextureView$Renderer;

.field private mRequestPaused:Z

.field private mRequestRender:Z

.field private mShouldExit:Z

.field private mShouldReleaseEglContext:Z

.field private mSurface:Landroid/graphics/SurfaceTexture;

.field private mSurfaceIsBad:Z

.field private mSurfaceTextureReady:Z

.field private mWaitingForSurface:Z

.field private mWidth:I

.field final synthetic this$0:Lcom/mediatek/ngin3d/android/GLTextureView;


# direct methods
.method constructor <init>(Lcom/mediatek/ngin3d/android/GLTextureView;Lcom/mediatek/ngin3d/android/GLTextureView$Renderer;)V
    .locals 2
    .param p2, "renderer"    # Lcom/mediatek/ngin3d/android/GLTextureView$Renderer;

    .prologue
    const/4 v1, 0x1

    .line 736
    iput-object p1, p0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->this$0:Lcom/mediatek/ngin3d/android/GLTextureView;

    .line 737
    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    .line 1250
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->mEventQueue:Ljava/util/ArrayList;

    .line 738
    iput-object p2, p0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->mRenderer:Lcom/mediatek/ngin3d/android/GLTextureView$Renderer;

    .line 739
    iput-boolean v1, p0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->mRequestRender:Z

    .line 740
    iput-boolean v1, p0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->mSurfaceTextureReady:Z

    .line 741
    iput v1, p0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->mRenderMode:I

    .line 742
    return-void
.end method

.method static synthetic access$0(Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;Z)V
    .locals 0

    .prologue
    .line 1236
    iput-boolean p1, p0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->mExited:Z

    return-void
.end method

.method private guardedRun()V
    .locals 18
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .prologue
    .line 787
    new-instance v12, Lcom/mediatek/ngin3d/android/GLTextureView$EglHelper;

    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->this$0:Lcom/mediatek/ngin3d/android/GLTextureView;

    invoke-direct {v12, v13}, Lcom/mediatek/ngin3d/android/GLTextureView$EglHelper;-><init>(Lcom/mediatek/ngin3d/android/GLTextureView;)V

    move-object/from16 v0, p0

    iput-object v12, v0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->mEglHelper:Lcom/mediatek/ngin3d/android/GLTextureView$EglHelper;

    .line 788
    const/4 v12, 0x0

    move-object/from16 v0, p0

    iput-boolean v12, v0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->mHaveEglContext:Z

    .line 789
    const/4 v12, 0x0

    move-object/from16 v0, p0

    iput-boolean v12, v0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->mHaveEglSurface:Z

    .line 791
    const/4 v6, 0x0

    .line 792
    .local v6, "gl":Ljavax/microedition/khronos/opengles/GL10;
    const/4 v3, 0x0

    .line 793
    .local v3, "createEglContext":Z
    const/4 v7, 0x0

    .line 794
    .local v7, "lostEglContext":Z
    const/4 v8, 0x0

    .line 795
    .local v8, "sizeChanged":Z
    const/4 v11, 0x0

    .line 796
    .local v11, "wantRenderNotification":Z
    const/4 v4, 0x0

    .line 797
    .local v4, "doRenderNotification":Z
    const/4 v2, 0x0

    .line 798
    .local v2, "askedToReleaseEglContext":Z
    const/4 v5, 0x0

    .line 801
    .local v5, "event":Ljava/lang/Runnable;
    :cond_0
    :goto_0
    :try_start_0
    invoke-static {}, Lcom/mediatek/ngin3d/android/GLTextureView;->access$4()Lcom/mediatek/ngin3d/android/GLTextureView$GLThreadManager;

    move-result-object v13

    monitor-enter v13
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 803
    :goto_1
    :try_start_1
    move-object/from16 v0, p0

    iget-boolean v12, v0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->mShouldExit:Z

    if-eqz v12, :cond_1

    .line 804
    monitor-exit v13
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 1035
    invoke-static {}, Lcom/mediatek/ngin3d/android/GLTextureView;->access$4()Lcom/mediatek/ngin3d/android/GLTextureView$GLThreadManager;

    move-result-object v13

    monitor-enter v13

    .line 1036
    :try_start_2
    invoke-direct/range {p0 .. p0}, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->stopEglSurfaceLocked()V

    .line 1037
    invoke-direct/range {p0 .. p0}, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->stopEglContextLocked()V

    .line 1035
    monitor-exit v13

    return-void

    :catchall_0
    move-exception v12

    monitor-exit v13
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v12

    .line 807
    :cond_1
    :try_start_3
    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->mEventQueue:Ljava/util/ArrayList;

    invoke-virtual {v12}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v12

    if-nez v12, :cond_2

    .line 808
    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->mEventQueue:Ljava/util/ArrayList;

    const/4 v14, 0x0

    invoke-virtual {v12, v14}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object v12

    move-object v0, v12

    check-cast v0, Ljava/lang/Runnable;

    move-object v5, v0

    .line 801
    :goto_2
    monitor-exit v13
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 966
    if-eqz v5, :cond_12

    .line 967
    :try_start_4
    invoke-interface {v5}, Ljava/lang/Runnable;->run()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 968
    const/4 v5, 0x0

    .line 969
    goto :goto_0

    .line 813
    :cond_2
    :try_start_5
    move-object/from16 v0, p0

    iget-boolean v12, v0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->mPaused:Z

    move-object/from16 v0, p0

    iget-boolean v14, v0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->mRequestPaused:Z

    if-eq v12, v14, :cond_3

    .line 814
    move-object/from16 v0, p0

    iget-boolean v12, v0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->mRequestPaused:Z

    move-object/from16 v0, p0

    iput-boolean v12, v0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->mPaused:Z

    .line 815
    invoke-static {}, Lcom/mediatek/ngin3d/android/GLTextureView;->access$4()Lcom/mediatek/ngin3d/android/GLTextureView$GLThreadManager;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/Object;->notifyAll()V

    .line 817
    const-string v12, "GLThread"

    new-instance v14, Ljava/lang/StringBuilder;

    const-string v15, "mPaused is now "

    invoke-direct {v14, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object/from16 v0, p0

    iget-boolean v15, v0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->mPaused:Z

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v14

    const-string v15, " tid="

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual/range {p0 .. p0}, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->getId()J

    move-result-wide v16

    move-wide/from16 v0, v16

    invoke-virtual {v14, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-static {v12, v14}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 822
    :cond_3
    move-object/from16 v0, p0

    iget-boolean v12, v0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->mShouldReleaseEglContext:Z

    if-eqz v12, :cond_4

    .line 824
    const-string v12, "GLThread"

    new-instance v14, Ljava/lang/StringBuilder;

    const-string v15, "releasing EGL context because asked to tid="

    invoke-direct {v14, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual/range {p0 .. p0}, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->getId()J

    move-result-wide v16

    move-wide/from16 v0, v16

    invoke-virtual {v14, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-static {v12, v14}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 826
    invoke-direct/range {p0 .. p0}, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->stopEglSurfaceLocked()V

    .line 827
    invoke-direct/range {p0 .. p0}, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->stopEglContextLocked()V

    .line 828
    const/4 v12, 0x0

    move-object/from16 v0, p0

    iput-boolean v12, v0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->mShouldReleaseEglContext:Z

    .line 829
    const/4 v2, 0x1

    .line 833
    :cond_4
    if-eqz v7, :cond_5

    .line 834
    invoke-direct/range {p0 .. p0}, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->stopEglSurfaceLocked()V

    .line 835
    invoke-direct/range {p0 .. p0}, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->stopEglContextLocked()V

    .line 836
    const/4 v7, 0x0

    .line 840
    :cond_5
    move-object/from16 v0, p0

    iget-boolean v12, v0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->mHaveEglSurface:Z

    if-eqz v12, :cond_8

    move-object/from16 v0, p0

    iget-boolean v12, v0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->mPaused:Z

    if-eqz v12, :cond_8

    .line 842
    const-string v12, "GLThread"

    new-instance v14, Ljava/lang/StringBuilder;

    const-string v15, "releasing EGL surface because paused tid="

    invoke-direct {v14, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual/range {p0 .. p0}, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->getId()J

    move-result-wide v16

    move-wide/from16 v0, v16

    invoke-virtual {v14, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-static {v12, v14}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 844
    invoke-direct/range {p0 .. p0}, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->stopEglSurfaceLocked()V

    .line 845
    invoke-static {}, Lcom/mediatek/ngin3d/android/GLTextureView;->access$4()Lcom/mediatek/ngin3d/android/GLTextureView$GLThreadManager;

    move-result-object v12

    invoke-virtual {v12}, Lcom/mediatek/ngin3d/android/GLTextureView$GLThreadManager;->shouldReleaseEGLContextWhenPausing()Z

    move-result v12

    if-eqz v12, :cond_6

    .line 846
    invoke-direct/range {p0 .. p0}, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->stopEglContextLocked()V

    .line 848
    const-string v12, "GLThread"

    new-instance v14, Ljava/lang/StringBuilder;

    const-string v15, "releasing EGL context because paused tid="

    invoke-direct {v14, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual/range {p0 .. p0}, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->getId()J

    move-result-wide v16

    move-wide/from16 v0, v16

    invoke-virtual {v14, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-static {v12, v14}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 851
    :cond_6
    invoke-static {}, Lcom/mediatek/ngin3d/android/GLTextureView;->access$4()Lcom/mediatek/ngin3d/android/GLTextureView$GLThreadManager;

    move-result-object v12

    invoke-virtual {v12}, Lcom/mediatek/ngin3d/android/GLTextureView$GLThreadManager;->shouldTerminateEGLWhenPausing()Z

    move-result v12

    if-eqz v12, :cond_7

    .line 852
    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->mEglHelper:Lcom/mediatek/ngin3d/android/GLTextureView$EglHelper;

    invoke-virtual {v12}, Lcom/mediatek/ngin3d/android/GLTextureView$EglHelper;->finish()V

    .line 854
    const-string v12, "GLThread"

    new-instance v14, Ljava/lang/StringBuilder;

    const-string v15, "terminating EGL because paused tid="

    invoke-direct {v14, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual/range {p0 .. p0}, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->getId()J

    move-result-wide v16

    move-wide/from16 v0, v16

    invoke-virtual {v14, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-static {v12, v14}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 859
    :cond_7
    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->mRenderer:Lcom/mediatek/ngin3d/android/GLTextureView$Renderer;

    invoke-interface {v12}, Lcom/mediatek/ngin3d/android/GLTextureView$Renderer;->onPaused()V

    .line 863
    :cond_8
    move-object/from16 v0, p0

    iget-boolean v12, v0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->mHasSurface:Z

    if-nez v12, :cond_a

    move-object/from16 v0, p0

    iget-boolean v12, v0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->mWaitingForSurface:Z

    if-nez v12, :cond_a

    .line 865
    const-string v12, "GLThread"

    new-instance v14, Ljava/lang/StringBuilder;

    const-string v15, "noticed surfaceView surface lost tid="

    invoke-direct {v14, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual/range {p0 .. p0}, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->getId()J

    move-result-wide v16

    move-wide/from16 v0, v16

    invoke-virtual {v14, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-static {v12, v14}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 867
    move-object/from16 v0, p0

    iget-boolean v12, v0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->mHaveEglSurface:Z

    if-eqz v12, :cond_9

    .line 868
    invoke-direct/range {p0 .. p0}, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->stopEglSurfaceLocked()V

    .line 870
    :cond_9
    const/4 v12, 0x1

    move-object/from16 v0, p0

    iput-boolean v12, v0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->mWaitingForSurface:Z

    .line 871
    const/4 v12, 0x0

    move-object/from16 v0, p0

    iput-boolean v12, v0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->mSurfaceIsBad:Z

    .line 874
    invoke-static {}, Lcom/mediatek/ngin3d/android/GLTextureView;->access$4()Lcom/mediatek/ngin3d/android/GLTextureView$GLThreadManager;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/Object;->notifyAll()V

    .line 878
    :cond_a
    move-object/from16 v0, p0

    iget-boolean v12, v0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->mHasSurface:Z

    if-eqz v12, :cond_b

    move-object/from16 v0, p0

    iget-boolean v12, v0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->mWaitingForSurface:Z

    if-eqz v12, :cond_b

    .line 880
    const-string v12, "GLThread"

    new-instance v14, Ljava/lang/StringBuilder;

    const-string v15, "noticed surfaceView surface acquired tid="

    invoke-direct {v14, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual/range {p0 .. p0}, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->getId()J

    move-result-wide v16

    move-wide/from16 v0, v16

    invoke-virtual {v14, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-static {v12, v14}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 882
    const/4 v12, 0x0

    move-object/from16 v0, p0

    iput-boolean v12, v0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->mWaitingForSurface:Z

    .line 883
    invoke-static {}, Lcom/mediatek/ngin3d/android/GLTextureView;->access$4()Lcom/mediatek/ngin3d/android/GLTextureView$GLThreadManager;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/Object;->notifyAll()V

    .line 886
    :cond_b
    if-eqz v4, :cond_c

    .line 888
    const-string v12, "GLThread"

    new-instance v14, Ljava/lang/StringBuilder;

    const-string v15, "sending render notification tid="

    invoke-direct {v14, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual/range {p0 .. p0}, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->getId()J

    move-result-wide v16

    move-wide/from16 v0, v16

    invoke-virtual {v14, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-static {v12, v14}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 890
    const/4 v11, 0x0

    .line 891
    const/4 v4, 0x0

    .line 892
    const/4 v12, 0x1

    move-object/from16 v0, p0

    iput-boolean v12, v0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->mRenderComplete:Z

    .line 893
    invoke-static {}, Lcom/mediatek/ngin3d/android/GLTextureView;->access$4()Lcom/mediatek/ngin3d/android/GLTextureView$GLThreadManager;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/Object;->notifyAll()V

    .line 896
    :cond_c
    invoke-direct/range {p0 .. p0}, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->readyToDraw()Z

    move-result v12

    if-eqz v12, :cond_11

    .line 898
    move-object/from16 v0, p0

    iget-boolean v12, v0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->mHaveEglContext:Z

    if-nez v12, :cond_d

    .line 899
    if-eqz v2, :cond_f

    .line 900
    const/4 v2, 0x0

    .line 915
    :cond_d
    :goto_3
    move-object/from16 v0, p0

    iget-boolean v12, v0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->mHaveEglContext:Z

    if-eqz v12, :cond_e

    move-object/from16 v0, p0

    iget-boolean v12, v0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->mHaveEglSurface:Z

    if-nez v12, :cond_e

    .line 916
    const/4 v12, 0x1

    move-object/from16 v0, p0

    iput-boolean v12, v0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->mHaveEglSurface:Z

    .line 917
    const/4 v8, 0x1

    .line 920
    :cond_e
    move-object/from16 v0, p0

    iget-boolean v12, v0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->mHaveEglSurface:Z

    if-eqz v12, :cond_11

    .line 921
    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->this$0:Lcom/mediatek/ngin3d/android/GLTextureView;

    invoke-static {v12}, Lcom/mediatek/ngin3d/android/GLTextureView;->access$5(Lcom/mediatek/ngin3d/android/GLTextureView;)Z

    move-result v12

    if-eqz v12, :cond_10

    .line 922
    const/4 v8, 0x1

    .line 923
    const/4 v11, 0x1

    .line 925
    const-string v12, "GLThread"

    new-instance v14, Ljava/lang/StringBuilder;

    const-string v15, "noticing that we want render notification tid="

    invoke-direct {v14, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual/range {p0 .. p0}, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->getId()J

    move-result-wide v16

    move-wide/from16 v0, v16

    invoke-virtual {v14, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-static {v12, v14}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 936
    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->this$0:Lcom/mediatek/ngin3d/android/GLTextureView;

    const/4 v14, 0x0

    invoke-static {v12, v14}, Lcom/mediatek/ngin3d/android/GLTextureView;->access$6(Lcom/mediatek/ngin3d/android/GLTextureView;Z)V

    .line 941
    :goto_4
    invoke-static {}, Lcom/mediatek/ngin3d/android/GLTextureView;->access$4()Lcom/mediatek/ngin3d/android/GLTextureView$GLThreadManager;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/Object;->notifyAll()V

    goto/16 :goto_2

    .line 801
    :catchall_1
    move-exception v12

    monitor-exit v13
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    :try_start_6
    throw v12
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .line 1031
    :catchall_2
    move-exception v12

    .line 1035
    invoke-static {}, Lcom/mediatek/ngin3d/android/GLTextureView;->access$4()Lcom/mediatek/ngin3d/android/GLTextureView$GLThreadManager;

    move-result-object v13

    monitor-enter v13

    .line 1036
    :try_start_7
    invoke-direct/range {p0 .. p0}, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->stopEglSurfaceLocked()V

    .line 1037
    invoke-direct/range {p0 .. p0}, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->stopEglContextLocked()V

    .line 1035
    monitor-exit v13
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    .line 1039
    throw v12

    .line 901
    :cond_f
    :try_start_8
    invoke-static {}, Lcom/mediatek/ngin3d/android/GLTextureView;->access$4()Lcom/mediatek/ngin3d/android/GLTextureView$GLThreadManager;

    move-result-object v12

    move-object/from16 v0, p0

    invoke-virtual {v12, v0}, Lcom/mediatek/ngin3d/android/GLTextureView$GLThreadManager;->tryAcquireEglContextLocked(Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;)Z
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    move-result v12

    if-eqz v12, :cond_d

    .line 903
    :try_start_9
    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->mEglHelper:Lcom/mediatek/ngin3d/android/GLTextureView$EglHelper;

    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->mSurface:Landroid/graphics/SurfaceTexture;

    invoke-virtual {v12, v14}, Lcom/mediatek/ngin3d/android/GLTextureView$EglHelper;->start(Landroid/graphics/SurfaceTexture;)V
    :try_end_9
    .catch Ljava/lang/RuntimeException; {:try_start_9 .. :try_end_9} :catch_0
    .catchall {:try_start_9 .. :try_end_9} :catchall_1

    .line 908
    const/4 v12, 0x1

    :try_start_a
    move-object/from16 v0, p0

    iput-boolean v12, v0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->mHaveEglContext:Z

    .line 909
    const/4 v3, 0x1

    .line 911
    invoke-static {}, Lcom/mediatek/ngin3d/android/GLTextureView;->access$4()Lcom/mediatek/ngin3d/android/GLTextureView$GLThreadManager;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/Object;->notifyAll()V

    goto/16 :goto_3

    .line 904
    :catch_0
    move-exception v10

    .line 905
    .local v10, "t":Ljava/lang/RuntimeException;
    invoke-static {}, Lcom/mediatek/ngin3d/android/GLTextureView;->access$4()Lcom/mediatek/ngin3d/android/GLTextureView$GLThreadManager;

    move-result-object v12

    move-object/from16 v0, p0

    invoke-virtual {v12, v0}, Lcom/mediatek/ngin3d/android/GLTextureView$GLThreadManager;->releaseEglContextLocked(Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;)V

    .line 906
    throw v10

    .line 938
    .end local v10    # "t":Ljava/lang/RuntimeException;
    :cond_10
    const/4 v12, 0x0

    move-object/from16 v0, p0

    iput-boolean v12, v0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->mRequestRender:Z

    .line 939
    const/4 v12, 0x0

    move-object/from16 v0, p0

    iput-boolean v12, v0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->mSurfaceTextureReady:Z

    goto :goto_4

    .line 961
    :cond_11
    invoke-static {}, Lcom/mediatek/ngin3d/android/GLTextureView;->access$4()Lcom/mediatek/ngin3d/android/GLTextureView$GLThreadManager;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/Object;->wait()V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_1

    goto/16 :goto_1

    .line 972
    :cond_12
    :try_start_b
    move-object/from16 v0, p0

    iget-boolean v12, v0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->mHasSurface:Z

    if-eqz v12, :cond_0

    .line 976
    if-eqz v3, :cond_13

    .line 978
    const-string v12, "GLThread"

    const-string v13, "onSurfaceCreated"

    invoke-static {v12, v13}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 980
    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->mEglHelper:Lcom/mediatek/ngin3d/android/GLTextureView$EglHelper;

    iget-object v12, v12, Lcom/mediatek/ngin3d/android/GLTextureView$EglHelper;->mEglContext:Ljavax/microedition/khronos/egl/EGLContext;

    invoke-virtual {v12}, Ljavax/microedition/khronos/egl/EGLContext;->getGL()Ljavax/microedition/khronos/opengles/GL;

    move-result-object v12

    move-object v0, v12

    check-cast v0, Ljavax/microedition/khronos/opengles/GL10;

    move-object v6, v0

    .line 981
    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->mRenderer:Lcom/mediatek/ngin3d/android/GLTextureView$Renderer;

    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->mEglHelper:Lcom/mediatek/ngin3d/android/GLTextureView$EglHelper;

    iget-object v13, v13, Lcom/mediatek/ngin3d/android/GLTextureView$EglHelper;->mEglConfig:Ljavax/microedition/khronos/egl/EGLConfig;

    invoke-interface {v12, v6, v13}, Lcom/mediatek/ngin3d/android/GLTextureView$Renderer;->onSurfaceCreated(Ljavax/microedition/khronos/opengles/GL10;Ljavax/microedition/khronos/egl/EGLConfig;)V

    .line 982
    const/4 v3, 0x0

    .line 985
    :cond_13
    if-eqz v8, :cond_14

    .line 987
    const-string v12, "GLThread"

    new-instance v13, Ljava/lang/StringBuilder;

    const-string v14, "onSurfaceChanged("

    invoke-direct {v13, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object/from16 v0, p0

    iget v14, v0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->mWidth:I

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v13

    const-string v14, ", "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    move-object/from16 v0, p0

    iget v14, v0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->mHeight:I

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v13

    const-string v14, ")"

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-static {v12, v13}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 989
    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->mEglHelper:Lcom/mediatek/ngin3d/android/GLTextureView$EglHelper;

    invoke-virtual {v12}, Lcom/mediatek/ngin3d/android/GLTextureView$EglHelper;->purgeBuffers()V

    .line 990
    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->mRenderer:Lcom/mediatek/ngin3d/android/GLTextureView$Renderer;

    move-object/from16 v0, p0

    iget v13, v0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->mWidth:I

    move-object/from16 v0, p0

    iget v14, v0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->mHeight:I

    invoke-interface {v12, v6, v13, v14}, Lcom/mediatek/ngin3d/android/GLTextureView$Renderer;->onSurfaceChanged(Ljavax/microedition/khronos/opengles/GL10;II)V

    .line 991
    const/4 v8, 0x0

    .line 998
    :cond_14
    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->mRenderer:Lcom/mediatek/ngin3d/android/GLTextureView$Renderer;

    invoke-interface {v12, v6}, Lcom/mediatek/ngin3d/android/GLTextureView$Renderer;->onDrawFrame(Ljavax/microedition/khronos/opengles/GL10;)V

    .line 1000
    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->mEglHelper:Lcom/mediatek/ngin3d/android/GLTextureView$EglHelper;

    invoke-virtual {v12}, Lcom/mediatek/ngin3d/android/GLTextureView$EglHelper;->swap()I

    move-result v9

    .line 1001
    .local v9, "swapError":I
    sparse-switch v9, :sswitch_data_0

    .line 1015
    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->mEglHelper:Lcom/mediatek/ngin3d/android/GLTextureView$EglHelper;

    const-string v13, "GLThread"

    const-string v14, "eglSwapBuffers"

    invoke-virtual {v12, v13, v14, v9}, Lcom/mediatek/ngin3d/android/GLTextureView$EglHelper;->logEglErrorAsWarning(Ljava/lang/String;Ljava/lang/String;I)V

    .line 1016
    invoke-static {}, Lcom/mediatek/ngin3d/android/GLTextureView;->access$4()Lcom/mediatek/ngin3d/android/GLTextureView$GLThreadManager;

    move-result-object v13

    monitor-enter v13
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_2

    .line 1017
    const/4 v12, 0x1

    :try_start_c
    move-object/from16 v0, p0

    iput-boolean v12, v0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->mSurfaceIsBad:Z

    .line 1018
    invoke-static {}, Lcom/mediatek/ngin3d/android/GLTextureView;->access$4()Lcom/mediatek/ngin3d/android/GLTextureView$GLThreadManager;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/Object;->notifyAll()V

    .line 1016
    monitor-exit v13
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_3

    .line 1025
    :goto_5
    :sswitch_0
    if-eqz v11, :cond_0

    .line 1026
    const/4 v4, 0x1

    .line 1027
    const/4 v11, 0x0

    .line 800
    goto/16 :goto_0

    .line 1006
    :sswitch_1
    :try_start_d
    const-string v12, "GLThread"

    new-instance v13, Ljava/lang/StringBuilder;

    const-string v14, "egl context lost tid="

    invoke-direct {v13, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual/range {p0 .. p0}, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->getId()J

    move-result-wide v14

    invoke-virtual {v13, v14, v15}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-static {v12, v13}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_2

    .line 1008
    const/4 v7, 0x1

    .line 1009
    goto :goto_5

    .line 1016
    :catchall_3
    move-exception v12

    :try_start_e
    monitor-exit v13
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_3

    :try_start_f
    throw v12
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_2

    .line 1035
    .end local v9    # "swapError":I
    :catchall_4
    move-exception v12

    :try_start_10
    monitor-exit v13
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_4

    throw v12

    .line 1001
    nop

    :sswitch_data_0
    .sparse-switch
        0x3000 -> :sswitch_0
        0x300e -> :sswitch_1
    .end sparse-switch
.end method

.method private readyToDraw()Z
    .locals 2

    .prologue
    const/4 v0, 0x1

    .line 1047
    iget-boolean v1, p0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->mPaused:Z

    if-nez v1, :cond_1

    iget-boolean v1, p0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->mHasSurface:Z

    if-eqz v1, :cond_1

    iget-boolean v1, p0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->mSurfaceIsBad:Z

    if-nez v1, :cond_1

    .line 1048
    iget v1, p0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->mWidth:I

    if-lez v1, :cond_1

    iget v1, p0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->mHeight:I

    if-lez v1, :cond_1

    .line 1049
    iget-boolean v1, p0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->mRequestRender:Z

    if-nez v1, :cond_0

    iget v1, p0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->mRenderMode:I

    if-ne v1, v0, :cond_1

    :cond_0
    :goto_0
    return v0

    :cond_1
    const/4 v0, 0x0

    .line 1047
    goto :goto_0
.end method

.method private stopEglContextLocked()V
    .locals 1

    .prologue
    .line 780
    iget-boolean v0, p0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->mHaveEglContext:Z

    if-eqz v0, :cond_0

    .line 781
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->mEglHelper:Lcom/mediatek/ngin3d/android/GLTextureView$EglHelper;

    invoke-virtual {v0}, Lcom/mediatek/ngin3d/android/GLTextureView$EglHelper;->finish()V

    .line 782
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->mHaveEglContext:Z

    .line 783
    invoke-static {}, Lcom/mediatek/ngin3d/android/GLTextureView;->access$4()Lcom/mediatek/ngin3d/android/GLTextureView$GLThreadManager;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/mediatek/ngin3d/android/GLTextureView$GLThreadManager;->releaseEglContextLocked(Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;)V

    .line 785
    :cond_0
    return-void
.end method

.method private stopEglSurfaceLocked()V
    .locals 1

    .prologue
    .line 769
    iget-boolean v0, p0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->mHaveEglSurface:Z

    if-eqz v0, :cond_0

    .line 770
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->mHaveEglSurface:Z

    .line 771
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->mEglHelper:Lcom/mediatek/ngin3d/android/GLTextureView$EglHelper;

    invoke-virtual {v0}, Lcom/mediatek/ngin3d/android/GLTextureView$EglHelper;->destroySurface()V

    .line 773
    :cond_0
    return-void
.end method


# virtual methods
.method public ableToDraw()Z
    .locals 1

    .prologue
    .line 1043
    iget-boolean v0, p0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->mHaveEglContext:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->mHaveEglSurface:Z

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->readyToDraw()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public getRenderMode()I
    .locals 2

    .prologue
    .line 1064
    invoke-static {}, Lcom/mediatek/ngin3d/android/GLTextureView;->access$4()Lcom/mediatek/ngin3d/android/GLTextureView$GLThreadManager;

    move-result-object v1

    monitor-enter v1

    .line 1065
    :try_start_0
    iget v0, p0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->mRenderMode:I

    monitor-exit v1

    return v0

    .line 1064
    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public onPause()V
    .locals 6

    .prologue
    .line 1127
    invoke-static {}, Lcom/mediatek/ngin3d/android/GLTextureView;->access$4()Lcom/mediatek/ngin3d/android/GLTextureView$GLThreadManager;

    move-result-object v2

    monitor-enter v2

    .line 1129
    :try_start_0
    const-string v1, "GLThread"

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "onPause tid="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->getId()J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1131
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->mSurfaceTextureReady:Z

    .line 1132
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->mRequestPaused:Z

    .line 1133
    invoke-static {}, Lcom/mediatek/ngin3d/android/GLTextureView;->access$4()Lcom/mediatek/ngin3d/android/GLTextureView$GLThreadManager;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V

    .line 1134
    :goto_0
    iget-boolean v1, p0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->mExited:Z

    if-nez v1, :cond_0

    iget-boolean v1, p0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->mPaused:Z

    if-eqz v1, :cond_1

    .line 1127
    :cond_0
    monitor-exit v2

    .line 1147
    return-void

    .line 1136
    :cond_1
    const-string v1, "Main thread"

    const-string v3, "onPause waiting for mPaused."

    invoke-static {v1, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1140
    :try_start_1
    invoke-static {}, Lcom/mediatek/ngin3d/android/GLTextureView;->access$4()Lcom/mediatek/ngin3d/android/GLTextureView$GLThreadManager;

    move-result-object v1

    const-wide/16 v4, 0x3e8

    invoke-virtual {v1, v4, v5}, Ljava/lang/Object;->wait(J)V

    .line 1141
    invoke-static {}, Lcom/mediatek/ngin3d/android/GLTextureView;->access$4()Lcom/mediatek/ngin3d/android/GLTextureView$GLThreadManager;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 1142
    :catch_0
    move-exception v0

    .line 1143
    .local v0, "ex":Ljava/lang/InterruptedException;
    :try_start_2
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Thread;->interrupt()V

    goto :goto_0

    .line 1127
    .end local v0    # "ex":Ljava/lang/InterruptedException;
    :catchall_0
    move-exception v1

    monitor-exit v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1
.end method

.method public onResume()V
    .locals 6

    .prologue
    .line 1150
    invoke-static {}, Lcom/mediatek/ngin3d/android/GLTextureView;->access$4()Lcom/mediatek/ngin3d/android/GLTextureView$GLThreadManager;

    move-result-object v2

    monitor-enter v2

    .line 1152
    :try_start_0
    const-string v1, "GLThread"

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "onResume tid="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->getId()J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1154
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->mRequestPaused:Z

    .line 1155
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->mRequestRender:Z

    .line 1156
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->mRenderComplete:Z

    .line 1157
    invoke-static {}, Lcom/mediatek/ngin3d/android/GLTextureView;->access$4()Lcom/mediatek/ngin3d/android/GLTextureView$GLThreadManager;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V

    .line 1159
    :goto_0
    iget-boolean v1, p0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->mExited:Z

    if-nez v1, :cond_0

    iget-boolean v1, p0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->mPaused:Z

    if-eqz v1, :cond_0

    iget-boolean v1, p0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->mRenderComplete:Z

    if-nez v1, :cond_0

    iget-boolean v1, p0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->mHasSurface:Z

    if-nez v1, :cond_1

    .line 1150
    :cond_0
    monitor-exit v2

    .line 1170
    return-void

    .line 1161
    :cond_1
    const-string v1, "Main thread"

    const-string v3, "onResume waiting for !mPaused."

    invoke-static {v1, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1164
    :try_start_1
    invoke-static {}, Lcom/mediatek/ngin3d/android/GLTextureView;->access$4()Lcom/mediatek/ngin3d/android/GLTextureView$GLThreadManager;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->wait()V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 1165
    :catch_0
    move-exception v0

    .line 1166
    .local v0, "ex":Ljava/lang/InterruptedException;
    :try_start_2
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Thread;->interrupt()V

    goto :goto_0

    .line 1150
    .end local v0    # "ex":Ljava/lang/InterruptedException;
    :catchall_0
    move-exception v1

    monitor-exit v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1
.end method

.method public onWindowResize(II)V
    .locals 6
    .param p1, "w"    # I
    .param p2, "h"    # I

    .prologue
    .line 1173
    invoke-static {}, Lcom/mediatek/ngin3d/android/GLTextureView;->access$4()Lcom/mediatek/ngin3d/android/GLTextureView$GLThreadManager;

    move-result-object v2

    monitor-enter v2

    .line 1174
    :try_start_0
    iput p1, p0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->mWidth:I

    .line 1175
    iput p2, p0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->mHeight:I

    .line 1176
    iget-object v1, p0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->this$0:Lcom/mediatek/ngin3d/android/GLTextureView;

    const/4 v3, 0x1

    invoke-static {v1, v3}, Lcom/mediatek/ngin3d/android/GLTextureView;->access$6(Lcom/mediatek/ngin3d/android/GLTextureView;Z)V

    .line 1177
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->mRequestRender:Z

    .line 1178
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->mSurfaceTextureReady:Z

    .line 1179
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->mRenderComplete:Z

    .line 1180
    invoke-static {}, Lcom/mediatek/ngin3d/android/GLTextureView;->access$4()Lcom/mediatek/ngin3d/android/GLTextureView$GLThreadManager;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V

    .line 1183
    :goto_0
    iget-boolean v1, p0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->mExited:Z

    if-nez v1, :cond_0

    iget-boolean v1, p0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->mPaused:Z

    if-nez v1, :cond_0

    iget-boolean v1, p0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->mRenderComplete:Z

    if-nez v1, :cond_0

    .line 1184
    iget-object v1, p0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->this$0:Lcom/mediatek/ngin3d/android/GLTextureView;

    invoke-static {v1}, Lcom/mediatek/ngin3d/android/GLTextureView;->access$7(Lcom/mediatek/ngin3d/android/GLTextureView;)Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;

    move-result-object v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->this$0:Lcom/mediatek/ngin3d/android/GLTextureView;

    invoke-static {v1}, Lcom/mediatek/ngin3d/android/GLTextureView;->access$7(Lcom/mediatek/ngin3d/android/GLTextureView;)Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->ableToDraw()Z

    move-result v1

    .line 1183
    if-nez v1, :cond_1

    .line 1173
    :cond_0
    monitor-exit v2

    .line 1195
    return-void

    .line 1186
    :cond_1
    const-string v1, "Main thread"

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "onWindowResize waiting for render complete from tid="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->this$0:Lcom/mediatek/ngin3d/android/GLTextureView;

    invoke-static {v4}, Lcom/mediatek/ngin3d/android/GLTextureView;->access$7(Lcom/mediatek/ngin3d/android/GLTextureView;)Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;

    move-result-object v4

    invoke-virtual {v4}, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->getId()J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1189
    :try_start_1
    invoke-static {}, Lcom/mediatek/ngin3d/android/GLTextureView;->access$4()Lcom/mediatek/ngin3d/android/GLTextureView$GLThreadManager;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->wait()V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 1190
    :catch_0
    move-exception v0

    .line 1191
    .local v0, "ex":Ljava/lang/InterruptedException;
    :try_start_2
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Thread;->interrupt()V

    goto :goto_0

    .line 1173
    .end local v0    # "ex":Ljava/lang/InterruptedException;
    :catchall_0
    move-exception v1

    monitor-exit v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1
.end method

.method public queueEvent(Ljava/lang/Runnable;)V
    .locals 2
    .param p1, "r"    # Ljava/lang/Runnable;

    .prologue
    .line 1224
    if-nez p1, :cond_0

    .line 1225
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "r must not be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1227
    :cond_0
    invoke-static {}, Lcom/mediatek/ngin3d/android/GLTextureView;->access$4()Lcom/mediatek/ngin3d/android/GLTextureView$GLThreadManager;

    move-result-object v1

    monitor-enter v1

    .line 1228
    :try_start_0
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->mEventQueue:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1229
    invoke-static {}, Lcom/mediatek/ngin3d/android/GLTextureView;->access$4()Lcom/mediatek/ngin3d/android/GLTextureView$GLThreadManager;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    .line 1227
    monitor-exit v1

    .line 1231
    return-void

    .line 1227
    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public requestExitAndWait()V
    .locals 3

    .prologue
    .line 1200
    invoke-static {}, Lcom/mediatek/ngin3d/android/GLTextureView;->access$4()Lcom/mediatek/ngin3d/android/GLTextureView$GLThreadManager;

    move-result-object v2

    monitor-enter v2

    .line 1201
    const/4 v1, 0x1

    :try_start_0
    iput-boolean v1, p0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->mShouldExit:Z

    .line 1202
    invoke-static {}, Lcom/mediatek/ngin3d/android/GLTextureView;->access$4()Lcom/mediatek/ngin3d/android/GLTextureView$GLThreadManager;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V

    .line 1203
    :goto_0
    iget-boolean v1, p0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->mExited:Z

    if-eqz v1, :cond_0

    .line 1200
    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1211
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->mSurface:Landroid/graphics/SurfaceTexture;

    .line 1212
    return-void

    .line 1205
    :cond_0
    :try_start_1
    invoke-static {}, Lcom/mediatek/ngin3d/android/GLTextureView;->access$4()Lcom/mediatek/ngin3d/android/GLTextureView$GLThreadManager;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->wait()V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 1206
    :catch_0
    move-exception v0

    .line 1207
    .local v0, "ex":Ljava/lang/InterruptedException;
    :try_start_2
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Thread;->interrupt()V

    goto :goto_0

    .line 1200
    .end local v0    # "ex":Ljava/lang/InterruptedException;
    :catchall_0
    move-exception v1

    monitor-exit v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1
.end method

.method public requestReleaseEglContextLocked()V
    .locals 1

    .prologue
    .line 1215
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->mShouldReleaseEglContext:Z

    .line 1216
    invoke-static {}, Lcom/mediatek/ngin3d/android/GLTextureView;->access$4()Lcom/mediatek/ngin3d/android/GLTextureView$GLThreadManager;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    .line 1217
    return-void
.end method

.method public requestRender()V
    .locals 2

    .prologue
    .line 1070
    invoke-static {}, Lcom/mediatek/ngin3d/android/GLTextureView;->access$4()Lcom/mediatek/ngin3d/android/GLTextureView$GLThreadManager;

    move-result-object v1

    monitor-enter v1

    .line 1071
    const/4 v0, 0x1

    :try_start_0
    iput-boolean v0, p0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->mRequestRender:Z

    .line 1072
    invoke-static {}, Lcom/mediatek/ngin3d/android/GLTextureView;->access$4()Lcom/mediatek/ngin3d/android/GLTextureView$GLThreadManager;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    .line 1070
    monitor-exit v1

    .line 1074
    return-void

    .line 1070
    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public run()V
    .locals 4

    .prologue
    .line 746
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "GLThread "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->getId()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->setName(Ljava/lang/String;)V

    .line 752
    :try_start_0
    invoke-direct {p0}, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->guardedRun()V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 760
    invoke-static {}, Lcom/mediatek/ngin3d/android/GLTextureView;->access$4()Lcom/mediatek/ngin3d/android/GLTextureView$GLThreadManager;

    move-result-object v1

    invoke-virtual {v1, p0}, Lcom/mediatek/ngin3d/android/GLTextureView$GLThreadManager;->threadExiting(Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;)V

    .line 762
    :goto_0
    return-void

    .line 753
    :catch_0
    move-exception v0

    .line 755
    .local v0, "e":Ljava/lang/InterruptedException;
    :try_start_1
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 760
    invoke-static {}, Lcom/mediatek/ngin3d/android/GLTextureView;->access$4()Lcom/mediatek/ngin3d/android/GLTextureView$GLThreadManager;

    move-result-object v1

    invoke-virtual {v1, p0}, Lcom/mediatek/ngin3d/android/GLTextureView$GLThreadManager;->threadExiting(Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;)V

    goto :goto_0

    .line 756
    .end local v0    # "e":Ljava/lang/InterruptedException;
    :catchall_0
    move-exception v1

    .line 760
    invoke-static {}, Lcom/mediatek/ngin3d/android/GLTextureView;->access$4()Lcom/mediatek/ngin3d/android/GLTextureView$GLThreadManager;

    move-result-object v2

    invoke-virtual {v2, p0}, Lcom/mediatek/ngin3d/android/GLTextureView$GLThreadManager;->threadExiting(Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;)V

    .line 761
    throw v1
.end method

.method public setRenderMode(I)V
    .locals 2
    .param p1, "renderMode"    # I

    .prologue
    .line 1053
    if-ltz p1, :cond_0

    const/4 v0, 0x1

    if-le p1, v0, :cond_1

    .line 1054
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "renderMode"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1057
    :cond_1
    invoke-static {}, Lcom/mediatek/ngin3d/android/GLTextureView;->access$4()Lcom/mediatek/ngin3d/android/GLTextureView$GLThreadManager;

    move-result-object v1

    monitor-enter v1

    .line 1058
    :try_start_0
    iput p1, p0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->mRenderMode:I

    .line 1059
    invoke-static {}, Lcom/mediatek/ngin3d/android/GLTextureView;->access$4()Lcom/mediatek/ngin3d/android/GLTextureView$GLThreadManager;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    .line 1057
    monitor-exit v1

    .line 1061
    return-void

    .line 1057
    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public setSurfaceTextureReady()V
    .locals 2

    .prologue
    .line 1080
    invoke-static {}, Lcom/mediatek/ngin3d/android/GLTextureView;->access$4()Lcom/mediatek/ngin3d/android/GLTextureView$GLThreadManager;

    move-result-object v1

    monitor-enter v1

    .line 1081
    const/4 v0, 0x1

    :try_start_0
    iput-boolean v0, p0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->mSurfaceTextureReady:Z

    .line 1082
    invoke-static {}, Lcom/mediatek/ngin3d/android/GLTextureView;->access$4()Lcom/mediatek/ngin3d/android/GLTextureView$GLThreadManager;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    .line 1080
    monitor-exit v1

    .line 1084
    return-void

    .line 1080
    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public surfaceCreated(Landroid/graphics/SurfaceTexture;II)V
    .locals 3
    .param p1, "surfaceTexture"    # Landroid/graphics/SurfaceTexture;
    .param p2, "width"    # I
    .param p3, "height"    # I

    .prologue
    .line 1087
    invoke-static {}, Lcom/mediatek/ngin3d/android/GLTextureView;->access$4()Lcom/mediatek/ngin3d/android/GLTextureView$GLThreadManager;

    move-result-object v2

    monitor-enter v2

    .line 1091
    :try_start_0
    iput p2, p0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->mWidth:I

    .line 1092
    iput p3, p0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->mHeight:I

    .line 1093
    iput-object p1, p0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->mSurface:Landroid/graphics/SurfaceTexture;

    .line 1094
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->mSurfaceTextureReady:Z

    .line 1095
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->mHasSurface:Z

    .line 1096
    invoke-static {}, Lcom/mediatek/ngin3d/android/GLTextureView;->access$4()Lcom/mediatek/ngin3d/android/GLTextureView$GLThreadManager;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V

    .line 1097
    :goto_0
    iget-boolean v1, p0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->mWaitingForSurface:Z

    if-eqz v1, :cond_0

    iget-boolean v1, p0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->mExited:Z

    if-eqz v1, :cond_1

    .line 1087
    :cond_0
    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1105
    return-void

    .line 1099
    :cond_1
    :try_start_1
    invoke-static {}, Lcom/mediatek/ngin3d/android/GLTextureView;->access$4()Lcom/mediatek/ngin3d/android/GLTextureView$GLThreadManager;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->wait()V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 1100
    :catch_0
    move-exception v0

    .line 1101
    .local v0, "e":Ljava/lang/InterruptedException;
    :try_start_2
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Thread;->interrupt()V

    goto :goto_0

    .line 1087
    .end local v0    # "e":Ljava/lang/InterruptedException;
    :catchall_0
    move-exception v1

    monitor-exit v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1
.end method

.method public surfaceDestroyed()V
    .locals 4

    .prologue
    .line 1108
    invoke-static {}, Lcom/mediatek/ngin3d/android/GLTextureView;->access$4()Lcom/mediatek/ngin3d/android/GLTextureView$GLThreadManager;

    move-result-object v2

    monitor-enter v2

    .line 1113
    const/4 v1, 0x0

    :try_start_0
    iput-boolean v1, p0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->mHasSurface:Z

    .line 1114
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->mSurfaceTextureReady:Z

    .line 1115
    invoke-static {}, Lcom/mediatek/ngin3d/android/GLTextureView;->access$4()Lcom/mediatek/ngin3d/android/GLTextureView$GLThreadManager;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V

    .line 1116
    :goto_0
    iget-boolean v1, p0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->mWaitingForSurface:Z

    if-nez v1, :cond_0

    iget-boolean v1, p0, Lcom/mediatek/ngin3d/android/GLTextureView$GLThread;->mExited:Z

    if-eqz v1, :cond_1

    .line 1108
    :cond_0
    monitor-exit v2

    .line 1125
    return-void

    .line 1117
    :cond_1
    const-string v1, "Main thread"

    const-string v3, "surfaceDestroyed waiting for !mWaitingForSurface."

    invoke-static {v1, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1119
    :try_start_1
    invoke-static {}, Lcom/mediatek/ngin3d/android/GLTextureView;->access$4()Lcom/mediatek/ngin3d/android/GLTextureView$GLThreadManager;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->wait()V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 1120
    :catch_0
    move-exception v0

    .line 1121
    .local v0, "e":Ljava/lang/InterruptedException;
    :try_start_2
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Thread;->interrupt()V

    goto :goto_0

    .line 1108
    .end local v0    # "e":Ljava/lang/InterruptedException;
    :catchall_0
    move-exception v1

    monitor-exit v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1
.end method
