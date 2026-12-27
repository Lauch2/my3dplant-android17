.class public Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService;
.super Lcom/mediatek/ngin3d/android/StageWallpaperService;
.source "My3dPlantWallpaperService.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 97
    invoke-direct {p0}, Lcom/mediatek/ngin3d/android/StageWallpaperService;-><init>()V

    .line 98
    return-void
.end method


# virtual methods
.method public onCreateEngine()Landroid/service/wallpaper/WallpaperService$Engine;
    .locals 1

    .prologue
    .line 102
    new-instance v0, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;

    invoke-direct {v0, p0}, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService$My3dPlantEngine;-><init>(Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService;)V

    return-object v0
.end method
