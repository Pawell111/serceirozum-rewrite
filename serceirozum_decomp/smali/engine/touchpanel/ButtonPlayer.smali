.class public Lengine/touchpanel/ButtonPlayer;
.super Lengine/touchpanel/ButtonEngine;
.source "ButtonPlayer.java"


# instance fields
.field push:Z


# direct methods
.method public constructor <init>(IIIIILandroid/content/Context;)V
    .locals 1
    .param p1, "backgroundRes"    # I
    .param p2, "pxX"    # I
    .param p3, "pxY"    # I
    .param p4, "pxW"    # I
    .param p5, "pxH"    # I
    .param p6, "context"    # Landroid/content/Context;

    .prologue
    .line 11
    invoke-direct/range {p0 .. p6}, Lengine/touchpanel/ButtonEngine;-><init>(IIIIILandroid/content/Context;)V

    .line 8
    const/4 v0, 0x0

    iput-boolean v0, p0, Lengine/touchpanel/ButtonPlayer;->push:Z

    .line 12
    return-void
.end method

.method public constructor <init>(IIIILandroid/content/Context;)V
    .locals 1
    .param p1, "backgroundRes"    # I
    .param p2, "backgroundPushResint"    # I
    .param p3, "pxX"    # I
    .param p4, "pxY"    # I
    .param p5, "context"    # Landroid/content/Context;

    .prologue
    .line 19
    invoke-direct/range {p0 .. p5}, Lengine/touchpanel/ButtonEngine;-><init>(IIIILandroid/content/Context;)V

    .line 8
    const/4 v0, 0x0

    iput-boolean v0, p0, Lengine/touchpanel/ButtonPlayer;->push:Z

    .line 20
    return-void
.end method

.method public constructor <init>(IIILandroid/content/Context;)V
    .locals 1
    .param p1, "backgroundRes"    # I
    .param p2, "pxX"    # I
    .param p3, "pxY"    # I
    .param p4, "context"    # Landroid/content/Context;

    .prologue
    .line 15
    invoke-direct {p0, p1, p2, p3, p4}, Lengine/touchpanel/ButtonEngine;-><init>(IIILandroid/content/Context;)V

    .line 8
    const/4 v0, 0x0

    iput-boolean v0, p0, Lengine/touchpanel/ButtonPlayer;->push:Z

    .line 16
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

    .line 24
    iget v0, p0, Lengine/touchpanel/ButtonPlayer;->pxX:I

    if-ge v0, p1, :cond_1

    move v0, v1

    :goto_0
    iget v3, p0, Lengine/touchpanel/ButtonPlayer;->pxX:I

    iget v4, p0, Lengine/touchpanel/ButtonPlayer;->pxW:I

    add-int/2addr v3, v4

    if-le v3, p1, :cond_2

    move v3, v1

    :goto_1
    and-int/2addr v3, v0

    iget v0, p0, Lengine/touchpanel/ButtonPlayer;->pxY:I

    if-ge v0, p2, :cond_3

    move v0, v1

    :goto_2
    and-int/2addr v0, v3

    iget v3, p0, Lengine/touchpanel/ButtonPlayer;->pxY:I

    iget v4, p0, Lengine/touchpanel/ButtonPlayer;->pxH:I

    add-int/2addr v3, v4

    if-le v3, p2, :cond_4

    :goto_3
    and-int/2addr v0, v1

    if-eqz v0, :cond_0

    .line 26
    invoke-virtual {p0}, Lengine/touchpanel/ButtonPlayer;->reaction()V

    .line 30
    :cond_0
    return-void

    :cond_1
    move v0, v2

    .line 24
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

.method public actionUp(II)V
    .locals 5
    .param p1, "touchPxX"    # I
    .param p2, "touchPxY"    # I

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 34
    iget v0, p0, Lengine/touchpanel/ButtonPlayer;->pxX:I

    if-ge v0, p1, :cond_1

    move v0, v1

    :goto_0
    iget v3, p0, Lengine/touchpanel/ButtonPlayer;->pxX:I

    iget v4, p0, Lengine/touchpanel/ButtonPlayer;->pxW:I

    add-int/2addr v3, v4

    if-le v3, p1, :cond_2

    move v3, v1

    :goto_1
    and-int/2addr v3, v0

    iget v0, p0, Lengine/touchpanel/ButtonPlayer;->pxY:I

    if-ge v0, p2, :cond_3

    move v0, v1

    :goto_2
    and-int/2addr v0, v3

    iget v3, p0, Lengine/touchpanel/ButtonPlayer;->pxY:I

    iget v4, p0, Lengine/touchpanel/ButtonPlayer;->pxH:I

    add-int/2addr v3, v4

    if-le v3, p2, :cond_4

    :goto_3
    and-int/2addr v0, v1

    if-eqz v0, :cond_0

    .line 36
    invoke-virtual {p0}, Lengine/touchpanel/ButtonPlayer;->reactionUp()V

    .line 41
    :cond_0
    return-void

    :cond_1
    move v0, v2

    .line 34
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
    .line 57
    iget-boolean v0, p0, Lengine/touchpanel/ButtonPlayer;->push:Z

    if-nez v0, :cond_2

    .line 58
    iget-object v0, p0, Lengine/touchpanel/ButtonPlayer;->background:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lengine/touchpanel/ButtonPlayer;->background:Landroid/graphics/Bitmap;

    iget v1, p0, Lengine/touchpanel/ButtonPlayer;->pxX:I

    int-to-float v1, v1

    iget v2, p0, Lengine/touchpanel/ButtonPlayer;->pxY:I

    int-to-float v2, v2

    invoke-virtual {p1, v0, v1, v2, p2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 64
    :cond_0
    :goto_0
    iget-object v0, p0, Lengine/touchpanel/ButtonPlayer;->text:Ljava/lang/String;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lengine/touchpanel/ButtonPlayer;->text:Ljava/lang/String;

    iget v1, p0, Lengine/touchpanel/ButtonPlayer;->pxX:I

    iget-object v2, p0, Lengine/touchpanel/ButtonPlayer;->background:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    add-int/2addr v1, v2

    int-to-float v1, v1

    iget v2, p0, Lengine/touchpanel/ButtonPlayer;->pxY:I

    iget-object v3, p0, Lengine/touchpanel/ButtonPlayer;->background:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    div-int/lit8 v3, v3, 0x2

    add-int/2addr v2, v3

    int-to-float v2, v2

    invoke-virtual {p1, v0, v1, v2, p2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 66
    :cond_1
    return-void

    .line 60
    :cond_2
    iget-object v0, p0, Lengine/touchpanel/ButtonPlayer;->backgroundPush:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lengine/touchpanel/ButtonPlayer;->backgroundPush:Landroid/graphics/Bitmap;

    iget v1, p0, Lengine/touchpanel/ButtonPlayer;->pxX:I

    int-to-float v1, v1

    iget v2, p0, Lengine/touchpanel/ButtonPlayer;->pxY:I

    int-to-float v2, v2

    invoke-virtual {p1, v0, v1, v2, p2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    goto :goto_0
.end method

.method protected reaction()V
    .locals 0

    .prologue
    .line 45
    return-void
.end method

.method protected reactionUp()V
    .locals 0

    .prologue
    .line 49
    return-void
.end method

.method public reset()V
    .locals 0

    .prologue
    .line 53
    return-void
.end method
