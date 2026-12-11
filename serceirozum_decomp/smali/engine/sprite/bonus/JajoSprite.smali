.class public Lengine/sprite/bonus/JajoSprite;
.super Lengine/sprite/bonus/EventColisionSprite;
.source "JajoSprite.java"


# instance fields
.field private actionX:Ljava/lang/Integer;

.field private actionY:Ljava/lang/Integer;

.field private anim:Lengine/sprite/Animation;

.field private no_show:Z

.field private pressed:Z

.field private speedMoveX:I

.field private speedMoveY:I

.field private time:I


# direct methods
.method public constructor <init>(Landroid/content/Context;IFFIILjava/lang/Integer;Ljava/lang/Integer;)V
    .locals 4
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "theid"    # I
    .param p3, "posx"    # F
    .param p4, "posy"    # F
    .param p5, "idVector"    # I
    .param p6, "idSatic"    # I
    .param p7, "actionX"    # Ljava/lang/Integer;
    .param p8, "actionY"    # Ljava/lang/Integer;

    .prologue
    .line 26
    invoke-direct/range {p0 .. p6}, Lengine/sprite/bonus/EventColisionSprite;-><init>(Landroid/content/Context;IFFII)V

    .line 16
    const/high16 v2, 0x41700000    # 15.0f

    sget v3, Lengine/game/logic/GameManager;->speedFactor:F

    mul-float/2addr v2, v3

    float-to-int v2, v2

    iput v2, p0, Lengine/sprite/bonus/JajoSprite;->speedMoveY:I

    const/high16 v2, 0x40e00000    # 7.0f

    sget v3, Lengine/game/logic/GameManager;->speedFactor:F

    mul-float/2addr v2, v3

    float-to-int v2, v2

    iput v2, p0, Lengine/sprite/bonus/JajoSprite;->speedMoveX:I

    .line 17
    const/4 v2, 0x0

    iput-object v2, p0, Lengine/sprite/bonus/JajoSprite;->actionX:Ljava/lang/Integer;

    const/4 v2, 0x0

    iput-object v2, p0, Lengine/sprite/bonus/JajoSprite;->actionY:Ljava/lang/Integer;

    .line 18
    const/4 v2, 0x0

    iput-boolean v2, p0, Lengine/sprite/bonus/JajoSprite;->pressed:Z

    .line 27
    iput-object p7, p0, Lengine/sprite/bonus/JajoSprite;->actionX:Ljava/lang/Integer;

    .line 28
    iput-object p8, p0, Lengine/sprite/bonus/JajoSprite;->actionY:Ljava/lang/Integer;

    .line 29
    invoke-virtual {p0}, Lengine/sprite/bonus/JajoSprite;->initMe()V

    .line 31
    iget v2, p0, Lengine/sprite/bonus/JajoSprite;->width:F

    const/high16 v3, 0x40800000    # 4.0f

    div-float v1, v2, v3

    .line 32
    .local v1, "w":F
    iget v2, p0, Lengine/sprite/bonus/JajoSprite;->height:F

    const/high16 v3, 0x40800000    # 4.0f

    div-float v0, v2, v3

    .line 34
    .local v0, "h":F
    const/4 v2, 0x0

    iput-boolean v2, p0, Lengine/sprite/bonus/JajoSprite;->no_show:Z

    .line 36
    iget v2, p0, Lengine/sprite/bonus/JajoSprite;->width:F

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    const/high16 v3, 0x40000000    # 2.0f

    div-float v3, v1, v3

    sub-float/2addr v2, v3

    iput v2, p0, Lengine/sprite/bonus/JajoSprite;->colisionDestX:F

    .line 37
    iget v2, p0, Lengine/sprite/bonus/JajoSprite;->height:F

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    const/high16 v3, 0x40000000    # 2.0f

    div-float v3, v0, v3

    sub-float/2addr v2, v3

    iput v2, p0, Lengine/sprite/bonus/JajoSprite;->colisionDestY:F

    .line 38
    iget v2, p0, Lengine/sprite/bonus/JajoSprite;->width:F

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    const/high16 v3, 0x40000000    # 2.0f

    div-float v3, v1, v3

    sub-float/2addr v2, v3

    iput v2, p0, Lengine/sprite/bonus/JajoSprite;->colisionDestXSprite:F

    .line 39
    iget v2, p0, Lengine/sprite/bonus/JajoSprite;->height:F

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    const/high16 v3, 0x40000000    # 2.0f

    div-float v3, v0, v3

    sub-float/2addr v2, v3

    iput v2, p0, Lengine/sprite/bonus/JajoSprite;->colisionDestYSprite:F

    .line 41
    invoke-virtual {p0, v1, v0}, Lengine/sprite/bonus/JajoSprite;->setWH(FF)V

    .line 42
    invoke-virtual {p0, v1, v0}, Lengine/sprite/bonus/JajoSprite;->setColisionWH(FF)V

    .line 43
    invoke-virtual {p0, v1, v0}, Lengine/sprite/bonus/JajoSprite;->setColisionWHSprite(FF)V

    .line 45
    invoke-direct {p0}, Lengine/sprite/bonus/JajoSprite;->creatAnim()V

    .line 46
    return-void
