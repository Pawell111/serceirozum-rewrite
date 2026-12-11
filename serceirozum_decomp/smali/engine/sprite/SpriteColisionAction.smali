.class public abstract Lengine/sprite/SpriteColisionAction;
.super Lengine/sprite/SpriteColision;
.source "SpriteColisionAction.java"


# instance fields
.field protected OnFloor:Z

.field protected a:F

.field protected amortyzation:Z

.field protected blockTouch:Z

.field protected blockTouchJajko:Z

.field protected catcher:Z

.field protected changeY:Z

.field protected clickedUp:Z

.field protected colisionOnCeiling:Z

.field protected colisionOnCzainik:Z

.field protected colisionOnFloor:Z

.field protected colisionOnPlatform:Z

.field protected colisionOnRobot:Z

.field protected colsionPlatform:Lengine/sprite/Sprite;

.field protected dystansJump:I

.field protected ff:F

.field protected g:F

.field protected gw:F

.field protected iscCatch:Z

.field protected jump:F

.field protected jumpMn:F

.field protected jumpPower:Z

.field protected jumpSprite:Lengine/sprite/Sprite;

.field protected laderNow:Z

.field protected laderNowDown:Z

.field protected move_speed:I

.field protected no_x:Z

.field protected no_xdw:Z

.field protected no_xup:Z

.field protected nojump:Z

.field protected nurkowanie:Z

.field protected obYJ:F

.field protected plywa:Z

.field protected plywag:Z

.field protected pushBox:Z

.field protected set:Z

.field protected skillJump:Z

.field protected skillLader:Z

.field protected skillLaderDown:Z

.field protected slope:Z

.field protected slopeStart:Z

.field protected standLeft:Z

.field protected standRight:Z

.field protected startJump:Z

.field protected startJumping:Z

.field private startSpada:Z

.field private time:I

.field protected touchXdown:Ljava/lang/Integer;

.field protected touchYdown:Ljava/lang/Integer;


