.class public Lengine/touchpanel/TouchPanelManagerPause;
.super Lengine/touchpanel/TouchPanel;
.source "TouchPanelManagerPause.java"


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
    .locals 10
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "mgp"    # Lengine/game/MainGamePanel;

    .prologue
    .line 23
    invoke-direct {p0}, Lengine/touchpanel/TouchPanel;-><init>()V

    .line 24
    iput-object p1, p0, Lengine/touchpanel/TouchPanelManagerPause;->context:Landroid/content/Context;

    .line 25
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    iput-object v4, p0, Lengine/touchpanel/TouchPanelManagerPause;->arrButtons:Ljava/util/ArrayList;

    .line 26
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    iput-object v4, p0, Lengine/touchpanel/TouchPanelManagerPause;->arrElements:Ljava/util/ArrayList;

    .line 27
    iput-object p2, p0, Lengine/touchpanel/TouchPanelManagerPause;->mgp2:Lengine/game/MainGamePanel;

    .line 29
    new-instance v4, Lengine/touchpanel/ImageElemet;

    const v5, 0x7f020031

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-direct {v4, v5, v6, v7, p1}, Lengine/touchpanel/ImageElemet;-><init>(IIILandroid/content/Context;)V

    iput-object v4, p0, Lengine/touchpanel/TouchPanelManagerPause;->background:Lengine/touchpanel/ImageElemet;

    .line 30
    iget-object v4, p0, Lengine/touchpanel/TouchPanelManagerPause;->background:Lengine/touchpanel/ImageElemet;

    sget v5, Lengine/game/logic/GameManager;->canvasW2:I

    iget-object v6, p0, Lengine/touchpanel/TouchPanelManagerPause;->background:Lengine/touchpanel/ImageElemet;

    iget-object v6, v6, Lengine/touchpanel/ImageElemet;->background:Landroid/graphics/Bitmap;

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v6

    div-int/lit8 v6, v6, 0x2

    sub-int/2addr v5, v6

    iput v5, v4, Lengine/touchpanel/ImageElemet;->pxX:I

    .line 31
    iget-object v4, p0, Lengine/touchpanel/TouchPanelManagerPause;->background:Lengine/touchpanel/ImageElemet;

    sget v5, Lengine/game/logic/GameManager;->canvasH2:I

    iget-object v6, p0, Lengine/touchpanel/TouchPanelManagerPause;->background:Lengine/touchpanel/ImageElemet;

    iget-object v6, v6, Lengine/touchpanel/ImageElemet;->background:Landroid/graphics/Bitmap;

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    div-int/lit8 v6, v6, 0x2

    sub-int/2addr v5, v6

    iput v5, v4, Lengine/touchpanel/ImageElemet;->pxY:I

    .line 35
    new-instance v0, Lengine/touchpanel/TouchPanelManagerPause$1;

    const v2, 0x7f02005b

    const v3, 0x7f02005d

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v1, p0

    move-object v6, p1

    invoke-direct/range {v0 .. v6}, Lengine/touchpanel/TouchPanelManagerPause$1;-><init>(Lengine/touchpanel/TouchPanelManagerPause;IIIILandroid/content/Context;)V

    .line 41
    .local v0, "menu":Lengine/touchpanel/ButtonEngine;
    iget-object v4, p0, Lengine/touchpanel/TouchPanelManagerPause;->background:Lengine/touchpanel/ImageElemet;

    iget v4, v4, Lengine/touchpanel/ImageElemet;->pxX:I

    iget-object v5, p0, Lengine/touchpanel/TouchPanelManagerPause;->background:Lengine/touchpanel/ImageElemet;

    iget v5, v5, Lengine/touchpanel/ImageElemet;->pxW:I

    div-int/lit8 v5, v5, 0x14

    add-int/2addr v4, v5

    iput v4, v0, Lengine/touchpanel/ButtonEngine;->pxX:I

    .line 42
    iget-object v4, p0, Lengine/touchpanel/TouchPanelManagerPause;->background:Lengine/touchpanel/ImageElemet;

    iget v4, v4, Lengine/touchpanel/ImageElemet;->pxY:I

    iget-object v5, p0, Lengine/touchpanel/TouchPanelManagerPause;->background:Lengine/touchpanel/ImageElemet;

    iget-object v5, v5, Lengine/touchpanel/ImageElemet;->background:Landroid/graphics/Bitmap;

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    add-int/2addr v4, v5

    iget-object v5, p0, Lengine/touchpanel/TouchPanelManagerPause;->background:Lengine/touchpanel/ImageElemet;

    iget-object v5, v5, Lengine/touchpanel/ImageElemet;->background:Landroid/graphics/Bitmap;

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    div-int/lit8 v5, v5, 0x6

    sub-int/2addr v4, v5

    iput v4, v0, Lengine/touchpanel/ButtonEngine;->pxY:I

    .line 46
    new-instance v1, Lengine/touchpanel/TouchPanelManagerPause$2;

    const v3, 0x7f02008e

    const v4, 0x7f02008f

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v2, p0

    move-object v7, p1

    invoke-direct/range {v1 .. v7}, Lengine/touchpanel/TouchPanelManagerPause$2;-><init>(Lengine/touchpanel/TouchPanelManagerPause;IIIILandroid/content/Context;)V

    .line 53
    .local v1, "ranking":Lengine/touchpanel/ButtonEngine;
    iget-object v4, p0, Lengine/touchpanel/TouchPanelManagerPause;->background:Lengine/touchpanel/ImageElemet;

    iget v4, v4, Lengine/touchpanel/ImageElemet;->pxX:I

    iget-object v5, p0, Lengine/touchpanel/TouchPanelManagerPause;->background:Lengine/touchpanel/ImageElemet;

    iget-object v5, v5, Lengine/touchpanel/ImageElemet;->background:Landroid/graphics/Bitmap;

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    div-int/lit8 v5, v5, 0x4

    add-int/2addr v4, v5

    iget-object v5, p0, Lengine/touchpanel/TouchPanelManagerPause;->background:Lengine/touchpanel/ImageElemet;

    iget v5, v5, Lengine/touchpanel/ImageElemet;->pxW:I

    div-int/lit8 v5, v5, 0x1e

    add-int/2addr v4, v5

    iput v4, v1, Lengine/touchpanel/ButtonEngine;->pxX:I

    .line 54
    iget-object v4, p0, Lengine/touchpanel/TouchPanelManagerPause;->background:Lengine/touchpanel/ImageElemet;

    iget v4, v4, Lengine/touchpanel/ImageElemet;->pxY:I

    iget-object v5, p0, Lengine/touchpanel/TouchPanelManagerPause;->background:Lengine/touchpanel/ImageElemet;

    iget-object v5, v5, Lengine/touchpanel/ImageElemet;->background:Landroid/graphics/Bitmap;

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    add-int/2addr v4, v5

    iget-object v5, p0, Lengine/touchpanel/TouchPanelManagerPause;->background:Lengine/touchpanel/ImageElemet;

    iget-object v5, v5, Lengine/touchpanel/ImageElemet;->background:Landroid/graphics/Bitmap;

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    div-int/lit8 v5, v5, 0x6

    sub-int/2addr v4, v5

    iput v4, v1, Lengine/touchpanel/ButtonEngine;->pxY:I

    .line 58
    new-instance v2, Lengine/touchpanel/TouchPanelManagerPause$3;

    const v4, 0x7f020035

    const v5, 0x7f020036

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v3, p0

    move-object v8, p1

    invoke-direct/range {v2 .. v8}, Lengine/touchpanel/TouchPanelManagerPause$3;-><init>(Lengine/touchpanel/TouchPanelManagerPause;IIIILandroid/content/Context;)V

    .line 65
    .local v2, "jeszczeraz":Lengine/touchpanel/ButtonEngine;
    iget-object v4, p0, Lengine/touchpanel/TouchPanelManagerPause;->background:Lengine/touchpanel/ImageElemet;

    iget v4, v4, Lengine/touchpanel/ImageElemet;->pxX:I

    iget-object v5, p0, Lengine/touchpanel/TouchPanelManagerPause;->background:Lengine/touchpanel/ImageElemet;

    iget-object v5, v5, Lengine/touchpanel/ImageElemet;->background:Landroid/graphics/Bitmap;

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    div-int/lit8 v5, v5, 0x2

    add-int/2addr v4, v5

    iget-object v5, p0, Lengine/touchpanel/TouchPanelManagerPause;->background:Lengine/touchpanel/ImageElemet;

    iget v5, v5, Lengine/touchpanel/ImageElemet;->pxW:I

    div-int/lit8 v5, v5, 0x3c

    add-int/2addr v4, v5

    iput v4, v2, Lengine/touchpanel/ButtonEngine;->pxX:I

    .line 66
    iget-object v4, p0, Lengine/touchpanel/TouchPanelManagerPause;->background:Lengine/touchpanel/ImageElemet;

    iget v4, v4, Lengine/touchpanel/ImageElemet;->pxY:I

    iget-object v5, p0, Lengine/touchpanel/TouchPanelManagerPause;->background:Lengine/touchpanel/ImageElemet;

    iget-object v5, v5, Lengine/touchpanel/ImageElemet;->background:Landroid/graphics/Bitmap;

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    add-int/2addr v4, v5

    iget-object v5, p0, Lengine/touchpanel/TouchPanelManagerPause;->background:Lengine/touchpanel/ImageElemet;

    iget-object v5, v5, Lengine/touchpanel/ImageElemet;->background:Landroid/graphics/Bitmap;

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    div-int/lit8 v5, v5, 0x6

    sub-int/2addr v4, v5

    iput v4, v2, Lengine/touchpanel/ButtonEngine;->pxY:I

    .line 68
    new-instance v3, Lengine/touchpanel/TouchPanelManagerPause$4;

    const v5, 0x7f020021

    const v6, 0x7f020022

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v4, p0

    move-object v9, p1

    invoke-direct/range {v3 .. v9}, Lengine/touchpanel/TouchPanelManagerPause$4;-><init>(Lengine/touchpanel/TouchPanelManagerPause;IIIILandroid/content/Context;)V

    .line 77
    .local v3, "wroc":Lengine/touchpanel/ButtonEngine;
    iget-object v4, p0, Lengine/touchpanel/TouchPanelManagerPause;->background:Lengine/touchpanel/ImageElemet;

    iget v4, v4, Lengine/touchpanel/ImageElemet;->pxX:I

    iget-object v5, p0, Lengine/touchpanel/TouchPanelManagerPause;->background:Lengine/touchpanel/ImageElemet;

    iget-object v5, v5, Lengine/touchpanel/ImageElemet;->background:Landroid/graphics/Bitmap;

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    add-int/2addr v4, v5

    iget v5, v3, Lengine/touchpanel/ButtonEngine;->pxW:I

    sub-int/2addr v4, v5

    iget-object v5, p0, Lengine/touchpanel/TouchPanelManagerPause;->background:Lengine/touchpanel/ImageElemet;

    iget v5, v5, Lengine/touchpanel/ImageElemet;->pxW:I

    div-int/lit8 v5, v5, 0x14

    sub-int/2addr v4, v5

    iput v4, v3, Lengine/touchpanel/ButtonEngine;->pxX:I

    .line 78
    iget-object v4, p0, Lengine/touchpanel/TouchPanelManagerPause;->background:Lengine/touchpanel/ImageElemet;

    iget v4, v4, Lengine/touchpanel/ImageElemet;->pxY:I

    iget-object v5, p0, Lengine/touchpanel/TouchPanelManagerPause;->background:Lengine/touchpanel/ImageElemet;

    iget-object v5, v5, Lengine/touchpanel/ImageElemet;->background:Landroid/graphics/Bitmap;

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    add-int/2addr v4, v5

    iget-object v5, p0, Lengine/touchpanel/TouchPanelManagerPause;->background:Lengine/touchpanel/ImageElemet;

    iget-object v5, v5, Lengine/touchpanel/ImageElemet;->background:Landroid/graphics/Bitmap;

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    div-int/lit8 v5, v5, 0x6

    sub-int/2addr v4, v5

    iput v4, v3, Lengine/touchpanel/ButtonEngine;->pxY:I

    .line 86
    iget-object v4, p0, Lengine/touchpanel/TouchPanelManagerPause;->arrButtons:Ljava/util/ArrayList;

    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 87
    iget-object v4, p0, Lengine/touchpanel/TouchPanelManagerPause;->arrButtons:Ljava/util/ArrayList;

    invoke-virtual {v4, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 88
    iget-object v4, p0, Lengine/touchpanel/TouchPanelManagerPause;->arrButtons:Ljava/util/ArrayList;

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 89
    iget-object v4, p0, Lengine/touchpanel/TouchPanelManagerPause;->arrButtons:Ljava/util/ArrayList;

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 91
    return-void
.end method

.method static synthetic access$0(Lengine/touchpanel/TouchPanelManagerPause;)Lengine/game/MainGamePanel;
    .locals 1

    .prologue
    .line 21
    iget-object v0, p0, Lengine/touchpanel/TouchPanelManagerPause;->mgp2:Lengine/game/MainGamePanel;

    return-object v0
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V
    .locals 5
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "paint"    # Landroid/graphics/Paint;

    .prologue
    .line 96
    iget-object v1, p0, Lengine/touchpanel/TouchPanelManagerPause;->background:Lengine/touchpanel/ImageElemet;

    invoke-virtual {v1, p1, p2}, Lengine/touchpanel/ImageElemet;->meDraw(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V

    .line 98
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v1, p0, Lengine/touchpanel/TouchPanelManagerPause;->arrElements:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lt v0, v1, :cond_0

    .line 102
    const/4 v0, 0x0

    :goto_1
    iget-object v1, p0, Lengine/touchpanel/TouchPanelManagerPause;->arrButtons:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lt v0, v1, :cond_1

    .line 106
    sget-object v1, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {p2, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 108
    const/4 v1, -0x1

    invoke-virtual {p2, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 109
    const/high16 v1, 0x42200000    # 40.0f

    invoke-virtual {p2, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 110
    const-string v1, "Pauza"

    sget v2, Lengine/game/logic/GameManager;->canvasW2:I

    int-to-float v2, v2

    iget-object v3, p0, Lengine/touchpanel/TouchPanelManagerPause;->background:Lengine/touchpanel/ImageElemet;

    iget v3, v3, Lengine/touchpanel/ImageElemet;->pxY:I

    iget-object v4, p0, Lengine/touchpanel/TouchPanelManagerPause;->background:Lengine/touchpanel/ImageElemet;

    iget v4, v4, Lengine/touchpanel/ImageElemet;->pxH:I

    div-int/lit8 v4, v4, 0x2

    add-int/2addr v3, v4

    int-to-float v3, v3

    invoke-virtual {p1, v1, v2, v3, p2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 117
    return-void

    .line 99
    :cond_0
    iget-object v1, p0, Lengine/touchpanel/TouchPanelManagerPause;->arrElements:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lengine/touchpanel/ImageElemet;

    invoke-virtual {v1, p1, p2}, Lengine/touchpanel/ImageElemet;->meDraw(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V

    .line 98
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 103
    :cond_1
    iget-object v1, p0, Lengine/touchpanel/TouchPanelManagerPause;->arrButtons:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lengine/touchpanel/ButtonEngine;

    invoke-virtual {v1, p1, p2}, Lengine/touchpanel/ButtonEngine;->meDraw(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V

    .line 102
    add-int/lit8 v0, v0, 0x1

    goto :goto_1
.end method

.method public touch(II)V
    .locals 2
    .param p1, "touchPxX"    # I
    .param p2, "touchPxY"    # I

    .prologue
    .line 121
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v1, p0, Lengine/touchpanel/TouchPanelManagerPause;->arrButtons:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lt v0, v1, :cond_0

    .line 124
    return-void

    .line 122
    :cond_0
    iget-object v1, p0, Lengine/touchpanel/TouchPanelManagerPause;->arrButtons:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lengine/touchpanel/ButtonEngine;

    invoke-virtual {v1, p1, p2}, Lengine/touchpanel/ButtonEngine;->action(II)V

    .line 121
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method public touchPress(II)V
    .locals 2
    .param p1, "touchPxX"    # I
    .param p2, "touchPxY"    # I

    .prologue
    .line 136
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v1, p0, Lengine/touchpanel/TouchPanelManagerPause;->arrButtons:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lt v0, v1, :cond_0

    .line 139
    return-void

    .line 137
    :cond_0
    iget-object v1, p0, Lengine/touchpanel/TouchPanelManagerPause;->arrButtons:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lengine/touchpanel/ButtonEngine;

    invoke-virtual {v1, p1, p2}, Lengine/touchpanel/ButtonEngine;->actionPress(II)V

    .line 136
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method public touchUp(II)V
    .locals 2
    .param p1, "touchPxX"    # I
    .param p2, "touchPxY"    # I

    .prologue
    .line 129
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v1, p0, Lengine/touchpanel/TouchPanelManagerPause;->arrButtons:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lt v0, v1, :cond_0

    .line 132
    return-void

    .line 130
    :cond_0
    iget-object v1, p0, Lengine/touchpanel/TouchPanelManagerPause;->arrButtons:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lengine/touchpanel/ButtonEngine;

    invoke-virtual {v1, p1, p2}, Lengine/touchpanel/ButtonEngine;->actionUp(II)V

    .line 129
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method
