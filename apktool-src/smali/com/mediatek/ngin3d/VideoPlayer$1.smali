.class Lcom/mediatek/ngin3d/VideoPlayer$1;
.super Ljava/lang/Object;
.source "VideoPlayer.java"

# interfaces
.implements Landroid/media/MediaPlayer$OnPreparedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/ngin3d/VideoPlayer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mediatek/ngin3d/VideoPlayer;


# direct methods
.method constructor <init>(Lcom/mediatek/ngin3d/VideoPlayer;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/mediatek/ngin3d/VideoPlayer$1;->this$0:Lcom/mediatek/ngin3d/VideoPlayer;

    .line 92
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPrepared(Landroid/media/MediaPlayer;)V
    .locals 4
    .param p1, "mediaPlayer"    # Landroid/media/MediaPlayer;

    .prologue
    const/4 v3, 0x3

    .line 94
    iget-object v1, p0, Lcom/mediatek/ngin3d/VideoPlayer$1;->this$0:Lcom/mediatek/ngin3d/VideoPlayer;

    const/4 v2, 0x2

    invoke-static {v1, v2}, Lcom/mediatek/ngin3d/VideoPlayer;->access$0(Lcom/mediatek/ngin3d/VideoPlayer;I)V

    .line 95
    iget-object v1, p0, Lcom/mediatek/ngin3d/VideoPlayer$1;->this$0:Lcom/mediatek/ngin3d/VideoPlayer;

    invoke-static {v1, p1}, Lcom/mediatek/ngin3d/VideoPlayer;->access$1(Lcom/mediatek/ngin3d/VideoPlayer;Landroid/media/MediaPlayer;)Z

    .line 97
    :try_start_0
    iget-object v1, p0, Lcom/mediatek/ngin3d/VideoPlayer$1;->this$0:Lcom/mediatek/ngin3d/VideoPlayer;

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->getVideoWidth()I

    move-result v2

    invoke-static {v1, v2}, Lcom/mediatek/ngin3d/VideoPlayer;->access$2(Lcom/mediatek/ngin3d/VideoPlayer;I)V

    .line 98
    iget-object v1, p0, Lcom/mediatek/ngin3d/VideoPlayer$1;->this$0:Lcom/mediatek/ngin3d/VideoPlayer;

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->getVideoHeight()I

    move-result v2

    invoke-static {v1, v2}, Lcom/mediatek/ngin3d/VideoPlayer;->access$3(Lcom/mediatek/ngin3d/VideoPlayer;I)V

    .line 99
    iget-object v1, p0, Lcom/mediatek/ngin3d/VideoPlayer$1;->this$0:Lcom/mediatek/ngin3d/VideoPlayer;

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->getDuration()I

    move-result v2

    invoke-static {v1, v2}, Lcom/mediatek/ngin3d/VideoPlayer;->access$4(Lcom/mediatek/ngin3d/VideoPlayer;I)V
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    .line 106
    iget-object v1, p0, Lcom/mediatek/ngin3d/VideoPlayer$1;->this$0:Lcom/mediatek/ngin3d/VideoPlayer;

    invoke-static {v1}, Lcom/mediatek/ngin3d/VideoPlayer;->access$5(Lcom/mediatek/ngin3d/VideoPlayer;)I

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/mediatek/ngin3d/VideoPlayer$1;->this$0:Lcom/mediatek/ngin3d/VideoPlayer;

    invoke-static {v1}, Lcom/mediatek/ngin3d/VideoPlayer;->access$6(Lcom/mediatek/ngin3d/VideoPlayer;)I

    move-result v1

    if-nez v1, :cond_2

    .line 108
    :cond_0
    iget-object v1, p0, Lcom/mediatek/ngin3d/VideoPlayer$1;->this$0:Lcom/mediatek/ngin3d/VideoPlayer;

    invoke-static {v1}, Lcom/mediatek/ngin3d/VideoPlayer;->access$7(Lcom/mediatek/ngin3d/VideoPlayer;)I

    move-result v1

    if-ne v1, v3, :cond_1

    .line 109
    iget-object v1, p0, Lcom/mediatek/ngin3d/VideoPlayer$1;->this$0:Lcom/mediatek/ngin3d/VideoPlayer;

    iget-object v2, p0, Lcom/mediatek/ngin3d/VideoPlayer$1;->this$0:Lcom/mediatek/ngin3d/VideoPlayer;

    invoke-static {v2}, Lcom/mediatek/ngin3d/VideoPlayer;->access$8(Lcom/mediatek/ngin3d/VideoPlayer;)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/mediatek/ngin3d/VideoPlayer;->start(I)V

    .line 116
    :cond_1
    :goto_0
    return-void

    .line 100
    :catch_0
    move-exception v0

    .line 101
    .local v0, "e":Ljava/lang/IllegalStateException;
    const-string v1, "Ngin3d.VideoPlayer"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "MediaPlayer object has been released. Exception : "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 112
    .end local v0    # "e":Ljava/lang/IllegalStateException;
    :cond_2
    iget-object v1, p0, Lcom/mediatek/ngin3d/VideoPlayer$1;->this$0:Lcom/mediatek/ngin3d/VideoPlayer;

    invoke-static {v1}, Lcom/mediatek/ngin3d/VideoPlayer;->access$7(Lcom/mediatek/ngin3d/VideoPlayer;)I

    move-result v1

    if-ne v1, v3, :cond_1

    .line 113
    iget-object v1, p0, Lcom/mediatek/ngin3d/VideoPlayer$1;->this$0:Lcom/mediatek/ngin3d/VideoPlayer;

    iget-object v2, p0, Lcom/mediatek/ngin3d/VideoPlayer$1;->this$0:Lcom/mediatek/ngin3d/VideoPlayer;

    invoke-static {v2}, Lcom/mediatek/ngin3d/VideoPlayer;->access$8(Lcom/mediatek/ngin3d/VideoPlayer;)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/mediatek/ngin3d/VideoPlayer;->start(I)V

    goto :goto_0
.end method
