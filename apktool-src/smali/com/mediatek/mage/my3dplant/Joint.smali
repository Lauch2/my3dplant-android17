.class Lcom/mediatek/mage/my3dplant/Joint;
.super Ljava/lang/Object;
.source "Joint.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/mage/my3dplant/Joint$GlobalPhysics;,
        Lcom/mediatek/mage/my3dplant/Joint$JointPhysics;
    }
.end annotation


# static fields
.field private static final BONE_DIR:Lcom/mediatek/ngin3d/Vec3;

.field private static final BONE_ORTH:Lcom/mediatek/ngin3d/Vec3;


# instance fields
.field public mActorNode:Lcom/mediatek/ngin3d/ActorNode;

.field private mDirection:Lcom/mediatek/ngin3d/Vec3;

.field private mGlobalPhysics:Lcom/mediatek/mage/my3dplant/Joint$GlobalPhysics;

.field private mOriginalRotation:Lcom/mediatek/ngin3d/Quaternion;

.field private mOrthogonalTarget:Lcom/mediatek/ngin3d/Vec3;

.field public mPhysics:Lcom/mediatek/mage/my3dplant/Joint$JointPhysics;

.field private mPrev:Lcom/mediatek/mage/my3dplant/Joint;

.field private mRootiness:F

.field private mRotation:Lcom/mediatek/ngin3d/Rotation;

.field private mSimulate:Z

.field private mTempQuat:Lcom/mediatek/ngin3d/Quaternion;

.field private mTempRot:Lcom/mediatek/ngin3d/Rotation;

.field private mTempVec1:Lcom/mediatek/ngin3d/Vec3;

.field private mTempVec2:Lcom/mediatek/ngin3d/Vec3;

.field private mTempVec3:Lcom/mediatek/ngin3d/Vec3;

.field private mTempVec4:Lcom/mediatek/ngin3d/Vec3;

.field mVelocity:Lcom/mediatek/ngin3d/Vec3;

.field private mWorldEndPosition:Lcom/mediatek/ngin3d/Vec3;

.field private mWorldPosition:Lcom/mediatek/ngin3d/Vec3;

.field private mWorldRotation:Lcom/mediatek/ngin3d/Quaternion;

.field private mWorldSpringPosition:Lcom/mediatek/ngin3d/Vec3;

.field private mWorldSpringRotation:Lcom/mediatek/ngin3d/Quaternion;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 50
    sget-object v0, Lcom/mediatek/ngin3d/Vec3;->X_AXIS:Lcom/mediatek/ngin3d/Vec3;

    sput-object v0, Lcom/mediatek/mage/my3dplant/Joint;->BONE_DIR:Lcom/mediatek/ngin3d/Vec3;

    .line 51
    sget-object v0, Lcom/mediatek/ngin3d/Vec3;->Y_AXIS:Lcom/mediatek/ngin3d/Vec3;

    sput-object v0, Lcom/mediatek/mage/my3dplant/Joint;->BONE_ORTH:Lcom/mediatek/ngin3d/Vec3;

    return-void
.end method