.end method

.method private changeXY(I)V
    .locals 2
    .param p1, "elapsedTime"    # I

    .prologue
    .line 122
    iget v0, p0, Lengine/sprite/bonus/JajoSprite;->obx:F

    iget v1, p0, Lengine/sprite/bonus/JajoSprite;->destX:F

    add-float/2addr v0, v1

    iput v0, p0, Lengine/sprite/bonus/JajoSprite;->obx:F

    .line 123
    iget v0, p0, Lengine/sprite/bonus/JajoSprite;->oby:F

    iget v1, p0, Lengine/sprite/bonus/JajoSprite;->destY:F

    add-float/2addr v0, v1

    iput v0, p0, Lengine/sprite/bonus/JajoSprite;->oby:F

    .line 125
    return-void
.end method

.method private creatAnim()V
    .locals 4

    .prologue
    .line 49
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 50
    .local v1, "temp":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    invoke-static {}, Lengine/cache/LoadMapBitmap;->getBitmapsSprite()Ljava/util/ArrayList;

    move-result-object v2

    iget v3, p0, Lengine/sprite/bonus/JajoSprite;->theid:I

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-lt v0, v2, :cond_0

    .line 53
    new-instance v2, Lengine/sprite/Animation;

    const/16 v3, 0x64

    invoke-direct {v2, v1, v3}, Lengine/sprite/Animation;-><init>(Ljava/util/ArrayList;I)V

    iput-object v2, p0, Lengine/sprite/bonus/JajoSprite;->anim:Lengine/sprite/Animation;

    .line 54
    return-void

    .line 51
    :cond_0
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 50
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method


# virtual methods
.method protected actionColisionDown(IIII)V
    .locals 3
    .param p1, "id"    # I
    .param p2, "elapsedTime"    # I
    .param p3, "x"    # I
    .param p4, "y"    # I

    .prologue
    const/4 v2, 0x0

    const/4 v1, 0x0

    .line 170
    sparse-switch p1, :sswitch_data_0

    .line 198
    :cond_0
    :goto_0
    return-void

    .line 172
    :sswitch_0
    iget v0, p0, Lengine/sprite/bonus/JajoSprite;->destY:F

    cmpl-float v0, v0, v1

    if-lez v0, :cond_0

    .line 173
    iput v1, p0, Lengine/sprite/bonus/JajoSprite;->destY:F

    .line 175
    iput-boolean v2, p0, Lengine/sprite/bonus/JajoSprite;->pressed:Z

    goto :goto_0

    .line 180
    :sswitch_1
    iget v0, p0, Lengine/sprite/bonus/JajoSprite;->destY:F

    cmpl-float v0, v0, v1

    if-lez v0, :cond_0

    .line 181
    iput v1, p0, Lengine/sprite/bonus/JajoSprite;->destY:F

    .line 183
    iput-boolean v2, p0, Lengine/sprite/bonus/JajoSprite;->pressed:Z

    goto :goto_0

    .line 188
    :sswitch_2
    iget v0, p0, Lengine/sprite/bonus/JajoSprite;->destY:F

    cmpl-float v0, v0, v1

    if-lez v0, :cond_0

    .line 189
    iput v1, p0, Lengine/sprite/bonus/JajoSprite;->destY:F

    .line 191
    iput-boolean v2, p0, Lengine/sprite/bonus/JajoSprite;->pressed:Z

    goto :goto_0

    .line 170
    nop

    :sswitch_data_0
    .sparse-switch
        0x4 -> :sswitch_0
        0xa -> :sswitch_2
        0x16 -> :sswitch_1
    .end sparse-switch
.end method

.method protected actionColisionUp(IIII)V
    .locals 0
    .param p1, "id"    # I
    .param p2, "elapsedTime"    # I
    .param p3, "x"    # I
    .param p4, "y"    # I

    .prologue
    .line 166
    return-void
.end method

