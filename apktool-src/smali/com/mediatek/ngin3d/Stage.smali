.class public Lcom/mediatek/ngin3d/Stage;
.super Lcom/mediatek/ngin3d/Container;
.source "Stage.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/ngin3d/Stage$Camera;,
        Lcom/mediatek/ngin3d/Stage$ProjectionConfig;,
        Lcom/mediatek/ngin3d/Stage$Stereo3D;
    }
.end annotation


# static fields
.field private static final ATTACHED_PROP_ADD_LAYER:Lcom/mediatek/ngin3d/Property;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mediatek/ngin3d/Property",
            "<",
            "Lcom/mediatek/ngin3d/Stage;",
            ">;"
        }
    .end annotation
.end field

.field public static final ORTHOGRAPHIC:I = 0x0

.field public static final PERSPECTIVE:I = 0x1

.field private static final PM_MAX_LEGAL:I = 0x3

.field static final PROP_ASSET_PATHS:Lcom/mediatek/ngin3d/Property;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mediatek/ngin3d/Property",
            "<",
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field static final PROP_BACKGROUND_COLOR:Lcom/mediatek/ngin3d/Property;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mediatek/ngin3d/Property",
            "<",
            "Lcom/mediatek/ngin3d/Color;",
            ">;"
        }
    .end annotation
.end field

.field static final PROP_CAMERA:Lcom/mediatek/ngin3d/Property;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mediatek/ngin3d/Property",
            "<",
            "Lcom/mediatek/ngin3d/Stage$Camera;",
            ">;"
        }
    .end annotation
.end field

.field static final PROP_CAMERA_FOV:Lcom/mediatek/ngin3d/Property;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mediatek/ngin3d/Property",
            "<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field static final PROP_CAMERA_WIDTH:Lcom/mediatek/ngin3d/Property;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mediatek/ngin3d/Property",
            "<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field static final PROP_DEBUG_CAMERA:Lcom/mediatek/ngin3d/Property;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mediatek/ngin3d/Property",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field static final PROP_FOG_COLOR:Lcom/mediatek/ngin3d/Property;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mediatek/ngin3d/Property",
            "<",
            "Lcom/mediatek/ngin3d/Color;",
            ">;"
        }
    .end annotation
.end field

.field static final PROP_FOG_DENSITY:Lcom/mediatek/ngin3d/Property;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mediatek/ngin3d/Property",
            "<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field static final PROP_MAX_FPS:Lcom/mediatek/ngin3d/Property;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mediatek/ngin3d/Property",
            "<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field static final PROP_PROJECTION:Lcom/mediatek/ngin3d/Property;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mediatek/ngin3d/Property",
            "<",
            "Lcom/mediatek/ngin3d/Stage$ProjectionConfig;",
            ">;"
        }
    .end annotation
.end field

.field static final PROP_STEREO3D:Lcom/mediatek/ngin3d/Property;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mediatek/ngin3d/Property",
            "<",
            "Lcom/mediatek/ngin3d/Stage$Stereo3D;",
            ">;"
        }
    .end annotation
.end field

.field private static final THREAD_LOCAL_STAGE:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal",
            "<",
            "Lcom/mediatek/ngin3d/Stage;",
            ">;"
        }
    .end annotation
.end field

.field public static final UI_PERSPECTIVE:I = 0x2

.field public static final UI_PERSPECTIVE_LHC:I = 0x2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field


# instance fields
.field private mPresentationEngine:Lcom/mediatek/ngin3d/presentation/PresentationEngine;

.field private final mUiHandler:Lcom/mediatek/ngin3d/UiHandler;