.method public constructor <init>(Lcom/mediatek/ngin3d/ActorNode;Lcom/mediatek/mage/my3dplant/Joint;FFFFFFFLcom/mediatek/mage/my3dplant/Joint$JointPhysics;Lcom/mediatek/mage/my3dplant/Joint$GlobalPhysics;)V
    .locals 11
    .param p1, "actorNode"    # Lcom/mediatek/ngin3d/ActorNode;
    .param p2, "prev"    # Lcom/mediatek/mage/my3dplant/Joint;
    .param p3, "x"    # F
    .param p4, "y"    # F
    .param p5, "z"    # F
    .param p6, "a"    # F
    .param p7, "b"    # F
    .param p8, "c"    # F
    .param p9, "d"    # F
    .param p10, "physics"    # Lcom/mediatek/mage/my3dplant/Joint$JointPhysics;
    .param p11, "globalPhysics"    # Lcom/mediatek/mage/my3dplant/Joint$GlobalPhysics;

    .prologue
    .line 114
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 76
    new-instance v4, Lcom/mediatek/ngin3d/Quaternion;

    invoke-direct {v4}, Lcom/mediatek/ngin3d/Quaternion;-><init>()V

    iput-object v4, p0, Lcom/mediatek/mage/my3dplant/Joint;->mOriginalRotation:Lcom/mediatek/ngin3d/Quaternion;

    .line 80
    new-instance v4, Lcom/mediatek/ngin3d/Rotation;

    invoke-direct {v4}, Lcom/mediatek/ngin3d/Rotation;-><init>()V

    iput-object v4, p0, Lcom/mediatek/mage/my3dplant/Joint;->mRotation:Lcom/mediatek/ngin3d/Rotation;

    .line 84
    const/4 v4, 0x0

    iput-boolean v4, p0, Lcom/mediatek/mage/my3dplant/Joint;->mSimulate:Z

    .line 86
    new-instance v4, Lcom/mediatek/ngin3d/Vec3;

    invoke-direct {v4}, Lcom/mediatek/ngin3d/Vec3;-><init>()V

    iput-object v4, p0, Lcom/mediatek/mage/my3dplant/Joint;->mWorldPosition:Lcom/mediatek/ngin3d/Vec3;

    .line 87
    new-instance v4, Lcom/mediatek/ngin3d/Quaternion;

    invoke-direct {v4}, Lcom/mediatek/ngin3d/Quaternion;-><init>()V

    iput-object v4, p0, Lcom/mediatek/mage/my3dplant/Joint;->mWorldRotation:Lcom/mediatek/ngin3d/Quaternion;

    .line 88
    new-instance v4, Lcom/mediatek/ngin3d/Quaternion;

    invoke-direct {v4}, Lcom/mediatek/ngin3d/Quaternion;-><init>()V

    iput-object v4, p0, Lcom/mediatek/mage/my3dplant/Joint;->mWorldSpringRotation:Lcom/mediatek/ngin3d/Quaternion;

    .line 90
    new-instance v4, Lcom/mediatek/ngin3d/Vec3;

    invoke-direct {v4}, Lcom/mediatek/ngin3d/Vec3;-><init>()V

    iput-object v4, p0, Lcom/mediatek/mage/my3dplant/Joint;->mWorldEndPosition:Lcom/mediatek/ngin3d/Vec3;

    .line 91
    new-instance v4, Lcom/mediatek/ngin3d/Vec3;

    invoke-direct {v4}, Lcom/mediatek/ngin3d/Vec3;-><init>()V

    iput-object v4, p0, Lcom/mediatek/mage/my3dplant/Joint;->mWorldSpringPosition:Lcom/mediatek/ngin3d/Vec3;

    .line 92
    new-instance v4, Lcom/mediatek/ngin3d/Vec3;

    invoke-direct {v4}, Lcom/mediatek/ngin3d/Vec3;-><init>()V

    iput-object v4, p0, Lcom/mediatek/mage/my3dplant/Joint;->mDirection:Lcom/mediatek/ngin3d/Vec3;

    .line 93
    new-instance v4, Lcom/mediatek/ngin3d/Vec3;

    invoke-direct {v4}, Lcom/mediatek/ngin3d/Vec3;-><init>()V

    iput-object v4, p0, Lcom/mediatek/mage/my3dplant/Joint;->mOrthogonalTarget:Lcom/mediatek/ngin3d/Vec3;

    .line 95
    new-instance v4, Lcom/mediatek/ngin3d/Vec3;

    invoke-direct {v4}, Lcom/mediatek/ngin3d/Vec3;-><init>()V

    iput-object v4, p0, Lcom/mediatek/mage/my3dplant/Joint;->mVelocity:Lcom/mediatek/ngin3d/Vec3;

    .line 97
    new-instance v4, Lcom/mediatek/ngin3d/Vec3;

    invoke-direct {v4}, Lcom/mediatek/ngin3d/Vec3;-><init>()V

    iput-object v4, p0, Lcom/mediatek/mage/my3dplant/Joint;->mTempVec1:Lcom/mediatek/ngin3d/Vec3;

    .line 98
    new-instance v4, Lcom/mediatek/ngin3d/Vec3;

    invoke-direct {v4}, Lcom/mediatek/ngin3d/Vec3;-><init>()V

    iput-object v4, p0, Lcom/mediatek/mage/my3dplant/Joint;->mTempVec2:Lcom/mediatek/ngin3d/Vec3;

    .line 99
    new-instance v4, Lcom/mediatek/ngin3d/Vec3;

    invoke-direct {v4}, Lcom/mediatek/ngin3d/Vec3;-><init>()V

    iput-object v4, p0, Lcom/mediatek/mage/my3dplant/Joint;->mTempVec3:Lcom/mediatek/ngin3d/Vec3;

    .line 100
    new-instance v4, Lcom/mediatek/ngin3d/Vec3;

    invoke-direct {v4}, Lcom/mediatek/ngin3d/Vec3;-><init>()V

    iput-object v4, p0, Lcom/mediatek/mage/my3dplant/Joint;->mTempVec4:Lcom/mediatek/ngin3d/Vec3;

    .line 101
    new-instance v4, Lcom/mediatek/ngin3d/Quaternion;

    invoke-direct {v4}, Lcom/mediatek/ngin3d/Quaternion;-><init>()V

    iput-object v4, p0, Lcom/mediatek/mage/my3dplant/Joint;->mTempQuat:Lcom/mediatek/ngin3d/Quaternion;

    .line 102
    new-instance v4, Lcom/mediatek/ngin3d/Rotation;

    invoke-direct {v4}, Lcom/mediatek/ngin3d/Rotation;-><init>()V

    iput-object v4, p0, Lcom/mediatek/mage/my3dplant/Joint;->mTempRot:Lcom/mediatek/ngin3d/Rotation;

    .line 115
    iput-object p1, p0, Lcom/mediatek/mage/my3dplant/Joint;->mActorNode:Lcom/mediatek/ngin3d/ActorNode;

    .line 116
    move-object/from16 v0, p10

    iput-object v0, p0, Lcom/mediatek/mage/my3dplant/Joint;->mPhysics:Lcom/mediatek/mage/my3dplant/Joint$JointPhysics;

    .line 117
    move-object/from16 v0, p11

    iput-object v0, p0, Lcom/mediatek/mage/my3dplant/Joint;->mGlobalPhysics:Lcom/mediatek/mage/my3dplant/Joint$GlobalPhysics;

    .line 118
    const/4 p4, 0x0

    .line 119
    const/16 p5, 0x0

    .line 121
    iput-object p2, p0, Lcom/mediatek/mage/my3dplant/Joint;->mPrev:Lcom/mediatek/mage/my3dplant/Joint;

    .line 122
    iget-object v4, p0, Lcom/mediatek/mage/my3dplant/Joint;->mOriginalRotation:Lcom/mediatek/ngin3d/Quaternion;

    move/from16 v0, p6

    move/from16 v1, p7

    move/from16 v2, p8

    move/from16 v3, p9

    invoke-virtual {v4, v0, v1, v2, v3}, Lcom/mediatek/ngin3d/Quaternion;->set(FFFF)Lcom/mediatek/ngin3d/Quaternion;

    .line 123
    iget-object v4, p0, Lcom/mediatek/mage/my3dplant/Joint;->mRotation:Lcom/mediatek/ngin3d/Rotation;

    const/4 v9, 0x0

    move/from16 v5, p6

    move/from16 v6, p7

    move/from16 v7, p8

    move/from16 v8, p9

    invoke-virtual/range {v4 .. v9}, Lcom/mediatek/ngin3d/Rotation;->set(FFFFZ)V

    .line 124
    iget-object v4, p0, Lcom/mediatek/mage/my3dplant/Joint;->mWorldRotation:Lcom/mediatek/ngin3d/Quaternion;

    move/from16 v0, p6

    move/from16 v1, p7

    move/from16 v2, p8

    move/from16 v3, p9

    invoke-virtual {v4, v0, v1, v2, v3}, Lcom/mediatek/ngin3d/Quaternion;->set(FFFF)Lcom/mediatek/ngin3d/Quaternion;

    .line 126
    iget-object v4, p0, Lcom/mediatek/mage/my3dplant/Joint;->mDirection:Lcom/mediatek/ngin3d/Vec3;

    move-object/from16 v0, p10

    iget v5, v0, Lcom/mediatek/mage/my3dplant/Joint$JointPhysics;->mSpringLength:F

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-virtual {v4, v5, v6, v7}, Lcom/mediatek/ngin3d/Vec3;->set(FFF)V

    .line 128
    iget-object v4, p0, Lcom/mediatek/mage/my3dplant/Joint;->mOriginalRotation:Lcom/mediatek/ngin3d/Quaternion;

    sget-object v5, Lcom/mediatek/mage/my3dplant/Joint;->BONE_ORTH:Lcom/mediatek/ngin3d/Vec3;

    invoke-virtual {v4, v5}, Lcom/mediatek/ngin3d/Quaternion;->applyTo(Lcom/mediatek/ngin3d/Vec3;)Lcom/mediatek/ngin3d/Vec3;

    move-result-object v4

    iput-object v4, p0, Lcom/mediatek/mage/my3dplant/Joint;->mOrthogonalTarget:Lcom/mediatek/ngin3d/Vec3;

    .line 129
    if-eqz p2, :cond_0

    .line 130
    const/4 v4, 0x1

    iput-boolean v4, p2, Lcom/mediatek/mage/my3dplant/Joint;->mSimulate:Z

    .line 131
    iget-object v4, p0, Lcom/mediatek/mage/my3dplant/Joint;->mPrev:Lcom/mediatek/mage/my3dplant/Joint;

    iget-object v4, v4, Lcom/mediatek/mage/my3dplant/Joint;->mWorldEndPosition:Lcom/mediatek/ngin3d/Vec3;

    move/from16 v0, p5

    invoke-virtual {v4, p3, p4, v0}, Lcom/mediatek/ngin3d/Vec3;->set(FFF)V

    .line 132
    new-instance v10, Lcom/mediatek/ngin3d/Vec3;

    move/from16 v0, p5

    invoke-direct {v10, p3, p4, v0}, Lcom/mediatek/ngin3d/Vec3;-><init>(FFF)V

    .line 133
    .local v10, "dir":Lcom/mediatek/ngin3d/Vec3;
    invoke-virtual {v10}, Lcom/mediatek/ngin3d/Vec3;->getLength()F

    move-result v4

    const v5, 0x3a83126f    # 0.001f

    cmpl-float v4, v4, v5

    if-lez v4, :cond_0

    .line 135
    iget-object v4, p0, Lcom/mediatek/mage/my3dplant/Joint;->mPrev:Lcom/mediatek/mage/my3dplant/Joint;

    iget-object v5, p0, Lcom/mediatek/mage/my3dplant/Joint;->mPrev:Lcom/mediatek/mage/my3dplant/Joint;

    iget-object v5, v5, Lcom/mediatek/mage/my3dplant/Joint;->mOriginalRotation:Lcom/mediatek/ngin3d/Quaternion;

    sget-object v6, Lcom/mediatek/mage/my3dplant/Joint;->BONE_ORTH:Lcom/mediatek/ngin3d/Vec3;

    invoke-virtual {v5, v6}, Lcom/mediatek/ngin3d/Quaternion;->applyTo(Lcom/mediatek/ngin3d/Vec3;)Lcom/mediatek/ngin3d/Vec3;

    move-result-object v5

    iput-object v5, v4, Lcom/mediatek/mage/my3dplant/Joint;->mOrthogonalTarget:Lcom/mediatek/ngin3d/Vec3;

    .line 138
    .end local v10    # "dir":Lcom/mediatek/ngin3d/Vec3;
    :cond_0
    :goto_0
    if-eqz p2, :cond_1

    .line 139
    iget v4, p2, Lcom/mediatek/mage/my3dplant/Joint;->mRootiness:F

    const/high16 v5, 0x3f800000    # 1.0f

    add-float/2addr v4, v5

    iput v4, p2, Lcom/mediatek/mage/my3dplant/Joint;->mRootiness:F

    .line 140
    iget-object p2, p2, Lcom/mediatek/mage/my3dplant/Joint;->mPrev:Lcom/mediatek/mage/my3dplant/Joint;

    goto :goto_0

    .line 142
    :cond_1
    return-void
