.class public Lengine/touchpanel/ButtonEngine;
.super Lengine/touchpanel/TouchPanelElement;
.source "ButtonEngine.java"


# instance fields
.field push:Z


# direct methods
.method public constructor <init>(IIIIILandroid/content/Context;)V
    .locals 7
    .param p1, "backgroundRes"    # I
    .param p2, "pxX"    # I
    .param p3, "pxY"    # I
    .param p4, "pxW"    # I
    .param p5, "pxH"    # I
    .param p6, "context"    # Landroid/content/Context;

    .prologue
    .line 12
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    move-object v0, p0

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    move-object v6, p6

    invoke-direct/range {v0 .. v6}, Lengine/touchpanel/TouchPanelElement;-><init>(Ljava/lang/Integer;IIIILandroid/content/Context;)V

    .line 9
    const/4 v0, 0x0

    iput-boolean v0, p0, Lengine/touchpanel/ButtonEngine;->push:Z

    .line 13
    return-void
.end method

.method public constructor <init>(IIIILandroid/content/Context;)V
    .locals 6
    .param p1, "backgroundRes"    # I
    .param p2, "backgroundPushResint"    # I
    .param p3, "pxX"    # I
    .param p4, "pxY"    # I
    .param p5, "context"    # Landroid/content/Context;

    .prologue
    .line 20
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    move-object v0, p0

    move v3, p3

    move v4, p4

    move-object v5, p5

    invoke-direct/range {v0 .. v5}, Lengine/touchpanel/TouchPanelElement;-><init>(Ljava/lang/Integer;Ljava/lang/Integer;IILandroid/content/Context;)V

    .line 9
    const/4 v0, 0x0

    iput-boolean v0, p0, Lengine/touchpanel/ButtonEngine;->push:Z

    .line 21
    return-void
.end method

.method public constructor <init>(IIILandroid/content/Context;)V
    .locals 1
    .param p1, "backgroundRes"    # I
    .param p2, "pxX"    # I
    .param p3, "pxY"    # I
    .param p4, "context"    # Landroid/content/Context;

    .prologue
    .line 16
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-direct {p0, v0, p2, p3, p4}, Lengine/touchpanel/TouchPanelElement;-><init>(Ljava/lang/Integer;IILandroid/content/Context;)V

    .line 9
    const/4 v0, 0x0

    iput-boolean v0, p0, Lengine/touchpanel/ButtonEngine;->push:Z

    .line 17
    return-void
.end method


# virtual methods
.method public action(II)V
    .locals 5
    .param p1, "touchPxX"    # I
    .param p2, "touchPxY"    # I

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 25
    iget v0, p0, Lengine/touchpanel/ButtonEngine;->pxX:I

    if-ge v0, p1, :cond_0

    move v0, v1

    :goto_0
    iget v3, p0, Lengine/touchpanel/ButtonEngine;->pxX:I

    iget v4, p0, Lengine/touchpanel/ButtonEngine;->pxW:I

    add-int/2addr v3, v4

    if-le v3, p1, :cond_1

    move v3, v1

    :goto_1
    and-int/2addr v3, v0

    iget v0, p0, Lengine/touchpanel/ButtonEngine;->pxY:I

    if-ge v0, p2, :cond_2

    move v0, v1

    :goto_2
    and-int/2addr v3, v0

    iget v0, p0, Lengine/touchpanel/ButtonEngine;->pxY:I

    iget v4, p0, Lengine/touchpanel/ButtonEngine;->pxH:I

    add-int/2addr v0, v4

    if-le v0, p2, :cond_3

    move v0, v1

    :goto_3
    and-int/2addr v0, v3

    if-eqz v0, :cond_4

    .line 26
    iput-boolean v1, p0, Lengine/touchpanel/ButtonEngine;->push:Z

    .line 27
    invoke-virtual {p0}, Lengine/touchpanel/ButtonEngine;->reaction()V

    .line 32
    :goto_4
    return-void

    :cond_0
    move v0, v2

    .line 25
    goto :goto_0

    :cond_1
    move v3, v2

    goto :goto_1

    :cond_2
    move v0, v2

    goto :goto_2

    :cond_3
    move v0, v2

    goto :goto_3

    .line 29
    :cond_4
    iput-boolean v2, p0, Lengine/touchpanel/ButtonEngine;->push:Z

    goto :goto_4
.end method

.method public actionPress(II)V
    .locals 5
    .param p1, "touchPxX"    # I
    .param p2, "touchPxY"    # I

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 36
    iget v0, p0, Lengine/touchpanel/ButtonEngine;->pxX:I

    if-ge v0, p1, :cond_0

    move v0, v1

    :goto_0
    iget v3, p0, Lengine/touchpanel/ButtonEngine;->pxX:I

    iget v4, p0, Lengine/touchpanel/ButtonEngine;->pxW:I

    add-int/2addr v3, v4

    if-le v3, p1, :cond_1

    move v3, v1

    :goto_1
    and-int/2addr v3, v0

    iget v0, p0, Lengine/touchpanel/ButtonEngine;->pxY:I

    if-ge v0, p2, :cond_2

    move v0, v1

    :goto_2
    and-int/2addr v0, v3

    iget v3, p0, Lengine/touchpanel/ButtonEngine;->pxY:I

    iget v4, p0, Lengine/touchpanel/ButtonEngine;->pxH:I

    add-int/2addr v3, v4

    if-le v3, p2, :cond_3

    :goto_3
    and-int/2addr v0, v1

    if-eqz v0, :cond_4

    .line 38
    invoke-virtual {p0}, Lengine/touchpanel/ButtonEngine;->reaction()V

    .line 43
    :goto_4
    return-void

    :cond_0
    move v0, v2

    .line 36
    goto :goto_0

    :cond_1
    move v3, v2

    goto :goto_1

    :cond_2
    move v0, v2

    goto :goto_2

    :cond_3
    move v1, v2

    goto :goto_3

    .line 40
    :cond_4
    iput-boolean v2, p0, Lengine/touchpanel/ButtonEngine;->push:Z

    goto :goto_4
