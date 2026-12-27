.class public Lcom/mediatek/ngin3d/j3m/TextureCache;
.super Ljava/lang/Object;
.source "TextureCache.java"


# static fields
.field private static final MAX_GENERATOR_LIST_SIZE:I = 0x18

.field private static final PVR:Ljava/lang/String; = "pvr"

.field private static final TAG:Ljava/lang/String; = "TextureCache"


# instance fields
.field private final mEngine:Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;

.field private final mGeneratorCache:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList",
            "<",
            "Lcom/mediatek/ngin3d/presentation/BitmapGenerator;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;)V
    .locals 1
    .param p1, "engine"    # Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;

    .prologue
    .line 73
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 69
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lcom/mediatek/ngin3d/j3m/TextureCache;->mGeneratorCache:Ljava/util/LinkedList;

    .line 74
    iput-object p1, p0, Lcom/mediatek/ngin3d/j3m/TextureCache;->mEngine:Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;

    .line 75
    return-void
.end method


# virtual methods
.method protected addToGeneratorCache(Lcom/mediatek/ngin3d/presentation/BitmapGenerator;)V
    .locals 2
    .param p1, "generator"    # Lcom/mediatek/ngin3d/presentation/BitmapGenerator;

    .prologue
    .line 219
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/TextureCache;->mGeneratorCache:Ljava/util/LinkedList;

    invoke-virtual {v0, p1}, Ljava/util/LinkedList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 221
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/TextureCache;->mGeneratorCache:Ljava/util/LinkedList;

    invoke-virtual {v0, p1}, Ljava/util/LinkedList;->remove(Ljava/lang/Object;)Z

    .line 222
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/TextureCache;->mGeneratorCache:Ljava/util/LinkedList;

    invoke-virtual {v0, p1}, Ljava/util/LinkedList;->addLast(Ljava/lang/Object;)V

    .line 229
    :cond_0
    :goto_0
    return-void

    .line 224
    :cond_1
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/TextureCache;->mGeneratorCache:Ljava/util/LinkedList;

    invoke-virtual {v0, p1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    .line 225
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/TextureCache;->mGeneratorCache:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->size()I

    move-result v0

    const/16 v1, 0x18

    if-le v0, v1, :cond_0

    .line 226
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/TextureCache;->mGeneratorCache:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->removeFirst()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mediatek/ngin3d/presentation/BitmapGenerator;

    invoke-virtual {v0}, Lcom/mediatek/ngin3d/presentation/BitmapGenerator;->free()V

    goto :goto_0
.end method

.method protected getTexture(I)Lcom/mediatek/j3m/Texture2D;
    .locals 2
    .param p1, "id"    # I

    .prologue
    .line 150
    iget-object v1, p0, Lcom/mediatek/ngin3d/j3m/TextureCache;->mEngine:Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;

    invoke-virtual {v1}, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;

    move-result-object v0

    .line 151
    .local v0, "name":Ljava/lang/String;
    iget-object v1, p0, Lcom/mediatek/ngin3d/j3m/TextureCache;->mEngine:Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;

    invoke-virtual {v1}, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->getAssetPool()Lcom/mediatek/j3m/AssetPool;

    move-result-object v1

    invoke-interface {v1, v0}, Lcom/mediatek/j3m/AssetPool;->getTexture2D(Ljava/lang/String;)Lcom/mediatek/j3m/Texture2D;

    move-result-object v1

    return-object v1
.end method

.method protected getTexture(Landroid/graphics/Bitmap;)Lcom/mediatek/j3m/Texture2D;
    .locals 6
    .param p1, "bitmap"    # Landroid/graphics/Bitmap;

    .prologue
    .line 95
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v5

    invoke-virtual {v0, v5}, Landroid/graphics/Bitmap$Config;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 96
    const/4 v3, 0x0

    .line 97
    .local v3, "format":I
    const/4 v4, 0x0

    .line 113
    .local v4, "type":I
    :goto_0
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    .line 114
    .local v2, "height":I
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    .line 116
    .local v1, "width":I
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/TextureCache;->mEngine:Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;

    invoke-virtual {v0}, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->getAssetPool()Lcom/mediatek/j3m/AssetPool;

    move-result-object v0

    move-object v5, p1

    invoke-interface/range {v0 .. v5}, Lcom/mediatek/j3m/AssetPool;->createTexture2D(IIIILandroid/graphics/Bitmap;)Lcom/mediatek/j3m/Texture2D;

    move-result-object v0

    .end local v1    # "width":I
    .end local v2    # "height":I
    .end local v3    # "format":I
    .end local v4    # "type":I
    :goto_1
    return-object v0

    .line 98
    :cond_0
    sget-object v0, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v5

    invoke-virtual {v0, v5}, Landroid/graphics/Bitmap$Config;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 99
    const/4 v3, 0x1

    .line 100
    .restart local v3    # "format":I
    const/4 v4, 0x4

    .restart local v4    # "type":I
    goto :goto_0

    .line 101
    .end local v3    # "format":I
    .end local v4    # "type":I
    :cond_1
    sget-object v0, Landroid/graphics/Bitmap$Config;->ALPHA_8:Landroid/graphics/Bitmap$Config;

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v5

    invoke-virtual {v0, v5}, Landroid/graphics/Bitmap$Config;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 102
    const/4 v3, 0x4

    .line 103
    .restart local v3    # "format":I
    const/4 v4, 0x0

    .restart local v4    # "type":I
    goto :goto_0

    .line 104
    .end local v3    # "format":I
    .end local v4    # "type":I
    :cond_2
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_4444:Landroid/graphics/Bitmap$Config;

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v5

    invoke-virtual {v0, v5}, Landroid/graphics/Bitmap$Config;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 105
    const/4 v3, 0x0

    .line 106
    .restart local v3    # "format":I
    const/4 v4, 0x2

    .line 107
    .restart local v4    # "type":I
    const-string v0, "TextureCache"

    const-string v5, "Bitmap Config ARGB_4444 is deprecated."

    invoke-static {v0, v5}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 109
    .end local v3    # "format":I
    .end local v4    # "type":I
    :cond_3
    const-string v0, "TextureCache"

    const-string v5, "Bitmap Config unrecognised."

    invoke-static {v0, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 110
    const/4 v0, 0x0

    goto :goto_1
.end method

.method public getTexture(Lcom/mediatek/ngin3d/presentation/ImageSource;)Lcom/mediatek/j3m/Texture2D;
    .locals 10
    .param p1, "src"    # Lcom/mediatek/ngin3d/presentation/ImageSource;

    .prologue
    const/4 v1, 0x0

    .line 162
    iget v0, p1, Lcom/mediatek/ngin3d/presentation/ImageSource;->srcType:I

    packed-switch v0, :pswitch_data_0

    .line 213
    new-instance v0, Lcom/mediatek/ngin3d/utils/Ngin3dException;

    const-string v1, "Unsupported image source"

    invoke-direct {v0, v1}, Lcom/mediatek/ngin3d/utils/Ngin3dException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 164
    :pswitch_0
    iget-object v0, p1, Lcom/mediatek/ngin3d/presentation/ImageSource;->srcInfo:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/mediatek/ngin3d/j3m/TextureCache;->getTexture(Ljava/lang/String;)Lcom/mediatek/j3m/Texture2D;

    move-result-object v8

    .line 215
    .local v8, "result":Lcom/mediatek/j3m/Texture2D;
    :cond_0
    :goto_0
    return-object v8

    .line 169
    .end local v8    # "result":Lcom/mediatek/j3m/Texture2D;
    :pswitch_1
    iget-object v6, p1, Lcom/mediatek/ngin3d/presentation/ImageSource;->srcInfo:Ljava/lang/Object;

    check-cast v6, Landroid/graphics/Bitmap;

    .line 170
    .local v6, "bitmap":Landroid/graphics/Bitmap;
    invoke-virtual {p0, v6}, Lcom/mediatek/ngin3d/j3m/TextureCache;->getTexture(Landroid/graphics/Bitmap;)Lcom/mediatek/j3m/Texture2D;

    move-result-object v8

    .line 172
    .restart local v8    # "result":Lcom/mediatek/j3m/Texture2D;
    iget v0, p1, Lcom/mediatek/ngin3d/presentation/ImageSource;->options:I

    and-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_0

    .line 173
    invoke-virtual {v6}, Landroid/graphics/Bitmap;->recycle()V

    goto :goto_0

    .line 179
    .end local v6    # "bitmap":Landroid/graphics/Bitmap;
    .end local v8    # "result":Lcom/mediatek/j3m/Texture2D;
    :pswitch_2
    iget-object v0, p1, Lcom/mediatek/ngin3d/presentation/ImageSource;->srcInfo:Ljava/lang/Object;

    check-cast v0, Lcom/mediatek/ngin3d/presentation/ImageDisplay$Resource;

    iget v0, v0, Lcom/mediatek/ngin3d/presentation/ImageDisplay$Resource;->resId:I

    invoke-virtual {p0, v0}, Lcom/mediatek/ngin3d/j3m/TextureCache;->getTexture(I)Lcom/mediatek/j3m/Texture2D;

    move-result-object v8

    .line 180
    .restart local v8    # "result":Lcom/mediatek/j3m/Texture2D;
    goto :goto_0

    .line 184
    .end local v8    # "result":Lcom/mediatek/j3m/Texture2D;
    :pswitch_3
    iget-object v0, p1, Lcom/mediatek/ngin3d/presentation/ImageSource;->srcInfo:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/mediatek/ngin3d/j3m/TextureCache;->getTexture(Ljava/lang/String;)Lcom/mediatek/j3m/Texture2D;

    move-result-object v8

    .line 185
    .restart local v8    # "result":Lcom/mediatek/j3m/Texture2D;
    goto :goto_0

    .line 189
    .end local v8    # "result":Lcom/mediatek/j3m/Texture2D;
    :pswitch_4
    iget-object v7, p1, Lcom/mediatek/ngin3d/presentation/ImageSource;->srcInfo:Ljava/lang/Object;

    check-cast v7, Lcom/mediatek/ngin3d/presentation/BitmapGenerator;

    .line 191
    .local v7, "generator":Lcom/mediatek/ngin3d/presentation/BitmapGenerator;
    invoke-virtual {v7}, Lcom/mediatek/ngin3d/presentation/BitmapGenerator;->getCachedBitmap()Landroid/graphics/Bitmap;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 192
    invoke-virtual {p0, v7}, Lcom/mediatek/ngin3d/j3m/TextureCache;->addToGeneratorCache(Lcom/mediatek/ngin3d/presentation/BitmapGenerator;)V

    .line 194
    :cond_1
    invoke-virtual {v7}, Lcom/mediatek/ngin3d/presentation/BitmapGenerator;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v6

    .line 195
    .restart local v6    # "bitmap":Landroid/graphics/Bitmap;
    invoke-virtual {p0, v6}, Lcom/mediatek/ngin3d/j3m/TextureCache;->getTexture(Landroid/graphics/Bitmap;)Lcom/mediatek/j3m/Texture2D;

    move-result-object v8

    .line 197
    .restart local v8    # "result":Lcom/mediatek/j3m/Texture2D;
    iget v0, p1, Lcom/mediatek/ngin3d/presentation/ImageSource;->options:I

    and-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_0

    .line 198
    invoke-virtual {v6}, Landroid/graphics/Bitmap;->recycle()V

    goto :goto_0

    .line 204
    .end local v6    # "bitmap":Landroid/graphics/Bitmap;
    .end local v7    # "generator":Lcom/mediatek/ngin3d/presentation/BitmapGenerator;
    .end local v8    # "result":Lcom/mediatek/j3m/Texture2D;
    :pswitch_5
    const/16 v0, 0x10

    new-array v5, v0, [B

    .line 206
    .local v5, "dummy":[B
    iget-object v0, p0, Lcom/mediatek/ngin3d/j3m/TextureCache;->mEngine:Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;

    invoke-virtual {v0}, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->getAssetPool()Lcom/mediatek/j3m/AssetPool;

    move-result-object v0

    move v2, v1

    move v3, v1

    move v4, v1

    invoke-interface/range {v0 .. v5}, Lcom/mediatek/j3m/AssetPool;->createTexture2D(IIII[B)Lcom/mediatek/j3m/Texture2D;

    move-result-object v9

    .line 208
    .local v9, "texture":Lcom/mediatek/j3m/Texture2D;
    move-object v8, v9

    .line 209
    .restart local v8    # "result":Lcom/mediatek/j3m/Texture2D;
    goto :goto_0

    .line 162
    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_4
        :pswitch_5
        :pswitch_3
    .end packed-switch
.end method

.method protected getTexture(Ljava/lang/String;)Lcom/mediatek/j3m/Texture2D;
    .locals 5
    .param p1, "filename"    # Ljava/lang/String;

    .prologue
    .line 125
    iget-object v3, p0, Lcom/mediatek/ngin3d/j3m/TextureCache;->mEngine:Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;

    invoke-virtual {v3}, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;->getAssetPool()Lcom/mediatek/j3m/AssetPool;

    move-result-object v1

    .line 126
    .local v1, "pool":Lcom/mediatek/j3m/AssetPool;
    invoke-interface {v1, p1}, Lcom/mediatek/j3m/AssetPool;->getTexture2D(Ljava/lang/String;)Lcom/mediatek/j3m/Texture2D;

    move-result-object v2

    .line 127
    .local v2, "texture2D":Lcom/mediatek/j3m/Texture2D;
    if-nez v2, :cond_0

    .line 131
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 132
    .local v0, "file":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_1

    .line 133
    invoke-interface {v1, p1}, Lcom/mediatek/j3m/AssetPool;->getTexture2D(Ljava/lang/String;)Lcom/mediatek/j3m/Texture2D;

    move-result-object v2

    .line 139
    .end local v0    # "file":Ljava/io/File;
    .end local v2    # "texture2D":Lcom/mediatek/j3m/Texture2D;
    :cond_0
    :goto_0
    return-object v2

    .line 135
    .restart local v0    # "file":Ljava/io/File;
    .restart local v2    # "texture2D":Lcom/mediatek/j3m/Texture2D;
    :cond_1
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v4, "/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v3}, Lcom/mediatek/j3m/AssetPool;->registerSource(Ljava/lang/String;)V

    .line 136
    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v3}, Lcom/mediatek/j3m/AssetPool;->getTexture2D(Ljava/lang/String;)Lcom/mediatek/j3m/Texture2D;

    move-result-object v2

    goto :goto_0
.end method

.method public release(Ljava/lang/Object;)V
    .locals 2
    .param p1, "key"    # Ljava/lang/Object;

    .prologue
    .line 83
    const-string v0, "TextureCache"

    const-string v1, "release() not implemented."

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 84
    return-void
.end method
