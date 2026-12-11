.class public Lengine/sprite/bonus/FireSprite;
.super Lengine/sprite/enemy/EnemyMatrixSprite;
.source "FireSprite.java"


# instance fields
.field private actionX:Ljava/lang/Integer;

.field private actionY:Ljava/lang/Integer;

.field private speedMove:I

.field private tiledMap:Lengine/map/TiledMap;


# direct methods
.method public constructor <init>(Landroid/content/Context;IFFIILjava/lang/Integer;Ljava/lang/Integer;Lengine/map/TiledMap;)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "theid"    # I
    .param p3, "posx"    # F
    .param p4, "posy"    # F
    .param p5, "idVector"    # I
    .param p6, "idSatic"    # I
    .param p7, "actionX"    # Ljava/lang/Integer;
    .param p8, "actionY"    # Ljava/lang/Integer;
    .param p9, "tiledMap"    # Lengine/map/TiledMap;

    .prologue
    const/4 v1, 0x0

    .line 24
    invoke-direct/range {p0 .. p6}, Lengine/sprite/enemy/EnemyMatrixSprite;-><init>(Landroid/content/Context;IFFII)V

    .line 17
    const/16 v0, 0x1e

    iput v0, p0, Lengine/sprite/bonus/FireSprite;->speedMove:I

    .line 18
    iput-object v1, p0, Lengine/sprite/bonus/FireSprite;->actionX:Ljava/lang/Integer;

    iput-object v1, p0, Lengine/sprite/bonus/FireSprite;->actionY:Ljava/lang/Integer;

    .line 19
    iput-object v1, p0, Lengine/sprite/bonus/FireSprite;->tiledMap:Lengine/map/TiledMap;

    .line 26
    iput-object p7, p0, Lengine/sprite/bonus/FireSprite;->actionX:Ljava/lang/Integer;

    .line 27
    iput-object p8, p0, Lengine/sprite/bonus/FireSprite;->actionY:Ljava/lang/Integer;

    .line 28
    iput-object p9, p0, Lengine/sprite/bonus/FireSprite;->tiledMap:Lengine/map/TiledMap;

    .line 29
    const/16 v0, 0x64

    iput v0, p0, Lengine/sprite/bonus/FireSprite;->life:I

    .line 30
    invoke-virtual {p0}, Lengine/sprite/bonus/FireSprite;->initMe()V

    .line 31
    iput p3, p0, Lengine/sprite/bonus/FireSprite;->obx:F

    .line 32
    iput p4, p0, Lengine/sprite/bonus/FireSprite;->oby:F

    .line 34
    return-void
.end method

.method private changeXY(I)V
    .locals 2
    .param p1, "elapsedTime"    # I

    .prologue
    .line 85
    iget v0, p0, Lengine/sprite/bonus/FireSprite;->obx:F

    iget v1, p0, Lengine/sprite/bonus/FireSprite;->destX:F

    add-float/2addr v0, v1

    iput v0, p0, Lengine/sprite/bonus/FireSprite;->obx:F

    .line 86
    iget v0, p0, Lengine/sprite/bonus/FireSprite;->oby:F

    iget v1, p0, Lengine/sprite/bonus/FireSprite;->destY:F

    add-float/2addr v0, v1

    iput v0, p0, Lengine/sprite/bonus/FireSprite;->oby:F

    .line 88
    return-void
.end method

