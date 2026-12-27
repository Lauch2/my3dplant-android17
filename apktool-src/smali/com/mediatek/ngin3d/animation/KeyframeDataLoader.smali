.class public Lcom/mediatek/ngin3d/animation/KeyframeDataLoader;
.super Ljava/lang/Object;
.source "KeyframeDataLoader.java"


# static fields
.field static final ACTION:Ljava/lang/String; = "Action"

.field static final ANCHOR_POINT:Ljava/lang/String; = "AnchorPoint"

.field private static final ANIMATION_TYPES:[I

.field static final COMPOSITIONS:Ljava/lang/String; = "Compositions"

.field static final COMPOSITION_DURATION:Ljava/lang/String; = "CompDur"

.field static final COMPOSITION_IN:Ljava/lang/String; = "CompIn"

.field static final COMP_HEIGHT:Ljava/lang/String; = "Height"

.field static final COMP_WIDTH:Ljava/lang/String; = "Width"

.field static final CURVE_TYPE:Ljava/lang/String; = "Type"

.field static final DURATION:Ljava/lang/String; = "Dur"

.field static final FRAMES:Ljava/lang/String; = "Frames"

.field static final IN_TANVAL:Ljava/lang/String; = "InTanX"

.field static final IN_TANX:Ljava/lang/String; = "InTanX"

.field static final IN_TANY:Ljava/lang/String; = "InTanY"

.field static final IN_TANZ:Ljava/lang/String; = "InTanZ"

.field static final KEYFRAMES:Ljava/lang/String; = "Keyframes"

.field static final KEYFRAME_TIME:Ljava/lang/String; = "Time"

.field static final LAYERS:Ljava/lang/String; = "Layers"

.field static final LAYER_HEIGHT:Ljava/lang/String; = "LayHeight"

.field static final LAYER_WIDTH:Ljava/lang/String; = "LayWidth"

.field static final MARKER:Ljava/lang/String; = "Marker"

.field static final MARKER_TIME:Ljava/lang/String; = "Time"

.field static final NORMALIZATION:Ljava/lang/String; = "Normalization"

.field static final OPACITY:Ljava/lang/String; = "Opacity"

.field static final ORIENTATION:Ljava/lang/String; = "Orientation"

.field static final OUT_TANVAL:Ljava/lang/String; = "OutTanX"

.field static final OUT_TANX:Ljava/lang/String; = "OutTanX"

.field static final OUT_TANY:Ljava/lang/String; = "OutTanY"

.field static final OUT_TANZ:Ljava/lang/String; = "OutTanZ"

.field static final PARAMETERS:Ljava/lang/String; = "Parameters"

.field static final POINT_OF_INTEREST:Ljava/lang/String; = "PointOfInterest"

.field static final POSITION:Ljava/lang/String; = "Position"

.field static final ROTATION:Ljava/lang/String; = "Rotation"

.field static final SCALE:Ljava/lang/String; = "Scale"

.field static final TAG:Ljava/lang/String; = "KeyframeDataLoader"

.field static final TRANSFORM:Ljava/lang/String; = "Transform"

.field static final VALUE:Ljava/lang/String; = "Val"

.field static final VERSION:Ljava/lang/String; = "Version"

.field static final XROTATION:Ljava/lang/String; = "XRotation"

.field static final X_AXIS:Ljava/lang/String; = "X"

.field static final YROTATION:Ljava/lang/String; = "YRotation"

.field static final Y_AXIS:Ljava/lang/String; = "Y"

.field static final ZROTATION:Ljava/lang/String; = "ZRotation"

.field static final Z_AXIS:Ljava/lang/String; = "Z"


# instance fields
.field private mProject:Lorg/json/JSONObject;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 109
    const/16 v0, 0x8

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lcom/mediatek/ngin3d/animation/KeyframeDataLoader;->ANIMATION_TYPES:[I

    .line 59
    return-void

    .line 109
    :array_0
    .array-data 4
        0x1
        0x2
        0x3
        0x4
        0x5
        0x6
        0x7
        0x8
    .end array-data
.end method

.method public constructor <init>(Landroid/content/Context;I)V
    .locals 7
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "resId"    # I

    .prologue
    .line 114
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 115
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    invoke-virtual {v6, p2}, Landroid/content/res/Resources;->openRawResource(I)Ljava/io/InputStream;

    move-result-object v2

    .line 118
    .local v2, "i":Ljava/io/InputStream;
    :try_start_0
    invoke-virtual {v2}, Ljava/io/InputStream;->available()I

    move-result v3

    .line 119
    .local v3, "length":I
    new-array v0, v3, [B

    .line 120
    .local v0, "b":[B
    const/4 v6, 0x0

    invoke-virtual {v2, v0, v6, v3}, Ljava/io/InputStream;->read([BII)I

    .line 121
    new-instance v5, Ljava/lang/String;

    invoke-static {}, Ljava/nio/charset/Charset;->defaultCharset()Ljava/nio/charset/Charset;

    move-result-object v6

    invoke-direct {v5, v0, v6}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 122
    .local v5, "s":Ljava/lang/String;
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4, v5}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 123
    .local v4, "obj":Lorg/json/JSONObject;
    iput-object v4, p0, Lcom/mediatek/ngin3d/animation/KeyframeDataLoader;->mProject:Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 129
    invoke-static {v2}, Lcom/mediatek/ngin3d/Utils;->closeQuietly(Ljava/io/Closeable;)V

    .line 131
    return-void

    .line 124
    .end local v0    # "b":[B
    .end local v3    # "length":I
    .end local v4    # "obj":Lorg/json/JSONObject;
    .end local v5    # "s":Ljava/lang/String;
    :catch_0
    move-exception v1

    .line 125
    .local v1, "e":Ljava/io/IOException;
    :try_start_1
    new-instance v6, Lcom/mediatek/ngin3d/utils/Ngin3dException;

    invoke-direct {v6, v1}, Lcom/mediatek/ngin3d/utils/Ngin3dException;-><init>(Ljava/lang/Throwable;)V

    throw v6
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 128
    .end local v1    # "e":Ljava/io/IOException;
    :catchall_0
    move-exception v6

    .line 129
    invoke-static {v2}, Lcom/mediatek/ngin3d/Utils;->closeQuietly(Ljava/io/Closeable;)V

    .line 130
    throw v6

    .line 126
    :catch_1
    move-exception v1

    .line 127
    .local v1, "e":Lorg/json/JSONException;
    :try_start_2
    new-instance v6, Lcom/mediatek/ngin3d/utils/Ngin3dException;

    invoke-direct {v6, v1}, Lcom/mediatek/ngin3d/utils/Ngin3dException;-><init>(Ljava/lang/Throwable;)V

    throw v6
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 7
    .param p1, "file"    # Ljava/lang/String;

    .prologue
    .line 133
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 137
    :try_start_0
    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, p1}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    .line 143
    .local v2, "i":Ljava/io/InputStream;
    :try_start_1
    invoke-virtual {v2}, Ljava/io/InputStream;->available()I

    move-result v3

    .line 144
    .local v3, "length":I
    new-array v0, v3, [B

    .line 145
    .local v0, "b":[B
    const/4 v6, 0x0

    invoke-virtual {v2, v0, v6, v3}, Ljava/io/InputStream;->read([BII)I

    .line 146
    new-instance v5, Ljava/lang/String;

    invoke-static {}, Ljava/nio/charset/Charset;->defaultCharset()Ljava/nio/charset/Charset;

    move-result-object v6

    invoke-direct {v5, v0, v6}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 147
    .local v5, "s":Ljava/lang/String;
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4, v5}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 148
    .local v4, "obj":Lorg/json/JSONObject;
    iput-object v4, p0, Lcom/mediatek/ngin3d/animation/KeyframeDataLoader;->mProject:Lorg/json/JSONObject;
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_2
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 154
    invoke-static {v2}, Lcom/mediatek/ngin3d/Utils;->closeQuietly(Ljava/io/Closeable;)V

    .line 156
    return-void

    .line 138
    .end local v0    # "b":[B
    .end local v2    # "i":Ljava/io/InputStream;
    .end local v3    # "length":I
    .end local v4    # "obj":Lorg/json/JSONObject;
    .end local v5    # "s":Ljava/lang/String;
    :catch_0
    move-exception v1

    .line 139
    .local v1, "e":Ljava/io/FileNotFoundException;
    new-instance v6, Lcom/mediatek/ngin3d/utils/Ngin3dException;

    invoke-direct {v6, v1}, Lcom/mediatek/ngin3d/utils/Ngin3dException;-><init>(Ljava/lang/Throwable;)V

    throw v6

    .line 149
    .end local v1    # "e":Ljava/io/FileNotFoundException;
    .restart local v2    # "i":Ljava/io/InputStream;
    :catch_1
    move-exception v1

    .line 150
    .local v1, "e":Ljava/io/IOException;
    :try_start_2
    new-instance v6, Lcom/mediatek/ngin3d/utils/Ngin3dException;

    invoke-direct {v6, v1}, Lcom/mediatek/ngin3d/utils/Ngin3dException;-><init>(Ljava/lang/Throwable;)V

    throw v6
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 153
    .end local v1    # "e":Ljava/io/IOException;
    :catchall_0
    move-exception v6

    .line 154
    invoke-static {v2}, Lcom/mediatek/ngin3d/Utils;->closeQuietly(Ljava/io/Closeable;)V

    .line 155
    throw v6

    .line 151
    :catch_2
    move-exception v1

    .line 152
    .local v1, "e":Lorg/json/JSONException;
    :try_start_3
    new-instance v6, Lcom/mediatek/ngin3d/utils/Ngin3dException;

    invoke-direct {v6, v1}, Lcom/mediatek/ngin3d/utils/Ngin3dException;-><init>(Ljava/lang/Throwable;)V

    throw v6
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0
.end method

.method private fillJsonToArray([ILorg/json/JSONArray;I)V
    .locals 3
    .param p1, "dest"    # [I
    .param p2, "src"    # Lorg/json/JSONArray;
    .param p3, "size"    # I

    .prologue
    .line 245
    if-nez p2, :cond_1

    .line 246
    const-string v1, "KeyframeDataLoader"

    const-string v2, "Null src is specified"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 252
    :cond_0
    return-void

    .line 249
    :cond_1
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    if-ge v0, p3, :cond_0

    .line 250
    invoke-virtual {p2, v0}, Lorg/json/JSONArray;->optInt(I)I

    move-result v1

    aput v1, p1, v0

    .line 249
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method private fillJsonToFloatArray([FLorg/json/JSONArray;I)V
    .locals 4
    .param p1, "dest"    # [F
    .param p2, "src"    # Lorg/json/JSONArray;
    .param p3, "size"    # I

    .prologue
    .line 235
    if-nez p2, :cond_1

    .line 236
    const-string v1, "KeyframeDataLoader"

    const-string v2, "Null src is specified"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 242
    :cond_0
    return-void

    .line 239
    :cond_1
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    if-ge v0, p3, :cond_0

    .line 240
    invoke-virtual {p2, v0}, Lorg/json/JSONArray;->optDouble(I)D

    move-result-wide v2

    double-to-float v1, v2

    aput v1, p1, v0

    .line 239
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method private fillJsonToStringArray([Ljava/lang/String;Lorg/json/JSONArray;I)V
    .locals 3
    .param p1, "dest"    # [Ljava/lang/String;
    .param p2, "src"    # Lorg/json/JSONArray;
    .param p3, "size"    # I

    .prologue
    .line 225
    if-nez p2, :cond_1

    .line 226
    const-string v1, "KeyframeDataLoader"

    const-string v2, "Null src is specified"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 232
    :cond_0
    return-void

    .line 229
    :cond_1
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    if-ge v0, p3, :cond_0

    .line 230
    invoke-virtual {p2, v0}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v1

    aput-object v1, p1, v0

    .line 229
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method private getAnimationString(I)Ljava/lang/String;
    .locals 1
    .param p1, "animationType"    # I

    .prologue
    .line 194
    packed-switch p1, :pswitch_data_0

    .line 220
    const/4 v0, 0x0

    :goto_0
    return-object v0

    .line 196
    :pswitch_0
    const-string v0, "Position"

    goto :goto_0

    .line 199
    :pswitch_1
    const-string v0, "Orientation"

    goto :goto_0

    .line 202
    :pswitch_2
    const-string v0, "Scale"

    goto :goto_0

    .line 205
    :pswitch_3
    const-string v0, "Opacity"

    goto :goto_0

    .line 208
    :pswitch_4
    const-string v0, "XRotation"

    goto :goto_0

    .line 211
    :pswitch_5
    const-string v0, "YRotation"

    goto :goto_0

    .line 214
    :pswitch_6
    const-string v0, "ZRotation"

    goto :goto_0

    .line 217
    :pswitch_7
    const-string v0, "AnchorPoint"

    goto :goto_0

    .line 194
    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_3
        :pswitch_4
        :pswitch_5
        :pswitch_6
        :pswitch_7
    .end packed-switch
.end method

.method private getKeyframeData(Lorg/json/JSONObject;I)Lcom/mediatek/ngin3d/animation/KeyframeData;
    .locals 28
    .param p1, "layer"    # Lorg/json/JSONObject;
    .param p2, "sampleType"    # I

    .prologue
    .line 286
    move-object/from16 v0, p0

    move/from16 v1, p2

    invoke-direct {v0, v1}, Lcom/mediatek/ngin3d/animation/KeyframeDataLoader;->getAnimationString(I)Ljava/lang/String;

    move-result-object v15

    .line 287
    .local v15, "type":Ljava/lang/String;
    if-eqz v15, :cond_0

    if-nez p1, :cond_1

    .line 288
    :cond_0
    const/16 v24, 0x0

    .line 417
    :goto_0
    return-object v24

    .line 294
    :cond_1
    const-string v24, "CompDur"

    move-object/from16 v0, p1

    move-object/from16 v1, v24

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v24

    const-wide v26, 0x408f400000000000L    # 1000.0

    mul-double v24, v24, v26

    move-wide/from16 v0, v24

    double-to-int v8, v0

    .line 295
    .local v8, "duration":I
    const-string v24, "CompIn"

    move-object/from16 v0, p1

    move-object/from16 v1, v24

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v24

    const-wide v26, 0x408f400000000000L    # 1000.0

    mul-double v24, v24, v26

    move-wide/from16 v0, v24

    double-to-int v7, v0

    .line 296
    .local v7, "delay":I
    const-string v24, "Normalization"

    move-object/from16 v0, p1

    move-object/from16 v1, v24

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v11

    .line 298
    .local v11, "normalized":Z
    move-object/from16 v0, p1

    invoke-virtual {v0, v15}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v5

    .line 301
    .local v5, "anim":Lorg/json/JSONObject;
    if-nez v5, :cond_2

    .line 302
    const-string v24, "KeyframeDataLoader"

    const-string v25, "no Anime type %s , return null animation"

    const/16 v26, 0x1

    move/from16 v0, v26

    new-array v0, v0, [Ljava/lang/Object;

    move-object/from16 v26, v0

    const/16 v27, 0x0

    aput-object v15, v26, v27

    invoke-static/range {v25 .. v26}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v25

    invoke-static/range {v24 .. v25}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 303
    const/16 v24, 0x0

    goto :goto_0

    .line 305
    :cond_2
    new-instance v13, Lcom/mediatek/ngin3d/animation/Samples;

    move/from16 v0, p2

    invoke-direct {v13, v0}, Lcom/mediatek/ngin3d/animation/Samples;-><init>(I)V

    .line 308
    .local v13, "samples":Lcom/mediatek/ngin3d/animation/Samples;
    const-string v24, "Type"

    move-object/from16 v0, v24

    invoke-virtual {v5, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v10

    .line 309
    .local v10, "keyFrames":Lorg/json/JSONArray;
    if-nez v10, :cond_6

    .line 310
    const/16 v24, 0x4

    move/from16 v0, p2

    move/from16 v1, v24

    if-ne v0, v1, :cond_3

    .line 311
    const/16 v24, 0x1

    move/from16 v0, v24

    new-array v4, v0, [F

    .line 312
    .local v4, "alpha":[F
    const/16 v24, 0x0

    const-string v25, "Val"

    move-object/from16 v0, v25

    invoke-virtual {v5, v0}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v26

    move-wide/from16 v0, v26

    double-to-float v0, v0

    move/from16 v25, v0

    aput v25, v4, v24

    .line 313
    const-string v24, "v"

    move-object/from16 v0, v24

    invoke-virtual {v13, v0, v4}, Lcom/mediatek/ngin3d/animation/Samples;->add(Ljava/lang/String;[F)Lcom/mediatek/ngin3d/animation/Samples;

    .line 314
    new-instance v24, Lcom/mediatek/ngin3d/animation/KeyframeData;

    const/16 v25, 0x0

    const/16 v26, 0x0

    move-object/from16 v0, v24

    move/from16 v1, v25

    move/from16 v2, v26

    invoke-direct {v0, v1, v2, v13}, Lcom/mediatek/ngin3d/animation/KeyframeData;-><init>(IILcom/mediatek/ngin3d/animation/Samples;)V

    goto/16 :goto_0

    .line 315
    .end local v4    # "alpha":[F
    :cond_3
    const/16 v24, 0x5

    move/from16 v0, p2

    move/from16 v1, v24

    if-eq v0, v1, :cond_4

    const/16 v24, 0x6

    move/from16 v0, p2

    move/from16 v1, v24

    if-eq v0, v1, :cond_4

    .line 316
    const/16 v24, 0x7

    move/from16 v0, p2

    move/from16 v1, v24

    if-ne v0, v1, :cond_5

    .line 317
    :cond_4
    const/16 v24, 0x0

    goto/16 :goto_0

    .line 319
    :cond_5
    const/16 v24, 0x1

    move/from16 v0, v24

    new-array v0, v0, [F

    move-object/from16 v17, v0

    .line 320
    .local v17, "x":[F
    const/16 v24, 0x1

    move/from16 v0, v24

    new-array v0, v0, [F

    move-object/from16 v19, v0

    .line 321
    .local v19, "y":[F
    const/16 v24, 0x1

    move/from16 v0, v24

    new-array v0, v0, [F

    move-object/from16 v21, v0

    .line 322
    .local v21, "z":[F
    const/16 v24, 0x0

    const-string v25, "X"

    move-object/from16 v0, v25

    invoke-virtual {v5, v0}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v26

    move-wide/from16 v0, v26

    double-to-float v0, v0

    move/from16 v25, v0

    aput v25, v17, v24

    .line 323
    const/16 v24, 0x0

    const-string v25, "Y"

    move-object/from16 v0, v25

    invoke-virtual {v5, v0}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v26

    move-wide/from16 v0, v26

    double-to-float v0, v0

    move/from16 v25, v0

    aput v25, v19, v24

    .line 324
    const/16 v24, 0x0

    const-string v25, "Z"

    move-object/from16 v0, v25

    invoke-virtual {v5, v0}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v26

    move-wide/from16 v0, v26

    double-to-float v0, v0

    move/from16 v25, v0

    aput v25, v21, v24

    .line 325
    const-string v24, "x"

    move-object/from16 v0, v24

    move-object/from16 v1, v17

    invoke-virtual {v13, v0, v1}, Lcom/mediatek/ngin3d/animation/Samples;->add(Ljava/lang/String;[F)Lcom/mediatek/ngin3d/animation/Samples;

    .line 326
    const-string v24, "y"

    move-object/from16 v0, v24

    move-object/from16 v1, v19

    invoke-virtual {v13, v0, v1}, Lcom/mediatek/ngin3d/animation/Samples;->add(Ljava/lang/String;[F)Lcom/mediatek/ngin3d/animation/Samples;

    .line 327
    const-string v24, "z"

    move-object/from16 v0, v24

    move-object/from16 v1, v21

    invoke-virtual {v13, v0, v1}, Lcom/mediatek/ngin3d/animation/Samples;->add(Ljava/lang/String;[F)Lcom/mediatek/ngin3d/animation/Samples;

    .line 328
    new-instance v24, Lcom/mediatek/ngin3d/animation/KeyframeData;

    const/16 v25, 0x0

    const/16 v26, 0x0

    move-object/from16 v0, v24

    move/from16 v1, v25

    move/from16 v2, v26

    invoke-direct {v0, v1, v2, v13, v11}, Lcom/mediatek/ngin3d/animation/KeyframeData;-><init>(IILcom/mediatek/ngin3d/animation/Samples;Z)V

    goto/16 :goto_0

    .line 331
    .end local v17    # "x":[F
    .end local v19    # "y":[F
    .end local v21    # "z":[F
    :cond_6
    invoke-virtual {v10}, Lorg/json/JSONArray;->length()I

    move-result v9

    .line 333
    .local v9, "frameSize":I
    new-array v6, v9, [I

    .line 334
    .local v6, "curveType":[I
    new-array v14, v9, [F

    .line 335
    .local v14, "time":[F
    move-object/from16 v0, p0

    invoke-direct {v0, v6, v10, v9}, Lcom/mediatek/ngin3d/animation/KeyframeDataLoader;->fillJsonToArray([ILorg/json/JSONArray;I)V

    .line 336
    const-string v24, "Time"

    move-object/from16 v0, v24

    invoke-virtual {v5, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v24

    move-object/from16 v0, p0

    move-object/from16 v1, v24

    invoke-direct {v0, v14, v1, v9}, Lcom/mediatek/ngin3d/animation/KeyframeDataLoader;->fillJsonToFloatArray([FLorg/json/JSONArray;I)V

    .line 338
    const-string v24, "type"

    move-object/from16 v0, v24

    invoke-virtual {v13, v0, v6}, Lcom/mediatek/ngin3d/animation/Samples;->add(Ljava/lang/String;[I)Lcom/mediatek/ngin3d/animation/Samples;

    move-result-object v24

    const-string v25, "time"

    move-object/from16 v0, v24

    move-object/from16 v1, v25

    invoke-virtual {v0, v1, v14}, Lcom/mediatek/ngin3d/animation/Samples;->add(Ljava/lang/String;[F)Lcom/mediatek/ngin3d/animation/Samples;

    .line 341
    const/16 v24, 0x4

    move/from16 v0, p2

    move/from16 v1, v24

    if-ne v0, v1, :cond_7

    .line 343
    const/16 v24, 0x3

    move/from16 v0, v24

    filled-new-array {v0, v9}, [I

    move-result-object v24

    sget-object v25, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    move-object/from16 v0, v25

    move-object/from16 v1, v24

    invoke-static {v0, v1}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, [[F

    .line 344
    .local v12, "pValues":[[F
    const/16 v24, 0x0

    aget-object v24, v12, v24

    const-string v25, "Val"

    move-object/from16 v0, v25

    invoke-virtual {v5, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v25

    move-object/from16 v0, p0

    move-object/from16 v1, v24

    move-object/from16 v2, v25

    invoke-direct {v0, v1, v2, v9}, Lcom/mediatek/ngin3d/animation/KeyframeDataLoader;->fillJsonToFloatArray([FLorg/json/JSONArray;I)V

    .line 345
    const/16 v24, 0x1

    aget-object v24, v12, v24

    const-string v25, "InTanX"

    move-object/from16 v0, v25

    invoke-virtual {v5, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v25

    move-object/from16 v0, p0

    move-object/from16 v1, v24

    move-object/from16 v2, v25

    invoke-direct {v0, v1, v2, v9}, Lcom/mediatek/ngin3d/animation/KeyframeDataLoader;->fillJsonToFloatArray([FLorg/json/JSONArray;I)V

    .line 346
    const/16 v24, 0x2

    aget-object v24, v12, v24

    const-string v25, "OutTanX"

    move-object/from16 v0, v25

    invoke-virtual {v5, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v25

    move-object/from16 v0, p0

    move-object/from16 v1, v24

    move-object/from16 v2, v25

    invoke-direct {v0, v1, v2, v9}, Lcom/mediatek/ngin3d/animation/KeyframeDataLoader;->fillJsonToFloatArray([FLorg/json/JSONArray;I)V

    .line 348
    const-string v24, "v"

    const/16 v25, 0x0

    aget-object v25, v12, v25

    move-object/from16 v0, v24

    move-object/from16 v1, v25

    invoke-virtual {v13, v0, v1}, Lcom/mediatek/ngin3d/animation/Samples;->add(Ljava/lang/String;[F)Lcom/mediatek/ngin3d/animation/Samples;

    move-result-object v24

    .line 349
    const-string v25, "itx"

    const/16 v26, 0x1

    aget-object v26, v12, v26

    invoke-virtual/range {v24 .. v26}, Lcom/mediatek/ngin3d/animation/Samples;->add(Ljava/lang/String;[F)Lcom/mediatek/ngin3d/animation/Samples;

    move-result-object v24

    .line 350
    const-string v25, "otx"

    const/16 v26, 0x2

    aget-object v26, v12, v26

    invoke-virtual/range {v24 .. v26}, Lcom/mediatek/ngin3d/animation/Samples;->add(Ljava/lang/String;[F)Lcom/mediatek/ngin3d/animation/Samples;

    .line 417
    .end local v12    # "pValues":[[F
    :goto_1
    new-instance v24, Lcom/mediatek/ngin3d/animation/KeyframeData;

    move-object/from16 v0, v24

    invoke-direct {v0, v8, v7, v13, v11}, Lcom/mediatek/ngin3d/animation/KeyframeData;-><init>(IILcom/mediatek/ngin3d/animation/Samples;Z)V

    goto/16 :goto_0

    .line 351
    :cond_7
    const/16 v24, 0x5

    move/from16 v0, p2

    move/from16 v1, v24

    if-ne v0, v1, :cond_8

    .line 352
    new-array v0, v9, [F

    move-object/from16 v23, v0

    .line 353
    .local v23, "zeroArray":[F
    const/16 v24, 0x3

    move/from16 v0, v24

    filled-new-array {v0, v9}, [I

    move-result-object v24

    sget-object v25, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    move-object/from16 v0, v25

    move-object/from16 v1, v24

    invoke-static {v0, v1}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v18

    check-cast v18, [[F

    .line 354
    .local v18, "xValues":[[F
    const/16 v24, 0x0

    aget-object v24, v18, v24

    const-string v25, "Val"

    move-object/from16 v0, v25

    invoke-virtual {v5, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v25

    move-object/from16 v0, p0

    move-object/from16 v1, v24

    move-object/from16 v2, v25

    invoke-direct {v0, v1, v2, v9}, Lcom/mediatek/ngin3d/animation/KeyframeDataLoader;->fillJsonToFloatArray([FLorg/json/JSONArray;I)V

    .line 355
    const/16 v24, 0x1

    aget-object v24, v18, v24

    const-string v25, "InTanX"

    move-object/from16 v0, v25

    invoke-virtual {v5, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v25

    move-object/from16 v0, p0

    move-object/from16 v1, v24

    move-object/from16 v2, v25

    invoke-direct {v0, v1, v2, v9}, Lcom/mediatek/ngin3d/animation/KeyframeDataLoader;->fillJsonToFloatArray([FLorg/json/JSONArray;I)V

    .line 356
    const/16 v24, 0x2

    aget-object v24, v18, v24

    const-string v25, "OutTanX"

    move-object/from16 v0, v25

    invoke-virtual {v5, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v25

    move-object/from16 v0, p0

    move-object/from16 v1, v24

    move-object/from16 v2, v25

    invoke-direct {v0, v1, v2, v9}, Lcom/mediatek/ngin3d/animation/KeyframeDataLoader;->fillJsonToFloatArray([FLorg/json/JSONArray;I)V

    .line 357
    const-string v24, "x"

    const/16 v25, 0x0

    aget-object v25, v18, v25

    move-object/from16 v0, v24

    move-object/from16 v1, v25

    invoke-virtual {v13, v0, v1}, Lcom/mediatek/ngin3d/animation/Samples;->add(Ljava/lang/String;[F)Lcom/mediatek/ngin3d/animation/Samples;

    move-result-object v24

    .line 358
    const-string v25, "itx"

    const/16 v26, 0x1

    aget-object v26, v18, v26

    invoke-virtual/range {v24 .. v26}, Lcom/mediatek/ngin3d/animation/Samples;->add(Ljava/lang/String;[F)Lcom/mediatek/ngin3d/animation/Samples;

    move-result-object v24

    .line 359
    const-string v25, "otx"

    const/16 v26, 0x2

    aget-object v26, v18, v26

    invoke-virtual/range {v24 .. v26}, Lcom/mediatek/ngin3d/animation/Samples;->add(Ljava/lang/String;[F)Lcom/mediatek/ngin3d/animation/Samples;

    move-result-object v24

    .line 360
    const-string v25, "y"

    move-object/from16 v0, v24

    move-object/from16 v1, v25

    move-object/from16 v2, v23

    invoke-virtual {v0, v1, v2}, Lcom/mediatek/ngin3d/animation/Samples;->add(Ljava/lang/String;[F)Lcom/mediatek/ngin3d/animation/Samples;

    move-result-object v24

    .line 361
    const-string v25, "ity"

    move-object/from16 v0, v24

    move-object/from16 v1, v25

    move-object/from16 v2, v23

    invoke-virtual {v0, v1, v2}, Lcom/mediatek/ngin3d/animation/Samples;->add(Ljava/lang/String;[F)Lcom/mediatek/ngin3d/animation/Samples;

    move-result-object v24

    .line 362
    const-string v25, "oty"

    move-object/from16 v0, v24

    move-object/from16 v1, v25

    move-object/from16 v2, v23

    invoke-virtual {v0, v1, v2}, Lcom/mediatek/ngin3d/animation/Samples;->add(Ljava/lang/String;[F)Lcom/mediatek/ngin3d/animation/Samples;

    move-result-object v24

    .line 363
    const-string v25, "z"

    move-object/from16 v0, v24

    move-object/from16 v1, v25

    move-object/from16 v2, v23

    invoke-virtual {v0, v1, v2}, Lcom/mediatek/ngin3d/animation/Samples;->add(Ljava/lang/String;[F)Lcom/mediatek/ngin3d/animation/Samples;

    move-result-object v24

    .line 364
    const-string v25, "itz"

    move-object/from16 v0, v24

    move-object/from16 v1, v25

    move-object/from16 v2, v23

    invoke-virtual {v0, v1, v2}, Lcom/mediatek/ngin3d/animation/Samples;->add(Ljava/lang/String;[F)Lcom/mediatek/ngin3d/animation/Samples;

    move-result-object v24

    .line 365
    const-string v25, "otz"

    move-object/from16 v0, v24

    move-object/from16 v1, v25

    move-object/from16 v2, v23

    invoke-virtual {v0, v1, v2}, Lcom/mediatek/ngin3d/animation/Samples;->add(Ljava/lang/String;[F)Lcom/mediatek/ngin3d/animation/Samples;

    goto/16 :goto_1

    .line 366
    .end local v18    # "xValues":[[F
    .end local v23    # "zeroArray":[F
    :cond_8
    const/16 v24, 0x6

    move/from16 v0, p2

    move/from16 v1, v24

    if-ne v0, v1, :cond_9

    .line 367
    new-array v0, v9, [F

    move-object/from16 v23, v0

    .line 368
    .restart local v23    # "zeroArray":[F
    const/16 v24, 0x3

    move/from16 v0, v24

    filled-new-array {v0, v9}, [I

    move-result-object v24

    sget-object v25, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    move-object/from16 v0, v25

    move-object/from16 v1, v24

    invoke-static {v0, v1}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v20

    check-cast v20, [[F

    .line 369
    .local v20, "yValues":[[F
    const/16 v24, 0x0

    aget-object v24, v20, v24

    const-string v25, "Val"

    move-object/from16 v0, v25

    invoke-virtual {v5, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v25

    move-object/from16 v0, p0

    move-object/from16 v1, v24

    move-object/from16 v2, v25

    invoke-direct {v0, v1, v2, v9}, Lcom/mediatek/ngin3d/animation/KeyframeDataLoader;->fillJsonToFloatArray([FLorg/json/JSONArray;I)V

    .line 370
    const/16 v24, 0x1

    aget-object v24, v20, v24

    const-string v25, "InTanX"

    move-object/from16 v0, v25

    invoke-virtual {v5, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v25

    move-object/from16 v0, p0

    move-object/from16 v1, v24

    move-object/from16 v2, v25

    invoke-direct {v0, v1, v2, v9}, Lcom/mediatek/ngin3d/animation/KeyframeDataLoader;->fillJsonToFloatArray([FLorg/json/JSONArray;I)V

    .line 371
    const/16 v24, 0x2

    aget-object v24, v20, v24

    const-string v25, "OutTanX"

    move-object/from16 v0, v25

    invoke-virtual {v5, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v25

    move-object/from16 v0, p0

    move-object/from16 v1, v24

    move-object/from16 v2, v25

    invoke-direct {v0, v1, v2, v9}, Lcom/mediatek/ngin3d/animation/KeyframeDataLoader;->fillJsonToFloatArray([FLorg/json/JSONArray;I)V

    .line 372
    const-string v24, "x"

    move-object/from16 v0, v24

    move-object/from16 v1, v23

    invoke-virtual {v13, v0, v1}, Lcom/mediatek/ngin3d/animation/Samples;->add(Ljava/lang/String;[F)Lcom/mediatek/ngin3d/animation/Samples;

    move-result-object v24

    .line 373
    const-string v25, "itx"

    move-object/from16 v0, v24

    move-object/from16 v1, v25

    move-object/from16 v2, v23

    invoke-virtual {v0, v1, v2}, Lcom/mediatek/ngin3d/animation/Samples;->add(Ljava/lang/String;[F)Lcom/mediatek/ngin3d/animation/Samples;

    move-result-object v24

    .line 374
    const-string v25, "otx"

    move-object/from16 v0, v24

    move-object/from16 v1, v25

    move-object/from16 v2, v23

    invoke-virtual {v0, v1, v2}, Lcom/mediatek/ngin3d/animation/Samples;->add(Ljava/lang/String;[F)Lcom/mediatek/ngin3d/animation/Samples;

    move-result-object v24

    .line 375
    const-string v25, "y"

    const/16 v26, 0x0

    aget-object v26, v20, v26

    invoke-virtual/range {v24 .. v26}, Lcom/mediatek/ngin3d/animation/Samples;->add(Ljava/lang/String;[F)Lcom/mediatek/ngin3d/animation/Samples;

    move-result-object v24

    .line 376
    const-string v25, "ity"

    const/16 v26, 0x1

    aget-object v26, v20, v26

    invoke-virtual/range {v24 .. v26}, Lcom/mediatek/ngin3d/animation/Samples;->add(Ljava/lang/String;[F)Lcom/mediatek/ngin3d/animation/Samples;

    move-result-object v24

    .line 377
    const-string v25, "oty"

    const/16 v26, 0x2

    aget-object v26, v20, v26

    invoke-virtual/range {v24 .. v26}, Lcom/mediatek/ngin3d/animation/Samples;->add(Ljava/lang/String;[F)Lcom/mediatek/ngin3d/animation/Samples;

    move-result-object v24

    .line 378
    const-string v25, "z"

    move-object/from16 v0, v24

    move-object/from16 v1, v25

    move-object/from16 v2, v23

    invoke-virtual {v0, v1, v2}, Lcom/mediatek/ngin3d/animation/Samples;->add(Ljava/lang/String;[F)Lcom/mediatek/ngin3d/animation/Samples;

    move-result-object v24

    .line 379
    const-string v25, "itz"

    move-object/from16 v0, v24

    move-object/from16 v1, v25

    move-object/from16 v2, v23

    invoke-virtual {v0, v1, v2}, Lcom/mediatek/ngin3d/animation/Samples;->add(Ljava/lang/String;[F)Lcom/mediatek/ngin3d/animation/Samples;

    move-result-object v24

    .line 380
    const-string v25, "otz"

    move-object/from16 v0, v24

    move-object/from16 v1, v25

    move-object/from16 v2, v23

    invoke-virtual {v0, v1, v2}, Lcom/mediatek/ngin3d/animation/Samples;->add(Ljava/lang/String;[F)Lcom/mediatek/ngin3d/animation/Samples;

    goto/16 :goto_1

    .line 381
    .end local v20    # "yValues":[[F
    .end local v23    # "zeroArray":[F
    :cond_9
    const/16 v24, 0x7

    move/from16 v0, p2

    move/from16 v1, v24

    if-ne v0, v1, :cond_a

    .line 382
    new-array v0, v9, [F

    move-object/from16 v23, v0

    .line 383
    .restart local v23    # "zeroArray":[F
    const/16 v24, 0x3

    move/from16 v0, v24

    filled-new-array {v0, v9}, [I

    move-result-object v24

    sget-object v25, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    move-object/from16 v0, v25

    move-object/from16 v1, v24

    invoke-static {v0, v1}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v22

    check-cast v22, [[F

    .line 384
    .local v22, "zValues":[[F
    const/16 v24, 0x0

    aget-object v24, v22, v24

    const-string v25, "Val"

    move-object/from16 v0, v25

    invoke-virtual {v5, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v25

    move-object/from16 v0, p0

    move-object/from16 v1, v24

    move-object/from16 v2, v25

    invoke-direct {v0, v1, v2, v9}, Lcom/mediatek/ngin3d/animation/KeyframeDataLoader;->fillJsonToFloatArray([FLorg/json/JSONArray;I)V

    .line 385
    const/16 v24, 0x1

    aget-object v24, v22, v24

    const-string v25, "InTanX"

    move-object/from16 v0, v25

    invoke-virtual {v5, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v25

    move-object/from16 v0, p0

    move-object/from16 v1, v24

    move-object/from16 v2, v25

    invoke-direct {v0, v1, v2, v9}, Lcom/mediatek/ngin3d/animation/KeyframeDataLoader;->fillJsonToFloatArray([FLorg/json/JSONArray;I)V

    .line 386
    const/16 v24, 0x2

    aget-object v24, v22, v24

    const-string v25, "OutTanX"

    move-object/from16 v0, v25

    invoke-virtual {v5, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v25

    move-object/from16 v0, p0

    move-object/from16 v1, v24

    move-object/from16 v2, v25

    invoke-direct {v0, v1, v2, v9}, Lcom/mediatek/ngin3d/animation/KeyframeDataLoader;->fillJsonToFloatArray([FLorg/json/JSONArray;I)V

    .line 387
    const-string v24, "x"

    move-object/from16 v0, v24

    move-object/from16 v1, v23

    invoke-virtual {v13, v0, v1}, Lcom/mediatek/ngin3d/animation/Samples;->add(Ljava/lang/String;[F)Lcom/mediatek/ngin3d/animation/Samples;

    move-result-object v24

    .line 388
    const-string v25, "itx"

    move-object/from16 v0, v24

    move-object/from16 v1, v25

    move-object/from16 v2, v23

    invoke-virtual {v0, v1, v2}, Lcom/mediatek/ngin3d/animation/Samples;->add(Ljava/lang/String;[F)Lcom/mediatek/ngin3d/animation/Samples;

    move-result-object v24

    .line 389
    const-string v25, "otx"

    move-object/from16 v0, v24

    move-object/from16 v1, v25

    move-object/from16 v2, v23

    invoke-virtual {v0, v1, v2}, Lcom/mediatek/ngin3d/animation/Samples;->add(Ljava/lang/String;[F)Lcom/mediatek/ngin3d/animation/Samples;

    move-result-object v24

    .line 390
    const-string v25, "y"

    move-object/from16 v0, v24

    move-object/from16 v1, v25

    move-object/from16 v2, v23

    invoke-virtual {v0, v1, v2}, Lcom/mediatek/ngin3d/animation/Samples;->add(Ljava/lang/String;[F)Lcom/mediatek/ngin3d/animation/Samples;

    move-result-object v24

    .line 391
    const-string v25, "ity"

    move-object/from16 v0, v24

    move-object/from16 v1, v25

    move-object/from16 v2, v23

    invoke-virtual {v0, v1, v2}, Lcom/mediatek/ngin3d/animation/Samples;->add(Ljava/lang/String;[F)Lcom/mediatek/ngin3d/animation/Samples;

    move-result-object v24

    .line 392
    const-string v25, "oty"

    move-object/from16 v0, v24

    move-object/from16 v1, v25

    move-object/from16 v2, v23

    invoke-virtual {v0, v1, v2}, Lcom/mediatek/ngin3d/animation/Samples;->add(Ljava/lang/String;[F)Lcom/mediatek/ngin3d/animation/Samples;

    move-result-object v24

    .line 393
    const-string v25, "z"

    const/16 v26, 0x0

    aget-object v26, v22, v26

    invoke-virtual/range {v24 .. v26}, Lcom/mediatek/ngin3d/animation/Samples;->add(Ljava/lang/String;[F)Lcom/mediatek/ngin3d/animation/Samples;

    move-result-object v24

    .line 394
    const-string v25, "itz"

    const/16 v26, 0x1

    aget-object v26, v22, v26

    invoke-virtual/range {v24 .. v26}, Lcom/mediatek/ngin3d/animation/Samples;->add(Ljava/lang/String;[F)Lcom/mediatek/ngin3d/animation/Samples;

    move-result-object v24

    .line 395
    const-string v25, "otz"

    const/16 v26, 0x2

    aget-object v26, v22, v26

    invoke-virtual/range {v24 .. v26}, Lcom/mediatek/ngin3d/animation/Samples;->add(Ljava/lang/String;[F)Lcom/mediatek/ngin3d/animation/Samples;

    goto/16 :goto_1

    .line 397
    .end local v22    # "zValues":[[F
    .end local v23    # "zeroArray":[F
    :cond_a
    const/16 v24, 0x9

    move/from16 v0, v24

    filled-new-array {v0, v9}, [I

    move-result-object v24

    sget-object v25, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    move-object/from16 v0, v25

    move-object/from16 v1, v24

    invoke-static {v0, v1}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v16

    check-cast v16, [[F

    .line 398
    .local v16, "values":[[F
    const/16 v24, 0x0

    aget-object v24, v16, v24

    const-string v25, "X"

    move-object/from16 v0, v25

    invoke-virtual {v5, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v25

    move-object/from16 v0, p0

    move-object/from16 v1, v24

    move-object/from16 v2, v25

    invoke-direct {v0, v1, v2, v9}, Lcom/mediatek/ngin3d/animation/KeyframeDataLoader;->fillJsonToFloatArray([FLorg/json/JSONArray;I)V

    .line 399
    const/16 v24, 0x1

    aget-object v24, v16, v24

    const-string v25, "InTanX"

    move-object/from16 v0, v25

    invoke-virtual {v5, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v25

    move-object/from16 v0, p0

    move-object/from16 v1, v24

    move-object/from16 v2, v25

    invoke-direct {v0, v1, v2, v9}, Lcom/mediatek/ngin3d/animation/KeyframeDataLoader;->fillJsonToFloatArray([FLorg/json/JSONArray;I)V

    .line 400
    const/16 v24, 0x2

    aget-object v24, v16, v24

    const-string v25, "OutTanX"

    move-object/from16 v0, v25

    invoke-virtual {v5, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v25

    move-object/from16 v0, p0

    move-object/from16 v1, v24

    move-object/from16 v2, v25

    invoke-direct {v0, v1, v2, v9}, Lcom/mediatek/ngin3d/animation/KeyframeDataLoader;->fillJsonToFloatArray([FLorg/json/JSONArray;I)V

    .line 401
    const/16 v24, 0x3

    aget-object v24, v16, v24

    const-string v25, "Y"

    move-object/from16 v0, v25

    invoke-virtual {v5, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v25

    move-object/from16 v0, p0

    move-object/from16 v1, v24

    move-object/from16 v2, v25

    invoke-direct {v0, v1, v2, v9}, Lcom/mediatek/ngin3d/animation/KeyframeDataLoader;->fillJsonToFloatArray([FLorg/json/JSONArray;I)V

    .line 402
    const/16 v24, 0x4

    aget-object v24, v16, v24

    const-string v25, "InTanY"

    move-object/from16 v0, v25

    invoke-virtual {v5, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v25

    move-object/from16 v0, p0

    move-object/from16 v1, v24

    move-object/from16 v2, v25

    invoke-direct {v0, v1, v2, v9}, Lcom/mediatek/ngin3d/animation/KeyframeDataLoader;->fillJsonToFloatArray([FLorg/json/JSONArray;I)V

    .line 403
    const/16 v24, 0x5

    aget-object v24, v16, v24

    const-string v25, "OutTanY"

    move-object/from16 v0, v25

    invoke-virtual {v5, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v25

    move-object/from16 v0, p0

    move-object/from16 v1, v24

    move-object/from16 v2, v25

    invoke-direct {v0, v1, v2, v9}, Lcom/mediatek/ngin3d/animation/KeyframeDataLoader;->fillJsonToFloatArray([FLorg/json/JSONArray;I)V

    .line 404
    const/16 v24, 0x6

    aget-object v24, v16, v24

    const-string v25, "Z"

    move-object/from16 v0, v25

    invoke-virtual {v5, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v25

    move-object/from16 v0, p0

    move-object/from16 v1, v24

    move-object/from16 v2, v25

    invoke-direct {v0, v1, v2, v9}, Lcom/mediatek/ngin3d/animation/KeyframeDataLoader;->fillJsonToFloatArray([FLorg/json/JSONArray;I)V

    .line 405
    const/16 v24, 0x7

    aget-object v24, v16, v24

    const-string v25, "InTanZ"

    move-object/from16 v0, v25

    invoke-virtual {v5, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v25

    move-object/from16 v0, p0

    move-object/from16 v1, v24

    move-object/from16 v2, v25

    invoke-direct {v0, v1, v2, v9}, Lcom/mediatek/ngin3d/animation/KeyframeDataLoader;->fillJsonToFloatArray([FLorg/json/JSONArray;I)V

    .line 406
    const/16 v24, 0x8

    aget-object v24, v16, v24

    const-string v25, "OutTanZ"

    move-object/from16 v0, v25

    invoke-virtual {v5, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v25

    move-object/from16 v0, p0

    move-object/from16 v1, v24

    move-object/from16 v2, v25

    invoke-direct {v0, v1, v2, v9}, Lcom/mediatek/ngin3d/animation/KeyframeDataLoader;->fillJsonToFloatArray([FLorg/json/JSONArray;I)V

    .line 407
    const-string v24, "x"

    const/16 v25, 0x0

    aget-object v25, v16, v25

    move-object/from16 v0, v24

    move-object/from16 v1, v25

    invoke-virtual {v13, v0, v1}, Lcom/mediatek/ngin3d/animation/Samples;->add(Ljava/lang/String;[F)Lcom/mediatek/ngin3d/animation/Samples;

    move-result-object v24

    .line 408
    const-string v25, "itx"

    const/16 v26, 0x1

    aget-object v26, v16, v26

    invoke-virtual/range {v24 .. v26}, Lcom/mediatek/ngin3d/animation/Samples;->add(Ljava/lang/String;[F)Lcom/mediatek/ngin3d/animation/Samples;

    move-result-object v24

    .line 409
    const-string v25, "otx"

    const/16 v26, 0x2

    aget-object v26, v16, v26

    invoke-virtual/range {v24 .. v26}, Lcom/mediatek/ngin3d/animation/Samples;->add(Ljava/lang/String;[F)Lcom/mediatek/ngin3d/animation/Samples;

    move-result-object v24

    .line 410
    const-string v25, "y"

    const/16 v26, 0x3

    aget-object v26, v16, v26

    invoke-virtual/range {v24 .. v26}, Lcom/mediatek/ngin3d/animation/Samples;->add(Ljava/lang/String;[F)Lcom/mediatek/ngin3d/animation/Samples;

    move-result-object v24

    .line 411
    const-string v25, "ity"

    const/16 v26, 0x4

    aget-object v26, v16, v26

    invoke-virtual/range {v24 .. v26}, Lcom/mediatek/ngin3d/animation/Samples;->add(Ljava/lang/String;[F)Lcom/mediatek/ngin3d/animation/Samples;

    move-result-object v24

    .line 412
    const-string v25, "oty"

    const/16 v26, 0x5

    aget-object v26, v16, v26

    invoke-virtual/range {v24 .. v26}, Lcom/mediatek/ngin3d/animation/Samples;->add(Ljava/lang/String;[F)Lcom/mediatek/ngin3d/animation/Samples;

    move-result-object v24

    .line 413
    const-string v25, "z"

    const/16 v26, 0x6

    aget-object v26, v16, v26

    invoke-virtual/range {v24 .. v26}, Lcom/mediatek/ngin3d/animation/Samples;->add(Ljava/lang/String;[F)Lcom/mediatek/ngin3d/animation/Samples;

    move-result-object v24

    .line 414
    const-string v25, "itz"

    const/16 v26, 0x7

    aget-object v26, v16, v26

    invoke-virtual/range {v24 .. v26}, Lcom/mediatek/ngin3d/animation/Samples;->add(Ljava/lang/String;[F)Lcom/mediatek/ngin3d/animation/Samples;

    move-result-object v24

    .line 415
    const-string v25, "otz"

    const/16 v26, 0x8

    aget-object v26, v16, v26

    invoke-virtual/range {v24 .. v26}, Lcom/mediatek/ngin3d/animation/Samples;->add(Ljava/lang/String;[F)Lcom/mediatek/ngin3d/animation/Samples;

    goto/16 :goto_1
.end method

.method private getKeyframeVersion(Lorg/json/JSONObject;)I
    .locals 1
    .param p1, "layer"    # Lorg/json/JSONObject;

    .prologue
    .line 255
    const-string v0, "Version"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method private getMarkerData(Lorg/json/JSONObject;)Lcom/mediatek/ngin3d/animation/KeyframeData;
    .locals 9
    .param p1, "layer"    # Lorg/json/JSONObject;

    .prologue
    const/4 v6, 0x0

    const/4 v8, 0x1

    .line 267
    const-string v7, "Marker"

    invoke-virtual {p1, v7}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 268
    .local v0, "marker":Lorg/json/JSONObject;
    if-nez v0, :cond_1

    .line 282
    :cond_0
    :goto_0
    return-object v6

    .line 270
    :cond_1
    const-string v7, "Time"

    invoke-virtual {v0, v7}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v5

    .line 271
    .local v5, "time":Lorg/json/JSONArray;
    if-eqz v5, :cond_0

    .line 274
    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I

    move-result v1

    .line 275
    .local v1, "markerSize":I
    new-array v2, v1, [F

    .line 276
    .local v2, "pValues":[F
    new-array v3, v1, [Ljava/lang/String;

    .line 277
    .local v3, "sValues":[Ljava/lang/String;
    const-string v6, "Time"

    invoke-virtual {v0, v6}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v6

    invoke-direct {p0, v2, v6, v1}, Lcom/mediatek/ngin3d/animation/KeyframeDataLoader;->fillJsonToFloatArray([FLorg/json/JSONArray;I)V

    .line 278
    const-string v6, "Action"

    invoke-virtual {v0, v6}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v6

    invoke-direct {p0, v3, v6, v1}, Lcom/mediatek/ngin3d/animation/KeyframeDataLoader;->fillJsonToStringArray([Ljava/lang/String;Lorg/json/JSONArray;I)V

    .line 279
    new-instance v4, Lcom/mediatek/ngin3d/animation/Samples;

    const/16 v6, 0x9

    invoke-direct {v4, v6}, Lcom/mediatek/ngin3d/animation/Samples;-><init>(I)V

    .line 280
    .local v4, "samples":Lcom/mediatek/ngin3d/animation/Samples;
    const-string v6, "time"

    invoke-virtual {v4, v6, v2}, Lcom/mediatek/ngin3d/animation/Samples;->add(Ljava/lang/String;[F)Lcom/mediatek/ngin3d/animation/Samples;

    .line 281
    const-string v6, "action"

    invoke-virtual {v4, v6, v3}, Lcom/mediatek/ngin3d/animation/Samples;->add(Ljava/lang/String;[Ljava/lang/String;)Lcom/mediatek/ngin3d/animation/Samples;

    .line 282
    new-instance v6, Lcom/mediatek/ngin3d/animation/KeyframeData;

    invoke-direct {v6, v8, v8, v4}, Lcom/mediatek/ngin3d/animation/KeyframeData;-><init>(IILcom/mediatek/ngin3d/animation/Samples;)V

    goto :goto_0
.end method

.method private getTargetHeight(Lorg/json/JSONObject;)I
    .locals 1
    .param p1, "layer"    # Lorg/json/JSONObject;

    .prologue
    .line 263
    const-string v0, "LayHeight"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method private getTargetWidth(Lorg/json/JSONObject;)I
    .locals 1
    .param p1, "layer"    # Lorg/json/JSONObject;

    .prologue
    .line 259
    const-string v0, "LayWidth"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method private getValue(Lorg/json/JSONObject;Ljava/lang/String;)F
    .locals 4
    .param p1, "j"    # Lorg/json/JSONObject;
    .param p2, "item"    # Ljava/lang/String;

    .prologue
    .line 474
    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    .line 476
    .local v0, "v":Lorg/json/JSONArray;
    if-nez v0, :cond_0

    .line 477
    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v2

    double-to-float v1, v2

    .line 479
    :goto_0
    return v1

    :cond_0
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->optDouble(I)D

    move-result-wide v2

    double-to-float v1, v2

    goto :goto_0
.end method


# virtual methods
.method public getKeyframeData(Ljava/lang/String;I)Lcom/mediatek/ngin3d/animation/KeyframeData;
    .locals 6
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "animationType"    # I
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .prologue
    .line 429
    const-string v3, "KeyframeDataLoader"

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "GetAnimation(): "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 430
    invoke-virtual {p0, p1}, Lcom/mediatek/ngin3d/animation/KeyframeDataLoader;->getLayer(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 433
    .local v0, "layer":Lorg/json/JSONObject;
    const-string v3, "Parameters"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    .line 434
    .local v1, "para":Lorg/json/JSONObject;
    if-eqz v1, :cond_0

    .line 435
    const-string v3, "Transform"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    .line 436
    .local v2, "trans":Lorg/json/JSONObject;
    if-eqz v2, :cond_0

    .line 437
    const-string v3, "KeyframeDataLoader"

    const-string v4, "Transform object exists"

    invoke-static {v3, v4}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 438
    move-object v0, v2

    .line 442
    .end local v2    # "trans":Lorg/json/JSONObject;
    :cond_0
    invoke-direct {p0, v0, p2}, Lcom/mediatek/ngin3d/animation/KeyframeDataLoader;->getKeyframeData(Lorg/json/JSONObject;I)Lcom/mediatek/ngin3d/animation/KeyframeData;

    move-result-object v3

    return-object v3
.end method

.method public getKeyframeDataSet()Lcom/mediatek/ngin3d/animation/KeyframeDataSet;
    .locals 7

    .prologue
    .line 451
    const/4 v2, 0x0

    .line 452
    .local v2, "dataSet":Lcom/mediatek/ngin3d/animation/KeyframeDataSet;
    const/4 v4, 0x0

    invoke-virtual {p0, v4}, Lcom/mediatek/ngin3d/animation/KeyframeDataLoader;->getLayer(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 454
    .local v0, "actorObj":Lorg/json/JSONObject;
    sget-object v5, Lcom/mediatek/ngin3d/animation/KeyframeDataLoader;->ANIMATION_TYPES:[I

    array-length v6, v5

    const/4 v4, 0x0

    :goto_0
    if-lt v4, v6, :cond_1

    .line 464
    if-eqz v2, :cond_0

    .line 465
    invoke-direct {p0, v0}, Lcom/mediatek/ngin3d/animation/KeyframeDataLoader;->getKeyframeVersion(Lorg/json/JSONObject;)I

    move-result v4

    invoke-virtual {v2, v4}, Lcom/mediatek/ngin3d/animation/KeyframeDataSet;->setVersion(I)V

    .line 466
    invoke-direct {p0, v0}, Lcom/mediatek/ngin3d/animation/KeyframeDataLoader;->getTargetWidth(Lorg/json/JSONObject;)I

    move-result v4

    invoke-virtual {v2, v4}, Lcom/mediatek/ngin3d/animation/KeyframeDataSet;->setTargetWidth(I)V

    .line 467
    invoke-direct {p0, v0}, Lcom/mediatek/ngin3d/animation/KeyframeDataLoader;->getTargetHeight(Lorg/json/JSONObject;)I

    move-result v4

    invoke-virtual {v2, v4}, Lcom/mediatek/ngin3d/animation/KeyframeDataSet;->setTargetHeight(I)V

    .line 468
    invoke-direct {p0, v0}, Lcom/mediatek/ngin3d/animation/KeyframeDataLoader;->getMarkerData(Lorg/json/JSONObject;)Lcom/mediatek/ngin3d/animation/KeyframeData;

    move-result-object v4

    invoke-virtual {v2, v4}, Lcom/mediatek/ngin3d/animation/KeyframeDataSet;->setMarker(Lcom/mediatek/ngin3d/animation/KeyframeData;)V

    .line 470
    :cond_0
    return-object v2

    .line 454
    :cond_1
    aget v3, v5, v4

    .line 455
    .local v3, "type":I
    invoke-direct {p0, v0, v3}, Lcom/mediatek/ngin3d/animation/KeyframeDataLoader;->getKeyframeData(Lorg/json/JSONObject;I)Lcom/mediatek/ngin3d/animation/KeyframeData;

    move-result-object v1

    .line 456
    .local v1, "data":Lcom/mediatek/ngin3d/animation/KeyframeData;
    if-eqz v1, :cond_3

    .line 457
    if-nez v2, :cond_2

    .line 458
    new-instance v2, Lcom/mediatek/ngin3d/animation/KeyframeDataSet;

    .end local v2    # "dataSet":Lcom/mediatek/ngin3d/animation/KeyframeDataSet;
    invoke-direct {v2}, Lcom/mediatek/ngin3d/animation/KeyframeDataSet;-><init>()V

    .line 460
    .restart local v2    # "dataSet":Lcom/mediatek/ngin3d/animation/KeyframeDataSet;
    :cond_2
    invoke-virtual {v2, v1}, Lcom/mediatek/ngin3d/animation/KeyframeDataSet;->add(Lcom/mediatek/ngin3d/animation/KeyframeData;)V

    .line 454
    :cond_3
    add-int/lit8 v4, v4, 0x1

    goto :goto_0
.end method

.method public getLayer(Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 7
    .param p1, "objectName"    # Ljava/lang/String;

    .prologue
    .line 168
    iget-object v5, p0, Lcom/mediatek/ngin3d/animation/KeyframeDataLoader;->mProject:Lorg/json/JSONObject;

    const-string v6, "Layers"

    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    .line 169
    .local v1, "actorsArray":Lorg/json/JSONArray;
    if-nez v1, :cond_1

    .line 171
    iget-object v0, p0, Lcom/mediatek/ngin3d/animation/KeyframeDataLoader;->mProject:Lorg/json/JSONObject;

    .line 190
    :cond_0
    :goto_0
    return-object v0

    .line 173
    :cond_1
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v4

    .line 174
    .local v4, "size":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_1
    if-lt v2, v4, :cond_2

    .line 190
    const/4 v0, 0x0

    goto :goto_0

    .line 175
    :cond_2
    invoke-virtual {v1, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v0

    .line 176
    .local v0, "actorObj":Lorg/json/JSONObject;
    if-eqz v0, :cond_4

    .line 177
    if-nez p1, :cond_3

    .line 178
    const-string v5, "KeyframeDataLoader"

    const-string v6, "objectName is null, return first layer directly"

    invoke-static {v5, v6}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 181
    :cond_3
    const-string v5, "LayName"

    invoke-virtual {v0, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 182
    .local v3, "s":Ljava/lang/String;
    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_0

    .line 174
    .end local v3    # "s":Ljava/lang/String;
    :cond_4
    add-int/lit8 v2, v2, 0x1

    goto :goto_1
.end method