.end method


# virtual methods
.method public setRotation(Lcom/mediatek/ngin3d/Quaternion;)V
    .locals 2
    .param p1, "r"    # Lcom/mediatek/ngin3d/Quaternion;

    .prologue
    .line 258
    iget-object v0, p0, Lcom/mediatek/mage/my3dplant/Joint;->mOriginalRotation:Lcom/mediatek/ngin3d/Quaternion;

    invoke-virtual {v0, p1}, Lcom/mediatek/ngin3d/Quaternion;->set(Lcom/mediatek/ngin3d/Quaternion;)Lcom/mediatek/ngin3d/Quaternion;

    .line 259
    iget-object v0, p0, Lcom/mediatek/mage/my3dplant/Joint;->mRotation:Lcom/mediatek/ngin3d/Rotation;

    invoke-virtual {v0}, Lcom/mediatek/ngin3d/Rotation;->getQuaternion()Lcom/mediatek/ngin3d/Quaternion;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mediatek/ngin3d/Quaternion;->set(Lcom/mediatek/ngin3d/Quaternion;)Lcom/mediatek/ngin3d/Quaternion;

    .line 260
    iget-object v0, p0, Lcom/mediatek/mage/my3dplant/Joint;->mWorldRotation:Lcom/mediatek/ngin3d/Quaternion;

    invoke-virtual {v0, p1}, Lcom/mediatek/ngin3d/Quaternion;->set(Lcom/mediatek/ngin3d/Quaternion;)Lcom/mediatek/ngin3d/Quaternion;

    .line 261
    iget-object v0, p0, Lcom/mediatek/mage/my3dplant/Joint;->mActorNode:Lcom/mediatek/ngin3d/ActorNode;

    iget-object v1, p0, Lcom/mediatek/mage/my3dplant/Joint;->mRotation:Lcom/mediatek/ngin3d/Rotation;

    invoke-virtual {v0, v1}, Lcom/mediatek/ngin3d/ActorNode;->setRotation(Lcom/mediatek/ngin3d/Rotation;)V

    .line 262
    return-void
.end method

