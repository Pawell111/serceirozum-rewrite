.class public abstract Lengine/sprite/SpriteColision;
.super Lengine/sprite/Sprite;
.source "SpriteColision.java"


# instance fields
.field protected a:F

.field private htest:I

.field private idXmask:I

.field private idXmask2:I

.field private idYmask:I

.field private idYmask2:I

.field protected sumaSpadania:F

.field private wtest:I


# direct methods
.method public constructor <init>(Landroid/content/Context;IFFII)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "theid"    # I
    .param p3, "posx"    # F
    .param p4, "posy"    # F
    .param p5, "idInVector"    # I
    .param p6, "idStatic"    # I

    .prologue
    const/4 v0, 0x0

    .line 19
    invoke-direct/range {p0 .. p6}, Lengine/sprite/Sprite;-><init>(Landroid/content/Context;IFFII)V

    .line 9
    iput v0, p0, Lengine/sprite/SpriteColision;->idXmask:I

    iput v0, p0, Lengine/sprite/SpriteColision;->idYmask:I

    iput v0, p0, Lengine/sprite/SpriteColision;->wtest:I

    iput v0, p0, Lengine/sprite/SpriteColision;->htest:I

    iput v0, p0, Lengine/sprite/SpriteColision;->idXmask2:I

    iput v0, p0, Lengine/sprite/SpriteColision;->idYmask2:I

    .line 10
    const/4 v0, 0x0

    iput v0, p0, Lengine/sprite/SpriteColision;->sumaSpadania:F

    .line 11
    const/high16 v0, 0x41c80000    # 25.0f

    iput v0, p0, Lengine/sprite/SpriteColision;->a:F

    .line 20
    return-void
.end method


# virtual methods
.method protected actionColisionDown(IIII)V
    .locals 0
    .param p1, "id"    # I
    .param p2, "elapsedTime"    # I
    .param p3, "x"    # I
    .param p4, "y"    # I

    .prologue
    .line 347
    return-void
.end method

.method protected actionColisionDownFloor(IIII)V
    .locals 0
    .param p1, "id"    # I
    .param p2, "elapsedTime"    # I
    .param p3, "x"    # I
    .param p4, "y"    # I

    .prologue
    .line 348
    return-void
.end method

.method protected actionColisionRLPlayer(IIII)V
    .locals 0
    .param p1, "id"    # I
    .param p2, "elapsedTime"    # I
    .param p3, "x"    # I
    .param p4, "y"    # I

    .prologue
    .line 350
    return-void
.end method

.method protected actionColisionUp(IIII)V
    .locals 0
    .param p1, "id"    # I
    .param p2, "elapsedTime"    # I
    .param p3, "x"    # I
    .param p4, "y"    # I

    .prologue
    .line 346
    return-void
.end method

.method protected actionColisonLeft(IIII)V
    .locals 0
    .param p1, "id"    # I
    .param p2, "elapsedTime"    # I
    .param p3, "x"    # I
    .param p4, "y"    # I

    .prologue
    .line 344
    return-void
.end method

.method protected actionColisonOnSprite(Lengine/sprite/Sprite;I)V
    .locals 0
    .param p1, "s"    # Lengine/sprite/Sprite;
    .param p2, "result"    # I

    .prologue
    .line 338
    return-void
.end method

.method protected actionColisonRight(IIII)V
    .locals 0
    .param p1, "id"    # I
    .param p2, "elapsedTime"    # I
    .param p3, "x"    # I
    .param p4, "y"    # I

    .prologue
    .line 345
    return-void
.end method

.method protected actionStartColsionOnSprite(I)V
    .locals 0
    .param p1, "elapsedTime"    # I

    .prologue
    .line 339
    return-void
.end method

.method protected changeY(I)V
    .locals 0
    .param p1, "elapsedTime"    # I

    .prologue
    .line 29
    return-void
.end method

.method protected colisionOnCanvasAndMoveMap(II)V
    .locals 0
    .param p1, "elapsedTime"    # I
    .param p2, "id"    # I

    .prologue
    .line 26
    return-void
.end method

