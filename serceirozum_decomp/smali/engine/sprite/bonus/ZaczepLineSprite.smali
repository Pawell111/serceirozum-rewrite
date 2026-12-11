.class public Lengine/sprite/bonus/ZaczepLineSprite;
.super Lengine/sprite/bonus/EventColisionSprite;
.source "ZaczepLineSprite.java"


# instance fields
.field anim:Lengine/sprite/Animation;

.field dst:Landroid/graphics/Rect;

.field private event:Lengine/sprite/Sprite;

.field private idLight:I

.field private idLightAnim:I

.field private pressed:Z

.field src:Landroid/graphics/Rect;


# direct methods
.method public constructor <init>(Landroid/content/Context;IFFIII)V
    .locals 10
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "theid"    # I
    .param p3, "posx"    # F
    .param p4, "posy"    # F
    .param p5, "idInVector"    # I
    .param p6, "idSatic"    # I
    .param p7, "idLight"    # I

    .prologue
    .line 26
    invoke-direct/range {p0 .. p6}, Lengine/sprite/bonus/EventColisionSprite;-><init>(Landroid/content/Context;IFFII)V

    .line 27
    const/4 v1, 0x0

    iput-boolean v1, p0, Lengine/sprite/bonus/ZaczepLineSprite;->pressed:Z

    .line 28
    move/from16 v0, p7

    iput v0, p0, Lengine/sprite/bonus/ZaczepLineSprite;->idLight:I

    .line 29
    const/4 v1, 0x0

    iput v1, p0, Lengine/sprite/bonus/ZaczepLineSprite;->idLightAnim:I

    .line 30
    invoke-direct {p0}, Lengine/sprite/bonus/ZaczepLineSprite;->creatAnim()V

    .line 31
    new-instance v1, Lengine/sprite/bonus/PlatformSprite;

    sget-object v2, Lengine/cache/LoadMapBitmap;->idLina:Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v3

    iget v4, p0, Lengine/sprite/bonus/ZaczepLineSprite;->obx:F

    invoke-static {}, Lengine/cache/LoadMapBitmap;->getBitmapsSprite()Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    iget v5, p0, Lengine/sprite/bonus/ZaczepLineSprite;->idAnim:I

    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    int-to-float v2, v2

    add-float/2addr v4, v2

    iget v2, p0, Lengine/sprite/bonus/ZaczepLineSprite;->oby:F

    invoke-virtual {p0}, Lengine/sprite/bonus/ZaczepLineSprite;->getHeight()F

    move-result v5

    add-float/2addr v5, v2

    invoke-static {}, Lengine/cache/LoadMapBitmap;->getBitmapsSprite()Ljava/util/ArrayList;

    move-result-object v2

    sget-object v6, Lengine/cache/LoadMapBitmap;->idLina:Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    const/4 v6, 0x0

    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    int-to-float v2, v2

    sub-float/2addr v5, v2

    sget-object v2, Lengine/map/TiledMap;->spritesVector:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v6, v2, -0x1

    const/16 v7, 0x271f

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v2, p1

    invoke-direct/range {v1 .. v9}, Lengine/sprite/bonus/PlatformSprite;-><init>(Landroid/content/Context;IFFIILjava/lang/Integer;Ljava/lang/Integer;)V

    iput-object v1, p0, Lengine/sprite/bonus/ZaczepLineSprite;->event:Lengine/sprite/Sprite;

    .line 32
    sget-object v1, Lengine/map/TiledMap;->spritesVectorErasable:Ljava/util/ArrayList;

    iget-object v2, p0, Lengine/sprite/bonus/ZaczepLineSprite;->event:Lengine/sprite/Sprite;

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 33
    iget-object v1, p0, Lengine/sprite/bonus/ZaczepLineSprite;->event:Lengine/sprite/Sprite;

    check-cast v1, Lengine/sprite/bonus/PlatformSprite;

    invoke-virtual {v1, p0}, Lengine/sprite/bonus/PlatformSprite;->setSocetSprite(Lengine/sprite/Sprite;)V

    .line 34
    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    iput-object v1, p0, Lengine/sprite/bonus/ZaczepLineSprite;->dst:Landroid/graphics/Rect;

    .line 35
    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    iput-object v1, p0, Lengine/sprite/bonus/ZaczepLineSprite;->src:Landroid/graphics/Rect;

    .line 36
    return-void
.end method