.method public updateNodePosition()V
    .locals 10

    .prologue
    const v9, -0x41b33333    # -0.2f

    const v8, 0x3c23d70a    # 0.01f

    .line 169
    iget-object v4, p0, Lcom/mediatek/mage/my3dplant/Joint;->mPrev:Lcom/mediatek/mage/my3dplant/Joint;

    if-eqz v4, :cond_2

    iget-boolean v4, p0, Lcom/mediatek/mage/my3dplant/Joint;->mSimulate:Z

    if-eqz v4, :cond_2

    .line 171
    iget-object v4, p0, Lcom/mediatek/mage/my3dplant/Joint;->mTempVec1:Lcom/mediatek/ngin3d/Vec3;

    iget-object v5, p0, Lcom/mediatek/mage/my3dplant/Joint;->mWorldEndPosition:Lcom/mediatek/ngin3d/Vec3;

    invoke-virtual {v4, v5}, Lcom/mediatek/ngin3d/Vec3;->set(Lcom/mediatek/ngin3d/Point;)V

    .line 172
    iget-object v4, p0, Lcom/mediatek/mage/my3dplant/Joint;->mPhysics:Lcom/mediatek/mage/my3dplant/Joint$JointPhysics;

    iget v4, v4, Lcom/mediatek/mage/my3dplant/Joint$JointPhysics;->mDamping:F

    iget-object v5, p0, Lcom/mediatek/mage/my3dplant/Joint;->mGlobalPhysics:Lcom/mediatek/mage/my3dplant/Joint$GlobalPhysics;

    iget v5, v5, Lcom/mediatek/mage/my3dplant/Joint$GlobalPhysics;->mExtraDamping:F

    mul-float v0, v4, v5

    .line 173
    .local v0, "damping":F
    iget-object v4, p0, Lcom/mediatek/mage/my3dplant/Joint;->mPhysics:Lcom/mediatek/mage/my3dplant/Joint$JointPhysics;

    iget v2, v4, Lcom/mediatek/mage/my3dplant/Joint$JointPhysics;->mSpringStrength:F

    .line 174
    .local v2, "springStrength":F
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    const/4 v4, 0x4

    if-eq v1, v4, :cond_1

    .line 175
    iget-object v4, p0, Lcom/mediatek/mage/my3dplant/Joint;->mVelocity:Lcom/mediatek/ngin3d/Vec3;

    iget v5, v4, Lcom/mediatek/ngin3d/Vec3;->x:F

    iget-object v6, p0, Lcom/mediatek/mage/my3dplant/Joint;->mGlobalPhysics:Lcom/mediatek/mage/my3dplant/Joint$GlobalPhysics;

    iget-object v6, v6, Lcom/mediatek/mage/my3dplant/Joint$GlobalPhysics;->mGravity:Lcom/mediatek/ngin3d/Vec3;

    iget v6, v6, Lcom/mediatek/ngin3d/Vec3;->x:F

    add-float/2addr v5, v6

    iput v5, v4, Lcom/mediatek/ngin3d/Vec3;->x:F

    .line 176
    iget-object v4, p0, Lcom/mediatek/mage/my3dplant/Joint;->mVelocity:Lcom/mediatek/ngin3d/Vec3;

    iget v5, v4, Lcom/mediatek/ngin3d/Vec3;->y:F

    iget-object v6, p0, Lcom/mediatek/mage/my3dplant/Joint;->mGlobalPhysics:Lcom/mediatek/mage/my3dplant/Joint$GlobalPhysics;

    iget-object v6, v6, Lcom/mediatek/mage/my3dplant/Joint$GlobalPhysics;->mGravity:Lcom/mediatek/ngin3d/Vec3;

    iget v6, v6, Lcom/mediatek/ngin3d/Vec3;->y:F

    add-float/2addr v5, v6

    iput v5, v4, Lcom/mediatek/ngin3d/Vec3;->y:F

    .line 177
    iget-object v4, p0, Lcom/mediatek/mage/my3dplant/Joint;->mVelocity:Lcom/mediatek/ngin3d/Vec3;

    iget v5, v4, Lcom/mediatek/ngin3d/Vec3;->z:F

    iget-object v6, p0, Lcom/mediatek/mage/my3dplant/Joint;->mGlobalPhysics:Lcom/mediatek/mage/my3dplant/Joint$GlobalPhysics;

    iget-object v6, v6, Lcom/mediatek/mage/my3dplant/Joint$GlobalPhysics;->mGravity:Lcom/mediatek/ngin3d/Vec3;

    iget v6, v6, Lcom/mediatek/ngin3d/Vec3;->z:F

    add-float/2addr v5, v6

    iput v5, v4, Lcom/mediatek/ngin3d/Vec3;->z:F

    .line 179
    const/high16 v4, 0x3f800000    # 1.0f

    iget v5, p0, Lcom/mediatek/mage/my3dplant/Joint;->mRootiness:F

    div-float/2addr v4, v5

    const/high16 v5, 0x3f000000    # 0.5f

    add-float/2addr v4, v5

    mul-float v3, v2, v4

    .line 181
    .local v3, "strength":F
    iget-object v4, p0, Lcom/mediatek/mage/my3dplant/Joint;->mVelocity:Lcom/mediatek/ngin3d/Vec3;

    iget v5, v4, Lcom/mediatek/ngin3d/Vec3;->x:F

    iget-object v6, p0, Lcom/mediatek/mage/my3dplant/Joint;->mWorldSpringPosition:Lcom/mediatek/ngin3d/Vec3;

    iget v6, v6, Lcom/mediatek/ngin3d/Vec3;->x:F

    iget-object v7, p0, Lcom/mediatek/mage/my3dplant/Joint;->mWorldEndPosition:Lcom/mediatek/ngin3d/Vec3;

    iget v7, v7, Lcom/mediatek/ngin3d/Vec3;->x:F

    sub-float/2addr v6, v7

    mul-float/2addr v6, v3

    add-float/2addr v5, v6

    iput v5, v4, Lcom/mediatek/ngin3d/Vec3;->x:F

    .line 182
    iget-object v4, p0, Lcom/mediatek/mage/my3dplant/Joint;->mVelocity:Lcom/mediatek/ngin3d/Vec3;

    iget v5, v4, Lcom/mediatek/ngin3d/Vec3;->y:F

    iget-object v6, p0, Lcom/mediatek/mage/my3dplant/Joint;->mWorldSpringPosition:Lcom/mediatek/ngin3d/Vec3;

    iget v6, v6, Lcom/mediatek/ngin3d/Vec3;->y:F

    iget-object v7, p0, Lcom/mediatek/mage/my3dplant/Joint;->mWorldEndPosition:Lcom/mediatek/ngin3d/Vec3;

    iget v7, v7, Lcom/mediatek/ngin3d/Vec3;->y:F

    sub-float/2addr v6, v7

    mul-float/2addr v6, v3

    add-float/2addr v5, v6

    iput v5, v4, Lcom/mediatek/ngin3d/Vec3;->y:F

    .line 183
    iget-object v4, p0, Lcom/mediatek/mage/my3dplant/Joint;->mVelocity:Lcom/mediatek/ngin3d/Vec3;

    iget v5, v4, Lcom/mediatek/ngin3d/Vec3;->z:F

    iget-object v6, p0, Lcom/mediatek/mage/my3dplant/Joint;->mWorldSpringPosition:Lcom/mediatek/ngin3d/Vec3;

    iget v6, v6, Lcom/mediatek/ngin3d/Vec3;->z:F

    iget-object v7, p0, Lcom/mediatek/mage/my3dplant/Joint;->mWorldEndPosition:Lcom/mediatek/ngin3d/Vec3;

    iget v7, v7, Lcom/mediatek/ngin3d/Vec3;->z:F

    sub-float/2addr v6, v7

    mul-float/2addr v6, v3

    add-float/2addr v5, v6

    iput v5, v4, Lcom/mediatek/ngin3d/Vec3;->z:F

    .line 185
    iget-object v4, p0, Lcom/mediatek/mage/my3dplant/Joint;->mVelocity:Lcom/mediatek/ngin3d/Vec3;

    iget v5, v4, Lcom/mediatek/ngin3d/Vec3;->x:F

    mul-float/2addr v5, v0

    iput v5, v4, Lcom/mediatek/ngin3d/Vec3;->x:F

    .line 186
    iget-object v4, p0, Lcom/mediatek/mage/my3dplant/Joint;->mVelocity:Lcom/mediatek/ngin3d/Vec3;

    iget v5, v4, Lcom/mediatek/ngin3d/Vec3;->y:F

    mul-float/2addr v5, v0

    iput v5, v4, Lcom/mediatek/ngin3d/Vec3;->y:F

    .line 187
    iget-object v4, p0, Lcom/mediatek/mage/my3dplant/Joint;->mVelocity:Lcom/mediatek/ngin3d/Vec3;

    iget v5, v4, Lcom/mediatek/ngin3d/Vec3;->z:F

    mul-float/2addr v5, v0

    iput v5, v4, Lcom/mediatek/ngin3d/Vec3;->z:F

    .line 188
    iget-object v4, p0, Lcom/mediatek/mage/my3dplant/Joint;->mWorldEndPosition:Lcom/mediatek/ngin3d/Vec3;

    iget v5, v4, Lcom/mediatek/ngin3d/Vec3;->x:F

    iget-object v6, p0, Lcom/mediatek/mage/my3dplant/Joint;->mVelocity:Lcom/mediatek/ngin3d/Vec3;

    iget v6, v6, Lcom/mediatek/ngin3d/Vec3;->x:F

    mul-float/2addr v6, v8

    add-float/2addr v5, v6

    iput v5, v4, Lcom/mediatek/ngin3d/Vec3;->x:F

    .line 189
    iget-object v4, p0, Lcom/mediatek/mage/my3dplant/Joint;->mWorldEndPosition:Lcom/mediatek/ngin3d/Vec3;

    iget v5, v4, Lcom/mediatek/ngin3d/Vec3;->y:F

    iget-object v6, p0, Lcom/mediatek/mage/my3dplant/Joint;->mVelocity:Lcom/mediatek/ngin3d/Vec3;

    iget v6, v6, Lcom/mediatek/ngin3d/Vec3;->y:F

    mul-float/2addr v6, v8

    add-float/2addr v5, v6

    iput v5, v4, Lcom/mediatek/ngin3d/Vec3;->y:F

    .line 190
    iget-object v4, p0, Lcom/mediatek/mage/my3dplant/Joint;->mWorldEndPosition:Lcom/mediatek/ngin3d/Vec3;

    iget v5, v4, Lcom/mediatek/ngin3d/Vec3;->z:F

    iget-object v6, p0, Lcom/mediatek/mage/my3dplant/Joint;->mVelocity:Lcom/mediatek/ngin3d/Vec3;

    iget v6, v6, Lcom/mediatek/ngin3d/Vec3;->z:F

    mul-float/2addr v6, v8

    add-float/2addr v5, v6

    iput v5, v4, Lcom/mediatek/ngin3d/Vec3;->z:F

    .line 191
    iget-object v4, p0, Lcom/mediatek/mage/my3dplant/Joint;->mWorldEndPosition:Lcom/mediatek/ngin3d/Vec3;

    iget v4, v4, Lcom/mediatek/ngin3d/Vec3;->z:F

    cmpg-float v4, v4, v9

    if-gez v4, :cond_0

    .line 192
    iget-object v4, p0, Lcom/mediatek/mage/my3dplant/Joint;->mWorldEndPosition:Lcom/mediatek/ngin3d/Vec3;

    iput v9, v4, Lcom/mediatek/ngin3d/Vec3;->z:F

    .line 193
    iget-object v4, p0, Lcom/mediatek/mage/my3dplant/Joint;->mVelocity:Lcom/mediatek/ngin3d/Vec3;

    const/4 v5, 0x0

    iput v5, v4, Lcom/mediatek/ngin3d/Vec3;->z:F

    .line 174
    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_0

    .line 202
    .end local v3    # "strength":F
    :cond_1
    iget-object v4, p0, Lcom/mediatek/mage/my3dplant/Joint;->mTempVec2:Lcom/mediatek/ngin3d/Vec3;

    iget-object v5, p0, Lcom/mediatek/mage/my3dplant/Joint;->mTempVec1:Lcom/mediatek/ngin3d/Vec3;

    iget-object v6, p0, Lcom/mediatek/mage/my3dplant/Joint;->mPrev:Lcom/mediatek/mage/my3dplant/Joint;

    iget-object v6, v6, Lcom/mediatek/mage/my3dplant/Joint;->mWorldEndPosition:Lcom/mediatek/ngin3d/Vec3;

    invoke-static {v4, v5, v6}, Lcom/mediatek/mage/my3dplant/MathUtil;->setVectorToDifferenceOf(Lcom/mediatek/ngin3d/Vec3;Lcom/mediatek/ngin3d/Vec3;Lcom/mediatek/ngin3d/Vec3;)Lcom/mediatek/ngin3d/Vec3;

    .line 204
    iget-object v4, p0, Lcom/mediatek/mage/my3dplant/Joint;->mTempVec3:Lcom/mediatek/ngin3d/Vec3;

    iget-object v5, p0, Lcom/mediatek/mage/my3dplant/Joint;->mWorldEndPosition:Lcom/mediatek/ngin3d/Vec3;

    iget-object v6, p0, Lcom/mediatek/mage/my3dplant/Joint;->mPrev:Lcom/mediatek/mage/my3dplant/Joint;

    iget-object v6, v6, Lcom/mediatek/mage/my3dplant/Joint;->mWorldEndPosition:Lcom/mediatek/ngin3d/Vec3;

    invoke-static {v4, v5, v6}, Lcom/mediatek/mage/my3dplant/MathUtil;->setVectorToDifferenceOf(Lcom/mediatek/ngin3d/Vec3;Lcom/mediatek/ngin3d/Vec3;Lcom/mediatek/ngin3d/Vec3;)Lcom/mediatek/ngin3d/Vec3;

    .line 205
    iget-object v4, p0, Lcom/mediatek/mage/my3dplant/Joint;->mWorldRotation:Lcom/mediatek/ngin3d/Quaternion;

    iget-object v5, p0, Lcom/mediatek/mage/my3dplant/Joint;->mTempQuat:Lcom/mediatek/ngin3d/Quaternion;

    iget-object v6, p0, Lcom/mediatek/mage/my3dplant/Joint;->mTempVec2:Lcom/mediatek/ngin3d/Vec3;

    iget-object v7, p0, Lcom/mediatek/mage/my3dplant/Joint;->mTempVec3:Lcom/mediatek/ngin3d/Vec3;

    invoke-static {v5, v6, v7}, Lcom/mediatek/mage/my3dplant/MathUtil;->setQuaternionFromTo(Lcom/mediatek/ngin3d/Quaternion;Lcom/mediatek/ngin3d/Vec3;Lcom/mediatek/ngin3d/Vec3;)Lcom/mediatek/ngin3d/Quaternion;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/mediatek/ngin3d/Quaternion;->multiply(Lcom/mediatek/ngin3d/Quaternion;)Lcom/mediatek/ngin3d/Quaternion;

    .line 208
    .end local v0    # "damping":F
    .end local v1    # "i":I
    .end local v2    # "springStrength":F
    :cond_2
    return-void
