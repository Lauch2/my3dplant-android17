.class public Lcom/mediatek/ngin3d/Actor;
.super Lcom/mediatek/ngin3d/Base;
.source "Actor.java"


# static fields
.field protected static final FLAG_NORMALIZED:I = 0x1

.field protected static final MAX_OPACITY:I = 0xff

.field public static final PROPNAME_MATERIAL:Ljava/lang/String; = "material"

.field public static final PROPNAME_MATERIAL_PROPERTY_BITMAP:Ljava/lang/String; = "material_property_bitmap"

.field public static final PROPNAME_MATERIAL_PROPERTY_BOOLEAN:Ljava/lang/String; = "material_property_boolean"

.field public static final PROPNAME_MATERIAL_PROPERTY_FLOAT:Ljava/lang/String; = "material_property_float"

.field public static final PROPNAME_MATERIAL_PROPERTY_INT:Ljava/lang/String; = "material_property_int"

.field public static final PROPNAME_MATERIAL_PROPERTY_POINT:Ljava/lang/String; = "material_property_point"

.field public static final PROPNAME_MATERIAL_PROPERTY_TEXTURE:Ljava/lang/String; = "material_property_texture"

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

.field public static final PROP_DISPLAY_AREA:Lcom/mediatek/ngin3d/Property;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mediatek/ngin3d/Property",
            "<",
            "Lcom/mediatek/ngin3d/Box;",
            ">;"
        }
    .end annotation
.end field

.field public static final PROP_NAME:Lcom/mediatek/ngin3d/Property;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mediatek/ngin3d/Property",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static final PROP_OPACITY:Lcom/mediatek/ngin3d/Property;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mediatek/ngin3d/Property",
            "<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public static final PROP_POSITION:Lcom/mediatek/ngin3d/Property;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mediatek/ngin3d/Property",
            "<",
            "Lcom/mediatek/ngin3d/Point;",
            ">;"
        }
    .end annotation
.end field

.field public static final PROP_ROTATION:Lcom/mediatek/ngin3d/Property;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mediatek/ngin3d/Property",
            "<",
            "Lcom/mediatek/ngin3d/Rotation;",
            ">;"
        }
    .end annotation
.end field

.field public static final PROP_SCALE:Lcom/mediatek/ngin3d/Property;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mediatek/ngin3d/Property",
            "<",
            "Lcom/mediatek/ngin3d/Scale;",
            ">;"
        }
    .end annotation
.end field

.field public static final PROP_VISIBLE:Lcom/mediatek/ngin3d/Property;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mediatek/ngin3d/Property",
            "<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field protected static final TAG:Ljava/lang/String; = "Ngin3d"

.field private static sSerial:I


# instance fields
.field private final mAnimationMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Lcom/mediatek/ngin3d/animation/Animation;",
            ">;"
        }
    .end annotation
.end field

.field protected mDirtyProperties:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Lcom/mediatek/ngin3d/Property;",
            ">;"
        }
    .end annotation
.end field

.field protected mId:I

.field private mLayer:Lcom/mediatek/ngin3d/Layer;

.field protected mLockedProperties:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Lcom/mediatek/ngin3d/Property;",
            ">;"
        }
    .end annotation
.end field

.field private final mNodes:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Lcom/mediatek/ngin3d/ActorNode;",
            ">;"
        }
    .end annotation
.end field

.field protected mOwner:Ljava/lang/Object;

.field protected mPresentation:Lcom/mediatek/ngin3d/presentation/Presentation;

.field protected mReactive:Z

.field protected mTag:I


