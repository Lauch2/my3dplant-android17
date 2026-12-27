.class abstract Lcom/mediatek/ngin3d/Base;
.super Ljava/lang/Object;
.source "Base.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/ngin3d/Base$PropertyChain;
    }
.end annotation


# static fields
.field protected static final FLAG_APPLY_LATER_IN_BATCH:I = 0x1

.field private static final PROPERTY_MID_PREFIX:Ljava/lang/String; = "mId"

.field private static final PROPERTY_MTAG_PREFIX:Ljava/lang/String; = "mTag"

.field private static final PROPERTY_NAME_PREFIX:Ljava/lang/String; = "PROP_"


# instance fields
.field protected mApplyFlags:I

.field private mPropertyChain:Lcom/mediatek/ngin3d/Base$PropertyChain;

.field private final mValues:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap",
            "<",
            "Lcom/mediatek/ngin3d/Property;",
            "Lcom/mediatek/ngin3d/Value;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>()V
    .locals 1

    .prologue
    .line 55
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 93
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lcom/mediatek/ngin3d/Base;->mValues:Ljava/util/concurrent/ConcurrentHashMap;

    .line 55
    return-void
.end method

.method private applyProperty(Lcom/mediatek/ngin3d/Property;)V
    .locals 6
    .param p1, "prop"    # Lcom/mediatek/ngin3d/Property;

    .prologue
    .line 313
    iget-object v3, p0, Lcom/mediatek/ngin3d/Base;->mValues:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v3, p1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mediatek/ngin3d/Value;

    .line 316
    .local v2, "value":Lcom/mediatek/ngin3d/Value;
    if-nez v2, :cond_1

    .line 317
    invoke-virtual {p1}, Lcom/mediatek/ngin3d/Property;->defaultValue()Ljava/lang/Object;

    move-result-object v1

    .line 318
    .local v1, "defaultValue":Ljava/lang/Object;
    invoke-virtual {p0, p1, v1}, Lcom/mediatek/ngin3d/Base;->applyValue(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;)Z

    move-result v0

    .line 319
    .local v0, "applied":Z
    if-nez v0, :cond_2

    .line 321
    new-instance v4, Ljava/lang/RuntimeException;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v5, "Failed to apply "

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/mediatek/ngin3d/Property;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 322
    const-string v5, " with default value "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    if-nez v1, :cond_0

    const-string v3, "null"

    :goto_0
    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 321
    invoke-direct {v4, v3}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v4

    .line 322
    :cond_0
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_0

    .line 324
    .end local v0    # "applied":Z
    .end local v1    # "defaultValue":Ljava/lang/Object;
    :cond_1
    invoke-virtual {v2}, Lcom/mediatek/ngin3d/Value;->isDirty()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 325
    invoke-virtual {v2}, Lcom/mediatek/ngin3d/Value;->getAndClean()Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {p0, p1, v3}, Lcom/mediatek/ngin3d/Base;->applyLocalValueWithDependency(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;)Z

    move-result v0

    .line 326
    .restart local v0    # "applied":Z
    if-nez v0, :cond_2

    .line 327
    invoke-virtual {v2}, Lcom/mediatek/ngin3d/Value;->setDirty()V

    .line 330
    .end local v0    # "applied":Z
    :cond_2
    return-void
.end method

.method static asBoolean(Ljava/lang/Object;)Z
    .locals 2
    .param p0, "obj"    # Ljava/lang/Object;

    .prologue
    const/4 v0, 0x1

    .line 549
    instance-of v1, p0, Ljava/lang/Number;

    if-eqz v1, :cond_1

    .line 550
    check-cast p0, Ljava/lang/Number;

    .end local p0    # "obj":Ljava/lang/Object;
    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result v1

    if-ne v1, v0, :cond_0

    .line 552
    :goto_0
    return v0

    .line 550
    :cond_0
    const/4 v0, 0x0

    goto :goto_0

    .line 552
    .restart local p0    # "obj":Ljava/lang/Object;
    :cond_1
    check-cast p0, Ljava/lang/Boolean;

    .end local p0    # "obj":Ljava/lang/Object;
    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    goto :goto_0
.end method

.method static asByte(Ljava/lang/Object;)B
    .locals 1
    .param p0, "obj"    # Ljava/lang/Object;

    .prologue
    .line 541
    check-cast p0, Ljava/lang/Number;

    .end local p0    # "obj":Ljava/lang/Object;
    invoke-virtual {p0}, Ljava/lang/Number;->byteValue()B

    move-result v0

    return v0
.end method

