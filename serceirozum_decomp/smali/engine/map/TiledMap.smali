.class public Lengine/map/TiledMap;
.super Lengine/map/AbstractMap;
.source "TiledMap.java"


# static fields
.field public static final BLOCK:I = 0x1

.field public static final MAX_HP:I = 0x64

.field public static final MAX_LIFES:I = 0x6

.field public static final PRECISION:I = 0xa

.field public static actualIDID:I

.field public static actualIdPlayer:I

.field private static backgroundCountX:I

.field private static backgroundCountY:I

.field public static collect:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public static control:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Lengine/tools/Control;",
            ">;"
        }
    .end annotation
.end field

.field private static obH:I

.field private static obW:I

.field public static pauseAction:Z

.field private static pxH:I

.field public static pxHoneBrick:I

.field private static pxW:I

.field public static pxWoneBrick:I

.field public static rozum:Lengine/sprite/player/Rozum;

.field public static serce:Lengine/sprite/player/Serce;


# instance fields
.field countsort:I

.field public forH:I

.field public forW:I

.field public fullHeight:I

.field public fullWidth:I

.field public initlevel:Z

.field public isWin:Z

.field public sfx:Lengine/audio/Sfx;

.field public tempH:I

.field public tempW:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    const/4 v0, 0x0

    .line 46
    sput v0, Lengine/map/TiledMap;->pxHoneBrick:I

    sput v0, Lengine/map/TiledMap;->pxWoneBrick:I

    sput v0, Lengine/map/TiledMap;->actualIdPlayer:I

    sput v0, Lengine/map/TiledMap;->actualIDID:I

    .line 57
    sput v0, Lengine/map/TiledMap;->obW:I

    .line 58
    sput v0, Lengine/map/TiledMap;->obH:I

    .line 59
    sput v0, Lengine/map/TiledMap;->pxW:I

    .line 60
    sput v0, Lengine/map/TiledMap;->pxH:I

    .line 62
    sput v0, Lengine/map/TiledMap;->backgroundCountX:I

    sput v0, Lengine/map/TiledMap;->backgroundCountY:I

    .line 64
    sput-boolean v0, Lengine/map/TiledMap;->pauseAction:Z

    .line 72
    return-void
.end method

.method public constructor <init>(IIILengine/game/logic/GameManager;Lengine/audio/Sfx;)V
    .locals 1
    .param p1, "level"    # I
    .param p2, "pxWoneBrick"    # I
    .param p3, "pxHoneBrick"    # I
    .param p4, "gameManager"    # Lengine/game/logic/GameManager;
    .param p5, "sfx"    # Lengine/audio/Sfx;

    .prologue
    const/4 v0, 0x0

    .line 75
    invoke-direct {p0, p1}, Lengine/map/AbstractMap;-><init>(I)V

    .line 65
    iput-boolean v0, p0, Lengine/map/TiledMap;->isWin:Z

    iput-boolean v0, p0, Lengine/map/TiledMap;->initlevel:Z

    .line 76
    iput-object p4, p0, Lengine/map/TiledMap;->gameManager:Lengine/game/logic/GameManager;

    .line 77
    iput-boolean v0, p0, Lengine/map/TiledMap;->initlevel:Z

    .line 78
    sput p2, Lengine/map/TiledMap;->pxWoneBrick:I

    .line 79
    sput p3, Lengine/map/TiledMap;->pxHoneBrick:I

    .line 80
    sput v0, Lengine/map/TiledMap;->obW:I

    .line 81
    sput v0, Lengine/map/TiledMap;->obH:I

    .line 82
    sput v0, Lengine/map/TiledMap;->pxW:I

    .line 83
    sput v0, Lengine/map/TiledMap;->pxH:I

    .line 84
    sput v0, Lengine/map/TiledMap;->backgroundCountX:I

    .line 85
    sput v0, Lengine/map/TiledMap;->backgroundCountY:I

    .line 86
    sput v0, Lengine/map/TiledMap;->actualIDID:I

    .line 87
    sget-object v0, Lengine/cache/LevelDef;->activePlayer:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    sput v0, Lengine/map/TiledMap;->actualIdPlayer:I

    .line 88
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lengine/map/TiledMap;->collect:Ljava/util/ArrayList;

    .line 89
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lengine/map/TiledMap;->control:Ljava/util/ArrayList;

    .line 90
    iput-object p5, p0, Lengine/map/TiledMap;->sfx:Lengine/audio/Sfx;

    .line 91
    return-void
.end method

.method public static centerScreenToPlayer(I)V
    .locals 2
    .param p0, "id"    # I

    .prologue
    .line 491
    const/4 v1, -0x1

    if-eq p0, v1, :cond_0

    .line 493
    sget-object v1, Lengine/map/TiledMap;->serce:Lengine/sprite/player/Serce;

    invoke-virtual {v1}, Lengine/sprite/player/Serce;->getId()I

    move-result v1

    if-ne v1, p0, :cond_1

    .line 494
    sget-object v0, Lengine/map/TiledMap;->serce:Lengine/sprite/player/Serce;

    .line 497
    .local v0, "p":Lengine/sprite/player/Player;
    :goto_0
    invoke-static {v0}, Lengine/map/TiledMap;->centerScreenToPlayerUpdate(Lengine/sprite/Sprite;)V

    .line 498
    sget-object v1, Lengine/map/TiledMap;->spritesVector:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v1

    sput v1, Lengine/map/TiledMap;->actualIDID:I

    .line 501
    .end local v0    # "p":Lengine/sprite/player/Player;
    :cond_0
    return-void

    .line 496
    :cond_1
    sget-object v0, Lengine/map/TiledMap;->rozum:Lengine/sprite/player/Rozum;

    .restart local v0    # "p":Lengine/sprite/player/Player;
    goto :goto_0