.end method

.method public updateNodeRotation()V
    .locals 7

    .prologue
    .line 211
    iget-object v2, p0, Lcom/mediatek/mage/my3dplant/Joint;->mPrev:Lcom/mediatek/mage/my3dplant/Joint;

    if-eqz v2, :cond_0

    iget-boolean v2, p0, Lcom/mediatek/mage/my3dplant/Joint;->mSimulate:Z

    if-eqz v2, :cond_0

    .line 212
    iget-object v2, p0, Lcom/mediatek/mage/my3dplant/Joint;->mRotation:Lcom/mediatek/ngin3d/Rotation;

    invoke-virtual {v2}, Lcom/mediatek/ngin3d/Rotation;->getQuaternion()Lcom/mediatek/ngin3d/Quaternion;

    move-result-object v1

    .line 213
    .local v1, "qRot":Lcom/mediatek/ngin3d/Quaternion;
    iget-object v2, p0, Lcom/mediatek/mage/my3dplant/Joint;->mTempQuat:Lcom/mediatek/ngin3d/Quaternion;

    iget-object v3, p0, Lcom/mediatek/mage/my3dplant/Joint;->mPrev:Lcom/mediatek/mage/my3dplant/Joint;

    iget-object v3, v3, Lcom/mediatek/mage/my3dplant/Joint;->mWorldRotation:Lcom/mediatek/ngin3d/Quaternion;

    .line 214
    invoke-virtual {v3}, Lcom/mediatek/ngin3d/Quaternion;->getQ0()F

    move-result v3

    iget-object v4, p0, Lcom/mediatek/mage/my3dplant/Joint;->mPrev:Lcom/mediatek/mage/my3dplant/Joint;

    iget-object v4, v4, Lcom/mediatek/mage/my3dplant/Joint;->mWorldRotation:Lcom/mediatek/ngin3d/Quaternion;

    .line 215
    invoke-virtual {v4}, Lcom/mediatek/ngin3d/Quaternion;->getQ1()F

    move-result v4

    neg-float v4, v4

    iget-object v5, p0, Lcom/mediatek/mage/my3dplant/Joint;->mPrev:Lcom/mediatek/mage/my3dplant/Joint;

    iget-object v5, v5, Lcom/mediatek/mage/my3dplant/Joint;->mWorldRotation:Lcom/mediatek/ngin3d/Quaternion;

    .line 216
    invoke-virtual {v5}, Lcom/mediatek/ngin3d/Quaternion;->getQ2()F

    move-result v5

    neg-float v5, v5

    iget-object v6, p0, Lcom/mediatek/mage/my3dplant/Joint;->mPrev:Lcom/mediatek/mage/my3dplant/Joint;

    iget-object v6, v6, Lcom/mediatek/mage/my3dplant/Joint;->mWorldRotation:Lcom/mediatek/ngin3d/Quaternion;

    .line 217
    invoke-virtual {v6}, Lcom/mediatek/ngin3d/Quaternion;->getQ3()F

    move-result v6

    neg-float v6, v6

    .line 213
    invoke-virtual {v2, v3, v4, v5, v6}, Lcom/mediatek/ngin3d/Quaternion;->set(FFFF)Lcom/mediatek/ngin3d/Quaternion;

    .line 218
    iget-object v2, p0, Lcom/mediatek/mage/my3dplant/Joint;->mWorldRotation:Lcom/mediatek/ngin3d/Quaternion;

    invoke-virtual {v1, v2}, Lcom/mediatek/ngin3d/Quaternion;->set(Lcom/mediatek/ngin3d/Quaternion;)Lcom/mediatek/ngin3d/Quaternion;

    .line 219
    iget-object v2, p0, Lcom/mediatek/mage/my3dplant/Joint;->mTempQuat:Lcom/mediatek/ngin3d/Quaternion;

    invoke-virtual {v1, v2}, Lcom/mediatek/ngin3d/Quaternion;->multiply(Lcom/mediatek/ngin3d/Quaternion;)Lcom/mediatek/ngin3d/Quaternion;

    .line 220
    invoke-virtual {v1}, Lcom/mediatek/ngin3d/Quaternion;->nor()Lcom/mediatek/ngin3d/Quaternion;

    .line 228
    iget-object v2, p0, Lcom/mediatek/mage/my3dplant/Joint;->mTempVec1:Lcom/mediatek/ngin3d/Vec3;

    sget-object v3, Lcom/mediatek/mage/my3dplant/Joint;->BONE_DIR:Lcom/mediatek/ngin3d/Vec3;

    invoke-static {v2, v1, v3}, Lcom/mediatek/mage/my3dplant/MathUtil;->setVectorToProductOf(Lcom/mediatek/ngin3d/Vec3;Lcom/mediatek/ngin3d/Quaternion;Lcom/mediatek/ngin3d/Vec3;)Lcom/mediatek/ngin3d/Vec3;

    .line 229
    iget-object v2, p0, Lcom/mediatek/mage/my3dplant/Joint;->mTempVec2:Lcom/mediatek/ngin3d/Vec3;

    sget-object v3, Lcom/mediatek/mage/my3dplant/Joint;->BONE_ORTH:Lcom/mediatek/ngin3d/Vec3;

    invoke-static {v2, v1, v3}, Lcom/mediatek/mage/my3dplant/MathUtil;->setVectorToProductOf(Lcom/mediatek/ngin3d/Vec3;Lcom/mediatek/ngin3d/Quaternion;Lcom/mediatek/ngin3d/Vec3;)Lcom/mediatek/ngin3d/Vec3;

    .line 237
    iget-object v2, p0, Lcom/mediatek/mage/my3dplant/Joint;->mTempVec1:Lcom/mediatek/ngin3d/Vec3;

    iget-object v3, p0, Lcom/mediatek/mage/my3dplant/Joint;->mOrthogonalTarget:Lcom/mediatek/ngin3d/Vec3;

    invoke-static {v2, v3}, Lcom/mediatek/ngin3d/Vec3;->dotProduct(Lcom/mediatek/ngin3d/Vec3;Lcom/mediatek/ngin3d/Vec3;)F

    move-result v0

    .line 238
    .local v0, "dot":F
    iget-object v2, p0, Lcom/mediatek/mage/my3dplant/Joint;->mTempVec3:Lcom/mediatek/ngin3d/Vec3;

    iget-object v3, p0, Lcom/mediatek/mage/my3dplant/Joint;->mTempVec1:Lcom/mediatek/ngin3d/Vec3;

    iget v3, v3, Lcom/mediatek/ngin3d/Vec3;->x:F

    mul-float/2addr v3, v0

    iget-object v4, p0, Lcom/mediatek/mage/my3dplant/Joint;->mTempVec1:Lcom/mediatek/ngin3d/Vec3;

    iget v4, v4, Lcom/mediatek/ngin3d/Vec3;->y:F

    mul-float/2addr v4, v0

    iget-object v5, p0, Lcom/mediatek/mage/my3dplant/Joint;->mTempVec1:Lcom/mediatek/ngin3d/Vec3;

    iget v5, v5, Lcom/mediatek/ngin3d/Vec3;->z:F

    mul-float/2addr v5, v0

    invoke-virtual {v2, v3, v4, v5}, Lcom/mediatek/ngin3d/Vec3;->set(FFF)V

    .line 239
    iget-object v2, p0, Lcom/mediatek/mage/my3dplant/Joint;->mTempVec4:Lcom/mediatek/ngin3d/Vec3;

    iget-object v3, p0, Lcom/mediatek/mage/my3dplant/Joint;->mOrthogonalTarget:Lcom/mediatek/ngin3d/Vec3;

    iget-object v4, p0, Lcom/mediatek/mage/my3dplant/Joint;->mTempVec3:Lcom/mediatek/ngin3d/Vec3;

    invoke-static {v2, v3, v4}, Lcom/mediatek/mage/my3dplant/MathUtil;->setVectorToDifferenceOf(Lcom/mediatek/ngin3d/Vec3;Lcom/mediatek/ngin3d/Vec3;Lcom/mediatek/ngin3d/Vec3;)Lcom/mediatek/ngin3d/Vec3;

    .line 247
    iget-object v2, p0, Lcom/mediatek/mage/my3dplant/Joint;->mTempQuat:Lcom/mediatek/ngin3d/Quaternion;

    iget-object v3, p0, Lcom/mediatek/mage/my3dplant/Joint;->mTempVec2:Lcom/mediatek/ngin3d/Vec3;

    iget-object v4, p0, Lcom/mediatek/mage/my3dplant/Joint;->mTempVec4:Lcom/mediatek/ngin3d/Vec3;

    invoke-static {v2, v3, v4}, Lcom/mediatek/mage/my3dplant/MathUtil;->setQuaternionFromTo(Lcom/mediatek/ngin3d/Quaternion;Lcom/mediatek/ngin3d/Vec3;Lcom/mediatek/ngin3d/Vec3;)Lcom/mediatek/ngin3d/Quaternion;

    .line 248
    iget-object v2, p0, Lcom/mediatek/mage/my3dplant/Joint;->mTempQuat:Lcom/mediatek/ngin3d/Quaternion;

    invoke-virtual {v1, v2}, Lcom/mediatek/ngin3d/Quaternion;->multiply(Lcom/mediatek/ngin3d/Quaternion;)Lcom/mediatek/ngin3d/Quaternion;

    .line 250
    iget-object v2, p0, Lcom/mediatek/mage/my3dplant/Joint;->mTempRot:Lcom/mediatek/ngin3d/Rotation;

    invoke-virtual {v2}, Lcom/mediatek/ngin3d/Rotation;->getQuaternion()Lcom/mediatek/ngin3d/Quaternion;

    move-result-object v2

    invoke-virtual {v2, v1}, Lcom/mediatek/ngin3d/Quaternion;->set(Lcom/mediatek/ngin3d/Quaternion;)Lcom/mediatek/ngin3d/Quaternion;

    .line 251
    iget-object v2, p0, Lcom/mediatek/mage/my3dplant/Joint;->mTempRot:Lcom/mediatek/ngin3d/Rotation;

    invoke-virtual {v2}, Lcom/mediatek/ngin3d/Rotation;->getQuaternion()Lcom/mediatek/ngin3d/Quaternion;

    move-result-object v2

    iget-object v3, p0, Lcom/mediatek/mage/my3dplant/Joint;->mPhysics:Lcom/mediatek/mage/my3dplant/Joint$JointPhysics;

    iget-object v3, v3, Lcom/mediatek/mage/my3dplant/Joint$JointPhysics;->mFold:Lcom/mediatek/ngin3d/Quaternion;

    invoke-virtual {v2, v3}, Lcom/mediatek/ngin3d/Quaternion;->multiply(Lcom/mediatek/ngin3d/Quaternion;)Lcom/mediatek/ngin3d/Quaternion;

    .line 252
    iget-object v2, p0, Lcom/mediatek/mage/my3dplant/Joint;->mActorNode:Lcom/mediatek/ngin3d/ActorNode;

    iget-object v3, p0, Lcom/mediatek/mage/my3dplant/Joint;->mTempRot:Lcom/mediatek/ngin3d/Rotation;

    invoke-virtual {v2, v3}, Lcom/mediatek/ngin3d/ActorNode;->setRotation(Lcom/mediatek/ngin3d/Rotation;)V

    .line 254
    .end local v0    # "dot":F
    .end local v1    # "qRot":Lcom/mediatek/ngin3d/Quaternion;
    :cond_0
    return-void
