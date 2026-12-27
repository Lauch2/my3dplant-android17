.class Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine$Firefly;
.super Ljava/lang/Object;
.source "My3dPlantWallpaperService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "Firefly"
.end annotation


# instance fields
.field mLight:Lcom/mediatek/ngin3d/Light;

.field mModel:Lcom/mediatek/ngin3d/Glo3D;

.field mPoint:Lcom/mediatek/ngin3d/Point;

.field final synthetic this$1:Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;


# direct methods
.method constructor <init>(Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;Lcom/mediatek/ngin3d/Point;)V
    .locals 6
    .param p2, "p"    # Lcom/mediatek/ngin3d/Point;

    .prologue
    const/4 v5, 0x0

    const/16 v4, 0xff

    const/4 v3, 0x1

    .line 460
    iput-object p1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine$Firefly;->this$1:Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 494
    new-instance v0, Lcom/mediatek/ngin3d/Point;

    invoke-direct {v0}, Lcom/mediatek/ngin3d/Point;-><init>()V

    iput-object v0, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine$Firefly;->mPoint:Lcom/mediatek/ngin3d/Point;

    .line 461
    const-string v0, "firefly.glo"

    invoke-static {v0}, Lcom/mediatek/ngin3d/Glo3D;->createFromAsset(Ljava/lang/String;)Lcom/mediatek/ngin3d/Glo3D;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine$Firefly;->mModel:Lcom/mediatek/ngin3d/Glo3D;

    .line 462
    iget-object v0, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine$Firefly;->mModel:Lcom/mediatek/ngin3d/Glo3D;

    const-string v1, "firefly.mat"

    invoke-virtual {v0, v1}, Lcom/mediatek/ngin3d/Glo3D;->setMaterial(Ljava/lang/String;)V

    .line 463
    invoke-static {p1}, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->access$700(Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;)Lcom/mediatek/ngin3d/Layer;

    move-result-object v0

    new-array v1, v3, [Lcom/mediatek/ngin3d/Actor;

    iget-object v2, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine$Firefly;->mModel:Lcom/mediatek/ngin3d/Glo3D;

    aput-object v2, v1, v5

    invoke-virtual {v0, v1}, Lcom/mediatek/ngin3d/Layer;->add([Lcom/mediatek/ngin3d/Actor;)V

    .line 464
    new-instance v0, Lcom/mediatek/ngin3d/Light;

    invoke-direct {v0}, Lcom/mediatek/ngin3d/Light;-><init>()V

    iput-object v0, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine$Firefly;->mLight:Lcom/mediatek/ngin3d/Light;

    .line 465
    iget-object v0, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine$Firefly;->mLight:Lcom/mediatek/ngin3d/Light;

    invoke-virtual {v0}, Lcom/mediatek/ngin3d/Light;->setTypePoint()V

    .line 466
    iget-object v0, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine$Firefly;->mLight:Lcom/mediatek/ngin3d/Light;

    invoke-virtual {v0, v3}, Lcom/mediatek/ngin3d/Light;->setIsAttenuated(Z)V

    .line 467
    iget-object v0, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine$Firefly;->mLight:Lcom/mediatek/ngin3d/Light;

    const/high16 v1, 0x40800000    # 4.0f

    invoke-virtual {v0, v1}, Lcom/mediatek/ngin3d/Light;->setAttenuationNear(F)V

    .line 468
    iget-object v0, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine$Firefly;->mLight:Lcom/mediatek/ngin3d/Light;

    const/high16 v1, 0x41200000    # 10.0f

    invoke-virtual {v0, v1}, Lcom/mediatek/ngin3d/Light;->setAttenuationFar(F)V

    .line 469
    iget-object v0, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine$Firefly;->mLight:Lcom/mediatek/ngin3d/Light;

    new-instance v1, Lcom/mediatek/ngin3d/Color;

    const/16 v2, 0x80

    invoke-direct {v1, v4, v4, v2, v4}, Lcom/mediatek/ngin3d/Color;-><init>(IIII)V

    invoke-virtual {v0, v1}, Lcom/mediatek/ngin3d/Light;->setColor(Lcom/mediatek/ngin3d/Color;)V

    .line 470
    iget-object v0, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine$Firefly;->mLight:Lcom/mediatek/ngin3d/Light;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Lcom/mediatek/ngin3d/Light;->setIntensity(F)V

    .line 471
    invoke-static {p1}, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;->access$800(Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;)Lcom/mediatek/ngin3d/Layer;

    move-result-object v0

    new-array v1, v3, [Lcom/mediatek/ngin3d/Actor;

    iget-object v2, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine$Firefly;->mLight:Lcom/mediatek/ngin3d/Light;

    aput-object v2, v1, v5

    invoke-virtual {v0, v1}, Lcom/mediatek/ngin3d/Layer;->add([Lcom/mediatek/ngin3d/Actor;)V

    .line 472
    invoke-virtual {p0, p2}, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine$Firefly;->setPosition(Lcom/mediatek/ngin3d/Point;)V

    .line 473
    return-void
.end method


# virtual methods
.method setBrightness(F)V
    .locals 2
    .param p1, "brightness"    # F

    .prologue
    .line 488
    iget-object v0, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine$Firefly;->mLight:Lcom/mediatek/ngin3d/Light;

    invoke-virtual {v0, p1}, Lcom/mediatek/ngin3d/Light;->setIntensity(F)V

    .line 489
    iget-object v0, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine$Firefly;->mModel:Lcom/mediatek/ngin3d/Glo3D;

    const-string v1, "M_OPACITY"

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/ngin3d/Glo3D;->setMaterialProperty(Ljava/lang/String;F)V

    .line 490
    return-void
.end method

.method setPosition(FFF)V
    .locals 2
    .param p1, "x"    # F
    .param p2, "y"    # F
    .param p3, "z"    # F

    .prologue
    .line 482
    iget-object v0, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine$Firefly;->mPoint:Lcom/mediatek/ngin3d/Point;

    invoke-virtual {v0, p1, p2, p3}, Lcom/mediatek/ngin3d/Point;->set(FFF)V

    .line 483
    iget-object v0, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine$Firefly;->mLight:Lcom/mediatek/ngin3d/Light;

    iget-object v1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine$Firefly;->mPoint:Lcom/mediatek/ngin3d/Point;

    invoke-virtual {v0, v1}, Lcom/mediatek/ngin3d/Light;->setPosition(Lcom/mediatek/ngin3d/Point;)V

    .line 484
    iget-object v0, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine$Firefly;->mModel:Lcom/mediatek/ngin3d/Glo3D;

    iget-object v1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine$Firefly;->mPoint:Lcom/mediatek/ngin3d/Point;

    invoke-virtual {v0, v1}, Lcom/mediatek/ngin3d/Glo3D;->setPosition(Lcom/mediatek/ngin3d/Point;)V

    .line 485
    return-void
.end method

.method setPosition(Lcom/mediatek/ngin3d/Point;)V
    .locals 1
    .param p1, "p"    # Lcom/mediatek/ngin3d/Point;

    .prologue
    .line 476
    iget-object v0, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine$Firefly;->mPoint:Lcom/mediatek/ngin3d/Point;

    invoke-virtual {v0, p1}, Lcom/mediatek/ngin3d/Point;->set(Lcom/mediatek/ngin3d/Point;)V

    .line 477
    iget-object v0, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine$Firefly;->mLight:Lcom/mediatek/ngin3d/Light;

    invoke-virtual {v0, p1}, Lcom/mediatek/ngin3d/Light;->setPosition(Lcom/mediatek/ngin3d/Point;)V

    .line 478
    iget-object v0, p0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine$Firefly;->mModel:Lcom/mediatek/ngin3d/Glo3D;

    invoke-virtual {v0, p1}, Lcom/mediatek/ngin3d/Glo3D;->setPosition(Lcom/mediatek/ngin3d/Point;)V

    .line 479
    return-void
.end method
