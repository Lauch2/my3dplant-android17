.class public Lcom/mediatek/mage/my3dplant/BgListPreference;
.super Landroid/preference/ListPreference;
.source "BgListPreference.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "My3dPlant-BgListPref"


# instance fields
.field private mBgList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Lcom/mediatek/mage/my3dplant/BgItem;",
            ">;"
        }
    .end annotation
.end field

.field private mClickedPos:I

.field private mColor:Ljava/lang/String;

.field private mContext:Landroid/content/Context;

.field private mImages:Landroid/content/res/TypedArray;

.field private mTitles:[Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    .line 63
    invoke-direct {p0, p1}, Landroid/preference/ListPreference;-><init>(Landroid/content/Context;)V

    .line 55
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mediatek/mage/my3dplant/BgListPreference;->mBgList:Ljava/util/List;

    .line 64
    invoke-virtual {p0, p1}, Lcom/mediatek/mage/my3dplant/BgListPreference;->init(Landroid/content/Context;)V

    .line 65
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;

    .prologue
    .line 68
    invoke-direct {p0, p1, p2}, Landroid/preference/ListPreference;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 55
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mediatek/mage/my3dplant/BgListPreference;->mBgList:Ljava/util/List;

    .line 69
    invoke-virtual {p0, p1}, Lcom/mediatek/mage/my3dplant/BgListPreference;->init(Landroid/content/Context;)V

    .line 70
    return-void
.end method

.method static synthetic access$002(Lcom/mediatek/mage/my3dplant/BgListPreference;I)I
    .locals 0
    .param p0, "x0"    # Lcom/mediatek/mage/my3dplant/BgListPreference;
    .param p1, "x1"    # I

    .prologue
    .line 53
    iput p1, p0, Lcom/mediatek/mage/my3dplant/BgListPreference;->mClickedPos:I

    return p1
.end method


# virtual methods
.method public init(Landroid/content/Context;)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    .line 73
    iput-object p1, p0, Lcom/mediatek/mage/my3dplant/BgListPreference;->mContext:Landroid/content/Context;

    .line 74
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const/high16 v1, 0x7f050000

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/mage/my3dplant/BgListPreference;->mTitles:[Ljava/lang/String;

    .line 75
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f050001

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->obtainTypedArray(I)Landroid/content/res/TypedArray;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/mage/my3dplant/BgListPreference;->mImages:Landroid/content/res/TypedArray;

    .line 76
    return-void
.end method

.method protected onBindView(Landroid/view/View;)V
    .locals 5
    .param p1, "view"    # Landroid/view/View;

    .prologue
    .line 104
    invoke-super {p0, p1}, Landroid/preference/ListPreference;->onBindView(Landroid/view/View;)V

    .line 106
    const-string v2, "My3dPlant-BgListPref"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "onBindView - Background color: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/mediatek/mage/my3dplant/BgListPreference;->mColor:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 107
    iget-object v2, p0, Lcom/mediatek/mage/my3dplant/BgListPreference;->mContext:Landroid/content/Context;

    iget-object v3, p0, Lcom/mediatek/mage/my3dplant/BgListPreference;->mColor:Ljava/lang/String;

    invoke-static {v2, v3}, Lcom/mediatek/mage/my3dplant/My3dPlantUtil;->findResourceId(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    .line 108
    .local v0, "id":I
    const v2, 0x7f070005

    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    .line 109
    .local v1, "imgView":Landroid/widget/ImageView;
    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 110
    return-void
.end method

.method protected onDialogClosed(Z)V
    .locals 3
    .param p1, "positiveResult"    # Z

    .prologue
    .line 141
    invoke-super {p0, p1}, Landroid/preference/ListPreference;->onDialogClosed(Z)V

    .line 143
    if-eqz p1, :cond_0

    iget v1, p0, Lcom/mediatek/mage/my3dplant/BgListPreference;->mClickedPos:I

    if-ltz v1, :cond_0

    iget-object v1, p0, Lcom/mediatek/mage/my3dplant/BgListPreference;->mImages:Landroid/content/res/TypedArray;

    if-eqz v1, :cond_0

    .line 144
    iget-object v1, p0, Lcom/mediatek/mage/my3dplant/BgListPreference;->mImages:Landroid/content/res/TypedArray;

    iget v2, p0, Lcom/mediatek/mage/my3dplant/BgListPreference;->mClickedPos:I

    invoke-virtual {v1, v2}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 146
    .local v0, "color":Ljava/lang/String;
    invoke-virtual {p0, v0}, Lcom/mediatek/mage/my3dplant/BgListPreference;->callChangeListener(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 147
    invoke-virtual {p0, v0}, Lcom/mediatek/mage/my3dplant/BgListPreference;->setValue(Ljava/lang/String;)V

    .line 150
    .end local v0    # "color":Ljava/lang/String;
    :cond_0
    return-void
.end method

.method protected onGetDefaultValue(Landroid/content/res/TypedArray;I)Ljava/lang/Object;
    .locals 1
    .param p1, "a"    # Landroid/content/res/TypedArray;
    .param p2, "index"    # I

    .prologue
    .line 80
    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method protected onPrepareDialogBuilder(Landroid/app/AlertDialog$Builder;)V
    .locals 6
    .param p1, "builder"    # Landroid/app/AlertDialog$Builder;

    .prologue
    const/4 v3, 0x0

    .line 114
    invoke-super {p0, p1}, Landroid/preference/ListPreference;->onPrepareDialogBuilder(Landroid/app/AlertDialog$Builder;)V

    .line 115
    invoke-virtual {p1, v3, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 116
    invoke-virtual {p1, v3, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 119
    iget-object v3, p0, Lcom/mediatek/mage/my3dplant/BgListPreference;->mBgList:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 120
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    iget-object v3, p0, Lcom/mediatek/mage/my3dplant/BgListPreference;->mTitles:[Ljava/lang/String;

    array-length v3, v3

    if-ge v1, v3, :cond_0

    .line 121
    new-instance v2, Lcom/mediatek/mage/my3dplant/BgItem;

    iget-object v3, p0, Lcom/mediatek/mage/my3dplant/BgListPreference;->mTitles:[Ljava/lang/String;

    aget-object v3, v3, v1

    iget-object v4, p0, Lcom/mediatek/mage/my3dplant/BgListPreference;->mImages:Landroid/content/res/TypedArray;

    const/4 v5, -0x1

    invoke-virtual {v4, v1, v5}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v4

    invoke-direct {v2, v3, v4}, Lcom/mediatek/mage/my3dplant/BgItem;-><init>(Ljava/lang/String;I)V

    .line 122
    .local v2, "item":Lcom/mediatek/mage/my3dplant/BgItem;
    iget-object v3, p0, Lcom/mediatek/mage/my3dplant/BgListPreference;->mBgList:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 120
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 126
    .end local v1    # "i":I
    .end local v2    # "item":Lcom/mediatek/mage/my3dplant/BgItem;
    :cond_0
    new-instance v0, Lcom/mediatek/mage/my3dplant/BgAdapter;

    iget-object v3, p0, Lcom/mediatek/mage/my3dplant/BgListPreference;->mContext:Landroid/content/Context;

    iget-object v4, p0, Lcom/mediatek/mage/my3dplant/BgListPreference;->mBgList:Ljava/util/List;

    invoke-direct {v0, v3, v4}, Lcom/mediatek/mage/my3dplant/BgAdapter;-><init>(Landroid/content/Context;Ljava/util/List;)V

    .line 128
    .local v0, "bgAdapter":Lcom/mediatek/mage/my3dplant/BgAdapter;
    new-instance v3, Lcom/mediatek/mage/my3dplant/BgListPreference$1;

    invoke-direct {v3, p0}, Lcom/mediatek/mage/my3dplant/BgListPreference$1;-><init>(Lcom/mediatek/mage/my3dplant/BgListPreference;)V

    invoke-virtual {p1, v0, v3}, Landroid/app/AlertDialog$Builder;->setAdapter(Landroid/widget/ListAdapter;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 137
    return-void
.end method

.method protected onSetInitialValue(ZLjava/lang/Object;)V
    .locals 1
    .param p1, "restoreValue"    # Z
    .param p2, "defaultValue"    # Ljava/lang/Object;

    .prologue
    .line 86
    if-eqz p1, :cond_0

    iget-object v0, p0, Lcom/mediatek/mage/my3dplant/BgListPreference;->mColor:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/mediatek/mage/my3dplant/BgListPreference;->getPersistedString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .end local p2    # "defaultValue":Ljava/lang/Object;
    :goto_0
    invoke-virtual {p0, p2}, Lcom/mediatek/mage/my3dplant/BgListPreference;->setValue(Ljava/lang/String;)V

    .line 87
    return-void

    .line 86
    .restart local p2    # "defaultValue":Ljava/lang/Object;
    :cond_0
    check-cast p2, Ljava/lang/String;

    goto :goto_0
.end method

.method public setValue(Ljava/lang/String;)V
    .locals 3
    .param p1, "value"    # Ljava/lang/String;

    .prologue
    .line 91
    invoke-virtual {p0}, Lcom/mediatek/mage/my3dplant/BgListPreference;->shouldPersist()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 92
    invoke-virtual {p0, p1}, Lcom/mediatek/mage/my3dplant/BgListPreference;->persistString(Ljava/lang/String;)Z

    .line 95
    :cond_0
    iget-object v0, p0, Lcom/mediatek/mage/my3dplant/BgListPreference;->mColor:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 96
    iput-object p1, p0, Lcom/mediatek/mage/my3dplant/BgListPreference;->mColor:Ljava/lang/String;

    .line 97
    const-string v0, "My3dPlant-BgListPref"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Set persistent background color: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/mediatek/mage/my3dplant/BgListPreference;->mColor:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 98
    invoke-virtual {p0}, Lcom/mediatek/mage/my3dplant/BgListPreference;->notifyChanged()V

    .line 100
    :cond_1
    return-void
.end method