.method static asChar(Ljava/lang/Object;)C
    .locals 1
    .param p0, "obj"    # Ljava/lang/Object;

    .prologue
    .line 557
    check-cast p0, Ljava/lang/Character;

    .end local p0    # "obj":Ljava/lang/Object;
    invoke-virtual {p0}, Ljava/lang/Character;->charValue()C

    move-result v0

    return v0
.end method

.method static asDouble(Ljava/lang/Object;)D
    .locals 2
    .param p0, "obj"    # Ljava/lang/Object;

    .prologue
    .line 532
    check-cast p0, Ljava/lang/Number;

    .end local p0    # "obj":Ljava/lang/Object;
    invoke-virtual {p0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v0

    return-wide v0
.end method

.method static asFloat(Ljava/lang/Object;)F
    .locals 1
    .param p0, "obj"    # Ljava/lang/Object;

    .prologue
    .line 528
    check-cast p0, Ljava/lang/Number;

    .end local p0    # "obj":Ljava/lang/Object;
    invoke-virtual {p0}, Ljava/lang/Number;->floatValue()F

    move-result v0

    return v0
.end method

.method static asInt(Ljava/lang/Object;)I
    .locals 1
    .param p0, "obj"    # Ljava/lang/Object;

    .prologue
    .line 536
    check-cast p0, Ljava/lang/Number;

    .end local p0    # "obj":Ljava/lang/Object;
    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result v0

    return v0
.end method

.method static asLong(Ljava/lang/Object;)J
    .locals 2
    .param p0, "obj"    # Ljava/lang/Object;

    .prologue
    .line 545
    check-cast p0, Ljava/lang/Number;

    .end local p0    # "obj":Ljava/lang/Object;
    invoke-virtual {p0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    return-wide v0
.end method

.method private wrapProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "value"    # Ljava/lang/String;

    .prologue
    .line 518
    const-string v0, "name"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "text_typeface"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "text"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 519
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p2}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 521
    :goto_0
    return-object v0

    :cond_1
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

    goto :goto_0
.end method


# virtual methods
.method protected applyAllDirtyValues()V
    .locals 6

    .prologue
    .line 352
    const/4 v4, 0x0

    iput v4, p0, Lcom/mediatek/ngin3d/Base;->mApplyFlags:I

    .line 354
    iget-object v4, p0, Lcom/mediatek/ngin3d/Base;->mValues:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v4}, Ljava/util/concurrent/ConcurrentHashMap;->entrySet()Ljava/util/Set;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_0
    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-nez v5, :cond_2

    .line 365
    iget v4, p0, Lcom/mediatek/ngin3d/Base;->mApplyFlags:I

    and-int/lit8 v4, v4, 0x1

    if-eqz v4, :cond_1

    .line 366
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/Base;->applyBatchValues()V

    .line 368
    :cond_1
    return-void

    .line 354
    :cond_2
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 355
    .local v0, "entry":Ljava/util/Map$Entry;
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/mediatek/ngin3d/Value;

    .line 356
    .local v3, "value":Lcom/mediatek/ngin3d/Value;
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mediatek/ngin3d/Property;

    .line 357
    .local v1, "property":Lcom/mediatek/ngin3d/Property;
    invoke-virtual {v3}, Lcom/mediatek/ngin3d/Value;->isDirty()Z

    move-result v5

    if-eqz v5, :cond_0

    .line 361
    invoke-virtual {v3}, Lcom/mediatek/ngin3d/Value;->getAndClean()Ljava/lang/Object;

    move-result-object v2

    .line 362
    .local v2, "val":Ljava/lang/Object;
    invoke-virtual {p0, v1, v2}, Lcom/mediatek/ngin3d/Base;->applyLocalValueWithDependency(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;)Z

    goto :goto_0
.end method

.method protected applyAllKeyPathProperties()V
    .locals 6

    .prologue
    .line 336
    iget-object v4, p0, Lcom/mediatek/ngin3d/Base;->mValues:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v4}, Ljava/util/concurrent/ConcurrentHashMap;->entrySet()Ljava/util/Set;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_0
    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-nez v5, :cond_1

    .line 346
    return-void

    .line 336
    :cond_1
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 337
    .local v0, "entry":Ljava/util/Map$Entry;
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mediatek/ngin3d/Property;

    .line 338
    .local v1, "property":Lcom/mediatek/ngin3d/Property;
    invoke-virtual {v1}, Lcom/mediatek/ngin3d/Property;->isKeyPath()Z

    move-result v5

    if-eqz v5, :cond_0

    .line 342
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/mediatek/ngin3d/Value;

    .line 343
    .local v3, "value":Lcom/mediatek/ngin3d/Value;
    invoke-virtual {v3}, Lcom/mediatek/ngin3d/Value;->getAndClean()Ljava/lang/Object;

    move-result-object v2

    .line 344
    .local v2, "val":Ljava/lang/Object;
    invoke-virtual {p0, v1, v2}, Lcom/mediatek/ngin3d/Base;->applyLocalValueWithDependency(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;)Z

    goto :goto_0
