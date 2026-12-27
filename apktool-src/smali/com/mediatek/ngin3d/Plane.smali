.class public Lcom/mediatek/ngin3d/Plane;
.super Lcom/mediatek/ngin3d/Actor;
.source "Plane.java"


# static fields
.field public static final PROPNAME_SOURCE_EXT_TEXTURE2D_PROPERTY:Ljava/lang/String; = "source_ext_texture2d"

.field public static final PROP_ANCHOR_POINT:Lcom/mediatek/ngin3d/Property;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mediatek/ngin3d/Property",
            "<",
            "Lcom/mediatek/ngin3d/Point;",
            ">;"
        }
    .end annotation
.end field

.field static final PROP_DOUBLE_SIDED:Lcom/mediatek/ngin3d/Property;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mediatek/ngin3d/Property",
            "<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field public static final PROP_SIZE:Lcom/mediatek/ngin3d/Property;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mediatek/ngin3d/Property",
            "<",
            "Lcom/mediatek/ngin3d/Dimension;",
            ">;"
        }
    .end annotation
.end field

.field public static final PROP_SRC_RECT:Lcom/mediatek/ngin3d/Property;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mediatek/ngin3d/Property",
            "<",
            "Lcom/mediatek/ngin3d/Box;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field protected mIsYUp:Z