.method private colisionOnButton(Lengine/sprite/bonus/ButtonSprite;)V
    .locals 2
    .param p1, "s"    # Lengine/sprite/bonus/ButtonSprite;

    .prologue
    .line 191
    iget-boolean v0, p1, Lengine/sprite/bonus/ButtonSprite;->button:Z

    if-eqz v0, :cond_1

    .line 192
    iget-boolean v0, p1, Lengine/sprite/bonus/ButtonSprite;->pressed:Z

    if-nez v0, :cond_0

    .line 193
    invoke-virtual {p1}, Lengine/sprite/bonus/ButtonSprite;->press()V

    .line 194
    iget-object v0, p0, Lengine/sprite/bonus/FireSprite;->idSfx:Ljava/lang/Integer;

    if-eqz v0, :cond_0

    .line 195
    iget-object v0, p0, Lengine/sprite/bonus/FireSprite;->tiledMap:Lengine/map/TiledMap;

    iget-object v0, v0, Lengine/map/TiledMap;->sfx:Lengine/audio/Sfx;

    iget-object v1, p0, Lengine/sprite/bonus/FireSprite;->idSfx:Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v0, v1}, Lengine/audio/Sfx;->playEffect(I)V

    .line 206
    :cond_0
    :goto_0
    return-void

    .line 200
    :cond_1
    invoke-virtual {p1}, Lengine/sprite/bonus/ButtonSprite;->press()V

    .line 201
    iget-object v0, p0, Lengine/sprite/bonus/FireSprite;->idSfx:Ljava/lang/Integer;

    if-eqz v0, :cond_0

    .line 202
    iget-object v0, p0, Lengine/sprite/bonus/FireSprite;->tiledMap:Lengine/map/TiledMap;

    iget-object v0, v0, Lengine/map/TiledMap;->sfx:Lengine/audio/Sfx;

    iget-object v1, p0, Lengine/sprite/bonus/FireSprite;->idSfx:Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v0, v1}, Lengine/audio/Sfx;->playEffect(I)V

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
    .line 141
    return-void
.end method

.method protected actionColisionUp(IIII)V
    .locals 0
    .param p1, "id"    # I
    .param p2, "elapsedTime"    # I
    .param p3, "x"    # I
    .param p4, "y"    # I

    .prologue
    .line 134
    return-void
.end method

