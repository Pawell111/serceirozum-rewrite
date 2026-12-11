.class public Lengine/touchpanel/MessageElemet;
.super Ljava/lang/Object;
.source "MessageElemet.java"


# instance fields
.field background:Landroid/graphics/Bitmap;

.field private countX:I

.field private countY:I

.field private h:I

.field private hh:I

.field private w:I

.field private ww:I


# direct methods
.method public constructor <init>(Ljava/lang/Integer;Landroid/content/Context;)V
    .locals 4
    .param p1, "backgroundRes"    # Ljava/lang/Integer;
    .param p2, "context"    # Landroid/content/Context;

    .prologue
    const/4 v2, 0x0

    const/4 v1, 0x0

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 13
    iput-object v2, p0, Lengine/touchpanel/MessageElemet;->background:Landroid/graphics/Bitmap;

    .line 14
    iput v1, p0, Lengine/touchpanel/MessageElemet;->w:I

    iput v1, p0, Lengine/touchpanel/MessageElemet;->h:I

    .line 21
    if-eqz p1, :cond_0

    .line 22
    iput-object v2, p0, Lengine/touchpanel/MessageElemet;->background:Landroid/graphics/Bitmap;

    .line 24
    :try_start_0
    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-static {}, Lengine/cache/ImageConfig;->getInstance()Lengine/cache/ImageConfig;

    move-result-object v3

    invoke-virtual {v3}, Lengine/cache/ImageConfig;->getOptions()Landroid/graphics/BitmapFactory$Options;

    move-result-object v3

    invoke-static {v1, v2, v3}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;ILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v1

    iput-object v1, p0, Lengine/touchpanel/MessageElemet;->background:Landroid/graphics/Bitmap;
    :try_end_0
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_0} :catch_0

    .line 31
    :cond_0
    :goto_0
    const/16 v1, 0x1e

    iput v1, p0, Lengine/touchpanel/MessageElemet;->h:I

    .line 32
    return-void

    .line 25
    :catch_0
    move-exception v0

    .line 27
    .local v0, "e":Ljava/lang/OutOfMemoryError;
    invoke-static {}, Ljava/lang/System;->gc()V

    .line 28
    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-static {}, Lengine/cache/ImageConfig;->getInstance()Lengine/cache/ImageConfig;

    move-result-object v3

    invoke-virtual {v3}, Lengine/cache/ImageConfig;->getOptions()Landroid/graphics/BitmapFactory$Options;

    move-result-object v3

    invoke-static {v1, v2, v3}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;ILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v1

    iput-object v1, p0, Lengine/touchpanel/MessageElemet;->background:Landroid/graphics/Bitmap;

    goto :goto_0
.end method


# virtual methods
.method public drawMessage(IILjava/lang/String;Landroid/graphics/Canvas;Landroid/graphics/Paint;)V
    .locals 9
    .param p1, "x"    # I
    .param p2, "y"    # I
    .param p3, "text"    # Ljava/lang/String;
    .param p4, "cv"    # Landroid/graphics/Canvas;
    .param p5, "paint"    # Landroid/graphics/Paint;

    .prologue
    const/4 v8, 0x0

    .line 35
    iget-object v0, p0, Lengine/touchpanel/MessageElemet;->background:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lengine/touchpanel/MessageElemet;->background:Landroid/graphics/Bitmap;

    int-to-float v1, p1

    int-to-float v2, p2

    invoke-virtual {p4, v0, v1, v2, p5}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 36
    :cond_0
    if-eqz p3, :cond_1

    .line 37
    const/4 v0, -0x1

    invoke-virtual {p5, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 38
    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result v0

    mul-int/lit8 v0, v0, 0x7

    iput v0, p0, Lengine/touchpanel/MessageElemet;->w:I

    .line 39
    invoke-virtual {p3}, Ljava/lang/String;->toCharArray()[C

    move-result-object v6

    .line 40
    .local v6, "c":[C
    iget v0, p0, Lengine/touchpanel/MessageElemet;->w:I

    sget v1, Lengine/game/logic/GameManager;->canvasW2:I

    if-le v0, v1, :cond_2

    .line 42
    sget v0, Lengine/game/logic/GameManager;->canvasW2:I

    iput v0, p0, Lengine/touchpanel/MessageElemet;->ww:I

    .line 43
    sget v0, Lengine/game/logic/GameManager;->canvasH2:I

    iput v0, p0, Lengine/touchpanel/MessageElemet;->hh:I

    .line 48
    :goto_0
    int-to-float v1, p1

    int-to-float v2, p2

    iget v0, p0, Lengine/touchpanel/MessageElemet;->ww:I

    add-int/2addr v0, p1

    int-to-float v3, v0

    iget v0, p0, Lengine/touchpanel/MessageElemet;->hh:I

    add-int/2addr v0, p2

    int-to-float v4, v0

    move-object v0, p4

    move-object v5, p5

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 49
    const/high16 v0, -0x1000000

    invoke-virtual {p5, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 50
    iput v8, p0, Lengine/touchpanel/MessageElemet;->countY:I

    .line 51
    iput v8, p0, Lengine/touchpanel/MessageElemet;->countX:I

    .line 52
    const/4 v7, 0x0

    .local v7, "i":I
    :goto_1
    array-length v0, v6

    if-lt v7, v0, :cond_3

    .line 62
    .end local v6    # "c":[C
    .end local v7    # "i":I
    :cond_1
    return-void

    .line 45
    .restart local v6    # "c":[C
    :cond_2
    iget v0, p0, Lengine/touchpanel/MessageElemet;->w:I

    iput v0, p0, Lengine/touchpanel/MessageElemet;->ww:I

    .line 46
    iget v0, p0, Lengine/touchpanel/MessageElemet;->h:I

    iput v0, p0, Lengine/touchpanel/MessageElemet;->hh:I

    goto :goto_0

    .line 53
    .restart local v7    # "i":I
    :cond_3
    iget v0, p0, Lengine/touchpanel/MessageElemet;->countX:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lengine/touchpanel/MessageElemet;->countX:I

    .line 54
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    aget-char v1, v6, v7

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    add-int/lit8 v1, p1, 0x5

    iget v2, p0, Lengine/touchpanel/MessageElemet;->countX:I

    mul-int/lit8 v2, v2, 0x7

    add-int/2addr v1, v2

    int-to-float v1, v1

    add-int/lit8 v2, p2, 0x14

    iget v3, p0, Lengine/touchpanel/MessageElemet;->countY:I

    mul-int/lit8 v3, v3, 0xc

    add-int/2addr v2, v3

    int-to-float v2, v2

    invoke-virtual {p4, v0, v1, v2, p5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 55
    iget v0, p0, Lengine/touchpanel/MessageElemet;->countX:I

    mul-int/lit8 v0, v0, 0x7

    sget v1, Lengine/game/logic/GameManager;->canvasW2:I

    if-le v0, v1, :cond_4

    .line 56
    iget v0, p0, Lengine/touchpanel/MessageElemet;->countY:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lengine/touchpanel/MessageElemet;->countY:I

    .line 57
    iput v8, p0, Lengine/touchpanel/MessageElemet;->countX:I

    .line 52
    :cond_4
    add-int/lit8 v7, v7, 0x1

    goto :goto_1
.end method
