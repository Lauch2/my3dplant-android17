.class public Lcom/mediatek/ngin3d/android/StageWallpaperService;
.super Lcom/mediatek/ngin3d/android/GLWallpaperService;
.source "StageWallpaperService.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/ngin3d/android/StageWallpaperService$StageEngine;,
        Lcom/mediatek/ngin3d/android/StageWallpaperService$StageRenderer;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "StageWallpaper"


# instance fields
.field private mDebugWallpaper:Z


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 61
    invoke-direct {p0}, Lcom/mediatek/ngin3d/android/GLWallpaperService;-><init>()V

    .line 62
    return-void
.end method

.method static synthetic access$1(Lcom/mediatek/ngin3d/android/StageWallpaperService;)Z
    .locals 1

    .prologue
    .line 57
    iget-boolean v0, p0, Lcom/mediatek/ngin3d/android/StageWallpaperService;->mDebugWallpaper:Z

    return v0
.end method

.method static synthetic access$2(Lcom/mediatek/ngin3d/android/StageWallpaperService;Z)V
    .locals 0

    .prologue
    .line 57
    iput-boolean p1, p0, Lcom/mediatek/ngin3d/android/StageWallpaperService;->mDebugWallpaper:Z

    return-void
.end method


# virtual methods
.method public bridge synthetic onCreateEngine()Landroid/service/wallpaper/WallpaperService$Engine;
    .locals 1

    .prologue
    .line 1
    invoke-super {p0}, Lcom/mediatek/ngin3d/android/GLWallpaperService;->onCreateEngine()Landroid/service/wallpaper/WallpaperService$Engine;

    move-result-object v0

    return-object v0
.end method

.method public onDrawFrame(Ljavax/microedition/khronos/opengles/GL10;)V
    .locals 0
    .param p1, "gl"    # Ljavax/microedition/khronos/opengles/GL10;

    .prologue
    .line 65
    return-void
.end method
