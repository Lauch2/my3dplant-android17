.class public Lcom/mediatek/mage/my3dplant/BgAdapter;
.super Landroid/widget/BaseAdapter;
.source "BgAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/mage/my3dplant/BgAdapter$ViewHolder;
    }
.end annotation


# instance fields
.field private mBgItems:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Lcom/mediatek/mage/my3dplant/BgItem;",
            ">;"
        }
    .end annotation
.end field

.field private mContext:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/util/List;)V
    .locals 0
    .param p1, "context"    # Landroid/content/Context;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List",
            "<",
            "Lcom/mediatek/mage/my3dplant/BgItem;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 55
    .local p2, "items":Ljava/util/List;, "Ljava/util/List<Lcom/mediatek/mage/my3dplant/BgItem;>;"
    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    .line 56
    iput-object p1, p0, Lcom/mediatek/mage/my3dplant/BgAdapter;->mContext:Landroid/content/Context;

    .line 57
    iput-object p2, p0, Lcom/mediatek/mage/my3dplant/BgAdapter;->mBgItems:Ljava/util/List;

    .line 58
    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .prologue
    .line 93
    iget-object v0, p0, Lcom/mediatek/mage/my3dplant/BgAdapter;->mBgItems:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 1
    .param p1, "position"    # I

    .prologue
    .line 98
    iget-object v0, p0, Lcom/mediatek/mage/my3dplant/BgAdapter;->mBgItems:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public getItemId(I)J
    .locals 2
    .param p1, "position"    # I

    .prologue
    .line 103
    iget-object v0, p0, Lcom/mediatek/mage/my3dplant/BgAdapter;->mBgItems:Ljava/util/List;

    invoke-virtual {p0, p1}, Lcom/mediatek/mage/my3dplant/BgAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v0

    int-to-long v0, v0

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 6
    .param p1, "position"    # I
    .param p2, "convertView"    # Landroid/view/View;
    .param p3, "parent"    # Landroid/view/ViewGroup;

    .prologue
    const/4 v5, 0x0

    .line 69
    iget-object v3, p0, Lcom/mediatek/mage/my3dplant/BgAdapter;->mContext:Landroid/content/Context;

    const-string v4, "layout_inflater"

    invoke-virtual {v3, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/LayoutInflater;

    .line 72
    .local v2, "mInflater":Landroid/view/LayoutInflater;
    if-nez p2, :cond_0

    .line 73
    const/high16 v3, 0x7f030000

    invoke-virtual {v2, v3, v5}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p2

    .line 74
    new-instance v1, Lcom/mediatek/mage/my3dplant/BgAdapter$ViewHolder;

    invoke-direct {v1, p0, v5}, Lcom/mediatek/mage/my3dplant/BgAdapter$ViewHolder;-><init>(Lcom/mediatek/mage/my3dplant/BgAdapter;Lcom/mediatek/mage/my3dplant/BgAdapter$1;)V

    .line 75
    .local v1, "holder":Lcom/mediatek/mage/my3dplant/BgAdapter$ViewHolder;
    const v3, 0x7f070001

    invoke-virtual {p2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    iput-object v3, v1, Lcom/mediatek/mage/my3dplant/BgAdapter$ViewHolder;->mTitle:Landroid/widget/TextView;

    .line 77
    const v3, 0x7f070002

    invoke-virtual {p2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/ImageView;

    iput-object v3, v1, Lcom/mediatek/mage/my3dplant/BgAdapter$ViewHolder;->mImageView:Landroid/widget/ImageView;

    .line 79
    invoke-virtual {p2, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 84
    :goto_0
    invoke-virtual {p0, p1}, Lcom/mediatek/mage/my3dplant/BgAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mediatek/mage/my3dplant/BgItem;

    .line 85
    .local v0, "bgItem":Lcom/mediatek/mage/my3dplant/BgItem;
    iget-object v3, v1, Lcom/mediatek/mage/my3dplant/BgAdapter$ViewHolder;->mTitle:Landroid/widget/TextView;

    invoke-virtual {v0}, Lcom/mediatek/mage/my3dplant/BgItem;->getTitle()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 86
    iget-object v3, v1, Lcom/mediatek/mage/my3dplant/BgAdapter$ViewHolder;->mImageView:Landroid/widget/ImageView;

    invoke-virtual {v0}, Lcom/mediatek/mage/my3dplant/BgItem;->getImageId()I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 88
    return-object p2

    .line 81
    .end local v0    # "bgItem":Lcom/mediatek/mage/my3dplant/BgItem;
    .end local v1    # "holder":Lcom/mediatek/mage/my3dplant/BgAdapter$ViewHolder;
    :cond_0
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mediatek/mage/my3dplant/BgAdapter$ViewHolder;

    .restart local v1    # "holder":Lcom/mediatek/mage/my3dplant/BgAdapter$ViewHolder;
    goto :goto_0
.end method
