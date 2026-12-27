.class Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine$4;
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
    .line 340
    iput-object p1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine$4;->this$1:Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 6
    .param p1, "ani"    # Landroid/animation/ValueAnimator;

    .prologue
    .line 343
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Float;

    .line 344
    .local v2, "t":Ljava/lang/Float;
    new-instance v1, Lcom/mediatek/ngin3d/Scale;

    invoke-virtual {v2}, Ljava/lang/Float;->floatValue()F

    move-result v3

    invoke-virtual {v2}, Ljava/lang/Float;->floatValue()F

    move-result v4

    invoke-virtual {v2}, Ljava/lang/Float;->floatValue()F

    move-result v5

    invoke-direct {v1, v3, v4, v5}, Lcom/mediatek/ngin3d/Scale;-><init>(FFF)V

    .line 345
    .local v1, "scale":Lcom/mediatek/ngin3d/Scale;
    iget-object v3, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine$4;->this$1:Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;

    invoke-static {v3}, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->access$300(Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;)[Lcom/mediatek/ngin3d/ActorNode;

    move-result-object v4

    array-length v5, v4

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v5, :cond_0

    aget-object v0, v4, v3

    .line 346
    .local v0, "node":Lcom/mediatek/ngin3d/ActorNode;
    invoke-virtual {v0, v1}, Lcom/mediatek/ngin3d/ActorNode;->setScale(Lcom/mediatek/ngin3d/Scale;)V

    .line 345
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 348
    .end local v0    # "node":Lcom/mediatek/ngin3d/ActorNode;
    :cond_0
    return-void
.end method
