.class public Lengine/sprite/bonus/ImageSprite;
.super Lengine/sprite/Sprite;
.source "ImageSprite.java"


# instance fields
.field anim:Lengine/sprite/Animation;

.field idXmask:I

.field idYmask:I


# direct methods
.method public constructor <init>(Landroid/content/Context;IFFII)V
    .locals 3
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "theid"    # I
    .param p3, "posx"    # F
    .param p4, "posy"    # F
    .param p5, "idInVector"    # I
    .param p6, "idSatic"    # I

    .prologue
    .line 18
    invoke-direct/range {p0 .. p6}, Lengine/sprite/Sprite;-><init>(Landroid/content/Context;IFFII)V

    .line 20
    invoke-direct {p0}, Lengine/sprite/bonus/ImageSprite;->creatAnim()V

    .line 22
    iget v0, p0, Lengine/sprite/bonus/ImageSprite;->mobx:F

    sget v1, Lengine/map/TiledMap;->pxWoneBrick:I

    int-to-float v1, v1

    div-float/2addr v0, v1

    float-to-int v0, v0

    iput v0, p0, Lengine/sprite/bonus/ImageSprite;->idXmask:I

    .line 23
    iget v0, p0, Lengine/sprite/bonus/ImageSprite;->moby:F

    sget v1, Lengine/map/TiledMap;->pxHoneBrick:I

    int-to-float v1, v1

    div-float/2addr v0, v1

    float-to-int v0, v0

    iput v0, p0, Lengine/sprite/bonus/ImageSprite;->idYmask:I

    .line 24
    sget-object v0, Lengine/map/TiledMap;->maskVector:Ljava/util/ArrayList;

    iget v1, p0, Lengine/sprite/bonus/ImageSprite;->idYmask:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    iget v1, p0, Lengine/sprite/bonus/ImageSprite;->idXmask:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lengine/sprite/Tiled;

    sget-object v1, Lengine/map/TiledMap;->maskVector:Ljava/util/ArrayList;

    iget v2, p0, Lengine/sprite/bonus/ImageSprite;->idYmask:I

    add-int/lit8 v2, v2, -0x1

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/ArrayList;

    iget v2, p0, Lengine/sprite/bonus/ImageSprite;->idXmask:I

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lengine/sprite/Tiled;

    invoke-virtual {v1}, Lengine/sprite/Tiled;->getId()I

    move-result v1

    invoke-virtual {v0, v1}, Lengine/sprite/Tiled;->setId(I)V

    .line 26
    return-void
.end method

.method private creatAnim()V
    .locals 4

    .prologue
    .line 29
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 30
    .local v1, "temp":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    invoke-static {}, Lengine/cache/LoadMapBitmap;->getBitmapsSprite()Ljava/util/ArrayList;

    move-result-object v2

    iget v3, p0, Lengine/sprite/bonus/ImageSprite;->theid:I

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-lt v0, v2, :cond_0

    .line 33
    new-instance v2, Lengine/sprite/Animation;

    const/16 v3, 0xc8

    invoke-direct {v2, v1, v3}, Lengine/sprite/Animation;-><init>(Ljava/util/ArrayList;I)V

    iput-object v2, p0, Lengine/sprite/bonus/ImageSprite;->anim:Lengine/sprite/Animation;

    .line 34
    return-void

    .line 31
    :cond_0
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 30
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method


# virtual methods
.method protected initMe()V
    .locals 0

    .prologue
    .line 40
    return-void
.end method

.method protected updateMe(II)V
    .locals 2
    .param p1, "elapsedTime"    # I
    .param p2, "id"    # I

    .prologue
    .line 45
    iget-object v0, p0, Lengine/sprite/bonus/ImageSprite;->anim:Lengine/sprite/Animation;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Lengine/sprite/Animation;->getNextId(IZ)I

    move-result v0

    iput v0, p0, Lengine/sprite/bonus/ImageSprite;->idAnim:I

    .line 46
    return-void
.end method