.method protected colisionOnMask(I)V
    .locals 10
    .param p1, "elapsedTime"    # I

    .prologue
    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v4, 0x0

    .line 74
    invoke-virtual {p0}, Lengine/sprite/SpriteColision;->getObX()F

    move-result v0

    sget v3, Lengine/map/TiledMap;->pxWoneBrick:I

    int-to-float v3, v3

    div-float/2addr v0, v3

    sub-float/2addr v0, v5

    float-to-int v0, v0

    iput v0, p0, Lengine/sprite/SpriteColision;->idXmask:I

    .line 75
    invoke-virtual {p0}, Lengine/sprite/SpriteColision;->getObY()F

    move-result v0

    sget v3, Lengine/map/TiledMap;->pxHoneBrick:I

    int-to-float v3, v3

    div-float/2addr v0, v3

    sub-float/2addr v0, v5

    float-to-int v0, v0

    iput v0, p0, Lengine/sprite/SpriteColision;->idYmask:I

    .line 76
    invoke-virtual {p0}, Lengine/sprite/SpriteColision;->getWidth()F

    move-result v0

    sget v3, Lengine/map/TiledMap;->pxWoneBrick:I

    int-to-float v3, v3

    div-float/2addr v0, v3

    const/high16 v3, 0x40000000    # 2.0f

    add-float/2addr v0, v3

    float-to-int v0, v0

    iput v0, p0, Lengine/sprite/SpriteColision;->wtest:I

    .line 77
    invoke-virtual {p0}, Lengine/sprite/SpriteColision;->getHeight()F

    move-result v0

    sget v3, Lengine/map/TiledMap;->pxHoneBrick:I

    int-to-float v3, v3

    div-float/2addr v0, v3

    const/high16 v3, 0x40400000    # 3.0f

    add-float/2addr v0, v3

    float-to-int v0, v0

    iput v0, p0, Lengine/sprite/SpriteColision;->htest:I

    .line 78
    iget v0, p0, Lengine/sprite/SpriteColision;->idYmask:I

    iget v3, p0, Lengine/sprite/SpriteColision;->htest:I

    add-int/2addr v0, v3

    iput v0, p0, Lengine/sprite/SpriteColision;->idYmask2:I

    .line 79
    iget v0, p0, Lengine/sprite/SpriteColision;->idXmask:I

    iget v3, p0, Lengine/sprite/SpriteColision;->wtest:I

    add-int/2addr v0, v3

    iput v0, p0, Lengine/sprite/SpriteColision;->idXmask2:I

    .line 81
    iget v0, p0, Lengine/sprite/SpriteColision;->idYmask:I

    if-gez v0, :cond_0

    iput v4, p0, Lengine/sprite/SpriteColision;->idYmask:I

    .line 82
    :cond_0
    iget v0, p0, Lengine/sprite/SpriteColision;->idYmask2:I

    if-gez v0, :cond_1

    iput v4, p0, Lengine/sprite/SpriteColision;->idYmask2:I

    .line 83
    :cond_1
    sget-object v0, Lengine/map/TiledMap;->maskVector:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v8

    .line 84
    .local v8, "size":I
    iget v0, p0, Lengine/sprite/SpriteColision;->idYmask:I

    if-lt v0, v8, :cond_2

    add-int/lit8 v0, v8, -0x1

    iput v0, p0, Lengine/sprite/SpriteColision;->idYmask:I

    .line 85
    :cond_2
    iget v0, p0, Lengine/sprite/SpriteColision;->idYmask2:I

    if-lt v0, v8, :cond_3

    add-int/lit8 v0, v8, -0x1

    iput v0, p0, Lengine/sprite/SpriteColision;->idYmask2:I

    .line 87
    :cond_3
    iget v0, p0, Lengine/sprite/SpriteColision;->idXmask:I

    if-gez v0, :cond_4

    iput v4, p0, Lengine/sprite/SpriteColision;->idXmask:I

    .line 88
    :cond_4
    iget v0, p0, Lengine/sprite/SpriteColision;->idXmask2:I

    if-gez v0, :cond_5

    iput v4, p0, Lengine/sprite/SpriteColision;->idXmask2:I

    .line 89
    :cond_5
    sget-object v0, Lengine/map/TiledMap;->maskVector:Ljava/util/ArrayList;

    iget v3, p0, Lengine/sprite/SpriteColision;->idYmask:I

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v8

    .line 91
    iget v0, p0, Lengine/sprite/SpriteColision;->idXmask:I

    if-lt v0, v8, :cond_6

    add-int/lit8 v0, v8, -0x1

    iput v0, p0, Lengine/sprite/SpriteColision;->idXmask:I

    .line 92
    :cond_6
    iget v0, p0, Lengine/sprite/SpriteColision;->idXmask2:I

    if-lt v0, v8, :cond_7

    add-int/lit8 v0, v8, -0x1

    iput v0, p0, Lengine/sprite/SpriteColision;->idXmask2:I

    .line 95
    :cond_7
    invoke-virtual {p0, p1}, Lengine/sprite/SpriteColision;->startColision(I)V

    .line 97
    iget v2, p0, Lengine/sprite/SpriteColision;->idYmask:I

    .local v2, "y":I
    :goto_0
    iget v0, p0, Lengine/sprite/SpriteColision;->idYmask2:I

    if-le v2, v0, :cond_8

    .line 107
    return-void

    .line 98
    :cond_8
    iget v1, p0, Lengine/sprite/SpriteColision;->idXmask:I

    .local v1, "x":I
    :goto_1
    iget v0, p0, Lengine/sprite/SpriteColision;->idXmask2:I

    if-le v1, v0, :cond_9

    .line 97
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 99
    :cond_9
    sget-object v0, Lengine/map/TiledMap;->maskVector:Ljava/util/ArrayList;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lengine/sprite/Tiled;

    .line 100
    .local v9, "t":Lengine/sprite/Tiled;
    invoke-virtual {v9}, Lengine/sprite/Tiled;->getId()I

    move-result v0

    if-eqz v0, :cond_a

    .line 101
    invoke-virtual {v9}, Lengine/sprite/Tiled;->getMapColisionX()F

    move-result v3

    invoke-virtual {v9}, Lengine/sprite/Tiled;->getMapColisionY()F

    move-result v4

    invoke-virtual {v9}, Lengine/sprite/Tiled;->getColisionWidth()I

    move-result v0

    int-to-float v5, v0

    invoke-virtual {v9}, Lengine/sprite/Tiled;->getColisionHeight()I

    move-result v0

    int-to-float v6, v0

    move-object v0, p0

    move v7, p1

    invoke-virtual/range {v0 .. v7}, Lengine/sprite/SpriteColision;->colisionRectLeftRight(IIFFFFI)Z

    .line 102
    invoke-virtual {v9}, Lengine/sprite/Tiled;->getMapColisionX()F

    move-result v3

    invoke-virtual {v9}, Lengine/sprite/Tiled;->getMapColisionY()F

    move-result v4

    invoke-virtual {v9}, Lengine/sprite/Tiled;->getColisionWidth()I

    move-result v0

    int-to-float v5, v0

    invoke-virtual {v9}, Lengine/sprite/Tiled;->getColisionHeight()I

    move-result v0

    int-to-float v6, v0

    move-object v0, p0

    move v7, p1

    invoke-virtual/range {v0 .. v7}, Lengine/sprite/SpriteColision;->colisionRectDownUp(IIFFFFI)Z

    .line 98
    :cond_a
    add-int/lit8 v1, v1, 0x1

    goto :goto_1
