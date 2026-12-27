.class public final Lcom/mediatek/ngin3d/Sphere;
.super Lcom/mediatek/ngin3d/Basic3D;
.source "Sphere.java"


# annotations
.annotation runtime Ljava/lang/Deprecated;
.end annotation


# direct methods
.method private constructor <init>(Z)V
    .locals 1
    .param p1, "isYUp"    # Z

    .prologue
    .line 59
    const/4 v0, 0x0

    invoke-direct {p0, v0, p1}, Lcom/mediatek/ngin3d/Basic3D;-><init>(IZ)V

    .line 60
    return-void
.end method

.method public static createFromBitmap(Landroid/graphics/Bitmap;)Lcom/mediatek/ngin3d/Sphere;
    .locals 1
    .param p0, "bitmap"    # Landroid/graphics/Bitmap;

    .prologue
    .line 92
    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/mediatek/ngin3d/Sphere;->createFromBitmap(Landroid/graphics/Bitmap;Z)Lcom/mediatek/ngin3d/Sphere;

    move-result-object v0

    return-object v0
.end method

.method public static createFromBitmap(Landroid/graphics/Bitmap;Z)Lcom/mediatek/ngin3d/Sphere;
    .locals 1
    .param p0, "bitmap"    # Landroid/graphics/Bitmap;
    .param p1, "isYUp"    # Z

    .prologue
    .line 102
    new-instance v0, Lcom/mediatek/ngin3d/Sphere;

    invoke-direct {v0, p1}, Lcom/mediatek/ngin3d/Sphere;-><init>(Z)V

    .line 103
    .local v0, "sphere":Lcom/mediatek/ngin3d/Sphere;
    invoke-virtual {v0, p0}, Lcom/mediatek/ngin3d/Sphere;->setImageFromBitmap(Landroid/graphics/Bitmap;)V

    .line 104
    return-object v0
.end method

.method public static createFromFile(Ljava/lang/String;)Lcom/mediatek/ngin3d/Sphere;
    .locals 1
    .param p0, "filename"    # Ljava/lang/String;

    .prologue
    .line 71
    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/mediatek/ngin3d/Sphere;->createFromFile(Ljava/lang/String;Z)Lcom/mediatek/ngin3d/Sphere;

    move-result-object v0

    return-object v0
.end method

.method public static createFromFile(Ljava/lang/String;Z)Lcom/mediatek/ngin3d/Sphere;
    .locals 1
    .param p0, "filename"    # Ljava/lang/String;
    .param p1, "isYUp"    # Z

    .prologue
    .line 81
    new-instance v0, Lcom/mediatek/ngin3d/Sphere;

    invoke-direct {v0, p1}, Lcom/mediatek/ngin3d/Sphere;-><init>(Z)V

    .line 82
    .local v0, "sphere":Lcom/mediatek/ngin3d/Sphere;
    invoke-virtual {v0, p0}, Lcom/mediatek/ngin3d/Sphere;->setImageFromFile(Ljava/lang/String;)V

    .line 83
    return-object v0
.end method

.method public static createFromResource(Landroid/content/res/Resources;I)Lcom/mediatek/ngin3d/Sphere;
    .locals 1
    .param p0, "resources"    # Landroid/content/res/Resources;
    .param p1, "resId"    # I

    .prologue
    .line 114
    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Lcom/mediatek/ngin3d/Sphere;->createFromResource(Landroid/content/res/Resources;IZ)Lcom/mediatek/ngin3d/Sphere;

    move-result-object v0

    return-object v0
.end method

.method public static createFromResource(Landroid/content/res/Resources;IZ)Lcom/mediatek/ngin3d/Sphere;
    .locals 1
    .param p0, "resources"    # Landroid/content/res/Resources;
    .param p1, "resId"    # I
    .param p2, "isYUp"    # Z

    .prologue
    .line 125
    new-instance v0, Lcom/mediatek/ngin3d/Sphere;

    invoke-direct {v0, p2}, Lcom/mediatek/ngin3d/Sphere;-><init>(Z)V

    .line 126
    .local v0, "sphere":Lcom/mediatek/ngin3d/Sphere;
    invoke-virtual {v0, p0, p1}, Lcom/mediatek/ngin3d/Sphere;->setImageFromResource(Landroid/content/res/Resources;I)V

    .line 127
    return-object v0
.end method


# virtual methods
.method public bridge synthetic dumpProperties()Ljava/lang/String;
    .locals 1

    .prologue
    .line 1
    invoke-super {p0}, Lcom/mediatek/ngin3d/Basic3D;->dumpProperties()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic dumpProperties(Z)Ljava/lang/String;
    .locals 1

    .prologue
    .line 1
    invoke-super {p0, p1}, Lcom/mediatek/ngin3d/Basic3D;->dumpProperties(Z)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic getKeyPathValue(Ljava/lang/String;)Ljava/lang/Object;
    .locals 1

    .prologue
    .line 1
    invoke-super {p0, p1}, Lcom/mediatek/ngin3d/Basic3D;->getKeyPathValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic getProperty(Ljava/lang/String;)Lcom/mediatek/ngin3d/Property;
    .locals 1

    .prologue
    .line 1
    invoke-super {p0, p1}, Lcom/mediatek/ngin3d/Basic3D;->getProperty(Ljava/lang/String;)Lcom/mediatek/ngin3d/Property;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic getValue(Lcom/mediatek/ngin3d/Property;)Ljava/lang/Object;
    .locals 1

    .prologue
    .line 1
    invoke-super {p0, p1}, Lcom/mediatek/ngin3d/Basic3D;->getValue(Lcom/mediatek/ngin3d/Property;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic touchProperty(Lcom/mediatek/ngin3d/Property;)V
    .locals 0

    .prologue
    .line 1
    invoke-super {p0, p1}, Lcom/mediatek/ngin3d/Basic3D;->touchProperty(Lcom/mediatek/ngin3d/Property;)V

    return-void
.end method

.method public bridge synthetic touchProperty(Ljava/lang/String;)V
    .locals 0

    .prologue
    .line 1
    invoke-super {p0, p1}, Lcom/mediatek/ngin3d/Basic3D;->touchProperty(Ljava/lang/String;)V

    return-void
.end method
