.class public abstract Lengine/sprite/Sprite;
.super Ljava/lang/Object;
.source "Sprite.java"


# instance fields
.field protected Event:Lengine/sprite/Sprite;

.field protected alignX:I

.field protected alignY:I

.field protected allAnimationTime:I

.field protected animations:Ljava/util/Hashtable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Hashtable",
            "<",
            "Ljava/lang/String;",
            "Lengine/sprite/Animation;",
            ">;"
        }
    .end annotation
.end field

.field protected colisionDestX:F

.field protected colisionDestXSprite:F

.field protected colisionDestY:F

.field protected colisionDestYSprite:F

.field protected colisionH:F

.field protected colisionHSprite:F

.field protected colisionW:F

.field protected colisionWSprite:F

.field protected collideRect:Landroid/graphics/Rect;

.field protected context:Landroid/content/Context;

.field protected currentAnimation:Lengine/sprite/Animation;

.field protected deadAnim:Z

.field protected destX:F

.field protected destY:F

.field protected destYB:F

.field protected height:F

.field protected hidden:Z

.field protected idAnim:I

.field protected idINVector:I

.field protected idSfx:Ljava/lang/Integer;

.field protected idStatic:I

.field protected idStaticEvent:[I

.field protected inMap:Z

.field protected inScreen:Z

.field protected initialized:Z

.field protected life:I

.field protected mobx:F

.field protected moby:F

.field protected obx:F

.field protected oby:F

.field protected oldObX:F

.field protected oldObY:F

.field protected theid:I

.field protected trafiony:Z

.field protected width:F

.field protected zabrane:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;IFFII)V
    .locals 5
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "theid"    # I
    .param p3, "posx"    # F
    .param p4, "posy"    # F
    .param p5, "idInVector"    # I
    .param p6, "idStatic"    # I

    .prologue
    const/4 v4, 0x1

    const/high16 v3, -0x40800000    # -1.0f

    const/4 v2, 0x0

    const/4 v1, 0x0

    .line 79
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    iput-boolean v1, p0, Lengine/sprite/Sprite;->deadAnim:Z

    .line 21
    new-instance v0, Ljava/util/Hashtable;

    invoke-direct {v0}, Ljava/util/Hashtable;-><init>()V

    iput-object v0, p0, Lengine/sprite/Sprite;->animations:Ljava/util/Hashtable;

    .line 23
    iput-boolean v4, p0, Lengine/sprite/Sprite;->inMap:Z

    iput-boolean v1, p0, Lengine/sprite/Sprite;->zabrane:Z

    iput-boolean v1, p0, Lengine/sprite/Sprite;->trafiony:Z

    iput-boolean v1, p0, Lengine/sprite/Sprite;->inScreen:Z

    .line 25
    iput v1, p0, Lengine/sprite/Sprite;->alignX:I

    iput v1, p0, Lengine/sprite/Sprite;->alignY:I

    .line 33
    iput v3, p0, Lengine/sprite/Sprite;->obx:F

    iget v0, p0, Lengine/sprite/Sprite;->obx:F

    iput v0, p0, Lengine/sprite/Sprite;->oldObX:F

    .line 34
    iput v3, p0, Lengine/sprite/Sprite;->oby:F

    iput v2, p0, Lengine/sprite/Sprite;->destYB:F

    iget v0, p0, Lengine/sprite/Sprite;->oby:F

    iput v0, p0, Lengine/sprite/Sprite;->oldObY:F

    .line 36
    iput v2, p0, Lengine/sprite/Sprite;->width:F

    .line 37
    iput v2, p0, Lengine/sprite/Sprite;->height:F

    .line 39
    iput v2, p0, Lengine/sprite/Sprite;->colisionDestX:F

    iput v2, p0, Lengine/sprite/Sprite;->colisionDestY:F

    iput v2, p0, Lengine/sprite/Sprite;->colisionW:F

    .line 40
    iput v2, p0, Lengine/sprite/Sprite;->colisionH:F

    iput v2, p0, Lengine/sprite/Sprite;->colisionDestXSprite:F

    iput v2, p0, Lengine/sprite/Sprite;->colisionDestYSprite:F

    iput v2, p0, Lengine/sprite/Sprite;->colisionWSprite:F

    iput v2, p0, Lengine/sprite/Sprite;->colisionHSprite:F

    .line 43
    const/4 v0, 0x0

    iput-object v0, p0, Lengine/sprite/Sprite;->idSfx:Ljava/lang/Integer;

    .line 46
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0, v1, v1, v1, v1}, Landroid/graphics/Rect;-><init>(IIII)V

    iput-object v0, p0, Lengine/sprite/Sprite;->collideRect:Landroid/graphics/Rect;

    .line 48
    iput-boolean v1, p0, Lengine/sprite/Sprite;->initialized:Z

    .line 49
    iput-boolean v1, p0, Lengine/sprite/Sprite;->hidden:Z

    .line 52
    iput v1, p0, Lengine/sprite/Sprite;->allAnimationTime:I

    iput v1, p0, Lengine/sprite/Sprite;->idINVector:I

    iput v1, p0, Lengine/sprite/Sprite;->idStatic:I

    .line 53
    iput v1, p0, Lengine/sprite/Sprite;->idAnim:I

    .line 54
    new-array v0, v4, [I

    iput-object v0, p0, Lengine/sprite/Sprite;->idStaticEvent:[I

    .line 81
    iput p2, p0, Lengine/sprite/Sprite;->theid:I

    .line 82
    iput p3, p0, Lengine/sprite/Sprite;->mobx:F

    .line 83
    iput p4, p0, Lengine/sprite/Sprite;->moby:F

    .line 84
    float-to-int v0, p3

    invoke-static {p6, v0}, Lengine/cache/LoadMapBitmap;->getXAlign(II)I

    move-result v0

    int-to-float v0, v0

    iput v0, p0, Lengine/sprite/Sprite;->obx:F

    .line 85
    float-to-int v0, p4

    invoke-static {p6, v0}, Lengine/cache/LoadMapBitmap;->getYAlign(II)I

    move-result v0

    int-to-float v0, v0

    iput v0, p0, Lengine/sprite/Sprite;->oby:F

    .line 86
    iget v0, p0, Lengine/sprite/Sprite;->obx:F

    iput v0, p0, Lengine/sprite/Sprite;->oldObX:F

    .line 87
    iget v0, p0, Lengine/sprite/Sprite;->oby:F

    iput v0, p0, Lengine/sprite/Sprite;->oldObY:F

    .line 88
    iput v2, p0, Lengine/sprite/Sprite;->colisionDestX:F

    .line 89
    iput v2, p0, Lengine/sprite/Sprite;->colisionDestY:F

    .line 90
    iput p5, p0, Lengine/sprite/Sprite;->idINVector:I

    .line 91
    iput p6, p0, Lengine/sprite/Sprite;->idStatic:I

    .line 92
    iput-object p1, p0, Lengine/sprite/Sprite;->context:Landroid/content/Context;

    .line 93
    invoke-virtual {p0, v1}, Lengine/sprite/Sprite;->setWH(I)V

    .line 94
    invoke-virtual {p0, v1}, Lengine/sprite/Sprite;->setColisionWH(I)V

    .line 95
    invoke-virtual {p0, v1}, Lengine/sprite/Sprite;->setColisionWHSprite(I)V

    .line 96
    iput-boolean v1, p0, Lengine/sprite/Sprite;->initialized:Z

    .line 97
    const/16 v0, 0x64

    iput v0, p0, Lengine/sprite/Sprite;->life:I

    .line 98
    return-void
.end method


# virtual methods
.method public changeLife(I)V
    .locals 1
    .param p1, "dist"    # I

    .prologue
    .line 439
    iget v0, p0, Lengine/sprite/Sprite;->life:I

    add-int/2addr v0, p1

    iput v0, p0, Lengine/sprite/Sprite;->life:I

    .line 445
    return-void
.end method

.method protected colisionOnMask(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V
    .locals 13
    .param p1, "cv"    # Landroid/graphics/Canvas;
    .param p2, "paint"    # Landroid/graphics/Paint;

    .prologue
    const/high16 v12, 0x3f800000    # 1.0f

    .line 474
    invoke-virtual {p0}, Lengine/sprite/Sprite;->getObX()F

    move-result v0

    sget v1, Lengine/map/TiledMap;->pxWoneBrick:I

    int-to-float v1, v1

    div-float/2addr v0, v1

    float-to-int v7, v0

    .line 475
    .local v7, "idXmask":I
    invoke-virtual {p0}, Lengine/sprite/Sprite;->getObY()F

    move-result v0

    sget v1, Lengine/map/TiledMap;->pxHoneBrick:I

    int-to-float v1, v1

    div-float/2addr v0, v1

    float-to-int v8, v0

    .line 476
    .local v8, "idYmask":I
    invoke-virtual {p0}, Lengine/sprite/Sprite;->getWidth()F

    move-result v0

    sget v1, Lengine/map/TiledMap;->pxWoneBrick:I

    int-to-float v1, v1

    div-float/2addr v0, v1

    float-to-int v9, v0

    .line 477
    .local v9, "w":I
    invoke-virtual {p0}, Lengine/sprite/Sprite;->getHeight()F

    move-result v0

    sget v1, Lengine/map/TiledMap;->pxHoneBrick:I

    int-to-float v1, v1

    div-float/2addr v0, v1

    float-to-int v6, v0

    .line 479
    .local v6, "h":I
    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 481
    const v0, -0xff0100

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 483
    add-int/lit8 v11, v8, 0x1

    .local v11, "y":I
    :goto_0
    add-int v0, v8, v6

    if-le v11, v0, :cond_0

    .line 507
    const/16 v0, -0x100

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 509
    move v10, v7

    .local v10, "x":I
    :goto_1
    add-int v0, v7, v9

    if-le v10, v0, :cond_2

    .line 534
    return-void

    .line 485
    .end local v10    # "x":I
    :cond_0
    sget-object v0, Lengine/map/TiledMap;->maskVector:Ljava/util/ArrayList;

    invoke-virtual {v0, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lengine/sprite/Tiled;

    invoke-virtual {v0}, Lengine/sprite/Tiled;->getX()I

    move-result v0

    int-to-float v0, v0

    .line 486
    sget v1, Lengine/map/TiledMap;->pxM:F

    sub-float v1, v0, v1

    sget-object v0, Lengine/map/TiledMap;->maskVector:Ljava/util/ArrayList;

    invoke-virtual {v0, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lengine/sprite/Tiled;

    .line 487
    invoke-virtual {v0}, Lengine/sprite/Tiled;->getY()I

    move-result v0

    int-to-float v0, v0

    .line 488
    sget v2, Lengine/map/TiledMap;->pyM:F

    sub-float/2addr v0, v2

    sget v2, Lengine/map/TiledMap;->startMapY:I

    int-to-float v2, v2

    add-float/2addr v2, v0

    sget-object v0, Lengine/map/TiledMap;->maskVector:Ljava/util/ArrayList;

    .line 489
    invoke-virtual {v0, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lengine/sprite/Tiled;

    invoke-virtual {v0}, Lengine/sprite/Tiled;->getX()I

    move-result v0

    .line 490
    sget v3, Lengine/map/TiledMap;->pxWoneBrick:I

    add-int/2addr v0, v3

    int-to-float v0, v0

    sget v3, Lengine/map/TiledMap;->pxM:F

    sub-float v3, v0, v3

    sget-object v0, Lengine/map/TiledMap;->maskVector:Ljava/util/ArrayList;

    .line 491
    invoke-virtual {v0, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lengine/sprite/Tiled;

    invoke-virtual {v0}, Lengine/sprite/Tiled;->getY()I

    move-result v0

    .line 492
    sget v4, Lengine/map/TiledMap;->pxHoneBrick:I

    add-int/2addr v0, v4

    int-to-float v0, v0

    sget v4, Lengine/map/TiledMap;->pyM:F

    sub-float/2addr v0, v4

    sget v4, Lengine/map/TiledMap;->startMapY:I

    int-to-float v4, v4

    add-float/2addr v4, v0

    move-object v0, p1

    move-object v5, p2

    .line 485
    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 495
    add-int v1, v7, v9

    sget-object v0, Lengine/map/TiledMap;->maskVector:Ljava/util/ArrayList;

    invoke-virtual {v0, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge v1, v0, :cond_1

    .line 496
    sget-object v0, Lengine/map/TiledMap;->maskVector:Ljava/util/ArrayList;

    invoke-virtual {v0, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    add-int v1, v7, v9

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lengine/sprite/Tiled;

    invoke-virtual {v0}, Lengine/sprite/Tiled;->getX()I

    move-result v0

    int-to-float v0, v0

    .line 497
    sget v1, Lengine/map/TiledMap;->pxM:F

    sub-float v1, v0, v1

    .line 498
    sget-object v0, Lengine/map/TiledMap;->maskVector:Ljava/util/ArrayList;

    invoke-virtual {v0, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    add-int v2, v7, v9

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lengine/sprite/Tiled;

    invoke-virtual {v0}, Lengine/sprite/Tiled;->getY()I

    move-result v0

    int-to-float v0, v0

    .line 499
    sget v2, Lengine/map/TiledMap;->pyM:F

    .line 498
    sub-float/2addr v0, v2

    .line 499
    sget v2, Lengine/map/TiledMap;->startMapY:I

    int-to-float v2, v2

    .line 498
    add-float/2addr v2, v0

    .line 500
    sget-object v0, Lengine/map/TiledMap;->maskVector:Ljava/util/ArrayList;

    invoke-virtual {v0, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    add-int v3, v7, v9

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lengine/sprite/Tiled;

    invoke-virtual {v0}, Lengine/sprite/Tiled;->getX()I

    move-result v0

    .line 501
    sget v3, Lengine/map/TiledMap;->pxWoneBrick:I

    .line 500
    add-int/2addr v0, v3

    int-to-float v0, v0

    .line 501
    sget v3, Lengine/map/TiledMap;->pxM:F

    .line 500
    sub-float v3, v0, v3

    .line 502
    sget-object v0, Lengine/map/TiledMap;->maskVector:Ljava/util/ArrayList;

    invoke-virtual {v0, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    add-int v4, v7, v9

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lengine/sprite/Tiled;

    invoke-virtual {v0}, Lengine/sprite/Tiled;->getY()I

    move-result v0

    int-to-float v0, v0

    .line 503
    sget v4, Lengine/map/TiledMap;->pyM:F

    .line 502
    sub-float/2addr v0, v4

    .line 503
    sget v4, Lengine/map/TiledMap;->pxHoneBrick:I

    int-to-float v4, v4

    .line 502
    add-float/2addr v0, v4

    .line 504
    sget v4, Lengine/map/TiledMap;->startMapY:I

    int-to-float v4, v4

    .line 502
    add-float/2addr v4, v0

    move-object v0, p1

    move-object v5, p2

    .line 496
    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 483
    :cond_1
    add-int/lit8 v11, v11, 0x1

    goto/16 :goto_0

    .line 511
    .restart local v10    # "x":I
    :cond_2
    sget-object v0, Lengine/map/TiledMap;->maskVector:Ljava/util/ArrayList;

    invoke-virtual {v0, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lengine/sprite/Tiled;

    invoke-virtual {v0}, Lengine/sprite/Tiled;->getX()I

    move-result v0

    int-to-float v0, v0

    .line 512
    sget v1, Lengine/map/TiledMap;->pxM:F

    sub-float/2addr v0, v1

    add-float v1, v0, v12

    sget-object v0, Lengine/map/TiledMap;->maskVector:Ljava/util/ArrayList;

    invoke-virtual {v0, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lengine/sprite/Tiled;

    .line 513
    invoke-virtual {v0}, Lengine/sprite/Tiled;->getY()I

    move-result v0

    .line 514
    add-int/lit8 v0, v0, 0x1

    int-to-float v0, v0

    sget v2, Lengine/map/TiledMap;->pyM:F

    sub-float/2addr v0, v2

    sget v2, Lengine/map/TiledMap;->startMapY:I

    int-to-float v2, v2

    add-float/2addr v2, v0

    .line 515
    sget-object v0, Lengine/map/TiledMap;->maskVector:Ljava/util/ArrayList;

    invoke-virtual {v0, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lengine/sprite/Tiled;

    invoke-virtual {v0}, Lengine/sprite/Tiled;->getX()I

    move-result v0

    .line 516
    sget v3, Lengine/map/TiledMap;->pxWoneBrick:I

    .line 515
    add-int/2addr v0, v3

    int-to-float v0, v0

    .line 516
    sget v3, Lengine/map/TiledMap;->pxM:F

    .line 515
    sub-float/2addr v0, v3

    sub-float v3, v0, v12

    .line 517
    sget-object v0, Lengine/map/TiledMap;->maskVector:Ljava/util/ArrayList;

    invoke-virtual {v0, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lengine/sprite/Tiled;

    invoke-virtual {v0}, Lengine/sprite/Tiled;->getY()I

    move-result v0

    .line 518
    sget v4, Lengine/map/TiledMap;->pxHoneBrick:I

    .line 517
    add-int/2addr v0, v4

    add-int/lit8 v0, v0, -0x1

    int-to-float v0, v0

    .line 518
    sget v4, Lengine/map/TiledMap;->pyM:F

    .line 517
    sub-float/2addr v0, v4

    .line 519
    sget v4, Lengine/map/TiledMap;->startMapY:I

    int-to-float v4, v4

    .line 517
    add-float/2addr v4, v0

    move-object v0, p1

    move-object v5, p2

    .line 511
    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 521
    add-int v0, v8, v6

    add-int/lit8 v0, v0, 0x1

    sget-object v1, Lengine/map/TiledMap;->maskVector:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_3

    .line 522
    sget-object v0, Lengine/map/TiledMap;->maskVector:Ljava/util/ArrayList;

    add-int v1, v8, v6

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lengine/sprite/Tiled;

    invoke-virtual {v0}, Lengine/sprite/Tiled;->getX()I

    move-result v0

    int-to-float v0, v0

    .line 523
    sget v1, Lengine/map/TiledMap;->pxM:F

    sub-float/2addr v0, v1

    add-float v1, v0, v12

    sget-object v0, Lengine/map/TiledMap;->maskVector:Ljava/util/ArrayList;

    .line 524
    add-int v2, v8, v6

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lengine/sprite/Tiled;

    invoke-virtual {v0}, Lengine/sprite/Tiled;->getY()I

    move-result v0

    .line 525
    add-int/lit8 v0, v0, 0x1

    int-to-float v0, v0

    sget v2, Lengine/map/TiledMap;->pyM:F

    sub-float/2addr v0, v2

    sget v2, Lengine/map/TiledMap;->startMapY:I

    int-to-float v2, v2

    add-float/2addr v2, v0

    .line 526
    sget-object v0, Lengine/map/TiledMap;->maskVector:Ljava/util/ArrayList;

    add-int v3, v8, v6

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lengine/sprite/Tiled;

    invoke-virtual {v0}, Lengine/sprite/Tiled;->getX()I

    move-result v0

    .line 527
    sget v3, Lengine/map/TiledMap;->pxWoneBrick:I

    .line 526
    add-int/2addr v0, v3

    int-to-float v0, v0

    .line 527
    sget v3, Lengine/map/TiledMap;->pxM:F

    .line 526
    sub-float/2addr v0, v3

    sub-float v3, v0, v12

    .line 528
    sget-object v0, Lengine/map/TiledMap;->maskVector:Ljava/util/ArrayList;

    add-int v4, v8, v6

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lengine/sprite/Tiled;

    invoke-virtual {v0}, Lengine/sprite/Tiled;->getY()I

    move-result v0

    .line 529
    sget v4, Lengine/map/TiledMap;->pxHoneBrick:I

    .line 528
    add-int/2addr v0, v4

    add-int/lit8 v0, v0, -0x1

    int-to-float v0, v0

    .line 529
    sget v4, Lengine/map/TiledMap;->pyM:F

    .line 528
    sub-float/2addr v0, v4

    .line 530
    sget v4, Lengine/map/TiledMap;->startMapY:I

    int-to-float v4, v4

    .line 528
    add-float/2addr v4, v0

    move-object v0, p1

    move-object v5, p2

    .line 522
    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 509
    :cond_3
    add-int/lit8 v10, v10, 0x1

    goto/16 :goto_1
.end method

.method public distObX(F)V
    .locals 1
    .param p1, "x"    # F

    .prologue
    .line 367
    iget v0, p0, Lengine/sprite/Sprite;->obx:F

    add-float/2addr v0, p1

    iput v0, p0, Lengine/sprite/Sprite;->obx:F

    .line 368
    return-void
.end method

.method public distObY(F)V
    .locals 1
    .param p1, "y"    # F

    .prologue
    .line 371
    iget v0, p0, Lengine/sprite/Sprite;->oby:F

    add-float/2addr v0, p1

    iput v0, p0, Lengine/sprite/Sprite;->oby:F

    .line 372
    return-void
.end method

.method public draw(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V
    .locals 2
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "paint"    # Landroid/graphics/Paint;

    .prologue
    .line 180
    iget-boolean v0, p0, Lengine/sprite/Sprite;->inMap:Z

    if-eqz v0, :cond_0

    .line 181
    invoke-virtual {p0}, Lengine/sprite/Sprite;->getX()F

    move-result v0

    iget v1, p0, Lengine/sprite/Sprite;->width:F

    add-float/2addr v0, v1

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_1

    invoke-virtual {p0}, Lengine/sprite/Sprite;->getX()F

    move-result v0

    sget v1, Lengine/game/logic/GameManager;->canvasW:I

    int-to-float v1, v1

    cmpg-float v0, v0, v1

    if-gez v0, :cond_1

    .line 182
    const/4 v0, 0x1

    iput-boolean v0, p0, Lengine/sprite/Sprite;->inScreen:Z

    .line 183
    invoke-virtual {p0, p1, p2}, Lengine/sprite/Sprite;->drawMe(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V

    .line 184
    invoke-virtual {p0, p1, p2}, Lengine/sprite/Sprite;->drawMore(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V

    .line 190
    :cond_0
    :goto_0
    return-void

    .line 187
    :cond_1
    const/4 v0, 0x0

    iput-boolean v0, p0, Lengine/sprite/Sprite;->inScreen:Z

    goto :goto_0
.end method

.method public drawMask(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V
    .locals 9
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "paint"    # Landroid/graphics/Paint;

    .prologue
    const/16 v8, 0xff

    const/16 v7, 0x64

    const/4 v6, 0x0

    .line 451
    invoke-static {v7, v6, v8, v6}, Landroid/graphics/Color;->argb(IIII)I

    move-result v0

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 452
    invoke-virtual {p0}, Lengine/sprite/Sprite;->getColisionX()F

    move-result v1

    invoke-virtual {p0}, Lengine/sprite/Sprite;->getColisionY()F

    move-result v2

    invoke-virtual {p0}, Lengine/sprite/Sprite;->getColisionX()F

    move-result v0

    .line 453
    invoke-virtual {p0}, Lengine/sprite/Sprite;->getColisionWidth()F

    move-result v3

    add-float/2addr v3, v0

    invoke-virtual {p0}, Lengine/sprite/Sprite;->getColisionY()F

    move-result v0

    invoke-virtual {p0}, Lengine/sprite/Sprite;->getColisionHeight()F

    move-result v4

    add-float/2addr v4, v0

    move-object v0, p1

    move-object v5, p2

    .line 452
    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 455
    invoke-static {v7, v6, v6, v8}, Landroid/graphics/Color;->argb(IIII)I

    move-result v0

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 456
    invoke-virtual {p0}, Lengine/sprite/Sprite;->getColisionXSprite()F

    move-result v1

    invoke-virtual {p0}, Lengine/sprite/Sprite;->getColisionYSprite()F

    move-result v2

    invoke-virtual {p0}, Lengine/sprite/Sprite;->getColisionXSprite()F

    move-result v0

    .line 457
    invoke-virtual {p0}, Lengine/sprite/Sprite;->getColisionWidthSprite()F

    move-result v3

    add-float/2addr v3, v0

    invoke-virtual {p0}, Lengine/sprite/Sprite;->getColisionYSprite()F

    move-result v0

    invoke-virtual {p0}, Lengine/sprite/Sprite;->getColisionHeightSprite()F

    move-result v4

    add-float/2addr v4, v0

    move-object v0, p1

    move-object v5, p2

    .line 456
    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 459
    invoke-static {v6, v6, v6}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 460
    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 469
    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 470
    return-void
.end method

.method protected drawMe(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V
    .locals 3
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "paint"    # Landroid/graphics/Paint;

    .prologue
    .line 151
    .line 152
    invoke-static {}, Lengine/cache/LoadMapBitmap;->getBitmapsSprite()Ljava/util/ArrayList;

    move-result-object v0

    iget v1, p0, Lengine/sprite/Sprite;->theid:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    iget v1, p0, Lengine/sprite/Sprite;->idAnim:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    .line 153
    invoke-virtual {p0}, Lengine/sprite/Sprite;->getX()F

    move-result v1

    invoke-virtual {p0}, Lengine/sprite/Sprite;->getY()F

    move-result v2

    .line 151
    invoke-virtual {p1, v0, v1, v2, p2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 154
    return-void
.end method

.method protected drawMore(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V
    .locals 0
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "paint"    # Landroid/graphics/Paint;

    .prologue
    .line 194
    return-void
.end method

.method public getColisionHeight()F
    .locals 1

    .prologue
    .line 423
    iget v0, p0, Lengine/sprite/Sprite;->colisionH:F

    return v0
.end method

.method public getColisionHeightSprite()F
    .locals 1

    .prologue
    .line 431
    iget v0, p0, Lengine/sprite/Sprite;->colisionHSprite:F

    return v0
.end method

.method public getColisionWidth()F
    .locals 1

    .prologue
    .line 419
    iget v0, p0, Lengine/sprite/Sprite;->colisionW:F

    return v0
.end method

.method public getColisionWidthSprite()F
    .locals 1

    .prologue
    .line 427
    iget v0, p0, Lengine/sprite/Sprite;->colisionWSprite:F

    return v0
.end method

.method public getColisionX()F
    .locals 2

    .prologue
    .line 348
    invoke-virtual {p0}, Lengine/sprite/Sprite;->getX()F

    move-result v0

    iget v1, p0, Lengine/sprite/Sprite;->colisionDestX:F

    add-float/2addr v0, v1

    return v0
.end method

.method public getColisionXSprite()F
    .locals 2

    .prologue
    .line 352
    invoke-virtual {p0}, Lengine/sprite/Sprite;->getX()F

    move-result v0

    iget v1, p0, Lengine/sprite/Sprite;->colisionDestXSprite:F

    add-float/2addr v0, v1

    return v0
.end method

.method public getColisionY()F
    .locals 2

    .prologue
    .line 323
    invoke-virtual {p0}, Lengine/sprite/Sprite;->getY()F

    move-result v0

    iget v1, p0, Lengine/sprite/Sprite;->colisionDestY:F

    add-float/2addr v0, v1

    return v0
.end method

.method public getColisionYSprite()F
    .locals 2

    .prologue
    .line 327
    invoke-virtual {p0}, Lengine/sprite/Sprite;->getY()F

    move-result v0

    iget v1, p0, Lengine/sprite/Sprite;->colisionDestYSprite:F

    add-float/2addr v0, v1

    return v0
.end method

.method public getCollideRect()Landroid/graphics/Rect;
    .locals 1

    .prologue
    .line 435
    iget-object v0, p0, Lengine/sprite/Sprite;->collideRect:Landroid/graphics/Rect;

    return-object v0
.end method

.method public getDestyX()F
    .locals 1

    .prologue
    .line 399
    iget v0, p0, Lengine/sprite/Sprite;->destX:F

    return v0
.end method

.method public getDestyY()F
    .locals 1

    .prologue
    .line 407
    iget v0, p0, Lengine/sprite/Sprite;->destY:F

    return v0
.end method

.method public getHeight()F
    .locals 1

    .prologue
    .line 415
    iget v0, p0, Lengine/sprite/Sprite;->height:F

    return v0
.end method

.method public getId()I
    .locals 1

    .prologue
    .line 205
    iget v0, p0, Lengine/sprite/Sprite;->theid:I

    return v0
.end method

.method public getIdAnim()I
    .locals 1

    .prologue
    .line 209
    iget v0, p0, Lengine/sprite/Sprite;->idAnim:I

    return v0
.end method

.method public getIdInStatic()I
    .locals 1

    .prologue
    .line 274
    iget v0, p0, Lengine/sprite/Sprite;->idStatic:I

    return v0
.end method

.method public getInMap()Z
    .locals 1

    .prologue
    .line 266
    iget-boolean v0, p0, Lengine/sprite/Sprite;->inMap:Z

    return v0
.end method

.method public getLive()I
    .locals 1

    .prologue
    .line 230
    iget v0, p0, Lengine/sprite/Sprite;->life:I

    return v0
.end method

.method public getMapColisionX()F
    .locals 2

    .prologue
    .line 309
    iget v0, p0, Lengine/sprite/Sprite;->obx:F

    iget v1, p0, Lengine/sprite/Sprite;->colisionDestX:F

    add-float/2addr v0, v1

    return v0
.end method

.method public getMapColisionXSprite()F
    .locals 2

    .prologue
    .line 313
    iget v0, p0, Lengine/sprite/Sprite;->obx:F

    iget v1, p0, Lengine/sprite/Sprite;->colisionDestXSprite:F

    add-float/2addr v0, v1

    return v0
.end method

.method public getMapColisionY()F
    .locals 2

    .prologue
    .line 299
    iget v0, p0, Lengine/sprite/Sprite;->oby:F

    iget v1, p0, Lengine/sprite/Sprite;->colisionDestY:F

    add-float/2addr v0, v1

    return v0
.end method

.method public getMapColisionYSprite()F
    .locals 2

    .prologue
    .line 302
    iget v0, p0, Lengine/sprite/Sprite;->oby:F

    iget v1, p0, Lengine/sprite/Sprite;->colisionDestYSprite:F

    add-float/2addr v0, v1

    return v0
.end method

.method public getObX()F
    .locals 1

    .prologue
    .line 377
    iget v0, p0, Lengine/sprite/Sprite;->obx:F

    return v0
.end method

.method public getObY()F
    .locals 1

    .prologue
    .line 389
    iget v0, p0, Lengine/sprite/Sprite;->oby:F

    return v0
.end method

.method public getObYSprite()F
    .locals 2

    .prologue
    .line 341
    invoke-virtual {p0}, Lengine/sprite/Sprite;->getObY()F

    move-result v0

    iget v1, p0, Lengine/sprite/Sprite;->colisionDestYSprite:F

    add-float/2addr v0, v1

    return v0
.end method

.method public getOldColisionX()F
    .locals 2

    .prologue
    .line 356
    invoke-virtual {p0}, Lengine/sprite/Sprite;->getOldX()F

    move-result v0

    iget v1, p0, Lengine/sprite/Sprite;->colisionDestX:F

    add-float/2addr v0, v1

    return v0
.end method

.method public getOldColisionXSprite()F
    .locals 2

    .prologue
    .line 360
    invoke-virtual {p0}, Lengine/sprite/Sprite;->getOldX()F

    move-result v0

    iget v1, p0, Lengine/sprite/Sprite;->colisionDestXSprite:F

    add-float/2addr v0, v1

    return v0
.end method

.method public getOldColisionY()F
    .locals 2

    .prologue
    .line 331
    invoke-virtual {p0}, Lengine/sprite/Sprite;->getOldY()F

    move-result v0

    iget v1, p0, Lengine/sprite/Sprite;->colisionDestY:F

    add-float/2addr v0, v1

    return v0
.end method

.method public getOldColisionYSprite()F
    .locals 2

    .prologue
    .line 335
    invoke-virtual {p0}, Lengine/sprite/Sprite;->getOldY()F

    move-result v0

    iget v1, p0, Lengine/sprite/Sprite;->colisionDestYSprite:F

    add-float/2addr v0, v1

    return v0
.end method

.method public getOldMapColisionX()F
    .locals 2

    .prologue
    .line 317
    iget v0, p0, Lengine/sprite/Sprite;->oldObX:F

    iget v1, p0, Lengine/sprite/Sprite;->colisionDestX:F

    add-float/2addr v0, v1

    return v0
.end method

.method public getOldMapColisionY()F
    .locals 2

    .prologue
    .line 305
    iget v0, p0, Lengine/sprite/Sprite;->oldObY:F

    iget v1, p0, Lengine/sprite/Sprite;->colisionDestY:F

    add-float/2addr v0, v1

    return v0
.end method

.method public getOldObX()F
    .locals 1

    .prologue
    .line 381
    iget v0, p0, Lengine/sprite/Sprite;->oldObX:F

    return v0
.end method

.method public getOldObY()F
    .locals 1

    .prologue
    .line 393
    iget v0, p0, Lengine/sprite/Sprite;->oldObY:F

    return v0
.end method

.method public getOldX()F
    .locals 2

    .prologue
    .line 285
    iget v0, p0, Lengine/sprite/Sprite;->oldObX:F

    sget v1, Lengine/map/TiledMap;->pxM:F

    sub-float/2addr v0, v1

    iget v1, p0, Lengine/sprite/Sprite;->alignX:I

    int-to-float v1, v1

    add-float/2addr v0, v1

    return v0
.end method

.method public getOldY()F
    .locals 2

    .prologue
    .line 293
    iget v0, p0, Lengine/sprite/Sprite;->oldObY:F

    sget v1, Lengine/map/TiledMap;->pyM:F

    sub-float/2addr v0, v1

    sget v1, Lengine/map/TiledMap;->startMapY:I

    int-to-float v1, v1

    add-float/2addr v0, v1

    iget v1, p0, Lengine/sprite/Sprite;->alignY:I

    int-to-float v1, v1

    add-float/2addr v0, v1

    return v0
.end method

.method public getWidth()F
    .locals 1

    .prologue
    .line 411
    iget v0, p0, Lengine/sprite/Sprite;->width:F

    return v0
.end method

.method public getX()F
    .locals 2

    .prologue
    .line 281
    iget v0, p0, Lengine/sprite/Sprite;->obx:F

    sget v1, Lengine/map/TiledMap;->pxM:F

    sub-float/2addr v0, v1

    iget v1, p0, Lengine/sprite/Sprite;->alignX:I

    int-to-float v1, v1

    add-float/2addr v0, v1

    return v0
.end method

.method public getY()F
    .locals 2

    .prologue
    .line 289
    iget v0, p0, Lengine/sprite/Sprite;->oby:F

    sget v1, Lengine/map/TiledMap;->pyM:F

    sub-float/2addr v0, v1

    sget v1, Lengine/map/TiledMap;->startMapY:I

    int-to-float v1, v1

    add-float/2addr v0, v1

    iget v1, p0, Lengine/sprite/Sprite;->alignY:I

    int-to-float v1, v1

    add-float/2addr v0, v1

    return v0
.end method

.method public init()V
    .locals 1

    .prologue
    .line 138
    invoke-virtual {p0}, Lengine/sprite/Sprite;->initMe()V

    .line 139
    const/4 v0, 0x1

    iput-boolean v0, p0, Lengine/sprite/Sprite;->initialized:Z

    .line 140
    return-void
.end method

.method protected abstract initMe()V
.end method

.method public isHidden()Z
    .locals 1

    .prologue
    .line 197
    iget-boolean v0, p0, Lengine/sprite/Sprite;->hidden:Z

    return v0
.end method

.method public plusDestyX(F)F
    .locals 1
    .param p1, "p"    # F

    .prologue
    .line 403
    iget v0, p0, Lengine/sprite/Sprite;->destX:F

    add-float/2addr v0, p1

    iput v0, p0, Lengine/sprite/Sprite;->destX:F

    return v0
.end method

.method protected setColisionWH(FF)V
    .locals 0
    .param p1, "w"    # F
    .param p2, "h"    # F

    .prologue
    .line 121
    iput p1, p0, Lengine/sprite/Sprite;->colisionW:F

    .line 122
    iput p2, p0, Lengine/sprite/Sprite;->colisionH:F

    .line 123
    return-void
.end method

.method protected setColisionWH(I)V
    .locals 2
    .param p1, "id"    # I

    .prologue
    .line 114
    invoke-static {}, Lengine/cache/LoadMapBitmap;->getBitmapsSprite()Ljava/util/ArrayList;

    move-result-object v0

    iget v1, p0, Lengine/sprite/Sprite;->theid:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    .line 115
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    int-to-float v0, v0

    .line 114
    iput v0, p0, Lengine/sprite/Sprite;->colisionW:F

    .line 116
    invoke-static {}, Lengine/cache/LoadMapBitmap;->getBitmapsSprite()Ljava/util/ArrayList;

    move-result-object v0

    iget v1, p0, Lengine/sprite/Sprite;->theid:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    .line 117
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    int-to-float v0, v0

    .line 116
    iput v0, p0, Lengine/sprite/Sprite;->colisionH:F

    .line 118
    return-void
.end method

.method protected setColisionWHSprite(FF)V
    .locals 0
    .param p1, "w"    # F
    .param p2, "h"    # F

    .prologue
    .line 133
    iput p1, p0, Lengine/sprite/Sprite;->colisionWSprite:F

    .line 134
    iput p2, p0, Lengine/sprite/Sprite;->colisionHSprite:F

    .line 135
    return-void
.end method

.method protected setColisionWHSprite(I)V
    .locals 2
    .param p1, "id"    # I

    .prologue
    .line 126
    invoke-static {}, Lengine/cache/LoadMapBitmap;->getBitmapsSprite()Ljava/util/ArrayList;

    move-result-object v0

    iget v1, p0, Lengine/sprite/Sprite;->theid:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    .line 127
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    int-to-float v0, v0

    .line 126
    iput v0, p0, Lengine/sprite/Sprite;->colisionWSprite:F

    .line 128
    invoke-static {}, Lengine/cache/LoadMapBitmap;->getBitmapsSprite()Ljava/util/ArrayList;

    move-result-object v0

    iget v1, p0, Lengine/sprite/Sprite;->theid:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    .line 129
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    int-to-float v0, v0

    .line 128
    iput v0, p0, Lengine/sprite/Sprite;->colisionHSprite:F

    .line 130
    return-void
.end method

.method public setHidden(Z)V
    .locals 0
    .param p1, "hidden"    # Z

    .prologue
    .line 201
    iput-boolean p1, p0, Lengine/sprite/Sprite;->hidden:Z

    .line 202
    return-void
.end method

.method public setIDEvent()V
    .locals 5

    .prologue
    .line 215
    iget-object v3, p0, Lengine/sprite/Sprite;->idStaticEvent:[I

    if-eqz v3, :cond_0

    .line 216
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    sget-object v3, Lengine/map/TiledMap;->spritesVector:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-lt v0, v3, :cond_1

    .line 227
    .end local v0    # "i":I
    :cond_0
    :goto_1
    return-void

    .line 218
    .restart local v0    # "i":I
    :cond_1
    const/4 v2, 0x0

    .local v2, "u":I
    :goto_2
    iget-object v3, p0, Lengine/sprite/Sprite;->idStaticEvent:[I

    array-length v3, v3

    if-lt v2, v3, :cond_2

    .line 216
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 219
    :cond_2
    sget-object v3, Lengine/map/TiledMap;->spritesVector:Ljava/util/ArrayList;

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lengine/sprite/Sprite;

    .line 220
    .local v1, "s":Lengine/sprite/Sprite;
    invoke-virtual {v1}, Lengine/sprite/Sprite;->getIdInStatic()I

    move-result v3

    iget-object v4, p0, Lengine/sprite/Sprite;->idStaticEvent:[I

    aget v4, v4, v2

    if-ne v3, v4, :cond_3

    iget-object v3, p0, Lengine/sprite/Sprite;->idStaticEvent:[I

    aget v3, v3, v2

    if-lez v3, :cond_3

    .line 221
    iput-object v1, p0, Lengine/sprite/Sprite;->Event:Lengine/sprite/Sprite;

    goto :goto_1

    .line 218
    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_2
.end method

.method public setIdINVector(I)V
    .locals 0
    .param p1, "id"    # I

    .prologue
    .line 255
    iput p1, p0, Lengine/sprite/Sprite;->idINVector:I

    .line 257
    return-void
.end method

.method public setInMap(Z)V
    .locals 1
    .param p1, "set"    # Z

    .prologue
    .line 259
    iget-boolean v0, p0, Lengine/sprite/Sprite;->zabrane:Z

    if-nez v0, :cond_0

    iput-boolean p1, p0, Lengine/sprite/Sprite;->inMap:Z

    .line 260
    :cond_0
    return-void
.end method

.method public setInZabrane()V
    .locals 1

    .prologue
    .line 263
    const/4 v0, 0x1

    iput-boolean v0, p0, Lengine/sprite/Sprite;->zabrane:Z

    .line 264
    return-void
.end method

.method public setObX(F)V
    .locals 0
    .param p1, "x"    # F

    .prologue
    .line 235
    iput p1, p0, Lengine/sprite/Sprite;->obx:F

    .line 236
    return-void
.end method

.method public setObY(F)V
    .locals 0
    .param p1, "y"    # F

    .prologue
    .line 240
    iput p1, p0, Lengine/sprite/Sprite;->oby:F

    .line 241
    return-void
.end method

.method protected setWH(FF)V
    .locals 0
    .param p1, "w"    # F
    .param p2, "h"    # F

    .prologue
    .line 109
    iput p1, p0, Lengine/sprite/Sprite;->width:F

    .line 110
    iput p2, p0, Lengine/sprite/Sprite;->height:F

    .line 111
    return-void
.end method

.method protected setWH(I)V
    .locals 2
    .param p1, "id"    # I

    .prologue
    .line 103
    invoke-static {}, Lengine/cache/LoadMapBitmap;->getBitmapsSprite()Ljava/util/ArrayList;

    move-result-object v0

    iget v1, p0, Lengine/sprite/Sprite;->theid:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    int-to-float v0, v0

    iput v0, p0, Lengine/sprite/Sprite;->width:F

    .line 104
    invoke-static {}, Lengine/cache/LoadMapBitmap;->getBitmapsSprite()Ljava/util/ArrayList;

    move-result-object v0

    iget v1, p0, Lengine/sprite/Sprite;->theid:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    .line 105
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    int-to-float v0, v0

    .line 104
    iput v0, p0, Lengine/sprite/Sprite;->height:F

    .line 106
    return-void
.end method

.method public trafiony()V
    .locals 1

    .prologue
    .line 248
    const/4 v0, 0x1

    iput-boolean v0, p0, Lengine/sprite/Sprite;->trafiony:Z

    .line 249
    return-void
.end method

.method public update(II)V
    .locals 1
    .param p1, "elapsedTime"    # I
    .param p2, "id"    # I

    .prologue
    .line 159
    iget-boolean v0, p0, Lengine/sprite/Sprite;->inMap:Z

    if-eqz v0, :cond_0

    .line 160
    iput p2, p0, Lengine/sprite/Sprite;->idINVector:I

    .line 162
    iget v0, p0, Lengine/sprite/Sprite;->allAnimationTime:I

    add-int/2addr v0, p1

    iput v0, p0, Lengine/sprite/Sprite;->allAnimationTime:I

    .line 165
    invoke-virtual {p0, p1, p2}, Lengine/sprite/Sprite;->updateMe(II)V

    .line 167
    :cond_0
    iget v0, p0, Lengine/sprite/Sprite;->life:I

    if-lez v0, :cond_1

    iget-boolean v0, p0, Lengine/sprite/Sprite;->trafiony:Z

    if-eqz v0, :cond_2

    .line 170
    :cond_1
    sget-object v0, Lengine/map/TiledMap;->spritesForRemove:Ljava/util/ArrayList;

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 175
    :cond_2
    return-void
.end method

.method protected abstract updateMe(II)V
.end method
