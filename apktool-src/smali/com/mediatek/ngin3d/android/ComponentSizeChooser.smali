.class Lcom/mediatek/ngin3d/android/ComponentSizeChooser;
.super Lcom/mediatek/ngin3d/android/BaseConfigChooser;
.source "ComponentSizeChooser.java"


# instance fields
.field protected mAlphaSize:I

.field protected mBlueSize:I

.field protected mDepthSize:I

.field protected mGreenSize:I

.field protected mRedSize:I

.field protected mStencilSize:I

.field private final mValue:[I


# direct methods
.method public constructor <init>(IIIIII)V
    .locals 4
    .param p1, "redSize"    # I
    .param p2, "greenSize"    # I
    .param p3, "blueSize"    # I
    .param p4, "alphaSize"    # I
    .param p5, "depthSize"    # I
    .param p6, "stencilSize"    # I

    .prologue
    const/4 v3, 0x1

    .line 51
    const/16 v0, 0xd

    new-array v0, v0, [I

    const/4 v1, 0x0

    .line 52
    const/16 v2, 0x3024

    aput v2, v0, v1

    aput p1, v0, v3

    const/4 v1, 0x2

    .line 53
    const/16 v2, 0x3023

    aput v2, v0, v1

    const/4 v1, 0x3

    aput p2, v0, v1

    const/4 v1, 0x4

    .line 54
    const/16 v2, 0x3022

    aput v2, v0, v1

    const/4 v1, 0x5

    aput p3, v0, v1

    const/4 v1, 0x6

    .line 1
    const/16 v2, 0x3021

    aput v2, v0, v1

    const/4 v1, 0x7

    aput p4, v0, v1

    const/16 v1, 0x8

    .line 56
    const/16 v2, 0x3025

    aput v2, v0, v1

    const/16 v1, 0x9

    aput p5, v0, v1

    const/16 v1, 0xa

    .line 57
    const/16 v2, 0x3026

    aput v2, v0, v1

    const/16 v1, 0xb

    aput p6, v0, v1

    const/16 v1, 0xc

    .line 58
    const/16 v2, 0x3038

    aput v2, v0, v1

    invoke-direct {p0, v0}, Lcom/mediatek/ngin3d/android/BaseConfigChooser;-><init>([I)V

    .line 59
    new-array v0, v3, [I

    iput-object v0, p0, Lcom/mediatek/ngin3d/android/ComponentSizeChooser;->mValue:[I

    .line 60
    iput p1, p0, Lcom/mediatek/ngin3d/android/ComponentSizeChooser;->mRedSize:I

    .line 61
    iput p2, p0, Lcom/mediatek/ngin3d/android/ComponentSizeChooser;->mGreenSize:I

    .line 62
    iput p3, p0, Lcom/mediatek/ngin3d/android/ComponentSizeChooser;->mBlueSize:I

    .line 63
    iput p4, p0, Lcom/mediatek/ngin3d/android/ComponentSizeChooser;->mAlphaSize:I

    .line 64
    iput p5, p0, Lcom/mediatek/ngin3d/android/ComponentSizeChooser;->mDepthSize:I

    .line 65
    iput p6, p0, Lcom/mediatek/ngin3d/android/ComponentSizeChooser;->mStencilSize:I

    .line 66
    return-void
.end method

.method private findConfigAttrib(Ljavax/microedition/khronos/egl/EGL10;Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLConfig;II)I
    .locals 2
    .param p1, "egl"    # Ljavax/microedition/khronos/egl/EGL10;
    .param p2, "display"    # Ljavax/microedition/khronos/egl/EGLDisplay;
    .param p3, "config"    # Ljavax/microedition/khronos/egl/EGLConfig;
    .param p4, "attribute"    # I
    .param p5, "defaultValue"    # I

    .prologue
    .line 97
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/ComponentSizeChooser;->mValue:[I

    invoke-interface {p1, p2, p3, p4, v0}, Ljavax/microedition/khronos/egl/EGL10;->eglGetConfigAttrib(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLConfig;I[I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 98
    iget-object v0, p0, Lcom/mediatek/ngin3d/android/ComponentSizeChooser;->mValue:[I

    const/4 v1, 0x0

    aget p5, v0, v1

    .line 100
    .end local p5    # "defaultValue":I
    :cond_0
    return p5
.end method


# virtual methods
.method public chooseConfig(Ljavax/microedition/khronos/egl/EGL10;Ljavax/microedition/khronos/egl/EGLDisplay;[Ljavax/microedition/khronos/egl/EGLConfig;)Ljavax/microedition/khronos/egl/EGLConfig;
    .locals 15
    .param p1, "egl"    # Ljavax/microedition/khronos/egl/EGL10;
    .param p2, "display"    # Ljavax/microedition/khronos/egl/EGLDisplay;
    .param p3, "configs"    # [Ljavax/microedition/khronos/egl/EGLConfig;

    .prologue
    .line 71
    move-object/from16 v0, p3

    array-length v14, v0

    const/4 v1, 0x0

    move v13, v1

    :goto_0
    if-lt v13, v14, :cond_1

    .line 91
    const/4 v4, 0x0

    :cond_0
    return-object v4

    .line 71
    :cond_1
    aget-object v4, p3, v13

    .line 73
    .local v4, "config":Ljavax/microedition/khronos/egl/EGLConfig;
    const/16 v5, 0x3025

    const/4 v6, 0x0

    move-object v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    .line 72
    invoke-direct/range {v1 .. v6}, Lcom/mediatek/ngin3d/android/ComponentSizeChooser;->findConfigAttrib(Ljavax/microedition/khronos/egl/EGL10;Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLConfig;II)I

    move-result v9

    .line 75
    .local v9, "d":I
    const/16 v5, 0x3026

    const/4 v6, 0x0

    move-object v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    .line 74
    invoke-direct/range {v1 .. v6}, Lcom/mediatek/ngin3d/android/ComponentSizeChooser;->findConfigAttrib(Ljavax/microedition/khronos/egl/EGL10;Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLConfig;II)I

    move-result v12

    .line 76
    .local v12, "s":I
    iget v1, p0, Lcom/mediatek/ngin3d/android/ComponentSizeChooser;->mDepthSize:I

    if-lt v9, v1, :cond_2

    iget v1, p0, Lcom/mediatek/ngin3d/android/ComponentSizeChooser;->mStencilSize:I

    if-lt v12, v1, :cond_2

    .line 78
    const/16 v5, 0x3024

    const/4 v6, 0x0

    move-object v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    .line 77
    invoke-direct/range {v1 .. v6}, Lcom/mediatek/ngin3d/android/ComponentSizeChooser;->findConfigAttrib(Ljavax/microedition/khronos/egl/EGL10;Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLConfig;II)I

    move-result v11

    .line 80
    .local v11, "r":I
    const/16 v5, 0x3023

    const/4 v6, 0x0

    move-object v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    .line 79
    invoke-direct/range {v1 .. v6}, Lcom/mediatek/ngin3d/android/ComponentSizeChooser;->findConfigAttrib(Ljavax/microedition/khronos/egl/EGL10;Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLConfig;II)I

    move-result v10

    .line 82
    .local v10, "g":I
    const/16 v5, 0x3022

    const/4 v6, 0x0

    move-object v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    .line 81
    invoke-direct/range {v1 .. v6}, Lcom/mediatek/ngin3d/android/ComponentSizeChooser;->findConfigAttrib(Ljavax/microedition/khronos/egl/EGL10;Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLConfig;II)I

    move-result v8

    .line 84
    .local v8, "b":I
    const/16 v5, 0x3021

    const/4 v6, 0x0

    move-object v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    .line 83
    invoke-direct/range {v1 .. v6}, Lcom/mediatek/ngin3d/android/ComponentSizeChooser;->findConfigAttrib(Ljavax/microedition/khronos/egl/EGL10;Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLConfig;II)I

    move-result v7

    .line 85
    .local v7, "a":I
    iget v1, p0, Lcom/mediatek/ngin3d/android/ComponentSizeChooser;->mRedSize:I

    if-ne v11, v1, :cond_2

    iget v1, p0, Lcom/mediatek/ngin3d/android/ComponentSizeChooser;->mGreenSize:I

    if-ne v10, v1, :cond_2

    .line 86
    iget v1, p0, Lcom/mediatek/ngin3d/android/ComponentSizeChooser;->mBlueSize:I

    if-ne v8, v1, :cond_2

    iget v1, p0, Lcom/mediatek/ngin3d/android/ComponentSizeChooser;->mAlphaSize:I

    if-eq v7, v1, :cond_0

    .line 71
    .end local v7    # "a":I
    .end local v8    # "b":I
    .end local v10    # "g":I
    .end local v11    # "r":I
    :cond_2
    add-int/lit8 v1, v13, 0x1

    move v13, v1

    goto :goto_0
.end method
