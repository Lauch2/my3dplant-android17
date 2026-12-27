.class Lcom/mediatek/ngin3d/VideoPlayer;
.super Ljava/lang/Object;
.source "VideoPlayer.java"


# static fields
.field private static final CLEAR_MOTION_DISABLE:I = 0x1

.field private static final CLEAR_MOTION_KEY:I = 0x6a4

.field private static final ENABLE_FPS_DUMP:Z = true

.field public static final INVALID_SEGMENT_ID:I = -0x1

.field private static final INVALID_VOLUME:I = -0x1

.field public static final REPLAY_SEGMENT_ID:I = -0x2

.field private static final STATE_ERROR:I = -0x1

.field private static final STATE_IDLE:I = 0x0

.field private static final STATE_PAUSED:I = 0x4

.field private static final STATE_PLAYBACK_COMPLETED:I = 0x5

.field private static final STATE_PLAYING:I = 0x3

.field private static final STATE_PREPARED:I = 0x2

.field private static final STATE_PREPARING:I = 0x1

.field private static final TAG:Ljava/lang/String; = "Ngin3d.VideoPlayer"


# instance fields
.field private final mCompletionListener:Landroid/media/MediaPlayer$OnCompletionListener;

.field mCtx:Landroid/content/Context;

.field private mCurrentState:I

.field private mDuration:I

.field private mEnableLooping:Z

.field private mEnableMusicPause:Z

.field private final mErrorListener:Landroid/media/MediaPlayer$OnErrorListener;

.field private mFPS:D

.field private mFrameCount:I

.field private mFrameCountingStart:J

.field private mIntentState:I

.field private mIsFirstFrameAndPause:Z

.field private final mIsNewFrameArrival:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private mLeftVolume:F

.field private mLoopEndMs:I

.field private mLoopHandler:Landroid/os/Handler;

.field private mLoopRunner:Ljava/lang/Runnable;

.field private mLoopStartMs:I

.field private mOnCompletionListener:Landroid/media/MediaPlayer$OnCompletionListener;

.field private mOnErrorListener:Landroid/media/MediaPlayer$OnErrorListener;

.field private mOnPreparedListener:Landroid/media/MediaPlayer$OnPreparedListener;

.field private mPlayer:Landroid/media/MediaPlayer;

.field private final mPreparedListener:Landroid/media/MediaPlayer$OnPreparedListener;

.field private mRightVolume:F

.field private mSegmentId:I

.field private final mSizeChangedListener:Landroid/media/MediaPlayer$OnVideoSizeChangedListener;

.field private mSurface:Landroid/view/Surface;

.field private mSurfaceTexture:Landroid/graphics/SurfaceTexture;

.field private mTotalFrameCount:I

.field private final mUri:Landroid/net/Uri;

.field private mVideoHeight:I

.field private mVideoWidth:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/net/Uri;)V
    .locals 3
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "uri"    # Landroid/net/Uri;

    .prologue
    const/high16 v2, -0x40800000    # -1.0f

    const/4 v1, 0x0

    .line 177
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 73
    const/4 v0, -0x1

    iput v0, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mSegmentId:I

    .line 79
    iput v1, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mCurrentState:I

    .line 80
    iput v1, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mIntentState:I

    .line 85
    iput v2, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mLeftVolume:F

    .line 86
    iput v2, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mRightVolume:F

    .line 92
    new-instance v0, Lcom/mediatek/ngin3d/VideoPlayer$1;

    invoke-direct {v0, p0}, Lcom/mediatek/ngin3d/VideoPlayer$1;-><init>(Lcom/mediatek/ngin3d/VideoPlayer;)V

    iput-object v0, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mPreparedListener:Landroid/media/MediaPlayer$OnPreparedListener;

    .line 119
    new-instance v0, Lcom/mediatek/ngin3d/VideoPlayer$2;

    invoke-direct {v0, p0}, Lcom/mediatek/ngin3d/VideoPlayer$2;-><init>(Lcom/mediatek/ngin3d/VideoPlayer;)V

    iput-object v0, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mCompletionListener:Landroid/media/MediaPlayer$OnCompletionListener;

    .line 126
    new-instance v0, Lcom/mediatek/ngin3d/VideoPlayer$3;

    invoke-direct {v0, p0}, Lcom/mediatek/ngin3d/VideoPlayer$3;-><init>(Lcom/mediatek/ngin3d/VideoPlayer;)V

    iput-object v0, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mSizeChangedListener:Landroid/media/MediaPlayer$OnVideoSizeChangedListener;

    .line 138
    new-instance v0, Lcom/mediatek/ngin3d/VideoPlayer$4;

    invoke-direct {v0, p0}, Lcom/mediatek/ngin3d/VideoPlayer$4;-><init>(Lcom/mediatek/ngin3d/VideoPlayer;)V

    iput-object v0, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mErrorListener:Landroid/media/MediaPlayer$OnErrorListener;

    .line 411
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mIsNewFrameArrival:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 437
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mIsFirstFrameAndPause:Z

    .line 178
    iput-object p1, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mCtx:Landroid/content/Context;

    .line 179
    iput-object p2, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mUri:Landroid/net/Uri;

    .line 180
    invoke-direct {p0}, Lcom/mediatek/ngin3d/VideoPlayer;->initializeView()V

    .line 181
    return-void
