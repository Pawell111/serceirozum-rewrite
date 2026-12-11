.class public Lengine/sprite/player/BoxSprite;
.super Lengine/sprite/player/Player;
.source "BoxSprite.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "Serce"


# instance fields
.field private final MOVE_SPEED:Ljava/lang/Integer;

.field private collisionOnWall:Z

.field private collisionOnWall2:Z

.field private count:I


# direct methods
.method public constructor <init>(Landroid/content/Context;IFFII)V
    .locals 4
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "theid"    # I
    .param p3, "posx"    # F
    .param p4, "posy"    # F
    .param p5, "idInVector"    # I
    .param p6, "idSatic"    # I

    .prologue
    const/high16 v3, 0x40c00000    # 6.0f

    const/high16 v2, 0x40400000    # 3.0f

    .line 22
    invoke-direct/range {p0 .. p6}, Lengine/sprite/player/Player;-><init>(Landroid/content/Context;IFFII)V

    .line 14
    const/high16 v0, 0x41980000    # 19.0f

    sget v1, Lengine/game/logic/GameManager;->speedFactor:F

    mul-float/2addr v0, v1

    float-to-int v0, v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lengine/sprite/player/BoxSprite;->MOVE_SPEED:Ljava/lang/Integer;

    .line 18
    const/4 v0, 0x0

    iput v0, p0, Lengine/sprite/player/BoxSprite;->count:I

    .line 23
    const/16 v0, 0x3c

    if-eq p6, v0, :cond_0

    .line 24
    iget v0, p0, Lengine/sprite/player/BoxSprite;->width:F

    iget v1, p0, Lengine/sprite/player/BoxSprite;->width:F

    div-float/2addr v1, v2

    sub-float/2addr v0, v1

    iget v1, p0, Lengine/sprite/player/BoxSprite;->height:F

    invoke-virtual {p0, v0, v1}, Lengine/sprite/player/BoxSprite;->setColisionWHSprite(FF)V

    .line 25
    iget v0, p0, Lengine/sprite/player/BoxSprite;->width:F

    iget v1, p0, Lengine/sprite/player/BoxSprite;->width:F

    div-float/2addr v1, v2

    sub-float/2addr v0, v1

    iget v1, p0, Lengine/sprite/player/BoxSprite;->height:F

    invoke-virtual {p0, v0, v1}, Lengine/sprite/player/BoxSprite;->setColisionWH(FF)V

    .line 26
    iget v0, p0, Lengine/sprite/player/BoxSprite;->width:F

    div-float/2addr v0, v3

    iput v0, p0, Lengine/sprite/player/BoxSprite;->colisionDestX:F

    .line 27
    iget v0, p0, Lengine/sprite/player/BoxSprite;->width:F

    div-float/2addr v0, v3

    iput v0, p0, Lengine/sprite/player/BoxSprite;->colisionDestXSprite:F

    .line 32
    :goto_0
    return-void

    .line 29
    :cond_0
    iget v0, p0, Lengine/sprite/player/BoxSprite;->width:F

    iget v1, p0, Lengine/sprite/player/BoxSprite;->height:F

    invoke-virtual {p0, v0, v1}, Lengine/sprite/player/BoxSprite;->setColisionWH(FF)V

    goto :goto_0
.end method


