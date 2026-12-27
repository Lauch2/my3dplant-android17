.class public Lcom/mediatek/ngin3d/Light;
.super Lcom/mediatek/ngin3d/Actor;
.source "Light.java"


# static fields
.field public static final PROP_AMBIENT_LEVEL:Lcom/mediatek/ngin3d/Property;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mediatek/ngin3d/Property",
            "<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field public static final PROP_ATTN_FAR:Lcom/mediatek/ngin3d/Property;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mediatek/ngin3d/Property",
            "<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field public static final PROP_ATTN_NEAR:Lcom/mediatek/ngin3d/Property;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mediatek/ngin3d/Property",
            "<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field public static final PROP_COLOR:Lcom/mediatek/ngin3d/Property;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mediatek/ngin3d/Property",
            "<",
            "Lcom/mediatek/ngin3d/Color;",
            ">;"
        }
    .end annotation
.end field

.field public static final PROP_INTENSITY:Lcom/mediatek/ngin3d/Property;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mediatek/ngin3d/Property",
            "<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field public static final PROP_IS_ATTN:Lcom/mediatek/ngin3d/Property;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mediatek/ngin3d/Property",
            "<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field public static final PROP_SPOT_INNER:Lcom/mediatek/ngin3d/Property;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mediatek/ngin3d/Property",
            "<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field public static final PROP_SPOT_OUTER:Lcom/mediatek/ngin3d/Property;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mediatek/ngin3d/Property",
            "<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field public static final PROP_TYPE:Lcom/mediatek/ngin3d/Property;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mediatek/ngin3d/Property",
            "<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field protected static final TAG:Ljava/lang/String; = "Light"


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .prologue
    const/4 v4, 0x0

    const/4 v3, 0x0

    .line 84
    new-instance v0, Lcom/mediatek/ngin3d/Property;

    const-string v1, "light_type"

    new-array v2, v3, [Lcom/mediatek/ngin3d/Property;

    invoke-direct {v0, v1, v4, v2}, Lcom/mediatek/ngin3d/Property;-><init>(Ljava/lang/String;Ljava/lang/Object;[Lcom/mediatek/ngin3d/Property;)V

    .line 83
    sput-object v0, Lcom/mediatek/ngin3d/Light;->PROP_TYPE:Lcom/mediatek/ngin3d/Property;

    .line 91
    new-instance v0, Lcom/mediatek/ngin3d/Property;

    const-string v1, "color"

    new-array v2, v3, [Lcom/mediatek/ngin3d/Property;

    invoke-direct {v0, v1, v4, v2}, Lcom/mediatek/ngin3d/Property;-><init>(Ljava/lang/String;Ljava/lang/Object;[Lcom/mediatek/ngin3d/Property;)V

    .line 90
    sput-object v0, Lcom/mediatek/ngin3d/Light;->PROP_COLOR:Lcom/mediatek/ngin3d/Property;

    .line 98
    new-instance v0, Lcom/mediatek/ngin3d/Property;

    const-string v1, "ambient_level"

    new-array v2, v3, [Lcom/mediatek/ngin3d/Property;

    invoke-direct {v0, v1, v4, v2}, Lcom/mediatek/ngin3d/Property;-><init>(Ljava/lang/String;Ljava/lang/Object;[Lcom/mediatek/ngin3d/Property;)V

    .line 97
    sput-object v0, Lcom/mediatek/ngin3d/Light;->PROP_AMBIENT_LEVEL:Lcom/mediatek/ngin3d/Property;

    .line 105
    new-instance v0, Lcom/mediatek/ngin3d/Property;

    const-string v1, "intensity"

    new-array v2, v3, [Lcom/mediatek/ngin3d/Property;

    invoke-direct {v0, v1, v4, v2}, Lcom/mediatek/ngin3d/Property;-><init>(Ljava/lang/String;Ljava/lang/Object;[Lcom/mediatek/ngin3d/Property;)V

    .line 104
    sput-object v0, Lcom/mediatek/ngin3d/Light;->PROP_INTENSITY:Lcom/mediatek/ngin3d/Property;

    .line 112
    new-instance v0, Lcom/mediatek/ngin3d/Property;

    const-string v1, "attn_near"

    new-array v2, v3, [Lcom/mediatek/ngin3d/Property;

    invoke-direct {v0, v1, v4, v2}, Lcom/mediatek/ngin3d/Property;-><init>(Ljava/lang/String;Ljava/lang/Object;[Lcom/mediatek/ngin3d/Property;)V

    .line 111
    sput-object v0, Lcom/mediatek/ngin3d/Light;->PROP_ATTN_NEAR:Lcom/mediatek/ngin3d/Property;

    .line 119
    new-instance v0, Lcom/mediatek/ngin3d/Property;

    const-string v1, "attn_far"

    new-array v2, v3, [Lcom/mediatek/ngin3d/Property;

    invoke-direct {v0, v1, v4, v2}, Lcom/mediatek/ngin3d/Property;-><init>(Ljava/lang/String;Ljava/lang/Object;[Lcom/mediatek/ngin3d/Property;)V

    .line 118
    sput-object v0, Lcom/mediatek/ngin3d/Light;->PROP_ATTN_FAR:Lcom/mediatek/ngin3d/Property;

    .line 126
    new-instance v0, Lcom/mediatek/ngin3d/Property;

    const-string v1, "spot_inner"

    new-array v2, v3, [Lcom/mediatek/ngin3d/Property;

    invoke-direct {v0, v1, v4, v2}, Lcom/mediatek/ngin3d/Property;-><init>(Ljava/lang/String;Ljava/lang/Object;[Lcom/mediatek/ngin3d/Property;)V

    .line 125
    sput-object v0, Lcom/mediatek/ngin3d/Light;->PROP_SPOT_INNER:Lcom/mediatek/ngin3d/Property;

    .line 133
    new-instance v0, Lcom/mediatek/ngin3d/Property;

    const-string v1, "spot_outer"

    new-array v2, v3, [Lcom/mediatek/ngin3d/Property;

    invoke-direct {v0, v1, v4, v2}, Lcom/mediatek/ngin3d/Property;-><init>(Ljava/lang/String;Ljava/lang/Object;[Lcom/mediatek/ngin3d/Property;)V

    .line 132
    sput-object v0, Lcom/mediatek/ngin3d/Light;->PROP_SPOT_OUTER:Lcom/mediatek/ngin3d/Property;

    .line 140
    new-instance v0, Lcom/mediatek/ngin3d/Property;

    const-string v1, "spot_is_attn"

    new-array v2, v3, [Lcom/mediatek/ngin3d/Property;

    invoke-direct {v0, v1, v4, v2}, Lcom/mediatek/ngin3d/Property;-><init>(Ljava/lang/String;Ljava/lang/Object;[Lcom/mediatek/ngin3d/Property;)V

    .line 139
    sput-object v0, Lcom/mediatek/ngin3d/Light;->PROP_IS_ATTN:Lcom/mediatek/ngin3d/Property;

    .line 50
    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .prologue
    .line 50
    invoke-direct {p0}, Lcom/mediatek/ngin3d/Actor;-><init>()V

    return-void
.end method


# virtual methods
.method protected applyValue(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;)Z
    .locals 3
    .param p1, "property"    # Lcom/mediatek/ngin3d/Property;
    .param p2, "value"    # Ljava/lang/Object;

    .prologue
    const/4 v0, 0x1

    .line 151
    invoke-super {p0, p1, p2}, Lcom/mediatek/ngin3d/Actor;->applyValue(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 187
    .end local p2    # "value":Ljava/lang/Object;
    :cond_0
    :goto_0
    return v0

    .line 155
    .restart local p2    # "value":Ljava/lang/Object;
    :cond_1
    if-eqz p2, :cond_0

    .line 158
    sget-object v1, Lcom/mediatek/ngin3d/Light;->PROP_TYPE:Lcom/mediatek/ngin3d/Property;

    invoke-virtual {p1, v1}, Lcom/mediatek/ngin3d/Property;->sameInstance(Lcom/mediatek/ngin3d/Property;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 159
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/Light;->getPresentation()Lcom/mediatek/ngin3d/presentation/ILightPresentation;

    move-result-object v1

    check-cast p2, Ljava/lang/Integer;

    .end local p2    # "value":Ljava/lang/Object;
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-interface {v1, v2}, Lcom/mediatek/ngin3d/presentation/ILightPresentation;->setType(I)V

    goto :goto_0

    .line 161
    .restart local p2    # "value":Ljava/lang/Object;
    :cond_2
    sget-object v1, Lcom/mediatek/ngin3d/Light;->PROP_COLOR:Lcom/mediatek/ngin3d/Property;

    invoke-virtual {p1, v1}, Lcom/mediatek/ngin3d/Property;->sameInstance(Lcom/mediatek/ngin3d/Property;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 162
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/Light;->getPresentation()Lcom/mediatek/ngin3d/presentation/ILightPresentation;

    move-result-object v1

    check-cast p2, Lcom/mediatek/ngin3d/Color;

    .end local p2    # "value":Ljava/lang/Object;
    invoke-interface {v1, p2}, Lcom/mediatek/ngin3d/presentation/ILightPresentation;->setColor(Lcom/mediatek/ngin3d/Color;)V

    goto :goto_0

    .line 164
    .restart local p2    # "value":Ljava/lang/Object;
    :cond_3
    sget-object v1, Lcom/mediatek/ngin3d/Light;->PROP_AMBIENT_LEVEL:Lcom/mediatek/ngin3d/Property;

    invoke-virtual {p1, v1}, Lcom/mediatek/ngin3d/Property;->sameInstance(Lcom/mediatek/ngin3d/Property;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 165
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/Light;->getPresentation()Lcom/mediatek/ngin3d/presentation/ILightPresentation;

    move-result-object v1

    check-cast p2, Ljava/lang/Float;

    .end local p2    # "value":Ljava/lang/Object;
    invoke-virtual {p2}, Ljava/lang/Float;->floatValue()F

    move-result v2

    invoke-interface {v1, v2}, Lcom/mediatek/ngin3d/presentation/ILightPresentation;->setAmbientLevel(F)V

    goto :goto_0

    .line 167
    .restart local p2    # "value":Ljava/lang/Object;
    :cond_4
    sget-object v1, Lcom/mediatek/ngin3d/Light;->PROP_INTENSITY:Lcom/mediatek/ngin3d/Property;

    invoke-virtual {p1, v1}, Lcom/mediatek/ngin3d/Property;->sameInstance(Lcom/mediatek/ngin3d/Property;)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 168
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/Light;->getPresentation()Lcom/mediatek/ngin3d/presentation/ILightPresentation;

    move-result-object v1

    check-cast p2, Ljava/lang/Float;

    .end local p2    # "value":Ljava/lang/Object;
    invoke-virtual {p2}, Ljava/lang/Float;->floatValue()F

    move-result v2

    invoke-interface {v1, v2}, Lcom/mediatek/ngin3d/presentation/ILightPresentation;->setIntensity(F)V

    goto :goto_0

    .line 170
    .restart local p2    # "value":Ljava/lang/Object;
    :cond_5
    sget-object v1, Lcom/mediatek/ngin3d/Light;->PROP_ATTN_NEAR:Lcom/mediatek/ngin3d/Property;

    invoke-virtual {p1, v1}, Lcom/mediatek/ngin3d/Property;->sameInstance(Lcom/mediatek/ngin3d/Property;)Z

    move-result v1

    if-eqz v1, :cond_6

    .line 171
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/Light;->getPresentation()Lcom/mediatek/ngin3d/presentation/ILightPresentation;

    move-result-object v1

    check-cast p2, Ljava/lang/Float;

    .end local p2    # "value":Ljava/lang/Object;
    invoke-virtual {p2}, Ljava/lang/Float;->floatValue()F

    move-result v2

    invoke-interface {v1, v2}, Lcom/mediatek/ngin3d/presentation/ILightPresentation;->setAttenuationNear(F)V

    goto :goto_0

    .line 173
    .restart local p2    # "value":Ljava/lang/Object;
    :cond_6
    sget-object v1, Lcom/mediatek/ngin3d/Light;->PROP_ATTN_FAR:Lcom/mediatek/ngin3d/Property;

    invoke-virtual {p1, v1}, Lcom/mediatek/ngin3d/Property;->sameInstance(Lcom/mediatek/ngin3d/Property;)Z

    move-result v1

    if-eqz v1, :cond_7

    .line 174
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/Light;->getPresentation()Lcom/mediatek/ngin3d/presentation/ILightPresentation;

    move-result-object v1

    check-cast p2, Ljava/lang/Float;

    .end local p2    # "value":Ljava/lang/Object;
    invoke-virtual {p2}, Ljava/lang/Float;->floatValue()F

    move-result v2

    invoke-interface {v1, v2}, Lcom/mediatek/ngin3d/presentation/ILightPresentation;->setAttenuationFar(F)V

    goto/16 :goto_0

    .line 176
    .restart local p2    # "value":Ljava/lang/Object;
    :cond_7
    sget-object v1, Lcom/mediatek/ngin3d/Light;->PROP_IS_ATTN:Lcom/mediatek/ngin3d/Property;

    invoke-virtual {p1, v1}, Lcom/mediatek/ngin3d/Property;->sameInstance(Lcom/mediatek/ngin3d/Property;)Z

    move-result v1

    if-eqz v1, :cond_8

    .line 177
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/Light;->getPresentation()Lcom/mediatek/ngin3d/presentation/ILightPresentation;

    move-result-object v1

    check-cast p2, Ljava/lang/Boolean;

    .end local p2    # "value":Ljava/lang/Object;
    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    invoke-interface {v1, v2}, Lcom/mediatek/ngin3d/presentation/ILightPresentation;->setIsAttenuated(Z)V

    goto/16 :goto_0

    .line 179
    .restart local p2    # "value":Ljava/lang/Object;
    :cond_8
    sget-object v1, Lcom/mediatek/ngin3d/Light;->PROP_SPOT_INNER:Lcom/mediatek/ngin3d/Property;

    invoke-virtual {p1, v1}, Lcom/mediatek/ngin3d/Property;->sameInstance(Lcom/mediatek/ngin3d/Property;)Z

    move-result v1

    if-eqz v1, :cond_9

    .line 180
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/Light;->getPresentation()Lcom/mediatek/ngin3d/presentation/ILightPresentation;

    move-result-object v1

    check-cast p2, Ljava/lang/Float;

    .end local p2    # "value":Ljava/lang/Object;
    invoke-virtual {p2}, Ljava/lang/Float;->floatValue()F

    move-result v2

    invoke-interface {v1, v2}, Lcom/mediatek/ngin3d/presentation/ILightPresentation;->setSpotInnerAngle(F)V

    goto/16 :goto_0

    .line 182
    .restart local p2    # "value":Ljava/lang/Object;
    :cond_9
    sget-object v1, Lcom/mediatek/ngin3d/Light;->PROP_SPOT_OUTER:Lcom/mediatek/ngin3d/Property;

    invoke-virtual {p1, v1}, Lcom/mediatek/ngin3d/Property;->sameInstance(Lcom/mediatek/ngin3d/Property;)Z

    move-result v1

    if-eqz v1, :cond_a

    .line 183
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/Light;->getPresentation()Lcom/mediatek/ngin3d/presentation/ILightPresentation;

    move-result-object v1

    check-cast p2, Ljava/lang/Float;

    .end local p2    # "value":Ljava/lang/Object;
    invoke-virtual {p2}, Ljava/lang/Float;->floatValue()F

    move-result v2

    invoke-interface {v1, v2}, Lcom/mediatek/ngin3d/presentation/ILightPresentation;->setSpotOuterAngle(F)V

    goto/16 :goto_0

    .line 187
    .restart local p2    # "value":Ljava/lang/Object;
    :cond_a
    const/4 v0, 0x0

    goto/16 :goto_0
.end method

.method protected createPresentation(Lcom/mediatek/ngin3d/presentation/PresentationEngine;)Lcom/mediatek/ngin3d/presentation/ILightPresentation;
    .locals 1
    .param p1, "engine"    # Lcom/mediatek/ngin3d/presentation/PresentationEngine;

    .prologue
    .line 64
    invoke-interface {p1}, Lcom/mediatek/ngin3d/presentation/PresentationEngine;->createLight()Lcom/mediatek/ngin3d/presentation/ILightPresentation;

    move-result-object v0

    return-object v0
.end method

.method protected bridge synthetic createPresentation(Lcom/mediatek/ngin3d/presentation/PresentationEngine;)Lcom/mediatek/ngin3d/presentation/Presentation;
    .locals 1

    .prologue
    .line 1
    invoke-virtual {p0, p1}, Lcom/mediatek/ngin3d/Light;->createPresentation(Lcom/mediatek/ngin3d/presentation/PresentationEngine;)Lcom/mediatek/ngin3d/presentation/ILightPresentation;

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

.method public bridge synthetic getKeyPathValue(Ljava/lang/String;)Ljava/lang/Object;
    .locals 1

    .prologue
    .line 1
    invoke-super {p0, p1}, Lcom/mediatek/ngin3d/Actor;->getKeyPathValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public getPresentation()Lcom/mediatek/ngin3d/presentation/ILightPresentation;
    .locals 1

    .prologue
    .line 76
    iget-object v0, p0, Lcom/mediatek/ngin3d/Light;->mPresentation:Lcom/mediatek/ngin3d/presentation/Presentation;

    check-cast v0, Lcom/mediatek/ngin3d/presentation/ILightPresentation;

    return-object v0
.end method

.method public bridge synthetic getPresentation()Lcom/mediatek/ngin3d/presentation/Presentation;
    .locals 1

    .prologue
    .line 1
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/Light;->getPresentation()Lcom/mediatek/ngin3d/presentation/ILightPresentation;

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

.method public bridge synthetic getValue(Lcom/mediatek/ngin3d/Property;)Ljava/lang/Object;
    .locals 1

    .prologue
    .line 1
    invoke-super {p0, p1}, Lcom/mediatek/ngin3d/Actor;->getValue(Lcom/mediatek/ngin3d/Property;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public setAmbientColor(Lcom/mediatek/ngin3d/Color;)V
    .locals 0
    .param p1, "color"    # Lcom/mediatek/ngin3d/Color;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .prologue
    .line 260
    invoke-virtual {p0, p1}, Lcom/mediatek/ngin3d/Light;->setColor(Lcom/mediatek/ngin3d/Color;)V

    .line 261
    return-void
.end method

.method public setAmbientLevel(F)V
    .locals 2
    .param p1, "level"    # F

    .prologue
    .line 227
    sget-object v0, Lcom/mediatek/ngin3d/Light;->PROP_AMBIENT_LEVEL:Lcom/mediatek/ngin3d/Property;

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/mediatek/ngin3d/Light;->setValue(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;)Z

    .line 228
    return-void
.end method

.method public setAttenuationFar(F)V
    .locals 2
    .param p1, "distance"    # F

    .prologue
    .line 284
    sget-object v0, Lcom/mediatek/ngin3d/Light;->PROP_ATTN_FAR:Lcom/mediatek/ngin3d/Property;

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/mediatek/ngin3d/Light;->setValue(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;)Z

    .line 285
    return-void
.end method

.method public setAttenuationNear(F)V
    .locals 2
    .param p1, "distance"    # F

    .prologue
    .line 276
    sget-object v0, Lcom/mediatek/ngin3d/Light;->PROP_ATTN_NEAR:Lcom/mediatek/ngin3d/Property;

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/mediatek/ngin3d/Light;->setValue(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;)Z

    .line 277
    return-void
.end method

.method public setColor(Lcom/mediatek/ngin3d/Color;)V
    .locals 1
    .param p1, "color"    # Lcom/mediatek/ngin3d/Color;

    .prologue
    .line 216
    sget-object v0, Lcom/mediatek/ngin3d/Light;->PROP_COLOR:Lcom/mediatek/ngin3d/Property;

    invoke-virtual {p0, v0, p1}, Lcom/mediatek/ngin3d/Light;->setValue(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;)Z

    .line 217
    return-void
.end method

.method public setDiffuseColor(Lcom/mediatek/ngin3d/Color;)V
    .locals 0
    .param p1, "color"    # Lcom/mediatek/ngin3d/Color;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .prologue
    .line 238
    invoke-virtual {p0, p1}, Lcom/mediatek/ngin3d/Light;->setColor(Lcom/mediatek/ngin3d/Color;)V

    .line 239
    return-void
.end method

.method public setIntensity(F)V
    .locals 2
    .param p1, "intensity"    # F

    .prologue
    .line 268
    sget-object v0, Lcom/mediatek/ngin3d/Light;->PROP_INTENSITY:Lcom/mediatek/ngin3d/Property;

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/mediatek/ngin3d/Light;->setValue(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;)Z

    .line 269
    return-void
.end method

.method public setIsAttenuated(Z)V
    .locals 2
    .param p1, "isAttenuated"    # Z

    .prologue
    .line 308
    sget-object v0, Lcom/mediatek/ngin3d/Light;->PROP_IS_ATTN:Lcom/mediatek/ngin3d/Property;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/mediatek/ngin3d/Light;->setValue(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;)Z

    .line 309
    return-void
.end method

.method public setSpecularColor(Lcom/mediatek/ngin3d/Color;)V
    .locals 0
    .param p1, "color"    # Lcom/mediatek/ngin3d/Color;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .prologue
    .line 249
    invoke-virtual {p0, p1}, Lcom/mediatek/ngin3d/Light;->setColor(Lcom/mediatek/ngin3d/Color;)V

    .line 250
    return-void
.end method

.method public setSpotInnerAngle(F)V
    .locals 2
    .param p1, "angle"    # F

    .prologue
    .line 292
    sget-object v0, Lcom/mediatek/ngin3d/Light;->PROP_SPOT_INNER:Lcom/mediatek/ngin3d/Property;

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/mediatek/ngin3d/Light;->setValue(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;)Z

    .line 293
    return-void
.end method

.method public setSpotOuterAngle(F)V
    .locals 2
    .param p1, "angle"    # F

    .prologue
    .line 300
    sget-object v0, Lcom/mediatek/ngin3d/Light;->PROP_SPOT_OUTER:Lcom/mediatek/ngin3d/Property;

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/mediatek/ngin3d/Light;->setValue(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;)Z

    .line 301
    return-void
.end method

.method public setTypeDirectional()V
    .locals 2

    .prologue
    .line 194
    sget-object v0, Lcom/mediatek/ngin3d/Light;->PROP_TYPE:Lcom/mediatek/ngin3d/Property;

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/mediatek/ngin3d/Light;->setValue(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;)Z

    .line 195
    return-void
.end method

.method public setTypePoint()V
    .locals 2

    .prologue
    .line 201
    sget-object v0, Lcom/mediatek/ngin3d/Light;->PROP_TYPE:Lcom/mediatek/ngin3d/Property;

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/mediatek/ngin3d/Light;->setValue(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;)Z

    .line 202
    return-void
.end method

.method public setTypeSpot()V
    .locals 2

    .prologue
    .line 208
    sget-object v0, Lcom/mediatek/ngin3d/Light;->PROP_TYPE:Lcom/mediatek/ngin3d/Property;

    const/4 v1, 0x2

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/mediatek/ngin3d/Light;->setValue(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;)Z

    .line 209
    return-void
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