.end method

.method static synthetic access$0(Lcom/mediatek/ngin3d/VideoPlayer;I)V
    .locals 0

    .prologue
    .line 397
    invoke-direct {p0, p1}, Lcom/mediatek/ngin3d/VideoPlayer;->setCurrentState(I)V

    return-void
.end method

.method static synthetic access$1(Lcom/mediatek/ngin3d/VideoPlayer;Landroid/media/MediaPlayer;)Z
    .locals 1

    .prologue
    .line 375
    invoke-direct {p0, p1}, Lcom/mediatek/ngin3d/VideoPlayer;->notifyPreparedListener(Landroid/media/MediaPlayer;)Z

    move-result v0

    return v0
.end method

.method static synthetic access$10(Lcom/mediatek/ngin3d/VideoPlayer;Landroid/media/MediaPlayer;)Z
    .locals 1

    .prologue
    .line 367
    invoke-direct {p0, p1}, Lcom/mediatek/ngin3d/VideoPlayer;->notifyCompletionListener(Landroid/media/MediaPlayer;)Z

    move-result v0

    return v0
.end method

.method static synthetic access$11(Lcom/mediatek/ngin3d/VideoPlayer;Landroid/media/MediaPlayer;II)Z
    .locals 1

    .prologue
    .line 383
    invoke-direct {p0, p1, p2, p3}, Lcom/mediatek/ngin3d/VideoPlayer;->notifyErrorListener(Landroid/media/MediaPlayer;II)Z

    move-result v0

    return v0
.end method

.method static synthetic access$12(Lcom/mediatek/ngin3d/VideoPlayer;)I
    .locals 1

    .prologue
    .line 75
    iget v0, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mLoopStartMs:I

    return v0
.end method

.method static synthetic access$13(Lcom/mediatek/ngin3d/VideoPlayer;)I
    .locals 1

    .prologue
    .line 76
    iget v0, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mLoopEndMs:I

    return v0
.end method

.method static synthetic access$14(Lcom/mediatek/ngin3d/VideoPlayer;II)V
    .locals 0

    .prologue
    .line 297
    invoke-direct {p0, p1, p2}, Lcom/mediatek/ngin3d/VideoPlayer;->seekToAndStart(II)V

    return-void
.end method

.method static synthetic access$15(Lcom/mediatek/ngin3d/VideoPlayer;)Ljava/util/concurrent/atomic/AtomicBoolean;
    .locals 1

    .prologue
    .line 411
    iget-object v0, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mIsNewFrameArrival:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-object v0
.end method

.method static synthetic access$2(Lcom/mediatek/ngin3d/VideoPlayer;I)V
    .locals 0

    .prologue
    .line 77
    iput p1, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mVideoWidth:I

    return-void
.end method

.method static synthetic access$3(Lcom/mediatek/ngin3d/VideoPlayer;I)V
    .locals 0

    .prologue
    .line 78
    iput p1, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mVideoHeight:I

    return-void
.end method

.method static synthetic access$4(Lcom/mediatek/ngin3d/VideoPlayer;I)V
    .locals 0

    .prologue
    .line 74
    iput p1, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mDuration:I

    return-void
.end method

.method static synthetic access$5(Lcom/mediatek/ngin3d/VideoPlayer;)I
    .locals 1

    .prologue
    .line 77
    iget v0, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mVideoWidth:I

    return v0
.end method

.method static synthetic access$6(Lcom/mediatek/ngin3d/VideoPlayer;)I
    .locals 1

    .prologue
    .line 78
    iget v0, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mVideoHeight:I

    return v0
.end method

.method static synthetic access$7(Lcom/mediatek/ngin3d/VideoPlayer;)I
    .locals 1

    .prologue
    .line 80
    iget v0, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mIntentState:I

    return v0
