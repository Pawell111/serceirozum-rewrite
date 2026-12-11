.class public Lengine/sprite/bonus/PlatformSprite;
.super Lengine/sprite/bonus/EventColisionSprite;
.source "PlatformSprite.java"


# instance fields
.field public final DOWN:I

.field public final LEFT:I

.field public final NONE_X:I

.field public final NONE_Y:I

.field public final RIGHT:I

.field public final UP:I

.field public action_X:I

.field public action_Y:I

.field private idAnimLight:Ljava/lang/Integer;

.field private idLancuch:Ljava/lang/Integer;

.field private idLight:Ljava/lang/Integer;

.field private no_draw:Z

.field private platforma:Z

.field private platformaY:Z

.field public plus_light_y:I

.field private pressed:Z

.field private socetSprite:Lengine/sprite/Sprite;

.field private speedMove:Ljava/lang/Integer;


# direct methods
.method public constructor <init>(Landroid/content/Context;IFFIILjava/lang/Integer;Ljava/lang/Integer;)V
    .locals 5
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "theid"    # I
    .param p3, "posx"    # F
    .param p4, "posy"    # F
    .param p5, "idVector"    # I
    .param p6, "idSatic"    # I
    .param p7, "idLancuch"    # Ljava/lang/Integer;
    .param p8, "idLight"    # Ljava/lang/Integer;

    .prologue
    const/4 v4, 0x5

    const/4 v3, 0x2

    const/4 v2, 0x0

    .line 28
    invoke-direct/range {p0 .. p6}, Lengine/sprite/bonus/EventColisionSprite;-><init>(Landroid/content/Context;IFFII)V

    .line 15
    const/high16 v0, 0x40a00000    # 5.0f

    sget v1, Lengine/game/logic/GameManager;->speedFactor:F

    mul-float/2addr v0, v1

    float-to-int v0, v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lengine/sprite/bonus/PlatformSprite;->speedMove:Ljava/lang/Integer;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lengine/sprite/bonus/PlatformSprite;->idLancuch:Ljava/lang/Integer;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lengine/sprite/bonus/PlatformSprite;->idLight:Ljava/lang/Integer;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lengine/sprite/bonus/PlatformSprite;->idAnimLight:Ljava/lang/Integer;

    .line 17
    const/4 v0, 0x1

    iput v0, p0, Lengine/sprite/bonus/PlatformSprite;->LEFT:I

    iput v3, p0, Lengine/sprite/bonus/PlatformSprite;->RIGHT:I

    iput v3, p0, Lengine/sprite/bonus/PlatformSprite;->UP:I

    const/4 v0, 0x4

    iput v0, p0, Lengine/sprite/bonus/PlatformSprite;->DOWN:I

    iput v2, p0, Lengine/sprite/bonus/PlatformSprite;->NONE_X:I

    .line 18
    iput v4, p0, Lengine/sprite/bonus/PlatformSprite;->NONE_Y:I

    .line 19
    iput v4, p0, Lengine/sprite/bonus/PlatformSprite;->action_Y:I

    iput v2, p0, Lengine/sprite/bonus/PlatformSprite;->action_X:I

    iput v2, p0, Lengine/sprite/bonus/PlatformSprite;->plus_light_y:I

    .line 21
    iput-boolean v2, p0, Lengine/sprite/bonus/PlatformSprite;->pressed:Z

    iput-boolean v2, p0, Lengine/sprite/bonus/PlatformSprite;->platforma:Z

    iput-boolean v2, p0, Lengine/sprite/bonus/PlatformSprite;->platformaY:Z

    .line 24
    const/4 v0, 0x0

    iput-object v0, p0, Lengine/sprite/bonus/PlatformSprite;->socetSprite:Lengine/sprite/Sprite;

    .line 30
    iput-object p7, p0, Lengine/sprite/bonus/PlatformSprite;->idLancuch:Ljava/lang/Integer;

    .line 31
    iput-object p8, p0, Lengine/sprite/bonus/PlatformSprite;->idLight:Ljava/lang/Integer;

    .line 32
    iget v0, p0, Lengine/sprite/bonus/PlatformSprite;->oby:F

    const/high16 v1, 0x40400000    # 3.0f

    add-float/2addr v0, v1

    iput v0, p0, Lengine/sprite/bonus/PlatformSprite;->oby:F

    .line 33
    iput-boolean v2, p0, Lengine/sprite/bonus/PlatformSprite;->no_draw:Z

    .line 35
    invoke-virtual {p0}, Lengine/sprite/bonus/PlatformSprite;->initMe()V

    .line 37
    iget v0, p0, Lengine/sprite/bonus/PlatformSprite;->idStatic:I

    const/16 v1, 0x271f

    if-ne v0, v1, :cond_0

    .line 38
    iput p3, p0, Lengine/sprite/bonus/PlatformSprite;->obx:F

    .line 39
    iput p4, p0, Lengine/sprite/bonus/PlatformSprite;->oby:F

    .line 42
    :cond_0
    return-void
.end method