.end method

.method public static centerScreenToPlayerUpdate(I)V
    .locals 2
    .param p0, "id"    # I

    .prologue
    .line 504
    sget-object v1, Lengine/map/TiledMap;->spritesVector:Ljava/util/ArrayList;

    invoke-virtual {v1, p0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lengine/sprite/Sprite;

    .line 505
    .local v0, "p":Lengine/sprite/Sprite;
    invoke-static {v0}, Lengine/map/TiledMap;->centerScreenToPlayerUpdate(Lengine/sprite/Sprite;)V

    .line 506
    return-void
.end method

.method public static centerScreenToPlayerUpdate(Lengine/sprite/Sprite;)V
    .locals 5
    .param p0, "p"    # Lengine/sprite/Sprite;

    .prologue
    const/high16 v4, 0x40000000    # 2.0f

    const/4 v3, 0x0

    .line 509
    invoke-virtual {p0}, Lengine/sprite/Sprite;->getObX()F

    move-result v0

    sget v1, Lengine/game/logic/GameManager;->canvasW:I

    div-int/lit8 v1, v1, 0x2

    int-to-float v1, v1

    sub-float/2addr v0, v1

    invoke-virtual {p0}, Lengine/sprite/Sprite;->getWidth()F

    move-result v1

    div-float/2addr v1, v4

    add-float/2addr v0, v1

    sub-float/2addr v0, v4

    sput v0, Lengine/map/TiledMap;->pxM:F

    .line 510
    sget v0, Lengine/map/TiledMap;->pxM:F

    cmpg-float v0, v0, v3

    if-ltz v0, :cond_0

    sget v0, Lengine/game/logic/GameManager;->canvasW:I

    sget v1, Lengine/map/TiledMap;->pxW:I

    if-lt v0, v1, :cond_4

    .line 511
    :cond_0
    sput v3, Lengine/map/TiledMap;->pxM:F

    .line 516
    :cond_1
    :goto_0
    invoke-virtual {p0}, Lengine/sprite/Sprite;->getObY()F

    move-result v0

    sget v1, Lengine/game/logic/GameManager;->canvasH:I

    div-int/lit8 v1, v1, 0x2

    int-to-float v1, v1

    sub-float/2addr v0, v1

    invoke-virtual {p0}, Lengine/sprite/Sprite;->getHeight()F

    move-result v1

    div-float/2addr v1, v4

    add-float/2addr v0, v1

    sub-float/2addr v0, v4

    sput v0, Lengine/map/TiledMap;->pyM:F

    .line 517
    sget v0, Lengine/map/TiledMap;->pyM:F

    cmpg-float v0, v0, v3

    if-ltz v0, :cond_2

    sget v0, Lengine/game/logic/GameManager;->canvasH:I

    sget v1, Lengine/map/TiledMap;->pxH:I

    if-lt v0, v1, :cond_5

    .line 518
    :cond_2
    sput v3, Lengine/map/TiledMap;->pyM:F

    .line 522
    :cond_3
    :goto_1
    return-void

    .line 512
    :cond_4
    sget v0, Lengine/map/TiledMap;->pxM:F

    sget v1, Lengine/map/TiledMap;->pxW:I

    sget v2, Lengine/game/logic/GameManager;->canvasW:I

    sub-int/2addr v1, v2

    int-to-float v1, v1

    cmpl-float v0, v0, v1

    if-lez v0, :cond_1

    .line 513
    sget v0, Lengine/map/TiledMap;->pxW:I

    sget v1, Lengine/game/logic/GameManager;->canvasW:I

    sub-int/2addr v0, v1

    int-to-float v0, v0

    sput v0, Lengine/map/TiledMap;->pxM:F

    goto :goto_0

    .line 519
    :cond_5
    sget v0, Lengine/map/TiledMap;->pyM:F

    sget v1, Lengine/map/TiledMap;->pxH:I

    sget v2, Lengine/game/logic/GameManager;->canvasH:I

    sub-int/2addr v1, v2

    int-to-float v1, v1

    cmpl-float v0, v0, v1

    if-lez v0, :cond_3

    .line 520
    sget v0, Lengine/map/TiledMap;->pxH:I

    sget v1, Lengine/game/logic/GameManager;->canvasH:I

    sub-int/2addr v0, v1

    int-to-float v0, v0

    sput v0, Lengine/map/TiledMap;->pyM:F

    goto :goto_1
.end method

.method public static getObH()I
    .locals 1

    .prologue
    .line 479
    sget v0, Lengine/map/TiledMap;->obH:I

    return v0
.end method

.method public static getObW()I
    .locals 1

    .prologue
    .line 475
    sget v0, Lengine/map/TiledMap;->obW:I

    return v0
.end method

.method public static getPxH()I
    .locals 1

    .prologue
    .line 487
    sget v0, Lengine/map/TiledMap;->pxH:I

    return v0
.end method

.method public static getPxW()I
    .locals 1

    .prologue
    .line 483
    sget v0, Lengine/map/TiledMap;->pxW:I

    return v0
.end method

.method private sortElements(I)V
    .locals 5
    .param p1, "staticId"    # I

    .prologue
    .line 310
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    sget-object v2, Lengine/map/TiledMap;->spritesVector:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-lt v0, v2, :cond_0

    .line 319
    return-void

    .line 311
    :cond_0
    sget-object v2, Lengine/map/TiledMap;->spritesVector:Ljava/util/ArrayList;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Sprite;

    invoke-virtual {v2}, Lengine/sprite/Sprite;->getIdInStatic()I

    move-result v2

    if-ne v2, p1, :cond_1

    .line 313
    sget-object v2, Lengine/map/TiledMap;->spritesVector:Ljava/util/ArrayList;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lengine/sprite/Sprite;

    .line 314
    .local v1, "temp":Lengine/sprite/Sprite;
    sget-object v3, Lengine/map/TiledMap;->spritesVector:Ljava/util/ArrayList;

    sget-object v2, Lengine/map/TiledMap;->spritesVector:Ljava/util/ArrayList;

    iget v4, p0, Lengine/map/TiledMap;->countsort:I

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Sprite;

    invoke-virtual {v3, v0, v2}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 315
    sget-object v2, Lengine/map/TiledMap;->spritesVector:Ljava/util/ArrayList;

    iget v3, p0, Lengine/map/TiledMap;->countsort:I

    invoke-virtual {v2, v3, v1}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 316
    iget v2, p0, Lengine/map/TiledMap;->countsort:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p0, Lengine/map/TiledMap;->countsort:I

    .line 310
    .end local v1    # "temp":Lengine/sprite/Sprite;
    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method public static testReset()V
    .locals 9

    .prologue
    const/4 v8, 0x0

    const/4 v4, 0x0

    const/4 v7, 0x1

    .line 525
    sput v4, Lengine/map/TiledMap;->pxM:F

    .line 526
    sput v4, Lengine/map/TiledMap;->pyM:F

    .line 527
    const/4 v1, 0x0

    .line 528
    .local v1, "idVec":I
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    sget-object v4, Lengine/map/TiledMap;->maskVector:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-lt v0, v4, :cond_0

    .line 565
    sget v4, Lengine/map/TiledMap;->actualIdPlayer:I

    invoke-static {v4}, Lengine/map/TiledMap;->centerScreenToPlayer(I)V

    .line 566
    return-void

    .line 529
    :cond_0
    const/4 v3, 0x0

    .local v3, "x":I
    :goto_1
    sget-object v4, Lengine/map/TiledMap;->maskVector:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-lt v3, v4, :cond_1

    .line 528
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 530
    :cond_1
    sget-object v4, Lengine/map/TiledMap;->maskVector:Ljava/util/ArrayList;

    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/ArrayList;

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lengine/sprite/Tiled;

    invoke-virtual {v4}, Lengine/sprite/Tiled;->getId()I

    move-result v4

    if-ne v4, v7, :cond_5

    .line 531
    const/4 v2, 0x0

    .local v2, "t":I
    :goto_2
    sget-object v4, Lengine/map/TiledMap;->spritesVector:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-lt v2, v4, :cond_3

    .line 529
    .end local v2    # "t":I
    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 532
    .restart local v2    # "t":I
    :cond_3
    sget-object v4, Lengine/map/TiledMap;->spritesVector:Ljava/util/ArrayList;

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lengine/sprite/Sprite;

    invoke-virtual {v4}, Lengine/sprite/Sprite;->getId()I

    move-result v4

    if-ne v4, v7, :cond_4

    .line 533
    move v1, v2

    .line 534
    sget-object v4, Lengine/map/TiledMap;->spritesVector:Ljava/util/ArrayList;

    invoke-virtual {v4, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lengine/sprite/Sprite;

    .line 535
    sget-object v5, Lengine/map/TiledMap;->maskVector:Ljava/util/ArrayList;

    invoke-virtual {v5, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/ArrayList;

    invoke-virtual {v5, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lengine/sprite/Tiled;

    invoke-virtual {v5}, Lengine/sprite/Tiled;->getX()I

    move-result v5

    int-to-float v5, v5

    .line 534
    invoke-virtual {v4, v5}, Lengine/sprite/Sprite;->setObX(F)V

    .line 537
    sget-object v4, Lengine/map/TiledMap;->spritesVector:Ljava/util/ArrayList;

    invoke-virtual {v4, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lengine/sprite/Sprite;

    .line 538
    sget-object v5, Lengine/map/TiledMap;->maskVector:Ljava/util/ArrayList;

    invoke-virtual {v5, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/ArrayList;

    invoke-virtual {v5, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lengine/sprite/Tiled;

    invoke-virtual {v5}, Lengine/sprite/Tiled;->getY()I

    move-result v6

    .line 539
    invoke-static {}, Lengine/cache/LoadMapBitmap;->getBitmapsSprite()Ljava/util/ArrayList;

    move-result-object v5

    .line 540
    invoke-virtual {v5, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/ArrayList;

    invoke-virtual {v5, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/graphics/Bitmap;

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    .line 538
    sub-int v5, v6, v5

    add-int/lit8 v5, v5, -0xa

    int-to-float v5, v5

    .line 537
    invoke-virtual {v4, v5}, Lengine/sprite/Sprite;->setObY(F)V

    .line 542
    sget-object v4, Lengine/map/TiledMap;->spritesVector:Ljava/util/ArrayList;

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lengine/sprite/player/Player;

    invoke-virtual {v4}, Lengine/sprite/player/Player;->restart()V

    .line 531
    :cond_4
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 546
    .end local v2    # "t":I
    :cond_5
    sget-object v4, Lengine/map/TiledMap;->maskVector:Ljava/util/ArrayList;

    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/ArrayList;

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lengine/sprite/Tiled;

    invoke-virtual {v4}, Lengine/sprite/Tiled;->getId()I

    move-result v4

    const/4 v5, 0x2

    if-ne v4, v5, :cond_2

    .line 547
    const/4 v2, 0x0

    .restart local v2    # "t":I
    :goto_3
    sget-object v4, Lengine/map/TiledMap;->spritesVector:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ge v2, v4, :cond_2

    .line 548
    sget-object v4, Lengine/map/TiledMap;->spritesVector:Ljava/util/ArrayList;

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lengine/sprite/Sprite;

    invoke-virtual {v4}, Lengine/sprite/Sprite;->getId()I

    move-result v4

    if-nez v4, :cond_6

    .line 549
    sget-object v4, Lengine/map/TiledMap;->spritesVector:Ljava/util/ArrayList;

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lengine/sprite/Sprite;

    .line 550
    sget-object v5, Lengine/map/TiledMap;->maskVector:Ljava/util/ArrayList;

    invoke-virtual {v5, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/ArrayList;

    invoke-virtual {v5, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lengine/sprite/Tiled;

    invoke-virtual {v5}, Lengine/sprite/Tiled;->getX()I

    move-result v5

    int-to-float v5, v5

    .line 549
    invoke-virtual {v4, v5}, Lengine/sprite/Sprite;->setObX(F)V

    .line 552
    sget-object v4, Lengine/map/TiledMap;->spritesVector:Ljava/util/ArrayList;

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lengine/sprite/Sprite;

    .line 553
    sget-object v5, Lengine/map/TiledMap;->maskVector:Ljava/util/ArrayList;

    invoke-virtual {v5, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/ArrayList;

    invoke-virtual {v5, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lengine/sprite/Tiled;

    invoke-virtual {v5}, Lengine/sprite/Tiled;->getY()I

    move-result v6

    .line 554
    invoke-static {}, Lengine/cache/LoadMapBitmap;->getBitmapsSprite()Ljava/util/ArrayList;

    move-result-object v5

    .line 555
    invoke-virtual {v5, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/ArrayList;

    invoke-virtual {v5, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/graphics/Bitmap;

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    .line 553
    sub-int v5, v6, v5

    add-int/lit8 v5, v5, -0xa

    int-to-float v5, v5

    .line 552
    invoke-virtual {v4, v5}, Lengine/sprite/Sprite;->setObY(F)V

    .line 557
    sget-object v4, Lengine/map/TiledMap;->spritesVector:Ljava/util/ArrayList;

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lengine/sprite/player/Player;

    invoke-virtual {v4}, Lengine/sprite/player/Player;->restart()V

    .line 547
    :cond_6
    add-int/lit8 v2, v2, 0x1

    goto :goto_3
.end method


# virtual methods
.method protected drawMe(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V
    .locals 9
    .param p1, "cv"    # Landroid/graphics/Canvas;
    .param p2, "paint"    # Landroid/graphics/Paint;

    .prologue
    const/4 v8, 0x0

    .line 385
    iget v5, p0, Lengine/map/TiledMap;->mapOffsetX:I

    neg-int v5, v5

    int-to-float v5, v5

    iget v6, p0, Lengine/map/TiledMap;->mapOffsetY:I

    neg-int v6, v6

    int-to-float v6, v6

    invoke-virtual {p1, v5, v6}, Landroid/graphics/Canvas;->translate(FF)V

    .line 387
    invoke-static {}, Lengine/cache/LoadMapBitmap;->getBackground()Landroid/graphics/Bitmap;

    move-result-object v0

    .line 388
    .local v0, "bitmap":Landroid/graphics/Bitmap;
    if-eqz v0, :cond_0

    .line 389
    const/4 v4, 0x0

    .local v4, "y":I
    :goto_0
    sget v5, Lengine/map/TiledMap;->backgroundCountY:I

    if-le v4, v5, :cond_5

    .line 400
    .end local v4    # "y":I
    :cond_0
    sget v5, Lengine/map/TiledMap;->pxM:F

    sget v6, Lengine/map/TiledMap;->pxWoneBrick:I

    int-to-float v6, v6

    div-float/2addr v5, v6

    float-to-int v5, v5

    iput v5, p0, Lengine/map/TiledMap;->tempW:I

    .line 401
    sget v5, Lengine/map/TiledMap;->pyM:F

    sget v6, Lengine/map/TiledMap;->pxHoneBrick:I

    int-to-float v6, v6

    div-float/2addr v5, v6

    float-to-int v5, v5

    iput v5, p0, Lengine/map/TiledMap;->tempH:I

    .line 402
    iget v5, p0, Lengine/map/TiledMap;->tempW:I

    iget v6, p0, Lengine/map/TiledMap;->fullWidth:I

    add-int/2addr v5, v6

    iput v5, p0, Lengine/map/TiledMap;->forW:I

    .line 403
    iget v5, p0, Lengine/map/TiledMap;->tempH:I

    iget v6, p0, Lengine/map/TiledMap;->fullHeight:I

    add-int/2addr v5, v6

    iput v5, p0, Lengine/map/TiledMap;->forH:I

    .line 404
    iget v5, p0, Lengine/map/TiledMap;->tempW:I

    if-gez v5, :cond_1

    .line 405
    iput v8, p0, Lengine/map/TiledMap;->tempW:I

    .line 406
    :cond_1
    iget v5, p0, Lengine/map/TiledMap;->tempH:I

    if-gez v5, :cond_2

    .line 407
    iput v8, p0, Lengine/map/TiledMap;->tempH:I

    .line 408
    :cond_2
    iget v5, p0, Lengine/map/TiledMap;->forH:I

    sget-object v6, Lengine/map/TiledMap;->tiledsVector:Ljava/util/ArrayList;

    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v6

    if-lt v5, v6, :cond_3

    sget-object v5, Lengine/map/TiledMap;->tiledsVector:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v5

    iput v5, p0, Lengine/map/TiledMap;->forH:I

    .line 409
    :cond_3
    iget v6, p0, Lengine/map/TiledMap;->forW:I

    sget-object v5, Lengine/map/TiledMap;->tiledsVector:Ljava/util/ArrayList;

    invoke-virtual {v5, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-lt v6, v5, :cond_4

    sget-object v5, Lengine/map/TiledMap;->tiledsVector:Ljava/util/ArrayList;

    invoke-virtual {v5, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v5

    iput v5, p0, Lengine/map/TiledMap;->forW:I

    .line 411
    :cond_4
    iget v1, p0, Lengine/map/TiledMap;->tempH:I

    .local v1, "i":I
    :goto_1
    iget v5, p0, Lengine/map/TiledMap;->forH:I

    if-lt v1, v5, :cond_7

    .line 421
    sget-object v5, Lengine/map/TiledMap;->spritesVector:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v5

    add-int/lit8 v1, v5, -0x1

    :goto_2
    if-gez v1, :cond_9

    .line 425
    sget-object v5, Lengine/map/TiledMap;->spritesVectorErasable:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v5

    add-int/lit8 v1, v5, -0x1

    :goto_3
    if-gez v1, :cond_a

    .line 456
    iget v5, p0, Lengine/map/TiledMap;->mapOffsetX:I

    int-to-float v5, v5

    iget v6, p0, Lengine/map/TiledMap;->mapOffsetY:I

    int-to-float v6, v6

    invoke-virtual {p1, v5, v6}, Landroid/graphics/Canvas;->translate(FF)V

    .line 458
    return-void

    .line 390
    .end local v1    # "i":I
    .restart local v4    # "y":I
    :cond_5
    const/4 v1, 0x0

    .restart local v1    # "i":I
    :goto_4
    sget v5, Lengine/map/TiledMap;->backgroundCountX:I

    if-le v1, v5, :cond_6

    .line 389
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_0

    .line 391
    :cond_6
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    mul-int/2addr v5, v1

    int-to-float v5, v5

    sget v6, Lengine/map/TiledMap;->pxM:F

    sub-float/2addr v5, v6

    .line 392
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    mul-int/2addr v6, v4

    int-to-float v6, v6

    sget v7, Lengine/map/TiledMap;->pyM:F

    sub-float/2addr v6, v7

    sget v7, Lengine/map/TiledMap;->startMapY:I

    int-to-float v7, v7

    add-float/2addr v6, v7

    .line 391
    invoke-virtual {p1, v0, v5, v6, p2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 390
    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    .line 412
    .end local v4    # "y":I
    :cond_7
    sget-object v5, Lengine/map/TiledMap;->tiledsVector:Ljava/util/ArrayList;

    invoke-virtual {v5, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    .line 413
    .local v2, "row":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lengine/sprite/Tiled;>;"
    iget v3, p0, Lengine/map/TiledMap;->tempW:I

    .local v3, "x":I
    :goto_5
    iget v5, p0, Lengine/map/TiledMap;->forW:I

    if-lt v3, v5, :cond_8

    .line 411
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 414
    :cond_8
    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lengine/sprite/Tiled;

    invoke-virtual {v5, p1, p2}, Lengine/sprite/Tiled;->drawMe(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V

    .line 413
    add-int/lit8 v3, v3, 0x1

    goto :goto_5

    .line 422
    .end local v2    # "row":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lengine/sprite/Tiled;>;"
    .end local v3    # "x":I
    :cond_9
    sget-object v5, Lengine/map/TiledMap;->spritesVector:Ljava/util/ArrayList;

    invoke-virtual {v5, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lengine/sprite/Sprite;

    invoke-virtual {v5, p1, p2}, Lengine/sprite/Sprite;->draw(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V

    .line 421
    add-int/lit8 v1, v1, -0x1

    goto :goto_2

    .line 426
    :cond_a
    sget-object v5, Lengine/map/TiledMap;->spritesVectorErasable:Ljava/util/ArrayList;

    invoke-virtual {v5, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lengine/sprite/Sprite;

    invoke-virtual {v5, p1, p2}, Lengine/sprite/Sprite;->draw(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V

    .line 425
    add-int/lit8 v1, v1, -0x1

    goto :goto_3
.end method

.method public load(Landroid/content/Context;)V
    .locals 13
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    .line 105
    invoke-virtual {p0}, Lengine/map/TiledMap;->clear()V

    .line 110
    :try_start_0
    iget-object v0, p0, Lengine/map/TiledMap;->name:Ljava/lang/String;

    invoke-static {v0, p1}, Lengine/map/LoadMAP;->loadMAP(Ljava/lang/String;Landroid/content/Context;)V

    .line 115
    invoke-static {}, Lengine/map/LoadMAP;->getNrW()I

    move-result v0

    sput v0, Lengine/map/TiledMap;->obW:I

    .line 116
    invoke-static {}, Lengine/map/LoadMAP;->getNrH()I

    move-result v0

    sput v0, Lengine/map/TiledMap;->obH:I

    .line 117
    sget v0, Lengine/map/TiledMap;->obW:I

    sget v1, Lengine/map/TiledMap;->pxWoneBrick:I

    mul-int/2addr v0, v1

    sput v0, Lengine/map/TiledMap;->pxW:I

    .line 118
    sget v0, Lengine/map/TiledMap;->obH:I

    add-int/lit8 v0, v0, 0x1

    sget v1, Lengine/map/TiledMap;->pxHoneBrick:I

    mul-int/2addr v0, v1

    sput v0, Lengine/map/TiledMap;->pxH:I

    .line 119
    sget v0, Lengine/game/logic/GameManager;->canvasW:I

    sget v1, Lengine/map/TiledMap;->pxWoneBrick:I

    div-int/2addr v0, v1

    add-int/lit8 v0, v0, 0x2

    iput v0, p0, Lengine/map/TiledMap;->fullWidth:I

    .line 120
    sget v0, Lengine/game/logic/GameManager;->canvasH:I

    sget v1, Lengine/map/TiledMap;->pxHoneBrick:I

    div-int/2addr v0, v1

    add-int/lit8 v0, v0, 0x2

    iput v0, p0, Lengine/map/TiledMap;->fullHeight:I

    .line 122
    sget v0, Lengine/map/TiledMap;->pxWoneBrick:I

    sget v1, Lengine/map/TiledMap;->pxHoneBrick:I

    invoke-static {v0, v1}, Lengine/map/LoadMAP;->initTileds(II)Ljava/util/ArrayList;

    move-result-object v0

    sput-object v0, Lengine/map/TiledMap;->tiledsVector:Ljava/util/ArrayList;

    .line 123
    sget v0, Lengine/map/TiledMap;->pxWoneBrick:I

    sget v1, Lengine/map/TiledMap;->pxHoneBrick:I

    invoke-static {v0, v1}, Lengine/map/LoadMAP;->initMask(II)Ljava/util/ArrayList;

    move-result-object v0

    sput-object v0, Lengine/map/TiledMap;->maskVector:Ljava/util/ArrayList;

    .line 124
    sget v0, Lengine/map/TiledMap;->pxWoneBrick:I

    sget v1, Lengine/map/TiledMap;->pxHoneBrick:I

    invoke-static {v0, v1, p1}, Lengine/cache/LoadMapBitmap;->initBitmapLevel(IILandroid/content/Context;)V

    .line 127
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lengine/map/TiledMap;->spritesForRemove:Ljava/util/ArrayList;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 135
    :goto_0
    invoke-static {}, Lengine/cache/LoadMapBitmap;->getBackground()Landroid/graphics/Bitmap;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 136
    invoke-static {}, Lengine/cache/LoadMapBitmap;->getBackground()Landroid/graphics/Bitmap;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    if-lez v0, :cond_0

    .line 137
    sget v0, Lengine/map/TiledMap;->pxW:I

    .line 138
    invoke-static {}, Lengine/cache/LoadMapBitmap;->getBackground()Landroid/graphics/Bitmap;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    .line 137
    div-int/2addr v0, v1

    sput v0, Lengine/map/TiledMap;->backgroundCountX:I

    .line 139
    :cond_0
    invoke-static {}, Lengine/cache/LoadMapBitmap;->getBackground()Landroid/graphics/Bitmap;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    if-lez v0, :cond_1

    .line 140
    sget v0, Lengine/map/TiledMap;->pxH:I

    .line 141
    invoke-static {}, Lengine/cache/LoadMapBitmap;->getBackground()Landroid/graphics/Bitmap;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    .line 140
    div-int/2addr v0, v1

    sput v0, Lengine/map/TiledMap;->backgroundCountY:I

    .line 145
    :cond_1
    const/4 v9, 0x0

    .local v9, "i":I
    :goto_1
    sget-object v0, Lengine/map/TiledMap;->maskVector:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lt v9, v0, :cond_2

    .line 167
    sget-object v0, Lengine/map/TiledMap;->maskVector:Ljava/util/ArrayList;

    iget-object v1, p0, Lengine/map/TiledMap;->gameManager:Lengine/game/logic/GameManager;

    invoke-static {p1, v0, v1}, Lengine/factories/BonusFactory;->getSpritesVector(Landroid/content/Context;Ljava/util/ArrayList;Lengine/game/logic/GameManager;)Ljava/util/ArrayList;

    move-result-object v11

    .line 168
    .local v11, "temp":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lengine/sprite/Sprite;>;"
    const/4 v9, 0x0

    :goto_2
    invoke-virtual {v11}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lt v9, v0, :cond_6

    .line 178
    const/4 v9, 0x0

    :goto_3
    sget-object v0, Lengine/map/TiledMap;->spritesVector:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lt v9, v0, :cond_7

    .line 183
    const/4 v9, 0x0

    :goto_4
    sget-object v0, Lengine/map/TiledMap;->spritesVector:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lt v9, v0, :cond_8

    .line 188
    invoke-virtual {p0}, Lengine/map/TiledMap;->sorting()V

    .line 190
    sget v0, Lengine/map/TiledMap;->actualIdPlayer:I

    invoke-static {v0}, Lengine/map/TiledMap;->centerScreenToPlayer(I)V

    .line 207
    const/4 v0, 0x1

    iput-boolean v0, p0, Lengine/map/TiledMap;->initlevel:Z

    .line 208
    return-void

    .line 128
    .end local v9    # "i":I
    .end local v11    # "temp":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lengine/sprite/Sprite;>;"
    :catch_0
    move-exception v8

    .line 130
    .local v8, "e":Ljava/io/IOException;
    invoke-virtual {v8}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_0

    .line 147
    .end local v8    # "e":Ljava/io/IOException;
    .restart local v9    # "i":I
    :cond_2
    const/4 v12, 0x0

    .local v12, "x":I
    :goto_5
    sget-object v0, Lengine/map/TiledMap;->maskVector:Ljava/util/ArrayList;

    invoke-virtual {v0, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lt v12, v0, :cond_3

    .line 145
    add-int/lit8 v9, v9, 0x1

    goto :goto_1

    .line 151
    :cond_3
    sget-object v0, Lengine/map/TiledMap;->maskVector:Ljava/util/ArrayList;

    invoke-virtual {v0, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0, v12}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lengine/sprite/Tiled;

    invoke-virtual {v0}, Lengine/sprite/Tiled;->getId()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_5

    .line 152
    new-instance v0, Lengine/sprite/player/Serce;

    const/4 v1, 0x1

    invoke-static {v1}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v2

    sget-object v1, Lengine/map/TiledMap;->maskVector:Ljava/util/ArrayList;

    invoke-virtual {v1, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/ArrayList;

    invoke-virtual {v1, v12}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lengine/sprite/Tiled;

    .line 153
    invoke-virtual {v1}, Lengine/sprite/Tiled;->getMapColisionX()F

    move-result v3

    invoke-static {}, Lengine/cache/LoadMapBitmap;->getBitmapsSprite()Ljava/util/ArrayList;

    move-result-object v1

    const/4 v4, 0x1

    invoke-static {v4}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v4

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/ArrayList;

    const/4 v4, 0x0

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    int-to-float v1, v1

    sub-float/2addr v3, v1

    sget-object v1, Lengine/map/TiledMap;->maskVector:Ljava/util/ArrayList;

    invoke-virtual {v1, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/ArrayList;

    invoke-virtual {v1, v12}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lengine/sprite/Tiled;

    invoke-virtual {v1}, Lengine/sprite/Tiled;->getMapColisionY()F

    move-result v4

    .line 154
    sget-object v1, Lengine/map/TiledMap;->spritesVector:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v5

    sget-object v1, Lengine/map/TiledMap;->maskVector:Ljava/util/ArrayList;

    invoke-virtual {v1, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/ArrayList;

    invoke-virtual {v1, v12}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lengine/sprite/Tiled;

    invoke-virtual {v1}, Lengine/sprite/Tiled;->getId()I

    move-result v6

    move-object v1, p1

    move-object v7, p0

    .line 152
    invoke-direct/range {v0 .. v7}, Lengine/sprite/player/Serce;-><init>(Landroid/content/Context;IFFIILengine/map/TiledMap;)V

    sput-object v0, Lengine/map/TiledMap;->serce:Lengine/sprite/player/Serce;

    .line 155
    sget-object v0, Lengine/map/TiledMap;->spritesVector:Ljava/util/ArrayList;

    sget-object v1, Lengine/map/TiledMap;->serce:Lengine/sprite/player/Serce;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 147
    :cond_4
    :goto_6
    add-int/lit8 v12, v12, 0x1

    goto/16 :goto_5

    .line 157
    :cond_5
    sget-object v0, Lengine/map/TiledMap;->maskVector:Ljava/util/ArrayList;

    invoke-virtual {v0, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0, v12}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lengine/sprite/Tiled;

    invoke-virtual {v0}, Lengine/sprite/Tiled;->getId()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_4

    .line 158
    new-instance v0, Lengine/sprite/player/Rozum;

    const/4 v1, 0x2

    invoke-static {v1}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v2

    sget-object v1, Lengine/map/TiledMap;->maskVector:Ljava/util/ArrayList;

    invoke-virtual {v1, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/ArrayList;

    invoke-virtual {v1, v12}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lengine/sprite/Tiled;

    .line 159
    invoke-virtual {v1}, Lengine/sprite/Tiled;->getMapColisionX()F

    move-result v3

    invoke-static {}, Lengine/cache/LoadMapBitmap;->getBitmapsSprite()Ljava/util/ArrayList;

    move-result-object v1

    const/4 v4, 0x2

    invoke-static {v4}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v4

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/ArrayList;

    const/4 v4, 0x0

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    int-to-float v1, v1

    sub-float/2addr v3, v1

    sget-object v1, Lengine/map/TiledMap;->maskVector:Ljava/util/ArrayList;

    invoke-virtual {v1, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/ArrayList;

    invoke-virtual {v1, v12}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lengine/sprite/Tiled;

    invoke-virtual {v1}, Lengine/sprite/Tiled;->getMapColisionY()F

    move-result v4

    .line 160
    sget-object v1, Lengine/map/TiledMap;->spritesVector:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v5

    sget-object v1, Lengine/map/TiledMap;->maskVector:Ljava/util/ArrayList;

    invoke-virtual {v1, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/ArrayList;

    invoke-virtual {v1, v12}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lengine/sprite/Tiled;

    invoke-virtual {v1}, Lengine/sprite/Tiled;->getId()I

    move-result v6

    move-object v1, p1

    move-object v7, p0

    .line 158
    invoke-direct/range {v0 .. v7}, Lengine/sprite/player/Rozum;-><init>(Landroid/content/Context;IFFIILengine/map/TiledMap;)V

    sput-object v0, Lengine/map/TiledMap;->rozum:Lengine/sprite/player/Rozum;

    .line 161
    sget-object v0, Lengine/map/TiledMap;->spritesVector:Ljava/util/ArrayList;

    sget-object v1, Lengine/map/TiledMap;->rozum:Lengine/sprite/player/Rozum;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_6

    .line 169
    .end local v12    # "x":I
    .restart local v11    # "temp":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lengine/sprite/Sprite;>;"
    :cond_6
    invoke-virtual {v11, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lengine/sprite/Sprite;

    .line 171
    .local v10, "s":Lengine/sprite/Sprite;
    sget-object v0, Lengine/map/TiledMap;->spritesVector:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    invoke-virtual {v10, v0}, Lengine/sprite/Sprite;->setIdINVector(I)V

    .line 172
    sget-object v0, Lengine/map/TiledMap;->spritesVector:Ljava/util/ArrayList;

    invoke-virtual {v0, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 168
    add-int/lit8 v9, v9, 0x1

    goto/16 :goto_2

    .line 179
    .end local v10    # "s":Lengine/sprite/Sprite;
    :cond_7
    sget-object v0, Lengine/map/TiledMap;->spritesVector:Ljava/util/ArrayList;

    invoke-virtual {v0, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lengine/sprite/Sprite;

    invoke-virtual {v0}, Lengine/sprite/Sprite;->setIDEvent()V

    .line 178
    add-int/lit8 v9, v9, 0x1

    goto/16 :goto_3

    .line 184
    :cond_8
    sget-object v0, Lengine/map/TiledMap;->spritesVector:Ljava/util/ArrayList;

    invoke-virtual {v0, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lengine/sprite/Sprite;

    invoke-virtual {v0}, Lengine/sprite/Sprite;->getId()I

    move-result v0

    sget v1, Lengine/map/TiledMap;->actualIdPlayer:I

    if-ne v0, v1, :cond_9

    .line 185
    sput v9, Lengine/map/TiledMap;->actualIDID:I

    .line 183
    :cond_9
    add-int/lit8 v9, v9, 0x1

    goto/16 :goto_4
.end method

.method protected removeSprites()V
    .locals 3

    .prologue
    .line 236
    sget-object v1, Lengine/map/TiledMap;->spritesForRemove:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_0

    .line 239
    sget-object v1, Lengine/map/TiledMap;->spritesForRemove:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    .line 240
    return-void

    .line 236
    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lengine/sprite/Sprite;

    .line 237
    .local v0, "sprite":Lengine/sprite/Sprite;
    sget-object v2, Lengine/map/TiledMap;->spritesVectorErasable:Ljava/util/ArrayList;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    goto :goto_0
.end method

.method public sorting()V
    .locals 3

    .prologue
    .line 271
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 272
    .local v1, "lista":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    const/16 v2, 0x42

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 273
    const/16 v2, 0x3c

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 275
    const/4 v2, 0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 276
    const/4 v2, 0x2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 278
    const/16 v2, 0xc4

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 279
    const/16 v2, 0xc0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 280
    const/16 v2, 0xc1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 281
    const/16 v2, 0xbe

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 282
    const/16 v2, 0xbf

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 283
    const/16 v2, 0xc2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 284
    const/16 v2, 0xc3

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 286
    const/16 v2, 0x5e

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 287
    const/16 v2, 0x60

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 288
    const/16 v2, 0x5f

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 289
    const/16 v2, 0x61

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 291
    const/16 v2, 0x69

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 292
    const/16 v2, 0x6b

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 293
    const/16 v2, 0x6a

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 294
    const/16 v2, 0x6c

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 296
    const/16 v2, 0x62

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 297
    const/16 v2, 0x63

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 299
    const/4 v2, 0x0

    iput v2, p0, Lengine/map/TiledMap;->countsort:I

    .line 300
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-lt v0, v2, :cond_0

    .line 305
    return-void

    .line 303
    :cond_0
    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-direct {p0, v2}, Lengine/map/TiledMap;->sortElements(I)V

    .line 300
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method public update(I)V
    .locals 6
    .param p1, "elapsedTime"    # I

    .prologue
    .line 212
    sget-wide v2, Lengine/map/TiledMap;->TimeMap:J

    int-to-long v4, p1

    add-long/2addr v2, v4

    sput-wide v2, Lengine/map/TiledMap;->TimeMap:J

    .line 220
    sget-object v1, Lengine/map/TiledMap;->spritesVector:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/lit8 v0, v1, -0x1

    .local v0, "i":I
    :goto_0
    if-gez v0, :cond_1

    .line 224
    sget-object v1, Lengine/map/TiledMap;->spritesVectorErasable:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/lit8 v0, v1, -0x1

    :goto_1
    if-gez v0, :cond_2

    .line 229
    sget-boolean v1, Lengine/map/TiledMap;->pauseAction:Z

    if-nez v1, :cond_0

    sget v1, Lengine/map/TiledMap;->actualIDID:I

    invoke-static {v1}, Lengine/map/TiledMap;->centerScreenToPlayerUpdate(I)V

    .line 230
    :cond_0
    invoke-virtual {p0}, Lengine/map/TiledMap;->removeSprites()V

    .line 231
    return-void

    .line 221
    :cond_1
    sget-object v1, Lengine/map/TiledMap;->spritesVector:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lengine/sprite/Sprite;

    invoke-virtual {v1, p1, v0}, Lengine/sprite/Sprite;->update(II)V

    .line 220
    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    .line 225
    :cond_2
    sget-object v1, Lengine/map/TiledMap;->spritesVectorErasable:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lengine/sprite/Sprite;

    invoke-virtual {v1, p1, v0}, Lengine/sprite/Sprite;->update(II)V

    .line 224
    add-int/lit8 v0, v0, -0x1

    goto :goto_1
.end method
