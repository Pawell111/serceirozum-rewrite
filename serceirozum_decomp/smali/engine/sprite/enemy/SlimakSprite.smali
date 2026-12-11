.class public Lengine/sprite/enemy/SlimakSprite;
.super Lengine/sprite/enemy/EnemyMatrixSprite;
.source "SlimakSprite.java"


# instance fields
.field private final DOWN:I

.field private final LEFT:I

.field private final NONE_X:I

.field private final NONE_Y:I

.field private final RIGHT:I

.field private final UP:I

.field private action_X:I

.field private action_Y:I

.field private doo:I

.field fire:Lengine/sprite/Animation;

.field left:Lengine/sprite/Animation;

.field private pressed:Z

.field right:Lengine/sprite/Animation;

.field private sluz:Lengine/sprite/enemy/SluzSprite;

.field private speedMove:I

.field private time:I


# direct methods
.method public constructor <init>(Landroid/content/Context;IFFIILjava/lang/Integer;)V
    .locals 8
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "theid"    # I
    .param p3, "posx"    # F
    .param p4, "posy"    # F
    .param p5, "idVector"    # I
    .param p6, "idSatic"    # I
    .param p7, "idLight"    # Ljava/lang/Integer;

    .prologue
    const/4 v7, 0x4

    const/4 v6, 0x5

    const/4 v5, 0x2

    const/4 v4, 0x1

    const/4 v3, 0x0

    .line 36
    invoke-direct/range {p0 .. p6}, Lengine/sprite/enemy/EnemyMatrixSprite;-><init>(Landroid/content/Context;IFFII)V

    .line 18
    const/high16 v1, 0x40a00000    # 5.0f

    sget v2, Lengine/game/logic/GameManager;->speedFactor:F

    mul-float/2addr v1, v2

    float-to-int v1, v1

    iput v1, p0, Lengine/sprite/enemy/SlimakSprite;->speedMove:I

    .line 20
    iput v4, p0, Lengine/sprite/enemy/SlimakSprite;->LEFT:I

    iput v5, p0, Lengine/sprite/enemy/SlimakSprite;->RIGHT:I

    iput v5, p0, Lengine/sprite/enemy/SlimakSprite;->UP:I

    iput v7, p0, Lengine/sprite/enemy/SlimakSprite;->DOWN:I

    iput v3, p0, Lengine/sprite/enemy/SlimakSprite;->NONE_X:I

    .line 21
    iput v6, p0, Lengine/sprite/enemy/SlimakSprite;->NONE_Y:I

    .line 22
    iput v6, p0, Lengine/sprite/enemy/SlimakSprite;->action_Y:I

    iput v3, p0, Lengine/sprite/enemy/SlimakSprite;->action_X:I

    .line 24
    iput-boolean v3, p0, Lengine/sprite/enemy/SlimakSprite;->pressed:Z

    .line 25
    const/4 v1, 0x0

    iput-object v1, p0, Lengine/sprite/enemy/SlimakSprite;->sluz:Lengine/sprite/enemy/SluzSprite;

    .line 32
    const/16 v1, 0xfa0

    iput v1, p0, Lengine/sprite/enemy/SlimakSprite;->doo:I

    .line 38
    invoke-virtual {p0}, Lengine/sprite/enemy/SlimakSprite;->initMe()V

    .line 39
    iput-boolean v4, p0, Lengine/sprite/enemy/SlimakSprite;->pressed:Z

    .line 41
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 42
    .local v0, "templeft":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 43
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 44
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 45
    const/4 v1, 0x3

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 46
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 47
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 48
    const/4 v1, 0x6

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 49
    const/4 v1, 0x7

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 50
    const/16 v1, 0x8

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 51
    const/16 v1, 0x9

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 52
    new-instance v1, Lengine/sprite/Animation;

    const/16 v2, 0x50

    invoke-direct {v1, v0, v2}, Lengine/sprite/Animation;-><init>(Ljava/util/ArrayList;I)V

    iput-object v1, p0, Lengine/sprite/enemy/SlimakSprite;->left:Lengine/sprite/Animation;

    .line 69
    return-void
