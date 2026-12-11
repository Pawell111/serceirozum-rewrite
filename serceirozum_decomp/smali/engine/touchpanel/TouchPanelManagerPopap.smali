.class public Lengine/touchpanel/TouchPanelManagerPopap;
.super Ljava/lang/Object;
.source "TouchPanelManagerPopap.java"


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

.field private text:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lengine/touchpanel/ButtonEngine;Ljava/lang/String;)V
    .locals 10
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "serce2"    # Lengine/touchpanel/ButtonEngine;
    .param p3, "text"    # Ljava/lang/String;

    .prologue
    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Lengine/touchpanel/TouchPanelManagerPopap;->arrButtons:Ljava/util/ArrayList;

    .line 23
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Lengine/touchpanel/TouchPanelManagerPopap;->arrElements:Ljava/util/ArrayList;

    .line 24
    iput-object p3, p0, Lengine/touchpanel/TouchPanelManagerPopap;->text:Ljava/lang/String;

    .line 26
    new-instance v0, Lengine/touchpanel/TouchPanelManagerPopap$1;

    const v2, 0x7f020035

    sget v3, Lengine/game/logic/GameManager;->canvasW:I

    div-int/lit8 v3, v3, 0x2

    sget v4, Lengine/game/logic/GameManager;->canvasH:I

    div-int/lit8 v4, v4, 0x2

    const/4 v5, -0x1

    const/4 v6, -0x1

    move-object v1, p0

    move-object v7, p1

    invoke-direct/range {v0 .. v7}, Lengine/touchpanel/TouchPanelManagerPopap$1;-><init>(Lengine/touchpanel/TouchPanelManagerPopap;IIIIILandroid/content/Context;)V

    .line 38
    .local v0, "serce":Lengine/touchpanel/ButtonEngine;
    new-instance v1, Lengine/touchpanel/TouchPanelManagerPopap$2;

    const v3, 0x7f020021

    sget v2, Lengine/game/logic/GameManager;->canvasW:I

    div-int/lit8 v2, v2, 0x2

    add-int/lit8 v4, v2, -0x46

    sget v2, Lengine/game/logic/GameManager;->canvasH:I

    div-int/lit8 v5, v2, 0x2

    const/4 v6, -0x1

    const/4 v7, -0x1

    move-object v2, p0

    move-object v8, p1

    move-object v9, p2

    invoke-direct/range {v1 .. v9}, Lengine/touchpanel/TouchPanelManagerPopap$2;-><init>(Lengine/touchpanel/TouchPanelManagerPopap;IIIIILandroid/content/Context;Lengine/touchpanel/ButtonEngine;)V

    .line 51
    .local v1, "rrr":Lengine/touchpanel/ButtonEngine;
    new-instance v2, Lengine/touchpanel/ImageElemet;

    const v3, 0x7f020031

    sget v4, Lengine/game/logic/GameManager;->canvasW:I

    div-int/lit8 v4, v4, 0x2

    sget v5, Lengine/game/logic/GameManager;->canvasW:I

    div-int/lit8 v5, v5, 0x6

    sub-int/2addr v4, v5

    sget v5, Lengine/game/logic/GameManager;->canvasH:I

    div-int/lit8 v5, v5, 0x2

    sget v6, Lengine/game/logic/GameManager;->canvasH:I

    div-int/lit8 v6, v6, 0x4

    sub-int/2addr v5, v6

    sget v6, Lengine/game/logic/GameManager;->canvasW:I

    div-int/lit8 v6, v6, 0x3

    sget v7, Lengine/game/logic/GameManager;->canvasH:I

    div-int/lit8 v7, v7, 0x2

    move-object v8, p1

    invoke-direct/range {v2 .. v8}, Lengine/touchpanel/ImageElemet;-><init>(IIIIILandroid/content/Context;)V

    iput-object v2, p0, Lengine/touchpanel/TouchPanelManagerPopap;->background:Lengine/touchpanel/ImageElemet;

    .line 77
    iget-object v2, p0, Lengine/touchpanel/TouchPanelManagerPopap;->arrButtons:Ljava/util/ArrayList;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 78
    iget-object v2, p0, Lengine/touchpanel/TouchPanelManagerPopap;->arrButtons:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 86
    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V
    .locals 5
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "paint"    # Landroid/graphics/Paint;

    .prologue
    .line 90
    iget-object v1, p0, Lengine/touchpanel/TouchPanelManagerPopap;->background:Lengine/touchpanel/ImageElemet;

    invoke-virtual {v1, p1, p2}, Lengine/touchpanel/ImageElemet;->meDraw(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V

    .line 92
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v1, p0, Lengine/touchpanel/TouchPanelManagerPopap;->arrElements:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lt v0, v1, :cond_0

    .line 96
    const/4 v0, 0x0

    :goto_1
    iget-object v1, p0, Lengine/touchpanel/TouchPanelManagerPopap;->arrButtons:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lt v0, v1, :cond_1

    .line 100
    const/high16 v1, 0x41a00000    # 20.0f

    invoke-virtual {p2, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 103
    iget-object v1, p0, Lengine/touchpanel/TouchPanelManagerPopap;->text:Ljava/lang/String;

    sget v2, Lengine/game/logic/GameManager;->canvasW:I

    div-int/lit8 v2, v2, 0x2

    sget v3, Lengine/game/logic/GameManager;->canvasW:I

    div-int/lit8 v3, v3, 0x7

    sub-int/2addr v2, v3

    int-to-float v2, v2

    sget v3, Lengine/game/logic/GameManager;->canvasH:I

    div-int/lit8 v3, v3, 0x2

    sget v4, Lengine/game/logic/GameManager;->canvasH:I

    div-int/lit8 v4, v4, 0x5

    sub-int/2addr v3, v4

    int-to-float v3, v3

    invoke-virtual {p1, v1, v2, v3, p2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 107
    return-void

    .line 93
    :cond_0
    iget-object v1, p0, Lengine/touchpanel/TouchPanelManagerPopap;->arrElements:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lengine/touchpanel/ImageElemet;

    invoke-virtual {v1, p1, p2}, Lengine/touchpanel/ImageElemet;->meDraw(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V

    .line 92
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 97
    :cond_1
    iget-object v1, p0, Lengine/touchpanel/TouchPanelManagerPopap;->arrButtons:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lengine/touchpanel/ButtonEngine;

    invoke-virtual {v1, p1, p2}, Lengine/touchpanel/ButtonEngine;->meDraw(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V

    .line 96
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
    iget-object v1, p0, Lengine/touchpanel/TouchPanelManagerPopap;->arrButtons:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lt v0, v1, :cond_0

    .line 114
    return-void

    .line 112
    :cond_0
    iget-object v1, p0, Lengine/touchpanel/TouchPanelManagerPopap;->arrButtons:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lengine/touchpanel/ButtonEngine;

    invoke-virtual {v1, p1, p2}, Lengine/touchpanel/ButtonEngine;->action(II)V

    .line 111
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method
