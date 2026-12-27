.class public Lcom/mediatek/mage/my3dplant/My3dPlantActivity;
.super Landroid/app/Activity;
.source "My3dPlantActivity.java"


# static fields
.field public static final TAG:Ljava/lang/String; = "My3dPlant-Activity"


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 48
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 6
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    .line 53
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 57
    :try_start_0
    new-instance v2, Landroid/content/Intent;

    const-string v3, "android.service.wallpaper.CHANGE_LIVE_WALLPAPER"

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 58
    .local v2, "intent":Landroid/content/Intent;
    const-string v3, "android.service.wallpaper.extra.LIVE_WALLPAPER_COMPONENT"

    new-instance v4, Landroid/content/ComponentName;

    const-class v5, Lcom/mediatek/mage/my3dplant/My3dPlantWallpaperService;

    invoke-direct {v4, p0, v5}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v2, v3, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 60
    invoke-virtual {p0, v2}, Lcom/mediatek/mage/my3dplant/My3dPlantActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    .line 73
    .end local v2    # "intent":Landroid/content/Intent;
    :goto_0
    invoke-virtual {p0}, Lcom/mediatek/mage/my3dplant/My3dPlantActivity;->finish()V

    .line 74
    return-void

    .line 61
    :catch_0
    move-exception v0

    .line 62
    .local v0, "e1":Landroid/content/ActivityNotFoundException;
    const-string v3, "My3dPlant-Activity"

    const-string v4, "Fail to find activity with action: ACTION_CHANGE_LIVE_WALLPAPER. Re-try with action: ACTION_LIVE_WALLPAPER_CHOOSER"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 66
    :try_start_1
    new-instance v2, Landroid/content/Intent;

    const-string v3, "android.service.wallpaper.LIVE_WALLPAPER_CHOOSER"

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 67
    .restart local v2    # "intent":Landroid/content/Intent;
    invoke-virtual {p0, v2}, Lcom/mediatek/mage/my3dplant/My3dPlantActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_1
    .catch Landroid/content/ActivityNotFoundException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    .line 68
    .end local v2    # "intent":Landroid/content/Intent;
    :catch_1
    move-exception v1

    .line 69
    .local v1, "e2":Landroid/content/ActivityNotFoundException;
    const-string v3, "My3dPlant-Activity"

    const-string v4, "Fail to find activity with action: ACTION_LIVE_WALLPAPER_CHOOSER"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0
.end method
