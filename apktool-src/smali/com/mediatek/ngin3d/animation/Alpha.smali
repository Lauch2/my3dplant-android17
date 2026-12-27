.class public Lcom/mediatek/ngin3d/animation/Alpha;
.super Ljava/lang/Object;
.source "Alpha.java"

# interfaces
.implements Ljava/lang/Cloneable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/ngin3d/animation/Alpha$Listener;
    }
.end annotation


# static fields
.field private static synthetic $SWITCH_TABLE$com$mediatek$ngin3d$animation$Mode:[I


# instance fields
.field mListeners:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Lcom/mediatek/ngin3d/animation/Alpha$Listener;",
            ">;"
        }
    .end annotation
.end field

.field private mMode:Lcom/mediatek/ngin3d/animation/Mode;

.field private mTimeline:Lcom/mediatek/ngin3d/animation/Timeline;

.field private mTimelineListener:Lcom/mediatek/ngin3d/animation/Timeline$Listener;


# direct methods
.method static synthetic $SWITCH_TABLE$com$mediatek$ngin3d$animation$Mode()[I
    .locals 3

    .prologue
    .line 48
    sget-object v0, Lcom/mediatek/ngin3d/animation/Alpha;->$SWITCH_TABLE$com$mediatek$ngin3d$animation$Mode:[I

    if-eqz v0, :cond_0

    :goto_0
    return-object v0

    :cond_0
    invoke-static {}, Lcom/mediatek/ngin3d/animation/Mode;->values()[Lcom/mediatek/ngin3d/animation/Mode;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    :try_start_0
    sget-object v1, Lcom/mediatek/ngin3d/animation/Mode;->CUSTOM_MODE:Lcom/mediatek/ngin3d/animation/Mode;

    invoke-virtual {v1}, Lcom/mediatek/ngin3d/animation/Mode;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_0 .. :try_end_0} :catch_1f

    :goto_1
    :try_start_1
    sget-object v1, Lcom/mediatek/ngin3d/animation/Mode;->EASE_IN_BACK:Lcom/mediatek/ngin3d/animation/Mode;

    invoke-virtual {v1}, Lcom/mediatek/ngin3d/animation/Mode;->ordinal()I

    move-result v1

    const/16 v2, 0x1b

    aput v2, v0, v1
    :try_end_1
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1 .. :try_end_1} :catch_1e

    :goto_2
    :try_start_2
    sget-object v1, Lcom/mediatek/ngin3d/animation/Mode;->EASE_IN_BOUNCE:Lcom/mediatek/ngin3d/animation/Mode;

    invoke-virtual {v1}, Lcom/mediatek/ngin3d/animation/Mode;->ordinal()I

    move-result v1

    const/16 v2, 0x1e

    aput v2, v0, v1
    :try_end_2
    .catch Ljava/lang/NoSuchFieldError; {:try_start_2 .. :try_end_2} :catch_1d

    :goto_3
    :try_start_3
    sget-object v1, Lcom/mediatek/ngin3d/animation/Mode;->EASE_IN_CIRC:Lcom/mediatek/ngin3d/animation/Mode;

    invoke-virtual {v1}, Lcom/mediatek/ngin3d/animation/Mode;->ordinal()I

    move-result v1

    const/16 v2, 0x15

    aput v2, v0, v1
    :try_end_3
    .catch Ljava/lang/NoSuchFieldError; {:try_start_3 .. :try_end_3} :catch_1c

    :goto_4
    :try_start_4
    sget-object v1, Lcom/mediatek/ngin3d/animation/Mode;->EASE_IN_CUBIC:Lcom/mediatek/ngin3d/animation/Mode;

    invoke-virtual {v1}, Lcom/mediatek/ngin3d/animation/Mode;->ordinal()I

    move-result v1

    const/4 v2, 0x6

    aput v2, v0, v1
    :try_end_4
    .catch Ljava/lang/NoSuchFieldError; {:try_start_4 .. :try_end_4} :catch_1b

    :goto_5
    :try_start_5
    sget-object v1, Lcom/mediatek/ngin3d/animation/Mode;->EASE_IN_ELASTIC:Lcom/mediatek/ngin3d/animation/Mode;

    invoke-virtual {v1}, Lcom/mediatek/ngin3d/animation/Mode;->ordinal()I

    move-result v1

    const/16 v2, 0x18

    aput v2, v0, v1
    :try_end_5
    .catch Ljava/lang/NoSuchFieldError; {:try_start_5 .. :try_end_5} :catch_1a

    :goto_6
    :try_start_6
    sget-object v1, Lcom/mediatek/ngin3d/animation/Mode;->EASE_IN_EXPO:Lcom/mediatek/ngin3d/animation/Mode;

    invoke-virtual {v1}, Lcom/mediatek/ngin3d/animation/Mode;->ordinal()I

    move-result v1

    const/16 v2, 0x12

    aput v2, v0, v1
    :try_end_6
    .catch Ljava/lang/NoSuchFieldError; {:try_start_6 .. :try_end_6} :catch_19

    :goto_7
    :try_start_7
    sget-object v1, Lcom/mediatek/ngin3d/animation/Mode;->EASE_IN_OUT_BACK:Lcom/mediatek/ngin3d/animation/Mode;

    invoke-virtual {v1}, Lcom/mediatek/ngin3d/animation/Mode;->ordinal()I

    move-result v1

    const/16 v2, 0x1d

    aput v2, v0, v1
    :try_end_7
    .catch Ljava/lang/NoSuchFieldError; {:try_start_7 .. :try_end_7} :catch_18

    :goto_8
    :try_start_8
    sget-object v1, Lcom/mediatek/ngin3d/animation/Mode;->EASE_IN_OUT_BOUNCE:Lcom/mediatek/ngin3d/animation/Mode;

    invoke-virtual {v1}, Lcom/mediatek/ngin3d/animation/Mode;->ordinal()I

    move-result v1

    const/16 v2, 0x20

    aput v2, v0, v1
    :try_end_8
    .catch Ljava/lang/NoSuchFieldError; {:try_start_8 .. :try_end_8} :catch_17

    :goto_9
    :try_start_9
    sget-object v1, Lcom/mediatek/ngin3d/animation/Mode;->EASE_IN_OUT_CIRC:Lcom/mediatek/ngin3d/animation/Mode;

    invoke-virtual {v1}, Lcom/mediatek/ngin3d/animation/Mode;->ordinal()I

    move-result v1

    const/16 v2, 0x17

    aput v2, v0, v1
    :try_end_9
    .catch Ljava/lang/NoSuchFieldError; {:try_start_9 .. :try_end_9} :catch_16

    :goto_a
    :try_start_a
    sget-object v1, Lcom/mediatek/ngin3d/animation/Mode;->EASE_IN_OUT_CUBIC:Lcom/mediatek/ngin3d/animation/Mode;

    invoke-virtual {v1}, Lcom/mediatek/ngin3d/animation/Mode;->ordinal()I

    move-result v1

    const/16 v2, 0x8

    aput v2, v0, v1
    :try_end_a
    .catch Ljava/lang/NoSuchFieldError; {:try_start_a .. :try_end_a} :catch_15

    :goto_b
    :try_start_b
    sget-object v1, Lcom/mediatek/ngin3d/animation/Mode;->EASE_IN_OUT_ELASTIC:Lcom/mediatek/ngin3d/animation/Mode;

    invoke-virtual {v1}, Lcom/mediatek/ngin3d/animation/Mode;->ordinal()I

    move-result v1

    const/16 v2, 0x1a

    aput v2, v0, v1
    :try_end_b
    .catch Ljava/lang/NoSuchFieldError; {:try_start_b .. :try_end_b} :catch_14

    :goto_c
    :try_start_c
    sget-object v1, Lcom/mediatek/ngin3d/animation/Mode;->EASE_IN_OUT_EXPO:Lcom/mediatek/ngin3d/animation/Mode;

    invoke-virtual {v1}, Lcom/mediatek/ngin3d/animation/Mode;->ordinal()I

    move-result v1

    const/16 v2, 0x14

    aput v2, v0, v1
    :try_end_c
    .catch Ljava/lang/NoSuchFieldError; {:try_start_c .. :try_end_c} :catch_13

    :goto_d
    :try_start_d
    sget-object v1, Lcom/mediatek/ngin3d/animation/Mode;->EASE_IN_OUT_QUAD:Lcom/mediatek/ngin3d/animation/Mode;

    invoke-virtual {v1}, Lcom/mediatek/ngin3d/animation/Mode;->ordinal()I

    move-result v1

    const/4 v2, 0x5

    aput v2, v0, v1
    :try_end_d
    .catch Ljava/lang/NoSuchFieldError; {:try_start_d .. :try_end_d} :catch_12

    :goto_e
    :try_start_e
    sget-object v1, Lcom/mediatek/ngin3d/animation/Mode;->EASE_IN_OUT_QUART:Lcom/mediatek/ngin3d/animation/Mode;

    invoke-virtual {v1}, Lcom/mediatek/ngin3d/animation/Mode;->ordinal()I

    move-result v1

    const/16 v2, 0xb

    aput v2, v0, v1
    :try_end_e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_e .. :try_end_e} :catch_11

    :goto_f
    :try_start_f
    sget-object v1, Lcom/mediatek/ngin3d/animation/Mode;->EASE_IN_OUT_QUINT:Lcom/mediatek/ngin3d/animation/Mode;

    invoke-virtual {v1}, Lcom/mediatek/ngin3d/animation/Mode;->ordinal()I

    move-result v1

    const/16 v2, 0xe

    aput v2, v0, v1
    :try_end_f
    .catch Ljava/lang/NoSuchFieldError; {:try_start_f .. :try_end_f} :catch_10

    :goto_10
    :try_start_10
    sget-object v1, Lcom/mediatek/ngin3d/animation/Mode;->EASE_IN_OUT_SINE:Lcom/mediatek/ngin3d/animation/Mode;

    invoke-virtual {v1}, Lcom/mediatek/ngin3d/animation/Mode;->ordinal()I

    move-result v1

    const/16 v2, 0x11

    aput v2, v0, v1
    :try_end_10
    .catch Ljava/lang/NoSuchFieldError; {:try_start_10 .. :try_end_10} :catch_f

    :goto_11
    :try_start_11
    sget-object v1, Lcom/mediatek/ngin3d/animation/Mode;->EASE_IN_QUAD:Lcom/mediatek/ngin3d/animation/Mode;

    invoke-virtual {v1}, Lcom/mediatek/ngin3d/animation/Mode;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_11
    .catch Ljava/lang/NoSuchFieldError; {:try_start_11 .. :try_end_11} :catch_e

    :goto_12
    :try_start_12
    sget-object v1, Lcom/mediatek/ngin3d/animation/Mode;->EASE_IN_QUART:Lcom/mediatek/ngin3d/animation/Mode;

    invoke-virtual {v1}, Lcom/mediatek/ngin3d/animation/Mode;->ordinal()I

    move-result v1

    const/16 v2, 0x9

    aput v2, v0, v1
    :try_end_12
    .catch Ljava/lang/NoSuchFieldError; {:try_start_12 .. :try_end_12} :catch_d

    :goto_13
    :try_start_13
    sget-object v1, Lcom/mediatek/ngin3d/animation/Mode;->EASE_IN_QUINT:Lcom/mediatek/ngin3d/animation/Mode;

    invoke-virtual {v1}, Lcom/mediatek/ngin3d/animation/Mode;->ordinal()I

    move-result v1

    const/16 v2, 0xc

    aput v2, v0, v1
    :try_end_13
    .catch Ljava/lang/NoSuchFieldError; {:try_start_13 .. :try_end_13} :catch_c

    :goto_14
    :try_start_14
    sget-object v1, Lcom/mediatek/ngin3d/animation/Mode;->EASE_IN_SINE:Lcom/mediatek/ngin3d/animation/Mode;

    invoke-virtual {v1}, Lcom/mediatek/ngin3d/animation/Mode;->ordinal()I

    move-result v1

    const/16 v2, 0xf

    aput v2, v0, v1
    :try_end_14
    .catch Ljava/lang/NoSuchFieldError; {:try_start_14 .. :try_end_14} :catch_b

    :goto_15
    :try_start_15
    sget-object v1, Lcom/mediatek/ngin3d/animation/Mode;->EASE_OUT_BACK:Lcom/mediatek/ngin3d/animation/Mode;

    invoke-virtual {v1}, Lcom/mediatek/ngin3d/animation/Mode;->ordinal()I

    move-result v1

    const/16 v2, 0x1c

    aput v2, v0, v1
    :try_end_15
    .catch Ljava/lang/NoSuchFieldError; {:try_start_15 .. :try_end_15} :catch_a

    :goto_16
    :try_start_16
    sget-object v1, Lcom/mediatek/ngin3d/animation/Mode;->EASE_OUT_BOUNCE:Lcom/mediatek/ngin3d/animation/Mode;

    invoke-virtual {v1}, Lcom/mediatek/ngin3d/animation/Mode;->ordinal()I

    move-result v1

    const/16 v2, 0x1f

    aput v2, v0, v1
    :try_end_16
    .catch Ljava/lang/NoSuchFieldError; {:try_start_16 .. :try_end_16} :catch_9

    :goto_17
    :try_start_17
    sget-object v1, Lcom/mediatek/ngin3d/animation/Mode;->EASE_OUT_CIRC:Lcom/mediatek/ngin3d/animation/Mode;

    invoke-virtual {v1}, Lcom/mediatek/ngin3d/animation/Mode;->ordinal()I

    move-result v1

    const/16 v2, 0x16

    aput v2, v0, v1
    :try_end_17
    .catch Ljava/lang/NoSuchFieldError; {:try_start_17 .. :try_end_17} :catch_8

    :goto_18
    :try_start_18
    sget-object v1, Lcom/mediatek/ngin3d/animation/Mode;->EASE_OUT_CUBIC:Lcom/mediatek/ngin3d/animation/Mode;

    invoke-virtual {v1}, Lcom/mediatek/ngin3d/animation/Mode;->ordinal()I

    move-result v1

    const/4 v2, 0x7

    aput v2, v0, v1
    :try_end_18
    .catch Ljava/lang/NoSuchFieldError; {:try_start_18 .. :try_end_18} :catch_7

    :goto_19
    :try_start_19
    sget-object v1, Lcom/mediatek/ngin3d/animation/Mode;->EASE_OUT_ELASTIC:Lcom/mediatek/ngin3d/animation/Mode;

    invoke-virtual {v1}, Lcom/mediatek/ngin3d/animation/Mode;->ordinal()I

    move-result v1

    const/16 v2, 0x19

    aput v2, v0, v1
    :try_end_19
    .catch Ljava/lang/NoSuchFieldError; {:try_start_19 .. :try_end_19} :catch_6

    :goto_1a
    :try_start_1a
    sget-object v1, Lcom/mediatek/ngin3d/animation/Mode;->EASE_OUT_EXPO:Lcom/mediatek/ngin3d/animation/Mode;

    invoke-virtual {v1}, Lcom/mediatek/ngin3d/animation/Mode;->ordinal()I

    move-result v1

    const/16 v2, 0x13

    aput v2, v0, v1
    :try_end_1a
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1a .. :try_end_1a} :catch_5

    :goto_1b
    :try_start_1b
    sget-object v1, Lcom/mediatek/ngin3d/animation/Mode;->EASE_OUT_QUAD:Lcom/mediatek/ngin3d/animation/Mode;

    invoke-virtual {v1}, Lcom/mediatek/ngin3d/animation/Mode;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_1b
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1b .. :try_end_1b} :catch_4

    :goto_1c
    :try_start_1c
    sget-object v1, Lcom/mediatek/ngin3d/animation/Mode;->EASE_OUT_QUART:Lcom/mediatek/ngin3d/animation/Mode;

    invoke-virtual {v1}, Lcom/mediatek/ngin3d/animation/Mode;->ordinal()I

    move-result v1

    const/16 v2, 0xa

    aput v2, v0, v1
    :try_end_1c
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1c .. :try_end_1c} :catch_3

    :goto_1d
    :try_start_1d
    sget-object v1, Lcom/mediatek/ngin3d/animation/Mode;->EASE_OUT_QUINT:Lcom/mediatek/ngin3d/animation/Mode;

    invoke-virtual {v1}, Lcom/mediatek/ngin3d/animation/Mode;->ordinal()I

    move-result v1

    const/16 v2, 0xd

    aput v2, v0, v1
    :try_end_1d
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1d .. :try_end_1d} :catch_2

    :goto_1e
    :try_start_1e
    sget-object v1, Lcom/mediatek/ngin3d/animation/Mode;->EASE_OUT_SINE:Lcom/mediatek/ngin3d/animation/Mode;

    invoke-virtual {v1}, Lcom/mediatek/ngin3d/animation/Mode;->ordinal()I

    move-result v1

    const/16 v2, 0x10

    aput v2, v0, v1
    :try_end_1e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1e .. :try_end_1e} :catch_1

    :goto_1f
    :try_start_1f
    sget-object v1, Lcom/mediatek/ngin3d/animation/Mode;->LINEAR:Lcom/mediatek/ngin3d/animation/Mode;

    invoke-virtual {v1}, Lcom/mediatek/ngin3d/animation/Mode;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1f
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1f .. :try_end_1f} :catch_0

    :goto_20
    sput-object v0, Lcom/mediatek/ngin3d/animation/Alpha;->$SWITCH_TABLE$com$mediatek$ngin3d$animation$Mode:[I

    goto/16 :goto_0

    :catch_0
    move-exception v1

    goto :goto_20

    :catch_1
    move-exception v1

    goto :goto_1f

    :catch_2
    move-exception v1

    goto :goto_1e

    :catch_3
    move-exception v1

    goto :goto_1d

    :catch_4
    move-exception v1

    goto :goto_1c

    :catch_5
    move-exception v1

    goto :goto_1b

    :catch_6
    move-exception v1

    goto :goto_1a

    :catch_7
    move-exception v1

    goto :goto_19

    :catch_8
    move-exception v1

    goto :goto_18

    :catch_9
    move-exception v1

    goto :goto_17

    :catch_a
    move-exception v1

    goto :goto_16

    :catch_b
    move-exception v1

    goto/16 :goto_15

    :catch_c
    move-exception v1

    goto/16 :goto_14

    :catch_d
    move-exception v1

    goto/16 :goto_13

    :catch_e
    move-exception v1

    goto/16 :goto_12

    :catch_f
    move-exception v1

    goto/16 :goto_11

    :catch_10
    move-exception v1

    goto/16 :goto_10

    :catch_11
    move-exception v1

    goto/16 :goto_f

    :catch_12
    move-exception v1

    goto/16 :goto_e

    :catch_13
    move-exception v1

    goto/16 :goto_d

    :catch_14
    move-exception v1

    goto/16 :goto_c

    :catch_15
    move-exception v1

    goto/16 :goto_b

    :catch_16
    move-exception v1

    goto/16 :goto_a

    :catch_17
    move-exception v1

    goto/16 :goto_9

    :catch_18
    move-exception v1

    goto/16 :goto_8

    :catch_19
    move-exception v1

    goto/16 :goto_7

    :catch_1a
    move-exception v1

    goto/16 :goto_6

    :catch_1b
    move-exception v1

    goto/16 :goto_5

    :catch_1c
    move-exception v1

    goto/16 :goto_4

    :catch_1d
    move-exception v1

    goto/16 :goto_3

    :catch_1e
    move-exception v1

    goto/16 :goto_2

    :catch_1f
    move-exception v1

    goto/16 :goto_1
.end method

.method public constructor <init>()V
    .locals 1

    .prologue
    .line 55
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/mediatek/ngin3d/animation/Alpha;-><init>(Lcom/mediatek/ngin3d/animation/Timeline;)V

    .line 56
    return-void
.end method

.method public constructor <init>(Lcom/mediatek/ngin3d/animation/Timeline;)V
    .locals 1
    .param p1, "timeline"    # Lcom/mediatek/ngin3d/animation/Timeline;

    .prologue
    .line 59
    sget-object v0, Lcom/mediatek/ngin3d/animation/Mode;->LINEAR:Lcom/mediatek/ngin3d/animation/Mode;

    invoke-direct {p0, p1, v0}, Lcom/mediatek/ngin3d/animation/Alpha;-><init>(Lcom/mediatek/ngin3d/animation/Timeline;Lcom/mediatek/ngin3d/animation/Mode;)V

    .line 60
    return-void
.end method

.method public constructor <init>(Lcom/mediatek/ngin3d/animation/Timeline;Lcom/mediatek/ngin3d/animation/Mode;)V
    .locals 1
    .param p1, "timeline"    # Lcom/mediatek/ngin3d/animation/Timeline;
    .param p2, "mode"    # Lcom/mediatek/ngin3d/animation/Mode;

    .prologue
    .line 62
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 408
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v0, p0, Lcom/mediatek/ngin3d/animation/Alpha;->mListeners:Ljava/util/List;

    .line 63
    invoke-virtual {p0, p1}, Lcom/mediatek/ngin3d/animation/Alpha;->setTimeline(Lcom/mediatek/ngin3d/animation/Timeline;)V

    .line 64
    invoke-virtual {p0, p2}, Lcom/mediatek/ngin3d/animation/Alpha;->setMode(Lcom/mediatek/ngin3d/animation/Mode;)V

    .line 65
    return-void
.end method

.method private easeInBounce(F)F
    .locals 2
    .param p1, "p"    # F

    .prologue
    const/high16 v1, 0x3f800000    # 1.0f

    .line 316
    sub-float v0, v1, p1

    invoke-direct {p0, v0}, Lcom/mediatek/ngin3d/animation/Alpha;->easeOutBounce(F)F

    move-result v0

    sub-float v0, v1, v0

    return v0
.end method

.method private easeOutBounce(F)F
    .locals 7
    .param p1, "p"    # F

    .prologue
    const/high16 v6, 0x40f20000    # 7.5625f

    .line 320
    move v0, p1

    .line 321
    .local v0, "mp":F
    float-to-double v2, v0

    const-wide v4, 0x3fd745d1745d1746L    # 0.36363636363636365

    cmpg-double v1, v2, v4

    if-gez v1, :cond_0

    .line 322
    mul-float v1, v6, v0

    mul-float/2addr v1, v0

    .line 331
    :goto_0
    return v1

    .line 323
    :cond_0
    float-to-double v2, v0

    const-wide v4, 0x3fe745d1745d1746L    # 0.7272727272727273

    cmpg-double v1, v2, v4

    if-gez v1, :cond_1

    .line 324
    float-to-double v2, v0

    const-wide v4, 0x3fe1745d1745d174L    # 0.5454545454545454

    sub-double/2addr v2, v4

    double-to-float v0, v2

    .line 325
    mul-float v1, v6, v0

    mul-float/2addr v1, v0

    const/high16 v2, 0x3f400000    # 0.75f

    add-float/2addr v1, v2

    goto :goto_0

    .line 326
    :cond_1
    float-to-double v2, v0

    const-wide v4, 0x3fed1745d1745d17L    # 0.9090909090909091

    cmpg-double v1, v2, v4

    if-gez v1, :cond_2

    .line 327
    float-to-double v2, v0

    const-wide v4, 0x3fea2e8ba2e8ba2fL    # 0.8181818181818182

    sub-double/2addr v2, v4

    double-to-float v0, v2

    .line 328
    mul-float v1, v6, v0

    mul-float/2addr v1, v0

    const/high16 v2, 0x3f700000    # 0.9375f

    add-float/2addr v1, v2

    goto :goto_0

    .line 330
    :cond_2
    float-to-double v2, v0

    const-wide v4, 0x3fee8ba2e8ba2e8cL    # 0.9545454545454546

    sub-double/2addr v2, v4

    double-to-float v0, v2

    .line 331
    mul-float v1, v6, v0

    mul-float/2addr v1, v0

    const/high16 v2, 0x3f7c0000    # 0.984375f

    add-float/2addr v1, v2

    goto :goto_0
.end method


# virtual methods
.method public final addListener(Lcom/mediatek/ngin3d/animation/Alpha$Listener;)V
    .locals 1
    .param p1, "l"    # Lcom/mediatek/ngin3d/animation/Alpha$Listener;

    .prologue
    .line 411
    iget-object v0, p0, Lcom/mediatek/ngin3d/animation/Alpha;->mListeners:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 412
    return-void
.end method

.method protected clone()Lcom/mediatek/ngin3d/animation/Alpha;
    .locals 3

    .prologue
    .line 425
    :try_start_0
    invoke-super {p0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mediatek/ngin3d/animation/Alpha;

    .line 426
    .local v0, "alpha":Lcom/mediatek/ngin3d/animation/Alpha;
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, v0, Lcom/mediatek/ngin3d/animation/Alpha;->mListeners:Ljava/util/List;
    :try_end_0
    .catch Ljava/lang/CloneNotSupportedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 427
    return-object v0

    .line 428
    .end local v0    # "alpha":Lcom/mediatek/ngin3d/animation/Alpha;
    :catch_0
    move-exception v1

    .line 429
    .local v1, "e":Ljava/lang/CloneNotSupportedException;
    new-instance v2, Ljava/lang/RuntimeException;

    invoke-direct {v2, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v2
.end method

.method protected bridge synthetic clone()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .prologue
    .line 1
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/animation/Alpha;->clone()Lcom/mediatek/ngin3d/animation/Alpha;

    move-result-object v0

    return-object v0
.end method

.method public final getAlpha()F
    .locals 12

    .prologue
    .line 68
    iget-object v6, p0, Lcom/mediatek/ngin3d/animation/Alpha;->mTimeline:Lcom/mediatek/ngin3d/animation/Timeline;

    if-nez v6, :cond_0

    .line 69
    const/4 v1, 0x0

    .line 312
    :goto_0
    return v1

    .line 72
    :cond_0
    iget-object v6, p0, Lcom/mediatek/ngin3d/animation/Alpha;->mTimeline:Lcom/mediatek/ngin3d/animation/Timeline;

    invoke-virtual {v6}, Lcom/mediatek/ngin3d/animation/Timeline;->getRealProgress()F

    move-result v2

    .line 73
    .local v2, "p":F
    const/4 v1, 0x0

    .line 75
    .local v1, "mp":F
    invoke-static {}, Lcom/mediatek/ngin3d/animation/Alpha;->$SWITCH_TABLE$com$mediatek$ngin3d$animation$Mode()[I

    move-result-object v6

    iget-object v7, p0, Lcom/mediatek/ngin3d/animation/Alpha;->mMode:Lcom/mediatek/ngin3d/animation/Mode;

    invoke-virtual {v7}, Lcom/mediatek/ngin3d/animation/Mode;->ordinal()I

    move-result v7

    aget v6, v6, v7

    packed-switch v6, :pswitch_data_0

    .line 310
    move v1, v2

    goto :goto_0

    .line 77
    :pswitch_0
    move v1, v2

    .line 78
    goto :goto_0

    .line 82
    :pswitch_1
    mul-float v1, v2, v2

    .line 83
    goto :goto_0

    .line 86
    :pswitch_2
    const/high16 v6, -0x40800000    # -1.0f

    mul-float/2addr v6, v2

    const/high16 v7, 0x40000000    # 2.0f

    sub-float v7, v2, v7

    mul-float v1, v6, v7

    .line 87
    goto :goto_0

    .line 90
    :pswitch_3
    const/high16 v6, 0x40000000    # 2.0f

    mul-float/2addr v2, v6

    .line 91
    const/high16 v6, 0x3f800000    # 1.0f

    cmpg-float v6, v2, v6

    if-gez v6, :cond_1

    .line 92
    const/high16 v6, 0x3f000000    # 0.5f

    mul-float/2addr v6, v2

    mul-float v1, v6, v2

    .line 93
    goto :goto_0

    .line 95
    :cond_1
    const/high16 v6, 0x3f800000    # 1.0f

    sub-float/2addr v2, v6

    .line 96
    const/high16 v6, -0x41000000    # -0.5f

    const/high16 v7, 0x40000000    # 2.0f

    sub-float v7, v2, v7

    mul-float/2addr v7, v2

    const/high16 v8, 0x3f800000    # 1.0f

    sub-float/2addr v7, v8

    mul-float v1, v6, v7

    .line 97
    goto :goto_0

    .line 101
    :pswitch_4
    mul-float v6, v2, v2

    mul-float v1, v6, v2

    .line 102
    goto :goto_0

    .line 105
    :pswitch_5
    const/high16 v6, 0x3f800000    # 1.0f

    sub-float/2addr v2, v6

    .line 106
    mul-float v6, v2, v2

    mul-float/2addr v6, v2

    const/high16 v7, 0x3f800000    # 1.0f

    add-float v1, v6, v7

    .line 107
    goto :goto_0

    .line 110
    :pswitch_6
    const/high16 v6, 0x40000000    # 2.0f

    mul-float/2addr v2, v6

    .line 111
    const/high16 v6, 0x3f800000    # 1.0f

    cmpg-float v6, v2, v6

    if-gez v6, :cond_2

    .line 112
    const/high16 v6, 0x3f000000    # 0.5f

    mul-float/2addr v6, v2

    mul-float/2addr v6, v2

    mul-float v1, v6, v2

    .line 113
    goto :goto_0

    .line 115
    :cond_2
    const/high16 v6, 0x40000000    # 2.0f

    sub-float/2addr v2, v6

    .line 116
    const/high16 v6, 0x3f000000    # 0.5f

    mul-float v7, v2, v2

    mul-float/2addr v7, v2

    const/high16 v8, 0x40000000    # 2.0f

    add-float/2addr v7, v8

    mul-float v1, v6, v7

    .line 117
    goto :goto_0

    .line 121
    :pswitch_7
    mul-float v6, v2, v2

    mul-float/2addr v6, v2

    mul-float v1, v6, v2

    .line 122
    goto :goto_0

    .line 125
    :pswitch_8
    const/high16 v6, 0x3f800000    # 1.0f

    sub-float/2addr v2, v6

    .line 126
    const/high16 v6, -0x40800000    # -1.0f

    mul-float v7, v2, v2

    mul-float/2addr v7, v2

    mul-float/2addr v7, v2

    const/high16 v8, 0x3f800000    # 1.0f

    sub-float/2addr v7, v8

    mul-float v1, v6, v7

    .line 127
    goto/16 :goto_0

    .line 130
    :pswitch_9
    const/high16 v6, 0x40000000    # 2.0f

    mul-float/2addr v2, v6

    .line 131
    const/high16 v6, 0x3f800000    # 1.0f

    cmpg-float v6, v2, v6

    if-gez v6, :cond_3

    .line 132
    const/high16 v6, 0x3f000000    # 0.5f

    mul-float/2addr v6, v2

    mul-float/2addr v6, v2

    mul-float/2addr v6, v2

    mul-float v1, v6, v2

    .line 133
    goto/16 :goto_0

    .line 135
    :cond_3
    const/high16 v6, 0x40000000    # 2.0f

    sub-float/2addr v2, v6

    .line 136
    const/high16 v6, -0x41000000    # -0.5f

    mul-float v7, v2, v2

    mul-float/2addr v7, v2

    mul-float/2addr v7, v2

    const/high16 v8, 0x40000000    # 2.0f

    sub-float/2addr v7, v8

    mul-float v1, v6, v7

    .line 137
    goto/16 :goto_0

    .line 141
    :pswitch_a
    mul-float v6, v2, v2

    mul-float/2addr v6, v2

    mul-float/2addr v6, v2

    mul-float v1, v6, v2

    .line 142
    goto/16 :goto_0

    .line 145
    :pswitch_b
    const/high16 v6, 0x3f800000    # 1.0f

    sub-float/2addr v2, v6

    .line 146
    mul-float v6, v2, v2

    mul-float/2addr v6, v2

    mul-float/2addr v6, v2

    mul-float/2addr v6, v2

    const/high16 v7, 0x3f800000    # 1.0f

    add-float v1, v6, v7

    .line 147
    goto/16 :goto_0

    .line 150
    :pswitch_c
    const/high16 v6, 0x40000000    # 2.0f

    mul-float/2addr v2, v6

    .line 151
    const/high16 v6, 0x3f800000    # 1.0f

    cmpg-float v6, v2, v6

    if-gez v6, :cond_4

    .line 152
    const/high16 v6, 0x3f000000    # 0.5f

    mul-float/2addr v6, v2

    mul-float/2addr v6, v2

    mul-float/2addr v6, v2

    mul-float/2addr v6, v2

    mul-float v1, v6, v2

    .line 153
    goto/16 :goto_0

    .line 155
    :cond_4
    const/high16 v6, 0x40000000    # 2.0f

    sub-float/2addr v2, v6

    .line 156
    const/high16 v6, 0x3f000000    # 0.5f

    mul-float v7, v2, v2

    mul-float/2addr v7, v2

    mul-float/2addr v7, v2

    mul-float/2addr v7, v2

    const/high16 v8, 0x40000000    # 2.0f

    add-float/2addr v7, v8

    mul-float v1, v6, v7

    .line 157
    goto/16 :goto_0

    .line 161
    :pswitch_d
    const-wide/high16 v6, -0x4010000000000000L    # -1.0

    float-to-double v8, v2

    const-wide v10, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v8, v10

    const-wide/high16 v10, 0x4000000000000000L    # 2.0

    div-double/2addr v8, v10

    invoke-static {v8, v9}, Ljava/lang/Math;->cos(D)D

    move-result-wide v8

    mul-double/2addr v6, v8

    const-wide/high16 v8, 0x3ff0000000000000L    # 1.0

    add-double/2addr v6, v8

    double-to-float v1, v6

    .line 162
    goto/16 :goto_0

    .line 165
    :pswitch_e
    float-to-double v6, v2

    const-wide v8, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v6, v8

    const-wide/high16 v8, 0x4000000000000000L    # 2.0

    div-double/2addr v6, v8

    invoke-static {v6, v7}, Ljava/lang/Math;->sin(D)D

    move-result-wide v6

    double-to-float v1, v6

    .line 166
    goto/16 :goto_0

    .line 169
    :pswitch_f
    const-wide/high16 v6, -0x4020000000000000L    # -0.5

    const-wide v8, 0x400921fb54442d18L    # Math.PI

    float-to-double v10, v2

    mul-double/2addr v8, v10

    invoke-static {v8, v9}, Ljava/lang/Math;->cos(D)D

    move-result-wide v8

    const-wide/high16 v10, 0x3ff0000000000000L    # 1.0

    sub-double/2addr v8, v10

    mul-double/2addr v6, v8

    double-to-float v1, v6

    .line 170
    goto/16 :goto_0

    .line 174
    :pswitch_10
    iget-object v6, p0, Lcom/mediatek/ngin3d/animation/Alpha;->mTimeline:Lcom/mediatek/ngin3d/animation/Timeline;

    invoke-virtual {v6}, Lcom/mediatek/ngin3d/animation/Timeline;->getTime()I

    move-result v5

    .line 175
    .local v5, "t":I
    if-nez v5, :cond_5

    const/4 v1, 0x0

    .line 176
    :goto_1
    goto/16 :goto_0

    .line 175
    :cond_5
    const-wide/high16 v6, 0x4000000000000000L    # 2.0

    const/high16 v8, 0x41200000    # 10.0f

    const/high16 v9, 0x3f800000    # 1.0f

    sub-float v9, v2, v9

    mul-float/2addr v8, v9

    float-to-double v8, v8

    invoke-static {v6, v7, v8, v9}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v6

    double-to-float v1, v6

    goto :goto_1

    .line 180
    .end local v5    # "t":I
    :pswitch_11
    iget-object v6, p0, Lcom/mediatek/ngin3d/animation/Alpha;->mTimeline:Lcom/mediatek/ngin3d/animation/Timeline;

    invoke-virtual {v6}, Lcom/mediatek/ngin3d/animation/Timeline;->getTime()I

    move-result v5

    .line 181
    .restart local v5    # "t":I
    iget-object v6, p0, Lcom/mediatek/ngin3d/animation/Alpha;->mTimeline:Lcom/mediatek/ngin3d/animation/Timeline;

    invoke-virtual {v6}, Lcom/mediatek/ngin3d/animation/Timeline;->getOriginalDuration()I

    move-result v0

    .line 182
    .local v0, "d":I
    if-ne v5, v0, :cond_6

    const/high16 v1, 0x3f800000    # 1.0f

    .line 183
    :goto_2
    goto/16 :goto_0

    .line 182
    :cond_6
    const-wide/high16 v6, 0x4000000000000000L    # 2.0

    const/high16 v8, -0x3ee00000    # -10.0f

    mul-float/2addr v8, v2

    float-to-double v8, v8

    invoke-static {v6, v7, v8, v9}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v6

    neg-double v6, v6

    double-to-float v6, v6

    const/high16 v7, 0x3f800000    # 1.0f

    add-float v1, v6, v7

    goto :goto_2

    .line 187
    .end local v0    # "d":I
    .end local v5    # "t":I
    :pswitch_12
    iget-object v6, p0, Lcom/mediatek/ngin3d/animation/Alpha;->mTimeline:Lcom/mediatek/ngin3d/animation/Timeline;

    invoke-virtual {v6}, Lcom/mediatek/ngin3d/animation/Timeline;->getTime()I

    move-result v5

    .line 188
    .restart local v5    # "t":I
    iget-object v6, p0, Lcom/mediatek/ngin3d/animation/Alpha;->mTimeline:Lcom/mediatek/ngin3d/animation/Timeline;

    invoke-virtual {v6}, Lcom/mediatek/ngin3d/animation/Timeline;->getOriginalDuration()I

    move-result v0

    .line 189
    .restart local v0    # "d":I
    if-nez v5, :cond_7

    .line 190
    const/4 v1, 0x0

    .line 191
    goto/16 :goto_0

    .line 193
    :cond_7
    if-ne v5, v0, :cond_8

    .line 194
    const/high16 v1, 0x3f800000    # 1.0f

    .line 195
    goto/16 :goto_0

    .line 197
    :cond_8
    const/high16 v6, 0x40000000    # 2.0f

    mul-float/2addr v2, v6

    .line 198
    const/high16 v6, 0x3f800000    # 1.0f

    cmpg-float v6, v2, v6

    if-gez v6, :cond_9

    .line 199
    const-wide/high16 v6, 0x3fe0000000000000L    # 0.5

    const-wide/high16 v8, 0x4000000000000000L    # 2.0

    const/high16 v10, 0x41200000    # 10.0f

    const/high16 v11, 0x3f800000    # 1.0f

    sub-float v11, v2, v11

    mul-float/2addr v10, v11

    float-to-double v10, v10

    invoke-static {v8, v9, v10, v11}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v8

    mul-double/2addr v6, v8

    double-to-float v1, v6

    .line 200
    goto/16 :goto_0

    .line 202
    :cond_9
    const/high16 v6, 0x3f800000    # 1.0f

    sub-float/2addr v2, v6

    .line 203
    const-wide/high16 v6, 0x3fe0000000000000L    # 0.5

    const-wide/high16 v8, 0x4000000000000000L    # 2.0

    const/high16 v10, -0x3ee00000    # -10.0f

    mul-float/2addr v10, v2

    float-to-double v10, v10

    invoke-static {v8, v9, v10, v11}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v8

    neg-double v8, v8

    const-wide/high16 v10, 0x4000000000000000L    # 2.0

    add-double/2addr v8, v10

    mul-double/2addr v6, v8

    double-to-float v1, v6

    .line 204
    goto/16 :goto_0

    .line 209
    .end local v0    # "d":I
    .end local v5    # "t":I
    :pswitch_13
    const-wide/high16 v6, -0x4010000000000000L    # -1.0

    const/high16 v8, 0x3f800000    # 1.0f

    mul-float v9, v2, v2

    sub-float/2addr v8, v9

    float-to-double v8, v8

    invoke-static {v8, v9}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v8

    const-wide/high16 v10, 0x3ff0000000000000L    # 1.0

    sub-double/2addr v8, v10

    mul-double/2addr v6, v8

    double-to-float v1, v6

    .line 210
    goto/16 :goto_0

    .line 213
    :pswitch_14
    const-wide/high16 v6, -0x4010000000000000L    # -1.0

    const/high16 v8, 0x3f800000    # 1.0f

    mul-float v9, v2, v2

    sub-float/2addr v8, v9

    float-to-double v8, v8

    invoke-static {v8, v9}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v8

    const-wide/high16 v10, 0x3ff0000000000000L    # 1.0

    sub-double/2addr v8, v10

    mul-double/2addr v6, v8

    double-to-float v1, v6

    .line 214
    goto/16 :goto_0

    .line 217
    :pswitch_15
    const/high16 v6, 0x3f800000    # 1.0f

    sub-float/2addr v2, v6

    .line 218
    const/high16 v6, 0x3f800000    # 1.0f

    mul-float v7, v2, v2

    sub-float/2addr v6, v7

    float-to-double v6, v6

    invoke-static {v6, v7}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v6

    double-to-float v1, v6

    .line 219
    goto/16 :goto_0

    .line 223
    :pswitch_16
    iget-object v6, p0, Lcom/mediatek/ngin3d/animation/Alpha;->mTimeline:Lcom/mediatek/ngin3d/animation/Timeline;

    invoke-virtual {v6}, Lcom/mediatek/ngin3d/animation/Timeline;->getTime()I

    move-result v5

    .line 224
    .restart local v5    # "t":I
    iget-object v6, p0, Lcom/mediatek/ngin3d/animation/Alpha;->mTimeline:Lcom/mediatek/ngin3d/animation/Timeline;

    invoke-virtual {v6}, Lcom/mediatek/ngin3d/animation/Timeline;->getOriginalDuration()I

    move-result v0

    .line 225
    .restart local v0    # "d":I
    int-to-float v6, v0

    const v7, 0x3e99999a    # 0.3f

    mul-float v3, v6, v7

    .line 226
    .local v3, "q":F
    const/high16 v6, 0x40800000    # 4.0f

    div-float v4, v3, v6

    .line 228
    .local v4, "s":F
    const/high16 v6, 0x3f800000    # 1.0f

    cmpl-float v6, v2, v6

    if-nez v6, :cond_a

    .line 229
    const/high16 v1, 0x3f800000    # 1.0f

    .line 230
    goto/16 :goto_0

    .line 233
    :cond_a
    const/high16 v6, 0x3f800000    # 1.0f

    sub-float/2addr v2, v6

    .line 234
    const-wide/high16 v6, 0x4000000000000000L    # 2.0

    const/high16 v8, 0x41200000    # 10.0f

    mul-float/2addr v8, v2

    float-to-double v8, v8

    invoke-static {v6, v7, v8, v9}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v6

    int-to-float v8, v0

    mul-float/2addr v8, v2

    sub-float/2addr v8, v4

    float-to-double v8, v8

    const-wide v10, 0x401921fb54442d18L    # 6.283185307179586

    mul-double/2addr v8, v10

    float-to-double v10, v3

    div-double/2addr v8, v10

    invoke-static {v8, v9}, Ljava/lang/Math;->sin(D)D

    move-result-wide v8

    mul-double/2addr v6, v8

    neg-double v6, v6

    double-to-float v1, v6

    .line 235
    goto/16 :goto_0

    .line 239
    .end local v0    # "d":I
    .end local v3    # "q":F
    .end local v4    # "s":F
    .end local v5    # "t":I
    :pswitch_17
    iget-object v6, p0, Lcom/mediatek/ngin3d/animation/Alpha;->mTimeline:Lcom/mediatek/ngin3d/animation/Timeline;

    invoke-virtual {v6}, Lcom/mediatek/ngin3d/animation/Timeline;->getTime()I

    move-result v5

    .line 240
    .restart local v5    # "t":I
    iget-object v6, p0, Lcom/mediatek/ngin3d/animation/Alpha;->mTimeline:Lcom/mediatek/ngin3d/animation/Timeline;

    invoke-virtual {v6}, Lcom/mediatek/ngin3d/animation/Timeline;->getOriginalDuration()I

    move-result v0

    .line 241
    .restart local v0    # "d":I
    int-to-float v6, v0

    const v7, 0x3ee66667    # 0.45000002f

    mul-float v3, v6, v7

    .line 242
    .restart local v3    # "q":F
    const/high16 v6, 0x40800000    # 4.0f

    div-float v4, v3, v6

    .line 244
    .restart local v4    # "s":F
    const/high16 v6, 0x3f800000    # 1.0f

    cmpl-float v6, v2, v6

    if-nez v6, :cond_b

    .line 245
    const/high16 v1, 0x3f800000    # 1.0f

    .line 246
    goto/16 :goto_0

    .line 249
    :cond_b
    const-wide/high16 v6, 0x4000000000000000L    # 2.0

    const/high16 v8, -0x3ee00000    # -10.0f

    mul-float/2addr v8, v2

    float-to-double v8, v8

    invoke-static {v6, v7, v8, v9}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v6

    int-to-float v8, v0

    mul-float/2addr v8, v2

    sub-float/2addr v8, v4

    float-to-double v8, v8

    const-wide v10, 0x401921fb54442d18L    # 6.283185307179586

    mul-double/2addr v8, v10

    float-to-double v10, v3

    div-double/2addr v8, v10

    invoke-static {v8, v9}, Ljava/lang/Math;->sin(D)D

    move-result-wide v8

    mul-double/2addr v6, v8

    const-wide/high16 v8, 0x3ff0000000000000L    # 1.0

    add-double/2addr v6, v8

    double-to-float v1, v6

    .line 250
    goto/16 :goto_0

    .line 254
    .end local v0    # "d":I
    .end local v3    # "q":F
    .end local v4    # "s":F
    .end local v5    # "t":I
    :pswitch_18
    iget-object v6, p0, Lcom/mediatek/ngin3d/animation/Alpha;->mTimeline:Lcom/mediatek/ngin3d/animation/Timeline;

    invoke-virtual {v6}, Lcom/mediatek/ngin3d/animation/Timeline;->getTime()I

    move-result v5

    .line 255
    .restart local v5    # "t":I
    iget-object v6, p0, Lcom/mediatek/ngin3d/animation/Alpha;->mTimeline:Lcom/mediatek/ngin3d/animation/Timeline;

    invoke-virtual {v6}, Lcom/mediatek/ngin3d/animation/Timeline;->getOriginalDuration()I

    move-result v0

    .line 256
    .restart local v0    # "d":I
    int-to-float v6, v0

    const v7, 0x3ee66667    # 0.45000002f

    mul-float v3, v6, v7

    .line 257
    .restart local v3    # "q":F
    const/high16 v6, 0x40800000    # 4.0f

    div-float v4, v3, v6

    .line 258
    .restart local v4    # "s":F
    const/high16 v6, 0x40000000    # 2.0f

    mul-float/2addr v2, v6

    .line 260
    const/high16 v6, 0x40000000    # 2.0f

    cmpl-float v6, v2, v6

    if-nez v6, :cond_c

    .line 261
    const/high16 v1, 0x3f800000    # 1.0f

    .line 262
    goto/16 :goto_0

    .line 265
    :cond_c
    const/high16 v6, 0x3f800000    # 1.0f

    cmpg-float v6, v2, v6

    if-gez v6, :cond_d

    .line 266
    const/high16 v6, 0x3f800000    # 1.0f

    sub-float/2addr v2, v6

    .line 267
    const-wide/high16 v6, -0x4020000000000000L    # -0.5

    const-wide/high16 v8, 0x4000000000000000L    # 2.0

    const/high16 v10, 0x41200000    # 10.0f

    mul-float/2addr v10, v2

    float-to-double v10, v10

    invoke-static {v8, v9, v10, v11}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v8

    mul-double/2addr v6, v8

    int-to-float v8, v0

    mul-float/2addr v8, v2

    sub-float/2addr v8, v4

    float-to-double v8, v8

    const-wide v10, 0x401921fb54442d18L    # 6.283185307179586

    mul-double/2addr v8, v10

    float-to-double v10, v3

    div-double/2addr v8, v10

    invoke-static {v8, v9}, Ljava/lang/Math;->sin(D)D

    move-result-wide v8

    mul-double/2addr v6, v8

    double-to-float v1, v6

    .line 268
    goto/16 :goto_0

    .line 270
    :cond_d
    const-wide/high16 v6, 0x4000000000000000L    # 2.0

    const/high16 v8, -0x3ee00000    # -10.0f

    mul-float/2addr v8, v2

    float-to-double v8, v8

    invoke-static {v6, v7, v8, v9}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v6

    int-to-float v8, v0

    mul-float/2addr v8, v2

    sub-float/2addr v8, v4

    float-to-double v8, v8

    const-wide v10, 0x401921fb54442d18L    # 6.283185307179586

    mul-double/2addr v8, v10

    float-to-double v10, v3

    div-double/2addr v8, v10

    invoke-static {v8, v9}, Ljava/lang/Math;->sin(D)D

    move-result-wide v8

    mul-double/2addr v6, v8

    const-wide/high16 v8, 0x3fe0000000000000L    # 0.5

    mul-double/2addr v6, v8

    const-wide/high16 v8, 0x3ff0000000000000L    # 1.0

    add-double/2addr v6, v8

    double-to-float v1, v6

    .line 271
    goto/16 :goto_0

    .line 277
    .end local v0    # "d":I
    .end local v3    # "q":F
    .end local v4    # "s":F
    .end local v5    # "t":I
    :pswitch_19
    mul-float v6, v2, v2

    const v7, 0x402ce6b0

    mul-float/2addr v7, v2

    const v8, 0x3fd9cd60

    sub-float/2addr v7, v8

    mul-float v1, v6, v7

    .line 278
    goto/16 :goto_0

    .line 280
    :pswitch_1a
    const/high16 v6, 0x3f800000    # 1.0f

    sub-float/2addr v2, v6

    .line 281
    mul-float v6, v2, v2

    const v7, 0x402ce6b0

    mul-float/2addr v7, v2

    const v8, 0x3fd9cd60

    add-float/2addr v7, v8

    mul-float/2addr v6, v7

    const/high16 v7, 0x3f800000    # 1.0f

    add-float v1, v6, v7

    .line 282
    goto/16 :goto_0

    .line 284
    :pswitch_1b
    const/high16 v6, 0x40000000    # 2.0f

    mul-float/2addr v2, v6

    .line 285
    const v4, 0x402612ff

    .line 287
    .restart local v4    # "s":F
    const/high16 v6, 0x3f800000    # 1.0f

    cmpg-float v6, v2, v6

    if-gez v6, :cond_e

    .line 288
    const/high16 v6, 0x3f000000    # 0.5f

    mul-float v7, v2, v2

    const/high16 v8, 0x3f800000    # 1.0f

    add-float/2addr v8, v4

    mul-float/2addr v8, v2

    sub-float/2addr v8, v4

    mul-float/2addr v7, v8

    mul-float v1, v6, v7

    .line 289
    goto/16 :goto_0

    .line 291
    :cond_e
    const/high16 v6, 0x40000000    # 2.0f

    sub-float/2addr v2, v6

    .line 292
    const/high16 v6, 0x3f000000    # 0.5f

    mul-float v7, v2, v2

    const/high16 v8, 0x3f800000    # 1.0f

    add-float/2addr v8, v4

    mul-float/2addr v8, v2

    add-float/2addr v8, v4

    mul-float/2addr v7, v8

    const/high16 v8, 0x40000000    # 2.0f

    add-float/2addr v7, v8

    mul-float v1, v6, v7

    .line 293
    goto/16 :goto_0

    .line 297
    .end local v4    # "s":F
    :pswitch_1c
    invoke-direct {p0, v2}, Lcom/mediatek/ngin3d/animation/Alpha;->easeInBounce(F)F

    move-result v1

    .line 298
    goto/16 :goto_0

    .line 300
    :pswitch_1d
    invoke-direct {p0, v2}, Lcom/mediatek/ngin3d/animation/Alpha;->easeOutBounce(F)F

    move-result v1

    .line 301
    goto/16 :goto_0

    .line 303
    :pswitch_1e
    const/high16 v6, 0x3f000000    # 0.5f

    cmpg-float v6, v2, v6

    if-gez v6, :cond_f

    .line 304
    const/high16 v6, 0x40000000    # 2.0f

    mul-float/2addr v6, v2

    invoke-direct {p0, v6}, Lcom/mediatek/ngin3d/animation/Alpha;->easeInBounce(F)F

    move-result v6

    const/high16 v7, 0x3f000000    # 0.5f

    mul-float v1, v6, v7

    goto/16 :goto_0

    .line 306
    :cond_f
    const/high16 v6, 0x40000000    # 2.0f

    mul-float/2addr v6, v2

    const/high16 v7, 0x3f800000    # 1.0f

    sub-float/2addr v6, v7

    invoke-direct {p0, v6}, Lcom/mediatek/ngin3d/animation/Alpha;->easeOutBounce(F)F

    move-result v6

    const/high16 v7, 0x3f000000    # 0.5f

    mul-float/2addr v6, v7

    const/high16 v7, 0x3f000000    # 0.5f

    add-float v1, v6, v7

    .line 308
    goto/16 :goto_0

    .line 75
    nop

    :pswitch_data_0
    .packed-switch 0x2
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_3
        :pswitch_4
        :pswitch_5
        :pswitch_6
        :pswitch_7
        :pswitch_8
        :pswitch_9
        :pswitch_a
        :pswitch_b
        :pswitch_c
        :pswitch_d
        :pswitch_e
        :pswitch_f
        :pswitch_10
        :pswitch_11
        :pswitch_12
        :pswitch_13
        :pswitch_14
        :pswitch_15
        :pswitch_16
        :pswitch_17
        :pswitch_18
        :pswitch_19
        :pswitch_1a
        :pswitch_1b
        :pswitch_1c
        :pswitch_1d
        :pswitch_1e
    .end packed-switch
.end method

.method public final getMode()Lcom/mediatek/ngin3d/animation/Mode;
    .locals 1

    .prologue
    .line 336
    iget-object v0, p0, Lcom/mediatek/ngin3d/animation/Alpha;->mMode:Lcom/mediatek/ngin3d/animation/Mode;

    return-object v0
.end method

.method public final getTimeline()Lcom/mediatek/ngin3d/animation/Timeline;
    .locals 1

    .prologue
    .line 393
    iget-object v0, p0, Lcom/mediatek/ngin3d/animation/Alpha;->mTimeline:Lcom/mediatek/ngin3d/animation/Timeline;

    return-object v0
.end method

.method public final removeListener(Lcom/mediatek/ngin3d/animation/Alpha$Listener;)V
    .locals 1
    .param p1, "l"    # Lcom/mediatek/ngin3d/animation/Alpha$Listener;

    .prologue
    .line 415
    iget-object v0, p0, Lcom/mediatek/ngin3d/animation/Alpha;->mListeners:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 416
    return-void
.end method

.method public final setMode(Lcom/mediatek/ngin3d/animation/Mode;)V
    .locals 0
    .param p1, "mode"    # Lcom/mediatek/ngin3d/animation/Mode;

    .prologue
    .line 340
    iput-object p1, p0, Lcom/mediatek/ngin3d/animation/Alpha;->mMode:Lcom/mediatek/ngin3d/animation/Mode;

    .line 341
    return-void
.end method

.method public final setTimeline(Lcom/mediatek/ngin3d/animation/Timeline;)V
    .locals 2
    .param p1, "timeline"    # Lcom/mediatek/ngin3d/animation/Timeline;

    .prologue
    .line 344
    iget-object v0, p0, Lcom/mediatek/ngin3d/animation/Alpha;->mTimeline:Lcom/mediatek/ngin3d/animation/Timeline;

    if-eqz v0, :cond_2

    .line 345
    iget-object v0, p0, Lcom/mediatek/ngin3d/animation/Alpha;->mTimeline:Lcom/mediatek/ngin3d/animation/Timeline;

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 390
    :cond_0
    :goto_0
    return-void

    .line 348
    :cond_1
    iget-object v0, p0, Lcom/mediatek/ngin3d/animation/Alpha;->mTimeline:Lcom/mediatek/ngin3d/animation/Timeline;

    iget-object v1, p0, Lcom/mediatek/ngin3d/animation/Alpha;->mTimelineListener:Lcom/mediatek/ngin3d/animation/Timeline$Listener;

    invoke-virtual {v0, v1}, Lcom/mediatek/ngin3d/animation/Timeline;->removeListener(Lcom/mediatek/ngin3d/animation/Timeline$Listener;)V

    .line 349
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/ngin3d/animation/Alpha;->mTimelineListener:Lcom/mediatek/ngin3d/animation/Timeline$Listener;

    .line 352
    :cond_2
    if-eqz p1, :cond_0

    .line 353
    iput-object p1, p0, Lcom/mediatek/ngin3d/animation/Alpha;->mTimeline:Lcom/mediatek/ngin3d/animation/Timeline;

    .line 354
    new-instance v0, Lcom/mediatek/ngin3d/animation/Alpha$1;

    invoke-direct {v0, p0}, Lcom/mediatek/ngin3d/animation/Alpha$1;-><init>(Lcom/mediatek/ngin3d/animation/Alpha;)V

    iput-object v0, p0, Lcom/mediatek/ngin3d/animation/Alpha;->mTimelineListener:Lcom/mediatek/ngin3d/animation/Timeline$Listener;

    .line 388
    iget-object v0, p0, Lcom/mediatek/ngin3d/animation/Alpha;->mTimeline:Lcom/mediatek/ngin3d/animation/Timeline;

    iget-object v1, p0, Lcom/mediatek/ngin3d/animation/Alpha;->mTimelineListener:Lcom/mediatek/ngin3d/animation/Timeline$Listener;

    invoke-virtual {v0, v1}, Lcom/mediatek/ngin3d/animation/Timeline;->addListener(Lcom/mediatek/ngin3d/animation/Timeline$Listener;)V

    goto :goto_0
.end method
