.class public Lcom/mediatek/mage/my3dplant/BgItem;
.super Ljava/lang/Object;
.source "BgItem.java"


# instance fields
.field private mImageId:I

.field private mTitle:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .param p1, "title"    # Ljava/lang/String;
    .param p2, "imageId"    # I

    .prologue
    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 45
    iput-object p1, p0, Lcom/mediatek/mage/my3dplant/BgItem;->mTitle:Ljava/lang/String;

    .line 46
    iput p2, p0, Lcom/mediatek/mage/my3dplant/BgItem;->mImageId:I

    .line 47
    return-void
.end method


# virtual methods
.method public getImageId()I
    .locals 1

    .prologue
    .line 62
    iget v0, p0, Lcom/mediatek/mage/my3dplant/BgItem;->mImageId:I

    return v0
.end method

.method public getTitle()Ljava/lang/String;
    .locals 1

    .prologue
    .line 54
    iget-object v0, p0, Lcom/mediatek/mage/my3dplant/BgItem;->mTitle:Ljava/lang/String;

    return-object v0
.end method

.method public setImageId(I)V
    .locals 0
    .param p1, "imageId"    # I

    .prologue
    .line 58
    iput p1, p0, Lcom/mediatek/mage/my3dplant/BgItem;->mImageId:I

    .line 59
    return-void
.end method

.method public setTitle(Ljava/lang/String;)V
    .locals 0
    .param p1, "title"    # Ljava/lang/String;

    .prologue
    .line 50
    iput-object p1, p0, Lcom/mediatek/mage/my3dplant/BgItem;->mTitle:Ljava/lang/String;

    .line 51
    return-void
.end method
