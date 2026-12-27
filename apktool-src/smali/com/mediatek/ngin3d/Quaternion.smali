.class public Lcom/mediatek/ngin3d/Quaternion;
.super Ljava/lang/Object;
.source "Quaternion.java"


# static fields
.field private static final NORMALIZATION_TOLERANCE:F = 1.0E-5f

.field private static final TAG:Ljava/lang/String; = "Quaternion"


# instance fields
.field private mQ0:F

.field private mQ1:F

.field private mQ2:F

.field private mQ3:F


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 88
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 89
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/Quaternion;->idt()Lcom/mediatek/ngin3d/Quaternion;

    .line 90
    return-void
.end method

.method public constructor <init>(FFFF)V
    .locals 0
    .param p1, "q0"    # F
    .param p2, "q1"    # F
    .param p3, "q2"    # F
    .param p4, "q3"    # F

    .prologue
    .line 81
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 82
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/mediatek/ngin3d/Quaternion;->set(FFFF)Lcom/mediatek/ngin3d/Quaternion;

    .line 83
    return-void
.end method

.method public constructor <init>(Lcom/mediatek/ngin3d/Quaternion;)V
    .locals 0
    .param p1, "quaternion"    # Lcom/mediatek/ngin3d/Quaternion;

    .prologue
    .line 97
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 98
    invoke-virtual {p0, p1}, Lcom/mediatek/ngin3d/Quaternion;->set(Lcom/mediatek/ngin3d/Quaternion;)Lcom/mediatek/ngin3d/Quaternion;

    .line 99
    return-void
.end method

.method public constructor <init>(Lcom/mediatek/ngin3d/Vec3;F)V
    .locals 0
    .param p1, "axis"    # Lcom/mediatek/ngin3d/Vec3;
    .param p2, "angle"    # F

    .prologue
    .line 107
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 108
    invoke-virtual {p0, p1, p2}, Lcom/mediatek/ngin3d/Quaternion;->set(Lcom/mediatek/ngin3d/Vec3;F)Lcom/mediatek/ngin3d/Quaternion;

    .line 109
    return-void
.end method


# virtual methods
.method public applyInverseTo(Lcom/mediatek/ngin3d/Vec3;)Lcom/mediatek/ngin3d/Vec3;
    .locals 12
    .param p1, "u"    # Lcom/mediatek/ngin3d/Vec3;

    .prologue
    const/high16 v11, 0x40000000    # 2.0f

    .line 593
    iget v1, p1, Lcom/mediatek/ngin3d/Vec3;->x:F

    .line 594
    .local v1, "x":F
    iget v2, p1, Lcom/mediatek/ngin3d/Vec3;->y:F

    .line 595
    .local v2, "y":F
    iget v3, p1, Lcom/mediatek/ngin3d/Vec3;->z:F

    .line 597
    .local v3, "z":F
    iget v4, p0, Lcom/mediatek/ngin3d/Quaternion;->mQ1:F

    mul-float/2addr v4, v1

    iget v5, p0, Lcom/mediatek/ngin3d/Quaternion;->mQ2:F

    mul-float/2addr v5, v2

    add-float/2addr v4, v5

    iget v5, p0, Lcom/mediatek/ngin3d/Quaternion;->mQ3:F

    mul-float/2addr v5, v3

    add-float v0, v4, v5

    .line 599
    .local v0, "s":F
    new-instance v4, Lcom/mediatek/ngin3d/Vec3;

    iget v5, p0, Lcom/mediatek/ngin3d/Quaternion;->mQ0:F

    iget v6, p0, Lcom/mediatek/ngin3d/Quaternion;->mQ0:F

    mul-float/2addr v6, v1

    iget v7, p0, Lcom/mediatek/ngin3d/Quaternion;->mQ2:F

    mul-float/2addr v7, v3

    iget v8, p0, Lcom/mediatek/ngin3d/Quaternion;->mQ3:F

    mul-float/2addr v8, v2

    sub-float/2addr v7, v8

    sub-float/2addr v6, v7

    mul-float/2addr v5, v6

    iget v6, p0, Lcom/mediatek/ngin3d/Quaternion;->mQ1:F

    mul-float/2addr v6, v0

    add-float/2addr v5, v6

    mul-float/2addr v5, v11

    sub-float/2addr v5, v1

    .line 600
    iget v6, p0, Lcom/mediatek/ngin3d/Quaternion;->mQ0:F

    iget v7, p0, Lcom/mediatek/ngin3d/Quaternion;->mQ0:F

    mul-float/2addr v7, v2

    iget v8, p0, Lcom/mediatek/ngin3d/Quaternion;->mQ3:F

    mul-float/2addr v8, v1

    iget v9, p0, Lcom/mediatek/ngin3d/Quaternion;->mQ1:F

    mul-float/2addr v9, v3

    sub-float/2addr v8, v9

    sub-float/2addr v7, v8

    mul-float/2addr v6, v7

    iget v7, p0, Lcom/mediatek/ngin3d/Quaternion;->mQ2:F

    mul-float/2addr v7, v0

    add-float/2addr v6, v7

    mul-float/2addr v6, v11

    sub-float/2addr v6, v2

    .line 601
    iget v7, p0, Lcom/mediatek/ngin3d/Quaternion;->mQ0:F

    iget v8, p0, Lcom/mediatek/ngin3d/Quaternion;->mQ0:F

    mul-float/2addr v8, v3

    iget v9, p0, Lcom/mediatek/ngin3d/Quaternion;->mQ1:F

    mul-float/2addr v9, v2

    iget v10, p0, Lcom/mediatek/ngin3d/Quaternion;->mQ2:F

    mul-float/2addr v10, v1

    sub-float/2addr v9, v10

    sub-float/2addr v8, v9

    mul-float/2addr v7, v8

    iget v8, p0, Lcom/mediatek/ngin3d/Quaternion;->mQ3:F

    mul-float/2addr v8, v0

    add-float/2addr v7, v8

    mul-float/2addr v7, v11

    sub-float/2addr v7, v3

    .line 599
    invoke-direct {v4, v5, v6, v7}, Lcom/mediatek/ngin3d/Vec3;-><init>(FFF)V

    return-object v4
.end method

.method public applyTo(Lcom/mediatek/ngin3d/Quaternion;)Lcom/mediatek/ngin3d/Quaternion;
    .locals 1
    .param p1, "r"    # Lcom/mediatek/ngin3d/Quaternion;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .prologue
    .line 243
    invoke-virtual {p0, p1}, Lcom/mediatek/ngin3d/Quaternion;->multiply(Lcom/mediatek/ngin3d/Quaternion;)Lcom/mediatek/ngin3d/Quaternion;

    move-result-object v0

    return-object v0
.end method

