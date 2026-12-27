.class Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine$6;
.super Ljava/lang/Object;
.source "My3dPlantWallpaperService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;


# direct methods
.method constructor <init>(Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;)V
    .locals 0
    .param p1, "this$1"    # Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;

    .prologue
    .line 735
    iput-object p1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine$6;->this$1:Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 12

    .prologue
    const-wide/16 v10, 0x1e

    const-wide/16 v8, 0xa

    .line 741
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    .line 742
    .local v0, "elapsed":J
    iget-object v4, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine$6;->this$1:Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;

    invoke-static {v4}, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->access$900(Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;)J

    move-result-wide v4

    sub-long v6, v0, v10

    cmp-long v4, v4, v6

    if-gez v4, :cond_0

    .line 743
    iget-object v4, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine$6;->this$1:Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;

    sub-long v6, v0, v10

    invoke-static {v4, v6, v7}, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->access$902(Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;J)J

    .line 748
    :cond_0
    iget-object v4, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine$6;->this$1:Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;

    invoke-static {v4}, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->access$1000(Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;)J

    move-result-wide v4

    const-wide/32 v6, 0x493e0

    sub-long v6, v0, v6

    cmp-long v4, v4, v6

    if-gez v4, :cond_1

    .line 749
    iget-object v4, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine$6;->this$1:Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;

    invoke-static {v4, v0, v1}, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->access$1002(Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;J)J

    .line 750
    iget-object v4, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine$6;->this$1:Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;

    invoke-static {v4}, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->access$100(Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;)V

    .line 752
    :cond_1
    iget-object v4, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine$6;->this$1:Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;

    invoke-static {v4}, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->access$900(Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;)J

    move-result-wide v4

    cmp-long v4, v4, v0

    if-gez v4, :cond_6

    .line 753
    iget-object v4, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine$6;->this$1:Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;

    invoke-static {v4}, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->access$1100(Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;)V

    .line 755
    iget-object v4, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine$6;->this$1:Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;

    invoke-static {v4}, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->access$1200(Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 756
    iget-object v4, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine$6;->this$1:Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;

    invoke-static {v4}, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->access$1300(Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;)V

    .line 759
    :cond_2
    iget-object v4, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine$6;->this$1:Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;

    invoke-static {v4}, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->access$1400(Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 760
    iget-object v4, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine$6;->this$1:Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;

    invoke-static {v4}, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->access$1500(Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;)V

    .line 763
    :cond_3
    iget-object v4, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine$6;->this$1:Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;

    invoke-static {v4}, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->access$1600(Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;)V

    .line 765
    iget-object v4, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine$6;->this$1:Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;

    iget-object v5, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine$6;->this$1:Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;

    invoke-static {v5}, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->access$900(Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;)J

    move-result-wide v6

    add-long/2addr v6, v8

    invoke-static {v4, v6, v7}, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->access$902(Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;J)J

    .line 766
    iget-object v4, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine$6;->this$1:Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;

    invoke-static {v4}, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->access$1700(Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;)[Lcom/mediatek/mage/my3dplant/Joint;

    move-result-object v4

    array-length v3, v4

    .line 767
    .local v3, "nodeCount":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    if-ge v2, v3, :cond_4

    .line 768
    iget-object v4, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine$6;->this$1:Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;

    invoke-static {v4}, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->access$1700(Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;)[Lcom/mediatek/mage/my3dplant/Joint;

    move-result-object v4

    aget-object v4, v4, v2

    invoke-virtual {v4}, Lcom/mediatek/mage/my3dplant/Joint;->updateSpringPosition()V

    .line 767
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 771
    :cond_4
    const/4 v2, 0x0

    :goto_1
    if-ge v2, v3, :cond_5

    .line 772
    iget-object v4, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine$6;->this$1:Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;

    invoke-static {v4}, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->access$1700(Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;)[Lcom/mediatek/mage/my3dplant/Joint;

    move-result-object v4

    aget-object v4, v4, v2

    invoke-virtual {v4}, Lcom/mediatek/mage/my3dplant/Joint;->updateNodePosition()V

    .line 771
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 775
    :cond_5
    const/4 v2, 0x0

    :goto_2
    if-ge v2, v3, :cond_1

    .line 776
    iget-object v4, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine$6;->this$1:Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;

    invoke-static {v4}, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->access$1700(Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;)[Lcom/mediatek/mage/my3dplant/Joint;

    move-result-object v4

    aget-object v4, v4, v2

    invoke-virtual {v4}, Lcom/mediatek/mage/my3dplant/Joint;->updateNodeRotation()V

    .line 775
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 780
    .end local v2    # "i":I
    .end local v3    # "nodeCount":I
    :cond_6
    iget-object v4, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine$6;->this$1:Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;

    invoke-static {v4}, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->access$1900(Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;)Landroid/os/Handler;

    move-result-object v4

    iget-object v5, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine$6;->this$1:Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;

    invoke-static {v5}, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->access$1800(Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;)Ljava/lang/Runnable;

    move-result-object v5

    invoke-virtual {v4, v5, v8, v9}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 781
    return-void
.end method