# direct methods
.method public constructor <init>(Landroid/content/Context;IFFII)V
    .locals 5
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "theid"    # I
    .param p3, "posx"    # F
    .param p4, "posy"    # F
    .param p5, "idInVector"    # I
    .param p6, "idStatic"    # I

    .prologue
    const/4 v4, 0x1

    const/high16 v0, 0x41c80000    # 25.0f

    const/4 v3, 0x0

    const/4 v2, 0x0

    const/4 v1, 0x0

    .line 41
    invoke-direct/range {p0 .. p6}, Lengine/sprite/SpriteColision;-><init>(Landroid/content/Context;IFFII)V

    .line 9
    iput v0, p0, Lengine/sprite/SpriteColisionAction;->g:F

    iput v0, p0, Lengine/sprite/SpriteColisionAction;->a:F

    const/high16 v0, 0x40e00000    # 7.0f

    iput v0, p0, Lengine/sprite/SpriteColisionAction;->gw:F

    .line 10
    iput v1, p0, Lengine/sprite/SpriteColisionAction;->dystansJump:I

    iput v1, p0, Lengine/sprite/SpriteColisionAction;->move_speed:I

    .line 11
    iput-object v2, p0, Lengine/sprite/SpriteColisionAction;->colsionPlatform:Lengine/sprite/Sprite;

    .line 12
    iput-object v2, p0, Lengine/sprite/SpriteColisionAction;->touchXdown:Ljava/lang/Integer;

    iput-object v2, p0, Lengine/sprite/SpriteColisionAction;->touchYdown:Ljava/lang/Integer;

    .line 14
    iput-object v2, p0, Lengine/sprite/SpriteColisionAction;->jumpSprite:Lengine/sprite/Sprite;

    .line 16
    iput-boolean v1, p0, Lengine/sprite/SpriteColisionAction;->skillLader:Z

    iput-boolean v1, p0, Lengine/sprite/SpriteColisionAction;->laderNow:Z

    .line 17
    iput-boolean v1, p0, Lengine/sprite/SpriteColisionAction;->skillLaderDown:Z

    iput-boolean v1, p0, Lengine/sprite/SpriteColisionAction;->colisionOnFloor:Z

    .line 18
    iput-boolean v1, p0, Lengine/sprite/SpriteColisionAction;->colisionOnCeiling:Z

    iput-boolean v1, p0, Lengine/sprite/SpriteColisionAction;->skillJump:Z

    iput-boolean v1, p0, Lengine/sprite/SpriteColisionAction;->slope:Z

    .line 19
    iput-boolean v1, p0, Lengine/sprite/SpriteColisionAction;->slopeStart:Z

    iput-boolean v4, p0, Lengine/sprite/SpriteColisionAction;->standRight:Z

    iput-boolean v1, p0, Lengine/sprite/SpriteColisionAction;->catcher:Z

    iput-boolean v1, p0, Lengine/sprite/SpriteColisionAction;->standLeft:Z

    iput-boolean v1, p0, Lengine/sprite/SpriteColisionAction;->clickedUp:Z

    iput-boolean v1, p0, Lengine/sprite/SpriteColisionAction;->colisionOnCzainik:Z

    iput-boolean v1, p0, Lengine/sprite/SpriteColisionAction;->colisionOnPlatform:Z

    iput-boolean v1, p0, Lengine/sprite/SpriteColisionAction;->colisionOnRobot:Z

    iput-boolean v1, p0, Lengine/sprite/SpriteColisionAction;->changeY:Z

    iput-boolean v1, p0, Lengine/sprite/SpriteColisionAction;->plywa:Z

    iput-boolean v1, p0, Lengine/sprite/SpriteColisionAction;->plywag:Z

    iput-boolean v1, p0, Lengine/sprite/SpriteColisionAction;->nurkowanie:Z

    iput-boolean v1, p0, Lengine/sprite/SpriteColisionAction;->iscCatch:Z

    iput-boolean v1, p0, Lengine/sprite/SpriteColisionAction;->amortyzation:Z

    iput-boolean v1, p0, Lengine/sprite/SpriteColisionAction;->jumpPower:Z

    iput-boolean v1, p0, Lengine/sprite/SpriteColisionAction;->laderNowDown:Z

    iput-boolean v1, p0, Lengine/sprite/SpriteColisionAction;->set:Z

    iput-boolean v1, p0, Lengine/sprite/SpriteColisionAction;->pushBox:Z

    .line 21
    iput v3, p0, Lengine/sprite/SpriteColisionAction;->jump:F

    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lengine/sprite/SpriteColisionAction;->jumpMn:F

    .line 23
    const v0, 0x3fe66666    # 1.8f

    iput v0, p0, Lengine/sprite/SpriteColisionAction;->ff:F

    iput v3, p0, Lengine/sprite/SpriteColisionAction;->obYJ:F

    .line 30
    iput-boolean v1, p0, Lengine/sprite/SpriteColisionAction;->blockTouch:Z

    iput-boolean v1, p0, Lengine/sprite/SpriteColisionAction;->blockTouchJajko:Z

    .line 31
    iput-boolean v4, p0, Lengine/sprite/SpriteColisionAction;->startSpada:Z

    .line 42
    return-void
.end method