.end method

.method static synthetic access$8(Lcom/mediatek/ngin3d/VideoPlayer;)I
    .locals 1

    .prologue
    .line 73
    iget v0, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mSegmentId:I

    return v0
.end method

.method static synthetic access$9(Lcom/mediatek/ngin3d/VideoPlayer;I)V
    .locals 0

    .prologue
    .line 405
    invoke-direct {p0, p1}, Lcom/mediatek/ngin3d/VideoPlayer;->setAllState(I)V

    return-void
.end method

.method private initializeView()V
    .locals 1

    .prologue
    const/4 v0, 0x0

    .line 207
    iput v0, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mVideoWidth:I

    .line 208
    iput v0, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mVideoHeight:I

    .line 209
    invoke-direct {p0, v0}, Lcom/mediatek/ngin3d/VideoPlayer;->setAllState(I)V

    .line 210
    return-void
.end method

.method private isFirstFrameAndPause()Z
    .locals 2

    .prologue
    .line 440
    iget-boolean v0, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mIsFirstFrameAndPause:Z

    .line 441
    .local v0, "isPause":Z
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mIsFirstFrameAndPause:Z

    .line 442
    return v0
.end method

.method private isPlayable()Z
    .locals 3

    .prologue
    const/4 v0, 0x1

    .line 349
    iget-object v1, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mPlayer:Landroid/media/MediaPlayer;

    if-eqz v1, :cond_0

    .line 350
    iget v1, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mCurrentState:I

    const/4 v2, -0x1

    if-eq v1, v2, :cond_0

    .line 351
    iget v1, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mCurrentState:I

    if-eqz v1, :cond_0

    .line 352
    iget v1, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mCurrentState:I

    if-eq v1, v0, :cond_0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    .line 349
    goto :goto_0
.end method

.method private isValidPeriod(II)Z
    .locals 1
    .param p1, "startMs"    # I
    .param p2, "endMs"    # I

    .prologue
    .line 285
    if-gt p1, p2, :cond_0

    if-ltz p1, :cond_0

    iget v0, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mDuration:I

    if-gt p1, v0, :cond_0

    if-ltz p2, :cond_0

    iget v0, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mDuration:I

    if-gt p2, v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private notifyCompletionListener(Landroid/media/MediaPlayer;)Z
    .locals 1
    .param p1, "mediaplayer"    # Landroid/media/MediaPlayer;

    .prologue
    .line 368
    iget-object v0, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mOnCompletionListener:Landroid/media/MediaPlayer$OnCompletionListener;

    if-eqz v0, :cond_0

    .line 369
    iget-object v0, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mOnCompletionListener:Landroid/media/MediaPlayer$OnCompletionListener;

    invoke-interface {v0, p1}, Landroid/media/MediaPlayer$OnCompletionListener;->onCompletion(Landroid/media/MediaPlayer;)V

    .line 370
    const/4 v0, 0x1

    .line 372
    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private notifyErrorListener(Landroid/media/MediaPlayer;II)Z
    .locals 1
    .param p1, "mediaplayer"    # Landroid/media/MediaPlayer;
    .param p2, "frameworkErr"    # I
    .param p3, "implErr"    # I

    .prologue
    .line 384
    iget-object v0, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mOnErrorListener:Landroid/media/MediaPlayer$OnErrorListener;

    if-eqz v0, :cond_0

    .line 385
    iget-object v0, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mOnErrorListener:Landroid/media/MediaPlayer$OnErrorListener;

    invoke-interface {v0, p1, p2, p3}, Landroid/media/MediaPlayer$OnErrorListener;->onError(Landroid/media/MediaPlayer;II)Z

    .line 386
    const/4 v0, 0x1

    .line 388
    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private notifyPreparedListener(Landroid/media/MediaPlayer;)Z
    .locals 1
    .param p1, "mediaplayer"    # Landroid/media/MediaPlayer;

    .prologue
    .line 376
    iget-object v0, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mOnPreparedListener:Landroid/media/MediaPlayer$OnPreparedListener;

    if-eqz v0, :cond_0

    .line 377
    iget-object v0, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mOnPreparedListener:Landroid/media/MediaPlayer$OnPreparedListener;

    invoke-interface {v0, p1}, Landroid/media/MediaPlayer$OnPreparedListener;->onPrepared(Landroid/media/MediaPlayer;)V

    .line 378
    const/4 v0, 0x1

    .line 380
    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private onSurfaceTextureUpdated(Landroid/graphics/SurfaceTexture;)V
    .locals 6
    .param p1, "surfaceTexture"    # Landroid/graphics/SurfaceTexture;

    .prologue
    .line 157
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    .line 158
    .local v0, "now":J
    iget-wide v2, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mFrameCountingStart:J

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-nez v2, :cond_1

    .line 159
    iput-wide v0, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mFrameCountingStart:J

    .line 166
    :cond_0
    :goto_0
    iget v2, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mFrameCount:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mFrameCount:I

    .line 167
    iget v2, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mTotalFrameCount:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mTotalFrameCount:I

    .line 169
    return-void

    .line 160
    :cond_1
    iget-wide v2, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mFrameCountingStart:J

    sub-long v2, v0, v2

    const-wide/32 v4, 0x3b9aca00

    cmp-long v2, v2, v4

    if-lez v2, :cond_0

    .line 161
    iget v2, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mFrameCount:I

    int-to-double v2, v2

    const-wide v4, 0x41cdcd6500000000L    # 1.0E9

    mul-double/2addr v2, v4

    iget-wide v4, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mFrameCountingStart:J

    sub-long v4, v0, v4

    long-to-double v4, v4

    div-double/2addr v2, v4

    iput-wide v2, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mFPS:D

    .line 162
    const-string v2, "Ngin3d.VideoPlayer"

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "fps: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v4, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mFPS:D

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 163
    iput-wide v0, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mFrameCountingStart:J

    .line 164
    const/4 v2, 0x0

    iput v2, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mFrameCount:I

    goto :goto_0
