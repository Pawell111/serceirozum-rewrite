.class public Lengine/sprite/enemy/SluzSprite;
.super Lengine/sprite/enemy/EnemySprite;
.source "SluzSprite.java"


# instance fields
.field private rosnie:Z

.field rosnienie:Lengine/sprite/Animation;

.field zanik:Lengine/sprite/Animation;


# direct methods
.method public constructor <init>(Landroid/content/Context;IFFII)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "theid"    # I
    .param p3, "posx"    # F
    .param p4, "posy"    # F
    .param p5, "idVector"    # I
    .param p6, "idSatic"    # I

    .prologue
    .line 19
    invoke-direct/range {p0 .. p6}, Lengine/sprite/enemy/EnemySprite;-><init>(Landroid/content/Context;IFFII)V

    .line 14
    const/4 v0, 0x0

    iput-boolean v0, p0, Lengine/sprite/enemy/SluzSprite;->rosnie:Z

    .line 20
    invoke-virtual {p0}, Lengine/sprite/enemy/SluzSprite;->initMe()V

    .line 21
    const/4 v0, 0x1

    iput-boolean v0, p0, Lengine/sprite/enemy/SluzSprite;->rosnie:Z

    .line 22
    invoke-direct {p0}, Lengine/sprite/enemy/SluzSprite;->creatAnimZ()V

    .line 23
    return-void
.end method

.method private creatAnimZ()V
    .locals 4

    .prologue
    .line 28
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 29
    .local v1, "temp":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    invoke-static {}, Lengine/cache/LoadMapBitmap;->getBitmapsSprite()Ljava/util/ArrayList;

    move-result-object v2

    iget v3, p0, Lengine/sprite/enemy/SluzSprite;->theid:I

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-lt v0, v2, :cond_0

    .line 32
    new-instance v2, Lengine/sprite/Animation;

    const/16 v3, 0x7d0

    invoke-direct {v2, v1, v3}, Lengine/sprite/Animation;-><init>(Ljava/util/ArrayList;I)V

    iput-object v2, p0, Lengine/sprite/enemy/SluzSprite;->zanik:Lengine/sprite/Animation;

    .line 33
    iget-object v2, p0, Lengine/sprite/enemy/SluzSprite;->zanik:Lengine/sprite/Animation;

    invoke-virtual {v2}, Lengine/sprite/Animation;->resetBackMinus()V

    .line 34
    return-void

    .line 30
    :cond_0
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 29
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method


# virtual methods
.method protected actionColisionDown(IIII)V
    .locals 0
    .param p1, "id"    # I
    .param p2, "elapsedTime"    # I
    .param p3, "x"    # I
    .param p4, "y"    # I

    .prologue
    .line 96
    return-void
.end method

.method protected actionColisionUp(IIII)V
    .locals 0
    .param p1, "id"    # I
    .param p2, "elapsedTime"    # I
    .param p3, "x"    # I
    .param p4, "y"    # I

    .prologue
    .line 89
    return-void
.end method

.method protected actionColisonLeft(IIII)V
    .locals 0
    .param p1, "id"    # I
    .param p2, "elapsedTime"    # I
    .param p3, "x"    # I
    .param p4, "y"    # I

    .prologue
    .line 77
    return-void
.end method

.method protected actionColisonRight(IIII)V
    .locals 0
    .param p1, "id"    # I
    .param p2, "elapsedTime"    # I
    .param p3, "x"    # I
    .param p4, "y"    # I

    .prologue
    .line 82
    return-void
.end method

