.class public Lcom/mediatek/ngin3d/BitmapText;
.super Lcom/mediatek/ngin3d/Container;
.source "BitmapText.java"


# static fields
.field private static final mZeroPoint:Lcom/mediatek/ngin3d/Point;

.field private static sDefaultBmFont:Lcom/mediatek/ngin3d/BitmapFont;


# instance fields
.field private mAnchorPoint:Lcom/mediatek/ngin3d/Point;

.field private final mCharImages:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Lcom/mediatek/ngin3d/Image;",
            ">;"
        }
    .end annotation
.end field

.field private mDoubleSide:Z

.field private mFont:Lcom/mediatek/ngin3d/BitmapFont;

.field private mText:Ljava/lang/String;

.field private mTextContainer:Lcom/mediatek/ngin3d/Container;

.field private mTextHeight:I

.field private mTextWidth:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 55
    new-instance v0, Lcom/mediatek/ngin3d/Point;

    invoke-direct {v0, v1, v1}, Lcom/mediatek/ngin3d/Point;-><init>(FF)V

    sput-object v0, Lcom/mediatek/ngin3d/BitmapText;->mZeroPoint:Lcom/mediatek/ngin3d/Point;

    .line 48
    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .prologue
    .line 65
    const-string v0, ""

    invoke-direct {p0, v0}, Lcom/mediatek/ngin3d/BitmapText;-><init>(Ljava/lang/String;)V

    .line 66
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 1
    .param p1, "text"    # Ljava/lang/String;

    .prologue
    .line 74
    sget-object v0, Lcom/mediatek/ngin3d/BitmapText;->sDefaultBmFont:Lcom/mediatek/ngin3d/BitmapFont;

    invoke-direct {p0, p1, v0}, Lcom/mediatek/ngin3d/BitmapText;-><init>(Ljava/lang/String;Lcom/mediatek/ngin3d/BitmapFont;)V

    .line 75
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Lcom/mediatek/ngin3d/BitmapFont;)V
    .locals 3
    .param p1, "text"    # Ljava/lang/String;
    .param p2, "font"    # Lcom/mediatek/ngin3d/BitmapFont;

    .prologue
    const/high16 v1, 0x3f000000    # 0.5f

    .line 83
    invoke-direct {p0}, Lcom/mediatek/ngin3d/Container;-><init>()V

    .line 53
    new-instance v0, Lcom/mediatek/ngin3d/Container;

    invoke-direct {v0}, Lcom/mediatek/ngin3d/Container;-><init>()V

    iput-object v0, p0, Lcom/mediatek/ngin3d/BitmapText;->mTextContainer:Lcom/mediatek/ngin3d/Container;

    .line 54
    new-instance v0, Lcom/mediatek/ngin3d/Point;

    invoke-direct {v0, v1, v1}, Lcom/mediatek/ngin3d/Point;-><init>(FF)V

    iput-object v0, p0, Lcom/mediatek/ngin3d/BitmapText;->mAnchorPoint:Lcom/mediatek/ngin3d/Point;

    .line 56
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mediatek/ngin3d/BitmapText;->mCharImages:Ljava/util/ArrayList;

    .line 84
    iput-object p1, p0, Lcom/mediatek/ngin3d/BitmapText;->mText:Ljava/lang/String;

    .line 85
    if-nez p2, :cond_0

    .line 86
    new-instance v0, Lcom/mediatek/ngin3d/utils/Ngin3dException;

    const-string v1, "No bitmap font is specified."

    invoke-direct {v0, v1}, Lcom/mediatek/ngin3d/utils/Ngin3dException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 88
    :cond_0
    iput-object p2, p0, Lcom/mediatek/ngin3d/BitmapText;->mFont:Lcom/mediatek/ngin3d/BitmapFont;

    .line 89
    const/4 v0, 0x1

    new-array v0, v0, [Lcom/mediatek/ngin3d/Actor;

    const/4 v1, 0x0

    iget-object v2, p0, Lcom/mediatek/ngin3d/BitmapText;->mTextContainer:Lcom/mediatek/ngin3d/Container;

    aput-object v2, v0, v1

    invoke-virtual {p0, v0}, Lcom/mediatek/ngin3d/BitmapText;->add([Lcom/mediatek/ngin3d/Actor;)V

    .line 90
    invoke-direct {p0}, Lcom/mediatek/ngin3d/BitmapText;->setupCharImages()V

    .line 91
    return-void
.end method

.method private applyAnchorPoint(II)V
    .locals 7
    .param p1, "textWidth"    # I
    .param p2, "textHeight"    # I

    .prologue
    .line 208
    iget-object v3, p0, Lcom/mediatek/ngin3d/BitmapText;->mAnchorPoint:Lcom/mediatek/ngin3d/Point;

    if-nez v3, :cond_0

    .line 216
    :goto_0
    return-void

    .line 212
    :cond_0
    int-to-float v3, p1

    iget-object v4, p0, Lcom/mediatek/ngin3d/BitmapText;->mAnchorPoint:Lcom/mediatek/ngin3d/Point;

    iget v4, v4, Lcom/mediatek/ngin3d/Point;->x:F

    mul-float v0, v3, v4

    .line 213
    .local v0, "offsetX":F
    int-to-float v3, p2

    iget-object v4, p0, Lcom/mediatek/ngin3d/BitmapText;->mAnchorPoint:Lcom/mediatek/ngin3d/Point;

    iget v4, v4, Lcom/mediatek/ngin3d/Point;->y:F

    mul-float v1, v3, v4

    .line 214
    .local v1, "offsetY":F
    invoke-virtual {p0}, Lcom/mediatek/ngin3d/BitmapText;->getPosition()Lcom/mediatek/ngin3d/Point;

    move-result-object v2

    .line 215
    .local v2, "oldPos":Lcom/mediatek/ngin3d/Point;
    iget-object v3, p0, Lcom/mediatek/ngin3d/BitmapText;->mTextContainer:Lcom/mediatek/ngin3d/Container;

    new-instance v4, Lcom/mediatek/ngin3d/Point;

    iget v5, v2, Lcom/mediatek/ngin3d/Point;->x:F

    sub-float/2addr v5, v0

    iget v6, v2, Lcom/mediatek/ngin3d/Point;->y:F

    sub-float/2addr v6, v1

    invoke-direct {v4, v5, v6}, Lcom/mediatek/ngin3d/Point;-><init>(FF)V

    invoke-virtual {v3, v4}, Lcom/mediatek/ngin3d/Container;->setPosition(Lcom/mediatek/ngin3d/Point;)V

    goto :goto_0
.end method

.method public static getDefaultFont()Lcom/mediatek/ngin3d/BitmapFont;
    .locals 1

    .prologue
    .line 108
    sget-object v0, Lcom/mediatek/ngin3d/BitmapText;->sDefaultBmFont:Lcom/mediatek/ngin3d/BitmapFont;

    return-object v0
.end method

.method public static setDefaultFont(Lcom/mediatek/ngin3d/BitmapFont;)V
    .locals 0
    .param p0, "font"    # Lcom/mediatek/ngin3d/BitmapFont;

    .prologue
    .line 99
    sput-object p0, Lcom/mediatek/ngin3d/BitmapText;->sDefaultBmFont:Lcom/mediatek/ngin3d/BitmapFont;

    .line 100
    return-void
.end method

.method private setupCharImages()V
    .locals 13

    .prologue
    const/4 v12, 0x1

    .line 156
    const/4 v6, 0x0

    .line 157
    .local v6, "textWidth":I
    const/4 v5, 0x0

    .line 161
    .local v5, "textHeight":I
    iget-object v9, p0, Lcom/mediatek/ngin3d/BitmapText;->mCharImages:Ljava/util/ArrayList;

    invoke-virtual {v9}, Ljava/util/ArrayList;->clear()V

    .line 162
    iget-object v9, p0, Lcom/mediatek/ngin3d/BitmapText;->mTextContainer:Lcom/mediatek/ngin3d/Container;

    invoke-virtual {v9}, Lcom/mediatek/ngin3d/Container;->removeAllChildren()V

    .line 164
    const/4 v7, 0x0

    .line 165
    .local v7, "xAdv":I
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_0
    iget-object v9, p0, Lcom/mediatek/ngin3d/BitmapText;->mText:Ljava/lang/String;

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v9

    if-lt v3, v9, :cond_0

    .line 202
    iput v6, p0, Lcom/mediatek/ngin3d/BitmapText;->mTextWidth:I

    .line 203
    iput v5, p0, Lcom/mediatek/ngin3d/BitmapText;->mTextHeight:I

    .line 204
    invoke-direct {p0, v6, v5}, Lcom/mediatek/ngin3d/BitmapText;->applyAnchorPoint(II)V

    .line 205
    return-void

    .line 167
    :cond_0
    new-instance v4, Lcom/mediatek/ngin3d/Box;

    invoke-direct {v4}, Lcom/mediatek/ngin3d/Box;-><init>()V

    .line 168
    .local v4, "rect":Lcom/mediatek/ngin3d/Box;
    new-instance v2, Lcom/mediatek/ngin3d/Dimension;

    invoke-direct {v2}, Lcom/mediatek/ngin3d/Dimension;-><init>()V

    .line 170
    .local v2, "dim":Lcom/mediatek/ngin3d/Dimension;
    iget-object v9, p0, Lcom/mediatek/ngin3d/BitmapText;->mFont:Lcom/mediatek/ngin3d/BitmapFont;

    iget-object v10, p0, Lcom/mediatek/ngin3d/BitmapText;->mText:Ljava/lang/String;

    invoke-virtual {v10, v3}, Ljava/lang/String;->charAt(I)C

    move-result v10

    invoke-virtual {v9, v10}, Lcom/mediatek/ngin3d/BitmapFont;->getCharInfo(C)Lcom/mediatek/ngin3d/BitmapFont$CharacterInfo;

    move-result-object v1

    .line 172
    .local v1, "charInfo":Lcom/mediatek/ngin3d/BitmapFont$CharacterInfo;
    iget v9, v1, Lcom/mediatek/ngin3d/BitmapFont$CharacterInfo;->height:I

    if-le v9, v5, :cond_1

    .line 173
    iget v5, v1, Lcom/mediatek/ngin3d/BitmapFont$CharacterInfo;->height:I

    .line 175
    :cond_1
    iget v9, v1, Lcom/mediatek/ngin3d/BitmapFont$CharacterInfo;->width:I

    add-int/2addr v9, v6

    iget v10, v1, Lcom/mediatek/ngin3d/BitmapFont$CharacterInfo;->xOffset:I

    add-int v6, v9, v10

    .line 177
    iget-object v9, p0, Lcom/mediatek/ngin3d/BitmapText;->mFont:Lcom/mediatek/ngin3d/BitmapFont;

    invoke-virtual {v9, v1, v4}, Lcom/mediatek/ngin3d/BitmapFont;->getCharRect(Lcom/mediatek/ngin3d/BitmapFont$CharacterInfo;Lcom/mediatek/ngin3d/Box;)V

    .line 179
    iget v9, v1, Lcom/mediatek/ngin3d/BitmapFont$CharacterInfo;->height:I

    int-to-float v9, v9

    iput v9, v2, Lcom/mediatek/ngin3d/Dimension;->height:F

    .line 180
    iget v9, v1, Lcom/mediatek/ngin3d/BitmapFont$CharacterInfo;->width:I

    int-to-float v9, v9

    iput v9, v2, Lcom/mediatek/ngin3d/Dimension;->width:F

    .line 183
    iget-object v9, p0, Lcom/mediatek/ngin3d/BitmapText;->mFont:Lcom/mediatek/ngin3d/BitmapFont;

    invoke-virtual {v9}, Lcom/mediatek/ngin3d/BitmapFont;->createCharImage()Lcom/mediatek/ngin3d/Image;

    move-result-object v0

    .line 184
    .local v0, "charImage":Lcom/mediatek/ngin3d/Image;
    iget-object v9, p0, Lcom/mediatek/ngin3d/BitmapText;->mCharImages:Ljava/util/ArrayList;

    invoke-virtual {v9, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 185
    iget-object v9, p0, Lcom/mediatek/ngin3d/BitmapText;->mTextContainer:Lcom/mediatek/ngin3d/Container;

    new-array v10, v12, [Lcom/mediatek/ngin3d/Actor;

    const/4 v11, 0x0

    aput-object v0, v10, v11

    invoke-virtual {v9, v10}, Lcom/mediatek/ngin3d/Container;->addChild([Lcom/mediatek/ngin3d/Actor;)V

    .line 187
    iget-boolean v9, p0, Lcom/mediatek/ngin3d/BitmapText;->mDoubleSide:Z

    if-eqz v9, :cond_2

    .line 188
    invoke-virtual {v0, v12}, Lcom/mediatek/ngin3d/Image;->setDoubleSided(Z)V

    .line 191
    :cond_2
    iget v8, v4, Lcom/mediatek/ngin3d/Box;->y1:F

    .line 192
    .local v8, "y1":F
    iget v9, v4, Lcom/mediatek/ngin3d/Box;->y2:F

    iput v9, v4, Lcom/mediatek/ngin3d/Box;->y1:F

    .line 193
    iput v8, v4, Lcom/mediatek/ngin3d/Box;->y2:F

    .line 194
    invoke-virtual {v0, v4}, Lcom/mediatek/ngin3d/Image;->setSourceRect(Lcom/mediatek/ngin3d/Box;)V

    .line 195
    invoke-virtual {v0, v2}, Lcom/mediatek/ngin3d/Image;->setSize(Lcom/mediatek/ngin3d/Dimension;)V

    .line 196
    new-instance v9, Lcom/mediatek/ngin3d/Point;

    int-to-float v10, v7

    iget v11, v1, Lcom/mediatek/ngin3d/BitmapFont$CharacterInfo;->yOffset:I

    int-to-float v11, v11

    invoke-direct {v9, v10, v11}, Lcom/mediatek/ngin3d/Point;-><init>(FF)V

    invoke-virtual {v0, v9}, Lcom/mediatek/ngin3d/Image;->setPosition(Lcom/mediatek/ngin3d/Point;)V

    .line 197
    sget-object v9, Lcom/mediatek/ngin3d/BitmapText;->mZeroPoint:Lcom/mediatek/ngin3d/Point;

    invoke-virtual {v0, v9}, Lcom/mediatek/ngin3d/Image;->setAnchorPoint(Lcom/mediatek/ngin3d/Point;)V

    .line 199
    iget v9, v1, Lcom/mediatek/ngin3d/BitmapFont$CharacterInfo;->xAdvance:I

    add-int/2addr v7, v9

    .line 165
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_0
.end method


# virtual methods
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

.method public getAnchorPoint()Lcom/mediatek/ngin3d/Point;
    .locals 1

    .prologue
    .line 242
    iget-object v0, p0, Lcom/mediatek/ngin3d/BitmapText;->mAnchorPoint:Lcom/mediatek/ngin3d/Point;

    return-object v0
.end method

.method public getFont()Lcom/mediatek/ngin3d/BitmapFont;
    .locals 1

    .prologue
    .line 117
    iget-object v0, p0, Lcom/mediatek/ngin3d/BitmapText;->mFont:Lcom/mediatek/ngin3d/BitmapFont;

    return-object v0
.end method

.method public bridge synthetic getKeyPathValue(Ljava/lang/String;)Ljava/lang/Object;
    .locals 1

    .prologue
    .line 1
    invoke-super {p0, p1}, Lcom/mediatek/ngin3d/Container;->getKeyPathValue(Ljava/lang/String;)Ljava/lang/Object;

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

.method public final getText()Ljava/lang/String;
    .locals 1

    .prologue
    .line 140
    iget-object v0, p0, Lcom/mediatek/ngin3d/BitmapText;->mText:Ljava/lang/String;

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

.method public setAnchorPoint(Lcom/mediatek/ngin3d/Point;)V
    .locals 3
    .param p1, "anchorPoint"    # Lcom/mediatek/ngin3d/Point;

    .prologue
    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v1, 0x0

    .line 226
    iget v0, p1, Lcom/mediatek/ngin3d/Point;->x:F

    cmpg-float v0, v0, v1

    if-ltz v0, :cond_0

    iget v0, p1, Lcom/mediatek/ngin3d/Point;->x:F

    cmpl-float v0, v0, v2

    if-lez v0, :cond_1

    .line 227
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "x must be >= 0 and <= 1"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 228
    :cond_1
    iget v0, p1, Lcom/mediatek/ngin3d/Point;->y:F

    cmpg-float v0, v0, v1

    if-ltz v0, :cond_2

    iget v0, p1, Lcom/mediatek/ngin3d/Point;->y:F

    cmpl-float v0, v0, v2

    if-lez v0, :cond_3

    .line 229
    :cond_2
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "y must be >= 0 and <= 1"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 232
    :cond_3
    iput-object p1, p0, Lcom/mediatek/ngin3d/BitmapText;->mAnchorPoint:Lcom/mediatek/ngin3d/Point;

    .line 233
    iget v0, p0, Lcom/mediatek/ngin3d/BitmapText;->mTextWidth:I

    iget v1, p0, Lcom/mediatek/ngin3d/BitmapText;->mTextHeight:I

    invoke-direct {p0, v0, v1}, Lcom/mediatek/ngin3d/BitmapText;->applyAnchorPoint(II)V

    .line 234
    return-void
.end method

.method public setDoubleSided(Z)V
    .locals 2
    .param p1, "enable"    # Z

    .prologue
    .line 251
    iput-boolean p1, p0, Lcom/mediatek/ngin3d/BitmapText;->mDoubleSide:Z

    .line 252
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v1, p0, Lcom/mediatek/ngin3d/BitmapText;->mCharImages:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lt v0, v1, :cond_0

    .line 255
    return-void

    .line 253
    :cond_0
    iget-object v1, p0, Lcom/mediatek/ngin3d/BitmapText;->mCharImages:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mediatek/ngin3d/Image;

    invoke-virtual {v1, p1}, Lcom/mediatek/ngin3d/Image;->setDoubleSided(Z)V

    .line 252
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method public setFont(Lcom/mediatek/ngin3d/BitmapFont;)V
    .locals 1
    .param p1, "font"    # Lcom/mediatek/ngin3d/BitmapFont;

    .prologue
    .line 149
    iget-object v0, p0, Lcom/mediatek/ngin3d/BitmapText;->mFont:Lcom/mediatek/ngin3d/BitmapFont;

    invoke-virtual {p1, v0}, Lcom/mediatek/ngin3d/BitmapFont;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 150
    iput-object p1, p0, Lcom/mediatek/ngin3d/BitmapText;->mFont:Lcom/mediatek/ngin3d/BitmapFont;

    .line 151
    invoke-direct {p0}, Lcom/mediatek/ngin3d/BitmapText;->setupCharImages()V

    .line 153
    :cond_0
    return-void
.end method

.method public setText(Ljava/lang/String;)V
    .locals 1
    .param p1, "text"    # Ljava/lang/String;

    .prologue
    .line 128
    iget-object v0, p0, Lcom/mediatek/ngin3d/BitmapText;->mText:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 129
    iput-object p1, p0, Lcom/mediatek/ngin3d/BitmapText;->mText:Ljava/lang/String;

    .line 130
    invoke-direct {p0}, Lcom/mediatek/ngin3d/BitmapText;->setupCharImages()V

    .line 132
    :cond_0
    return-void
.end method

.method public bridge synthetic touchProperty(Lcom/mediatek/ngin3d/Property;)V
    .locals 0

    .prologue
    .line 1
    invoke-super {p0, p1}, Lcom/mediatek/ngin3d/Container;->touchProperty(Lcom/mediatek/ngin3d/Property;)V

    return-void
.end method
