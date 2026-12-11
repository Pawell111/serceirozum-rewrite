.class public Lengine/sprite/player/BoxBigSprite;
.super Lengine/sprite/player/Player;
.source "BoxBigSprite.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "Serce"


# instance fields
.field private final MOVE_SPEED:Ljava/lang/Integer;


# direct methods
.method public constructor <init>(Landroid/content/Context;IFFIILengine/map/TiledMap;)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "theid"    # I
    .param p3, "posx"    # F
    .param p4, "posy"    # F
    .param p5, "idInVector"    # I
    .param p6, "idSatic"    # I
    .param p7, "tiledMap"    # Lengine/map/TiledMap;

    .prologue
    .line 19
    invoke-direct/range {p0 .. p7}, Lengine/sprite/player/Player;-><init>(Landroid/content/Context;IFFIILengine/map/TiledMap;)V

    .line 15
    const/high16 v0, 0x41980000    # 19.0f

    sget v1, Lengine/game/logic/GameManager;->speedFactor:F

    mul-float/2addr v0, v1

    float-to-int v0, v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lengine/sprite/player/BoxBigSprite;->MOVE_SPEED:Ljava/lang/Integer;

    .line 26
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lengine/sprite/player/BoxBigSprite;->setWH(I)V

    .line 27
    iget v0, p0, Lengine/sprite/player/BoxBigSprite;->width:F

    iget v1, p0, Lengine/sprite/player/BoxBigSprite;->height:F

    invoke-virtual {p0, v0, v1}, Lengine/sprite/player/BoxBigSprite;->setColisionWH(FF)V

    .line 29
    return-void
.end method