.method private setnextObX(I)V
    .locals 4
    .param p1, "elapsedTime"    # I

    .prologue
    const/4 v3, 0x0

    const/4 v2, 0x1

    .line 237
    iget v0, p0, Lengine/sprite/SpriteColisionAction;->obx:F

    iget v1, p0, Lengine/sprite/SpriteColisionAction;->destX:F

    add-float/2addr v0, v1

    iput v0, p0, Lengine/sprite/SpriteColisionAction;->obx:F

    .line 239
    iget v0, p0, Lengine/sprite/SpriteColisionAction;->destY:F

    cmpl-float v0, v0, v3

    if-lez v0, :cond_4

    .line 240
    iget-boolean v0, p0, Lengine/sprite/SpriteColisionAction;->colisionOnFloor:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lengine/sprite/SpriteColisionAction;->skillLaderDown:Z

    if-eqz v0, :cond_1

    .line 241
    :cond_0
    iput-boolean v2, p0, Lengine/sprite/SpriteColisionAction;->changeY:Z

    .line 249
    :cond_1
    :goto_0
    iget-boolean v0, p0, Lengine/sprite/SpriteColisionAction;->colisionOnPlatform:Z

    if-eqz v0, :cond_2

    iput-boolean v2, p0, Lengine/sprite/SpriteColisionAction;->changeY:Z

    .line 250
    :cond_2
    iget-boolean v0, p0, Lengine/sprite/SpriteColisionAction;->changeY:Z

    if-eqz v0, :cond_3

    invoke-virtual {p0, p1}, Lengine/sprite/SpriteColisionAction;->changeY(I)V

    .line 252
    :cond_3
    return-void

    .line 243
    :cond_4
    iget v0, p0, Lengine/sprite/SpriteColisionAction;->destY:F

    cmpg-float v0, v0, v3

    if-gez v0, :cond_1

    .line 244
    iget-boolean v0, p0, Lengine/sprite/SpriteColisionAction;->colisionOnCeiling:Z

    if-eqz v0, :cond_5

    iget-boolean v0, p0, Lengine/sprite/SpriteColisionAction;->skillLader:Z

    if-eqz v0, :cond_1

    .line 245
    :cond_5
    iput-boolean v2, p0, Lengine/sprite/SpriteColisionAction;->changeY:Z

    goto :goto_0
.end method


# virtual methods
.method protected actionDown(I)V
    .locals 0
    .param p1, "elapsedTime"    # I

    .prologue
    .line 266
    return-void
.end method

.method protected actionEnter(I)V
    .locals 0
    .param p1, "elapsedTime"    # I

    .prologue
    .line 268
    return-void
.end method

.method protected actionFire(I)V
    .locals 0
    .param p1, "elapsedTime"    # I

    .prologue
    .line 269
    return-void
.end method

.method protected actionLeft(I)V
    .locals 0
    .param p1, "elapsedTime"    # I

    .prologue
    .line 263
    return-void
.end method

.method protected actionNone(I)V
    .locals 0
    .param p1, "elapsedTime"    # I

    .prologue
    .line 267
    return-void
.end method

.method protected actionRight(I)V
    .locals 0
    .param p1, "elapsedTime"    # I

    .prologue
    .line 264
    return-void
.end method

.method protected actionUp(I)V
    .locals 0
    .param p1, "elapsedTime"    # I

    .prologue
    .line 265
    return-void
.end method

.method protected changeY(I)V
    .locals 2
    .param p1, "elapsedTime"    # I

    .prologue
    .line 256
    iget v0, p0, Lengine/sprite/SpriteColisionAction;->oby:F

    iget v1, p0, Lengine/sprite/SpriteColisionAction;->destY:F

    add-float/2addr v0, v1

    iput v0, p0, Lengine/sprite/SpriteColisionAction;->oby:F

    .line 258
    sget v0, Lengine/map/TiledMap;->actualIdPlayer:I

    iget v1, p0, Lengine/sprite/SpriteColisionAction;->theid:I

    if-ne v0, v1, :cond_0

    sget v0, Lengine/map/TiledMap;->pyM:F

    iget v1, p0, Lengine/sprite/SpriteColisionAction;->destY:F

    add-float/2addr v0, v1

    sput v0, Lengine/map/TiledMap;->pyM:F

    .line 261
    :cond_0
    return-void
.end method

.method protected colisionOnCanvasAndMoveMap(II)V
    .locals 1
    .param p1, "elapsedTime"    # I
    .param p2, "id"    # I

    .prologue
    .line 231
    const/4 v0, 0x0

    iput-boolean v0, p0, Lengine/sprite/SpriteColisionAction;->changeY:Z

    .line 233
    invoke-direct {p0, p1}, Lengine/sprite/SpriteColisionAction;->setnextObX(I)V

    .line 234
    return-void
.end method

