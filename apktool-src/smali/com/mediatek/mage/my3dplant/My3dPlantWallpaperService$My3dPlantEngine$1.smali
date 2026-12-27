.class Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine$1;
.super Landroid/content/BroadcastReceiver;
.source "My3dPlantWallpaperService.java"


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
    .line 206
    iput-object p1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine$1;->this$1:Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 4
    .param p1, "arg0"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .prologue
    const/4 v1, 0x0

    .line 209
    const-string v2, "status"

    invoke-virtual {p2, v2, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    .line 210
    .local v0, "status":I
    iget-object v2, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine$1;->this$1:Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;

    const/4 v3, 0x2

    if-ne v0, v3, :cond_0

    const/4 v1, 0x1

    :cond_0
    invoke-static {v2, v1}, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->access$002(Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;Z)Z

    .line 211
    iget-object v1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine$1;->this$1:Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;

    invoke-static {v1}, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->access$100(Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;)V

    .line 212
    return-void
.end method