# virtual methods
.method protected actionColisionDown(IIII)V
    .locals 5
    .param p1, "id"    # I
    .param p2, "elapsedTime"    # I
    .param p3, "x"    # I
    .param p4, "y"    # I

    .prologue
    const/4 v4, 0x0

    const/4 v3, 0x1

    .line 375
    sparse-switch p1, :sswitch_data_0

    .line 441
    :cond_0
    :goto_0
    :sswitch_0
    return-void

    .line 378
    :sswitch_1
    iput-boolean v3, p0, Lengine/sprite/player/BoxBigSprite;->colisionOnFloor:Z

    .line 379
    const/4 v0, 0x0

    iput v0, p0, Lengine/sprite/player/BoxBigSprite;->destY:F

    .line 381
    sget-object v0, Lengine/map/TiledMap;->maskVector:Ljava/util/ArrayList;

    invoke-virtual {v0, p4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lengine/sprite/Tiled;

    invoke-virtual {v0}, Lengine/sprite/Tiled;->getObY()I

    move-result v0

    int-to-float v0, v0

    iget v1, p0, Lengine/sprite/player/BoxBigSprite;->height:F

    sub-float/2addr v0, v1

    invoke-virtual {p0, v0}, Lengine/sprite/player/BoxBigSprite;->setObY(F)V

    .line 382
    iput-boolean v4, p0, Lengine/sprite/player/BoxBigSprite;->laderNow:Z

    goto :goto_0

    .line 388
    :sswitch_2
    iget-boolean v0, p0, Lengine/sprite/player/BoxBigSprite;->skillJump:Z

    if-nez v0, :cond_0

    .line 389
    iput-boolean v3, p0, Lengine/sprite/player/BoxBigSprite;->skillLaderDown:Z

    .line 390
    iput-boolean v3, p0, Lengine/sprite/player/BoxBigSprite;->skillLader:Z

    goto :goto_0

    .line 399
    :sswitch_3
    iget-boolean v0, p0, Lengine/sprite/player/BoxBigSprite;->skillJump:Z

    if-nez v0, :cond_0

    .line 400
    iput-boolean v3, p0, Lengine/sprite/player/BoxBigSprite;->skillLader:Z

    goto :goto_0

    .line 411
    :sswitch_4
    iput-boolean v3, p0, Lengine/sprite/player/BoxBigSprite;->plywa:Z

    .line 412
    iput-boolean v3, p0, Lengine/sprite/player/BoxBigSprite;->clickedUp:Z

    .line 413
    iget-object v0, p0, Lengine/sprite/player/BoxBigSprite;->MOVE_SPEED:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    iput v0, p0, Lengine/sprite/player/BoxBigSprite;->move_speed:I

    .line 414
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

    invoke-virtual {p0}, Lengine/sprite/player/BoxBigSprite;->getObY()F

    move-result v1

    invoke-virtual {p0}, Lengine/sprite/player/BoxBigSprite;->getColisionHeight()F

    move-result v2

    add-float/2addr v1, v2

    cmpl-float v0, v0, v1

    if-gtz v0, :cond_1

    .line 415
    iput-boolean v3, p0, Lengine/sprite/player/BoxBigSprite;->nurkowanie:Z

    .line 416
    :cond_1
    iget-boolean v0, p0, Lengine/sprite/player/BoxBigSprite;->slope:Z

    if-eqz v0, :cond_0

    .line 417
    iput-boolean v4, p0, Lengine/sprite/player/BoxBigSprite;->slope:Z

    .line 418
    iput-boolean v4, p0, Lengine/sprite/player/BoxBigSprite;->clickedUp:Z

    .line 423
    iget v0, p0, Lengine/sprite/player/BoxBigSprite;->idAnim:I

    invoke-virtual {p0, v0}, Lengine/sprite/player/BoxBigSprite;->setWH(I)V

    .line 424
    const/high16 v0, 0x41200000    # 10.0f

    iget v1, p0, Lengine/sprite/player/BoxBigSprite;->height:F

    invoke-virtual {p0, v0, v1}, Lengine/sprite/player/BoxBigSprite;->setColisionWH(FF)V

    goto :goto_0

    .line 429
    :sswitch_5
    iput-boolean v3, p0, Lengine/sprite/player/BoxBigSprite;->nurkowanie:Z

    goto :goto_0

    .line 375
    nop

    :sswitch_data_0
    .sparse-switch
        0x3 -> :sswitch_0
        0x4 -> :sswitch_1
        0x6 -> :sswitch_3
        0xa -> :sswitch_2
        0x16 -> :sswitch_4
        0x17 -> :sswitch_5
    .end sparse-switch
.end method

.method protected actionColisionDownFloor(IIII)V
    .locals 2
    .param p1, "id"    # I
    .param p2, "elapsedTime"    # I
    .param p3, "x"    # I
    .param p4, "y"    # I

    .prologue
    const/4 v1, 0x1

    .line 446
    sparse-switch p1, :sswitch_data_0

    .line 481
    :cond_0
    :goto_0
    return-void

    .line 449
    :sswitch_0
    iput-boolean v1, p0, Lengine/sprite/player/BoxBigSprite;->colisionOnFloor:Z

    .line 450
    sget-object v0, Lengine/map/TiledMap;->maskVector:Ljava/util/ArrayList;

    invoke-virtual {v0, p4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lengine/sprite/Tiled;

    invoke-virtual {v0}, Lengine/sprite/Tiled;->getObY()I

    move-result v0

    int-to-float v0, v0

    iget v1, p0, Lengine/sprite/player/BoxBigSprite;->height:F

    sub-float/2addr v0, v1

    invoke-virtual {p0, v0}, Lengine/sprite/player/BoxBigSprite;->setObY(F)V

    .line 451
    const/4 v0, 0x0

    iput-boolean v0, p0, Lengine/sprite/player/BoxBigSprite;->laderNow:Z

    goto :goto_0

    .line 457
    :sswitch_1
    iget-boolean v0, p0, Lengine/sprite/player/BoxBigSprite;->skillJump:Z

    if-nez v0, :cond_0

    .line 458
    iput-boolean v1, p0, Lengine/sprite/player/BoxBigSprite;->skillLaderDown:Z

    .line 459
    iput-boolean v1, p0, Lengine/sprite/player/BoxBigSprite;->skillLader:Z

    goto :goto_0

    .line 468
    :sswitch_2
    iget-boolean v0, p0, Lengine/sprite/player/BoxBigSprite;->skillJump:Z

    if-nez v0, :cond_0

    .line 469
    iput-boolean v1, p0, Lengine/sprite/player/BoxBigSprite;->skillLader:Z

    goto :goto_0

    .line 446
    :sswitch_data_0
    .sparse-switch
        0x4 -> :sswitch_0
        0x6 -> :sswitch_2
        0xa -> :sswitch_1
    .end sparse-switch
.end method

.method protected actionColisionUp(IIII)V
    .locals 3
    .param p1, "id"    # I
    .param p2, "elapsedTime"    # I
    .param p3, "x"    # I
    .param p4, "y"    # I

    .prologue
    const/4 v2, 0x1

    .line 345
    sparse-switch p1, :sswitch_data_0

    .line 371
    :cond_0
    :goto_0
    return-void

    .line 347
    :sswitch_0
    iget v0, p0, Lengine/sprite/player/BoxBigSprite;->destY:F

    const/4 v1, 0x0

    cmpg-float v0, v0, v1

    if-gez v0, :cond_1

    .line 348
    iput-boolean v2, p0, Lengine/sprite/player/BoxBigSprite;->colisionOnCeiling:Z

    .line 349
    :cond_1
    const/4 v0, 0x0

    iput-boolean v0, p0, Lengine/sprite/player/BoxBigSprite;->skillJump:Z

    goto :goto_0

    .line 354
    :sswitch_1
    iget-boolean v0, p0, Lengine/sprite/player/BoxBigSprite;->skillJump:Z

    if-nez v0, :cond_0

    .line 355
    iput-boolean v2, p0, Lengine/sprite/player/BoxBigSprite;->skillLader:Z

    goto :goto_0

    .line 360
    :sswitch_2
    iget-boolean v0, p0, Lengine/sprite/player/BoxBigSprite;->skillJump:Z

    if-nez v0, :cond_0

    .line 361
    iput-boolean v2, p0, Lengine/sprite/player/BoxBigSprite;->skillLader:Z

    goto :goto_0

    .line 345
    :sswitch_data_0
    .sparse-switch
        0x4 -> :sswitch_0
        0x6 -> :sswitch_1
        0xa -> :sswitch_2
    .end sparse-switch
.end method

.method protected actionColisonLeft(IIII)V
    .locals 2
    .param p1, "id"    # I
    .param p2, "elapsedTime"    # I
    .param p3, "x"    # I
    .param p4, "y"    # I

    .prologue
    const/4 v1, 0x0

    .line 313
    packed-switch p1, :pswitch_data_0

    .line 325
    :cond_0
    :goto_0
    return-void

    .line 315
    :pswitch_0
    iget v0, p0, Lengine/sprite/player/BoxBigSprite;->destX:F

    cmpg-float v0, v0, v1

    if-gez v0, :cond_0

    .line 316
    iput v1, p0, Lengine/sprite/player/BoxBigSprite;->destX:F

    goto :goto_0

    .line 313
    :pswitch_data_0
    .packed-switch 0x4
        :pswitch_0
    .end packed-switch
.end method

.method protected actionColisonOnSprite(Lengine/sprite/Sprite;I)V
    .locals 5
    .param p1, "s"    # Lengine/sprite/Sprite;
    .param p2, "result"    # I

    .prologue
    const/4 v4, 0x2

    const/4 v1, 0x0

    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 493
    invoke-virtual {p1}, Lengine/sprite/Sprite;->getIdInStatic()I

    move-result v0

    sparse-switch v0, :sswitch_data_0

    .line 549
    :cond_0
    :goto_0
    return-void

    .line 497
    :sswitch_0
    sget v0, Lengine/map/TiledMap;->actualIDID:I

    iget v1, p0, Lengine/sprite/player/BoxBigSprite;->idINVector:I

    if-ne v0, v1, :cond_0

    .line 500
    if-ne p2, v3, :cond_1

    .line 501
    iget v0, p0, Lengine/sprite/player/BoxBigSprite;->destX:F

    cmpl-float v0, v0, v2

    if-lez v0, :cond_0

    .line 502
    iput v2, p0, Lengine/sprite/player/BoxBigSprite;->destX:F

    goto :goto_0

    .line 504
    :cond_1
    if-ne p2, v4, :cond_0

    .line 505
    iget v0, p0, Lengine/sprite/player/BoxBigSprite;->destX:F

    cmpg-float v0, v0, v2

    if-gez v0, :cond_0

    .line 506
    iput v2, p0, Lengine/sprite/player/BoxBigSprite;->destX:F

    goto :goto_0

    :sswitch_1
    move-object v0, p1

    .line 514
    check-cast v0, Lengine/sprite/enemy/RobotSprite;

    invoke-virtual {v0}, Lengine/sprite/enemy/RobotSprite;->getPressed()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 516
    iput-object p1, p0, Lengine/sprite/player/BoxBigSprite;->colsionPlatform:Lengine/sprite/Sprite;

    .line 518
    if-ne p2, v3, :cond_3

    .line 519
    invoke-virtual {p1}, Lengine/sprite/Sprite;->getDestyX()F

    move-result v0

    cmpg-float v0, v0, v2

    if-gez v0, :cond_2

    .line 521
    iput-boolean v3, p0, Lengine/sprite/player/BoxBigSprite;->colisionOnRobot:Z

    .line 522
    iput-boolean v3, p0, Lengine/sprite/player/BoxBigSprite;->nojump:Z

    .line 523
    iput-boolean v1, p0, Lengine/sprite/player/BoxBigSprite;->skillJump:Z

    .line 525
    :cond_2
    iget v0, p0, Lengine/sprite/player/BoxBigSprite;->destX:F

    cmpl-float v0, v0, v2

    if-lez v0, :cond_0

    iput v2, p0, Lengine/sprite/player/BoxBigSprite;->destX:F

    goto :goto_0

    .line 526
    :cond_3
    if-ne p2, v4, :cond_0

    .line 527
    invoke-virtual {p1}, Lengine/sprite/Sprite;->getDestyX()F

    move-result v0

    cmpl-float v0, v0, v2

    if-lez v0, :cond_4

    .line 529
    iput-boolean v3, p0, Lengine/sprite/player/BoxBigSprite;->colisionOnRobot:Z

    .line 530
    iput-boolean v3, p0, Lengine/sprite/player/BoxBigSprite;->nojump:Z

    .line 531
    iput-boolean v1, p0, Lengine/sprite/player/BoxBigSprite;->skillJump:Z

    .line 533
    :cond_4
    iget v0, p0, Lengine/sprite/player/BoxBigSprite;->destX:F

    cmpg-float v0, v0, v2

    if-gez v0, :cond_0

    iput v2, p0, Lengine/sprite/player/BoxBigSprite;->destX:F

    goto :goto_0

    .line 541
    :sswitch_2
    if-eqz p2, :cond_0

    .line 542
    iput v2, p0, Lengine/sprite/player/BoxBigSprite;->destX:F

    .line 544
    iput-boolean v3, p0, Lengine/sprite/player/BoxBigSprite;->nojump:Z

    goto :goto_0

    .line 493
    :sswitch_data_0
    .sparse-switch
        0x73 -> :sswitch_0
        0xc0 -> :sswitch_2
        0xc4 -> :sswitch_1
    .end sparse-switch
.end method

.method protected actionColisonRight(IIII)V
    .locals 2
    .param p1, "id"    # I
    .param p2, "elapsedTime"    # I
    .param p3, "x"    # I
    .param p4, "y"    # I

    .prologue
    const/4 v1, 0x0

    .line 329
    packed-switch p1, :pswitch_data_0

    .line 341
    :cond_0
    :goto_0
    return-void

    .line 331
    :pswitch_0
    iget v0, p0, Lengine/sprite/player/BoxBigSprite;->destX:F

    cmpl-float v0, v0, v1

    if-lez v0, :cond_0

    .line 332
    iput v1, p0, Lengine/sprite/player/BoxBigSprite;->destX:F

    goto :goto_0

    .line 329
    :pswitch_data_0
    .packed-switch 0x4
        :pswitch_0
    .end packed-switch
.end method

.method protected actionDown(I)V
    .locals 0
    .param p1, "elapsedTime"    # I

    .prologue
    .line 179
    return-void
.end method

.method protected actionEnter(I)V
    .locals 0
    .param p1, "elapsedTime"    # I

    .prologue
    .line 278
    return-void
.end method

.method protected actionFire(I)V
    .locals 0
    .param p1, "elapsedTime"    # I

    .prologue
    .line 281
    return-void
.end method

.method protected actionLeft(I)V
    .locals 0
    .param p1, "elapsedTime"    # I

    .prologue
    .line 70
    return-void
.end method

.method protected actionNone(I)V
    .locals 0
    .param p1, "elapsedTime"    # I

    .prologue
    .line 270
    return-void
.end method

.method protected actionRight(I)V
    .locals 0
    .param p1, "elapsedTime"    # I

    .prologue
    .line 109
    return-void
.end method

.method protected actionStartColsionOnSprite(I)V
    .locals 1
    .param p1, "elapsedTime"    # I

    .prologue
    const/4 v0, 0x0

    .line 485
    iput-boolean v0, p0, Lengine/sprite/player/BoxBigSprite;->colisionOnPlatform:Z

    .line 486
    iput-boolean v0, p0, Lengine/sprite/player/BoxBigSprite;->colisionOnRobot:Z

    .line 488
    iput-boolean v0, p0, Lengine/sprite/player/BoxBigSprite;->nojump:Z

    .line 489
    return-void
.end method

.method protected actionUp(I)V
    .locals 0
    .param p1, "elapsedTime"    # I

    .prologue
    .line 149
    return-void
.end method

.method protected mesageNone(I)V
    .locals 0
    .param p1, "elapsedTime"    # I

    .prologue
    .line 275
    return-void
.end method

.method public setCatch(Z)V
    .locals 0
    .param p1, "wyn"    # Z

    .prologue
    .line 552
    iput-boolean p1, p0, Lengine/sprite/player/BoxBigSprite;->iscCatch:Z

    .line 553
    return-void
.end method

.method public setStandLeft(Z)V
    .locals 0
    .param p1, "i"    # Z

    .prologue
    .line 556
    iput-boolean p1, p0, Lengine/sprite/player/BoxBigSprite;->standLeft:Z

    .line 557
    return-void
.end method

.method public setStandRight(Z)V
    .locals 0
    .param p1, "i"    # Z

    .prologue
    .line 560
    iput-boolean p1, p0, Lengine/sprite/player/BoxBigSprite;->standRight:Z

    .line 561
    return-void
.end method

.method protected startColision(I)V
    .locals 2
    .param p1, "elapsedTime"    # I

    .prologue
    const/4 v1, 0x6

    const/4 v0, 0x0

    .line 285
    iput-boolean v0, p0, Lengine/sprite/player/BoxBigSprite;->skillLader:Z

    .line 286
    iput-boolean v0, p0, Lengine/sprite/player/BoxBigSprite;->skillLaderDown:Z

    .line 287
    iput-boolean v0, p0, Lengine/sprite/player/BoxBigSprite;->colisionOnFloor:Z

    .line 288
    iput-boolean v0, p0, Lengine/sprite/player/BoxBigSprite;->colisionOnCeiling:Z

    .line 289
    iput-boolean v0, p0, Lengine/sprite/player/BoxBigSprite;->plywa:Z

    .line 290
    iput-boolean v0, p0, Lengine/sprite/player/BoxBigSprite;->plywag:Z

    .line 292
    iget-boolean v0, p0, Lengine/sprite/player/BoxBigSprite;->standLeft:Z

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lengine/sprite/player/BoxBigSprite;->skillJump:Z

    if-eqz v0, :cond_1

    .line 295
    iput v1, p0, Lengine/sprite/player/BoxBigSprite;->move_speed:I

    .line 297
    iget v0, p0, Lengine/sprite/player/BoxBigSprite;->destX:F

    iget v1, p0, Lengine/sprite/player/BoxBigSprite;->move_speed:I

    mul-int/2addr v1, p1

    div-int/lit8 v1, v1, 0x64

    int-to-float v1, v1

    sub-float/2addr v0, v1

    iput v0, p0, Lengine/sprite/player/BoxBigSprite;->destX:F

    .line 308
    :cond_0
    :goto_0
    return-void

    .line 299
    :cond_1
    iget-boolean v0, p0, Lengine/sprite/player/BoxBigSprite;->standRight:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lengine/sprite/player/BoxBigSprite;->skillJump:Z

    if-eqz v0, :cond_0

    .line 302
    iput v1, p0, Lengine/sprite/player/BoxBigSprite;->move_speed:I

    .line 303
    iget v0, p0, Lengine/sprite/player/BoxBigSprite;->destX:F

    iget v1, p0, Lengine/sprite/player/BoxBigSprite;->move_speed:I

    mul-int/2addr v1, p1

    div-int/lit8 v1, v1, 0x64

    int-to-float v1, v1

    add-float/2addr v0, v1

    iput v0, p0, Lengine/sprite/player/BoxBigSprite;->destX:F

    goto :goto_0
.end method