.method protected gravitation(II)V
    .locals 5
    .param p1, "elapsedTime"    # I
    .param p2, "id"    # I

    .prologue
    const/high16 v4, 0x42c80000    # 100.0f

    const/4 v2, 0x1

    const/4 v1, 0x0

    .line 126
    iget v0, p0, Lengine/sprite/SpriteColisionAction;->life:I

    if-lez v0, :cond_8

    .line 127
    iget-boolean v0, p0, Lengine/sprite/SpriteColisionAction;->skillLader:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lengine/sprite/SpriteColisionAction;->skillLaderDown:Z

    if-eqz v0, :cond_3

    :cond_0
    iget-boolean v0, p0, Lengine/sprite/SpriteColisionAction;->startJumping:Z

    if-nez v0, :cond_3

    move v0, v1

    .line 128
    :goto_0
    iget-boolean v3, p0, Lengine/sprite/SpriteColisionAction;->colisionOnPlatform:Z

    if-eqz v3, :cond_4

    move v3, v1

    .line 127
    :goto_1
    and-int/2addr v3, v0

    .line 128
    iget-boolean v0, p0, Lengine/sprite/SpriteColisionAction;->colisionOnFloor:Z

    if-eqz v0, :cond_5

    move v0, v1

    :goto_2
    and-int/2addr v0, v3

    if-eqz v0, :cond_7

    .line 129
    iget-boolean v0, p0, Lengine/sprite/SpriteColisionAction;->plywag:Z

    if-nez v0, :cond_7

    iget-boolean v0, p0, Lengine/sprite/SpriteColisionAction;->iscCatch:Z

    if-nez v0, :cond_7

    .line 131
    iget-boolean v0, p0, Lengine/sprite/SpriteColisionAction;->startSpada:Z

    if-eqz v0, :cond_1

    .line 132
    iget v0, p0, Lengine/sprite/SpriteColisionAction;->oby:F

    iget v2, p0, Lengine/sprite/SpriteColisionAction;->destY:F

    add-float/2addr v0, v2

    iput v0, p0, Lengine/sprite/SpriteColisionAction;->obYJ:F

    .line 133
    iput-boolean v1, p0, Lengine/sprite/SpriteColisionAction;->startSpada:Z

    .line 136
    :cond_1
    iput-boolean v1, p0, Lengine/sprite/SpriteColisionAction;->OnFloor:Z

    .line 137
    iget-boolean v0, p0, Lengine/sprite/SpriteColisionAction;->plywa:Z

    if-nez v0, :cond_2

    iget-boolean v0, p0, Lengine/sprite/SpriteColisionAction;->nurkowanie:Z

    if-eqz v0, :cond_6

    .line 138
    :cond_2
    const v0, 0x3ecccccd    # 0.4f

    iput v0, p0, Lengine/sprite/SpriteColisionAction;->ff:F

    .line 139
    iget v0, p0, Lengine/sprite/SpriteColisionAction;->gw:F

    iput v0, p0, Lengine/sprite/SpriteColisionAction;->a:F

    .line 143
    :goto_3
    iput-boolean v1, p0, Lengine/sprite/SpriteColisionAction;->laderNow:Z

    .line 144
    iput-boolean v1, p0, Lengine/sprite/SpriteColisionAction;->laderNowDown:Z

    .line 147
    iget v0, p0, Lengine/sprite/SpriteColisionAction;->destY:F

    iget v1, p0, Lengine/sprite/SpriteColisionAction;->a:F

    iget v2, p0, Lengine/sprite/SpriteColisionAction;->ff:F

    int-to-float v3, p1

    mul-float/2addr v2, v3

    div-float/2addr v2, v4

    add-float/2addr v1, v2

    iput v1, p0, Lengine/sprite/SpriteColisionAction;->a:F

    int-to-float v2, p1

    mul-float/2addr v1, v2

    div-float/2addr v1, v4

    add-float/2addr v0, v1

    iput v0, p0, Lengine/sprite/SpriteColisionAction;->destY:F

    .line 165
    :goto_4
    return-void

    :cond_3
    move v0, v2

    .line 127
    goto :goto_0

    :cond_4
    move v3, v2

    .line 128
    goto :goto_1

    :cond_5
    move v0, v2

    goto :goto_2

    .line 141
    :cond_6
    const v0, 0x3fe66666    # 1.8f

    iput v0, p0, Lengine/sprite/SpriteColisionAction;->ff:F

    goto :goto_3

    .line 154
    :cond_7
    iget v0, p0, Lengine/sprite/SpriteColisionAction;->g:F

    iput v0, p0, Lengine/sprite/SpriteColisionAction;->a:F

    .line 155
    iput-boolean v2, p0, Lengine/sprite/SpriteColisionAction;->OnFloor:Z

    .line 156
    invoke-virtual {p0}, Lengine/sprite/SpriteColisionAction;->gravitationalDeath()V

    .line 157
    const/4 v0, 0x0

    iput v0, p0, Lengine/sprite/SpriteColisionAction;->sumaSpadania:F

    .line 158
    iput-boolean v2, p0, Lengine/sprite/SpriteColisionAction;->startSpada:Z

    goto :goto_4

    .line 162
    :cond_8
    iget v0, p0, Lengine/sprite/SpriteColisionAction;->destY:F

    iget v1, p0, Lengine/sprite/SpriteColisionAction;->a:F

    const/high16 v2, 0x40000000    # 2.0f

    int-to-float v3, p1

    mul-float/2addr v2, v3

    div-float/2addr v2, v4

    add-float/2addr v1, v2

    iput v1, p0, Lengine/sprite/SpriteColisionAction;->a:F

    int-to-float v2, p1

    mul-float/2addr v1, v2

    div-float/2addr v1, v4

    add-float/2addr v0, v1

    iput v0, p0, Lengine/sprite/SpriteColisionAction;->destY:F

    goto :goto_4
