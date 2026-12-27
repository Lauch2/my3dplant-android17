.class Lcom/mediatek/mage/my3dplant/SeekBarPreference$1;
.super Ljava/lang/Object;
.source "SeekBarPreference.java"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mediatek/mage/my3dplant/SeekBarPreference;->onCreateDialogView()Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mediatek/mage/my3dplant/SeekBarPreference;


# direct methods
.method constructor <init>(Lcom/mediatek/mage/my3dplant/SeekBarPreference;)V
    .locals 0
    .param p1, "this$0"    # Lcom/mediatek/mage/my3dplant/SeekBarPreference;

    .prologue
    .line 94
    iput-object p1, p0, Lcom/mediatek/mage/my3dplant/SeekBarPreference$1;->this$0:Lcom/mediatek/mage/my3dplant/SeekBarPreference;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 3
    .param p1, "seekBar"    # Landroid/widget/SeekBar;
    .param p2, "progress"    # I
    .param p3, "fromUser"    # Z

    .prologue
    .line 106
    if-eqz p3, :cond_0

    .line 109
    iget-object v0, p0, Lcom/mediatek/mage/my3dplant/SeekBarPreference$1;->this$0:Lcom/mediatek/mage/my3dplant/SeekBarPreference;

    int-to-float v1, p2

    const/high16 v2, 0x42c80000    # 100.0f

    div-float/2addr v1, v2

    const/high16 v2, 0x42b40000    # 90.0f

    mul-float/2addr v1, v2

    const/high16 v2, 0x41200000    # 10.0f

    add-float/2addr v1, v2

    invoke-static {v0, v1}, Lcom/mediatek/mage/my3dplant/SeekBarPreference;->access$002(Lcom/mediatek/mage/my3dplant/SeekBarPreference;F)F

    .line 111
    :cond_0
    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0
    .param p1, "seekBar"    # Landroid/widget/SeekBar;

    .prologue
    .line 102
    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0
    .param p1, "seekBar"    # Landroid/widget/SeekBar;

    .prologue
    .line 98
    return-void
.end method
