.class public final Lcom/mediatek/ngin3d/Video;
.super Lcom/mediatek/ngin3d/Plane;
.source "Video.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/ngin3d/Video$VideoPlayerInitializer;,
        Lcom/mediatek/ngin3d/Video$VideoPlayerUninitializer;
    }
.end annotation


# static fields
.field static final PROP_CLONE_SRC:Lcom/mediatek/ngin3d/Property;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mediatek/ngin3d/Property",
            "<",
            "Lcom/mediatek/ngin3d/Video;",
            ">;"
        }
    .end annotation
.end field

.field static final PROP_PLAYING:Lcom/mediatek/ngin3d/Property;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mediatek/ngin3d/Property",
            "<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field static final PROP_VIDEO_SRC:Lcom/mediatek/ngin3d/Property;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mediatek/ngin3d/Property",
            "<",
            "Lcom/mediatek/ngin3d/presentation/ImageSource;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private mApplyTransform:Z

.field private final mTransformMatrix:[F

.field private mVideoExecutorService:Ljava/util/concurrent/ExecutorService;

.field private final mYFlipMatrix:[F


# direct methods
.method static constructor <clinit>()V
    .locals 7

    .prologue
    const/4 v6, 0x0

    const/4 v5, 0x0

    .line 57
    new-instance v0, Lcom/mediatek/ngin3d/Property;

    const-string v1, "video_source"

    new-array v2, v5, [Lcom/mediatek/ngin3d/Property;

    invoke-direct {v0, v1, v6, v2}, Lcom/mediatek/ngin3d/Property;-><init>(Ljava/lang/String;Ljava/lang/Object;[Lcom/mediatek/ngin3d/Property;)V

    sput-object v0, Lcom/mediatek/ngin3d/Video;->PROP_VIDEO_SRC:Lcom/mediatek/ngin3d/Property;

    .line 58
    new-instance v0, Lcom/mediatek/ngin3d/Property;

    const-string v1, "playing"

    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    const/4 v3, 0x1

    new-array v3, v3, [Lcom/mediatek/ngin3d/Property;

    sget-object v4, Lcom/mediatek/ngin3d/Video;->PROP_VIDEO_SRC:Lcom/mediatek/ngin3d/Property;

    aput-object v4, v3, v5

    invoke-direct {v0, v1, v2, v3}, Lcom/mediatek/ngin3d/Property;-><init>(Ljava/lang/String;Ljava/lang/Object;[Lcom/mediatek/ngin3d/Property;)V

    sput-object v0, Lcom/mediatek/ngin3d/Video;->PROP_PLAYING:Lcom/mediatek/ngin3d/Property;

    .line 59
    new-instance v0, Lcom/mediatek/ngin3d/Property;

    const-string v1, "video_clone_source"

    new-array v2, v5, [Lcom/mediatek/ngin3d/Property;

    invoke-direct {v0, v1, v6, v2}, Lcom/mediatek/ngin3d/Property;-><init>(Ljava/lang/String;Ljava/lang/Object;[Lcom/mediatek/ngin3d/Property;)V

    sput-object v0, Lcom/mediatek/ngin3d/Video;->PROP_CLONE_SRC:Lcom/mediatek/ngin3d/Property;

    .line 55
    return-void
.end method

.method private constructor <init>(Z)V
    .locals 2
    .param p1, "isYUp"    # Z

    .prologue
    const/16 v1, 0x10

    .line 74
    invoke-direct {p0, p1}, Lcom/mediatek/ngin3d/Plane;-><init>(Z)V

    .line 61
    new-array v0, v1, [F

    iput-object v0, p0, Lcom/mediatek/ngin3d/Video;->mTransformMatrix:[F

    .line 64
    new-array v0, v1, [F

    fill-array-data v0, :array_0

    .line 68
    iput-object v0, p0, Lcom/mediatek/ngin3d/Video;->mYFlipMatrix:[F

    .line 75
    return-void

    .line 64
    nop

    :array_0
    .array-data 4
        0x3f800000    # 1.0f
        0x0
        0x0
        0x0
        0x0
        -0x40800000    # -1.0f
        0x0
        0x0
        0x0
        0x0
        0x3f800000    # 1.0f
        0x0
        0x0
        0x3f800000    # 1.0f
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public static createFromVideo(Landroid/content/Context;Landroid/net/Uri;II)Lcom/mediatek/ngin3d/Video;
    .locals 1
    .param p0, "ctx"    # Landroid/content/Context;
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "width"    # I
    .param p3, "height"    # I

    .prologue
    .line 189
    const/4 v0, 0x0

    invoke-static {p0, p1, p2, p3, v0}, Lcom/mediatek/ngin3d/Video;->createFromVideo(Landroid/content/Context;Landroid/net/Uri;IIZ)Lcom/mediatek/ngin3d/Video;

    move-result-object v0

    return-object v0
.end method

.method public static createFromVideo(Landroid/content/Context;Landroid/net/Uri;IIZ)Lcom/mediatek/ngin3d/Video;
    .locals 1
    .param p0, "ctx"    # Landroid/content/Context;
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "width"    # I
    .param p3, "height"    # I
    .param p4, "isYUp"    # Z

    .prologue
    .line 206
    new-instance v0, Lcom/mediatek/ngin3d/Video;

    invoke-direct {v0, p4}, Lcom/mediatek/ngin3d/Video;-><init>(Z)V

    .line 207
    .local v0, "video":Lcom/mediatek/ngin3d/Video;
    invoke-virtual {v0, p0, p1, p2, p3}, Lcom/mediatek/ngin3d/Video;->setVideoFromUri(Landroid/content/Context;Landroid/net/Uri;II)V

    .line 208
    return-object v0
.end method

.method public static createFromVideo(Landroid/content/Context;Lcom/mediatek/ngin3d/Video;IIZ)Lcom/mediatek/ngin3d/Video;
    .locals 4
    .param p0, "ctx"    # Landroid/content/Context;
    .param p1, "src"    # Lcom/mediatek/ngin3d/Video;
    .param p2, "width"    # I
    .param p3, "height"    # I
    .param p4, "isYUp"    # Z

    .prologue
    .line 253
    new-instance v1, Lcom/mediatek/ngin3d/Video;

    invoke-direct {v1, p4}, Lcom/mediatek/ngin3d/Video;-><init>(Z)V

    .line 254
    .local v1, "video":Lcom/mediatek/ngin3d/Video;
    new-instance v0, Lcom/mediatek/ngin3d/Dimension;

    int-to-float v2, p2

    int-to-float v3, p3

    invoke-direct {v0, v2, v3}, Lcom/mediatek/ngin3d/Dimension;-><init>(FF)V

    .line 255
    .local v0, "dim":Lcom/mediatek/ngin3d/Dimension;
    sget-object v2, Lcom/mediatek/ngin3d/Video;->PROP_SIZE:Lcom/mediatek/ngin3d/Property;

    invoke-virtual {v1, v2, v0}, Lcom/mediatek/ngin3d/Video;->setValue(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;)Z

    .line 256
    sget-object v2, Lcom/mediatek/ngin3d/Video;->PROP_VISIBLE:Lcom/mediatek/ngin3d/Property;

    const/4 v3, 0x0

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lcom/mediatek/ngin3d/Video;->setValue(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;)Z

    .line 257
    sget-object v2, Lcom/mediatek/ngin3d/Video;->PROP_CLONE_SRC:Lcom/mediatek/ngin3d/Property;

    invoke-virtual {v1, v2, p1}, Lcom/mediatek/ngin3d/Video;->setValue(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;)Z

    .line 258
    return-object v1
.end method

.method public static setVideoSourceFromActor(Lcom/mediatek/ngin3d/Video;Lcom/mediatek/ngin3d/Video;)V
    .locals 4
    .param p0, "src"    # Lcom/mediatek/ngin3d/Video;
    .param p1, "dst"    # Lcom/mediatek/ngin3d/Video;

    .prologue
    .line 236
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/Video;->getPresentation()Lcom/mediatek/ngin3d/presentation/VideoDisplay;

    move-result-object v2

    invoke-interface {v2}, Lcom/mediatek/ngin3d/presentation/VideoDisplay;->getTexture2D()Lcom/mediatek/j3m/Texture2D;

    move-result-object v1

    .line 237
    .local v1, "ta":Lcom/mediatek/j3m/Texture2D;
    sget-object v2, Lcom/mediatek/ngin3d/Video;->PROP_VIDEO_SRC:Lcom/mediatek/ngin3d/Property;

    invoke-virtual {p0, v2}, Lcom/mediatek/ngin3d/Video;->getValue(Lcom/mediatek/ngin3d/Property;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mediatek/ngin3d/presentation/ImageSource;

    .line 238
    .local v0, "isa":Lcom/mediatek/ngin3d/presentation/ImageSource;
    invoke-virtual {p1}, Lcom/mediatek/ngin3d/Video;->getPresentation()Lcom/mediatek/ngin3d/presentation/VideoDisplay;

    move-result-object v2

    invoke-interface {v2, v1}, Lcom/mediatek/ngin3d/presentation/VideoDisplay;->setTexture2D(Lcom/mediatek/j3m/Texture2D;)V

    .line 239
    sget-object v2, Lcom/mediatek/ngin3d/Video;->PROP_VIDEO_SRC:Lcom/mediatek/ngin3d/Property;

    const/4 v3, 0x0

    invoke-virtual {p1, v2, v0, v3}, Lcom/mediatek/ngin3d/Video;->setValue(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;Z)Z

    .line 240
    return-void
.end method

.method private setVideoSourceFromOtherVideo(Lcom/mediatek/ngin3d/presentation/VideoDisplay;Lcom/mediatek/ngin3d/Video;)V
    .locals 6
    .param p1, "presentation"    # Lcom/mediatek/ngin3d/presentation/VideoDisplay;
    .param p2, "SrcVideo"    # Lcom/mediatek/ngin3d/Video;

    .prologue
    const/4 v5, 0x0

    .line 149
    invoke-virtual {p2}, Lcom/mediatek/ngin3d/Video;->getPresentation()Lcom/mediatek/ngin3d/presentation/VideoDisplay;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 150
    sget-object v2, Lcom/mediatek/ngin3d/Video;->PROP_VIDEO_SRC:Lcom/mediatek/ngin3d/Property;

    invoke-virtual {p2, v2}, Lcom/mediatek/ngin3d/Video;->getValue(Lcom/mediatek/ngin3d/Property;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mediatek/ngin3d/presentation/ImageSource;

    .line 151
    .local v0, "is":Lcom/mediatek/ngin3d/presentation/ImageSource;
    invoke-virtual {p2}, Lcom/mediatek/ngin3d/Video;->getPresentation()Lcom/mediatek/ngin3d/presentation/VideoDisplay;

    move-result-object v2

    invoke-interface {v2}, Lcom/mediatek/ngin3d/presentation/VideoDisplay;->getTexture2D()Lcom/mediatek/j3m/Texture2D;

    move-result-object v1

    .line 152
    .local v1, "txt":Lcom/mediatek/j3m/Texture2D;
    if-eqz v0, :cond_0

    if-eqz v1, :cond_0

    .line 153
    const-string v2, "Ngin3d"

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "setVideoSourceFromOtherVideo()"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 154
    sget-object v2, Lcom/mediatek/ngin3d/Video;->PROP_VIDEO_SRC:Lcom/mediatek/ngin3d/Property;

    invoke-virtual {p0, v2, v0, v5}, Lcom/mediatek/ngin3d/Video;->setValue(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;Z)Z

    .line 155
    sget-object v2, Lcom/mediatek/ngin3d/Video;->PROP_VISIBLE:Lcom/mediatek/ngin3d/Property;

    const/4 v3, 0x1

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-virtual {p0, v2, v3}, Lcom/mediatek/ngin3d/Video;->setValue(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;)Z

    .line 156
    invoke-interface {p1, v1}, Lcom/mediatek/ngin3d/presentation/VideoDisplay;->setTexture2D(Lcom/mediatek/j3m/Texture2D;)V

    .line 157
    sget-object v2, Lcom/mediatek/ngin3d/Video;->PROP_CLONE_SRC:Lcom/mediatek/ngin3d/Property;

    const/4 v3, 0x0

    invoke-virtual {p0, v2, v3, v5}, Lcom/mediatek/ngin3d/Video;->setValue(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;Z)Z

    .line 160
    .end local v0    # "is":Lcom/mediatek/ngin3d/presentation/ImageSource;
    .end local v1    # "txt":Lcom/mediatek/j3m/Texture2D;
    :cond_0
    return-void
.end method

.method public static swapVideoSource(Lcom/mediatek/ngin3d/Video;Lcom/mediatek/ngin3d/Video;)V
    .locals 6
    .param p0, "a"    # Lcom/mediatek/ngin3d/Video;
    .param p1, "b"    # Lcom/mediatek/ngin3d/Video;

    .prologue
    const/4 v5, 0x0

    .line 218
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/Video;->getPresentation()Lcom/mediatek/ngin3d/presentation/VideoDisplay;

    move-result-object v4

    invoke-interface {v4}, Lcom/mediatek/ngin3d/presentation/VideoDisplay;->getTexture2D()Lcom/mediatek/j3m/Texture2D;

    move-result-object v2

    .line 219
    .local v2, "ta":Lcom/mediatek/j3m/Texture2D;
    invoke-virtual {p1}, Lcom/mediatek/ngin3d/Video;->getPresentation()Lcom/mediatek/ngin3d/presentation/VideoDisplay;

    move-result-object v4

    invoke-interface {v4}, Lcom/mediatek/ngin3d/presentation/VideoDisplay;->getTexture2D()Lcom/mediatek/j3m/Texture2D;

    move-result-object v3

    .line 220
    .local v3, "tb":Lcom/mediatek/j3m/Texture2D;
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/Video;->getPresentation()Lcom/mediatek/ngin3d/presentation/VideoDisplay;

    move-result-object v4

    invoke-interface {v4, v3}, Lcom/mediatek/ngin3d/presentation/VideoDisplay;->setTexture2D(Lcom/mediatek/j3m/Texture2D;)V

    .line 221
    invoke-virtual {p1}, Lcom/mediatek/ngin3d/Video;->getPresentation()Lcom/mediatek/ngin3d/presentation/VideoDisplay;

    move-result-object v4

    invoke-interface {v4, v2}, Lcom/mediatek/ngin3d/presentation/VideoDisplay;->setTexture2D(Lcom/mediatek/j3m/Texture2D;)V

    .line 223
    sget-object v4, Lcom/mediatek/ngin3d/Video;->PROP_VIDEO_SRC:Lcom/mediatek/ngin3d/Property;

    invoke-virtual {p0, v4}, Lcom/mediatek/ngin3d/Video;->getValue(Lcom/mediatek/ngin3d/Property;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mediatek/ngin3d/presentation/ImageSource;

    .line 224
    .local v0, "isa":Lcom/mediatek/ngin3d/presentation/ImageSource;
    sget-object v4, Lcom/mediatek/ngin3d/Video;->PROP_VIDEO_SRC:Lcom/mediatek/ngin3d/Property;

    invoke-virtual {p1, v4}, Lcom/mediatek/ngin3d/Video;->getValue(Lcom/mediatek/ngin3d/Property;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mediatek/ngin3d/presentation/ImageSource;

    .line 225
    .local v1, "isb":Lcom/mediatek/ngin3d/presentation/ImageSource;
    sget-object v4, Lcom/mediatek/ngin3d/Video;->PROP_VIDEO_SRC:Lcom/mediatek/ngin3d/Property;

    invoke-virtual {p0, v4, v1, v5}, Lcom/mediatek/ngin3d/Video;->setValue(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;Z)Z

    .line 226
    sget-object v4, Lcom/mediatek/ngin3d/Video;->PROP_VIDEO_SRC:Lcom/mediatek/ngin3d/Property;

    invoke-virtual {p1, v4, v0, v5}, Lcom/mediatek/ngin3d/Video;->setValue(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;Z)Z

    .line 227
    return-void
.end method


# virtual methods
.method public applyTransformMatrix(Z)V
    .locals 0
    .param p1, "apply"    # Z

    .prologue
    .line 439
    iput-boolean p1, p0, Lcom/mediatek/ngin3d/Video;->mApplyTransform:Z

    .line 440
    return-void
.end method

.method protected applyValue(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;)Z
    .locals 5
    .param p1, "property"    # Lcom/mediatek/ngin3d/Property;
    .param p2, "value"    # Ljava/lang/Object;

    .prologue
    const/4 v3, 0x0

    const/4 v2, 0x1

    .line 88
    invoke-super {p0, p1, p2}, Lcom/mediatek/ngin3d/Plane;->applyValue(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 139
    .end local p2    # "value":Ljava/lang/Object;
    :cond_0
    :goto_0
    return v2

    .line 92
    .restart local p2    # "value":Ljava/lang/Object;
    :cond_1
    sget-object v4, Lcom/mediatek/ngin3d/Video;->PROP_CLONE_SRC:Lcom/mediatek/ngin3d/Property;

    invoke-virtual {p1, v4}, Lcom/mediatek/ngin3d/Property;->sameInstance(Lcom/mediatek/ngin3d/Property;)Z

    move-result v4

    if-eqz v4, :cond_2

    move-object v0, p2

    .line 93
    check-cast v0, Lcom/mediatek/ngin3d/Video;

    .line 94
    .local v0, "src":Lcom/mediatek/ngin3d/Video;
    if-eqz v0, :cond_0

    .line 95
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/Video;->getPresentation()Lcom/mediatek/ngin3d/presentation/VideoDisplay;

    move-result-object v3

    invoke-direct {p0, v3, v0}, Lcom/mediatek/ngin3d/Video;->setVideoSourceFromOtherVideo(Lcom/mediatek/ngin3d/presentation/VideoDisplay;Lcom/mediatek/ngin3d/Video;)V

    goto :goto_0

    .line 98
    .end local v0    # "src":Lcom/mediatek/ngin3d/Video;
    :cond_2
    sget-object v4, Lcom/mediatek/ngin3d/Video;->PROP_VIDEO_SRC:Lcom/mediatek/ngin3d/Property;

    invoke-virtual {p1, v4}, Lcom/mediatek/ngin3d/Property;->sameInstance(Lcom/mediatek/ngin3d/Property;)Z

    move-result v4

    if-eqz v4, :cond_4

    move-object v0, p2

    .line 99
    check-cast v0, Lcom/mediatek/ngin3d/presentation/ImageSource;

    .line 100
    .local v0, "src":Lcom/mediatek/ngin3d/presentation/ImageSource;
    if-nez v0, :cond_3

    .line 101
    sget-object v4, Lcom/mediatek/ngin3d/Video;->PROP_CLONE_SRC:Lcom/mediatek/ngin3d/Property;

    invoke-virtual {p0, v4}, Lcom/mediatek/ngin3d/Video;->getValue(Lcom/mediatek/ngin3d/Property;)Ljava/lang/Object;

    move-result-object v4

    if-nez v4, :cond_0

    move v2, v3

    .line 102
    goto :goto_0

    .line 107
    :cond_3
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/Video;->getPresentation()Lcom/mediatek/ngin3d/presentation/VideoDisplay;

    move-result-object v3

    invoke-interface {v3, v0}, Lcom/mediatek/ngin3d/presentation/VideoDisplay;->setImageSource(Lcom/mediatek/ngin3d/presentation/ImageSource;)V

    .line 108
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/Video;->initializeVideoPlayer()V

    goto :goto_0

    .line 110
    .end local v0    # "src":Lcom/mediatek/ngin3d/presentation/ImageSource;
    :cond_4
    sget-object v4, Lcom/mediatek/ngin3d/Video;->PROP_PLAYING:Lcom/mediatek/ngin3d/Property;

    invoke-virtual {p1, v4}, Lcom/mediatek/ngin3d/Property;->sameInstance(Lcom/mediatek/ngin3d/Property;)Z

    move-result v4

    if-eqz v4, :cond_8

    .line 111
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/Video;->getVideoPlayer()Lcom/mediatek/ngin3d/VideoPlayer;

    move-result-object v1

    .line 114
    .local v1, "vp":Lcom/mediatek/ngin3d/VideoPlayer;
    if-nez v1, :cond_5

    .line 115
    sget-object v3, Lcom/mediatek/ngin3d/Video;->PROP_PLAYING:Lcom/mediatek/ngin3d/Property;

    invoke-virtual {p0, v3}, Lcom/mediatek/ngin3d/Video;->touchProperty(Lcom/mediatek/ngin3d/Property;)V

    goto :goto_0

    .line 118
    :cond_5
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/Video;->updateStreamingTexture()V

    .line 119
    check-cast p2, Ljava/lang/Boolean;

    .end local p2    # "value":Ljava/lang/Object;
    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    if-eqz v3, :cond_6

    .line 121
    sget-object v3, Lcom/mediatek/ngin3d/Video;->PROP_PLAYING:Lcom/mediatek/ngin3d/Property;

    invoke-virtual {p0, v3}, Lcom/mediatek/ngin3d/Video;->touchProperty(Lcom/mediatek/ngin3d/Property;)V

    .line 122
    invoke-virtual {v1}, Lcom/mediatek/ngin3d/VideoPlayer;->start()V

    .line 131
    :goto_1
    iget-boolean v3, p0, Lcom/mediatek/ngin3d/Video;->mApplyTransform:Z

    if-eqz v3, :cond_7

    iget-object v3, p0, Lcom/mediatek/ngin3d/Video;->mTransformMatrix:[F

    invoke-virtual {v1, v3}, Lcom/mediatek/ngin3d/VideoPlayer;->getTransformMatrix([F)Z

    move-result v3

    if-eqz v3, :cond_7

    .line 132
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/Video;->getPresentation()Lcom/mediatek/ngin3d/presentation/VideoDisplay;

    move-result-object v3

    iget-object v4, p0, Lcom/mediatek/ngin3d/Video;->mTransformMatrix:[F

    invoke-interface {v3, v4}, Lcom/mediatek/ngin3d/presentation/VideoDisplay;->setTextureTransform([F)V

    goto :goto_0

    .line 124
    :cond_6
    invoke-virtual {v1}, Lcom/mediatek/ngin3d/VideoPlayer;->pause()V

    goto :goto_1

    .line 134
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/Video;->getPresentation()Lcom/mediatek/ngin3d/presentation/VideoDisplay;

    move-result-object v3

    iget-object v4, p0, Lcom/mediatek/ngin3d/Video;->mYFlipMatrix:[F

    invoke-interface {v3, v4}, Lcom/mediatek/ngin3d/presentation/VideoDisplay;->setTextureTransform([F)V

    goto/16 :goto_0

    .end local v1    # "vp":Lcom/mediatek/ngin3d/VideoPlayer;
    .restart local p2    # "value":Ljava/lang/Object;
    :cond_8
    move v2, v3

    .line 139
    goto/16 :goto_0
.end method

.method protected bridge synthetic createPresentation(Lcom/mediatek/ngin3d/presentation/PresentationEngine;)Lcom/mediatek/ngin3d/presentation/ImageDisplay;
    .locals 1

    .prologue
    .line 1
    invoke-virtual {p0, p1}, Lcom/mediatek/ngin3d/Video;->createPresentation(Lcom/mediatek/ngin3d/presentation/PresentationEngine;)Lcom/mediatek/ngin3d/presentation/VideoDisplay;

    move-result-object v0

    return-object v0
.end method

.method protected createPresentation(Lcom/mediatek/ngin3d/presentation/PresentationEngine;)Lcom/mediatek/ngin3d/presentation/VideoDisplay;
    .locals 2
    .param p1, "engine"    # Lcom/mediatek/ngin3d/presentation/PresentationEngine;

    .prologue
    .line 167
    iget-boolean v1, p0, Lcom/mediatek/ngin3d/Video;->mIsYUp:Z

    invoke-interface {p1, v1}, Lcom/mediatek/ngin3d/presentation/PresentationEngine;->createVideoDisplay(Z)Lcom/mediatek/ngin3d/presentation/VideoDisplay;

    move-result-object v0

    .line 168
    .local v0, "videoDisplay":Lcom/mediatek/ngin3d/presentation/VideoDisplay;
    iget-object v1, p0, Lcom/mediatek/ngin3d/Video;->mRenderLayerForAttachment:Lcom/mediatek/ngin3d/presentation/RenderLayer;

    if-eqz v1, :cond_0

    .line 169
    iget-object v1, p0, Lcom/mediatek/ngin3d/Video;->mRenderLayerForAttachment:Lcom/mediatek/ngin3d/presentation/RenderLayer;

    invoke-interface {v1, v0}, Lcom/mediatek/ngin3d/presentation/RenderLayer;->setRenderTarget(Lcom/mediatek/ngin3d/presentation/ImageDisplay;)V

    .line 170
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/mediatek/ngin3d/Video;->mRenderLayerForAttachment:Lcom/mediatek/ngin3d/presentation/RenderLayer;

    .line 172
    :cond_0
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v1

    iput-object v1, p0, Lcom/mediatek/ngin3d/Video;->mVideoExecutorService:Ljava/util/concurrent/ExecutorService;

    .line 173
    return-object v0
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

.method public bridge synthetic getPresentation()Lcom/mediatek/ngin3d/presentation/ImageDisplay;
    .locals 1

    .prologue
    .line 1
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/Video;->getPresentation()Lcom/mediatek/ngin3d/presentation/VideoDisplay;

    move-result-object v0

    return-object v0
.end method

.method public getPresentation()Lcom/mediatek/ngin3d/presentation/VideoDisplay;
    .locals 1

    .prologue
    .line 427
    iget-object v0, p0, Lcom/mediatek/ngin3d/Video;->mPresentation:Lcom/mediatek/ngin3d/presentation/Presentation;

    check-cast v0, Lcom/mediatek/ngin3d/presentation/VideoDisplay;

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

.method public getVideoPlayer()Lcom/mediatek/ngin3d/VideoPlayer;
    .locals 2

    .prologue
    .line 322
    sget-object v1, Lcom/mediatek/ngin3d/Video;->PROP_VIDEO_SRC:Lcom/mediatek/ngin3d/Property;

    invoke-virtual {p0, v1}, Lcom/mediatek/ngin3d/Video;->getValue(Lcom/mediatek/ngin3d/Property;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mediatek/ngin3d/presentation/ImageSource;

    .line 323
    .local v0, "src":Lcom/mediatek/ngin3d/presentation/ImageSource;
    if-eqz v0, :cond_0

    .line 324
    iget-object v1, v0, Lcom/mediatek/ngin3d/presentation/ImageSource;->srcInfo:Ljava/lang/Object;

    check-cast v1, Lcom/mediatek/ngin3d/VideoPlayer;

    .line 326
    :goto_0
    return-object v1

    :cond_0
    const/4 v1, 0x0

    goto :goto_0
.end method

.method public initializeVideoPlayer()V
    .locals 3

    .prologue
    .line 348
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/Video;->getVideoPlayer()Lcom/mediatek/ngin3d/VideoPlayer;

    move-result-object v0

    .line 349
    .local v0, "vp":Lcom/mediatek/ngin3d/VideoPlayer;
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/mediatek/ngin3d/VideoPlayer;->isInitialized()Z

    move-result v1

    if-nez v1, :cond_0

    .line 350
    iget-object v1, p0, Lcom/mediatek/ngin3d/Video;->mVideoExecutorService:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lcom/mediatek/ngin3d/Video$VideoPlayerInitializer;

    invoke-direct {v2, p0, v0}, Lcom/mediatek/ngin3d/Video$VideoPlayerInitializer;-><init>(Lcom/mediatek/ngin3d/Video;Lcom/mediatek/ngin3d/VideoPlayer;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    .line 352
    :cond_0
    return-void
.end method

.method public isDirty()Z
    .locals 2

    .prologue
    .line 404
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/Video;->getVideoPlayer()Lcom/mediatek/ngin3d/VideoPlayer;

    move-result-object v0

    .line 405
    .local v0, "vp":Lcom/mediatek/ngin3d/VideoPlayer;
    invoke-super {p0}, Lcom/mediatek/ngin3d/Plane;->isDirty()Z

    move-result v1

    if-nez v1, :cond_1

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/mediatek/ngin3d/VideoPlayer;->isPlaying()Z

    move-result v1

    if-nez v1, :cond_1

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1

    :cond_1
    const/4 v1, 0x1

    goto :goto_0
.end method

.method public isPlaying()Z
    .locals 2

    .prologue
    .line 414
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/Video;->getVideoPlayer()Lcom/mediatek/ngin3d/VideoPlayer;

    move-result-object v0

    .line 415
    .local v0, "vp":Lcom/mediatek/ngin3d/VideoPlayer;
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/mediatek/ngin3d/VideoPlayer;->isPlaying()Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    :goto_0
    return v1

    :cond_0
    const/4 v1, 0x0

    goto :goto_0
.end method

.method public pause()V
    .locals 2

    .prologue
    .line 365
    sget-object v0, Lcom/mediatek/ngin3d/Video;->PROP_PLAYING:Lcom/mediatek/ngin3d/Property;

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/mediatek/ngin3d/Video;->setValue(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;)Z

    .line 366
    return-void
.end method

.method public play()V
    .locals 2

    .prologue
    .line 358
    sget-object v0, Lcom/mediatek/ngin3d/Video;->PROP_PLAYING:Lcom/mediatek/ngin3d/Property;

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/mediatek/ngin3d/Video;->setValue(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;)Z

    .line 359
    return-void
.end method

.method public setLooping(Ljava/lang/Boolean;)Lcom/mediatek/ngin3d/Video;
    .locals 2
    .param p1, "looping"    # Ljava/lang/Boolean;

    .prologue
    .line 375
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/Video;->getVideoPlayer()Lcom/mediatek/ngin3d/VideoPlayer;

    move-result-object v0

    .line 376
    .local v0, "vp":Lcom/mediatek/ngin3d/VideoPlayer;
    if-eqz v0, :cond_0

    .line 377
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/mediatek/ngin3d/VideoPlayer;->setLooping(Z)Z

    .line 379
    :cond_0
    return-object p0
.end method

.method protected setVideoFromUri(Landroid/content/Context;Landroid/net/Uri;II)V
    .locals 5
    .param p1, "ctx"    # Landroid/content/Context;
    .param p2, "uri"    # Landroid/net/Uri;
    .param p3, "width"    # I
    .param p4, "height"    # I

    .prologue
    .line 262
    new-instance v0, Lcom/mediatek/ngin3d/Dimension;

    int-to-float v1, p3

    int-to-float v2, p4

    invoke-direct {v0, v1, v2}, Lcom/mediatek/ngin3d/Dimension;-><init>(FF)V

    .line 263
    .local v0, "dim":Lcom/mediatek/ngin3d/Dimension;
    sget-object v1, Lcom/mediatek/ngin3d/Video;->PROP_SIZE:Lcom/mediatek/ngin3d/Property;

    invoke-virtual {p0, v1, v0}, Lcom/mediatek/ngin3d/Video;->setValue(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;)Z

    .line 264
    sget-object v1, Lcom/mediatek/ngin3d/Video;->PROP_VIDEO_SRC:Lcom/mediatek/ngin3d/Property;

    new-instance v2, Lcom/mediatek/ngin3d/presentation/ImageSource;

    const/4 v3, 0x5

    new-instance v4, Lcom/mediatek/ngin3d/VideoPlayer;

    invoke-direct {v4, p1, p2}, Lcom/mediatek/ngin3d/VideoPlayer;-><init>(Landroid/content/Context;Landroid/net/Uri;)V

    invoke-direct {v2, v3, v4}, Lcom/mediatek/ngin3d/presentation/ImageSource;-><init>(ILjava/lang/Object;)V

    invoke-virtual {p0, v1, v2}, Lcom/mediatek/ngin3d/Video;->setValue(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;)Z

    .line 265
    sget-object v1, Lcom/mediatek/ngin3d/Video;->PROP_VISIBLE:Lcom/mediatek/ngin3d/Property;

    const/4 v2, 0x0

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-virtual {p0, v1, v2}, Lcom/mediatek/ngin3d/Video;->setValue(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;)Z

    .line 266
    return-void
.end method

.method public setVolume(FF)Lcom/mediatek/ngin3d/Video;
    .locals 1
    .param p1, "leftVolume"    # F
    .param p2, "rightVolume"    # F

    .prologue
    .line 390
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/Video;->getVideoPlayer()Lcom/mediatek/ngin3d/VideoPlayer;

    move-result-object v0

    .line 391
    .local v0, "vp":Lcom/mediatek/ngin3d/VideoPlayer;
    if-eqz v0, :cond_0

    .line 392
    invoke-virtual {v0, p1, p2}, Lcom/mediatek/ngin3d/VideoPlayer;->setVolume(FF)V

    .line 394
    :cond_0
    return-object p0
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

.method public unrealize()V
    .locals 3

    .prologue
    .line 335
    invoke-super {p0}, Lcom/mediatek/ngin3d/Plane;->unrealize()V

    .line 336
    iget-object v0, p0, Lcom/mediatek/ngin3d/Video;->mVideoExecutorService:Ljava/util/concurrent/ExecutorService;

    if-eqz v0, :cond_0

    .line 337
    iget-object v0, p0, Lcom/mediatek/ngin3d/Video;->mVideoExecutorService:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/mediatek/ngin3d/Video$VideoPlayerUninitializer;

    invoke-virtual {p0}, Lcom/mediatek/ngin3d/Video;->getVideoPlayer()Lcom/mediatek/ngin3d/VideoPlayer;

    move-result-object v2

    invoke-direct {v1, p0, v2}, Lcom/mediatek/ngin3d/Video$VideoPlayerUninitializer;-><init>(Lcom/mediatek/ngin3d/Video;Lcom/mediatek/ngin3d/VideoPlayer;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    .line 338
    iget-object v0, p0, Lcom/mediatek/ngin3d/Video;->mVideoExecutorService:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdown()V

    .line 339
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/ngin3d/Video;->mVideoExecutorService:Ljava/util/concurrent/ExecutorService;

    .line 342
    :cond_0
    return-void
.end method

.method protected updateStreamingTexture()V
    .locals 3

    .prologue
    .line 269
    sget-object v2, Lcom/mediatek/ngin3d/Video;->PROP_VIDEO_SRC:Lcom/mediatek/ngin3d/Property;

    invoke-virtual {p0, v2}, Lcom/mediatek/ngin3d/Video;->getValue(Lcom/mediatek/ngin3d/Property;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mediatek/ngin3d/presentation/ImageSource;

    .line 270
    .local v1, "src":Lcom/mediatek/ngin3d/presentation/ImageSource;
    iget-object v2, v1, Lcom/mediatek/ngin3d/presentation/ImageSource;->srcInfo:Ljava/lang/Object;

    check-cast v2, Lcom/mediatek/ngin3d/VideoPlayer;

    invoke-virtual {v2}, Lcom/mediatek/ngin3d/VideoPlayer;->applyUpdate()Z

    move-result v0

    .line 271
    .local v0, "isFirstUpdate":Z
    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/mediatek/ngin3d/Video;->getVisible()Z

    move-result v2

    if-nez v2, :cond_0

    .line 272
    const/4 v2, 0x1

    invoke-virtual {p0, v2}, Lcom/mediatek/ngin3d/Video;->setVisible(Z)V

    .line 274
    :cond_0
    return-void
.end method
