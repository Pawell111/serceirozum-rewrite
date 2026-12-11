.class public Lengine/touchpanel/TouchPanelManagerGameOver;
.super Lengine/touchpanel/TouchPanel;
.source "TouchPanelManagerGameOver.java"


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

.field private background:Lengine/touchpanel/ImageElemet;

.field private final mgp2:Lengine/game/MainGamePanel;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lengine/game/MainGamePanel;)V
    .locals 13
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "mgp"    # Lengine/game/MainGamePanel;

    .prologue
    const/4 v4, 0x0

    .line 25
    invoke-direct {p0}, Lengine/touchpanel/TouchPanel;-><init>()V

    .line 26
    iput-object p1, p0, Lengine/touchpanel/TouchPanelManagerGameOver;->context:Landroid/content/Context;

    .line 27
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lengine/touchpanel/TouchPanelManagerGameOver;->arrButtons:Ljava/util/ArrayList;

    .line 28
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lengine/touchpanel/TouchPanelManagerGameOver;->arrElements:Ljava/util/ArrayList;

    .line 29
    iput-object p2, p0, Lengine/touchpanel/TouchPanelManagerGameOver;->mgp2:Lengine/game/MainGamePanel;

    .line 31
    new-instance v1, Lengine/touchpanel/ImageElemet;

    const v2, 0x7f020031

    invoke-direct {v1, v2, v4, v4, p1}, Lengine/touchpanel/ImageElemet;-><init>(IIILandroid/content/Context;)V

    iput-object v1, p0, Lengine/touchpanel/TouchPanelManagerGameOver;->background:Lengine/touchpanel/ImageElemet;

    .line 32
    iget-object v1, p0, Lengine/touchpanel/TouchPanelManagerGameOver;->background:Lengine/touchpanel/ImageElemet;

    sget v2, Lengine/game/logic/GameManager;->canvasW2:I

    iget-object v3, p0, Lengine/touchpanel/TouchPanelManagerGameOver;->background:Lengine/touchpanel/ImageElemet;

    iget-object v3, v3, Lengine/touchpanel/ImageElemet;->background:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    div-int/lit8 v3, v3, 0x2

    sub-int/2addr v2, v3

    iput v2, v1, Lengine/touchpanel/ImageElemet;->pxX:I

    .line 33
    iget-object v1, p0, Lengine/touchpanel/TouchPanelManagerGameOver;->background:Lengine/touchpanel/ImageElemet;

    sget v2, Lengine/game/logic/GameManager;->canvasH2:I

    iget-object v3, p0, Lengine/touchpanel/TouchPanelManagerGameOver;->background:Lengine/touchpanel/ImageElemet;

    iget-object v3, v3, Lengine/touchpanel/ImageElemet;->background:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    div-int/lit8 v3, v3, 0x2

    sub-int/2addr v2, v3

    iput v2, v1, Lengine/touchpanel/ImageElemet;->pxY:I

    .line 37
    new-instance v0, Lengine/touchpanel/TouchPanelManagerGameOver$1;

    const v2, 0x7f02005b

    const v3, 0x7f02005d

    move-object v1, p0

    move v5, v4

    move-object v6, p1

    invoke-direct/range {v0 .. v6}, Lengine/touchpanel/TouchPanelManagerGameOver$1;-><init>(Lengine/touchpanel/TouchPanelManagerGameOver;IIIILandroid/content/Context;)V

    .line 43
    .local v0, "menu":Lengine/touchpanel/ButtonEngine;
    iget-object v1, p0, Lengine/touchpanel/TouchPanelManagerGameOver;->background:Lengine/touchpanel/ImageElemet;

    iget v1, v1, Lengine/touchpanel/ImageElemet;->pxX:I

    iget-object v2, p0, Lengine/touchpanel/TouchPanelManagerGameOver;->background:Lengine/touchpanel/ImageElemet;

    iget v2, v2, Lengine/touchpanel/ImageElemet;->pxW:I

    div-int/lit8 v2, v2, 0x14

    add-int/2addr v1, v2

    iput v1, v0, Lengine/touchpanel/ButtonEngine;->pxX:I

    .line 44
    iget-object v1, p0, Lengine/touchpanel/TouchPanelManagerGameOver;->background:Lengine/touchpanel/ImageElemet;

    iget v1, v1, Lengine/touchpanel/ImageElemet;->pxY:I

    iget-object v2, p0, Lengine/touchpanel/TouchPanelManagerGameOver;->background:Lengine/touchpanel/ImageElemet;

    iget-object v2, v2, Lengine/touchpanel/ImageElemet;->background:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    add-int/2addr v1, v2

    iget-object v2, p0, Lengine/touchpanel/TouchPanelManagerGameOver;->background:Lengine/touchpanel/ImageElemet;

    iget-object v2, v2, Lengine/touchpanel/ImageElemet;->background:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    div-int/lit8 v2, v2, 0x6

    sub-int/2addr v1, v2

    iput v1, v0, Lengine/touchpanel/ButtonEngine;->pxY:I

    .line 48
    new-instance v5, Lengine/touchpanel/TouchPanelManagerGameOver$2;

    const v7, 0x7f02008e

    const v8, 0x7f02008f

    move-object v6, p0

    move v9, v4

    move v10, v4

    move-object v11, p1

    invoke-direct/range {v5 .. v11}, Lengine/touchpanel/TouchPanelManagerGameOver$2;-><init>(Lengine/touchpanel/TouchPanelManagerGameOver;IIIILandroid/content/Context;)V

    .line 55
    .local v5, "ranking":Lengine/touchpanel/ButtonEngine;
    iget-object v1, p0, Lengine/touchpanel/TouchPanelManagerGameOver;->background:Lengine/touchpanel/ImageElemet;

    iget v1, v1, Lengine/touchpanel/ImageElemet;->pxX:I

    iget-object v2, p0, Lengine/touchpanel/TouchPanelManagerGameOver;->background:Lengine/touchpanel/ImageElemet;

    iget-object v2, v2, Lengine/touchpanel/ImageElemet;->background:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    div-int/lit8 v2, v2, 0x4

    add-int/2addr v1, v2

    iget-object v2, p0, Lengine/touchpanel/TouchPanelManagerGameOver;->background:Lengine/touchpanel/ImageElemet;

    iget v2, v2, Lengine/touchpanel/ImageElemet;->pxW:I

    div-int/lit8 v2, v2, 0x1e

    add-int/2addr v1, v2

    iput v1, v5, Lengine/touchpanel/ButtonEngine;->pxX:I

    .line 56
    iget-object v1, p0, Lengine/touchpanel/TouchPanelManagerGameOver;->background:Lengine/touchpanel/ImageElemet;

    iget v1, v1, Lengine/touchpanel/ImageElemet;->pxY:I

    iget-object v2, p0, Lengine/touchpanel/TouchPanelManagerGameOver;->background:Lengine/touchpanel/ImageElemet;

    iget-object v2, v2, Lengine/touchpanel/ImageElemet;->background:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    add-int/2addr v1, v2

    iget-object v2, p0, Lengine/touchpanel/TouchPanelManagerGameOver;->background:Lengine/touchpanel/ImageElemet;

    iget-object v2, v2, Lengine/touchpanel/ImageElemet;->background:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    div-int/lit8 v2, v2, 0x6

    sub-int/2addr v1, v2

    iput v1, v5, Lengine/touchpanel/ButtonEngine;->pxY:I

    .line 60
    new-instance v6, Lengine/touchpanel/TouchPanelManagerGameOver$3;

    const v8, 0x7f020035

    const v9, 0x7f020036

    move-object v7, p0

    move v10, v4

    move v11, v4

    move-object v12, p1

    invoke-direct/range {v6 .. v12}, Lengine/touchpanel/TouchPanelManagerGameOver$3;-><init>(Lengine/touchpanel/TouchPanelManagerGameOver;IIIILandroid/content/Context;)V

    .line 67
    .local v6, "jeszczeraz":Lengine/touchpanel/ButtonEngine;
    iget-object v1, p0, Lengine/touchpanel/TouchPanelManagerGameOver;->background:Lengine/touchpanel/ImageElemet;

    iget v1, v1, Lengine/touchpanel/ImageElemet;->pxX:I

    iget-object v2, p0, Lengine/touchpanel/TouchPanelManagerGameOver;->background:Lengine/touchpanel/ImageElemet;

    iget-object v2, v2, Lengine/touchpanel/ImageElemet;->background:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    add-int/2addr v1, v2

    iget-object v2, p0, Lengine/touchpanel/TouchPanelManagerGameOver;->background:Lengine/touchpanel/ImageElemet;

    iget v2, v2, Lengine/touchpanel/ImageElemet;->pxW:I

    div-int/lit8 v2, v2, 0x3c

    add-int/2addr v1, v2

    iput v1, v6, Lengine/touchpanel/ButtonEngine;->pxX:I

    .line 68
    iget-object v1, p0, Lengine/touchpanel/TouchPanelManagerGameOver;->background:Lengine/touchpanel/ImageElemet;

    iget v1, v1, Lengine/touchpanel/ImageElemet;->pxY:I

    iget-object v2, p0, Lengine/touchpanel/TouchPanelManagerGameOver;->background:Lengine/touchpanel/ImageElemet;

    iget-object v2, v2, Lengine/touchpanel/ImageElemet;->background:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    add-int/2addr v1, v2

    iget-object v2, p0, Lengine/touchpanel/TouchPanelManagerGameOver;->background:Lengine/touchpanel/ImageElemet;

    iget-object v2, v2, Lengine/touchpanel/ImageElemet;->background:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    div-int/lit8 v2, v2, 0x6

    sub-int/2addr v1, v2

    iput v1, v6, Lengine/touchpanel/ButtonEngine;->pxY:I

    .line 76
    iget-object v1, p0, Lengine/touchpanel/TouchPanelManagerGameOver;->arrButtons:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 77
    iget-object v1, p0, Lengine/touchpanel/TouchPanelManagerGameOver;->arrButtons:Ljava/util/ArrayList;

    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 78
    iget-object v1, p0, Lengine/touchpanel/TouchPanelManagerGameOver;->arrButtons:Ljava/util/ArrayList;

    invoke-virtual {v1, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 80
    return-void
.end method

.method static synthetic access$0(Lengine/touchpanel/TouchPanelManagerGameOver;)Lengine/game/MainGamePanel;
    .locals 1

    .prologue
    .line 23
    iget-object v0, p0, Lengine/touchpanel/TouchPanelManagerGameOver;->mgp2:Lengine/game/MainGamePanel;

    return-object v0
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V
    .locals 5
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "paint"    # Landroid/graphics/Paint;

    .prologue
    .line 85
    iget-object v1, p0, Lengine/touchpanel/TouchPanelManagerGameOver;->background:Lengine/touchpanel/ImageElemet;

    invoke-virtual {v1, p1, p2}, Lengine/touchpanel/ImageElemet;->meDraw(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V

    .line 87
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v1, p0, Lengine/touchpanel/TouchPanelManagerGameOver;->arrElements:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lt v0, v1, :cond_0

    .line 91
    const/4 v0, 0x0

    :goto_1
    iget-object v1, p0, Lengine/touchpanel/TouchPanelManagerGameOver;->arrButtons:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lt v0, v1, :cond_1

    .line 95
    sget-object v1, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {p2, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 97
    const/4 v1, -0x1

    invoke-virtual {p2, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 98
    const/high16 v1, 0x42200000    # 40.0f

    invoke-virtual {p2, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 99
    const-string v1, "Niestety"

    sget v2, Lengine/game/logic/GameManager;->canvasW:I

    div-int/lit8 v2, v2, 0x2

    int-to-float v2, v2

    iget-object v3, p0, Lengine/touchpanel/TouchPanelManagerGameOver;->background:Lengine/touchpanel/ImageElemet;

    iget v3, v3, Lengine/touchpanel/ImageElemet;->pxY:I

    iget-object v4, p0, Lengine/touchpanel/TouchPanelManagerGameOver;->background:Lengine/touchpanel/ImageElemet;

    iget v4, v4, Lengine/touchpanel/ImageElemet;->pxH:I

    div-int/lit8 v4, v4, 0x4

    add-int/2addr v3, v4

    int-to-float v3, v3

    invoke-virtual {p1, v1, v2, v3, p2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 101
    const/high16 v1, 0x41a00000    # 20.0f

    invoke-virtual {p2, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 102
    const-string v1, "Nie uda\u0139\u201ao si\u00c4\u2122 zaliczy\u00c4\u2021 "

    sget v2, Lengine/game/logic/GameManager;->canvasW:I

    div-int/lit8 v2, v2, 0x2

    int-to-float v2, v2

    iget-object v3, p0, Lengine/touchpanel/TouchPanelManagerGameOver;->background:Lengine/touchpanel/ImageElemet;

    iget v3, v3, Lengine/touchpanel/ImageElemet;->pxY:I

    iget-object v4, p0, Lengine/touchpanel/TouchPanelManagerGameOver;->background:Lengine/touchpanel/ImageElemet;

    iget v4, v4, Lengine/touchpanel/ImageElemet;->pxH:I

    div-int/lit8 v4, v4, 0x2

    add-int/2addr v3, v4

    int-to-float v3, v3

    invoke-virtual {p1, v1, v2, v3, p2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 103
    const-string v1, "poziomu, spr\u0102\u0142buj ponownie"

    sget v2, Lengine/game/logic/GameManager;->canvasW:I

    div-int/lit8 v2, v2, 0x2

    int-to-float v2, v2

    iget-object v3, p0, Lengine/touchpanel/TouchPanelManagerGameOver;->background:Lengine/touchpanel/ImageElemet;

    iget v3, v3, Lengine/touchpanel/ImageElemet;->pxY:I

    iget-object v4, p0, Lengine/touchpanel/TouchPanelManagerGameOver;->background:Lengine/touchpanel/ImageElemet;

    iget v4, v4, Lengine/touchpanel/ImageElemet;->pxH:I

    div-int/lit8 v4, v4, 0x2

    add-int/2addr v3, v4

    iget-object v4, p0, Lengine/touchpanel/TouchPanelManagerGameOver;->background:Lengine/touchpanel/ImageElemet;

    iget v4, v4, Lengine/touchpanel/ImageElemet;->pxH:I

    div-int/lit8 v4, v4, 0x8

    add-int/2addr v3, v4

    int-to-float v3, v3

    invoke-virtual {p1, v1, v2, v3, p2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 107
    return-void

    .line 88
    :cond_0
    iget-object v1, p0, Lengine/touchpanel/TouchPanelManagerGameOver;->arrElements:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lengine/touchpanel/ImageElemet;

    invoke-virtual {v1, p1, p2}, Lengine/touchpanel/ImageElemet;->meDraw(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V

    .line 87
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 92
    :cond_1
    iget-object v1, p0, Lengine/touchpanel/TouchPanelManagerGameOver;->arrButtons:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lengine/touchpanel/ButtonEngine;

    invoke-virtual {v1, p1, p2}, Lengine/touchpanel/ButtonEngine;->meDraw(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V

    .line 91
    add-int/lit8 v0, v0, 0x1

    goto :goto_1
.end method

.method public touch(II)V
    .locals 2
    .param p1, "touchPxX"    # I
    .param p2, "touchPxY"    # I

    .prologue
    .line 111
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v1, p0, Lengine/touchpanel/TouchPanelManagerGameOver;->arrButtons:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lt v0, v1, :cond_0

    .line 114
    return-void

    .line 112
    :cond_0
    iget-object v1, p0, Lengine/touchpanel/TouchPanelManagerGameOver;->arrButtons:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lengine/touchpanel/ButtonEngine;

    invoke-virtual {v1, p1, p2}, Lengine/touchpanel/ButtonEngine;->action(II)V

    .line 111
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method public touchPress(II)V
    .locals 2
    .param p1, "touchPxX"    # I
    .param p2, "touchPxY"    # I

    .prologue
    .line 126
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v1, p0, Lengine/touchpanel/TouchPanelManagerGameOver;->arrButtons:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lt v0, v1, :cond_0

    .line 129
    return-void

    .line 127
    :cond_0
    iget-object v1, p0, Lengine/touchpanel/TouchPanelManagerGameOver;->arrButtons:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lengine/touchpanel/ButtonEngine;

    invoke-virtual {v1, p1, p2}, Lengine/touchpanel/ButtonEngine;->actionPress(II)V

    .line 126
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method public touchUp(II)V
    .locals 2
    .param p1, "touchPxX"    # I
    .param p2, "touchPxY"    # I

    .prologue
    .line 119
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v1, p0, Lengine/touchpanel/TouchPanelManagerGameOver;->arrButtons:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lt v0, v1, :cond_0

    .line 122
    return-void

    .line 120
    :cond_0
    iget-object v1, p0, Lengine/touchpanel/TouchPanelManagerGameOver;->arrButtons:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lengine/touchpanel/ButtonEngine;

    invoke-virtual {v1, p1, p2}, Lengine/touchpanel/ButtonEngine;->actionUp(II)V

    .line 119
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method
