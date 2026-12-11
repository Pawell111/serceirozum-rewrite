.class public Lengine/sprite/bonus/ButtonSprite;
.super Lengine/sprite/bonus/EventSprite;
.source "ButtonSprite.java"


# instance fields
.field anim:Lengine/sprite/Animation;

.field idAnimLight:Ljava/lang/Integer;

.field idLight:Ljava/lang/Integer;


# direct methods
.method public constructor <init>(Landroid/content/Context;IFFII[ILjava/lang/Integer;)V
    .locals 3
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "theid"    # I
    .param p3, "posx"    # F
    .param p4, "posy"    # F
    .param p5, "idInVector"    # I
    .param p6, "idSatic"    # I
    .param p7, "idStaticEvent"    # [I
    .param p8, "idLight"    # Ljava/lang/Integer;

    .prologue
    const/4 v1, 0x0

    .line 21
    invoke-direct/range {p0 .. p6}, Lengine/sprite/bonus/EventSprite;-><init>(Landroid/content/Context;IFFII)V

    .line 15
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lengine/sprite/bonus/ButtonSprite;->idLight:Ljava/lang/Integer;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lengine/sprite/bonus/ButtonSprite;->idAnimLight:Ljava/lang/Integer;

    .line 22
    iput-object p7, p0, Lengine/sprite/bonus/ButtonSprite;->idStaticEvent:[I

    .line 23
    iput-object p8, p0, Lengine/sprite/bonus/ButtonSprite;->idLight:Ljava/lang/Integer;

    .line 24
    invoke-direct {p0}, Lengine/sprite/bonus/ButtonSprite;->creatAnim()V

    .line 25
    invoke-static {}, Lengine/cache/LoadMapBitmap;->getBitmapsSprite()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    iget v1, p0, Lengine/sprite/bonus/ButtonSprite;->idAnim:I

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

    iget v2, p0, Lengine/sprite/bonus/ButtonSprite;->idAnim:I

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    add-int/lit8 v0, v0, 0x14

    int-to-float v0, v0

    invoke-virtual {p0, v1, v0}, Lengine/sprite/bonus/ButtonSprite;->setColisionWH(FF)V

    .line 27
    invoke-virtual {p0}, Lengine/sprite/bonus/ButtonSprite;->initMe()V

    .line 28
    return-void
.end method

.method private creatAnim()V
    .locals 4

    .prologue
    .line 33
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 34
    .local v1, "temp":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    invoke-static {}, Lengine/cache/LoadMapBitmap;->getBitmapsSprite()Ljava/util/ArrayList;

    move-result-object v2

    iget v3, p0, Lengine/sprite/bonus/ButtonSprite;->theid:I

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-lt v0, v2, :cond_0

    .line 37
    new-instance v2, Lengine/sprite/Animation;

    const/16 v3, 0x78

    invoke-direct {v2, v1, v3}, Lengine/sprite/Animation;-><init>(Ljava/util/ArrayList;I)V

    iput-object v2, p0, Lengine/sprite/bonus/ButtonSprite;->anim:Lengine/sprite/Animation;

    .line 38
    return-void

    .line 35
    :cond_0
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 34
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method


# virtual methods
.method protected drawMe(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V
    .locals 5
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "paint"    # Landroid/graphics/Paint;

    .prologue
    .line 110
    iget v0, p0, Lengine/sprite/bonus/ButtonSprite;->theid:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    .line 111
    invoke-static {}, Lengine/cache/LoadMapBitmap;->getBitmapsSprite()Ljava/util/ArrayList;

    move-result-object v0

    iget v1, p0, Lengine/sprite/bonus/ButtonSprite;->theid:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    iget v1, p0, Lengine/sprite/bonus/ButtonSprite;->idAnim:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    .line 112
    invoke-virtual {p0}, Lengine/sprite/bonus/ButtonSprite;->getX()F

    move-result v1

    invoke-virtual {p0}, Lengine/sprite/bonus/ButtonSprite;->getY()F

    move-result v2

    .line 110
    invoke-virtual {p1, v0, v1, v2, p2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 114
    :cond_0
    iget-object v0, p0, Lengine/sprite/bonus/ButtonSprite;->idLight:Ljava/lang/Integer;

    if-eqz v0, :cond_1

    invoke-static {}, Lengine/cache/LoadMapBitmap;->getBitmapsSprite()Ljava/util/ArrayList;

    move-result-object v0

    iget-object v1, p0, Lengine/sprite/bonus/ButtonSprite;->idLight:Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    .line 115
    iget-object v1, p0, Lengine/sprite/bonus/ButtonSprite;->idAnimLight:Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    .line 116
    invoke-virtual {p0}, Lengine/sprite/bonus/ButtonSprite;->getX()F

    move-result v1

    invoke-virtual {p0}, Lengine/sprite/bonus/ButtonSprite;->getWidth()F

    move-result v2

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    add-float/2addr v1, v2

    const/high16 v2, 0x41a00000    # 20.0f

    sub-float v2, v1, v2

    invoke-virtual {p0}, Lengine/sprite/bonus/ButtonSprite;->getY()F

    move-result v3

    .line 117
    invoke-static {}, Lengine/cache/LoadMapBitmap;->getBitmapsSprite()Ljava/util/ArrayList;

    move-result-object v1

    iget-object v4, p0, Lengine/sprite/bonus/ButtonSprite;->idLight:Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/ArrayList;

    .line 118
    iget-object v4, p0, Lengine/sprite/bonus/ButtonSprite;->idAnimLight:Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    int-to-float v1, v1

    sub-float v1, v3, v1

    .line 114
    invoke-virtual {p1, v0, v2, v1, p2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 120
    :cond_1
    return-void
.end method

.method protected initMe()V
    .locals 2

    .prologue
    .line 43
    iget v0, p0, Lengine/sprite/bonus/ButtonSprite;->idStatic:I

    const/16 v1, 0x26

    if-eq v0, v1, :cond_0

    iget v0, p0, Lengine/sprite/bonus/ButtonSprite;->idStatic:I

    const/16 v1, 0x28

    if-eq v0, v1, :cond_0

    .line 44
    iget v0, p0, Lengine/sprite/bonus/ButtonSprite;->idStatic:I

    const/16 v1, 0x27

    if-eq v0, v1, :cond_0

    iget v0, p0, Lengine/sprite/bonus/ButtonSprite;->idStatic:I

    const/16 v1, 0x29

    if-ne v0, v1, :cond_1

    .line 45
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lengine/sprite/bonus/ButtonSprite;->button:Z

    .line 48
    :cond_1
    return-void
.end method

.method public press()V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 100
    iget-boolean v0, p0, Lengine/sprite/bonus/ButtonSprite;->change:Z

    if-eqz v0, :cond_0

    .line 101
    iget-boolean v0, p0, Lengine/sprite/bonus/ButtonSprite;->pressed:Z

    if-eqz v0, :cond_1

    move v0, v1

    :goto_0
    iput-boolean v0, p0, Lengine/sprite/bonus/ButtonSprite;->pressed:Z

    .line 103
    iput-boolean v1, p0, Lengine/sprite/bonus/ButtonSprite;->change:Z

    .line 105
    :cond_0
    return-void

    .line 101
    :cond_1
    const/4 v0, 0x1

    goto :goto_0
.end method

.method protected updateMe(II)V
    .locals 3
    .param p1, "elapsedTime"    # I
    .param p2, "id"    # I

    .prologue
    const/4 v2, 0x1

    .line 53
    iget-boolean v0, p0, Lengine/sprite/bonus/ButtonSprite;->pressed:Z

    if-eqz v0, :cond_2

    .line 55
    iget-object v0, p0, Lengine/sprite/bonus/ButtonSprite;->anim:Lengine/sprite/Animation;

    invoke-virtual {v0, p1, v2}, Lengine/sprite/Animation;->getNextId(IZ)I

    move-result v0

    iput v0, p0, Lengine/sprite/bonus/ButtonSprite;->idAnim:I

    .line 58
    iget v0, p0, Lengine/sprite/bonus/ButtonSprite;->idAnim:I

    iget-object v1, p0, Lengine/sprite/bonus/ButtonSprite;->anim:Lengine/sprite/Animation;

    invoke-virtual {v1}, Lengine/sprite/Animation;->getArraAnim()Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    if-ne v0, v1, :cond_1

    .line 62
    iget-boolean v0, p0, Lengine/sprite/bonus/ButtonSprite;->change:Z

    if-nez v0, :cond_1

    .line 63
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lengine/sprite/bonus/ButtonSprite;->idAnimLight:Ljava/lang/Integer;

    .line 64
    iget-object v0, p0, Lengine/sprite/bonus/ButtonSprite;->event:Lengine/sprite/bonus/Event;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lengine/sprite/bonus/ButtonSprite;->event:Lengine/sprite/bonus/Event;

    iget-object v1, p0, Lengine/sprite/bonus/ButtonSprite;->Event:Lengine/sprite/Sprite;

    invoke-virtual {v0, v1}, Lengine/sprite/bonus/Event;->start(Lengine/sprite/Sprite;)V

    .line 65
    :cond_0
    iput-boolean v2, p0, Lengine/sprite/bonus/ButtonSprite;->change:Z

    .line 86
    :cond_1
    :goto_0
    return-void

    .line 72
    :cond_2
    iget-object v0, p0, Lengine/sprite/bonus/ButtonSprite;->anim:Lengine/sprite/Animation;

    invoke-virtual {v0, p1, v2}, Lengine/sprite/Animation;->getBackId(IZ)I

    move-result v0

    iput v0, p0, Lengine/sprite/bonus/ButtonSprite;->idAnim:I

    .line 73
    iget v0, p0, Lengine/sprite/bonus/ButtonSprite;->idAnim:I

    if-nez v0, :cond_1

    .line 76
    iget-boolean v0, p0, Lengine/sprite/bonus/ButtonSprite;->change:Z

    if-nez v0, :cond_1

    .line 77
    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lengine/sprite/bonus/ButtonSprite;->idAnimLight:Ljava/lang/Integer;

    .line 78
    iget-object v0, p0, Lengine/sprite/bonus/ButtonSprite;->event:Lengine/sprite/bonus/Event;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lengine/sprite/bonus/ButtonSprite;->event:Lengine/sprite/bonus/Event;

    iget-object v1, p0, Lengine/sprite/bonus/ButtonSprite;->Event:Lengine/sprite/Sprite;

    invoke-virtual {v0, v1}, Lengine/sprite/bonus/Event;->start(Lengine/sprite/Sprite;)V

    .line 79
    :cond_3
    iput-boolean v2, p0, Lengine/sprite/bonus/ButtonSprite;->change:Z

    goto :goto_0
.end method