.end method

.method protected colisionOnSprites(II)V
    .locals 7
    .param p1, "elapsedTime"    # I
    .param p2, "id"    # I

    .prologue
    .line 32
    invoke-virtual {p0, p1}, Lengine/sprite/SpriteColision;->actionStartColsionOnSprite(I)V

    .line 33
    const/4 v6, 0x0

    .local v6, "i":I
    :goto_0
    sget-object v0, Lengine/map/TiledMap;->spritesVector:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lt v6, v0, :cond_0

    .line 51
    const/4 v6, 0x0

    :goto_1
    sget-object v0, Lengine/map/TiledMap;->spritesVectorErasable:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lt v6, v0, :cond_2

    .line 70
    return-void

    .line 35
    :cond_0
    sget-object v0, Lengine/map/TiledMap;->spritesVector:Ljava/util/ArrayList;

    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lengine/sprite/Sprite;

    .line 36
    .local v1, "s":Lengine/sprite/Sprite;
    if-eq v1, p0, :cond_1

    .line 38
    invoke-virtual {v1}, Lengine/sprite/Sprite;->getMapColisionXSprite()F

    move-result v2

    .line 39
    invoke-virtual {v1}, Lengine/sprite/Sprite;->getMapColisionYSprite()F

    move-result v3

    .line 40
    invoke-virtual {v1}, Lengine/sprite/Sprite;->getColisionWidthSprite()F

    move-result v4

    .line 41
    invoke-virtual {v1}, Lengine/sprite/Sprite;->getColisionHeightSprite()F

    move-result v5

    move-object v0, p0

    .line 37
    invoke-virtual/range {v0 .. v5}, Lengine/sprite/SpriteColision;->colisionRectLeftRightOnSprite(Lengine/sprite/Sprite;FFFF)I

    .line 44
    invoke-virtual {v1}, Lengine/sprite/Sprite;->getMapColisionXSprite()F

    move-result v2

    .line 45
    invoke-virtual {v1}, Lengine/sprite/Sprite;->getMapColisionYSprite()F

    move-result v3

    .line 46
    invoke-virtual {v1}, Lengine/sprite/Sprite;->getColisionWidthSprite()F

    move-result v4

    .line 47
    invoke-virtual {v1}, Lengine/sprite/Sprite;->getColisionHeightSprite()F

    move-result v5

    move-object v0, p0

    .line 43
    invoke-virtual/range {v0 .. v5}, Lengine/sprite/SpriteColision;->colisionRectDownUpSpriteInt(Lengine/sprite/Sprite;FFFF)I

    .line 33
    :cond_1
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 53
    .end local v1    # "s":Lengine/sprite/Sprite;
    :cond_2
    sget-object v0, Lengine/map/TiledMap;->spritesVectorErasable:Ljava/util/ArrayList;

    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lengine/sprite/Sprite;

    .line 54
    .restart local v1    # "s":Lengine/sprite/Sprite;
    if-eq v1, p0, :cond_3

    .line 57
    invoke-virtual {v1}, Lengine/sprite/Sprite;->getMapColisionXSprite()F

    move-result v2

    .line 58
    invoke-virtual {v1}, Lengine/sprite/Sprite;->getMapColisionYSprite()F

    move-result v3

    .line 59
    invoke-virtual {v1}, Lengine/sprite/Sprite;->getColisionWidthSprite()F

    move-result v4

    .line 60
    invoke-virtual {v1}, Lengine/sprite/Sprite;->getColisionHeightSprite()F

    move-result v5

    move-object v0, p0

    .line 56
    invoke-virtual/range {v0 .. v5}, Lengine/sprite/SpriteColision;->colisionRectLeftRightOnSprite(Lengine/sprite/Sprite;FFFF)I

    .line 63
    invoke-virtual {v1}, Lengine/sprite/Sprite;->getMapColisionXSprite()F

    move-result v2

    .line 64
    invoke-virtual {v1}, Lengine/sprite/Sprite;->getMapColisionYSprite()F

    move-result v3

    .line 65
    invoke-virtual {v1}, Lengine/sprite/Sprite;->getColisionWidthSprite()F

    move-result v4

    .line 66
    invoke-virtual {v1}, Lengine/sprite/Sprite;->getColisionHeightSprite()F

    move-result v5

    move-object v0, p0

    .line 62
    invoke-virtual/range {v0 .. v5}, Lengine/sprite/SpriteColision;->colisionRectDownUpSpriteInt(Lengine/sprite/Sprite;FFFF)I

    .line 51
    :cond_3
    add-int/lit8 v6, v6, 0x1

    goto :goto_1
.end method

.method protected colisionPlus(I)V
    .locals 0
    .param p1, "elapsedTime"    # I

    .prologue
    .line 28
    return-void
.end method

