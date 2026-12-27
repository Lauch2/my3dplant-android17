.class Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine$2;
.super Landroid/view/GestureDetector$SimpleOnGestureListener;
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
    .line 216
    iput-object p1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine$2;->this$1:Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;

    invoke-direct {p0}, Landroid/view/GestureDetector$SimpleOnGestureListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onDoubleTap(Landroid/view/MotionEvent;)Z
    .locals 7
    .param p1, "e"    # Landroid/view/MotionEvent;

    .prologue
    .line 219
    iget-object v1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine$2;->this$1:Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;
    invoke-static {v1}, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->access$1100(Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;)Z
    move-result v2
    if-eqz v2, :cond_dbltap_settings

    .line 220
    const-string v1, "My3dPlant-WService"
    const-string v2, "bloomDblTap: open"
    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    # BLOOM2-Fix: Impuls kamera-relativ "hoch" (wie Touch-Tap in onTouchEvent
    # und animateBlowing: mCameraRotation.applyTo(Vec3.Y_AXIS)) statt fixer
    # Welt-Vektor (0.4, 1.0, 0); Stärke 1.0f statt 3.0f (3x Touch-Impuls).
    # Einmal pro Doppeltipp, Logs open/close und return true bleiben erhalten.
    iget-object v3, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine$2;->this$1:Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;
    invoke-static {v3}, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->access$500(Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;)Lcom/mediatek/ngin3d/Quaternion;
    move-result-object v3
    sget-object v4, Lcom/mediatek/ngin3d/Vec3;->Y_AXIS:Lcom/mediatek/ngin3d/Vec3;
    invoke-virtual {v3, v4}, Lcom/mediatek/ngin3d/Quaternion;->applyTo(Lcom/mediatek/ngin3d/Vec3;)Lcom/mediatek/ngin3d/Vec3;
    move-result-object v3
    iget-object v4, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine$2;->this$1:Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;
    const/high16 v5, 0x3f800000   # 1.0f
    invoke-static {v4, v3, v5}, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->access$600(Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;Lcom/mediatek/ngin3d/Vec3;F)V

    const-string v4, "My3dPlant-WService"
    const-string v5, "bloomDblTap: close"
    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 225
    const/4 v1, 0x1
    return v1

:cond_dbltap_settings
    .line 219
    const-string v1, "My3dPlant-WService"
    const-string v2, "onDoubleTap - Go to settings"
    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 220
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine$2;->this$1:Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;
    iget-object v1, v1, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->this$0:Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService;
    const-class v2, Lcom/mediatek/mage/my3dplant/My3dPlantSettings;
    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 223
    .local v0, "intent":Landroid/content/Intent;
    const/high16 v1, 0x10000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 224
    iget-object v1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine$2;->this$1:Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;
    iget-object v1, v1, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->this$0:Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService;
    invoke-virtual {v1, v0}, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService;->startActivity(Landroid/content/Intent;)V

    .line 225
    const/4 v1, 0x1
    return v1
.end method

.method public onLongPress(Landroid/view/MotionEvent;)V
    .locals 0
    .param p1, "e"    # Landroid/view/MotionEvent;

    .prologue
    .line 230
    return-void
.end method