.field protected mRenderLayerForAttachment:Lcom/mediatek/ngin3d/presentation/RenderLayer;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .prologue
    const/4 v5, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x0

    .line 88
    new-instance v0, Lcom/mediatek/ngin3d/Property;

    const-string v1, "anchor"

    new-instance v2, Lcom/mediatek/ngin3d/ImmutablePoint;

    invoke-direct {v2, v3, v3}, Lcom/mediatek/ngin3d/ImmutablePoint;-><init>(FF)V

    new-array v3, v4, [Lcom/mediatek/ngin3d/Property;

    invoke-direct {v0, v1, v2, v5, v3}, Lcom/mediatek/ngin3d/Property;-><init>(Ljava/lang/String;Ljava/lang/Object;I[Lcom/mediatek/ngin3d/Property;)V

    .line 87
    sput-object v0, Lcom/mediatek/ngin3d/Plane;->PROP_ANCHOR_POINT:Lcom/mediatek/ngin3d/Property;

    .line 93
    new-instance v0, Lcom/mediatek/ngin3d/Property;

    const-string v1, "size"

    new-instance v2, Lcom/mediatek/ngin3d/ImmutableDimension;

    invoke-direct {v2}, Lcom/mediatek/ngin3d/ImmutableDimension;-><init>()V

    new-array v3, v4, [Lcom/mediatek/ngin3d/Property;

    invoke-direct {v0, v1, v2, v3}, Lcom/mediatek/ngin3d/Property;-><init>(Ljava/lang/String;Ljava/lang/Object;[Lcom/mediatek/ngin3d/Property;)V

    sput-object v0, Lcom/mediatek/ngin3d/Plane;->PROP_SIZE:Lcom/mediatek/ngin3d/Property;

    .line 96
    sget-object v0, Lcom/mediatek/ngin3d/Plane;->PROP_POSITION:Lcom/mediatek/ngin3d/Property;

    new-array v1, v5, [Lcom/mediatek/ngin3d/Property;

    sget-object v2, Lcom/mediatek/ngin3d/Plane;->PROP_ANCHOR_POINT:Lcom/mediatek/ngin3d/Property;

    aput-object v2, v1, v4

    invoke-virtual {v0, v1}, Lcom/mediatek/ngin3d/Property;->addDependsOn([Lcom/mediatek/ngin3d/Property;)V

    .line 102
    new-instance v0, Lcom/mediatek/ngin3d/Property;

    const-string v1, "src_rect"

    const/4 v2, 0x0

    new-array v3, v4, [Lcom/mediatek/ngin3d/Property;

    invoke-direct {v0, v1, v2, v3}, Lcom/mediatek/ngin3d/Property;-><init>(Ljava/lang/String;Ljava/lang/Object;[Lcom/mediatek/ngin3d/Property;)V

    sput-object v0, Lcom/mediatek/ngin3d/Plane;->PROP_SRC_RECT:Lcom/mediatek/ngin3d/Property;

    .line 104
    new-instance v0, Lcom/mediatek/ngin3d/Property;

    const-string v1, "double_sided"

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    new-array v3, v4, [Lcom/mediatek/ngin3d/Property;

    invoke-direct {v0, v1, v2, v3}, Lcom/mediatek/ngin3d/Property;-><init>(Ljava/lang/String;Ljava/lang/Object;[Lcom/mediatek/ngin3d/Property;)V

    sput-object v0, Lcom/mediatek/ngin3d/Plane;->PROP_DOUBLE_SIDED:Lcom/mediatek/ngin3d/Property;

    .line 50
    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .prologue
    .line 59
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/mediatek/ngin3d/Plane;-><init>(Z)V

    .line 60
    return-void
.end method

.method public constructor <init>(Z)V
    .locals 2
    .param p1, "isYUp"    # Z

    .prologue
    const/high16 v1, 0x3f000000    # 0.5f

    .line 62
    invoke-direct {p0}, Lcom/mediatek/ngin3d/Actor;-><init>()V

    .line 63
    new-instance v0, Lcom/mediatek/ngin3d/Point;

    invoke-direct {v0, v1, v1}, Lcom/mediatek/ngin3d/Point;-><init>(FF)V

    invoke-virtual {p0, v0}, Lcom/mediatek/ngin3d/Plane;->setAnchorPoint(Lcom/mediatek/ngin3d/Point;)V

    .line 64
    iput-boolean p1, p0, Lcom/mediatek/ngin3d/Plane;->mIsYUp:Z

    .line 65
    return-void
.end method

.method public static create(Lcom/mediatek/ngin3d/Dimension;)Lcom/mediatek/ngin3d/Plane;
    .locals 1
    .param p0, "size"    # Lcom/mediatek/ngin3d/Dimension;

    .prologue
    .line 156
    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/mediatek/ngin3d/Plane;->create(Lcom/mediatek/ngin3d/Dimension;Z)Lcom/mediatek/ngin3d/Plane;

    move-result-object v0

    return-object v0
.end method

.method public static create(Lcom/mediatek/ngin3d/Dimension;Z)Lcom/mediatek/ngin3d/Plane;
    .locals 1
    .param p0, "size"    # Lcom/mediatek/ngin3d/Dimension;
    .param p1, "isYUp"    # Z

    .prologue
    .line 165
    invoke-static {p1}, Lcom/mediatek/ngin3d/Plane;->create(Z)Lcom/mediatek/ngin3d/Plane;

    move-result-object v0

    .line 166
    .local v0, "plane":Lcom/mediatek/ngin3d/Plane;
    invoke-virtual {v0, p0}, Lcom/mediatek/ngin3d/Plane;->setSize(Lcom/mediatek/ngin3d/Dimension;)V

    .line 167
    return-object v0
.end method

.method public static create(Z)Lcom/mediatek/ngin3d/Plane;
    .locals 1
    .param p0, "isYUp"    # Z

    .prologue
    .line 148
    new-instance v0, Lcom/mediatek/ngin3d/Plane;

    invoke-direct {v0, p0}, Lcom/mediatek/ngin3d/Plane;-><init>(Z)V

    return-object v0
.end method

.method private setPlaneSourceExtFromPlane(Lcom/mediatek/ngin3d/presentation/ImageDisplay;Ljava/lang/String;Lcom/mediatek/ngin3d/Plane;)V
    .locals 2
    .param p1, "imageDisplay"    # Lcom/mediatek/ngin3d/presentation/ImageDisplay;
    .param p2, "name"    # Ljava/lang/String;
    .param p3, "srcPlane"    # Lcom/mediatek/ngin3d/Plane;

    .prologue
    .line 297
    invoke-virtual {p3}, Lcom/mediatek/ngin3d/Plane;->getPresentation()Lcom/mediatek/ngin3d/presentation/ImageDisplay;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 298
    invoke-virtual {p3}, Lcom/mediatek/ngin3d/Plane;->getPresentation()Lcom/mediatek/ngin3d/presentation/ImageDisplay;

    move-result-object v0

    invoke-interface {v0}, Lcom/mediatek/ngin3d/presentation/ImageDisplay;->getTexture2D()Lcom/mediatek/j3m/Texture2D;

    move-result-object v0

    invoke-interface {p1, p2, v0}, Lcom/mediatek/ngin3d/presentation/ImageDisplay;->setTexture2DExt(Ljava/lang/String;Lcom/mediatek/j3m/Texture2D;)V

    .line 302
    :goto_0
    return-void

    .line 300
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "source_ext_texture2d."

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/mediatek/ngin3d/Plane;->touchProperty(Ljava/lang/String;)V

    goto :goto_0
.end method


# virtual methods
.method protected applyValue(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;)Z
    .locals 11
    .param p1, "property"    # Lcom/mediatek/ngin3d/Property;
    .param p2, "value"    # Ljava/lang/Object;

    .prologue
    const/4 v8, 0x0

    const/4 v7, 0x1

    .line 106
    invoke-super {p0, p1, p2}, Lcom/mediatek/ngin3d/Actor;->applyValue(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_1

    .line 140
    .end local p2    # "value":Ljava/lang/Object;
    :cond_0
    :goto_0
    return v7

    .line 110
    .restart local p2    # "value":Ljava/lang/Object;
    :cond_1
    instance-of v9, p1, Lcom/mediatek/ngin3d/KeyPathProperty;

    if-eqz v9, :cond_3

    move-object v2, p1

    .line 111
    check-cast v2, Lcom/mediatek/ngin3d/KeyPathProperty;

    .line 112
    .local v2, "kp":Lcom/mediatek/ngin3d/KeyPathProperty;
    invoke-virtual {v2, v8}, Lcom/mediatek/ngin3d/KeyPathProperty;->getKey(I)Ljava/lang/String;

    move-result-object v5

    .line 113
    .local v5, "propertyName":Ljava/lang/String;
    const-string v3, ""

    .line 114
    .local v3, "nodeName":Ljava/lang/String;
    invoke-virtual {v2}, Lcom/mediatek/ngin3d/KeyPathProperty;->getKeyPathLength()I

    move-result v9

    const/4 v10, 0x2

    if-lt v9, v10, :cond_2

    .line 115
    invoke-virtual {v2, v7}, Lcom/mediatek/ngin3d/KeyPathProperty;->getKey(I)Ljava/lang/String;

    move-result-object v3

    .line 117
    :cond_2
    const-string v9, "source_ext_texture2d"

    invoke-virtual {v5, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_7

    .line 118
    if-eqz p2, :cond_0

    instance-of v8, p2, Lcom/mediatek/ngin3d/Plane;

    if-eqz v8, :cond_0

    .line 119
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/Plane;->getPresentation()Lcom/mediatek/ngin3d/presentation/ImageDisplay;

    move-result-object v8

    check-cast p2, Lcom/mediatek/ngin3d/Plane;

    .end local p2    # "value":Ljava/lang/Object;
    invoke-direct {p0, v8, v3, p2}, Lcom/mediatek/ngin3d/Plane;->setPlaneSourceExtFromPlane(Lcom/mediatek/ngin3d/presentation/ImageDisplay;Ljava/lang/String;Lcom/mediatek/ngin3d/Plane;)V

    goto :goto_0

    .line 123
    .end local v2    # "kp":Lcom/mediatek/ngin3d/KeyPathProperty;
    .end local v3    # "nodeName":Ljava/lang/String;
    .end local v5    # "propertyName":Ljava/lang/String;
    .restart local p2    # "value":Ljava/lang/Object;
    :cond_3
    sget-object v9, Lcom/mediatek/ngin3d/Plane;->PROP_SRC_RECT:Lcom/mediatek/ngin3d/Property;

    invoke-virtual {p1, v9}, Lcom/mediatek/ngin3d/Property;->sameInstance(Lcom/mediatek/ngin3d/Property;)Z

    move-result v9

    if-eqz v9, :cond_4

    move-object v0, p2

    .line 124
    check-cast v0, Lcom/mediatek/ngin3d/Box;

    .line 125
    .local v0, "box":Lcom/mediatek/ngin3d/Box;
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/Plane;->getPresentation()Lcom/mediatek/ngin3d/presentation/ImageDisplay;

    move-result-object v8

    invoke-interface {v8, v0}, Lcom/mediatek/ngin3d/presentation/ImageDisplay;->setSourceRect(Lcom/mediatek/ngin3d/Box;)V

    goto :goto_0

    .line 127
    .end local v0    # "box":Lcom/mediatek/ngin3d/Box;
    :cond_4
    sget-object v9, Lcom/mediatek/ngin3d/Plane;->PROP_ANCHOR_POINT:Lcom/mediatek/ngin3d/Property;

    invoke-virtual {p1, v9}, Lcom/mediatek/ngin3d/Property;->sameInstance(Lcom/mediatek/ngin3d/Property;)Z

    move-result v9

    if-eqz v9, :cond_5

    move-object v4, p2

    .line 128
    check-cast v4, Lcom/mediatek/ngin3d/Point;

    .line 129
    .local v4, "point":Lcom/mediatek/ngin3d/Point;
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/Plane;->getPresentation()Lcom/mediatek/ngin3d/presentation/ImageDisplay;

    move-result-object v8

    invoke-interface {v8, v4}, Lcom/mediatek/ngin3d/presentation/ImageDisplay;->setAnchorPoint(Lcom/mediatek/ngin3d/Point;)V

    goto :goto_0

    .line 131
    .end local v4    # "point":Lcom/mediatek/ngin3d/Point;
    :cond_5
    sget-object v9, Lcom/mediatek/ngin3d/Plane;->PROP_SIZE:Lcom/mediatek/ngin3d/Property;

    invoke-virtual {p1, v9}, Lcom/mediatek/ngin3d/Property;->sameInstance(Lcom/mediatek/ngin3d/Property;)Z

    move-result v9

    if-eqz v9, :cond_6

    move-object v6, p2

    .line 132
    check-cast v6, Lcom/mediatek/ngin3d/Dimension;

    .line 133
    .local v6, "size":Lcom/mediatek/ngin3d/Dimension;
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/Plane;->getPresentation()Lcom/mediatek/ngin3d/presentation/ImageDisplay;

    move-result-object v8

    invoke-interface {v8, v6}, Lcom/mediatek/ngin3d/presentation/ImageDisplay;->setSize(Lcom/mediatek/ngin3d/Dimension;)V

    goto :goto_0

    .line 135
    .end local v6    # "size":Lcom/mediatek/ngin3d/Dimension;
    :cond_6
    sget-object v9, Lcom/mediatek/ngin3d/Plane;->PROP_DOUBLE_SIDED:Lcom/mediatek/ngin3d/Property;

    invoke-virtual {p1, v9}, Lcom/mediatek/ngin3d/Property;->sameInstance(Lcom/mediatek/ngin3d/Property;)Z

    move-result v9

    if-eqz v9, :cond_7

    move-object v1, p2

    .line 136
    check-cast v1, Ljava/lang/Boolean;

    .line 137
    .local v1, "enable":Ljava/lang/Boolean;
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/Plane;->getPresentation()Lcom/mediatek/ngin3d/presentation/ImageDisplay;

    move-result-object v8

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v9

    invoke-interface {v8, v9}, Lcom/mediatek/ngin3d/presentation/ImageDisplay;->enableDoubleSided(Z)V

    goto :goto_0

    .end local v1    # "enable":Ljava/lang/Boolean;
    :cond_7
    move v7, v8

    .line 140
    goto/16 :goto_0
.end method

.method protected attachToRenderLayer(Lcom/mediatek/ngin3d/presentation/RenderLayer;)V
    .locals 1
    .param p1, "layer"    # Lcom/mediatek/ngin3d/presentation/RenderLayer;

    .prologue
    .line 223
    iget-object v0, p0, Lcom/mediatek/ngin3d/Plane;->mPresentation:Lcom/mediatek/ngin3d/presentation/Presentation;

    if-nez v0, :cond_0

    .line 224
    iput-object p1, p0, Lcom/mediatek/ngin3d/Plane;->mRenderLayerForAttachment:Lcom/mediatek/ngin3d/presentation/RenderLayer;

    .line 228
    :goto_0
    return-void

    .line 226
    :cond_0
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/Plane;->getPresentation()Lcom/mediatek/ngin3d/presentation/ImageDisplay;

    move-result-object v0

    invoke-interface {p1, v0}, Lcom/mediatek/ngin3d/presentation/RenderLayer;->setRenderTarget(Lcom/mediatek/ngin3d/presentation/ImageDisplay;)V

    goto :goto_0
.end method

.method protected createPresentation(Lcom/mediatek/ngin3d/presentation/PresentationEngine;)Lcom/mediatek/ngin3d/presentation/ImageDisplay;
    .locals 2
    .param p1, "engine"    # Lcom/mediatek/ngin3d/presentation/PresentationEngine;

    .prologue
    .line 72
    iget-boolean v1, p0, Lcom/mediatek/ngin3d/Plane;->mIsYUp:Z

    invoke-interface {p1, v1}, Lcom/mediatek/ngin3d/presentation/PresentationEngine;->createImageDisplay(Z)Lcom/mediatek/ngin3d/presentation/ImageDisplay;

    move-result-object v0

    .line 73
    .local v0, "imageDisplay":Lcom/mediatek/ngin3d/presentation/ImageDisplay;
    iget-object v1, p0, Lcom/mediatek/ngin3d/Plane;->mRenderLayerForAttachment:Lcom/mediatek/ngin3d/presentation/RenderLayer;

    if-eqz v1, :cond_0

    .line 74
    iget-object v1, p0, Lcom/mediatek/ngin3d/Plane;->mRenderLayerForAttachment:Lcom/mediatek/ngin3d/presentation/RenderLayer;

    invoke-interface {v1, v0}, Lcom/mediatek/ngin3d/presentation/RenderLayer;->setRenderTarget(Lcom/mediatek/ngin3d/presentation/ImageDisplay;)V

    .line 75
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/mediatek/ngin3d/Plane;->mRenderLayerForAttachment:Lcom/mediatek/ngin3d/presentation/RenderLayer;

    .line 77
    :cond_0
    return-object v0
.end method

.method protected bridge synthetic createPresentation(Lcom/mediatek/ngin3d/presentation/PresentationEngine;)Lcom/mediatek/ngin3d/presentation/Presentation;
    .locals 1

    .prologue
    .line 1
    invoke-virtual {p0, p1}, Lcom/mediatek/ngin3d/Plane;->createPresentation(Lcom/mediatek/ngin3d/presentation/PresentationEngine;)Lcom/mediatek/ngin3d/presentation/ImageDisplay;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic dumpProperties()Ljava/lang/String;
    .locals 1

    .prologue
    .line 1
    invoke-super {p0}, Lcom/mediatek/ngin3d/Actor;->dumpProperties()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic dumpProperties(Z)Ljava/lang/String;
    .locals 1

    .prologue
    .line 1
    invoke-super {p0, p1}, Lcom/mediatek/ngin3d/Actor;->dumpProperties(Z)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getAnchorPoint()Lcom/mediatek/ngin3d/Point;
    .locals 6

    .prologue
    .line 270
    sget-object v2, Lcom/mediatek/ngin3d/Plane;->PROP_ANCHOR_POINT:Lcom/mediatek/ngin3d/Property;

    invoke-virtual {p0, v2}, Lcom/mediatek/ngin3d/Plane;->getValue(Lcom/mediatek/ngin3d/Property;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mediatek/ngin3d/Point;

    .line 272
    .local v0, "point":Lcom/mediatek/ngin3d/Point;
    instance-of v2, v0, Lcom/mediatek/ngin3d/ImmutablePoint;

    if-eqz v2, :cond_0

    .line 273
    new-instance v1, Lcom/mediatek/ngin3d/Point;

    iget v2, v0, Lcom/mediatek/ngin3d/Point;->x:F

    iget v3, v0, Lcom/mediatek/ngin3d/Point;->y:F

    iget v4, v0, Lcom/mediatek/ngin3d/Point;->z:F

    iget-boolean v5, v0, Lcom/mediatek/ngin3d/Point;->isNormalized:Z

    invoke-direct {v1, v2, v3, v4, v5}, Lcom/mediatek/ngin3d/Point;-><init>(FFFZ)V

    .line 274
    .end local v0    # "point":Lcom/mediatek/ngin3d/Point;
    .local v1, "point":Lcom/mediatek/ngin3d/Point;
    invoke-virtual {p0, v1}, Lcom/mediatek/ngin3d/Plane;->setAnchorPoint(Lcom/mediatek/ngin3d/Point;)V

    move-object v0, v1

    .line 276
    .end local v1    # "point":Lcom/mediatek/ngin3d/Point;
    .restart local v0    # "point":Lcom/mediatek/ngin3d/Point;
    :cond_0
    return-object v0
.end method

.method public bridge synthetic getKeyPathValue(Ljava/lang/String;)Ljava/lang/Object;
    .locals 1

    .prologue
    .line 1
    invoke-super {p0, p1}, Lcom/mediatek/ngin3d/Actor;->getKeyPathValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public getPresentation()Lcom/mediatek/ngin3d/presentation/ImageDisplay;
    .locals 1

    .prologue
    .line 239
    iget-object v0, p0, Lcom/mediatek/ngin3d/Plane;->mPresentation:Lcom/mediatek/ngin3d/presentation/Presentation;

    check-cast v0, Lcom/mediatek/ngin3d/presentation/ImageDisplay;

    return-object v0
.end method

.method public bridge synthetic getPresentation()Lcom/mediatek/ngin3d/presentation/Presentation;
    .locals 1

    .prologue
    .line 1
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/Plane;->getPresentation()Lcom/mediatek/ngin3d/presentation/ImageDisplay;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic getProperty(Ljava/lang/String;)Lcom/mediatek/ngin3d/Property;
    .locals 1

    .prologue
    .line 1
    invoke-super {p0, p1}, Lcom/mediatek/ngin3d/Actor;->getProperty(Ljava/lang/String;)Lcom/mediatek/ngin3d/Property;

    move-result-object v0

    return-object v0
.end method

.method public getSize()Lcom/mediatek/ngin3d/Dimension;
    .locals 1

    .prologue
    .line 186
    sget-object v0, Lcom/mediatek/ngin3d/Plane;->PROP_SIZE:Lcom/mediatek/ngin3d/Property;

    invoke-virtual {p0, v0}, Lcom/mediatek/ngin3d/Plane;->getValue(Lcom/mediatek/ngin3d/Property;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mediatek/ngin3d/Dimension;

    return-object v0
.end method

.method public getSourceRect()Lcom/mediatek/ngin3d/Box;
    .locals 1

    .prologue
    .line 200
    sget-object v0, Lcom/mediatek/ngin3d/Plane;->PROP_SRC_RECT:Lcom/mediatek/ngin3d/Property;

    invoke-virtual {p0, v0}, Lcom/mediatek/ngin3d/Plane;->getValue(Lcom/mediatek/ngin3d/Property;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mediatek/ngin3d/Box;

    return-object v0
.end method

.method public bridge synthetic getValue(Lcom/mediatek/ngin3d/Property;)Ljava/lang/Object;
    .locals 1

    .prologue
    .line 1
    invoke-super {p0, p1}, Lcom/mediatek/ngin3d/Actor;->getValue(Lcom/mediatek/ngin3d/Property;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final setAnchorPoint(Lcom/mediatek/ngin3d/Point;)V
    .locals 3
    .param p1, "anchorPoint"    # Lcom/mediatek/ngin3d/Point;

    .prologue
    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v1, 0x0

    .line 257
    iget v0, p1, Lcom/mediatek/ngin3d/Point;->x:F

    cmpg-float v0, v0, v1

    if-ltz v0, :cond_0

    iget v0, p1, Lcom/mediatek/ngin3d/Point;->x:F

    cmpl-float v0, v0, v2

    if-lez v0, :cond_1

    .line 258
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "x must be >= 0 and <= 1"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 259
    :cond_1
    iget v0, p1, Lcom/mediatek/ngin3d/Point;->y:F

    cmpg-float v0, v0, v1

    if-ltz v0, :cond_2

    iget v0, p1, Lcom/mediatek/ngin3d/Point;->y:F

    cmpl-float v0, v0, v2

    if-lez v0, :cond_3

    .line 260
    :cond_2
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "y must be >= 0 and <= 1"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 262
    :cond_3
    sget-object v0, Lcom/mediatek/ngin3d/Plane;->PROP_ANCHOR_POINT:Lcom/mediatek/ngin3d/Property;

    invoke-virtual {p0, v0, p1}, Lcom/mediatek/ngin3d/Plane;->setValueInTransaction(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;)Z

    .line 263
    return-void
.end method

.method public setDoubleSided(Z)V
    .locals 2
    .param p1, "enable"    # Z

    .prologue
    .line 213
    sget-object v0, Lcom/mediatek/ngin3d/Plane;->PROP_DOUBLE_SIDED:Lcom/mediatek/ngin3d/Property;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/mediatek/ngin3d/Plane;->setValue(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;)Z

    .line 214
    return-void
.end method

.method public setSize(Lcom/mediatek/ngin3d/Dimension;)V
    .locals 2
    .param p1, "size"    # Lcom/mediatek/ngin3d/Dimension;

    .prologue
    const/4 v1, 0x0

    .line 175
    iget v0, p1, Lcom/mediatek/ngin3d/Dimension;->width:F

    cmpg-float v0, v0, v1

    if-ltz v0, :cond_0

    iget v0, p1, Lcom/mediatek/ngin3d/Dimension;->height:F

    cmpg-float v0, v0, v1

    if-gez v0, :cond_1

    .line 176
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "negative value"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 178
    :cond_1
    sget-object v0, Lcom/mediatek/ngin3d/Plane;->PROP_SIZE:Lcom/mediatek/ngin3d/Property;

    invoke-virtual {p0, v0, p1}, Lcom/mediatek/ngin3d/Plane;->setValueInTransaction(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;)Z

    .line 179
    return-void
.end method

.method public setSourceRect(Lcom/mediatek/ngin3d/Box;)V
    .locals 1
    .param p1, "srcRect"    # Lcom/mediatek/ngin3d/Box;

    .prologue
    .line 193
    sget-object v0, Lcom/mediatek/ngin3d/Plane;->PROP_SRC_RECT:Lcom/mediatek/ngin3d/Property;

    invoke-virtual {p0, v0, p1}, Lcom/mediatek/ngin3d/Plane;->setValueInTransaction(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;)Z

    .line 194
    return-void
.end method

.method public setTexture2DExt(Ljava/lang/String;Lcom/mediatek/ngin3d/Plane;)V
    .locals 2
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "srcPlane"    # Lcom/mediatek/ngin3d/Plane;

    .prologue
    .line 285
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/Plane;->getPresentation()Lcom/mediatek/ngin3d/presentation/ImageDisplay;

    move-result-object v0

    if-eqz v0, :cond_0

    if-eqz p2, :cond_0

    .line 286
    invoke-virtual {p2}, Lcom/mediatek/ngin3d/Plane;->getPresentation()Lcom/mediatek/ngin3d/presentation/ImageDisplay;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p2}, Lcom/mediatek/ngin3d/Plane;->getPresentation()Lcom/mediatek/ngin3d/presentation/ImageDisplay;

    move-result-object v0

    invoke-interface {v0}, Lcom/mediatek/ngin3d/presentation/ImageDisplay;->getTexture2D()Lcom/mediatek/j3m/Texture2D;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 287
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/Plane;->getPresentation()Lcom/mediatek/ngin3d/presentation/ImageDisplay;

    move-result-object v0

    invoke-virtual {p2}, Lcom/mediatek/ngin3d/Plane;->getPresentation()Lcom/mediatek/ngin3d/presentation/ImageDisplay;

    move-result-object v1

    invoke-interface {v1}, Lcom/mediatek/ngin3d/presentation/ImageDisplay;->getTexture2D()Lcom/mediatek/j3m/Texture2D;

    move-result-object v1

    invoke-interface {v0, p1, v1}, Lcom/mediatek/ngin3d/presentation/ImageDisplay;->setTexture2DExt(Ljava/lang/String;Lcom/mediatek/j3m/Texture2D;)V

    .line 291
    :goto_0
    return-void

    .line 289
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "source_ext_texture2d."

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0, p2}, Lcom/mediatek/ngin3d/Plane;->setKeyPathValue(Ljava/lang/String;Ljava/lang/Object;)Z

    goto :goto_0
.end method

.method public bridge synthetic touchProperty(Lcom/mediatek/ngin3d/Property;)V
    .locals 0

    .prologue
    .line 1
    invoke-super {p0, p1}, Lcom/mediatek/ngin3d/Actor;->touchProperty(Lcom/mediatek/ngin3d/Property;)V

    return-void
.end method

.method public bridge synthetic touchProperty(Ljava/lang/String;)V
    .locals 0

    .prologue
    .line 1
    invoke-super {p0, p1}, Lcom/mediatek/ngin3d/Actor;->touchProperty(Ljava/lang/String;)V

    return-void
.end method
