.class public Lcom/mediatek/ngin3d/j3m/PlanePresentation;
.super Lcom/mediatek/ngin3d/j3m/ActorPresentation;
.source "PlanePresentation.java"

# interfaces
.implements Lcom/mediatek/ngin3d/presentation/ImageDisplay;


# static fields
.field public static final TAG:Ljava/lang/String; = "PlanePresentation"


# instance fields
.field private final mApparentSize:Lcom/mediatek/ngin3d/Dimension;

.field private mAspectRatio:F

.field private mFilterQuality:I

.field protected final mIsYUp:Z

.field private mKeepAspectRatio:Z

.field private mRenderBlockForAttachment:Lcom/mediatek/j3m/RenderBlock;

.field private mRepeatX:I

.field private mRepeatY:I

.field private mScale:Lcom/mediatek/ngin3d/Scale;

.field private mSize:Lcom/mediatek/ngin3d/Dimension;

.field private mSourceRect:Lcom/mediatek/ngin3d/Box;

.field private mTexture:Lcom/mediatek/j3m/Texture2D;

.field private mTextureExt:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/String;",
            "Lcom/mediatek/j3m/Texture2D;",
            ">;"
        }
    .end annotation
.end field

.field private mUseMipmaps:Z


# direct methods
.method public constructor <init>(Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;Z)V
    .locals 3
    .param p1, "engine"    # Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;
    .param p2, "isYUp"    # Z

    .prologue
    const/4 v2, 0x1

    const/high16 v1, 0x3f800000    # 1.0f

    .line 88
    invoke-direct {p0, p1}, Lcom/mediatek/ngin3d/j3m/ActorPresentation;-><init>(Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;)V

    .line 68
    new-instance v0, Lcom/mediatek/ngin3d/Dimension;

    invoke-direct {v0, v1, v1}, Lcom/mediatek/ngin3d/Dimension;-><init>(FF)V

    iput-object v0, p0, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->mApparentSize:Lcom/mediatek/ngin3d/Dimension;

    .line 72
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->mTextureExt:Ljava/util/HashMap;

    .line 74
    new-instance v0, Lcom/mediatek/ngin3d/Dimension;

    invoke-direct {v0, v1, v1}, Lcom/mediatek/ngin3d/Dimension;-><init>(FF)V

    iput-object v0, p0, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->mSize:Lcom/mediatek/ngin3d/Dimension;

    .line 75
    new-instance v0, Lcom/mediatek/ngin3d/Scale;

    invoke-direct {v0, v1, v1, v1}, Lcom/mediatek/ngin3d/Scale;-><init>(FFF)V

    iput-object v0, p0, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->mScale:Lcom/mediatek/ngin3d/Scale;

    .line 76
    iput v1, p0, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->mAspectRatio:F

    .line 78
    iput v2, p0, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->mRepeatX:I

    .line 79
    iput v2, p0, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->mRepeatY:I

    .line 81
    iput v2, p0, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->mFilterQuality:I

    .line 82
    iput-boolean v2, p0, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->mUseMipmaps:Z

    .line 89
    iput-boolean p2, p0, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->mIsYUp:Z

    .line 90
    return-void
.end method

.method private applyScale()V
    .locals 4

    .prologue
    .line 317
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->getRootSceneNode()Lcom/mediatek/j3m/SceneNode;

    move-result-object v0

    .line 318
    iget-object v1, p0, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->mScale:Lcom/mediatek/ngin3d/Scale;

    iget v1, v1, Lcom/mediatek/ngin3d/Scale;->x:F

    iget-object v2, p0, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->mApparentSize:Lcom/mediatek/ngin3d/Dimension;

    iget v2, v2, Lcom/mediatek/ngin3d/Dimension;->width:F

    mul-float/2addr v1, v2

    .line 319
    iget-object v2, p0, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->mScale:Lcom/mediatek/ngin3d/Scale;

    iget v2, v2, Lcom/mediatek/ngin3d/Scale;->y:F

    iget-object v3, p0, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->mApparentSize:Lcom/mediatek/ngin3d/Dimension;

    iget v3, v3, Lcom/mediatek/ngin3d/Dimension;->height:F

    mul-float/2addr v2, v3

    .line 320
    iget-object v3, p0, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->mScale:Lcom/mediatek/ngin3d/Scale;

    iget v3, v3, Lcom/mediatek/ngin3d/Scale;->z:F

    .line 317
    invoke-interface {v0, v1, v2, v3}, Lcom/mediatek/j3m/SceneNode;->setScale(FFF)V

    .line 321
    return-void
.end method