.end method

.method private changeXY(I)V
    .locals 2
    .param p1, "elapsedTime"    # I

    .prologue
    .line 169
    iget v0, p0, Lengine/sprite/enemy/SlimakSprite;->obx:F

    iget v1, p0, Lengine/sprite/enemy/SlimakSprite;->destX:F

    add-float/2addr v0, v1

    iput v0, p0, Lengine/sprite/enemy/SlimakSprite;->obx:F

    .line 170
    iget v0, p0, Lengine/sprite/enemy/SlimakSprite;->oby:F

    iget v1, p0, Lengine/sprite/enemy/SlimakSprite;->destY:F

    add-float/2addr v0, v1

    iput v0, p0, Lengine/sprite/enemy/SlimakSprite;->oby:F

    .line 171
    return-void
.end method

.method public static random()I
    .locals 4

    .prologue
    .line 165
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v0

    const-wide v2, 0x40af400000000000L    # 4000.0

    mul-double/2addr v0, v2

    double-to-int v0, v0

    return v0
.end method


# virtual methods
.method protected actionColisionDown(IIII)V
    .locals 2
    .param p1, "id"    # I
    .param p2, "elapsedTime"    # I
    .param p3, "x"    # I
    .param p4, "y"    # I

    .prologue
    const/4 v1, 0x0

    .line 246
    packed-switch p1, :pswitch_data_0

    .line 258
    :cond_0
    :goto_0
    return-void

    .line 248
    :pswitch_0
    iget v0, p0, Lengine/sprite/enemy/SlimakSprite;->destY:F

    cmpl-float v0, v0, v1

    if-lez v0, :cond_1

    .line 249
    iput v1, p0, Lengine/sprite/enemy/SlimakSprite;->destY:F

    .line 250
    :cond_1
    iget v0, p0, Lengine/sprite/enemy/SlimakSprite;->idStatic:I

    const/16 v1, 0x62

    if-eq v0, v1, :cond_2

    .line 251
    iget v0, p0, Lengine/sprite/enemy/SlimakSprite;->idStatic:I

    const/16 v1, 0x63

    if-ne v0, v1, :cond_0

    .line 252
    :cond_2
    const/4 v0, 0x0

    iput v0, p0, Lengine/sprite/enemy/SlimakSprite;->action_X:I

    .line 253
    const/4 v0, 0x2

    iput v0, p0, Lengine/sprite/enemy/SlimakSprite;->action_Y:I

    goto :goto_0

    .line 246
    :pswitch_data_0
    .packed-switch 0x15
        :pswitch_0
    .end packed-switch
.end method

.method protected actionColisionUp(IIII)V
    .locals 2
    .param p1, "id"    # I
    .param p2, "elapsedTime"    # I
    .param p3, "x"    # I
    .param p4, "y"    # I

    .prologue
    const/4 v1, 0x0

    .line 230
    packed-switch p1, :pswitch_data_0

    .line 242
    :cond_0
    :goto_0
    return-void

    .line 232
    :pswitch_0
    iget v0, p0, Lengine/sprite/enemy/SlimakSprite;->destY:F

    cmpg-float v0, v0, v1

    if-gez v0, :cond_1

    .line 233
    iput v1, p0, Lengine/sprite/enemy/SlimakSprite;->destY:F

    .line 234
    :cond_1
    iget v0, p0, Lengine/sprite/enemy/SlimakSprite;->idStatic:I

    const/16 v1, 0x62

    if-eq v0, v1, :cond_2

    .line 235
    iget v0, p0, Lengine/sprite/enemy/SlimakSprite;->idStatic:I

    const/16 v1, 0x63

    if-ne v0, v1, :cond_0

    .line 236
    :cond_2
    const/4 v0, 0x0

    iput v0, p0, Lengine/sprite/enemy/SlimakSprite;->action_X:I

    .line 237
    const/4 v0, 0x4

    iput v0, p0, Lengine/sprite/enemy/SlimakSprite;->action_Y:I

    goto :goto_0

    .line 230
    :pswitch_data_0
    .packed-switch 0x15
        :pswitch_0
    .end packed-switch
