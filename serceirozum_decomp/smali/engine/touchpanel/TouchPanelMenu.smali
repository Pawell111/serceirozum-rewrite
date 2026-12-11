.class public Lengine/touchpanel/TouchPanelMenu;
.super Lengine/touchpanel/TouchPanel;
.source "TouchPanelMenu.java"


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

.field d:Ljava/util/Date;

.field df:Ljava/text/SimpleDateFormat;

.field hours:I

.field minutes:I

.field seconds:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/app/Activity;)V
    .locals 18
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "startActivity"    # Landroid/app/Activity;

    .prologue
    .line 43
    invoke-direct/range {p0 .. p0}, Lengine/touchpanel/TouchPanel;-><init>()V

    .line 37
    const/4 v8, 0x0

    move-object/from16 v0, p0

    iput v8, v0, Lengine/touchpanel/TouchPanelMenu;->seconds:I

    .line 38
    const/4 v8, 0x0

    move-object/from16 v0, p0

    iput v8, v0, Lengine/touchpanel/TouchPanelMenu;->minutes:I

    .line 39
    const/4 v8, 0x0

    move-object/from16 v0, p0

    iput v8, v0, Lengine/touchpanel/TouchPanelMenu;->hours:I

    .line 44
    move-object/from16 v0, p1

    move-object/from16 v1, p0

    iput-object v0, v1, Lengine/touchpanel/TouchPanelMenu;->context:Landroid/content/Context;

    .line 45
    const/4 v8, 0x1

    move-object/from16 v0, p0

    iput v8, v0, Lengine/touchpanel/TouchPanelMenu;->id:I

    .line 46
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    move-object/from16 v0, p0

    iput-object v8, v0, Lengine/touchpanel/TouchPanelMenu;->arrButtons:Ljava/util/ArrayList;

    .line 47
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    move-object/from16 v0, p0

    iput-object v8, v0, Lengine/touchpanel/TouchPanelMenu;->arrElements:Ljava/util/ArrayList;

    .line 48
    new-instance v8, Ljava/text/SimpleDateFormat;

    const-string v9, "mm\':\'ss"

    invoke-direct {v8, v9}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    move-object/from16 v0, p0

    iput-object v8, v0, Lengine/touchpanel/TouchPanelMenu;->df:Ljava/text/SimpleDateFormat;

    .line 49
    new-instance v8, Ljava/util/Date;

    invoke-direct {v8}, Ljava/util/Date;-><init>()V

    move-object/from16 v0, p0

    iput-object v8, v0, Lengine/touchpanel/TouchPanelMenu;->d:Ljava/util/Date;

    .line 51
    new-instance v2, Lengine/touchpanel/ImageElemet;

    const v3, 0x7f02005c

    const/4 v4, 0x0

    const/4 v5, 0x0

    .line 52
    sget v6, Lengine/game/logic/GameManager;->canvasW:I

    sget v7, Lengine/game/logic/GameManager;->canvasH:I

    move-object/from16 v8, p1

    .line 51
    invoke-direct/range {v2 .. v8}, Lengine/touchpanel/ImageElemet;-><init>(IIIIILandroid/content/Context;)V

    .line 53
    .local v2, "backGround":Lengine/touchpanel/ImageElemet;
    invoke-virtual {v2}, Lengine/touchpanel/ImageElemet;->setCenter()V

    .line 55
    new-instance v16, Lengine/touchpanel/ImageElemet;

    const v8, 0x7f020015

    const/4 v9, 0x0

    const/4 v10, 0x0

    move-object/from16 v0, v16

    move-object/from16 v1, p1

    invoke-direct {v0, v8, v9, v10, v1}, Lengine/touchpanel/ImageElemet;-><init>(IIILandroid/content/Context;)V

    .line 56
    .local v16, "logo":Lengine/touchpanel/ImageElemet;
    sget v8, Lengine/game/logic/GameManager;->canvasW:I

    move-object/from16 v0, v16

    iget v9, v0, Lengine/touchpanel/ImageElemet;->pxW:I

    sub-int/2addr v8, v9

    move-object/from16 v0, v16

    iput v8, v0, Lengine/touchpanel/ImageElemet;->pxX:I

    .line 57
    sget v8, Lengine/game/logic/GameManager;->canvasH:I

    move-object/from16 v0, v16

    iget v9, v0, Lengine/touchpanel/ImageElemet;->pxH:I

    sub-int/2addr v8, v9

    move-object/from16 v0, v16

    iput v8, v0, Lengine/touchpanel/ImageElemet;->pxY:I

    .line 59
    new-instance v15, Lengine/touchpanel/ImageElemet;

    const v8, 0x7f02002f

    const/4 v9, 0x0

    const/4 v10, 0x0

    move-object/from16 v0, p1

    invoke-direct {v15, v8, v9, v10, v0}, Lengine/touchpanel/ImageElemet;-><init>(IIILandroid/content/Context;)V

    .line 60
    .local v15, "hero":Lengine/touchpanel/ImageElemet;
    sget v8, Lengine/game/logic/GameManager;->canvasW2:I

    iget v9, v15, Lengine/touchpanel/ImageElemet;->pxW:I

    div-int/lit8 v9, v9, 0x2

    sub-int/2addr v8, v9

    iget v9, v15, Lengine/touchpanel/ImageElemet;->pxW:I

    div-int/lit8 v9, v9, 0xf

    add-int/2addr v8, v9

    iput v8, v15, Lengine/touchpanel/ImageElemet;->pxX:I

    .line 61
    sget v8, Lengine/game/logic/GameManager;->canvasH2:I

    iget v9, v15, Lengine/touchpanel/ImageElemet;->pxH:I

    div-int/lit8 v9, v9, 0x2

    sub-int/2addr v8, v9

    iget v9, v15, Lengine/touchpanel/ImageElemet;->pxH:I

    div-int/lit8 v9, v9, 0xe

    add-int/2addr v8, v9

    iput v8, v15, Lengine/touchpanel/ImageElemet;->pxY:I

    .line 63
    new-instance v17, Lengine/touchpanel/ImageElemet;

    const v8, 0x7f0200e4

    const/4 v9, 0x0

    const/4 v10, 0x0

    move-object/from16 v0, v17

    move-object/from16 v1, p1

    invoke-direct {v0, v8, v9, v10, v1}, Lengine/touchpanel/ImageElemet;-><init>(IIILandroid/content/Context;)V

    .line 64
    .local v17, "napis":Lengine/touchpanel/ImageElemet;
    sget v8, Lengine/game/logic/GameManager;->canvasW2:I

    move-object/from16 v0, v17

    iget v9, v0, Lengine/touchpanel/ImageElemet;->pxW:I

    div-int/lit8 v9, v9, 0x2

    sub-int/2addr v8, v9

    iget v9, v15, Lengine/touchpanel/ImageElemet;->pxW:I

    div-int/lit8 v9, v9, 0xa

    add-int/2addr v8, v9

    move-object/from16 v0, v17

    iput v8, v0, Lengine/touchpanel/ImageElemet;->pxX:I

    .line 65
    move-object/from16 v0, v17

    iget v8, v0, Lengine/touchpanel/ImageElemet;->pxH:I

    div-int/lit8 v8, v8, 0x2

    move-object/from16 v0, v17

    iput v8, v0, Lengine/touchpanel/ImageElemet;->pxY:I

    .line 88
    new-instance v3, Lengine/touchpanel/TouchPanelMenu$1;

    const v5, 0x7f02008e

    .line 89
    const v6, 0x7f02008f

    const/16 v7, 0xa

    const/16 v8, 0xa

    move-object/from16 v4, p0

    move-object/from16 v9, p1

    .line 88
    invoke-direct/range {v3 .. v9}, Lengine/touchpanel/TouchPanelMenu$1;-><init>(Lengine/touchpanel/TouchPanelMenu;IIIILandroid/content/Context;)V

    .line 97
    .local v3, "ranking":Lengine/touchpanel/ButtonEngine;
    new-instance v4, Lengine/touchpanel/TouchPanelMenu$2;

    const v6, 0x7f02006f

    .line 98
    const v7, 0x7f020070

    const/16 v8, 0xa

    iget v9, v3, Lengine/touchpanel/ButtonEngine;->pxY:I

    iget v10, v3, Lengine/touchpanel/ButtonEngine;->pxH:I

    add-int/2addr v9, v10

    add-int/lit8 v9, v9, 0xa

    move-object/from16 v5, p0

    move-object/from16 v10, p1

    .line 97
    invoke-direct/range {v4 .. v10}, Lengine/touchpanel/TouchPanelMenu$2;-><init>(Lengine/touchpanel/TouchPanelMenu;IIIILandroid/content/Context;)V

    .line 107
    .local v4, "o_grze":Lengine/touchpanel/ButtonEngine;
    new-instance v5, Lengine/touchpanel/TouchPanelMenu$3;

    const v7, 0x7f020073

    .line 108
    const v8, 0x7f020074

    const/16 v9, 0xa

    iget v10, v4, Lengine/touchpanel/ButtonEngine;->pxY:I

    iget v11, v4, Lengine/touchpanel/ButtonEngine;->pxH:I

    add-int/2addr v10, v11

    add-int/lit8 v10, v10, 0xa

    move-object/from16 v6, p0

    move-object/from16 v11, p1

    .line 107
    invoke-direct/range {v5 .. v11}, Lengine/touchpanel/TouchPanelMenu$3;-><init>(Lengine/touchpanel/TouchPanelMenu;IIIILandroid/content/Context;)V

    .line 116
    .local v5, "opcje":Lengine/touchpanel/ButtonEngine;
    new-instance v6, Lengine/touchpanel/TouchPanelMenu$4;

    const v8, 0x7f020028

    .line 117
    const v9, 0x7f020029

    const/16 v10, 0xa

    iget v11, v5, Lengine/touchpanel/ButtonEngine;->pxY:I

    iget v12, v5, Lengine/touchpanel/ButtonEngine;->pxH:I

    add-int/2addr v11, v12

    add-int/lit8 v11, v11, 0x5

    move-object/from16 v7, p0

    move-object/from16 v12, p1

    .line 116
    invoke-direct/range {v6 .. v12}, Lengine/touchpanel/TouchPanelMenu$4;-><init>(Lengine/touchpanel/TouchPanelMenu;IIIILandroid/content/Context;)V

    .line 126
    .local v6, "facebook":Lengine/touchpanel/ButtonEngine;
    iget v8, v6, Lengine/touchpanel/ButtonEngine;->pxX:I

    iget v9, v6, Lengine/touchpanel/ButtonEngine;->pxW:I

    div-int/lit8 v9, v9, 0x4

    add-int/2addr v8, v9

    iput v8, v6, Lengine/touchpanel/ButtonEngine;->pxX:I

    .line 128
    new-instance v7, Lengine/touchpanel/TouchPanelMenu$5;

    const v9, 0x7f02005e

    .line 129
    const v10, 0x7f02005f

    iget v8, v15, Lengine/touchpanel/ImageElemet;->pxX:I

    iget v11, v15, Lengine/touchpanel/ImageElemet;->pxW:I

    div-int/lit8 v11, v11, 0x3

    add-int/2addr v8, v11

    iget v11, v15, Lengine/touchpanel/ImageElemet;->pxW:I

    .line 130
    div-int/lit16 v11, v11, 0x96

    sub-int v11, v8, v11

    iget v8, v15, Lengine/touchpanel/ImageElemet;->pxY:I

    iget v12, v15, Lengine/touchpanel/ImageElemet;->pxH:I

    div-int/lit8 v12, v12, 0x3

    add-int/2addr v8, v12

    iget v12, v15, Lengine/touchpanel/ImageElemet;->pxH:I

    div-int/lit8 v12, v12, 0x18

    sub-int v12, v8, v12

    move-object/from16 v8, p0

    move-object/from16 v13, p1

    move-object/from16 v14, p2

    .line 128
    invoke-direct/range {v7 .. v14}, Lengine/touchpanel/TouchPanelMenu$5;-><init>(Lengine/touchpanel/TouchPanelMenu;IIIILandroid/content/Context;Landroid/app/Activity;)V

    .line 165
    .local v7, "zagraj":Lengine/touchpanel/ButtonEngine;
    move-object/from16 v0, p0

    iget-object v8, v0, Lengine/touchpanel/TouchPanelMenu;->arrButtons:Ljava/util/ArrayList;

    invoke-virtual {v8, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 166
    move-object/from16 v0, p0

    iget-object v8, v0, Lengine/touchpanel/TouchPanelMenu;->arrButtons:Ljava/util/ArrayList;

    invoke-virtual {v8, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 167
    move-object/from16 v0, p0

    iget-object v8, v0, Lengine/touchpanel/TouchPanelMenu;->arrButtons:Ljava/util/ArrayList;

    invoke-virtual {v8, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 168
    move-object/from16 v0, p0

    iget-object v8, v0, Lengine/touchpanel/TouchPanelMenu;->arrButtons:Ljava/util/ArrayList;

    invoke-virtual {v8, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 169
    move-object/from16 v0, p0

    iget-object v8, v0, Lengine/touchpanel/TouchPanelMenu;->arrButtons:Ljava/util/ArrayList;

    invoke-virtual {v8, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 171
    move-object/from16 v0, p0

    iget-object v8, v0, Lengine/touchpanel/TouchPanelMenu;->arrElements:Ljava/util/ArrayList;

    invoke-virtual {v8, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 172
    move-object/from16 v0, p0

    iget-object v8, v0, Lengine/touchpanel/TouchPanelMenu;->arrElements:Ljava/util/ArrayList;

    invoke-virtual {v8, v15}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 173
    move-object/from16 v0, p0

    iget-object v8, v0, Lengine/touchpanel/TouchPanelMenu;->arrElements:Ljava/util/ArrayList;

    move-object/from16 v0, v17

    invoke-virtual {v8, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 177
    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V
    .locals 2
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "paint"    # Landroid/graphics/Paint;

    .prologue
    .line 182
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v1, p0, Lengine/touchpanel/TouchPanelMenu;->arrElements:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lt v0, v1, :cond_0

    .line 186
    const/4 v0, 0x0

    :goto_1
    iget-object v1, p0, Lengine/touchpanel/TouchPanelMenu;->arrButtons:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lt v0, v1, :cond_1

    .line 190
    return-void

    .line 183
    :cond_0
    iget-object v1, p0, Lengine/touchpanel/TouchPanelMenu;->arrElements:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lengine/touchpanel/ImageElemet;

    invoke-virtual {v1, p1, p2}, Lengine/touchpanel/ImageElemet;->meDraw(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V

    .line 182
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 187
    :cond_1
    iget-object v1, p0, Lengine/touchpanel/TouchPanelMenu;->arrButtons:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lengine/touchpanel/ButtonEngine;

    invoke-virtual {v1, p1, p2}, Lengine/touchpanel/ButtonEngine;->meDraw(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V

    .line 186
    add-int/lit8 v0, v0, 0x1

    goto :goto_1
.end method

.method public touch(II)V
    .locals 2
    .param p1, "touchPxX"    # I
    .param p2, "touchPxY"    # I

    .prologue
    .line 194
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v1, p0, Lengine/touchpanel/TouchPanelMenu;->arrButtons:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lt v0, v1, :cond_0

    .line 198
    return-void

    .line 195
    :cond_0
    iget-object v1, p0, Lengine/touchpanel/TouchPanelMenu;->arrButtons:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lengine/touchpanel/ButtonEngine;

    invoke-virtual {v1, p1, p2}, Lengine/touchpanel/ButtonEngine;->action(II)V

    .line 194
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method public touchPress(II)V
    .locals 2
    .param p1, "touchPxX"    # I
    .param p2, "touchPxY"    # I

    .prologue
    .line 210
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v1, p0, Lengine/touchpanel/TouchPanelMenu;->arrButtons:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lt v0, v1, :cond_0

    .line 213
    return-void

    .line 211
    :cond_0
    iget-object v1, p0, Lengine/touchpanel/TouchPanelMenu;->arrButtons:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lengine/touchpanel/ButtonEngine;

    invoke-virtual {v1, p1, p2}, Lengine/touchpanel/ButtonEngine;->actionPress(II)V

    .line 210
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method public touchUp(II)V
    .locals 2
    .param p1, "touchPxX"    # I
    .param p2, "touchPxY"    # I

    .prologue
    .line 202
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v1, p0, Lengine/touchpanel/TouchPanelMenu;->arrButtons:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lt v0, v1, :cond_0

    .line 206
    return-void

    .line 203
    :cond_0
    iget-object v1, p0, Lengine/touchpanel/TouchPanelMenu;->arrButtons:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lengine/touchpanel/ButtonEngine;

    invoke-virtual {v1, p1, p2}, Lengine/touchpanel/ButtonEngine;->actionUp(II)V

    .line 202
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method