.method private creatAnim()V
    .locals 4

    .prologue
    .line 39
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 40
    .local v1, "temp":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    invoke-static {}, Lengine/cache/LoadMapBitmap;->getBitmapsSprite()Ljava/util/ArrayList;

    move-result-object v2

    iget v3, p0, Lengine/sprite/bonus/ZaczepLineSprite;->theid:I

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-lt v0, v2, :cond_0

    .line 43
    new-instance v2, Lengine/sprite/Animation;

    const/16 v3, 0xc8

    invoke-direct {v2, v1, v3}, Lengine/sprite/Animation;-><init>(Ljava/util/ArrayList;I)V

    iput-object v2, p0, Lengine/sprite/bonus/ZaczepLineSprite;->anim:Lengine/sprite/Animation;

    .line 44
    return-void

    .line 41
    :cond_0
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 40
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method


# virtual methods
.method protected drawMe(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V
    .locals 7
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "paint"    # Landroid/graphics/Paint;

    .prologue
    const/4 v6, 0x0

    .line 68
    iget-object v0, p0, Lengine/sprite/bonus/ZaczepLineSprite;->dst:Landroid/graphics/Rect;

    iget-object v1, p0, Lengine/sprite/bonus/ZaczepLineSprite;->event:Lengine/sprite/Sprite;

    invoke-virtual {v1}, Lengine/sprite/Sprite;->getX()F

    move-result v1

    float-to-int v1, v1

    invoke-virtual {p0}, Lengine/sprite/bonus/ZaczepLineSprite;->getY()F

    move-result v2

    invoke-virtual {p0}, Lengine/sprite/bonus/ZaczepLineSprite;->getHeight()F

    move-result v3

    add-float/2addr v2, v3

    float-to-int v2, v2

    iget-object v3, p0, Lengine/sprite/bonus/ZaczepLineSprite;->event:Lengine/sprite/Sprite;

    invoke-virtual {v3}, Lengine/sprite/Sprite;->getX()F

    move-result v3

    iget-object v4, p0, Lengine/sprite/bonus/ZaczepLineSprite;->event:Lengine/sprite/Sprite;

    invoke-virtual {v4}, Lengine/sprite/Sprite;->getWidth()F

    move-result v4

    add-float/2addr v3, v4

    float-to-int v3, v3

    iget-object v4, p0, Lengine/sprite/bonus/ZaczepLineSprite;->event:Lengine/sprite/Sprite;

    invoke-virtual {v4}, Lengine/sprite/Sprite;->getY()F

    move-result v4

    iget-object v5, p0, Lengine/sprite/bonus/ZaczepLineSprite;->event:Lengine/sprite/Sprite;

    invoke-virtual {v5}, Lengine/sprite/Sprite;->getHeight()F

    move-result v5

    add-float/2addr v4, v5

    float-to-int v4, v4

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/graphics/Rect;->set(IIII)V

    .line 69
    iget-object v0, p0, Lengine/sprite/bonus/ZaczepLineSprite;->src:Landroid/graphics/Rect;

    invoke-virtual {p0}, Lengine/sprite/bonus/ZaczepLineSprite;->getY()F

    move-result v1

    iget-object v2, p0, Lengine/sprite/bonus/ZaczepLineSprite;->event:Lengine/sprite/Sprite;

    invoke-virtual {v2}, Lengine/sprite/Sprite;->getY()F

    move-result v2

    sub-float/2addr v1, v2

    float-to-int v1, v1

    iget-object v2, p0, Lengine/sprite/bonus/ZaczepLineSprite;->event:Lengine/sprite/Sprite;

    invoke-virtual {v2}, Lengine/sprite/Sprite;->getWidth()F

    move-result v2

    float-to-int v2, v2

    iget-object v3, p0, Lengine/sprite/bonus/ZaczepLineSprite;->event:Lengine/sprite/Sprite;

    invoke-virtual {v3}, Lengine/sprite/Sprite;->getHeight()F

    move-result v3

    float-to-int v3, v3

    invoke-virtual {v0, v6, v1, v2, v3}, Landroid/graphics/Rect;->set(IIII)V

    .line 71
    invoke-static {}, Lengine/cache/LoadMapBitmap;->getBitmapsSprite()Ljava/util/ArrayList;

    move-result-object v0

    iget-object v1, p0, Lengine/sprite/bonus/ZaczepLineSprite;->event:Lengine/sprite/Sprite;

    invoke-virtual {v1}, Lengine/sprite/Sprite;->getId()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    iget-object v1, p0, Lengine/sprite/bonus/ZaczepLineSprite;->src:Landroid/graphics/Rect;

    iget-object v2, p0, Lengine/sprite/bonus/ZaczepLineSprite;->dst:Landroid/graphics/Rect;

    invoke-virtual {p1, v0, v1, v2, p2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 74
    invoke-static {}, Lengine/cache/LoadMapBitmap;->getBitmapsSprite()Ljava/util/ArrayList;

    move-result-object v0

    iget v1, p0, Lengine/sprite/bonus/ZaczepLineSprite;->theid:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    iget v1, p0, Lengine/sprite/bonus/ZaczepLineSprite;->idAnim:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    .line 75
    invoke-virtual {p0}, Lengine/sprite/bonus/ZaczepLineSprite;->getX()F

    move-result v1

    invoke-virtual {p0}, Lengine/sprite/bonus/ZaczepLineSprite;->getY()F

    move-result v2

    .line 73
    invoke-virtual {p1, v0, v1, v2, p2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 78
    invoke-static {}, Lengine/cache/LoadMapBitmap;->getBitmapsSprite()Ljava/util/ArrayList;

    move-result-object v0

    iget v1, p0, Lengine/sprite/bonus/ZaczepLineSprite;->idLight:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    iget v1, p0, Lengine/sprite/bonus/ZaczepLineSprite;->idLightAnim:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    .line 79
    invoke-virtual {p0}, Lengine/sprite/bonus/ZaczepLineSprite;->getX()F

    move-result v1

    invoke-virtual {p0}, Lengine/sprite/bonus/ZaczepLineSprite;->getWidth()F

    move-result v2

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    add-float/2addr v2, v1

    invoke-static {}, Lengine/cache/LoadMapBitmap;->getBitmapsSprite()Ljava/util/ArrayList;

    move-result-object v1

    iget v3, p0, Lengine/sprite/bonus/ZaczepLineSprite;->idLight:I

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/ArrayList;

    iget v3, p0, Lengine/sprite/bonus/ZaczepLineSprite;->idLightAnim:I

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    int-to-float v1, v1

    sub-float/2addr v2, v1

    invoke-virtual {p0}, Lengine/sprite/bonus/ZaczepLineSprite;->getY()F

    move-result v3

    invoke-static {}, Lengine/cache/LoadMapBitmap;->getBitmapsSprite()Ljava/util/ArrayList;

    move-result-object v1

    iget v4, p0, Lengine/sprite/bonus/ZaczepLineSprite;->idLight:I

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/ArrayList;

    iget v4, p0, Lengine/sprite/bonus/ZaczepLineSprite;->idLightAnim:I

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    int-to-float v1, v1

    sub-float v1, v3, v1

    .line 77
    invoke-virtual {p1, v0, v2, v1, p2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 80
    return-void
.end method

.method protected initMe()V
    .locals 0

    .prologue
    .line 57
    return-void
.end method

.method public press()V
    .locals 1

    .prologue
    const/4 v0, 0x1

    .line 48
    iput-boolean v0, p0, Lengine/sprite/bonus/ZaczepLineSprite;->pressed:Z

    .line 49
    iput v0, p0, Lengine/sprite/bonus/ZaczepLineSprite;->idLightAnim:I

    .line 50
    iget-object v0, p0, Lengine/sprite/bonus/ZaczepLineSprite;->event:Lengine/sprite/Sprite;

    check-cast v0, Lengine/sprite/bonus/PlatformSprite;

    invoke-virtual {v0}, Lengine/sprite/bonus/PlatformSprite;->press()V

    .line 51
    return-void
.end method

.method protected updateMe(II)V
    .locals 2
    .param p1, "elapsedTime"    # I
    .param p2, "id"    # I

    .prologue
    .line 61
    iget-boolean v0, p0, Lengine/sprite/bonus/ZaczepLineSprite;->pressed:Z

    if-eqz v0, :cond_0

    .line 62
    iget-object v0, p0, Lengine/sprite/bonus/ZaczepLineSprite;->event:Lengine/sprite/Sprite;

    check-cast v0, Lengine/sprite/bonus/PlatformSprite;

    iget v1, v0, Lengine/sprite/bonus/PlatformSprite;->action_Y:I

    iget-object v0, p0, Lengine/sprite/bonus/ZaczepLineSprite;->event:Lengine/sprite/Sprite;

    check-cast v0, Lengine/sprite/bonus/PlatformSprite;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v0, 0x5

    if-eq v1, v0, :cond_0

    iget-object v0, p0, Lengine/sprite/bonus/ZaczepLineSprite;->anim:Lengine/sprite/Animation;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Lengine/sprite/Animation;->getNextId(IZ)I

    move-result v0

    iput v0, p0, Lengine/sprite/bonus/ZaczepLineSprite;->idAnim:I

    .line 65
    :cond_0
    return-void
.end method
