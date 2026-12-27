.class Lcom/mediatek/mage/my3dplant/MathUtil;
.super Ljava/lang/Object;
.source "MathUtil.java"


# direct methods
.method constructor <init>()V
    .locals 0

    .prologue
    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final setQuaternionFromTo(Lcom/mediatek/ngin3d/Quaternion;Lcom/mediatek/ngin3d/Vec3;Lcom/mediatek/ngin3d/Vec3;)Lcom/mediatek/ngin3d/Quaternion;
    .locals 24
    .param p0, "q"    # Lcom/mediatek/ngin3d/Quaternion;
    .param p1, "startingDirection"    # Lcom/mediatek/ngin3d/Vec3;
    .param p2, "finishingDirection"    # Lcom/mediatek/ngin3d/Vec3;

    .prologue
    .line 58
    const v2, 0x38d1b717    # 1.0E-4f

    .line 64
    .local v2, "ZERO_THRESHOLD":F
    const/high16 v21, 0x3f800000    # 1.0f

    invoke-virtual/range {p1 .. p1}, Lcom/mediatek/ngin3d/Vec3;->getLength()F

    move-result v22

    div-float v8, v21, v22

    .line 65
    .local v8, "fromRecLen":F
    move-object/from16 v0, p1

    iget v0, v0, Lcom/mediatek/ngin3d/Vec3;->x:F

    move/from16 v21, v0

    mul-float v9, v8, v21

    .line 66
    .local v9, "fromX":F
    move-object/from16 v0, p1

    iget v0, v0, Lcom/mediatek/ngin3d/Vec3;->y:F

    move/from16 v21, v0

    mul-float v10, v8, v21

    .line 67
    .local v10, "fromY":F
    move-object/from16 v0, p1

    iget v0, v0, Lcom/mediatek/ngin3d/Vec3;->z:F

    move/from16 v21, v0

    mul-float v11, v8, v21

    .line 69
    .local v11, "fromZ":F
    const/high16 v21, 0x3f800000    # 1.0f

    invoke-virtual/range {p2 .. p2}, Lcom/mediatek/ngin3d/Vec3;->getLength()F

    move-result v22

    div-float v17, v21, v22

    .line 70
    .local v17, "toRecLen":F
    move-object/from16 v0, p2

    iget v0, v0, Lcom/mediatek/ngin3d/Vec3;->x:F

    move/from16 v21, v0

    mul-float v18, v17, v21

    .line 71
    .local v18, "toX":F
    move-object/from16 v0, p2

    iget v0, v0, Lcom/mediatek/ngin3d/Vec3;->y:F

    move/from16 v21, v0

    mul-float v19, v17, v21

    .line 72
    .local v19, "toY":F
    move-object/from16 v0, p2

    iget v0, v0, Lcom/mediatek/ngin3d/Vec3;->z:F

    move/from16 v21, v0

    mul-float v20, v17, v21

    .line 74
    .local v20, "toZ":F
    add-float v14, v9, v18

    .line 75
    .local v14, "halfX":F
    add-float v15, v10, v19

    .line 76
    .local v15, "halfY":F
    add-float v16, v11, v20

    .line 77
    .local v16, "halfZ":F
    mul-float v21, v14, v14

    mul-float v22, v15, v15

    add-float v21, v21, v22

    mul-float v22, v16, v16

    add-float v21, v21, v22

    move/from16 v0, v21

    float-to-double v0, v0

    move-wide/from16 v22, v0

    .line 78
    invoke-static/range {v22 .. v23}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v22

    move-wide/from16 v0, v22

    double-to-float v12, v0

    .line 82
    .local v12, "halfLength":F
    const v21, 0x38d1b717    # 1.0E-4f

    cmpg-float v21, v12, v21

    if-gez v21, :cond_0

    .line 83
    new-instance v21, Lcom/mediatek/ngin3d/Vec3;

    move-object/from16 v0, v21

    invoke-direct {v0, v9, v10, v11}, Lcom/mediatek/ngin3d/Vec3;-><init>(FFF)V

    invoke-virtual/range {v21 .. v21}, Lcom/mediatek/ngin3d/Vec3;->getOrthogonal()Lcom/mediatek/ngin3d/Vec3;

    move-result-object v3

    .line 84
    .local v3, "axis":Lcom/mediatek/ngin3d/Vec3;
    const/high16 v21, 0x43340000    # 180.0f

    move-object/from16 v0, p0

    move/from16 v1, v21

    invoke-virtual {v0, v3, v1}, Lcom/mediatek/ngin3d/Quaternion;->set(Lcom/mediatek/ngin3d/Vec3;F)Lcom/mediatek/ngin3d/Quaternion;

    .line 97
    .end local v3    # "axis":Lcom/mediatek/ngin3d/Vec3;
    :goto_0
    return-object p0

    .line 86
    :cond_0
    const/high16 v21, 0x3f800000    # 1.0f

    div-float v13, v21, v12

    .line 87
    .local v13, "halfRecLen":F
    mul-float/2addr v14, v13

    .line 88
    mul-float/2addr v15, v13

    .line 89
    mul-float v16, v16, v13

    .line 90
    mul-float v21, v9, v14

    mul-float v22, v10, v15

    add-float v21, v21, v22

    mul-float v22, v11, v16

    add-float v7, v21, v22

    .line 91
    .local v7, "dot":F
    mul-float v21, v10, v16

    mul-float v22, v11, v15

    sub-float v4, v21, v22

    .line 92
    .local v4, "crossX":F
    mul-float v21, v11, v14

    mul-float v22, v9, v16

    sub-float v5, v21, v22

    .line 93
    .local v5, "crossY":F
    mul-float v21, v9, v15

    mul-float v22, v10, v14

    sub-float v6, v21, v22

    .line 94
    .local v6, "crossZ":F
    move-object/from16 v0, p0

    invoke-virtual {v0, v7, v4, v5, v6}, Lcom/mediatek/ngin3d/Quaternion;->set(FFFF)Lcom/mediatek/ngin3d/Quaternion;

    .line 95
    invoke-virtual/range {p0 .. p0}, Lcom/mediatek/ngin3d/Quaternion;->nor()Lcom/mediatek/ngin3d/Quaternion;

    goto :goto_0