.end method

.method protected gravitationalDeath()V
    .locals 0

    .prologue
    .line 169
    return-void
.end method

.method public isCatch()Z
    .locals 1

    .prologue
    .line 273
    iget-boolean v0, p0, Lengine/sprite/SpriteColisionAction;->iscCatch:Z

    return v0
.end method

.method protected jump(II)V
    .locals 9
    .param p1, "elapsedTime"    # I
    .param p2, "id"    # I

    .prologue
    const/4 v8, 0x1

    const/high16 v3, 0x42c80000    # 100.0f

    const/4 v7, 0x0

    const/4 v6, 0x0

    .line 174
    iget-boolean v0, p0, Lengine/sprite/SpriteColisionAction;->skillJump:Z

    if-eqz v0, :cond_5

    iget-boolean v0, p0, Lengine/sprite/SpriteColisionAction;->nojump:Z

    if-nez v0, :cond_5

    .line 175
    iget-boolean v0, p0, Lengine/sprite/SpriteColisionAction;->startJump:Z

    if-nez v0, :cond_0

    .line 176
    iget v0, p0, Lengine/sprite/SpriteColisionAction;->oby:F

    iget v1, p0, Lengine/sprite/SpriteColisionAction;->destY:F

    add-float/2addr v0, v1

    iput v0, p0, Lengine/sprite/SpriteColisionAction;->obYJ:F

    .line 177
    iput-boolean v8, p0, Lengine/sprite/SpriteColisionAction;->startJump:Z

    .line 185
    :cond_0
    iput-boolean v6, p0, Lengine/sprite/SpriteColisionAction;->laderNow:Z

    .line 186
    iput-boolean v6, p0, Lengine/sprite/SpriteColisionAction;->laderNowDown:Z

    .line 189
    iget v0, p0, Lengine/sprite/SpriteColisionAction;->dystansJump:I

    int-to-float v0, v0

    iget v1, p0, Lengine/sprite/SpriteColisionAction;->jump:F

    int-to-float v2, p1

    mul-float/2addr v1, v2

    div-float/2addr v1, v3

    add-float/2addr v0, v1

    float-to-int v0, v0

    iput v0, p0, Lengine/sprite/SpriteColisionAction;->dystansJump:I

    .line 190
    iget v0, p0, Lengine/sprite/SpriteColisionAction;->destY:F

    iget v1, p0, Lengine/sprite/SpriteColisionAction;->jump:F

    int-to-float v2, p1

    mul-float/2addr v1, v2

    div-float/2addr v1, v3

    sub-float/2addr v0, v1

    iput v0, p0, Lengine/sprite/SpriteColisionAction;->destY:F

    .line 191
    iget v0, p0, Lengine/sprite/SpriteColisionAction;->jump:F

    float-to-double v0, v0

    const-wide/high16 v2, 0x401a000000000000L    # 6.5

    sget v4, Lengine/game/logic/GameManager;->speedFactor:F

    float-to-double v4, v4

    mul-double/2addr v2, v4

    int-to-double v4, p1

    mul-double/2addr v2, v4

    const-wide/high16 v4, 0x4059000000000000L    # 100.0

    div-double/2addr v2, v4

    sub-double/2addr v0, v2

    double-to-float v0, v0

    iput v0, p0, Lengine/sprite/SpriteColisionAction;->jump:F

    .line 194
    iget v0, p0, Lengine/sprite/SpriteColisionAction;->destY:F

    cmpl-float v0, v0, v7

    if-ltz v0, :cond_1

    .line 195
    iget-boolean v0, p0, Lengine/sprite/SpriteColisionAction;->set:Z

    if-nez v0, :cond_1

    .line 196
    iget v0, p0, Lengine/sprite/SpriteColisionAction;->oby:F

    iget v1, p0, Lengine/sprite/SpriteColisionAction;->destY:F

    add-float/2addr v0, v1

    iput v0, p0, Lengine/sprite/SpriteColisionAction;->obYJ:F

    .line 198
    iput-boolean v8, p0, Lengine/sprite/SpriteColisionAction;->set:Z

    .line 201
    :cond_1
    iget v0, p0, Lengine/sprite/SpriteColisionAction;->destY:F

    cmpl-float v0, v0, v7

    if-lez v0, :cond_3

    .line 203
    iget-boolean v0, p0, Lengine/sprite/SpriteColisionAction;->colisionOnFloor:Z

    if-nez v0, :cond_2

    iget-boolean v0, p0, Lengine/sprite/SpriteColisionAction;->colisionOnCeiling:Z

    if-eqz v0, :cond_3

    :cond_2
    iput v7, p0, Lengine/sprite/SpriteColisionAction;->jump:F

    .line 205
    :cond_3
    iget v0, p0, Lengine/sprite/SpriteColisionAction;->jump:F

    const/high16 v1, 0x40a00000    # 5.0f

    cmpg-float v0, v0, v1

    if-gez v0, :cond_4

    .line 207
    iput-boolean v6, p0, Lengine/sprite/SpriteColisionAction;->skillJump:Z

    .line 208
    iput v6, p0, Lengine/sprite/SpriteColisionAction;->dystansJump:I

    .line 209
    iput v7, p0, Lengine/sprite/SpriteColisionAction;->jump:F

    .line 216
    :cond_4
    :goto_0
    return-void

    .line 212
    :cond_5
    iput-boolean v6, p0, Lengine/sprite/SpriteColisionAction;->set:Z

    .line 213
    iput-boolean v6, p0, Lengine/sprite/SpriteColisionAction;->startJump:Z

    goto :goto_0