.method protected colisionRectDownUp(IIFFFFI)Z
    .locals 5
    .param p1, "x"    # I
    .param p2, "y"    # I
    .param p3, "brickX"    # F
    .param p4, "brickY"    # F
    .param p5, "brickW"    # F
    .param p6, "brickH"    # F
    .param p7, "elapsedTime"    # I

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 304
    invoke-virtual {p0}, Lengine/sprite/SpriteColision;->getMapColisionX()F

    move-result v0

    invoke-virtual {p0}, Lengine/sprite/SpriteColision;->getColisionWidth()F

    move-result v3

    add-float/2addr v0, v3

    cmpl-float v0, v0, p3

    if-ltz v0, :cond_4

    move v0, v1

    :goto_0
    invoke-virtual {p0}, Lengine/sprite/SpriteColision;->getMapColisionX()F

    move-result v3

    add-float v4, p3, p5

    cmpg-float v3, v3, v4

    if-gtz v3, :cond_5

    move v3, v1

    :goto_1
    and-int/2addr v0, v3

    if-eqz v0, :cond_6

    .line 307
    invoke-virtual {p0}, Lengine/sprite/SpriteColision;->getMapColisionY()F

    move-result v0

    invoke-virtual {p0}, Lengine/sprite/SpriteColision;->getColisionHeight()F

    move-result v2

    add-float/2addr v0, v2

    cmpl-float v0, v0, p4

    if-ltz v0, :cond_0

    invoke-virtual {p0}, Lengine/sprite/SpriteColision;->getMapColisionY()F

    move-result v0

    invoke-virtual {p0}, Lengine/sprite/SpriteColision;->getColisionHeight()F

    move-result v2

    add-float/2addr v0, v2

    add-float v2, p4, p6

    cmpg-float v0, v0, v2

    if-gtz v0, :cond_0

    .line 309
    sget-object v0, Lengine/map/TiledMap;->maskVector:Ljava/util/ArrayList;

    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lengine/sprite/Tiled;

    invoke-virtual {v0}, Lengine/sprite/Tiled;->getId()I

    move-result v0

    invoke-virtual {p0, v0, p7, p1, p2}, Lengine/sprite/SpriteColision;->actionColisionDown(IIII)V

    .line 313
    :cond_0
    invoke-virtual {p0}, Lengine/sprite/SpriteColision;->getMapColisionY()F

    move-result v0

    invoke-virtual {p0}, Lengine/sprite/SpriteColision;->getColisionHeight()F

    move-result v2

    add-float/2addr v0, v2

    iget v2, p0, Lengine/sprite/SpriteColision;->destY:F

    add-float/2addr v0, v2

    cmpl-float v0, v0, p4

    if-ltz v0, :cond_1

    invoke-virtual {p0}, Lengine/sprite/SpriteColision;->getOldMapColisionY()F

    move-result v0

    invoke-virtual {p0}, Lengine/sprite/SpriteColision;->getColisionHeight()F

    move-result v2

    add-float/2addr v0, v2

    cmpg-float v0, v0, p4

    if-gtz v0, :cond_1

    .line 315
    sget-object v0, Lengine/map/TiledMap;->maskVector:Ljava/util/ArrayList;

    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lengine/sprite/Tiled;

    invoke-virtual {v0}, Lengine/sprite/Tiled;->getId()I

    move-result v0

    invoke-virtual {p0, v0, p7, p1, p2}, Lengine/sprite/SpriteColision;->actionColisionDownFloor(IIII)V

    .line 318
    :cond_1
    invoke-virtual {p0}, Lengine/sprite/SpriteColision;->getMapColisionY()F

    move-result v0

    add-float v2, p4, p6

    cmpg-float v0, v0, v2

    if-gez v0, :cond_2

    invoke-virtual {p0}, Lengine/sprite/SpriteColision;->getMapColisionY()F

    move-result v0

    cmpl-float v0, v0, p4

    if-lez v0, :cond_2

    .line 321
    sget-object v0, Lengine/map/TiledMap;->maskVector:Ljava/util/ArrayList;

    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lengine/sprite/Tiled;

    invoke-virtual {v0}, Lengine/sprite/Tiled;->getId()I

    move-result v0

    invoke-virtual {p0, v0, p7, p1, p2}, Lengine/sprite/SpriteColision;->actionColisionUp(IIII)V

    .line 325
    :cond_2
    invoke-virtual {p0}, Lengine/sprite/SpriteColision;->getMapColisionY()F

    move-result v0

    iget v2, p0, Lengine/sprite/SpriteColision;->destY:F

    add-float/2addr v0, v2

    add-float v2, p4, p6

    cmpg-float v0, v0, v2

    if-gez v0, :cond_3

    invoke-virtual {p0}, Lengine/sprite/SpriteColision;->getOldMapColisionY()F

    move-result v0

    add-float v2, p4, p6

    cmpl-float v0, v0, v2

    if-lez v0, :cond_3

    .line 328
    sget-object v0, Lengine/map/TiledMap;->maskVector:Ljava/util/ArrayList;

    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lengine/sprite/Tiled;

    invoke-virtual {v0}, Lengine/sprite/Tiled;->getId()I

    move-result v0

    invoke-virtual {p0, v0, p7, p1, p2}, Lengine/sprite/SpriteColision;->actionColisionUp(IIII)V

    .line 333
    :cond_3
    :goto_2
    return v1

    :cond_4
    move v0, v2

    .line 304
    goto/16 :goto_0

    :cond_5
    move v3, v2

    goto/16 :goto_1

    :cond_6
    move v1, v2

    .line 333
    goto :goto_2
.end method