.method private applyTextureMapping()V
    .locals 8

    .prologue
    const/high16 v7, 0x3f800000    # 1.0f

    const/4 v1, 0x0

    .line 409
    const/4 v2, 0x0

    .line 410
    .local v2, "offsetU":F
    const/high16 v3, 0x3f800000    # 1.0f

    .line 411
    .local v3, "offsetV":F
    iget v0, p0, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->mRepeatX:I

    int-to-float v4, v0

    .line 412
    .local v4, "scaleU":F
    iget v0, p0, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->mRepeatY:I

    neg-int v0, v0

    int-to-float v5, v0

    .line 414
    .local v5, "scaleV":F
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->mSourceRect:Lcom/mediatek/ngin3d/Box;

    if-eqz v0, :cond_2

    .line 417
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->getSourceDimension()Lcom/mediatek/ngin3d/Dimension;

    move-result-object v6

    .line 418
    .local v6, "dim":Lcom/mediatek/ngin3d/Dimension;
    iget v0, v6, Lcom/mediatek/ngin3d/Dimension;->width:F

    cmpl-float v0, v0, v1

    if-nez v0, :cond_0

    .line 419
    iput v7, v6, Lcom/mediatek/ngin3d/Dimension;->width:F

    .line 421
    :cond_0
    iget v0, v6, Lcom/mediatek/ngin3d/Dimension;->height:F

    cmpl-float v0, v0, v1

    if-nez v0, :cond_1

    .line 422
    iput v7, v6, Lcom/mediatek/ngin3d/Dimension;->height:F

    .line 425
    :cond_1
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->mSourceRect:Lcom/mediatek/ngin3d/Box;

    iget v0, v0, Lcom/mediatek/ngin3d/Box;->x1:F

    iget v1, v6, Lcom/mediatek/ngin3d/Dimension;->width:F

    div-float v2, v0, v1

    .line 426
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->mSourceRect:Lcom/mediatek/ngin3d/Box;

    iget v0, v0, Lcom/mediatek/ngin3d/Box;->y2:F

    iget v1, v6, Lcom/mediatek/ngin3d/Dimension;->height:F

    div-float v3, v0, v1

    .line 427
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->mSourceRect:Lcom/mediatek/ngin3d/Box;

    iget v0, v0, Lcom/mediatek/ngin3d/Box;->x2:F

    iget-object v1, p0, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->mSourceRect:Lcom/mediatek/ngin3d/Box;

    iget v1, v1, Lcom/mediatek/ngin3d/Box;->x1:F

    sub-float/2addr v0, v1

    iget v1, v6, Lcom/mediatek/ngin3d/Dimension;->width:F

    div-float v4, v0, v1

    .line 428
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->mSourceRect:Lcom/mediatek/ngin3d/Box;

    iget v0, v0, Lcom/mediatek/ngin3d/Box;->y1:F

    iget-object v1, p0, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->mSourceRect:Lcom/mediatek/ngin3d/Box;

    iget v1, v1, Lcom/mediatek/ngin3d/Box;->y2:F

    sub-float/2addr v0, v1

    iget v1, v6, Lcom/mediatek/ngin3d/Dimension;->height:F

    div-float v5, v0, v1

    .line 431
    .end local v6    # "dim":Lcom/mediatek/ngin3d/Dimension;
    :cond_2
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->getSceneNode()Lcom/mediatek/j3m/SceneNode;

    move-result-object v0

    check-cast v0, Lcom/mediatek/j3m/Solid;

    invoke-interface {v0}, Lcom/mediatek/j3m/Solid;->getAppearance()Lcom/mediatek/j3m/Appearance;

    move-result-object v0

    const-string v1, "M_UV_OFFSET_SCALE"

    invoke-interface/range {v0 .. v5}, Lcom/mediatek/j3m/Appearance;->setVector4f(Ljava/lang/String;FFFF)V

    .line 434
    return-void
.end method

