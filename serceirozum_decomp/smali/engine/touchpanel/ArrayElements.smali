.class public Lengine/touchpanel/ArrayElements;
.super Lengine/touchpanel/TouchPanelElement;
.source "ArrayElements.java"


# direct methods
.method public constructor <init>(Ljava/lang/Integer;IIIILandroid/content/Context;)V
    .locals 0
    .param p1, "backgroundRes"    # Ljava/lang/Integer;
    .param p2, "pxX"    # I
    .param p3, "pxY"    # I
    .param p4, "pxW"    # I
    .param p5, "pxH"    # I
    .param p6, "context"    # Landroid/content/Context;

    .prologue
    .line 14
    invoke-direct/range {p0 .. p6}, Lengine/touchpanel/TouchPanelElement;-><init>(Ljava/lang/Integer;IIIILandroid/content/Context;)V

    .line 15
    return-void
.end method


# virtual methods
.method public meDraw(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V
    .locals 6
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "paint"    # Landroid/graphics/Paint;

    .prologue
    const/16 v5, 0x85

    .line 18
    iget-object v1, p0, Lengine/touchpanel/ArrayElements;->background:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_0

    .line 19
    iget-object v1, p0, Lengine/touchpanel/ArrayElements;->background:Landroid/graphics/Bitmap;

    iget v2, p0, Lengine/touchpanel/ArrayElements;->pxX:I

    int-to-float v2, v2

    iget v3, p0, Lengine/touchpanel/ArrayElements;->pxY:I

    int-to-float v3, v3

    invoke-virtual {p1, v1, v2, v3, p2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 21
    :cond_0
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    invoke-static {}, Lengine/sprite/player/Player;->getTabNumber()[Z

    move-result-object v1

    array-length v1, v1

    if-lt v0, v1, :cond_1

    .line 30
    return-void

    .line 22
    :cond_1
    invoke-static {}, Lengine/sprite/player/Player;->getTabNumber()[Z

    move-result-object v1

    aget-boolean v1, v1, v0

    if-eqz v1, :cond_2

    .line 24
    invoke-static {}, Lengine/cache/LoadMapBitmap;->getBitmapsSprite()Ljava/util/ArrayList;

    move-result-object v1

    .line 25
    invoke-static {v5}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v2

    .line 24
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/ArrayList;

    .line 25
    sget-object v2, Lengine/cache/StaticIDMap;->NumberVal:[I

    aget v2, v2, v0

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Bitmap;

    iget v3, p0, Lengine/touchpanel/ArrayElements;->pxX:I

    invoke-static {}, Lengine/cache/LoadMapBitmap;->getBitmapsSprite()Ljava/util/ArrayList;

    move-result-object v2

    .line 26
    invoke-static {v5}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v4

    .line 25
    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    .line 26
    sget-object v4, Lengine/cache/StaticIDMap;->NumberVal:[I

    aget v4, v4, v0

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    mul-int/2addr v2, v0

    add-int/2addr v2, v3

    int-to-float v2, v2

    iget v3, p0, Lengine/touchpanel/ArrayElements;->pxY:I

    int-to-float v3, v3

    .line 23
    invoke-virtual {p1, v1, v2, v3, p2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 21
    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method
