.class public Lcom/mediatek/mage/my3dplant/Joint$GlobalPhysics;
.super Ljava/lang/Object;
.source "Joint.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/mage/my3dplant/Joint;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "GlobalPhysics"
.end annotation


# instance fields
.field public mExtraDamping:F

.field public mFold:Lcom/mediatek/ngin3d/Quaternion;

.field public mGravity:Lcom/mediatek/ngin3d/Vec3;


# direct methods
.method public constructor <init>()V
    .locals 1

    .prologue
    .line 67
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 68
    new-instance v0, Lcom/mediatek/ngin3d/Vec3;

    invoke-direct {v0}, Lcom/mediatek/ngin3d/Vec3;-><init>()V

    iput-object v0, p0, Lcom/mediatek/mage/my3dplant/Joint$GlobalPhysics;->mGravity:Lcom/mediatek/ngin3d/Vec3;

    .line 69
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/mediatek/mage/my3dplant/Joint$GlobalPhysics;->mExtraDamping:F

    .line 70
    new-instance v0, Lcom/mediatek/ngin3d/Quaternion;

    invoke-direct {v0}, Lcom/mediatek/ngin3d/Quaternion;-><init>()V

    iput-object v0, p0, Lcom/mediatek/mage/my3dplant/Joint$GlobalPhysics;->mFold:Lcom/mediatek/ngin3d/Quaternion;

    return-void
.end method