# direct methods
.method static constructor <clinit>()V
    .locals 9

    .prologue
    const/4 v8, 0x0

    const/high16 v7, 0x3f800000    # 1.0f

    const/4 v6, 0x1

    const/4 v5, 0x0

    const/4 v4, 0x0

    .line 257
    new-instance v0, Lcom/mediatek/ngin3d/Property;

    const-string v1, "name"

    const-string v2, "noname"

    new-array v3, v4, [Lcom/mediatek/ngin3d/Property;

    invoke-direct {v0, v1, v2, v3}, Lcom/mediatek/ngin3d/Property;-><init>(Ljava/lang/String;Ljava/lang/Object;[Lcom/mediatek/ngin3d/Property;)V

    .line 256
    sput-object v0, Lcom/mediatek/ngin3d/Actor;->PROP_NAME:Lcom/mediatek/ngin3d/Property;

    .line 265
    new-instance v0, Lcom/mediatek/ngin3d/Property;

    const-string v1, "rotation"

    new-instance v2, Lcom/mediatek/ngin3d/ImmutableRotation;

    invoke-direct {v2, v5, v5, v5}, Lcom/mediatek/ngin3d/ImmutableRotation;-><init>(FFF)V

    new-array v3, v4, [Lcom/mediatek/ngin3d/Property;

    invoke-direct {v0, v1, v2, v6, v3}, Lcom/mediatek/ngin3d/Property;-><init>(Ljava/lang/String;Ljava/lang/Object;I[Lcom/mediatek/ngin3d/Property;)V

    .line 264
    sput-object v0, Lcom/mediatek/ngin3d/Actor;->PROP_ROTATION:Lcom/mediatek/ngin3d/Property;

    .line 274
    new-instance v0, Lcom/mediatek/ngin3d/Property;

    const-string v1, "scale"

    new-instance v2, Lcom/mediatek/ngin3d/ImmutableScale;

    invoke-direct {v2, v7, v7, v7}, Lcom/mediatek/ngin3d/ImmutableScale;-><init>(FFF)V

    new-array v3, v4, [Lcom/mediatek/ngin3d/Property;

    invoke-direct {v0, v1, v2, v6, v3}, Lcom/mediatek/ngin3d/Property;-><init>(Ljava/lang/String;Ljava/lang/Object;I[Lcom/mediatek/ngin3d/Property;)V

    .line 273
    sput-object v0, Lcom/mediatek/ngin3d/Actor;->PROP_SCALE:Lcom/mediatek/ngin3d/Property;

    .line 283
    new-instance v0, Lcom/mediatek/ngin3d/Property;

    const-string v1, "visible"

    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    new-array v3, v4, [Lcom/mediatek/ngin3d/Property;

    invoke-direct {v0, v1, v2, v3}, Lcom/mediatek/ngin3d/Property;-><init>(Ljava/lang/String;Ljava/lang/Object;[Lcom/mediatek/ngin3d/Property;)V

    .line 282
    sput-object v0, Lcom/mediatek/ngin3d/Actor;->PROP_VISIBLE:Lcom/mediatek/ngin3d/Property;

    .line 291
    new-instance v0, Lcom/mediatek/ngin3d/Property;

    const-string v1, "position"

    new-instance v2, Lcom/mediatek/ngin3d/ImmutablePoint;

    invoke-direct {v2, v5, v5, v5}, Lcom/mediatek/ngin3d/ImmutablePoint;-><init>(FFF)V

    new-array v3, v4, [Lcom/mediatek/ngin3d/Property;

    invoke-direct {v0, v1, v2, v6, v3}, Lcom/mediatek/ngin3d/Property;-><init>(Ljava/lang/String;Ljava/lang/Object;I[Lcom/mediatek/ngin3d/Property;)V

    .line 290
    sput-object v0, Lcom/mediatek/ngin3d/Actor;->PROP_POSITION:Lcom/mediatek/ngin3d/Property;

    .line 300
    new-instance v0, Lcom/mediatek/ngin3d/Property;

    const-string v1, "color"

    new-array v2, v4, [Lcom/mediatek/ngin3d/Property;

    invoke-direct {v0, v1, v8, v2}, Lcom/mediatek/ngin3d/Property;-><init>(Ljava/lang/String;Ljava/lang/Object;[Lcom/mediatek/ngin3d/Property;)V

    .line 299
    sput-object v0, Lcom/mediatek/ngin3d/Actor;->PROP_COLOR:Lcom/mediatek/ngin3d/Property;

    .line 308
    new-instance v0, Lcom/mediatek/ngin3d/Property;

    const-string v1, "opacity"

    const/16 v2, 0xff

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    new-array v3, v4, [Lcom/mediatek/ngin3d/Property;

    invoke-direct {v0, v1, v2, v3}, Lcom/mediatek/ngin3d/Property;-><init>(Ljava/lang/String;Ljava/lang/Object;[Lcom/mediatek/ngin3d/Property;)V

    .line 307
    sput-object v0, Lcom/mediatek/ngin3d/Actor;->PROP_OPACITY:Lcom/mediatek/ngin3d/Property;

    .line 316
    new-instance v0, Lcom/mediatek/ngin3d/Property;

    const-string v1, "display_area"

    new-array v2, v4, [Lcom/mediatek/ngin3d/Property;

    invoke-direct {v0, v1, v8, v2}, Lcom/mediatek/ngin3d/Property;-><init>(Ljava/lang/String;Ljava/lang/Object;[Lcom/mediatek/ngin3d/Property;)V

    .line 315
    sput-object v0, Lcom/mediatek/ngin3d/Actor;->PROP_DISPLAY_AREA:Lcom/mediatek/ngin3d/Property;

    .line 68
    return-void
.end method

.method protected constructor <init>()V
    .locals 2

    .prologue
    .line 140
    invoke-direct {p0}, Lcom/mediatek/ngin3d/Base;-><init>()V

    .line 123
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/mediatek/ngin3d/Actor;->mNodes:Ljava/util/Map;

    .line 135
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mediatek/ngin3d/Actor;->mDirtyProperties:Ljava/util/ArrayList;

    .line 1291
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/mediatek/ngin3d/Actor;->mAnimationMap:Ljava/util/Map;

    .line 141
    sget v0, Lcom/mediatek/ngin3d/Actor;->sSerial:I

    add-int/lit8 v1, v0, 0x1

    sput v1, Lcom/mediatek/ngin3d/Actor;->sSerial:I

    iput v0, p0, Lcom/mediatek/ngin3d/Actor;->mId:I

    .line 142
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/mediatek/ngin3d/Actor;->mReactive:Z

    .line 143
    return-void
.end method

.method public static animate(ILjava/lang/Runnable;Ljava/lang/Runnable;)Lcom/mediatek/ngin3d/ImplicitAnimation;
    .locals 2
    .param p0, "duration"    # I
    .param p1, "animations"    # Ljava/lang/Runnable;
    .param p2, "completion"    # Ljava/lang/Runnable;

    .prologue
    .line 1404
    :try_start_0
    invoke-static {}, Lcom/mediatek/ngin3d/Transaction;->beginImplicitAnimation()Lcom/mediatek/ngin3d/ImplicitAnimation;

    move-result-object v0

    .line 1406
    .local v0, "animation":Lcom/mediatek/ngin3d/ImplicitAnimation;
    invoke-static {p0}, Lcom/mediatek/ngin3d/Transaction;->setAnimationDuration(I)V

    .line 1407
    invoke-static {p2}, Lcom/mediatek/ngin3d/Transaction;->setCompletion(Ljava/lang/Runnable;)V

    .line 1409
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1411
    invoke-static {}, Lcom/mediatek/ngin3d/Transaction;->commit()V

    .line 1414
    return-object v0

    .line 1410
    .end local v0    # "animation":Lcom/mediatek/ngin3d/ImplicitAnimation;
    :catchall_0
    move-exception v1

    .line 1411
    invoke-static {}, Lcom/mediatek/ngin3d/Transaction;->commit()V

    .line 1412
    throw v1
.end method

.method public static animate(Ljava/lang/Runnable;)V
    .locals 1
    .param p0, "animations"    # Ljava/lang/Runnable;

    .prologue
    .line 1378
    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/mediatek/ngin3d/Actor;->animate(Ljava/lang/Runnable;Ljava/lang/Runnable;)V

    .line 1379
    return-void
.end method

.method public static animate(Ljava/lang/Runnable;Ljava/lang/Runnable;)V
    .locals 1
    .param p0, "animations"    # Ljava/lang/Runnable;
    .param p1, "completion"    # Ljava/lang/Runnable;

    .prologue
    .line 1389
    const/16 v0, 0x7d0

    invoke-static {v0, p0, p1}, Lcom/mediatek/ngin3d/Actor;->animate(ILjava/lang/Runnable;Ljava/lang/Runnable;)Lcom/mediatek/ngin3d/ImplicitAnimation;

    .line 1390
    return-void
.end method

.method private checkPropertyLocked(Lcom/mediatek/ngin3d/Property;)V
    .locals 3
    .param p1, "property"    # Lcom/mediatek/ngin3d/Property;

    .prologue
    .line 587
    invoke-virtual {p0, p1}, Lcom/mediatek/ngin3d/Actor;->isPropertyLocked(Lcom/mediatek/ngin3d/Property;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 588
    new-instance v0, Lcom/mediatek/ngin3d/utils/Ngin3dException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ": Property"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "is locked, can not be modified"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/mediatek/ngin3d/utils/Ngin3dException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 590
    :cond_0
    return-void
.end method

.method private dirtyActorNodeExists()Z
    .locals 3

    .prologue
    .line 709
    iget-object v1, p0, Lcom/mediatek/ngin3d/Actor;->mNodes:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_1

    .line 715
    const/4 v1, 0x0

    :goto_0
    return v1

    .line 709
    :cond_1
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mediatek/ngin3d/ActorNode;

    .line 710
    .local v0, "node":Lcom/mediatek/ngin3d/ActorNode;
    invoke-virtual {v0}, Lcom/mediatek/ngin3d/ActorNode;->isDirty()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 711
    const/4 v1, 0x1

    goto :goto_0
.end method

.method private getLockProperties()Ljava/util/ArrayList;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList",
            "<",
            "Lcom/mediatek/ngin3d/Property;",
            ">;"
        }
    .end annotation

    .prologue
    .line 1050
    iget-object v0, p0, Lcom/mediatek/ngin3d/Actor;->mLockedProperties:Ljava/util/ArrayList;

    if-nez v0, :cond_0

    .line 1051
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mediatek/ngin3d/Actor;->mLockedProperties:Ljava/util/ArrayList;

    .line 1053
    :cond_0
    iget-object v0, p0, Lcom/mediatek/ngin3d/Actor;->mLockedProperties:Ljava/util/ArrayList;

    return-object v0
.end method

.method private wrapAnimationGroup(Lcom/mediatek/ngin3d/animation/Animation;)Ljava/lang/String;
    .locals 7
    .param p1, "animation"    # Lcom/mediatek/ngin3d/animation/Animation;

    .prologue
    .line 1462
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 1463
    .local v1, "builder":Ljava/lang/StringBuilder;
    const-string v5, "Ngin3d"

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v4, "wrapAnimationGroup: "

    invoke-direct {v6, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object v4, p1

    check-cast v4, Lcom/mediatek/ngin3d/animation/AnimationGroup;

    invoke-virtual {v4}, Lcom/mediatek/ngin3d/animation/AnimationGroup;->getAnimationCount()I

    move-result v4

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v5, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1465
    const/4 v2, 0x0

    .local v2, "index":I
    :goto_0
    move-object v4, p1

    check-cast v4, Lcom/mediatek/ngin3d/animation/AnimationGroup;

    invoke-virtual {v4}, Lcom/mediatek/ngin3d/animation/AnimationGroup;->getAnimationCount()I

    move-result v4

    if-lt v2, v4, :cond_0

    .line 1483
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v4

    if-lez v4, :cond_2

    .line 1485
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v4

    add-int/lit8 v4, v4, -0x1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->deleteCharAt(I)Ljava/lang/StringBuilder;

    .line 1486
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/mediatek/ngin3d/utils/JSON;->wrap(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 1488
    :goto_1
    return-object v4

    :cond_0
    move-object v4, p1

    .line 1466
    check-cast v4, Lcom/mediatek/ngin3d/animation/AnimationGroup;

    invoke-virtual {v4, v2}, Lcom/mediatek/ngin3d/animation/AnimationGroup;->getAnimation(I)Lcom/mediatek/ngin3d/animation/Animation;

    move-result-object v0

    .line 1468
    .local v0, "ani":Lcom/mediatek/ngin3d/animation/Animation;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ":"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1469
    const-string v4, "Ngin3d"

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "wrapAnimationGroup  -- string: "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1471
    const-string v3, ""

    .line 1472
    .local v3, "temp":Ljava/lang/String;
    instance-of v4, v0, Lcom/mediatek/ngin3d/animation/AnimationGroup;

    if-eqz v4, :cond_1

    .line 1473
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, v0}, Lcom/mediatek/ngin3d/Actor;->wrapAnimationGroup(Lcom/mediatek/ngin3d/animation/Animation;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1479
    :goto_2
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1480
    const-string v4, ","

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1465
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_0

    .line 1475
    :cond_1
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lcom/mediatek/ngin3d/Actor;->wrapSingleAnimation(Lcom/mediatek/ngin3d/animation/Animation;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1476
    const/4 v4, 0x0

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v5

    add-int/lit8 v5, v5, -0x1

    invoke-virtual {v3, v4, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    .line 1477
    invoke-static {v3}, Lcom/mediatek/ngin3d/utils/JSON;->wrap(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    goto :goto_2

    .line 1488
    .end local v0    # "ani":Lcom/mediatek/ngin3d/animation/Animation;
    .end local v3    # "temp":Ljava/lang/String;
    :cond_2
    const/4 v4, 0x0

    goto/16 :goto_1
.end method

.method private wrapProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "value"    # Ljava/lang/String;

    .prologue
    .line 1509
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private wrapSingleAnimation(Lcom/mediatek/ngin3d/animation/Animation;)Ljava/lang/String;
    .locals 4
    .param p1, "animation"    # Lcom/mediatek/ngin3d/animation/Animation;

    .prologue
    .line 1493
    const-string v0, ""

    .line 1495
    .local v0, "property":Ljava/lang/String;
    instance-of v1, p1, Lcom/mediatek/ngin3d/animation/PropertyAnimation;

    if-eqz v1, :cond_0

    .line 1496
    const-string v2, "Ngin3d"

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v1, "wrapSingleAnimation  -- getPropertyName: "

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object v1, p1

    check-cast v1, Lcom/mediatek/ngin3d/animation/PropertyAnimation;

    invoke-virtual {v1}, Lcom/mediatek/ngin3d/animation/PropertyAnimation;->getPropertyName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1497
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object v1, p1

    check-cast v1, Lcom/mediatek/ngin3d/animation/PropertyAnimation;

    invoke-virtual {v1}, Lcom/mediatek/ngin3d/animation/PropertyAnimation;->getPropertyName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1500
    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v1, "Property"

    invoke-direct {p0, v1, v0}, Lcom/mediatek/ngin3d/Actor;->wrapProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1501
    const-string v3, "AutoReverse"

    move-object v1, p1

    check-cast v1, Lcom/mediatek/ngin3d/animation/BasicAnimation;

    invoke-virtual {v1}, Lcom/mediatek/ngin3d/animation/BasicAnimation;->getAutoReverse()Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v3, v1}, Lcom/mediatek/ngin3d/Actor;->wrapProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 1502
    const-string v3, "Loop"

    move-object v1, p1

    check-cast v1, Lcom/mediatek/ngin3d/animation/BasicAnimation;

    invoke-virtual {v1}, Lcom/mediatek/ngin3d/animation/BasicAnimation;->getLoop()Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v3, v1}, Lcom/mediatek/ngin3d/Actor;->wrapProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 1503
    const-string v3, "Duration"

    move-object v1, p1

    check-cast v1, Lcom/mediatek/ngin3d/animation/BasicAnimation;

    invoke-virtual {v1}, Lcom/mediatek/ngin3d/animation/BasicAnimation;->getDuration()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v3, v1}, Lcom/mediatek/ngin3d/Actor;->wrapProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 1504
    const-string v3, "Direction"

    move-object v1, p1

    check-cast v1, Lcom/mediatek/ngin3d/animation/BasicAnimation;

    invoke-virtual {v1}, Lcom/mediatek/ngin3d/animation/BasicAnimation;->getDirection()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v3, v1}, Lcom/mediatek/ngin3d/Actor;->wrapProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 1505
    const-string v2, "TimeScale"

    check-cast p1, Lcom/mediatek/ngin3d/animation/BasicAnimation;

    .end local p1    # "animation":Lcom/mediatek/ngin3d/animation/Animation;
    invoke-virtual {p1}, Lcom/mediatek/ngin3d/animation/BasicAnimation;->getTimeScale()F

    move-result v3

    invoke-static {v3}, Ljava/lang/Float;->toString(F)Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v2, v3}, Lcom/mediatek/ngin3d/Actor;->wrapProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 1500
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method


# virtual methods
.method protected applyBatchValues()V
    .locals 0

    .prologue
    .line 216
    return-void
.end method

.method protected applyValue(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;)Z
    .locals 16
    .param p1, "property"    # Lcom/mediatek/ngin3d/Property;
    .param p2, "value"    # Ljava/lang/Object;

    .prologue
    .line 381
    move-object/from16 v0, p1

    instance-of v14, v0, Lcom/mediatek/ngin3d/KeyPathProperty;

    if-eqz v14, :cond_16

    move-object/from16 v3, p1

    .line 382
    check-cast v3, Lcom/mediatek/ngin3d/KeyPathProperty;

    .line 383
    .local v3, "kp":Lcom/mediatek/ngin3d/KeyPathProperty;
    const/4 v14, 0x0

    invoke-virtual {v3, v14}, Lcom/mediatek/ngin3d/KeyPathProperty;->getKey(I)Ljava/lang/String;

    move-result-object v11

    .line 384
    .local v11, "propertyName":Ljava/lang/String;
    const-string v8, ""

    .line 391
    .local v8, "nodeName":Ljava/lang/String;
    invoke-virtual {v3}, Lcom/mediatek/ngin3d/KeyPathProperty;->getKeyPathLength()I

    move-result v14

    const/4 v15, 0x2

    if-lt v14, v15, :cond_0

    .line 392
    const/4 v14, 0x1

    invoke-virtual {v3, v14}, Lcom/mediatek/ngin3d/KeyPathProperty;->getKey(I)Ljava/lang/String;

    move-result-object v8

    .line 395
    :cond_0
    const-string v14, "material"

    invoke-virtual {v11, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_3

    .line 396
    if-eqz p2, :cond_1

    move-object/from16 v6, p2

    .line 397
    check-cast v6, Ljava/lang/String;

    .line 398
    .local v6, "materialName":Ljava/lang/String;
    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v14

    if-eqz v14, :cond_2

    .line 399
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/mediatek/ngin3d/Actor;->mPresentation:Lcom/mediatek/ngin3d/presentation/Presentation;

    invoke-interface {v14, v6}, Lcom/mediatek/ngin3d/presentation/Presentation;->setMaterial(Ljava/lang/String;)V

    .line 404
    .end local v6    # "materialName":Ljava/lang/String;
    :cond_1
    :goto_0
    const/4 v14, 0x1

    .line 530
    .end local v3    # "kp":Lcom/mediatek/ngin3d/KeyPathProperty;
    .end local v8    # "nodeName":Ljava/lang/String;
    .end local v11    # "propertyName":Ljava/lang/String;
    :goto_1
    return v14

    .line 401
    .restart local v3    # "kp":Lcom/mediatek/ngin3d/KeyPathProperty;
    .restart local v6    # "materialName":Ljava/lang/String;
    .restart local v8    # "nodeName":Ljava/lang/String;
    .restart local v11    # "propertyName":Ljava/lang/String;
    :cond_2
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/mediatek/ngin3d/Actor;->mPresentation:Lcom/mediatek/ngin3d/presentation/Presentation;

    invoke-interface {v14, v8, v6}, Lcom/mediatek/ngin3d/presentation/Presentation;->setMaterial(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 407
    .end local v6    # "materialName":Ljava/lang/String;
    :cond_3
    invoke-virtual {v3}, Lcom/mediatek/ngin3d/KeyPathProperty;->getKeyPathLength()I

    move-result v14

    const/4 v15, 0x3

    if-ge v14, v15, :cond_4

    .line 408
    const/4 v14, 0x0

    goto :goto_1

    .line 411
    :cond_4
    const/4 v14, 0x2

    invoke-virtual {v3, v14}, Lcom/mediatek/ngin3d/KeyPathProperty;->getKey(I)Ljava/lang/String;

    move-result-object v4

    .line 413
    .local v4, "matPropName":Ljava/lang/String;
    const-string v14, "material_property_int"

    invoke-virtual {v11, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_7

    .line 414
    if-eqz p2, :cond_5

    move-object/from16 v5, p2

    .line 415
    check-cast v5, Ljava/lang/Integer;

    .line 416
    .local v5, "matPropValue":Ljava/lang/Integer;
    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v14

    if-eqz v14, :cond_6

    .line 417
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/mediatek/ngin3d/Actor;->mPresentation:Lcom/mediatek/ngin3d/presentation/Presentation;

    .line 418
    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v15

    .line 417
    invoke-interface {v14, v4, v15}, Lcom/mediatek/ngin3d/presentation/Presentation;->setMaterialProperty(Ljava/lang/String;I)V

    .line 424
    .end local v5    # "matPropValue":Ljava/lang/Integer;
    :cond_5
    :goto_2
    const/4 v14, 0x1

    goto :goto_1

    .line 420
    .restart local v5    # "matPropValue":Ljava/lang/Integer;
    :cond_6
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/mediatek/ngin3d/Actor;->mPresentation:Lcom/mediatek/ngin3d/presentation/Presentation;

    .line 421
    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v15

    .line 420
    invoke-interface {v14, v8, v4, v15}, Lcom/mediatek/ngin3d/presentation/Presentation;->setMaterialProperty(Ljava/lang/String;Ljava/lang/String;I)V

    goto :goto_2

    .line 426
    .end local v5    # "matPropValue":Ljava/lang/Integer;
    :cond_7
    const-string v14, "material_property_float"

    invoke-virtual {v11, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_a

    .line 427
    if-eqz p2, :cond_8

    move-object/from16 v5, p2

    .line 428
    check-cast v5, Ljava/lang/Float;

    .line 429
    .local v5, "matPropValue":Ljava/lang/Float;
    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v14

    if-eqz v14, :cond_9

    .line 430
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/mediatek/ngin3d/Actor;->mPresentation:Lcom/mediatek/ngin3d/presentation/Presentation;

    .line 431
    invoke-virtual {v5}, Ljava/lang/Float;->floatValue()F

    move-result v15

    .line 430
    invoke-interface {v14, v4, v15}, Lcom/mediatek/ngin3d/presentation/Presentation;->setMaterialProperty(Ljava/lang/String;F)V

    .line 437
    .end local v5    # "matPropValue":Ljava/lang/Float;
    :cond_8
    :goto_3
    const/4 v14, 0x1

    goto :goto_1

    .line 433
    .restart local v5    # "matPropValue":Ljava/lang/Float;
    :cond_9
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/mediatek/ngin3d/Actor;->mPresentation:Lcom/mediatek/ngin3d/presentation/Presentation;

    .line 434
    invoke-virtual {v5}, Ljava/lang/Float;->floatValue()F

    move-result v15

    .line 433
    invoke-interface {v14, v8, v4, v15}, Lcom/mediatek/ngin3d/presentation/Presentation;->setMaterialProperty(Ljava/lang/String;Ljava/lang/String;F)V

    goto :goto_3

    .line 440
    .end local v5    # "matPropValue":Ljava/lang/Float;
    :cond_a
    const-string v14, "material_property_boolean"

    .line 439
    invoke-virtual {v11, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_d

    .line 441
    if-eqz p2, :cond_b

    move-object/from16 v5, p2

    .line 442
    check-cast v5, Ljava/lang/Boolean;

    .line 443
    .local v5, "matPropValue":Ljava/lang/Boolean;
    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v14

    if-eqz v14, :cond_c

    .line 444
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/mediatek/ngin3d/Actor;->mPresentation:Lcom/mediatek/ngin3d/presentation/Presentation;

    .line 445
    invoke-virtual {v5}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v15

    .line 444
    invoke-interface {v14, v4, v15}, Lcom/mediatek/ngin3d/presentation/Presentation;->setMaterialProperty(Ljava/lang/String;Z)V

    .line 451
    .end local v5    # "matPropValue":Ljava/lang/Boolean;
    :cond_b
    :goto_4
    const/4 v14, 0x1

    goto/16 :goto_1

    .line 447
    .restart local v5    # "matPropValue":Ljava/lang/Boolean;
    :cond_c
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/mediatek/ngin3d/Actor;->mPresentation:Lcom/mediatek/ngin3d/presentation/Presentation;

    .line 448
    invoke-virtual {v5}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v15

    .line 447
    invoke-interface {v14, v8, v4, v15}, Lcom/mediatek/ngin3d/presentation/Presentation;->setMaterialProperty(Ljava/lang/String;Ljava/lang/String;Z)V

    goto :goto_4

    .line 453
    .end local v5    # "matPropValue":Ljava/lang/Boolean;
    :cond_d
    const-string v14, "material_property_point"

    invoke-virtual {v11, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_10

    .line 454
    if-eqz p2, :cond_e

    move-object/from16 v5, p2

    .line 455
    check-cast v5, Lcom/mediatek/ngin3d/Point;

    .line 456
    .local v5, "matPropValue":Lcom/mediatek/ngin3d/Point;
    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v14

    if-eqz v14, :cond_f

    .line 457
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/mediatek/ngin3d/Actor;->mPresentation:Lcom/mediatek/ngin3d/presentation/Presentation;

    invoke-interface {v14, v4, v5}, Lcom/mediatek/ngin3d/presentation/Presentation;->setMaterialProperty(Ljava/lang/String;Lcom/mediatek/ngin3d/Point;)V

    .line 464
    .end local v5    # "matPropValue":Lcom/mediatek/ngin3d/Point;
    :cond_e
    :goto_5
    const/4 v14, 0x1

    goto/16 :goto_1

    .line 460
    .restart local v5    # "matPropValue":Lcom/mediatek/ngin3d/Point;
    :cond_f
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/mediatek/ngin3d/Actor;->mPresentation:Lcom/mediatek/ngin3d/presentation/Presentation;

    invoke-interface {v14, v8, v4, v5}, Lcom/mediatek/ngin3d/presentation/Presentation;->setMaterialProperty(Ljava/lang/String;Ljava/lang/String;Lcom/mediatek/ngin3d/Point;)V

    goto :goto_5

    .line 467
    .end local v5    # "matPropValue":Lcom/mediatek/ngin3d/Point;
    :cond_10
    const-string v14, "material_property_texture"

    .line 466
    invoke-virtual {v11, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_13

    .line 468
    if-eqz p2, :cond_11

    move-object/from16 v5, p2

    .line 469
    check-cast v5, Ljava/lang/String;

    .line 470
    .local v5, "matPropValue":Ljava/lang/String;
    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v14

    if-eqz v14, :cond_12

    .line 471
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/mediatek/ngin3d/Actor;->mPresentation:Lcom/mediatek/ngin3d/presentation/Presentation;

    invoke-interface {v14, v4, v5}, Lcom/mediatek/ngin3d/presentation/Presentation;->setMaterialProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 478
    .end local v5    # "matPropValue":Ljava/lang/String;
    :cond_11
    :goto_6
    const/4 v14, 0x1

    goto/16 :goto_1

    .line 474
    .restart local v5    # "matPropValue":Ljava/lang/String;
    :cond_12
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/mediatek/ngin3d/Actor;->mPresentation:Lcom/mediatek/ngin3d/presentation/Presentation;

    invoke-interface {v14, v8, v4, v5}, Lcom/mediatek/ngin3d/presentation/Presentation;->setMaterialProperty(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_6

    .line 481
    .end local v5    # "matPropValue":Ljava/lang/String;
    :cond_13
    const-string v14, "material_property_bitmap"

    .line 480
    invoke-virtual {v11, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_1f

    .line 482
    if-eqz p2, :cond_14

    move-object/from16 v5, p2

    .line 483
    check-cast v5, Landroid/graphics/Bitmap;

    .line 484
    .local v5, "matPropValue":Landroid/graphics/Bitmap;
    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v14

    if-eqz v14, :cond_15

    .line 485
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/mediatek/ngin3d/Actor;->mPresentation:Lcom/mediatek/ngin3d/presentation/Presentation;

    invoke-interface {v14, v4, v5}, Lcom/mediatek/ngin3d/presentation/Presentation;->setMaterialProperty(Ljava/lang/String;Landroid/graphics/Bitmap;)V

    .line 492
    .end local v5    # "matPropValue":Landroid/graphics/Bitmap;
    :cond_14
    :goto_7
    const/4 v14, 0x1

    goto/16 :goto_1

    .line 488
    .restart local v5    # "matPropValue":Landroid/graphics/Bitmap;
    :cond_15
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/mediatek/ngin3d/Actor;->mPresentation:Lcom/mediatek/ngin3d/presentation/Presentation;

    invoke-interface {v14, v8, v4, v5}, Lcom/mediatek/ngin3d/presentation/Presentation;->setMaterialProperty(Ljava/lang/String;Ljava/lang/String;Landroid/graphics/Bitmap;)V

    goto :goto_7

    .line 495
    .end local v3    # "kp":Lcom/mediatek/ngin3d/KeyPathProperty;
    .end local v4    # "matPropName":Ljava/lang/String;
    .end local v5    # "matPropValue":Landroid/graphics/Bitmap;
    .end local v8    # "nodeName":Ljava/lang/String;
    .end local v11    # "propertyName":Ljava/lang/String;
    :cond_16
    sget-object v14, Lcom/mediatek/ngin3d/Actor;->PROP_POSITION:Lcom/mediatek/ngin3d/Property;

    move-object/from16 v0, p1

    invoke-virtual {v0, v14}, Lcom/mediatek/ngin3d/Property;->sameInstance(Lcom/mediatek/ngin3d/Property;)Z

    move-result v14

    if-eqz v14, :cond_17

    move-object/from16 v10, p2

    .line 496
    check-cast v10, Lcom/mediatek/ngin3d/Point;

    .line 497
    .local v10, "pos":Lcom/mediatek/ngin3d/Point;
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/mediatek/ngin3d/Actor;->mPresentation:Lcom/mediatek/ngin3d/presentation/Presentation;

    invoke-interface {v14, v10}, Lcom/mediatek/ngin3d/presentation/Presentation;->setPosition(Lcom/mediatek/ngin3d/Point;)V

    .line 498
    const/4 v14, 0x1

    goto/16 :goto_1

    .line 499
    .end local v10    # "pos":Lcom/mediatek/ngin3d/Point;
    :cond_17
    sget-object v14, Lcom/mediatek/ngin3d/Actor;->PROP_ROTATION:Lcom/mediatek/ngin3d/Property;

    move-object/from16 v0, p1

    invoke-virtual {v0, v14}, Lcom/mediatek/ngin3d/Property;->sameInstance(Lcom/mediatek/ngin3d/Property;)Z

    move-result v14

    if-eqz v14, :cond_18

    move-object/from16 v12, p2

    .line 500
    check-cast v12, Lcom/mediatek/ngin3d/Rotation;

    .line 501
    .local v12, "rotation":Lcom/mediatek/ngin3d/Rotation;
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/mediatek/ngin3d/Actor;->mPresentation:Lcom/mediatek/ngin3d/presentation/Presentation;

    invoke-interface {v14, v12}, Lcom/mediatek/ngin3d/presentation/Presentation;->setRotation(Lcom/mediatek/ngin3d/Rotation;)V

    .line 502
    const/4 v14, 0x1

    goto/16 :goto_1

    .line 503
    .end local v12    # "rotation":Lcom/mediatek/ngin3d/Rotation;
    :cond_18
    sget-object v14, Lcom/mediatek/ngin3d/Actor;->PROP_SCALE:Lcom/mediatek/ngin3d/Property;

    move-object/from16 v0, p1

    invoke-virtual {v0, v14}, Lcom/mediatek/ngin3d/Property;->sameInstance(Lcom/mediatek/ngin3d/Property;)Z

    move-result v14

    if-eqz v14, :cond_19

    move-object/from16 v13, p2

    .line 504
    check-cast v13, Lcom/mediatek/ngin3d/Scale;

    .line 505
    .local v13, "scale":Lcom/mediatek/ngin3d/Scale;
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/mediatek/ngin3d/Actor;->mPresentation:Lcom/mediatek/ngin3d/presentation/Presentation;

    invoke-interface {v14, v13}, Lcom/mediatek/ngin3d/presentation/Presentation;->setScale(Lcom/mediatek/ngin3d/Scale;)V

    .line 506
    const/4 v14, 0x1

    goto/16 :goto_1

    .line 507
    .end local v13    # "scale":Lcom/mediatek/ngin3d/Scale;
    :cond_19
    sget-object v14, Lcom/mediatek/ngin3d/Actor;->PROP_VISIBLE:Lcom/mediatek/ngin3d/Property;

    move-object/from16 v0, p1

    invoke-virtual {v0, v14}, Lcom/mediatek/ngin3d/Property;->sameInstance(Lcom/mediatek/ngin3d/Property;)Z

    move-result v14

    if-eqz v14, :cond_1a

    .line 508
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/mediatek/ngin3d/Actor;->mPresentation:Lcom/mediatek/ngin3d/presentation/Presentation;

    invoke-static/range {p2 .. p2}, Lcom/mediatek/ngin3d/Actor;->asBoolean(Ljava/lang/Object;)Z

    move-result v15

    invoke-interface {v14, v15}, Lcom/mediatek/ngin3d/presentation/Presentation;->setVisible(Z)V

    .line 509
    const/4 v14, 0x1

    goto/16 :goto_1

    .line 510
    :cond_1a
    sget-object v14, Lcom/mediatek/ngin3d/Actor;->PROP_NAME:Lcom/mediatek/ngin3d/Property;

    move-object/from16 v0, p1

    invoke-virtual {v0, v14}, Lcom/mediatek/ngin3d/Property;->sameInstance(Lcom/mediatek/ngin3d/Property;)Z

    move-result v14

    if-eqz v14, :cond_1b

    move-object/from16 v7, p2

    .line 511
    check-cast v7, Ljava/lang/String;

    .line 512
    .local v7, "name":Ljava/lang/String;
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/mediatek/ngin3d/Actor;->mPresentation:Lcom/mediatek/ngin3d/presentation/Presentation;

    invoke-interface {v14, v7}, Lcom/mediatek/ngin3d/presentation/Presentation;->setName(Ljava/lang/String;)V

    .line 513
    const/4 v14, 0x1

    goto/16 :goto_1

    .line 514
    .end local v7    # "name":Ljava/lang/String;
    :cond_1b
    sget-object v14, Lcom/mediatek/ngin3d/Actor;->PROP_COLOR:Lcom/mediatek/ngin3d/Property;

    move-object/from16 v0, p1

    invoke-virtual {v0, v14}, Lcom/mediatek/ngin3d/Property;->sameInstance(Lcom/mediatek/ngin3d/Property;)Z

    move-result v14

    if-eqz v14, :cond_1d

    .line 515
    if-eqz p2, :cond_1c

    move-object/from16 v2, p2

    .line 516
    check-cast v2, Lcom/mediatek/ngin3d/Color;

    .line 517
    .local v2, "color":Lcom/mediatek/ngin3d/Color;
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/mediatek/ngin3d/Actor;->mPresentation:Lcom/mediatek/ngin3d/presentation/Presentation;

    invoke-interface {v14, v2}, Lcom/mediatek/ngin3d/presentation/Presentation;->setColor(Lcom/mediatek/ngin3d/Color;)V

    .line 519
    .end local v2    # "color":Lcom/mediatek/ngin3d/Color;
    :cond_1c
    const/4 v14, 0x1

    goto/16 :goto_1

    .line 520
    :cond_1d
    sget-object v14, Lcom/mediatek/ngin3d/Actor;->PROP_OPACITY:Lcom/mediatek/ngin3d/Property;

    move-object/from16 v0, p1

    invoke-virtual {v0, v14}, Lcom/mediatek/ngin3d/Property;->sameInstance(Lcom/mediatek/ngin3d/Property;)Z

    move-result v14

    if-eqz v14, :cond_1e

    move-object/from16 v9, p2

    .line 521
    check-cast v9, Ljava/lang/Integer;

    .line 522
    .local v9, "opacity":Ljava/lang/Integer;
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/mediatek/ngin3d/Actor;->mPresentation:Lcom/mediatek/ngin3d/presentation/Presentation;

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v15

    invoke-interface {v14, v15}, Lcom/mediatek/ngin3d/presentation/Presentation;->setOpacity(I)V

    .line 523
    const/4 v14, 0x1

    goto/16 :goto_1

    .line 524
    .end local v9    # "opacity":Ljava/lang/Integer;
    :cond_1e
    sget-object v14, Lcom/mediatek/ngin3d/Actor;->PROP_DISPLAY_AREA:Lcom/mediatek/ngin3d/Property;

    move-object/from16 v0, p1

    invoke-virtual {v0, v14}, Lcom/mediatek/ngin3d/Property;->sameInstance(Lcom/mediatek/ngin3d/Property;)Z

    move-result v14

    if-eqz v14, :cond_1f

    move-object/from16 v1, p2

    .line 525
    check-cast v1, Lcom/mediatek/ngin3d/Box;

    .line 526
    .local v1, "area":Lcom/mediatek/ngin3d/Box;
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/mediatek/ngin3d/Actor;->mPresentation:Lcom/mediatek/ngin3d/presentation/Presentation;

    invoke-interface {v14, v1}, Lcom/mediatek/ngin3d/presentation/Presentation;->setDisplayArea(Lcom/mediatek/ngin3d/Box;)V

    .line 527
    const/4 v14, 0x1

    goto/16 :goto_1

    .line 530
    .end local v1    # "area":Lcom/mediatek/ngin3d/Box;
    :cond_1f
    const/4 v14, 0x0

    goto/16 :goto_1
.end method

.method protected createPresentation(Lcom/mediatek/ngin3d/presentation/PresentationEngine;)Lcom/mediatek/ngin3d/presentation/Presentation;
    .locals 2
    .param p1, "engine"    # Lcom/mediatek/ngin3d/presentation/PresentationEngine;

    .prologue
    .line 222
    new-instance v0, Lcom/mediatek/ngin3d/utils/Ngin3dException;

    const-string v1, "Should be overrided to create Presentation object"

    invoke-direct {v0, v1}, Lcom/mediatek/ngin3d/utils/Ngin3dException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public dump()Ljava/lang/String;
    .locals 1

    .prologue
    .line 1425
    iget-object v0, p0, Lcom/mediatek/ngin3d/Actor;->mAnimationMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p0, v0}, Lcom/mediatek/ngin3d/Actor;->dumpProperties(Z)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x1

    goto :goto_0
.end method

.method public dumpAnimation()Ljava/lang/String;
    .locals 8

    .prologue
    .line 1433
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 1434
    .local v2, "builder":Ljava/lang/StringBuilder;
    const/4 v3, 0x0

    .line 1435
    .local v3, "index":I
    iget-object v5, p0, Lcom/mediatek/ngin3d/Actor;->mAnimationMap:Ljava/util/Map;

    invoke-interface {v5}, Ljava/util/Map;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_0

    .line 1436
    new-instance v1, Ljava/util/ArrayList;

    iget-object v5, p0, Lcom/mediatek/ngin3d/Actor;->mAnimationMap:Ljava/util/Map;

    invoke-interface {v5}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v5

    invoke-direct {v1, v5}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 1437
    .local v1, "animations":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/mediatek/ngin3d/animation/Animation;>;"
    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-nez v6, :cond_1

    .line 1453
    .end local v1    # "animations":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/mediatek/ngin3d/animation/Animation;>;"
    :cond_0
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result v5

    if-lez v5, :cond_3

    .line 1455
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result v5

    add-int/lit8 v5, v5, -0x1

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->deleteCharAt(I)Ljava/lang/StringBuilder;

    .line 1456
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/mediatek/ngin3d/utils/JSON;->wrap(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 1458
    :goto_1
    return-object v5

    .line 1437
    .restart local v1    # "animations":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/mediatek/ngin3d/animation/Animation;>;"
    :cond_1
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mediatek/ngin3d/animation/Animation;

    .line 1438
    .local v0, "animation":Lcom/mediatek/ngin3d/animation/Animation;
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ":"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1439
    const-string v4, ""

    .line 1440
    .local v4, "temp":Ljava/lang/String;
    instance-of v6, v0, Lcom/mediatek/ngin3d/animation/AnimationGroup;

    if-eqz v6, :cond_2

    .line 1441
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, v0}, Lcom/mediatek/ngin3d/Actor;->wrapAnimationGroup(Lcom/mediatek/ngin3d/animation/Animation;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 1447
    :goto_2
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1448
    const-string v6, ","

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1449
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 1443
    :cond_2
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, v0}, Lcom/mediatek/ngin3d/Actor;->wrapSingleAnimation(Lcom/mediatek/ngin3d/animation/Animation;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 1444
    const/4 v6, 0x0

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v7

    add-int/lit8 v7, v7, -0x1

    invoke-virtual {v4, v6, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    .line 1445
    invoke-static {v4}, Lcom/mediatek/ngin3d/utils/JSON;->wrap(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    goto :goto_2

    .line 1458
    .end local v0    # "animation":Lcom/mediatek/ngin3d/animation/Animation;
    .end local v1    # "animations":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/mediatek/ngin3d/animation/Animation;>;"
    .end local v4    # "temp":Ljava/lang/String;
    :cond_3
    const/4 v5, 0x0

    goto :goto_1
.end method

.method public bridge synthetic dumpProperties()Ljava/lang/String;
    .locals 1

    .prologue
    .line 1
    invoke-super {p0}, Lcom/mediatek/ngin3d/Base;->dumpProperties()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic dumpProperties(Z)Ljava/lang/String;
    .locals 1

    .prologue
    .line 1
    invoke-super {p0, p1}, Lcom/mediatek/ngin3d/Base;->dumpProperties(Z)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public finishAnimations()V
    .locals 5

    .prologue
    .line 1346
    iget-object v2, p0, Lcom/mediatek/ngin3d/Actor;->mAnimationMap:Ljava/util/Map;

    if-eqz v2, :cond_0

    .line 1347
    iget-object v3, p0, Lcom/mediatek/ngin3d/Actor;->mAnimationMap:Ljava/util/Map;

    monitor-enter v3

    .line 1348
    :try_start_0
    new-instance v1, Ljava/util/ArrayList;

    iget-object v2, p0, Lcom/mediatek/ngin3d/Actor;->mAnimationMap:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 1349
    .local v1, "animations":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/mediatek/ngin3d/animation/Animation;>;"
    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-nez v4, :cond_1

    .line 1347
    monitor-exit v3

    .line 1354
    .end local v1    # "animations":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/mediatek/ngin3d/animation/Animation;>;"
    :cond_0
    return-void

    .line 1349
    .restart local v1    # "animations":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/mediatek/ngin3d/animation/Animation;>;"
    :cond_1
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mediatek/ngin3d/animation/Animation;

    .line 1350
    .local v0, "animation":Lcom/mediatek/ngin3d/animation/Animation;
    invoke-virtual {v0}, Lcom/mediatek/ngin3d/animation/Animation;->complete()Lcom/mediatek/ngin3d/animation/Animation;

    goto :goto_0

    .line 1347
    .end local v0    # "animation":Lcom/mediatek/ngin3d/animation/Animation;
    .end local v1    # "animations":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/mediatek/ngin3d/animation/Animation;>;"
    :catchall_0
    move-exception v2

    monitor-exit v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v2
.end method

.method public getColor()Lcom/mediatek/ngin3d/Color;
    .locals 2

    .prologue
    .line 1075
    sget-object v1, Lcom/mediatek/ngin3d/Actor;->PROP_COLOR:Lcom/mediatek/ngin3d/Property;

    invoke-virtual {p0, v1}, Lcom/mediatek/ngin3d/Actor;->getValue(Lcom/mediatek/ngin3d/Property;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mediatek/ngin3d/Color;

    .line 1077
    .local v0, "value":Lcom/mediatek/ngin3d/Color;
    if-nez v0, :cond_0

    .line 1078
    sget-object v0, Lcom/mediatek/ngin3d/Color;->WHITE:Lcom/mediatek/ngin3d/Color;

    .line 1081
    :cond_0
    return-object v0
.end method

.method public getDisplayArea()Lcom/mediatek/ngin3d/Box;
    .locals 1

    .prologue
    .line 1132
    sget-object v0, Lcom/mediatek/ngin3d/Actor;->PROP_DISPLAY_AREA:Lcom/mediatek/ngin3d/Property;

    invoke-virtual {p0, v0}, Lcom/mediatek/ngin3d/Actor;->getValue(Lcom/mediatek/ngin3d/Property;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mediatek/ngin3d/Box;

    return-object v0
.end method

.method public getId()I
    .locals 1

    .prologue
    .line 151
    iget v0, p0, Lcom/mediatek/ngin3d/Actor;->mId:I

    return v0
.end method

.method public bridge synthetic getKeyPathValue(Ljava/lang/String;)Ljava/lang/Object;
    .locals 1

    .prologue
    .line 1
    invoke-super {p0, p1}, Lcom/mediatek/ngin3d/Base;->getKeyPathValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public getLayer()Lcom/mediatek/ngin3d/Layer;
    .locals 1

    .prologue
    .line 208
    iget-object v0, p0, Lcom/mediatek/ngin3d/Actor;->mLayer:Lcom/mediatek/ngin3d/Layer;

    return-object v0
.end method

.method public getName()Ljava/lang/CharSequence;
    .locals 1

    .prologue
    .line 737
    sget-object v0, Lcom/mediatek/ngin3d/Actor;->PROP_NAME:Lcom/mediatek/ngin3d/Property;

    invoke-virtual {p0, v0}, Lcom/mediatek/ngin3d/Actor;->getValue(Lcom/mediatek/ngin3d/Property;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    return-object v0
.end method

.method public getNode()Lcom/mediatek/ngin3d/ActorNode;
    .locals 1

    .prologue
    .line 1266
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/mediatek/ngin3d/Actor;->getNode(Ljava/lang/String;)Lcom/mediatek/ngin3d/ActorNode;

    move-result-object v0

    return-object v0
.end method

.method public getNode(Ljava/lang/String;)Lcom/mediatek/ngin3d/ActorNode;
    .locals 2
    .param p1, "nodeName"    # Ljava/lang/String;

    .prologue
    .line 1278
    iget-object v1, p0, Lcom/mediatek/ngin3d/Actor;->mNodes:Ljava/util/Map;

    invoke-interface {v1, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mediatek/ngin3d/ActorNode;

    .line 1280
    .local v0, "node":Lcom/mediatek/ngin3d/ActorNode;
    if-nez v0, :cond_0

    .line 1281
    new-instance v0, Lcom/mediatek/ngin3d/ActorNode;

    .end local v0    # "node":Lcom/mediatek/ngin3d/ActorNode;
    invoke-direct {v0, p1}, Lcom/mediatek/ngin3d/ActorNode;-><init>(Ljava/lang/String;)V

    .line 1282
    .restart local v0    # "node":Lcom/mediatek/ngin3d/ActorNode;
    iget-object v1, p0, Lcom/mediatek/ngin3d/Actor;->mNodes:Ljava/util/Map;

    invoke-interface {v1, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1285
    :cond_0
    return-object v0
.end method

.method public getOpacity()I
    .locals 1

    .prologue
    .line 1110
    sget-object v0, Lcom/mediatek/ngin3d/Actor;->PROP_OPACITY:Lcom/mediatek/ngin3d/Property;

    invoke-virtual {p0, v0}, Lcom/mediatek/ngin3d/Actor;->getValue(Lcom/mediatek/ngin3d/Property;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
.end method

.method public getOwner()Ljava/lang/Object;
    .locals 1

    .prologue
    .line 190
    iget-object v0, p0, Lcom/mediatek/ngin3d/Actor;->mOwner:Ljava/lang/Object;

    return-object v0
.end method

.method public getPosition()Lcom/mediatek/ngin3d/Point;
    .locals 6

    .prologue
    .line 757
    sget-object v2, Lcom/mediatek/ngin3d/Actor;->PROP_POSITION:Lcom/mediatek/ngin3d/Property;

    invoke-virtual {p0, v2}, Lcom/mediatek/ngin3d/Actor;->getValue(Lcom/mediatek/ngin3d/Property;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mediatek/ngin3d/Point;

    .line 759
    .local v0, "point":Lcom/mediatek/ngin3d/Point;
    instance-of v2, v0, Lcom/mediatek/ngin3d/ImmutablePoint;

    if-eqz v2, :cond_0

    .line 760
    new-instance v1, Lcom/mediatek/ngin3d/Point;

    iget v2, v0, Lcom/mediatek/ngin3d/Point;->x:F

    iget v3, v0, Lcom/mediatek/ngin3d/Point;->y:F

    iget v4, v0, Lcom/mediatek/ngin3d/Point;->z:F

    iget-boolean v5, v0, Lcom/mediatek/ngin3d/Point;->isNormalized:Z

    invoke-direct {v1, v2, v3, v4, v5}, Lcom/mediatek/ngin3d/Point;-><init>(FFFZ)V

    .line 761
    .end local v0    # "point":Lcom/mediatek/ngin3d/Point;
    .local v1, "point":Lcom/mediatek/ngin3d/Point;
    invoke-virtual {p0, v1}, Lcom/mediatek/ngin3d/Actor;->setPosition(Lcom/mediatek/ngin3d/Point;)V

    move-object v0, v1

    .line 763
    .end local v1    # "point":Lcom/mediatek/ngin3d/Point;
    .restart local v0    # "point":Lcom/mediatek/ngin3d/Point;
    :cond_0
    return-object v0
.end method

.method public getPresentation()Lcom/mediatek/ngin3d/presentation/Presentation;
    .locals 1

    .prologue
    .line 240
    iget-object v0, p0, Lcom/mediatek/ngin3d/Actor;->mPresentation:Lcom/mediatek/ngin3d/presentation/Presentation;

    return-object v0
.end method

.method public getPresentationValue(Lcom/mediatek/ngin3d/Property;)Ljava/lang/Object;
    .locals 1
    .param p1, "property"    # Lcom/mediatek/ngin3d/Property;

    .prologue
    .line 555
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/mediatek/ngin3d/Actor;->getPresentationValue(Lcom/mediatek/ngin3d/Property;I)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public getPresentationValue(Lcom/mediatek/ngin3d/Property;I)Ljava/lang/Object;
    .locals 4
    .param p1, "property"    # Lcom/mediatek/ngin3d/Property;
    .param p2, "flags"    # I

    .prologue
    const/4 v0, 0x0

    .line 567
    iget-object v1, p0, Lcom/mediatek/ngin3d/Actor;->mPresentation:Lcom/mediatek/ngin3d/presentation/Presentation;

    if-nez v1, :cond_0

    .line 583
    :goto_0
    return-object v0

    .line 571
    :cond_0
    sget-object v1, Lcom/mediatek/ngin3d/Actor;->PROP_POSITION:Lcom/mediatek/ngin3d/Property;

    invoke-virtual {p1, v1}, Lcom/mediatek/ngin3d/Property;->sameInstance(Lcom/mediatek/ngin3d/Property;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 572
    iget-object v1, p0, Lcom/mediatek/ngin3d/Actor;->mPresentation:Lcom/mediatek/ngin3d/presentation/Presentation;

    and-int/lit8 v0, p2, 0x1

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    :goto_1
    invoke-interface {v1, v0}, Lcom/mediatek/ngin3d/presentation/Presentation;->getPosition(Z)Lcom/mediatek/ngin3d/Point;

    move-result-object v0

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    goto :goto_1

    .line 573
    :cond_2
    sget-object v1, Lcom/mediatek/ngin3d/Actor;->PROP_ROTATION:Lcom/mediatek/ngin3d/Property;

    invoke-virtual {p1, v1}, Lcom/mediatek/ngin3d/Property;->sameInstance(Lcom/mediatek/ngin3d/Property;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 574
    iget-object v0, p0, Lcom/mediatek/ngin3d/Actor;->mPresentation:Lcom/mediatek/ngin3d/presentation/Presentation;

    invoke-interface {v0}, Lcom/mediatek/ngin3d/presentation/Presentation;->getRotation()Lcom/mediatek/ngin3d/Rotation;

    move-result-object v0

    goto :goto_0

    .line 575
    :cond_3
    sget-object v1, Lcom/mediatek/ngin3d/Actor;->PROP_SCALE:Lcom/mediatek/ngin3d/Property;

    invoke-virtual {p1, v1}, Lcom/mediatek/ngin3d/Property;->sameInstance(Lcom/mediatek/ngin3d/Property;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 576
    iget-object v0, p0, Lcom/mediatek/ngin3d/Actor;->mPresentation:Lcom/mediatek/ngin3d/presentation/Presentation;

    invoke-interface {v0}, Lcom/mediatek/ngin3d/presentation/Presentation;->getScale()Lcom/mediatek/ngin3d/Scale;

    move-result-object v0

    goto :goto_0

    .line 577
    :cond_4
    sget-object v1, Lcom/mediatek/ngin3d/Actor;->PROP_VISIBLE:Lcom/mediatek/ngin3d/Property;

    invoke-virtual {p1, v1}, Lcom/mediatek/ngin3d/Property;->sameInstance(Lcom/mediatek/ngin3d/Property;)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 578
    iget-object v0, p0, Lcom/mediatek/ngin3d/Actor;->mPresentation:Lcom/mediatek/ngin3d/presentation/Presentation;

    invoke-interface {v0}, Lcom/mediatek/ngin3d/presentation/Presentation;->getVisible()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    goto :goto_0

    .line 580
    :cond_5
    const-string v1, "Ngin3d"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Unknown property name: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/mediatek/ngin3d/Property;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0
.end method

.method public bridge synthetic getProperty(Ljava/lang/String;)Lcom/mediatek/ngin3d/Property;
    .locals 1

    .prologue
    .line 1
    invoke-super {p0, p1}, Lcom/mediatek/ngin3d/Base;->getProperty(Ljava/lang/String;)Lcom/mediatek/ngin3d/Property;

    move-result-object v0

    return-object v0
.end method

.method public getReactive()Z
    .locals 1

    .prologue
    .line 1013
    iget-boolean v0, p0, Lcom/mediatek/ngin3d/Actor;->mReactive:Z

    return v0
.end method

.method public getRotation()Lcom/mediatek/ngin3d/Rotation;
    .locals 1

    .prologue
    .line 973
    sget-object v0, Lcom/mediatek/ngin3d/Actor;->PROP_ROTATION:Lcom/mediatek/ngin3d/Property;

    invoke-virtual {p0, v0}, Lcom/mediatek/ngin3d/Actor;->getValue(Lcom/mediatek/ngin3d/Property;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mediatek/ngin3d/Rotation;

    return-object v0
.end method

.method public getScale()Lcom/mediatek/ngin3d/Scale;
    .locals 1

    .prologue
    .line 992
    sget-object v0, Lcom/mediatek/ngin3d/Actor;->PROP_SCALE:Lcom/mediatek/ngin3d/Property;

    invoke-virtual {p0, v0}, Lcom/mediatek/ngin3d/Actor;->getValue(Lcom/mediatek/ngin3d/Property;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mediatek/ngin3d/Scale;

    return-object v0
.end method

.method public getTag()I
    .locals 1

    .prologue
    .line 171
    iget v0, p0, Lcom/mediatek/ngin3d/Actor;->mTag:I

    return v0
.end method

.method public getTrulyVisible()Z
    .locals 1

    .prologue
    .line 798
    iget-object v0, p0, Lcom/mediatek/ngin3d/Actor;->mPresentation:Lcom/mediatek/ngin3d/presentation/Presentation;

    if-nez v0, :cond_0

    .line 799
    const/4 v0, 0x0

    .line 801
    :goto_0
    return v0

    :cond_0
    iget-object v0, p0, Lcom/mediatek/ngin3d/Actor;->mPresentation:Lcom/mediatek/ngin3d/presentation/Presentation;

    invoke-interface {v0}, Lcom/mediatek/ngin3d/presentation/Presentation;->getTrulyVisible()Z

    move-result v0

    goto :goto_0
.end method

.method public bridge synthetic getValue(Lcom/mediatek/ngin3d/Property;)Ljava/lang/Object;
    .locals 1

    .prologue
    .line 1
    invoke-super {p0, p1}, Lcom/mediatek/ngin3d/Base;->getValue(Lcom/mediatek/ngin3d/Property;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public getVisible()Z
    .locals 1

    .prologue
    .line 785
    sget-object v0, Lcom/mediatek/ngin3d/Actor;->PROP_VISIBLE:Lcom/mediatek/ngin3d/Property;

    invoke-virtual {p0, v0}, Lcom/mediatek/ngin3d/Actor;->getValue(Lcom/mediatek/ngin3d/Property;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public hitTest(Lcom/mediatek/ngin3d/Point;)Lcom/mediatek/ngin3d/Actor;
    .locals 2
    .param p1, "screenPoint"    # Lcom/mediatek/ngin3d/Point;

    .prologue
    .line 1211
    invoke-virtual {p0, p1}, Lcom/mediatek/ngin3d/Actor;->hitTestFull(Lcom/mediatek/ngin3d/Point;)Lcom/mediatek/ngin3d/HitTestResult;

    move-result-object v0

    .line 1212
    .local v0, "result":Lcom/mediatek/ngin3d/HitTestResult;
    invoke-virtual {v0}, Lcom/mediatek/ngin3d/HitTestResult;->getActor()Lcom/mediatek/ngin3d/Actor;

    move-result-object v1

    return-object v1
.end method

.method public declared-synchronized hitTestFull(Lcom/mediatek/ngin3d/Point;)Lcom/mediatek/ngin3d/HitTestResult;
    .locals 12
    .param p1, "screenPoint"    # Lcom/mediatek/ngin3d/Point;

    .prologue
    const/4 v11, 0x0

    .line 1223
    monitor-enter p0

    :try_start_0
    new-instance v0, Lcom/mediatek/ngin3d/HitTestResult;

    invoke-direct {v0}, Lcom/mediatek/ngin3d/HitTestResult;-><init>()V

    .line 1225
    .local v0, "result":Lcom/mediatek/ngin3d/HitTestResult;
    iget-object v1, p0, Lcom/mediatek/ngin3d/Actor;->mPresentation:Lcom/mediatek/ngin3d/presentation/Presentation;

    if-eqz v1, :cond_2

    .line 1226
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/Actor;->getLayer()Lcom/mediatek/ngin3d/Layer;

    move-result-object v9

    .line 1227
    .local v9, "layer":Lcom/mediatek/ngin3d/Layer;
    if-nez v9, :cond_3

    .line 1229
    .local v11, "renderLayer":Lcom/mediatek/ngin3d/presentation/RenderLayer;
    :goto_0
    iget-object v1, p0, Lcom/mediatek/ngin3d/Actor;->mPresentation:Lcom/mediatek/ngin3d/presentation/Presentation;

    invoke-interface {v1, p1, v11}, Lcom/mediatek/ngin3d/presentation/Presentation;->hitTest(Lcom/mediatek/ngin3d/Point;Lcom/mediatek/ngin3d/presentation/RenderLayer;)Lcom/mediatek/ngin3d/presentation/PresentationHitTestResult;

    move-result-object v8

    .line 1232
    .local v8, "hit":Lcom/mediatek/ngin3d/presentation/PresentationHitTestResult;
    invoke-virtual {v8}, Lcom/mediatek/ngin3d/presentation/PresentationHitTestResult;->getActorPresentation()Lcom/mediatek/ngin3d/presentation/Presentation;

    move-result-object v7

    .line 1233
    .local v7, "actorPresentation":Lcom/mediatek/ngin3d/presentation/Presentation;
    if-eqz v7, :cond_1

    .line 1234
    invoke-interface {v7}, Lcom/mediatek/ngin3d/presentation/Presentation;->getOwner()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/mediatek/ngin3d/Actor;

    .line 1236
    .local v6, "actor":Lcom/mediatek/ngin3d/Actor;
    :goto_1
    if-eqz v6, :cond_0

    invoke-virtual {v6}, Lcom/mediatek/ngin3d/Actor;->getReactive()Z

    move-result v1

    if-nez v1, :cond_0

    if-ne v6, p0, :cond_4

    .line 1240
    :cond_0
    invoke-virtual {v0, v6}, Lcom/mediatek/ngin3d/HitTestResult;->setActor(Lcom/mediatek/ngin3d/Actor;)V

    .line 1243
    invoke-virtual {v8}, Lcom/mediatek/ngin3d/presentation/PresentationHitTestResult;->getActorNodePresentation()Lcom/mediatek/ngin3d/presentation/IActorNodePresentation;

    move-result-object v10

    .line 1244
    .local v10, "nodePresentation":Lcom/mediatek/ngin3d/presentation/IActorNodePresentation;
    if-eqz v10, :cond_1

    .line 1245
    invoke-interface {v10}, Lcom/mediatek/ngin3d/presentation/IActorNodePresentation;->getOwner()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mediatek/ngin3d/ActorNode;

    invoke-virtual {v0, v1}, Lcom/mediatek/ngin3d/HitTestResult;->setNode(Lcom/mediatek/ngin3d/ActorNode;)V

    .line 1250
    .end local v6    # "actor":Lcom/mediatek/ngin3d/Actor;
    .end local v10    # "nodePresentation":Lcom/mediatek/ngin3d/presentation/IActorNodePresentation;
    :cond_1
    invoke-virtual {v8}, Lcom/mediatek/ngin3d/presentation/PresentationHitTestResult;->getRayStart()Lcom/mediatek/ngin3d/Point;

    move-result-object v1

    .line 1251
    invoke-virtual {v8}, Lcom/mediatek/ngin3d/presentation/PresentationHitTestResult;->getRayDirection()Lcom/mediatek/ngin3d/Point;

    move-result-object v2

    .line 1252
    const/4 v3, 0x0

    .line 1253
    invoke-virtual {v8}, Lcom/mediatek/ngin3d/presentation/PresentationHitTestResult;->getRayHit()Lcom/mediatek/ngin3d/Point;

    move-result-object v4

    .line 1254
    invoke-virtual {v8}, Lcom/mediatek/ngin3d/presentation/PresentationHitTestResult;->getRayHitNormal()Lcom/mediatek/ngin3d/Point;

    move-result-object v5

    .line 1249
    invoke-virtual/range {v0 .. v5}, Lcom/mediatek/ngin3d/HitTestResult;->setRay(Lcom/mediatek/ngin3d/Point;Lcom/mediatek/ngin3d/Point;Lcom/mediatek/ngin3d/Point;Lcom/mediatek/ngin3d/Point;Lcom/mediatek/ngin3d/Point;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1257
    .end local v7    # "actorPresentation":Lcom/mediatek/ngin3d/presentation/Presentation;
    .end local v8    # "hit":Lcom/mediatek/ngin3d/presentation/PresentationHitTestResult;
    .end local v9    # "layer":Lcom/mediatek/ngin3d/Layer;
    .end local v11    # "renderLayer":Lcom/mediatek/ngin3d/presentation/RenderLayer;
    :cond_2
    monitor-exit p0

    return-object v0

    .line 1227
    .restart local v9    # "layer":Lcom/mediatek/ngin3d/Layer;
    :cond_3
    :try_start_1
    invoke-virtual {v9}, Lcom/mediatek/ngin3d/Layer;->getRenderLayer()Lcom/mediatek/ngin3d/presentation/RenderLayer;

    move-result-object v11

    goto :goto_0

    .line 1237
    .restart local v6    # "actor":Lcom/mediatek/ngin3d/Actor;
    .restart local v7    # "actorPresentation":Lcom/mediatek/ngin3d/presentation/Presentation;
    .restart local v8    # "hit":Lcom/mediatek/ngin3d/presentation/PresentationHitTestResult;
    .restart local v11    # "renderLayer":Lcom/mediatek/ngin3d/presentation/RenderLayer;
    :cond_4
    invoke-virtual {v6}, Lcom/mediatek/ngin3d/Actor;->getOwner()Ljava/lang/Object;

    move-result-object v6

    .end local v6    # "actor":Lcom/mediatek/ngin3d/Actor;
    check-cast v6, Lcom/mediatek/ngin3d/Actor;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .restart local v6    # "actor":Lcom/mediatek/ngin3d/Actor;
    goto :goto_1

    .line 1223
    .end local v0    # "result":Lcom/mediatek/ngin3d/HitTestResult;
    .end local v6    # "actor":Lcom/mediatek/ngin3d/Actor;
    .end local v7    # "actorPresentation":Lcom/mediatek/ngin3d/presentation/Presentation;
    .end local v8    # "hit":Lcom/mediatek/ngin3d/presentation/PresentationHitTestResult;
    .end local v9    # "layer":Lcom/mediatek/ngin3d/Layer;
    .end local v11    # "renderLayer":Lcom/mediatek/ngin3d/presentation/RenderLayer;
    :catchall_0
    move-exception v1

    monitor-exit p0

    throw v1
.end method

.method public isAnimationStarted()Z
    .locals 3

    .prologue
    const/4 v0, 0x0

    .line 1362
    iget-object v1, p0, Lcom/mediatek/ngin3d/Actor;->mAnimationMap:Ljava/util/Map;

    if-eqz v1, :cond_0

    .line 1363
    iget-object v1, p0, Lcom/mediatek/ngin3d/Actor;->mAnimationMap:Ljava/util/Map;

    monitor-enter v1

    .line 1364
    :try_start_0
    iget-object v2, p0, Lcom/mediatek/ngin3d/Actor;->mAnimationMap:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1

    :goto_0
    monitor-exit v1

    .line 1367
    :cond_0
    return v0

    .line 1364
    :cond_1
    const/4 v0, 0x1

    goto :goto_0

    .line 1363
    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public isDirty()Z
    .locals 1

    .prologue
    .line 697
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/Actor;->dirtyValueExists()Z

    move-result v0

    if-nez v0, :cond_1

    .line 698
    iget-object v0, p0, Lcom/mediatek/ngin3d/Actor;->mPresentation:Lcom/mediatek/ngin3d/presentation/Presentation;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mediatek/ngin3d/Actor;->mPresentation:Lcom/mediatek/ngin3d/presentation/Presentation;

    invoke-interface {v0}, Lcom/mediatek/ngin3d/presentation/Presentation;->isDynamic()Z

    move-result v0

    if-nez v0, :cond_1

    .line 699
    :cond_0
    invoke-direct {p0}, Lcom/mediatek/ngin3d/Actor;->dirtyActorNodeExists()Z

    move-result v0

    if-nez v0, :cond_1

    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_1
    const/4 v0, 0x1

    .line 697
    goto :goto_0
.end method

.method public isPropertyLocked(Lcom/mediatek/ngin3d/Property;)Z
    .locals 1
    .param p1, "property"    # Lcom/mediatek/ngin3d/Property;

    .prologue
    .line 1046
    iget-object v0, p0, Lcom/mediatek/ngin3d/Actor;->mLockedProperties:Ljava/util/ArrayList;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mediatek/ngin3d/Actor;->mLockedProperties:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isRealized()Z
    .locals 1

    .prologue
    .line 1181
    iget-object v0, p0, Lcom/mediatek/ngin3d/Actor;->mPresentation:Lcom/mediatek/ngin3d/presentation/Presentation;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public varargs lockProperty([Lcom/mediatek/ngin3d/Property;)V
    .locals 2
    .param p1, "properties"    # [Lcom/mediatek/ngin3d/Property;

    .prologue
    .line 1024
    invoke-direct {p0}, Lcom/mediatek/ngin3d/Actor;->getLockProperties()Ljava/util/ArrayList;

    move-result-object v0

    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 1025
    return-void
.end method

.method protected notifyOfLayer(Lcom/mediatek/ngin3d/Layer;)V
    .locals 0
    .param p1, "layer"    # Lcom/mediatek/ngin3d/Layer;

    .prologue
    .line 199
    iput-object p1, p0, Lcom/mediatek/ngin3d/Actor;->mLayer:Lcom/mediatek/ngin3d/Layer;

    .line 200
    return-void
.end method

.method public onAnimationStarted(Ljava/lang/String;Lcom/mediatek/ngin3d/animation/Animation;)V
    .locals 3
    .param p1, "key"    # Ljava/lang/String;
    .param p2, "animation"    # Lcom/mediatek/ngin3d/animation/Animation;

    .prologue
    .line 1302
    iget-object v2, p0, Lcom/mediatek/ngin3d/Actor;->mAnimationMap:Ljava/util/Map;

    monitor-enter v2

    .line 1303
    :try_start_0
    iget-object v1, p0, Lcom/mediatek/ngin3d/Actor;->mAnimationMap:Ljava/util/Map;

    invoke-interface {v1, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mediatek/ngin3d/animation/Animation;

    .line 1304
    .local v0, "existing":Lcom/mediatek/ngin3d/animation/Animation;
    if-eq v0, p2, :cond_1

    .line 1305
    if-eqz v0, :cond_0

    .line 1306
    invoke-virtual {v0}, Lcom/mediatek/ngin3d/animation/Animation;->stop()Lcom/mediatek/ngin3d/animation/Animation;

    .line 1308
    :cond_0
    iget-object v1, p0, Lcom/mediatek/ngin3d/Actor;->mAnimationMap:Ljava/util/Map;

    invoke-interface {v1, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1302
    :cond_1
    monitor-exit v2

    .line 1311
    return-void

    .line 1302
    .end local v0    # "existing":Lcom/mediatek/ngin3d/animation/Animation;
    :catchall_0
    move-exception v1

    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public onAnimationStopped(Ljava/lang/String;)V
    .locals 2
    .param p1, "key"    # Ljava/lang/String;

    .prologue
    .line 1320
    iget-object v0, p0, Lcom/mediatek/ngin3d/Actor;->mAnimationMap:Ljava/util/Map;

    if-eqz v0, :cond_0

    .line 1321
    iget-object v1, p0, Lcom/mediatek/ngin3d/Actor;->mAnimationMap:Ljava/util/Map;

    monitor-enter v1

    .line 1322
    :try_start_0
    iget-object v0, p0, Lcom/mediatek/ngin3d/Actor;->mAnimationMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1321
    monitor-exit v1

    .line 1325
    :cond_0
    return-void

    .line 1321
    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public declared-synchronized realize(Lcom/mediatek/ngin3d/presentation/PresentationEngine;)V
    .locals 3
    .param p1, "presentationEngine"    # Lcom/mediatek/ngin3d/presentation/PresentationEngine;

    .prologue
    .line 1145
    monitor-enter p0

    :try_start_0
    iget-object v1, p0, Lcom/mediatek/ngin3d/Actor;->mPresentation:Lcom/mediatek/ngin3d/presentation/Presentation;

    if-nez v1, :cond_0

    .line 1147
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/Actor;->makeAllPropertiesDirty()V

    .line 1148
    invoke-virtual {p0, p1}, Lcom/mediatek/ngin3d/Actor;->createPresentation(Lcom/mediatek/ngin3d/presentation/PresentationEngine;)Lcom/mediatek/ngin3d/presentation/Presentation;

    move-result-object v1

    iput-object v1, p0, Lcom/mediatek/ngin3d/Actor;->mPresentation:Lcom/mediatek/ngin3d/presentation/Presentation;

    .line 1149
    iget-object v1, p0, Lcom/mediatek/ngin3d/Actor;->mPresentation:Lcom/mediatek/ngin3d/presentation/Presentation;

    invoke-interface {v1, p0}, Lcom/mediatek/ngin3d/presentation/Presentation;->initialize(Ljava/lang/Object;)V

    .line 1154
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/Actor;->applyAllProperties()V

    .line 1157
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/Actor;->applyAllKeyPathProperties()V

    .line 1162
    :cond_0
    iget-object v1, p0, Lcom/mediatek/ngin3d/Actor;->mDirtyProperties:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    .line 1165
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/Actor;->applyAllDirtyValues()V

    .line 1166
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/Actor;->refreshState()V

    .line 1169
    iget-object v1, p0, Lcom/mediatek/ngin3d/Actor;->mNodes:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-result v2

    if-nez v2, :cond_1

    .line 1172
    monitor-exit p0

    return-void

    .line 1169
    :cond_1
    :try_start_1
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mediatek/ngin3d/ActorNode;

    .line 1170
    .local v0, "node":Lcom/mediatek/ngin3d/ActorNode;
    iget-object v2, p0, Lcom/mediatek/ngin3d/Actor;->mPresentation:Lcom/mediatek/ngin3d/presentation/Presentation;

    invoke-virtual {v0, v2}, Lcom/mediatek/ngin3d/ActorNode;->realize(Lcom/mediatek/ngin3d/presentation/Presentation;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 1145
    .end local v0    # "node":Lcom/mediatek/ngin3d/ActorNode;
    :catchall_0
    move-exception v1

    monitor-exit p0

    throw v1
.end method

.method protected refreshState()V
    .locals 0

    .prologue
    .line 539
    return-void
.end method

.method public requestRender()V
    .locals 1

    .prologue
    .line 685
    iget-object v0, p0, Lcom/mediatek/ngin3d/Actor;->mPresentation:Lcom/mediatek/ngin3d/presentation/Presentation;

    if-eqz v0, :cond_0

    .line 686
    iget-object v0, p0, Lcom/mediatek/ngin3d/Actor;->mPresentation:Lcom/mediatek/ngin3d/presentation/Presentation;

    invoke-interface {v0}, Lcom/mediatek/ngin3d/presentation/Presentation;->requestRender()V

    .line 688
    :cond_0
    return-void
.end method

.method public setColor(Lcom/mediatek/ngin3d/Color;)V
    .locals 1
    .param p1, "color"    # Lcom/mediatek/ngin3d/Color;

    .prologue
    .line 1066
    sget-object v0, Lcom/mediatek/ngin3d/Actor;->PROP_COLOR:Lcom/mediatek/ngin3d/Property;

    invoke-virtual {p0, v0, p1}, Lcom/mediatek/ngin3d/Actor;->setValueInTransaction(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;)Z

    .line 1067
    return-void
.end method

.method public setDisplayArea(Lcom/mediatek/ngin3d/Box;)V
    .locals 1
    .param p1, "area"    # Lcom/mediatek/ngin3d/Box;

    .prologue
    .line 1123
    sget-object v0, Lcom/mediatek/ngin3d/Actor;->PROP_DISPLAY_AREA:Lcom/mediatek/ngin3d/Property;

    invoke-virtual {p0, v0, p1}, Lcom/mediatek/ngin3d/Actor;->setValueInTransaction(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;)Z

    .line 1124
    return-void
.end method

.method public setKeyPathValue(Ljava/lang/String;Ljava/lang/Object;)Z
    .locals 1
    .param p1, "keyPath"    # Ljava/lang/String;
    .param p2, "value"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ")Z"
        }
    .end annotation

    .prologue
    .line 660
    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, v0}, Lcom/mediatek/ngin3d/Actor;->setKeyPathValue(Ljava/lang/String;Ljava/lang/Object;Lcom/mediatek/ngin3d/Property;)Z

    move-result v0

    return v0
.end method

.method public setKeyPathValue(Ljava/lang/String;Ljava/lang/Object;Lcom/mediatek/ngin3d/Property;)Z
    .locals 1
    .param p1, "keyPath"    # Ljava/lang/String;
    .param p2, "value"    # Ljava/lang/Object;
    .param p3, "dependsOn"    # Lcom/mediatek/ngin3d/Property;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            "Lcom/mediatek/ngin3d/Property;",
            ")Z"
        }
    .end annotation

    .prologue
    .line 672
    invoke-super {p0, p1, p2, p3}, Lcom/mediatek/ngin3d/Base;->setKeyPathValue(Ljava/lang/String;Ljava/lang/Object;Lcom/mediatek/ngin3d/Property;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 673
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/Actor;->requestRender()V

    .line 674
    const/4 v0, 0x1

    .line 676
    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public setMaterial(Ljava/lang/String;)V
    .locals 1
    .param p1, "name"    # Ljava/lang/String;

    .prologue
    .line 813
    const-string v0, ""

    invoke-virtual {p0, v0, p1}, Lcom/mediatek/ngin3d/Actor;->setMaterial(Ljava/lang/String;Ljava/lang/String;)V

    .line 814
    return-void
.end method

.method public setMaterial(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2
    .param p1, "nodeName"    # Ljava/lang/String;
    .param p2, "name"    # Ljava/lang/String;

    .prologue
    .line 827
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "material."

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0, p2}, Lcom/mediatek/ngin3d/Actor;->setKeyPathValue(Ljava/lang/String;Ljava/lang/Object;)Z

    .line 828
    return-void
.end method

.method public setMaterialProperty(Ljava/lang/String;F)V
    .locals 1
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "value"    # F

    .prologue
    .line 860
    const-string v0, ""

    invoke-virtual {p0, v0, p1, p2}, Lcom/mediatek/ngin3d/Actor;->setMaterialProperty(Ljava/lang/String;Ljava/lang/String;F)V

    .line 861
    return-void
.end method

.method public setMaterialProperty(Ljava/lang/String;I)V
    .locals 1
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "value"    # I

    .prologue
    .line 837
    const-string v0, ""

    invoke-virtual {p0, v0, p1, p2}, Lcom/mediatek/ngin3d/Actor;->setMaterialProperty(Ljava/lang/String;Ljava/lang/String;I)V

    .line 838
    return-void
.end method

.method public setMaterialProperty(Ljava/lang/String;Lcom/mediatek/ngin3d/Point;)V
    .locals 1
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "value"    # Lcom/mediatek/ngin3d/Point;

    .prologue
    .line 906
    const-string v0, ""

    invoke-virtual {p0, v0, p1, p2}, Lcom/mediatek/ngin3d/Actor;->setMaterialProperty(Ljava/lang/String;Ljava/lang/String;Lcom/mediatek/ngin3d/Point;)V

    .line 907
    return-void
.end method

.method public setMaterialProperty(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "textureName"    # Ljava/lang/String;

    .prologue
    .line 929
    const-string v0, ""

    invoke-virtual {p0, v0, p1, p2}, Lcom/mediatek/ngin3d/Actor;->setMaterialProperty(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 930
    return-void
.end method

.method public setMaterialProperty(Ljava/lang/String;Ljava/lang/String;F)V
    .locals 2
    .param p1, "nodeName"    # Ljava/lang/String;
    .param p2, "name"    # Ljava/lang/String;
    .param p3, "value"    # F

    .prologue
    .line 872
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "material_property_float."

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 873
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    .line 872
    invoke-virtual {p0, v0, v1}, Lcom/mediatek/ngin3d/Actor;->setKeyPathValue(Ljava/lang/String;Ljava/lang/Object;)Z

    .line 874
    return-void
.end method

.method public setMaterialProperty(Ljava/lang/String;Ljava/lang/String;I)V
    .locals 2
    .param p1, "nodeName"    # Ljava/lang/String;
    .param p2, "name"    # Ljava/lang/String;
    .param p3, "value"    # I

    .prologue
    .line 848
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "material_property_int."

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 849
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 848
    invoke-virtual {p0, v0, v1}, Lcom/mediatek/ngin3d/Actor;->setKeyPathValue(Ljava/lang/String;Ljava/lang/Object;)Z

    .line 850
    return-void
.end method

.method public setMaterialProperty(Ljava/lang/String;Ljava/lang/String;Landroid/graphics/Bitmap;)V
    .locals 2
    .param p1, "nodeName"    # Ljava/lang/String;
    .param p2, "name"    # Ljava/lang/String;
    .param p3, "bitmap"    # Landroid/graphics/Bitmap;

    .prologue
    .line 954
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "material_property_bitmap."

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 955
    const-string v1, "."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 954
    invoke-virtual {p0, v0, p3}, Lcom/mediatek/ngin3d/Actor;->setKeyPathValue(Ljava/lang/String;Ljava/lang/Object;)Z

    .line 956
    return-void
.end method

.method public setMaterialProperty(Ljava/lang/String;Ljava/lang/String;Lcom/mediatek/ngin3d/Point;)V
    .locals 2
    .param p1, "nodeName"    # Ljava/lang/String;
    .param p2, "name"    # Ljava/lang/String;
    .param p3, "value"    # Lcom/mediatek/ngin3d/Point;

    .prologue
    .line 917
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "material_property_point."

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 918
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 917
    invoke-virtual {p0, v0, p3}, Lcom/mediatek/ngin3d/Actor;->setKeyPathValue(Ljava/lang/String;Ljava/lang/Object;)Z

    .line 919
    return-void
.end method

.method public setMaterialProperty(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2
    .param p1, "nodeName"    # Ljava/lang/String;
    .param p2, "name"    # Ljava/lang/String;
    .param p3, "textureName"    # Ljava/lang/String;

    .prologue
    .line 941
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "material_property_texture."

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 942
    const-string v1, "."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 941
    invoke-virtual {p0, v0, p3}, Lcom/mediatek/ngin3d/Actor;->setKeyPathValue(Ljava/lang/String;Ljava/lang/Object;)Z

    .line 943
    return-void
.end method

.method public setMaterialProperty(Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 2
    .param p1, "nodeName"    # Ljava/lang/String;
    .param p2, "name"    # Ljava/lang/String;
    .param p3, "value"    # Z

    .prologue
    .line 895
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "material_property_boolean."

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 896
    const-string v1, "."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    .line 895
    invoke-virtual {p0, v0, v1}, Lcom/mediatek/ngin3d/Actor;->setKeyPathValue(Ljava/lang/String;Ljava/lang/Object;)Z

    .line 897
    return-void
.end method

.method public setMaterialProperty(Ljava/lang/String;Z)V
    .locals 1
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "value"    # Z

    .prologue
    .line 883
    const-string v0, ""

    invoke-virtual {p0, v0, p1, p2}, Lcom/mediatek/ngin3d/Actor;->setMaterialProperty(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 884
    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .locals 1
    .param p1, "name"    # Ljava/lang/String;

    .prologue
    .line 728
    sget-object v0, Lcom/mediatek/ngin3d/Actor;->PROP_NAME:Lcom/mediatek/ngin3d/Property;

    invoke-virtual {p0, v0, p1}, Lcom/mediatek/ngin3d/Actor;->setValue(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;)Z

    .line 729
    return-void
.end method

.method public setOpacity(I)V
    .locals 3
    .param p1, "opacity"    # I

    .prologue
    .line 1098
    if-ltz p1, :cond_0

    const/16 v0, 0xff

    if-le p1, v0, :cond_1

    .line 1099
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Invalid opacity value: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1101
    :cond_1
    sget-object v0, Lcom/mediatek/ngin3d/Actor;->PROP_OPACITY:Lcom/mediatek/ngin3d/Property;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/mediatek/ngin3d/Actor;->setValue(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;)Z

    .line 1102
    return-void
.end method

.method public setOwner(Ljava/lang/Object;)V
    .locals 0
    .param p1, "owner"    # Ljava/lang/Object;

    .prologue
    .line 181
    iput-object p1, p0, Lcom/mediatek/ngin3d/Actor;->mOwner:Ljava/lang/Object;

    .line 182
    return-void
.end method

.method public setPosition(Lcom/mediatek/ngin3d/Point;)V
    .locals 1
    .param p1, "pos"    # Lcom/mediatek/ngin3d/Point;

    .prologue
    .line 748
    sget-object v0, Lcom/mediatek/ngin3d/Actor;->PROP_POSITION:Lcom/mediatek/ngin3d/Property;

    invoke-virtual {p0, v0, p1}, Lcom/mediatek/ngin3d/Actor;->setValueInTransaction(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;)Z

    .line 749
    return-void
.end method

.method protected setPropertyChain(Lcom/mediatek/ngin3d/Base$PropertyChain;)V
    .locals 0
    .param p1, "chain"    # Lcom/mediatek/ngin3d/Base$PropertyChain;

    .prologue
    .line 230
    invoke-super {p0, p1}, Lcom/mediatek/ngin3d/Base;->setPropertyChain(Lcom/mediatek/ngin3d/Base$PropertyChain;)V

    .line 231
    return-void
.end method

.method public setReactive(Z)V
    .locals 0
    .param p1, "reactive"    # Z

    .prologue
    .line 1004
    iput-boolean p1, p0, Lcom/mediatek/ngin3d/Actor;->mReactive:Z

    .line 1005
    return-void
.end method

.method public setRotation(Lcom/mediatek/ngin3d/Rotation;)V
    .locals 1
    .param p1, "rotation"    # Lcom/mediatek/ngin3d/Rotation;

    .prologue
    .line 964
    sget-object v0, Lcom/mediatek/ngin3d/Actor;->PROP_ROTATION:Lcom/mediatek/ngin3d/Property;

    invoke-virtual {p0, v0, p1}, Lcom/mediatek/ngin3d/Actor;->setValueInTransaction(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;)Z

    .line 965
    return-void
.end method

.method public setScale(Lcom/mediatek/ngin3d/Scale;)V
    .locals 1
    .param p1, "scale"    # Lcom/mediatek/ngin3d/Scale;

    .prologue
    .line 983
    sget-object v0, Lcom/mediatek/ngin3d/Actor;->PROP_SCALE:Lcom/mediatek/ngin3d/Property;

    invoke-virtual {p0, v0, p1}, Lcom/mediatek/ngin3d/Actor;->setValueInTransaction(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;)Z

    .line 984
    return-void
.end method

.method public setTag(I)V
    .locals 0
    .param p1, "tag"    # I

    .prologue
    .line 161
    iput p1, p0, Lcom/mediatek/ngin3d/Actor;->mTag:I

    .line 162
    return-void
.end method

.method public final setValue(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lcom/mediatek/ngin3d/Property",
            "<TT;>;TT;)Z"
        }
    .end annotation

    .prologue
    .line 649
    .local p1, "property":Lcom/mediatek/ngin3d/Property;, "Lcom/mediatek/ngin3d/Property<TT;>;"
    .local p2, "newValue":Ljava/lang/Object;, "TT;"
    const/4 v0, 0x1

    invoke-virtual {p0, p1, p2, v0}, Lcom/mediatek/ngin3d/Actor;->setValue(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;Z)Z

    move-result v0

    return v0
.end method

.method public final setValue(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;Z)Z
    .locals 1
    .param p3, "dirty"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lcom/mediatek/ngin3d/Property",
            "<TT;>;TT;Z)Z"
        }
    .end annotation

    .prologue
    .line 630
    .local p1, "property":Lcom/mediatek/ngin3d/Property;, "Lcom/mediatek/ngin3d/Property<TT;>;"
    .local p2, "newValue":Ljava/lang/Object;, "TT;"
    invoke-direct {p0, p1}, Lcom/mediatek/ngin3d/Actor;->checkPropertyLocked(Lcom/mediatek/ngin3d/Property;)V

    .line 632
    invoke-super {p0, p1, p2, p3}, Lcom/mediatek/ngin3d/Base;->setValue(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 633
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/Actor;->requestRender()V

    .line 634
    const/4 v0, 0x1

    .line 636
    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method protected final setValueInTransaction(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;)Z
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lcom/mediatek/ngin3d/Property",
            "<TT;>;TT;)Z"
        }
    .end annotation

    .prologue
    .line 602
    .local p1, "property":Lcom/mediatek/ngin3d/Property;, "Lcom/mediatek/ngin3d/Property<TT;>;"
    .local p2, "newValue":Ljava/lang/Object;, "TT;"
    invoke-direct {p0, p1}, Lcom/mediatek/ngin3d/Actor;->checkPropertyLocked(Lcom/mediatek/ngin3d/Property;)V

    .line 605
    invoke-static {}, Lcom/mediatek/ngin3d/Transaction;->getActive()Lcom/mediatek/ngin3d/Transaction;

    move-result-object v0

    .line 606
    .local v0, "transaction":Lcom/mediatek/ngin3d/Transaction;
    if-nez v0, :cond_0

    .line 608
    invoke-virtual {p0, p1, p2}, Lcom/mediatek/ngin3d/Actor;->setValue(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;)Z

    move-result v1

    .line 615
    :goto_0
    return v1

    .line 610
    :cond_0
    const/4 v1, 0x0

    invoke-virtual {p0, p1, p2, v1}, Lcom/mediatek/ngin3d/Actor;->setValue(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;Z)Z

    .line 611
    iget-object v1, p0, Lcom/mediatek/ngin3d/Actor;->mDirtyProperties:Ljava/util/ArrayList;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 612
    iget-object v1, p0, Lcom/mediatek/ngin3d/Actor;->mDirtyProperties:Ljava/util/ArrayList;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 613
    invoke-virtual {v0, p0, p1, p2}, Lcom/mediatek/ngin3d/Transaction;->addPropertyModification(Lcom/mediatek/ngin3d/Actor;Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;)V

    .line 615
    :cond_1
    const/4 v1, 0x1

    goto :goto_0
.end method

.method public setVisible(Z)V
    .locals 2
    .param p1, "visible"    # Z

    .prologue
    .line 776
    sget-object v0, Lcom/mediatek/ngin3d/Actor;->PROP_VISIBLE:Lcom/mediatek/ngin3d/Property;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/mediatek/ngin3d/Actor;->setValueInTransaction(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;)Z

    .line 777
    return-void
.end method

.method public stopAnimations()V
    .locals 5

    .prologue
    .line 1331
    iget-object v2, p0, Lcom/mediatek/ngin3d/Actor;->mAnimationMap:Ljava/util/Map;

    if-eqz v2, :cond_0

    .line 1332
    iget-object v3, p0, Lcom/mediatek/ngin3d/Actor;->mAnimationMap:Ljava/util/Map;

    monitor-enter v3

    .line 1333
    :try_start_0
    new-instance v1, Ljava/util/ArrayList;

    iget-object v2, p0, Lcom/mediatek/ngin3d/Actor;->mAnimationMap:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 1334
    .local v1, "animations":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/mediatek/ngin3d/animation/Animation;>;"
    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-nez v4, :cond_1

    .line 1332
    monitor-exit v3

    .line 1339
    .end local v1    # "animations":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/mediatek/ngin3d/animation/Animation;>;"
    :cond_0
    return-void

    .line 1334
    .restart local v1    # "animations":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/mediatek/ngin3d/animation/Animation;>;"
    :cond_1
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mediatek/ngin3d/animation/Animation;

    .line 1335
    .local v0, "animation":Lcom/mediatek/ngin3d/animation/Animation;
    invoke-virtual {v0}, Lcom/mediatek/ngin3d/animation/Animation;->stop()Lcom/mediatek/ngin3d/animation/Animation;

    goto :goto_0

    .line 1332
    .end local v0    # "animation":Lcom/mediatek/ngin3d/animation/Animation;
    .end local v1    # "animations":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/mediatek/ngin3d/animation/Animation;>;"
    :catchall_0
    move-exception v2

    monitor-exit v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v2
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .prologue
    .line 1519
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Actor{mId="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/mediatek/ngin3d/Actor;->mId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mTag="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/mediatek/ngin3d/Actor;->mTag:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mReactive="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lcom/mediatek/ngin3d/Actor;->mReactive:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1520
    const-string v1, ", mOwner="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/mediatek/ngin3d/Actor;->mOwner:Ljava/lang/Object;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mPresentation="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/mediatek/ngin3d/Actor;->mPresentation:Lcom/mediatek/ngin3d/presentation/Presentation;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1519
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic touchProperty(Lcom/mediatek/ngin3d/Property;)V
    .locals 0

    .prologue
    .line 1
    invoke-super {p0, p1}, Lcom/mediatek/ngin3d/Base;->touchProperty(Lcom/mediatek/ngin3d/Property;)V

    return-void
.end method

.method public bridge synthetic touchProperty(Ljava/lang/String;)V
    .locals 0

    .prologue
    .line 1
    invoke-super {p0, p1}, Lcom/mediatek/ngin3d/Base;->touchProperty(Ljava/lang/String;)V

    return-void
.end method

.method public varargs unlockProperty([Lcom/mediatek/ngin3d/Property;)V
    .locals 2
    .param p1, "properties"    # [Lcom/mediatek/ngin3d/Property;

    .prologue
    .line 1035
    invoke-direct {p0}, Lcom/mediatek/ngin3d/Actor;->getLockProperties()Ljava/util/ArrayList;

    move-result-object v0

    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->removeAll(Ljava/util/Collection;)Z

    .line 1036
    return-void
.end method

.method public unrealize()V
    .locals 3

    .prologue
    .line 1190
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/Actor;->finishAnimations()V

    .line 1193
    iget-object v1, p0, Lcom/mediatek/ngin3d/Actor;->mNodes:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_1

    .line 1197
    iget-object v1, p0, Lcom/mediatek/ngin3d/Actor;->mPresentation:Lcom/mediatek/ngin3d/presentation/Presentation;

    if-eqz v1, :cond_0

    .line 1198
    iget-object v1, p0, Lcom/mediatek/ngin3d/Actor;->mPresentation:Lcom/mediatek/ngin3d/presentation/Presentation;

    invoke-interface {v1}, Lcom/mediatek/ngin3d/presentation/Presentation;->uninitialize()V

    .line 1199
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/mediatek/ngin3d/Actor;->mPresentation:Lcom/mediatek/ngin3d/presentation/Presentation;

    .line 1201
    :cond_0
    return-void

    .line 1193
    :cond_1
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mediatek/ngin3d/ActorNode;

    .line 1194
    .local v0, "node":Lcom/mediatek/ngin3d/ActorNode;
    invoke-virtual {v0}, Lcom/mediatek/ngin3d/ActorNode;->unrealize()V

    goto :goto_0
.end method
