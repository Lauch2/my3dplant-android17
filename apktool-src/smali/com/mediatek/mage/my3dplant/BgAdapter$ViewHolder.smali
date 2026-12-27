.class Lcom/mediatek/mage/my3dplant/BgAdapter$ViewHolder;
.super Ljava/lang/Object;
.source "BgAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/mage/my3dplant/BgAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ViewHolder"
.end annotation


# instance fields
.field mImageView:Landroid/widget/ImageView;

.field mTitle:Landroid/widget/TextView;

.field final synthetic this$0:Lcom/mediatek/mage/my3dplant/BgAdapter;


# direct methods
.method private constructor <init>(Lcom/mediatek/mage/my3dplant/BgAdapter;)V
    .locals 0

    .prologue
    .line 60
    iput-object p1, p0, Lcom/mediatek/mage/my3dplant/BgAdapter$ViewHolder;->this$0:Lcom/mediatek/mage/my3dplant/BgAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/mediatek/mage/my3dplant/BgAdapter;Lcom/mediatek/mage/my3dplant/BgAdapter$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/mediatek/mage/my3dplant/BgAdapter;
    .param p2, "x1"    # Lcom/mediatek/mage/my3dplant/BgAdapter$1;

    .prologue
    .line 60
    invoke-direct {p0, p1}, Lcom/mediatek/mage/my3dplant/BgAdapter$ViewHolder;-><init>(Lcom/mediatek/mage/my3dplant/BgAdapter;)V

    return-void
.end method