.end method

.method protected applyAllProperties()V
    .locals 11

    .prologue
    const/4 v7, 0x0

    .line 268
    iput v7, p0, Lcom/mediatek/ngin3d/Base;->mApplyFlags:I

    .line 269
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 272
    .local v4, "properties":Ljava/util/List;, "Ljava/util/List<Lcom/mediatek/ngin3d/Property;>;"
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    .line 274
    .local v0, "clazz":Ljava/lang/Class;
    :goto_0
    const-class v5, Lcom/mediatek/ngin3d/Base;

    if-eq v0, v5, :cond_0

    if-nez v0, :cond_2

    .line 288
    :cond_0
    new-instance v5, Lcom/mediatek/ngin3d/Base$1;

    invoke-direct {v5, p0}, Lcom/mediatek/ngin3d/Base$1;-><init>(Lcom/mediatek/ngin3d/Base;)V

    invoke-static {v4, v5}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 303
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_1
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-nez v6, :cond_5

    .line 307
    iget v5, p0, Lcom/mediatek/ngin3d/Base;->mApplyFlags:I

    and-int/lit8 v5, v5, 0x1

    if-eqz v5, :cond_1

    .line 308
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/Base;->applyBatchValues()V

    .line 310
    :cond_1
    return-void

    .line 275
    :cond_2
    invoke-virtual {v0}, Ljava/lang/Class;->getDeclaredFields()[Ljava/lang/reflect/Field;

    move-result-object v8

    array-length v9, v8

    move v6, v7

    :goto_2
    if-lt v6, v9, :cond_3

    .line 284
    invoke-virtual {v0}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v0

    goto :goto_0

    .line 275
    :cond_3
    aget-object v2, v8, v6

    .line 276
    .local v2, "field":Ljava/lang/reflect/Field;
    invoke-virtual {v2}, Ljava/lang/reflect/Field;->getName()Ljava/lang/String;

    move-result-object v5

    const-string v10, "PROP_"

    invoke-virtual {v5, v10}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_4

    .line 278
    const/4 v5, 0x0

    :try_start_0
    invoke-virtual {v2, v5}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/mediatek/ngin3d/Property;

    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_0

    .line 275
    :cond_4
    add-int/lit8 v5, v6, 0x1

    move v6, v5

    goto :goto_2

    .line 279
    :catch_0
    move-exception v1

    .line 280
    .local v1, "e":Ljava/lang/IllegalAccessException;
    new-instance v5, Lcom/mediatek/ngin3d/utils/Ngin3dException;

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "Failed to get the field "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/reflect/Field;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6, v1}, Lcom/mediatek/ngin3d/utils/Ngin3dException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v5

    .line 303
    .end local v1    # "e":Ljava/lang/IllegalAccessException;
    .end local v2    # "field":Ljava/lang/reflect/Field;
    :cond_5
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/mediatek/ngin3d/Property;

    .line 304
    .local v3, "prop":Lcom/mediatek/ngin3d/Property;
    invoke-direct {p0, v3}, Lcom/mediatek/ngin3d/Base;->applyProperty(Lcom/mediatek/ngin3d/Property;)V

    goto :goto_1
.end method

.method protected abstract applyBatchValues()V
.end method

