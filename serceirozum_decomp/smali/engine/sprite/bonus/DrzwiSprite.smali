.class public Lengine/sprite/bonus/DrzwiSprite;
.super Lengine/sprite/Sprite;
.source "DrzwiSprite.java"


# instance fields
.field anim:Lengine/sprite/Animation;

.field arrayIdInside:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Lengine/sprite/Sprite;",
            ">;"
        }
    .end annotation
.end field

.field change:Z

.field colisionWtemp:F

.field drawKludka:Z

.field found:Z

.field idBackground:Ljava/lang/Integer;

.field idInside:Lengine/sprite/Sprite;

.field idKey:Ljava/lang/Integer;

.field idKludka:Ljava/lang/Integer;

.field pressed:Z

.field update:Z

.field private x_kludka:I


# direct methods
.method public constructor <init>(Landroid/content/Context;IFFIIILjava/lang/Integer;IIZ)V
    .locals 4
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "theid"    # I
    .param p3, "posx"    # F
    .param p4, "posy"    # F
    .param p5, "idInVector"    # I
    .param p6, "idSatic"    # I
    .param p7, "idKludka"    # I
    .param p8, "idBackground"    # Ljava/lang/Integer;
    .param p9, "idKey"    # I
    .param p10, "align"    # I
    .param p11, "found"    # Z

    .prologue
    const/4 v1, 0x1

    const/4 v3, 0x0

    .line 27
    invoke-direct/range {p0 .. p6}, Lengine/sprite/Sprite;-><init>(Landroid/content/Context;IFFII)V

    .line 18
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lengine/sprite/bonus/DrzwiSprite;->idKludka:Ljava/lang/Integer;

    .line 20
    const/4 v0, 0x0

    iput-object v0, p0, Lengine/sprite/bonus/DrzwiSprite;->idInside:Lengine/sprite/Sprite;

    .line 21
    iput-boolean v3, p0, Lengine/sprite/bonus/DrzwiSprite;->pressed:Z

    iput-boolean v1, p0, Lengine/sprite/bonus/DrzwiSprite;->change:Z

    iput-boolean v1, p0, Lengine/sprite/bonus/DrzwiSprite;->drawKludka:Z

    iput-boolean v1, p0, Lengine/sprite/bonus/DrzwiSprite;->update:Z

    iput-boolean v3, p0, Lengine/sprite/bonus/DrzwiSprite;->found:Z

    .line 24
    iput v3, p0, Lengine/sprite/bonus/DrzwiSprite;->x_kludka:I

    .line 29
    invoke-static {p7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lengine/sprite/bonus/DrzwiSprite;->idKludka:Ljava/lang/Integer;

    .line 30
    iput-object p8, p0, Lengine/sprite/bonus/DrzwiSprite;->idBackground:Ljava/lang/Integer;

    .line 31
    invoke-static {p9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lengine/sprite/bonus/DrzwiSprite;->idKey:Ljava/lang/Integer;

    .line 32
    invoke-direct {p0}, Lengine/sprite/bonus/DrzwiSprite;->creatAnim()V

    .line 33
    invoke-static {}, Lengine/cache/LoadMapBitmap;->getBitmapsSprite()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    iget v1, p0, Lengine/sprite/bonus/DrzwiSprite;->idAnim:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    int-to-float v1, v0

    invoke-static {}, Lengine/cache/LoadMapBitmap;->getBitmapsSprite()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    iget v2, p0, Lengine/sprite/bonus/DrzwiSprite;->idAnim:I

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    add-int/lit8 v0, v0, 0x14

    int-to-float v0, v0

    invoke-virtual {p0, v1, v0}, Lengine/sprite/bonus/DrzwiSprite;->setColisionWH(FF)V

    .line 34
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lengine/sprite/bonus/DrzwiSprite;->arrayIdInside:Ljava/util/ArrayList;

    .line 35
    iput-boolean p11, p0, Lengine/sprite/bonus/DrzwiSprite;->found:Z

    .line 37
    const/4 v0, 0x2

    if-eq p10, v0, :cond_0

    .line 43
    :cond_0
    invoke-virtual {p0, v3}, Lengine/sprite/bonus/DrzwiSprite;->setWH(I)V

    .line 44
    invoke-virtual {p0}, Lengine/sprite/bonus/DrzwiSprite;->getWidth()F

    move-result v0

    const/high16 v1, 0x41700000    # 15.0f

    add-float/2addr v0, v1

    iput v0, p0, Lengine/sprite/bonus/DrzwiSprite;->colisionWtemp:F

    .line 45
    invoke-virtual {p0}, Lengine/sprite/bonus/DrzwiSprite;->initMe()V

    .line 46
    return-void
.end method

.method private creatAnim()V
    .locals 4

    .prologue
    .line 49
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 50
    .local v1, "temp":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    invoke-static {}, Lengine/cache/LoadMapBitmap;->getBitmapsSprite()Ljava/util/ArrayList;

    move-result-object v2

    iget v3, p0, Lengine/sprite/bonus/DrzwiSprite;->theid:I

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-lt v0, v2, :cond_0

    .line 53
    new-instance v2, Lengine/sprite/Animation;

    const/16 v3, 0x64

    invoke-direct {v2, v1, v3}, Lengine/sprite/Animation;-><init>(Ljava/util/ArrayList;I)V

    iput-object v2, p0, Lengine/sprite/bonus/DrzwiSprite;->anim:Lengine/sprite/Animation;

    .line 54
    return-void

    .line 51
    :cond_0
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 50
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method private findIDonMASK()Ljava/util/ArrayList;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList",
            "<",
            "Lengine/sprite/Sprite;",
            ">;"
        }
    .end annotation

    .prologue
    const/4 v4, 0x1

    const/4 v5, 0x0

    .line 66
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 67
    .local v1, "result":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lengine/sprite/Sprite;>;"
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    sget-object v2, Lengine/map/TiledMap;->spritesVector:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-lt v0, v2, :cond_0

    .line 80
    return-object v1

    .line 68
    :cond_0
    sget-object v2, Lengine/map/TiledMap;->spritesVector:Ljava/util/ArrayList;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Sprite;

    invoke-virtual {v2}, Lengine/sprite/Sprite;->getId()I

    move-result v2

    iget v3, p0, Lengine/sprite/bonus/DrzwiSprite;->theid:I

    if-eq v2, v3, :cond_1

    .line 69
    invoke-virtual {p0}, Lengine/sprite/bonus/DrzwiSprite;->getColisionX()F

    move-result v2

    invoke-virtual {p0}, Lengine/sprite/bonus/DrzwiSprite;->getColisionWidth()F

    move-result v3

    add-float/2addr v3, v2

    sget-object v2, Lengine/map/TiledMap;->spritesVector:Ljava/util/ArrayList;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Sprite;

    invoke-virtual {v2}, Lengine/sprite/Sprite;->getX()F

    move-result v2

    cmpl-float v2, v3, v2

    if-ltz v2, :cond_2

    move v3, v4

    .line 70
    :goto_1
    invoke-virtual {p0}, Lengine/sprite/bonus/DrzwiSprite;->getColisionX()F

    move-result v6

    sget-object v2, Lengine/map/TiledMap;->spritesVector:Ljava/util/ArrayList;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Sprite;

    invoke-virtual {v2}, Lengine/sprite/Sprite;->getX()F

    move-result v7

    sget-object v2, Lengine/map/TiledMap;->spritesVector:Ljava/util/ArrayList;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Sprite;

    invoke-virtual {v2}, Lengine/sprite/Sprite;->getWidth()F

    move-result v2

    add-float/2addr v2, v7

    cmpg-float v2, v6, v2

    if-gez v2, :cond_3

    move v2, v4

    :goto_2
    and-int/2addr v2, v3

    if-eqz v2, :cond_1

    .line 72
    invoke-virtual {p0}, Lengine/sprite/bonus/DrzwiSprite;->getColisionY()F

    move-result v2

    invoke-virtual {p0}, Lengine/sprite/bonus/DrzwiSprite;->getColisionHeight()F

    move-result v3

    add-float/2addr v2, v3

    const/high16 v3, 0x40000000    # 2.0f

    add-float/2addr v3, v2

    sget-object v2, Lengine/map/TiledMap;->spritesVector:Ljava/util/ArrayList;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Sprite;

    invoke-virtual {v2}, Lengine/sprite/Sprite;->getY()F

    move-result v2

    cmpl-float v2, v3, v2

    if-ltz v2, :cond_4

    move v3, v4

    .line 73
    :goto_3
    invoke-virtual {p0}, Lengine/sprite/bonus/DrzwiSprite;->getColisionY()F

    move-result v6

    sget-object v2, Lengine/map/TiledMap;->spritesVector:Ljava/util/ArrayList;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Sprite;

    invoke-virtual {v2}, Lengine/sprite/Sprite;->getY()F

    move-result v7

    sget-object v2, Lengine/map/TiledMap;->spritesVector:Ljava/util/ArrayList;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Sprite;

    invoke-virtual {v2}, Lengine/sprite/Sprite;->getHeight()F

    move-result v2

    add-float/2addr v2, v7

    cmpg-float v2, v6, v2

    if-gez v2, :cond_5

    move v2, v4

    :goto_4
    and-int/2addr v2, v3

    if-eqz v2, :cond_1

    .line 74
    sget-object v2, Lengine/map/TiledMap;->spritesVector:Ljava/util/ArrayList;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Sprite;

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 67
    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_0

    :cond_2
    move v3, v5

    .line 69
    goto :goto_1

    :cond_3
    move v2, v5

    .line 70
    goto :goto_2

    :cond_4
    move v3, v5

    .line 72
    goto :goto_3

    :cond_5
    move v2, v5

    .line 73
    goto :goto_4
.end method


# virtual methods
.method protected drawMe(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V
    .locals 7
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "paint"    # Landroid/graphics/Paint;

    .prologue
    const/high16 v4, 0x40800000    # 4.0f

    const/high16 v6, 0x40000000    # 2.0f

    const/4 v5, 0x0

    .line 174
    iget-object v0, p0, Lengine/sprite/bonus/DrzwiSprite;->idBackground:Ljava/lang/Integer;

    if-eqz v0, :cond_0

    .line 175
    invoke-static {}, Lengine/cache/LoadMapBitmap;->getBitmapsSprite()Ljava/util/ArrayList;

    move-result-object v0

    iget-object v1, p0, Lengine/sprite/bonus/DrzwiSprite;->idBackground:Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    iget v1, p0, Lengine/sprite/bonus/DrzwiSprite;->idAnim:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    .line 176
    invoke-virtual {p0}, Lengine/sprite/bonus/DrzwiSprite;->getX()F

    move-result v1

    invoke-virtual {p0}, Lengine/sprite/bonus/DrzwiSprite;->getY()F

    move-result v2

    .line 174
    invoke-virtual {p1, v0, v1, v2, p2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 180
    :cond_0
    iget-object v0, p0, Lengine/sprite/bonus/DrzwiSprite;->idInside:Lengine/sprite/Sprite;

    if-eqz v0, :cond_1

    .line 181
    iget-object v0, p0, Lengine/sprite/bonus/DrzwiSprite;->idInside:Lengine/sprite/Sprite;

    invoke-virtual {v0}, Lengine/sprite/Sprite;->getInMap()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 183
    invoke-static {}, Lengine/cache/LoadMapBitmap;->getBitmapsSprite()Ljava/util/ArrayList;

    move-result-object v0

    iget-object v1, p0, Lengine/sprite/bonus/DrzwiSprite;->idInside:Lengine/sprite/Sprite;

    invoke-virtual {v1}, Lengine/sprite/Sprite;->getId()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    .line 184
    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    .line 185
    invoke-virtual {p0}, Lengine/sprite/bonus/DrzwiSprite;->getX()F

    move-result v1

    invoke-virtual {p0}, Lengine/sprite/bonus/DrzwiSprite;->getWidth()F

    move-result v2

    div-float/2addr v2, v4

    add-float/2addr v2, v1

    invoke-virtual {p0}, Lengine/sprite/bonus/DrzwiSprite;->getY()F

    move-result v1

    invoke-virtual {p0}, Lengine/sprite/bonus/DrzwiSprite;->getHeight()F

    move-result v3

    div-float/2addr v3, v4

    add-float/2addr v3, v1

    .line 186
    invoke-static {}, Lengine/cache/LoadMapBitmap;->getBitmapsSprite()Ljava/util/ArrayList;

    move-result-object v1

    iget-object v4, p0, Lengine/sprite/bonus/DrzwiSprite;->idInside:Lengine/sprite/Sprite;

    invoke-virtual {v4}, Lengine/sprite/Sprite;->getId()I

    move-result v4

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/ArrayList;

    .line 187
    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    .line 186
    div-int/lit8 v1, v1, 0x2

    int-to-float v1, v1

    sub-float v1, v3, v1

    .line 183
    invoke-virtual {p1, v0, v2, v1, p2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 193
    :cond_1
    invoke-static {}, Lengine/cache/LoadMapBitmap;->getBitmapsSprite()Ljava/util/ArrayList;

    move-result-object v0

    iget v1, p0, Lengine/sprite/bonus/DrzwiSprite;->theid:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    iget v1, p0, Lengine/sprite/bonus/DrzwiSprite;->idAnim:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    .line 194
    invoke-virtual {p0}, Lengine/sprite/bonus/DrzwiSprite;->getX()F

    move-result v1

    invoke-virtual {p0}, Lengine/sprite/bonus/DrzwiSprite;->getY()F

    move-result v2

    .line 192
    invoke-virtual {p1, v0, v1, v2, p2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 197
    iget-boolean v0, p0, Lengine/sprite/bonus/DrzwiSprite;->drawKludka:Z

    if-eqz v0, :cond_2

    invoke-static {}, Lengine/cache/LoadMapBitmap;->getBitmapsSprite()Ljava/util/ArrayList;

    move-result-object v0

    iget-object v1, p0, Lengine/sprite/bonus/DrzwiSprite;->idKludka:Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    .line 198
    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    .line 199
    iget v1, p0, Lengine/sprite/bonus/DrzwiSprite;->x_kludka:I

    int-to-float v1, v1

    invoke-virtual {p0}, Lengine/sprite/bonus/DrzwiSprite;->getX()F

    move-result v2

    add-float/2addr v1, v2

    invoke-virtual {p0}, Lengine/sprite/bonus/DrzwiSprite;->getWidth()F

    move-result v2

    div-float/2addr v2, v6

    add-float/2addr v2, v1

    invoke-static {}, Lengine/cache/LoadMapBitmap;->getBitmapsSprite()Ljava/util/ArrayList;

    move-result-object v1

    iget-object v3, p0, Lengine/sprite/bonus/DrzwiSprite;->idKludka:Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/ArrayList;

    .line 200
    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    int-to-float v1, v1

    .line 199
    sub-float/2addr v2, v1

    .line 200
    invoke-virtual {p0}, Lengine/sprite/bonus/DrzwiSprite;->getY()F

    move-result v1

    invoke-virtual {p0}, Lengine/sprite/bonus/DrzwiSprite;->getHeight()F

    move-result v3

    div-float/2addr v3, v6

    add-float/2addr v3, v1

    .line 201
    invoke-static {}, Lengine/cache/LoadMapBitmap;->getBitmapsSprite()Ljava/util/ArrayList;

    move-result-object v1

    iget-object v4, p0, Lengine/sprite/bonus/DrzwiSprite;->idKludka:Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/ArrayList;

    .line 202
    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    .line 201
    div-int/lit8 v1, v1, 0x2

    int-to-float v1, v1

    .line 200
    sub-float v1, v3, v1

    .line 197
    invoke-virtual {p1, v0, v2, v1, p2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 205
    :cond_2
    return-void
.end method

.method protected initMe()V
    .locals 3

    .prologue
    .line 59
    iget v0, p0, Lengine/sprite/bonus/DrzwiSprite;->idStatic:I

    const/16 v1, 0x6d

    if-eq v0, v1, :cond_0

    iget v0, p0, Lengine/sprite/bonus/DrzwiSprite;->idStatic:I

    const/16 v1, 0x6f

    if-eq v0, v1, :cond_0

    .line 60
    iget v0, p0, Lengine/sprite/bonus/DrzwiSprite;->idStatic:I

    const/16 v1, 0x6e

    if-eq v0, v1, :cond_0

    iget v0, p0, Lengine/sprite/bonus/DrzwiSprite;->idStatic:I

    const/16 v1, 0x70

    if-ne v0, v1, :cond_1

    .line 61
    :cond_0
    iget v0, p0, Lengine/sprite/bonus/DrzwiSprite;->width:F

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    iget v1, p0, Lengine/sprite/bonus/DrzwiSprite;->width:F

    const/high16 v2, 0x40400000    # 3.0f

    div-float/2addr v1, v2

    sub-float/2addr v0, v1

    const/high16 v1, -0x40800000    # -1.0f

    mul-float/2addr v0, v1

    float-to-int v0, v0

    iput v0, p0, Lengine/sprite/bonus/DrzwiSprite;->x_kludka:I

    .line 63
    :cond_1
    return-void
.end method

.method public press(I)Z
    .locals 4
    .param p1, "idKey"    # I

    .prologue
    const/4 v2, 0x1

    const/4 v1, 0x0

    .line 161
    iget-boolean v3, p0, Lengine/sprite/bonus/DrzwiSprite;->change:Z

    iget-object v0, p0, Lengine/sprite/bonus/DrzwiSprite;->idKey:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-ne v0, p1, :cond_0

    move v0, v2

    :goto_0
    and-int/2addr v0, v3

    if-eqz v0, :cond_2

    .line 162
    iget-boolean v0, p0, Lengine/sprite/bonus/DrzwiSprite;->pressed:Z

    if-eqz v0, :cond_1

    move v0, v1

    :goto_1
    iput-boolean v0, p0, Lengine/sprite/bonus/DrzwiSprite;->pressed:Z

    .line 164
    iput-boolean v1, p0, Lengine/sprite/bonus/DrzwiSprite;->change:Z

    .line 168
    :goto_2
    return v2

    :cond_0
    move v0, v1

    .line 161
    goto :goto_0

    :cond_1
    move v0, v2

    .line 162
    goto :goto_1

    :cond_2
    move v2, v1

    .line 168
    goto :goto_2
.end method

.method protected updateMe(II)V
    .locals 7
    .param p1, "elapsedTime"    # I
    .param p2, "id"    # I

    .prologue
    const/4 v6, 0x0

    const/4 v5, 0x1

    .line 86
    iget-boolean v0, p0, Lengine/sprite/bonus/DrzwiSprite;->update:Z

    iget-boolean v1, p0, Lengine/sprite/bonus/DrzwiSprite;->found:Z

    and-int/2addr v0, v1

    if-eqz v0, :cond_0

    .line 87
    invoke-direct {p0}, Lengine/sprite/bonus/DrzwiSprite;->findIDonMASK()Ljava/util/ArrayList;

    move-result-object v0

    iput-object v0, p0, Lengine/sprite/bonus/DrzwiSprite;->arrayIdInside:Ljava/util/ArrayList;

    .line 89
    iget-object v0, p0, Lengine/sprite/bonus/DrzwiSprite;->arrayIdInside:Ljava/util/ArrayList;

    if-eqz v0, :cond_0

    .line 90
    iget-object v0, p0, Lengine/sprite/bonus/DrzwiSprite;->arrayIdInside:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_0

    .line 92
    iput-boolean v6, p0, Lengine/sprite/bonus/DrzwiSprite;->update:Z

    .line 93
    iget-object v0, p0, Lengine/sprite/bonus/DrzwiSprite;->arrayIdInside:Ljava/util/ArrayList;

    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lengine/sprite/Sprite;

    iput-object v0, p0, Lengine/sprite/bonus/DrzwiSprite;->idInside:Lengine/sprite/Sprite;

    .line 94
    iget-object v0, p0, Lengine/sprite/bonus/DrzwiSprite;->idInside:Lengine/sprite/Sprite;

    const/high16 v1, -0x3e900000    # -15.0f

    invoke-virtual {v0, v1}, Lengine/sprite/Sprite;->distObY(F)V

    .line 95
    iget-object v0, p0, Lengine/sprite/bonus/DrzwiSprite;->idInside:Lengine/sprite/Sprite;

    invoke-virtual {v0, v6}, Lengine/sprite/Sprite;->setInMap(Z)V

    .line 100
    :cond_0
    iget v0, p0, Lengine/sprite/bonus/DrzwiSprite;->idStatic:I

    const/16 v1, 0x73

    if-eq v0, v1, :cond_1

    .line 101
    iget v0, p0, Lengine/sprite/bonus/DrzwiSprite;->idStatic:I

    const/16 v1, 0x72

    if-eq v0, v1, :cond_1

    .line 102
    iget v0, p0, Lengine/sprite/bonus/DrzwiSprite;->idStatic:I

    const/16 v1, 0x75

    if-eq v0, v1, :cond_1

    .line 103
    iget v0, p0, Lengine/sprite/bonus/DrzwiSprite;->idStatic:I

    const/16 v1, 0x74

    if-eq v0, v1, :cond_1

    .line 104
    iget v0, p0, Lengine/sprite/bonus/DrzwiSprite;->idStatic:I

    const/16 v1, 0x76

    if-eq v0, v1, :cond_1

    .line 105
    iget v0, p0, Lengine/sprite/bonus/DrzwiSprite;->idStatic:I

    const/16 v1, 0x78

    if-eq v0, v1, :cond_1

    .line 106
    iget v0, p0, Lengine/sprite/bonus/DrzwiSprite;->idStatic:I

    const/16 v1, 0x77

    if-eq v0, v1, :cond_1

    .line 107
    iget v0, p0, Lengine/sprite/bonus/DrzwiSprite;->idStatic:I

    const/16 v1, 0x79

    if-ne v0, v1, :cond_2

    .line 108
    :cond_1
    iget v0, p0, Lengine/sprite/bonus/DrzwiSprite;->colisionWtemp:F

    invoke-virtual {p0}, Lengine/sprite/bonus/DrzwiSprite;->getHeight()F

    move-result v1

    iget v2, p0, Lengine/sprite/bonus/DrzwiSprite;->idAnim:I

    int-to-float v2, v2

    invoke-virtual {p0}, Lengine/sprite/bonus/DrzwiSprite;->getHeight()F

    move-result v3

    const/high16 v4, 0x40e00000    # 7.0f

    div-float/2addr v3, v4

    mul-float/2addr v2, v3

    sub-float/2addr v1, v2

    invoke-virtual {p0, v0, v1}, Lengine/sprite/bonus/DrzwiSprite;->setColisionWHSprite(FF)V

    .line 109
    iget v0, p0, Lengine/sprite/bonus/DrzwiSprite;->idAnim:I

    iget-object v1, p0, Lengine/sprite/bonus/DrzwiSprite;->anim:Lengine/sprite/Animation;

    invoke-virtual {v1}, Lengine/sprite/Animation;->getArraAnim()Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    if-ne v0, v1, :cond_2

    iget v0, p0, Lengine/sprite/bonus/DrzwiSprite;->colisionWtemp:F

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lengine/sprite/bonus/DrzwiSprite;->setColisionWHSprite(FF)V

    .line 111
    :cond_2
    iget-boolean v0, p0, Lengine/sprite/bonus/DrzwiSprite;->pressed:Z

    if-eqz v0, :cond_5

    .line 112
    iput-boolean v6, p0, Lengine/sprite/bonus/DrzwiSprite;->drawKludka:Z

    .line 114
    iget-object v0, p0, Lengine/sprite/bonus/DrzwiSprite;->anim:Lengine/sprite/Animation;

    invoke-virtual {v0, p1, v5}, Lengine/sprite/Animation;->getNextId(IZ)I

    move-result v0

    iput v0, p0, Lengine/sprite/bonus/DrzwiSprite;->idAnim:I

    .line 117
    iget v0, p0, Lengine/sprite/bonus/DrzwiSprite;->idAnim:I

    iget-object v1, p0, Lengine/sprite/bonus/DrzwiSprite;->anim:Lengine/sprite/Animation;

    invoke-virtual {v1}, Lengine/sprite/Animation;->getArraAnim()Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    if-ne v0, v1, :cond_4

    .line 121
    iget-boolean v0, p0, Lengine/sprite/bonus/DrzwiSprite;->change:Z

    if-nez v0, :cond_4

    .line 124
    iget-object v0, p0, Lengine/sprite/bonus/DrzwiSprite;->idInside:Lengine/sprite/Sprite;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lengine/sprite/bonus/DrzwiSprite;->idInside:Lengine/sprite/Sprite;

    invoke-virtual {v0, v5}, Lengine/sprite/Sprite;->setInMap(Z)V

    .line 125
    :cond_3
    iput-boolean v5, p0, Lengine/sprite/bonus/DrzwiSprite;->change:Z

    .line 148
    :cond_4
    :goto_0
    return-void

    .line 132
    :cond_5
    iget-object v0, p0, Lengine/sprite/bonus/DrzwiSprite;->anim:Lengine/sprite/Animation;

    invoke-virtual {v0, p1, v5}, Lengine/sprite/Animation;->getBackId(IZ)I

    move-result v0

    iput v0, p0, Lengine/sprite/bonus/DrzwiSprite;->idAnim:I

    .line 133
    iget v0, p0, Lengine/sprite/bonus/DrzwiSprite;->idAnim:I

    if-nez v0, :cond_4

    .line 136
    iget-boolean v0, p0, Lengine/sprite/bonus/DrzwiSprite;->change:Z

    if-nez v0, :cond_4

    .line 138
    iput-boolean v5, p0, Lengine/sprite/bonus/DrzwiSprite;->drawKludka:Z

    .line 139
    iget-object v0, p0, Lengine/sprite/bonus/DrzwiSprite;->idInside:Lengine/sprite/Sprite;

    if-eqz v0, :cond_6

    iget-object v0, p0, Lengine/sprite/bonus/DrzwiSprite;->idInside:Lengine/sprite/Sprite;

    invoke-virtual {v0, v6}, Lengine/sprite/Sprite;->setInMap(Z)V

    .line 141
    :cond_6
    iput-boolean v5, p0, Lengine/sprite/bonus/DrzwiSprite;->change:Z

    goto :goto_0
.end method
