.class public Lcom/mediatek/ngin3d/Image;
.super Lcom/mediatek/ngin3d/Plane;
.source "Image.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/ngin3d/Image$BitmapLoader;
    }
.end annotation


# static fields
.field public static final FILTER_QUALITY_HIGH:I = 0x2

.field public static final FILTER_QUALITY_LOW:I = 0x0

.field public static final FILTER_QUALITY_MEDIUM:I = 0x1

.field static final PROP_ENABLE_MIPMAP:Lcom/mediatek/ngin3d/Property;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mediatek/ngin3d/Property",
            "<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field static final PROP_FILTER_QUALITY:Lcom/mediatek/ngin3d/Property;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mediatek/ngin3d/Property",
            "<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field static final PROP_IMG_SRC:Lcom/mediatek/ngin3d/Property;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mediatek/ngin3d/Property",
            "<",
            "Lcom/mediatek/ngin3d/presentation/ImageSource;",
            ">;"
        }
    .end annotation
.end field

.field static final PROP_KEEP_ASPECT_RATIO:Lcom/mediatek/ngin3d/Property;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mediatek/ngin3d/Property",
            "<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field static final PROP_REPEAT_X:Lcom/mediatek/ngin3d/Property;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mediatek/ngin3d/Property",
            "<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field static final PROP_REPEAT_Y:Lcom/mediatek/ngin3d/Property;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mediatek/ngin3d/Property",
            "<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static sExecutorService:Ljava/util/concurrent/ExecutorService;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .prologue
    const/4 v5, 0x1

    const/4 v4, 0x0

    .line 68
    new-instance v0, Lcom/mediatek/ngin3d/Property;

    const-string v1, "image_source"

    const/4 v2, 0x0

    new-array v3, v4, [Lcom/mediatek/ngin3d/Property;

    invoke-direct {v0, v1, v2, v3}, Lcom/mediatek/ngin3d/Property;-><init>(Ljava/lang/String;Ljava/lang/Object;[Lcom/mediatek/ngin3d/Property;)V

    sput-object v0, Lcom/mediatek/ngin3d/Image;->PROP_IMG_SRC:Lcom/mediatek/ngin3d/Property;

    .line 72
    new-instance v0, Lcom/mediatek/ngin3d/Property;

    const-string v1, "filter_quality"

    const/4 v2, 0x2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    new-array v3, v4, [Lcom/mediatek/ngin3d/Property;

    invoke-direct {v0, v1, v2, v3}, Lcom/mediatek/ngin3d/Property;-><init>(Ljava/lang/String;Ljava/lang/Object;[Lcom/mediatek/ngin3d/Property;)V

    sput-object v0, Lcom/mediatek/ngin3d/Image;->PROP_FILTER_QUALITY:Lcom/mediatek/ngin3d/Property;

    .line 76
    new-instance v0, Lcom/mediatek/ngin3d/Property;

    const-string v1, "keep_aspect_ratio"

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    new-array v3, v4, [Lcom/mediatek/ngin3d/Property;

    invoke-direct {v0, v1, v2, v3}, Lcom/mediatek/ngin3d/Property;-><init>(Ljava/lang/String;Ljava/lang/Object;[Lcom/mediatek/ngin3d/Property;)V

    sput-object v0, Lcom/mediatek/ngin3d/Image;->PROP_KEEP_ASPECT_RATIO:Lcom/mediatek/ngin3d/Property;

    .line 80
    new-instance v0, Lcom/mediatek/ngin3d/Property;

    const-string v1, "repeat_x"

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    new-array v3, v4, [Lcom/mediatek/ngin3d/Property;

    invoke-direct {v0, v1, v2, v3}, Lcom/mediatek/ngin3d/Property;-><init>(Ljava/lang/String;Ljava/lang/Object;[Lcom/mediatek/ngin3d/Property;)V

    sput-object v0, Lcom/mediatek/ngin3d/Image;->PROP_REPEAT_X:Lcom/mediatek/ngin3d/Property;

    .line 84
    new-instance v0, Lcom/mediatek/ngin3d/Property;

    const-string v1, "repeat_y"

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    new-array v3, v4, [Lcom/mediatek/ngin3d/Property;

    invoke-direct {v0, v1, v2, v3}, Lcom/mediatek/ngin3d/Property;-><init>(Ljava/lang/String;Ljava/lang/Object;[Lcom/mediatek/ngin3d/Property;)V

    sput-object v0, Lcom/mediatek/ngin3d/Image;->PROP_REPEAT_Y:Lcom/mediatek/ngin3d/Property;

    .line 88
    new-instance v0, Lcom/mediatek/ngin3d/Property;

    const-string v1, "enable_mipmap"

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    new-array v3, v4, [Lcom/mediatek/ngin3d/Property;

    invoke-direct {v0, v1, v2, v3}, Lcom/mediatek/ngin3d/Property;-><init>(Ljava/lang/String;Ljava/lang/Object;[Lcom/mediatek/ngin3d/Property;)V

    sput-object v0, Lcom/mediatek/ngin3d/Image;->PROP_ENABLE_MIPMAP:Lcom/mediatek/ngin3d/Property;

    .line 91
    sget-object v0, Lcom/mediatek/ngin3d/Image;->PROP_SIZE:Lcom/mediatek/ngin3d/Property;

    new-array v1, v5, [Lcom/mediatek/ngin3d/Property;

    sget-object v2, Lcom/mediatek/ngin3d/Image;->PROP_IMG_SRC:Lcom/mediatek/ngin3d/Property;

    aput-object v2, v1, v4

    invoke-virtual {v0, v1}, Lcom/mediatek/ngin3d/Property;->addDependsOn([Lcom/mediatek/ngin3d/Property;)V

    .line 92
    sget-object v0, Lcom/mediatek/ngin3d/Image;->PROP_SRC_RECT:Lcom/mediatek/ngin3d/Property;

    new-array v1, v5, [Lcom/mediatek/ngin3d/Property;

    sget-object v2, Lcom/mediatek/ngin3d/Image;->PROP_IMG_SRC:Lcom/mediatek/ngin3d/Property;

    aput-object v2, v1, v4

    invoke-virtual {v0, v1}, Lcom/mediatek/ngin3d/Property;->addDependsOn([Lcom/mediatek/ngin3d/Property;)V

    .line 520
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lcom/mediatek/ngin3d/Image;->sExecutorService:Ljava/util/concurrent/ExecutorService;

    .line 56
    return-void
.end method

.method protected constructor <init>()V
    .locals 1

    .prologue
    .line 96
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/mediatek/ngin3d/Plane;-><init>(Z)V

    .line 97
    return-void
.end method

.method protected constructor <init>(Z)V
    .locals 0
    .param p1, "isYUp"    # Z

    .prologue
    .line 100
    invoke-direct {p0, p1}, Lcom/mediatek/ngin3d/Plane;-><init>(Z)V

    .line 101
    return-void
.end method

.method public static createEmptyImage()Lcom/mediatek/ngin3d/Image;
    .locals 1

    .prologue
    .line 165
    const/4 v0, 0x0

    invoke-static {v0}, Lcom/mediatek/ngin3d/Image;->createEmptyImage(Z)Lcom/mediatek/ngin3d/Image;

    move-result-object v0

    return-object v0
.end method

.method public static createEmptyImage(II)Lcom/mediatek/ngin3d/Image;
    .locals 2
    .param p0, "width"    # I
    .param p1, "height"    # I

    .prologue
    .line 176
    new-instance v0, Lcom/mediatek/ngin3d/Image;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/mediatek/ngin3d/Image;-><init>(Z)V

    .line 177
    .local v0, "image":Lcom/mediatek/ngin3d/Image;
    invoke-virtual {v0, p0, p1}, Lcom/mediatek/ngin3d/Image;->setEmptyImage(II)V

    .line 178
    return-object v0
.end method

.method public static createEmptyImage(Z)Lcom/mediatek/ngin3d/Image;
    .locals 1
    .param p0, "isYUp"    # Z

    .prologue
    .line 186
    new-instance v0, Lcom/mediatek/ngin3d/Image;

    invoke-direct {v0, p0}, Lcom/mediatek/ngin3d/Image;-><init>(Z)V

    .line 187
    .local v0, "image":Lcom/mediatek/ngin3d/Image;
    invoke-virtual {v0}, Lcom/mediatek/ngin3d/Image;->setEmptyImage()V

    .line 188
    return-object v0
.end method

.method public static createFromAsset(Ljava/lang/String;)Lcom/mediatek/ngin3d/Image;
    .locals 1
    .param p0, "assetName"    # Ljava/lang/String;

    .prologue
    .line 303
    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/mediatek/ngin3d/Image;->createFromAsset(Ljava/lang/String;Z)Lcom/mediatek/ngin3d/Image;

    move-result-object v0

    return-object v0
.end method

.method public static createFromAsset(Ljava/lang/String;Z)Lcom/mediatek/ngin3d/Image;
    .locals 1
    .param p0, "assetName"    # Ljava/lang/String;
    .param p1, "isYUp"    # Z

    .prologue
    .line 315
    new-instance v0, Lcom/mediatek/ngin3d/Image;

    invoke-direct {v0, p1}, Lcom/mediatek/ngin3d/Image;-><init>(Z)V

    .line 316
    .local v0, "image":Lcom/mediatek/ngin3d/Image;
    invoke-virtual {v0, p0}, Lcom/mediatek/ngin3d/Image;->setImageFromAsset(Ljava/lang/String;)V

    .line 317
    return-object v0
.end method

.method public static createFromBitmap(Landroid/graphics/Bitmap;)Lcom/mediatek/ngin3d/Image;
    .locals 1
    .param p0, "bitmap"    # Landroid/graphics/Bitmap;

    .prologue
    .line 222
    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/mediatek/ngin3d/Image;->createFromBitmap(Landroid/graphics/Bitmap;Z)Lcom/mediatek/ngin3d/Image;

    move-result-object v0

    return-object v0
.end method

.method public static createFromBitmap(Landroid/graphics/Bitmap;Z)Lcom/mediatek/ngin3d/Image;
    .locals 1
    .param p0, "bitmap"    # Landroid/graphics/Bitmap;
    .param p1, "isYUp"    # Z

    .prologue
    .line 234
    new-instance v0, Lcom/mediatek/ngin3d/Image;

    invoke-direct {v0, p1}, Lcom/mediatek/ngin3d/Image;-><init>(Z)V

    .line 235
    .local v0, "image":Lcom/mediatek/ngin3d/Image;
    invoke-virtual {v0, p0}, Lcom/mediatek/ngin3d/Image;->setImageFromBitmap(Landroid/graphics/Bitmap;)V

    .line 236
    return-object v0
.end method

.method public static createFromBitmapGenerator(Lcom/mediatek/ngin3d/presentation/BitmapGenerator;)Lcom/mediatek/ngin3d/Image;
    .locals 1
    .param p0, "bitmapGenerator"    # Lcom/mediatek/ngin3d/presentation/BitmapGenerator;

    .prologue
    .line 250
    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/mediatek/ngin3d/Image;->createFromBitmapGenerator(Lcom/mediatek/ngin3d/presentation/BitmapGenerator;Z)Lcom/mediatek/ngin3d/Image;

    move-result-object v0

    return-object v0
.end method

.method public static createFromBitmapGenerator(Lcom/mediatek/ngin3d/presentation/BitmapGenerator;Z)Lcom/mediatek/ngin3d/Image;
    .locals 1
    .param p0, "bitmapGenerator"    # Lcom/mediatek/ngin3d/presentation/BitmapGenerator;
    .param p1, "isYUp"    # Z

    .prologue
    .line 265
    new-instance v0, Lcom/mediatek/ngin3d/Image;

    invoke-direct {v0, p1}, Lcom/mediatek/ngin3d/Image;-><init>(Z)V

    .line 266
    .local v0, "image":Lcom/mediatek/ngin3d/Image;
    invoke-virtual {v0, p0}, Lcom/mediatek/ngin3d/Image;->setImageFromBitmapGenerator(Lcom/mediatek/ngin3d/presentation/BitmapGenerator;)V

    .line 267
    return-object v0
.end method

.method public static createFromFile(Ljava/lang/String;)Lcom/mediatek/ngin3d/Image;
    .locals 1
    .param p0, "filename"    # Ljava/lang/String;

    .prologue
    .line 198
    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/mediatek/ngin3d/Image;->createFromFile(Ljava/lang/String;Z)Lcom/mediatek/ngin3d/Image;

    move-result-object v0

    return-object v0
.end method

.method public static createFromFile(Ljava/lang/String;Z)Lcom/mediatek/ngin3d/Image;
    .locals 1
    .param p0, "filename"    # Ljava/lang/String;
    .param p1, "isYUp"    # Z

    .prologue
    .line 209
    new-instance v0, Lcom/mediatek/ngin3d/Image;

    invoke-direct {v0, p1}, Lcom/mediatek/ngin3d/Image;-><init>(Z)V

    .line 210
    .local v0, "image":Lcom/mediatek/ngin3d/Image;
    invoke-virtual {v0, p0}, Lcom/mediatek/ngin3d/Image;->setImageFromFile(Ljava/lang/String;)V

    .line 211
    return-object v0
.end method

.method public static createFromResource(Landroid/content/res/Resources;I)Lcom/mediatek/ngin3d/Image;
    .locals 1
    .param p0, "resources"    # Landroid/content/res/Resources;
    .param p1, "resId"    # I

    .prologue
    .line 278
    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Lcom/mediatek/ngin3d/Image;->createFromResource(Landroid/content/res/Resources;IZ)Lcom/mediatek/ngin3d/Image;

    move-result-object v0

    return-object v0
.end method

.method public static createFromResource(Landroid/content/res/Resources;IZ)Lcom/mediatek/ngin3d/Image;
    .locals 1
    .param p0, "resources"    # Landroid/content/res/Resources;
    .param p1, "resId"    # I
    .param p2, "isYUp"    # Z

    .prologue
    .line 290
    new-instance v0, Lcom/mediatek/ngin3d/Image;

    invoke-direct {v0, p2}, Lcom/mediatek/ngin3d/Image;-><init>(Z)V

    .line 291
    .local v0, "image":Lcom/mediatek/ngin3d/Image;
    invoke-virtual {v0, p0, p1}, Lcom/mediatek/ngin3d/Image;->setImageFromResource(Landroid/content/res/Resources;I)V

    .line 292
    return-object v0
.end method

.method private setPropImgSrc(Lcom/mediatek/ngin3d/presentation/ImageSource;)V
    .locals 1
    .param p1, "imgSrc"    # Lcom/mediatek/ngin3d/presentation/ImageSource;

    .prologue
    .line 431
    sget-object v0, Lcom/mediatek/ngin3d/Image;->PROP_IMG_SRC:Lcom/mediatek/ngin3d/Property;

    invoke-virtual {p0, v0, p1}, Lcom/mediatek/ngin3d/Image;->setValueInTransaction(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;)Z

    .line 432
    return-void
.end method


# virtual methods
.method protected applyBatchValues()V
    .locals 5

    .prologue
    .line 155
    sget-object v2, Lcom/mediatek/ngin3d/Image;->PROP_REPEAT_X:Lcom/mediatek/ngin3d/Property;

    invoke-virtual {p0, v2}, Lcom/mediatek/ngin3d/Image;->getValue(Lcom/mediatek/ngin3d/Property;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    .line 156
    .local v0, "repeatX":Ljava/lang/Integer;
    sget-object v2, Lcom/mediatek/ngin3d/Image;->PROP_REPEAT_Y:Lcom/mediatek/ngin3d/Property;

    invoke-virtual {p0, v2}, Lcom/mediatek/ngin3d/Image;->getValue(Lcom/mediatek/ngin3d/Property;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    .line 157
    .local v1, "repeatY":Ljava/lang/Integer;
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/Image;->getPresentation()Lcom/mediatek/ngin3d/presentation/ImageDisplay;

    move-result-object v2

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v4

    invoke-interface {v2, v3, v4}, Lcom/mediatek/ngin3d/presentation/ImageDisplay;->setRepeat(II)V

    .line 158
    return-void
.end method

.method protected applyValue(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;)Z
    .locals 9
    .param p1, "property"    # Lcom/mediatek/ngin3d/Property;
    .param p2, "value"    # Ljava/lang/Object;

    .prologue
    const/4 v5, 0x0

    const/4 v6, 0x1

    .line 112
    invoke-super {p0, p1, p2}, Lcom/mediatek/ngin3d/Plane;->applyValue(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1

    move v5, v6

    .line 147
    :cond_0
    :goto_0
    return v5

    .line 116
    :cond_1
    sget-object v7, Lcom/mediatek/ngin3d/Image;->PROP_IMG_SRC:Lcom/mediatek/ngin3d/Property;

    invoke-virtual {p1, v7}, Lcom/mediatek/ngin3d/Property;->sameInstance(Lcom/mediatek/ngin3d/Property;)Z

    move-result v7

    if-eqz v7, :cond_3

    move-object v4, p2

    .line 117
    check-cast v4, Lcom/mediatek/ngin3d/presentation/ImageSource;

    .line 118
    .local v4, "src":Lcom/mediatek/ngin3d/presentation/ImageSource;
    if-eqz v4, :cond_0

    .line 121
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/Image;->getPresentation()Lcom/mediatek/ngin3d/presentation/ImageDisplay;

    move-result-object v5

    invoke-interface {v5, v4}, Lcom/mediatek/ngin3d/presentation/ImageDisplay;->setImageSource(Lcom/mediatek/ngin3d/presentation/ImageSource;)V

    .line 123
    sget-object v5, Lcom/mediatek/ngin3d/Image;->PROP_SIZE:Lcom/mediatek/ngin3d/Property;

    invoke-virtual {p0, v5}, Lcom/mediatek/ngin3d/Image;->getValue(Lcom/mediatek/ngin3d/Property;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/mediatek/ngin3d/Dimension;

    iget v5, v5, Lcom/mediatek/ngin3d/Dimension;->width:F

    const/4 v7, 0x0

    cmpg-float v5, v5, v7

    if-gez v5, :cond_2

    .line 124
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/Image;->getPresentation()Lcom/mediatek/ngin3d/presentation/ImageDisplay;

    move-result-object v5

    invoke-interface {v5}, Lcom/mediatek/ngin3d/presentation/ImageDisplay;->getSize()Lcom/mediatek/ngin3d/Dimension;

    move-result-object v0

    .line 125
    .local v0, "dimen":Lcom/mediatek/ngin3d/Dimension;
    new-instance v5, Lcom/mediatek/ngin3d/Dimension;

    iget v7, v0, Lcom/mediatek/ngin3d/Dimension;->width:F

    iget v8, v0, Lcom/mediatek/ngin3d/Dimension;->height:F

    invoke-direct {v5, v7, v8}, Lcom/mediatek/ngin3d/Dimension;-><init>(FF)V

    invoke-virtual {p0, v5}, Lcom/mediatek/ngin3d/Image;->setSize(Lcom/mediatek/ngin3d/Dimension;)V

    .end local v0    # "dimen":Lcom/mediatek/ngin3d/Dimension;
    :cond_2
    move v5, v6

    .line 127
    goto :goto_0

    .line 128
    .end local v4    # "src":Lcom/mediatek/ngin3d/presentation/ImageSource;
    :cond_3
    sget-object v7, Lcom/mediatek/ngin3d/Image;->PROP_FILTER_QUALITY:Lcom/mediatek/ngin3d/Property;

    invoke-virtual {p1, v7}, Lcom/mediatek/ngin3d/Property;->sameInstance(Lcom/mediatek/ngin3d/Property;)Z

    move-result v7

    if-eqz v7, :cond_4

    move-object v3, p2

    .line 129
    check-cast v3, Ljava/lang/Integer;

    .line 130
    .local v3, "quality":Ljava/lang/Integer;
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/Image;->getPresentation()Lcom/mediatek/ngin3d/presentation/ImageDisplay;

    move-result-object v5

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v7

    invoke-interface {v5, v7}, Lcom/mediatek/ngin3d/presentation/ImageDisplay;->setFilterQuality(I)V

    move v5, v6

    .line 131
    goto :goto_0

    .line 132
    .end local v3    # "quality":Ljava/lang/Integer;
    :cond_4
    sget-object v7, Lcom/mediatek/ngin3d/Image;->PROP_KEEP_ASPECT_RATIO:Lcom/mediatek/ngin3d/Property;

    invoke-virtual {p1, v7}, Lcom/mediatek/ngin3d/Property;->sameInstance(Lcom/mediatek/ngin3d/Property;)Z

    move-result v7

    if-eqz v7, :cond_5

    move-object v2, p2

    .line 133
    check-cast v2, Ljava/lang/Boolean;

    .line 134
    .local v2, "kar":Ljava/lang/Boolean;
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/Image;->getPresentation()Lcom/mediatek/ngin3d/presentation/ImageDisplay;

    move-result-object v5

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v7

    invoke-interface {v5, v7}, Lcom/mediatek/ngin3d/presentation/ImageDisplay;->setKeepAspectRatio(Z)V

    move v5, v6

    .line 135
    goto :goto_0

    .line 136
    .end local v2    # "kar":Ljava/lang/Boolean;
    :cond_5
    sget-object v7, Lcom/mediatek/ngin3d/Image;->PROP_REPEAT_X:Lcom/mediatek/ngin3d/Property;

    invoke-virtual {p1, v7}, Lcom/mediatek/ngin3d/Property;->sameInstance(Lcom/mediatek/ngin3d/Property;)Z

    move-result v7

    if-eqz v7, :cond_6

    .line 137
    invoke-virtual {p0, v6}, Lcom/mediatek/ngin3d/Image;->enableApplyFlags(I)V

    move v5, v6

    .line 138
    goto :goto_0

    .line 139
    :cond_6
    sget-object v7, Lcom/mediatek/ngin3d/Image;->PROP_REPEAT_Y:Lcom/mediatek/ngin3d/Property;

    invoke-virtual {p1, v7}, Lcom/mediatek/ngin3d/Property;->sameInstance(Lcom/mediatek/ngin3d/Property;)Z

    move-result v7

    if-eqz v7, :cond_7

    .line 140
    invoke-virtual {p0, v6}, Lcom/mediatek/ngin3d/Image;->enableApplyFlags(I)V

    move v5, v6

    .line 141
    goto/16 :goto_0

    .line 142
    :cond_7
    sget-object v7, Lcom/mediatek/ngin3d/Image;->PROP_ENABLE_MIPMAP:Lcom/mediatek/ngin3d/Property;

    invoke-virtual {p1, v7}, Lcom/mediatek/ngin3d/Property;->sameInstance(Lcom/mediatek/ngin3d/Property;)Z

    move-result v7

    if-eqz v7, :cond_0

    move-object v1, p2

    .line 143
    check-cast v1, Ljava/lang/Boolean;

    .line 144
    .local v1, "enable":Ljava/lang/Boolean;
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/Image;->getPresentation()Lcom/mediatek/ngin3d/presentation/ImageDisplay;

    move-result-object v5

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v7

    invoke-interface {v5, v7}, Lcom/mediatek/ngin3d/presentation/ImageDisplay;->enableMipmap(Z)V

    move v5, v6

    .line 145
    goto/16 :goto_0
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

.method public enableMipmap(Z)V
    .locals 2
    .param p1, "enable"    # Z

    .prologue
    .line 508
    sget-object v0, Lcom/mediatek/ngin3d/Image;->PROP_ENABLE_MIPMAP:Lcom/mediatek/ngin3d/Property;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/mediatek/ngin3d/Image;->setValue(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;)Z

    .line 509
    return-void
.end method

.method public getFilterQuality()I
    .locals 1

    .prologue
    .line 452
    sget-object v0, Lcom/mediatek/ngin3d/Image;->PROP_FILTER_QUALITY:Lcom/mediatek/ngin3d/Property;

    invoke-virtual {p0, v0}, Lcom/mediatek/ngin3d/Image;->getValue(Lcom/mediatek/ngin3d/Property;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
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

.method public getRepeatX()I
    .locals 1

    .prologue
    .line 490
    sget-object v0, Lcom/mediatek/ngin3d/Image;->PROP_REPEAT_X:Lcom/mediatek/ngin3d/Property;

    invoke-virtual {p0, v0}, Lcom/mediatek/ngin3d/Image;->getValue(Lcom/mediatek/ngin3d/Property;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
.end method

.method public getRepeatY()I
    .locals 1

    .prologue
    .line 499
    sget-object v0, Lcom/mediatek/ngin3d/Image;->PROP_REPEAT_Y:Lcom/mediatek/ngin3d/Property;

    invoke-virtual {p0, v0}, Lcom/mediatek/ngin3d/Image;->getValue(Lcom/mediatek/ngin3d/Property;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
.end method

.method public bridge synthetic getValue(Lcom/mediatek/ngin3d/Property;)Ljava/lang/Object;
    .locals 1

    .prologue
    .line 1
    invoke-super {p0, p1}, Lcom/mediatek/ngin3d/Plane;->getValue(Lcom/mediatek/ngin3d/Property;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public isKeepAspectRatio()Z
    .locals 1

    .prologue
    .line 470
    sget-object v0, Lcom/mediatek/ngin3d/Image;->PROP_KEEP_ASPECT_RATIO:Lcom/mediatek/ngin3d/Property;

    invoke-virtual {p0, v0}, Lcom/mediatek/ngin3d/Image;->getValue(Lcom/mediatek/ngin3d/Property;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public isMipmapEnable()Z
    .locals 1

    .prologue
    .line 517
    sget-object v0, Lcom/mediatek/ngin3d/Image;->PROP_ENABLE_MIPMAP:Lcom/mediatek/ngin3d/Property;

    invoke-virtual {p0, v0}, Lcom/mediatek/ngin3d/Image;->getValue(Lcom/mediatek/ngin3d/Property;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public loadAsync()V
    .locals 4

    .prologue
    .line 541
    sget-object v2, Lcom/mediatek/ngin3d/Image;->PROP_IMG_SRC:Lcom/mediatek/ngin3d/Property;

    invoke-virtual {p0, v2}, Lcom/mediatek/ngin3d/Image;->getValue(Lcom/mediatek/ngin3d/Property;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mediatek/ngin3d/presentation/ImageSource;

    .line 542
    .local v1, "src":Lcom/mediatek/ngin3d/presentation/ImageSource;
    if-nez v1, :cond_1

    .line 551
    :cond_0
    :goto_0
    return-void

    .line 545
    :cond_1
    iget v2, v1, Lcom/mediatek/ngin3d/presentation/ImageSource;->srcType:I

    const/4 v3, 0x4

    if-ne v2, v3, :cond_0

    .line 546
    iget-object v0, v1, Lcom/mediatek/ngin3d/presentation/ImageSource;->srcInfo:Ljava/lang/Object;

    check-cast v0, Lcom/mediatek/ngin3d/presentation/BitmapGenerator;

    .line 547
    .local v0, "generator":Lcom/mediatek/ngin3d/presentation/BitmapGenerator;
    invoke-virtual {v0}, Lcom/mediatek/ngin3d/presentation/BitmapGenerator;->getCachedBitmap()Landroid/graphics/Bitmap;

    move-result-object v2

    if-nez v2, :cond_0

    .line 548
    sget-object v2, Lcom/mediatek/ngin3d/Image;->sExecutorService:Ljava/util/concurrent/ExecutorService;

    new-instance v3, Lcom/mediatek/ngin3d/Image$BitmapLoader;

    invoke-direct {v3, p0, v1}, Lcom/mediatek/ngin3d/Image$BitmapLoader;-><init>(Lcom/mediatek/ngin3d/Image;Lcom/mediatek/ngin3d/presentation/ImageSource;)V

    invoke-interface {v2, v3}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    goto :goto_0
.end method

.method public setEmptyImage()V
    .locals 4

    .prologue
    const/4 v2, 0x1

    .line 324
    sget-object v1, Landroid/graphics/Bitmap$Config;->ALPHA_8:Landroid/graphics/Bitmap$Config;

    invoke-static {v2, v2, v1}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 325
    .local v0, "bitmap":Landroid/graphics/Bitmap;
    sget-object v1, Lcom/mediatek/ngin3d/Image;->PROP_IMG_SRC:Lcom/mediatek/ngin3d/Property;

    new-instance v2, Lcom/mediatek/ngin3d/presentation/ImageSource;

    const/4 v3, 0x2

    invoke-direct {v2, v3, v0}, Lcom/mediatek/ngin3d/presentation/ImageSource;-><init>(ILjava/lang/Object;)V

    invoke-virtual {p0, v1, v2}, Lcom/mediatek/ngin3d/Image;->setValue(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;)Z

    .line 326
    sget-object v1, Lcom/mediatek/ngin3d/Image;->PROP_SIZE:Lcom/mediatek/ngin3d/Property;

    invoke-virtual {p0, v1}, Lcom/mediatek/ngin3d/Image;->touchProperty(Lcom/mediatek/ngin3d/Property;)V

    .line 327
    return-void
.end method

.method public setEmptyImage(II)V
    .locals 4
    .param p1, "width"    # I
    .param p2, "height"    # I

    .prologue
    .line 333
    sget-object v1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {p1, p2, v1}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 334
    .local v0, "bitmap":Landroid/graphics/Bitmap;
    sget-object v1, Lcom/mediatek/ngin3d/Image;->PROP_IMG_SRC:Lcom/mediatek/ngin3d/Property;

    new-instance v2, Lcom/mediatek/ngin3d/presentation/ImageSource;

    const/4 v3, 0x2

    invoke-direct {v2, v3, v0}, Lcom/mediatek/ngin3d/presentation/ImageSource;-><init>(ILjava/lang/Object;)V

    invoke-virtual {p0, v1, v2}, Lcom/mediatek/ngin3d/Image;->setValue(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;)Z

    .line 335
    sget-object v1, Lcom/mediatek/ngin3d/Image;->PROP_SIZE:Lcom/mediatek/ngin3d/Property;

    invoke-virtual {p0, v1}, Lcom/mediatek/ngin3d/Image;->touchProperty(Lcom/mediatek/ngin3d/Property;)V

    .line 336
    return-void
.end method

.method public setFilterQuality(I)V
    .locals 3
    .param p1, "quality"    # I

    .prologue
    .line 440
    if-ltz p1, :cond_0

    const/4 v0, 0x2

    if-le p1, v0, :cond_1

    .line 441
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Invalid quality value: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 443
    :cond_1
    sget-object v0, Lcom/mediatek/ngin3d/Image;->PROP_FILTER_QUALITY:Lcom/mediatek/ngin3d/Property;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/mediatek/ngin3d/Image;->setValue(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;)Z

    .line 444
    return-void
.end method

.method public setImageFromAsset(Ljava/lang/String;)V
    .locals 3
    .param p1, "assetName"    # Ljava/lang/String;

    .prologue
    .line 423
    if-nez p1, :cond_0

    .line 424
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "asset name cannot be null"

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 426
    :cond_0
    sget-object v0, Lcom/mediatek/ngin3d/Image;->PROP_IMG_SRC:Lcom/mediatek/ngin3d/Property;

    new-instance v1, Lcom/mediatek/ngin3d/presentation/ImageSource;

    const/4 v2, 0x6

    invoke-direct {v1, v2, p1}, Lcom/mediatek/ngin3d/presentation/ImageSource;-><init>(ILjava/lang/Object;)V

    invoke-virtual {p0, v0, v1}, Lcom/mediatek/ngin3d/Image;->setValueInTransaction(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;)Z

    .line 427
    sget-object v0, Lcom/mediatek/ngin3d/Image;->PROP_SIZE:Lcom/mediatek/ngin3d/Property;

    invoke-virtual {p0, v0}, Lcom/mediatek/ngin3d/Image;->touchProperty(Lcom/mediatek/ngin3d/Property;)V

    .line 428
    return-void
.end method

.method public setImageFromBitmap(Landroid/graphics/Bitmap;)V
    .locals 3
    .param p1, "bitmap"    # Landroid/graphics/Bitmap;

    .prologue
    .line 358
    if-nez p1, :cond_0

    .line 359
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "bitmap cannot be null"

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 361
    :cond_0
    sget-object v0, Lcom/mediatek/ngin3d/Image;->PROP_IMG_SRC:Lcom/mediatek/ngin3d/Property;

    new-instance v1, Lcom/mediatek/ngin3d/presentation/ImageSource;

    const/4 v2, 0x2

    invoke-direct {v1, v2, p1}, Lcom/mediatek/ngin3d/presentation/ImageSource;-><init>(ILjava/lang/Object;)V

    invoke-virtual {p0, v0, v1}, Lcom/mediatek/ngin3d/Image;->setValue(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;)Z

    .line 362
    sget-object v0, Lcom/mediatek/ngin3d/Image;->PROP_SIZE:Lcom/mediatek/ngin3d/Property;

    invoke-virtual {p0, v0}, Lcom/mediatek/ngin3d/Image;->touchProperty(Lcom/mediatek/ngin3d/Property;)V

    .line 363
    return-void
.end method

.method public setImageFromBitmapGenerator(Lcom/mediatek/ngin3d/presentation/BitmapGenerator;)V
    .locals 3
    .param p1, "bitmapGenerator"    # Lcom/mediatek/ngin3d/presentation/BitmapGenerator;

    .prologue
    .line 374
    if-nez p1, :cond_0

    .line 375
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "bitmapGenerator cannot be null"

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 377
    :cond_0
    sget-object v0, Lcom/mediatek/ngin3d/Image;->PROP_IMG_SRC:Lcom/mediatek/ngin3d/Property;

    new-instance v1, Lcom/mediatek/ngin3d/presentation/ImageSource;

    const/4 v2, 0x4

    invoke-direct {v1, v2, p1}, Lcom/mediatek/ngin3d/presentation/ImageSource;-><init>(ILjava/lang/Object;)V

    invoke-virtual {p0, v0, v1}, Lcom/mediatek/ngin3d/Image;->setValue(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;)Z

    .line 378
    sget-object v0, Lcom/mediatek/ngin3d/Image;->PROP_SIZE:Lcom/mediatek/ngin3d/Property;

    invoke-virtual {p0, v0}, Lcom/mediatek/ngin3d/Image;->touchProperty(Lcom/mediatek/ngin3d/Property;)V

    .line 379
    return-void
.end method

.method public setImageFromFile(Ljava/lang/String;)V
    .locals 3
    .param p1, "filename"    # Ljava/lang/String;

    .prologue
    .line 344
    if-nez p1, :cond_0

    .line 345
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "filename cannot be null"

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 347
    :cond_0
    sget-object v0, Lcom/mediatek/ngin3d/Image;->PROP_IMG_SRC:Lcom/mediatek/ngin3d/Property;

    new-instance v1, Lcom/mediatek/ngin3d/presentation/ImageSource;

    const/4 v2, 0x1

    invoke-direct {v1, v2, p1}, Lcom/mediatek/ngin3d/presentation/ImageSource;-><init>(ILjava/lang/Object;)V

    invoke-virtual {p0, v0, v1}, Lcom/mediatek/ngin3d/Image;->setValue(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;)Z

    .line 348
    sget-object v0, Lcom/mediatek/ngin3d/Image;->PROP_SIZE:Lcom/mediatek/ngin3d/Property;

    invoke-virtual {p0, v0}, Lcom/mediatek/ngin3d/Image;->touchProperty(Lcom/mediatek/ngin3d/Property;)V

    .line 349
    return-void
.end method

.method public setImageFromResource(Landroid/content/res/Resources;I)V
    .locals 7
    .param p1, "resources"    # Landroid/content/res/Resources;
    .param p2, "resId"    # I

    .prologue
    const/4 v5, 0x3

    const/high16 v4, -0x40800000    # -1.0f

    .line 388
    if-nez p1, :cond_0

    .line 389
    new-instance v4, Ljava/lang/NullPointerException;

    const-string v5, "resources cannot be null"

    invoke-direct {v4, v5}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v4

    .line 391
    :cond_0
    new-instance v3, Lcom/mediatek/ngin3d/presentation/ImageDisplay$Resource;

    invoke-direct {v3, p1, p2}, Lcom/mediatek/ngin3d/presentation/ImageDisplay$Resource;-><init>(Landroid/content/res/Resources;I)V

    .line 392
    .local v3, "res":Lcom/mediatek/ngin3d/presentation/ImageDisplay$Resource;
    new-instance v1, Lcom/mediatek/ngin3d/Box;

    invoke-direct {v1}, Lcom/mediatek/ngin3d/Box;-><init>()V

    .line 393
    .local v1, "box":Lcom/mediatek/ngin3d/Box;
    new-instance v2, Lcom/mediatek/ngin3d/Dimension;

    invoke-direct {v2, v4, v4}, Lcom/mediatek/ngin3d/Dimension;-><init>(FF)V

    .line 396
    .local v2, "dim":Lcom/mediatek/ngin3d/Dimension;
    invoke-static {}, Lcom/mediatek/ngin3d/Transaction;->beginPropertiesModification()Lcom/mediatek/ngin3d/BatchPropertyModification;

    .line 397
    invoke-static {}, Lcom/mediatek/ngin3d/TextureAtlas;->getDefault()Lcom/mediatek/ngin3d/TextureAtlas;

    move-result-object v4

    invoke-virtual {v4, v3, v1, v2}, Lcom/mediatek/ngin3d/TextureAtlas;->getFrame(Lcom/mediatek/ngin3d/presentation/ImageDisplay$Resource;Lcom/mediatek/ngin3d/Box;Lcom/mediatek/ngin3d/Dimension;)Lcom/mediatek/ngin3d/TextureAtlas$Atlas;

    move-result-object v0

    .line 398
    .local v0, "atlas":Lcom/mediatek/ngin3d/TextureAtlas$Atlas;
    if-nez v0, :cond_1

    .line 399
    const/4 v4, 0x0

    invoke-virtual {p0, v4}, Lcom/mediatek/ngin3d/Image;->setSourceRect(Lcom/mediatek/ngin3d/Box;)V

    .line 400
    new-instance v4, Lcom/mediatek/ngin3d/presentation/ImageSource;

    invoke-direct {v4, v5, v3}, Lcom/mediatek/ngin3d/presentation/ImageSource;-><init>(ILjava/lang/Object;)V

    invoke-direct {p0, v4}, Lcom/mediatek/ngin3d/Image;->setPropImgSrc(Lcom/mediatek/ngin3d/presentation/ImageSource;)V

    .line 412
    :goto_0
    sget-object v4, Lcom/mediatek/ngin3d/Image;->PROP_SIZE:Lcom/mediatek/ngin3d/Property;

    invoke-virtual {p0, v4, v2}, Lcom/mediatek/ngin3d/Image;->setValueInTransaction(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;)Z

    .line 413
    invoke-static {}, Lcom/mediatek/ngin3d/Transaction;->commit()V

    .line 414
    return-void

    .line 403
    :cond_1
    invoke-virtual {p0, v1}, Lcom/mediatek/ngin3d/Image;->setSourceRect(Lcom/mediatek/ngin3d/Box;)V

    .line 404
    invoke-virtual {v0}, Lcom/mediatek/ngin3d/TextureAtlas$Atlas;->getAssetName()Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_2

    .line 405
    invoke-virtual {v0}, Lcom/mediatek/ngin3d/TextureAtlas$Atlas;->getResourceId()I

    move-result v4

    iput v4, v3, Lcom/mediatek/ngin3d/presentation/ImageDisplay$Resource;->resId:I

    .line 406
    new-instance v4, Lcom/mediatek/ngin3d/presentation/ImageSource;

    invoke-direct {v4, v5, v3}, Lcom/mediatek/ngin3d/presentation/ImageSource;-><init>(ILjava/lang/Object;)V

    invoke-direct {p0, v4}, Lcom/mediatek/ngin3d/Image;->setPropImgSrc(Lcom/mediatek/ngin3d/presentation/ImageSource;)V

    goto :goto_0

    .line 408
    :cond_2
    new-instance v4, Lcom/mediatek/ngin3d/presentation/ImageSource;

    const/4 v5, 0x6

    invoke-virtual {v0}, Lcom/mediatek/ngin3d/TextureAtlas$Atlas;->getAssetName()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v4, v5, v6}, Lcom/mediatek/ngin3d/presentation/ImageSource;-><init>(ILjava/lang/Object;)V

    invoke-direct {p0, v4}, Lcom/mediatek/ngin3d/Image;->setPropImgSrc(Lcom/mediatek/ngin3d/presentation/ImageSource;)V

    goto :goto_0
.end method

.method public setKeepAspectRatio(Z)V
    .locals 2
    .param p1, "kar"    # Z

    .prologue
    .line 461
    sget-object v0, Lcom/mediatek/ngin3d/Image;->PROP_KEEP_ASPECT_RATIO:Lcom/mediatek/ngin3d/Property;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/mediatek/ngin3d/Image;->setValue(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;)Z

    .line 462
    return-void
.end method

.method public setRepeat(II)V
    .locals 2
    .param p1, "repeatX"    # I
    .param p2, "repeatY"    # I

    .prologue
    .line 480
    sget-object v0, Lcom/mediatek/ngin3d/Image;->PROP_REPEAT_X:Lcom/mediatek/ngin3d/Property;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/mediatek/ngin3d/Image;->setValue(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;)Z

    .line 481
    sget-object v0, Lcom/mediatek/ngin3d/Image;->PROP_REPEAT_Y:Lcom/mediatek/ngin3d/Property;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/mediatek/ngin3d/Image;->setValue(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;)Z

    .line 482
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
