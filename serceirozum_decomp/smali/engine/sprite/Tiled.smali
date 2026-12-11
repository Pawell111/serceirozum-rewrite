.class public Lengine/sprite/Tiled;
.super Ljava/lang/Object;
.source "Tiled.java"


# instance fields
.field protected b:I

.field protected colisionDestX:I

.field protected colisionDestY:I

.field protected colisionH:I

.field protected colisionW:I

.field protected g:I

.field protected h:I

.field protected r:I

.field protected theid:I

.field protected w:I

.field protected x:I

.field protected y:I


# direct methods
.method public constructor <init>(I)V
    .locals 2
    .param p1, "theid"    # I

    .prologue
    const/4 v1, -0x1

    const/4 v0, 0x0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    iput v1, p0, Lengine/sprite/Tiled;->x:I

    iput v0, p0, Lengine/sprite/Tiled;->w:I

    .line 16
    iput v1, p0, Lengine/sprite/Tiled;->y:I

    iput v0, p0, Lengine/sprite/Tiled;->h:I

    .line 19
    iput v0, p0, Lengine/sprite/Tiled;->colisionDestX:I

    iput v0, p0, Lengine/sprite/Tiled;->colisionDestY:I

    iput v0, p0, Lengine/sprite/Tiled;->colisionW:I

    iput v0, p0, Lengine/sprite/Tiled;->colisionH:I

    .line 25
    iput p1, p0, Lengine/sprite/Tiled;->theid:I

    .line 28
    return-void
.end method

.method public constructor <init>(IIIIIIII)V
    .locals 2
    .param p1, "theid"    # I
    .param p2, "posx"    # I
    .param p3, "posy"    # I
    .param p4, "w"    # I
    .param p5, "h"    # I
    .param p6, "r"    # I
    .param p7, "g"    # I
    .param p8, "b"    # I

    .prologue
    const/4 v1, -0x1

    const/4 v0, 0x0

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    iput v1, p0, Lengine/sprite/Tiled;->x:I

    iput v0, p0, Lengine/sprite/Tiled;->w:I

    .line 16
    iput v1, p0, Lengine/sprite/Tiled;->y:I

    iput v0, p0, Lengine/sprite/Tiled;->h:I

    .line 19
    iput v0, p0, Lengine/sprite/Tiled;->colisionDestX:I

    iput v0, p0, Lengine/sprite/Tiled;->colisionDestY:I

    iput v0, p0, Lengine/sprite/Tiled;->colisionW:I

    iput v0, p0, Lengine/sprite/Tiled;->colisionH:I

    .line 38
    iput p1, p0, Lengine/sprite/Tiled;->theid:I

    .line 39
    iput p2, p0, Lengine/sprite/Tiled;->x:I

    .line 40
    iput p3, p0, Lengine/sprite/Tiled;->y:I

    .line 41
    iput p4, p0, Lengine/sprite/Tiled;->w:I

    .line 42
    iput p5, p0, Lengine/sprite/Tiled;->h:I

    .line 43
    iput p6, p0, Lengine/sprite/Tiled;->r:I

    .line 44
    iput p7, p0, Lengine/sprite/Tiled;->g:I

    .line 45
    iput p8, p0, Lengine/sprite/Tiled;->b:I

    .line 46
    iput p4, p0, Lengine/sprite/Tiled;->colisionW:I

    .line 47
    iput p5, p0, Lengine/sprite/Tiled;->colisionH:I

    .line 49
    const/16 v0, 0x16

    if-ne p1, v0, :cond_0

    .line 50
    div-int/lit8 v0, p5, 0x4

    iput v0, p0, Lengine/sprite/Tiled;->colisionDestY:I

    .line 51
    iget v0, p0, Lengine/sprite/Tiled;->colisionDestY:I

    sub-int v0, p5, v0

    iput v0, p0, Lengine/sprite/Tiled;->colisionH:I

    .line 58
    :cond_0
    return-void
.end method