.end method

.method public actionUp(II)V
    .locals 5
    .param p1, "touchPxX"    # I
    .param p2, "touchPxY"    # I

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 47
    iget v0, p0, Lengine/touchpanel/ButtonEngine;->pxX:I

    if-ge v0, p1, :cond_1

    move v0, v1

    :goto_0
    iget v3, p0, Lengine/touchpanel/ButtonEngine;->pxX:I

    iget v4, p0, Lengine/touchpanel/ButtonEngine;->pxW:I

    add-int/2addr v3, v4

    if-le v3, p1, :cond_2

    move v3, v1

    :goto_1
    and-int/2addr v3, v0

    iget v0, p0, Lengine/touchpanel/ButtonEngine;->pxY:I

    if-ge v0, p2, :cond_3

    move v0, v1

    :goto_2
    and-int/2addr v0, v3

    iget v3, p0, Lengine/touchpanel/ButtonEngine;->pxY:I

    iget v4, p0, Lengine/touchpanel/ButtonEngine;->pxH:I

    add-int/2addr v3, v4

    if-le v3, p2, :cond_4

    :goto_3
    and-int/2addr v0, v1

    if-eqz v0, :cond_0

    .line 49
    invoke-virtual {p0}, Lengine/touchpanel/ButtonEngine;->reactionUp()V

    .line 53
    :cond_0
    iput-boolean v2, p0, Lengine/touchpanel/ButtonEngine;->push:Z

    .line 56
    return-void

    :cond_1
    move v0, v2

    .line 47
    goto :goto_0

    :cond_2
    move v3, v2

    goto :goto_1

    :cond_3
    move v0, v2

    goto :goto_2

    :cond_4
    move v1, v2

    goto :goto_3
.end method

.method public meDraw(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V
    .locals 4
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "paint"    # Landroid/graphics/Paint;

    .prologue
    .line 72
    iget-boolean v0, p0, Lengine/touchpanel/ButtonEngine;->push:Z

    if-nez v0, :cond_2

    .line 73
    iget-object v0, p0, Lengine/touchpanel/ButtonEngine;->background:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lengine/touchpanel/ButtonEngine;->background:Landroid/graphics/Bitmap;

    iget v1, p0, Lengine/touchpanel/ButtonEngine;->pxX:I

    int-to-float v1, v1

    iget v2, p0, Lengine/touchpanel/ButtonEngine;->pxY:I

    int-to-float v2, v2

    invoke-virtual {p1, v0, v1, v2, p2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 78
    :cond_0
    :goto_0
    const/4 v0, -0x1

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 80
    iget-object v0, p0, Lengine/touchpanel/ButtonEngine;->text:Ljava/lang/String;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lengine/touchpanel/ButtonEngine;->text:Ljava/lang/String;

    iget v1, p0, Lengine/touchpanel/ButtonEngine;->pxX:I

    iget-object v2, p0, Lengine/touchpanel/ButtonEngine;->background:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    add-int/2addr v1, v2

    int-to-float v1, v1

    iget v2, p0, Lengine/touchpanel/ButtonEngine;->pxY:I

    iget-object v3, p0, Lengine/touchpanel/ButtonEngine;->background:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    div-int/lit8 v3, v3, 0x2

    add-int/2addr v2, v3

    int-to-float v2, v2

    invoke-virtual {p1, v0, v1, v2, p2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 82
    :cond_1
    return-void

    .line 75
    :cond_2
    iget-object v0, p0, Lengine/touchpanel/ButtonEngine;->backgroundPush:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lengine/touchpanel/ButtonEngine;->backgroundPush:Landroid/graphics/Bitmap;

    iget v1, p0, Lengine/touchpanel/ButtonEngine;->pxX:I

    int-to-float v1, v1

    iget v2, p0, Lengine/touchpanel/ButtonEngine;->pxY:I

    int-to-float v2, v2

    invoke-virtual {p1, v0, v1, v2, p2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    goto :goto_0
.end method

.method protected reaction()V
    .locals 0

    .prologue
    .line 60
    return-void
.end method

.method protected reactionUp()V
    .locals 0

    .prologue
    .line 64
    return-void
.end method

.method public reset()V
    .locals 1

    .prologue
    .line 67
    const/4 v0, 0x0

    iput-boolean v0, p0, Lengine/touchpanel/ButtonEngine;->push:Z

    .line 68
    return-void
.end method
