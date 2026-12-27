.class public final Lcom/mediatek/ngin3d/Ngin3d;
.super Ljava/lang/Object;
.source "Ngin3d.java"


# static fields
.field public static final DEBUG:Z = false

.field public static final DEBUG_DUMP_STAGE:I = 0x2

.field public static final DEBUG_SHOW_FPS:I = 0x1

.field public static final DEBUG_WALLPAPER_SERVICE:I = 0x4

.field public static final LOG_ANIMATION:Z = false

.field public static final TAG:Ljava/lang/String; = "ngin3d"

.field public static final VERSION:Ljava/lang/String; = ""


# direct methods
.method private constructor <init>()V
    .locals 0

    .prologue
    .line 69
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 71
    return-void
.end method

.method public static createPresentationEngine(Lcom/mediatek/ngin3d/Stage;)Lcom/mediatek/ngin3d/presentation/PresentationEngine;
    .locals 2
    .param p0, "stage"    # Lcom/mediatek/ngin3d/Stage;

    .prologue
    .line 74
    const-string v0, "ngin3d"

    const-string v1, "ngin3d version:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 75
    const-string v0, "ngin3d"

    const-string v1, "ChangeId:I91da3986391e9b69afdf323dbe4803269f7f8f29"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 76
    new-instance v0, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;

    invoke-direct {v0, p0}, Lcom/mediatek/ngin3d/j3m/J3mPresentationEngine;-><init>(Lcom/mediatek/ngin3d/Stage;)V

    return-object v0
.end method