.method private changeXY(I)V
    .locals 2
    .param p1, "elapsedTime"    # I

    .prologue
    .line 155
    iget v0, p0, Lengine/sprite/bonus/PlatformSprite;->obx:F

    iget v1, p0, Lengine/sprite/bonus/PlatformSprite;->destX:F

    add-float/2addr v0, v1

    iput v0, p0, Lengine/sprite/bonus/PlatformSprite;->obx:F

    .line 156
    iget v0, p0, Lengine/sprite/bonus/PlatformSprite;->oby:F

    iget v1, p0, Lengine/sprite/bonus/PlatformSprite;->destY:F

    add-float/2addr v0, v1

    iput v0, p0, Lengine/sprite/bonus/PlatformSprite;->oby:F

    .line 158
    return-void
.end method


# virtual methods
.method protected actionColisionDown(IIII)V
    .locals 7
    .param p1, "id"    # I
    .param p2, "elapsedTime"    # I
    .param p3, "x"    # I
    .param p4, "y"    # I

    .prologue
    const/4 v6, 0x2

    const/high16 v5, 0x41a00000    # 20.0f

    const/high16 v4, -0x3ee00000    # -10.0f

    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 242
    sparse-switch p1, :sswitch_data_0

    .line 288
    :cond_0
    :goto_0
    return-void

    .line 244
    :sswitch_0
    iget v1, p0, Lengine/sprite/bonus/PlatformSprite;->destY:F

    cmpl-float v1, v1, v2

    if-lez v1, :cond_0

    .line 245
    iput v2, p0, Lengine/sprite/bonus/PlatformSprite;->destY:F

    .line 246
    iget v1, p0, Lengine/sprite/bonus/PlatformSprite;->idStatic:I

    const/16 v2, 0x62

    if-eq v1, v2, :cond_1

    .line 247
    iget v1, p0, Lengine/sprite/bonus/PlatformSprite;->idStatic:I

    const/16 v2, 0x63

    if-eq v1, v2, :cond_1

    iget-boolean v1, p0, Lengine/sprite/bonus/PlatformSprite;->platformaY:Z

    if-eqz v1, :cond_2

    .line 248
    :cond_1
    iput v3, p0, Lengine/sprite/bonus/PlatformSprite;->action_X:I

    .line 249
    iput v6, p0, Lengine/sprite/bonus/PlatformSprite;->action_Y:I

    goto :goto_0

    .line 250
    :cond_2
    iget v1, p0, Lengine/sprite/bonus/PlatformSprite;->idStatic:I

    const/16 v2, 0x271f

    if-ne v1, v2, :cond_0

    .line 251
    iput v3, p0, Lengine/sprite/bonus/PlatformSprite;->action_X:I

    .line 252
    const/4 v1, 0x5

    iput v1, p0, Lengine/sprite/bonus/PlatformSprite;->action_Y:I

    .line 253
    iput-boolean v3, p0, Lengine/sprite/bonus/PlatformSprite;->pressed:Z

    .line 254
    invoke-virtual {p0}, Lengine/sprite/bonus/PlatformSprite;->getMapColisionY()F

    move-result v1

    iget v2, p0, Lengine/sprite/bonus/PlatformSprite;->height:F

    add-float/2addr v1, v2

    iget-object v2, p0, Lengine/sprite/bonus/PlatformSprite;->socetSprite:Lengine/sprite/Sprite;

    invoke-virtual {v2}, Lengine/sprite/Sprite;->getMapColisionY()F

    move-result v2

    sub-float v0, v1, v2

    .line 255
    .local v0, "h":F
    iget v1, p0, Lengine/sprite/bonus/PlatformSprite;->height:F

    sub-float/2addr v1, v0

    iput v1, p0, Lengine/sprite/bonus/PlatformSprite;->colisionDestY:F

    .line 256
    iget v1, p0, Lengine/sprite/bonus/PlatformSprite;->height:F

    sub-float/2addr v1, v0

    iput v1, p0, Lengine/sprite/bonus/PlatformSprite;->colisionDestYSprite:F

    .line 257
    iget v1, p0, Lengine/sprite/bonus/PlatformSprite;->width:F

    invoke-virtual {p0, v1, v0}, Lengine/sprite/bonus/PlatformSprite;->setColisionWH(FF)V

    .line 258
    iput v4, p0, Lengine/sprite/bonus/PlatformSprite;->colisionDestXSprite:F

    .line 259
    iget v1, p0, Lengine/sprite/bonus/PlatformSprite;->width:F

    add-float/2addr v1, v5

    invoke-virtual {p0, v1, v0}, Lengine/sprite/bonus/PlatformSprite;->setColisionWHSprite(FF)V

    goto :goto_0

    .line 264
    .end local v0    # "h":F
    :sswitch_1
    iget v1, p0, Lengine/sprite/bonus/PlatformSprite;->destY:F

    cmpl-float v1, v1, v2

    if-lez v1, :cond_0

    .line 265
    iput v2, p0, Lengine/sprite/bonus/PlatformSprite;->destY:F

    .line 266
    iget v1, p0, Lengine/sprite/bonus/PlatformSprite;->idStatic:I

    const/16 v2, 0x62

    if-eq v1, v2, :cond_3

    .line 267
    iget v1, p0, Lengine/sprite/bonus/PlatformSprite;->idStatic:I

    const/16 v2, 0x63

    if-eq v1, v2, :cond_3

    iget-boolean v1, p0, Lengine/sprite/bonus/PlatformSprite;->platformaY:Z

    if-eqz v1, :cond_4

    .line 268
    :cond_3
    iput v3, p0, Lengine/sprite/bonus/PlatformSprite;->action_X:I

    .line 269
    iput v6, p0, Lengine/sprite/bonus/PlatformSprite;->action_Y:I

    goto :goto_0

    .line 270
    :cond_4
    iget v1, p0, Lengine/sprite/bonus/PlatformSprite;->idStatic:I

    const/16 v2, 0x271f

    if-ne v1, v2, :cond_0

    .line 271
    iput v3, p0, Lengine/sprite/bonus/PlatformSprite;->action_X:I

    .line 272
    const/4 v1, 0x5

    iput v1, p0, Lengine/sprite/bonus/PlatformSprite;->action_Y:I

    .line 273
    iput-boolean v3, p0, Lengine/sprite/bonus/PlatformSprite;->pressed:Z

    .line 275
    invoke-virtual {p0}, Lengine/sprite/bonus/PlatformSprite;->getMapColisionY()F

    move-result v1

    iget v2, p0, Lengine/sprite/bonus/PlatformSprite;->height:F

    add-float/2addr v1, v2

    iget-object v2, p0, Lengine/sprite/bonus/PlatformSprite;->socetSprite:Lengine/sprite/Sprite;

    invoke-virtual {v2}, Lengine/sprite/Sprite;->getMapColisionY()F

    move-result v2

    sub-float v0, v1, v2

    .line 276
    .restart local v0    # "h":F
    iget v1, p0, Lengine/sprite/bonus/PlatformSprite;->height:F

    sub-float/2addr v1, v0

    iget-object v2, p0, Lengine/sprite/bonus/PlatformSprite;->socetSprite:Lengine/sprite/Sprite;

    invoke-virtual {v2}, Lengine/sprite/Sprite;->getHeight()F

    move-result v2

    add-float/2addr v1, v2

    iput v1, p0, Lengine/sprite/bonus/PlatformSprite;->colisionDestY:F

    .line 277
    iget v1, p0, Lengine/sprite/bonus/PlatformSprite;->height:F

    sub-float/2addr v1, v0

    iget-object v2, p0, Lengine/sprite/bonus/PlatformSprite;->socetSprite:Lengine/sprite/Sprite;

    invoke-virtual {v2}, Lengine/sprite/Sprite;->getHeight()F

    move-result v2

    add-float/2addr v1, v2

    iput v1, p0, Lengine/sprite/bonus/PlatformSprite;->colisionDestYSprite:F

    .line 278
    iget v1, p0, Lengine/sprite/bonus/PlatformSprite;->width:F

    iget-object v2, p0, Lengine/sprite/bonus/PlatformSprite;->socetSprite:Lengine/sprite/Sprite;

    invoke-virtual {v2}, Lengine/sprite/Sprite;->getHeight()F

    move-result v2

    sub-float v2, v0, v2

    invoke-virtual {p0, v1, v2}, Lengine/sprite/bonus/PlatformSprite;->setColisionWH(FF)V

    .line 279
    iput v4, p0, Lengine/sprite/bonus/PlatformSprite;->colisionDestXSprite:F

    .line 280
    iget v1, p0, Lengine/sprite/bonus/PlatformSprite;->width:F

    add-float/2addr v1, v5

    iget-object v2, p0, Lengine/sprite/bonus/PlatformSprite;->socetSprite:Lengine/sprite/Sprite;

    invoke-virtual {v2}, Lengine/sprite/Sprite;->getHeight()F

    move-result v2

    sub-float v2, v0, v2

    invoke-virtual {p0, v1, v2}, Lengine/sprite/bonus/PlatformSprite;->setColisionWHSprite(FF)V

    goto/16 :goto_0

    .line 242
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

    .line 217
    sparse-switch p1, :sswitch_data_0

    .line 238
    :cond_0
    :goto_0
    return-void

    .line 219
    :sswitch_0
    iget v0, p0, Lengine/sprite/bonus/PlatformSprite;->destY:F

    cmpg-float v0, v0, v1

    if-gez v0, :cond_1

    .line 220
    iput v1, p0, Lengine/sprite/bonus/PlatformSprite;->destY:F

    .line 221
    :cond_1
    iget v0, p0, Lengine/sprite/bonus/PlatformSprite;->idStatic:I

    if-eq v0, v4, :cond_2

    .line 222
    iget v0, p0, Lengine/sprite/bonus/PlatformSprite;->idStatic:I

    if-eq v0, v5, :cond_2

    iget-boolean v0, p0, Lengine/sprite/bonus/PlatformSprite;->platformaY:Z

    if-eqz v0, :cond_0

    .line 223
    :cond_2
    iput v2, p0, Lengine/sprite/bonus/PlatformSprite;->action_X:I

    .line 224
    iput v3, p0, Lengine/sprite/bonus/PlatformSprite;->action_Y:I

    goto :goto_0

    .line 228
    :sswitch_1
    iget v0, p0, Lengine/sprite/bonus/PlatformSprite;->destY:F

    cmpg-float v0, v0, v1

    if-gez v0, :cond_3

    .line 229
    iput v1, p0, Lengine/sprite/bonus/PlatformSprite;->destY:F

    .line 230
    :cond_3
    iget v0, p0, Lengine/sprite/bonus/PlatformSprite;->idStatic:I

    if-eq v0, v4, :cond_4

    .line 231
    iget v0, p0, Lengine/sprite/bonus/PlatformSprite;->idStatic:I

    if-eq v0, v5, :cond_4

    iget-boolean v0, p0, Lengine/sprite/bonus/PlatformSprite;->platformaY:Z

    if-eqz v0, :cond_0

    .line 232
    :cond_4
    iput v2, p0, Lengine/sprite/bonus/PlatformSprite;->action_X:I

    .line 233
    iput v3, p0, Lengine/sprite/bonus/PlatformSprite;->action_Y:I

    goto :goto_0

    .line 217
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

    .line 168
    sparse-switch p1, :sswitch_data_0

    .line 187
    :cond_0
    :goto_0
    return-void

    .line 170
    :sswitch_0
    iget v0, p0, Lengine/sprite/bonus/PlatformSprite;->destX:F

    cmpg-float v0, v0, v1

    if-gez v0, :cond_1

    .line 171
    iput v1, p0, Lengine/sprite/bonus/PlatformSprite;->destX:F

    .line 172
    :cond_1
    iget-boolean v0, p0, Lengine/sprite/bonus/PlatformSprite;->platforma:Z

    if-eqz v0, :cond_0

    .line 173
    iput v2, p0, Lengine/sprite/bonus/PlatformSprite;->action_X:I

    .line 174
    iput v3, p0, Lengine/sprite/bonus/PlatformSprite;->action_Y:I

    goto :goto_0

    .line 178
    :sswitch_1
    iget v0, p0, Lengine/sprite/bonus/PlatformSprite;->destX:F

    cmpg-float v0, v0, v1

    if-gez v0, :cond_2

    .line 179
    iput v1, p0, Lengine/sprite/bonus/PlatformSprite;->destX:F

    .line 180
    :cond_2
    iget-boolean v0, p0, Lengine/sprite/bonus/PlatformSprite;->platforma:Z

    if-eqz v0, :cond_0

    .line 181
    iput v2, p0, Lengine/sprite/bonus/PlatformSprite;->action_X:I

    .line 182
    iput v3, p0, Lengine/sprite/bonus/PlatformSprite;->action_Y:I

    goto :goto_0

    .line 168
    nop

    :sswitch_data_0
    .sparse-switch
        0x4 -> :sswitch_1
        0x15 -> :sswitch_0
    .end sparse-switch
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

    .line 191
    sparse-switch p1, :sswitch_data_0

    .line 212
    :cond_0
    :goto_0
    return-void

    .line 193
    :sswitch_0
    iget v0, p0, Lengine/sprite/bonus/PlatformSprite;->destX:F

    cmpl-float v0, v0, v1

    if-lez v0, :cond_1

    .line 194
    iput v1, p0, Lengine/sprite/bonus/PlatformSprite;->destX:F

    .line 195
    :cond_1
    iget-boolean v0, p0, Lengine/sprite/bonus/PlatformSprite;->platforma:Z

    if-eqz v0, :cond_0

    .line 196
    iput v2, p0, Lengine/sprite/bonus/PlatformSprite;->action_X:I

    .line 197
    iput v3, p0, Lengine/sprite/bonus/PlatformSprite;->action_Y:I

    goto :goto_0

    .line 202
    :sswitch_1
    iget v0, p0, Lengine/sprite/bonus/PlatformSprite;->destX:F

    cmpl-float v0, v0, v1

    if-lez v0, :cond_2

    .line 203
    iput v1, p0, Lengine/sprite/bonus/PlatformSprite;->destX:F

    .line 204
    :cond_2
    iget-boolean v0, p0, Lengine/sprite/bonus/PlatformSprite;->platforma:Z

    if-eqz v0, :cond_0

    .line 205
    iput v2, p0, Lengine/sprite/bonus/PlatformSprite;->action_X:I

    .line 206
    iput v3, p0, Lengine/sprite/bonus/PlatformSprite;->action_Y:I

    goto :goto_0

    .line 191
    nop

    :sswitch_data_0
    .sparse-switch
        0x4 -> :sswitch_1
        0x15 -> :sswitch_0
    .end sparse-switch