# virtual methods
.method protected actionColisionDown(IIII)V
    .locals 5
    .param p1, "id"    # I
    .param p2, "elapsedTime"    # I
    .param p3, "x"    # I
    .param p4, "y"    # I

    .prologue
    const/4 v4, 0x1

    const/4 v3, 0x0

    .line 163
    packed-switch p1, :pswitch_data_0

    .line 191
    :cond_0
    :goto_0
    return-void

    .line 165
    :pswitch_0
    iput-boolean v4, p0, Lengine/sprite/player/BoxSprite;->plywa:Z

    .line 166
    iput-boolean v4, p0, Lengine/sprite/player/BoxSprite;->clickedUp:Z

    .line 167
    iget-object v0, p0, Lengine/sprite/player/BoxSprite;->MOVE_SPEED:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    iput v0, p0, Lengine/sprite/player/BoxSprite;->move_speed:I

    .line 168
    sget-object v0, Lengine/map/TiledMap;->maskVector:Ljava/util/ArrayList;

    invoke-virtual {v0, p4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lengine/sprite/Tiled;

    invoke-virtual {v0}, Lengine/sprite/Tiled;->getObY()I

    move-result v0

    add-int/lit8 v0, v0, 0x14

    int-to-float v0, v0

    invoke-virtual {p0}, Lengine/sprite/player/BoxSprite;->getObY()F

    move-result v1

    .line 169
    invoke-virtual {p0}, Lengine/sprite/player/BoxSprite;->getColisionHeight()F

    move-result v2

    add-float/2addr v1, v2

    cmpl-float v0, v0, v1

    if-gtz v0, :cond_1

    .line 173
    iput-boolean v4, p0, Lengine/sprite/player/BoxSprite;->nurkowanie:Z

    .line 176
    :cond_1
    iget-boolean v0, p0, Lengine/sprite/player/BoxSprite;->slope:Z

    if-eqz v0, :cond_0

    .line 177
    iput-boolean v3, p0, Lengine/sprite/player/BoxSprite;->slope:Z

    .line 178
    iput-boolean v3, p0, Lengine/sprite/player/BoxSprite;->clickedUp:Z

    .line 179
    iput-boolean v3, p0, Lengine/sprite/player/BoxSprite;->slopeStart:Z

    goto :goto_0

    .line 186
    :pswitch_1
    iput-boolean v4, p0, Lengine/sprite/player/BoxSprite;->nurkowanie:Z

    .line 187
    iput-boolean v3, p0, Lengine/sprite/player/BoxSprite;->slopeStart:Z

    goto :goto_0

    .line 163
    :pswitch_data_0
    .packed-switch 0x16
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method protected actionColisionDownFloor(IIII)V
    .locals 4
    .param p1, "id"    # I
    .param p2, "elapsedTime"    # I
    .param p3, "x"    # I
    .param p4, "y"    # I

    .prologue
    const/4 v3, 0x1

    const v2, -0x3824d100    # -112222.0f

    const/4 v1, 0x0

    .line 195
    sparse-switch p1, :sswitch_data_0

    .line 226
    :cond_0
    :goto_0
    return-void

    .line 198
    :sswitch_0
    iput v1, p0, Lengine/sprite/player/BoxSprite;->destY:F

    .line 200
    sget-object v0, Lengine/map/TiledMap;->maskVector:Ljava/util/ArrayList;

    invoke-virtual {v0, p4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lengine/sprite/Tiled;

    invoke-virtual {v0}, Lengine/sprite/Tiled;->getMapColisionY()F

    move-result v0

    invoke-virtual {p0}, Lengine/sprite/player/BoxSprite;->getColisionHeight()F

    move-result v1

    sub-float/2addr v0, v1

    invoke-virtual {p0, v0}, Lengine/sprite/player/BoxSprite;->setObY(F)V

    .line 202
    iput-boolean v3, p0, Lengine/sprite/player/BoxSprite;->colisionOnFloor:Z

    .line 204
    iget-boolean v0, p0, Lengine/sprite/player/BoxSprite;->jumpPower:Z

    if-nez v0, :cond_0

    .line 207
    iput v2, p0, Lengine/sprite/player/BoxSprite;->destYB:F

    goto :goto_0

    .line 212
    :sswitch_1
    iget v0, p0, Lengine/sprite/player/BoxSprite;->destY:F

    cmpl-float v0, v0, v1

    if-lez v0, :cond_1

    iput v1, p0, Lengine/sprite/player/BoxSprite;->destY:F

    .line 213
    :cond_1
    sget-object v0, Lengine/map/TiledMap;->maskVector:Ljava/util/ArrayList;

    invoke-virtual {v0, p4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lengine/sprite/Tiled;

    invoke-virtual {v0}, Lengine/sprite/Tiled;->getMapColisionY()F

    move-result v0

    invoke-virtual {p0}, Lengine/sprite/player/BoxSprite;->getColisionHeight()F

    move-result v1

    sub-float/2addr v0, v1

    invoke-virtual {p0, v0}, Lengine/sprite/player/BoxSprite;->setObY(F)V

    .line 215
    iput-boolean v3, p0, Lengine/sprite/player/BoxSprite;->colisionOnFloor:Z

    .line 217
    iget-boolean v0, p0, Lengine/sprite/player/BoxSprite;->jumpPower:Z

    if-nez v0, :cond_0

    .line 220
    iput v2, p0, Lengine/sprite/player/BoxSprite;->destYB:F

    goto :goto_0

    .line 195
    nop

    :sswitch_data_0
    .sparse-switch
        0x4 -> :sswitch_0
        0xa -> :sswitch_1
    .end sparse-switch
.end method

.method protected actionColisionUp(IIII)V
    .locals 2
    .param p1, "id"    # I
    .param p2, "elapsedTime"    # I
    .param p3, "x"    # I
    .param p4, "y"    # I

    .prologue
    .line 147
    packed-switch p1, :pswitch_data_0

    .line 158
    :goto_0
    return-void

    .line 149
    :pswitch_0
    iget v0, p0, Lengine/sprite/player/BoxSprite;->destY:F

    const/4 v1, 0x0

    cmpg-float v0, v0, v1

    if-gez v0, :cond_0

    .line 150
    const/4 v0, 0x1

    iput-boolean v0, p0, Lengine/sprite/player/BoxSprite;->colisionOnCeiling:Z

    .line 151
    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lengine/sprite/player/BoxSprite;->skillJump:Z

    .line 152
    sget-object v0, Lengine/map/TiledMap;->maskVector:Ljava/util/ArrayList;

    invoke-virtual {v0, p4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lengine/sprite/Tiled;

    invoke-virtual {v0}, Lengine/sprite/Tiled;->getObY()I

    move-result v0

    .line 153
    sget v1, Lengine/map/TiledMap;->pxHoneBrick:I

    add-int/2addr v0, v1

    int-to-float v0, v0

    .line 152
    iput v0, p0, Lengine/sprite/player/BoxSprite;->obYJ:F

    goto :goto_0

    .line 147
    :pswitch_data_0
    .packed-switch 0x4
        :pswitch_0
    .end packed-switch
.end method

.method protected actionColisonLeft(IIII)V
    .locals 3
    .param p1, "id"    # I
    .param p2, "elapsedTime"    # I
    .param p3, "x"    # I
    .param p4, "y"    # I

    .prologue
    const/4 v2, 0x1

    const/4 v1, 0x0

    .line 55
    packed-switch p1, :pswitch_data_0

    .line 97
    :cond_0
    :goto_0
    return-void

    .line 57
    :pswitch_0
    iget v0, p0, Lengine/sprite/player/BoxSprite;->destX:F

    cmpg-float v0, v0, v1

    if-gez v0, :cond_0

    .line 58
    iput v1, p0, Lengine/sprite/player/BoxSprite;->destX:F

    .line 61
    iput-boolean v2, p0, Lengine/sprite/player/BoxSprite;->collisionOnWall:Z

    .line 62
    iput-boolean v2, p0, Lengine/sprite/player/BoxSprite;->collisionOnWall2:Z

    .line 63
    const/4 v0, 0x0

    iput-boolean v0, p0, Lengine/sprite/player/BoxSprite;->skillJump:Z

    .line 64
    sget-object v0, Lengine/map/TiledMap;->maskVector:Ljava/util/ArrayList;

    invoke-virtual {v0, p4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lengine/sprite/Tiled;

    invoke-virtual {v0}, Lengine/sprite/Tiled;->getMapColisionX()F

    move-result v1

    sget-object v0, Lengine/map/TiledMap;->maskVector:Ljava/util/ArrayList;

    invoke-virtual {v0, p4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lengine/sprite/Tiled;

    invoke-virtual {v0}, Lengine/sprite/Tiled;->getColisionWidth()I

    move-result v0

    int-to-float v0, v0

    add-float/2addr v0, v1

    invoke-virtual {p0, v0}, Lengine/sprite/player/BoxSprite;->setObX(F)V

    goto :goto_0

    .line 55
    nop

    :pswitch_data_0
    .packed-switch 0x4
        :pswitch_0
    .end packed-switch
.end method

.method protected actionColisonOnSprite(Lengine/sprite/Sprite;I)V
    .locals 2
    .param p1, "s"    # Lengine/sprite/Sprite;
    .param p2, "result"    # I

    .prologue
    const/4 v1, 0x0

    .line 271
    invoke-virtual {p1}, Lengine/sprite/Sprite;->getIdInStatic()I

    move-result v0

    sparse-switch v0, :sswitch_data_0

    .line 313
    :goto_0
    return-void

    .line 274
    :sswitch_0
    invoke-virtual {p0, p1, p2}, Lengine/sprite/player/BoxSprite;->collisionOnBoxSmallLeftRight(Lengine/sprite/Sprite;I)V

    goto :goto_0

    .line 277
    :sswitch_1
    invoke-virtual {p0, p1, p2}, Lengine/sprite/player/BoxSprite;->collisionOnBoxSmallLeftRight(Lengine/sprite/Sprite;I)V

    goto :goto_0

    .line 283
    :sswitch_2
    invoke-virtual {p0, p1, p2, v1, v1}, Lengine/sprite/player/BoxSprite;->collisionOnKrata(Lengine/sprite/Sprite;ILjava/lang/Integer;[I)V

    goto :goto_0

    .line 286
    :sswitch_3
    invoke-virtual {p0, p1, p2, v1, v1}, Lengine/sprite/player/BoxSprite;->collisionOnKrata(Lengine/sprite/Sprite;ILjava/lang/Integer;[I)V

    goto :goto_0

    .line 289
    :sswitch_4
    invoke-virtual {p0, p1, p2, v1, v1}, Lengine/sprite/player/BoxSprite;->collisionOnKrata(Lengine/sprite/Sprite;ILjava/lang/Integer;[I)V

    goto :goto_0

    .line 292
    :sswitch_5
    invoke-virtual {p0, p1, p2, v1, v1}, Lengine/sprite/player/BoxSprite;->collisionOnKrata(Lengine/sprite/Sprite;ILjava/lang/Integer;[I)V

    goto :goto_0

    .line 295
    :sswitch_6
    invoke-virtual {p0, p1, p2, v1, v1}, Lengine/sprite/player/BoxSprite;->collisionOnKrata(Lengine/sprite/Sprite;ILjava/lang/Integer;[I)V

    goto :goto_0

    .line 298
    :sswitch_7
    invoke-virtual {p0, p1, p2, v1, v1}, Lengine/sprite/player/BoxSprite;->collisionOnKrata(Lengine/sprite/Sprite;ILjava/lang/Integer;[I)V

    goto :goto_0

    .line 301
    :sswitch_8
    invoke-virtual {p0, p1, p2, v1, v1}, Lengine/sprite/player/BoxSprite;->collisionOnKrata(Lengine/sprite/Sprite;ILjava/lang/Integer;[I)V

    goto :goto_0

    .line 304
    :sswitch_9
    invoke-virtual {p0, p1, p2, v1, v1}, Lengine/sprite/player/BoxSprite;->collisionOnKrata(Lengine/sprite/Sprite;ILjava/lang/Integer;[I)V

    goto :goto_0

    .line 271
    nop

    :sswitch_data_0
    .sparse-switch
        0x3c -> :sswitch_0
        0x42 -> :sswitch_1
        0x72 -> :sswitch_3
        0x73 -> :sswitch_2
        0x74 -> :sswitch_4
        0x75 -> :sswitch_5
        0x76 -> :sswitch_6
        0x77 -> :sswitch_8
        0x78 -> :sswitch_7
        0x79 -> :sswitch_9
    .end sparse-switch
.end method

.method protected actionColisonRight(IIII)V
    .locals 3
    .param p1, "id"    # I
    .param p2, "elapsedTime"    # I
    .param p3, "x"    # I
    .param p4, "y"    # I

    .prologue
    const/4 v2, 0x1

    const/4 v1, 0x0

    .line 101
    packed-switch p1, :pswitch_data_0

    .line 143
    :cond_0
    :goto_0
    return-void

    .line 103
    :pswitch_0
    iget v0, p0, Lengine/sprite/player/BoxSprite;->destX:F

    cmpl-float v0, v0, v1

    if-lez v0, :cond_0

    .line 104
    iput v1, p0, Lengine/sprite/player/BoxSprite;->destX:F

    .line 107
    const/4 v0, 0x0

    iput-boolean v0, p0, Lengine/sprite/player/BoxSprite;->skillJump:Z

    .line 108
    iput-boolean v2, p0, Lengine/sprite/player/BoxSprite;->collisionOnWall:Z

    .line 109
    iput-boolean v2, p0, Lengine/sprite/player/BoxSprite;->collisionOnWall2:Z

    .line 110
    sget-object v0, Lengine/map/TiledMap;->maskVector:Ljava/util/ArrayList;

    invoke-virtual {v0, p4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lengine/sprite/Tiled;

    invoke-virtual {v0}, Lengine/sprite/Tiled;->getMapColisionX()F

    move-result v0

    invoke-virtual {p0}, Lengine/sprite/player/BoxSprite;->getWidth()F

    move-result v1

    sub-float/2addr v0, v1

    invoke-virtual {p0, v0}, Lengine/sprite/player/BoxSprite;->setObX(F)V

    goto :goto_0

    .line 101
    :pswitch_data_0
    .packed-switch 0x4
        :pswitch_0
    .end packed-switch
.end method

.method protected actionDown(I)V
    .locals 0
    .param p1, "elapsedTime"    # I

    .prologue
    .line 353
    return-void
.end method

.method protected actionEnter(I)V
    .locals 0
    .param p1, "elapsedTime"    # I

    .prologue
    .line 366
    return-void
.end method

.method protected actionFire(I)V
    .locals 0
    .param p1, "elapsedTime"    # I

    .prologue
    .line 370
    return-void
.end method

.method protected actionLeft(I)V
    .locals 0
    .param p1, "elapsedTime"    # I

    .prologue
    .line 341
    return-void
.end method

.method protected actionNone(I)V
    .locals 0
    .param p1, "elapsedTime"    # I

    .prologue
    .line 357
    return-void
.end method

.method protected actionRight(I)V
    .locals 0
    .param p1, "elapsedTime"    # I

    .prologue
    .line 345
    return-void
.end method

.method protected actionStartColsionOnSprite(I)V
    .locals 3
    .param p1, "elapsedTime"    # I

    .prologue
    const/4 v2, 0x0

    .line 248
    iput-boolean v2, p0, Lengine/sprite/player/BoxSprite;->colisionOnPlatform:Z

    .line 249
    iput-boolean v2, p0, Lengine/sprite/player/BoxSprite;->colisionOnRobot:Z

    .line 250
    iput-boolean v2, p0, Lengine/sprite/player/BoxSprite;->nojump:Z

    .line 251
    iput-boolean v2, p0, Lengine/sprite/player/BoxSprite;->amortyzation:Z

    .line 252
    iput-boolean v2, p0, Lengine/sprite/player/BoxSprite;->jumpPower:Z

    .line 253
    iput-boolean v2, p0, Lengine/sprite/player/BoxSprite;->colisionOnFloor:Z

    .line 254
    iput-boolean v2, p0, Lengine/sprite/player/BoxSprite;->colisionOnCeiling:Z

    .line 255
    iput-boolean v2, p0, Lengine/sprite/player/BoxSprite;->plywa:Z

    .line 256
    iput-boolean v2, p0, Lengine/sprite/player/BoxSprite;->plywag:Z

    .line 257
    iput-boolean v2, p0, Lengine/sprite/player/BoxSprite;->nurkowanie:Z

    .line 258
    iget-boolean v0, p0, Lengine/sprite/player/BoxSprite;->collisionOnWall:Z

    if-eqz v0, :cond_0

    iget v0, p0, Lengine/sprite/player/BoxSprite;->count:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lengine/sprite/player/BoxSprite;->count:I

    .line 259
    :cond_0
    iget v0, p0, Lengine/sprite/player/BoxSprite;->count:I

    const/4 v1, 0x4

    if-le v0, v1, :cond_1

    .line 260
    iput-boolean v2, p0, Lengine/sprite/player/BoxSprite;->collisionOnWall2:Z

    .line 261
    iput v2, p0, Lengine/sprite/player/BoxSprite;->count:I

    .line 263
    :cond_1
    iput-boolean v2, p0, Lengine/sprite/player/BoxSprite;->collisionOnWall:Z

    .line 265
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lengine/sprite/player/BoxSprite;->jumpMn:F

    .line 266
    return-void
.end method

.method protected actionUp(I)V
    .locals 0
    .param p1, "elapsedTime"    # I

    .prologue
    .line 349
    return-void
.end method

.method public isCollisionOnWall()Z
    .locals 1

    .prologue
    .line 336
    iget-boolean v0, p0, Lengine/sprite/player/BoxSprite;->collisionOnWall2:Z

    return v0
.end method

.method protected mesageNone(I)V
    .locals 0
    .param p1, "elapsedTime"    # I

    .prologue
    .line 362
    return-void
.end method

.method public setCatch(Z)V
    .locals 0
    .param p1, "wyn"    # Z

    .prologue
    .line 316
    iput-boolean p1, p0, Lengine/sprite/player/BoxSprite;->iscCatch:Z

    .line 317
    return-void
.end method

.method public setJumpPower(I)V
    .locals 1
    .param p1, "jump"    # I

    .prologue
    .line 332
    int-to-float v0, p1

    iput v0, p0, Lengine/sprite/player/BoxSprite;->jump:F

    .line 333
    return-void
.end method

.method public setSkillJump(Z)V
    .locals 0
    .param p1, "i"    # Z

    .prologue
    .line 328
    iput-boolean p1, p0, Lengine/sprite/player/BoxSprite;->skillJump:Z

    .line 329
    return-void
.end method

.method public setStandLeft(Z)V
    .locals 0
    .param p1, "i"    # Z

    .prologue
    .line 320
    iput-boolean p1, p0, Lengine/sprite/player/BoxSprite;->standLeft:Z

    .line 321
    return-void
.end method

.method public setStandRight(Z)V
    .locals 0
    .param p1, "i"    # Z

    .prologue
    .line 324
    iput-boolean p1, p0, Lengine/sprite/player/BoxSprite;->standRight:Z

    .line 325
    return-void
.end method

.method protected startColision(I)V
    .locals 2
    .param p1, "elapsedTime"    # I

    .prologue
    const/4 v1, 0x6

    .line 36
    iget-boolean v0, p0, Lengine/sprite/player/BoxSprite;->standLeft:Z

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lengine/sprite/player/BoxSprite;->skillJump:Z

    if-eqz v0, :cond_1

    .line 39
    iput v1, p0, Lengine/sprite/player/BoxSprite;->move_speed:I

    .line 41
    iget v0, p0, Lengine/sprite/player/BoxSprite;->destX:F

    iget v1, p0, Lengine/sprite/player/BoxSprite;->move_speed:I

    mul-int/2addr v1, p1

    div-int/lit8 v1, v1, 0x64

    int-to-float v1, v1

    sub-float/2addr v0, v1

    iput v0, p0, Lengine/sprite/player/BoxSprite;->destX:F

    .line 50
    :cond_0
    :goto_0
    return-void

    .line 43
    :cond_1
    iget-boolean v0, p0, Lengine/sprite/player/BoxSprite;->standRight:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lengine/sprite/player/BoxSprite;->skillJump:Z

    if-eqz v0, :cond_0

    .line 46
    iput v1, p0, Lengine/sprite/player/BoxSprite;->move_speed:I

    .line 47
    iget v0, p0, Lengine/sprite/player/BoxSprite;->destX:F

    iget v1, p0, Lengine/sprite/player/BoxSprite;->move_speed:I

    mul-int/2addr v1, p1

    div-int/lit8 v1, v1, 0x64

    int-to-float v1, v1

    add-float/2addr v0, v1

    iput v0, p0, Lengine/sprite/player/BoxSprite;->destX:F

    goto :goto_0
.end method