.end method

.method protected mesageNone(I)V
    .locals 0
    .param p1, "elapsedTime"    # I

    .prologue
    .line 270
    return-void
.end method

.method protected setXYonanySprite(II)V
    .locals 3
    .param p1, "elapsedTime"    # I
    .param p2, "id"    # I

    .prologue
    .line 221
    iget-boolean v1, p0, Lengine/sprite/SpriteColisionAction;->colisionOnPlatform:Z

    if-nez v1, :cond_0

    iget-boolean v1, p0, Lengine/sprite/SpriteColisionAction;->colisionOnRobot:Z

    if-eqz v1, :cond_1

    .line 222
    :cond_0
    iget-object v0, p0, Lengine/sprite/SpriteColisionAction;->colsionPlatform:Lengine/sprite/Sprite;

    .line 223
    .local v0, "s":Lengine/sprite/Sprite;
    iget v1, p0, Lengine/sprite/SpriteColisionAction;->destX:F

    invoke-virtual {v0}, Lengine/sprite/Sprite;->getDestyX()F

    move-result v2

    add-float/2addr v1, v2

    iput v1, p0, Lengine/sprite/SpriteColisionAction;->destX:F

    .line 224
    iget v1, p0, Lengine/sprite/SpriteColisionAction;->destY:F

    invoke-virtual {v0}, Lengine/sprite/Sprite;->getDestyY()F

    move-result v2

    add-float/2addr v1, v2

    iput v1, p0, Lengine/sprite/SpriteColisionAction;->destY:F

    .line 227
    .end local v0    # "s":Lengine/sprite/Sprite;
    :cond_1
    return-void