.method protected colisionRectDownUpSpriteInt(Lengine/sprite/Sprite;FFFF)I
    .locals 7
    .param p1, "s"    # Lengine/sprite/Sprite;
    .param p2, "brickX"    # F
    .param p3, "brickY"    # F
    .param p4, "brickW"    # F
    .param p5, "brickH"    # F

    .prologue
    const/4 v4, 0x4

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x3

    .line 221
    invoke-virtual {p0}, Lengine/sprite/SpriteColision;->getMapColisionX()F

    move-result v0

    invoke-virtual {p0}, Lengine/sprite/SpriteColision;->getColisionWidth()F

    move-result v5

    add-float/2addr v0, v5

    cmpl-float v0, v0, p2

    if-ltz v0, :cond_1

    move v0, v1

    .line 222
    :goto_0
    invoke-virtual {p0}, Lengine/sprite/SpriteColision;->getMapColisionX()F

    move-result v5

    add-float v6, p2, p4

    cmpg-float v5, v5, v6

    if-gtz v5, :cond_2

    :goto_1
    and-int/2addr v0, v1

    if-eqz v0, :cond_0

    .line 224
    invoke-virtual {p0}, Lengine/sprite/SpriteColision;->getMapColisionY()F

    move-result v0

    invoke-virtual {p0}, Lengine/sprite/SpriteColision;->getColisionHeight()F

    move-result v1

    add-float/2addr v0, v1

    cmpl-float v0, v0, p3

    if-ltz v0, :cond_3

    .line 225
    invoke-virtual {p0}, Lengine/sprite/SpriteColision;->getMapColisionY()F

    move-result v0

    invoke-virtual {p0}, Lengine/sprite/SpriteColision;->getColisionHeight()F

    move-result v1

    add-float/2addr v0, v1

    add-float v1, p3, p5

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_3

    .line 227
    invoke-virtual {p0, p1, v3}, Lengine/sprite/SpriteColision;->actionColisonOnSprite(Lengine/sprite/Sprite;I)V

    move v2, v3

    .line 250
    :cond_0
    :goto_2
    return v2

    :cond_1
    move v0, v2

    .line 221
    goto :goto_0

    :cond_2
    move v1, v2

    .line 222
    goto :goto_1

    .line 229
    :cond_3
    invoke-virtual {p0}, Lengine/sprite/SpriteColision;->getMapColisionY()F

    move-result v0

    invoke-virtual {p0}, Lengine/sprite/SpriteColision;->getColisionHeight()F

    move-result v1

    add-float/2addr v0, v1

    iget v1, p0, Lengine/sprite/SpriteColision;->destY:F

    add-float/2addr v0, v1

    cmpl-float v0, v0, p3

    if-ltz v0, :cond_4

    .line 230
    invoke-virtual {p0}, Lengine/sprite/SpriteColision;->getOldMapColisionY()F

    move-result v0

    invoke-virtual {p0}, Lengine/sprite/SpriteColision;->getColisionHeight()F

    move-result v1

    add-float/2addr v0, v1

    cmpg-float v0, v0, p3

    if-gtz v0, :cond_4

    .line 232
    invoke-virtual {p0, p1, v3}, Lengine/sprite/SpriteColision;->actionColisonOnSprite(Lengine/sprite/Sprite;I)V

    move v2, v3

    .line 233
    goto :goto_2

    .line 237
    :cond_4
    invoke-virtual {p0}, Lengine/sprite/SpriteColision;->getMapColisionY()F

    move-result v0

    cmpl-float v0, v0, p3

    if-ltz v0, :cond_5

    invoke-virtual {p0}, Lengine/sprite/SpriteColision;->getMapColisionY()F

    move-result v0

    add-float v1, p3, p5

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_5

    .line 239
    invoke-virtual {p0, p1, v4}, Lengine/sprite/SpriteColision;->actionColisonOnSprite(Lengine/sprite/Sprite;I)V

    move v2, v4

    .line 240
    goto :goto_2

    .line 241
    :cond_5
    invoke-virtual {p0}, Lengine/sprite/SpriteColision;->getMapColisionY()F

    move-result v0

    iget v1, p0, Lengine/sprite/SpriteColision;->destY:F

    add-float/2addr v0, v1

    add-float v1, p3, p5

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_6

    .line 242
    invoke-virtual {p0}, Lengine/sprite/SpriteColision;->getOldMapColisionY()F

    move-result v0

    add-float v1, p3, p5

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_6

    .line 244
    invoke-virtual {p0, p1, v3}, Lengine/sprite/SpriteColision;->actionColisonOnSprite(Lengine/sprite/Sprite;I)V

    move v2, v3

    .line 245
    goto :goto_2

    .line 248
    :cond_6
    const/16 v2, 0xc

    goto :goto_2
.end method

