.class public Lengine/sprite/bonus/WykalaczkaSprite;
.super Lengine/sprite/SpriteColision;
.source "WykalaczkaSprite.java"


# instance fields
.field private actionX:Ljava/lang/Integer;

.field private actionY:Ljava/lang/Integer;

.field private idXstart:Ljava/lang/Integer;

.field private idYstart:Ljava/lang/Integer;

.field private speedMoveX:I

.field private speedMoveY:I

.field private zgon:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;IFFIILjava/lang/Integer;Ljava/lang/Integer;II)V
    .locals 3
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "theid"    # I
    .param p3, "posx"    # F
    .param p4, "posy"    # F
    .param p5, "idVector"    # I
    .param p6, "idSatic"    # I
    .param p7, "actionX"    # Ljava/lang/Integer;
    .param p8, "actionY"    # Ljava/lang/Integer;
    .param p9, "idXstart"    # I
    .param p10, "idYstart"    # I

    .prologue
    const/4 v2, 0x0

    const/high16 v1, 0x41a00000    # 20.0f

    .line 23
    invoke-direct/range {p0 .. p6}, Lengine/sprite/SpriteColision;-><init>(Landroid/content/Context;IFFII)V

    .line 14
    sget v0, Lengine/game/logic/GameManager;->speedFactor:F

    mul-float/2addr v0, v1

    float-to-int v0, v0

    iput v0, p0, Lengine/sprite/bonus/WykalaczkaSprite;->speedMoveY:I

    sget v0, Lengine/game/logic/GameManager;->speedFactor:F

    mul-float/2addr v0, v1

    float-to-int v0, v0

    iput v0, p0, Lengine/sprite/bonus/WykalaczkaSprite;->speedMoveX:I

    .line 15
    iput-object v2, p0, Lengine/sprite/bonus/WykalaczkaSprite;->actionX:Ljava/lang/Integer;

    iput-object v2, p0, Lengine/sprite/bonus/WykalaczkaSprite;->actionY:Ljava/lang/Integer;

    .line 17
    const/4 v0, 0x0

    iput-boolean v0, p0, Lengine/sprite/bonus/WykalaczkaSprite;->zgon:Z

    .line 24
    invoke-static {p9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lengine/sprite/bonus/WykalaczkaSprite;->idXstart:Ljava/lang/Integer;

    .line 25
    invoke-static {p10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lengine/sprite/bonus/WykalaczkaSprite;->idYstart:Ljava/lang/Integer;

    .line 26
    iput-object p7, p0, Lengine/sprite/bonus/WykalaczkaSprite;->actionX:Ljava/lang/Integer;

    .line 27
    iput-object p8, p0, Lengine/sprite/bonus/WykalaczkaSprite;->actionY:Ljava/lang/Integer;

    .line 28
    const/16 v0, 0x64

    iput v0, p0, Lengine/sprite/bonus/WykalaczkaSprite;->life:I

    .line 29
    invoke-virtual {p0}, Lengine/sprite/bonus/WykalaczkaSprite;->initMe()V

    .line 31
    return-void
.end method

.method private changeXY(I)V
    .locals 2
    .param p1, "elapsedTime"    # I

    .prologue
    .line 91
    iget v0, p0, Lengine/sprite/bonus/WykalaczkaSprite;->obx:F

    iget v1, p0, Lengine/sprite/bonus/WykalaczkaSprite;->destX:F

    add-float/2addr v0, v1

    iput v0, p0, Lengine/sprite/bonus/WykalaczkaSprite;->obx:F

    .line 92
    iget v0, p0, Lengine/sprite/bonus/WykalaczkaSprite;->oby:F

    iget v1, p0, Lengine/sprite/bonus/WykalaczkaSprite;->destY:F

    add-float/2addr v0, v1

    iput v0, p0, Lengine/sprite/bonus/WykalaczkaSprite;->oby:F

    .line 94
    return-void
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

    .line 146
    packed-switch p1, :pswitch_data_0

    .line 157
    :cond_0
    :goto_0
    return-void

    .line 148
    :pswitch_0
    iget v0, p0, Lengine/sprite/bonus/WykalaczkaSprite;->destY:F

    cmpl-float v0, v0, v1

    if-lez v0, :cond_0

    iget-object v0, p0, Lengine/sprite/bonus/WykalaczkaSprite;->idXstart:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-ne p3, v0, :cond_1

    iget-object v0, p0, Lengine/sprite/bonus/WykalaczkaSprite;->idYstart:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-eq p4, v0, :cond_0

    .line 149
    :cond_1
    iput v1, p0, Lengine/sprite/bonus/WykalaczkaSprite;->destY:F

    .line 150
    const/16 v0, -0x64

    invoke-virtual {p0, v0}, Lengine/sprite/bonus/WykalaczkaSprite;->changeLife(I)V

    goto :goto_0

    .line 146
    nop

    :pswitch_data_0
    .packed-switch 0x4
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

    .line 132
    packed-switch p1, :pswitch_data_0

    .line 142
    :cond_0
    :goto_0
    return-void

    .line 134
    :pswitch_0
    iget v0, p0, Lengine/sprite/bonus/WykalaczkaSprite;->destY:F

    cmpg-float v0, v0, v1

    if-gez v0, :cond_0

    iget-object v0, p0, Lengine/sprite/bonus/WykalaczkaSprite;->idXstart:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-ne p3, v0, :cond_1

    iget-object v0, p0, Lengine/sprite/bonus/WykalaczkaSprite;->idYstart:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-eq p4, v0, :cond_0

    .line 135
    :cond_1
    iput v1, p0, Lengine/sprite/bonus/WykalaczkaSprite;->destY:F

    .line 136
    const/16 v0, -0x64

    invoke-virtual {p0, v0}, Lengine/sprite/bonus/WykalaczkaSprite;->changeLife(I)V

    goto :goto_0

    .line 132
    nop

    :pswitch_data_0
    .packed-switch 0x4
        :pswitch_0
    .end packed-switch
.end method

.method protected actionColisonLeft(IIII)V
    .locals 2
    .param p1, "id"    # I
    .param p2, "elapsedTime"    # I
    .param p3, "x"    # I
    .param p4, "y"    # I

    .prologue
    const/4 v1, 0x0

    .line 103
    packed-switch p1, :pswitch_data_0

    .line 112
    :cond_0
    :goto_0
    return-void

    .line 105
    :pswitch_0
    iget v0, p0, Lengine/sprite/bonus/WykalaczkaSprite;->destX:F

    cmpg-float v0, v0, v1

    if-gez v0, :cond_0

    iget-object v0, p0, Lengine/sprite/bonus/WykalaczkaSprite;->idXstart:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-ne p3, v0, :cond_1

    iget-object v0, p0, Lengine/sprite/bonus/WykalaczkaSprite;->idYstart:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-eq p4, v0, :cond_0

    .line 106
    :cond_1
    iput v1, p0, Lengine/sprite/bonus/WykalaczkaSprite;->destX:F

    .line 107
    const/16 v0, -0x64

    invoke-virtual {p0, v0}, Lengine/sprite/bonus/WykalaczkaSprite;->changeLife(I)V

    goto :goto_0

    .line 103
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

    .line 116
    packed-switch p1, :pswitch_data_0

    .line 125
    :cond_0
    :goto_0
    return-void

    .line 118
    :pswitch_0
    iget v0, p0, Lengine/sprite/bonus/WykalaczkaSprite;->destX:F

    cmpl-float v0, v0, v1

    if-lez v0, :cond_0

    iget-object v0, p0, Lengine/sprite/bonus/WykalaczkaSprite;->idXstart:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-ne p3, v0, :cond_1

    iget-object v0, p0, Lengine/sprite/bonus/WykalaczkaSprite;->idYstart:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-eq p4, v0, :cond_0

    .line 119
    :cond_1
    iput v1, p0, Lengine/sprite/bonus/WykalaczkaSprite;->destX:F

    .line 120
    const/16 v0, -0x64

    invoke-virtual {p0, v0}, Lengine/sprite/bonus/WykalaczkaSprite;->changeLife(I)V

    goto :goto_0

    .line 116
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
    .line 160
    .line 161
    invoke-static {}, Lengine/cache/LoadMapBitmap;->getBitmapsSprite()Ljava/util/ArrayList;

    move-result-object v0

    iget v1, p0, Lengine/sprite/bonus/WykalaczkaSprite;->theid:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    iget v1, p0, Lengine/sprite/bonus/WykalaczkaSprite;->idAnim:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    .line 162
    invoke-virtual {p0}, Lengine/sprite/bonus/WykalaczkaSprite;->getX()F

    move-result v1

    invoke-virtual {p0}, Lengine/sprite/bonus/WykalaczkaSprite;->getY()F

    move-result v2

    .line 160
    invoke-virtual {p1, v0, v1, v2, p2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 164
    return-void
.end method

.method public getZgon()Z
    .locals 1

    .prologue
    .line 45
    iget-boolean v0, p0, Lengine/sprite/bonus/WykalaczkaSprite;->zgon:Z

    return v0
.end method

.method protected initMe()V
    .locals 0

    .prologue
    .line 51
    return-void
.end method

.method public setZgon()V
    .locals 1

    .prologue
    .line 41
    const/4 v0, 0x1

    iput-boolean v0, p0, Lengine/sprite/bonus/WykalaczkaSprite;->zgon:Z

    .line 42
    return-void
.end method

.method protected startColision(I)V
    .locals 0
    .param p1, "elapsedTime"    # I

    .prologue
    .line 99
    return-void
.end method

.method protected updateMe(II)V
    .locals 2
    .param p1, "elapsedTime"    # I
    .param p2, "id"    # I

    .prologue
    const/4 v1, 0x0

    .line 58
    iget-boolean v0, p0, Lengine/sprite/bonus/WykalaczkaSprite;->zgon:Z

    if-eqz v0, :cond_0

    const/16 v0, -0x64

    invoke-virtual {p0, v0}, Lengine/sprite/bonus/WykalaczkaSprite;->changeLife(I)V

    .line 59
    :cond_0
    iput v1, p0, Lengine/sprite/bonus/WykalaczkaSprite;->destX:F

    .line 60
    iput v1, p0, Lengine/sprite/bonus/WykalaczkaSprite;->destY:F

    .line 62
    iget-object v0, p0, Lengine/sprite/bonus/WykalaczkaSprite;->actionX:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    packed-switch v0, :pswitch_data_0

    .line 71
    :goto_0
    iget-object v0, p0, Lengine/sprite/bonus/WykalaczkaSprite;->actionY:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    packed-switch v0, :pswitch_data_1

    .line 80
    :goto_1
    invoke-virtual {p0, p1}, Lengine/sprite/bonus/WykalaczkaSprite;->colisionOnMask(I)V

    .line 82
    invoke-direct {p0, p1}, Lengine/sprite/bonus/WykalaczkaSprite;->changeXY(I)V

    .line 84
    iget v0, p0, Lengine/sprite/bonus/WykalaczkaSprite;->oldObY:F

    float-to-int v0, v0

    iget v1, p0, Lengine/sprite/bonus/WykalaczkaSprite;->oby:F

    float-to-int v1, v1

    if-eq v0, v1, :cond_1

    iget v0, p0, Lengine/sprite/bonus/WykalaczkaSprite;->oby:F

    iput v0, p0, Lengine/sprite/bonus/WykalaczkaSprite;->oldObY:F

    .line 85
    :cond_1
    iget v0, p0, Lengine/sprite/bonus/WykalaczkaSprite;->oldObX:F

    float-to-int v0, v0

    iget v1, p0, Lengine/sprite/bonus/WykalaczkaSprite;->obx:F

    float-to-int v1, v1

    if-eq v0, v1, :cond_2

    iget v0, p0, Lengine/sprite/bonus/WykalaczkaSprite;->obx:F

    iput v0, p0, Lengine/sprite/bonus/WykalaczkaSprite;->oldObX:F

    .line 87
    :cond_2
    return-void

    .line 64
    :pswitch_0
    iget v0, p0, Lengine/sprite/bonus/WykalaczkaSprite;->destX:F

    iget v1, p0, Lengine/sprite/bonus/WykalaczkaSprite;->speedMoveX:I

    mul-int/2addr v1, p1

    div-int/lit8 v1, v1, 0x64

    int-to-float v1, v1

    sub-float/2addr v0, v1

    iput v0, p0, Lengine/sprite/bonus/WykalaczkaSprite;->destX:F

    goto :goto_0

    .line 67
    :pswitch_1
    iget v0, p0, Lengine/sprite/bonus/WykalaczkaSprite;->destX:F

    iget v1, p0, Lengine/sprite/bonus/WykalaczkaSprite;->speedMoveX:I

    mul-int/2addr v1, p1

    div-int/lit8 v1, v1, 0x64

    int-to-float v1, v1

    add-float/2addr v0, v1

    iput v0, p0, Lengine/sprite/bonus/WykalaczkaSprite;->destX:F

    goto :goto_0

    .line 73
    :pswitch_2
    iget v0, p0, Lengine/sprite/bonus/WykalaczkaSprite;->destY:F

    iget v1, p0, Lengine/sprite/bonus/WykalaczkaSprite;->speedMoveY:I

    mul-int/2addr v1, p1

    div-int/lit8 v1, v1, 0x64

    int-to-float v1, v1

    sub-float/2addr v0, v1

    iput v0, p0, Lengine/sprite/bonus/WykalaczkaSprite;->destY:F

    goto :goto_1

    .line 76
    :pswitch_3
    iget v0, p0, Lengine/sprite/bonus/WykalaczkaSprite;->destY:F

    iget v1, p0, Lengine/sprite/bonus/WykalaczkaSprite;->speedMoveY:I

    mul-int/2addr v1, p1

    div-int/lit8 v1, v1, 0x64

    int-to-float v1, v1

    add-float/2addr v0, v1

    iput v0, p0, Lengine/sprite/bonus/WykalaczkaSprite;->destY:F

    goto :goto_1

    .line 62
    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_1
    .end packed-switch

    .line 71
    :pswitch_data_1
    .packed-switch 0x3
        :pswitch_3
        :pswitch_2
    .end packed-switch
.end method