.method protected actionColisonLeft(IIII)V
    .locals 1
    .param p1, "id"    # I
    .param p2, "elapsedTime"    # I
    .param p3, "x"    # I
    .param p4, "y"    # I

    .prologue
    .line 99
    packed-switch p1, :pswitch_data_0

    .line 110
    :goto_0
    return-void

    .line 102
    :pswitch_0
    const/4 v0, 0x0

    iput v0, p0, Lengine/sprite/bonus/FireSprite;->destX:F

    .line 103
    const/16 v0, -0x64

    invoke-virtual {p0, v0}, Lengine/sprite/bonus/FireSprite;->changeLife(I)V

    goto :goto_0

    .line 99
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
    const/16 v1, -0x64

    .line 151
    invoke-virtual {p1}, Lengine/sprite/Sprite;->getIdInStatic()I

    move-result v0

    sparse-switch v0, :sswitch_data_0

    .line 187
    .end local p1    # "s":Lengine/sprite/Sprite;
    :cond_0
    :goto_0
    return-void

    .line 154
    .restart local p1    # "s":Lengine/sprite/Sprite;
    :sswitch_0
    if-eqz p2, :cond_0

    .line 155
    check-cast p1, Lengine/sprite/SpriteColision;

    .end local p1    # "s":Lengine/sprite/Sprite;
    invoke-virtual {p1}, Lengine/sprite/SpriteColision;->makeDead()V

    .line 156
    invoke-virtual {p0, v1}, Lengine/sprite/bonus/FireSprite;->changeLife(I)V

    goto :goto_0

    .line 161
    .restart local p1    # "s":Lengine/sprite/Sprite;
    :sswitch_1
    if-eqz p2, :cond_0

    .line 162
    check-cast p1, Lengine/sprite/SpriteColision;

    .end local p1    # "s":Lengine/sprite/Sprite;
    invoke-virtual {p1}, Lengine/sprite/SpriteColision;->makeDead()V

    .line 163
    invoke-virtual {p0, v1}, Lengine/sprite/bonus/FireSprite;->changeLife(I)V

    goto :goto_0

    .line 167
    .restart local p1    # "s":Lengine/sprite/Sprite;
    :sswitch_2
    check-cast p1, Lengine/sprite/enemy/RobotSprite;

    .end local p1    # "s":Lengine/sprite/Sprite;
    invoke-virtual {p1}, Lengine/sprite/enemy/RobotSprite;->getPressed()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 168
    invoke-virtual {p0, v1}, Lengine/sprite/bonus/FireSprite;->changeLife(I)V

    goto :goto_0

    .line 173
    .restart local p1    # "s":Lengine/sprite/Sprite;
    :sswitch_3
    check-cast p1, Lengine/sprite/bonus/ButtonSprite;

    .end local p1    # "s":Lengine/sprite/Sprite;
    invoke-direct {p0, p1}, Lengine/sprite/bonus/FireSprite;->colisionOnButton(Lengine/sprite/bonus/ButtonSprite;)V

    goto :goto_0

    .line 176
    .restart local p1    # "s":Lengine/sprite/Sprite;
    :sswitch_4
    check-cast p1, Lengine/sprite/bonus/ButtonSprite;

    .end local p1    # "s":Lengine/sprite/Sprite;
    invoke-direct {p0, p1}, Lengine/sprite/bonus/FireSprite;->colisionOnButton(Lengine/sprite/bonus/ButtonSprite;)V

    goto :goto_0

    .line 179
    .restart local p1    # "s":Lengine/sprite/Sprite;
    :sswitch_5
    check-cast p1, Lengine/sprite/bonus/ButtonSprite;

    .end local p1    # "s":Lengine/sprite/Sprite;
    invoke-direct {p0, p1}, Lengine/sprite/bonus/FireSprite;->colisionOnButton(Lengine/sprite/bonus/ButtonSprite;)V

    goto :goto_0

    .line 182
    .restart local p1    # "s":Lengine/sprite/Sprite;
    :sswitch_6
    check-cast p1, Lengine/sprite/bonus/ButtonSprite;

    .end local p1    # "s":Lengine/sprite/Sprite;
    invoke-direct {p0, p1}, Lengine/sprite/bonus/FireSprite;->colisionOnButton(Lengine/sprite/bonus/ButtonSprite;)V

    goto :goto_0

    .line 151
    :sswitch_data_0
    .sparse-switch
        0x26 -> :sswitch_3
        0x27 -> :sswitch_4
        0x28 -> :sswitch_5
        0x29 -> :sswitch_6
        0xbe -> :sswitch_0
        0xc0 -> :sswitch_1
        0xc4 -> :sswitch_2
    .end sparse-switch
.end method

.method protected actionColisonRight(IIII)V
    .locals 1
    .param p1, "id"    # I
    .param p2, "elapsedTime"    # I
    .param p3, "x"    # I
    .param p4, "y"    # I

    .prologue
    .line 114
    packed-switch p1, :pswitch_data_0

    .line 124
    :goto_0
    return-void

    .line 117
    :pswitch_0
    const/4 v0, 0x0

    iput v0, p0, Lengine/sprite/bonus/FireSprite;->destX:F

    .line 118
    const/16 v0, -0x64

    invoke-virtual {p0, v0}, Lengine/sprite/bonus/FireSprite;->changeLife(I)V

    goto :goto_0

    .line 114
    nop

    :pswitch_data_0
    .packed-switch 0x4
        :pswitch_0
    .end packed-switch
.end method

.method protected actionStartColsionOnSprite(I)V
    .locals 0
    .param p1, "elapsedTime"    # I

    .prologue
    .line 146
    return-void
.end method

