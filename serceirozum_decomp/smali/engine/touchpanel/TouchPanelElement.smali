.class public abstract Lengine/touchpanel/TouchPanelElement;
.super Ljava/lang/Object;
.source "TouchPanelElement.java"


# instance fields
.field public background:Landroid/graphics/Bitmap;

.field public backgroundPush:Landroid/graphics/Bitmap;

.field public context:Landroid/content/Context;

.field public pxH:I

.field public pxHPush:I

.field public pxW:I

.field public pxWPush:I

.field public pxX:I

.field public pxY:I

.field public text:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/Integer;IIIILandroid/content/Context;)V
    .locals 2
    .param p1, "backgroundRes"    # Ljava/lang/Integer;
    .param p2, "pxX"    # I
    .param p3, "pxY"    # I
    .param p4, "pxW"    # I
    .param p5, "pxH"    # I
    .param p6, "context"    # Landroid/content/Context;

    .prologue
    const/4 v1, 0x0

    const/4 v0, -0x1

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 12
    iput v0, p0, Lengine/touchpanel/TouchPanelElement;->pxW:I

    iput v0, p0, Lengine/touchpanel/TouchPanelElement;->pxH:I

    iput v0, p0, Lengine/touchpanel/TouchPanelElement;->pxWPush:I

    iput v0, p0, Lengine/touchpanel/TouchPanelElement;->pxHPush:I

    .line 13
    iput-object v1, p0, Lengine/touchpanel/TouchPanelElement;->background:Landroid/graphics/Bitmap;

    iput-object v1, p0, Lengine/touchpanel/TouchPanelElement;->backgroundPush:Landroid/graphics/Bitmap;

    .line 15
    iput-object v1, p0, Lengine/touchpanel/TouchPanelElement;->text:Ljava/lang/String;

    .line 19
    iput p2, p0, Lengine/touchpanel/TouchPanelElement;->pxX:I

    .line 20
    iput p3, p0, Lengine/touchpanel/TouchPanelElement;->pxY:I

    .line 21
    iput p4, p0, Lengine/touchpanel/TouchPanelElement;->pxW:I

    .line 22
    iput p5, p0, Lengine/touchpanel/TouchPanelElement;->pxH:I

    .line 23
    iput-object p6, p0, Lengine/touchpanel/TouchPanelElement;->context:Landroid/content/Context;

    .line 24
    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {p0, v0}, Lengine/touchpanel/TouchPanelElement;->creatBackground(I)V

    .line 25
    :cond_0
    return-void
.end method

.method public constructor <init>(Ljava/lang/Integer;IILandroid/content/Context;)V
    .locals 2
    .param p1, "backgroundRes"    # Ljava/lang/Integer;
    .param p2, "pxX"    # I
    .param p3, "pxY"    # I
    .param p4, "context"    # Landroid/content/Context;

    .prologue
    const/4 v1, 0x0

    const/4 v0, -0x1

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 12
    iput v0, p0, Lengine/touchpanel/TouchPanelElement;->pxW:I

    iput v0, p0, Lengine/touchpanel/TouchPanelElement;->pxH:I

    iput v0, p0, Lengine/touchpanel/TouchPanelElement;->pxWPush:I

    iput v0, p0, Lengine/touchpanel/TouchPanelElement;->pxHPush:I

    .line 13
    iput-object v1, p0, Lengine/touchpanel/TouchPanelElement;->background:Landroid/graphics/Bitmap;

    iput-object v1, p0, Lengine/touchpanel/TouchPanelElement;->backgroundPush:Landroid/graphics/Bitmap;

    .line 15
    iput-object v1, p0, Lengine/touchpanel/TouchPanelElement;->text:Ljava/lang/String;

    .line 28
    iput p2, p0, Lengine/touchpanel/TouchPanelElement;->pxX:I

    .line 29
    iput p3, p0, Lengine/touchpanel/TouchPanelElement;->pxY:I

    .line 30
    iput-object p4, p0, Lengine/touchpanel/TouchPanelElement;->context:Landroid/content/Context;

    .line 31
    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {p0, v0}, Lengine/touchpanel/TouchPanelElement;->creatBackground(I)V

    .line 32
    :cond_0
    return-void
.end method

