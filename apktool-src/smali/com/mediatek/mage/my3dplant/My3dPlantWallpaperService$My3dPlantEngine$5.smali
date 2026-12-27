.class Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine$5;
.super Ljava/lang/Object;
.source "My3dPlantWallpaperService.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->onCreate(Landroid/view/SurfaceHolder;)V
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
    .line 355
    iput-object p1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine$5;->this$1:Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 8
    .param p1, "ani"    # Landroid/animation/ValueAnimator;

    .prologue
    const/4 v6, 0x3

    .line 358
    iget-object v4, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine$5;->this$1:Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;

    invoke-static {v4}, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->access$400(Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;)Landroid/media/AudioManager;

    move-result-object v4

    invoke-virtual {v4}, Landroid/media/AudioManager;->isMusicActive()Z

    move-result v4

    if-eqz v4, :cond_0

    .line 359
    iget-object v4, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine$5;->this$1:Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;

    invoke-static {v4}, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->access$400(Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;)Landroid/media/AudioManager;

    move-result-object v4

    .line 360
    invoke-virtual {v4, v6}, Landroid/media/AudioManager;->getStreamVolume(I)I

    move-result v4

    int-to-float v4, v4

    iget-object v5, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine$5;->this$1:Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;

    .line 361
    invoke-static {v5}, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->access$400(Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;)Landroid/media/AudioManager;

    move-result-object v5

    invoke-virtual {v5, v6}, Landroid/media/AudioManager;->getStreamMaxVolume(I)I

    move-result v5

    int-to-float v5, v5

    div-float v3, v4, v5

    .line 362
    .local v3, "volume":F
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Float;

    .line 363
    .local v2, "t":Ljava/lang/Float;
    iget-object v4, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine$5;->this$1:Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;

    invoke-static {v4}, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->access$500(Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;)Lcom/mediatek/ngin3d/Quaternion;

    move-result-object v4

    sget-object v5, Lcom/mediatek/ngin3d/Vec3;->Y_AXIS:Lcom/mediatek/ngin3d/Vec3;

    invoke-virtual {v4, v5}, Lcom/mediatek/ngin3d/Quaternion;->applyTo(Lcom/mediatek/ngin3d/Vec3;)Lcom/mediatek/ngin3d/Vec3;

    move-result-object v0

    .line 364
    .local v0, "impulse":Lcom/mediatek/ngin3d/Vec3;
    iget-object v4, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine$5;->this$1:Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;

    invoke-virtual {v2}, Ljava/lang/Float;->floatValue()F

    move-result v5

    const/high16 v6, 0x40000000    # 2.0f

    mul-float/2addr v5, v6

    float-to-double v6, v5

    invoke-static {v6, v7}, Ljava/lang/Math;->sin(D)D

    move-result-wide v6

    double-to-float v5, v6

    mul-float/2addr v5, v3

    invoke-static {v4, v0, v5}, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->access$600(Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;Lcom/mediatek/ngin3d/Vec3;F)V

    .line 365
    iget-object v4, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine$5;->this$1:Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;

    invoke-static {v4}, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->access$500(Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;)Lcom/mediatek/ngin3d/Quaternion;

    move-result-object v4

    sget-object v5, Lcom/mediatek/ngin3d/Vec3;->X_AXIS:Lcom/mediatek/ngin3d/Vec3;

    invoke-virtual {v4, v5}, Lcom/mediatek/ngin3d/Quaternion;->applyTo(Lcom/mediatek/ngin3d/Vec3;)Lcom/mediatek/ngin3d/Vec3;

    move-result-object v1

    .line 366
    .local v1, "impulse2":Lcom/mediatek/ngin3d/Vec3;
    iget-object v4, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine$5;->this$1:Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;

    invoke-virtual {v2}, Ljava/lang/Float;->floatValue()F

    move-result v5

    float-to-double v6, v5

    invoke-static {v6, v7}, Ljava/lang/Math;->sin(D)D

    move-result-wide v6

    double-to-float v5, v6

    mul-float/2addr v5, v3

    invoke-static {v4, v1, v5}, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->access$600(Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;Lcom/mediatek/ngin3d/Vec3;F)V

    .line 368
    .end local v0    # "impulse":Lcom/mediatek/ngin3d/Vec3;
    .end local v1    # "impulse2":Lcom/mediatek/ngin3d/Vec3;
    .end local v2    # "t":Ljava/lang/Float;
    .end local v3    # "volume":F
    :cond_0
    return-void
.end method