.method protected colisionRectLeftRight(IIFFFFI)Z
    .locals 5
    .param p1, "x"    # I
    .param p2, "y"    # I
    .param p3, "brickX"    # F
    .param p4, "brickY"    # F
    .param p5, "brickW"    # F
    .param p6, "brickH"    # F
    .param p7, "elapsedTime"    # I

    .prologue
    const/4 v2, 0x0

    const/4 v1, 0x1

    .line 255
    invoke-virtual {p0}, Lengine/sprite/SpriteColision;->getMapColisionY()F

    move-result v0

    invoke-virtual {p0}, Lengine/sprite/SpriteColision;->getColisionHeight()F

    move-result v3

    add-float/2addr v0, v3

    cmpl-float v0, v0, p4

    if-lez v0, :cond_0

    move v0, v1

    .line 256
    :goto_0
    invoke-virtual {p0}, Lengine/sprite/SpriteColision;->getMapColisionY()F

    move-result v3

    add-float v4, p4, p6

    cmpg-float v3, v3, v4

    if-gez v3, :cond_1

    move v3, v1

    :goto_1
    and-int/2addr v0, v3

    if-eqz v0, :cond_5

    .line 258
    invoke-virtual {p0}, Lengine/sprite/SpriteColision;->getMapColisionX()F

    move-result v0

    invoke-virtual {p0}, Lengine/sprite/SpriteColision;->getColisionWidth()F

    move-result v3

    add-float/2addr v0, v3

    cmpl-float v0, v0, p3

    if-ltz v0, :cond_2

    .line 259
    invoke-virtual {p0}, Lengine/sprite/SpriteColision;->getMapColisionX()F

    move-result v0

    invoke-virtual {p0}, Lengine/sprite/SpriteColision;->getColisionWidth()F

    move-result v3

    add-float/2addr v0, v3

    add-float v3, p3, p5

    cmpg-float v0, v0, v3

    if-gtz v0, :cond_2

    .line 261
    sget-object v0, Lengine/map/TiledMap;->maskVector:Ljava/util/ArrayList;

    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lengine/sprite/Tiled;

    invoke-virtual {v0}, Lengine/sprite/Tiled;->getId()I

    move-result v0

    invoke-virtual {p0, v0, p7, p1, p2}, Lengine/sprite/SpriteColision;->actionColisonRight(IIII)V

    .line 283
    :goto_2
    return v1

    :cond_0
    move v0, v2

    .line 255
    goto :goto_0

    :cond_1
    move v3, v2

    .line 256
    goto :goto_1

    .line 264
    :cond_2
    invoke-virtual {p0}, Lengine/sprite/SpriteColision;->getMapColisionX()F

    move-result v0

    invoke-virtual {p0}, Lengine/sprite/SpriteColision;->getColisionWidth()F

    move-result v3

    add-float/2addr v0, v3

    iget v3, p0, Lengine/sprite/SpriteColision;->destX:F

    add-float/2addr v0, v3

    cmpl-float v0, v0, p3

    if-ltz v0, :cond_3

    .line 265
    invoke-virtual {p0}, Lengine/sprite/SpriteColision;->getOldMapColisionX()F

    move-result v0

    invoke-virtual {p0}, Lengine/sprite/SpriteColision;->getColisionWidth()F

    move-result v3

    add-float/2addr v0, v3

    cmpg-float v0, v0, p3

    if-gtz v0, :cond_3

    .line 266
    sget-object v0, Lengine/map/TiledMap;->maskVector:Ljava/util/ArrayList;

    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lengine/sprite/Tiled;

    invoke-virtual {v0}, Lengine/sprite/Tiled;->getId()I

    move-result v0

    invoke-virtual {p0, v0, p7, p1, p2}, Lengine/sprite/SpriteColision;->actionColisonRight(IIII)V

    goto :goto_2

    .line 271
    :cond_3
    invoke-virtual {p0}, Lengine/sprite/SpriteColision;->getMapColisionX()F

    move-result v0

    cmpl-float v0, v0, p3

    if-ltz v0, :cond_4

    invoke-virtual {p0}, Lengine/sprite/SpriteColision;->getMapColisionX()F

    move-result v0

    add-float v3, p3, p5

    cmpg-float v0, v0, v3

    if-gtz v0, :cond_4

    .line 273
    sget-object v0, Lengine/map/TiledMap;->maskVector:Ljava/util/ArrayList;

    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lengine/sprite/Tiled;

    invoke-virtual {v0}, Lengine/sprite/Tiled;->getId()I

    move-result v0

    invoke-virtual {p0, v0, p7, p1, p2}, Lengine/sprite/SpriteColision;->actionColisonLeft(IIII)V

    goto :goto_2

    .line 276
    :cond_4
    invoke-virtual {p0}, Lengine/sprite/SpriteColision;->getMapColisionX()F

    move-result v0

    iget v3, p0, Lengine/sprite/SpriteColision;->destX:F

    add-float/2addr v0, v3

    add-float v3, p3, p5

    cmpg-float v0, v0, v3

    if-gtz v0, :cond_5

    .line 277
    invoke-virtual {p0}, Lengine/sprite/SpriteColision;->getOldMapColisionX()F

    move-result v0

    add-float v3, p3, p5

    cmpl-float v0, v0, v3

    if-ltz v0, :cond_5

    .line 278
    sget-object v0, Lengine/map/TiledMap;->maskVector:Ljava/util/ArrayList;

    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lengine/sprite/Tiled;

    invoke-virtual {v0}, Lengine/sprite/Tiled;->getId()I

    move-result v0

    invoke-virtual {p0, v0, p7, p1, p2}, Lengine/sprite/SpriteColision;->actionColisonLeft(IIII)V

    goto/16 :goto_2

    :cond_5
    move v1, v2

    .line 283
    goto/16 :goto_2
.end method