.method public constructor <init>(Ljava/lang/Integer;Ljava/lang/Integer;IIIILandroid/content/Context;)V
    .locals 2
    .param p1, "backgroundRes"    # Ljava/lang/Integer;
    .param p2, "backgroundPushRes"    # Ljava/lang/Integer;
    .param p3, "pxX"    # I
    .param p4, "pxY"    # I
    .param p5, "pxW"    # I
    .param p6, "pxH"    # I
    .param p7, "context"    # Landroid/content/Context;

    .prologue
    const/4 v1, 0x0

    const/4 v0, -0x1

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 12
    iput v0, p0, Lengine/touchpanel/TouchPanelElement;->pxW:I

    iput v0, p0, Lengine/touchpanel/TouchPanelElement;->pxH:I

    iput v0, p0, Lengine/touchpanel/TouchPanelElement;->pxWPush:I

    iput v0, p0, Lengine/touchpanel/TouchPanelElement;->pxHPush:I

    .line 13
    iput-object v1, p0, Lengine/touchpanel/TouchPanelElement;->background:Landroid/graphics/Bitmap;

    iput-object v1, p0, Lengine/touchpanel/TouchPanelElement;->backgroundPush:Landroid/graphics/Bitmap;

    .line 15
    iput-object v1, p0, Lengine/touchpanel/TouchPanelElement;->text:Ljava/lang/String;

    .line 35
    iput p3, p0, Lengine/touchpanel/TouchPanelElement;->pxX:I

    .line 36
    iput p4, p0, Lengine/touchpanel/TouchPanelElement;->pxY:I

    .line 37
    iput p5, p0, Lengine/touchpanel/TouchPanelElement;->pxW:I

    .line 38
    iput p6, p0, Lengine/touchpanel/TouchPanelElement;->pxH:I

    .line 39
    iput p5, p0, Lengine/touchpanel/TouchPanelElement;->pxWPush:I

    .line 40
    iput p6, p0, Lengine/touchpanel/TouchPanelElement;->pxHPush:I

    .line 41
    iput-object p7, p0, Lengine/touchpanel/TouchPanelElement;->context:Landroid/content/Context;

    .line 42
    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {p0, v0}, Lengine/touchpanel/TouchPanelElement;->creatBackground(I)V

    .line 43
    :cond_0
    return-void
.end method

.method public constructor <init>(Ljava/lang/Integer;Ljava/lang/Integer;IILandroid/content/Context;)V
    .locals 2
    .param p1, "backgroundRes"    # Ljava/lang/Integer;
    .param p2, "backgroundPushRes"    # Ljava/lang/Integer;
    .param p3, "pxX"    # I
    .param p4, "pxY"    # I
    .param p5, "context"    # Landroid/content/Context;

    .prologue
    const/4 v1, 0x0

    const/4 v0, -0x1

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 12
    iput v0, p0, Lengine/touchpanel/TouchPanelElement;->pxW:I

    iput v0, p0, Lengine/touchpanel/TouchPanelElement;->pxH:I

    iput v0, p0, Lengine/touchpanel/TouchPanelElement;->pxWPush:I

    iput v0, p0, Lengine/touchpanel/TouchPanelElement;->pxHPush:I

    .line 13
    iput-object v1, p0, Lengine/touchpanel/TouchPanelElement;->background:Landroid/graphics/Bitmap;

    iput-object v1, p0, Lengine/touchpanel/TouchPanelElement;->backgroundPush:Landroid/graphics/Bitmap;

    .line 15
    iput-object v1, p0, Lengine/touchpanel/TouchPanelElement;->text:Ljava/lang/String;

    .line 46
    iput p3, p0, Lengine/touchpanel/TouchPanelElement;->pxX:I

    .line 47
    iput p4, p0, Lengine/touchpanel/TouchPanelElement;->pxY:I

    .line 48
    iput-object p5, p0, Lengine/touchpanel/TouchPanelElement;->context:Landroid/content/Context;

    .line 49
    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {p0, v0}, Lengine/touchpanel/TouchPanelElement;->creatBackground(I)V

    .line 50
    :cond_0
    if-eqz p2, :cond_1

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {p0, v0}, Lengine/touchpanel/TouchPanelElement;->creatBackgroundPush(I)V

    .line 51
    :cond_1
    return-void
