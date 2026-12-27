.class public final Lcom/mediatek/ngin3d/Glo3D;
.super Lcom/mediatek/ngin3d/Object3D;
.source "Glo3D.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .prologue
    .line 53
    invoke-direct {p0}, Lcom/mediatek/ngin3d/Object3D;-><init>()V

    .line 55
    return-void
.end method

.method public static createFromAsset(Ljava/lang/String;)Lcom/mediatek/ngin3d/Glo3D;
    .locals 1
    .param p0, "assetname"    # Ljava/lang/String;

    .prologue
    .line 89
    new-instance v0, Lcom/mediatek/ngin3d/Glo3D;

    invoke-direct {v0}, Lcom/mediatek/ngin3d/Glo3D;-><init>()V

    .line 90
    .local v0, "glo3D":Lcom/mediatek/ngin3d/Glo3D;
    invoke-virtual {v0, p0}, Lcom/mediatek/ngin3d/Glo3D;->setObjectFromAsset(Ljava/lang/String;)V

    .line 91
    return-object v0
.end method

.method public static createFromFile(Ljava/lang/String;)Lcom/mediatek/ngin3d/Glo3D;
    .locals 1
    .param p0, "filename"    # Ljava/lang/String;

    .prologue
    .line 64
    new-instance v0, Lcom/mediatek/ngin3d/Glo3D;

    invoke-direct {v0}, Lcom/mediatek/ngin3d/Glo3D;-><init>()V

    .line 65
    .local v0, "glo3D":Lcom/mediatek/ngin3d/Glo3D;
    invoke-virtual {v0, p0}, Lcom/mediatek/ngin3d/Glo3D;->setObjectFromFile(Ljava/lang/String;)V

    .line 66
    return-object v0
.end method

.method public static createFromResource(Landroid/content/res/Resources;I)Lcom/mediatek/ngin3d/Glo3D;
    .locals 1
    .param p0, "resources"    # Landroid/content/res/Resources;
    .param p1, "resId"    # I

    .prologue
    .line 77
    new-instance v0, Lcom/mediatek/ngin3d/Glo3D;

    invoke-direct {v0}, Lcom/mediatek/ngin3d/Glo3D;-><init>()V

    .line 78
    .local v0, "glo3D":Lcom/mediatek/ngin3d/Glo3D;
    invoke-virtual {v0, p0, p1}, Lcom/mediatek/ngin3d/Glo3D;->setObjectFromResource(Landroid/content/res/Resources;I)V

    .line 79
    return-object v0
.end method


# virtual methods
.method public bridge synthetic dumpProperties()Ljava/lang/String;
    .locals 1

    .prologue
    .line 1
    invoke-super {p0}, Lcom/mediatek/ngin3d/Object3D;->dumpProperties()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic dumpProperties(Z)Ljava/lang/String;
    .locals 1

    .prologue
    .line 1
    invoke-super {p0, p1}, Lcom/mediatek/ngin3d/Object3D;->dumpProperties(Z)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic getKeyPathValue(Ljava/lang/String;)Ljava/lang/Object;
    .locals 1

    .prologue
    .line 1
    invoke-super {p0, p1}, Lcom/mediatek/ngin3d/Object3D;->getKeyPathValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic getProperty(Ljava/lang/String;)Lcom/mediatek/ngin3d/Property;
    .locals 1

    .prologue
    .line 1
    invoke-super {p0, p1}, Lcom/mediatek/ngin3d/Object3D;->getProperty(Ljava/lang/String;)Lcom/mediatek/ngin3d/Property;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic getValue(Lcom/mediatek/ngin3d/Property;)Ljava/lang/Object;
    .locals 1

    .prologue
    .line 1
    invoke-super {p0, p1}, Lcom/mediatek/ngin3d/Object3D;->getValue(Lcom/mediatek/ngin3d/Property;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic touchProperty(Lcom/mediatek/ngin3d/Property;)V
    .locals 0

    .prologue
    .line 1
    invoke-super {p0, p1}, Lcom/mediatek/ngin3d/Object3D;->touchProperty(Lcom/mediatek/ngin3d/Property;)V

    return-void
.end method

.method public bridge synthetic touchProperty(Ljava/lang/String;)V
    .locals 0

    .prologue
    .line 1
    invoke-super {p0, p1}, Lcom/mediatek/ngin3d/Object3D;->touchProperty(Ljava/lang/String;)V

    return-void
.end method
