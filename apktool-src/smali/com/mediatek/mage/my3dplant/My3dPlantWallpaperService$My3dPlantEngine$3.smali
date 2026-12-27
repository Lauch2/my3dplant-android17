.class Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine$3;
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
    .line 329
    iput-object p1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine$3;->this$1:Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 4
    .param p1, "ani"    # Landroid/animation/ValueAnimator;

    .prologue
    .line 332
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Float;

    .line 333
    .local v0, "t":Ljava/lang/Float;
    iget-object v1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine$3;->this$1:Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;

    invoke-static {v1}, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->access$200(Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;)Lcom/mediatek/mage/my3dplant/Joint$GlobalPhysics;

    move-result-object v1

    iget-object v1, v1, Lcom/mediatek/mage/my3dplant/Joint$GlobalPhysics;->mFold:Lcom/mediatek/ngin3d/Quaternion;

    sget-object v2, Lcom/mediatek/ngin3d/Vec3;->Y_AXIS:Lcom/mediatek/ngin3d/Vec3;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v3

    invoke-virtual {v1, v2, v3}, Lcom/mediatek/ngin3d/Quaternion;->set(Lcom/mediatek/ngin3d/Vec3;F)Lcom/mediatek/ngin3d/Quaternion;

    .line 334
    return-void
.end method
