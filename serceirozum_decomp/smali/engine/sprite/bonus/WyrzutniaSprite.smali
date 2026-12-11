.class public Lengine/sprite/bonus/WyrzutniaSprite;
.super Lengine/sprite/Sprite;
.source "WyrzutniaSprite.java"


# static fields
.field private static final TIME_FIRE:I = 0xfa0


# instance fields
.field private action_X:I

.field private action_Y:I

.field anim:Lengine/sprite/Animation;

.field private idStatikWykalczka:I

.field private idWykalaczki:I

.field private idXmaskLocal:I

.field private idYmaskLocal:I

.field private matrixUsed:Landroid/graphics/Matrix;

.field private mirrorX:I

.field private mirrorY:I

.field private start_x:I

.field private start_y:I

.field private time:I

.field private translateX:I

.field private translateY:I


# direct methods
.method public constructor <init>(Landroid/content/Context;IFFII)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "theid"    # I
    .param p3, "posx"    # F
    .param p4, "posy"    # F
    .param p5, "idInVector"    # I
    .param p6, "idSatic"    # I

    .prologue
    const/4 v1, 0x1

    const/4 v0, 0x0

    .line 27
    invoke-direct/range {p0 .. p6}, Lengine/sprite/Sprite;-><init>(Landroid/content/Context;IFFII)V

    .line 24
    iput v1, p0, Lengine/sprite/bonus/WyrzutniaSprite;->mirrorX:I

    iput v1, p0, Lengine/sprite/bonus/WyrzutniaSprite;->mirrorY:I

    iput v0, p0, Lengine/sprite/bonus/WyrzutniaSprite;->translateX:I

    iput v0, p0, Lengine/sprite/bonus/WyrzutniaSprite;->translateY:I

    .line 29
    invoke-direct {p0}, Lengine/sprite/bonus/WyrzutniaSprite;->creatAnim()V

    .line 30
    invoke-virtual {p0}, Lengine/sprite/bonus/WyrzutniaSprite;->initMe()V

    .line 31
    return-void
.end method

.method private creatAnim()V
    .locals 4

    .prologue
    .line 34
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 35
    .local v1, "temp":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    invoke-static {}, Lengine/cache/LoadMapBitmap;->getBitmapsSprite()Ljava/util/ArrayList;

    move-result-object v2

    iget v3, p0, Lengine/sprite/bonus/WyrzutniaSprite;->theid:I

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-lt v0, v2, :cond_0

    .line 38
    new-instance v2, Lengine/sprite/Animation;

    const/16 v3, 0xc8

    invoke-direct {v2, v1, v3}, Lengine/sprite/Animation;-><init>(Ljava/util/ArrayList;I)V

    iput-object v2, p0, Lengine/sprite/bonus/WyrzutniaSprite;->anim:Lengine/sprite/Animation;

    .line 39
    return-void

    .line 36
    :cond_0
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 35
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method


