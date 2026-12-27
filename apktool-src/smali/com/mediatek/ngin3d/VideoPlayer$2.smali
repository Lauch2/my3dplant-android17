.class Lcom/mediatek/ngin3d/VideoPlayer$2;
.super Ljava/lang/Object;
.source "VideoPlayer.java"

# interfaces
.implements Landroid/media/MediaPlayer$OnCompletionListener;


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
    iput-object p1, p0, Lcom/mediatek/ngin3d/VideoPlayer$2;->this$0:Lcom/mediatek/ngin3d/VideoPlayer;

    .line 119
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCompletion(Landroid/media/MediaPlayer;)V
    .locals 2
    .param p1, "mediaPlayer"    # Landroid/media/MediaPlayer;

    .prologue
    .line 121
    iget-object v0, p0, Lcom/mediatek/ngin3d/VideoPlayer$2;->this$0:Lcom/mediatek/ngin3d/VideoPlayer;

    const/4 v1, 0x5

    invoke-static {v0, v1}, Lcom/mediatek/ngin3d/VideoPlayer;->access$9(Lcom/mediatek/ngin3d/VideoPlayer;I)V

    .line 122
    iget-object v0, p0, Lcom/mediatek/ngin3d/VideoPlayer$2;->this$0:Lcom/mediatek/ngin3d/VideoPlayer;

    invoke-static {v0, p1}, Lcom/mediatek/ngin3d/VideoPlayer;->access$10(Lcom/mediatek/ngin3d/VideoPlayer;Landroid/media/MediaPlayer;)Z

    .line 123
    return-void
.end method