# virtual methods
.method public drawMask(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V
    .locals 7
    .param p1, "cv"    # Landroid/graphics/Canvas;
    .param p2, "paint"    # Landroid/graphics/Paint;

    .prologue
    const/4 v1, 0x1

    const/4 v6, 0x0

    .line 69
    iget v0, p0, Lengine/sprite/Tiled;->b:I

    const/16 v2, 0xff

    if-eq v0, v2, :cond_1

    move v0, v1

    :goto_0
    iget v2, p0, Lengine/sprite/Tiled;->theid:I

    if-eqz v2, :cond_2

    :goto_1
    and-int/2addr v0, v1

    if-eqz v0, :cond_0

    .line 70
    const/16 v0, 0x64

    iget v1, p0, Lengine/sprite/Tiled;->r:I

    iget v2, p0, Lengine/sprite/Tiled;->g:I

    iget v3, p0, Lengine/sprite/Tiled;->b:I

    invoke-static {v0, v1, v2, v3}, Landroid/graphics/Color;->argb(IIII)I

    move-result v0

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 71
    invoke-virtual {p0}, Lengine/sprite/Tiled;->getColisionX()I

    move-result v0

    int-to-float v1, v0

    invoke-virtual {p0}, Lengine/sprite/Tiled;->getColisionY()I

    move-result v0

    int-to-float v2, v0

    invoke-virtual {p0}, Lengine/sprite/Tiled;->getColisionX()I

    move-result v0

    invoke-virtual {p0}, Lengine/sprite/Tiled;->getColisionWidth()I

    move-result v3

    add-int/2addr v0, v3

    int-to-float v3, v0

    invoke-virtual {p0}, Lengine/sprite/Tiled;->getColisionY()I

    move-result v0

    invoke-virtual {p0}, Lengine/sprite/Tiled;->getColisionHeight()I

    move-result v4

    add-int/2addr v0, v4

    int-to-float v4, v0

    move-object v0, p1

    move-object v5, p2

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 73
    invoke-static {v6, v6, v6}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 74
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget v1, p0, Lengine/sprite/Tiled;->theid:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lengine/sprite/Tiled;->getX()I

    move-result v1

    add-int/lit8 v1, v1, 0xa

    int-to-float v1, v1

    invoke-virtual {p0}, Lengine/sprite/Tiled;->getY()I

    move-result v2

    add-int/lit8 v2, v2, 0xa

    int-to-float v2, v2

    invoke-virtual {p1, v0, v1, v2, p2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 76
    :cond_0
    return-void

    :cond_1
    move v0, v6

    .line 69
    goto :goto_0

    :cond_2
    move v1, v6

    goto :goto_1
.end method

.method public drawMe(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V
    .locals 3
    .param p1, "cv"    # Landroid/graphics/Canvas;
    .param p2, "paint"    # Landroid/graphics/Paint;

    .prologue
    .line 79
    .line 80
    invoke-static {}, Lengine/cache/LoadMapBitmap;->getBitmapsMap()Ljava/util/ArrayList;

    move-result-object v0

    .line 81
    invoke-virtual {p0}, Lengine/sprite/Tiled;->getId()I

    move-result v1

    .line 80
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    .line 82
    invoke-virtual {p0}, Lengine/sprite/Tiled;->getX()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p0}, Lengine/sprite/Tiled;->getY()I

    move-result v2

    int-to-float v2, v2

    .line 79
    invoke-virtual {p1, v0, v1, v2, p2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 86
    return-void
.end method

.method public getColisionHeight()I
    .locals 1

    .prologue
    .line 136
    iget v0, p0, Lengine/sprite/Tiled;->colisionH:I

    return v0
.end method

.method public getColisionWidth()I
    .locals 1

    .prologue
    .line 131
    iget v0, p0, Lengine/sprite/Tiled;->colisionW:I

    return v0
.end method

.method public getColisionX()I
    .locals 2

    .prologue
    .line 117
    invoke-virtual {p0}, Lengine/sprite/Tiled;->getX()I

    move-result v0

    iget v1, p0, Lengine/sprite/Tiled;->colisionDestX:I

    add-int/2addr v0, v1

    return v0
.end method

.method public getColisionY()I
    .locals 2

    .prologue
    .line 113
    invoke-virtual {p0}, Lengine/sprite/Tiled;->getY()I

    move-result v0

    iget v1, p0, Lengine/sprite/Tiled;->colisionDestY:I

    add-int/2addr v0, v1

    return v0
.end method

.method public getHeight()I
    .locals 1

    .prologue
    .line 108
    iget v0, p0, Lengine/sprite/Tiled;->h:I

    return v0
.end method

.method public getId()I
    .locals 1

    .prologue
    .line 61
    iget v0, p0, Lengine/sprite/Tiled;->theid:I

    return v0
.end method

.method public getMapColisionX()F
    .locals 2

    .prologue
    .line 126
    iget v0, p0, Lengine/sprite/Tiled;->x:I

    iget v1, p0, Lengine/sprite/Tiled;->colisionDestX:I

    add-int/2addr v0, v1

    int-to-float v0, v0

    return v0
.end method

.method public getMapColisionY()F
    .locals 2

    .prologue
    .line 122
    iget v0, p0, Lengine/sprite/Tiled;->y:I

    iget v1, p0, Lengine/sprite/Tiled;->colisionDestY:I

    add-int/2addr v0, v1

    int-to-float v0, v0

    return v0
.end method

.method public getObY()I
    .locals 1

    .prologue
    .line 99
    iget v0, p0, Lengine/sprite/Tiled;->y:I

    return v0
.end method

.method public getWidth()I
    .locals 1

    .prologue
    .line 103
    iget v0, p0, Lengine/sprite/Tiled;->w:I

    return v0
.end method

.method public getX()I
    .locals 2

    .prologue
    .line 90
    iget v0, p0, Lengine/sprite/Tiled;->x:I

    int-to-float v0, v0

    sget v1, Lengine/map/TiledMap;->pxM:F

    sub-float/2addr v0, v1

    float-to-int v0, v0

    return v0
.end method

.method public getY()I
    .locals 2

    .prologue
    .line 95
    iget v0, p0, Lengine/sprite/Tiled;->y:I

    int-to-float v0, v0

    sget v1, Lengine/map/TiledMap;->pyM:F

    sub-float/2addr v0, v1

    sget v1, Lengine/map/TiledMap;->startMapY:I

    int-to-float v1, v1

    add-float/2addr v0, v1

    float-to-int v0, v0

    return v0
.end method

.method public setId(I)V
    .locals 0
    .param p1, "id"    # I

    .prologue
    .line 65
    iput p1, p0, Lengine/sprite/Tiled;->theid:I

    .line 66
    return-void
.end method