.method protected applyLocalValueWithDependency(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;)Z
    .locals 8
    .param p1, "property"    # Lcom/mediatek/ngin3d/Property;
    .param p2, "value"    # Ljava/lang/Object;

    .prologue
    const/4 v3, 0x0

    .line 234
    invoke-virtual {p1}, Lcom/mediatek/ngin3d/Property;->getDependsOn()[Lcom/mediatek/ngin3d/Property;

    move-result-object v5

    array-length v6, v5

    move v4, v3

    :goto_0
    if-lt v4, v6, :cond_1

    .line 246
    invoke-virtual {p0, p1, p2}, Lcom/mediatek/ngin3d/Base;->applyValue(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;)Z

    move-result v0

    .line 249
    .local v0, "applied":Z
    if-nez v0, :cond_0

    iget-object v3, p0, Lcom/mediatek/ngin3d/Base;->mPropertyChain:Lcom/mediatek/ngin3d/Base$PropertyChain;

    if-eqz v3, :cond_0

    .line 251
    iget-object v3, p0, Lcom/mediatek/ngin3d/Base;->mPropertyChain:Lcom/mediatek/ngin3d/Base$PropertyChain;

    invoke-interface {v3, p0, p1, p2}, Lcom/mediatek/ngin3d/Base$PropertyChain;->applyAttachedProperty(Lcom/mediatek/ngin3d/Base;Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;)Z

    move-result v0

    :cond_0
    move v3, v0

    .line 254
    :goto_1
    return v3

    .line 234
    .end local v0    # "applied":Z
    :cond_1
    aget-object v1, v5, v4

    .line 235
    .local v1, "dep":Lcom/mediatek/ngin3d/Property;
    iget-object v7, p0, Lcom/mediatek/ngin3d/Base;->mValues:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v7, v1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mediatek/ngin3d/Value;

    .line 236
    .local v2, "val":Lcom/mediatek/ngin3d/Value;
    if-eqz v2, :cond_2

    invoke-virtual {v2}, Lcom/mediatek/ngin3d/Value;->isDirty()Z

    move-result v7

    if-eqz v7, :cond_2

    .line 237
    invoke-virtual {v2}, Lcom/mediatek/ngin3d/Value;->getAndClean()Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {p0, v1, v7}, Lcom/mediatek/ngin3d/Base;->applyLocalValueWithDependency(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;)Z

    move-result v0

    .line 238
    .restart local v0    # "applied":Z
    if-nez v0, :cond_2

    .line 239
    invoke-virtual {v2}, Lcom/mediatek/ngin3d/Value;->setDirty()V

    goto :goto_1

    .line 234
    .end local v0    # "applied":Z
    :cond_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_0
.end method

.method protected abstract applyValue(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;)Z
.end method

.method protected dirtyValueExists()Z
    .locals 4

    .prologue
    .line 411
    iget-object v2, p0, Lcom/mediatek/ngin3d/Base;->mValues:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v2}, Ljava/util/concurrent/ConcurrentHashMap;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_1

    .line 417
    const/4 v2, 0x0

    :goto_0
    return v2

    .line 411
    :cond_1
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 412
    .local v0, "entry":Ljava/util/Map$Entry;
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mediatek/ngin3d/Value;

    .line 413
    .local v1, "value":Lcom/mediatek/ngin3d/Value;
    invoke-virtual {v1}, Lcom/mediatek/ngin3d/Value;->isDirty()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 414
    const/4 v2, 0x1

    goto :goto_0
.end method

