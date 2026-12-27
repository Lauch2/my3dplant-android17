.class public Lcom/mediatek/mage/my3dplant/My3dPlantSettings;
.super Landroid/preference/PreferenceActivity;
.source "My3dPlantSettings.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "My3dPlant-Settings"


# instance fields
.field private mListener:Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;


# direct methods
.method public constructor <init>()V
    .locals 1

    .prologue
    .line 47
    invoke-direct {p0}, Landroid/preference/PreferenceActivity;-><init>()V

    .line 61
    new-instance v0, Lcom/mediatek/mage/my3dplant/My3dPlantSettings$1;

    invoke-direct {v0, p0}, Lcom/mediatek/mage/my3dplant/My3dPlantSettings$1;-><init>(Lcom/mediatek/mage/my3dplant/My3dPlantSettings;)V

    iput-object v0, p0, Lcom/mediatek/mage/my3dplant/My3dPlantSettings;->mListener:Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;

    return-void
.end method


# virtual methods
.method public onCreate(Landroid/os/Bundle;)V
    .locals 4
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    .line 52
    invoke-super {p0, p1}, Landroid/preference/PreferenceActivity;->onCreate(Landroid/os/Bundle;)V

    .line 53
    const/high16 v1, 0x7f040000

    invoke-virtual {p0, v1}, Lcom/mediatek/mage/my3dplant/My3dPlantSettings;->addPreferencesFromResource(I)V

    .line 55
    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 55
    .local v0, "sp":Landroid/content/SharedPreferences;
    const-string v2, "firstRunHint"
    const/4 v3, 0x1
    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v1
    if-eqz v1, :cond_hint_done
    const-string v2, "firstRunHintShown"
    const/4 v3, 0x0
    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v1
    if-nez v1, :cond_hint_done
    const-string v1, "Tap the plant center to interact"
    const/4 v2, 0x1
    invoke-static {p0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;
    move-result-object v1
    invoke-virtual {v1}, Landroid/widget/Toast;->show()V
    sget-object v1, Lcom/mediatek/mage/my3dplant/My3dPlantSettings;->TAG:Ljava/lang/String;
    const-string v2, "firstRunHint: shown"
    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v1
    const-string v2, "firstRunHintShown"
    const/4 v3, 0x1
    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;
    move-result-object v1
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V
    :cond_hint_done

    .line 56
    iget-object v1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantSettings;->mListener:Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;

    const-string v2, "enableLight"

    invoke-interface {v1, v0, v2}, Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;->onSharedPreferenceChanged(Landroid/content/SharedPreferences;Ljava/lang/String;)V

    .line 57
    iget-object v1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantSettings;->mListener:Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;

    const-string v2, "chargingAnim"

    invoke-interface {v1, v0, v2}, Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;->onSharedPreferenceChanged(Landroid/content/SharedPreferences;Ljava/lang/String;)V

    .line 58
    iget-object v1, p0, Lcom/mediatek/mage/my3dplant/My3dPlantSettings;->mListener:Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;

    const-string v2, "microDetection"

    invoke-interface {v1, v0, v2}, Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;->onSharedPreferenceChanged(Landroid/content/SharedPreferences;Ljava/lang/String;)V

    .line 59
    return-void
.end method