.method private replaceImageSource(Lcom/mediatek/j3m/Texture2D;)V
    .locals 7
    .param p1, "texture"    # Lcom/mediatek/j3m/Texture2D;

    .prologue
    const/4 v6, 0x0

    .line 144
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->mTexture:Lcom/mediatek/j3m/Texture2D;

    .line 145
    .local v0, "replaced":Lcom/mediatek/j3m/Texture2D;
    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 172
    :goto_0
    return-void

    .line 149
    :cond_0
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->getSceneNode()Lcom/mediatek/j3m/SceneNode;

    move-result-object v2

    check-cast v2, Lcom/mediatek/j3m/Solid;

    invoke-interface {v2}, Lcom/mediatek/j3m/Solid;->getAppearance()Lcom/mediatek/j3m/Appearance;

    move-result-object v2

    .line 150
    const-string v3, "M_DIFFUSE_TEXTURE"

    .line 149
    invoke-interface {v2, v3, p1}, Lcom/mediatek/j3m/Appearance;->setTexture2D(Ljava/lang/String;Lcom/mediatek/j3m/Texture2D;)V

    .line 152
    iput-object p1, p0, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->mTexture:Lcom/mediatek/j3m/Texture2D;

    .line 154
    iget-object v2, p0, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->mRenderBlockForAttachment:Lcom/mediatek/j3m/RenderBlock;

    if-eqz v2, :cond_1

    .line 155
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->getEngine()Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;

    move-result-object v2

    invoke-virtual {v2}, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->getJ3m()Lcom/mediatek/j3m/J3m;

    move-result-object v2

    .line 156
    iget-object v3, p0, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->mTexture:Lcom/mediatek/j3m/Texture2D;

    const/4 v4, 0x1

    const/4 v5, 0x0

    .line 155
    invoke-interface {v2, v3, v6, v4, v5}, Lcom/mediatek/j3m/J3m;->createRenderTarget(Lcom/mediatek/j3m/Texture2D;Lcom/mediatek/j3m/Texture2D;ZZ)Lcom/mediatek/j3m/RenderTarget;

    move-result-object v1

    .line 157
    .local v1, "target":Lcom/mediatek/j3m/RenderTarget;
    iget-object v2, p0, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->mRenderBlockForAttachment:Lcom/mediatek/j3m/RenderBlock;

    invoke-interface {v2, v1}, Lcom/mediatek/j3m/RenderBlock;->setRenderTarget(Lcom/mediatek/j3m/RenderTarget;)V

    .line 158
    iput-object v6, p0, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->mRenderBlockForAttachment:Lcom/mediatek/j3m/RenderBlock;

    .line 161
    .end local v1    # "target":Lcom/mediatek/j3m/RenderTarget;
    :cond_1
    iget-object v2, p0, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->mTexture:Lcom/mediatek/j3m/Texture2D;

    invoke-interface {v2}, Lcom/mediatek/j3m/Texture2D;->getWidth()I

    move-result v2

    int-to-float v2, v2

    iget-object v3, p0, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->mTexture:Lcom/mediatek/j3m/Texture2D;

    invoke-interface {v3}, Lcom/mediatek/j3m/Texture2D;->getHeight()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v2, v3

    iput v2, p0, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->mAspectRatio:F

    .line 163
    new-instance v2, Lcom/mediatek/ngin3d/Dimension;

    iget-object v3, p0, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->mTexture:Lcom/mediatek/j3m/Texture2D;

    invoke-interface {v3}, Lcom/mediatek/j3m/Texture2D;->getWidth()I

    move-result v3

    int-to-float v3, v3

    iget-object v4, p0, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->mTexture:Lcom/mediatek/j3m/Texture2D;

    invoke-interface {v4}, Lcom/mediatek/j3m/Texture2D;->getHeight()I

    move-result v4

    int-to-float v4, v4

    invoke-direct {v2, v3, v4}, Lcom/mediatek/ngin3d/Dimension;-><init>(FF)V

    invoke-virtual {p0, v2}, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->setSize(Lcom/mediatek/ngin3d/Dimension;)V

    .line 166
    iput-object v6, p0, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->mSourceRect:Lcom/mediatek/ngin3d/Box;

    .line 167
    invoke-direct {p0}, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->applyTextureMapping()V

    .line 168
    invoke-direct {p0}, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->updateApparentSize()V

    .line 169
    iget-object v2, p0, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->mTexture:Lcom/mediatek/j3m/Texture2D;

    invoke-direct {p0, v2}, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->updateTextureFilter(Lcom/mediatek/j3m/Texture2D;)V

    .line 171
    const-string v2, "PlanePresentation"

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "replaceImageSource:"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->mTexture:Lcom/mediatek/j3m/Texture2D;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0
.end method

