.class Lcom/mediatek/mage/my3dplant/BgListPreference$1;
.super Ljava/lang/Object;
.source "BgListPreference.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mediatek/mage/my3dplant/BgListPreference;->onPrepareDialogBuilder(Landroid/app/AlertDialog$Builder;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mediatek/mage/my3dplant/BgListPreference;


# direct methods
.method constructor <init>(Lcom/mediatek/mage/my3dplant/BgListPreference;)V
    .locals 0
    .param p1, "this$0"    # Lcom/mediatek/mage/my3dplant/BgListPreference;

    .prologue
    .line 128
    iput-object p1, p0, Lcom/mediatek/mage/my3dplant/BgListPreference$1;->this$0:Lcom/mediatek/mage/my3dplant/BgListPreference;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2
    .param p1, "dialog"    # Landroid/content/DialogInterface;
    .param p2, "which"    # I

    .prologue
    .line 131
    iget-object v0, p0, Lcom/mediatek/mage/my3dplant/BgListPreference$1;->this$0:Lcom/mediatek/mage/my3dplant/BgListPreference;

    invoke-static {v0, p2}, Lcom/mediatek/mage/my3dplant/BgListPreference;->access$002(Lcom/mediatek/mage/my3dplant/BgListPreference;I)I

    .line 133
    iget-object v0, p0, Lcom/mediatek/mage/my3dplant/BgListPreference$1;->this$0:Lcom/mediatek/mage/my3dplant/BgListPreference;

    const/4 v1, -0x1

    invoke-virtual {v0, p1, v1}, Lcom/mediatek/mage/my3dplant/BgListPreference;->onClick(Landroid/content/DialogInterface;I)V

    .line 134
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 135
    return-void
.end method