.end method

.method protected updateAction(II)V
    .locals 3
    .param p1, "elapsedTime"    # I
    .param p2, "id"    # I

    .prologue
    const/4 v2, 0x0

    .line 46
    sget v0, Lengine/map/TiledMap;->actualIdPlayer:I

    iget v1, p0, Lengine/sprite/SpriteColisionAction;->theid:I

    if-ne v0, v1, :cond_3

    sget-boolean v0, Lengine/map/TiledMap;->pauseAction:Z

    if-nez v0, :cond_3

    iget-boolean v0, p0, Lengine/sprite/SpriteColisionAction;->blockTouch:Z

    if-nez v0, :cond_3

    iget-boolean v0, p0, Lengine/sprite/SpriteColisionAction;->blockTouchJajko:Z

    if-nez v0, :cond_3

    .line 47
    sget-object v0, Lengine/map/TiledMap;->touchAction:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    packed-switch v0, :pswitch_data_0

    .line 113
    :goto_0
    iget-boolean v0, p0, Lengine/sprite/SpriteColisionAction;->blockTouchJajko:Z

    if-eqz v0, :cond_0

    .line 114
    iget v0, p0, Lengine/sprite/SpriteColisionAction;->time:I

    add-int/2addr v0, p1

    iput v0, p0, Lengine/sprite/SpriteColisionAction;->time:I

    .line 116
    iget v0, p0, Lengine/sprite/SpriteColisionAction;->time:I

    const/16 v1, 0xbb8

    if-le v0, v1, :cond_0

    .line 117
    iput-boolean v2, p0, Lengine/sprite/SpriteColisionAction;->blockTouchJajko:Z

    .line 118
    iput v2, p0, Lengine/sprite/SpriteColisionAction;->time:I

    .line 122
    :cond_0
    return-void

    .line 50
    :pswitch_0
    iget v0, p0, Lengine/sprite/SpriteColisionAction;->destX:F

    iget v1, p0, Lengine/sprite/SpriteColisionAction;->move_speed:I

    mul-int/2addr v1, p1

    div-int/lit8 v1, v1, 0x64

    int-to-float v1, v1

    add-float/2addr v0, v1

    iput v0, p0, Lengine/sprite/SpriteColisionAction;->destX:F

    .line 51
    invoke-virtual {p0, p1}, Lengine/sprite/SpriteColisionAction;->actionRight(I)V

    goto :goto_0

    .line 55
    :pswitch_1
    iget-boolean v0, p0, Lengine/sprite/SpriteColisionAction;->no_xup:Z

    if-nez v0, :cond_1

    .line 56
    iget v0, p0, Lengine/sprite/SpriteColisionAction;->destX:F

    iget v1, p0, Lengine/sprite/SpriteColisionAction;->move_speed:I

    mul-int/2addr v1, p1

    div-int/lit8 v1, v1, 0x64

    int-to-float v1, v1

    add-float/2addr v0, v1

    iput v0, p0, Lengine/sprite/SpriteColisionAction;->destX:F

    .line 57
    invoke-virtual {p0, p1}, Lengine/sprite/SpriteColisionAction;->actionRight(I)V

    .line 59
    :cond_1
    invoke-virtual {p0, p1}, Lengine/sprite/SpriteColisionAction;->actionUp(I)V

    goto :goto_0

    .line 63
    :pswitch_2
    invoke-virtual {p0, p1}, Lengine/sprite/SpriteColisionAction;->actionUp(I)V

    goto :goto_0

    .line 66
    :pswitch_3
    iget-boolean v0, p0, Lengine/sprite/SpriteColisionAction;->no_xup:Z

    if-nez v0, :cond_2

    .line 67
    iget v0, p0, Lengine/sprite/SpriteColisionAction;->destX:F

    iget v1, p0, Lengine/sprite/SpriteColisionAction;->move_speed:I

    mul-int/2addr v1, p1

    div-int/lit8 v1, v1, 0x64

    int-to-float v1, v1

    sub-float/2addr v0, v1

    iput v0, p0, Lengine/sprite/SpriteColisionAction;->destX:F

    .line 68
    invoke-virtual {p0, p1}, Lengine/sprite/SpriteColisionAction;->actionLeft(I)V

    .line 70
    :cond_2
    invoke-virtual {p0, p1}, Lengine/sprite/SpriteColisionAction;->actionUp(I)V

    goto :goto_0

    .line 75
    :pswitch_4
    iget v0, p0, Lengine/sprite/SpriteColisionAction;->destX:F

    iget v1, p0, Lengine/sprite/SpriteColisionAction;->move_speed:I

    mul-int/2addr v1, p1

    div-int/lit8 v1, v1, 0x64

    int-to-float v1, v1

    sub-float/2addr v0, v1

    iput v0, p0, Lengine/sprite/SpriteColisionAction;->destX:F

    .line 76
    invoke-virtual {p0, p1}, Lengine/sprite/SpriteColisionAction;->actionLeft(I)V

    goto :goto_0

    .line 81
    :pswitch_5
    iget v0, p0, Lengine/sprite/SpriteColisionAction;->destX:F

    iget v1, p0, Lengine/sprite/SpriteColisionAction;->move_speed:I

    mul-int/2addr v1, p1

    div-int/lit8 v1, v1, 0x64

    int-to-float v1, v1

    sub-float/2addr v0, v1

    iput v0, p0, Lengine/sprite/SpriteColisionAction;->destX:F

    .line 82
    invoke-virtual {p0, p1}, Lengine/sprite/SpriteColisionAction;->actionLeft(I)V

    goto :goto_0

    .line 87
    :pswitch_6
    invoke-virtual {p0, p1}, Lengine/sprite/SpriteColisionAction;->actionDown(I)V

    goto :goto_0

    .line 91
    :pswitch_7
    iget v0, p0, Lengine/sprite/SpriteColisionAction;->destX:F

    iget v1, p0, Lengine/sprite/SpriteColisionAction;->move_speed:I

    mul-int/2addr v1, p1

    div-int/lit8 v1, v1, 0x64

    int-to-float v1, v1

    add-float/2addr v0, v1

    iput v0, p0, Lengine/sprite/SpriteColisionAction;->destX:F

    .line 92
    invoke-virtual {p0, p1}, Lengine/sprite/SpriteColisionAction;->actionRight(I)V

    goto/16 :goto_0

    .line 97
    :pswitch_8
    invoke-virtual {p0, p1}, Lengine/sprite/SpriteColisionAction;->actionEnter(I)V

    goto/16 :goto_0

    .line 100
    :pswitch_9
    invoke-virtual {p0, p1}, Lengine/sprite/SpriteColisionAction;->actionFire(I)V

    goto/16 :goto_0

    .line 103
    :pswitch_a
    invoke-virtual {p0, p1}, Lengine/sprite/SpriteColisionAction;->actionNone(I)V

    .line 104
    invoke-virtual {p0, p1}, Lengine/sprite/SpriteColisionAction;->mesageNone(I)V

    goto/16 :goto_0

    .line 110
    :cond_3
    invoke-virtual {p0, p1}, Lengine/sprite/SpriteColisionAction;->actionNone(I)V

    goto/16 :goto_0

    .line 47
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_a
        :pswitch_4
        :pswitch_0
        :pswitch_6
        :pswitch_2
        :pswitch_8
        :pswitch_1
        :pswitch_3
        :pswitch_5
        :pswitch_7
        :pswitch_9
    .end packed-switch
.end method