.end method

.method private openVideo()V
    .locals 7

    .prologue
    const/4 v6, -0x1

    const/4 v5, 0x1

    const/4 v4, 0x0

    .line 213
    iget-object v1, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mUri:Landroid/net/Uri;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mSurface:Landroid/view/Surface;

    if-nez v1, :cond_1

    .line 244
    :cond_0
    :goto_0
    return-void

    .line 217
    :cond_1
    iget-boolean v1, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mEnableMusicPause:Z

    if-eqz v1, :cond_2

    .line 218
    invoke-direct {p0}, Lcom/mediatek/ngin3d/VideoPlayer;->sendMusicPauseRequest()V

    .line 221
    :cond_2
    invoke-virtual {p0, v4}, Lcom/mediatek/ngin3d/VideoPlayer;->release(Z)V

    .line 223
    :try_start_0
    new-instance v1, Landroid/media/MediaPlayer;

    invoke-direct {v1}, Landroid/media/MediaPlayer;-><init>()V

    iput-object v1, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mPlayer:Landroid/media/MediaPlayer;

    .line 224
    iget-object v1, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mPlayer:Landroid/media/MediaPlayer;

    iget-object v2, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mPreparedListener:Landroid/media/MediaPlayer$OnPreparedListener;

    invoke-virtual {v1, v2}, Landroid/media/MediaPlayer;->setOnPreparedListener(Landroid/media/MediaPlayer$OnPreparedListener;)V

    .line 225
    iget-object v1, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mPlayer:Landroid/media/MediaPlayer;

    iget-object v2, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mSizeChangedListener:Landroid/media/MediaPlayer$OnVideoSizeChangedListener;

    invoke-virtual {v1, v2}, Landroid/media/MediaPlayer;->setOnVideoSizeChangedListener(Landroid/media/MediaPlayer$OnVideoSizeChangedListener;)V

    .line 226
    iget-object v1, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mPlayer:Landroid/media/MediaPlayer;

    iget-object v2, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mCompletionListener:Landroid/media/MediaPlayer$OnCompletionListener;

    invoke-virtual {v1, v2}, Landroid/media/MediaPlayer;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V

    .line 227
    iget-object v1, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mPlayer:Landroid/media/MediaPlayer;

    iget-object v2, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mErrorListener:Landroid/media/MediaPlayer$OnErrorListener;

    invoke-virtual {v1, v2}, Landroid/media/MediaPlayer;->setOnErrorListener(Landroid/media/MediaPlayer$OnErrorListener;)V

    .line 228
    iget-object v1, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mPlayer:Landroid/media/MediaPlayer;

    iget-object v2, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mCtx:Landroid/content/Context;

    iget-object v3, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mUri:Landroid/net/Uri;

    invoke-virtual {v1, v2, v3}, Landroid/media/MediaPlayer;->setDataSource(Landroid/content/Context;Landroid/net/Uri;)V

    .line 229
    iget-object v1, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mPlayer:Landroid/media/MediaPlayer;

    iget-object v2, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mSurface:Landroid/view/Surface;

    invoke-virtual {v1, v2}, Landroid/media/MediaPlayer;->setSurface(Landroid/view/Surface;)V

    .line 230
    iget-object v1, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mSurface:Landroid/view/Surface;

    invoke-virtual {v1}, Landroid/view/Surface;->release()V

    .line 231
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mSurface:Landroid/view/Surface;

    .line 232
    iget-object v1, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mPlayer:Landroid/media/MediaPlayer;

    const/4 v2, 0x3

    invoke-virtual {v1, v2}, Landroid/media/MediaPlayer;->setAudioStreamType(I)V

    .line 233
    iget-object v1, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v1}, Landroid/media/MediaPlayer;->prepareAsync()V

    .line 234
    const/4 v1, 0x1

    invoke-direct {p0, v1}, Lcom/mediatek/ngin3d/VideoPlayer;->setCurrentState(I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_1

    goto :goto_0

    .line 235
    :catch_0
    move-exception v0

    .line 236
    .local v0, "ex":Ljava/io/IOException;
    const-string v1, "Ngin3d.VideoPlayer"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "IOException : "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 237
    invoke-direct {p0, v6}, Lcom/mediatek/ngin3d/VideoPlayer;->setAllState(I)V

    .line 238
    iget-object v1, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mErrorListener:Landroid/media/MediaPlayer$OnErrorListener;

    iget-object v2, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mPlayer:Landroid/media/MediaPlayer;

    invoke-interface {v1, v2, v5, v4}, Landroid/media/MediaPlayer$OnErrorListener;->onError(Landroid/media/MediaPlayer;II)Z

    goto :goto_0

    .line 239
    .end local v0    # "ex":Ljava/io/IOException;
    :catch_1
    move-exception v0

    .line 240
    .local v0, "ex":Ljava/lang/IllegalArgumentException;
    const-string v1, "Ngin3d.VideoPlayer"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "IllegalArgumentException : "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 241
    invoke-direct {p0, v6}, Lcom/mediatek/ngin3d/VideoPlayer;->setAllState(I)V

    .line 242
    iget-object v1, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mErrorListener:Landroid/media/MediaPlayer$OnErrorListener;

    iget-object v2, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mPlayer:Landroid/media/MediaPlayer;

    invoke-interface {v1, v2, v5, v4}, Landroid/media/MediaPlayer$OnErrorListener;->onError(Landroid/media/MediaPlayer;II)Z

    goto/16 :goto_0
.end method

.method private prepareLoopTimer(II)V
    .locals 4
    .param p1, "startMs"    # I
    .param p2, "endMs"    # I

    .prologue
    .line 247
    iget-boolean v0, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mEnableLooping:Z

    if-eqz v0, :cond_2

    .line 248
    iget-object v0, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mLoopHandler:Landroid/os/Handler;

    if-nez v0, :cond_0

    .line 249
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mLoopHandler:Landroid/os/Handler;

    .line 252
    :cond_0
    iput p1, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mLoopStartMs:I

    .line 253
    iput p2, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mLoopEndMs:I

    .line 254
    iget-object v0, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mLoopRunner:Ljava/lang/Runnable;

    if-nez v0, :cond_1

    .line 255
    new-instance v0, Lcom/mediatek/ngin3d/VideoPlayer$5;

    invoke-direct {v0, p0}, Lcom/mediatek/ngin3d/VideoPlayer$5;-><init>(Lcom/mediatek/ngin3d/VideoPlayer;)V

    iput-object v0, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mLoopRunner:Ljava/lang/Runnable;

    .line 261
    :cond_1
    iget-object v0, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mLoopHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mLoopRunner:Ljava/lang/Runnable;

    iget v2, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mLoopEndMs:I

    iget v3, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mLoopStartMs:I

    sub-int/2addr v2, v3

    int-to-long v2, v2

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 263
    :cond_2
    return-void
.end method

.method private removeLoopTimer()V
    .locals 2

    .prologue
    .line 266
    iget-object v0, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mLoopHandler:Landroid/os/Handler;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mLoopRunner:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    .line 267
    iget-object v0, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mLoopHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mLoopRunner:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 268
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mLoopRunner:Ljava/lang/Runnable;

    .line 270
    :cond_0
    return-void
.end method

.method private seekToAndStart(II)V
    .locals 1
    .param p1, "startMs"    # I
    .param p2, "endMs"    # I

    .prologue
    .line 298
    invoke-direct {p0}, Lcom/mediatek/ngin3d/VideoPlayer;->isPlayable()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 299
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/VideoPlayer;->pause()V

    .line 300
    invoke-virtual {p0, p1}, Lcom/mediatek/ngin3d/VideoPlayer;->seekTo(I)V

    .line 301
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/VideoPlayer;->start()V

    .line 302
    invoke-direct {p0, p1, p2}, Lcom/mediatek/ngin3d/VideoPlayer;->prepareLoopTimer(II)V

    .line 304
    :cond_0
    return-void
.end method

.method private sendMusicPauseRequest()V
    .locals 3

    .prologue
    .line 392
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.android.music.musicservicecommand"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 393
    .local v0, "i":Landroid/content/Intent;
    const-string v1, "command"

    const-string v2, "pause"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 394
    iget-object v1, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mCtx:Landroid/content/Context;

    invoke-virtual {v1, v0}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    .line 395
    return-void
.end method

.method private setAllState(I)V
    .locals 0
    .param p1, "state"    # I

    .prologue
    .line 406
    invoke-direct {p0, p1}, Lcom/mediatek/ngin3d/VideoPlayer;->setCurrentState(I)V

    .line 407
    invoke-direct {p0, p1}, Lcom/mediatek/ngin3d/VideoPlayer;->setIntentState(I)V

    .line 408
    return-void
.end method

.method private setCurrentState(I)V
    .locals 0
    .param p1, "state"    # I

    .prologue
    .line 398
    iput p1, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mCurrentState:I

    .line 399
    return-void
.end method

.method private setIntentState(I)V
    .locals 0
    .param p1, "state"    # I

    .prologue
    .line 402
    iput p1, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mIntentState:I

    .line 403
    return-void
.end method


# virtual methods
.method public applyUpdate()Z
    .locals 2

    .prologue
    const/4 v0, 0x0

    .line 448
    iget-object v1, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mSurfaceTexture:Landroid/graphics/SurfaceTexture;

    if-nez v1, :cond_1

    .line 462
    :cond_0
    :goto_0
    return v0

    .line 451
    :cond_1
    iget-object v1, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mIsNewFrameArrival:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 455
    iget-object v1, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mIsNewFrameArrival:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 456
    iget-object v1, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mSurfaceTexture:Landroid/graphics/SurfaceTexture;

    invoke-virtual {v1}, Landroid/graphics/SurfaceTexture;->updateTexImage()V

    .line 457
    iget-object v1, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mSurfaceTexture:Landroid/graphics/SurfaceTexture;

    invoke-direct {p0, v1}, Lcom/mediatek/ngin3d/VideoPlayer;->onSurfaceTextureUpdated(Landroid/graphics/SurfaceTexture;)V

    .line 458
    invoke-direct {p0}, Lcom/mediatek/ngin3d/VideoPlayer;->isFirstFrameAndPause()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 459
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/VideoPlayer;->pause()V

    .line 460
    const/4 v0, 0x1

    goto :goto_0
.end method

.method public destroy()V
    .locals 2

    .prologue
    .line 483
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/VideoPlayer;->stopPlayback()V

    .line 484
    iget-object v0, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mIsNewFrameArrival:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 485
    iget-object v0, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mSurfaceTexture:Landroid/graphics/SurfaceTexture;

    if-eqz v0, :cond_0

    .line 486
    iget-object v0, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mSurfaceTexture:Landroid/graphics/SurfaceTexture;

    invoke-virtual {v0}, Landroid/graphics/SurfaceTexture;->release()V

    .line 487
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mSurfaceTexture:Landroid/graphics/SurfaceTexture;

    .line 489
    :cond_0
    return-void
.end method

.method public getTransformMatrix([F)Z
    .locals 1
    .param p1, "matrix"    # [F

    .prologue
    .line 474
    iget-object v0, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mSurfaceTexture:Landroid/graphics/SurfaceTexture;

    if-nez v0, :cond_0

    .line 475
    const/4 v0, 0x0

    .line 478
    :goto_0
    return v0

    .line 477
    :cond_0
    iget-object v0, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mSurfaceTexture:Landroid/graphics/SurfaceTexture;

    invoke-virtual {v0, p1}, Landroid/graphics/SurfaceTexture;->getTransformMatrix([F)V

    .line 478
    const/4 v0, 0x1

    goto :goto_0
.end method

.method public initialize(I)V
    .locals 2
    .param p1, "textureName"    # I

    .prologue
    .line 414
    iget-object v0, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mSurfaceTexture:Landroid/graphics/SurfaceTexture;

    if-eqz v0, :cond_0

    .line 415
    iget-object v0, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mSurfaceTexture:Landroid/graphics/SurfaceTexture;

    invoke-virtual {v0}, Landroid/graphics/SurfaceTexture;->release()V

    .line 416
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mSurfaceTexture:Landroid/graphics/SurfaceTexture;

    .line 419
    :cond_0
    new-instance v0, Landroid/graphics/SurfaceTexture;

    invoke-direct {v0, p1}, Landroid/graphics/SurfaceTexture;-><init>(I)V

    iput-object v0, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mSurfaceTexture:Landroid/graphics/SurfaceTexture;

    .line 420
    iget-object v0, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mSurfaceTexture:Landroid/graphics/SurfaceTexture;

    .line 421
    new-instance v1, Lcom/mediatek/ngin3d/VideoPlayer$6;

    invoke-direct {v1, p0}, Lcom/mediatek/ngin3d/VideoPlayer$6;-><init>(Lcom/mediatek/ngin3d/VideoPlayer;)V

    .line 420
    invoke-virtual {v0, v1}, Landroid/graphics/SurfaceTexture;->setOnFrameAvailableListener(Landroid/graphics/SurfaceTexture$OnFrameAvailableListener;)V

    .line 428
    new-instance v0, Landroid/view/Surface;

    iget-object v1, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mSurfaceTexture:Landroid/graphics/SurfaceTexture;

    invoke-direct {v0, v1}, Landroid/view/Surface;-><init>(Landroid/graphics/SurfaceTexture;)V

    iput-object v0, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mSurface:Landroid/view/Surface;

    .line 429
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/VideoPlayer;->prepareVideo()V

    .line 430
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/VideoPlayer;->start()V

    .line 431
    return-void
.end method

.method public isInitialized()Z
    .locals 1

    .prologue
    .line 434
    iget-object v0, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mSurfaceTexture:Landroid/graphics/SurfaceTexture;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isPlaying()Z
    .locals 1

    .prologue
    .line 345
    invoke-direct {p0}, Lcom/mediatek/ngin3d/VideoPlayer;->isPlayable()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public pause()V
    .locals 2

    .prologue
    const/4 v1, 0x4

    .line 307
    invoke-direct {p0}, Lcom/mediatek/ngin3d/VideoPlayer;->isPlayable()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/mediatek/ngin3d/VideoPlayer;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 308
    invoke-direct {p0}, Lcom/mediatek/ngin3d/VideoPlayer;->removeLoopTimer()V

    .line 309
    iget-object v0, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->pause()V

    .line 310
    invoke-direct {p0, v1}, Lcom/mediatek/ngin3d/VideoPlayer;->setCurrentState(I)V

    .line 312
    :cond_0
    invoke-direct {p0, v1}, Lcom/mediatek/ngin3d/VideoPlayer;->setIntentState(I)V

    .line 313
    return-void
.end method

.method public prepareVideo()V
    .locals 0

    .prologue
    .line 203
    invoke-direct {p0}, Lcom/mediatek/ngin3d/VideoPlayer;->openVideo()V

    .line 204
    return-void
.end method

.method public release(Z)V
    .locals 2
    .param p1, "clearIntent"    # Z

    .prologue
    const/4 v1, 0x0

    .line 332
    iget-object v0, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mPlayer:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_0

    .line 333
    invoke-direct {p0}, Lcom/mediatek/ngin3d/VideoPlayer;->removeLoopTimer()V

    .line 334
    iget-object v0, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->reset()V

    .line 335
    iget-object v0, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->release()V

    .line 336
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mPlayer:Landroid/media/MediaPlayer;

    .line 337
    invoke-direct {p0, v1}, Lcom/mediatek/ngin3d/VideoPlayer;->setCurrentState(I)V

    .line 338
    if-eqz p1, :cond_0

    .line 339
    invoke-direct {p0, v1}, Lcom/mediatek/ngin3d/VideoPlayer;->setIntentState(I)V

    .line 342
    :cond_0
    return-void
.end method

.method public seekTo(I)V
    .locals 1
    .param p1, "mSec"    # I

    .prologue
    .line 326
    invoke-direct {p0}, Lcom/mediatek/ngin3d/VideoPlayer;->isPlayable()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 327
    iget-object v0, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0, p1}, Landroid/media/MediaPlayer;->seekTo(I)V

    .line 329
    :cond_0
    return-void
.end method

.method public setBackgroundMusicPauseEnabled(Z)Z
    .locals 1
    .param p1, "pause"    # Z

    .prologue
    .line 198
    iput-boolean p1, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mEnableMusicPause:Z

    .line 199
    iget-boolean v0, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mEnableMusicPause:Z

    return v0
.end method

.method public setLooping(Z)Z
    .locals 1
    .param p1, "enableLooping"    # Z

    .prologue
    .line 184
    iput-boolean p1, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mEnableLooping:Z

    .line 185
    iget-boolean v0, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mEnableLooping:Z

    return v0
.end method

.method public setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V
    .locals 0
    .param p1, "listener"    # Landroid/media/MediaPlayer$OnCompletionListener;

    .prologue
    .line 360
    iput-object p1, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mOnCompletionListener:Landroid/media/MediaPlayer$OnCompletionListener;

    .line 361
    return-void
.end method

.method public setOnPreparedListener(Landroid/media/MediaPlayer$OnPreparedListener;)V
    .locals 0
    .param p1, "listener"    # Landroid/media/MediaPlayer$OnPreparedListener;

    .prologue
    .line 356
    iput-object p1, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mOnPreparedListener:Landroid/media/MediaPlayer$OnPreparedListener;

    .line 357
    return-void
.end method

.method public setVolume(FF)V
    .locals 2
    .param p1, "leftVolume"    # F
    .param p2, "rightVolume"    # F

    .prologue
    const/4 v1, 0x0

    .line 189
    cmpl-float v0, p1, v1

    if-ltz v0, :cond_0

    cmpl-float v0, p2, v1

    if-ltz v0, :cond_0

    .line 190
    iput p1, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mLeftVolume:F

    .line 191
    iput p2, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mRightVolume:F

    .line 195
    return-void

    .line 193
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "The volume can\'t be negtive"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public setmOnErrorListener(Landroid/media/MediaPlayer$OnErrorListener;)V
    .locals 0
    .param p1, "listener"    # Landroid/media/MediaPlayer$OnErrorListener;

    .prologue
    .line 364
    iput-object p1, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mOnErrorListener:Landroid/media/MediaPlayer$OnErrorListener;

    .line 365
    return-void
.end method

.method public start()V
    .locals 4

    .prologue
    const/4 v3, 0x3

    .line 273
    invoke-direct {p0}, Lcom/mediatek/ngin3d/VideoPlayer;->isPlayable()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 274
    iget v0, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mLeftVolume:F

    const/high16 v1, -0x40800000    # -1.0f

    cmpl-float v0, v0, v1

    if-eqz v0, :cond_0

    .line 275
    iget-object v0, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mPlayer:Landroid/media/MediaPlayer;

    iget v1, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mLeftVolume:F

    iget v2, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mRightVolume:F

    invoke-virtual {v0, v1, v2}, Landroid/media/MediaPlayer;->setVolume(FF)V

    .line 277
    :cond_0
    iget-object v0, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mPlayer:Landroid/media/MediaPlayer;

    iget-boolean v1, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mEnableLooping:Z

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setLooping(Z)V

    .line 278
    iget-object v0, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->start()V

    .line 279
    invoke-direct {p0, v3}, Lcom/mediatek/ngin3d/VideoPlayer;->setCurrentState(I)V

    .line 281
    :cond_1
    invoke-direct {p0, v3}, Lcom/mediatek/ngin3d/VideoPlayer;->setIntentState(I)V

    .line 282
    return-void
.end method

.method public start(I)V
    .locals 1
    .param p1, "segmentId"    # I

    .prologue
    .line 289
    const/4 v0, -0x2

    if-eq p1, v0, :cond_0

    .line 290
    iput p1, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mSegmentId:I

    .line 292
    :cond_0
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/VideoPlayer;->start()V

    .line 293
    const/4 v0, 0x3

    invoke-direct {p0, v0}, Lcom/mediatek/ngin3d/VideoPlayer;->setIntentState(I)V

    .line 294
    return-void
.end method

.method public stopPlayback()V
    .locals 1

    .prologue
    .line 316
    iget-object v0, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mPlayer:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_0

    .line 317
    invoke-direct {p0}, Lcom/mediatek/ngin3d/VideoPlayer;->removeLoopTimer()V

    .line 318
    iget-object v0, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->stop()V

    .line 319
    iget-object v0, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->release()V

    .line 320
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/ngin3d/VideoPlayer;->mPlayer:Landroid/media/MediaPlayer;

    .line 321
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/mediatek/ngin3d/VideoPlayer;->setAllState(I)V

    .line 323
    :cond_0
    return-void
.end method