.method protected colisionRectLeftRightOnSprite(Lengine/sprite/Sprite;FFFF)I
    .locals 8
    .param p1, "s"    # Lengine/sprite/Sprite;
    .param p2, "brickX"    # F
    .param p3, "brickY"    # F
    .param p4, "brickW"    # F
    .param p5, "brickH"    # F

    .prologue
    const/16 v4, 0xb

    const/high16 v7, 0x40000000    # 2.0f

    const/4 v2, 0x0

    const/4 v3, 0x2

    const/4 v1, 0x1

    .line 181
    invoke-virtual {p0}, Lengine/sprite/SpriteColision;->getMapColisionY()F

    move-result v0

    invoke-virtual {p0}, Lengine/sprite/SpriteColision;->getColisionHeight()F

    move-result v5

    add-float/2addr v0, v5

    cmpl-float v0, v0, p3

    if-ltz v0, :cond_0

    move v0, v1

    .line 182
    :goto_0
    invoke-virtual {p0}, Lengine/sprite/SpriteColision;->getMapColisionY()F

    move-result v5

    add-float v6, p3, p5

    cmpg-float v5, v5, v6

    if-gtz v5, :cond_1

    move v5, v1

    :goto_1
    and-int/2addr v0, v5

    if-eqz v0, :cond_6

    .line 185
    invoke-virtual {p0}, Lengine/sprite/SpriteColision;->getMapColisionX()F

    move-result v0

    invoke-virtual {p0}, Lengine/sprite/SpriteColision;->getColisionWidth()F

    move-result v2

    add-float/2addr v0, v2

    cmpl-float v0, v0, p2

    if-ltz v0, :cond_2

    .line 186
    invoke-virtual {p0}, Lengine/sprite/SpriteColision;->getMapColisionX()F

    move-result v0

    invoke-virtual {p0}, Lengine/sprite/SpriteColision;->getColisionWidth()F

    move-result v2

    add-float/2addr v0, v2

    div-float v2, p4, v7

    add-float/2addr v2, p2

    cmpg-float v0, v0, v2

    if-gtz v0, :cond_2

    .line 188
    invoke-virtual {p0, p1, v1}, Lengine/sprite/SpriteColision;->actionColisonOnSprite(Lengine/sprite/Sprite;I)V

    .line 216
    :goto_2
    return v1

    :cond_0
    move v0, v2

    .line 181
    goto :goto_0

    :cond_1
    move v5, v2

    .line 182
    goto :goto_1

    .line 190
    :cond_2
    invoke-virtual {p0}, Lengine/sprite/SpriteColision;->getMapColisionX()F

    move-result v0

    invoke-virtual {p0}, Lengine/sprite/SpriteColision;->getColisionWidth()F

    move-result v2

    add-float/2addr v0, v2

    iget v2, p0, Lengine/sprite/SpriteColision;->destX:F

    add-float/2addr v0, v2

    cmpl-float v0, v0, p2

    if-ltz v0, :cond_3

    .line 191
    invoke-virtual {p0}, Lengine/sprite/SpriteColision;->getOldMapColisionX()F

    move-result v0

    invoke-virtual {p0}, Lengine/sprite/SpriteColision;->getColisionWidth()F

    move-result v2

    add-float/2addr v0, v2

    cmpg-float v0, v0, p2

    if-gtz v0, :cond_3

    .line 194
    invoke-virtual {p0, p1, v1}, Lengine/sprite/SpriteColision;->actionColisonOnSprite(Lengine/sprite/Sprite;I)V

    goto :goto_2

    .line 198
    :cond_3
    invoke-virtual {p0}, Lengine/sprite/SpriteColision;->getMapColisionX()F

    move-result v0

    div-float v1, p4, v7

    add-float/2addr v1, p2

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_4

    invoke-virtual {p0}, Lengine/sprite/SpriteColision;->getMapColisionX()F

    move-result v0

    cmpl-float v0, v0, p2

    if-ltz v0, :cond_4

    .line 200
    invoke-virtual {p0, p1, v3}, Lengine/sprite/SpriteColision;->actionColisonOnSprite(Lengine/sprite/Sprite;I)V

    move v1, v3

    .line 201
    goto :goto_2

    .line 202
    :cond_4
    invoke-virtual {p0}, Lengine/sprite/SpriteColision;->getMapColisionX()F

    move-result v0

    iget v1, p0, Lengine/sprite/SpriteColision;->destX:F

    add-float/2addr v0, v1

    add-float v1, p2, p4

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_5

    .line 203
    invoke-virtual {p0}, Lengine/sprite/SpriteColision;->getOldMapColisionX()F

    move-result v0

    cmpl-float v0, v0, p2

    if-ltz v0, :cond_5

    .line 205
    invoke-virtual {p0, p1, v3}, Lengine/sprite/SpriteColision;->actionColisonOnSprite(Lengine/sprite/Sprite;I)V

    move v1, v3

    .line 206
    goto :goto_2

    :cond_5
    move v1, v4

    .line 209
    goto :goto_2

    .line 212
    :cond_6
    invoke-virtual {p0}, Lengine/sprite/SpriteColision;->getMapColisionY()F

    move-result v0

    invoke-virtual {p0}, Lengine/sprite/SpriteColision;->getColisionHeight()F

    move-result v1

    add-float/2addr v0, v1

    iget v1, p0, Lengine/sprite/SpriteColision;->destY:F

    add-float/2addr v0, v1

    cmpl-float v0, v0, p3

    if-gez v0, :cond_7

    invoke-virtual {p0}, Lengine/sprite/SpriteColision;->getMapColisionY()F

    move-result v0

    iget v1, p0, Lengine/sprite/SpriteColision;->destY:F

    add-float/2addr v0, v1

    cmpg-float v0, v0, p3

    if-gtz v0, :cond_8

    :cond_7
    move v1, v4

    .line 213
    goto :goto_2

    :cond_8
    move v1, v2

    .line 216
    goto :goto_2
.end method

.method protected finishByPlayer()V
    .locals 1

    .prologue
    .line 167
    const/4 v0, 0x0

    iput-boolean v0, p0, Lengine/sprite/SpriteColision;->inMap:Z

    .line 168
    return-void