# virtual methods
.method protected drawMe(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V
    .locals 4
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "paint"    # Landroid/graphics/Paint;

    .prologue
    .line 112
    iget-object v0, p0, Lengine/sprite/bonus/WyrzutniaSprite;->matrixUsed:Landroid/graphics/Matrix;

    iget v1, p0, Lengine/sprite/bonus/WyrzutniaSprite;->mirrorX:I

    int-to-float v1, v1

    iget v2, p0, Lengine/sprite/bonus/WyrzutniaSprite;->mirrorY:I

    int-to-float v2, v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Matrix;->setScale(FF)V

    .line 113
    iget-object v0, p0, Lengine/sprite/bonus/WyrzutniaSprite;->matrixUsed:Landroid/graphics/Matrix;

    invoke-virtual {p0}, Lengine/sprite/bonus/WyrzutniaSprite;->getX()F

    move-result v1

    iget v2, p0, Lengine/sprite/bonus/WyrzutniaSprite;->translateX:I

    int-to-float v2, v2

    add-float/2addr v1, v2

    invoke-virtual {p0}, Lengine/sprite/bonus/WyrzutniaSprite;->getY()F

    move-result v2

    iget v3, p0, Lengine/sprite/bonus/WyrzutniaSprite;->translateY:I

    int-to-float v3, v3

    add-float/2addr v2, v3

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 115
    invoke-static {}, Lengine/cache/LoadMapBitmap;->getBitmapsSprite()Ljava/util/ArrayList;

    move-result-object v0

    iget v1, p0, Lengine/sprite/bonus/WyrzutniaSprite;->theid:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    iget v1, p0, Lengine/sprite/bonus/WyrzutniaSprite;->idAnim:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    .line 116
    iget-object v1, p0, Lengine/sprite/bonus/WyrzutniaSprite;->matrixUsed:Landroid/graphics/Matrix;

    .line 114
    invoke-virtual {p1, v0, v1, p2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V

    .line 118
    return-void
.end method

.method protected initMe()V
    .locals 7

    .prologue
    const/16 v2, 0x271d

    const/4 v6, -0x1

    const/4 v5, 0x4

    const/high16 v4, 0x40000000    # 2.0f

    const/4 v3, 0x0

    .line 45
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, Lengine/sprite/bonus/WyrzutniaSprite;->matrixUsed:Landroid/graphics/Matrix;

    .line 46
    iget v0, p0, Lengine/sprite/bonus/WyrzutniaSprite;->idStatic:I

    const/16 v1, 0xca

    if-ne v0, v1, :cond_1

    .line 47
    const/4 v0, 0x2

    iput v0, p0, Lengine/sprite/bonus/WyrzutniaSprite;->action_X:I

    .line 48
    iput v3, p0, Lengine/sprite/bonus/WyrzutniaSprite;->action_Y:I

    .line 49
    sget-object v0, Lengine/cache/LoadMapBitmap;->idWykalaczka_poziom:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, p0, Lengine/sprite/bonus/WyrzutniaSprite;->idWykalaczki:I

    .line 50
    iput v2, p0, Lengine/sprite/bonus/WyrzutniaSprite;->idStatikWykalczka:I

    .line 51
    invoke-virtual {p0}, Lengine/sprite/bonus/WyrzutniaSprite;->getObX()F

    move-result v0

    invoke-virtual {p0}, Lengine/sprite/bonus/WyrzutniaSprite;->getWidth()F

    move-result v1

    div-float/2addr v1, v4

    add-float/2addr v0, v1

    float-to-int v0, v0

    iput v0, p0, Lengine/sprite/bonus/WyrzutniaSprite;->start_x:I

    .line 52
    invoke-virtual {p0}, Lengine/sprite/bonus/WyrzutniaSprite;->getObY()F

    move-result v0

    invoke-virtual {p0}, Lengine/sprite/bonus/WyrzutniaSprite;->getHeight()F

    move-result v1

    div-float/2addr v1, v4

    sub-float v1, v0, v1

    invoke-static {}, Lengine/cache/LoadMapBitmap;->getBitmapsSprite()Ljava/util/ArrayList;

    move-result-object v0

    sget-object v2, Lengine/cache/LoadMapBitmap;->idWykalaczka_poziom:Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    int-to-float v0, v0

    add-float/2addr v0, v1

    float-to-int v0, v0

    iput v0, p0, Lengine/sprite/bonus/WyrzutniaSprite;->start_y:I

    .line 53
    const/4 v0, -0x5

    iput v0, p0, Lengine/sprite/bonus/WyrzutniaSprite;->translateX:I

    .line 90
    :cond_0
    :goto_0
    return-void

    .line 54
    :cond_1
    iget v0, p0, Lengine/sprite/bonus/WyrzutniaSprite;->idStatic:I

    const/16 v1, 0xcb

    if-ne v0, v1, :cond_2

    .line 55
    const/4 v0, 0x1

    iput v0, p0, Lengine/sprite/bonus/WyrzutniaSprite;->action_X:I

    .line 56
    iput v3, p0, Lengine/sprite/bonus/WyrzutniaSprite;->action_Y:I

    .line 57
    sget-object v0, Lengine/cache/LoadMapBitmap;->idWykalaczka_poziom:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, p0, Lengine/sprite/bonus/WyrzutniaSprite;->idWykalaczki:I

    .line 58
    iput v2, p0, Lengine/sprite/bonus/WyrzutniaSprite;->idStatikWykalczka:I

    .line 59
    invoke-virtual {p0}, Lengine/sprite/bonus/WyrzutniaSprite;->getObX()F

    move-result v0

    invoke-virtual {p0}, Lengine/sprite/bonus/WyrzutniaSprite;->getWidth()F

    move-result v1

    div-float/2addr v1, v4

    sub-float/2addr v0, v1

    float-to-int v0, v0

    iput v0, p0, Lengine/sprite/bonus/WyrzutniaSprite;->start_x:I

    .line 60
    invoke-virtual {p0}, Lengine/sprite/bonus/WyrzutniaSprite;->getObY()F

    move-result v0

    invoke-virtual {p0}, Lengine/sprite/bonus/WyrzutniaSprite;->getHeight()F

    move-result v1

    div-float/2addr v1, v4

    sub-float v1, v0, v1

    invoke-static {}, Lengine/cache/LoadMapBitmap;->getBitmapsSprite()Ljava/util/ArrayList;

    move-result-object v0

    sget-object v2, Lengine/cache/LoadMapBitmap;->idWykalaczka_poziom:Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    int-to-float v0, v0

    add-float/2addr v0, v1

    float-to-int v0, v0

    iput v0, p0, Lengine/sprite/bonus/WyrzutniaSprite;->start_y:I

    .line 61
    iput v6, p0, Lengine/sprite/bonus/WyrzutniaSprite;->mirrorX:I

    .line 62
    iget v0, p0, Lengine/sprite/bonus/WyrzutniaSprite;->width:F

    float-to-int v0, v0

    iput v0, p0, Lengine/sprite/bonus/WyrzutniaSprite;->translateX:I

    goto :goto_0

    .line 63
    :cond_2
    iget v0, p0, Lengine/sprite/bonus/WyrzutniaSprite;->idStatic:I

    const/16 v1, 0xc8

    if-ne v0, v1, :cond_3

    .line 64
    iput v3, p0, Lengine/sprite/bonus/WyrzutniaSprite;->action_X:I

    .line 65
    iput v5, p0, Lengine/sprite/bonus/WyrzutniaSprite;->action_Y:I

    .line 66
    sget-object v0, Lengine/cache/LoadMapBitmap;->idWykalaczka_pion:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, p0, Lengine/sprite/bonus/WyrzutniaSprite;->idWykalaczki:I

    .line 67
    const/16 v0, 0x271e

    iput v0, p0, Lengine/sprite/bonus/WyrzutniaSprite;->idStatikWykalczka:I

    .line 68
    invoke-virtual {p0}, Lengine/sprite/bonus/WyrzutniaSprite;->getObX()F

    move-result v0

    invoke-virtual {p0}, Lengine/sprite/bonus/WyrzutniaSprite;->getWidth()F

    move-result v1

    div-float/2addr v1, v4

    add-float/2addr v1, v0

    invoke-static {}, Lengine/cache/LoadMapBitmap;->getBitmapsSprite()Ljava/util/ArrayList;

    move-result-object v0

    sget-object v2, Lengine/cache/LoadMapBitmap;->idWykalaczka_pion:Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    int-to-float v0, v0

    sub-float v0, v1, v0

    float-to-int v0, v0

    iput v0, p0, Lengine/sprite/bonus/WyrzutniaSprite;->start_x:I

    .line 69
    invoke-virtual {p0}, Lengine/sprite/bonus/WyrzutniaSprite;->getObY()F

    move-result v0

    invoke-virtual {p0}, Lengine/sprite/bonus/WyrzutniaSprite;->getHeight()F

    move-result v1

    div-float/2addr v1, v4

    add-float/2addr v1, v0

    invoke-static {}, Lengine/cache/LoadMapBitmap;->getBitmapsSprite()Ljava/util/ArrayList;

    move-result-object v0

    sget-object v2, Lengine/cache/LoadMapBitmap;->idWykalaczka_pion:Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    int-to-float v0, v0

    sub-float v0, v1, v0

    float-to-int v0, v0

    iput v0, p0, Lengine/sprite/bonus/WyrzutniaSprite;->start_y:I

    .line 71
    iget v0, p0, Lengine/sprite/bonus/WyrzutniaSprite;->mobx:F

    sget v1, Lengine/map/TiledMap;->pxWoneBrick:I

    int-to-float v1, v1

    div-float/2addr v0, v1

    float-to-int v0, v0

    iput v0, p0, Lengine/sprite/bonus/WyrzutniaSprite;->idXmaskLocal:I

    .line 72
    iget v0, p0, Lengine/sprite/bonus/WyrzutniaSprite;->moby:F

    sget v1, Lengine/map/TiledMap;->pxHoneBrick:I

    int-to-float v1, v1

    div-float/2addr v0, v1

    float-to-int v0, v0

    iput v0, p0, Lengine/sprite/bonus/WyrzutniaSprite;->idYmaskLocal:I

    .line 74
    sget-object v0, Lengine/map/TiledMap;->maskVector:Ljava/util/ArrayList;

    iget v1, p0, Lengine/sprite/bonus/WyrzutniaSprite;->idYmaskLocal:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    iget v1, p0, Lengine/sprite/bonus/WyrzutniaSprite;->idXmaskLocal:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lengine/sprite/Tiled;

    invoke-virtual {v0, v5}, Lengine/sprite/Tiled;->setId(I)V

    goto/16 :goto_0

    .line 75
    :cond_3
    iget v0, p0, Lengine/sprite/bonus/WyrzutniaSprite;->idStatic:I

    const/16 v1, 0xc9

    if-ne v0, v1, :cond_0

    .line 76
    iput v3, p0, Lengine/sprite/bonus/WyrzutniaSprite;->action_X:I

    .line 77
    const/4 v0, 0x3

    iput v0, p0, Lengine/sprite/bonus/WyrzutniaSprite;->action_Y:I

    .line 78
    iput v6, p0, Lengine/sprite/bonus/WyrzutniaSprite;->mirrorY:I

    .line 79
    iget v0, p0, Lengine/sprite/bonus/WyrzutniaSprite;->height:F

    iget v1, p0, Lengine/sprite/bonus/WyrzutniaSprite;->height:F

    const/high16 v2, 0x40a00000    # 5.0f

    div-float/2addr v1, v2

    sub-float/2addr v0, v1

    float-to-int v0, v0

    iput v0, p0, Lengine/sprite/bonus/WyrzutniaSprite;->translateY:I

    .line 80
    sget-object v0, Lengine/cache/LoadMapBitmap;->idWykalaczka_pion:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, p0, Lengine/sprite/bonus/WyrzutniaSprite;->idWykalaczki:I

    .line 81
    const/16 v0, 0x271e

    iput v0, p0, Lengine/sprite/bonus/WyrzutniaSprite;->idStatikWykalczka:I

    .line 82
    invoke-virtual {p0}, Lengine/sprite/bonus/WyrzutniaSprite;->getObX()F

    move-result v0

    invoke-virtual {p0}, Lengine/sprite/bonus/WyrzutniaSprite;->getWidth()F

    move-result v1

    div-float/2addr v1, v4

    add-float/2addr v1, v0

    invoke-static {}, Lengine/cache/LoadMapBitmap;->getBitmapsSprite()Ljava/util/ArrayList;

    move-result-object v0

    sget-object v2, Lengine/cache/LoadMapBitmap;->idWykalaczka_pion:Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    int-to-float v0, v0

    sub-float v0, v1, v0

    float-to-int v0, v0

    iput v0, p0, Lengine/sprite/bonus/WyrzutniaSprite;->start_x:I

    .line 83
    invoke-virtual {p0}, Lengine/sprite/bonus/WyrzutniaSprite;->getObY()F

    move-result v0

    invoke-virtual {p0}, Lengine/sprite/bonus/WyrzutniaSprite;->getHeight()F

    move-result v1

    div-float/2addr v1, v4

    add-float/2addr v1, v0

    invoke-static {}, Lengine/cache/LoadMapBitmap;->getBitmapsSprite()Ljava/util/ArrayList;

    move-result-object v0

    sget-object v2, Lengine/cache/LoadMapBitmap;->idWykalaczka_pion:Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    int-to-float v0, v0

    sub-float v0, v1, v0

    float-to-int v0, v0

    iput v0, p0, Lengine/sprite/bonus/WyrzutniaSprite;->start_y:I

    .line 85
    iget v0, p0, Lengine/sprite/bonus/WyrzutniaSprite;->mobx:F

    sget v1, Lengine/map/TiledMap;->pxWoneBrick:I

    int-to-float v1, v1

    div-float/2addr v0, v1

    float-to-int v0, v0

    iput v0, p0, Lengine/sprite/bonus/WyrzutniaSprite;->idXmaskLocal:I

    .line 86
    iget v0, p0, Lengine/sprite/bonus/WyrzutniaSprite;->moby:F

    sget v1, Lengine/map/TiledMap;->pxHoneBrick:I

    int-to-float v1, v1

    div-float/2addr v0, v1

    float-to-int v0, v0

    iput v0, p0, Lengine/sprite/bonus/WyrzutniaSprite;->idYmaskLocal:I

    .line 88
    sget-object v0, Lengine/map/TiledMap;->maskVector:Ljava/util/ArrayList;

    iget v1, p0, Lengine/sprite/bonus/WyrzutniaSprite;->idYmaskLocal:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    iget v1, p0, Lengine/sprite/bonus/WyrzutniaSprite;->idXmaskLocal:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lengine/sprite/Tiled;

    invoke-virtual {v0, v5}, Lengine/sprite/Tiled;->setId(I)V

    goto/16 :goto_0
.end method

.method protected updateMe(II)V
    .locals 12
    .param p1, "elapsedTime"    # I
    .param p2, "id"    # I

    .prologue
    const/4 v5, 0x0

    .line 96
    iget v0, p0, Lengine/sprite/bonus/WyrzutniaSprite;->time:I

    add-int/2addr v0, p1

    iput v0, p0, Lengine/sprite/bonus/WyrzutniaSprite;->time:I

    .line 97
    iget v0, p0, Lengine/sprite/bonus/WyrzutniaSprite;->time:I

    const/16 v1, 0xfa0

    if-le v0, v1, :cond_0

    .line 98
    iget-object v0, p0, Lengine/sprite/bonus/WyrzutniaSprite;->anim:Lengine/sprite/Animation;

    invoke-virtual {v0, p1, v5}, Lengine/sprite/Animation;->getNextId(IZ)I

    move-result v0

    iput v0, p0, Lengine/sprite/bonus/WyrzutniaSprite;->idAnim:I

    .line 99
    iget v0, p0, Lengine/sprite/bonus/WyrzutniaSprite;->idAnim:I

    iget-object v1, p0, Lengine/sprite/bonus/WyrzutniaSprite;->anim:Lengine/sprite/Animation;

    iget-object v2, p0, Lengine/sprite/bonus/WyrzutniaSprite;->anim:Lengine/sprite/Animation;

    invoke-virtual {v2}, Lengine/sprite/Animation;->getArraAnim()Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    invoke-virtual {v1, v2}, Lengine/sprite/Animation;->getFrame(I)I

    move-result v1

    if-ne v0, v1, :cond_0

    .line 100
    iput v5, p0, Lengine/sprite/bonus/WyrzutniaSprite;->time:I

    .line 102
    sget-object v11, Lengine/map/TiledMap;->spritesVectorErasable:Ljava/util/ArrayList;

    new-instance v0, Lengine/sprite/bonus/WykalaczkaSprite;

    iget-object v1, p0, Lengine/sprite/bonus/WyrzutniaSprite;->context:Landroid/content/Context;

    .line 103
    iget v2, p0, Lengine/sprite/bonus/WyrzutniaSprite;->idWykalaczki:I

    iget v3, p0, Lengine/sprite/bonus/WyrzutniaSprite;->start_x:I

    int-to-float v3, v3

    iget v4, p0, Lengine/sprite/bonus/WyrzutniaSprite;->start_y:I

    int-to-float v4, v4

    .line 104
    iget v6, p0, Lengine/sprite/bonus/WyrzutniaSprite;->idStatikWykalczka:I

    iget v7, p0, Lengine/sprite/bonus/WyrzutniaSprite;->action_X:I

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    .line 105
    iget v8, p0, Lengine/sprite/bonus/WyrzutniaSprite;->action_Y:I

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    iget v9, p0, Lengine/sprite/bonus/WyrzutniaSprite;->idXmaskLocal:I

    iget v10, p0, Lengine/sprite/bonus/WyrzutniaSprite;->idYmaskLocal:I

    invoke-direct/range {v0 .. v10}, Lengine/sprite/bonus/WykalaczkaSprite;-><init>(Landroid/content/Context;IFFIILjava/lang/Integer;Ljava/lang/Integer;II)V

    .line 102
    invoke-virtual {v11, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 106
    iget-object v0, p0, Lengine/sprite/bonus/WyrzutniaSprite;->anim:Lengine/sprite/Animation;

    invoke-virtual {v0}, Lengine/sprite/Animation;->reset()V

    .line 109
    :cond_0
    return-void
.end method
