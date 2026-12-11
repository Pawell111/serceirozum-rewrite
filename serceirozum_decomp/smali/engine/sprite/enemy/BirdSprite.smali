.class public Lengine/sprite/enemy/BirdSprite;
.super Lengine/sprite/enemy/EnemyMatrixSprite;
.source "BirdSprite.java"


# instance fields
.field private final DOWN:I

.field private final LEFT:I

.field private final NONE_X:I

.field private final NONE_Y:I

.field private final RIGHT:I

.field private final UP:I

.field private action_X:I

.field private action_Y:I

.field fire:Lengine/sprite/Animation;

.field private isFire:Z

.field left:Lengine/sprite/Animation;

.field private pressed:Z

.field right:Lengine/sprite/Animation;

.field private speedMove:I

.field private time:I


# direct methods
.method public constructor <init>(Landroid/content/Context;IFFIILjava/lang/Integer;)V
    .locals 4
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "theid"    # I
    .param p3, "posx"    # F
    .param p4, "posy"    # F
    .param p5, "idVector"    # I
    .param p6, "idSatic"    # I
    .param p7, "idLight"    # Ljava/lang/Integer;

    .prologue
    .line 41
    invoke-direct/range {p0 .. p6}, Lengine/sprite/enemy/EnemyMatrixSprite;-><init>(Landroid/content/Context;IFFII)V

    .line 19
    const/high16 v2, 0x40a00000    # 5.0f

    sget v3, Lengine/game/logic/GameManager;->speedFactor:F

    mul-float/2addr v2, v3

    float-to-int v2, v2

    iput v2, p0, Lengine/sprite/enemy/BirdSprite;->speedMove:I

    .line 21
    const/4 v2, 0x1

    iput v2, p0, Lengine/sprite/enemy/BirdSprite;->LEFT:I

    const/4 v2, 0x2

    iput v2, p0, Lengine/sprite/enemy/BirdSprite;->RIGHT:I

    const/4 v2, 0x2

    iput v2, p0, Lengine/sprite/enemy/BirdSprite;->UP:I

    const/4 v2, 0x4

    iput v2, p0, Lengine/sprite/enemy/BirdSprite;->DOWN:I

    const/4 v2, 0x0

    iput v2, p0, Lengine/sprite/enemy/BirdSprite;->NONE_X:I

    .line 22
    const/4 v2, 0x5

    iput v2, p0, Lengine/sprite/enemy/BirdSprite;->NONE_Y:I

    .line 23
    const/4 v2, 0x5

    iput v2, p0, Lengine/sprite/enemy/BirdSprite;->action_Y:I

    const/4 v2, 0x0

    iput v2, p0, Lengine/sprite/enemy/BirdSprite;->action_X:I

    .line 25
    const/4 v2, 0x0

    iput-boolean v2, p0, Lengine/sprite/enemy/BirdSprite;->pressed:Z

    .line 44
    invoke-virtual {p0}, Lengine/sprite/enemy/BirdSprite;->initMe()V

    .line 45
    const/4 v2, 0x1

    iput-boolean v2, p0, Lengine/sprite/enemy/BirdSprite;->pressed:Z

    .line 47
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 48
    .local v0, "templeft":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    const/4 v2, 0x0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 49
    const/4 v2, 0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 50
    const/4 v2, 0x2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 51
    const/4 v2, 0x3

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 52
    const/4 v2, 0x4

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 53
    const/4 v2, 0x5

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 54
    const/4 v2, 0x6

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 55
    const/4 v2, 0x7

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 56
    const/16 v2, 0x8

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 57
    const/16 v2, 0x9

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 58
    new-instance v2, Lengine/sprite/Animation;

    const/16 v3, 0x50

    invoke-direct {v2, v0, v3}, Lengine/sprite/Animation;-><init>(Ljava/util/ArrayList;I)V

    iput-object v2, p0, Lengine/sprite/enemy/BirdSprite;->left:Lengine/sprite/Animation;

    .line 73
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 74
    .local v1, "tempstand":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    const/16 v2, 0xa

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 75
    const/16 v2, 0xb

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 76
    const/16 v2, 0xc

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 77
    const/16 v2, 0xd

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 78
    const/16 v2, 0xe

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 79
    const/16 v2, 0xf

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 80
    const/16 v2, 0x10

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 81
    const/16 v2, 0x11

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 82
    const/16 v2, 0x12

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 83
    const/16 v2, 0x13

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 84
    new-instance v2, Lengine/sprite/Animation;

    const/16 v3, 0x50

    invoke-direct {v2, v1, v3}, Lengine/sprite/Animation;-><init>(Ljava/util/ArrayList;I)V

    iput-object v2, p0, Lengine/sprite/enemy/BirdSprite;->fire:Lengine/sprite/Animation;

    .line 86
    return-void
