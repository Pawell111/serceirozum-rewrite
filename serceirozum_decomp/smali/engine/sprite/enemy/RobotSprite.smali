.class public Lengine/sprite/enemy/RobotSprite;
.super Lengine/sprite/enemy/EnemyMatrixSprite;
.source "RobotSprite.java"


# static fields
.field public static final DOWN:I = 0x4

.field public static final LEFT:I = 0x1

.field public static final NONE_X:I = 0x0

.field public static final NONE_Y:I = 0x5

.field public static final RIGHT:I = 0x2

.field public static final UP:I = 0x2


# instance fields
.field public action_X:I

.field public action_Y:I

.field left:Lengine/sprite/Animation;

.field private posy:F

.field private pressed:Z

.field right:Lengine/sprite/Animation;

.field private speedMove:I

.field stand:Lengine/sprite/Animation;


# direct methods
.method public constructor <init>(Landroid/content/Context;IFFII)V
    .locals 8
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "theid"    # I
    .param p3, "posx"    # F
    .param p4, "posy"    # F
    .param p5, "idVector"    # I
    .param p6, "idSatic"    # I

    .prologue
    const/16 v7, 0x50

    const/4 v6, 0x5

    const/4 v5, 0x1

    const/4 v4, 0x0

    .line 31
    invoke-direct/range {p0 .. p6}, Lengine/sprite/enemy/EnemyMatrixSprite;-><init>(Landroid/content/Context;IFFII)V

    .line 17
    const/high16 v2, 0x40a00000    # 5.0f

    sget v3, Lengine/game/logic/GameManager;->speedFactor:F

    mul-float/2addr v2, v3

    float-to-int v2, v2

    iput v2, p0, Lengine/sprite/enemy/RobotSprite;->speedMove:I

    .line 18
    const/4 v2, 0x0

    iput v2, p0, Lengine/sprite/enemy/RobotSprite;->posy:F

    .line 22
    iput v6, p0, Lengine/sprite/enemy/RobotSprite;->action_Y:I

    iput v4, p0, Lengine/sprite/enemy/RobotSprite;->action_X:I

    .line 24
    iput-boolean v4, p0, Lengine/sprite/enemy/RobotSprite;->pressed:Z

    .line 35
    iget v2, p0, Lengine/sprite/enemy/RobotSprite;->oby:F

    iget v3, p0, Lengine/sprite/enemy/RobotSprite;->height:F

    add-float/2addr v2, v3

    iput v2, p0, Lengine/sprite/enemy/RobotSprite;->posy:F

    .line 36
    invoke-virtual {p0}, Lengine/sprite/enemy/RobotSprite;->initMe()V

    .line 37
    iput-boolean v5, p0, Lengine/sprite/enemy/RobotSprite;->pressed:Z

    .line 39
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 40
    .local v0, "templeft":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    const/16 v2, 0xa

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 41
    const/16 v2, 0xb

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 42
    const/16 v2, 0xc

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 43
    const/16 v2, 0xd

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 44
    const/16 v2, 0xe

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 45
    const/16 v2, 0xf

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 46
    const/16 v2, 0x10

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 47
    const/16 v2, 0x11

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 48
    const/16 v2, 0x12

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 49
    const/16 v2, 0x13

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 50
    new-instance v2, Lengine/sprite/Animation;

    invoke-direct {v2, v0, v7}, Lengine/sprite/Animation;-><init>(Ljava/util/ArrayList;I)V

    iput-object v2, p0, Lengine/sprite/enemy/RobotSprite;->stand:Lengine/sprite/Animation;

    .line 65
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 66
    .local v1, "tempstand":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 67
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 68
    const/4 v2, 0x2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 69
    const/4 v2, 0x3

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 70
    const/4 v2, 0x4

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 71
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 72
    const/4 v2, 0x6

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 73
    const/4 v2, 0x7

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 74
    const/16 v2, 0x8

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 75
    const/16 v2, 0x9

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 76
    new-instance v2, Lengine/sprite/Animation;

    invoke-direct {v2, v1, v7}, Lengine/sprite/Animation;-><init>(Ljava/util/ArrayList;I)V

    iput-object v2, p0, Lengine/sprite/enemy/RobotSprite;->left:Lengine/sprite/Animation;

    .line 78
    return-void