.end method

.method public updateSpringPosition()V
    .locals 5

    .prologue
    .line 145
    iget-object v0, p0, Lcom/mediatek/mage/my3dplant/Joint;->mPrev:Lcom/mediatek/mage/my3dplant/Joint;

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/mediatek/mage/my3dplant/Joint;->mSimulate:Z

    if-eqz v0, :cond_0

    .line 146
    iget-object v0, p0, Lcom/mediatek/mage/my3dplant/Joint;->mWorldPosition:Lcom/mediatek/ngin3d/Vec3;

    iget-object v1, p0, Lcom/mediatek/mage/my3dplant/Joint;->mPrev:Lcom/mediatek/mage/my3dplant/Joint;

    iget-object v1, v1, Lcom/mediatek/mage/my3dplant/Joint;->mWorldEndPosition:Lcom/mediatek/ngin3d/Vec3;

    invoke-virtual {v0, v1}, Lcom/mediatek/ngin3d/Vec3;->set(Lcom/mediatek/ngin3d/Point;)V

    .line 148
    iget-object v0, p0, Lcom/mediatek/mage/my3dplant/Joint;->mWorldRotation:Lcom/mediatek/ngin3d/Quaternion;

    iget-object v1, p0, Lcom/mediatek/mage/my3dplant/Joint;->mRotation:Lcom/mediatek/ngin3d/Rotation;

    invoke-virtual {v1}, Lcom/mediatek/ngin3d/Rotation;->getQuaternion()Lcom/mediatek/ngin3d/Quaternion;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mediatek/ngin3d/Quaternion;->set(Lcom/mediatek/ngin3d/Quaternion;)Lcom/mediatek/ngin3d/Quaternion;

    .line 149
    iget-object v0, p0, Lcom/mediatek/mage/my3dplant/Joint;->mWorldRotation:Lcom/mediatek/ngin3d/Quaternion;

    iget-object v1, p0, Lcom/mediatek/mage/my3dplant/Joint;->mPrev:Lcom/mediatek/mage/my3dplant/Joint;

    iget-object v1, v1, Lcom/mediatek/mage/my3dplant/Joint;->mWorldRotation:Lcom/mediatek/ngin3d/Quaternion;

    invoke-virtual {v0, v1}, Lcom/mediatek/ngin3d/Quaternion;->multiply(Lcom/mediatek/ngin3d/Quaternion;)Lcom/mediatek/ngin3d/Quaternion;

    .line 151
    iget-object v0, p0, Lcom/mediatek/mage/my3dplant/Joint;->mWorldEndPosition:Lcom/mediatek/ngin3d/Vec3;

    iget-object v1, p0, Lcom/mediatek/mage/my3dplant/Joint;->mPrev:Lcom/mediatek/mage/my3dplant/Joint;

    iget-object v1, v1, Lcom/mediatek/mage/my3dplant/Joint;->mWorldEndPosition:Lcom/mediatek/ngin3d/Vec3;

    iget-object v2, p0, Lcom/mediatek/mage/my3dplant/Joint;->mTempVec1:Lcom/mediatek/ngin3d/Vec3;

    iget-object v3, p0, Lcom/mediatek/mage/my3dplant/Joint;->mWorldRotation:Lcom/mediatek/ngin3d/Quaternion;

    iget-object v4, p0, Lcom/mediatek/mage/my3dplant/Joint;->mDirection:Lcom/mediatek/ngin3d/Vec3;

    .line 152
    invoke-static {v2, v3, v4}, Lcom/mediatek/mage/my3dplant/MathUtil;->setVectorToProductOf(Lcom/mediatek/ngin3d/Vec3;Lcom/mediatek/ngin3d/Quaternion;Lcom/mediatek/ngin3d/Vec3;)Lcom/mediatek/ngin3d/Vec3;

    move-result-object v2

    .line 151
    invoke-static {v0, v1, v2}, Lcom/mediatek/mage/my3dplant/MathUtil;->setVectorToSumOf(Lcom/mediatek/ngin3d/Vec3;Lcom/mediatek/ngin3d/Vec3;Lcom/mediatek/ngin3d/Vec3;)Lcom/mediatek/ngin3d/Vec3;

    .line 154
    iget-object v0, p0, Lcom/mediatek/mage/my3dplant/Joint;->mWorldSpringRotation:Lcom/mediatek/ngin3d/Quaternion;

    iget-object v1, p0, Lcom/mediatek/mage/my3dplant/Joint;->mOriginalRotation:Lcom/mediatek/ngin3d/Quaternion;

    invoke-virtual {v0, v1}, Lcom/mediatek/ngin3d/Quaternion;->set(Lcom/mediatek/ngin3d/Quaternion;)Lcom/mediatek/ngin3d/Quaternion;

    .line 155
    iget-object v0, p0, Lcom/mediatek/mage/my3dplant/Joint;->mWorldSpringRotation:Lcom/mediatek/ngin3d/Quaternion;

    iget-object v1, p0, Lcom/mediatek/mage/my3dplant/Joint;->mPrev:Lcom/mediatek/mage/my3dplant/Joint;

    iget-object v1, v1, Lcom/mediatek/mage/my3dplant/Joint;->mWorldRotation:Lcom/mediatek/ngin3d/Quaternion;

    invoke-virtual {v0, v1}, Lcom/mediatek/ngin3d/Quaternion;->multiply(Lcom/mediatek/ngin3d/Quaternion;)Lcom/mediatek/ngin3d/Quaternion;

    .line 163
    iget-object v0, p0, Lcom/mediatek/mage/my3dplant/Joint;->mWorldSpringPosition:Lcom/mediatek/ngin3d/Vec3;

    iget-object v1, p0, Lcom/mediatek/mage/my3dplant/Joint;->mPrev:Lcom/mediatek/mage/my3dplant/Joint;

    iget-object v1, v1, Lcom/mediatek/mage/my3dplant/Joint;->mWorldEndPosition:Lcom/mediatek/ngin3d/Vec3;

    iget-object v2, p0, Lcom/mediatek/mage/my3dplant/Joint;->mTempVec1:Lcom/mediatek/ngin3d/Vec3;

    iget-object v3, p0, Lcom/mediatek/mage/my3dplant/Joint;->mWorldSpringRotation:Lcom/mediatek/ngin3d/Quaternion;

    iget-object v4, p0, Lcom/mediatek/mage/my3dplant/Joint;->mDirection:Lcom/mediatek/ngin3d/Vec3;

    .line 164
    invoke-static {v2, v3, v4}, Lcom/mediatek/mage/my3dplant/MathUtil;->setVectorToProductOf(Lcom/mediatek/ngin3d/Vec3;Lcom/mediatek/ngin3d/Quaternion;Lcom/mediatek/ngin3d/Vec3;)Lcom/mediatek/ngin3d/Vec3;

    move-result-object v2

    .line 163
    invoke-static {v0, v1, v2}, Lcom/mediatek/mage/my3dplant/MathUtil;->setVectorToSumOf(Lcom/mediatek/ngin3d/Vec3;Lcom/mediatek/ngin3d/Vec3;Lcom/mediatek/ngin3d/Vec3;)Lcom/mediatek/ngin3d/Vec3;

    .line 166
    :cond_0
    return-void
.end method
