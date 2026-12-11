.class public Lengine/touchpanel/TouchPanelLoader;
.super Lengine/touchpanel/TouchPanel;
.source "TouchPanelLoader.java"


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
    .locals 11
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "startActivity"    # Landroid/app/Activity;

    .prologue
    const v7, 0x7f020050

    const/4 v2, 0x0

    .line 28
    invoke-direct {p0}, Lengine/touchpanel/TouchPanel;-><init>()V

    .line 22
    iput v2, p0, Lengine/touchpanel/TouchPanelLoader;->seconds:I

    .line 23
    iput v2, p0, Lengine/touchpanel/TouchPanelLoader;->minutes:I

    .line 24
    iput v2, p0, Lengine/touchpanel/TouchPanelLoader;->hours:I

    .line 29
    iput-object p1, p0, Lengine/touchpanel/TouchPanelLoader;->context:Landroid/content/Context;

    .line 30
    const/4 v3, 0x1

    iput v3, p0, Lengine/touchpanel/TouchPanelLoader;->id:I

    .line 31
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iput-object v3, p0, Lengine/touchpanel/TouchPanelLoader;->arrButtons:Ljava/util/ArrayList;

    .line 32
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iput-object v3, p0, Lengine/touchpanel/TouchPanelLoader;->arrElements:Ljava/util/ArrayList;

    .line 35
    new-instance v0, Lengine/touchpanel/ImageElemet;

    const v1, 0x7f02005c

    .line 36
    sget v4, Lengine/game/logic/GameManager;->canvasW:I

    sget v5, Lengine/game/logic/GameManager;->canvasH:I

    move v3, v2

    move-object v6, p1

    .line 35
    invoke-direct/range {v0 .. v6}, Lengine/touchpanel/ImageElemet;-><init>(IIIIILandroid/content/Context;)V

    .line 37
    .local v0, "backGround":Lengine/touchpanel/ImageElemet;
    invoke-virtual {v0}, Lengine/touchpanel/ImageElemet;->setCenter()V

    .line 39
    new-instance v9, Lengine/touchpanel/ImageElemet;

    const v3, 0x7f020015

    invoke-direct {v9, v3, v2, v2, p1}, Lengine/touchpanel/ImageElemet;-><init>(IIILandroid/content/Context;)V

    .line 40
    .local v9, "logo":Lengine/touchpanel/ImageElemet;
    sget v3, Lengine/game/logic/GameManager;->canvasW:I

    iget v4, v9, Lengine/touchpanel/ImageElemet;->pxW:I

    sub-int/2addr v3, v4

    iput v3, v9, Lengine/touchpanel/ImageElemet;->pxX:I

    .line 41
    sget v3, Lengine/game/logic/GameManager;->canvasH:I

    iget v4, v9, Lengine/touchpanel/ImageElemet;->pxH:I

    sub-int/2addr v3, v4

    iput v3, v9, Lengine/touchpanel/ImageElemet;->pxY:I

    .line 43
    new-instance v8, Lengine/touchpanel/ImageElemet;

    const v3, 0x7f02002f

    invoke-direct {v8, v3, v2, v2, p1}, Lengine/touchpanel/ImageElemet;-><init>(IIILandroid/content/Context;)V

    .line 44
    .local v8, "hero":Lengine/touchpanel/ImageElemet;
    sget v3, Lengine/game/logic/GameManager;->canvasW2:I

    iget v4, v8, Lengine/touchpanel/ImageElemet;->pxW:I

    div-int/lit8 v4, v4, 0x2

    sub-int/2addr v3, v4

    iget v4, v8, Lengine/touchpanel/ImageElemet;->pxW:I

    div-int/lit8 v4, v4, 0xf

    add-int/2addr v3, v4

    iput v3, v8, Lengine/touchpanel/ImageElemet;->pxX:I

    .line 45
    sget v3, Lengine/game/logic/GameManager;->canvasH2:I

    iget v4, v8, Lengine/touchpanel/ImageElemet;->pxH:I

    div-int/lit8 v4, v4, 0x2

    sub-int/2addr v3, v4

    iget v4, v8, Lengine/touchpanel/ImageElemet;->pxH:I

    div-int/lit8 v4, v4, 0xe

    add-int/2addr v3, v4

    iput v3, v8, Lengine/touchpanel/ImageElemet;->pxY:I

    .line 47
    new-instance v10, Lengine/touchpanel/ImageElemet;

    const v3, 0x7f0200e4

    invoke-direct {v10, v3, v2, v2, p1}, Lengine/touchpanel/ImageElemet;-><init>(IIILandroid/content/Context;)V

    .line 48
    .local v10, "napis":Lengine/touchpanel/ImageElemet;
    sget v2, Lengine/game/logic/GameManager;->canvasW2:I

    iget v3, v10, Lengine/touchpanel/ImageElemet;->pxW:I

    div-int/lit8 v3, v3, 0x2

    sub-int/2addr v2, v3

    iget v3, v8, Lengine/touchpanel/ImageElemet;->pxW:I

    div-int/lit8 v3, v3, 0xa

    add-int/2addr v2, v3

    iput v2, v10, Lengine/touchpanel/ImageElemet;->pxX:I

    .line 49
    iget v2, v10, Lengine/touchpanel/ImageElemet;->pxH:I

    div-int/lit8 v2, v2, 0x2

    iput v2, v10, Lengine/touchpanel/ImageElemet;->pxY:I

    .line 56
    new-instance v1, Lengine/touchpanel/TouchPanelLoader$1;

    .line 57
    iget v2, v8, Lengine/touchpanel/ImageElemet;->pxX:I

    iget v3, v8, Lengine/touchpanel/ImageElemet;->pxW:I

    div-int/lit8 v3, v3, 0x3

    add-int/2addr v2, v3

    iget v3, v8, Lengine/touchpanel/ImageElemet;->pxW:I

    .line 58
    div-int/lit16 v3, v3, 0x96

    sub-int v5, v2, v3

    iget v2, v8, Lengine/touchpanel/ImageElemet;->pxY:I

    iget v3, v8, Lengine/touchpanel/ImageElemet;->pxH:I

    div-int/lit8 v3, v3, 0x3

    add-int/2addr v2, v3

    iget v3, v8, Lengine/touchpanel/ImageElemet;->pxH:I

    div-int/lit8 v3, v3, 0x18

    sub-int v6, v2, v3

    move-object v2, p0

    move v3, v7

    move v4, v7

    move-object v7, p1

    .line 56
    invoke-direct/range {v1 .. v7}, Lengine/touchpanel/TouchPanelLoader$1;-><init>(Lengine/touchpanel/TouchPanelLoader;IIIILandroid/content/Context;)V

    .line 65
    .local v1, "zagraj":Lengine/touchpanel/ButtonEngine;
    iget-object v2, p0, Lengine/touchpanel/TouchPanelLoader;->arrButtons:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 68
    iget-object v2, p0, Lengine/touchpanel/TouchPanelLoader;->arrElements:Ljava/util/ArrayList;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 69
    iget-object v2, p0, Lengine/touchpanel/TouchPanelLoader;->arrElements:Ljava/util/ArrayList;

    invoke-virtual {v2, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 70
    iget-object v2, p0, Lengine/touchpanel/TouchPanelLoader;->arrElements:Ljava/util/ArrayList;

    invoke-virtual {v2, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 75
    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V
    .locals 3
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "paint"    # Landroid/graphics/Paint;

    .prologue
    .line 80
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v1, p0, Lengine/touchpanel/TouchPanelLoader;->arrElements:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lt v0, v1, :cond_0

    .line 85
    const/4 v0, 0x0

    :goto_1
    iget-object v1, p0, Lengine/touchpanel/TouchPanelLoader;->arrButtons:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lt v0, v1, :cond_1

    .line 89
    return-void

    .line 81
    :cond_0
    const-string v2, "logSir"

    iget-object v1, p0, Lengine/touchpanel/TouchPanelLoader;->arrElements:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lengine/touchpanel/ImageElemet;

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 82
    iget-object v1, p0, Lengine/touchpanel/TouchPanelLoader;->arrElements:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lengine/touchpanel/ImageElemet;

    invoke-virtual {v1, p1, p2}, Lengine/touchpanel/ImageElemet;->meDraw(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V

    .line 80
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 86
    :cond_1
    iget-object v1, p0, Lengine/touchpanel/TouchPanelLoader;->arrButtons:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lengine/touchpanel/ButtonEngine;

    invoke-virtual {v1, p1, p2}, Lengine/touchpanel/ButtonEngine;->meDraw(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V

    .line 85
    add-int/lit8 v0, v0, 0x1

    goto :goto_1
.end method

.method public touch(II)V
    .locals 0
    .param p1, "touchPxX"    # I
    .param p2, "touchPxY"    # I

    .prologue
    .line 94
    return-void
.end method

.method public touchPress(II)V
    .locals 0
    .param p1, "touchPxX"    # I
    .param p2, "touchPxY"    # I

    .prologue
    .line 104
    return-void
.end method

.method public touchUp(II)V
    .locals 0
    .param p1, "touchPxX"    # I
    .param p2, "touchPxY"    # I

    .prologue
    .line 99
    return-void
.end method