.end method

.method protected drawMe(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V
    .locals 7
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "paint"    # Landroid/graphics/Paint;

    .prologue
    const/high16 v6, 0x40000000    # 2.0f

    const/4 v5, 0x0

    .line 291
    iget-boolean v0, p0, Lengine/sprite/bonus/PlatformSprite;->no_draw:Z

    if-nez v0, :cond_0

    .line 292
    invoke-static {}, Lengine/cache/LoadMapBitmap;->getBitmapsSprite()Ljava/util/ArrayList;

    move-result-object v0

    iget v1, p0, Lengine/sprite/bonus/PlatformSprite;->theid:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    iget v1, p0, Lengine/sprite/bonus/PlatformSprite;->idAnim:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    .line 293
    invoke-virtual {p0}, Lengine/sprite/bonus/PlatformSprite;->getX()F

    move-result v1

    invoke-virtual {p0}, Lengine/sprite/bonus/PlatformSprite;->getY()F

    move-result v2

    .line 291
    invoke-virtual {p1, v0, v1, v2, p2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 294
    :cond_0
    iget-boolean v0, p0, Lengine/sprite/bonus/PlatformSprite;->platforma:Z

    if-eqz v0, :cond_3

    iget-object v0, p0, Lengine/sprite/bonus/PlatformSprite;->idLancuch:Ljava/lang/Integer;

    if-eqz v0, :cond_3

    .line 295
    invoke-static {}, Lengine/cache/LoadMapBitmap;->getBitmapsSprite()Ljava/util/ArrayList;

    move-result-object v0

    iget-object v1, p0, Lengine/sprite/bonus/PlatformSprite;->idLancuch:Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    .line 296
    iget v1, p0, Lengine/sprite/bonus/PlatformSprite;->idAnim:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    .line 297
    invoke-virtual {p0}, Lengine/sprite/bonus/PlatformSprite;->getX()F

    move-result v2

    invoke-virtual {p0}, Lengine/sprite/bonus/PlatformSprite;->getY()F

    move-result v3

    .line 298
    invoke-static {}, Lengine/cache/LoadMapBitmap;->getBitmapsSprite()Ljava/util/ArrayList;

    move-result-object v1

    iget-object v4, p0, Lengine/sprite/bonus/PlatformSprite;->idLancuch:Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/ArrayList;

    .line 299
    iget v4, p0, Lengine/sprite/bonus/PlatformSprite;->idAnim:I

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    int-to-float v1, v1

    sub-float v1, v3, v1

    .line 295
    invoke-virtual {p1, v0, v2, v1, p2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 311
    :cond_1
    :goto_0
    iget-object v0, p0, Lengine/sprite/bonus/PlatformSprite;->idLight:Ljava/lang/Integer;

    if-eqz v0, :cond_2

    .line 312
    invoke-static {}, Lengine/cache/LoadMapBitmap;->getBitmapsSprite()Ljava/util/ArrayList;

    move-result-object v0

    iget-object v1, p0, Lengine/sprite/bonus/PlatformSprite;->idLight:Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    .line 313
    iget-object v1, p0, Lengine/sprite/bonus/PlatformSprite;->idAnimLight:Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    .line 314
    invoke-virtual {p0}, Lengine/sprite/bonus/PlatformSprite;->getX()F

    move-result v1

    invoke-virtual {p0}, Lengine/sprite/bonus/PlatformSprite;->getWidth()F

    move-result v2

    div-float/2addr v2, v6

    add-float/2addr v2, v1

    invoke-static {}, Lengine/cache/LoadMapBitmap;->getBitmapsSprite()Ljava/util/ArrayList;

    move-result-object v1

    iget-object v3, p0, Lengine/sprite/bonus/PlatformSprite;->idLight:Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/ArrayList;

    .line 315
    iget-object v3, p0, Lengine/sprite/bonus/PlatformSprite;->idAnimLight:Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    int-to-float v1, v1

    .line 314
    sub-float/2addr v2, v1

    .line 315
    iget v1, p0, Lengine/sprite/bonus/PlatformSprite;->plus_light_y:I

    int-to-float v1, v1

    invoke-virtual {p0}, Lengine/sprite/bonus/PlatformSprite;->getY()F

    move-result v3

    add-float/2addr v1, v3

    invoke-virtual {p0}, Lengine/sprite/bonus/PlatformSprite;->getHeight()F

    move-result v3

    div-float/2addr v3, v6

    add-float/2addr v3, v1

    .line 316
    invoke-static {}, Lengine/cache/LoadMapBitmap;->getBitmapsSprite()Ljava/util/ArrayList;

    move-result-object v1

    iget-object v4, p0, Lengine/sprite/bonus/PlatformSprite;->idLight:Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/ArrayList;

    .line 317
    iget-object v4, p0, Lengine/sprite/bonus/PlatformSprite;->idAnimLight:Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    .line 316
    div-int/lit8 v1, v1, 0x2

    int-to-float v1, v1

    .line 315
    sub-float v1, v3, v1

    .line 312
    invoke-virtual {p1, v0, v2, v1, p2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 319
    :cond_2
    return-void

    .line 300
    :cond_3
    iget-object v0, p0, Lengine/sprite/bonus/PlatformSprite;->idLancuch:Ljava/lang/Integer;

    if-eqz v0, :cond_1

    .line 301
    iget-boolean v0, p0, Lengine/sprite/bonus/PlatformSprite;->platformaY:Z

    if-nez v0, :cond_4

    invoke-static {}, Lengine/cache/LoadMapBitmap;->getBitmapsSprite()Ljava/util/ArrayList;

    move-result-object v0

    sget-object v1, Lengine/cache/LoadMapBitmap;->idCzajnikRight:Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    invoke-virtual {p0}, Lengine/sprite/bonus/PlatformSprite;->getX()F

    move-result v1

    invoke-virtual {p0}, Lengine/sprite/bonus/PlatformSprite;->getWidth()F

    move-result v2

    add-float/2addr v1, v2

    invoke-virtual {p0}, Lengine/sprite/bonus/PlatformSprite;->getY()F

    move-result v2

    invoke-virtual {p1, v0, v1, v2, p2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 302
    :cond_4
    invoke-static {}, Lengine/cache/LoadMapBitmap;->getBitmapsSprite()Ljava/util/ArrayList;

    move-result-object v0

    iget-object v1, p0, Lengine/sprite/bonus/PlatformSprite;->idLancuch:Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    .line 303
    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    .line 304
    invoke-virtual {p0}, Lengine/sprite/bonus/PlatformSprite;->getX()F

    move-result v1

    invoke-virtual {p0}, Lengine/sprite/bonus/PlatformSprite;->getWidth()F

    move-result v2

    div-float/2addr v2, v6

    add-float/2addr v2, v1

    invoke-static {}, Lengine/cache/LoadMapBitmap;->getBitmapsSprite()Ljava/util/ArrayList;

    move-result-object v1

    iget-object v3, p0, Lengine/sprite/bonus/PlatformSprite;->idLancuch:Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/ArrayList;

    .line 305
    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    int-to-float v1, v1

    .line 304
    sub-float/2addr v2, v1

    .line 305
    invoke-virtual {p0}, Lengine/sprite/bonus/PlatformSprite;->getY()F

    move-result v3

    .line 306
    invoke-static {}, Lengine/cache/LoadMapBitmap;->getBitmapsSprite()Ljava/util/ArrayList;

    move-result-object v1

    iget-object v4, p0, Lengine/sprite/bonus/PlatformSprite;->idLancuch:Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/ArrayList;

    .line 307
    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    int-to-float v1, v1

    .line 305
    sub-float v1, v3, v1

    .line 302
    invoke-virtual {p1, v0, v2, v1, p2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    goto/16 :goto_0
.end method

.method public getPressed()Z
    .locals 1

    .prologue
    .line 322
    iget-boolean v0, p0, Lengine/sprite/bonus/PlatformSprite;->pressed:Z

    return v0
.end method

.method protected initMe()V
    .locals 7

    .prologue
    const/4 v6, 0x1

    const/4 v5, 0x4

    const/4 v4, 0x0

    const/high16 v2, 0x40800000    # 4.0f

    const/high16 v3, 0x41c80000    # 25.0f

    .line 65
    iget v0, p0, Lengine/sprite/bonus/PlatformSprite;->idStatic:I

    const/16 v1, 0x6b

    if-eq v0, v1, :cond_0

    iget v0, p0, Lengine/sprite/bonus/PlatformSprite;->idStatic:I

    const/16 v1, 0x6a

    if-eq v0, v1, :cond_0

    .line 66
    iget v0, p0, Lengine/sprite/bonus/PlatformSprite;->idStatic:I

    const/16 v1, 0x69

    if-eq v0, v1, :cond_0

    iget v0, p0, Lengine/sprite/bonus/PlatformSprite;->idStatic:I

    const/16 v1, 0x6c

    if-ne v0, v1, :cond_2

    .line 67
    :cond_0
    const/4 v0, 0x2

    iput v0, p0, Lengine/sprite/bonus/PlatformSprite;->action_X:I

    .line 68
    const/4 v0, 0x5

    iput v0, p0, Lengine/sprite/bonus/PlatformSprite;->action_Y:I

    .line 69
    iget v0, p0, Lengine/sprite/bonus/PlatformSprite;->height:F

    const/high16 v1, 0x40a00000    # 5.0f

    div-float/2addr v0, v1

    float-to-int v0, v0

    iput v0, p0, Lengine/sprite/bonus/PlatformSprite;->plus_light_y:I

    .line 70
    iget v0, p0, Lengine/sprite/bonus/PlatformSprite;->width:F

    invoke-virtual {p0, v0, v3}, Lengine/sprite/bonus/PlatformSprite;->setColisionWHSprite(FF)V

    .line 71
    iget v0, p0, Lengine/sprite/bonus/PlatformSprite;->width:F

    invoke-virtual {p0, v0, v3}, Lengine/sprite/bonus/PlatformSprite;->setColisionWH(FF)V

    .line 72
    iget v0, p0, Lengine/sprite/bonus/PlatformSprite;->width:F

    invoke-virtual {p0, v0, v3}, Lengine/sprite/bonus/PlatformSprite;->setWH(FF)V

    .line 73
    iput-boolean v6, p0, Lengine/sprite/bonus/PlatformSprite;->platforma:Z

    .line 111
    :cond_1
    :goto_0
    return-void

    .line 75
    :cond_2
    iget v0, p0, Lengine/sprite/bonus/PlatformSprite;->idStatic:I

    const/16 v1, 0x62

    if-ne v0, v1, :cond_3

    .line 76
    iput v4, p0, Lengine/sprite/bonus/PlatformSprite;->action_X:I

    .line 77
    iput v5, p0, Lengine/sprite/bonus/PlatformSprite;->action_Y:I

    .line 78
    const/high16 v0, 0x41000000    # 8.0f

    iput v0, p0, Lengine/sprite/bonus/PlatformSprite;->colisionDestXSprite:F

    .line 79
    iget v0, p0, Lengine/sprite/bonus/PlatformSprite;->height:F

    const/high16 v1, 0x40a00000    # 5.0f

    div-float/2addr v0, v1

    float-to-int v0, v0

    iput v0, p0, Lengine/sprite/bonus/PlatformSprite;->plus_light_y:I

    .line 80
    iget v0, p0, Lengine/sprite/bonus/PlatformSprite;->width:F

    iget v1, p0, Lengine/sprite/bonus/PlatformSprite;->width:F

    div-float/2addr v1, v2

    sub-float/2addr v0, v1

    const/high16 v1, 0x42480000    # 50.0f

    invoke-virtual {p0, v0, v1}, Lengine/sprite/bonus/PlatformSprite;->setColisionWHSprite(FF)V

    goto :goto_0

    .line 82
    :cond_3
    iget v0, p0, Lengine/sprite/bonus/PlatformSprite;->idStatic:I

    const/16 v1, 0x63

    if-ne v0, v1, :cond_4

    .line 83
    iput v4, p0, Lengine/sprite/bonus/PlatformSprite;->action_X:I

    .line 84
    iput v5, p0, Lengine/sprite/bonus/PlatformSprite;->action_Y:I

    .line 85
    const/high16 v0, 0x41000000    # 8.0f

    iput v0, p0, Lengine/sprite/bonus/PlatformSprite;->colisionDestXSprite:F

    .line 86
    iget v0, p0, Lengine/sprite/bonus/PlatformSprite;->height:F

    div-float/2addr v0, v2

    float-to-int v0, v0

    iput v0, p0, Lengine/sprite/bonus/PlatformSprite;->plus_light_y:I

    .line 87
    iget v0, p0, Lengine/sprite/bonus/PlatformSprite;->width:F

    iget v1, p0, Lengine/sprite/bonus/PlatformSprite;->width:F

    div-float/2addr v1, v2

    sub-float/2addr v0, v1

    const/high16 v1, 0x42480000    # 50.0f

    invoke-virtual {p0, v0, v1}, Lengine/sprite/bonus/PlatformSprite;->setColisionWHSprite(FF)V

    goto :goto_0

    .line 88
    :cond_4
    iget v0, p0, Lengine/sprite/bonus/PlatformSprite;->idStatic:I

    const/16 v1, 0x60

    if-eq v0, v1, :cond_5

    iget v0, p0, Lengine/sprite/bonus/PlatformSprite;->idStatic:I

    const/16 v1, 0x5f

    if-eq v0, v1, :cond_5

    .line 89
    iget v0, p0, Lengine/sprite/bonus/PlatformSprite;->idStatic:I

    const/16 v1, 0x5e

    if-eq v0, v1, :cond_5

    iget v0, p0, Lengine/sprite/bonus/PlatformSprite;->idStatic:I

    const/16 v1, 0x61

    if-ne v0, v1, :cond_6

    .line 90
    :cond_5
    iput v4, p0, Lengine/sprite/bonus/PlatformSprite;->action_X:I

    .line 91
    iput v5, p0, Lengine/sprite/bonus/PlatformSprite;->action_Y:I

    .line 93
    iget v0, p0, Lengine/sprite/bonus/PlatformSprite;->height:F

    div-float/2addr v0, v2

    float-to-int v0, v0

    iput v0, p0, Lengine/sprite/bonus/PlatformSprite;->plus_light_y:I

    .line 94
    iget v0, p0, Lengine/sprite/bonus/PlatformSprite;->width:F

    invoke-virtual {p0, v0, v3}, Lengine/sprite/bonus/PlatformSprite;->setColisionWHSprite(FF)V

    .line 95
    iget v0, p0, Lengine/sprite/bonus/PlatformSprite;->width:F

    iget v1, p0, Lengine/sprite/bonus/PlatformSprite;->width:F

    const/high16 v2, 0x41a00000    # 20.0f

    div-float/2addr v1, v2

    sub-float/2addr v0, v1

    invoke-virtual {p0, v0, v3}, Lengine/sprite/bonus/PlatformSprite;->setColisionWH(FF)V

    .line 96
    iget v0, p0, Lengine/sprite/bonus/PlatformSprite;->width:F

    const/high16 v1, 0x42200000    # 40.0f

    div-float/2addr v0, v1

    iput v0, p0, Lengine/sprite/bonus/PlatformSprite;->colisionDestX:F

    .line 97
    iget v0, p0, Lengine/sprite/bonus/PlatformSprite;->width:F

    invoke-virtual {p0, v0, v3}, Lengine/sprite/bonus/PlatformSprite;->setWH(FF)V

    .line 99
    iput-boolean v6, p0, Lengine/sprite/bonus/PlatformSprite;->platformaY:Z

    goto/16 :goto_0

    .line 100
    :cond_6
    iget v0, p0, Lengine/sprite/bonus/PlatformSprite;->idStatic:I

    const/16 v1, 0x271f

    if-ne v0, v1, :cond_1

    .line 101
    iput v4, p0, Lengine/sprite/bonus/PlatformSprite;->action_X:I

    .line 102
    iput v5, p0, Lengine/sprite/bonus/PlatformSprite;->action_Y:I

    .line 103
    iput-boolean v6, p0, Lengine/sprite/bonus/PlatformSprite;->no_draw:Z

    goto/16 :goto_0
.end method

.method public press()V
    .locals 1

    .prologue
    .line 58
    iget-boolean v0, p0, Lengine/sprite/bonus/PlatformSprite;->pressed:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    :goto_0
    iput-boolean v0, p0, Lengine/sprite/bonus/PlatformSprite;->pressed:Z

    .line 60
    return-void

    .line 58
    :cond_0
    const/4 v0, 0x1

    goto :goto_0
.end method

.method public setSocetSprite(Lengine/sprite/Sprite;)V
    .locals 0
    .param p1, "socetSprite"    # Lengine/sprite/Sprite;

    .prologue
    .line 45
    iput-object p1, p0, Lengine/sprite/bonus/PlatformSprite;->socetSprite:Lengine/sprite/Sprite;

    .line 46
    return-void
.end method

.method protected startColision(I)V
    .locals 0
    .param p1, "elapsedTime"    # I

    .prologue
    .line 163
    return-void
.end method

.method protected updateMe(II)V
    .locals 2
    .param p1, "elapsedTime"    # I
    .param p2, "id"    # I

    .prologue
    const/4 v0, 0x0

    .line 119
    iput v0, p0, Lengine/sprite/bonus/PlatformSprite;->destX:F

    .line 120
    iput v0, p0, Lengine/sprite/bonus/PlatformSprite;->destY:F

    .line 121
    iget-boolean v0, p0, Lengine/sprite/bonus/PlatformSprite;->pressed:Z

    if-eqz v0, :cond_2

    .line 122
    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lengine/sprite/bonus/PlatformSprite;->idAnimLight:Ljava/lang/Integer;

    .line 123
    iget v0, p0, Lengine/sprite/bonus/PlatformSprite;->action_X:I

    packed-switch v0, :pswitch_data_0

    .line 132
    :goto_0
    iget v0, p0, Lengine/sprite/bonus/PlatformSprite;->action_Y:I

    packed-switch v0, :pswitch_data_1

    .line 144
    :goto_1
    :pswitch_0
    invoke-virtual {p0, p1}, Lengine/sprite/bonus/PlatformSprite;->colisionOnMask(I)V

    .line 146
    invoke-direct {p0, p1}, Lengine/sprite/bonus/PlatformSprite;->changeXY(I)V

    .line 148
    iget v0, p0, Lengine/sprite/bonus/PlatformSprite;->oldObY:F

    float-to-int v0, v0

    iget v1, p0, Lengine/sprite/bonus/PlatformSprite;->oby:F

    float-to-int v1, v1

    if-eq v0, v1, :cond_0

    iget v0, p0, Lengine/sprite/bonus/PlatformSprite;->oby:F

    iput v0, p0, Lengine/sprite/bonus/PlatformSprite;->oldObY:F

    .line 149
    :cond_0
    iget v0, p0, Lengine/sprite/bonus/PlatformSprite;->oldObX:F

    float-to-int v0, v0

    iget v1, p0, Lengine/sprite/bonus/PlatformSprite;->obx:F

    float-to-int v1, v1

    if-eq v0, v1, :cond_1

    iget v0, p0, Lengine/sprite/bonus/PlatformSprite;->obx:F

    iput v0, p0, Lengine/sprite/bonus/PlatformSprite;->oldObX:F

    .line 151
    :cond_1
    return-void

    .line 125
    :pswitch_1
    iget v0, p0, Lengine/sprite/bonus/PlatformSprite;->destX:F

    iget-object v1, p0, Lengine/sprite/bonus/PlatformSprite;->speedMove:Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    mul-int/2addr v1, p1

    div-int/lit8 v1, v1, 0x64

    int-to-float v1, v1

    sub-float/2addr v0, v1

    iput v0, p0, Lengine/sprite/bonus/PlatformSprite;->destX:F

    goto :goto_0

    .line 128
    :pswitch_2
    iget v0, p0, Lengine/sprite/bonus/PlatformSprite;->destX:F

    iget-object v1, p0, Lengine/sprite/bonus/PlatformSprite;->speedMove:Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    mul-int/2addr v1, p1

    div-int/lit8 v1, v1, 0x64

    int-to-float v1, v1

    add-float/2addr v0, v1

    iput v0, p0, Lengine/sprite/bonus/PlatformSprite;->destX:F

    goto :goto_0

    .line 134
    :pswitch_3
    iget v0, p0, Lengine/sprite/bonus/PlatformSprite;->destY:F

    iget-object v1, p0, Lengine/sprite/bonus/PlatformSprite;->speedMove:Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    mul-int/2addr v1, p1

    div-int/lit8 v1, v1, 0x64

    int-to-float v1, v1

    sub-float/2addr v0, v1

    iput v0, p0, Lengine/sprite/bonus/PlatformSprite;->destY:F

    goto :goto_1

    .line 137
    :pswitch_4
    iget v0, p0, Lengine/sprite/bonus/PlatformSprite;->destY:F

    iget-object v1, p0, Lengine/sprite/bonus/PlatformSprite;->speedMove:Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    mul-int/2addr v1, p1

    div-int/lit8 v1, v1, 0x64

    int-to-float v1, v1

    add-float/2addr v0, v1

    iput v0, p0, Lengine/sprite/bonus/PlatformSprite;->destY:F

    goto :goto_1

    .line 141
    :cond_2
    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lengine/sprite/bonus/PlatformSprite;->idAnimLight:Ljava/lang/Integer;

    goto :goto_1

    .line 123
    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_2
    .end packed-switch

    .line 132
    :pswitch_data_1
    .packed-switch 0x2
        :pswitch_3
        :pswitch_0
        :pswitch_4
    .end packed-switch
.end method