.end method

.method protected gravitation(II)V
    .locals 0
    .param p1, "elapsedTime"    # I
    .param p2, "id"    # I

    .prologue
    .line 24
    return-void
.end method

.method protected jump(II)V
    .locals 0
    .param p1, "elapsedTime"    # I
    .param p2, "id"    # I

    .prologue
    .line 25
    return-void
.end method

.method public makeDead()V
    .locals 1

    .prologue
    .line 172
    const/4 v0, 0x1

    iput-boolean v0, p0, Lengine/sprite/SpriteColision;->deadAnim:Z

    .line 173
    const/high16 v0, -0x3f800000    # -4.0f

    iput v0, p0, Lengine/sprite/SpriteColision;->a:F

    .line 174
    return-void
.end method

.method protected setXYonanySprite(II)V
    .locals 0
    .param p1, "elapsedTime"    # I
    .param p2, "id"    # I

    .prologue
    .line 27
    return-void
.end method

.method protected startColision(I)V
    .locals 0
    .param p1, "elapsedTime"    # I

    .prologue
    .line 336
    return-void
.end method

.method protected updateAction(II)V
    .locals 0
    .param p1, "elapsedTime"    # I
    .param p2, "id"    # I

    .prologue
    .line 23
    return-void
.end method

.method protected updateMe(II)V
    .locals 3
    .param p1, "elapsedTime"    # I
    .param p2, "id"    # I

    .prologue
    const/4 v2, 0x0

    .line 113
    invoke-virtual {p0, p1, p2}, Lengine/sprite/SpriteColision;->updateStart(II)V

    .line 116
    iget v0, p0, Lengine/sprite/SpriteColision;->life:I

    if-lez v0, :cond_0

    .line 118
    invoke-virtual {p0, p1, p2}, Lengine/sprite/SpriteColision;->updateAction(II)V

    .line 122
    :cond_0
    invoke-virtual {p0, p1, p2}, Lengine/sprite/SpriteColision;->gravitation(II)V

    .line 123
    invoke-virtual {p0}, Lengine/sprite/SpriteColision;->getObY()F

    move-result v0

    invoke-static {}, Lengine/map/TiledMap;->getPxH()I

    move-result v1

    int-to-float v1, v1

    cmpl-float v0, v0, v1

    if-lez v0, :cond_1

    .line 124
    invoke-virtual {p0}, Lengine/sprite/SpriteColision;->finishByPlayer()V

    .line 126
    :cond_1
    iget v0, p0, Lengine/sprite/SpriteColision;->life:I

    if-lez v0, :cond_5

    .line 129
    invoke-virtual {p0, p1, p2}, Lengine/sprite/SpriteColision;->colisionOnSprites(II)V

    .line 132
    invoke-virtual {p0, p1, p2}, Lengine/sprite/SpriteColision;->jump(II)V

    .line 134
    invoke-virtual {p0, p1}, Lengine/sprite/SpriteColision;->colisionOnMask(I)V

    .line 140
    invoke-virtual {p0, p1, p2}, Lengine/sprite/SpriteColision;->setXYonanySprite(II)V

    .line 144
    invoke-virtual {p0, p1}, Lengine/sprite/SpriteColision;->colisionPlus(I)V

    .line 147
    invoke-virtual {p0, p1, p2}, Lengine/sprite/SpriteColision;->colisionOnCanvasAndMoveMap(II)V

    .line 149
    iget v0, p0, Lengine/sprite/SpriteColision;->destY:F

    cmpl-float v0, v0, v2

    if-eqz v0, :cond_2

    iget v0, p0, Lengine/sprite/SpriteColision;->destY:F

    iput v0, p0, Lengine/sprite/SpriteColision;->destYB:F

    .line 150
    :cond_2
    iget v0, p0, Lengine/sprite/SpriteColision;->sumaSpadania:F

    iget v1, p0, Lengine/sprite/SpriteColision;->destY:F

    add-float/2addr v0, v1

    iput v0, p0, Lengine/sprite/SpriteColision;->sumaSpadania:F

    .line 151
    iput v2, p0, Lengine/sprite/SpriteColision;->destY:F

    .line 152
    iput v2, p0, Lengine/sprite/SpriteColision;->destX:F

    .line 155
    iget v0, p0, Lengine/sprite/SpriteColision;->oldObY:F

    float-to-int v0, v0

    iget v1, p0, Lengine/sprite/SpriteColision;->oby:F

    float-to-int v1, v1

    if-eq v0, v1, :cond_3

    iget v0, p0, Lengine/sprite/SpriteColision;->oby:F

    iput v0, p0, Lengine/sprite/SpriteColision;->oldObY:F

    .line 156
    :cond_3
    iget v0, p0, Lengine/sprite/SpriteColision;->oldObX:F

    float-to-int v0, v0

    iget v1, p0, Lengine/sprite/SpriteColision;->obx:F

    float-to-int v1, v1

    if-eq v0, v1, :cond_4

    iget v0, p0, Lengine/sprite/SpriteColision;->obx:F

    iput v0, p0, Lengine/sprite/SpriteColision;->oldObX:F

    .line 164
    :cond_4
    :goto_0
    return-void

    .line 159
    :cond_5
    invoke-virtual {p0, p1}, Lengine/sprite/SpriteColision;->changeY(I)V

    goto :goto_0
.end method

.method protected updateStart(II)V
    .locals 0
    .param p1, "elapsedTime"    # I
    .param p2, "id"    # I

    .prologue
    .line 22
    return-void
.end method