.end method

.method public static final setVectorToDifferenceOf(Lcom/mediatek/ngin3d/Vec3;Lcom/mediatek/ngin3d/Vec3;Lcom/mediatek/ngin3d/Vec3;)Lcom/mediatek/ngin3d/Vec3;
    .locals 2
    .param p0, "result"    # Lcom/mediatek/ngin3d/Vec3;
    .param p1, "v1"    # Lcom/mediatek/ngin3d/Vec3;
    .param p2, "v2"    # Lcom/mediatek/ngin3d/Vec3;

    .prologue
    .line 148
    iget v0, p1, Lcom/mediatek/ngin3d/Vec3;->x:F

    iget v1, p2, Lcom/mediatek/ngin3d/Vec3;->x:F

    sub-float/2addr v0, v1

    iput v0, p0, Lcom/mediatek/ngin3d/Vec3;->x:F

    .line 149
    iget v0, p1, Lcom/mediatek/ngin3d/Vec3;->y:F

    iget v1, p2, Lcom/mediatek/ngin3d/Vec3;->y:F

    sub-float/2addr v0, v1

    iput v0, p0, Lcom/mediatek/ngin3d/Vec3;->y:F

    .line 150
    iget v0, p1, Lcom/mediatek/ngin3d/Vec3;->z:F

    iget v1, p2, Lcom/mediatek/ngin3d/Vec3;->z:F

    sub-float/2addr v0, v1

    iput v0, p0, Lcom/mediatek/ngin3d/Vec3;->z:F

    .line 151
    return-object p0
.end method