.end method

.method private changeXY(I)V
    .locals 2
    .param p1, "elapsedTime"    # I

    .prologue
    .line 217
    iget v0, p0, Lengine/sprite/enemy/BirdSprite;->obx:F

    iget v1, p0, Lengine/sprite/enemy/BirdSprite;->destX:F

    add-float/2addr v0, v1

    iput v0, p0, Lengine/sprite/enemy/BirdSprite;->obx:F

    .line 218
    iget v0, p0, Lengine/sprite/enemy/BirdSprite;->oby:F

    iget v1, p0, Lengine/sprite/enemy/BirdSprite;->destY:F

    add-float/2addr v0, v1

    iput v0, p0, Lengine/sprite/enemy/BirdSprite;->oby:F

    .line 219
    return-void
.end method


# virtual methods
.method protected actionColisionDown(IIII)V
    .locals 6
    .param p1, "id"    # I
    .param p2, "elapsedTime"    # I
    .param p3, "x"    # I
    .param p4, "y"    # I

    .prologue
    const/16 v5, 0x63

    const/16 v4, 0x62

    const/4 v3, 0x2

    const/4 v2, 0x0

    const/4 v1, 0x0

    .line 316
    sparse-switch p1, :sswitch_data_0

    .line 336
    :cond_0
    :goto_0
    return-void

    .line 318
    :sswitch_0
    iget v0, p0, Lengine/sprite/enemy/BirdSprite;->destY:F

    cmpl-float v0, v0, v1

    if-lez v0, :cond_1

    .line 319
    iput v1, p0, Lengine/sprite/enemy/BirdSprite;->destY:F

    .line 320
    :cond_1
    iget v0, p0, Lengine/sprite/enemy/BirdSprite;->idStatic:I

    if-eq v0, v4, :cond_2

    .line 321
    iget v0, p0, Lengine/sprite/enemy/BirdSprite;->idStatic:I

    if-ne v0, v5, :cond_0

    .line 322
    :cond_2
    iput v2, p0, Lengine/sprite/enemy/BirdSprite;->action_X:I

    .line 323
    iput v3, p0, Lengine/sprite/enemy/BirdSprite;->action_Y:I

    goto :goto_0

    .line 327
    :sswitch_1
    iget v0, p0, Lengine/sprite/enemy/BirdSprite;->destY:F

    cmpl-float v0, v0, v1

    if-lez v0, :cond_3

    .line 328
    iput v1, p0, Lengine/sprite/enemy/BirdSprite;->destY:F

    .line 329
    :cond_3
    iget v0, p0, Lengine/sprite/enemy/BirdSprite;->idStatic:I

    if-eq v0, v4, :cond_4

    .line 330
    iget v0, p0, Lengine/sprite/enemy/BirdSprite;->idStatic:I

    if-ne v0, v5, :cond_0

    .line 331
    :cond_4
    iput v2, p0, Lengine/sprite/enemy/BirdSprite;->action_X:I

    .line 332
    iput v3, p0, Lengine/sprite/enemy/BirdSprite;->action_Y:I

    goto :goto_0

    .line 316
    nop

    :sswitch_data_0
    .sparse-switch
        0x4 -> :sswitch_1
        0x15 -> :sswitch_0
    .end sparse-switch
.end method