.method public applyTo(Lcom/mediatek/ngin3d/Vec3;)Lcom/mediatek/ngin3d/Vec3;
    .locals 12
    .param p1, "u"    # Lcom/mediatek/ngin3d/Vec3;

    .prologue
    const/high16 v11, 0x40000000    # 2.0f

    .line 574
    iget v2, p1, Lcom/mediatek/ngin3d/Vec3;->x:F

    .line 575
    .local v2, "x":F
    iget v3, p1, Lcom/mediatek/ngin3d/Vec3;->y:F

    .line 576
    .local v3, "y":F
    iget v4, p1, Lcom/mediatek/ngin3d/Vec3;->z:F

    .line 578
    .local v4, "z":F
    iget v5, p0, Lcom/mediatek/ngin3d/Quaternion;->mQ1:F

    mul-float/2addr v5, v2

    iget v6, p0, Lcom/mediatek/ngin3d/Quaternion;->mQ2:F

    mul-float/2addr v6, v3

    add-float/2addr v5, v6

    iget v6, p0, Lcom/mediatek/ngin3d/Quaternion;->mQ3:F

    mul-float/2addr v6, v4

    add-float v1, v5, v6

    .line 579
    .local v1, "s":F
    iget v5, p0, Lcom/mediatek/ngin3d/Quaternion;->mQ0:F

    neg-float v0, v5

    .line 581
    .local v0, "m0":F
    new-instance v5, Lcom/mediatek/ngin3d/Vec3;

    mul-float v6, v2, v0

    iget v7, p0, Lcom/mediatek/ngin3d/Quaternion;->mQ2:F

    mul-float/2addr v7, v4

    iget v8, p0, Lcom/mediatek/ngin3d/Quaternion;->mQ3:F

    mul-float/2addr v8, v3

    sub-float/2addr v7, v8

    sub-float/2addr v6, v7

    mul-float/2addr v6, v0

    iget v7, p0, Lcom/mediatek/ngin3d/Quaternion;->mQ1:F

    mul-float/2addr v7, v1

    add-float/2addr v6, v7

    mul-float/2addr v6, v11

    sub-float/2addr v6, v2

    .line 582
    mul-float v7, v3, v0

    iget v8, p0, Lcom/mediatek/ngin3d/Quaternion;->mQ3:F

    mul-float/2addr v8, v2

    iget v9, p0, Lcom/mediatek/ngin3d/Quaternion;->mQ1:F

    mul-float/2addr v9, v4

    sub-float/2addr v8, v9

    sub-float/2addr v7, v8

    mul-float/2addr v7, v0

    iget v8, p0, Lcom/mediatek/ngin3d/Quaternion;->mQ2:F

    mul-float/2addr v8, v1

    add-float/2addr v7, v8

    mul-float/2addr v7, v11

    sub-float/2addr v7, v3

    .line 583
    mul-float v8, v4, v0

    iget v9, p0, Lcom/mediatek/ngin3d/Quaternion;->mQ1:F

    mul-float/2addr v9, v3

    iget v10, p0, Lcom/mediatek/ngin3d/Quaternion;->mQ2:F

    mul-float/2addr v10, v2

    sub-float/2addr v9, v10

    sub-float/2addr v8, v9

    mul-float/2addr v8, v0

    iget v9, p0, Lcom/mediatek/ngin3d/Quaternion;->mQ3:F

    mul-float/2addr v9, v1

    add-float/2addr v8, v9

    mul-float/2addr v8, v11

    sub-float/2addr v8, v4

    .line 581
    invoke-direct {v5, v6, v7, v8}, Lcom/mediatek/ngin3d/Vec3;-><init>(FFF)V

    return-object v5
.end method

.method public cpy()Lcom/mediatek/ngin3d/Quaternion;
    .locals 1

    .prologue
    .line 163
    new-instance v0, Lcom/mediatek/ngin3d/Quaternion;

    invoke-direct {v0, p0}, Lcom/mediatek/ngin3d/Quaternion;-><init>(Lcom/mediatek/ngin3d/Quaternion;)V

    return-object v0
.end method

.method public dot(Lcom/mediatek/ngin3d/Quaternion;)F
    .locals 3
    .param p1, "other"    # Lcom/mediatek/ngin3d/Quaternion;

    .prologue
    .line 369
    iget v0, p0, Lcom/mediatek/ngin3d/Quaternion;->mQ0:F

    iget v1, p1, Lcom/mediatek/ngin3d/Quaternion;->mQ0:F

    mul-float/2addr v0, v1

    iget v1, p0, Lcom/mediatek/ngin3d/Quaternion;->mQ1:F

    iget v2, p1, Lcom/mediatek/ngin3d/Quaternion;->mQ1:F

    mul-float/2addr v1, v2

    add-float/2addr v0, v1

    iget v1, p0, Lcom/mediatek/ngin3d/Quaternion;->mQ2:F

    iget v2, p1, Lcom/mediatek/ngin3d/Quaternion;->mQ2:F

    mul-float/2addr v1, v2

    add-float/2addr v0, v1

    iget v1, p0, Lcom/mediatek/ngin3d/Quaternion;->mQ3:F

    iget v2, p1, Lcom/mediatek/ngin3d/Quaternion;->mQ3:F

    mul-float/2addr v1, v2

    add-float/2addr v0, v1

    return v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 5
    .param p1, "o"    # Ljava/lang/Object;

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 338
    if-ne p0, p1, :cond_1

    .line 346
    :cond_0
    :goto_0
    return v1

    .line 341
    :cond_1
    instance-of v3, p1, Lcom/mediatek/ngin3d/Quaternion;

    if-nez v3, :cond_2

    move v1, v2

    .line 342
    goto :goto_0

    :cond_2
    move-object v0, p1

    .line 344
    check-cast v0, Lcom/mediatek/ngin3d/Quaternion;

    .line 345
    .local v0, "comp":Lcom/mediatek/ngin3d/Quaternion;
    iget v3, p0, Lcom/mediatek/ngin3d/Quaternion;->mQ0:F

    iget v4, v0, Lcom/mediatek/ngin3d/Quaternion;->mQ0:F

    cmpl-float v3, v3, v4

    if-nez v3, :cond_3

    iget v3, p0, Lcom/mediatek/ngin3d/Quaternion;->mQ1:F

    iget v4, v0, Lcom/mediatek/ngin3d/Quaternion;->mQ1:F

    cmpl-float v3, v3, v4

    if-nez v3, :cond_3

    .line 346
    iget v3, p0, Lcom/mediatek/ngin3d/Quaternion;->mQ2:F

    iget v4, v0, Lcom/mediatek/ngin3d/Quaternion;->mQ2:F

    cmpl-float v3, v3, v4

    if-nez v3, :cond_3

    iget v3, p0, Lcom/mediatek/ngin3d/Quaternion;->mQ3:F

    iget v4, v0, Lcom/mediatek/ngin3d/Quaternion;->mQ3:F

    cmpl-float v3, v3, v4

    if-eqz v3, :cond_0

    :cond_3
    move v1, v2

    .line 345
    goto :goto_0
.end method

.method public getAxis()Lcom/mediatek/ngin3d/Vec3;
    .locals 8

    .prologue
    const/high16 v7, 0x3f800000    # 1.0f

    const/4 v6, 0x0

    .line 392
    iget v1, p0, Lcom/mediatek/ngin3d/Quaternion;->mQ1:F

    iget v4, p0, Lcom/mediatek/ngin3d/Quaternion;->mQ1:F

    mul-float/2addr v1, v4

    iget v4, p0, Lcom/mediatek/ngin3d/Quaternion;->mQ2:F

    iget v5, p0, Lcom/mediatek/ngin3d/Quaternion;->mQ2:F

    mul-float/2addr v4, v5

    add-float/2addr v1, v4

    iget v4, p0, Lcom/mediatek/ngin3d/Quaternion;->mQ3:F

    iget v5, p0, Lcom/mediatek/ngin3d/Quaternion;->mQ3:F

    mul-float/2addr v4, v5

    add-float/2addr v1, v4

    float-to-double v2, v1

    .line 393
    .local v2, "squaredSine":D
    const-wide/16 v4, 0x0

    cmpl-double v1, v2, v4

    if-nez v1, :cond_0

    .line 394
    new-instance v1, Lcom/mediatek/ngin3d/Vec3;

    invoke-direct {v1, v7, v6, v6}, Lcom/mediatek/ngin3d/Vec3;-><init>(FFF)V

    .line 397
    :goto_0
    return-object v1

    .line 396
    :cond_0
    invoke-static {v2, v3}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v4

    double-to-float v1, v4

    div-float v0, v7, v1

    .line 397
    .local v0, "inverse":F
    new-instance v1, Lcom/mediatek/ngin3d/Vec3;

    iget v4, p0, Lcom/mediatek/ngin3d/Quaternion;->mQ1:F

    mul-float/2addr v4, v0

    iget v5, p0, Lcom/mediatek/ngin3d/Quaternion;->mQ2:F

    mul-float/2addr v5, v0

    iget v6, p0, Lcom/mediatek/ngin3d/Quaternion;->mQ3:F

    mul-float/2addr v6, v0

    invoke-direct {v1, v4, v5, v6}, Lcom/mediatek/ngin3d/Vec3;-><init>(FFF)V

    goto :goto_0