.method protected actionColisonLeft(IIII)V
    .locals 2
    .param p1, "id"    # I
    .param p2, "elapsedTime"    # I
    .param p3, "x"    # I
    .param p4, "y"    # I

    .prologue
    const/4 v1, 0x0

    .line 135
    packed-switch p1, :pswitch_data_0

    .line 146
    :cond_0
    :goto_0
    return-void

    .line 137
    :pswitch_0
    iget v0, p0, Lengine/sprite/bonus/JajoSprite;->destX:F

    cmpg-float v0, v0, v1

    if-gez v0, :cond_0

    .line 138
    iput v1, p0, Lengine/sprite/bonus/JajoSprite;->destX:F

    .line 140
    const/4 v0, 0x0

    iput-boolean v0, p0, Lengine/sprite/bonus/JajoSprite;->pressed:Z

    goto :goto_0

    .line 135
    nop

    :pswitch_data_0
    .packed-switch 0x4
        :pswitch_0
    .end packed-switch
.end method

.method protected actionColisonRight(IIII)V
    .locals 2
    .param p1, "id"    # I
    .param p2, "elapsedTime"    # I
    .param p3, "x"    # I
    .param p4, "y"    # I

    .prologue
    const/4 v1, 0x0

    .line 150
    packed-switch p1, :pswitch_data_0

    .line 161
    :cond_0
    :goto_0
    return-void

    .line 152
    :pswitch_0
    iget v0, p0, Lengine/sprite/bonus/JajoSprite;->destX:F

    cmpl-float v0, v0, v1

    if-lez v0, :cond_0

    .line 153
    iput v1, p0, Lengine/sprite/bonus/JajoSprite;->destX:F

    .line 155
    const/4 v0, 0x0

    iput-boolean v0, p0, Lengine/sprite/bonus/JajoSprite;->pressed:Z

    goto :goto_0

    .line 150
    nop

    :pswitch_data_0
    .packed-switch 0x4
        :pswitch_0
    .end packed-switch
.end method