.method protected actionColisionUp(IIII)V
    .locals 6
    .param p1, "id"    # I
    .param p2, "elapsedTime"    # I
    .param p3, "x"    # I
    .param p4, "y"    # I

    .prologue
    const/16 v5, 0x63

    const/16 v4, 0x62

    const/4 v3, 0x4

    const/4 v2, 0x0

    const/4 v1, 0x0

    .line 292
    sparse-switch p1, :sswitch_data_0

    .line 312
    :cond_0
    :goto_0
    return-void

    .line 294
    :sswitch_0
    iget v0, p0, Lengine/sprite/enemy/BirdSprite;->destY:F

    cmpg-float v0, v0, v1

    if-gez v0, :cond_1

    .line 295
    iput v1, p0, Lengine/sprite/enemy/BirdSprite;->destY:F

    .line 296
    :cond_1
    iget v0, p0, Lengine/sprite/enemy/BirdSprite;->idStatic:I

    if-eq v0, v4, :cond_2

    .line 297
    iget v0, p0, Lengine/sprite/enemy/BirdSprite;->idStatic:I

    if-ne v0, v5, :cond_0

    .line 298
    :cond_2
    iput v2, p0, Lengine/sprite/enemy/BirdSprite;->action_X:I

    .line 299
    iput v3, p0, Lengine/sprite/enemy/BirdSprite;->action_Y:I

    goto :goto_0

    .line 303
    :sswitch_1
    iget v0, p0, Lengine/sprite/enemy/BirdSprite;->destY:F

    cmpg-float v0, v0, v1

    if-gez v0, :cond_3

    .line 304
    iput v1, p0, Lengine/sprite/enemy/BirdSprite;->destY:F

    .line 305
    :cond_3
    iget v0, p0, Lengine/sprite/enemy/BirdSprite;->idStatic:I

    if-eq v0, v4, :cond_4

    .line 306
    iget v0, p0, Lengine/sprite/enemy/BirdSprite;->idStatic:I

    if-ne v0, v5, :cond_0

    .line 307
    :cond_4
    iput v2, p0, Lengine/sprite/enemy/BirdSprite;->action_X:I

    .line 308
    iput v3, p0, Lengine/sprite/enemy/BirdSprite;->action_Y:I

    goto :goto_0

    .line 292
    nop

    :sswitch_data_0
    .sparse-switch
        0x4 -> :sswitch_1
        0x15 -> :sswitch_0
    .end sparse-switch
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

    .line 238
    packed-switch p1, :pswitch_data_0

    .line 262
    :cond_0
    :goto_0
    return-void

    .line 240
    :pswitch_0
    iget v0, p0, Lengine/sprite/enemy/BirdSprite;->destX:F

    cmpg-float v0, v0, v1

    if-gez v0, :cond_0

    .line 241
    iput v1, p0, Lengine/sprite/enemy/BirdSprite;->destX:F

    .line 243
    iput v2, p0, Lengine/sprite/enemy/BirdSprite;->action_X:I

    .line 244
    iput v3, p0, Lengine/sprite/enemy/BirdSprite;->action_Y:I

    goto :goto_0

    .line 251
    :pswitch_1
    iget v0, p0, Lengine/sprite/enemy/BirdSprite;->destX:F

    cmpg-float v0, v0, v1

    if-gez v0, :cond_0

    .line 252
    iput v1, p0, Lengine/sprite/enemy/BirdSprite;->destX:F

    .line 254
    iput v2, p0, Lengine/sprite/enemy/BirdSprite;->action_X:I

    .line 255
    iput v3, p0, Lengine/sprite/enemy/BirdSprite;->action_Y:I

    goto :goto_0

    .line 238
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

    .line 266
    packed-switch p1, :pswitch_data_0

    .line 288
    :cond_0
    :goto_0
    return-void

    .line 268
    :pswitch_0
    iget v0, p0, Lengine/sprite/enemy/BirdSprite;->destX:F

    cmpl-float v0, v0, v1

    if-lez v0, :cond_0

    .line 269
    iput v1, p0, Lengine/sprite/enemy/BirdSprite;->destX:F

    .line 271
    iput v2, p0, Lengine/sprite/enemy/BirdSprite;->action_X:I

    .line 272
    iput v3, p0, Lengine/sprite/enemy/BirdSprite;->action_Y:I

    goto :goto_0

    .line 278
    :pswitch_1
    iget v0, p0, Lengine/sprite/enemy/BirdSprite;->destX:F

    cmpl-float v0, v0, v1

    if-lez v0, :cond_0

    .line 279
    iput v1, p0, Lengine/sprite/enemy/BirdSprite;->destX:F

    .line 281
    iput v2, p0, Lengine/sprite/enemy/BirdSprite;->action_X:I

    .line 282
    iput v3, p0, Lengine/sprite/enemy/BirdSprite;->action_Y:I

    goto :goto_0

    .line 266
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
    .line 340
    iget v0, p0, Lengine/sprite/enemy/BirdSprite;->action_X:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 341
    invoke-virtual {p0}, Lengine/sprite/enemy/BirdSprite;->setMatrixLeft()V

    .line 348
    :goto_0
    invoke-static {}, Lengine/cache/LoadMapBitmap;->getBitmapsSprite()Ljava/util/ArrayList;

    move-result-object v0

    iget v1, p0, Lengine/sprite/enemy/BirdSprite;->theid:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    iget v1, p0, Lengine/sprite/enemy/BirdSprite;->idAnim:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    .line 349
    iget-object v1, p0, Lengine/sprite/enemy/BirdSprite;->matrixUsed:Landroid/graphics/Matrix;

    .line 347
    invoke-virtual {p1, v0, v1, p2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V

    .line 351
    return-void

    .line 343
    :cond_0
    invoke-virtual {p0}, Lengine/sprite/enemy/BirdSprite;->setMatrixRight()V

    goto :goto_0
.end method

.method protected initMe()V
    .locals 2

    .prologue
    .line 109
    iget v0, p0, Lengine/sprite/enemy/BirdSprite;->width:F

    iget v1, p0, Lengine/sprite/enemy/BirdSprite;->height:F

    invoke-virtual {p0, v0, v1}, Lengine/sprite/enemy/BirdSprite;->setColisionWHSprite(FF)V

    .line 110
    iget v0, p0, Lengine/sprite/enemy/BirdSprite;->width:F

    iget v1, p0, Lengine/sprite/enemy/BirdSprite;->height:F

    invoke-virtual {p0, v0, v1}, Lengine/sprite/enemy/BirdSprite;->setColisionWH(FF)V

    .line 111
    iget v0, p0, Lengine/sprite/enemy/BirdSprite;->width:F

    iget v1, p0, Lengine/sprite/enemy/BirdSprite;->height:F

    invoke-virtual {p0, v0, v1}, Lengine/sprite/enemy/BirdSprite;->setWH(FF)V

    .line 132
    const/4 v0, 0x2

    iput v0, p0, Lengine/sprite/enemy/BirdSprite;->action_X:I

    .line 133
    const/4 v0, 0x5

    iput v0, p0, Lengine/sprite/enemy/BirdSprite;->action_Y:I

    .line 138
    return-void
.end method

.method public press()V
    .locals 1

    .prologue
    .line 98
    iget-boolean v0, p0, Lengine/sprite/enemy/BirdSprite;->pressed:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    :goto_0
    iput-boolean v0, p0, Lengine/sprite/enemy/BirdSprite;->pressed:Z

    .line 99
    return-void

    .line 98
    :cond_0
    const/4 v0, 0x1

    goto :goto_0
.end method

.method protected startColision(I)V
    .locals 0
    .param p1, "elapsedTime"    # I

    .prologue
    .line 233
    return-void
.end method

.method protected updateMe(II)V
    .locals 11
    .param p1, "elapsedTime"    # I
    .param p2, "id"    # I

    .prologue
    const/4 v10, 0x1

    const/high16 v3, 0x42c80000    # 100.0f

    const/high16 v6, 0x40000000    # 2.0f

    const/4 v1, 0x0

    const/4 v5, 0x0

    .line 147
    iget-boolean v0, p0, Lengine/sprite/enemy/BirdSprite;->deadAnim:Z

    if-nez v0, :cond_5

    .line 149
    iput v1, p0, Lengine/sprite/enemy/BirdSprite;->destX:F

    .line 150
    iput v1, p0, Lengine/sprite/enemy/BirdSprite;->destY:F

    .line 151
    iget-boolean v0, p0, Lengine/sprite/enemy/BirdSprite;->pressed:Z

    if-eqz v0, :cond_1

    .line 152
    iget v0, p0, Lengine/sprite/enemy/BirdSprite;->action_X:I

    packed-switch v0, :pswitch_data_0

    .line 165
    :goto_0
    iget v0, p0, Lengine/sprite/enemy/BirdSprite;->action_Y:I

    packed-switch v0, :pswitch_data_1

    .line 172
    :goto_1
    :pswitch_0
    iget v0, p0, Lengine/sprite/enemy/BirdSprite;->time:I

    .line 174
    add-int/2addr v0, p1

    iput v0, p0, Lengine/sprite/enemy/BirdSprite;->time:I

    .line 175
    iget v0, p0, Lengine/sprite/enemy/BirdSprite;->time:I

    const/16 v1, 0x1770

    if-le v0, v1, :cond_1

    .line 176
    iget-object v0, p0, Lengine/sprite/enemy/BirdSprite;->fire:Lengine/sprite/Animation;

    invoke-virtual {v0, p1, v5}, Lengine/sprite/Animation;->getNextId(IZ)I

    move-result v0

    iput v0, p0, Lengine/sprite/enemy/BirdSprite;->idAnim:I

    .line 177
    iget v0, p0, Lengine/sprite/enemy/BirdSprite;->idAnim:I

    iget-object v1, p0, Lengine/sprite/enemy/BirdSprite;->fire:Lengine/sprite/Animation;

    const/4 v2, 0x6

    invoke-virtual {v1, v2}, Lengine/sprite/Animation;->getFrame(I)I

    move-result v1

    if-ne v0, v1, :cond_0

    iget-boolean v0, p0, Lengine/sprite/enemy/BirdSprite;->isFire:Z

    if-nez v0, :cond_0

    .line 178
    iget v0, p0, Lengine/sprite/enemy/BirdSprite;->action_X:I

    if-ne v0, v10, :cond_4

    .line 179
    sget-object v9, Lengine/map/TiledMap;->spritesVectorErasable:Ljava/util/ArrayList;

    new-instance v0, Lengine/sprite/bonus/JajoSprite;

    iget-object v1, p0, Lengine/sprite/enemy/BirdSprite;->context:Landroid/content/Context;

    .line 180
    sget-object v2, Lengine/cache/LoadMapBitmap;->idStrzalaJajo:Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-virtual {p0}, Lengine/sprite/enemy/BirdSprite;->getObX()F

    move-result v3

    invoke-virtual {p0}, Lengine/sprite/enemy/BirdSprite;->getWidth()F

    move-result v4

    const/high16 v6, 0x41000000    # 8.0f

    div-float/2addr v4, v6

    add-float/2addr v3, v4

    invoke-virtual {p0}, Lengine/sprite/enemy/BirdSprite;->getObY()F

    move-result v4

    invoke-virtual {p0}, Lengine/sprite/enemy/BirdSprite;->getHeight()F

    move-result v6

    add-float/2addr v4, v6

    .line 181
    const/16 v6, 0x271b

    iget v7, p0, Lengine/sprite/enemy/BirdSprite;->action_X:I

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    .line 182
    const/4 v8, 0x3

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-direct/range {v0 .. v8}, Lengine/sprite/bonus/JajoSprite;-><init>(Landroid/content/Context;IFFIILjava/lang/Integer;Ljava/lang/Integer;)V

    .line 179
    invoke-virtual {v9, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 189
    :goto_2
    iput-boolean v10, p0, Lengine/sprite/enemy/BirdSprite;->isFire:Z

    .line 191
    :cond_0
    iget v0, p0, Lengine/sprite/enemy/BirdSprite;->idAnim:I

    iget-object v1, p0, Lengine/sprite/enemy/BirdSprite;->fire:Lengine/sprite/Animation;

    iget-object v2, p0, Lengine/sprite/enemy/BirdSprite;->fire:Lengine/sprite/Animation;

    invoke-virtual {v2}, Lengine/sprite/Animation;->getArraAnim()Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    invoke-virtual {v1, v2}, Lengine/sprite/Animation;->getFrame(I)I

    move-result v1

    if-ne v0, v1, :cond_1

    .line 192
    iput v5, p0, Lengine/sprite/enemy/BirdSprite;->time:I

    .line 193
    iget-object v0, p0, Lengine/sprite/enemy/BirdSprite;->fire:Lengine/sprite/Animation;

    invoke-virtual {v0}, Lengine/sprite/Animation;->reset()V

    .line 194
    iput-boolean v5, p0, Lengine/sprite/enemy/BirdSprite;->isFire:Z

    .line 202
    :cond_1
    invoke-virtual {p0, p1}, Lengine/sprite/enemy/BirdSprite;->colisionOnMask(I)V

    .line 204
    invoke-direct {p0, p1}, Lengine/sprite/enemy/BirdSprite;->changeXY(I)V

    .line 205
    iget v0, p0, Lengine/sprite/enemy/BirdSprite;->oldObY:F

    float-to-int v0, v0

    iget v1, p0, Lengine/sprite/enemy/BirdSprite;->oby:F

    float-to-int v1, v1

    if-eq v0, v1, :cond_2

    iget v0, p0, Lengine/sprite/enemy/BirdSprite;->oby:F

    iput v0, p0, Lengine/sprite/enemy/BirdSprite;->oldObY:F

    .line 206
    :cond_2
    iget v0, p0, Lengine/sprite/enemy/BirdSprite;->oldObX:F

    float-to-int v0, v0

    iget v1, p0, Lengine/sprite/enemy/BirdSprite;->obx:F

    float-to-int v1, v1

    if-eq v0, v1, :cond_3

    iget v0, p0, Lengine/sprite/enemy/BirdSprite;->obx:F

    iput v0, p0, Lengine/sprite/enemy/BirdSprite;->oldObX:F

    .line 214
    :cond_3
    :goto_3
    return-void

    .line 154
    :pswitch_1
    iget-object v0, p0, Lengine/sprite/enemy/BirdSprite;->left:Lengine/sprite/Animation;

    invoke-virtual {v0, p1, v5}, Lengine/sprite/Animation;->getNextId(IZ)I

    move-result v0

    iput v0, p0, Lengine/sprite/enemy/BirdSprite;->idAnim:I

    .line 155
    iget v0, p0, Lengine/sprite/enemy/BirdSprite;->idAnim:I

    invoke-virtual {p0, v0}, Lengine/sprite/enemy/BirdSprite;->setWH(I)V

    .line 156
    iget v0, p0, Lengine/sprite/enemy/BirdSprite;->destX:F

    iget v1, p0, Lengine/sprite/enemy/BirdSprite;->speedMove:I

    mul-int/2addr v1, p1

    div-int/lit8 v1, v1, 0x64

    int-to-float v1, v1

    sub-float/2addr v0, v1

    iput v0, p0, Lengine/sprite/enemy/BirdSprite;->destX:F

    goto/16 :goto_0

    .line 159
    :pswitch_2
    iget-object v0, p0, Lengine/sprite/enemy/BirdSprite;->left:Lengine/sprite/Animation;

    invoke-virtual {v0, p1, v5}, Lengine/sprite/Animation;->getNextId(IZ)I

    move-result v0

    iput v0, p0, Lengine/sprite/enemy/BirdSprite;->idAnim:I

    .line 160
    iget v0, p0, Lengine/sprite/enemy/BirdSprite;->idAnim:I

    invoke-virtual {p0, v0}, Lengine/sprite/enemy/BirdSprite;->setWH(I)V

    .line 161
    iget v0, p0, Lengine/sprite/enemy/BirdSprite;->destX:F

    iget v1, p0, Lengine/sprite/enemy/BirdSprite;->speedMove:I

    mul-int/2addr v1, p1

    div-int/lit8 v1, v1, 0x64

    int-to-float v1, v1

    add-float/2addr v0, v1

    iput v0, p0, Lengine/sprite/enemy/BirdSprite;->destX:F

    goto/16 :goto_0

    .line 167
    :pswitch_3
    iget v0, p0, Lengine/sprite/enemy/BirdSprite;->destY:F

    iget v1, p0, Lengine/sprite/enemy/BirdSprite;->speedMove:I

    mul-int/2addr v1, p1

    div-int/lit8 v1, v1, 0x64

    int-to-float v1, v1

    sub-float/2addr v0, v1

    iput v0, p0, Lengine/sprite/enemy/BirdSprite;->destY:F

    goto/16 :goto_1

    .line 170
    :pswitch_4
    iget v0, p0, Lengine/sprite/enemy/BirdSprite;->destY:F

    iget v1, p0, Lengine/sprite/enemy/BirdSprite;->speedMove:I

    mul-int/2addr v1, p1

    div-int/lit8 v1, v1, 0x64

    int-to-float v1, v1

    add-float/2addr v0, v1

    iput v0, p0, Lengine/sprite/enemy/BirdSprite;->destY:F

    goto/16 :goto_1

    .line 184
    :cond_4
    sget-object v9, Lengine/map/TiledMap;->spritesVectorErasable:Ljava/util/ArrayList;

    new-instance v0, Lengine/sprite/bonus/JajoSprite;

    iget-object v1, p0, Lengine/sprite/enemy/BirdSprite;->context:Landroid/content/Context;

    .line 185
    sget-object v2, Lengine/cache/LoadMapBitmap;->idStrzalaJajo:Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-virtual {p0}, Lengine/sprite/enemy/BirdSprite;->getObX()F

    move-result v3

    invoke-virtual {p0}, Lengine/sprite/enemy/BirdSprite;->getWidth()F

    move-result v4

    div-float/2addr v4, v6

    add-float/2addr v3, v4

    invoke-virtual {p0}, Lengine/sprite/enemy/BirdSprite;->getObY()F

    move-result v4

    invoke-virtual {p0}, Lengine/sprite/enemy/BirdSprite;->getHeight()F

    move-result v6

    add-float/2addr v4, v6

    .line 186
    const/16 v6, 0x271b

    iget v7, p0, Lengine/sprite/enemy/BirdSprite;->action_X:I

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    .line 187
    const/4 v8, 0x3

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-direct/range {v0 .. v8}, Lengine/sprite/bonus/JajoSprite;-><init>(Landroid/content/Context;IFFIILjava/lang/Integer;Ljava/lang/Integer;)V

    .line 184
    invoke-virtual {v9, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_2

    .line 211
    :cond_5
    iget v0, p0, Lengine/sprite/enemy/BirdSprite;->destY:F

    iget v1, p0, Lengine/sprite/enemy/BirdSprite;->a:F

    int-to-float v2, p1

    mul-float/2addr v2, v6

    div-float/2addr v2, v3

    add-float/2addr v1, v2

    iput v1, p0, Lengine/sprite/enemy/BirdSprite;->a:F

    int-to-float v2, p1

    mul-float/2addr v1, v2

    div-float/2addr v1, v3

    add-float/2addr v0, v1

    iput v0, p0, Lengine/sprite/enemy/BirdSprite;->destY:F

    .line 212
    invoke-direct {p0, p1}, Lengine/sprite/enemy/BirdSprite;->changeXY(I)V

    goto/16 :goto_3

    .line 152
    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_2
    .end packed-switch

    .line 165
    :pswitch_data_1
    .packed-switch 0x2
        :pswitch_3
        :pswitch_0
        :pswitch_4
    .end packed-switch
.end method