.end method


# virtual methods
.method public creatBackground(I)V
    .locals 5
    .param p1, "backgroundRes"    # I

    .prologue
    .line 54
    const/4 v1, 0x0

    iput-object v1, p0, Lengine/touchpanel/TouchPanelElement;->background:Landroid/graphics/Bitmap;

    .line 56
    :try_start_0
    iget-object v1, p0, Lengine/touchpanel/TouchPanelElement;->context:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-static {}, Lengine/cache/ImageConfig;->getInstance()Lengine/cache/ImageConfig;

    move-result-object v2

    invoke-virtual {v2}, Lengine/cache/ImageConfig;->getOptions()Landroid/graphics/BitmapFactory$Options;

    move-result-object v2

    invoke-static {v1, p1, v2}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;ILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v1

    iput-object v1, p0, Lengine/touchpanel/TouchPanelElement;->background:Landroid/graphics/Bitmap;
    :try_end_0
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_0} :catch_0

    .line 66
    :goto_0
    iget v1, p0, Lengine/touchpanel/TouchPanelElement;->pxW:I

    if-lez v1, :cond_0

    iget v1, p0, Lengine/touchpanel/TouchPanelElement;->pxW:I

    iget-object v2, p0, Lengine/touchpanel/TouchPanelElement;->background:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    if-ne v1, v2, :cond_1

    :cond_0
    iget v1, p0, Lengine/touchpanel/TouchPanelElement;->pxH:I

    if-lez v1, :cond_2

    iget v1, p0, Lengine/touchpanel/TouchPanelElement;->pxH:I

    iget-object v2, p0, Lengine/touchpanel/TouchPanelElement;->background:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    if-eq v1, v2, :cond_2

    .line 69
    :cond_1
    iget-object v1, p0, Lengine/touchpanel/TouchPanelElement;->background:Landroid/graphics/Bitmap;

    iget v2, p0, Lengine/touchpanel/TouchPanelElement;->pxW:I

    iget v3, p0, Lengine/touchpanel/TouchPanelElement;->pxH:I

    const/4 v4, 0x0

    invoke-static {v1, v2, v3, v4}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object v1

    iput-object v1, p0, Lengine/touchpanel/TouchPanelElement;->background:Landroid/graphics/Bitmap;

    .line 74
    :goto_1
    return-void

    .line 58
    :catch_0
    move-exception v0

    .line 60
    .local v0, "e":Ljava/lang/OutOfMemoryError;
    invoke-static {}, Ljava/lang/System;->gc()V

    .line 61
    iget-object v1, p0, Lengine/touchpanel/TouchPanelElement;->context:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-static {}, Lengine/cache/ImageConfig;->getInstance()Lengine/cache/ImageConfig;

    move-result-object v2

    invoke-virtual {v2}, Lengine/cache/ImageConfig;->getOptions()Landroid/graphics/BitmapFactory$Options;

    move-result-object v2

    invoke-static {v1, p1, v2}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;ILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v1

    iput-object v1, p0, Lengine/touchpanel/TouchPanelElement;->background:Landroid/graphics/Bitmap;

    goto :goto_0

    .line 71
    .end local v0    # "e":Ljava/lang/OutOfMemoryError;
    :cond_2
    iget-object v1, p0, Lengine/touchpanel/TouchPanelElement;->background:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    iput v1, p0, Lengine/touchpanel/TouchPanelElement;->pxW:I

    .line 72
    iget-object v1, p0, Lengine/touchpanel/TouchPanelElement;->background:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    iput v1, p0, Lengine/touchpanel/TouchPanelElement;->pxH:I

    goto :goto_1
.end method