.method protected drawMe(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V
    .locals 3
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "paint"    # Landroid/graphics/Paint;

    .prologue
    .line 201
    iget-boolean v0, p0, Lengine/sprite/bonus/JajoSprite;->no_show:Z

    if-nez v0, :cond_0

    .line 202
    invoke-static {}, Lengine/cache/LoadMapBitmap;->getBitmapsSprite()Ljava/util/ArrayList;

    move-result-object v0

    iget v1, p0, Lengine/sprite/bonus/JajoSprite;->theid:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    iget v1, p0, Lengine/sprite/bonus/JajoSprite;->idAnim:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    .line 203
    invoke-virtual {p0}, Lengine/sprite/bonus/JajoSprite;->getX()F

    move-result v1

    invoke-virtual {p0}, Lengine/sprite/bonus/JajoSprite;->getY()F

    move-result v2

    .line 201
    invoke-virtual {p1, v0, v1, v2, p2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 205
    :cond_0
    return-void
.end method

.method protected initMe()V
    .locals 1

    .prologue
    .line 59
    const/4 v0, 0x1

    iput-boolean v0, p0, Lengine/sprite/bonus/JajoSprite;->pressed:Z

    .line 60
    const/16 v0, 0x64

    iput v0, p0, Lengine/sprite/bonus/JajoSprite;->life:I

    .line 61
    return-void
.end method

.method public isPress()Z
    .locals 1

    .prologue
    .line 69
    iget-boolean v0, p0, Lengine/sprite/bonus/JajoSprite;->pressed:Z

    return v0
.end method

.method public press()V
    .locals 1

    .prologue
    .line 65
    const/4 v0, 0x0

    iput-boolean v0, p0, Lengine/sprite/bonus/JajoSprite;->pressed:Z

    .line 67
    return-void
.end method

.method protected startColision(I)V
    .locals 0
    .param p1, "elapsedTime"    # I

    .prologue
    .line 130
    return-void
.end method

.method protected updateMe(II)V
    .locals 4
    .param p1, "elapsedTime"    # I
    .param p2, "id"    # I

    .prologue
    const/4 v3, 0x1

    const/4 v0, 0x0

    .line 78
    iput v0, p0, Lengine/sprite/bonus/JajoSprite;->destX:F

    .line 79
    iput v0, p0, Lengine/sprite/bonus/JajoSprite;->destY:F

    .line 80
    iget-boolean v0, p0, Lengine/sprite/bonus/JajoSprite;->pressed:Z

    if-eqz v0, :cond_3

    .line 81
    iget-object v0, p0, Lengine/sprite/bonus/JajoSprite;->actionX:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    packed-switch v0, :pswitch_data_0

    .line 90
    :goto_0
    iget-object v0, p0, Lengine/sprite/bonus/JajoSprite;->actionY:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    packed-switch v0, :pswitch_data_1

    .line 99
    :goto_1
    invoke-virtual {p0, p1}, Lengine/sprite/bonus/JajoSprite;->colisionOnMask(I)V

    .line 101
    invoke-direct {p0, p1}, Lengine/sprite/bonus/JajoSprite;->changeXY(I)V

    .line 115
    :cond_0
    :goto_2
    iget v0, p0, Lengine/sprite/bonus/JajoSprite;->oldObY:F

    float-to-int v0, v0

    iget v1, p0, Lengine/sprite/bonus/JajoSprite;->oby:F

    float-to-int v1, v1

    if-eq v0, v1, :cond_1

    iget v0, p0, Lengine/sprite/bonus/JajoSprite;->oby:F

    iput v0, p0, Lengine/sprite/bonus/JajoSprite;->oldObY:F

    .line 116
    :cond_1
    iget v0, p0, Lengine/sprite/bonus/JajoSprite;->oldObX:F

    float-to-int v0, v0

    iget v1, p0, Lengine/sprite/bonus/JajoSprite;->obx:F

    float-to-int v1, v1

    if-eq v0, v1, :cond_2

    iget v0, p0, Lengine/sprite/bonus/JajoSprite;->obx:F

    iput v0, p0, Lengine/sprite/bonus/JajoSprite;->oldObX:F

    .line 118
    :cond_2
    return-void

    .line 83
    :pswitch_0
    iget v0, p0, Lengine/sprite/bonus/JajoSprite;->destX:F

    iget v1, p0, Lengine/sprite/bonus/JajoSprite;->speedMoveX:I

    mul-int/2addr v1, p1

    div-int/lit8 v1, v1, 0x64

    int-to-float v1, v1

    sub-float/2addr v0, v1

    iput v0, p0, Lengine/sprite/bonus/JajoSprite;->destX:F

    goto :goto_0

    .line 86
    :pswitch_1
    iget v0, p0, Lengine/sprite/bonus/JajoSprite;->destX:F

    iget v1, p0, Lengine/sprite/bonus/JajoSprite;->speedMoveX:I

    mul-int/2addr v1, p1

    div-int/lit8 v1, v1, 0x64

    int-to-float v1, v1

    add-float/2addr v0, v1

    iput v0, p0, Lengine/sprite/bonus/JajoSprite;->destX:F

    goto :goto_0

    .line 92
    :pswitch_2
    iget v0, p0, Lengine/sprite/bonus/JajoSprite;->destY:F

    iget v1, p0, Lengine/sprite/bonus/JajoSprite;->speedMoveY:I

    mul-int/2addr v1, p1

    div-int/lit8 v1, v1, 0x64

    int-to-float v1, v1

    sub-float/2addr v0, v1

    iput v0, p0, Lengine/sprite/bonus/JajoSprite;->destY:F

    goto :goto_1

    .line 95
    :pswitch_3
    iget v0, p0, Lengine/sprite/bonus/JajoSprite;->destY:F

    iget v1, p0, Lengine/sprite/bonus/JajoSprite;->speedMoveY:I

    mul-int/2addr v1, p1

    div-int/lit8 v1, v1, 0x64

    int-to-float v1, v1

    add-float/2addr v0, v1

    iput v0, p0, Lengine/sprite/bonus/JajoSprite;->destY:F

    goto :goto_1

    .line 103
    :cond_3
    iget-object v0, p0, Lengine/sprite/bonus/JajoSprite;->anim:Lengine/sprite/Animation;

    invoke-virtual {v0, p1, v3}, Lengine/sprite/Animation;->getNextId(IZ)I

    move-result v0

    iput v0, p0, Lengine/sprite/bonus/JajoSprite;->idAnim:I

    .line 104
    iget v0, p0, Lengine/sprite/bonus/JajoSprite;->idAnim:I

    iget-object v1, p0, Lengine/sprite/bonus/JajoSprite;->anim:Lengine/sprite/Animation;

    iget-object v2, p0, Lengine/sprite/bonus/JajoSprite;->anim:Lengine/sprite/Animation;

    invoke-virtual {v2}, Lengine/sprite/Animation;->getArraAnim()Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    invoke-virtual {v1, v2}, Lengine/sprite/Animation;->getFrame(I)I

    move-result v1

    if-ne v0, v1, :cond_4

    .line 105
    iput-boolean v3, p0, Lengine/sprite/bonus/JajoSprite;->no_show:Z

    .line 107
    :cond_4
    iget v0, p0, Lengine/sprite/bonus/JajoSprite;->time:I

    add-int/2addr v0, p1

    iput v0, p0, Lengine/sprite/bonus/JajoSprite;->time:I

    .line 108
    iget v0, p0, Lengine/sprite/bonus/JajoSprite;->time:I

    const/16 v1, 0x5dc

    if-le v0, v1, :cond_0

    .line 110
    const/16 v0, -0x64

    invoke-virtual {p0, v0}, Lengine/sprite/bonus/JajoSprite;->changeLife(I)V

    goto :goto_2

    .line 81
    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_1
    .end packed-switch

    .line 90
    :pswitch_data_1
    .packed-switch 0x3
        :pswitch_3
        :pswitch_2
    .end packed-switch
.end method
