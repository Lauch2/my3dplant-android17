.class public Lcom/mediatek/ngin3d/Layer;
.super Lcom/mediatek/ngin3d/Container;
.source "Layer.java"


# static fields
.field public static final MOTION_BLUR_QUALITY_HIGH:I = 0x1

.field public static final MOTION_BLUR_QUALITY_LOW:I = 0x0

.field public static final ORTHOGRAPHIC:I = 0x0

.field public static final PERSPECTIVE:I = 0x1

.field static final PROP_CAMERA_FAR:Lcom/mediatek/ngin3d/Property;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mediatek/ngin3d/Property",
            "<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field static final PROP_CAMERA_FOV:Lcom/mediatek/ngin3d/Property;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mediatek/ngin3d/Property",
            "<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field static final PROP_CAMERA_NEAR:Lcom/mediatek/ngin3d/Property;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mediatek/ngin3d/Property",
            "<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field static final PROP_CAMERA_POS:Lcom/mediatek/ngin3d/Property;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mediatek/ngin3d/Property",
            "<",
            "Lcom/mediatek/ngin3d/Point;",
            ">;"
        }
    .end annotation
.end field

.field static final PROP_CAMERA_ROT:Lcom/mediatek/ngin3d/Property;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mediatek/ngin3d/Property",
            "<",
            "Lcom/mediatek/ngin3d/Rotation;",
            ">;"
        }
    .end annotation
.end field

.field static final PROP_CAMERA_WIDTH:Lcom/mediatek/ngin3d/Property;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mediatek/ngin3d/Property",
            "<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field static final PROP_CLEAR_DEPTH:Lcom/mediatek/ngin3d/Property;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mediatek/ngin3d/Property",
            "<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field static final PROP_DEPTH_OF_FIELD_ENABLED:Lcom/mediatek/ngin3d/Property;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mediatek/ngin3d/Property",
            "<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field static final PROP_FOCUS_BLUR_FACTOR:Lcom/mediatek/ngin3d/Property;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mediatek/ngin3d/Property",
            "<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field static final PROP_FOCUS_DISTANCE:Lcom/mediatek/ngin3d/Property;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mediatek/ngin3d/Property",
            "<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field static final PROP_FOCUS_RANGE:Lcom/mediatek/ngin3d/Property;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mediatek/ngin3d/Property",
            "<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field static final PROP_MOTION_BLUR_ENABLED:Lcom/mediatek/ngin3d/Property;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mediatek/ngin3d/Property",
            "<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field static final PROP_MOTION_BLUR_FACTOR:Lcom/mediatek/ngin3d/Property;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mediatek/ngin3d/Property",
            "<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field static final PROP_MOTION_BLUR_QUALITY:Lcom/mediatek/ngin3d/Property;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mediatek/ngin3d/Property",
            "<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field static final PROP_NAMED_CAMERA:Lcom/mediatek/ngin3d/Property;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mediatek/ngin3d/Property",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field static final PROP_PROJECTION_MODE:Lcom/mediatek/ngin3d/Property;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mediatek/ngin3d/Property",
            "<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field static final PROP_TARGET_IMAGE:Lcom/mediatek/ngin3d/Property;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mediatek/ngin3d/Property",
            "<",
            "Lcom/mediatek/ngin3d/Plane;",
            ">;"
        }
    .end annotation
.end field

.field static final PROP_VIEWPORT_SIZE:Lcom/mediatek/ngin3d/Property;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mediatek/ngin3d/Property",
            "<",
            "Lcom/mediatek/ngin3d/Dimension;",
            ">;"
        }
    .end annotation
.end field

.field protected static final TAG:Ljava/lang/String; = "Layer"


# instance fields
.field private mPosition:Lcom/mediatek/ngin3d/Point;