.method public creatBackgroundPush(I)V
    .locals 5
    .param p1, "backgroundRes"    # I

    .prologue
    const/4 v2, 0x1

    const/4 v3, 0x0

    .line 78
    :try_start_0
    iget-object v1, p0, Lengine/touchpanel/TouchPanelElement;->context:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-static {}, Lengine/cache/ImageConfig;->getInstance()Lengine/cache/ImageConfig;

    move-result-object v4

    invoke-virtual {v4}, Lengine/cache/ImageConfig;->getOptions()Landroid/graphics/BitmapFactory$Options;

    move-result-object v4

    invoke-static {v1, p1, v4}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;ILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v1

    iput-object v1, p0, Lengine/touchpanel/TouchPanelElement;->backgroundPush:Landroid/graphics/Bitmap;
    :try_end_0
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_0} :catch_0

    .line 84
    :goto_0
    iget v1, p0, Lengine/touchpanel/TouchPanelElement;->pxWPush:I

    if-lez v1, :cond_0

    move v1, v2

    :goto_1
    iget v4, p0, Lengine/touchpanel/TouchPanelElement;->pxHPush:I

    if-lez v4, :cond_1

    :goto_2
    and-int/2addr v1, v2

    if-eqz v1, :cond_2

    .line 85
    iget-object v1, p0, Lengine/touchpanel/TouchPanelElement;->backgroundPush:Landroid/graphics/Bitmap;

    iget v2, p0, Lengine/touchpanel/TouchPanelElement;->pxWPush:I

    iget v4, p0, Lengine/touchpanel/TouchPanelElement;->pxHPush:I

    invoke-static {v1, v2, v4, v3}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object v1

    iput-object v1, p0, Lengine/touchpanel/TouchPanelElement;->backgroundPush:Landroid/graphics/Bitmap;

    .line 90
    :goto_3
    return-void

    .line 79
    :catch_0
    move-exception v0

    .line 81
    .local v0, "e":Ljava/lang/OutOfMemoryError;
    invoke-static {}, Ljava/lang/System;->gc()V

    .line 82
    iget-object v1, p0, Lengine/touchpanel/TouchPanelElement;->context:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-static {}, Lengine/cache/ImageConfig;->getInstance()Lengine/cache/ImageConfig;

    move-result-object v4

    invoke-virtual {v4}, Lengine/cache/ImageConfig;->getOptions()Landroid/graphics/BitmapFactory$Options;

    move-result-object v4

    invoke-static {v1, p1, v4}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;ILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v1

    iput-object v1, p0, Lengine/touchpanel/TouchPanelElement;->backgroundPush:Landroid/graphics/Bitmap;

    goto :goto_0

    .end local v0    # "e":Ljava/lang/OutOfMemoryError;
    :cond_0
    move v1, v3

    .line 84
    goto :goto_1

    :cond_1
    move v2, v3

    goto :goto_2

    .line 87
    :cond_2
    iget-object v1, p0, Lengine/touchpanel/TouchPanelElement;->backgroundPush:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    iput v1, p0, Lengine/touchpanel/TouchPanelElement;->pxWPush:I

    .line 88
    iget-object v1, p0, Lengine/touchpanel/TouchPanelElement;->backgroundPush:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    iput v1, p0, Lengine/touchpanel/TouchPanelElement;->pxHPush:I

    goto :goto_3
.end method

.method public meDraw(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V
    .locals 3
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "paint"    # Landroid/graphics/Paint;

    .prologue
    .line 98
    iget-object v0, p0, Lengine/touchpanel/TouchPanelElement;->background:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lengine/touchpanel/TouchPanelElement;->background:Landroid/graphics/Bitmap;

    iget v1, p0, Lengine/touchpanel/TouchPanelElement;->pxX:I

    int-to-float v1, v1

    iget v2, p0, Lengine/touchpanel/TouchPanelElement;->pxY:I

    int-to-float v2, v2

    invoke-virtual {p1, v0, v1, v2, p2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 99
    :cond_0
    return-void
.end method

.method public setCenter()V
    .locals 2

    .prologue
    .line 93
    sget v0, Lengine/game/logic/GameManager;->canvasW2:I

    iget v1, p0, Lengine/touchpanel/TouchPanelElement;->pxW:I

    div-int/lit8 v1, v1, 0x2

    sub-int/2addr v0, v1

    iput v0, p0, Lengine/touchpanel/TouchPanelElement;->pxX:I

    .line 94
    sget v0, Lengine/game/logic/GameManager;->canvasH2:I

    iget v1, p0, Lengine/touchpanel/TouchPanelElement;->pxH:I

    div-int/lit8 v1, v1, 0x2

    sub-int/2addr v0, v1

    iput v0, p0, Lengine/touchpanel/TouchPanelElement;->pxY:I

    .line 95
    return-void
.end method