.end method

.method private changeXY(I)V
    .locals 2
    .param p1, "elapsedTime"    # I

    .prologue
    .line 178
    iget v0, p0, Lengine/sprite/enemy/RobotSprite;->obx:F

    iget v1, p0, Lengine/sprite/enemy/RobotSprite;->destX:F

    add-float/2addr v0, v1

    iput v0, p0, Lengine/sprite/enemy/RobotSprite;->obx:F

    .line 179
    iget v0, p0, Lengine/sprite/enemy/RobotSprite;->oby:F

    iget v1, p0, Lengine/sprite/enemy/RobotSprite;->destY:F

    add-float/2addr v0, v1

    iput v0, p0, Lengine/sprite/enemy/RobotSprite;->oby:F

    .line 180
    return-void
.end method


# virtual methods
.method protected actionColisionDown(IIII)V
    .locals 0
    .param p1, "id"    # I
    .param p2, "elapsedTime"    # I
    .param p3, "x"    # I
    .param p4, "y"    # I

    .prologue
    .line 257
    return-void
.end method

.method protected actionColisionUp(IIII)V
    .locals 0
    .param p1, "id"    # I
    .param p2, "elapsedTime"    # I
    .param p3, "x"    # I
    .param p4, "y"    # I

    .prologue
    .line 251
    return-void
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

    .line 199
    packed-switch p1, :pswitch_data_0

    .line 220
    :goto_0
    return-void

    .line 201
    :pswitch_0
    iget v0, p0, Lengine/sprite/enemy/RobotSprite;->destX:F

    cmpg-float v0, v0, v1

    if-gez v0, :cond_0

    .line 202
    iput v1, p0, Lengine/sprite/enemy/RobotSprite;->destX:F

    .line 204
    :cond_0
    iput v2, p0, Lengine/sprite/enemy/RobotSprite;->action_X:I

    .line 205
    iput v3, p0, Lengine/sprite/enemy/RobotSprite;->action_Y:I

    goto :goto_0

    .line 210
    :pswitch_1
    iget v0, p0, Lengine/sprite/enemy/RobotSprite;->destX:F

    cmpg-float v0, v0, v1

    if-gez v0, :cond_1

    .line 211
    iput v1, p0, Lengine/sprite/enemy/RobotSprite;->destX:F

    .line 213
    :cond_1
    iput v2, p0, Lengine/sprite/enemy/RobotSprite;->action_X:I

    .line 214
    iput v3, p0, Lengine/sprite/enemy/RobotSprite;->action_Y:I

    goto :goto_0

    .line 199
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

    .line 224
    packed-switch p1, :pswitch_data_0

    .line 245
    :goto_0
    return-void

    .line 226
    :pswitch_0
    iget v0, p0, Lengine/sprite/enemy/RobotSprite;->destX:F

    cmpl-float v0, v0, v1

    if-lez v0, :cond_0

    .line 227
    iput v1, p0, Lengine/sprite/enemy/RobotSprite;->destX:F

    .line 229
    :cond_0
    iput v2, p0, Lengine/sprite/enemy/RobotSprite;->action_X:I

    .line 230
    iput v3, p0, Lengine/sprite/enemy/RobotSprite;->action_Y:I

    goto :goto_0

    .line 235
    :pswitch_1
    iget v0, p0, Lengine/sprite/enemy/RobotSprite;->destX:F

    cmpl-float v0, v0, v1

    if-lez v0, :cond_1

    .line 236
    iput v1, p0, Lengine/sprite/enemy/RobotSprite;->destX:F

    .line 238
    :cond_1
    iput v2, p0, Lengine/sprite/enemy/RobotSprite;->action_X:I

    .line 239
    iput v3, p0, Lengine/sprite/enemy/RobotSprite;->action_Y:I

    goto :goto_0

    .line 224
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
    .line 261
    iget v0, p0, Lengine/sprite/enemy/RobotSprite;->action_X:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 262
    invoke-virtual {p0}, Lengine/sprite/enemy/RobotSprite;->setMatrixLeft()V

    .line 267
    :goto_0
    invoke-static {}, Lengine/cache/LoadMapBitmap;->getBitmapsSprite()Ljava/util/ArrayList;

    move-result-object v0

    iget v1, p0, Lengine/sprite/enemy/RobotSprite;->theid:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    iget v1, p0, Lengine/sprite/enemy/RobotSprite;->idAnim:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    .line 268
    iget-object v1, p0, Lengine/sprite/enemy/RobotSprite;->matrixUsed:Landroid/graphics/Matrix;

    .line 266
    invoke-virtual {p1, v0, v1, p2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V

    .line 270
    return-void

    .line 264
    :cond_0
    invoke-virtual {p0}, Lengine/sprite/enemy/RobotSprite;->setMatrixRight()V

    goto :goto_0
.end method

.method public getPressed()Z
    .locals 1

    .prologue
    .line 273
    iget-boolean v0, p0, Lengine/sprite/enemy/RobotSprite;->pressed:Z

    return v0
.end method

.method protected initMe()V
    .locals 1

    .prologue
    .line 97
    const/4 v0, 0x2

    iput v0, p0, Lengine/sprite/enemy/RobotSprite;->action_X:I

    .line 98
    const/4 v0, 0x5

    iput v0, p0, Lengine/sprite/enemy/RobotSprite;->action_Y:I

    .line 117
    return-void
.end method

.method public press()V
    .locals 1

    .prologue
    .line 90
    iget-boolean v0, p0, Lengine/sprite/enemy/RobotSprite;->pressed:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    :goto_0
    iput-boolean v0, p0, Lengine/sprite/enemy/RobotSprite;->pressed:Z

    .line 91
    return-void

    .line 90
    :cond_0
    const/4 v0, 0x1

    goto :goto_0
.end method

.method protected startColision(I)V
    .locals 0
    .param p1, "elapsedTime"    # I

    .prologue
    .line 194
    return-void
.end method

.method protected updateMe(II)V
    .locals 2
    .param p1, "elapsedTime"    # I
    .param p2, "id"    # I

    .prologue
    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 125
    iput v0, p0, Lengine/sprite/enemy/RobotSprite;->destX:F

    .line 126
    iput v0, p0, Lengine/sprite/enemy/RobotSprite;->destY:F

    .line 127
    iget-boolean v0, p0, Lengine/sprite/enemy/RobotSprite;->pressed:Z

    if-eqz v0, :cond_2

    .line 128
    iget v0, p0, Lengine/sprite/enemy/RobotSprite;->action_X:I

    packed-switch v0, :pswitch_data_0

    .line 150
    :goto_0
    iget v0, p0, Lengine/sprite/enemy/RobotSprite;->action_Y:I

    packed-switch v0, :pswitch_data_1

    .line 168
    :goto_1
    :pswitch_0
    invoke-virtual {p0, p1}, Lengine/sprite/enemy/RobotSprite;->colisionOnMask(I)V

    .line 170
    invoke-direct {p0, p1}, Lengine/sprite/enemy/RobotSprite;->changeXY(I)V

    .line 172
    iget v0, p0, Lengine/sprite/enemy/RobotSprite;->oldObY:F

    float-to-int v0, v0

    iget v1, p0, Lengine/sprite/enemy/RobotSprite;->oby:F

    float-to-int v1, v1

    if-eq v0, v1, :cond_0

    iget v0, p0, Lengine/sprite/enemy/RobotSprite;->oby:F

    iput v0, p0, Lengine/sprite/enemy/RobotSprite;->oldObY:F

    .line 173
    :cond_0
    iget v0, p0, Lengine/sprite/enemy/RobotSprite;->oldObX:F

    float-to-int v0, v0

    iget v1, p0, Lengine/sprite/enemy/RobotSprite;->obx:F

    float-to-int v1, v1

    if-eq v0, v1, :cond_1

    iget v0, p0, Lengine/sprite/enemy/RobotSprite;->obx:F

    iput v0, p0, Lengine/sprite/enemy/RobotSprite;->oldObX:F

    .line 175
    :cond_1
    return-void

    .line 130
    :pswitch_1
    iget-object v0, p0, Lengine/sprite/enemy/RobotSprite;->left:Lengine/sprite/Animation;

    invoke-virtual {v0, p1, v1}, Lengine/sprite/Animation;->getNextId(IZ)I

    move-result v0

    iput v0, p0, Lengine/sprite/enemy/RobotSprite;->idAnim:I

    .line 131
    iget v0, p0, Lengine/sprite/enemy/RobotSprite;->idAnim:I

    invoke-virtual {p0, v0}, Lengine/sprite/enemy/RobotSprite;->setWH(I)V

    .line 132
    iget v0, p0, Lengine/sprite/enemy/RobotSprite;->destX:F

    iget v1, p0, Lengine/sprite/enemy/RobotSprite;->speedMove:I

    mul-int/2addr v1, p1

    div-int/lit8 v1, v1, 0x64

    int-to-float v1, v1

    sub-float/2addr v0, v1

    iput v0, p0, Lengine/sprite/enemy/RobotSprite;->destX:F

    .line 133
    iget v0, p0, Lengine/sprite/enemy/RobotSprite;->idAnim:I

    invoke-virtual {p0, v0}, Lengine/sprite/enemy/RobotSprite;->setWH(I)V

    .line 134
    iget v0, p0, Lengine/sprite/enemy/RobotSprite;->idAnim:I

    invoke-virtual {p0, v0}, Lengine/sprite/enemy/RobotSprite;->setColisionWHSprite(I)V

    .line 135
    iget v0, p0, Lengine/sprite/enemy/RobotSprite;->idAnim:I

    invoke-virtual {p0, v0}, Lengine/sprite/enemy/RobotSprite;->setColisionWH(I)V

    .line 137
    iget v0, p0, Lengine/sprite/enemy/RobotSprite;->posy:F

    invoke-virtual {p0}, Lengine/sprite/enemy/RobotSprite;->getHeight()F

    move-result v1

    sub-float/2addr v0, v1

    invoke-virtual {p0, v0}, Lengine/sprite/enemy/RobotSprite;->setObY(F)V

    goto :goto_0

    .line 140
    :pswitch_2
    iget-object v0, p0, Lengine/sprite/enemy/RobotSprite;->left:Lengine/sprite/Animation;

    invoke-virtual {v0, p1, v1}, Lengine/sprite/Animation;->getNextId(IZ)I

    move-result v0

    iput v0, p0, Lengine/sprite/enemy/RobotSprite;->idAnim:I

    .line 141
    iget v0, p0, Lengine/sprite/enemy/RobotSprite;->idAnim:I

    invoke-virtual {p0, v0}, Lengine/sprite/enemy/RobotSprite;->setWH(I)V

    .line 142
    iget v0, p0, Lengine/sprite/enemy/RobotSprite;->posy:F

    invoke-virtual {p0}, Lengine/sprite/enemy/RobotSprite;->getHeight()F

    move-result v1

    sub-float/2addr v0, v1

    invoke-virtual {p0, v0}, Lengine/sprite/enemy/RobotSprite;->setObY(F)V

    .line 143
    iget v0, p0, Lengine/sprite/enemy/RobotSprite;->idAnim:I

    invoke-virtual {p0, v0}, Lengine/sprite/enemy/RobotSprite;->setWH(I)V

    .line 144
    iget v0, p0, Lengine/sprite/enemy/RobotSprite;->idAnim:I

    invoke-virtual {p0, v0}, Lengine/sprite/enemy/RobotSprite;->setColisionWHSprite(I)V

    .line 145
    iget v0, p0, Lengine/sprite/enemy/RobotSprite;->idAnim:I

    invoke-virtual {p0, v0}, Lengine/sprite/enemy/RobotSprite;->setColisionWH(I)V

    .line 146
    iget v0, p0, Lengine/sprite/enemy/RobotSprite;->destX:F

    iget v1, p0, Lengine/sprite/enemy/RobotSprite;->speedMove:I

    mul-int/2addr v1, p1

    div-int/lit8 v1, v1, 0x64

    int-to-float v1, v1

    add-float/2addr v0, v1

    iput v0, p0, Lengine/sprite/enemy/RobotSprite;->destX:F

    goto/16 :goto_0

    .line 152
    :pswitch_3
    iget v0, p0, Lengine/sprite/enemy/RobotSprite;->destY:F

    iget v1, p0, Lengine/sprite/enemy/RobotSprite;->speedMove:I

    mul-int/2addr v1, p1

    div-int/lit8 v1, v1, 0x64

    int-to-float v1, v1

    sub-float/2addr v0, v1

    iput v0, p0, Lengine/sprite/enemy/RobotSprite;->destY:F

    goto/16 :goto_1

    .line 155
    :pswitch_4
    iget v0, p0, Lengine/sprite/enemy/RobotSprite;->destY:F

    iget v1, p0, Lengine/sprite/enemy/RobotSprite;->speedMove:I

    mul-int/2addr v1, p1

    div-int/lit8 v1, v1, 0x64

    int-to-float v1, v1

    add-float/2addr v0, v1

    iput v0, p0, Lengine/sprite/enemy/RobotSprite;->destY:F

    goto/16 :goto_1

    .line 159
    :cond_2
    iget-object v0, p0, Lengine/sprite/enemy/RobotSprite;->stand:Lengine/sprite/Animation;

    invoke-virtual {v0, p1, v1}, Lengine/sprite/Animation;->getNextId(IZ)I

    move-result v0

    iput v0, p0, Lengine/sprite/enemy/RobotSprite;->idAnim:I

    .line 161
    iget v0, p0, Lengine/sprite/enemy/RobotSprite;->idAnim:I

    invoke-virtual {p0, v0}, Lengine/sprite/enemy/RobotSprite;->setWH(I)V

    .line 162
    iget v0, p0, Lengine/sprite/enemy/RobotSprite;->idAnim:I

    invoke-virtual {p0, v0}, Lengine/sprite/enemy/RobotSprite;->setColisionWHSprite(I)V

    .line 163
    iget v0, p0, Lengine/sprite/enemy/RobotSprite;->idAnim:I

    invoke-virtual {p0, v0}, Lengine/sprite/enemy/RobotSprite;->setColisionWH(I)V

    .line 165
    iget v0, p0, Lengine/sprite/enemy/RobotSprite;->posy:F

    invoke-virtual {p0}, Lengine/sprite/enemy/RobotSprite;->getHeight()F

    move-result v1

    sub-float/2addr v0, v1

    invoke-virtual {p0, v0}, Lengine/sprite/enemy/RobotSprite;->setObY(F)V

    goto/16 :goto_1

    .line 128
    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_2
    .end packed-switch

    .line 150
    :pswitch_data_1
    .packed-switch 0x2
        :pswitch_3
        :pswitch_0
        :pswitch_4
    .end packed-switch
.end method
