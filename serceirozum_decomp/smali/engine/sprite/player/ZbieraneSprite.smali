.class public Lengine/sprite/player/ZbieraneSprite;
.super Lengine/sprite/Sprite;
.source "ZbieraneSprite.java"


# instance fields
.field private idXmask:I

.field private idYmask:I

.field private update:Z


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
    .line 20
    invoke-direct/range {p0 .. p6}, Lengine/sprite/Sprite;-><init>(Landroid/content/Context;IFFII)V

    .line 9
    const/4 v0, 0x1

    iput-boolean v0, p0, Lengine/sprite/player/ZbieraneSprite;->update:Z

    .line 22
    iget v0, p0, Lengine/sprite/player/ZbieraneSprite;->width:F

    iget v1, p0, Lengine/sprite/player/ZbieraneSprite;->height:F

    invoke-virtual {p0, v0, v1}, Lengine/sprite/player/ZbieraneSprite;->setColisionWH(FF)V

    .line 25
    iget v0, p0, Lengine/sprite/player/ZbieraneSprite;->mobx:F

    sget v1, Lengine/map/TiledMap;->pxWoneBrick:I

    int-to-float v1, v1

    div-float/2addr v0, v1

    float-to-int v0, v0

    iput v0, p0, Lengine/sprite/player/ZbieraneSprite;->idXmask:I

    .line 26
    iget v0, p0, Lengine/sprite/player/ZbieraneSprite;->moby:F

    sget v1, Lengine/map/TiledMap;->pxHoneBrick:I

    int-to-float v1, v1

    div-float/2addr v0, v1

    float-to-int v0, v0

    iput v0, p0, Lengine/sprite/player/ZbieraneSprite;->idYmask:I

    .line 27
    sget-object v0, Lengine/map/TiledMap;->maskVector:Ljava/util/ArrayList;

    iget v1, p0, Lengine/sprite/player/ZbieraneSprite;->idYmask:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    iget v1, p0, Lengine/sprite/player/ZbieraneSprite;->idXmask:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lengine/sprite/Tiled;

    sget-object v1, Lengine/map/TiledMap;->maskVector:Ljava/util/ArrayList;

    iget v2, p0, Lengine/sprite/player/ZbieraneSprite;->idYmask:I

    add-int/lit8 v2, v2, -0x1

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/ArrayList;

    iget v2, p0, Lengine/sprite/player/ZbieraneSprite;->idXmask:I

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lengine/sprite/Tiled;

    invoke-virtual {v1}, Lengine/sprite/Tiled;->getId()I

    move-result v1

    invoke-virtual {v0, v1}, Lengine/sprite/Tiled;->setId(I)V

    .line 30
    return-void
.end method


# virtual methods
.method protected initMe()V
    .locals 0

    .prologue
    .line 33
    return-void
.end method

.method protected updateMe(II)V
    .locals 1
    .param p1, "elapsedTime"    # I
    .param p2, "id"    # I

    .prologue
    .line 38
    iget-boolean v0, p0, Lengine/sprite/player/ZbieraneSprite;->update:Z

    if-eqz v0, :cond_0

    .line 40
    const/4 v0, 0x0

    iput-boolean v0, p0, Lengine/sprite/player/ZbieraneSprite;->update:Z

    .line 42
    :cond_0
    return-void
.end method

.method public wes()V
    .locals 1

    .prologue
    .line 45
    iget-boolean v0, p0, Lengine/sprite/player/ZbieraneSprite;->inMap:Z

    if-eqz v0, :cond_0

    .line 46
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lengine/sprite/player/ZbieraneSprite;->setInMap(Z)V

    .line 47
    invoke-virtual {p0}, Lengine/sprite/player/ZbieraneSprite;->setInZabrane()V

    .line 50
    :cond_0
    return-void
.end method
