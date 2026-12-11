.class public Lengine/touchpanel/TouchPanelOpcjeZapisu;
.super Lengine/touchpanel/TouchPanel;
.source "TouchPanelOpcjeZapisu.java"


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
.method public constructor <init>(Landroid/content/Context;)V
    .locals 9
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    const/4 v2, 0x0

    .line 27
    invoke-direct {p0}, Lengine/touchpanel/TouchPanel;-><init>()V

    .line 21
    iput v2, p0, Lengine/touchpanel/TouchPanelOpcjeZapisu;->seconds:I

    .line 22
    iput v2, p0, Lengine/touchpanel/TouchPanelOpcjeZapisu;->minutes:I

    .line 23
    iput v2, p0, Lengine/touchpanel/TouchPanelOpcjeZapisu;->hours:I

    .line 28
    iput-object p1, p0, Lengine/touchpanel/TouchPanelOpcjeZapisu;->context:Landroid/content/Context;

    .line 29
    const/4 v1, 0x1

    iput v1, p0, Lengine/touchpanel/TouchPanelOpcjeZapisu;->id:I

    .line 30
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lengine/touchpanel/TouchPanelOpcjeZapisu;->arrButtons:Ljava/util/ArrayList;

    .line 31
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lengine/touchpanel/TouchPanelOpcjeZapisu;->arrElements:Ljava/util/ArrayList;

    .line 32
    new-instance v1, Ljava/text/SimpleDateFormat;

    const-string v3, "mm\':\'ss"

    invoke-direct {v1, v3}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    iput-object v1, p0, Lengine/touchpanel/TouchPanelOpcjeZapisu;->df:Ljava/text/SimpleDateFormat;

    .line 33
    new-instance v1, Ljava/util/Date;

    invoke-direct {v1}, Ljava/util/Date;-><init>()V

    iput-object v1, p0, Lengine/touchpanel/TouchPanelOpcjeZapisu;->d:Ljava/util/Date;

    .line 35
    new-instance v0, Lengine/touchpanel/ImageElemet;

    const v1, 0x7f02005c

    sget v4, Lengine/game/logic/GameManager;->canvasW:I

    sget v5, Lengine/game/logic/GameManager;->canvasH:I

    move v3, v2

    move-object v6, p1

    invoke-direct/range {v0 .. v6}, Lengine/touchpanel/ImageElemet;-><init>(IIIIILandroid/content/Context;)V

    .line 36
    .local v0, "backGround":Lengine/touchpanel/ImageElemet;
    invoke-virtual {v0}, Lengine/touchpanel/ImageElemet;->setCenter()V

    .line 38
    new-instance v7, Lengine/touchpanel/ImageElemet;

    const v1, 0x7f020015

    invoke-direct {v7, v1, v2, v2, p1}, Lengine/touchpanel/ImageElemet;-><init>(IIILandroid/content/Context;)V

    .line 39
    .local v7, "logo":Lengine/touchpanel/ImageElemet;
    sget v1, Lengine/game/logic/GameManager;->canvasW:I

    iget v3, v7, Lengine/touchpanel/ImageElemet;->pxW:I

    sub-int/2addr v1, v3

    iput v1, v7, Lengine/touchpanel/ImageElemet;->pxX:I

    .line 40
    sget v1, Lengine/game/logic/GameManager;->canvasH:I

    iget v3, v7, Lengine/touchpanel/ImageElemet;->pxH:I

    sub-int/2addr v1, v3

    iput v1, v7, Lengine/touchpanel/ImageElemet;->pxY:I

    .line 46
    new-instance v8, Lengine/touchpanel/ImageElemet;

    const v1, 0x7f0200e4

    invoke-direct {v8, v1, v2, v2, p1}, Lengine/touchpanel/ImageElemet;-><init>(IIILandroid/content/Context;)V

    .line 47
    .local v8, "napis":Lengine/touchpanel/ImageElemet;
    sget v1, Lengine/game/logic/GameManager;->canvasW2:I

    iget v2, v8, Lengine/touchpanel/ImageElemet;->pxW:I

    div-int/lit8 v2, v2, 0x2

    sub-int/2addr v1, v2

    iput v1, v8, Lengine/touchpanel/ImageElemet;->pxX:I

    .line 48
    iget v1, v8, Lengine/touchpanel/ImageElemet;->pxH:I

    div-int/lit8 v1, v1, 0x2

    iput v1, v8, Lengine/touchpanel/ImageElemet;->pxY:I

    .line 86
    invoke-virtual {p0}, Lengine/touchpanel/TouchPanelOpcjeZapisu;->showDialog()V

    .line 88
    iget-object v1, p0, Lengine/touchpanel/TouchPanelOpcjeZapisu;->arrElements:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 90
    iget-object v1, p0, Lengine/touchpanel/TouchPanelOpcjeZapisu;->arrElements:Ljava/util/ArrayList;

    invoke-virtual {v1, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 94
    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V
    .locals 2
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "paint"    # Landroid/graphics/Paint;

    .prologue
    .line 104
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v1, p0, Lengine/touchpanel/TouchPanelOpcjeZapisu;->arrElements:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lt v0, v1, :cond_0

    .line 108
    const/4 v0, 0x0

    :goto_1
    iget-object v1, p0, Lengine/touchpanel/TouchPanelOpcjeZapisu;->arrButtons:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lt v0, v1, :cond_1

    .line 112
    return-void

    .line 105
    :cond_0
    iget-object v1, p0, Lengine/touchpanel/TouchPanelOpcjeZapisu;->arrElements:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lengine/touchpanel/ImageElemet;

    invoke-virtual {v1, p1, p2}, Lengine/touchpanel/ImageElemet;->meDraw(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V

    .line 104
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 109
    :cond_1
    iget-object v1, p0, Lengine/touchpanel/TouchPanelOpcjeZapisu;->arrButtons:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lengine/touchpanel/ButtonEngine;

    invoke-virtual {v1, p1, p2}, Lengine/touchpanel/ButtonEngine;->meDraw(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V

    .line 108
    add-int/lit8 v0, v0, 0x1

    goto :goto_1
.end method

.method public showDialog()V
    .locals 3

    .prologue
    .line 97
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lengine/touchpanel/TouchPanelOpcjeZapisu;->context:Landroid/content/Context;

    const-class v2, Lengine/game/MenuActivty;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 98
    .local v0, "dialog":Landroid/content/Intent;
    iget-object v1, p0, Lengine/touchpanel/TouchPanelOpcjeZapisu;->context:Landroid/content/Context;

    invoke-virtual {v1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 99
    return-void
.end method

.method public touch(II)V
    .locals 2
    .param p1, "touchPxX"    # I
    .param p2, "touchPxY"    # I

    .prologue
    .line 116
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v1, p0, Lengine/touchpanel/TouchPanelOpcjeZapisu;->arrButtons:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lt v0, v1, :cond_0

    .line 120
    return-void

    .line 117
    :cond_0
    iget-object v1, p0, Lengine/touchpanel/TouchPanelOpcjeZapisu;->arrButtons:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lengine/touchpanel/ButtonEngine;

    invoke-virtual {v1, p1, p2}, Lengine/touchpanel/ButtonEngine;->action(II)V

    .line 116
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method public touchPress(II)V
    .locals 2
    .param p1, "touchPxX"    # I
    .param p2, "touchPxY"    # I

    .prologue
    .line 132
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v1, p0, Lengine/touchpanel/TouchPanelOpcjeZapisu;->arrButtons:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lt v0, v1, :cond_0

    .line 135
    return-void

    .line 133
    :cond_0
    iget-object v1, p0, Lengine/touchpanel/TouchPanelOpcjeZapisu;->arrButtons:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lengine/touchpanel/ButtonEngine;

    invoke-virtual {v1, p1, p2}, Lengine/touchpanel/ButtonEngine;->actionPress(II)V

    .line 132
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method public touchUp(II)V
    .locals 2
    .param p1, "touchPxX"    # I
    .param p2, "touchPxY"    # I

    .prologue
    .line 124
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v1, p0, Lengine/touchpanel/TouchPanelOpcjeZapisu;->arrButtons:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lt v0, v1, :cond_0

    .line 128
    return-void

    .line 125
    :cond_0
    iget-object v1, p0, Lengine/touchpanel/TouchPanelOpcjeZapisu;->arrButtons:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lengine/touchpanel/ButtonEngine;

    invoke-virtual {v1, p1, p2}, Lengine/touchpanel/ButtonEngine;->actionUp(II)V

    .line 124
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method
