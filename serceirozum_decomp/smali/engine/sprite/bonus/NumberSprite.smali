.class public Lengine/sprite/bonus/NumberSprite;
.super Lengine/sprite/Sprite;
.source "NumberSprite.java"


# instance fields
.field public idInNumberTab:I

.field private idXmask:I

.field private idYmask:I

.field private update:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;IIFFII)V
    .locals 8
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "theid"    # I
    .param p3, "idanim"    # I
    .param p4, "posx"    # F
    .param p5, "posy"    # F
    .param p6, "idInVector"    # I
    .param p7, "idSatic"    # I

    .prologue
    const/4 v7, 0x0

    .line 15
    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v3, p4

    move v4, p5

    move v5, p6

    move v6, p7

    invoke-direct/range {v0 .. v6}, Lengine/sprite/Sprite;-><init>(Landroid/content/Context;IFFII)V

    .line 9
    const/4 v0, 0x1

    iput-boolean v0, p0, Lengine/sprite/bonus/NumberSprite;->update:Z

    .line 10
    iput v7, p0, Lengine/sprite/bonus/NumberSprite;->idInNumberTab:I

    .line 17
    iput p3, p0, Lengine/sprite/bonus/NumberSprite;->idInNumberTab:I

    .line 18
    iput v7, p0, Lengine/sprite/bonus/NumberSprite;->idAnim:I

    .line 20
    iget v0, p0, Lengine/sprite/bonus/NumberSprite;->mobx:F

    sget v1, Lengine/map/TiledMap;->pxWoneBrick:I

    int-to-float v1, v1

    div-float/2addr v0, v1

    float-to-int v0, v0

    iput v0, p0, Lengine/sprite/bonus/NumberSprite;->idXmask:I

    .line 21
    iget v0, p0, Lengine/sprite/bonus/NumberSprite;->moby:F

    sget v1, Lengine/map/TiledMap;->pxHoneBrick:I

    int-to-float v1, v1

    div-float/2addr v0, v1

    float-to-int v0, v0

    iput v0, p0, Lengine/sprite/bonus/NumberSprite;->idYmask:I

    .line 22
    sget-object v0, Lengine/map/TiledMap;->maskVector:Ljava/util/ArrayList;

    iget v1, p0, Lengine/sprite/bonus/NumberSprite;->idYmask:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    iget v1, p0, Lengine/sprite/bonus/NumberSprite;->idXmask:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lengine/sprite/Tiled;

    sget-object v1, Lengine/map/TiledMap;->maskVector:Ljava/util/ArrayList;

    iget v2, p0, Lengine/sprite/bonus/NumberSprite;->idYmask:I

    add-int/lit8 v2, v2, -0x1

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/ArrayList;

    iget v2, p0, Lengine/sprite/bonus/NumberSprite;->idXmask:I

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lengine/sprite/Tiled;

    invoke-virtual {v1}, Lengine/sprite/Tiled;->getId()I

    move-result v1

    invoke-virtual {v0, v1}, Lengine/sprite/Tiled;->setId(I)V

    .line 24
    return-void
.end method


# virtual methods
.method protected initMe()V
    .locals 0

    .prologue
    .line 30
    return-void
.end method

.method protected updateMe(II)V
    .locals 1
    .param p1, "elapsedTime"    # I
    .param p2, "id"    # I

    .prologue
    .line 35
    iget-boolean v0, p0, Lengine/sprite/bonus/NumberSprite;->update:Z

    if-eqz v0, :cond_0

    .line 37
    const/4 v0, 0x0

    iput-boolean v0, p0, Lengine/sprite/bonus/NumberSprite;->update:Z

    .line 39
    :cond_0
    return-void
.end method

.method public wes()V
    .locals 1

    .prologue
    .line 45
    iget-boolean v0, p0, Lengine/sprite/bonus/NumberSprite;->inMap:Z

    if-eqz v0, :cond_0

    .line 46
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lengine/sprite/bonus/NumberSprite;->setInMap(Z)V

    .line 47
    invoke-virtual {p0}, Lengine/sprite/bonus/NumberSprite;->setInZabrane()V

    .line 50
    :cond_0
    return-void
.end method