# direct methods
.method static constructor <clinit>()V
    .locals 10

    .prologue
    const/4 v9, 0x0

    const/4 v8, 0x0

    const/4 v7, 0x0

    .line 63
    new-instance v0, Ljava/lang/ThreadLocal;

    invoke-direct {v0}, Ljava/lang/ThreadLocal;-><init>()V

    sput-object v0, Lcom/mediatek/ngin3d/Stage;->THREAD_LOCAL_STAGE:Ljava/lang/ThreadLocal;

    .line 96
    new-instance v0, Lcom/mediatek/ngin3d/Property;

    const-string v1, "layer"

    new-array v2, v7, [Lcom/mediatek/ngin3d/Property;

    invoke-direct {v0, v1, v9, v2}, Lcom/mediatek/ngin3d/Property;-><init>(Ljava/lang/String;Ljava/lang/Object;[Lcom/mediatek/ngin3d/Property;)V

    .line 95
    sput-object v0, Lcom/mediatek/ngin3d/Stage;->ATTACHED_PROP_ADD_LAYER:Lcom/mediatek/ngin3d/Property;

    .line 417
    new-instance v0, Lcom/mediatek/ngin3d/Property;

    .line 418
    const-string v1, "asset_paths"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "//sdcard/ngin3d/assets"

    aput-object v3, v2, v7

    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    .line 417
    new-array v3, v7, [Lcom/mediatek/ngin3d/Property;

    invoke-direct {v0, v1, v2, v3}, Lcom/mediatek/ngin3d/Property;-><init>(Ljava/lang/String;Ljava/lang/Object;[Lcom/mediatek/ngin3d/Property;)V

    sput-object v0, Lcom/mediatek/ngin3d/Stage;->PROP_ASSET_PATHS:Lcom/mediatek/ngin3d/Property;

    .line 428
    new-instance v0, Lcom/mediatek/ngin3d/Property;

    .line 429
    const-string v1, "projection"

    new-instance v2, Lcom/mediatek/ngin3d/Stage$ProjectionConfig;

    const/4 v3, 0x2

    const/high16 v4, 0x40000000    # 2.0f

    const v5, 0x453b8000    # 3000.0f

    const v6, -0x3b752000    # -1111.0f

    invoke-direct {v2, v3, v4, v5, v6}, Lcom/mediatek/ngin3d/Stage$ProjectionConfig;-><init>(IFFF)V

    .line 428
    new-array v3, v7, [Lcom/mediatek/ngin3d/Property;

    invoke-direct {v0, v1, v2, v3}, Lcom/mediatek/ngin3d/Property;-><init>(Ljava/lang/String;Ljava/lang/Object;[Lcom/mediatek/ngin3d/Property;)V

    sput-object v0, Lcom/mediatek/ngin3d/Stage;->PROP_PROJECTION:Lcom/mediatek/ngin3d/Property;

    .line 433
    new-instance v0, Lcom/mediatek/ngin3d/Property;

    .line 434
    const-string v1, "active_camera"

    .line 433
    new-array v2, v7, [Lcom/mediatek/ngin3d/Property;

    invoke-direct {v0, v1, v9, v2}, Lcom/mediatek/ngin3d/Property;-><init>(Ljava/lang/String;Ljava/lang/Object;[Lcom/mediatek/ngin3d/Property;)V

    sput-object v0, Lcom/mediatek/ngin3d/Stage;->PROP_DEBUG_CAMERA:Lcom/mediatek/ngin3d/Property;

    .line 438
    new-instance v0, Lcom/mediatek/ngin3d/Property;

    .line 439
    const-string v1, "camera"

    new-instance v2, Lcom/mediatek/ngin3d/Stage$Camera;

    new-instance v3, Lcom/mediatek/ngin3d/Point;

    invoke-direct {v3, v8, v8, v8}, Lcom/mediatek/ngin3d/Point;-><init>(FFF)V

    new-instance v4, Lcom/mediatek/ngin3d/Point;

    const/high16 v5, -0x40800000    # -1.0f

    invoke-direct {v4, v8, v8, v5}, Lcom/mediatek/ngin3d/Point;-><init>(FFF)V

    invoke-direct {v2, v3, v4}, Lcom/mediatek/ngin3d/Stage$Camera;-><init>(Lcom/mediatek/ngin3d/Point;Lcom/mediatek/ngin3d/Point;)V

    .line 438
    new-array v3, v7, [Lcom/mediatek/ngin3d/Property;

    invoke-direct {v0, v1, v2, v3}, Lcom/mediatek/ngin3d/Property;-><init>(Ljava/lang/String;Ljava/lang/Object;[Lcom/mediatek/ngin3d/Property;)V

    sput-object v0, Lcom/mediatek/ngin3d/Stage;->PROP_CAMERA:Lcom/mediatek/ngin3d/Property;

    .line 443
    new-instance v0, Lcom/mediatek/ngin3d/Property;

    .line 444
    const-string v1, "camera_fov"

    .line 443
    new-array v2, v7, [Lcom/mediatek/ngin3d/Property;

    invoke-direct {v0, v1, v9, v2}, Lcom/mediatek/ngin3d/Property;-><init>(Ljava/lang/String;Ljava/lang/Object;[Lcom/mediatek/ngin3d/Property;)V

    sput-object v0, Lcom/mediatek/ngin3d/Stage;->PROP_CAMERA_FOV:Lcom/mediatek/ngin3d/Property;

    .line 448
    new-instance v0, Lcom/mediatek/ngin3d/Property;

    .line 449
    const-string v1, "camera_width"

    .line 448
    new-array v2, v7, [Lcom/mediatek/ngin3d/Property;

    invoke-direct {v0, v1, v9, v2}, Lcom/mediatek/ngin3d/Property;-><init>(Ljava/lang/String;Ljava/lang/Object;[Lcom/mediatek/ngin3d/Property;)V

    sput-object v0, Lcom/mediatek/ngin3d/Stage;->PROP_CAMERA_WIDTH:Lcom/mediatek/ngin3d/Property;

    .line 453
    new-instance v0, Lcom/mediatek/ngin3d/Property;

    .line 454
    const-string v1, "background_color"

    sget-object v2, Lcom/mediatek/ngin3d/Color;->BLACK:Lcom/mediatek/ngin3d/Color;

    .line 453
    new-array v3, v7, [Lcom/mediatek/ngin3d/Property;

    invoke-direct {v0, v1, v2, v3}, Lcom/mediatek/ngin3d/Property;-><init>(Ljava/lang/String;Ljava/lang/Object;[Lcom/mediatek/ngin3d/Property;)V

    sput-object v0, Lcom/mediatek/ngin3d/Stage;->PROP_BACKGROUND_COLOR:Lcom/mediatek/ngin3d/Property;

    .line 458
    new-instance v0, Lcom/mediatek/ngin3d/Property;

    .line 459
    const-string v1, "fog_density"

    invoke-static {v8}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    .line 458
    new-array v3, v7, [Lcom/mediatek/ngin3d/Property;

    invoke-direct {v0, v1, v2, v3}, Lcom/mediatek/ngin3d/Property;-><init>(Ljava/lang/String;Ljava/lang/Object;[Lcom/mediatek/ngin3d/Property;)V

    sput-object v0, Lcom/mediatek/ngin3d/Stage;->PROP_FOG_DENSITY:Lcom/mediatek/ngin3d/Property;

    .line 463
    new-instance v0, Lcom/mediatek/ngin3d/Property;

    .line 464
    const-string v1, "fog_color"

    sget-object v2, Lcom/mediatek/ngin3d/Color;->BLACK:Lcom/mediatek/ngin3d/Color;

    .line 463
    new-array v3, v7, [Lcom/mediatek/ngin3d/Property;

    invoke-direct {v0, v1, v2, v3}, Lcom/mediatek/ngin3d/Property;-><init>(Ljava/lang/String;Ljava/lang/Object;[Lcom/mediatek/ngin3d/Property;)V

    sput-object v0, Lcom/mediatek/ngin3d/Stage;->PROP_FOG_COLOR:Lcom/mediatek/ngin3d/Property;

    .line 468
    new-instance v0, Lcom/mediatek/ngin3d/Property;

    .line 469
    const-string v1, "max_fps"

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 468
    new-array v3, v7, [Lcom/mediatek/ngin3d/Property;

    invoke-direct {v0, v1, v2, v3}, Lcom/mediatek/ngin3d/Property;-><init>(Ljava/lang/String;Ljava/lang/Object;[Lcom/mediatek/ngin3d/Property;)V

    sput-object v0, Lcom/mediatek/ngin3d/Stage;->PROP_MAX_FPS:Lcom/mediatek/ngin3d/Property;

    .line 473
    new-instance v0, Lcom/mediatek/ngin3d/Property;

    .line 474
    const-string v1, "stereo3d"

    .line 473
    new-array v2, v7, [Lcom/mediatek/ngin3d/Property;

    invoke-direct {v0, v1, v9, v2}, Lcom/mediatek/ngin3d/Property;-><init>(Ljava/lang/String;Ljava/lang/Object;[Lcom/mediatek/ngin3d/Property;)V

    sput-object v0, Lcom/mediatek/ngin3d/Stage;->PROP_STEREO3D:Lcom/mediatek/ngin3d/Property;

    .line 60
    return-void
.end method

.method public constructor <init>()V
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .prologue
    .line 106
    new-instance v0, Lcom/mediatek/ngin3d/Stage$1;

    invoke-direct {v0}, Lcom/mediatek/ngin3d/Stage$1;-><init>()V

    invoke-direct {p0, v0}, Lcom/mediatek/ngin3d/Stage;-><init>(Lcom/mediatek/ngin3d/UiHandler;)V

    .line 111
    return-void
.end method

.method public constructor <init>(Lcom/mediatek/ngin3d/UiHandler;)V
    .locals 0
    .param p1, "uiHandler"    # Lcom/mediatek/ngin3d/UiHandler;

    .prologue
    .line 119
    invoke-direct {p0}, Lcom/mediatek/ngin3d/Container;-><init>()V

    .line 120
    iput-object p1, p0, Lcom/mediatek/ngin3d/Stage;->mUiHandler:Lcom/mediatek/ngin3d/UiHandler;

    .line 121
    return-void
.end method

.method private getProjectionConfig()Lcom/mediatek/ngin3d/Stage$ProjectionConfig;
    .locals 1

    .prologue
    .line 634
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/Stage;->getProjection()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mediatek/ngin3d/Stage$ProjectionConfig;

    return-object v0
.end method

.method public static getUiHandler()Lcom/mediatek/ngin3d/UiHandler;
    .locals 2

    .prologue
    .line 174
    sget-object v1, Lcom/mediatek/ngin3d/Stage;->THREAD_LOCAL_STAGE:Ljava/lang/ThreadLocal;

    invoke-virtual {v1}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mediatek/ngin3d/Stage;

    .line 175
    .local v0, "stage":Lcom/mediatek/ngin3d/Stage;
    if-nez v0, :cond_0

    .line 176
    const/4 v1, 0x0

    .line 178
    :goto_0
    return-object v1

    :cond_0
    iget-object v1, v0, Lcom/mediatek/ngin3d/Stage;->mUiHandler:Lcom/mediatek/ngin3d/UiHandler;

    goto :goto_0
.end method


# virtual methods
.method public addAssetPath(Ljava/lang/String;)V
    .locals 2
    .param p1, "path"    # Ljava/lang/String;

    .prologue
    .line 574
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/Stage;->getAssetPaths()Ljava/util/List;

    move-result-object v0

    .line 575
    .local v0, "paths":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 576
    sget-object v1, Lcom/mediatek/ngin3d/Stage;->PROP_ASSET_PATHS:Lcom/mediatek/ngin3d/Property;

    invoke-virtual {p0, v1, v0}, Lcom/mediatek/ngin3d/Stage;->setValueInTransaction(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;)Z

    .line 577
    return-void
.end method

.method public addTextureAtlas(Landroid/content/res/Resources;II)V
    .locals 1
    .param p1, "res"    # Landroid/content/res/Resources;
    .param p2, "imageId"    # I
    .param p3, "scriptId"    # I

    .prologue
    .line 857
    invoke-static {}, Lcom/mediatek/ngin3d/TextureAtlas;->getDefault()Lcom/mediatek/ngin3d/TextureAtlas;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lcom/mediatek/ngin3d/TextureAtlas;->add(Landroid/content/res/Resources;II)V

    .line 858
    return-void
.end method

.method public addTextureAtlas(Landroid/content/res/Resources;Ljava/lang/String;I)V
    .locals 1
    .param p1, "res"    # Landroid/content/res/Resources;
    .param p2, "asset"    # Ljava/lang/String;
    .param p3, "scriptId"    # I

    .prologue
    .line 868
    invoke-static {}, Lcom/mediatek/ngin3d/TextureAtlas;->getDefault()Lcom/mediatek/ngin3d/TextureAtlas;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lcom/mediatek/ngin3d/TextureAtlas;->add(Landroid/content/res/Resources;Ljava/lang/String;I)V

    .line 869
    return-void
.end method

.method public applyChanges(Lcom/mediatek/ngin3d/presentation/PresentationEngine;)V
    .locals 0
    .param p1, "presentationEngine"    # Lcom/mediatek/ngin3d/presentation/PresentationEngine;

    .prologue
    .line 133
    invoke-super {p0, p1}, Lcom/mediatek/ngin3d/Container;->realize(Lcom/mediatek/ngin3d/presentation/PresentationEngine;)V

    .line 134
    return-void
.end method

.method protected applyValue(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;)Z
    .locals 13
    .param p1, "property"    # Lcom/mediatek/ngin3d/Property;
    .param p2, "value"    # Ljava/lang/Object;

    .prologue
    .line 486
    invoke-super {p0, p1, p2}, Lcom/mediatek/ngin3d/Container;->applyValue(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_0

    .line 487
    const/4 v9, 0x1

    .line 558
    .end local p2    # "value":Ljava/lang/Object;
    :goto_0
    return v9

    .line 490
    .restart local p2    # "value":Ljava/lang/Object;
    :cond_0
    sget-object v9, Lcom/mediatek/ngin3d/Stage;->PROP_ASSET_PATHS:Lcom/mediatek/ngin3d/Property;

    invoke-virtual {p1, v9}, Lcom/mediatek/ngin3d/Property;->sameInstance(Lcom/mediatek/ngin3d/Property;)Z

    move-result v9

    if-eqz v9, :cond_3

    .line 491
    if-eqz p2, :cond_1

    move-object v6, p2

    .line 492
    check-cast v6, Ljava/util/List;

    .line 494
    .local v6, "paths":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_1
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-nez v10, :cond_2

    .line 498
    .end local v6    # "paths":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :cond_1
    const/4 v9, 0x1

    goto :goto_0

    .line 494
    .restart local v6    # "paths":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :cond_2
    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 495
    .local v5, "path":Ljava/lang/String;
    iget-object v10, p0, Lcom/mediatek/ngin3d/Stage;->mPresentationEngine:Lcom/mediatek/ngin3d/presentation/PresentationEngine;

    invoke-interface {v10, v5}, Lcom/mediatek/ngin3d/presentation/PresentationEngine;->addAssetPath(Ljava/lang/String;)V

    goto :goto_1

    .line 499
    .end local v5    # "path":Ljava/lang/String;
    .end local v6    # "paths":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :cond_3
    sget-object v9, Lcom/mediatek/ngin3d/Stage;->PROP_DEBUG_CAMERA:Lcom/mediatek/ngin3d/Property;

    invoke-virtual {p1, v9}, Lcom/mediatek/ngin3d/Property;->sameInstance(Lcom/mediatek/ngin3d/Property;)Z

    move-result v9

    if-eqz v9, :cond_5

    .line 500
    if-eqz p2, :cond_4

    move-object v3, p2

    .line 501
    check-cast v3, Ljava/lang/String;

    .line 502
    .local v3, "name":Ljava/lang/String;
    iget-object v9, p0, Lcom/mediatek/ngin3d/Stage;->mPresentationEngine:Lcom/mediatek/ngin3d/presentation/PresentationEngine;

    invoke-interface {v9, v3}, Lcom/mediatek/ngin3d/presentation/PresentationEngine;->setDebugCamera(Ljava/lang/String;)V

    .line 504
    .end local v3    # "name":Ljava/lang/String;
    :cond_4
    const/4 v9, 0x1

    goto :goto_0

    .line 505
    :cond_5
    sget-object v9, Lcom/mediatek/ngin3d/Stage;->PROP_CAMERA:Lcom/mediatek/ngin3d/Property;

    invoke-virtual {p1, v9}, Lcom/mediatek/ngin3d/Property;->sameInstance(Lcom/mediatek/ngin3d/Property;)Z

    move-result v9

    if-eqz v9, :cond_7

    .line 506
    if-eqz p2, :cond_6

    move-object v0, p2

    .line 507
    check-cast v0, Lcom/mediatek/ngin3d/Stage$Camera;

    .line 508
    .local v0, "camera":Lcom/mediatek/ngin3d/Stage$Camera;
    iget-object v9, p0, Lcom/mediatek/ngin3d/Stage;->mPresentationEngine:Lcom/mediatek/ngin3d/presentation/PresentationEngine;

    iget-object v10, v0, Lcom/mediatek/ngin3d/Stage$Camera;->position:Lcom/mediatek/ngin3d/Point;

    iget-object v11, v0, Lcom/mediatek/ngin3d/Stage$Camera;->lookAt:Lcom/mediatek/ngin3d/Point;

    invoke-interface {v9, v10, v11}, Lcom/mediatek/ngin3d/presentation/PresentationEngine;->setCamera(Lcom/mediatek/ngin3d/Point;Lcom/mediatek/ngin3d/Point;)V

    .line 510
    .end local v0    # "camera":Lcom/mediatek/ngin3d/Stage$Camera;
    :cond_6
    const/4 v9, 0x1

    goto :goto_0

    .line 511
    :cond_7
    sget-object v9, Lcom/mediatek/ngin3d/Stage;->PROP_CAMERA_FOV:Lcom/mediatek/ngin3d/Property;

    invoke-virtual {p1, v9}, Lcom/mediatek/ngin3d/Property;->sameInstance(Lcom/mediatek/ngin3d/Property;)Z

    move-result v9

    if-eqz v9, :cond_9

    .line 512
    if-eqz p2, :cond_8

    move-object v1, p2

    .line 513
    check-cast v1, Ljava/lang/Float;

    .line 514
    .local v1, "fov":Ljava/lang/Float;
    iget-object v9, p0, Lcom/mediatek/ngin3d/Stage;->mPresentationEngine:Lcom/mediatek/ngin3d/presentation/PresentationEngine;

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v10

    invoke-interface {v9, v10}, Lcom/mediatek/ngin3d/presentation/PresentationEngine;->setCameraFov(F)V

    .line 516
    .end local v1    # "fov":Ljava/lang/Float;
    :cond_8
    const/4 v9, 0x1

    goto :goto_0

    .line 517
    :cond_9
    sget-object v9, Lcom/mediatek/ngin3d/Stage;->PROP_CAMERA_WIDTH:Lcom/mediatek/ngin3d/Property;

    invoke-virtual {p1, v9}, Lcom/mediatek/ngin3d/Property;->sameInstance(Lcom/mediatek/ngin3d/Property;)Z

    move-result v9

    if-eqz v9, :cond_b

    .line 518
    if-eqz p2, :cond_a

    move-object v8, p2

    .line 519
    check-cast v8, Ljava/lang/Float;

    .line 520
    .local v8, "width":Ljava/lang/Float;
    iget-object v9, p0, Lcom/mediatek/ngin3d/Stage;->mPresentationEngine:Lcom/mediatek/ngin3d/presentation/PresentationEngine;

    invoke-virtual {v8}, Ljava/lang/Float;->floatValue()F

    move-result v10

    invoke-interface {v9, v10}, Lcom/mediatek/ngin3d/presentation/PresentationEngine;->setCameraWidth(F)V

    .line 522
    .end local v8    # "width":Ljava/lang/Float;
    :cond_a
    const/4 v9, 0x1

    goto/16 :goto_0

    .line 523
    :cond_b
    sget-object v9, Lcom/mediatek/ngin3d/Stage;->PROP_PROJECTION:Lcom/mediatek/ngin3d/Property;

    invoke-virtual {p1, v9}, Lcom/mediatek/ngin3d/Property;->sameInstance(Lcom/mediatek/ngin3d/Property;)Z

    move-result v9

    if-eqz v9, :cond_e

    .line 524
    if-eqz p2, :cond_d

    move-object v4, p2

    .line 525
    check-cast v4, Lcom/mediatek/ngin3d/Stage$ProjectionConfig;

    .line 526
    .local v4, "p":Lcom/mediatek/ngin3d/Stage$ProjectionConfig;
    iget-object v9, p0, Lcom/mediatek/ngin3d/Stage;->mPresentationEngine:Lcom/mediatek/ngin3d/presentation/PresentationEngine;

    iget v10, v4, Lcom/mediatek/ngin3d/Stage$ProjectionConfig;->zNear:F

    iget v11, v4, Lcom/mediatek/ngin3d/Stage$ProjectionConfig;->zFar:F

    invoke-interface {v9, v10, v11}, Lcom/mediatek/ngin3d/presentation/PresentationEngine;->setClipDistances(FF)V

    .line 527
    iget v9, v4, Lcom/mediatek/ngin3d/Stage$ProjectionConfig;->mode:I

    const/4 v10, 0x2

    if-ne v9, v10, :cond_c

    .line 528
    iget-object v9, p0, Lcom/mediatek/ngin3d/Stage;->mPresentationEngine:Lcom/mediatek/ngin3d/presentation/PresentationEngine;

    iget v10, v4, Lcom/mediatek/ngin3d/Stage$ProjectionConfig;->zStage:F

    invoke-interface {v9, v10}, Lcom/mediatek/ngin3d/presentation/PresentationEngine;->setCameraZ(F)V

    .line 530
    :cond_c
    iget-object v9, p0, Lcom/mediatek/ngin3d/Stage;->mPresentationEngine:Lcom/mediatek/ngin3d/presentation/PresentationEngine;

    iget v10, v4, Lcom/mediatek/ngin3d/Stage$ProjectionConfig;->mode:I

    invoke-interface {v9, v10}, Lcom/mediatek/ngin3d/presentation/PresentationEngine;->setProjectionMode(I)V

    .line 532
    .end local v4    # "p":Lcom/mediatek/ngin3d/Stage$ProjectionConfig;
    :cond_d
    const/4 v9, 0x1

    goto/16 :goto_0

    .line 533
    :cond_e
    sget-object v9, Lcom/mediatek/ngin3d/Stage;->PROP_BACKGROUND_COLOR:Lcom/mediatek/ngin3d/Property;

    invoke-virtual {p1, v9}, Lcom/mediatek/ngin3d/Property;->sameInstance(Lcom/mediatek/ngin3d/Property;)Z

    move-result v9

    if-eqz v9, :cond_f

    .line 536
    const/4 v9, 0x1

    goto/16 :goto_0

    .line 537
    :cond_f
    sget-object v9, Lcom/mediatek/ngin3d/Stage;->PROP_FOG_DENSITY:Lcom/mediatek/ngin3d/Property;

    invoke-virtual {p1, v9}, Lcom/mediatek/ngin3d/Property;->sameInstance(Lcom/mediatek/ngin3d/Property;)Z

    move-result v9

    if-eqz v9, :cond_10

    .line 538
    iget-object v9, p0, Lcom/mediatek/ngin3d/Stage;->mPresentationEngine:Lcom/mediatek/ngin3d/presentation/PresentationEngine;

    check-cast p2, Ljava/lang/Float;

    .end local p2    # "value":Ljava/lang/Object;
    invoke-virtual {p2}, Ljava/lang/Float;->floatValue()F

    move-result v10

    invoke-interface {v9, v10}, Lcom/mediatek/ngin3d/presentation/PresentationEngine;->setFogDensity(F)V

    .line 539
    const/4 v9, 0x1

    goto/16 :goto_0

    .line 540
    .restart local p2    # "value":Ljava/lang/Object;
    :cond_10
    sget-object v9, Lcom/mediatek/ngin3d/Stage;->PROP_FOG_COLOR:Lcom/mediatek/ngin3d/Property;

    invoke-virtual {p1, v9}, Lcom/mediatek/ngin3d/Property;->sameInstance(Lcom/mediatek/ngin3d/Property;)Z

    move-result v9

    if-eqz v9, :cond_11

    .line 541
    iget-object v9, p0, Lcom/mediatek/ngin3d/Stage;->mPresentationEngine:Lcom/mediatek/ngin3d/presentation/PresentationEngine;

    check-cast p2, Lcom/mediatek/ngin3d/Color;

    .end local p2    # "value":Ljava/lang/Object;
    invoke-interface {v9, p2}, Lcom/mediatek/ngin3d/presentation/PresentationEngine;->setFogColor(Lcom/mediatek/ngin3d/Color;)V

    .line 542
    const/4 v9, 0x1

    goto/16 :goto_0

    .line 543
    .restart local p2    # "value":Ljava/lang/Object;
    :cond_11
    sget-object v9, Lcom/mediatek/ngin3d/Stage;->PROP_MAX_FPS:Lcom/mediatek/ngin3d/Property;

    invoke-virtual {p1, v9}, Lcom/mediatek/ngin3d/Property;->sameInstance(Lcom/mediatek/ngin3d/Property;)Z

    move-result v9

    if-eqz v9, :cond_12

    move-object v2, p2

    .line 544
    check-cast v2, Ljava/lang/Integer;

    .line 545
    .local v2, "fps":Ljava/lang/Integer;
    iget-object v9, p0, Lcom/mediatek/ngin3d/Stage;->mPresentationEngine:Lcom/mediatek/ngin3d/presentation/PresentationEngine;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v10

    invoke-interface {v9, v10}, Lcom/mediatek/ngin3d/presentation/PresentationEngine;->setMaxFPS(I)V

    .line 546
    const/4 v9, 0x1

    goto/16 :goto_0

    .line 547
    .end local v2    # "fps":Ljava/lang/Integer;
    :cond_12
    sget-object v9, Lcom/mediatek/ngin3d/Stage;->PROP_STEREO3D:Lcom/mediatek/ngin3d/Property;

    invoke-virtual {p1, v9}, Lcom/mediatek/ngin3d/Property;->sameInstance(Lcom/mediatek/ngin3d/Property;)Z

    move-result v9

    if-eqz v9, :cond_14

    .line 548
    if-eqz p2, :cond_13

    move-object v7, p2

    .line 549
    check-cast v7, Lcom/mediatek/ngin3d/Stage$Stereo3D;

    .line 550
    .local v7, "stereo3D":Lcom/mediatek/ngin3d/Stage$Stereo3D;
    iget-object v9, p0, Lcom/mediatek/ngin3d/Stage;->mPresentationEngine:Lcom/mediatek/ngin3d/presentation/PresentationEngine;

    .line 551
    iget-boolean v10, v7, Lcom/mediatek/ngin3d/Stage$Stereo3D;->enable:Z

    .line 552
    iget v11, v7, Lcom/mediatek/ngin3d/Stage$Stereo3D;->focalDistance:F

    .line 553
    iget v12, v7, Lcom/mediatek/ngin3d/Stage$Stereo3D;->intensity:F

    .line 550
    invoke-interface {v9, v10, v11, v12}, Lcom/mediatek/ngin3d/presentation/PresentationEngine;->enableStereoscopic3D(ZFF)V

    .line 555
    .end local v7    # "stereo3D":Lcom/mediatek/ngin3d/Stage$Stereo3D;
    :cond_13
    const/4 v9, 0x1

    goto/16 :goto_0

    .line 558
    :cond_14
    const/4 v9, 0x0

    goto/16 :goto_0
.end method

.method public dump()Ljava/lang/String;
    .locals 2

    .prologue
    .line 896
    invoke-super {p0}, Lcom/mediatek/ngin3d/Container;->dump()Ljava/lang/String;

    move-result-object v0

    .line 897
    .local v0, "dump":Ljava/lang/String;
    invoke-static {v0}, Lcom/mediatek/ngin3d/utils/JSON;->wrap(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 898
    const-string v1, "Ngin3d"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 899
    return-object v0
.end method

.method public bridge synthetic dumpProperties()Ljava/lang/String;
    .locals 1

    .prologue
    .line 1
    invoke-super {p0}, Lcom/mediatek/ngin3d/Container;->dumpProperties()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic dumpProperties(Z)Ljava/lang/String;
    .locals 1

    .prologue
    .line 1
    invoke-super {p0, p1}, Lcom/mediatek/ngin3d/Container;->dumpProperties(Z)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getAssetPaths()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .prologue
    .line 587
    new-instance v1, Ljava/util/ArrayList;

    sget-object v0, Lcom/mediatek/ngin3d/Stage;->PROP_ASSET_PATHS:Lcom/mediatek/ngin3d/Property;

    invoke-virtual {p0, v0}, Lcom/mediatek/ngin3d/Stage;->getValue(Lcom/mediatek/ngin3d/Property;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Collection;

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object v1
.end method

.method public getBackgroundColor()Lcom/mediatek/ngin3d/Color;
    .locals 1

    .prologue
    .line 791
    sget-object v0, Lcom/mediatek/ngin3d/Stage;->PROP_BACKGROUND_COLOR:Lcom/mediatek/ngin3d/Property;

    invoke-virtual {p0, v0}, Lcom/mediatek/ngin3d/Stage;->getValue(Lcom/mediatek/ngin3d/Property;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mediatek/ngin3d/Color;

    return-object v0
.end method

.method public getCamera()Lcom/mediatek/ngin3d/Stage$Camera;
    .locals 1

    .prologue
    .line 773
    sget-object v0, Lcom/mediatek/ngin3d/Stage;->PROP_CAMERA:Lcom/mediatek/ngin3d/Property;

    invoke-virtual {p0, v0}, Lcom/mediatek/ngin3d/Stage;->getValue(Lcom/mediatek/ngin3d/Property;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mediatek/ngin3d/Stage$Camera;

    return-object v0
.end method

.method public getDebugCameraNames()[Ljava/lang/String;
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .prologue
    .line 699
    iget-object v0, p0, Lcom/mediatek/ngin3d/Stage;->mPresentationEngine:Lcom/mediatek/ngin3d/presentation/PresentationEngine;

    if-nez v0, :cond_0

    .line 700
    const/4 v0, 0x0

    .line 702
    :goto_0
    return-object v0

    :cond_0
    iget-object v0, p0, Lcom/mediatek/ngin3d/Stage;->mPresentationEngine:Lcom/mediatek/ngin3d/presentation/PresentationEngine;

    invoke-interface {v0}, Lcom/mediatek/ngin3d/presentation/PresentationEngine;->getDebugCameraNames()[Ljava/lang/String;

    move-result-object v0

    goto :goto_0
.end method

.method public getFrameInterval()I
    .locals 1

    .prologue
    .line 207
    iget-object v0, p0, Lcom/mediatek/ngin3d/Stage;->mPresentationEngine:Lcom/mediatek/ngin3d/presentation/PresentationEngine;

    if-nez v0, :cond_0

    .line 208
    const/4 v0, 0x0

    .line 210
    :goto_0
    return v0

    :cond_0
    iget-object v0, p0, Lcom/mediatek/ngin3d/Stage;->mPresentationEngine:Lcom/mediatek/ngin3d/presentation/PresentationEngine;

    invoke-interface {v0}, Lcom/mediatek/ngin3d/presentation/PresentationEngine;->getFrameInterval()I

    move-result v0

    goto :goto_0
.end method

.method public getHeight()I
    .locals 1

    .prologue
    .line 198
    iget-object v0, p0, Lcom/mediatek/ngin3d/Stage;->mPresentationEngine:Lcom/mediatek/ngin3d/presentation/PresentationEngine;

    invoke-interface {v0}, Lcom/mediatek/ngin3d/presentation/PresentationEngine;->getHeight()I

    move-result v0

    return v0
.end method

.method public bridge synthetic getKeyPathValue(Ljava/lang/String;)Ljava/lang/Object;
    .locals 1

    .prologue
    .line 1
    invoke-super {p0, p1}, Lcom/mediatek/ngin3d/Container;->getKeyPathValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public getLightZOrder()I
    .locals 1

    .prologue
    .line 219
    iget-object v0, p0, Lcom/mediatek/ngin3d/Stage;->mPresentationEngine:Lcom/mediatek/ngin3d/presentation/PresentationEngine;

    if-nez v0, :cond_0

    .line 220
    const/4 v0, -0x1

    .line 222
    :goto_0
    return v0

    :cond_0
    iget-object v0, p0, Lcom/mediatek/ngin3d/Stage;->mPresentationEngine:Lcom/mediatek/ngin3d/presentation/PresentationEngine;

    invoke-interface {v0}, Lcom/mediatek/ngin3d/presentation/PresentationEngine;->getLightZOrder()I

    move-result v0

    goto :goto_0
.end method

.method public getMaxFPS()I
    .locals 1

    .prologue
    .line 886
    sget-object v0, Lcom/mediatek/ngin3d/Stage;->PROP_MAX_FPS:Lcom/mediatek/ngin3d/Property;

    invoke-virtual {p0, v0}, Lcom/mediatek/ngin3d/Stage;->getValue(Lcom/mediatek/ngin3d/Property;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
.end method

.method public getProjection()Ljava/lang/Object;
    .locals 1

    .prologue
    .line 625
    sget-object v0, Lcom/mediatek/ngin3d/Stage;->PROP_PROJECTION:Lcom/mediatek/ngin3d/Property;

    invoke-virtual {p0, v0}, Lcom/mediatek/ngin3d/Stage;->getValue(Lcom/mediatek/ngin3d/Property;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic getProperty(Ljava/lang/String;)Lcom/mediatek/ngin3d/Property;
    .locals 1

    .prologue
    .line 1
    invoke-super {p0, p1}, Lcom/mediatek/ngin3d/Container;->getProperty(Ljava/lang/String;)Lcom/mediatek/ngin3d/Property;

    move-result-object v0

    return-object v0
.end method

.method public getStereo3D()Lcom/mediatek/ngin3d/Stage$Stereo3D;
    .locals 1

    .prologue
    .line 846
    sget-object v0, Lcom/mediatek/ngin3d/Stage;->PROP_STEREO3D:Lcom/mediatek/ngin3d/Property;

    invoke-virtual {p0, v0}, Lcom/mediatek/ngin3d/Stage;->getValue(Lcom/mediatek/ngin3d/Property;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mediatek/ngin3d/Stage$Stereo3D;

    return-object v0
.end method

.method public bridge synthetic getValue(Lcom/mediatek/ngin3d/Property;)Ljava/lang/Object;
    .locals 1

    .prologue
    .line 1
    invoke-super {p0, p1}, Lcom/mediatek/ngin3d/Container;->getValue(Lcom/mediatek/ngin3d/Property;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public getWidth()I
    .locals 1

    .prologue
    .line 189
    iget-object v0, p0, Lcom/mediatek/ngin3d/Stage;->mPresentationEngine:Lcom/mediatek/ngin3d/presentation/PresentationEngine;

    invoke-interface {v0}, Lcom/mediatek/ngin3d/presentation/PresentationEngine;->getWidth()I

    move-result v0

    return v0
.end method

.method public realize(Lcom/mediatek/ngin3d/presentation/PresentationEngine;)V
    .locals 0
    .param p1, "presentationEngine"    # Lcom/mediatek/ngin3d/presentation/PresentationEngine;

    .prologue
    .line 143
    iput-object p1, p0, Lcom/mediatek/ngin3d/Stage;->mPresentationEngine:Lcom/mediatek/ngin3d/presentation/PresentationEngine;

    .line 149
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/Stage;->registerCurrentThread()V

    .line 151
    invoke-super {p0, p1}, Lcom/mediatek/ngin3d/Container;->realize(Lcom/mediatek/ngin3d/presentation/PresentationEngine;)V

    .line 152
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/Stage;->reloadBitmapTexture()V

    .line 153
    return-void
.end method

.method public registerCurrentThread()V
    .locals 1

    .prologue
    .line 164
    sget-object v0, Lcom/mediatek/ngin3d/Stage;->THREAD_LOCAL_STAGE:Ljava/lang/ThreadLocal;

    invoke-virtual {v0, p0}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    .line 165
    return-void
.end method

.method public setBackgroundColor(Lcom/mediatek/ngin3d/Color;)V
    .locals 1
    .param p1, "bkgColor"    # Lcom/mediatek/ngin3d/Color;

    .prologue
    .line 782
    sget-object v0, Lcom/mediatek/ngin3d/Stage;->PROP_BACKGROUND_COLOR:Lcom/mediatek/ngin3d/Property;

    invoke-virtual {p0, v0, p1}, Lcom/mediatek/ngin3d/Stage;->setValue(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;)Z

    .line 783
    return-void
.end method

.method public setCamera(Lcom/mediatek/ngin3d/Point;Lcom/mediatek/ngin3d/Point;)V
    .locals 2
    .param p1, "position"    # Lcom/mediatek/ngin3d/Point;
    .param p2, "lookAt"    # Lcom/mediatek/ngin3d/Point;

    .prologue
    .line 713
    sget-object v0, Lcom/mediatek/ngin3d/Stage;->PROP_CAMERA:Lcom/mediatek/ngin3d/Property;

    new-instance v1, Lcom/mediatek/ngin3d/Stage$Camera;

    invoke-direct {v1, p1, p2}, Lcom/mediatek/ngin3d/Stage$Camera;-><init>(Lcom/mediatek/ngin3d/Point;Lcom/mediatek/ngin3d/Point;)V

    invoke-virtual {p0, v0, v1}, Lcom/mediatek/ngin3d/Stage;->setValueInTransaction(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;)Z

    .line 714
    return-void
.end method

.method public setCameraFar(F)V
    .locals 4
    .param p1, "far"    # F

    .prologue
    .line 673
    invoke-direct {p0}, Lcom/mediatek/ngin3d/Stage;->getProjectionConfig()Lcom/mediatek/ngin3d/Stage$ProjectionConfig;

    move-result-object v0

    .line 674
    .local v0, "config":Lcom/mediatek/ngin3d/Stage$ProjectionConfig;
    iget v1, v0, Lcom/mediatek/ngin3d/Stage$ProjectionConfig;->mode:I

    iget v2, v0, Lcom/mediatek/ngin3d/Stage$ProjectionConfig;->zNear:F

    iget v3, v0, Lcom/mediatek/ngin3d/Stage$ProjectionConfig;->zStage:F

    invoke-virtual {p0, v1, v2, p1, v3}, Lcom/mediatek/ngin3d/Stage;->setProjection(IFFF)V

    .line 675
    return-void
.end method

.method public setCameraFov(F)V
    .locals 2
    .param p1, "fov"    # F

    .prologue
    .line 750
    sget-object v0, Lcom/mediatek/ngin3d/Stage;->PROP_CAMERA_FOV:Lcom/mediatek/ngin3d/Property;

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/mediatek/ngin3d/Stage;->setValueInTransaction(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;)Z

    .line 751
    return-void
.end method

.method public setCameraLookAt(Lcom/mediatek/ngin3d/Point;)V
    .locals 1
    .param p1, "lookAt"    # Lcom/mediatek/ngin3d/Point;

    .prologue
    .line 735
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/Stage;->getCamera()Lcom/mediatek/ngin3d/Stage$Camera;

    move-result-object v0

    iget-object v0, v0, Lcom/mediatek/ngin3d/Stage$Camera;->position:Lcom/mediatek/ngin3d/Point;

    invoke-virtual {p0, v0, p1}, Lcom/mediatek/ngin3d/Stage;->setCamera(Lcom/mediatek/ngin3d/Point;Lcom/mediatek/ngin3d/Point;)V

    .line 736
    return-void
.end method

.method public setCameraNear(F)V
    .locals 4
    .param p1, "near"    # F

    .prologue
    .line 658
    invoke-direct {p0}, Lcom/mediatek/ngin3d/Stage;->getProjectionConfig()Lcom/mediatek/ngin3d/Stage$ProjectionConfig;

    move-result-object v0

    .line 659
    .local v0, "config":Lcom/mediatek/ngin3d/Stage$ProjectionConfig;
    iget v1, v0, Lcom/mediatek/ngin3d/Stage$ProjectionConfig;->mode:I

    iget v2, v0, Lcom/mediatek/ngin3d/Stage$ProjectionConfig;->zFar:F

    iget v3, v0, Lcom/mediatek/ngin3d/Stage$ProjectionConfig;->zStage:F

    invoke-virtual {p0, v1, p1, v2, v3}, Lcom/mediatek/ngin3d/Stage;->setProjection(IFFF)V

    .line 660
    return-void
.end method

.method public setCameraPosition(Lcom/mediatek/ngin3d/Point;)V
    .locals 1
    .param p1, "position"    # Lcom/mediatek/ngin3d/Point;

    .prologue
    .line 723
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/Stage;->getCamera()Lcom/mediatek/ngin3d/Stage$Camera;

    move-result-object v0

    iget-object v0, v0, Lcom/mediatek/ngin3d/Stage$Camera;->lookAt:Lcom/mediatek/ngin3d/Point;

    invoke-virtual {p0, p1, v0}, Lcom/mediatek/ngin3d/Stage;->setCamera(Lcom/mediatek/ngin3d/Point;Lcom/mediatek/ngin3d/Point;)V

    .line 724
    return-void
.end method

.method public setCameraWidth(F)V
    .locals 2
    .param p1, "width"    # F

    .prologue
    .line 764
    sget-object v0, Lcom/mediatek/ngin3d/Stage;->PROP_CAMERA_WIDTH:Lcom/mediatek/ngin3d/Property;

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/mediatek/ngin3d/Stage;->setValueInTransaction(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;)Z

    .line 765
    return-void
.end method

.method public setDebugCamera(Ljava/lang/String;)V
    .locals 1
    .param p1, "name"    # Ljava/lang/String;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .prologue
    .line 686
    iget-object v0, p0, Lcom/mediatek/ngin3d/Stage;->mPresentationEngine:Lcom/mediatek/ngin3d/presentation/PresentationEngine;

    if-eqz v0, :cond_0

    .line 687
    iget-object v0, p0, Lcom/mediatek/ngin3d/Stage;->mPresentationEngine:Lcom/mediatek/ngin3d/presentation/PresentationEngine;

    invoke-interface {v0, p1}, Lcom/mediatek/ngin3d/presentation/PresentationEngine;->setDebugCamera(Ljava/lang/String;)V

    .line 689
    :cond_0
    return-void
.end method

.method public setFogColor(Lcom/mediatek/ngin3d/Color;)V
    .locals 1
    .param p1, "color"    # Lcom/mediatek/ngin3d/Color;

    .prologue
    .line 813
    sget-object v0, Lcom/mediatek/ngin3d/Stage;->PROP_FOG_COLOR:Lcom/mediatek/ngin3d/Property;

    invoke-virtual {p0, v0, p1}, Lcom/mediatek/ngin3d/Stage;->setValue(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;)Z

    .line 814
    return-void
.end method

.method public setFogDensity(F)V
    .locals 2
    .param p1, "density"    # F

    .prologue
    .line 804
    sget-object v0, Lcom/mediatek/ngin3d/Stage;->PROP_FOG_DENSITY:Lcom/mediatek/ngin3d/Property;

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/mediatek/ngin3d/Stage;->setValue(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;)Z

    .line 805
    return-void
.end method

.method public setMaxFPS(I)V
    .locals 2
    .param p1, "fps"    # I

    .prologue
    .line 877
    sget-object v0, Lcom/mediatek/ngin3d/Stage;->PROP_MAX_FPS:Lcom/mediatek/ngin3d/Property;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/mediatek/ngin3d/Stage;->setValue(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;)Z

    .line 878
    return-void
.end method

.method public setProjection(IFFF)V
    .locals 3
    .param p1, "projectionMode"    # I
    .param p2, "zNear"    # F
    .param p3, "zFar"    # F
    .param p4, "zStage"    # F

    .prologue
    .line 611
    const/4 v0, 0x3

    if-gt p1, v0, :cond_0

    if-gez p1, :cond_1

    .line 612
    :cond_0
    new-instance v0, Lcom/mediatek/ngin3d/utils/Ngin3dException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Illegal projection mode "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/mediatek/ngin3d/utils/Ngin3dException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 614
    :cond_1
    sget-object v0, Lcom/mediatek/ngin3d/Stage;->PROP_PROJECTION:Lcom/mediatek/ngin3d/Property;

    .line 615
    new-instance v1, Lcom/mediatek/ngin3d/Stage$ProjectionConfig;

    invoke-direct {v1, p1, p2, p3, p4}, Lcom/mediatek/ngin3d/Stage$ProjectionConfig;-><init>(IFFF)V

    .line 614
    invoke-virtual {p0, v0, v1}, Lcom/mediatek/ngin3d/Stage;->setValue(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;)Z

    .line 617
    return-void
.end method

.method public setProjectionMode(I)V
    .locals 4
    .param p1, "mode"    # I

    .prologue
    .line 643
    invoke-direct {p0}, Lcom/mediatek/ngin3d/Stage;->getProjectionConfig()Lcom/mediatek/ngin3d/Stage$ProjectionConfig;

    move-result-object v0

    .line 644
    .local v0, "config":Lcom/mediatek/ngin3d/Stage$ProjectionConfig;
    iget v1, v0, Lcom/mediatek/ngin3d/Stage$ProjectionConfig;->zNear:F

    iget v2, v0, Lcom/mediatek/ngin3d/Stage$ProjectionConfig;->zFar:F

    iget v3, v0, Lcom/mediatek/ngin3d/Stage$ProjectionConfig;->zStage:F

    invoke-virtual {p0, p1, v1, v2, v3}, Lcom/mediatek/ngin3d/Stage;->setProjection(IFFF)V

    .line 645
    return-void
.end method

.method public setStereo3D(ZF)V
    .locals 1
    .param p1, "enable"    # Z
    .param p2, "focalDistance"    # F

    .prologue
    .line 824
    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p0, p1, p2, v0}, Lcom/mediatek/ngin3d/Stage;->setStereo3D(ZFF)V

    .line 825
    return-void
.end method

.method public setStereo3D(ZFF)V
    .locals 2
    .param p1, "enable"    # Z
    .param p2, "focalDistance"    # F
    .param p3, "intensity"    # F

    .prologue
    .line 837
    sget-object v0, Lcom/mediatek/ngin3d/Stage;->PROP_STEREO3D:Lcom/mediatek/ngin3d/Property;

    new-instance v1, Lcom/mediatek/ngin3d/Stage$Stereo3D;

    invoke-direct {v1, p1, p2, p3}, Lcom/mediatek/ngin3d/Stage$Stereo3D;-><init>(ZFF)V

    invoke-virtual {p0, v0, v1}, Lcom/mediatek/ngin3d/Stage;->setValue(Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;)Z

    .line 838
    return-void
.end method

.method public bridge synthetic touchProperty(Lcom/mediatek/ngin3d/Property;)V
    .locals 0

    .prologue
    .line 1
    invoke-super {p0, p1}, Lcom/mediatek/ngin3d/Container;->touchProperty(Lcom/mediatek/ngin3d/Property;)V

    return-void
.end method
