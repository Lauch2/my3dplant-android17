.class Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;
.super Ljava/lang/Thread;
.source "GLWallpaperService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/ngin3d/android/GLWallpaperService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "GLThread"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread$GLThreadManager;
    }
.end annotation


# instance fields
.field public mDone:Z

.field private final mEGLConfigChooser:Lcom/mediatek/ngin3d/android/EGLConfigChooser;

.field private final mEGLContextFactory:Lcom/mediatek/ngin3d/android/GLWallpaperService$EGLContextFactory;

.field private final mEGLWindowSurfaceFactory:Lcom/mediatek/ngin3d/android/GLWallpaperService$EGLWindowSurfaceFactory;

.field private mEglHelper:Lcom/mediatek/ngin3d/android/GLWallpaperService$EglHelper;

.field private mEglOwner:Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;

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

.field private mEventsWaiting:Z

.field private final mGLThreadManager:Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread$GLThreadManager;

.field private final mGLWrapper:Lcom/mediatek/ngin3d/android/GLWallpaperService$GLWrapper;

.field private mHasSurface:Z

.field private mHaveEgl:Z

.field private mHeight:I

.field public mHolder:Landroid/view/SurfaceHolder;

.field private mPaused:Z

.field private mRenderMode:I

.field private final mRenderer:Lcom/mediatek/ngin3d/android/GLWallpaperService$Renderer;

.field private mRequestPaused:Z

.field private mRequestRender:Z

.field private mSizeChanged:Z

.field private mWaitingForSurface:Z

.field private mWidth:I

.field final synthetic this$0:Lcom/mediatek/ngin3d/android/GLWallpaperService;


# direct methods
.method constructor <init>(Lcom/mediatek/ngin3d/android/GLWallpaperService;Lcom/mediatek/ngin3d/android/GLWallpaperService$Renderer;Lcom/mediatek/ngin3d/android/EGLConfigChooser;Lcom/mediatek/ngin3d/android/GLWallpaperService$EGLContextFactory;Lcom/mediatek/ngin3d/android/GLWallpaperService$EGLWindowSurfaceFactory;Lcom/mediatek/ngin3d/android/GLWallpaperService$GLWrapper;)V
    .locals 4
    .param p2, "renderer"    # Lcom/mediatek/ngin3d/android/GLWallpaperService$Renderer;
    .param p3, "chooser"    # Lcom/mediatek/ngin3d/android/EGLConfigChooser;
    .param p4, "contextFactory"    # Lcom/mediatek/ngin3d/android/GLWallpaperService$EGLContextFactory;
    .param p5, "surfaceFactory"    # Lcom/mediatek/ngin3d/android/GLWallpaperService$EGLWindowSurfaceFactory;
    .param p6, "wrapper"    # Lcom/mediatek/ngin3d/android/GLWallpaperService$GLWrapper;

    .prologue
    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 555
    iput-object p1, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->this$0:Lcom/mediatek/ngin3d/android/GLWallpaperService;

    .line 556
    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    .line 524
    new-instance v0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread$GLThreadManager;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread$GLThreadManager;-><init>(Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread$GLThreadManager;)V

    iput-object v0, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mGLThreadManager:Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread$GLThreadManager;

    .line 533
    iput-boolean v3, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mSizeChanged:Z

    .line 551
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mEventQueue:Ljava/util/ArrayList;

    .line 557
    iput-boolean v2, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mDone:Z

    .line 558
    iput v2, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mWidth:I

    .line 559
    iput v2, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mHeight:I

    .line 560
    iput-boolean v3, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mRequestRender:Z

    .line 561
    iput v3, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mRenderMode:I

    .line 562
    iput-object p2, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mRenderer:Lcom/mediatek/ngin3d/android/GLWallpaperService$Renderer;

    .line 563
    iput-object p3, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mEGLConfigChooser:Lcom/mediatek/ngin3d/android/EGLConfigChooser;

    .line 564
    iput-object p4, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mEGLContextFactory:Lcom/mediatek/ngin3d/android/GLWallpaperService$EGLContextFactory;

    .line 565
    iput-object p5, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mEGLWindowSurfaceFactory:Lcom/mediatek/ngin3d/android/GLWallpaperService$EGLWindowSurfaceFactory;

    .line 566
    iput-object p6, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mGLWrapper:Lcom/mediatek/ngin3d/android/GLWallpaperService$GLWrapper;

    .line 567
    return-void