.field private mRenderLayer:Lcom/mediatek/ngin3d/presentation/RenderLayer;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .prologue
    const/4 v4, 0x0

    const/4 v3, 0x0

    .line 92
    new-instance v0, Lcom/mediatek/ngin3d/Property;

    .line 93
    const-string v1, "camera"

    .line 92
    new-array v2, v3, [Lcom/mediatek/ngin3d/Property;

    invoke-direct {v0, v1, v4, v2}, Lcom/mediatek/ngin3d/Property;-><init>(Ljava/lang/String;Ljava/lang/Object;[Lcom/mediatek/ngin3d/Property;)V

    sput-object v0, Lcom/mediatek/ngin3d/Layer;->PROP_CAMERA_POS:Lcom/mediatek/ngin3d/Property;

    .line 97
    new-instance v0, Lcom/mediatek/ngin3d/Property;

    .line 98
    const-string v1, "camera_rotation"

    .line 97
    new-array v2, v3, [Lcom/mediatek/ngin3d/Property;

    invoke-direct {v0, v1, v4, v2}, Lcom/mediatek/ngin3d/Property;-><init>(Ljava/lang/String;Ljava/lang/Object;[Lcom/mediatek/ngin3d/Property;)V

    sput-object v0, Lcom/mediatek/ngin3d/Layer;->PROP_CAMERA_ROT:Lcom/mediatek/ngin3d/Property;

    .line 102
    new-instance v0, Lcom/mediatek/ngin3d/Property;

    .line 103
    const-string v1, "camera_fov"

    .line 102
    new-array v2, v3, [Lcom/mediatek/ngin3d/Property;

    invoke-direct {v0, v1, v4, v2}, Lcom/mediatek/ngin3d/Property;-><init>(Ljava/lang/String;Ljava/lang/Object;[Lcom/mediatek/ngin3d/Property;)V

    sput-object v0, Lcom/mediatek/ngin3d/Layer;->PROP_CAMERA_FOV:Lcom/mediatek/ngin3d/Property;

    .line 107
    new-instance v0, Lcom/mediatek/ngin3d/Property;

    .line 108
    const-string v1, "camera_near"

    .line 107
    new-array v2, v3, [Lcom/mediatek/ngin3d/Property;

    invoke-direct {v0, v1, v4, v2}, Lcom/mediatek/ngin3d/Property;-><init>(Ljava/lang/String;Ljava/lang/Object;[Lcom/mediatek/ngin3d/Property;)V

    sput-object v0, Lcom/mediatek/ngin3d/Layer;->PROP_CAMERA_NEAR:Lcom/mediatek/ngin3d/Property;

    .line 112
    new-instance v0, Lcom/mediatek/ngin3d/Property;

    .line 113
    const-string v1, "camera_far"

    .line 112
    new-array v2, v3, [Lcom/mediatek/ngin3d/Property;

    invoke-direct {v0, v1, v4, v2}, Lcom/mediatek/ngin3d/Property;-><init>(Ljava/lang/String;Ljava/lang/Object;[Lcom/mediatek/ngin3d/Property;)V

    sput-object v0, Lcom/mediatek/ngin3d/Layer;->PROP_CAMERA_FAR:Lcom/mediatek/ngin3d/Property;

    .line 117
    new-instance v0, Lcom/mediatek/ngin3d/Property;

    .line 118
    const-string v1, "camera_width"

    .line 117
    new-array v2, v3, [Lcom/mediatek/ngin3d/Property;

    invoke-direct {v0, v1, v4, v2}, Lcom/mediatek/ngin3d/Property;-><init>(Ljava/lang/String;Ljava/lang/Object;[Lcom/mediatek/ngin3d/Property;)V

    sput-object v0, Lcom/mediatek/ngin3d/Layer;->PROP_CAMERA_WIDTH:Lcom/mediatek/ngin3d/Property;

    .line 122
    new-instance v0, Lcom/mediatek/ngin3d/Property;

    .line 123
    const-string v1, "proj_mode"

    .line 122
    new-array v2, v3, [Lcom/mediatek/ngin3d/Property;

    invoke-direct {v0, v1, v4, v2}, Lcom/mediatek/ngin3d/Property;-><init>(Ljava/lang/String;Ljava/lang/Object;[Lcom/mediatek/ngin3d/Property;)V

    sput-object v0, Lcom/mediatek/ngin3d/Layer;->PROP_PROJECTION_MODE:Lcom/mediatek/ngin3d/Property;

    .line 127
    new-instance v0, Lcom/mediatek/ngin3d/Property;

    .line 128
    const-string v1, "clear_depth"

    .line 127
    new-array v2, v3, [Lcom/mediatek/ngin3d/Property;

    invoke-direct {v0, v1, v4, v2}, Lcom/mediatek/ngin3d/Property;-><init>(Ljava/lang/String;Ljava/lang/Object;[Lcom/mediatek/ngin3d/Property;)V

    sput-object v0, Lcom/mediatek/ngin3d/Layer;->PROP_CLEAR_DEPTH:Lcom/mediatek/ngin3d/Property;

    .line 132
    new-instance v0, Lcom/mediatek/ngin3d/Property;

    .line 133
    const-string v1, "target_image"

    .line 132
    new-array v2, v3, [Lcom/mediatek/ngin3d/Property;

    invoke-direct {v0, v1, v4, v2}, Lcom/mediatek/ngin3d/Property;-><init>(Ljava/lang/String;Ljava/lang/Object;[Lcom/mediatek/ngin3d/Property;)V

    sput-object v0, Lcom/mediatek/ngin3d/Layer;->PROP_TARGET_IMAGE:Lcom/mediatek/ngin3d/Property;

    .line 137
    new-instance v0, Lcom/mediatek/ngin3d/Property;

    .line 138
    const-string v1, "named_camera"

    .line 137
    new-array v2, v3, [Lcom/mediatek/ngin3d/Property;

    invoke-direct {v0, v1, v4, v2}, Lcom/mediatek/ngin3d/Property;-><init>(Ljava/lang/String;Ljava/lang/Object;[Lcom/mediatek/ngin3d/Property;)V

    sput-object v0, Lcom/mediatek/ngin3d/Layer;->PROP_NAMED_CAMERA:Lcom/mediatek/ngin3d/Property;

    .line 142
    new-instance v0, Lcom/mediatek/ngin3d/Property;

    .line 143
    const-string v1, "focus_distance"

    .line 142
    new-array v2, v3, [Lcom/mediatek/ngin3d/Property;

    invoke-direct {v0, v1, v4, v2}, Lcom/mediatek/ngin3d/Property;-><init>(Ljava/lang/String;Ljava/lang/Object;[Lcom/mediatek/ngin3d/Property;)V

    sput-object v0, Lcom/mediatek/ngin3d/Layer;->PROP_FOCUS_DISTANCE:Lcom/mediatek/ngin3d/Property;

    .line 147
    new-instance v0, Lcom/mediatek/ngin3d/Property;

    .line 148
    const-string v1, "focus_range"

    .line 147
    new-array v2, v3, [Lcom/mediatek/ngin3d/Property;

    invoke-direct {v0, v1, v4, v2}, Lcom/mediatek/ngin3d/Property;-><init>(Ljava/lang/String;Ljava/lang/Object;[Lcom/mediatek/ngin3d/Property;)V

    sput-object v0, Lcom/mediatek/ngin3d/Layer;->PROP_FOCUS_RANGE:Lcom/mediatek/ngin3d/Property;

    .line 152
    new-instance v0, Lcom/mediatek/ngin3d/Property;

    .line 153
    const-string v1, "focus_blur_factor"

    .line 152
    new-array v2, v3, [Lcom/mediatek/ngin3d/Property;

    invoke-direct {v0, v1, v4, v2}, Lcom/mediatek/ngin3d/Property;-><init>(Ljava/lang/String;Ljava/lang/Object;[Lcom/mediatek/ngin3d/Property;)V

    sput-object v0, Lcom/mediatek/ngin3d/Layer;->PROP_FOCUS_BLUR_FACTOR:Lcom/mediatek/ngin3d/Property;

    .line 158
    new-instance v0, Lcom/mediatek/ngin3d/Property;

    const-string v1, "dof_enabled"

    new-array v2, v3, [Lcom/mediatek/ngin3d/Property;

    invoke-direct {v0, v1, v4, v2}, Lcom/mediatek/ngin3d/Property;-><init>(Ljava/lang/String;Ljava/lang/Object;[Lcom/mediatek/ngin3d/Property;)V

    .line 157
    sput-object v0, Lcom/mediatek/ngin3d/Layer;->PROP_DEPTH_OF_FIELD_ENABLED:Lcom/mediatek/ngin3d/Property;

    .line 163
    new-instance v0, Lcom/mediatek/ngin3d/Property;

    const-string v1, "motion_blur_enabled"

    new-array v2, v3, [Lcom/mediatek/ngin3d/Property;

    invoke-direct {v0, v1, v4, v2}, Lcom/mediatek/ngin3d/Property;-><init>(Ljava/lang/String;Ljava/lang/Object;[Lcom/mediatek/ngin3d/Property;)V

    .line 162
    sput-object v0, Lcom/mediatek/ngin3d/Layer;->PROP_MOTION_BLUR_ENABLED:Lcom/mediatek/ngin3d/Property;

    .line 167
    new-instance v0, Lcom/mediatek/ngin3d/Property;

    .line 168
    const-string v1, "motion_blur_factor"

    .line 167
    new-array v2, v3, [Lcom/mediatek/ngin3d/Property;

    invoke-direct {v0, v1, v4, v2}, Lcom/mediatek/ngin3d/Property;-><init>(Ljava/lang/String;Ljava/lang/Object;[Lcom/mediatek/ngin3d/Property;)V

    sput-object v0, Lcom/mediatek/ngin3d/Layer;->PROP_MOTION_BLUR_FACTOR:Lcom/mediatek/ngin3d/Property;

    .line 172
    new-instance v0, Lcom/mediatek/ngin3d/Property;

    .line 173
    const-string v1, "motion_blur_quality"

    .line 172
    new-array v2, v3, [Lcom/mediatek/ngin3d/Property;

    invoke-direct {v0, v1, v4, v2}, Lcom/mediatek/ngin3d/Property;-><init>(Ljava/lang/String;Ljava/lang/Object;[Lcom/mediatek/ngin3d/Property;)V

    sput-object v0, Lcom/mediatek/ngin3d/Layer;->PROP_MOTION_BLUR_QUALITY:Lcom/mediatek/ngin3d/Property;

    .line 177
    new-instance v0, Lcom/mediatek/ngin3d/Property;

    .line 178
    const-string v1, "viewport_size"

    .line 177
    new-array v2, v3, [Lcom/mediatek/ngin3d/Property;

    invoke-direct {v0, v1, v4, v2}, Lcom/mediatek/ngin3d/Property;-><init>(Ljava/lang/String;Ljava/lang/Object;[Lcom/mediatek/ngin3d/Property;)V

    sput-object v0, Lcom/mediatek/ngin3d/Layer;->PROP_VIEWPORT_SIZE:Lcom/mediatek/ngin3d/Property;

    .line 52
    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 52
    invoke-direct {p0}, Lcom/mediatek/ngin3d/Container;-><init>()V

    .line 71
    new-instance v0, Lcom/mediatek/ngin3d/Point;

    invoke-direct {v0, v1, v1, v1}, Lcom/mediatek/ngin3d/Point;-><init>(FFF)V

    iput-object v0, p0, Lcom/mediatek/ngin3d/Layer;->mPosition:Lcom/mediatek/ngin3d/Point;

    .line 52
    return-void
.end method


# virtual methods
.method protected applyValue(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;)Z
    .locals 17
    .param p1, "property"    # Lcom/mediatek/ngin3d/Property;
    .param p2, "value"    # Ljava/lang/Object;

    .prologue
    .line 182
    invoke-super/range {p0 .. p2}, Lcom/mediatek/ngin3d/Container;->applyValue(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_0

    .line 183
    const/4 v12, 0x1

    .line 290
    .end local p2    # "value":Ljava/lang/Object;
    :goto_0
    return v12

    .line 186
    .restart local p2    # "value":Ljava/lang/Object;
    :cond_0
    sget-object v12, Lcom/mediatek/ngin3d/Layer;->PROP_CAMERA_POS:Lcom/mediatek/ngin3d/Property;

    move-object/from16 v0, p1

    invoke-virtual {v0, v12}, Lcom/mediatek/ngin3d/Property;->sameInstance(Lcom/mediatek/ngin3d/Property;)Z

    move-result v12

    if-eqz v12, :cond_2

    .line 187
    if-eqz p2, :cond_1

    move-object/from16 v9, p2

    .line 188
    check-cast v9, Lcom/mediatek/ngin3d/Point;

    .line 189
    .local v9, "position":Lcom/mediatek/ngin3d/Point;
    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/mediatek/ngin3d/Layer;->mRenderLayer:Lcom/mediatek/ngin3d/presentation/RenderLayer;

    invoke-interface {v12, v9}, Lcom/mediatek/ngin3d/presentation/RenderLayer;->setCameraPosition(Lcom/mediatek/ngin3d/Point;)V

    .line 191
    .end local v9    # "position":Lcom/mediatek/ngin3d/Point;
    :cond_1
    const/4 v12, 0x1

    goto :goto_0

    .line 192
    :cond_2
    sget-object v12, Lcom/mediatek/ngin3d/Layer;->PROP_CAMERA_ROT:Lcom/mediatek/ngin3d/Property;

    move-object/from16 v0, p1

    invoke-virtual {v0, v12}, Lcom/mediatek/ngin3d/Property;->sameInstance(Lcom/mediatek/ngin3d/Property;)Z

    move-result v12

    if-eqz v12, :cond_4

    .line 193
    if-eqz p2, :cond_3

    move-object/from16 v10, p2

    .line 194
    check-cast v10, Lcom/mediatek/ngin3d/Rotation;

    .line 195
    .local v10, "rotation":Lcom/mediatek/ngin3d/Rotation;
    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/mediatek/ngin3d/Layer;->mRenderLayer:Lcom/mediatek/ngin3d/presentation/RenderLayer;

    invoke-interface {v12, v10}, Lcom/mediatek/ngin3d/presentation/RenderLayer;->setCameraRotation(Lcom/mediatek/ngin3d/Rotation;)V

    .line 197
    .end local v10    # "rotation":Lcom/mediatek/ngin3d/Rotation;
    :cond_3
    const/4 v12, 0x1

    goto :goto_0

    .line 198
    :cond_4
    sget-object v12, Lcom/mediatek/ngin3d/Layer;->PROP_CAMERA_FOV:Lcom/mediatek/ngin3d/Property;

    move-object/from16 v0, p1

    invoke-virtual {v0, v12}, Lcom/mediatek/ngin3d/Property;->sameInstance(Lcom/mediatek/ngin3d/Property;)Z

    move-result v12

    if-eqz v12, :cond_6

    .line 199
    if-eqz p2, :cond_5

    move-object/from16 v5, p2

    .line 200
    check-cast v5, Ljava/lang/Float;

    .line 201
    .local v5, "fov":Ljava/lang/Float;
    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/mediatek/ngin3d/Layer;->mRenderLayer:Lcom/mediatek/ngin3d/presentation/RenderLayer;

    invoke-virtual {v5}, Ljava/lang/Float;->floatValue()F

    move-result v13

    invoke-interface {v12, v13}, Lcom/mediatek/ngin3d/presentation/RenderLayer;->setCameraFov(F)V

    .line 203
    .end local v5    # "fov":Ljava/lang/Float;
    :cond_5
    const/4 v12, 0x1

    goto :goto_0

    .line 204
    :cond_6
    sget-object v12, Lcom/mediatek/ngin3d/Layer;->PROP_CAMERA_NEAR:Lcom/mediatek/ngin3d/Property;

    move-object/from16 v0, p1

    invoke-virtual {v0, v12}, Lcom/mediatek/ngin3d/Property;->sameInstance(Lcom/mediatek/ngin3d/Property;)Z

    move-result v12

    if-eqz v12, :cond_8

    .line 205
    if-eqz p2, :cond_7

    move-object/from16 v8, p2

    .line 206
    check-cast v8, Ljava/lang/Float;

    .line 207
    .local v8, "near":Ljava/lang/Float;
    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/mediatek/ngin3d/Layer;->mRenderLayer:Lcom/mediatek/ngin3d/presentation/RenderLayer;

    invoke-virtual {v8}, Ljava/lang/Float;->floatValue()F

    move-result v13

    invoke-interface {v12, v13}, Lcom/mediatek/ngin3d/presentation/RenderLayer;->setCameraNear(F)V

    .line 209
    .end local v8    # "near":Ljava/lang/Float;
    :cond_7
    const/4 v12, 0x1

    goto :goto_0

    .line 210
    :cond_8
    sget-object v12, Lcom/mediatek/ngin3d/Layer;->PROP_CAMERA_FAR:Lcom/mediatek/ngin3d/Property;

    move-object/from16 v0, p1

    invoke-virtual {v0, v12}, Lcom/mediatek/ngin3d/Property;->sameInstance(Lcom/mediatek/ngin3d/Property;)Z

    move-result v12

    if-eqz v12, :cond_a

    .line 211
    if-eqz p2, :cond_9

    move-object/from16 v2, p2

    .line 212
    check-cast v2, Ljava/lang/Float;

    .line 213
    .local v2, "far":Ljava/lang/Float;
    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/mediatek/ngin3d/Layer;->mRenderLayer:Lcom/mediatek/ngin3d/presentation/RenderLayer;

    invoke-virtual {v2}, Ljava/lang/Float;->floatValue()F

    move-result v13

    invoke-interface {v12, v13}, Lcom/mediatek/ngin3d/presentation/RenderLayer;->setCameraFar(F)V

    .line 215
    .end local v2    # "far":Ljava/lang/Float;
    :cond_9
    const/4 v12, 0x1

    goto/16 :goto_0

    .line 216
    :cond_a
    sget-object v12, Lcom/mediatek/ngin3d/Layer;->PROP_CAMERA_WIDTH:Lcom/mediatek/ngin3d/Property;

    move-object/from16 v0, p1

    invoke-virtual {v0, v12}, Lcom/mediatek/ngin3d/Property;->sameInstance(Lcom/mediatek/ngin3d/Property;)Z

    move-result v12

    if-eqz v12, :cond_c

    .line 217
    if-eqz p2, :cond_b

    move-object/from16 v2, p2

    .line 218
    check-cast v2, Ljava/lang/Float;

    .line 219
    .restart local v2    # "far":Ljava/lang/Float;
    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/mediatek/ngin3d/Layer;->mRenderLayer:Lcom/mediatek/ngin3d/presentation/RenderLayer;

    invoke-virtual {v2}, Ljava/lang/Float;->floatValue()F

    move-result v13

    invoke-interface {v12, v13}, Lcom/mediatek/ngin3d/presentation/RenderLayer;->setCameraWidth(F)V

    .line 221
    .end local v2    # "far":Ljava/lang/Float;
    :cond_b
    const/4 v12, 0x1

    goto/16 :goto_0

    .line 222
    :cond_c
    sget-object v12, Lcom/mediatek/ngin3d/Layer;->PROP_PROJECTION_MODE:Lcom/mediatek/ngin3d/Property;

    move-object/from16 v0, p1

    invoke-virtual {v0, v12}, Lcom/mediatek/ngin3d/Property;->sameInstance(Lcom/mediatek/ngin3d/Property;)Z

    move-result v12

    if-eqz v12, :cond_e

    .line 223
    if-eqz p2, :cond_d

    move-object/from16 v6, p2

    .line 224
    check-cast v6, Ljava/lang/Integer;

    .line 225
    .local v6, "mode":Ljava/lang/Integer;
    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/mediatek/ngin3d/Layer;->mRenderLayer:Lcom/mediatek/ngin3d/presentation/RenderLayer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v13

    invoke-interface {v12, v13}, Lcom/mediatek/ngin3d/presentation/RenderLayer;->setProjectionMode(I)V

    .line 227
    .end local v6    # "mode":Ljava/lang/Integer;
    :cond_d
    const/4 v12, 0x1

    goto/16 :goto_0

    .line 228
    :cond_e
    sget-object v12, Lcom/mediatek/ngin3d/Layer;->PROP_NAMED_CAMERA:Lcom/mediatek/ngin3d/Property;

    move-object/from16 v0, p1

    invoke-virtual {v0, v12}, Lcom/mediatek/ngin3d/Property;->sameInstance(Lcom/mediatek/ngin3d/Property;)Z

    move-result v12

    if-eqz v12, :cond_10

    .line 229
    if-eqz p2, :cond_f

    move-object/from16 v7, p2

    .line 230
    check-cast v7, Ljava/lang/String;

    .line 231
    .local v7, "name":Ljava/lang/String;
    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/mediatek/ngin3d/Layer;->mRenderLayer:Lcom/mediatek/ngin3d/presentation/RenderLayer;

    invoke-interface {v12, v7}, Lcom/mediatek/ngin3d/presentation/RenderLayer;->useNamedCamera(Ljava/lang/String;)V

    .line 233
    .end local v7    # "name":Ljava/lang/String;
    :cond_f
    const/4 v12, 0x1

    goto/16 :goto_0

    .line 234
    :cond_10
    sget-object v12, Lcom/mediatek/ngin3d/Layer;->PROP_CLEAR_DEPTH:Lcom/mediatek/ngin3d/Property;

    move-object/from16 v0, p1

    invoke-virtual {v0, v12}, Lcom/mediatek/ngin3d/Property;->sameInstance(Lcom/mediatek/ngin3d/Property;)Z

    move-result v12

    if-eqz v12, :cond_12

    .line 235
    if-eqz p2, :cond_11

    .line 236
    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/mediatek/ngin3d/Layer;->mRenderLayer:Lcom/mediatek/ngin3d/presentation/RenderLayer;

    check-cast p2, Ljava/lang/Boolean;

    .end local p2    # "value":Ljava/lang/Object;
    invoke-virtual/range {p2 .. p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v13

    invoke-interface {v12, v13}, Lcom/mediatek/ngin3d/presentation/RenderLayer;->setDepthClear(Z)V

    .line 238
    :cond_11
    const/4 v12, 0x1

    goto/16 :goto_0

    .line 239
    .restart local p2    # "value":Ljava/lang/Object;
    :cond_12
    sget-object v12, Lcom/mediatek/ngin3d/Layer;->PROP_TARGET_IMAGE:Lcom/mediatek/ngin3d/Property;

    move-object/from16 v0, p1

    invoke-virtual {v0, v12}, Lcom/mediatek/ngin3d/Property;->sameInstance(Lcom/mediatek/ngin3d/Property;)Z

    move-result v12

    if-eqz v12, :cond_14

    .line 240
    if-eqz p2, :cond_13

    .line 241
    check-cast p2, Lcom/mediatek/ngin3d/Plane;

    .end local p2    # "value":Ljava/lang/Object;
    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/mediatek/ngin3d/Layer;->mRenderLayer:Lcom/mediatek/ngin3d/presentation/RenderLayer;

    move-object/from16 v0, p2

    invoke-virtual {v0, v12}, Lcom/mediatek/ngin3d/Plane;->attachToRenderLayer(Lcom/mediatek/ngin3d/presentation/RenderLayer;)V

    .line 243
    :cond_13
    const/4 v12, 0x1

    goto/16 :goto_0

    .line 244
    .restart local p2    # "value":Ljava/lang/Object;
    :cond_14
    sget-object v12, Lcom/mediatek/ngin3d/Layer;->PROP_FOCUS_DISTANCE:Lcom/mediatek/ngin3d/Property;

    move-object/from16 v0, p1

    invoke-virtual {v0, v12}, Lcom/mediatek/ngin3d/Property;->sameInstance(Lcom/mediatek/ngin3d/Property;)Z

    move-result v12

    if-eqz v12, :cond_16

    .line 245
    if-eqz p2, :cond_15

    move-object/from16 v3, p2

    .line 246
    check-cast v3, Ljava/lang/Float;

    .line 247
    .local v3, "focusDistance":Ljava/lang/Float;
    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/mediatek/ngin3d/Layer;->mRenderLayer:Lcom/mediatek/ngin3d/presentation/RenderLayer;

    invoke-virtual {v3}, Ljava/lang/Float;->floatValue()F

    move-result v13

    invoke-interface {v12, v13}, Lcom/mediatek/ngin3d/presentation/RenderLayer;->setFocusDistance(F)V

    .line 249
    .end local v3    # "focusDistance":Ljava/lang/Float;
    :cond_15
    const/4 v12, 0x1

    goto/16 :goto_0

    .line 250
    :cond_16
    sget-object v12, Lcom/mediatek/ngin3d/Layer;->PROP_FOCUS_RANGE:Lcom/mediatek/ngin3d/Property;

    move-object/from16 v0, p1

    invoke-virtual {v0, v12}, Lcom/mediatek/ngin3d/Property;->sameInstance(Lcom/mediatek/ngin3d/Property;)Z

    move-result v12

    if-eqz v12, :cond_18

    .line 251
    if-eqz p2, :cond_17

    move-object/from16 v4, p2

    .line 252
    check-cast v4, Ljava/lang/Float;

    .line 253
    .local v4, "focusRange":Ljava/lang/Float;
    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/mediatek/ngin3d/Layer;->mRenderLayer:Lcom/mediatek/ngin3d/presentation/RenderLayer;

    invoke-virtual {v4}, Ljava/lang/Float;->floatValue()F

    move-result v13

    invoke-interface {v12, v13}, Lcom/mediatek/ngin3d/presentation/RenderLayer;->setFocusRange(F)V

    .line 255
    .end local v4    # "focusRange":Ljava/lang/Float;
    :cond_17
    const/4 v12, 0x1

    goto/16 :goto_0

    .line 256
    :cond_18
    sget-object v12, Lcom/mediatek/ngin3d/Layer;->PROP_FOCUS_BLUR_FACTOR:Lcom/mediatek/ngin3d/Property;

    move-object/from16 v0, p1

    invoke-virtual {v0, v12}, Lcom/mediatek/ngin3d/Property;->sameInstance(Lcom/mediatek/ngin3d/Property;)Z

    move-result v12

    if-eqz v12, :cond_1a

    .line 257
    if-eqz p2, :cond_19

    move-object/from16 v1, p2

    .line 258
    check-cast v1, Ljava/lang/Float;

    .line 259
    .local v1, "blurFactor":Ljava/lang/Float;
    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/mediatek/ngin3d/Layer;->mRenderLayer:Lcom/mediatek/ngin3d/presentation/RenderLayer;

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v13

    invoke-interface {v12, v13}, Lcom/mediatek/ngin3d/presentation/RenderLayer;->setFocusBlurFactor(F)V

    .line 261
    .end local v1    # "blurFactor":Ljava/lang/Float;
    :cond_19
    const/4 v12, 0x1

    goto/16 :goto_0

    .line 262
    :cond_1a
    sget-object v12, Lcom/mediatek/ngin3d/Layer;->PROP_DEPTH_OF_FIELD_ENABLED:Lcom/mediatek/ngin3d/Property;

    move-object/from16 v0, p1

    invoke-virtual {v0, v12}, Lcom/mediatek/ngin3d/Property;->sameInstance(Lcom/mediatek/ngin3d/Property;)Z

    move-result v12

    if-eqz v12, :cond_1c

    .line 263
    if-eqz p2, :cond_1b

    .line 264
    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/mediatek/ngin3d/Layer;->mRenderLayer:Lcom/mediatek/ngin3d/presentation/RenderLayer;

    check-cast p2, Ljava/lang/Boolean;

    .end local p2    # "value":Ljava/lang/Object;
    invoke-virtual/range {p2 .. p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v13

    invoke-interface {v12, v13}, Lcom/mediatek/ngin3d/presentation/RenderLayer;->enableDepthOfField(Z)V

    .line 266
    :cond_1b
    const/4 v12, 0x1

    goto/16 :goto_0

    .line 267
    .restart local p2    # "value":Ljava/lang/Object;
    :cond_1c
    sget-object v12, Lcom/mediatek/ngin3d/Layer;->PROP_MOTION_BLUR_ENABLED:Lcom/mediatek/ngin3d/Property;

    move-object/from16 v0, p1

    invoke-virtual {v0, v12}, Lcom/mediatek/ngin3d/Property;->sameInstance(Lcom/mediatek/ngin3d/Property;)Z

    move-result v12

    if-eqz v12, :cond_1e

    .line 268
    if-eqz p2, :cond_1d

    .line 269
    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/mediatek/ngin3d/Layer;->mRenderLayer:Lcom/mediatek/ngin3d/presentation/RenderLayer;

    check-cast p2, Ljava/lang/Boolean;

    .end local p2    # "value":Ljava/lang/Object;
    invoke-virtual/range {p2 .. p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v13

    invoke-interface {v12, v13}, Lcom/mediatek/ngin3d/presentation/RenderLayer;->enableMotionBlur(Z)V

    .line 271
    :cond_1d
    const/4 v12, 0x1

    goto/16 :goto_0

    .line 272
    .restart local p2    # "value":Ljava/lang/Object;
    :cond_1e
    sget-object v12, Lcom/mediatek/ngin3d/Layer;->PROP_MOTION_BLUR_FACTOR:Lcom/mediatek/ngin3d/Property;

    move-object/from16 v0, p1

    invoke-virtual {v0, v12}, Lcom/mediatek/ngin3d/Property;->sameInstance(Lcom/mediatek/ngin3d/Property;)Z

    move-result v12

    if-eqz v12, :cond_20

    .line 273
    if-eqz p2, :cond_1f

    .line 274
    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/mediatek/ngin3d/Layer;->mRenderLayer:Lcom/mediatek/ngin3d/presentation/RenderLayer;

    check-cast p2, Ljava/lang/Float;

    .end local p2    # "value":Ljava/lang/Object;
    invoke-virtual/range {p2 .. p2}, Ljava/lang/Float;->floatValue()F

    move-result v13

    invoke-interface {v12, v13}, Lcom/mediatek/ngin3d/presentation/RenderLayer;->setMotionBlurFactor(F)V

    .line 276
    :cond_1f
    const/4 v12, 0x1

    goto/16 :goto_0

    .line 277
    .restart local p2    # "value":Ljava/lang/Object;
    :cond_20
    sget-object v12, Lcom/mediatek/ngin3d/Layer;->PROP_MOTION_BLUR_QUALITY:Lcom/mediatek/ngin3d/Property;

    move-object/from16 v0, p1

    invoke-virtual {v0, v12}, Lcom/mediatek/ngin3d/Property;->sameInstance(Lcom/mediatek/ngin3d/Property;)Z

    move-result v12

    if-eqz v12, :cond_22

    .line 278
    if-eqz p2, :cond_21

    .line 279
    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/mediatek/ngin3d/Layer;->mRenderLayer:Lcom/mediatek/ngin3d/presentation/RenderLayer;

    check-cast p2, Ljava/lang/Integer;

    .end local p2    # "value":Ljava/lang/Object;
    invoke-virtual/range {p2 .. p2}, Ljava/lang/Integer;->intValue()I

    move-result v13

    invoke-interface {v12, v13}, Lcom/mediatek/ngin3d/presentation/RenderLayer;->setMotionBlurQuality(I)V

    .line 281
    :cond_21
    const/4 v12, 0x1

    goto/16 :goto_0

    .line 282
    .restart local p2    # "value":Ljava/lang/Object;
    :cond_22
    sget-object v12, Lcom/mediatek/ngin3d/Layer;->PROP_VIEWPORT_SIZE:Lcom/mediatek/ngin3d/Property;

    move-object/from16 v0, p1

    invoke-virtual {v0, v12}, Lcom/mediatek/ngin3d/Property;->sameInstance(Lcom/mediatek/ngin3d/Property;)Z

    move-result v12

    if-eqz v12, :cond_24

    .line 283
    if-eqz p2, :cond_23

    move-object/from16 v11, p2

    .line 284
    check-cast v11, Lcom/mediatek/ngin3d/Dimension;

    .line 285
    .local v11, "size":Lcom/mediatek/ngin3d/Dimension;
    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/mediatek/ngin3d/Layer;->mRenderLayer:Lcom/mediatek/ngin3d/presentation/RenderLayer;

    const/4 v13, 0x0

    const/4 v14, 0x0

    iget v15, v11, Lcom/mediatek/ngin3d/Dimension;->width:F

    iget v0, v11, Lcom/mediatek/ngin3d/Dimension;->height:F

    move/from16 v16, v0

    invoke-interface/range {v12 .. v16}, Lcom/mediatek/ngin3d/presentation/RenderLayer;->setViewport(FFFF)V

    .line 287
    .end local v11    # "size":Lcom/mediatek/ngin3d/Dimension;
    :cond_23
    const/4 v12, 0x1

    goto/16 :goto_0

    .line 290
    :cond_24
    const/4 v12, 0x0

    goto/16 :goto_0
.end method

.method protected createPresentation(Lcom/mediatek/ngin3d/presentation/PresentationEngine;)Lcom/mediatek/ngin3d/presentation/Presentation;
    .locals 1
    .param p1, "engine"    # Lcom/mediatek/ngin3d/presentation/PresentationEngine;

    .prologue
    .line 78
    invoke-interface {p1}, Lcom/mediatek/ngin3d/presentation/PresentationEngine;->createRenderLayer()Lcom/mediatek/ngin3d/presentation/RenderLayer;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/ngin3d/Layer;->mRenderLayer:Lcom/mediatek/ngin3d/presentation/RenderLayer;

    .line 79
    iget-object v0, p0, Lcom/mediatek/ngin3d/Layer;->mRenderLayer:Lcom/mediatek/ngin3d/presentation/RenderLayer;

    return-object v0
.end method

.method public bridge synthetic dumpProperties()Ljava/lang/String;
    .locals 1

    .prologue
    .line 1
    invoke-super {p0}, Lcom/mediatek/ngin3d/Container;->dumpProperties()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic dumpProperties(Z)Ljava/lang/String;
    .locals 1

    .prologue
    .line 1
    invoke-super {p0, p1}, Lcom/mediatek/ngin3d/Container;->dumpProperties(Z)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public enableDepthOfField(Z)V
    .locals 2
    .param p1, "enable"    # Z

    .prologue
    .line 525
    sget-object v0, Lcom/mediatek/ngin3d/Layer;->PROP_DEPTH_OF_FIELD_ENABLED:Lcom/mediatek/ngin3d/Property;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/mediatek/ngin3d/Layer;->setValueInTransaction(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;)Z

    .line 526
    return-void
.end method

.method public enableMotionBlur(Z)V
    .locals 2
    .param p1, "enable"    # Z

    .prologue
    .line 533
    sget-object v0, Lcom/mediatek/ngin3d/Layer;->PROP_MOTION_BLUR_ENABLED:Lcom/mediatek/ngin3d/Property;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/mediatek/ngin3d/Layer;->setValueInTransaction(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;)Z

    .line 534
    return-void
.end method

.method public bridge synthetic getKeyPathValue(Ljava/lang/String;)Ljava/lang/Object;
    .locals 1

    .prologue
    .line 1
    invoke-super {p0, p1}, Lcom/mediatek/ngin3d/Container;->getKeyPathValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public getLayer()Lcom/mediatek/ngin3d/Layer;
    .locals 0

    .prologue
    .line 311
    return-object p0
.end method

.method public bridge synthetic getProperty(Ljava/lang/String;)Lcom/mediatek/ngin3d/Property;
    .locals 1

    .prologue
    .line 1
    invoke-super {p0, p1}, Lcom/mediatek/ngin3d/Container;->getProperty(Ljava/lang/String;)Lcom/mediatek/ngin3d/Property;

    move-result-object v0

    return-object v0
.end method

.method public getRenderLayer()Lcom/mediatek/ngin3d/presentation/RenderLayer;
    .locals 1

    .prologue
    .line 86
    iget-object v0, p0, Lcom/mediatek/ngin3d/Layer;->mRenderLayer:Lcom/mediatek/ngin3d/presentation/RenderLayer;

    return-object v0
.end method

.method public bridge synthetic getValue(Lcom/mediatek/ngin3d/Property;)Ljava/lang/Object;
    .locals 1

    .prologue
    .line 1
    invoke-super {p0, p1}, Lcom/mediatek/ngin3d/Container;->getValue(Lcom/mediatek/ngin3d/Property;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public realize(Lcom/mediatek/ngin3d/presentation/PresentationEngine;)V
    .locals 2
    .param p1, "presentationEngine"    # Lcom/mediatek/ngin3d/presentation/PresentationEngine;

    .prologue
    .line 298
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/Layer;->isRealized()Z

    move-result v0

    .line 299
    .local v0, "isRealized":Z
    invoke-super {p0, p1}, Lcom/mediatek/ngin3d/Container;->realize(Lcom/mediatek/ngin3d/presentation/PresentationEngine;)V

    .line 301
    if-nez v0, :cond_0

    .line 302
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/Layer;->getPresentation()Lcom/mediatek/ngin3d/presentation/Presentation;

    move-result-object v1

    invoke-interface {p1, v1}, Lcom/mediatek/ngin3d/presentation/PresentationEngine;->addRenderLayer(Lcom/mediatek/ngin3d/presentation/Presentation;)V

    .line 304
    :cond_0
    return-void
.end method

.method public setCamera(Lcom/mediatek/ngin3d/Point;Lcom/mediatek/ngin3d/Point;)V
    .locals 0
    .param p1, "position"    # Lcom/mediatek/ngin3d/Point;
    .param p2, "lookAt"    # Lcom/mediatek/ngin3d/Point;

    .prologue
    .line 321
    invoke-virtual {p0, p1}, Lcom/mediatek/ngin3d/Layer;->setCameraPosition(Lcom/mediatek/ngin3d/Point;)V

    .line 322
    invoke-virtual {p0, p2}, Lcom/mediatek/ngin3d/Layer;->setCameraLookAt(Lcom/mediatek/ngin3d/Point;)V

    .line 323
    return-void
.end method

.method public setCameraFar(F)V
    .locals 2
    .param p1, "far"    # F

    .prologue
    .line 418
    sget-object v0, Lcom/mediatek/ngin3d/Layer;->PROP_CAMERA_FAR:Lcom/mediatek/ngin3d/Property;

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/mediatek/ngin3d/Layer;->setValueInTransaction(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;)Z

    .line 419
    return-void
.end method

.method public setCameraFov(F)V
    .locals 2
    .param p1, "fov"    # F

    .prologue
    .line 400
    sget-object v0, Lcom/mediatek/ngin3d/Layer;->PROP_CAMERA_FOV:Lcom/mediatek/ngin3d/Property;

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/mediatek/ngin3d/Layer;->setValueInTransaction(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;)Z

    .line 401
    return-void
.end method

.method public setCameraLookAt(Lcom/mediatek/ngin3d/Point;)V
    .locals 3
    .param p1, "lookAt"    # Lcom/mediatek/ngin3d/Point;

    .prologue
    const/4 v2, 0x0

    .line 369
    new-instance v0, Lcom/mediatek/ngin3d/Point;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-direct {v0, v2, v1, v2}, Lcom/mediatek/ngin3d/Point;-><init>(FFF)V

    invoke-virtual {p0, p1, v0}, Lcom/mediatek/ngin3d/Layer;->setCameraLookAt(Lcom/mediatek/ngin3d/Point;Lcom/mediatek/ngin3d/Point;)V

    .line 370
    return-void
.end method

.method public setCameraLookAt(Lcom/mediatek/ngin3d/Point;Lcom/mediatek/ngin3d/Point;)V
    .locals 8
    .param p1, "lookAt"    # Lcom/mediatek/ngin3d/Point;
    .param p2, "up"    # Lcom/mediatek/ngin3d/Point;

    .prologue
    const/4 v6, 0x0

    .line 381
    new-instance v1, Lcom/mediatek/ngin3d/Vec3;

    iget v2, p1, Lcom/mediatek/ngin3d/Point;->x:F

    iget-object v3, p0, Lcom/mediatek/ngin3d/Layer;->mPosition:Lcom/mediatek/ngin3d/Point;

    iget v3, v3, Lcom/mediatek/ngin3d/Point;->x:F

    sub-float/2addr v2, v3

    .line 382
    iget v3, p1, Lcom/mediatek/ngin3d/Point;->y:F

    iget-object v4, p0, Lcom/mediatek/ngin3d/Layer;->mPosition:Lcom/mediatek/ngin3d/Point;

    iget v4, v4, Lcom/mediatek/ngin3d/Point;->y:F

    sub-float/2addr v3, v4

    iget v4, p1, Lcom/mediatek/ngin3d/Point;->z:F

    iget-object v5, p0, Lcom/mediatek/ngin3d/Layer;->mPosition:Lcom/mediatek/ngin3d/Point;

    iget v5, v5, Lcom/mediatek/ngin3d/Point;->z:F

    sub-float/2addr v4, v5

    .line 381
    invoke-direct {v1, v2, v3, v4}, Lcom/mediatek/ngin3d/Vec3;-><init>(FFF)V

    .line 383
    .local v1, "to":Lcom/mediatek/ngin3d/Vec3;
    new-instance v2, Lcom/mediatek/ngin3d/Vec3;

    const/high16 v3, -0x40800000    # -1.0f

    invoke-direct {v2, v6, v6, v3}, Lcom/mediatek/ngin3d/Vec3;-><init>(FFF)V

    .line 384
    new-instance v3, Lcom/mediatek/ngin3d/Vec3;

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v3, v6, v4, v6}, Lcom/mediatek/ngin3d/Vec3;-><init>(FFF)V

    new-instance v4, Lcom/mediatek/ngin3d/Vec3;

    iget v5, p2, Lcom/mediatek/ngin3d/Point;->x:F

    iget v6, p2, Lcom/mediatek/ngin3d/Point;->y:F

    iget v7, p2, Lcom/mediatek/ngin3d/Point;->z:F

    invoke-direct {v4, v5, v6, v7}, Lcom/mediatek/ngin3d/Vec3;-><init>(FFF)V

    .line 383
    invoke-static {v2, v1, v3, v4}, Lcom/mediatek/ngin3d/Rotation;->pointAt(Lcom/mediatek/ngin3d/Vec3;Lcom/mediatek/ngin3d/Vec3;Lcom/mediatek/ngin3d/Vec3;Lcom/mediatek/ngin3d/Vec3;)Lcom/mediatek/ngin3d/Rotation;

    move-result-object v0

    .line 385
    .local v0, "rotation":Lcom/mediatek/ngin3d/Rotation;
    sget-object v2, Lcom/mediatek/ngin3d/Layer;->PROP_CAMERA_ROT:Lcom/mediatek/ngin3d/Property;

    invoke-virtual {p0, v2, v0}, Lcom/mediatek/ngin3d/Layer;->setValueInTransaction(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;)Z

    .line 386
    return-void
.end method

.method public setCameraNear(F)V
    .locals 2
    .param p1, "near"    # F

    .prologue
    .line 409
    sget-object v0, Lcom/mediatek/ngin3d/Layer;->PROP_CAMERA_NEAR:Lcom/mediatek/ngin3d/Property;

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/mediatek/ngin3d/Layer;->setValueInTransaction(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;)Z

    .line 410
    return-void
.end method

.method public setCameraPosition(Lcom/mediatek/ngin3d/Point;)V
    .locals 1
    .param p1, "position"    # Lcom/mediatek/ngin3d/Point;

    .prologue
    .line 346
    iput-object p1, p0, Lcom/mediatek/ngin3d/Layer;->mPosition:Lcom/mediatek/ngin3d/Point;

    .line 347
    sget-object v0, Lcom/mediatek/ngin3d/Layer;->PROP_CAMERA_POS:Lcom/mediatek/ngin3d/Property;

    invoke-virtual {p0, v0, p1}, Lcom/mediatek/ngin3d/Layer;->setValueInTransaction(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;)Z

    .line 348
    return-void
.end method

.method public setCameraRotation(Lcom/mediatek/ngin3d/Rotation;)V
    .locals 1
    .param p1, "rotation"    # Lcom/mediatek/ngin3d/Rotation;

    .prologue
    .line 357
    sget-object v0, Lcom/mediatek/ngin3d/Layer;->PROP_CAMERA_ROT:Lcom/mediatek/ngin3d/Property;

    invoke-virtual {p0, v0, p1}, Lcom/mediatek/ngin3d/Layer;->setValueInTransaction(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;)Z

    .line 358
    return-void
.end method

.method public setCameraWidth(F)V
    .locals 2
    .param p1, "width"    # F

    .prologue
    .line 432
    sget-object v0, Lcom/mediatek/ngin3d/Layer;->PROP_CAMERA_WIDTH:Lcom/mediatek/ngin3d/Property;

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/mediatek/ngin3d/Layer;->setValueInTransaction(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;)Z

    .line 433
    return-void
.end method

.method public setDepthClear(Z)V
    .locals 2
    .param p1, "clear"    # Z

    .prologue
    .line 454
    sget-object v0, Lcom/mediatek/ngin3d/Layer;->PROP_CLEAR_DEPTH:Lcom/mediatek/ngin3d/Property;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/mediatek/ngin3d/Layer;->setValueInTransaction(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;)Z

    .line 455
    return-void
.end method

.method public setFocusBlurFactor(F)V
    .locals 2
    .param p1, "blurFactor"    # F

    .prologue
    .line 517
    sget-object v0, Lcom/mediatek/ngin3d/Layer;->PROP_FOCUS_BLUR_FACTOR:Lcom/mediatek/ngin3d/Property;

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/mediatek/ngin3d/Layer;->setValueInTransaction(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;)Z

    .line 518
    return-void
.end method

.method public setFocusDistance(F)V
    .locals 2
    .param p1, "distance"    # F

    .prologue
    .line 487
    sget-object v0, Lcom/mediatek/ngin3d/Layer;->PROP_FOCUS_DISTANCE:Lcom/mediatek/ngin3d/Property;

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/mediatek/ngin3d/Layer;->setValueInTransaction(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;)Z

    .line 488
    return-void
.end method

.method public setFocusRange(F)V
    .locals 2
    .param p1, "range"    # F

    .prologue
    .line 496
    sget-object v0, Lcom/mediatek/ngin3d/Layer;->PROP_FOCUS_RANGE:Lcom/mediatek/ngin3d/Property;

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/mediatek/ngin3d/Layer;->setValueInTransaction(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;)Z

    .line 497
    return-void
.end method

.method public setMotionBlurFactor(F)V
    .locals 2
    .param p1, "blurFactor"    # F

    .prologue
    .line 548
    sget-object v0, Lcom/mediatek/ngin3d/Layer;->PROP_MOTION_BLUR_FACTOR:Lcom/mediatek/ngin3d/Property;

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/mediatek/ngin3d/Layer;->setValueInTransaction(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;)Z

    .line 549
    return-void
.end method

.method public setMotionBlurQuality(I)V
    .locals 2
    .param p1, "quality"    # I

    .prologue
    .line 561
    sget-object v0, Lcom/mediatek/ngin3d/Layer;->PROP_MOTION_BLUR_QUALITY:Lcom/mediatek/ngin3d/Property;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/mediatek/ngin3d/Layer;->setValueInTransaction(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;)Z

    .line 562
    return-void
.end method

.method public setProjection(IFF)V
    .locals 0
    .param p1, "projectionMode"    # I
    .param p2, "zNear"    # F
    .param p3, "zFar"    # F

    .prologue
    .line 333
    invoke-virtual {p0, p1}, Lcom/mediatek/ngin3d/Layer;->setProjectionMode(I)V

    .line 334
    invoke-virtual {p0, p2}, Lcom/mediatek/ngin3d/Layer;->setCameraNear(F)V

    .line 335
    invoke-virtual {p0, p3}, Lcom/mediatek/ngin3d/Layer;->setCameraFar(F)V

    .line 336
    return-void
.end method

.method public setProjectionMode(I)V
    .locals 2
    .param p1, "mode"    # I

    .prologue
    .line 442
    sget-object v0, Lcom/mediatek/ngin3d/Layer;->PROP_PROJECTION_MODE:Lcom/mediatek/ngin3d/Property;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/mediatek/ngin3d/Layer;->setValueInTransaction(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;)Z

    .line 443
    return-void
.end method

.method public setTargetImage(Lcom/mediatek/ngin3d/Plane;)V
    .locals 1
    .param p1, "plane"    # Lcom/mediatek/ngin3d/Plane;

    .prologue
    .line 465
    sget-object v0, Lcom/mediatek/ngin3d/Layer;->PROP_TARGET_IMAGE:Lcom/mediatek/ngin3d/Property;

    invoke-virtual {p0, v0, p1}, Lcom/mediatek/ngin3d/Layer;->setValueInTransaction(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;)Z

    .line 466
    return-void
.end method

.method public setUiPerspective(FFF)V
    .locals 17
    .param p1, "width"    # F
    .param p2, "height"    # F
    .param p3, "zPos"    # F

    .prologue
    .line 579
    invoke-static/range {p1 .. p2}, Ljava/lang/Math;->min(FF)F

    move-result v7

    .line 580
    .local v7, "smallerDim":F
    invoke-static/range {p3 .. p3}, Ljava/lang/Math;->abs(F)F

    move-result v9

    .line 583
    .local v9, "zDistance":F
    const/high16 v10, 0x40000000    # 2.0f

    div-float v10, v7, v10

    div-float/2addr v10, v9

    float-to-double v10, v10

    invoke-static {v10, v11}, Ljava/lang/Math;->atan(D)D

    move-result-wide v10

    const-wide/high16 v12, 0x4000000000000000L    # 2.0

    mul-double/2addr v10, v12

    .line 582
    invoke-static {v10, v11}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v10

    double-to-float v5, v10

    .line 584
    .local v5, "fov":F
    move-object/from16 v0, p0

    invoke-virtual {v0, v5}, Lcom/mediatek/ngin3d/Layer;->setCameraFov(F)V

    .line 586
    const/high16 v10, 0x40000000    # 2.0f

    div-float v3, p1, v10

    .line 587
    .local v3, "centX":F
    const/high16 v10, 0x40000000    # 2.0f

    div-float v4, p2, v10

    .line 589
    .local v4, "centY":F
    new-instance v2, Lcom/mediatek/ngin3d/Point;

    move/from16 v0, p3

    invoke-direct {v2, v3, v4, v0}, Lcom/mediatek/ngin3d/Point;-><init>(FFF)V

    .line 591
    .local v2, "cameraPosition":Lcom/mediatek/ngin3d/Point;
    move-object/from16 v0, p0

    invoke-virtual {v0, v2}, Lcom/mediatek/ngin3d/Layer;->setCameraPosition(Lcom/mediatek/ngin3d/Point;)V

    .line 593
    const/4 v10, 0x0

    cmpg-float v10, p3, v10

    if-gez v10, :cond_0

    const/4 v10, 0x1

    :goto_0
    int-to-float v8, v10

    .line 594
    .local v8, "zDir":F
    new-instance v10, Lcom/mediatek/ngin3d/Vec3;

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/high16 v13, -0x40800000    # -1.0f

    invoke-direct {v10, v11, v12, v13}, Lcom/mediatek/ngin3d/Vec3;-><init>(FFF)V

    .line 595
    new-instance v11, Lcom/mediatek/ngin3d/Vec3;

    const/4 v12, 0x0

    const/4 v13, 0x0

    invoke-direct {v11, v12, v13, v8}, Lcom/mediatek/ngin3d/Vec3;-><init>(FFF)V

    .line 596
    new-instance v12, Lcom/mediatek/ngin3d/Vec3;

    const/4 v13, 0x0

    const/high16 v14, 0x3f800000    # 1.0f

    const/4 v15, 0x0

    invoke-direct {v12, v13, v14, v15}, Lcom/mediatek/ngin3d/Vec3;-><init>(FFF)V

    .line 597
    new-instance v13, Lcom/mediatek/ngin3d/Vec3;

    const/4 v14, 0x0

    const/high16 v15, -0x40800000    # -1.0f

    const/16 v16, 0x0

    invoke-direct/range {v13 .. v16}, Lcom/mediatek/ngin3d/Vec3;-><init>(FFF)V

    .line 594
    invoke-static {v10, v11, v12, v13}, Lcom/mediatek/ngin3d/Rotation;->pointAt(Lcom/mediatek/ngin3d/Vec3;Lcom/mediatek/ngin3d/Vec3;Lcom/mediatek/ngin3d/Vec3;Lcom/mediatek/ngin3d/Vec3;)Lcom/mediatek/ngin3d/Rotation;

    move-result-object v6

    .line 598
    .local v6, "rotation":Lcom/mediatek/ngin3d/Rotation;
    move-object/from16 v0, p0

    invoke-virtual {v0, v6}, Lcom/mediatek/ngin3d/Layer;->setCameraRotation(Lcom/mediatek/ngin3d/Rotation;)V

    .line 602
    const/high16 v10, 0x40000000    # 2.0f

    mul-float/2addr v10, v9

    const/high16 v11, 0x42ca0000    # 101.0f

    div-float/2addr v10, v11

    move-object/from16 v0, p0

    invoke-virtual {v0, v10}, Lcom/mediatek/ngin3d/Layer;->setCameraNear(F)V

    .line 603
    const/high16 v10, 0x43480000    # 200.0f

    mul-float/2addr v10, v9

    const/high16 v11, 0x42ca0000    # 101.0f

    div-float/2addr v10, v11

    move-object/from16 v0, p0

    invoke-virtual {v0, v10}, Lcom/mediatek/ngin3d/Layer;->setCameraFar(F)V

    .line 604
    return-void

    .line 593
    .end local v6    # "rotation":Lcom/mediatek/ngin3d/Rotation;
    .end local v8    # "zDir":F
    :cond_0
    const/4 v10, -0x1

    goto :goto_0
.end method

.method public setViewportSize(II)V
    .locals 4
    .param p1, "width"    # I
    .param p2, "height"    # I

    .prologue
    .line 613
    sget-object v0, Lcom/mediatek/ngin3d/Layer;->PROP_VIEWPORT_SIZE:Lcom/mediatek/ngin3d/Property;

    .line 614
    new-instance v1, Lcom/mediatek/ngin3d/Dimension;

    int-to-float v2, p1

    int-to-float v3, p2

    invoke-direct {v1, v2, v3}, Lcom/mediatek/ngin3d/Dimension;-><init>(FF)V

    .line 613
    invoke-virtual {p0, v0, v1}, Lcom/mediatek/ngin3d/Layer;->setValueInTransaction(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;)Z

    .line 615
    return-void
.end method

.method public bridge synthetic touchProperty(Lcom/mediatek/ngin3d/Property;)V
    .locals 0

    .prologue
    .line 1
    invoke-super {p0, p1}, Lcom/mediatek/ngin3d/Container;->touchProperty(Lcom/mediatek/ngin3d/Property;)V

    return-void
.end method

.method public useNamedCamera(Ljava/lang/String;)V
    .locals 1
    .param p1, "name"    # Ljava/lang/String;

    .prologue
    .line 478
    sget-object v0, Lcom/mediatek/ngin3d/Layer;->PROP_NAMED_CAMERA:Lcom/mediatek/ngin3d/Property;

    invoke-virtual {p0, v0, p1}, Lcom/mediatek/ngin3d/Layer;->setValueInTransaction(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;)Z

    .line 479
    return-void
.end method
