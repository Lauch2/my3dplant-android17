.class public Lcom/mediatek/mage/my3dplant/Joint$JointPhysics;
.super Ljava/lang/Object;
.source "Joint.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/mage/my3dplant/Joint;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "JointPhysics"
.end annotation


# instance fields
.field public mDamping:F

.field public mFold:Lcom/mediatek/ngin3d/Quaternion;

.field public mName:Ljava/lang/String;

.field public mSpringLength:F

.field public mSpringStrength:F


# direct methods
.method public constructor <init>(Ljava/lang/String;FFF)V
    .locals 1
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "springLength"    # F
    .param p3, "springStrength"    # F
    .param p4, "damping"    # F

    .prologue
    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 64
    new-instance v0, Lcom/mediatek/ngin3d/Quaternion;

    invoke-direct {v0}, Lcom/mediatek/ngin3d/Quaternion;-><init>()V

    iput-object v0, p0, Lcom/mediatek/mage/my3dplant/Joint$JointPhysics;->mFold:Lcom/mediatek/ngin3d/Quaternion;

    .line 55
    iput-object p1, p0, Lcom/mediatek/mage/my3dplant/Joint$JointPhysics;->mName:Ljava/lang/String;

    .line 56
    iput p2, p0, Lcom/mediatek/mage/my3dplant/Joint$JointPhysics;->mSpringLength:F

    .line 57
    iput p3, p0, Lcom/mediatek/mage/my3dplant/Joint$JointPhysics;->mSpringStrength:F

    .line 58
    iput p4, p0, Lcom/mediatek/mage/my3dplant/Joint$JointPhysics;->mDamping:F

    .line 59
    return-void
.end method