.end method

.method static synthetic access$0(Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;)Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;
    .locals 1

    .prologue
    .line 525
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mEglOwner:Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;

    return-object v0
.end method

.method static synthetic access$1(Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;)V
    .locals 0

    .prologue
    .line 525
    iput-object p1, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mEglOwner:Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;

    return-void
.end method

.method private getEvent()Ljava/lang/Runnable;
    .locals 2

    .prologue
    .line 906
    monitor-enter p0

    .line 907
    :try_start_0
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mEventQueue:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 908
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mEventQueue:Ljava/util/ArrayList;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Runnable;

    monitor-exit p0

    .line 912
    :goto_0
    return-object v0

    .line 906
    :cond_0
    monitor-exit p0

    .line 912
    const/4 v0, 0x0

    goto :goto_0

    .line 906
    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method private guardedRun()V
    .locals 18
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .prologue
    .line 603
    new-instance v2, Lcom/mediatek/ngin3d/android/GLWallpaperService$EglHelper;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->this$0:Lcom/mediatek/ngin3d/android/GLWallpaperService;

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mEGLConfigChooser:Lcom/mediatek/ngin3d/android/EGLConfigChooser;

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mEGLContextFactory:Lcom/mediatek/ngin3d/android/GLWallpaperService$EGLContextFactory;

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mEGLWindowSurfaceFactory:Lcom/mediatek/ngin3d/android/GLWallpaperService$EGLWindowSurfaceFactory;

    move-object/from16 v0, p0

    iget-object v7, v0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mGLWrapper:Lcom/mediatek/ngin3d/android/GLWallpaperService$GLWrapper;

    invoke-direct/range {v2 .. v7}, Lcom/mediatek/ngin3d/android/GLWallpaperService$EglHelper;-><init>(Lcom/mediatek/ngin3d/android/GLWallpaperService;Lcom/mediatek/ngin3d/android/EGLConfigChooser;Lcom/mediatek/ngin3d/android/GLWallpaperService$EGLContextFactory;Lcom/mediatek/ngin3d/android/GLWallpaperService$EGLWindowSurfaceFactory;Lcom/mediatek/ngin3d/android/GLWallpaperService$GLWrapper;)V

    move-object/from16 v0, p0

    iput-object v2, v0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mEglHelper:Lcom/mediatek/ngin3d/android/GLWallpaperService$EglHelper;

    .line 605
    const/4 v11, 0x0

    .line 606
    .local v11, "gl":Ljavax/microedition/khronos/opengles/GL10;
    const/16 v16, 0x1

    .line 607
    .local v16, "tellRendererSurfaceCreated":Z
    const/4 v15, 0x1

    .line 612
    .local v15, "tellRendererSurfaceChanged":Z
    :cond_0
    :goto_0
    :try_start_0
    invoke-direct/range {p0 .. p0}, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->isDone()Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    move-result v2

    if-eqz v2, :cond_1

    .line 751
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mGLThreadManager:Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread$GLThreadManager;

    monitor-enter v3

    .line 752
    :try_start_1
    invoke-direct/range {p0 .. p0}, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->stopEglLocked()V

    .line 753
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mEglHelper:Lcom/mediatek/ngin3d/android/GLWallpaperService$EglHelper;

    invoke-virtual {v2}, Lcom/mediatek/ngin3d/android/GLWallpaperService$EglHelper;->finish()V

    .line 751
    monitor-exit v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_6

    .line 756
    :goto_1
    return-void

    .line 616
    :cond_1
    const/16 v17, 0x0

    .line 617
    .local v17, "w":I
    const/4 v12, 0x0

    .line 618
    .local v12, "h":I
    const/4 v8, 0x0

    .line 619
    .local v8, "changed":Z
    const/4 v13, 0x0

    .line 620
    .local v13, "needStart":Z
    const/4 v10, 0x0

    .line 622
    .local v10, "eventsWaiting":Z
    :try_start_2
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mGLThreadManager:Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread$GLThreadManager;

    monitor-enter v3
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_4

    .line 627
    :goto_2
    :try_start_3
    move-object/from16 v0, p0

    iget-boolean v2, v0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mPaused:Z

    move-object/from16 v0, p0

    iget-boolean v4, v0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mRequestPaused:Z

    if-eq v2, v4, :cond_2

    .line 628
    move-object/from16 v0, p0

    iget-boolean v2, v0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mRequestPaused:Z

    move-object/from16 v0, p0

    iput-boolean v2, v0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mPaused:Z

    .line 629
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mGLThreadManager:Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread$GLThreadManager;

    invoke-virtual {v2}, Ljava/lang/Object;->notifyAll()V

    .line 631
    const-string v2, "GLThread"

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "mPaused is now "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object/from16 v0, p0

    iget-boolean v5, v0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mPaused:Z

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " tid="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual/range {p0 .. p0}, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->getId()J

    move-result-wide v6

    invoke-virtual {v4, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 635
    :cond_2
    move-object/from16 v0, p0

    iget-boolean v2, v0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mHasSurface:Z

    if-eqz v2, :cond_4

    move-object/from16 v0, p0

    iget-boolean v2, v0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mPaused:Z

    if-nez v2, :cond_4

    .line 636
    move-object/from16 v0, p0

    iget-boolean v2, v0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mHaveEgl:Z

    if-nez v2, :cond_3

    .line 637
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mGLThreadManager:Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread$GLThreadManager;

    move-object/from16 v0, p0

    invoke-virtual {v2, v0}, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread$GLThreadManager;->tryAcquireEglSurface(Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 638
    const/4 v2, 0x1

    move-object/from16 v0, p0

    iput-boolean v2, v0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mHaveEgl:Z

    .line 639
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mEglHelper:Lcom/mediatek/ngin3d/android/GLWallpaperService$EglHelper;

    invoke-virtual {v2}, Lcom/mediatek/ngin3d/android/GLWallpaperService$EglHelper;->start()V

    .line 640
    const/4 v2, 0x1

    move-object/from16 v0, p0

    iput-boolean v2, v0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mRequestRender:Z

    .line 641
    const/4 v13, 0x1

    .line 657
    :cond_3
    :goto_3
    move-object/from16 v0, p0

    iget-boolean v2, v0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mDone:Z

    if-eqz v2, :cond_5

    .line 658
    monitor-exit v3
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 751
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mGLThreadManager:Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread$GLThreadManager;

    monitor-enter v3

    .line 752
    :try_start_4
    invoke-direct/range {p0 .. p0}, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->stopEglLocked()V

    .line 753
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mEglHelper:Lcom/mediatek/ngin3d/android/GLWallpaperService$EglHelper;

    invoke-virtual {v2}, Lcom/mediatek/ngin3d/android/GLWallpaperService$EglHelper;->finish()V

    .line 751
    monitor-exit v3

    goto/16 :goto_1

    :catchall_0
    move-exception v2

    monitor-exit v3
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    throw v2

    .line 645
    :cond_4
    :try_start_5
    move-object/from16 v0, p0

    iget-boolean v2, v0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mWaitingForSurface:Z

    if-nez v2, :cond_3

    .line 646
    invoke-direct/range {p0 .. p0}, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->stopEglLocked()V

    .line 647
    const/4 v2, 0x1

    move-object/from16 v0, p0

    iput-boolean v2, v0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mWaitingForSurface:Z

    .line 648
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mGLThreadManager:Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread$GLThreadManager;

    invoke-virtual {v2}, Ljava/lang/Object;->notifyAll()V

    goto :goto_3

    .line 622
    :catchall_1
    move-exception v2

    monitor-exit v3
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    :try_start_6
    throw v2
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_0
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    .line 743
    .end local v8    # "changed":Z
    .end local v10    # "eventsWaiting":Z
    .end local v12    # "h":I
    .end local v13    # "needStart":Z
    .end local v17    # "w":I
    :catch_0
    move-exception v9

    .line 745
    .local v9, "e":Ljava/lang/Exception;
    :try_start_7
    const-string v2, "GLThread"

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "GLException:"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 746
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Thread;->interrupt()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    .line 751
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mGLThreadManager:Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread$GLThreadManager;

    monitor-enter v3

    .line 752
    :try_start_8
    invoke-direct/range {p0 .. p0}, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->stopEglLocked()V

    .line 753
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mEglHelper:Lcom/mediatek/ngin3d/android/GLWallpaperService$EglHelper;

    invoke-virtual {v2}, Lcom/mediatek/ngin3d/android/GLWallpaperService$EglHelper;->finish()V

    .line 751
    monitor-exit v3

    goto/16 :goto_1

    :catchall_2
    move-exception v2

    monitor-exit v3
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    throw v2

    .line 661
    .end local v9    # "e":Ljava/lang/Exception;
    .restart local v8    # "changed":Z
    .restart local v10    # "eventsWaiting":Z
    .restart local v12    # "h":I
    .restart local v13    # "needStart":Z
    .restart local v17    # "w":I
    :cond_5
    :try_start_9
    move-object/from16 v0, p0

    iget-boolean v2, v0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mEventsWaiting:Z

    if-eqz v2, :cond_8

    .line 662
    const/4 v10, 0x1

    .line 663
    const/4 v2, 0x0

    move-object/from16 v0, p0

    iput-boolean v2, v0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mEventsWaiting:Z

    .line 622
    :cond_6
    :goto_4
    monitor-exit v3
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_1

    .line 705
    if-eqz v10, :cond_b

    .line 707
    :cond_7
    :try_start_a
    invoke-direct/range {p0 .. p0}, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->getEvent()Ljava/lang/Runnable;

    move-result-object v14

    .local v14, "r":Ljava/lang/Runnable;
    if-eqz v14, :cond_0

    .line 708
    invoke-interface {v14}, Ljava/lang/Runnable;->run()V

    .line 709
    invoke-direct/range {p0 .. p0}, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->isDone()Z
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_0
    .catchall {:try_start_a .. :try_end_a} :catchall_4

    move-result v2

    if-eqz v2, :cond_7

    .line 751
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mGLThreadManager:Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread$GLThreadManager;

    monitor-enter v3

    .line 752
    :try_start_b
    invoke-direct/range {p0 .. p0}, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->stopEglLocked()V

    .line 753
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mEglHelper:Lcom/mediatek/ngin3d/android/GLWallpaperService$EglHelper;

    invoke-virtual {v2}, Lcom/mediatek/ngin3d/android/GLWallpaperService$EglHelper;->finish()V

    .line 751
    monitor-exit v3

    goto/16 :goto_1

    :catchall_3
    move-exception v2

    monitor-exit v3
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_3

    throw v2

    .line 667
    .end local v14    # "r":Ljava/lang/Runnable;
    :cond_8
    :try_start_c
    move-object/from16 v0, p0

    iget-boolean v2, v0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mPaused:Z

    if-nez v2, :cond_a

    move-object/from16 v0, p0

    iget-boolean v2, v0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mHasSurface:Z

    if-eqz v2, :cond_a

    move-object/from16 v0, p0

    iget-boolean v2, v0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mHaveEgl:Z

    if-eqz v2, :cond_a

    move-object/from16 v0, p0

    iget v2, v0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mWidth:I

    if-lez v2, :cond_a

    move-object/from16 v0, p0

    iget v2, v0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mHeight:I

    if-lez v2, :cond_a

    .line 668
    move-object/from16 v0, p0

    iget-boolean v2, v0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mRequestRender:Z

    if-nez v2, :cond_9

    move-object/from16 v0, p0

    iget v2, v0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mRenderMode:I

    const/4 v4, 0x1

    if-ne v2, v4, :cond_a

    .line 669
    :cond_9
    move-object/from16 v0, p0

    iget-boolean v8, v0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mSizeChanged:Z

    .line 670
    move-object/from16 v0, p0

    iget v0, v0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mWidth:I

    move/from16 v17, v0

    .line 671
    move-object/from16 v0, p0

    iget v12, v0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mHeight:I

    .line 672
    const/4 v2, 0x0

    move-object/from16 v0, p0

    iput-boolean v2, v0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mSizeChanged:Z

    .line 673
    const/4 v2, 0x0

    move-object/from16 v0, p0

    iput-boolean v2, v0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mRequestRender:Z

    .line 674
    move-object/from16 v0, p0

    iget-boolean v2, v0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mHasSurface:Z

    if-eqz v2, :cond_6

    move-object/from16 v0, p0

    iget-boolean v2, v0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mWaitingForSurface:Z

    if-eqz v2, :cond_6

    .line 675
    const/4 v8, 0x1

    .line 676
    const/4 v2, 0x0

    move-object/from16 v0, p0

    iput-boolean v2, v0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mWaitingForSurface:Z

    .line 677
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mGLThreadManager:Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread$GLThreadManager;

    invoke-virtual {v2}, Ljava/lang/Object;->notifyAll()V

    goto/16 :goto_4

    .line 686
    :cond_a
    const-string v2, "GLThread"

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "waiting tid="

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual/range {p0 .. p0}, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->getId()J

    move-result-wide v6

    invoke-virtual {v4, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 689
    const-string v5, " mHaveEgl: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    move-object/from16 v0, p0

    iget-boolean v5, v0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mHaveEgl:Z

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 690
    const-string v5, " mPaused: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    move-object/from16 v0, p0

    iget-boolean v5, v0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mPaused:Z

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 691
    const-string v5, " mHasSurface: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    move-object/from16 v0, p0

    iget-boolean v5, v0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mHasSurface:Z

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 692
    const-string v5, " mWaitingForSurface: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    move-object/from16 v0, p0

    iget-boolean v5, v0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mWaitingForSurface:Z

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 693
    const-string v5, " mWidth: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    move-object/from16 v0, p0

    iget v5, v0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mWidth:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 694
    const-string v5, " mHeight: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    move-object/from16 v0, p0

    iget v5, v0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mHeight:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 695
    const-string v5, " mRequestRender: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    move-object/from16 v0, p0

    iget-boolean v5, v0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mRequestRender:Z

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 696
    const-string v5, " mRenderMode: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    move-object/from16 v0, p0

    iget v5, v0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mRenderMode:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 686
    invoke-static {v2, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 698
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mGLThreadManager:Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread$GLThreadManager;

    invoke-virtual {v2}, Ljava/lang/Object;->wait()V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_1

    goto/16 :goto_2

    .line 717
    :cond_b
    if-eqz v13, :cond_c

    .line 718
    const/16 v16, 0x1

    .line 719
    const/4 v8, 0x1

    .line 721
    :cond_c
    if-eqz v8, :cond_d

    .line 722
    :try_start_d
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mEglHelper:Lcom/mediatek/ngin3d/android/GLWallpaperService$EglHelper;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mHolder:Landroid/view/SurfaceHolder;

    invoke-virtual {v2, v3}, Lcom/mediatek/ngin3d/android/GLWallpaperService$EglHelper;->createSurface(Landroid/view/SurfaceHolder;)Ljavax/microedition/khronos/opengles/GL;

    move-result-object v2

    move-object v0, v2

    check-cast v0, Ljavax/microedition/khronos/opengles/GL10;

    move-object v11, v0

    .line 723
    const/4 v15, 0x1

    .line 725
    :cond_d
    if-eqz v16, :cond_e

    .line 726
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mRenderer:Lcom/mediatek/ngin3d/android/GLWallpaperService$Renderer;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mEglHelper:Lcom/mediatek/ngin3d/android/GLWallpaperService$EglHelper;

    iget-object v3, v3, Lcom/mediatek/ngin3d/android/GLWallpaperService$EglHelper;->mEglConfig:Ljavax/microedition/khronos/egl/EGLConfig;

    invoke-interface {v2, v11, v3}, Lcom/mediatek/ngin3d/android/GLWallpaperService$Renderer;->onSurfaceCreated(Ljavax/microedition/khronos/opengles/GL10;Ljavax/microedition/khronos/egl/EGLConfig;)V

    .line 727
    const/16 v16, 0x0

    .line 729
    :cond_e
    if-eqz v15, :cond_f

    .line 730
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mRenderer:Lcom/mediatek/ngin3d/android/GLWallpaperService$Renderer;

    move/from16 v0, v17

    invoke-interface {v2, v11, v0, v12}, Lcom/mediatek/ngin3d/android/GLWallpaperService$Renderer;->onSurfaceChanged(Ljavax/microedition/khronos/opengles/GL10;II)V

    .line 731
    const/4 v15, 0x0

    .line 733
    :cond_f
    if-lez v17, :cond_0

    if-lez v12, :cond_0

    .line 735
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mRenderer:Lcom/mediatek/ngin3d/android/GLWallpaperService$Renderer;

    invoke-interface {v2, v11}, Lcom/mediatek/ngin3d/android/GLWallpaperService$Renderer;->onDrawFrame(Ljavax/microedition/khronos/opengles/GL10;)V

    .line 740
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mEglHelper:Lcom/mediatek/ngin3d/android/GLWallpaperService$EglHelper;

    invoke-virtual {v2}, Lcom/mediatek/ngin3d/android/GLWallpaperService$EglHelper;->swap()Z
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_d} :catch_0
    .catchall {:try_start_d .. :try_end_d} :catchall_4

    goto/16 :goto_0

    .line 747
    .end local v8    # "changed":Z
    .end local v10    # "eventsWaiting":Z
    .end local v12    # "h":I
    .end local v13    # "needStart":Z
    .end local v17    # "w":I
    :catchall_4
    move-exception v2

    .line 751
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mGLThreadManager:Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread$GLThreadManager;

    monitor-enter v3

    .line 752
    :try_start_e
    invoke-direct/range {p0 .. p0}, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->stopEglLocked()V

    .line 753
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mEglHelper:Lcom/mediatek/ngin3d/android/GLWallpaperService$EglHelper;

    invoke-virtual {v4}, Lcom/mediatek/ngin3d/android/GLWallpaperService$EglHelper;->finish()V

    .line 751
    monitor-exit v3
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_5

    .line 755
    throw v2

    .line 751
    :catchall_5
    move-exception v2

    :try_start_f
    monitor-exit v3
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_5

    throw v2

    :catchall_6
    move-exception v2

    :try_start_10
    monitor-exit v3
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_6

    throw v2
.end method

.method private isDone()Z
    .locals 2

    .prologue
    .line 759
    iget-object v1, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mGLThreadManager:Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread$GLThreadManager;

    monitor-enter v1

    .line 760
    :try_start_0
    iget-boolean v0, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mDone:Z

    monitor-exit v1

    return v0

    .line 759
    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method private stopEglLocked()V
    .locals 4

    .prologue
    .line 593
    const-string v0, "GLThread"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "stopEglLocked() tid="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->getId()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 595
    iget-boolean v0, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mHaveEgl:Z

    if-eqz v0, :cond_0

    .line 596
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mHaveEgl:Z

    .line 597
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mEglHelper:Lcom/mediatek/ngin3d/android/GLWallpaperService$EglHelper;

    invoke-virtual {v0}, Lcom/mediatek/ngin3d/android/GLWallpaperService$EglHelper;->destroySurface()V

    .line 598
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mGLThreadManager:Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread$GLThreadManager;

    invoke-virtual {v0, p0}, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread$GLThreadManager;->releaseEglSurface(Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;)V

    .line 600
    :cond_0
    return-void
.end method


# virtual methods
.method public getRenderMode()I
    .locals 2

    .prologue
    .line 777
    iget-object v1, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mGLThreadManager:Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread$GLThreadManager;

    monitor-enter v1

    .line 778
    :try_start_0
    iget v0, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mRenderMode:I

    monitor-exit v1

    return v0

    .line 777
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
    .line 818
    iget-object v2, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mGLThreadManager:Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread$GLThreadManager;

    monitor-enter v2

    .line 820
    :try_start_0
    const-string v1, "GLThread"

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "onPause tid="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->getId()J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 822
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mRequestPaused:Z

    .line 823
    iget-object v1, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mGLThreadManager:Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread$GLThreadManager;

    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V

    .line 824
    :goto_0
    iget-boolean v1, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mDone:Z

    if-nez v1, :cond_0

    iget-boolean v1, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mPaused:Z

    if-eqz v1, :cond_1

    .line 818
    :cond_0
    monitor-exit v2

    .line 836
    return-void

    .line 826
    :cond_1
    const-string v1, "Main thread"

    const-string v3, "onPause waiting for mPaused."

    invoke-static {v1, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 829
    :try_start_1
    iget-object v1, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mGLThreadManager:Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread$GLThreadManager;

    invoke-virtual {v1}, Ljava/lang/Object;->wait()V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 830
    :catch_0
    move-exception v0

    .line 831
    .local v0, "ex":Ljava/lang/InterruptedException;
    :try_start_2
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Thread;->interrupt()V

    goto :goto_0

    .line 818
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
    .line 839
    iget-object v2, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mGLThreadManager:Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread$GLThreadManager;

    monitor-enter v2

    .line 841
    :try_start_0
    const-string v1, "GLThread"

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "onResume tid="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->getId()J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 843
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mRequestPaused:Z

    .line 844
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mRequestRender:Z

    .line 846
    iget-object v1, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mGLThreadManager:Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread$GLThreadManager;

    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V

    .line 848
    :goto_0
    iget-boolean v1, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mDone:Z

    if-nez v1, :cond_0

    iget-boolean v1, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mPaused:Z

    if-eqz v1, :cond_0

    iget-boolean v1, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mHasSurface:Z

    if-nez v1, :cond_1

    .line 839
    :cond_0
    monitor-exit v2

    .line 859
    return-void

    .line 850
    :cond_1
    const-string v1, "Main thread"

    const-string v3, "onResume waiting for !mPaused."

    invoke-static {v1, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 853
    :try_start_1
    iget-object v1, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mGLThreadManager:Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread$GLThreadManager;

    invoke-virtual {v1}, Ljava/lang/Object;->wait()V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 854
    :catch_0
    move-exception v0

    .line 855
    .local v0, "ex":Ljava/lang/InterruptedException;
    :try_start_2
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Thread;->interrupt()V

    goto :goto_0

    .line 839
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
    .line 862
    iget-object v1, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mGLThreadManager:Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread$GLThreadManager;

    monitor-enter v1

    .line 864
    :try_start_0
    const-string v0, "GLThread"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "onWindowResize tid="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->getId()J

    move-result-wide v4

    invoke-virtual {v2, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 866
    iput p1, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mWidth:I

    .line 867
    iput p2, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mHeight:I

    .line 868
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mSizeChanged:Z

    .line 869
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mGLThreadManager:Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread$GLThreadManager;

    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    .line 862
    monitor-exit v1

    .line 871
    return-void

    .line 862
    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public queueEvent(Ljava/lang/Runnable;)V
    .locals 2
    .param p1, "r"    # Ljava/lang/Runnable;

    .prologue
    .line 896
    monitor-enter p0

    .line 897
    :try_start_0
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mEventQueue:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 898
    iget-object v1, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mGLThreadManager:Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread$GLThreadManager;

    monitor-enter v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 899
    const/4 v0, 0x1

    :try_start_1
    iput-boolean v0, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mEventsWaiting:Z

    .line 900
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mGLThreadManager:Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread$GLThreadManager;

    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    .line 898
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 896
    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 903
    return-void

    .line 898
    :catchall_0
    move-exception v0

    :try_start_3
    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw v0

    .line 896
    :catchall_1
    move-exception v0

    monitor-exit p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    throw v0
.end method

.method public requestExitAndWait()V
    .locals 6

    .prologue
    .line 875
    const-string v1, "GLThread"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "requestExitAndWait tid="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->getId()J

    move-result-wide v4

    invoke-virtual {v2, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 879
    iget-object v2, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mGLThreadManager:Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread$GLThreadManager;

    monitor-enter v2

    .line 880
    const/4 v1, 0x1

    :try_start_0
    iput-boolean v1, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mDone:Z

    .line 881
    iget-object v1, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mGLThreadManager:Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread$GLThreadManager;

    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V

    .line 879
    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 884
    :try_start_1
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->join()V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0

    .line 888
    :goto_0
    return-void

    .line 879
    :catchall_0
    move-exception v1

    :try_start_2
    monitor-exit v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1

    .line 885
    :catch_0
    move-exception v0

    .line 886
    .local v0, "ex":Ljava/lang/InterruptedException;
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Thread;->interrupt()V

    goto :goto_0
.end method

.method public requestRender()V
    .locals 2

    .prologue
    .line 783
    iget-object v1, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mGLThreadManager:Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread$GLThreadManager;

    monitor-enter v1

    .line 784
    const/4 v0, 0x1

    :try_start_0
    iput-boolean v0, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mRequestRender:Z

    .line 785
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mGLThreadManager:Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread$GLThreadManager;

    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    .line 783
    monitor-exit v1

    .line 787
    return-void

    .line 783
    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public run()V
    .locals 6

    .prologue
    .line 571
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "GLThread "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->getId()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->setName(Ljava/lang/String;)V

    .line 573
    const-string v1, "GLThread"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "starting tid="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->getId()J

    move-result-wide v4

    invoke-virtual {v2, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 578
    const-wide/16 v2, 0x3e8

    :try_start_0
    invoke-static {v2, v3}, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->sleep(J)V

    .line 579
    invoke-direct {p0}, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->guardedRun()V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 584
    iget-object v1, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mGLThreadManager:Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread$GLThreadManager;

    invoke-virtual {v1, p0}, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread$GLThreadManager;->threadExiting(Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;)V

    .line 586
    :goto_0
    return-void

    .line 580
    :catch_0
    move-exception v0

    .line 582
    .local v0, "e":Ljava/lang/InterruptedException;
    :try_start_1
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 584
    iget-object v1, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mGLThreadManager:Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread$GLThreadManager;

    invoke-virtual {v1, p0}, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread$GLThreadManager;->threadExiting(Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;)V

    goto :goto_0

    .line 583
    .end local v0    # "e":Ljava/lang/InterruptedException;
    :catchall_0
    move-exception v1

    .line 584
    iget-object v2, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mGLThreadManager:Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread$GLThreadManager;

    invoke-virtual {v2, p0}, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread$GLThreadManager;->threadExiting(Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;)V

    .line 585
    throw v1
.end method

.method public setRenderMode(I)V
    .locals 2
    .param p1, "renderMode"    # I

    .prologue
    const/4 v0, 0x1

    .line 765
    if-ltz p1, :cond_0

    if-le p1, v0, :cond_1

    .line 766
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "renderMode"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 768
    :cond_1
    iget-object v1, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mGLThreadManager:Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread$GLThreadManager;

    monitor-enter v1

    .line 769
    :try_start_0
    iput p1, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mRenderMode:I

    .line 770
    if-ne p1, v0, :cond_2

    .line 771
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mGLThreadManager:Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread$GLThreadManager;

    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    .line 768
    :cond_2
    monitor-exit v1

    .line 774
    return-void

    .line 768
    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public surfaceCreated(Landroid/view/SurfaceHolder;)V
    .locals 6
    .param p1, "holder"    # Landroid/view/SurfaceHolder;

    .prologue
    .line 790
    iput-object p1, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mHolder:Landroid/view/SurfaceHolder;

    .line 791
    iget-object v1, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mGLThreadManager:Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread$GLThreadManager;

    monitor-enter v1

    .line 793
    :try_start_0
    const-string v0, "GLThread"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "surfaceCreated tid="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->getId()J

    move-result-wide v4

    invoke-virtual {v2, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 795
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mHasSurface:Z

    .line 796
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mGLThreadManager:Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread$GLThreadManager;

    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    .line 791
    monitor-exit v1

    .line 798
    return-void

    .line 791
    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public surfaceDestroyed()V
    .locals 6

    .prologue
    .line 801
    iget-object v2, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mGLThreadManager:Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread$GLThreadManager;

    monitor-enter v2

    .line 803
    :try_start_0
    const-string v1, "GLThread"

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "surfaceDestroyed tid="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->getId()J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 805
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mHasSurface:Z

    .line 806
    iget-object v1, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mGLThreadManager:Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread$GLThreadManager;

    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V

    .line 807
    :goto_0
    iget-boolean v1, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mWaitingForSurface:Z

    if-nez v1, :cond_0

    invoke-virtual {p0}, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->isAlive()Z

    move-result v1

    if-eqz v1, :cond_0

    iget-boolean v1, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mDone:Z

    if-eqz v1, :cond_1

    .line 801
    :cond_0
    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 815
    return-void

    .line 809
    :cond_1
    :try_start_1
    iget-object v1, p0, Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread;->mGLThreadManager:Lcom/mediatek/ngin3d/android/GLWallpaperService$GLThread$GLThreadManager;

    invoke-virtual {v1}, Ljava/lang/Object;->wait()V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 810
    :catch_0
    move-exception v0

    .line 811
    .local v0, "e":Ljava/lang/InterruptedException;
    :try_start_2
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Thread;->interrupt()V

    goto :goto_0

    .line 801
    .end local v0    # "e":Ljava/lang/InterruptedException;
    :catchall_0
    move-exception v1

    monitor-exit v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1
.end method