.method public static final setVectorToProductOf(Lcom/mediatek/ngin3d/Vec3;Lcom/mediatek/ngin3d/Quaternion;Lcom/mediatek/ngin3d/Vec3;)Lcom/mediatek/ngin3d/Vec3;
    .locals 13
    .param p0, "result"    # Lcom/mediatek/ngin3d/Vec3;
    .param p1, "q"    # Lcom/mediatek/ngin3d/Quaternion;
    .param p2, "v"    # Lcom/mediatek/ngin3d/Vec3;

    .prologue
    const/high16 v12, 0x40000000    # 2.0f

    .line 108
    iget v6, p2, Lcom/mediatek/ngin3d/Vec3;->x:F

    .line 109
    .local v6, "xOrig":F
    iget v7, p2, Lcom/mediatek/ngin3d/Vec3;->y:F

    .line 110
    .local v7, "yOrig":F
    iget v8, p2, Lcom/mediatek/ngin3d/Vec3;->z:F

    .line 112
    .local v8, "zOrig":F
    invoke-virtual {p1}, Lcom/mediatek/ngin3d/Quaternion;->getQ0()F

    move-result v1

    .line 113
    .local v1, "q0":F
    invoke-virtual {p1}, Lcom/mediatek/ngin3d/Quaternion;->getQ1()F

    move-result v2

    .line 114
    .local v2, "q1":F
    invoke-virtual {p1}, Lcom/mediatek/ngin3d/Quaternion;->getQ2()F

    move-result v3

    .line 115
    .local v3, "q2":F
    invoke-virtual {p1}, Lcom/mediatek/ngin3d/Quaternion;->getQ3()F

    move-result v4

    .line 117
    .local v4, "q3":F
    mul-float v9, v2, v6

    mul-float v10, v3, v7

    add-float/2addr v9, v10

    mul-float v10, v4, v8

    add-float v5, v9, v10

    .line 118
    .local v5, "s":F
    neg-float v0, v1

    .line 120
    .local v0, "m0":F
    mul-float v9, v6, v0

    mul-float v10, v3, v8

    mul-float v11, v4, v7

    sub-float/2addr v10, v11

    sub-float/2addr v9, v10

    mul-float/2addr v9, v0

    mul-float v10, v5, v2

    add-float/2addr v9, v10

    mul-float/2addr v9, v12

    sub-float/2addr v9, v6

    iput v9, p0, Lcom/mediatek/ngin3d/Vec3;->x:F

    .line 121
    mul-float v9, v7, v0

    mul-float v10, v4, v6

    mul-float v11, v2, v8

    sub-float/2addr v10, v11

    sub-float/2addr v9, v10

    mul-float/2addr v9, v0

    mul-float v10, v5, v3

    add-float/2addr v9, v10

    mul-float/2addr v9, v12

    sub-float/2addr v9, v7

    iput v9, p0, Lcom/mediatek/ngin3d/Vec3;->y:F

    .line 122
    mul-float v9, v8, v0

    mul-float v10, v2, v7

    mul-float v11, v3, v6

    sub-float/2addr v10, v11

    sub-float/2addr v9, v10

    mul-float/2addr v9, v0

    mul-float v10, v5, v4

    add-float/2addr v9, v10

    mul-float/2addr v9, v12

    sub-float/2addr v9, v8

    iput v9, p0, Lcom/mediatek/ngin3d/Vec3;->z:F

    .line 123
    return-object p0
.end method

.method public static final setVectorToSumOf(Lcom/mediatek/ngin3d/Vec3;Lcom/mediatek/ngin3d/Vec3;Lcom/mediatek/ngin3d/Vec3;)Lcom/mediatek/ngin3d/Vec3;
    .locals 2
    .param p0, "result"    # Lcom/mediatek/ngin3d/Vec3;
    .param p1, "v1"    # Lcom/mediatek/ngin3d/Vec3;
    .param p2, "v2"    # Lcom/mediatek/ngin3d/Vec3;

    .prologue
    .line 134
    iget v0, p1, Lcom/mediatek/ngin3d/Vec3;->x:F

    iget v1, p2, Lcom/mediatek/ngin3d/Vec3;->x:F

    add-float/2addr v0, v1

    iput v0, p0, Lcom/mediatek/ngin3d/Vec3;->x:F

    .line 135
    iget v0, p1, Lcom/mediatek/ngin3d/Vec3;->y:F

    iget v1, p2, Lcom/mediatek/ngin3d/Vec3;->y:F

    add-float/2addr v0, v1

    iput v0, p0, Lcom/mediatek/ngin3d/Vec3;->y:F

    .line 136
    iget v0, p1, Lcom/mediatek/ngin3d/Vec3;->z:F

    iget v1, p2, Lcom/mediatek/ngin3d/Vec3;->z:F

    add-float/2addr v0, v1

    iput v0, p0, Lcom/mediatek/ngin3d/Vec3;->z:F

    .line 137
    return-object p0
.end method
