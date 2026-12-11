.class public Lengine/touchpanel/TextElement;
.super Lengine/touchpanel/TouchPanelElement;
.source "TextElement.java"


# instance fields
.field public text:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;IIIIILandroid/content/Context;)V
    .locals 7
    .param p1, "text"    # Ljava/lang/String;
    .param p2, "backgroundRes"    # I
    .param p3, "pxX"    # I
    .param p4, "pxY"    # I
    .param p5, "pxW"    # I
    .param p6, "pxH"    # I
    .param p7, "context"    # Landroid/content/Context;

    .prologue
    .line 12
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    move-object v0, p0

    move v2, p3

    move v3, p4

    move v4, p5

    move v5, p6

    move-object v6, p7

    invoke-direct/range {v0 .. v6}, Lengine/touchpanel/TouchPanelElement;-><init>(Ljava/lang/Integer;IIIILandroid/content/Context;)V

    .line 9
    const/4 v0, 0x0

    iput-object v0, p0, Lengine/touchpanel/TextElement;->text:Ljava/lang/String;

    .line 13
    iput-object p1, p0, Lengine/touchpanel/TextElement;->text:Ljava/lang/String;

    .line 14
    return-void
.end method


# virtual methods
.method public meDraw(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V
    .locals 4
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "paint"    # Landroid/graphics/Paint;

    .prologue
    const/4 v3, 0x0

    .line 18
    iget-object v0, p0, Lengine/touchpanel/TextElement;->background:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lengine/touchpanel/TextElement;->background:Landroid/graphics/Bitmap;

    iget v1, p0, Lengine/touchpanel/TextElement;->pxX:I

    int-to-float v1, v1

    iget v2, p0, Lengine/touchpanel/TextElement;->pxY:I

    int-to-float v2, v2

    invoke-virtual {p1, v0, v1, v2, p2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 19
    :cond_0
    const/high16 v0, 0x41a00000    # 20.0f

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 20
    const/16 v0, 0xff

    invoke-static {v0, v3, v3}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 21
    iget-object v0, p0, Lengine/touchpanel/TextElement;->text:Ljava/lang/String;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lengine/touchpanel/TextElement;->text:Ljava/lang/String;

    iget v1, p0, Lengine/touchpanel/TextElement;->pxX:I

    int-to-float v1, v1

    iget v2, p0, Lengine/touchpanel/TextElement;->pxY:I

    add-int/lit8 v2, v2, 0x28

    int-to-float v2, v2

    invoke-virtual {p1, v0, v1, v2, p2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 22
    :cond_1
    return-void
.end method
