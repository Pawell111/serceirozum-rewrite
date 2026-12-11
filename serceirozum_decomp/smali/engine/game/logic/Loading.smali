.class public Lengine/game/logic/Loading;
.super Ljava/lang/Object;
.source "Loading.java"


# instance fields
.field b:I

.field g:I

.field paint:Landroid/graphics/Paint;

.field r:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .prologue
    const/4 v0, 0x0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 10
    iput v0, p0, Lengine/game/logic/Loading;->r:I

    iput v0, p0, Lengine/game/logic/Loading;->g:I

    iput v0, p0, Lengine/game/logic/Loading;->b:I

    .line 13
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lengine/game/logic/Loading;->paint:Landroid/graphics/Paint;

    .line 14
    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 7
    .param p1, "cv"    # Landroid/graphics/Canvas;

    .prologue
    const/high16 v4, 0x41f00000    # 30.0f

    const/16 v2, 0xff

    const/high16 v3, 0x42480000    # 50.0f

    const/4 v6, 0x0

    .line 18
    iget-object v0, p0, Lengine/game/logic/Loading;->paint:Landroid/graphics/Paint;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 19
    const-string v0, "--L O A D I N G --"

    iget-object v1, p0, Lengine/game/logic/Loading;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v4, v4, v1}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 20
    iget v0, p0, Lengine/game/logic/Loading;->r:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lengine/game/logic/Loading;->r:I

    if-le v0, v2, :cond_0

    iput v6, p0, Lengine/game/logic/Loading;->r:I

    .line 21
    :cond_0
    iget v0, p0, Lengine/game/logic/Loading;->g:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lengine/game/logic/Loading;->g:I

    if-le v0, v2, :cond_1

    iput v6, p0, Lengine/game/logic/Loading;->g:I

    .line 22
    :cond_1
    iget v0, p0, Lengine/game/logic/Loading;->b:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lengine/game/logic/Loading;->b:I

    if-le v0, v2, :cond_2

    iput v6, p0, Lengine/game/logic/Loading;->b:I

    .line 24
    :cond_2
    iget-object v0, p0, Lengine/game/logic/Loading;->paint:Landroid/graphics/Paint;

    iget v1, p0, Lengine/game/logic/Loading;->r:I

    invoke-static {v1, v6, v6}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 25
    sget v0, Lengine/game/logic/GameManager;->canvasW:I

    div-int/lit8 v0, v0, 0x2

    add-int/lit8 v0, v0, -0x4b

    int-to-float v1, v0

    sget v0, Lengine/game/logic/GameManager;->canvasH:I

    div-int/lit8 v0, v0, 0x2

    add-int/lit8 v0, v0, 0x64

    int-to-float v2, v0

    iget-object v5, p0, Lengine/game/logic/Loading;->paint:Landroid/graphics/Paint;

    move-object v0, p1

    move v4, v3

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 26
    iget-object v0, p0, Lengine/game/logic/Loading;->paint:Landroid/graphics/Paint;

    iget v1, p0, Lengine/game/logic/Loading;->g:I

    invoke-static {v6, v1, v6}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 27
    sget v0, Lengine/game/logic/GameManager;->canvasW:I

    div-int/lit8 v0, v0, 0x2

    add-int/lit8 v0, v0, -0x19

    int-to-float v1, v0

    sget v0, Lengine/game/logic/GameManager;->canvasH:I

    div-int/lit8 v0, v0, 0x2

    add-int/lit8 v0, v0, 0x64

    int-to-float v2, v0

    iget-object v5, p0, Lengine/game/logic/Loading;->paint:Landroid/graphics/Paint;

    move-object v0, p1

    move v4, v3

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 28
    iget-object v0, p0, Lengine/game/logic/Loading;->paint:Landroid/graphics/Paint;

    iget v1, p0, Lengine/game/logic/Loading;->b:I

    invoke-static {v6, v6, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 29
    sget v0, Lengine/game/logic/GameManager;->canvasW:I

    div-int/lit8 v0, v0, 0x2

    add-int/lit8 v0, v0, 0xf

    int-to-float v1, v0

    sget v0, Lengine/game/logic/GameManager;->canvasH:I

    div-int/lit8 v0, v0, 0x2

    add-int/lit8 v0, v0, 0x64

    int-to-float v2, v0

    iget-object v5, p0, Lengine/game/logic/Loading;->paint:Landroid/graphics/Paint;

    move-object v0, p1

    move v4, v3

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 30
    return-void
.end method
