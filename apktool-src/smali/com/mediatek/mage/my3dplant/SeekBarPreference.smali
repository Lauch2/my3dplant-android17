.class public Lcom/mediatek/mage/my3dplant/SeekBarPreference;
.super Landroid/preference/DialogPreference;
.source "SeekBarPreference.java"


# static fields
.field private static final SEEK_PROPORTION:F = 100.0f

.field private static final TAG:Ljava/lang/String; = "My3dPlant-SeekBarPref"


# instance fields
.field private mSeekBarVal:F

.field private mVal:F


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;

    .prologue
    .line 55
    invoke-direct {p0, p1, p2}, Landroid/preference/DialogPreference;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 56
    const v0, 0x7f030002

    invoke-virtual {p0, v0}, Lcom/mediatek/mage/my3dplant/SeekBarPreference;->setDialogLayoutResource(I)V

    .line 57
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;
    .param p3, "defStyleAttr"    # I

    .prologue
    .line 60
    invoke-direct {p0, p1, p2, p3}, Landroid/preference/DialogPreference;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 61
    const v0, 0x7f030002

    invoke-virtual {p0, v0}, Lcom/mediatek/mage/my3dplant/SeekBarPreference;->setDialogLayoutResource(I)V

    .line 62
    return-void
.end method

.method static synthetic access$002(Lcom/mediatek/mage/my3dplant/SeekBarPreference;F)F
    .locals 0
    .param p0, "x0"    # Lcom/mediatek/mage/my3dplant/SeekBarPreference;
    .param p1, "x1"    # F

    .prologue
    .line 48
    iput p1, p0, Lcom/mediatek/mage/my3dplant/SeekBarPreference;->mSeekBarVal:F

    return p1
.end method


# virtual methods
.method protected onCreateDialogView()Landroid/view/View;
    .locals 5

    .prologue
    const/high16 v4, 0x42c80000    # 100.0f

    .line 88
    invoke-super {p0}, Landroid/preference/DialogPreference;->onCreateDialogView()Landroid/view/View;

    move-result-object v1

    .line 90
    .local v1, "view":Landroid/view/View;
    iget v2, p0, Lcom/mediatek/mage/my3dplant/SeekBarPreference;->mVal:F

    mul-float/2addr v2, v4

    const/high16 v3, 0x41200000    # 10.0f

    sub-float/2addr v2, v3

    const/high16 v3, 0x42b40000    # 90.0f

    div-float/2addr v2, v3

    mul-float/2addr v2, v4

    iput v2, p0, Lcom/mediatek/mage/my3dplant/SeekBarPreference;->mSeekBarVal:F

    .line 91
    const v2, 0x7f07000b

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/SeekBar;

    .line 92
    .local v0, "seekbar":Landroid/widget/SeekBar;
    const/16 v2, 0x64

    invoke-virtual {v0, v2}, Landroid/widget/SeekBar;->setMax(I)V

    .line 93
    iget v2, p0, Lcom/mediatek/mage/my3dplant/SeekBarPreference;->mSeekBarVal:F

    float-to-int v2, v2

    invoke-virtual {v0, v2}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 94
    new-instance v2, Lcom/mediatek/mage/my3dplant/SeekBarPreference$1;

    invoke-direct {v2, p0}, Lcom/mediatek/mage/my3dplant/SeekBarPreference$1;-><init>(Lcom/mediatek/mage/my3dplant/SeekBarPreference;)V

    invoke-virtual {v0, v2}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 114
    return-object v1
.end method

.method protected onDialogClosed(Z)V
    .locals 3
    .param p1, "positiveResult"    # Z

    .prologue
    .line 119
    iget v1, p0, Lcom/mediatek/mage/my3dplant/SeekBarPreference;->mSeekBarVal:F

    const/high16 v2, 0x42c80000    # 100.0f

    div-float v0, v1, v2

    .line 120
    .local v0, "newVal":F
    if-eqz p1, :cond_0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/mediatek/mage/my3dplant/SeekBarPreference;->callChangeListener(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 121
    invoke-virtual {p0, v0}, Lcom/mediatek/mage/my3dplant/SeekBarPreference;->setValue(F)V

    .line 123
    :cond_0
    invoke-super {p0, p1}, Landroid/preference/DialogPreference;->onDialogClosed(Z)V

    .line 124
    return-void
.end method

.method protected onGetDefaultValue(Landroid/content/res/TypedArray;I)Ljava/lang/Object;
    .locals 1
    .param p1, "a"    # Landroid/content/res/TypedArray;
    .param p2, "index"    # I

    .prologue
    .line 66
    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    return-object v0
.end method

.method protected onSetInitialValue(ZLjava/lang/Object;)V
    .locals 1
    .param p1, "restoreValue"    # Z
    .param p2, "defaultValue"    # Ljava/lang/Object;

    .prologue
    .line 71
    if-eqz p1, :cond_0

    iget v0, p0, Lcom/mediatek/mage/my3dplant/SeekBarPreference;->mVal:F

    invoke-virtual {p0, v0}, Lcom/mediatek/mage/my3dplant/SeekBarPreference;->getPersistedFloat(F)F

    move-result v0

    .end local p2    # "defaultValue":Ljava/lang/Object;
    :goto_0
    invoke-virtual {p0, v0}, Lcom/mediatek/mage/my3dplant/SeekBarPreference;->setValue(F)V

    .line 72
    return-void

    .line 71
    .restart local p2    # "defaultValue":Ljava/lang/Object;
    :cond_0
    check-cast p2, Ljava/lang/Float;

    .end local p2    # "defaultValue":Ljava/lang/Object;
    invoke-virtual {p2}, Ljava/lang/Float;->floatValue()F

    move-result v0

    goto :goto_0
.end method

.method public setValue(F)V
    .locals 3
    .param p1, "value"    # F

    .prologue
    .line 75
    invoke-virtual {p0}, Lcom/mediatek/mage/my3dplant/SeekBarPreference;->shouldPersist()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 76
    invoke-virtual {p0, p1}, Lcom/mediatek/mage/my3dplant/SeekBarPreference;->persistFloat(F)Z

    .line 79
    :cond_0
    iget v0, p0, Lcom/mediatek/mage/my3dplant/SeekBarPreference;->mVal:F

    cmpl-float v0, p1, v0

    if-eqz v0, :cond_1

    .line 80
    iput p1, p0, Lcom/mediatek/mage/my3dplant/SeekBarPreference;->mVal:F

    .line 81
    const-string v0, "My3dPlant-SeekBarPref"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Set progress value: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/mediatek/mage/my3dplant/SeekBarPreference;->mVal:F

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 82
    invoke-virtual {p0}, Lcom/mediatek/mage/my3dplant/SeekBarPreference;->notifyChanged()V

    .line 84
    :cond_1
    return-void
.end method