.method public dumpProperties()Ljava/lang/String;
    .locals 1

    .prologue
    .line 453
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/mediatek/ngin3d/Base;->dumpProperties(Z)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public dumpProperties(Z)Ljava/lang/String;
    .locals 14
    .param p1, "hasAnimation"    # Z

    .prologue
    .line 461
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    .line 463
    .local v0, "buffer":Ljava/lang/StringBuffer;
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    .line 465
    .local v1, "clazz":Ljava/lang/Class;
    :goto_0
    const-class v9, Lcom/mediatek/ngin3d/Base;

    if-eq v1, v9, :cond_0

    if-nez v1, :cond_1

    .line 504
    :cond_0
    if-eqz p1, :cond_8

    .line 505
    const-string v9, "mAnimation"

    const-string v10, "1"

    invoke-direct {p0, v9, v10}, Lcom/mediatek/ngin3d/Base;->wrapProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 510
    .local v7, "s3":Ljava/lang/String;
    :goto_1
    invoke-virtual {v0, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 513
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->length()I

    move-result v9

    add-int/lit8 v9, v9, -0x1

    invoke-virtual {v0, v9}, Ljava/lang/StringBuffer;->deleteCharAt(I)Ljava/lang/StringBuffer;

    .line 514
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v9

    return-object v9

    .line 466
    .end local v7    # "s3":Ljava/lang/String;
    :cond_1
    invoke-virtual {v1}, Ljava/lang/Class;->getDeclaredFields()[Ljava/lang/reflect/Field;

    move-result-object v10

    array-length v11, v10

    const/4 v9, 0x0

    :goto_2
    if-lt v9, v11, :cond_2

    .line 500
    invoke-virtual {v1}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v1

    goto :goto_0

    .line 466
    :cond_2
    aget-object v3, v10, v9

    .line 467
    .local v3, "field":Ljava/lang/reflect/Field;
    invoke-virtual {v3}, Ljava/lang/reflect/Field;->getName()Ljava/lang/String;

    move-result-object v12

    const-string v13, "PROP_"

    invoke-virtual {v12, v13}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_6

    .line 469
    const/4 v12, 0x0

    :try_start_0
    invoke-virtual {v3, v12}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/mediatek/ngin3d/Property;

    .line 470
    .local v4, "prop":Lcom/mediatek/ngin3d/Property;
    iget-object v12, p0, Lcom/mediatek/ngin3d/Base;->mValues:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v12, v4}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    .line 472
    .local v8, "value":Ljava/lang/Object;
    if-nez v8, :cond_5

    .line 473
    invoke-virtual {v4}, Lcom/mediatek/ngin3d/Property;->defaultValue()Ljava/lang/Object;

    move-result-object v12

    if-nez v12, :cond_4

    .line 474
    invoke-virtual {v4}, Lcom/mediatek/ngin3d/Property;->getName()Ljava/lang/String;

    move-result-object v12

    const-string v13, "null"

    invoke-direct {p0, v12, v13}, Lcom/mediatek/ngin3d/Base;->wrapProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v0, v12}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 466
    .end local v4    # "prop":Lcom/mediatek/ngin3d/Property;
    .end local v8    # "value":Ljava/lang/Object;
    :cond_3
    :goto_3
    add-int/lit8 v9, v9, 0x1

    goto :goto_2

    .line 476
    .restart local v4    # "prop":Lcom/mediatek/ngin3d/Property;
    .restart local v8    # "value":Ljava/lang/Object;
    :cond_4
    invoke-virtual {v4}, Lcom/mediatek/ngin3d/Property;->getName()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v4}, Lcom/mediatek/ngin3d/Property;->defaultValue()Ljava/lang/Object;

    move-result-object v13

    invoke-static {v13}, Lcom/mediatek/ngin3d/utils/JSON;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v13

    invoke-direct {p0, v12, v13}, Lcom/mediatek/ngin3d/Base;->wrapProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v0, v12}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    :try_end_0
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_3

    .line 481
    .end local v4    # "prop":Lcom/mediatek/ngin3d/Property;
    .end local v8    # "value":Ljava/lang/Object;
    :catch_0
    move-exception v2

    .line 482
    .local v2, "e":Ljava/lang/IllegalAccessException;
    invoke-virtual {v2}, Ljava/lang/IllegalAccessException;->printStackTrace()V

    goto :goto_3

    .line 479
    .end local v2    # "e":Ljava/lang/IllegalAccessException;
    .restart local v4    # "prop":Lcom/mediatek/ngin3d/Property;
    .restart local v8    # "value":Ljava/lang/Object;
    :cond_5
    :try_start_1
    invoke-virtual {v4}, Lcom/mediatek/ngin3d/Property;->getName()Ljava/lang/String;

    move-result-object v12

    invoke-static {v8}, Lcom/mediatek/ngin3d/utils/JSON;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v13

    invoke-direct {p0, v12, v13}, Lcom/mediatek/ngin3d/Base;->wrapProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v0, v12}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    :try_end_1
    .catch Ljava/lang/IllegalAccessException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_3

    .line 484
    .end local v4    # "prop":Lcom/mediatek/ngin3d/Property;
    .end local v8    # "value":Ljava/lang/Object;
    :cond_6
    invoke-virtual {v3}, Ljava/lang/reflect/Field;->getName()Ljava/lang/String;

    move-result-object v12

    const-string v13, "mId"

    invoke-virtual {v12, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_7

    .line 486
    :try_start_2
    const-string v12, "mId"

    invoke-virtual {v3, p0}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v13

    invoke-static {v13}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v13

    invoke-direct {p0, v12, v13}, Lcom/mediatek/ngin3d/Base;->wrapProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 487
    .local v5, "s1":Ljava/lang/String;
    invoke-virtual {v0, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    :try_end_2
    .catch Ljava/lang/IllegalAccessException; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_3

    .line 488
    .end local v5    # "s1":Ljava/lang/String;
    :catch_1
    move-exception v2

    .line 489
    .restart local v2    # "e":Ljava/lang/IllegalAccessException;
    invoke-virtual {v2}, Ljava/lang/IllegalAccessException;->printStackTrace()V

    goto :goto_3

    .line 491
    .end local v2    # "e":Ljava/lang/IllegalAccessException;
    :cond_7
    invoke-virtual {v3}, Ljava/lang/reflect/Field;->getName()Ljava/lang/String;

    move-result-object v12

    const-string v13, "mTag"

    invoke-virtual {v12, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_3

    .line 493
    :try_start_3
    const-string v12, "mTag"

    invoke-virtual {v3, p0}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v13

    invoke-static {v13}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v13

    invoke-direct {p0, v12, v13}, Lcom/mediatek/ngin3d/Base;->wrapProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 494
    .local v6, "s2":Ljava/lang/String;
    invoke-virtual {v0, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    :try_end_3
    .catch Ljava/lang/IllegalAccessException; {:try_start_3 .. :try_end_3} :catch_2

    goto :goto_3

    .line 495
    .end local v6    # "s2":Ljava/lang/String;
    :catch_2
    move-exception v2

    .line 496
    .restart local v2    # "e":Ljava/lang/IllegalAccessException;
    invoke-virtual {v2}, Ljava/lang/IllegalAccessException;->printStackTrace()V

    goto :goto_3

    .line 507
    .end local v2    # "e":Ljava/lang/IllegalAccessException;
    .end local v3    # "field":Ljava/lang/reflect/Field;
    :cond_8
    const-string v9, "mAnimation"

    const-string v10, "0"

    invoke-direct {p0, v9, v10}, Lcom/mediatek/ngin3d/Base;->wrapProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .restart local v7    # "s3":Ljava/lang/String;
    goto/16 :goto_1
.end method

.method protected enableApplyFlags(I)V
    .locals 1
    .param p1, "flags"    # I

    .prologue
    .line 395
    iget v0, p0, Lcom/mediatek/ngin3d/Base;->mApplyFlags:I

    or-int/2addr v0, p1

    iput v0, p0, Lcom/mediatek/ngin3d/Base;->mApplyFlags:I

    .line 396
    return-void
.end method

.method public getKeyPathValue(Ljava/lang/String;)Ljava/lang/Object;
    .locals 3
    .param p1, "keyPath"    # Ljava/lang/String;

    .prologue
    .line 222
    new-instance v0, Lcom/mediatek/ngin3d/KeyPathProperty;

    invoke-direct {v0, p1}, Lcom/mediatek/ngin3d/KeyPathProperty;-><init>(Ljava/lang/String;)V

    .line 223
    .local v0, "property":Lcom/mediatek/ngin3d/Property;
    iget-object v2, p0, Lcom/mediatek/ngin3d/Base;->mValues:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v2, v0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mediatek/ngin3d/Value;

    .line 224
    .local v1, "value":Lcom/mediatek/ngin3d/Value;
    if-nez v1, :cond_0

    const/4 v2, 0x0

    :goto_0
    return-object v2

    :cond_0
    invoke-virtual {v1}, Lcom/mediatek/ngin3d/Value;->get()Ljava/lang/Object;

    move-result-object v2

    goto :goto_0
.end method

.method public getProperty(Ljava/lang/String;)Lcom/mediatek/ngin3d/Property;
    .locals 10
    .param p1, "name"    # Ljava/lang/String;

    .prologue
    const/4 v4, 0x0

    .line 427
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    .line 429
    .local v0, "clazz":Ljava/lang/Class;
    :goto_0
    const-class v5, Lcom/mediatek/ngin3d/Base;

    if-eq v0, v5, :cond_0

    if-nez v0, :cond_2

    :cond_0
    move-object v3, v4

    .line 445
    :cond_1
    return-object v3

    .line 430
    :cond_2
    invoke-virtual {v0}, Ljava/lang/Class;->getDeclaredFields()[Ljava/lang/reflect/Field;

    move-result-object v6

    array-length v7, v6

    const/4 v5, 0x0

    :goto_1
    if-lt v5, v7, :cond_3

    .line 442
    invoke-virtual {v0}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v0

    goto :goto_0

    .line 430
    :cond_3
    aget-object v2, v6, v5

    .line 431
    .local v2, "field":Ljava/lang/reflect/Field;
    invoke-virtual {v2}, Ljava/lang/reflect/Field;->getName()Ljava/lang/String;

    move-result-object v8

    const-string v9, "PROP_"

    invoke-virtual {v8, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_4

    .line 433
    const/4 v8, 0x0

    :try_start_0
    invoke-virtual {v2, v8}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/mediatek/ngin3d/Property;

    .line 434
    .local v3, "prop":Lcom/mediatek/ngin3d/Property;
    invoke-virtual {v3}, Lcom/mediatek/ngin3d/Property;->getName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_0

    move-result v8

    if-nez v8, :cond_1

    .line 430
    .end local v3    # "prop":Lcom/mediatek/ngin3d/Property;
    :cond_4
    :goto_2
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 437
    :catch_0
    move-exception v1

    .line 438
    .local v1, "e":Ljava/lang/IllegalAccessException;
    invoke-virtual {v1}, Ljava/lang/IllegalAccessException;->printStackTrace()V

    goto :goto_2
.end method

.method public getValue(Lcom/mediatek/ngin3d/Property;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lcom/mediatek/ngin3d/Property",
            "<TT;>;)TT;"
        }
    .end annotation

    .prologue
    .line 195
    .local p1, "property":Lcom/mediatek/ngin3d/Property;, "Lcom/mediatek/ngin3d/Property<TT;>;"
    iget-object v1, p0, Lcom/mediatek/ngin3d/Base;->mValues:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1, p1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mediatek/ngin3d/Value;

    .line 196
    .local v0, "value":Lcom/mediatek/ngin3d/Value;
    if-nez v0, :cond_0

    invoke-virtual {p1}, Lcom/mediatek/ngin3d/Property;->defaultValue()Ljava/lang/Object;

    move-result-object v1

    :goto_0
    return-object v1

    :cond_0
    invoke-virtual {v0}, Lcom/mediatek/ngin3d/Value;->get()Ljava/lang/Object;

    move-result-object v1

    goto :goto_0
.end method

.method protected makeAllPropertiesDirty()V
    .locals 4

    .prologue
    .line 375
    iget-object v2, p0, Lcom/mediatek/ngin3d/Base;->mValues:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v2}, Ljava/util/concurrent/ConcurrentHashMap;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_0

    .line 379
    return-void

    .line 375
    :cond_0
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 376
    .local v0, "entry":Ljava/util/Map$Entry;
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mediatek/ngin3d/Value;

    .line 377
    .local v1, "value":Lcom/mediatek/ngin3d/Value;
    invoke-virtual {v1}, Lcom/mediatek/ngin3d/Value;->setDirty()V

    goto :goto_0
.end method

.method public setKeyPathValue(Ljava/lang/String;Ljava/lang/Object;Lcom/mediatek/ngin3d/Property;)Z
    .locals 2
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
    .line 210
    new-instance v0, Lcom/mediatek/ngin3d/KeyPathProperty;

    invoke-direct {v0, p1}, Lcom/mediatek/ngin3d/KeyPathProperty;-><init>(Ljava/lang/String;)V

    .line 211
    .local v0, "property":Lcom/mediatek/ngin3d/Property;
    invoke-virtual {v0, p3}, Lcom/mediatek/ngin3d/Property;->dependsOn(Lcom/mediatek/ngin3d/Property;)Z

    .line 212
    const/4 v1, 0x1

    invoke-virtual {p0, v0, p2, v1}, Lcom/mediatek/ngin3d/Base;->updateValue(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;Z)Z

    move-result v1

    return v1
.end method

.method protected setPropertyChain(Lcom/mediatek/ngin3d/Base$PropertyChain;)V
    .locals 0
    .param p1, "chain"    # Lcom/mediatek/ngin3d/Base$PropertyChain;

    .prologue
    .line 86
    iput-object p1, p0, Lcom/mediatek/ngin3d/Base;->mPropertyChain:Lcom/mediatek/ngin3d/Base$PropertyChain;

    .line 87
    return-void
.end method

.method public setValue(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;)Z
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
    .line 139
    .local p1, "property":Lcom/mediatek/ngin3d/Property;, "Lcom/mediatek/ngin3d/Property<TT;>;"
    .local p2, "newValue":Ljava/lang/Object;, "TT;"
    const/4 v0, 0x1

    invoke-virtual {p0, p1, p2, v0}, Lcom/mediatek/ngin3d/Base;->updateValue(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;Z)Z

    move-result v0

    return v0
.end method

.method public setValue(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;Z)Z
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
    .line 127
    .local p1, "property":Lcom/mediatek/ngin3d/Property;, "Lcom/mediatek/ngin3d/Property<TT;>;"
    .local p2, "newValue":Ljava/lang/Object;, "TT;"
    invoke-virtual {p0, p1, p2, p3}, Lcom/mediatek/ngin3d/Base;->updateValue(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;Z)Z

    move-result v0

    return v0
.end method

.method protected setValueIfNotDirty(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;Z)V
    .locals 2
    .param p3, "dirty"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lcom/mediatek/ngin3d/Property",
            "<TT;>;TT;Z)V"
        }
    .end annotation

    .prologue
    .line 150
    .local p1, "property":Lcom/mediatek/ngin3d/Property;, "Lcom/mediatek/ngin3d/Property<TT;>;"
    .local p2, "newValue":Ljava/lang/Object;, "TT;"
    iget-object v1, p0, Lcom/mediatek/ngin3d/Base;->mValues:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1, p1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mediatek/ngin3d/Value;

    .line 151
    .local v0, "value":Lcom/mediatek/ngin3d/Value;
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/mediatek/ngin3d/Value;->isDirty()Z

    move-result v1

    if-nez v1, :cond_0

    .line 152
    invoke-virtual {p0, p1, p2, p3}, Lcom/mediatek/ngin3d/Base;->updateValue(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;Z)Z

    .line 154
    :cond_0
    return-void
.end method

.method public touchProperty(Lcom/mediatek/ngin3d/Property;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lcom/mediatek/ngin3d/Property",
            "<TT;>;)V"
        }
    .end annotation

    .prologue
    .line 101
    .local p1, "property":Lcom/mediatek/ngin3d/Property;, "Lcom/mediatek/ngin3d/Property<TT;>;"
    if-eqz p1, :cond_0

    .line 102
    iget-object v1, p0, Lcom/mediatek/ngin3d/Base;->mValues:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1, p1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mediatek/ngin3d/Value;

    .line 103
    .local v0, "value":Lcom/mediatek/ngin3d/Value;
    if-eqz v0, :cond_0

    .line 104
    invoke-virtual {v0}, Lcom/mediatek/ngin3d/Value;->setDirty()V

    .line 107
    .end local v0    # "value":Lcom/mediatek/ngin3d/Value;
    :cond_0
    return-void
.end method

.method public touchProperty(Ljava/lang/String;)V
    .locals 1
    .param p1, "propertyName"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .prologue
    .line 115
    invoke-virtual {p0, p1}, Lcom/mediatek/ngin3d/Base;->getProperty(Ljava/lang/String;)Lcom/mediatek/ngin3d/Property;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/mediatek/ngin3d/Base;->touchProperty(Lcom/mediatek/ngin3d/Property;)V

    .line 116
    return-void
.end method

.method public final updateValue(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;Z)Z
    .locals 4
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
    .line 165
    .local p1, "property":Lcom/mediatek/ngin3d/Property;, "Lcom/mediatek/ngin3d/Property<TT;>;"
    .local p2, "newValue":Ljava/lang/Object;, "TT;"
    iget-object v3, p0, Lcom/mediatek/ngin3d/Base;->mValues:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v3, p1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mediatek/ngin3d/Value;

    .line 166
    .local v0, "existing":Lcom/mediatek/ngin3d/Value;
    if-nez v0, :cond_1

    .line 167
    new-instance v2, Lcom/mediatek/ngin3d/FixedValue;

    invoke-direct {v2, p2, p3}, Lcom/mediatek/ngin3d/FixedValue;-><init>(Ljava/lang/Object;Z)V

    .line 168
    .local v2, "value":Lcom/mediatek/ngin3d/Value;
    iget-object v3, p0, Lcom/mediatek/ngin3d/Base;->mValues:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v3, p1, v2}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 184
    .end local v2    # "value":Lcom/mediatek/ngin3d/Value;
    :cond_0
    :goto_0
    const/4 v3, 0x1

    return v3

    .line 172
    :cond_1
    if-eqz p3, :cond_2

    .line 173
    invoke-virtual {v0, p2}, Lcom/mediatek/ngin3d/Value;->setAndDirty(Ljava/lang/Object;)Z

    move-result v1

    .line 177
    .local v1, "success":Z
    :goto_1
    if-nez v1, :cond_0

    .line 178
    new-instance v2, Lcom/mediatek/ngin3d/FixedValue;

    invoke-direct {v2, p2, p3}, Lcom/mediatek/ngin3d/FixedValue;-><init>(Ljava/lang/Object;Z)V

    .line 179
    .restart local v2    # "value":Lcom/mediatek/ngin3d/Value;
    iget-object v3, p0, Lcom/mediatek/ngin3d/Base;->mValues:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v3, p1, v2}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 175
    .end local v1    # "success":Z
    .end local v2    # "value":Lcom/mediatek/ngin3d/Value;
    :cond_2
    invoke-virtual {v0, p2}, Lcom/mediatek/ngin3d/Value;->set(Ljava/lang/Object;)Z

    move-result v1

    .restart local v1    # "success":Z
    goto :goto_1
.end method