.method protected drawMe(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V
    .locals 3
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "paint"    # Landroid/graphics/Paint;

    .prologue
    .line 101
    .line 102
    invoke-static {}, Lengine/cache/LoadMapBitmap;->getBitmapsSprite()Ljava/util/ArrayList;

    move-result-object v0

    iget v1, p0, Lengine/sprite/enemy/SluzSprite;->theid:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    iget v1, p0, Lengine/sprite/enemy/SluzSprite;->idAnim:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    .line 103
    invoke-virtual {p0}, Lengine/sprite/enemy/SluzSprite;->getX()F

    move-result v1

    invoke-virtual {p0}, Lengine/sprite/enemy/SluzSprite;->getY()F

    move-result v2

    .line 101
    invoke-virtual {p1, v0, v1, v2, p2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 105
    return-void
.end method

.method protected initMe()V
    .locals 2

    .prologue
    .line 44
    iget v0, p0, Lengine/sprite/enemy/SluzSprite;->width:F

    iget v1, p0, Lengine/sprite/enemy/SluzSprite;->height:F

    invoke-virtual {p0, v0, v1}, Lengine/sprite/enemy/SluzSprite;->setColisionWHSprite(FF)V

    .line 45
    iget v0, p0, Lengine/sprite/enemy/SluzSprite;->width:F

    iget v1, p0, Lengine/sprite/enemy/SluzSprite;->height:F

    invoke-virtual {p0, v0, v1}, Lengine/sprite/enemy/SluzSprite;->setColisionWH(FF)V

    .line 46
    iget v0, p0, Lengine/sprite/enemy/SluzSprite;->width:F

    iget v1, p0, Lengine/sprite/enemy/SluzSprite;->height:F

    invoke-virtual {p0, v0, v1}, Lengine/sprite/enemy/SluzSprite;->setWH(FF)V

    .line 48
    return-void
.end method

.method public isRosnie()Z
    .locals 1

    .prologue
    .line 108
    iget-boolean v0, p0, Lengine/sprite/enemy/SluzSprite;->rosnie:Z

    return v0
.end method

.method public press()V
    .locals 0

    .prologue
    .line 39
    return-void
.end method

.method protected startColision(I)V
    .locals 0
    .param p1, "elapsedTime"    # I

    .prologue
    .line 72
    return-void
.end method

.method protected updateMe(II)V
    .locals 3
    .param p1, "elapsedTime"    # I
    .param p2, "id"    # I

    .prologue
    const/4 v2, 0x0

    .line 52
    iget-boolean v0, p0, Lengine/sprite/enemy/SluzSprite;->rosnie:Z

    if-eqz v0, :cond_1

    .line 53
    iget-object v0, p0, Lengine/sprite/enemy/SluzSprite;->zanik:Lengine/sprite/Animation;

    const/16 v1, 0x190

    invoke-virtual {v0, v1}, Lengine/sprite/Animation;->setFreq(I)V

    .line 54
    iget-object v0, p0, Lengine/sprite/enemy/SluzSprite;->zanik:Lengine/sprite/Animation;

    invoke-virtual {v0, p1, v2}, Lengine/sprite/Animation;->getNextId(IZ)I

    move-result v0

    iput v0, p0, Lengine/sprite/enemy/SluzSprite;->idAnim:I

    .line 55
    iget v0, p0, Lengine/sprite/enemy/SluzSprite;->idAnim:I

    if-nez v0, :cond_0

    iput-boolean v2, p0, Lengine/sprite/enemy/SluzSprite;->rosnie:Z

    .line 64
    :cond_0
    :goto_0
    iget v0, p0, Lengine/sprite/enemy/SluzSprite;->idAnim:I

    invoke-virtual {p0, v0}, Lengine/sprite/enemy/SluzSprite;->setWH(I)V

    .line 65
    invoke-virtual {p0, p1}, Lengine/sprite/enemy/SluzSprite;->colisionOnMask(I)V

    .line 66
    return-void

    .line 57
    :cond_1
    iget-object v0, p0, Lengine/sprite/enemy/SluzSprite;->zanik:Lengine/sprite/Animation;

    const/16 v1, 0x2bc

    invoke-virtual {v0, v1}, Lengine/sprite/Animation;->setFreq(I)V

    .line 58
    iget-object v0, p0, Lengine/sprite/enemy/SluzSprite;->zanik:Lengine/sprite/Animation;

    invoke-virtual {v0, p1, v2}, Lengine/sprite/Animation;->getNextId(IZ)I

    move-result v0

    iput v0, p0, Lengine/sprite/enemy/SluzSprite;->idAnim:I

    .line 59
    iget v0, p0, Lengine/sprite/enemy/SluzSprite;->idAnim:I

    iget-object v1, p0, Lengine/sprite/enemy/SluzSprite;->zanik:Lengine/sprite/Animation;

    iget-object v2, p0, Lengine/sprite/enemy/SluzSprite;->zanik:Lengine/sprite/Animation;

    invoke-virtual {v2}, Lengine/sprite/Animation;->getArraAnim()Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    invoke-virtual {v1, v2}, Lengine/sprite/Animation;->getFrame(I)I

    move-result v1

    if-ne v0, v1, :cond_0

    .line 61
    const/16 v0, -0x64

    invoke-virtual {p0, v0}, Lengine/sprite/enemy/SluzSprite;->changeLife(I)V

    goto :goto_0
.end method