.end method

.method public getAxisAngle()F
    .locals 4

    .prologue
    .line 406
    const/high16 v0, 0x40000000    # 2.0f

    iget v1, p0, Lcom/mediatek/ngin3d/Quaternion;->mQ0:F

    float-to-double v2, v1

    invoke-static {v2, v3}, Ljava/lang/Math;->acos(D)D

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v2

    double-to-float v1, v2

    mul-float/2addr v0, v1

    return v0
.end method

.method public getEulerAngles()[F
    .locals 1

    .prologue
    .line 564
    sget-object v0, Lcom/mediatek/ngin3d/EulerOrder;->XYZ:Lcom/mediatek/ngin3d/EulerOrder;

    invoke-virtual {p0, v0}, Lcom/mediatek/ngin3d/Quaternion;->getEulerAngles(Lcom/mediatek/ngin3d/EulerOrder;)[F

    move-result-object v0

    return-object v0
.end method

.method public getEulerAngles(Lcom/mediatek/ngin3d/EulerOrder;)[F
    .locals 11
    .param p1, "order"    # Lcom/mediatek/ngin3d/EulerOrder;

    .prologue
    const/4 v10, 0x2

    const/4 v9, 0x1

    const/4 v8, 0x0

    const-wide v6, 0x3feffffffff24190L    # 0.9999999999

    const-wide v4, -0x40100000000dbe70L    # -0.9999999999

    .line 447
    sget-object v2, Lcom/mediatek/ngin3d/EulerOrder;->XYZ:Lcom/mediatek/ngin3d/EulerOrder;

    if-ne p1, v2, :cond_2

    .line 454
    sget-object v2, Lcom/mediatek/ngin3d/Vec3;->Z_AXIS:Lcom/mediatek/ngin3d/Vec3;

    invoke-virtual {p0, v2}, Lcom/mediatek/ngin3d/Quaternion;->applyInverseTo(Lcom/mediatek/ngin3d/Vec3;)Lcom/mediatek/ngin3d/Vec3;

    move-result-object v0

    .line 455
    .local v0, "v1":Lcom/mediatek/ngin3d/Vec3;
    sget-object v2, Lcom/mediatek/ngin3d/Vec3;->X_AXIS:Lcom/mediatek/ngin3d/Vec3;

    invoke-virtual {p0, v2}, Lcom/mediatek/ngin3d/Quaternion;->applyTo(Lcom/mediatek/ngin3d/Vec3;)Lcom/mediatek/ngin3d/Vec3;

    move-result-object v1

    .line 456
    .local v1, "v2":Lcom/mediatek/ngin3d/Vec3;
    iget v2, v1, Lcom/mediatek/ngin3d/Vec3;->z:F

    float-to-double v2, v2

    cmpg-double v2, v2, v4

    if-ltz v2, :cond_0

    iget v2, v1, Lcom/mediatek/ngin3d/Vec3;->z:F

    float-to-double v2, v2

    cmpl-double v2, v2, v6

    if-lez v2, :cond_1

    .line 457
    :cond_0
    const-string v2, "Quaternion"

    const-string v3, "Touch Cardan Euler Singularity"

    invoke-static {v2, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 459
    :cond_1
    const/4 v2, 0x3

    new-array v2, v2, [F

    .line 460
    iget v3, v0, Lcom/mediatek/ngin3d/Vec3;->y:F

    neg-float v3, v3

    float-to-double v4, v3

    iget v3, v0, Lcom/mediatek/ngin3d/Vec3;->z:F

    float-to-double v6, v3

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v4

    neg-double v4, v4

    double-to-float v3, v4

    aput v3, v2, v8

    .line 461
    iget v3, v1, Lcom/mediatek/ngin3d/Vec3;->z:F

    float-to-double v4, v3

    invoke-static {v4, v5}, Ljava/lang/Math;->asin(D)D

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v4

    neg-double v4, v4

    double-to-float v3, v4

    aput v3, v2, v9

    .line 462
    iget v3, v1, Lcom/mediatek/ngin3d/Vec3;->y:F

    neg-float v3, v3

    float-to-double v4, v3

    iget v3, v1, Lcom/mediatek/ngin3d/Vec3;->x:F

    float-to-double v6, v3

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v4

    neg-double v4, v4

    double-to-float v3, v4

    aput v3, v2, v10

    .line 549
    :goto_0
    return-object v2

    .line 465
    .end local v0    # "v1":Lcom/mediatek/ngin3d/Vec3;
    .end local v1    # "v2":Lcom/mediatek/ngin3d/Vec3;
    :cond_2
    sget-object v2, Lcom/mediatek/ngin3d/EulerOrder;->XZY:Lcom/mediatek/ngin3d/EulerOrder;

    if-ne p1, v2, :cond_5

    .line 472
    sget-object v2, Lcom/mediatek/ngin3d/Vec3;->Y_AXIS:Lcom/mediatek/ngin3d/Vec3;

    invoke-virtual {p0, v2}, Lcom/mediatek/ngin3d/Quaternion;->applyInverseTo(Lcom/mediatek/ngin3d/Vec3;)Lcom/mediatek/ngin3d/Vec3;

    move-result-object v0

    .line 473
    .restart local v0    # "v1":Lcom/mediatek/ngin3d/Vec3;
    sget-object v2, Lcom/mediatek/ngin3d/Vec3;->X_AXIS:Lcom/mediatek/ngin3d/Vec3;

    invoke-virtual {p0, v2}, Lcom/mediatek/ngin3d/Quaternion;->applyTo(Lcom/mediatek/ngin3d/Vec3;)Lcom/mediatek/ngin3d/Vec3;

    move-result-object v1

    .line 474
    .restart local v1    # "v2":Lcom/mediatek/ngin3d/Vec3;
    iget v2, v1, Lcom/mediatek/ngin3d/Vec3;->y:F

    float-to-double v2, v2

    cmpg-double v2, v2, v4

    if-ltz v2, :cond_3

    iget v2, v1, Lcom/mediatek/ngin3d/Vec3;->y:F

    float-to-double v2, v2

    cmpl-double v2, v2, v6

    if-lez v2, :cond_4

    .line 475
    :cond_3
    const-string v2, "Quaternion"

    const-string v3, "Touch Cardan Euler Singularity"

    invoke-static {v2, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 477
    :cond_4
    const/4 v2, 0x3

    new-array v2, v2, [F

    .line 478
    iget v3, v0, Lcom/mediatek/ngin3d/Vec3;->z:F

    float-to-double v4, v3

    iget v3, v0, Lcom/mediatek/ngin3d/Vec3;->y:F

    float-to-double v6, v3

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v4

    neg-double v4, v4

    double-to-float v3, v4

    aput v3, v2, v8

    .line 479
    iget v3, v1, Lcom/mediatek/ngin3d/Vec3;->y:F

    float-to-double v4, v3

    invoke-static {v4, v5}, Ljava/lang/Math;->asin(D)D

    move-result-wide v4

    neg-double v4, v4

    invoke-static {v4, v5}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v4

    neg-double v4, v4

    double-to-float v3, v4

    aput v3, v2, v9

    .line 480
    iget v3, v1, Lcom/mediatek/ngin3d/Vec3;->z:F

    float-to-double v4, v3

    iget v3, v1, Lcom/mediatek/ngin3d/Vec3;->x:F

    float-to-double v6, v3

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v4

    neg-double v4, v4

    double-to-float v3, v4

    aput v3, v2, v10

    goto :goto_0

    .line 483
    .end local v0    # "v1":Lcom/mediatek/ngin3d/Vec3;
    .end local v1    # "v2":Lcom/mediatek/ngin3d/Vec3;
    :cond_5
    sget-object v2, Lcom/mediatek/ngin3d/EulerOrder;->YXZ:Lcom/mediatek/ngin3d/EulerOrder;

    if-ne p1, v2, :cond_8

    .line 490
    sget-object v2, Lcom/mediatek/ngin3d/Vec3;->Z_AXIS:Lcom/mediatek/ngin3d/Vec3;

    invoke-virtual {p0, v2}, Lcom/mediatek/ngin3d/Quaternion;->applyInverseTo(Lcom/mediatek/ngin3d/Vec3;)Lcom/mediatek/ngin3d/Vec3;

    move-result-object v0

    .line 491
    .restart local v0    # "v1":Lcom/mediatek/ngin3d/Vec3;
    sget-object v2, Lcom/mediatek/ngin3d/Vec3;->Y_AXIS:Lcom/mediatek/ngin3d/Vec3;

    invoke-virtual {p0, v2}, Lcom/mediatek/ngin3d/Quaternion;->applyTo(Lcom/mediatek/ngin3d/Vec3;)Lcom/mediatek/ngin3d/Vec3;

    move-result-object v1

    .line 492
    .restart local v1    # "v2":Lcom/mediatek/ngin3d/Vec3;
    iget v2, v1, Lcom/mediatek/ngin3d/Vec3;->z:F

    float-to-double v2, v2

    cmpg-double v2, v2, v4

    if-ltz v2, :cond_6

    iget v2, v1, Lcom/mediatek/ngin3d/Vec3;->z:F

    float-to-double v2, v2

    cmpl-double v2, v2, v6

    if-lez v2, :cond_7

    .line 493
    :cond_6
    const-string v2, "Quaternion"

    const-string v3, "Touch Cardan Euler Singularity"

    invoke-static {v2, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 495
    :cond_7
    const/4 v2, 0x3

    new-array v2, v2, [F

    .line 496
    iget v3, v0, Lcom/mediatek/ngin3d/Vec3;->x:F

    float-to-double v4, v3

    iget v3, v0, Lcom/mediatek/ngin3d/Vec3;->z:F

    float-to-double v6, v3

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v4

    neg-double v4, v4

    double-to-float v3, v4

    aput v3, v2, v8

    .line 497
    iget v3, v1, Lcom/mediatek/ngin3d/Vec3;->z:F

    float-to-double v4, v3

    invoke-static {v4, v5}, Ljava/lang/Math;->asin(D)D

    move-result-wide v4

    neg-double v4, v4

    invoke-static {v4, v5}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v4

    neg-double v4, v4

    double-to-float v3, v4

    aput v3, v2, v9

    .line 498
    iget v3, v1, Lcom/mediatek/ngin3d/Vec3;->x:F

    float-to-double v4, v3

    iget v3, v1, Lcom/mediatek/ngin3d/Vec3;->y:F

    float-to-double v6, v3

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v4

    neg-double v4, v4

    double-to-float v3, v4

    aput v3, v2, v10

    goto/16 :goto_0

    .line 501
    .end local v0    # "v1":Lcom/mediatek/ngin3d/Vec3;
    .end local v1    # "v2":Lcom/mediatek/ngin3d/Vec3;
    :cond_8
    sget-object v2, Lcom/mediatek/ngin3d/EulerOrder;->YZX:Lcom/mediatek/ngin3d/EulerOrder;

    if-ne p1, v2, :cond_b

    .line 508
    sget-object v2, Lcom/mediatek/ngin3d/Vec3;->X_AXIS:Lcom/mediatek/ngin3d/Vec3;

    invoke-virtual {p0, v2}, Lcom/mediatek/ngin3d/Quaternion;->applyInverseTo(Lcom/mediatek/ngin3d/Vec3;)Lcom/mediatek/ngin3d/Vec3;

    move-result-object v0

    .line 509
    .restart local v0    # "v1":Lcom/mediatek/ngin3d/Vec3;
    sget-object v2, Lcom/mediatek/ngin3d/Vec3;->Y_AXIS:Lcom/mediatek/ngin3d/Vec3;

    invoke-virtual {p0, v2}, Lcom/mediatek/ngin3d/Quaternion;->applyTo(Lcom/mediatek/ngin3d/Vec3;)Lcom/mediatek/ngin3d/Vec3;

    move-result-object v1

    .line 510
    .restart local v1    # "v2":Lcom/mediatek/ngin3d/Vec3;
    iget v2, v1, Lcom/mediatek/ngin3d/Vec3;->x:F

    float-to-double v2, v2

    cmpg-double v2, v2, v4

    if-ltz v2, :cond_9

    iget v2, v1, Lcom/mediatek/ngin3d/Vec3;->x:F

    float-to-double v2, v2

    cmpl-double v2, v2, v6

    if-lez v2, :cond_a

    .line 511
    :cond_9
    const-string v2, "Quaternion"

    const-string v3, "Touch Cardan Euler Singularity"

    invoke-static {v2, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 513
    :cond_a
    const/4 v2, 0x3

    new-array v2, v2, [F

    .line 514
    iget v3, v0, Lcom/mediatek/ngin3d/Vec3;->z:F

    neg-float v3, v3

    float-to-double v4, v3

    iget v3, v0, Lcom/mediatek/ngin3d/Vec3;->x:F

    float-to-double v6, v3

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v4

    neg-double v4, v4

    double-to-float v3, v4

    aput v3, v2, v8

    .line 515
    iget v3, v1, Lcom/mediatek/ngin3d/Vec3;->x:F

    float-to-double v4, v3

    invoke-static {v4, v5}, Ljava/lang/Math;->asin(D)D

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v4

    neg-double v4, v4

    double-to-float v3, v4

    aput v3, v2, v9

    .line 516
    iget v3, v1, Lcom/mediatek/ngin3d/Vec3;->z:F

    neg-float v3, v3

    float-to-double v4, v3

    iget v3, v1, Lcom/mediatek/ngin3d/Vec3;->y:F

    float-to-double v6, v3

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v4

    neg-double v4, v4

    double-to-float v3, v4

    aput v3, v2, v10

    goto/16 :goto_0

    .line 519
    .end local v0    # "v1":Lcom/mediatek/ngin3d/Vec3;
    .end local v1    # "v2":Lcom/mediatek/ngin3d/Vec3;
    :cond_b
    sget-object v2, Lcom/mediatek/ngin3d/EulerOrder;->ZXY:Lcom/mediatek/ngin3d/EulerOrder;

    if-ne p1, v2, :cond_e

    .line 526
    sget-object v2, Lcom/mediatek/ngin3d/Vec3;->Y_AXIS:Lcom/mediatek/ngin3d/Vec3;

    invoke-virtual {p0, v2}, Lcom/mediatek/ngin3d/Quaternion;->applyInverseTo(Lcom/mediatek/ngin3d/Vec3;)Lcom/mediatek/ngin3d/Vec3;

    move-result-object v0

    .line 527
    .restart local v0    # "v1":Lcom/mediatek/ngin3d/Vec3;
    sget-object v2, Lcom/mediatek/ngin3d/Vec3;->Z_AXIS:Lcom/mediatek/ngin3d/Vec3;

    invoke-virtual {p0, v2}, Lcom/mediatek/ngin3d/Quaternion;->applyTo(Lcom/mediatek/ngin3d/Vec3;)Lcom/mediatek/ngin3d/Vec3;

    move-result-object v1

    .line 528
    .restart local v1    # "v2":Lcom/mediatek/ngin3d/Vec3;
    iget v2, v1, Lcom/mediatek/ngin3d/Vec3;->y:F

    float-to-double v2, v2

    cmpg-double v2, v2, v4

    if-ltz v2, :cond_c

    iget v2, v1, Lcom/mediatek/ngin3d/Vec3;->y:F

    float-to-double v2, v2

    cmpl-double v2, v2, v6

    if-lez v2, :cond_d

    .line 529
    :cond_c
    const-string v2, "Quaternion"

    const-string v3, "Touch Cardan Euler Singularity"

    invoke-static {v2, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 531
    :cond_d
    const/4 v2, 0x3

    new-array v2, v2, [F

    .line 532
    iget v3, v0, Lcom/mediatek/ngin3d/Vec3;->x:F

    neg-float v3, v3

    float-to-double v4, v3

    iget v3, v0, Lcom/mediatek/ngin3d/Vec3;->y:F

    float-to-double v6, v3

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v4

    neg-double v4, v4

    double-to-float v3, v4

    aput v3, v2, v8

    .line 533
    iget v3, v1, Lcom/mediatek/ngin3d/Vec3;->y:F

    float-to-double v4, v3

    invoke-static {v4, v5}, Ljava/lang/Math;->asin(D)D

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v4

    neg-double v4, v4

    double-to-float v3, v4

    aput v3, v2, v9

    .line 534
    iget v3, v1, Lcom/mediatek/ngin3d/Vec3;->x:F

    neg-float v3, v3

    float-to-double v4, v3

    iget v3, v1, Lcom/mediatek/ngin3d/Vec3;->z:F

    float-to-double v6, v3

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v4

    neg-double v4, v4

    double-to-float v3, v4

    aput v3, v2, v10

    goto/16 :goto_0

    .line 544
    .end local v0    # "v1":Lcom/mediatek/ngin3d/Vec3;
    .end local v1    # "v2":Lcom/mediatek/ngin3d/Vec3;
    :cond_e
    sget-object v2, Lcom/mediatek/ngin3d/Vec3;->X_AXIS:Lcom/mediatek/ngin3d/Vec3;

    invoke-virtual {p0, v2}, Lcom/mediatek/ngin3d/Quaternion;->applyInverseTo(Lcom/mediatek/ngin3d/Vec3;)Lcom/mediatek/ngin3d/Vec3;

    move-result-object v0

    .line 545
    .restart local v0    # "v1":Lcom/mediatek/ngin3d/Vec3;
    sget-object v2, Lcom/mediatek/ngin3d/Vec3;->Z_AXIS:Lcom/mediatek/ngin3d/Vec3;

    invoke-virtual {p0, v2}, Lcom/mediatek/ngin3d/Quaternion;->applyTo(Lcom/mediatek/ngin3d/Vec3;)Lcom/mediatek/ngin3d/Vec3;

    move-result-object v1

    .line 546
    .restart local v1    # "v2":Lcom/mediatek/ngin3d/Vec3;
    iget v2, v1, Lcom/mediatek/ngin3d/Vec3;->x:F

    float-to-double v2, v2

    cmpg-double v2, v2, v4

    if-ltz v2, :cond_f

    iget v2, v1, Lcom/mediatek/ngin3d/Vec3;->x:F

    float-to-double v2, v2

    cmpl-double v2, v2, v6

    if-lez v2, :cond_10

    .line 547
    :cond_f
    const-string v2, "Quaternion"

    const-string v3, "Touch Cardan Euler Singularity"

    invoke-static {v2, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 549
    :cond_10
    const/4 v2, 0x3

    new-array v2, v2, [F

    .line 550
    iget v3, v0, Lcom/mediatek/ngin3d/Vec3;->y:F

    float-to-double v4, v3

    iget v3, v0, Lcom/mediatek/ngin3d/Vec3;->x:F

    float-to-double v6, v3

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v4

    neg-double v4, v4

    double-to-float v3, v4

    aput v3, v2, v8

    .line 551
    iget v3, v1, Lcom/mediatek/ngin3d/Vec3;->x:F

    float-to-double v4, v3

    invoke-static {v4, v5}, Ljava/lang/Math;->asin(D)D

    move-result-wide v4

    neg-double v4, v4

    invoke-static {v4, v5}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v4

    neg-double v4, v4

    double-to-float v3, v4

    aput v3, v2, v9

    .line 552
    iget v3, v1, Lcom/mediatek/ngin3d/Vec3;->y:F

    float-to-double v4, v3

    iget v3, v1, Lcom/mediatek/ngin3d/Vec3;->z:F

    float-to-double v6, v3

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v4

    neg-double v4, v4

    double-to-float v3, v4

    aput v3, v2, v10

    goto/16 :goto_0
.end method

.method public getQ0()F
    .locals 1

    .prologue
    .line 610
    iget v0, p0, Lcom/mediatek/ngin3d/Quaternion;->mQ0:F

    return v0
.end method

.method public getQ1()F
    .locals 1

    .prologue
    .line 619
    iget v0, p0, Lcom/mediatek/ngin3d/Quaternion;->mQ1:F

    return v0
.end method

.method public getQ2()F
    .locals 1

    .prologue
    .line 628
    iget v0, p0, Lcom/mediatek/ngin3d/Quaternion;->mQ2:F

    return v0
.end method

.method public getQ3()F
    .locals 1

    .prologue
    .line 637
    iget v0, p0, Lcom/mediatek/ngin3d/Quaternion;->mQ3:F

    return v0
.end method

.method public hashCode()I
    .locals 5

    .prologue
    const/4 v1, 0x0

    const/4 v4, 0x0

    .line 355
    iget v2, p0, Lcom/mediatek/ngin3d/Quaternion;->mQ0:F

    cmpl-float v2, v2, v4

    if-nez v2, :cond_0

    move v0, v1

    .line 356
    .local v0, "result":I
    :goto_0
    mul-int/lit8 v3, v0, 0x1f

    iget v2, p0, Lcom/mediatek/ngin3d/Quaternion;->mQ1:F

    cmpl-float v2, v2, v4

    if-nez v2, :cond_1

    move v2, v1

    :goto_1
    add-int v0, v3, v2

    .line 357
    mul-int/lit8 v3, v0, 0x1f

    iget v2, p0, Lcom/mediatek/ngin3d/Quaternion;->mQ2:F

    cmpl-float v2, v2, v4

    if-nez v2, :cond_2

    move v2, v1

    :goto_2
    add-int v0, v3, v2

    .line 358
    mul-int/lit8 v2, v0, 0x1f

    iget v3, p0, Lcom/mediatek/ngin3d/Quaternion;->mQ3:F

    cmpl-float v3, v3, v4

    if-nez v3, :cond_3

    :goto_3
    add-int v0, v2, v1

    .line 359
    return v0

    .line 355
    .end local v0    # "result":I
    :cond_0
    iget v2, p0, Lcom/mediatek/ngin3d/Quaternion;->mQ0:F

    invoke-static {v2}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v0

    goto :goto_0

    .line 356
    .restart local v0    # "result":I
    :cond_1
    iget v2, p0, Lcom/mediatek/ngin3d/Quaternion;->mQ1:F

    invoke-static {v2}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v2

    goto :goto_1

    .line 357
    :cond_2
    iget v2, p0, Lcom/mediatek/ngin3d/Quaternion;->mQ2:F

    invoke-static {v2}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v2

    goto :goto_2

    .line 358
    :cond_3
    iget v1, p0, Lcom/mediatek/ngin3d/Quaternion;->mQ3:F

    invoke-static {v1}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v1

    goto :goto_3
.end method

.method public final idt()Lcom/mediatek/ngin3d/Quaternion;
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 275
    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p0, v0, v1, v1, v1}, Lcom/mediatek/ngin3d/Quaternion;->set(FFFF)Lcom/mediatek/ngin3d/Quaternion;

    .line 276
    return-object p0
.end method

.method public len()F
    .locals 3

    .prologue
    .line 172
    iget v0, p0, Lcom/mediatek/ngin3d/Quaternion;->mQ0:F

    iget v1, p0, Lcom/mediatek/ngin3d/Quaternion;->mQ0:F

    mul-float/2addr v0, v1

    iget v1, p0, Lcom/mediatek/ngin3d/Quaternion;->mQ1:F

    iget v2, p0, Lcom/mediatek/ngin3d/Quaternion;->mQ1:F

    mul-float/2addr v1, v2

    add-float/2addr v0, v1

    iget v1, p0, Lcom/mediatek/ngin3d/Quaternion;->mQ2:F

    iget v2, p0, Lcom/mediatek/ngin3d/Quaternion;->mQ2:F

    mul-float/2addr v1, v2

    add-float/2addr v0, v1

    iget v1, p0, Lcom/mediatek/ngin3d/Quaternion;->mQ3:F

    iget v2, p0, Lcom/mediatek/ngin3d/Quaternion;->mQ3:F

    mul-float/2addr v1, v2

    add-float/2addr v0, v1

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    double-to-float v0, v0

    return v0
.end method

.method public len2()F
    .locals 3

    .prologue
    .line 214
    iget v0, p0, Lcom/mediatek/ngin3d/Quaternion;->mQ0:F

    iget v1, p0, Lcom/mediatek/ngin3d/Quaternion;->mQ0:F

    mul-float/2addr v0, v1

    iget v1, p0, Lcom/mediatek/ngin3d/Quaternion;->mQ1:F

    iget v2, p0, Lcom/mediatek/ngin3d/Quaternion;->mQ1:F

    mul-float/2addr v1, v2

    add-float/2addr v0, v1

    iget v1, p0, Lcom/mediatek/ngin3d/Quaternion;->mQ2:F

    iget v2, p0, Lcom/mediatek/ngin3d/Quaternion;->mQ2:F

    mul-float/2addr v1, v2

    add-float/2addr v0, v1

    iget v1, p0, Lcom/mediatek/ngin3d/Quaternion;->mQ3:F

    iget v2, p0, Lcom/mediatek/ngin3d/Quaternion;->mQ3:F

    mul-float/2addr v1, v2

    add-float/2addr v0, v1

    return v0
.end method

.method public mul(F)Lcom/mediatek/ngin3d/Quaternion;
    .locals 1
    .param p1, "scalar"    # F

    .prologue
    .line 379
    iget v0, p0, Lcom/mediatek/ngin3d/Quaternion;->mQ0:F

    mul-float/2addr v0, p1

    iput v0, p0, Lcom/mediatek/ngin3d/Quaternion;->mQ0:F

    .line 380
    iget v0, p0, Lcom/mediatek/ngin3d/Quaternion;->mQ1:F

    mul-float/2addr v0, p1

    iput v0, p0, Lcom/mediatek/ngin3d/Quaternion;->mQ1:F

    .line 381
    iget v0, p0, Lcom/mediatek/ngin3d/Quaternion;->mQ2:F

    mul-float/2addr v0, p1

    iput v0, p0, Lcom/mediatek/ngin3d/Quaternion;->mQ2:F

    .line 382
    iget v0, p0, Lcom/mediatek/ngin3d/Quaternion;->mQ3:F

    mul-float/2addr v0, p1

    iput v0, p0, Lcom/mediatek/ngin3d/Quaternion;->mQ3:F

    .line 383
    return-object p0
.end method

.method public multiply(Lcom/mediatek/ngin3d/Quaternion;)Lcom/mediatek/ngin3d/Quaternion;
    .locals 8
    .param p1, "r"    # Lcom/mediatek/ngin3d/Quaternion;

    .prologue
    .line 257
    iget v4, p1, Lcom/mediatek/ngin3d/Quaternion;->mQ0:F

    iget v5, p0, Lcom/mediatek/ngin3d/Quaternion;->mQ0:F

    mul-float/2addr v4, v5

    iget v5, p1, Lcom/mediatek/ngin3d/Quaternion;->mQ1:F

    iget v6, p0, Lcom/mediatek/ngin3d/Quaternion;->mQ1:F

    mul-float/2addr v5, v6

    iget v6, p1, Lcom/mediatek/ngin3d/Quaternion;->mQ2:F

    iget v7, p0, Lcom/mediatek/ngin3d/Quaternion;->mQ2:F

    mul-float/2addr v6, v7

    add-float/2addr v5, v6

    iget v6, p1, Lcom/mediatek/ngin3d/Quaternion;->mQ3:F

    iget v7, p0, Lcom/mediatek/ngin3d/Quaternion;->mQ3:F

    mul-float/2addr v6, v7

    add-float/2addr v5, v6

    sub-float v0, v4, v5

    .line 258
    .local v0, "newQ0":F
    iget v4, p1, Lcom/mediatek/ngin3d/Quaternion;->mQ1:F

    iget v5, p0, Lcom/mediatek/ngin3d/Quaternion;->mQ0:F

    mul-float/2addr v4, v5

    iget v5, p1, Lcom/mediatek/ngin3d/Quaternion;->mQ0:F

    iget v6, p0, Lcom/mediatek/ngin3d/Quaternion;->mQ1:F

    mul-float/2addr v5, v6

    add-float/2addr v4, v5

    iget v5, p1, Lcom/mediatek/ngin3d/Quaternion;->mQ2:F

    iget v6, p0, Lcom/mediatek/ngin3d/Quaternion;->mQ3:F

    mul-float/2addr v5, v6

    add-float/2addr v4, v5

    iget v5, p1, Lcom/mediatek/ngin3d/Quaternion;->mQ3:F

    iget v6, p0, Lcom/mediatek/ngin3d/Quaternion;->mQ2:F

    mul-float/2addr v5, v6

    sub-float v1, v4, v5

    .line 259
    .local v1, "newQ1":F
    iget v4, p1, Lcom/mediatek/ngin3d/Quaternion;->mQ2:F

    iget v5, p0, Lcom/mediatek/ngin3d/Quaternion;->mQ0:F

    mul-float/2addr v4, v5

    iget v5, p1, Lcom/mediatek/ngin3d/Quaternion;->mQ0:F

    iget v6, p0, Lcom/mediatek/ngin3d/Quaternion;->mQ2:F

    mul-float/2addr v5, v6

    add-float/2addr v4, v5

    iget v5, p1, Lcom/mediatek/ngin3d/Quaternion;->mQ3:F

    iget v6, p0, Lcom/mediatek/ngin3d/Quaternion;->mQ1:F

    mul-float/2addr v5, v6

    add-float/2addr v4, v5

    iget v5, p1, Lcom/mediatek/ngin3d/Quaternion;->mQ1:F

    iget v6, p0, Lcom/mediatek/ngin3d/Quaternion;->mQ3:F

    mul-float/2addr v5, v6

    sub-float v2, v4, v5

    .line 260
    .local v2, "newQ2":F
    iget v4, p1, Lcom/mediatek/ngin3d/Quaternion;->mQ3:F

    iget v5, p0, Lcom/mediatek/ngin3d/Quaternion;->mQ0:F

    mul-float/2addr v4, v5

    iget v5, p1, Lcom/mediatek/ngin3d/Quaternion;->mQ0:F

    iget v6, p0, Lcom/mediatek/ngin3d/Quaternion;->mQ3:F

    mul-float/2addr v5, v6

    add-float/2addr v4, v5

    iget v5, p1, Lcom/mediatek/ngin3d/Quaternion;->mQ1:F

    iget v6, p0, Lcom/mediatek/ngin3d/Quaternion;->mQ2:F

    mul-float/2addr v5, v6

    add-float/2addr v4, v5

    iget v5, p1, Lcom/mediatek/ngin3d/Quaternion;->mQ2:F

    iget v6, p0, Lcom/mediatek/ngin3d/Quaternion;->mQ1:F

    mul-float/2addr v5, v6

    sub-float v3, v4, v5

    .line 262
    .local v3, "newQ3":F
    iput v0, p0, Lcom/mediatek/ngin3d/Quaternion;->mQ0:F

    .line 263
    iput v1, p0, Lcom/mediatek/ngin3d/Quaternion;->mQ1:F

    .line 264
    iput v2, p0, Lcom/mediatek/ngin3d/Quaternion;->mQ2:F

    .line 265
    iput v3, p0, Lcom/mediatek/ngin3d/Quaternion;->mQ3:F

    .line 266
    return-object p0
.end method

.method public nor()Lcom/mediatek/ngin3d/Quaternion;
    .locals 4

    .prologue
    .line 223
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/Quaternion;->len2()F

    move-result v0

    .line 224
    .local v0, "len":F
    const/4 v1, 0x0

    cmpl-float v1, v0, v1

    if-eqz v1, :cond_0

    const/high16 v1, 0x3f800000    # 1.0f

    sub-float v1, v0, v1

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const v2, 0x3727c5ac    # 1.0E-5f

    cmpl-float v1, v1, v2

    if-lez v1, :cond_0

    .line 225
    float-to-double v2, v0

    invoke-static {v2, v3}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v2

    double-to-float v0, v2

    .line 226
    iget v1, p0, Lcom/mediatek/ngin3d/Quaternion;->mQ3:F

    div-float/2addr v1, v0

    iput v1, p0, Lcom/mediatek/ngin3d/Quaternion;->mQ3:F

    .line 227
    iget v1, p0, Lcom/mediatek/ngin3d/Quaternion;->mQ0:F

    div-float/2addr v1, v0

    iput v1, p0, Lcom/mediatek/ngin3d/Quaternion;->mQ0:F

    .line 228
    iget v1, p0, Lcom/mediatek/ngin3d/Quaternion;->mQ1:F

    div-float/2addr v1, v0

    iput v1, p0, Lcom/mediatek/ngin3d/Quaternion;->mQ1:F

    .line 229
    iget v1, p0, Lcom/mediatek/ngin3d/Quaternion;->mQ2:F

    div-float/2addr v1, v0

    iput v1, p0, Lcom/mediatek/ngin3d/Quaternion;->mQ2:F

    .line 231
    :cond_0
    return-object p0
.end method

.method public final set(FFFF)Lcom/mediatek/ngin3d/Quaternion;
    .locals 0
    .param p1, "x"    # F
    .param p2, "y"    # F
    .param p3, "z"    # F
    .param p4, "w"    # F

    .prologue
    .line 121
    iput p1, p0, Lcom/mediatek/ngin3d/Quaternion;->mQ0:F

    .line 122
    iput p2, p0, Lcom/mediatek/ngin3d/Quaternion;->mQ1:F

    .line 123
    iput p3, p0, Lcom/mediatek/ngin3d/Quaternion;->mQ2:F

    .line 124
    iput p4, p0, Lcom/mediatek/ngin3d/Quaternion;->mQ3:F

    .line 125
    return-object p0
.end method

.method public final set(Lcom/mediatek/ngin3d/Quaternion;)Lcom/mediatek/ngin3d/Quaternion;
    .locals 4
    .param p1, "quaternion"    # Lcom/mediatek/ngin3d/Quaternion;

    .prologue
    .line 135
    iget v0, p1, Lcom/mediatek/ngin3d/Quaternion;->mQ0:F

    iget v1, p1, Lcom/mediatek/ngin3d/Quaternion;->mQ1:F

    iget v2, p1, Lcom/mediatek/ngin3d/Quaternion;->mQ2:F

    iget v3, p1, Lcom/mediatek/ngin3d/Quaternion;->mQ3:F

    invoke-virtual {p0, v0, v1, v2, v3}, Lcom/mediatek/ngin3d/Quaternion;->set(FFFF)Lcom/mediatek/ngin3d/Quaternion;

    move-result-object v0

    return-object v0
.end method

.method public final set(Lcom/mediatek/ngin3d/Vec3;F)Lcom/mediatek/ngin3d/Quaternion;
    .locals 16
    .param p1, "axis"    # Lcom/mediatek/ngin3d/Vec3;
    .param p2, "angle"    # F

    .prologue
    .line 146
    invoke-virtual/range {p1 .. p1}, Lcom/mediatek/ngin3d/Vec3;->getLength()F

    move-result v10

    float-to-double v8, v10

    .line 147
    .local v8, "norm":D
    const-wide/16 v10, 0x0

    cmpl-double v10, v8, v10

    if-nez v10, :cond_0

    .line 148
    new-instance v10, Lcom/mediatek/ngin3d/utils/Ngin3dException;

    const-string v11, "MathRuntimeException"

    invoke-direct {v10, v11}, Lcom/mediatek/ngin3d/utils/Ngin3dException;-><init>(Ljava/lang/String;)V

    throw v10

    .line 150
    :cond_0
    move/from16 v0, p2

    float-to-double v10, v0

    invoke-static {v10, v11}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v2

    .line 152
    .local v2, "angrad":D
    const-wide/high16 v10, 0x3fe0000000000000L    # 0.5

    mul-double v6, v10, v2

    .line 153
    .local v6, "halfAngle":D
    invoke-static {v6, v7}, Ljava/lang/Math;->sin(D)D

    move-result-wide v10

    div-double v4, v10, v8

    .line 155
    .local v4, "coeff":D
    invoke-static {v6, v7}, Ljava/lang/Math;->cos(D)D

    move-result-wide v10

    double-to-float v10, v10

    move-object/from16 v0, p1

    iget v11, v0, Lcom/mediatek/ngin3d/Vec3;->x:F

    float-to-double v12, v11

    mul-double/2addr v12, v4

    double-to-float v11, v12

    .line 156
    move-object/from16 v0, p1

    iget v12, v0, Lcom/mediatek/ngin3d/Vec3;->y:F

    float-to-double v12, v12

    mul-double/2addr v12, v4

    double-to-float v12, v12

    move-object/from16 v0, p1

    iget v13, v0, Lcom/mediatek/ngin3d/Vec3;->z:F

    float-to-double v14, v13

    mul-double/2addr v14, v4

    double-to-float v13, v14

    .line 155
    move-object/from16 v0, p0

    invoke-virtual {v0, v10, v11, v12, v13}, Lcom/mediatek/ngin3d/Quaternion;->set(FFFF)Lcom/mediatek/ngin3d/Quaternion;

    move-result-object v10

    return-object v10
.end method

.method public setEulerAngles(Lcom/mediatek/ngin3d/EulerOrder;FFF)Lcom/mediatek/ngin3d/Quaternion;
    .locals 5
    .param p1, "order"    # Lcom/mediatek/ngin3d/EulerOrder;
    .param p2, "alpha1"    # F
    .param p3, "alpha2"    # F
    .param p4, "alpha3"    # F

    .prologue
    .line 195
    new-instance v1, Lcom/mediatek/ngin3d/Quaternion;

    invoke-virtual {p1}, Lcom/mediatek/ngin3d/EulerOrder;->getA1()Lcom/mediatek/ngin3d/Vec3;

    move-result-object v4

    invoke-direct {v1, v4, p2}, Lcom/mediatek/ngin3d/Quaternion;-><init>(Lcom/mediatek/ngin3d/Vec3;F)V

    .line 196
    .local v1, "r1":Lcom/mediatek/ngin3d/Quaternion;
    new-instance v2, Lcom/mediatek/ngin3d/Quaternion;

    invoke-virtual {p1}, Lcom/mediatek/ngin3d/EulerOrder;->getA2()Lcom/mediatek/ngin3d/Vec3;

    move-result-object v4

    invoke-direct {v2, v4, p3}, Lcom/mediatek/ngin3d/Quaternion;-><init>(Lcom/mediatek/ngin3d/Vec3;F)V

    .line 197
    .local v2, "r2":Lcom/mediatek/ngin3d/Quaternion;
    new-instance v3, Lcom/mediatek/ngin3d/Quaternion;

    invoke-virtual {p1}, Lcom/mediatek/ngin3d/EulerOrder;->getA3()Lcom/mediatek/ngin3d/Vec3;

    move-result-object v4

    invoke-direct {v3, v4, p4}, Lcom/mediatek/ngin3d/Quaternion;-><init>(Lcom/mediatek/ngin3d/Vec3;F)V

    .line 198
    .local v3, "r3":Lcom/mediatek/ngin3d/Quaternion;
    invoke-virtual {v2, v3}, Lcom/mediatek/ngin3d/Quaternion;->multiply(Lcom/mediatek/ngin3d/Quaternion;)Lcom/mediatek/ngin3d/Quaternion;

    move-result-object v4

    invoke-virtual {v1, v4}, Lcom/mediatek/ngin3d/Quaternion;->multiply(Lcom/mediatek/ngin3d/Quaternion;)Lcom/mediatek/ngin3d/Quaternion;

    move-result-object v0

    .line 200
    .local v0, "composed":Lcom/mediatek/ngin3d/Quaternion;
    iget v4, v0, Lcom/mediatek/ngin3d/Quaternion;->mQ0:F

    iput v4, p0, Lcom/mediatek/ngin3d/Quaternion;->mQ0:F

    .line 201
    iget v4, v0, Lcom/mediatek/ngin3d/Quaternion;->mQ1:F

    iput v4, p0, Lcom/mediatek/ngin3d/Quaternion;->mQ1:F

    .line 202
    iget v4, v0, Lcom/mediatek/ngin3d/Quaternion;->mQ2:F

    iput v4, p0, Lcom/mediatek/ngin3d/Quaternion;->mQ2:F

    .line 203
    iget v4, v0, Lcom/mediatek/ngin3d/Quaternion;->mQ3:F

    iput v4, p0, Lcom/mediatek/ngin3d/Quaternion;->mQ3:F

    .line 205
    return-object p0
.end method

.method public slerp(Lcom/mediatek/ngin3d/Quaternion;F)Lcom/mediatek/ngin3d/Quaternion;
    .locals 18
    .param p1, "end"    # Lcom/mediatek/ngin3d/Quaternion;
    .param p2, "alpha"    # F

    .prologue
    .line 290
    invoke-virtual/range {p0 .. p1}, Lcom/mediatek/ngin3d/Quaternion;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_0

    .line 328
    :goto_0
    return-object p0

    .line 294
    :cond_0
    invoke-virtual/range {p0 .. p1}, Lcom/mediatek/ngin3d/Quaternion;->dot(Lcom/mediatek/ngin3d/Quaternion;)F

    move-result v4

    .line 296
    .local v4, "result":F
    float-to-double v14, v4

    const-wide/16 v16, 0x0

    cmpg-double v13, v14, v16

    if-gez v13, :cond_1

    .line 298
    const/high16 v13, -0x40800000    # -1.0f

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Lcom/mediatek/ngin3d/Quaternion;->mul(F)Lcom/mediatek/ngin3d/Quaternion;

    .line 299
    neg-float v4, v4

    .line 303
    :cond_1
    const/high16 v13, 0x3f800000    # 1.0f

    sub-float v5, v13, p2

    .line 304
    .local v5, "scale0":F
    move/from16 v6, p2

    .line 308
    .local v6, "scale1":F
    const/high16 v13, 0x3f800000    # 1.0f

    sub-float/2addr v13, v4

    float-to-double v14, v13

    const-wide v16, 0x3fb999999999999aL    # 0.1

    cmpl-double v13, v14, v16

    if-lez v13, :cond_2

    .line 310
    float-to-double v14, v4

    invoke-static {v14, v15}, Ljava/lang/Math;->acos(D)D

    move-result-wide v8

    .line 311
    .local v8, "theta":D
    const-wide/high16 v14, 0x3ff0000000000000L    # 1.0

    invoke-static {v8, v9}, Ljava/lang/Math;->sin(D)D

    move-result-wide v16

    div-double v2, v14, v16

    .line 315
    .local v2, "invSinTheta":D
    const/high16 v13, 0x3f800000    # 1.0f

    sub-float v13, v13, p2

    float-to-double v14, v13

    mul-double/2addr v14, v8

    invoke-static {v14, v15}, Ljava/lang/Math;->sin(D)D

    move-result-wide v14

    mul-double/2addr v14, v2

    double-to-float v5, v14

    .line 316
    move/from16 v0, p2

    float-to-double v14, v0

    mul-double/2addr v14, v8

    invoke-static {v14, v15}, Ljava/lang/Math;->sin(D)D

    move-result-wide v14

    mul-double/2addr v14, v2

    double-to-float v6, v14

    .line 321
    .end local v2    # "invSinTheta":D
    .end local v8    # "theta":D
    :cond_2
    move-object/from16 v0, p0

    iget v13, v0, Lcom/mediatek/ngin3d/Quaternion;->mQ0:F

    mul-float/2addr v13, v5

    move-object/from16 v0, p1

    iget v14, v0, Lcom/mediatek/ngin3d/Quaternion;->mQ0:F

    mul-float/2addr v14, v6

    add-float v10, v13, v14

    .line 322
    .local v10, "x":F
    move-object/from16 v0, p0

    iget v13, v0, Lcom/mediatek/ngin3d/Quaternion;->mQ1:F

    mul-float/2addr v13, v5

    move-object/from16 v0, p1

    iget v14, v0, Lcom/mediatek/ngin3d/Quaternion;->mQ1:F

    mul-float/2addr v14, v6

    add-float v11, v13, v14

    .line 323
    .local v11, "y":F
    move-object/from16 v0, p0

    iget v13, v0, Lcom/mediatek/ngin3d/Quaternion;->mQ2:F

    mul-float/2addr v13, v5

    move-object/from16 v0, p1

    iget v14, v0, Lcom/mediatek/ngin3d/Quaternion;->mQ2:F

    mul-float/2addr v14, v6

    add-float v12, v13, v14

    .line 324
    .local v12, "z":F
    move-object/from16 v0, p0

    iget v13, v0, Lcom/mediatek/ngin3d/Quaternion;->mQ3:F

    mul-float/2addr v13, v5

    move-object/from16 v0, p1

    iget v14, v0, Lcom/mediatek/ngin3d/Quaternion;->mQ3:F

    mul-float/2addr v14, v6

    add-float v7, v13, v14

    .line 325
    .local v7, "w":F
    move-object/from16 v0, p0

    invoke-virtual {v0, v10, v11, v12, v7}, Lcom/mediatek/ngin3d/Quaternion;->set(FFFF)Lcom/mediatek/ngin3d/Quaternion;

    goto :goto_0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .prologue
    .line 182
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/mediatek/ngin3d/Quaternion;->mQ0:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "|"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/mediatek/ngin3d/Quaternion;->mQ1:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "|"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/mediatek/ngin3d/Quaternion;->mQ2:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "|"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/mediatek/ngin3d/Quaternion;->mQ3:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
