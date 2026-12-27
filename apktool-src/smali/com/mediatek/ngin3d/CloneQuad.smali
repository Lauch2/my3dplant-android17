.class public final Lcom/mediatek/ngin3d/CloneQuad;
.super Lcom/mediatek/ngin3d/Plane;
.source "CloneQuad.java"


# static fields
.field static final PROP_PLANE_SRC:Lcom/mediatek/ngin3d/Property;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mediatek/ngin3d/Property",
            "<",
            "Lcom/mediatek/ngin3d/Plane;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private hasSetMaterial:Z


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .prologue
    .line 50
    new-instance v0, Lcom/mediatek/ngin3d/Property;

    const-string v1, "plane_source"

    const/4 v2, 0x0

    const/4 v3, 0x0

    new-array v3, v3, [Lcom/mediatek/ngin3d/Property;

    invoke-direct {v0, v1, v2, v3}, Lcom/mediatek/ngin3d/Property;-><init>(Ljava/lang/String;Ljava/lang/Object;[Lcom/mediatek/ngin3d/Property;)V

    sput-object v0, Lcom/mediatek/ngin3d/CloneQuad;->PROP_PLANE_SRC:Lcom/mediatek/ngin3d/Property;

    .line 49
    return-void
.end method

.method public constructor <init>(Z)V
    .locals 1
    .param p1, "isYUp"    # Z

    .prologue
    .line 53
    invoke-direct {p0, p1}, Lcom/mediatek/ngin3d/Plane;-><init>(Z)V

    .line 119
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mediatek/ngin3d/CloneQuad;->hasSetMaterial:Z

    .line 54
    return-void
.end method

.method public static createFromOtherPlane(Landroid/content/Context;Lcom/mediatek/ngin3d/Plane;II)Lcom/mediatek/ngin3d/CloneQuad;
    .locals 1
    .param p0, "ctx"    # Landroid/content/Context;
    .param p1, "src"    # Lcom/mediatek/ngin3d/Plane;
    .param p2, "width"    # I
    .param p3, "height"    # I

    .prologue
    .line 67
    const/4 v0, 0x0

    invoke-static {p0, p1, p2, p3, v0}, Lcom/mediatek/ngin3d/CloneQuad;->createFromOtherPlane(Landroid/content/Context;Lcom/mediatek/ngin3d/Plane;IIZ)Lcom/mediatek/ngin3d/CloneQuad;

    move-result-object v0

    return-object v0
.end method

.method public static createFromOtherPlane(Landroid/content/Context;Lcom/mediatek/ngin3d/Plane;IIZ)Lcom/mediatek/ngin3d/CloneQuad;
    .locals 4
    .param p0, "ctx"    # Landroid/content/Context;
    .param p1, "src"    # Lcom/mediatek/ngin3d/Plane;
    .param p2, "width"    # I
    .param p3, "height"    # I
    .param p4, "isYUp"    # Z

    .prologue
    .line 82
    new-instance v1, Lcom/mediatek/ngin3d/CloneQuad;

    invoke-direct {v1, p4}, Lcom/mediatek/ngin3d/CloneQuad;-><init>(Z)V

    .line 83
    .local v1, "quad":Lcom/mediatek/ngin3d/CloneQuad;
    new-instance v0, Lcom/mediatek/ngin3d/Dimension;

    int-to-float v2, p2

    int-to-float v3, p3

    invoke-direct {v0, v2, v3}, Lcom/mediatek/ngin3d/Dimension;-><init>(FF)V

    .line 84
    .local v0, "dim":Lcom/mediatek/ngin3d/Dimension;
    instance-of v2, p1, Lcom/mediatek/ngin3d/Video;

    if-eqz v2, :cond_0

    .line 85
    const-string v2, "ngin3d#vidquad.mat"

    invoke-virtual {v1, v2}, Lcom/mediatek/ngin3d/CloneQuad;->setMaterial(Ljava/lang/String;)V

    .line 86
    sget-object v2, Lcom/mediatek/ngin3d/CloneQuad;->PROP_SIZE:Lcom/mediatek/ngin3d/Property;

    invoke-virtual {v1, v2, v0}, Lcom/mediatek/ngin3d/CloneQuad;->setValue(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;)Z

    .line 90
    :goto_0
    sget-object v2, Lcom/mediatek/ngin3d/CloneQuad;->PROP_VISIBLE:Lcom/mediatek/ngin3d/Property;

    const/4 v3, 0x1

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lcom/mediatek/ngin3d/CloneQuad;->setValue(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;)Z

    .line 91
    sget-object v2, Lcom/mediatek/ngin3d/CloneQuad;->PROP_PLANE_SRC:Lcom/mediatek/ngin3d/Property;

    invoke-virtual {v1, v2, p1}, Lcom/mediatek/ngin3d/CloneQuad;->setValue(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;)Z

    .line 92
    return-object v1

    .line 88
    :cond_0
    const-string v2, "ngin3d#quad.mat"

    invoke-virtual {v1, v2}, Lcom/mediatek/ngin3d/CloneQuad;->setMaterial(Ljava/lang/String;)V

    goto :goto_0
.end method

.method private setPlaneSourceFromPlane(Lcom/mediatek/ngin3d/presentation/ImageDisplay;Lcom/mediatek/ngin3d/Plane;)V
    .locals 4
    .param p1, "imageDisplay"    # Lcom/mediatek/ngin3d/presentation/ImageDisplay;
    .param p2, "srcPlane"    # Lcom/mediatek/ngin3d/Plane;

    .prologue
    .line 145
    invoke-virtual {p2}, Lcom/mediatek/ngin3d/Plane;->getPresentation()Lcom/mediatek/ngin3d/presentation/ImageDisplay;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 147
    iget-boolean v1, p0, Lcom/mediatek/ngin3d/CloneQuad;->hasSetMaterial:Z

    if-nez v1, :cond_0

    .line 149
    instance-of v1, p2, Lcom/mediatek/ngin3d/Video;

    if-eqz v1, :cond_2

    .line 150
    const-string v1, "ngin3d#vidquad.mat"

    invoke-virtual {p0, v1}, Lcom/mediatek/ngin3d/CloneQuad;->setMaterial(Ljava/lang/String;)V

    .line 155
    :cond_0
    :goto_0
    invoke-virtual {p2}, Lcom/mediatek/ngin3d/Plane;->getPresentation()Lcom/mediatek/ngin3d/presentation/ImageDisplay;

    move-result-object v1

    invoke-interface {v1}, Lcom/mediatek/ngin3d/presentation/ImageDisplay;->getTexture2D()Lcom/mediatek/j3m/Texture2D;

    move-result-object v0

    .line 156
    .local v0, "txt":Lcom/mediatek/j3m/Texture2D;
    if-eqz v0, :cond_3

    .line 157
    invoke-interface {p1, v0}, Lcom/mediatek/ngin3d/presentation/ImageDisplay;->setTexture2D(Lcom/mediatek/j3m/Texture2D;)V

    .line 162
    .end local v0    # "txt":Lcom/mediatek/j3m/Texture2D;
    :cond_1
    :goto_1
    return-void

    .line 152
    :cond_2
    const-string v1, "ngin3d#quad.mat"

    invoke-virtual {p0, v1}, Lcom/mediatek/ngin3d/CloneQuad;->setMaterial(Ljava/lang/String;)V

    goto :goto_0

    .line 159
    .restart local v0    # "txt":Lcom/mediatek/j3m/Texture2D;
    :cond_3
    const-string v1, "Ngin3d"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "setPlaneSourceFromPlane() "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " has null Texture2D"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1
.end method


# virtual methods
.method protected applyValue(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;)Z
    .locals 3
    .param p1, "property"    # Lcom/mediatek/ngin3d/Property;
    .param p2, "value"    # Ljava/lang/Object;

    .prologue
    const/4 v1, 0x1

    .line 104
    invoke-super {p0, p1, p2}, Lcom/mediatek/ngin3d/Plane;->applyValue(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 116
    :goto_0
    return v1

    .line 108
    :cond_0
    sget-object v2, Lcom/mediatek/ngin3d/CloneQuad;->PROP_PLANE_SRC:Lcom/mediatek/ngin3d/Property;

    invoke-virtual {p1, v2}, Lcom/mediatek/ngin3d/Property;->sameInstance(Lcom/mediatek/ngin3d/Property;)Z

    move-result v2

    if-eqz v2, :cond_1

    move-object v0, p2

    .line 109
    check-cast v0, Lcom/mediatek/ngin3d/Plane;

    .line 110
    .local v0, "src":Lcom/mediatek/ngin3d/Plane;
    if-eqz v0, :cond_1

    .line 111
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/CloneQuad;->getPresentation()Lcom/mediatek/ngin3d/presentation/ImageDisplay;

    move-result-object v2

    invoke-direct {p0, v2, v0}, Lcom/mediatek/ngin3d/CloneQuad;->setPlaneSourceFromPlane(Lcom/mediatek/ngin3d/presentation/ImageDisplay;Lcom/mediatek/ngin3d/Plane;)V

    goto :goto_0

    .line 116
    .end local v0    # "src":Lcom/mediatek/ngin3d/Plane;
    :cond_1
    const/4 v1, 0x0

    goto :goto_0
.end method

.method public bridge synthetic dumpProperties()Ljava/lang/String;
    .locals 1

    .prologue
    .line 1
    invoke-super {p0}, Lcom/mediatek/ngin3d/Plane;->dumpProperties()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic dumpProperties(Z)Ljava/lang/String;
    .locals 1

    .prologue
    .line 1
    invoke-super {p0, p1}, Lcom/mediatek/ngin3d/Plane;->dumpProperties(Z)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic getKeyPathValue(Ljava/lang/String;)Ljava/lang/Object;
    .locals 1

    .prologue
    .line 1
    invoke-super {p0, p1}, Lcom/mediatek/ngin3d/Plane;->getKeyPathValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic getProperty(Ljava/lang/String;)Lcom/mediatek/ngin3d/Property;
    .locals 1

    .prologue
    .line 1
    invoke-super {p0, p1}, Lcom/mediatek/ngin3d/Plane;->getProperty(Ljava/lang/String;)Lcom/mediatek/ngin3d/Property;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic getValue(Lcom/mediatek/ngin3d/Property;)Ljava/lang/Object;
    .locals 1

    .prologue
    .line 1
    invoke-super {p0, p1}, Lcom/mediatek/ngin3d/Plane;->getValue(Lcom/mediatek/ngin3d/Property;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public setMaterial(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .param p1, "nodeName"    # Ljava/lang/String;
    .param p2, "name"    # Ljava/lang/String;

    .prologue
    .line 133
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/mediatek/ngin3d/CloneQuad;->hasSetMaterial:Z

    .line 134
    invoke-super {p0, p1, p2}, Lcom/mediatek/ngin3d/Plane;->setMaterial(Ljava/lang/String;Ljava/lang/String;)V

    .line 135
    return-void
.end method

.method public bridge synthetic touchProperty(Lcom/mediatek/ngin3d/Property;)V
    .locals 0

    .prologue
    .line 1
    invoke-super {p0, p1}, Lcom/mediatek/ngin3d/Plane;->touchProperty(Lcom/mediatek/ngin3d/Property;)V

    return-void
.end method

.method public bridge synthetic touchProperty(Ljava/lang/String;)V
    .locals 0

    .prologue
    .line 1
    invoke-super {p0, p1}, Lcom/mediatek/ngin3d/Plane;->touchProperty(Ljava/lang/String;)V

    return-void
.end method