.method private replaceImageSourceExt(Ljava/lang/String;Lcom/mediatek/j3m/Texture2D;)V
    .locals 4
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "texture"    # Lcom/mediatek/j3m/Texture2D;

    .prologue
    .line 175
    iget-object v1, p0, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->mTextureExt:Ljava/util/HashMap;

    invoke-virtual {v1, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mediatek/j3m/Texture2D;

    .line 176
    .local v0, "replaced":Lcom/mediatek/j3m/Texture2D;
    if-eqz v0, :cond_0

    invoke-virtual {v0, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 183
    :goto_0
    return-void

    .line 179
    :cond_0
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->getSceneNode()Lcom/mediatek/j3m/SceneNode;

    move-result-object v1

    check-cast v1, Lcom/mediatek/j3m/Solid;

    invoke-interface {v1}, Lcom/mediatek/j3m/Solid;->getAppearance()Lcom/mediatek/j3m/Appearance;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "M_DIFFUSE_TEXTURE_"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2, p2}, Lcom/mediatek/j3m/Appearance;->setTexture2D(Ljava/lang/String;Lcom/mediatek/j3m/Texture2D;)V

    .line 180
    iget-object v1, p0, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->mTextureExt:Ljava/util/HashMap;

    invoke-virtual {v1, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 181
    invoke-direct {p0, p2}, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->updateTextureFilter(Lcom/mediatek/j3m/Texture2D;)V

    .line 182
    const-string v1, "PlanePresentation"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "replaceImageSourceExt() name: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ", texture:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0
.end method

.method private updateApparentSize()V
    .locals 3

    .prologue
    .line 329
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->mApparentSize:Lcom/mediatek/ngin3d/Dimension;

    iget-object v1, p0, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->mSize:Lcom/mediatek/ngin3d/Dimension;

    iget v1, v1, Lcom/mediatek/ngin3d/Dimension;->width:F

    iput v1, v0, Lcom/mediatek/ngin3d/Dimension;->width:F

    .line 330
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->mApparentSize:Lcom/mediatek/ngin3d/Dimension;

    iget-object v1, p0, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->mSize:Lcom/mediatek/ngin3d/Dimension;

    iget v1, v1, Lcom/mediatek/ngin3d/Dimension;->height:F

    iput v1, v0, Lcom/mediatek/ngin3d/Dimension;->height:F

    .line 332
    iget-boolean v0, p0, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->mKeepAspectRatio:Z

    if-eqz v0, :cond_0

    .line 335
    iget v0, p0, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->mAspectRatio:F

    iget-object v1, p0, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->mSize:Lcom/mediatek/ngin3d/Dimension;

    iget v1, v1, Lcom/mediatek/ngin3d/Dimension;->width:F

    iget-object v2, p0, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->mSize:Lcom/mediatek/ngin3d/Dimension;

    iget v2, v2, Lcom/mediatek/ngin3d/Dimension;->height:F

    div-float/2addr v1, v2

    cmpl-float v0, v0, v1

    if-lez v0, :cond_1

    .line 336
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->mApparentSize:Lcom/mediatek/ngin3d/Dimension;

    iget-object v1, p0, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->mSize:Lcom/mediatek/ngin3d/Dimension;

    iget v1, v1, Lcom/mediatek/ngin3d/Dimension;->width:F

    iget v2, p0, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->mAspectRatio:F

    div-float/2addr v1, v2

    iput v1, v0, Lcom/mediatek/ngin3d/Dimension;->height:F

    .line 342
    :cond_0
    :goto_0
    invoke-direct {p0}, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->applyScale()V

    .line 343
    return-void

    .line 338
    :cond_1
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->mApparentSize:Lcom/mediatek/ngin3d/Dimension;

    iget-object v1, p0, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->mSize:Lcom/mediatek/ngin3d/Dimension;

    iget v1, v1, Lcom/mediatek/ngin3d/Dimension;->height:F

    iget v2, p0, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->mAspectRatio:F

    mul-float/2addr v1, v2

    iput v1, v0, Lcom/mediatek/ngin3d/Dimension;->width:F

    goto :goto_0
.end method

.method private updateTextureFilter(Lcom/mediatek/j3m/Texture2D;)V
    .locals 2
    .param p1, "txt"    # Lcom/mediatek/j3m/Texture2D;

    .prologue
    .line 524
    iget v0, p0, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->mFilterQuality:I

    iget-boolean v1, p0, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->mUseMipmaps:Z

    invoke-direct {p0, p1, v0, v1}, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->updateTextureFilterInternal(Lcom/mediatek/j3m/Texture2D;IZ)V

    .line 525
    return-void
.end method

.method private updateTextureFilterInternal(Lcom/mediatek/j3m/Texture2D;IZ)V
    .locals 3
    .param p1, "text"    # Lcom/mediatek/j3m/Texture2D;
    .param p2, "filterQuality"    # I
    .param p3, "useMipmaps"    # Z

    .prologue
    const/4 v2, 0x2

    const/4 v1, 0x0

    const/4 v0, 0x1

    .line 528
    if-nez p1, :cond_0

    .line 553
    :goto_0
    return-void

    .line 532
    :cond_0
    if-nez p2, :cond_1

    .line 533
    invoke-interface {p1, v1}, Lcom/mediatek/j3m/Texture2D;->setMagFilter(I)V

    .line 538
    :goto_1
    if-eqz p3, :cond_4

    .line 539
    if-ne p2, v2, :cond_2

    .line 540
    const/4 v0, 0x5

    invoke-interface {p1, v0}, Lcom/mediatek/j3m/Texture2D;->setMinFilter(I)V

    goto :goto_0

    .line 535
    :cond_1
    invoke-interface {p1, v0}, Lcom/mediatek/j3m/Texture2D;->setMagFilter(I)V

    goto :goto_1

    .line 541
    :cond_2
    if-ne p2, v0, :cond_3

    .line 542
    const/4 v0, 0x4

    invoke-interface {p1, v0}, Lcom/mediatek/j3m/Texture2D;->setMinFilter(I)V

    goto :goto_0

    .line 544
    :cond_3
    invoke-interface {p1, v2}, Lcom/mediatek/j3m/Texture2D;->setMinFilter(I)V

    goto :goto_0

    .line 548
    :cond_4
    if-nez p2, :cond_5

    .line 549
    invoke-interface {p1, v1}, Lcom/mediatek/j3m/Texture2D;->setMinFilter(I)V

    goto :goto_0

    .line 551
    :cond_5
    invoke-interface {p1, v0}, Lcom/mediatek/j3m/Texture2D;->setMinFilter(I)V

    goto :goto_0
.end method


# virtual methods
.method public attachToRenderBlock(Lcom/mediatek/j3m/RenderBlock;)V
    .locals 6
    .param p1, "block"    # Lcom/mediatek/j3m/RenderBlock;

    .prologue
    .line 513
    iget-object v2, p0, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->mTexture:Lcom/mediatek/j3m/Texture2D;

    if-nez v2, :cond_0

    .line 514
    iput-object p1, p0, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->mRenderBlockForAttachment:Lcom/mediatek/j3m/RenderBlock;

    .line 521
    :goto_0
    return-void

    .line 516
    :cond_0
    const/4 v0, 0x0

    .line 517
    .local v0, "depth":Lcom/mediatek/j3m/Texture2D;
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->getEngine()Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;

    move-result-object v2

    invoke-virtual {v2}, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->getJ3m()Lcom/mediatek/j3m/J3m;

    move-result-object v2

    .line 518
    iget-object v3, p0, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->mTexture:Lcom/mediatek/j3m/Texture2D;

    const/4 v4, 0x1

    const/4 v5, 0x0

    .line 517
    invoke-interface {v2, v3, v0, v4, v5}, Lcom/mediatek/j3m/J3m;->createRenderTarget(Lcom/mediatek/j3m/Texture2D;Lcom/mediatek/j3m/Texture2D;ZZ)Lcom/mediatek/j3m/RenderTarget;

    move-result-object v1

    .line 519
    .local v1, "target":Lcom/mediatek/j3m/RenderTarget;
    invoke-interface {p1, v1}, Lcom/mediatek/j3m/RenderBlock;->setRenderTarget(Lcom/mediatek/j3m/RenderTarget;)V

    goto :goto_0
.end method

.method public enableDoubleSided(Z)V
    .locals 2
    .param p1, "enable"    # Z

    .prologue
    .line 501
    if-eqz p1, :cond_0

    .line 503
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->getSceneNode()Lcom/mediatek/j3m/SceneNode;

    move-result-object v0

    check-cast v0, Lcom/mediatek/j3m/Solid;

    invoke-interface {v0}, Lcom/mediatek/j3m/Solid;->getAppearance()Lcom/mediatek/j3m/Appearance;

    move-result-object v0

    .line 504
    const/4 v1, 0x3

    .line 503
    invoke-interface {v0, v1}, Lcom/mediatek/j3m/Appearance;->setCullingMode(I)V

    .line 510
    :goto_0
    return-void

    .line 507
    :cond_0
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->getSceneNode()Lcom/mediatek/j3m/SceneNode;

    move-result-object v0

    check-cast v0, Lcom/mediatek/j3m/Solid;

    invoke-interface {v0}, Lcom/mediatek/j3m/Solid;->getAppearance()Lcom/mediatek/j3m/Appearance;

    move-result-object v0

    .line 508
    const/4 v1, 0x0

    .line 507
    invoke-interface {v0, v1}, Lcom/mediatek/j3m/Appearance;->setCullingMode(I)V

    goto :goto_0
.end method

.method public enableMipmap(Z)V
    .locals 3
    .param p1, "enable"    # Z

    .prologue
    .line 477
    iput-boolean p1, p0, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->mUseMipmaps:Z

    .line 478
    iget-object v1, p0, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->mTexture:Lcom/mediatek/j3m/Texture2D;

    invoke-direct {p0, v1}, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->updateTextureFilter(Lcom/mediatek/j3m/Texture2D;)V

    .line 479
    iget-object v1, p0, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->mTextureExt:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_0

    .line 482
    return-void

    .line 479
    :cond_0
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 480
    .local v0, "name":Ljava/lang/String;
    iget-object v1, p0, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->mTextureExt:Ljava/util/HashMap;

    invoke-virtual {v1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mediatek/j3m/Texture2D;

    invoke-direct {p0, v1}, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->updateTextureFilter(Lcom/mediatek/j3m/Texture2D;)V

    goto :goto_0
.end method

.method public getFilterQuality()I
    .locals 1

    .prologue
    .line 369
    iget v0, p0, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->mFilterQuality:I

    return v0
.end method

.method public getRepeatX()I
    .locals 1

    .prologue
    .line 459
    iget v0, p0, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->mRepeatX:I

    return v0
.end method

.method public getRepeatY()I
    .locals 1

    .prologue
    .line 468
    iget v0, p0, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->mRepeatY:I

    return v0
.end method

.method public getScale()Lcom/mediatek/ngin3d/Scale;
    .locals 1

    .prologue
    .line 310
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->mScale:Lcom/mediatek/ngin3d/Scale;

    return-object v0
.end method

.method public getSize()Lcom/mediatek/ngin3d/Dimension;
    .locals 1

    .prologue
    .line 365
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->mApparentSize:Lcom/mediatek/ngin3d/Dimension;

    return-object v0
.end method

.method public getSourceDimension()Lcom/mediatek/ngin3d/Dimension;
    .locals 3

    .prologue
    const/4 v1, 0x0

    .line 284
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->mTexture:Lcom/mediatek/j3m/Texture2D;

    if-nez v0, :cond_0

    .line 285
    new-instance v0, Lcom/mediatek/ngin3d/Dimension;

    invoke-direct {v0, v1, v1}, Lcom/mediatek/ngin3d/Dimension;-><init>(FF)V

    .line 287
    :goto_0
    return-object v0

    :cond_0
    new-instance v0, Lcom/mediatek/ngin3d/Dimension;

    iget-object v1, p0, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->mTexture:Lcom/mediatek/j3m/Texture2D;

    invoke-interface {v1}, Lcom/mediatek/j3m/Texture2D;->getWidth()I

    move-result v1

    int-to-float v1, v1

    iget-object v2, p0, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->mTexture:Lcom/mediatek/j3m/Texture2D;

    invoke-interface {v2}, Lcom/mediatek/j3m/Texture2D;->getHeight()I

    move-result v2

    int-to-float v2, v2

    invoke-direct {v0, v1, v2}, Lcom/mediatek/ngin3d/Dimension;-><init>(FF)V

    goto :goto_0
.end method

.method public getTexName()I
    .locals 1

    .prologue
    .line 216
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->mTexture:Lcom/mediatek/j3m/Texture2D;

    if-nez v0, :cond_0

    .line 217
    const/4 v0, -0x1

    .line 219
    :goto_0
    return v0

    :cond_0
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->mTexture:Lcom/mediatek/j3m/Texture2D;

    invoke-interface {v0}, Lcom/mediatek/j3m/Texture2D;->getOpenGlTextureId()I

    move-result v0

    goto :goto_0
.end method

.method public getTexture2D()Lcom/mediatek/j3m/Texture2D;
    .locals 1

    .prologue
    .line 229
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->mTexture:Lcom/mediatek/j3m/Texture2D;

    return-object v0
.end method

.method public getTexture2DExt(Ljava/lang/String;)Lcom/mediatek/j3m/Texture2D;
    .locals 1
    .param p1, "name"    # Ljava/lang/String;

    .prologue
    .line 249
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->mTextureExt:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mediatek/j3m/Texture2D;

    return-object v0
.end method

.method public isKeepAspectRatio()Z
    .locals 1

    .prologue
    .line 402
    iget-boolean v0, p0, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->mKeepAspectRatio:Z

    return v0
.end method

.method public isMipmapEnabled()Z
    .locals 1

    .prologue
    .line 490
    iget-boolean v0, p0, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->mUseMipmaps:Z

    return v0
.end method

.method public onInitialize()V
    .locals 8

    .prologue
    const/16 v7, 0xb

    const/16 v6, 0x9

    const/high16 v5, 0x3f000000    # 0.5f

    const/4 v4, 0x0

    .line 94
    invoke-super {p0}, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->onInitialize()V

    .line 97
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->getSceneNode()Lcom/mediatek/j3m/SceneNode;

    move-result-object v2

    const/4 v3, 0x0

    invoke-interface {v2, v3}, Lcom/mediatek/j3m/SceneNode;->setParent(Lcom/mediatek/j3m/SceneNode;)V

    .line 98
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->getEngine()Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;

    move-result-object v2

    invoke-virtual {v2}, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->getAssetPool()Lcom/mediatek/j3m/AssetPool;

    move-result-object v2

    invoke-interface {v2}, Lcom/mediatek/j3m/AssetPool;->createSquare()Lcom/mediatek/j3m/Solid;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->setSceneNode(Lcom/mediatek/j3m/SceneNode;)V

    .line 99
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->getSceneNode()Lcom/mediatek/j3m/SceneNode;

    move-result-object v2

    invoke-virtual {p0}, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->getAnchorSceneNode()Lcom/mediatek/j3m/SceneNode;

    move-result-object v3

    invoke-interface {v2, v3}, Lcom/mediatek/j3m/SceneNode;->setParent(Lcom/mediatek/j3m/SceneNode;)V

    .line 102
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->getSceneNode()Lcom/mediatek/j3m/SceneNode;

    move-result-object v2

    invoke-interface {v2, v5, v5, v4}, Lcom/mediatek/j3m/SceneNode;->setPosition(FFF)V

    .line 108
    iget-boolean v2, p0, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->mIsYUp:Z

    if-nez v2, :cond_0

    .line 109
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->getSceneNode()Lcom/mediatek/j3m/SceneNode;

    move-result-object v2

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-interface {v2, v4, v3, v4, v4}, Lcom/mediatek/j3m/SceneNode;->setRotation(FFFF)V

    .line 112
    :cond_0
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->getSceneNode()Lcom/mediatek/j3m/SceneNode;

    move-result-object v1

    check-cast v1, Lcom/mediatek/j3m/Solid;

    .line 113
    .local v1, "solid":Lcom/mediatek/j3m/Solid;
    invoke-interface {v1}, Lcom/mediatek/j3m/Solid;->getAppearance()Lcom/mediatek/j3m/Appearance;

    move-result-object v0

    .line 115
    .local v0, "appearance":Lcom/mediatek/j3m/Appearance;
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->getEngine()Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;

    move-result-object v2

    invoke-virtual {v2}, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->getAssetPool()Lcom/mediatek/j3m/AssetPool;

    move-result-object v2

    const-string v3, "ngin3d#quad.sp"

    invoke-interface {v2, v3}, Lcom/mediatek/j3m/AssetPool;->getShaderProgram(Ljava/lang/String;)Lcom/mediatek/j3m/ShaderProgram;

    move-result-object v2

    .line 114
    invoke-interface {v0, v2}, Lcom/mediatek/j3m/Appearance;->setShaderProgram(Lcom/mediatek/j3m/ShaderProgram;)V

    .line 118
    invoke-interface {v0, v7, v7, v6, v6}, Lcom/mediatek/j3m/Appearance;->setBlendFactors(IIII)V

    .line 123
    const/4 v2, 0x0

    invoke-interface {v0, v2}, Lcom/mediatek/j3m/Appearance;->setDepthWriteEnabled(Z)V

    .line 126
    invoke-direct {p0}, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->applyTextureMapping()V

    .line 129
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->getEngine()Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;

    move-result-object v2

    invoke-virtual {v2}, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->getJ3m()Lcom/mediatek/j3m/J3m;

    move-result-object v2

    invoke-interface {v2}, Lcom/mediatek/j3m/J3m;->createSquare()Lcom/mediatek/j3m/Square;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->setShape(Lcom/mediatek/j3m/Shape;)V

    .line 130
    return-void
.end method

.method public onUninitialize()V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 135
    iput-object v1, p0, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->mTexture:Lcom/mediatek/j3m/Texture2D;

    .line 136
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->mTextureExt:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    .line 137
    iput-object v1, p0, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->mSize:Lcom/mediatek/ngin3d/Dimension;

    .line 138
    iput-object v1, p0, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->mScale:Lcom/mediatek/ngin3d/Scale;

    .line 140
    invoke-super {p0}, Lcom/mediatek/ngin3d/j3m/ActorPresentation;->onUninitialize()V

    .line 141
    return-void
.end method

.method public setFilterQuality(I)V
    .locals 3
    .param p1, "quality"    # I

    .prologue
    .line 373
    iput p1, p0, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->mFilterQuality:I

    .line 374
    iget-object v1, p0, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->mTexture:Lcom/mediatek/j3m/Texture2D;

    invoke-direct {p0, v1}, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->updateTextureFilter(Lcom/mediatek/j3m/Texture2D;)V

    .line 375
    iget-object v1, p0, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->mTextureExt:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_0

    .line 378
    return-void

    .line 375
    :cond_0
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 376
    .local v0, "name":Ljava/lang/String;
    iget-object v1, p0, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->mTextureExt:Ljava/util/HashMap;

    invoke-virtual {v1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mediatek/j3m/Texture2D;

    invoke-direct {p0, v1}, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->updateTextureFilter(Lcom/mediatek/j3m/Texture2D;)V

    goto :goto_0
.end method

.method public setImageSource(Lcom/mediatek/ngin3d/presentation/ImageSource;)V
    .locals 5
    .param p1, "src"    # Lcom/mediatek/ngin3d/presentation/ImageSource;

    .prologue
    .line 191
    const-string v1, "PlanePresentation"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "setImageSource:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 192
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->getEngine()Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->getTextureCache()Lcom/mediatek/ngin3d/j3m/TextureCache;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/mediatek/ngin3d/j3m/TextureCache;->getTexture(Lcom/mediatek/ngin3d/presentation/ImageSource;)Lcom/mediatek/j3m/Texture2D;

    move-result-object v0

    .line 193
    .local v0, "texture":Lcom/mediatek/j3m/Texture2D;
    if-nez v0, :cond_1

    .line 194
    iget v1, p1, Lcom/mediatek/ngin3d/presentation/ImageSource;->srcType:I

    const/4 v2, 0x3

    if-ne v1, v2, :cond_0

    .line 195
    const-string v2, "PlanePresentation"

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v1, "failed to load image source: "

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 196
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->getEngine()Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    .line 197
    iget-object v1, p1, Lcom/mediatek/ngin3d/presentation/ImageSource;->srcInfo:Ljava/lang/Object;

    check-cast v1, Lcom/mediatek/ngin3d/presentation/ImageDisplay$Resource;

    iget v1, v1, Lcom/mediatek/ngin3d/presentation/ImageDisplay$Resource;->resId:I

    .line 196
    invoke-virtual {v4, v1}, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 197
    const-string v3, "; "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 198
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 195
    invoke-static {v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 206
    :goto_0
    return-void

    .line 200
    :cond_0
    const-string v1, "PlanePresentation"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Failed to load image source "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 205
    :cond_1
    invoke-direct {p0, v0}, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->replaceImageSource(Lcom/mediatek/j3m/Texture2D;)V

    goto :goto_0
.end method

.method public setKeepAspectRatio(Z)V
    .locals 1
    .param p1, "flag"    # Z

    .prologue
    .line 390
    iget-boolean v0, p0, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->mKeepAspectRatio:Z

    if-eq p1, v0, :cond_0

    .line 391
    iput-boolean p1, p0, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->mKeepAspectRatio:Z

    .line 392
    invoke-direct {p0}, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->updateApparentSize()V

    .line 394
    :cond_0
    return-void
.end method

.method public setRepeat(II)V
    .locals 1
    .param p1, "x"    # I
    .param p2, "y"    # I

    .prologue
    .line 445
    if-eqz p1, :cond_0

    if-eqz p2, :cond_0

    .line 446
    iput p1, p0, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->mRepeatX:I

    .line 447
    iput p2, p0, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->mRepeatY:I

    .line 448
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->mSourceRect:Lcom/mediatek/ngin3d/Box;

    .line 449
    invoke-direct {p0}, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->applyTextureMapping()V

    .line 451
    :cond_0
    return-void
.end method

.method public setScale(Lcom/mediatek/ngin3d/Scale;)V
    .locals 0
    .param p1, "scale"    # Lcom/mediatek/ngin3d/Scale;

    .prologue
    .line 299
    iput-object p1, p0, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->mScale:Lcom/mediatek/ngin3d/Scale;

    .line 300
    invoke-direct {p0}, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->applyScale()V

    .line 301
    return-void
.end method

.method public setSize(Lcom/mediatek/ngin3d/Dimension;)V
    .locals 2
    .param p1, "size"    # Lcom/mediatek/ngin3d/Dimension;

    .prologue
    const/high16 v1, 0x3f800000    # 1.0f

    .line 351
    iget v0, p1, Lcom/mediatek/ngin3d/Dimension;->width:F

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_0

    iget v0, p1, Lcom/mediatek/ngin3d/Dimension;->height:F

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_0

    .line 352
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->mSize:Lcom/mediatek/ngin3d/Dimension;

    iget v1, p1, Lcom/mediatek/ngin3d/Dimension;->width:F

    float-to-int v1, v1

    int-to-float v1, v1

    iput v1, v0, Lcom/mediatek/ngin3d/Dimension;->width:F

    .line 353
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->mSize:Lcom/mediatek/ngin3d/Dimension;

    iget v1, p1, Lcom/mediatek/ngin3d/Dimension;->height:F

    float-to-int v1, v1

    int-to-float v1, v1

    iput v1, v0, Lcom/mediatek/ngin3d/Dimension;->height:F

    .line 355
    invoke-direct {p0}, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->updateApparentSize()V

    .line 357
    :cond_0
    return-void
.end method

.method public setSourceRect(Lcom/mediatek/ngin3d/Box;)V
    .locals 1
    .param p1, "rect"    # Lcom/mediatek/ngin3d/Box;

    .prologue
    .line 272
    if-eqz p1, :cond_0

    .line 273
    new-instance v0, Lcom/mediatek/ngin3d/Box;

    invoke-direct {v0, p1}, Lcom/mediatek/ngin3d/Box;-><init>(Lcom/mediatek/ngin3d/Box;)V

    iput-object v0, p0, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->mSourceRect:Lcom/mediatek/ngin3d/Box;

    .line 274
    invoke-direct {p0}, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->applyTextureMapping()V

    .line 276
    :cond_0
    return-void
.end method

.method public setTexture2D(Lcom/mediatek/j3m/Texture2D;)V
    .locals 0
    .param p1, "txt"    # Lcom/mediatek/j3m/Texture2D;

    .prologue
    .line 239
    invoke-direct {p0, p1}, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->replaceImageSource(Lcom/mediatek/j3m/Texture2D;)V

    .line 240
    return-void
.end method

.method public setTexture2DExt(Ljava/lang/String;Lcom/mediatek/j3m/Texture2D;)V
    .locals 0
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "txt"    # Lcom/mediatek/j3m/Texture2D;

    .prologue
    .line 259
    invoke-direct {p0, p1, p2}, Lcom/mediatek/ngin3d/j3m/PlanePresentation;->replaceImageSourceExt(Ljava/lang/String;Lcom/mediatek/j3m/Texture2D;)V

    .line 260
    return-void
.end method