.end method

.method protected actionColisonLeft(IIII)V
    .locals 4
    .param p1, "id"    # I
    .param p2, "elapsedTime"    # I
    .param p3, "x"    # I
    .param p4, "y"    # I

    .prologue
    const/4 v3, 0x5

    const/4 v2, 0x2

    const/4 v1, 0x0

    .line 181
    packed-switch p1, :pswitch_data_0

    .line 200
    :goto_0
    return-void

    .line 183
    :pswitch_0
    iget v0, p0, Lengine/sprite/enemy/SlimakSprite;->destX:F

    cmpg-float v0, v0, v1

    if-gez v0, :cond_0

    .line 184
    iput v1, p0, Lengine/sprite/enemy/SlimakSprite;->destX:F

    .line 186
    :cond_0
    iput v2, p0, Lengine/sprite/enemy/SlimakSprite;->action_X:I

    .line 187
    iput v3, p0, Lengine/sprite/enemy/SlimakSprite;->action_Y:I

    goto :goto_0

    .line 191
    :pswitch_1
    iget v0, p0, Lengine/sprite/enemy/SlimakSprite;->destX:F

    cmpg-float v0, v0, v1

    if-gez v0, :cond_1

    .line 192
    iput v1, p0, Lengine/sprite/enemy/SlimakSprite;->destX:F

    .line 194
    :cond_1
    iput v2, p0, Lengine/sprite/enemy/SlimakSprite;->action_X:I

    .line 195
    iput v3, p0, Lengine/sprite/enemy/SlimakSprite;->action_Y:I

    goto :goto_0

    .line 181
    nop

    :pswitch_data_0
    .packed-switch 0x4
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method protected actionColisonRight(IIII)V
    .locals 4
    .param p1, "id"    # I
    .param p2, "elapsedTime"    # I
    .param p3, "x"    # I
    .param p4, "y"    # I

    .prologue
    const/4 v3, 0x5

    const/4 v2, 0x1

    const/4 v1, 0x0

    .line 204
    packed-switch p1, :pswitch_data_0

    .line 225
    :goto_0
    return-void

    .line 206
    :pswitch_0
    iget v0, p0, Lengine/sprite/enemy/SlimakSprite;->destX:F

    cmpl-float v0, v0, v1

    if-lez v0, :cond_0

    .line 207
    iput v1, p0, Lengine/sprite/enemy/SlimakSprite;->destX:F

    .line 209
    :cond_0
    iput v2, p0, Lengine/sprite/enemy/SlimakSprite;->action_X:I

    .line 210
    iput v3, p0, Lengine/sprite/enemy/SlimakSprite;->action_Y:I

    goto :goto_0

    .line 215
    :pswitch_1
    iget v0, p0, Lengine/sprite/enemy/SlimakSprite;->destX:F

    cmpl-float v0, v0, v1

    if-lez v0, :cond_1

    .line 216
    iput v1, p0, Lengine/sprite/enemy/SlimakSprite;->destX:F

    .line 218
    :cond_1
    iput v2, p0, Lengine/sprite/enemy/SlimakSprite;->action_X:I

    .line 219
    iput v3, p0, Lengine/sprite/enemy/SlimakSprite;->action_Y:I

    goto :goto_0

    .line 204
    nop

    :pswitch_data_0
    .packed-switch 0x4
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method protected drawMe(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V
    .locals 2
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "paint"    # Landroid/graphics/Paint;

    .prologue
    .line 262
    iget v0, p0, Lengine/sprite/enemy/SlimakSprite;->action_X:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 263
    invoke-virtual {p0}, Lengine/sprite/enemy/SlimakSprite;->setMatrixLeft()V

    .line 269
    :goto_0
    invoke-static {}, Lengine/cache/LoadMapBitmap;->getBitmapsSprite()Ljava/util/ArrayList;

    move-result-object v0

    iget v1, p0, Lengine/sprite/enemy/SlimakSprite;->theid:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    iget v1, p0, Lengine/sprite/enemy/SlimakSprite;->idAnim:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    .line 270
    iget-object v1, p0, Lengine/sprite/enemy/SlimakSprite;->matrixUsed:Landroid/graphics/Matrix;

    .line 268
    invoke-virtual {p1, v0, v1, p2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V

    .line 272
    return-void

    .line 265
    :cond_0
    invoke-virtual {p0}, Lengine/sprite/enemy/SlimakSprite;->setMatrixRight()V

    goto :goto_0
.end method

.method protected initMe()V
    .locals 2

    .prologue
    .line 86
    const/4 v0, 0x1

    iput v0, p0, Lengine/sprite/enemy/SlimakSprite;->action_X:I

    .line 87
    const/4 v0, 0x5

    iput v0, p0, Lengine/sprite/enemy/SlimakSprite;->action_Y:I

    .line 88
    iget v0, p0, Lengine/sprite/enemy/SlimakSprite;->width:F

    iget v1, p0, Lengine/sprite/enemy/SlimakSprite;->height:F

    invoke-virtual {p0, v0, v1}, Lengine/sprite/enemy/SlimakSprite;->setColisionWHSprite(FF)V

    .line 89
    iget v0, p0, Lengine/sprite/enemy/SlimakSprite;->width:F

    iget v1, p0, Lengine/sprite/enemy/SlimakSprite;->height:F

    invoke-virtual {p0, v0, v1}, Lengine/sprite/enemy/SlimakSprite;->setColisionWH(FF)V

    .line 90
    iget v0, p0, Lengine/sprite/enemy/SlimakSprite;->width:F

    iget v1, p0, Lengine/sprite/enemy/SlimakSprite;->height:F

    invoke-virtual {p0, v0, v1}, Lengine/sprite/enemy/SlimakSprite;->setWH(FF)V

    .line 91
    return-void
.end method

.method public press()V
    .locals 0

    .prologue
    .line 82
    return-void
.end method

.method protected startColision(I)V
    .locals 0
    .param p1, "elapsedTime"    # I

    .prologue
    .line 176
    return-void
.end method

.method protected updateMe(II)V
    .locals 8
    .param p1, "elapsedTime"    # I
    .param p2, "id"    # I

    .prologue
    const/high16 v3, 0x42c80000    # 100.0f

    const/high16 v7, 0x40000000    # 2.0f

    const/4 v1, 0x0

    const/4 v5, 0x0

    .line 98
    iget-boolean v0, p0, Lengine/sprite/enemy/SlimakSprite;->deadAnim:Z

    if-nez v0, :cond_6

    .line 100
    iput v1, p0, Lengine/sprite/enemy/SlimakSprite;->destX:F

    .line 101
    iput v1, p0, Lengine/sprite/enemy/SlimakSprite;->destY:F

    .line 105
    iget v0, p0, Lengine/sprite/enemy/SlimakSprite;->time:I

    add-int/2addr v0, p1

    iput v0, p0, Lengine/sprite/enemy/SlimakSprite;->time:I

    .line 106
    iget v0, p0, Lengine/sprite/enemy/SlimakSprite;->time:I

    iget v1, p0, Lengine/sprite/enemy/SlimakSprite;->doo:I

    if-le v0, v1, :cond_0

    iget-boolean v0, p0, Lengine/sprite/enemy/SlimakSprite;->pressed:Z

    if-eqz v0, :cond_0

    .line 107
    new-instance v0, Lengine/sprite/enemy/SluzSprite;

    iget-object v1, p0, Lengine/sprite/enemy/SlimakSprite;->context:Landroid/content/Context;

    .line 108
    sget-object v2, Lengine/cache/LoadMapBitmap;->idSluzu:Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-virtual {p0}, Lengine/sprite/enemy/SlimakSprite;->getObX()F

    move-result v3

    invoke-virtual {p0}, Lengine/sprite/enemy/SlimakSprite;->getObY()F

    move-result v4

    invoke-virtual {p0}, Lengine/sprite/enemy/SlimakSprite;->getHeight()F

    move-result v6

    div-float/2addr v6, v7

    add-float/2addr v4, v6

    .line 109
    const/16 v6, 0x271c

    invoke-direct/range {v0 .. v6}, Lengine/sprite/enemy/SluzSprite;-><init>(Landroid/content/Context;IFFII)V

    .line 107
    iput-object v0, p0, Lengine/sprite/enemy/SlimakSprite;->sluz:Lengine/sprite/enemy/SluzSprite;

    .line 110
    sget-object v0, Lengine/map/TiledMap;->spritesVectorErasable:Ljava/util/ArrayList;

    iget-object v1, p0, Lengine/sprite/enemy/SlimakSprite;->sluz:Lengine/sprite/enemy/SluzSprite;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 111
    iput v5, p0, Lengine/sprite/enemy/SlimakSprite;->time:I

    .line 112
    const/16 v0, 0xfa0

    iput v0, p0, Lengine/sprite/enemy/SlimakSprite;->doo:I

    .line 115
    :cond_0
    iget-object v0, p0, Lengine/sprite/enemy/SlimakSprite;->sluz:Lengine/sprite/enemy/SluzSprite;

    if-eqz v0, :cond_1

    .line 116
    iget-object v0, p0, Lengine/sprite/enemy/SlimakSprite;->sluz:Lengine/sprite/enemy/SluzSprite;

    invoke-virtual {v0}, Lengine/sprite/enemy/SluzSprite;->isRosnie()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 117
    iput-boolean v5, p0, Lengine/sprite/enemy/SlimakSprite;->pressed:Z

    .line 123
    :cond_1
    :goto_0
    iget-boolean v0, p0, Lengine/sprite/enemy/SlimakSprite;->pressed:Z

    if-eqz v0, :cond_2

    .line 124
    iget v0, p0, Lengine/sprite/enemy/SlimakSprite;->action_X:I

    packed-switch v0, :pswitch_data_0

    .line 137
    :goto_1
    iget v0, p0, Lengine/sprite/enemy/SlimakSprite;->action_Y:I

    packed-switch v0, :pswitch_data_1

    .line 150
    :cond_2
    :goto_2
    :pswitch_0
    invoke-virtual {p0, p1}, Lengine/sprite/enemy/SlimakSprite;->colisionOnMask(I)V

    .line 152
    invoke-direct {p0, p1}, Lengine/sprite/enemy/SlimakSprite;->changeXY(I)V

    .line 153
    iget v0, p0, Lengine/sprite/enemy/SlimakSprite;->oldObY:F

    float-to-int v0, v0

    iget v1, p0, Lengine/sprite/enemy/SlimakSprite;->oby:F

    float-to-int v1, v1

    if-eq v0, v1, :cond_3

    iget v0, p0, Lengine/sprite/enemy/SlimakSprite;->oby:F

    iput v0, p0, Lengine/sprite/enemy/SlimakSprite;->oldObY:F

    .line 154
    :cond_3
    iget v0, p0, Lengine/sprite/enemy/SlimakSprite;->oldObX:F

    float-to-int v0, v0

    iget v1, p0, Lengine/sprite/enemy/SlimakSprite;->obx:F

    float-to-int v1, v1

    if-eq v0, v1, :cond_4

    iget v0, p0, Lengine/sprite/enemy/SlimakSprite;->obx:F

    iput v0, p0, Lengine/sprite/enemy/SlimakSprite;->oldObX:F

    .line 161
    :cond_4
    :goto_3
    return-void

    .line 119
    :cond_5
    const/4 v0, 0x1

    iput-boolean v0, p0, Lengine/sprite/enemy/SlimakSprite;->pressed:Z

    goto :goto_0

    .line 126
    :pswitch_1
    iget-object v0, p0, Lengine/sprite/enemy/SlimakSprite;->left:Lengine/sprite/Animation;

    invoke-virtual {v0, p1, v5}, Lengine/sprite/Animation;->getNextId(IZ)I

    move-result v0

    iput v0, p0, Lengine/sprite/enemy/SlimakSprite;->idAnim:I

    .line 127
    iget v0, p0, Lengine/sprite/enemy/SlimakSprite;->idAnim:I

    invoke-virtual {p0, v0}, Lengine/sprite/enemy/SlimakSprite;->setWH(I)V

    .line 128
    iget v0, p0, Lengine/sprite/enemy/SlimakSprite;->destX:F

    iget v1, p0, Lengine/sprite/enemy/SlimakSprite;->speedMove:I

    mul-int/2addr v1, p1

    div-int/lit8 v1, v1, 0x64

    int-to-float v1, v1

    sub-float/2addr v0, v1

    iput v0, p0, Lengine/sprite/enemy/SlimakSprite;->destX:F

    goto :goto_1

    .line 131
    :pswitch_2
    iget-object v0, p0, Lengine/sprite/enemy/SlimakSprite;->left:Lengine/sprite/Animation;

    invoke-virtual {v0, p1, v5}, Lengine/sprite/Animation;->getNextId(IZ)I

    move-result v0

    iput v0, p0, Lengine/sprite/enemy/SlimakSprite;->idAnim:I

    .line 132
    iget v0, p0, Lengine/sprite/enemy/SlimakSprite;->idAnim:I

    invoke-virtual {p0, v0}, Lengine/sprite/enemy/SlimakSprite;->setWH(I)V

    .line 133
    iget v0, p0, Lengine/sprite/enemy/SlimakSprite;->destX:F

    iget v1, p0, Lengine/sprite/enemy/SlimakSprite;->speedMove:I

    mul-int/2addr v1, p1

    div-int/lit8 v1, v1, 0x64

    int-to-float v1, v1

    add-float/2addr v0, v1

    iput v0, p0, Lengine/sprite/enemy/SlimakSprite;->destX:F

    goto :goto_1

    .line 139
    :pswitch_3
    iget v0, p0, Lengine/sprite/enemy/SlimakSprite;->destY:F

    iget v1, p0, Lengine/sprite/enemy/SlimakSprite;->speedMove:I

    mul-int/2addr v1, p1

    div-int/lit8 v1, v1, 0x64

    int-to-float v1, v1

    sub-float/2addr v0, v1

    iput v0, p0, Lengine/sprite/enemy/SlimakSprite;->destY:F

    goto :goto_2

    .line 142
    :pswitch_4
    iget v0, p0, Lengine/sprite/enemy/SlimakSprite;->destY:F

    iget v1, p0, Lengine/sprite/enemy/SlimakSprite;->speedMove:I

    mul-int/2addr v1, p1

    div-int/lit8 v1, v1, 0x64

    int-to-float v1, v1

    add-float/2addr v0, v1

    iput v0, p0, Lengine/sprite/enemy/SlimakSprite;->destY:F

    goto :goto_2

    .line 158
    :cond_6
    iget v0, p0, Lengine/sprite/enemy/SlimakSprite;->destY:F

    iget v1, p0, Lengine/sprite/enemy/SlimakSprite;->a:F

    int-to-float v2, p1

    mul-float/2addr v2, v7

    div-float/2addr v2, v3

    add-float/2addr v1, v2

    iput v1, p0, Lengine/sprite/enemy/SlimakSprite;->a:F

    int-to-float v2, p1

    mul-float/2addr v1, v2

    div-float/2addr v1, v3

    add-float/2addr v0, v1

    iput v0, p0, Lengine/sprite/enemy/SlimakSprite;->destY:F

    .line 159
    invoke-direct {p0, p1}, Lengine/sprite/enemy/SlimakSprite;->changeXY(I)V

    goto :goto_3

    .line 124
    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_2
    .end packed-switch

    .line 137
    :pswitch_data_1
    .packed-switch 0x2
        :pswitch_3
        :pswitch_0
        :pswitch_4
    .end packed-switch
.end method
