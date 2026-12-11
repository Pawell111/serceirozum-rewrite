.class public Lengine/sprite/bonus/EndMapSprite;
.super Lengine/sprite/bonus/EventSprite;
.source "EndMapSprite.java"


# instance fields
.field anim:Lengine/sprite/Animation;

.field change:Z

.field idAnimLight:Ljava/lang/Integer;

.field idLight:Ljava/lang/Integer;

.field pressed:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;IFFIIILjava/lang/Integer;)V
    .locals 3
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "theid"    # I
    .param p3, "posx"    # F
    .param p4, "posy"    # F
    .param p5, "idInVector"    # I
    .param p6, "idSatic"    # I
    .param p7, "idStaticEvent"    # I
    .param p8, "idLight"    # Ljava/lang/Integer;

    .prologue
    const/4 v2, 0x1

    const/4 v1, 0x0

    .line 21
    invoke-direct/range {p0 .. p6}, Lengine/sprite/bonus/EventSprite;-><init>(Landroid/content/Context;IFFII)V

    .line 14
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lengine/sprite/bonus/EndMapSprite;->idLight:Ljava/lang/Integer;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lengine/sprite/bonus/EndMapSprite;->idAnimLight:Ljava/lang/Integer;

    .line 15
    iput-boolean v1, p0, Lengine/sprite/bonus/EndMapSprite;->pressed:Z

    iput-boolean v2, p0, Lengine/sprite/bonus/EndMapSprite;->change:Z

    .line 22
    new-array v0, v2, [I

    aput p7, v0, v1

    iput-object v0, p0, Lengine/sprite/bonus/EndMapSprite;->idStaticEvent:[I

    .line 23
    iput-object p8, p0, Lengine/sprite/bonus/EndMapSprite;->idLight:Ljava/lang/Integer;

    .line 24
    invoke-direct {p0}, Lengine/sprite/bonus/EndMapSprite;->creatAnim()V

    .line 25
    invoke-static {}, Lengine/cache/LoadMapBitmap;->getBitmapsSprite()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    iget v1, p0, Lengine/sprite/bonus/EndMapSprite;->idAnim:I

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

    iget v2, p0, Lengine/sprite/bonus/EndMapSprite;->idAnim:I

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0, v1, v0}, Lengine/sprite/bonus/EndMapSprite;->setColisionWH(FF)V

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

    iget v3, p0, Lengine/sprite/bonus/EndMapSprite;->theid:I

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

    iput-object v2, p0, Lengine/sprite/bonus/EndMapSprite;->anim:Lengine/sprite/Animation;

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
    .locals 0
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "paint"    # Landroid/graphics/Paint;

    .prologue
    .line 114
    return-void
.end method

.method protected initMe()V
    .locals 0

    .prologue
    .line 44
    return-void
.end method

.method public press()V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 95
    iget-boolean v0, p0, Lengine/sprite/bonus/EndMapSprite;->change:Z

    if-eqz v0, :cond_0

    .line 96
    iget-boolean v0, p0, Lengine/sprite/bonus/EndMapSprite;->pressed:Z

    if-eqz v0, :cond_1

    move v0, v1

    :goto_0
    iput-boolean v0, p0, Lengine/sprite/bonus/EndMapSprite;->pressed:Z

    .line 98
    iput-boolean v1, p0, Lengine/sprite/bonus/EndMapSprite;->change:Z

    .line 100
    :cond_0
    return-void

    .line 96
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

    .line 49
    iget-boolean v0, p0, Lengine/sprite/bonus/EndMapSprite;->pressed:Z

    if-eqz v0, :cond_1

    .line 51
    iget-object v0, p0, Lengine/sprite/bonus/EndMapSprite;->anim:Lengine/sprite/Animation;

    invoke-virtual {v0, p1, v2}, Lengine/sprite/Animation;->getNextId(IZ)I

    move-result v0

    iput v0, p0, Lengine/sprite/bonus/EndMapSprite;->idAnim:I

    .line 54
    iget v0, p0, Lengine/sprite/bonus/EndMapSprite;->idAnim:I

    iget-object v1, p0, Lengine/sprite/bonus/EndMapSprite;->anim:Lengine/sprite/Animation;

    invoke-virtual {v1}, Lengine/sprite/Animation;->getArraAnim()Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    if-ne v0, v1, :cond_0

    .line 58
    iget-boolean v0, p0, Lengine/sprite/bonus/EndMapSprite;->change:Z

    if-nez v0, :cond_0

    .line 59
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lengine/sprite/bonus/EndMapSprite;->idAnimLight:Ljava/lang/Integer;

    .line 60
    iget-object v0, p0, Lengine/sprite/bonus/EndMapSprite;->event:Lengine/sprite/bonus/Event;

    iget-object v1, p0, Lengine/sprite/bonus/EndMapSprite;->Event:Lengine/sprite/Sprite;

    invoke-virtual {v0, v1}, Lengine/sprite/bonus/Event;->start(Lengine/sprite/Sprite;)V

    .line 61
    iput-boolean v2, p0, Lengine/sprite/bonus/EndMapSprite;->change:Z

    .line 82
    :cond_0
    :goto_0
    return-void

    .line 68
    :cond_1
    iget-object v0, p0, Lengine/sprite/bonus/EndMapSprite;->anim:Lengine/sprite/Animation;

    invoke-virtual {v0, p1, v2}, Lengine/sprite/Animation;->getBackId(IZ)I

    move-result v0

    iput v0, p0, Lengine/sprite/bonus/EndMapSprite;->idAnim:I

    .line 69
    iget v0, p0, Lengine/sprite/bonus/EndMapSprite;->idAnim:I

    if-nez v0, :cond_0

    .line 72
    iget-boolean v0, p0, Lengine/sprite/bonus/EndMapSprite;->change:Z

    if-nez v0, :cond_0

    .line 73
    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lengine/sprite/bonus/EndMapSprite;->idAnimLight:Ljava/lang/Integer;

    .line 74
    iget-object v0, p0, Lengine/sprite/bonus/EndMapSprite;->event:Lengine/sprite/bonus/Event;

    iget-object v1, p0, Lengine/sprite/bonus/EndMapSprite;->Event:Lengine/sprite/Sprite;

    invoke-virtual {v0, v1}, Lengine/sprite/bonus/Event;->start(Lengine/sprite/Sprite;)V

    .line 75
    iput-boolean v2, p0, Lengine/sprite/bonus/EndMapSprite;->change:Z

    goto :goto_0
.end method