.method protected drawMe(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V
    .locals 2
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "paint"    # Landroid/graphics/Paint;

    .prologue
    .line 209
    iget-object v0, p0, Lengine/sprite/bonus/FireSprite;->actionX:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 210
    invoke-virtual {p0}, Lengine/sprite/bonus/FireSprite;->setMatrixLeft()V

    .line 215
    :goto_0
    invoke-static {}, Lengine/cache/LoadMapBitmap;->getBitmapsSprite()Ljava/util/ArrayList;

    move-result-object v0

    iget v1, p0, Lengine/sprite/bonus/FireSprite;->theid:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    iget v1, p0, Lengine/sprite/bonus/FireSprite;->idAnim:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    .line 216
    iget-object v1, p0, Lengine/sprite/bonus/FireSprite;->matrixUsed:Landroid/graphics/Matrix;

    .line 214
    invoke-virtual {p1, v0, v1, p2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V

    .line 218
    return-void

    .line 212
    :cond_0
    invoke-virtual {p0}, Lengine/sprite/bonus/FireSprite;->setMatrixRight()V

    goto :goto_0
.end method

.method protected initMe()V
    .locals 0

    .prologue
    .line 48
    return-void
.end method

.method protected startColision(I)V
    .locals 0
    .param p1, "elapsedTime"    # I

    .prologue
    .line 94
    return-void
.end method

.method protected updateMe(II)V
    .locals 2
    .param p1, "elapsedTime"    # I
    .param p2, "id"    # I

    .prologue
    const/4 v0, 0x0

    .line 56
    iput v0, p0, Lengine/sprite/bonus/FireSprite;->destX:F

    .line 57
    iput v0, p0, Lengine/sprite/bonus/FireSprite;->destY:F

    .line 59
    iget-object v0, p0, Lengine/sprite/bonus/FireSprite;->actionX:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    packed-switch v0, :pswitch_data_0

    .line 68
    :goto_0
    iget-object v0, p0, Lengine/sprite/bonus/FireSprite;->actionY:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    packed-switch v0, :pswitch_data_1

    .line 77
    :goto_1
    invoke-virtual {p0, p1}, Lengine/sprite/bonus/FireSprite;->colisionOnMask(I)V

    .line 78
    invoke-virtual {p0, p1, p2}, Lengine/sprite/bonus/FireSprite;->colisionOnSprites(II)V

    .line 79
    invoke-direct {p0, p1}, Lengine/sprite/bonus/FireSprite;->changeXY(I)V

    .line 81
    return-void

    .line 61
    :pswitch_0
    iget v0, p0, Lengine/sprite/bonus/FireSprite;->destX:F

    iget v1, p0, Lengine/sprite/bonus/FireSprite;->speedMove:I

    mul-int/2addr v1, p1

    div-int/lit8 v1, v1, 0x64

    int-to-float v1, v1

    sub-float/2addr v0, v1

    iput v0, p0, Lengine/sprite/bonus/FireSprite;->destX:F

    goto :goto_0

    .line 64
    :pswitch_1
    iget v0, p0, Lengine/sprite/bonus/FireSprite;->destX:F

    iget v1, p0, Lengine/sprite/bonus/FireSprite;->speedMove:I

    mul-int/2addr v1, p1

    div-int/lit8 v1, v1, 0x64

    int-to-float v1, v1

    add-float/2addr v0, v1

    iput v0, p0, Lengine/sprite/bonus/FireSprite;->destX:F

    goto :goto_0

    .line 70
    :pswitch_2
    iget v0, p0, Lengine/sprite/bonus/FireSprite;->destY:F

    iget v1, p0, Lengine/sprite/bonus/FireSprite;->speedMove:I

    mul-int/2addr v1, p1

    div-int/lit8 v1, v1, 0x64

    int-to-float v1, v1

    sub-float/2addr v0, v1

    iput v0, p0, Lengine/sprite/bonus/FireSprite;->destY:F

    goto :goto_1

    .line 73
    :pswitch_3
    iget v0, p0, Lengine/sprite/bonus/FireSprite;->destY:F

    iget v1, p0, Lengine/sprite/bonus/FireSprite;->speedMove:I

    mul-int/2addr v1, p1

    div-int/lit8 v1, v1, 0x64

    int-to-float v1, v1

    add-float/2addr v0, v1

    iput v0, p0, Lengine/sprite/bonus/FireSprite;->destY:F

    goto :goto_1

    .line 59
    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_1
    .end packed-switch

    .line 68
    :pswitch_data_1
    .packed-switch 0x3
        :pswitch_3
        :pswitch_2
    .end packed-switch
.end method
