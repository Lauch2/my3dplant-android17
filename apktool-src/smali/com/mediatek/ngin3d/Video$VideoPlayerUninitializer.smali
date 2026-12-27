.class Lcom/mediatek/ngin3d/Video$VideoPlayerUninitializer;
.super Ljava/lang/Object;
.source "Video.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/ngin3d/Video;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "VideoPlayerUninitializer"
.end annotation


# instance fields
.field private final mVideoPlayer:Lcom/mediatek/ngin3d/VideoPlayer;

.field final synthetic this$0:Lcom/mediatek/ngin3d/Video;


# direct methods
.method constructor <init>(Lcom/mediatek/ngin3d/Video;Lcom/mediatek/ngin3d/VideoPlayer;)V
    .locals 0
    .param p2, "src"    # Lcom/mediatek/ngin3d/VideoPlayer;

    .prologue
    .line 279
    iput-object p1, p0, Lcom/mediatek/ngin3d/Video$VideoPlayerUninitializer;->this$0:Lcom/mediatek/ngin3d/Video;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 280
    iput-object p2, p0, Lcom/mediatek/ngin3d/Video$VideoPlayerUninitializer;->mVideoPlayer:Lcom/mediatek/ngin3d/VideoPlayer;

    .line 281
    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .prologue
    .line 284
    iget-object v0, p0, Lcom/mediatek/ngin3d/Video$VideoPlayerUninitializer;->mVideoPlayer:Lcom/mediatek/ngin3d/VideoPlayer;

    if-eqz v0, :cond_0

    .line 285
    iget-object v0, p0, Lcom/mediatek/ngin3d/Video$VideoPlayerUninitializer;->mVideoPlayer:Lcom/mediatek/ngin3d/VideoPlayer;

    invoke-virtual {v0}, Lcom/mediatek/ngin3d/VideoPlayer;->destroy()V

    .line 287
    :cond_0
    return-void
.end method
