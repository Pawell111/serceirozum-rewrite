.class public Lengine/touchpanel/TouchPanelManager;
.super Lengine/touchpanel/TouchPanel;
.source "TouchPanelManager.java"


# instance fields
.field private arrButtons:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Lengine/touchpanel/ButtonEngine;",
            ">;"
        }
    .end annotation
.end field

.field private arrElements:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Lengine/touchpanel/ImageElemet;",
            ">;"
        }
    .end annotation
.end field

.field belka:Lengine/touchpanel/ImageElemet;

.field d:Ljava/util/Date;

.field df:Ljava/text/SimpleDateFormat;

.field hours:I

.field private final mgp2:Lengine/game/MainGamePanel;

.field minutes:I

.field rozum:Lengine/touchpanel/ButtonPlayer;

.field seconds:I

.field serce:Lengine/touchpanel/ButtonPlayer;

.field timeBg:Lengine/touchpanel/ImageElemet;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lengine/game/MainGamePanel;)V
    .locals 8
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "mgp"    # Lengine/game/MainGamePanel;

    .prologue
    .line 34
    invoke-direct {p0}, Lengine/touchpanel/TouchPanel;-><init>()V

    .line 28
    const/4 v1, 0x0

    iput v1, p0, Lengine/touchpanel/TouchPanelManager;->seconds:I

    .line 29
    const/4 v1, 0x0

    iput v1, p0, Lengine/touchpanel/TouchPanelManager;->minutes:I

    .line 30
    const/4 v1, 0x0

    iput v1, p0, Lengine/touchpanel/TouchPanelManager;->hours:I

    .line 35
    iput-object p1, p0, Lengine/touchpanel/TouchPanelManager;->context:Landroid/content/Context;

    .line 36
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lengine/touchpanel/TouchPanelManager;->arrButtons:Ljava/util/ArrayList;

    .line 37
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lengine/touchpanel/TouchPanelManager;->arrElements:Ljava/util/ArrayList;

    .line 38
    iput-object p2, p0, Lengine/touchpanel/TouchPanelManager;->mgp2:Lengine/game/MainGamePanel;

    .line 40
    new-instance v1, Ljava/text/SimpleDateFormat;

    const-string v2, "mm\':\'ss"

    invoke-direct {v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    iput-object v1, p0, Lengine/touchpanel/TouchPanelManager;->df:Ljava/text/SimpleDateFormat;

    .line 41
    new-instance v1, Ljava/util/Date;

    invoke-direct {v1}, Ljava/util/Date;-><init>()V

    iput-object v1, p0, Lengine/touchpanel/TouchPanelManager;->d:Ljava/util/Date;

    .line 42
    new-instance v0, Lengine/touchpanel/TouchPanelManager$1;

    const v2, 0x7f0200b4

    const v3, 0x7f0200b5

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v1, p0

    move-object v6, p1

    invoke-direct/range {v0 .. v6}, Lengine/touchpanel/TouchPanelManager$1;-><init>(Lengine/touchpanel/TouchPanelManager;IIIILandroid/content/Context;)V

    iput-object v0, p0, Lengine/touchpanel/TouchPanelManager;->serce:Lengine/touchpanel/ButtonPlayer;

    .line 56
    new-instance v0, Lengine/touchpanel/TouchPanelManager$2;

    const v2, 0x7f020096

    const v3, 0x7f020097

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v1, p0

    move-object v6, p1

    invoke-direct/range {v0 .. v6}, Lengine/touchpanel/TouchPanelManager$2;-><init>(Lengine/touchpanel/TouchPanelManager;IIIILandroid/content/Context;)V

    iput-object v0, p0, Lengine/touchpanel/TouchPanelManager;->rozum:Lengine/touchpanel/ButtonPlayer;

    .line 67
    iget-object v1, p0, Lengine/touchpanel/TouchPanelManager;->rozum:Lengine/touchpanel/ButtonPlayer;

    sget v2, Lengine/game/logic/GameManager;->canvasW:I

    iget-object v3, p0, Lengine/touchpanel/TouchPanelManager;->rozum:Lengine/touchpanel/ButtonPlayer;

    iget-object v3, v3, Lengine/touchpanel/ButtonPlayer;->background:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    sub-int/2addr v2, v3

    iput v2, v1, Lengine/touchpanel/ButtonPlayer;->pxX:I

    .line 70
    sget v1, Lengine/map/TiledMap;->actualIdPlayer:I

    const/4 v2, 0x2

    if-ne v1, v2, :cond_0

    .line 71
    iget-object v1, p0, Lengine/touchpanel/TouchPanelManager;->rozum:Lengine/touchpanel/ButtonPlayer;

    const/4 v2, 0x1

    iput-boolean v2, v1, Lengine/touchpanel/ButtonPlayer;->push:Z

    .line 75
    :goto_0
    new-instance v0, Lengine/touchpanel/TouchPanelManager$3;

    const v2, 0x7f020078

    const v3, 0x7f020078

    sget v1, Lengine/game/logic/GameManager;->canvasW:I

    div-int/lit8 v1, v1, 0x2

    add-int/lit8 v4, v1, 0x19

    const/4 v5, 0x0

    move-object v1, p0

    move-object v6, p1

    invoke-direct/range {v0 .. v6}, Lengine/touchpanel/TouchPanelManager$3;-><init>(Lengine/touchpanel/TouchPanelManager;IIIILandroid/content/Context;)V

    .line 85
    .local v0, "pause":Lengine/touchpanel/ButtonEngine;
    new-instance v1, Lengine/touchpanel/ImageElemet;

    const v2, 0x7f0200db

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, -0x1

    const/4 v6, -0x1

    move-object v7, p1

    invoke-direct/range {v1 .. v7}, Lengine/touchpanel/ImageElemet;-><init>(IIIIILandroid/content/Context;)V

    iput-object v1, p0, Lengine/touchpanel/TouchPanelManager;->belka:Lengine/touchpanel/ImageElemet;

    .line 86
    iget-object v1, p0, Lengine/touchpanel/TouchPanelManager;->belka:Lengine/touchpanel/ImageElemet;

    sget v2, Lengine/game/logic/GameManager;->canvasW:I

    iput v2, v1, Lengine/touchpanel/ImageElemet;->pxW:I

    .line 87
    iget-object v1, p0, Lengine/touchpanel/TouchPanelManager;->belka:Lengine/touchpanel/ImageElemet;

    const v2, 0x7f0200db

    invoke-virtual {v1, v2}, Lengine/touchpanel/ImageElemet;->creatBackground(I)V

    .line 89
    new-instance v1, Lengine/touchpanel/ImageElemet;

    const v2, 0x7f0200da

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, -0x1

    const/4 v6, -0x1

    move-object v7, p1

    invoke-direct/range {v1 .. v7}, Lengine/touchpanel/ImageElemet;-><init>(IIIIILandroid/content/Context;)V

    iput-object v1, p0, Lengine/touchpanel/TouchPanelManager;->timeBg:Lengine/touchpanel/ImageElemet;

    .line 90
    iget-object v1, p0, Lengine/touchpanel/TouchPanelManager;->timeBg:Lengine/touchpanel/ImageElemet;

    sget v2, Lengine/game/logic/GameManager;->canvasW2:I

    sget v3, Lengine/game/logic/GameManager;->canvasW2:I

    div-int/lit8 v3, v3, 0x4

    add-int/2addr v2, v3

    iput v2, v1, Lengine/touchpanel/ImageElemet;->pxX:I

    .line 91
    iget-object v1, p0, Lengine/touchpanel/TouchPanelManager;->timeBg:Lengine/touchpanel/ImageElemet;

    iget-object v2, p0, Lengine/touchpanel/TouchPanelManager;->belka:Lengine/touchpanel/ImageElemet;

    iget v2, v2, Lengine/touchpanel/ImageElemet;->pxH:I

    div-int/lit8 v2, v2, 0x2

    iget-object v3, p0, Lengine/touchpanel/TouchPanelManager;->timeBg:Lengine/touchpanel/ImageElemet;

    iget v3, v3, Lengine/touchpanel/ImageElemet;->pxH:I

    div-int/lit8 v3, v3, 0x2

    sub-int/2addr v2, v3

    iput v2, v1, Lengine/touchpanel/ImageElemet;->pxY:I

    .line 93
    iget-object v1, p0, Lengine/touchpanel/TouchPanelManager;->belka:Lengine/touchpanel/ImageElemet;

    iget v1, v1, Lengine/touchpanel/ImageElemet;->pxH:I

    sput v1, Lengine/map/TiledMap;->startMapY:I

    .line 94
    iget-object v1, p0, Lengine/touchpanel/TouchPanelManager;->rozum:Lengine/touchpanel/ButtonPlayer;

    iget v1, v1, Lengine/touchpanel/ButtonPlayer;->pxH:I

    sput v1, Lengine/map/TiledMap;->startMapYTouch:I

    .line 100
    iget-object v1, p0, Lengine/touchpanel/TouchPanelManager;->arrButtons:Ljava/util/ArrayList;

    iget-object v2, p0, Lengine/touchpanel/TouchPanelManager;->serce:Lengine/touchpanel/ButtonPlayer;

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 101
    iget-object v1, p0, Lengine/touchpanel/TouchPanelManager;->arrButtons:Ljava/util/ArrayList;

    iget-object v2, p0, Lengine/touchpanel/TouchPanelManager;->rozum:Lengine/touchpanel/ButtonPlayer;

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 102
    iget-object v1, p0, Lengine/touchpanel/TouchPanelManager;->arrButtons:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 105
    iget-object v1, p0, Lengine/touchpanel/TouchPanelManager;->arrElements:Ljava/util/ArrayList;

    iget-object v2, p0, Lengine/touchpanel/TouchPanelManager;->belka:Lengine/touchpanel/ImageElemet;

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 106
    iget-object v1, p0, Lengine/touchpanel/TouchPanelManager;->arrElements:Ljava/util/ArrayList;

    iget-object v2, p0, Lengine/touchpanel/TouchPanelManager;->timeBg:Lengine/touchpanel/ImageElemet;

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 108
    return-void

    .line 73
    .end local v0    # "pause":Lengine/touchpanel/ButtonEngine;
    :cond_0
    iget-object v1, p0, Lengine/touchpanel/TouchPanelManager;->serce:Lengine/touchpanel/ButtonPlayer;

    const/4 v2, 0x1

    iput-boolean v2, v1, Lengine/touchpanel/ButtonPlayer;->push:Z

    goto/16 :goto_0
.end method

.method static synthetic access$0(Lengine/touchpanel/TouchPanelManager;)Lengine/game/MainGamePanel;
    .locals 1

    .prologue
    .line 25
    iget-object v0, p0, Lengine/touchpanel/TouchPanelManager;->mgp2:Lengine/game/MainGamePanel;

    return-object v0
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V
    .locals 9
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "paint"    # Landroid/graphics/Paint;

    .prologue
    const/16 v8, 0x2724

    const/4 v7, 0x1

    const/4 v6, 0x0

    .line 112
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v1, p0, Lengine/touchpanel/TouchPanelManager;->arrElements:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lt v0, v1, :cond_0

    .line 116
    const/4 v0, 0x0

    :goto_1
    iget-object v1, p0, Lengine/touchpanel/TouchPanelManager;->arrButtons:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lt v0, v1, :cond_1

    .line 120
    const/4 v1, -0x1

    invoke-virtual {p2, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 121
    const/high16 v1, 0x41900000    # 18.0f

    invoke-virtual {p2, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 122
    sget-object v1, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {p2, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 123
    iget-object v1, p0, Lengine/touchpanel/TouchPanelManager;->d:Ljava/util/Date;

    sget-wide v2, Lengine/map/TiledMap;->TimeMap:J

    invoke-virtual {v1, v2, v3}, Ljava/util/Date;->setTime(J)V

    .line 124
    iget-object v1, p0, Lengine/touchpanel/TouchPanelManager;->df:Ljava/text/SimpleDateFormat;

    iget-object v2, p0, Lengine/touchpanel/TouchPanelManager;->d:Ljava/util/Date;

    invoke-virtual {v1, v2}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v1

    sget v2, Lengine/game/logic/GameManager;->canvasW2:I

    sget v3, Lengine/game/logic/GameManager;->canvasW2:I

    div-int/lit8 v3, v3, 0x4

    add-int/2addr v2, v3

    iget-object v3, p0, Lengine/touchpanel/TouchPanelManager;->timeBg:Lengine/touchpanel/ImageElemet;

    iget v3, v3, Lengine/touchpanel/ImageElemet;->pxW:I

    div-int/lit8 v3, v3, 0x2

    add-int/2addr v2, v3

    int-to-float v2, v2

    iget-object v3, p0, Lengine/touchpanel/TouchPanelManager;->belka:Lengine/touchpanel/ImageElemet;

    iget v3, v3, Lengine/touchpanel/ImageElemet;->pxH:I

    iget-object v4, p0, Lengine/touchpanel/TouchPanelManager;->belka:Lengine/touchpanel/ImageElemet;

    iget v4, v4, Lengine/touchpanel/ImageElemet;->pxH:I

    div-int/lit8 v4, v4, 0x4

    sub-int/2addr v3, v4

    int-to-float v3, v3

    invoke-virtual {p1, v1, v2, v3, p2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 126
    const/4 v0, 0x0

    :goto_2
    sget-object v1, Lengine/sprite/player/Player;->arrayKey:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lt v0, v1, :cond_2

    .line 134
    const/4 v0, 0x0

    :goto_3
    sget-object v1, Lengine/sprite/player/Player;->tabNumber:[Z

    array-length v1, v1

    if-lt v0, v1, :cond_3

    .line 144
    const/4 v0, 0x0

    :goto_4
    sget-object v1, Lengine/sprite/player/Player;->staff:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lt v0, v1, :cond_5

    .line 155
    return-void

    .line 113
    :cond_0
    iget-object v1, p0, Lengine/touchpanel/TouchPanelManager;->arrElements:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lengine/touchpanel/ImageElemet;

    invoke-virtual {v1, p1, p2}, Lengine/touchpanel/ImageElemet;->meDraw(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V

    .line 112
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 117
    :cond_1
    iget-object v1, p0, Lengine/touchpanel/TouchPanelManager;->arrButtons:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lengine/touchpanel/ButtonEngine;

    invoke-virtual {v1, p1, p2}, Lengine/touchpanel/ButtonEngine;->meDraw(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V

    .line 116
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 128
    :cond_2
    invoke-static {}, Lengine/cache/LoadMapBitmap;->getBitmapsSprite()Ljava/util/ArrayList;

    move-result-object v2

    sget-object v1, Lengine/sprite/player/Player;->arrayKeyMini:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/ArrayList;

    invoke-virtual {v1, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Bitmap;

    .line 129
    iget-object v2, p0, Lengine/touchpanel/TouchPanelManager;->serce:Lengine/touchpanel/ButtonPlayer;

    iget v2, v2, Lengine/touchpanel/ButtonPlayer;->pxX:I

    iget-object v3, p0, Lengine/touchpanel/TouchPanelManager;->serce:Lengine/touchpanel/ButtonPlayer;

    iget v3, v3, Lengine/touchpanel/ButtonPlayer;->pxW:I

    add-int/2addr v2, v3

    add-int/lit8 v3, v2, 0x3

    invoke-static {}, Lengine/cache/LoadMapBitmap;->getBitmapsSprite()Ljava/util/ArrayList;

    move-result-object v4

    sget-object v2, Lengine/sprite/player/Player;->arrayKeyMini:Ljava/util/ArrayList;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    add-int/lit8 v2, v2, 0x2

    mul-int/2addr v2, v0

    add-int/2addr v2, v3

    int-to-float v3, v2

    .line 130
    iget-object v2, p0, Lengine/touchpanel/TouchPanelManager;->belka:Lengine/touchpanel/ImageElemet;

    iget v2, v2, Lengine/touchpanel/ImageElemet;->pxH:I

    div-int/lit8 v4, v2, 0x2

    invoke-static {}, Lengine/cache/LoadMapBitmap;->getBitmapsSprite()Ljava/util/ArrayList;

    move-result-object v5

    sget-object v2, Lengine/sprite/player/Player;->arrayKeyMini:Ljava/util/ArrayList;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-virtual {v5, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    sub-int v2, v4, v2

    int-to-float v2, v2

    .line 127
    invoke-virtual {p1, v1, v3, v2, p2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 126
    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_2

    .line 135
    :cond_3
    sget-object v1, Lengine/sprite/player/Player;->tabNumber:[Z

    aget-boolean v1, v1, v0

    if-eqz v1, :cond_4

    .line 137
    invoke-static {}, Lengine/cache/LoadMapBitmap;->getBitmapsSprite()Ljava/util/ArrayList;

    move-result-object v1

    .line 138
    sget-object v2, Lengine/cache/StaticIDMap;->NumberVal:[I

    aget v2, v2, v0

    add-int/lit16 v2, v2, 0x2724

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v2

    .line 137
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/ArrayList;

    .line 138
    invoke-virtual {v1, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Bitmap;

    invoke-static {}, Lengine/cache/LoadMapBitmap;->getBitmapsSprite()Ljava/util/ArrayList;

    move-result-object v2

    .line 139
    invoke-static {v8}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v3

    .line 138
    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    .line 139
    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    mul-int/2addr v2, v0

    iget-object v3, p0, Lengine/touchpanel/TouchPanelManager;->serce:Lengine/touchpanel/ButtonPlayer;

    iget-object v3, v3, Lengine/touchpanel/ButtonPlayer;->background:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    add-int/2addr v3, v2

    invoke-static {}, Lengine/cache/LoadMapBitmap;->getBitmapsSprite()Ljava/util/ArrayList;

    move-result-object v2

    sget-object v4, Lengine/cache/LoadMapBitmap;->idKeyMiniCzerwony:Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    add-int/lit8 v2, v2, 0x4

    mul-int/lit8 v2, v2, 0x4

    add-int/2addr v2, v3

    add-int/lit8 v2, v2, 0x5

    int-to-float v3, v2

    iget-object v2, p0, Lengine/touchpanel/TouchPanelManager;->belka:Lengine/touchpanel/ImageElemet;

    iget-object v2, v2, Lengine/touchpanel/ImageElemet;->background:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    div-int/lit8 v4, v2, 0x2

    invoke-static {}, Lengine/cache/LoadMapBitmap;->getBitmapsSprite()Ljava/util/ArrayList;

    move-result-object v2

    .line 140
    invoke-static {v8}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v5

    .line 139
    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    .line 140
    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    sub-int v2, v4, v2

    int-to-float v2, v2

    .line 136
    invoke-virtual {p1, v1, v3, v2, p2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 134
    :cond_4
    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_3

    .line 145
    :cond_5
    sget-object v1, Lengine/sprite/player/Player;->staff:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const/16 v2, 0x85

    if-lt v1, v2, :cond_6

    sget-object v1, Lengine/sprite/player/Player;->staff:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const/16 v2, 0x8d

    if-le v1, v2, :cond_7

    .line 148
    :cond_6
    invoke-static {}, Lengine/cache/LoadMapBitmap;->getBitmapsSprite()Ljava/util/ArrayList;

    move-result-object v2

    sget-object v1, Lengine/sprite/player/Player;->staffid:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/ArrayList;

    invoke-virtual {v1, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Bitmap;

    .line 149
    invoke-static {}, Lengine/cache/LoadMapBitmap;->getBitmapsSprite()Ljava/util/ArrayList;

    move-result-object v3

    sget-object v2, Lengine/sprite/player/Player;->staffid:Ljava/util/ArrayList;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    mul-int/2addr v2, v0

    iget-object v3, p0, Lengine/touchpanel/TouchPanelManager;->serce:Lengine/touchpanel/ButtonPlayer;

    iget-object v3, v3, Lengine/touchpanel/ButtonPlayer;->background:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    add-int/2addr v3, v2

    invoke-static {}, Lengine/cache/LoadMapBitmap;->getBitmapsSprite()Ljava/util/ArrayList;

    move-result-object v2

    sget-object v4, Lengine/cache/LoadMapBitmap;->idKeyMiniCzerwony:Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    add-int/lit8 v2, v2, 0x4

    mul-int/lit8 v2, v2, 0x4

    add-int/2addr v2, v3

    add-int/lit8 v2, v2, 0x5

    int-to-float v3, v2

    .line 150
    iget-object v2, p0, Lengine/touchpanel/TouchPanelManager;->belka:Lengine/touchpanel/ImageElemet;

    iget-object v2, v2, Lengine/touchpanel/ImageElemet;->background:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    div-int/lit8 v4, v2, 0x2

    invoke-static {}, Lengine/cache/LoadMapBitmap;->getBitmapsSprite()Ljava/util/ArrayList;

    move-result-object v5

    sget-object v2, Lengine/sprite/player/Player;->staffid:Ljava/util/ArrayList;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-virtual {v5, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    sub-int v2, v4, v2

    int-to-float v2, v2

    .line 147
    invoke-virtual {p1, v1, v3, v2, p2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 144
    :cond_7
    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_4
.end method

.method public touch(II)V
    .locals 2
    .param p1, "touchPxX"    # I
    .param p2, "touchPxY"    # I

    .prologue
    .line 159
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v1, p0, Lengine/touchpanel/TouchPanelManager;->arrButtons:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lt v0, v1, :cond_0

    .line 163
    return-void

    .line 160
    :cond_0
    iget-object v1, p0, Lengine/touchpanel/TouchPanelManager;->arrButtons:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lengine/touchpanel/ButtonEngine;

    invoke-virtual {v1, p1, p2}, Lengine/touchpanel/ButtonEngine;->action(II)V

    .line 159
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method public touchPress(II)V
    .locals 2
    .param p1, "touchPxX"    # I
    .param p2, "touchPxY"    # I

    .prologue
    .line 174
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v1, p0, Lengine/touchpanel/TouchPanelManager;->arrButtons:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lt v0, v1, :cond_0

    .line 177
    return-void

    .line 175
    :cond_0
    iget-object v1, p0, Lengine/touchpanel/TouchPanelManager;->arrButtons:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lengine/touchpanel/ButtonEngine;

    invoke-virtual {v1, p1, p2}, Lengine/touchpanel/ButtonEngine;->actionPress(II)V

    .line 174
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method public touchUp(II)V
    .locals 2
    .param p1, "touchPxX"    # I
    .param p2, "touchPxY"    # I

    .prologue
    .line 167
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v1, p0, Lengine/touchpanel/TouchPanelManager;->arrButtons:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lt v0, v1, :cond_0

    .line 170
    return-void

    .line 168
    :cond_0
    iget-object v1, p0, Lengine/touchpanel/TouchPanelManager;->arrButtons:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lengine/touchpanel/ButtonEngine;

    invoke-virtual {v1, p1, p2}, Lengine/touchpanel/ButtonEngine;->actionUp(II)V

    .line 167
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method
