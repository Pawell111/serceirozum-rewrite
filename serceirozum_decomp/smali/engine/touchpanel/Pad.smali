.class public Lengine/touchpanel/Pad;
.super Ljava/lang/Object;
.source "Pad.java"


# instance fields
.field final DEG_DOWN:F

.field final DEG_DOWN_LEFT:F

.field final DEG_DOWN_RIGHT:F

.field final DEG_LEFT:F

.field final DEG_RIGHT:F

.field final DEG_UP:F

.field final DEG_UP_LEFT:F

.field final DEG_UP_RIGHT:F

.field final PR:I

.field background:Landroid/graphics/Bitmap;

.field button:Landroid/graphics/Bitmap;

.field context:Landroid/content/Context;

.field enter:[Landroid/graphics/Bitmap;

.field public enterPressed:Z

.field public enterShow:Z

.field enterX:I

.field enterY:I

.field fire:[Landroid/graphics/Bitmap;

.field public firePressed:Z

.field fireX:I

.field fireY:I

.field idEnter:I

.field idFire:I

.field idJoy:I

.field joy:[Landroid/graphics/Bitmap;

.field joyH2:I

.field joyX:I

.field joyY:I

.field public joy_pressed:Z

.field pozX:I

.field pozY:I

.field tempCount:I

.field tempH:I

.field tempW:I

.field x0:I

.field x00:I

.field x0j:I

.field y0:I

.field y00:I

.field y0j:I


# direct methods
.method public constructor <init>(Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Landroid/content/Context;II)V
    .locals 6
    .param p1, "resBackGround"    # Ljava/lang/Integer;
    .param p2, "resButton"    # Ljava/lang/Integer;
    .param p3, "resJoy"    # Ljava/lang/Integer;
    .param p4, "context"    # Landroid/content/Context;
    .param p5, "pozX"    # I
    .param p6, "pozY"    # I

    .prologue
    const/4 v5, 0x2

    const/4 v4, 0x1

    const/4 v3, 0x0

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    iput v3, p0, Lengine/touchpanel/Pad;->pozY:I

    .line 19
    iput v3, p0, Lengine/touchpanel/Pad;->idJoy:I

    iput v3, p0, Lengine/touchpanel/Pad;->idEnter:I

    iput v3, p0, Lengine/touchpanel/Pad;->idFire:I

    .line 21
    iput-boolean v3, p0, Lengine/touchpanel/Pad;->enterShow:Z

    iput-boolean v3, p0, Lengine/touchpanel/Pad;->enterPressed:Z

    .line 22
    iput-boolean v3, p0, Lengine/touchpanel/Pad;->firePressed:Z

    iput-boolean v3, p0, Lengine/touchpanel/Pad;->joy_pressed:Z

    .line 28
    const/high16 v0, 0x43a50000    # 330.0f

    iput v0, p0, Lengine/touchpanel/Pad;->DEG_RIGHT:F

    const/high16 v0, 0x41f00000    # 30.0f

    iput v0, p0, Lengine/touchpanel/Pad;->DEG_UP_RIGHT:F

    const/high16 v0, 0x42700000    # 60.0f

    iput v0, p0, Lengine/touchpanel/Pad;->DEG_UP:F

    .line 29
    const/high16 v0, 0x42f00000    # 120.0f

    iput v0, p0, Lengine/touchpanel/Pad;->DEG_UP_LEFT:F

    const/high16 v0, 0x43160000    # 150.0f

    iput v0, p0, Lengine/touchpanel/Pad;->DEG_LEFT:F

    const/high16 v0, 0x43520000    # 210.0f

    iput v0, p0, Lengine/touchpanel/Pad;->DEG_DOWN_LEFT:F

    .line 30
    const/high16 v0, 0x43700000    # 240.0f

    iput v0, p0, Lengine/touchpanel/Pad;->DEG_DOWN:F

    const/high16 v0, 0x43960000    # 300.0f

    iput v0, p0, Lengine/touchpanel/Pad;->DEG_DOWN_RIGHT:F

    .line 34
    iput-object p4, p0, Lengine/touchpanel/Pad;->context:Landroid/content/Context;

    .line 35
    add-int/lit8 v0, p5, 0xa

    iput v0, p0, Lengine/touchpanel/Pad;->pozX:I

    .line 36
    iput p6, p0, Lengine/touchpanel/Pad;->pozY:I

    .line 37
    invoke-direct {p0, p1, p4}, Lengine/touchpanel/Pad;->creatBitmap(Ljava/lang/Integer;Landroid/content/Context;)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lengine/touchpanel/Pad;->background:Landroid/graphics/Bitmap;

    .line 38
    invoke-direct {p0, p2, p4}, Lengine/touchpanel/Pad;->creatBitmap(Ljava/lang/Integer;Landroid/content/Context;)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lengine/touchpanel/Pad;->button:Landroid/graphics/Bitmap;

    .line 39
    new-array v0, v5, [Landroid/graphics/Bitmap;

    iput-object v0, p0, Lengine/touchpanel/Pad;->joy:[Landroid/graphics/Bitmap;

    .line 40
    iget-object v0, p0, Lengine/touchpanel/Pad;->joy:[Landroid/graphics/Bitmap;

    invoke-direct {p0, p3, p4}, Lengine/touchpanel/Pad;->creatBitmap(Ljava/lang/Integer;Landroid/content/Context;)Landroid/graphics/Bitmap;

    move-result-object v1

    aput-object v1, v0, v3

    .line 41
    iget-object v0, p0, Lengine/touchpanel/Pad;->joy:[Landroid/graphics/Bitmap;

    const v1, 0x7f020039

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-direct {p0, v1, p4}, Lengine/touchpanel/Pad;->creatBitmap(Ljava/lang/Integer;Landroid/content/Context;)Landroid/graphics/Bitmap;

    move-result-object v1

    aput-object v1, v0, v4

    .line 42
    const/4 v0, 0x4

    new-array v0, v0, [Landroid/graphics/Bitmap;

    iput-object v0, p0, Lengine/touchpanel/Pad;->fire:[Landroid/graphics/Bitmap;

    .line 43
    iget-object v0, p0, Lengine/touchpanel/Pad;->fire:[Landroid/graphics/Bitmap;

    const v1, 0x7f0200cd

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-direct {p0, v1, p4}, Lengine/touchpanel/Pad;->creatBitmap(Ljava/lang/Integer;Landroid/content/Context;)Landroid/graphics/Bitmap;

    move-result-object v1

    aput-object v1, v0, v3

    .line 44
    iget-object v0, p0, Lengine/touchpanel/Pad;->fire:[Landroid/graphics/Bitmap;

    const v1, 0x7f0200d7

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-direct {p0, v1, p4}, Lengine/touchpanel/Pad;->creatBitmap(Ljava/lang/Integer;Landroid/content/Context;)Landroid/graphics/Bitmap;

    move-result-object v1

    aput-object v1, v0, v4

    .line 45
    iget-object v0, p0, Lengine/touchpanel/Pad;->fire:[Landroid/graphics/Bitmap;

    const v1, 0x7f0200ce

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-direct {p0, v1, p4}, Lengine/touchpanel/Pad;->creatBitmap(Ljava/lang/Integer;Landroid/content/Context;)Landroid/graphics/Bitmap;

    move-result-object v1

    aput-object v1, v0, v5

    .line 46
    iget-object v0, p0, Lengine/touchpanel/Pad;->fire:[Landroid/graphics/Bitmap;

    const/4 v1, 0x3

    const v2, 0x7f0200d8

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-direct {p0, v2, p4}, Lengine/touchpanel/Pad;->creatBitmap(Ljava/lang/Integer;Landroid/content/Context;)Landroid/graphics/Bitmap;

    move-result-object v2

    aput-object v2, v0, v1

    .line 48
    new-array v0, v5, [Landroid/graphics/Bitmap;

    iput-object v0, p0, Lengine/touchpanel/Pad;->enter:[Landroid/graphics/Bitmap;

    .line 49
    iget-object v0, p0, Lengine/touchpanel/Pad;->enter:[Landroid/graphics/Bitmap;

    const/high16 v1, 0x7f020000

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-direct {p0, v1, p4}, Lengine/touchpanel/Pad;->creatBitmap(Ljava/lang/Integer;Landroid/content/Context;)Landroid/graphics/Bitmap;

    move-result-object v1

    aput-object v1, v0, v3

    .line 50
    iget-object v0, p0, Lengine/touchpanel/Pad;->enter:[Landroid/graphics/Bitmap;

    const v1, 0x7f020001

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-direct {p0, v1, p4}, Lengine/touchpanel/Pad;->creatBitmap(Ljava/lang/Integer;Landroid/content/Context;)Landroid/graphics/Bitmap;

    move-result-object v1

    aput-object v1, v0, v4

    .line 52
    iget-object v0, p0, Lengine/touchpanel/Pad;->background:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    sub-int v0, p6, v0

    add-int/lit8 v0, v0, -0xa

    iput v0, p0, Lengine/touchpanel/Pad;->pozY:I

    .line 54
    iget v0, p0, Lengine/touchpanel/Pad;->pozX:I

    iget-object v1, p0, Lengine/touchpanel/Pad;->background:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    add-int/2addr v0, v1

    iget-object v1, p0, Lengine/touchpanel/Pad;->button:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    sub-int/2addr v0, v1

    iput v0, p0, Lengine/touchpanel/Pad;->x0:I

    .line 55
    iget v0, p0, Lengine/touchpanel/Pad;->pozY:I

    iget-object v1, p0, Lengine/touchpanel/Pad;->background:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    add-int/2addr v0, v1

    .line 56
    iget-object v1, p0, Lengine/touchpanel/Pad;->button:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    sub-int/2addr v0, v1

    .line 55
    iput v0, p0, Lengine/touchpanel/Pad;->y0:I

    .line 57
    iget v0, p0, Lengine/touchpanel/Pad;->pozX:I

    iget-object v1, p0, Lengine/touchpanel/Pad;->background:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    add-int/2addr v0, v1

    iget-object v1, p0, Lengine/touchpanel/Pad;->joy:[Landroid/graphics/Bitmap;

    aget-object v1, v1, v3

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    sub-int/2addr v0, v1

    iput v0, p0, Lengine/touchpanel/Pad;->x0j:I

    .line 58
    iget v0, p0, Lengine/touchpanel/Pad;->pozY:I

    iget-object v1, p0, Lengine/touchpanel/Pad;->background:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    add-int/2addr v0, v1

    .line 59
    iget-object v1, p0, Lengine/touchpanel/Pad;->joy:[Landroid/graphics/Bitmap;

    aget-object v1, v1, v3

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    sub-int/2addr v0, v1

    .line 58
    iput v0, p0, Lengine/touchpanel/Pad;->y0j:I

    .line 60
    iget v0, p0, Lengine/touchpanel/Pad;->pozX:I

    iget-object v1, p0, Lengine/touchpanel/Pad;->background:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    add-int/2addr v0, v1

    iput v0, p0, Lengine/touchpanel/Pad;->x00:I

    .line 61
    iget v0, p0, Lengine/touchpanel/Pad;->pozY:I

    iget-object v1, p0, Lengine/touchpanel/Pad;->background:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    add-int/2addr v0, v1

    iput v0, p0, Lengine/touchpanel/Pad;->y00:I

    .line 62
    sget v0, Lengine/game/logic/GameManager;->canvasW:I

    iget-object v1, p0, Lengine/touchpanel/Pad;->fire:[Landroid/graphics/Bitmap;

    aget-object v1, v1, v3

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    sub-int/2addr v0, v1

    add-int/lit8 v0, v0, -0xa

    iput v0, p0, Lengine/touchpanel/Pad;->enterX:I

    .line 63
    sget v0, Lengine/game/logic/GameManager;->canvasH:I

    iget-object v1, p0, Lengine/touchpanel/Pad;->fire:[Landroid/graphics/Bitmap;

    aget-object v1, v1, v3

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    sub-int/2addr v0, v1

    add-int/lit8 v0, v0, -0xa

    iget-object v1, p0, Lengine/touchpanel/Pad;->fire:[Landroid/graphics/Bitmap;

    aget-object v1, v1, v3

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    sub-int/2addr v0, v1

    iput v0, p0, Lengine/touchpanel/Pad;->enterY:I

    .line 64
    sget v0, Lengine/game/logic/GameManager;->canvasW:I

    iget-object v1, p0, Lengine/touchpanel/Pad;->fire:[Landroid/graphics/Bitmap;

    aget-object v1, v1, v3

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    sub-int/2addr v0, v1

    add-int/lit8 v0, v0, -0xa

    iget-object v1, p0, Lengine/touchpanel/Pad;->enter:[Landroid/graphics/Bitmap;

    aget-object v1, v1, v3

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    sub-int/2addr v0, v1

    iput v0, p0, Lengine/touchpanel/Pad;->fireX:I

    .line 65
    sget v0, Lengine/game/logic/GameManager;->canvasH:I

    iget-object v1, p0, Lengine/touchpanel/Pad;->fire:[Landroid/graphics/Bitmap;

    aget-object v1, v1, v3

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    sub-int/2addr v0, v1

    add-int/lit8 v0, v0, -0xa

    iput v0, p0, Lengine/touchpanel/Pad;->fireY:I

    .line 66
    invoke-virtual {p0}, Lengine/touchpanel/Pad;->resetJoy()V

    .line 67
    const/16 v0, 0x2d

    iput v0, p0, Lengine/touchpanel/Pad;->PR:I

    .line 68
    const/16 v0, 0x10

    iput v0, p0, Lengine/touchpanel/Pad;->tempCount:I

    .line 69
    iget-object v0, p0, Lengine/touchpanel/Pad;->joy:[Landroid/graphics/Bitmap;

    aget-object v0, v0, v3

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    iget v1, p0, Lengine/touchpanel/Pad;->tempCount:I

    div-int/2addr v0, v1

    iput v0, p0, Lengine/touchpanel/Pad;->tempW:I

    .line 70
    iget-object v0, p0, Lengine/touchpanel/Pad;->joy:[Landroid/graphics/Bitmap;

    aget-object v0, v0, v3

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    iget v1, p0, Lengine/touchpanel/Pad;->tempCount:I

    div-int/2addr v0, v1

    iput v0, p0, Lengine/touchpanel/Pad;->tempH:I

    .line 71
    iget-object v0, p0, Lengine/touchpanel/Pad;->joy:[Landroid/graphics/Bitmap;

    aget-object v0, v0, v3

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    iput v0, p0, Lengine/touchpanel/Pad;->joyH2:I

    .line 72
    return-void
.end method

.method private creatBitmap(Ljava/lang/Integer;Landroid/content/Context;)Landroid/graphics/Bitmap;
    .locals 5
    .param p1, "res"    # Ljava/lang/Integer;
    .param p2, "context"    # Landroid/content/Context;

    .prologue
    .line 75
    const/4 v0, 0x0

    .line 77
    .local v0, "bmp":Landroid/graphics/Bitmap;
    :try_start_0
    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-static {}, Lengine/cache/ImageConfig;->getInstance()Lengine/cache/ImageConfig;

    move-result-object v4

    invoke-virtual {v4}, Lengine/cache/ImageConfig;->getOptions()Landroid/graphics/BitmapFactory$Options;

    move-result-object v4

    invoke-static {v2, v3, v4}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;ILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;
    :try_end_0
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v0

    .line 83
    :goto_0
    return-object v0

    .line 78
    :catch_0
    move-exception v1

    .line 80
    .local v1, "e":Ljava/lang/OutOfMemoryError;
    invoke-static {}, Ljava/lang/System;->gc()V

    .line 81
    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-static {}, Lengine/cache/ImageConfig;->getInstance()Lengine/cache/ImageConfig;

    move-result-object v4

    invoke-virtual {v4}, Lengine/cache/ImageConfig;->getOptions()Landroid/graphics/BitmapFactory$Options;

    move-result-object v4

    invoke-static {v2, v3, v4}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;ILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    goto :goto_0
.end method

.method public static degToRad(I)D
    .locals 4
    .param p0, "deg"    # I

    .prologue
    .line 259
    int-to-double v0, p0

    const-wide v2, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v0, v2

    const-wide v2, 0x4066800000000000L    # 180.0

    div-double/2addr v0, v2

    return-wide v0
.end method

.method private getDist(IIII)D
    .locals 3
    .param p1, "x1"    # I
    .param p2, "y1"    # I
    .param p3, "x2"    # I
    .param p4, "y2"    # I

    .prologue
    .line 113
    mul-int v0, p3, p3

    mul-int/lit8 v1, p3, 0x2

    mul-int/2addr v1, p1

    sub-int/2addr v0, v1

    mul-int v1, p1, p1

    add-int/2addr v0, v1

    .line 114
    mul-int v1, p4, p4

    mul-int/lit8 v2, p4, 0x2

    mul-int/2addr v2, p2

    sub-int/2addr v1, v2

    mul-int v2, p2, p2

    add-int/2addr v1, v2

    .line 113
    add-int/2addr v0, v1

    int-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    return-wide v0
.end method

.method public static radToDeg(D)D
    .locals 4
    .param p0, "rad"    # D

    .prologue
    .line 263
    const-wide v0, 0x4066800000000000L    # 180.0

    mul-double/2addr v0, p0

    const-wide v2, 0x400921fb54442d18L    # Math.PI

    div-double/2addr v0, v2

    return-wide v0
.end method


# virtual methods
.method public action(FF)I
    .locals 7
    .param p1, "alfa_deg"    # F
    .param p2, "alfa_degY"    # F

    .prologue
    const/high16 v6, 0x42f00000    # 120.0f

    const/high16 v5, 0x42700000    # 60.0f

    const/high16 v4, 0x41f00000    # 30.0f

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 200
    iget v2, p0, Lengine/touchpanel/Pad;->joyY:I

    iget v3, p0, Lengine/touchpanel/Pad;->joyH2:I

    add-int/2addr v2, v3

    iget v3, p0, Lengine/touchpanel/Pad;->y00:I

    if-le v2, v3, :cond_0

    .line 201
    const/high16 v2, 0x43b40000    # 360.0f

    sub-float p1, v2, p1

    .line 207
    :cond_0
    const/4 v2, 0x0

    cmpl-float v2, p1, v2

    if-ltz v2, :cond_3

    move v3, v0

    :goto_0
    cmpg-float v2, p1, v4

    if-gez v2, :cond_4

    move v2, v0

    :goto_1
    and-int/2addr v2, v3

    if-nez v2, :cond_1

    const/high16 v2, 0x43a50000    # 330.0f

    cmpl-float v2, p1, v2

    if-ltz v2, :cond_5

    .line 211
    :cond_1
    const/4 v0, 0x2

    .line 254
    :cond_2
    :goto_2
    return v0

    :cond_3
    move v3, v1

    .line 207
    goto :goto_0

    :cond_4
    move v2, v1

    goto :goto_1

    .line 212
    :cond_5
    cmpl-float v2, p1, v4

    if-ltz v2, :cond_6

    move v3, v0

    :goto_3
    cmpg-float v2, p1, v5

    if-gez v2, :cond_7

    move v2, v0

    :goto_4
    and-int/2addr v2, v3

    if-eqz v2, :cond_8

    .line 216
    const/4 v0, 0x6

    goto :goto_2

    :cond_6
    move v3, v1

    .line 212
    goto :goto_3

    :cond_7
    move v2, v1

    goto :goto_4

    .line 217
    :cond_8
    cmpl-float v2, p1, v5

    if-ltz v2, :cond_9

    move v3, v0

    :goto_5
    cmpg-float v2, p1, v6

    if-gez v2, :cond_a

    move v2, v0

    :goto_6
    and-int/2addr v2, v3

    if-eqz v2, :cond_b

    .line 222
    const/4 v0, 0x4

    goto :goto_2

    :cond_9
    move v3, v1

    .line 217
    goto :goto_5

    :cond_a
    move v2, v1

    goto :goto_6

    .line 223
    :cond_b
    cmpl-float v2, p1, v6

    if-ltz v2, :cond_c

    move v3, v0

    :goto_7
    const/high16 v2, 0x43160000    # 150.0f

    cmpg-float v2, p1, v2

    if-gez v2, :cond_d

    move v2, v0

    :goto_8
    and-int/2addr v2, v3

    if-eqz v2, :cond_e

    .line 228
    const/4 v0, 0x7

    goto :goto_2

    :cond_c
    move v3, v1

    .line 223
    goto :goto_7

    :cond_d
    move v2, v1

    goto :goto_8

    .line 229
    :cond_e
    const/high16 v2, 0x43160000    # 150.0f

    cmpl-float v2, p1, v2

    if-ltz v2, :cond_f

    move v3, v0

    :goto_9
    const/high16 v2, 0x43520000    # 210.0f

    cmpg-float v2, p1, v2

    if-gez v2, :cond_10

    move v2, v0

    :goto_a
    and-int/2addr v2, v3

    if-nez v2, :cond_2

    .line 234
    const/high16 v2, 0x43520000    # 210.0f

    cmpl-float v2, p1, v2

    if-ltz v2, :cond_11

    move v3, v0

    :goto_b
    const/high16 v2, 0x43700000    # 240.0f

    cmpg-float v2, p1, v2

    if-gez v2, :cond_12

    move v2, v0

    :goto_c
    and-int/2addr v2, v3

    if-eqz v2, :cond_13

    .line 239
    const/16 v0, 0x8

    goto :goto_2

    :cond_f
    move v3, v1

    .line 229
    goto :goto_9

    :cond_10
    move v2, v1

    goto :goto_a

    :cond_11
    move v3, v1

    .line 234
    goto :goto_b

    :cond_12
    move v2, v1

    goto :goto_c

    .line 240
    :cond_13
    const/high16 v2, 0x43700000    # 240.0f

    cmpl-float v2, p1, v2

    if-ltz v2, :cond_14

    move v3, v0

    :goto_d
    const/high16 v2, 0x43960000    # 300.0f

    cmpg-float v2, p1, v2

    if-gez v2, :cond_15

    move v2, v0

    :goto_e
    and-int/2addr v2, v3

    if-eqz v2, :cond_16

    .line 245
    const/4 v0, 0x3

    goto :goto_2

    :cond_14
    move v3, v1

    .line 240
    goto :goto_d

    :cond_15
    move v2, v1

    goto :goto_e

    .line 246
    :cond_16
    const/high16 v2, 0x43960000    # 300.0f

    cmpl-float v2, p1, v2

    if-ltz v2, :cond_17

    move v2, v0

    :goto_f
    const/high16 v3, 0x43a50000    # 330.0f

    cmpg-float v3, p1, v3

    if-gez v3, :cond_18

    :goto_10
    and-int/2addr v0, v2

    if-eqz v0, :cond_19

    .line 251
    const/16 v0, 0x9

    goto/16 :goto_2

    :cond_17
    move v2, v1

    .line 246
    goto :goto_f

    :cond_18
    move v0, v1

    goto :goto_10

    :cond_19
    move v0, v1

    .line 254
    goto/16 :goto_2
.end method

.method public meDraw(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V
    .locals 3
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "paint"    # Landroid/graphics/Paint;

    .prologue
    .line 87
    sget-boolean v0, Lengine/map/TiledMap;->pauseAction:Z

    if-nez v0, :cond_4

    .line 88
    iget-object v0, p0, Lengine/touchpanel/Pad;->background:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_0

    .line 89
    iget-object v0, p0, Lengine/touchpanel/Pad;->background:Landroid/graphics/Bitmap;

    iget v1, p0, Lengine/touchpanel/Pad;->pozX:I

    int-to-float v1, v1

    iget v2, p0, Lengine/touchpanel/Pad;->pozY:I

    int-to-float v2, v2

    invoke-virtual {p1, v0, v1, v2, p2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 90
    :cond_0
    iget-object v0, p0, Lengine/touchpanel/Pad;->button:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_1

    .line 91
    iget-object v0, p0, Lengine/touchpanel/Pad;->button:Landroid/graphics/Bitmap;

    iget v1, p0, Lengine/touchpanel/Pad;->pozX:I

    int-to-float v1, v1

    iget v2, p0, Lengine/touchpanel/Pad;->pozY:I

    int-to-float v2, v2

    invoke-virtual {p1, v0, v1, v2, p2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 94
    :cond_1
    iget-object v0, p0, Lengine/touchpanel/Pad;->joy:[Landroid/graphics/Bitmap;

    if-eqz v0, :cond_2

    .line 95
    iget-object v0, p0, Lengine/touchpanel/Pad;->joy:[Landroid/graphics/Bitmap;

    iget v1, p0, Lengine/touchpanel/Pad;->idJoy:I

    aget-object v0, v0, v1

    iget v1, p0, Lengine/touchpanel/Pad;->joyX:I

    int-to-float v1, v1

    iget v2, p0, Lengine/touchpanel/Pad;->joyY:I

    int-to-float v2, v2

    invoke-virtual {p1, v0, v1, v2, p2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 97
    :cond_2
    iget-boolean v0, p0, Lengine/touchpanel/Pad;->enterShow:Z

    if-eqz v0, :cond_3

    .line 98
    iget-object v0, p0, Lengine/touchpanel/Pad;->enter:[Landroid/graphics/Bitmap;

    iget v1, p0, Lengine/touchpanel/Pad;->idEnter:I

    aget-object v0, v0, v1

    .line 99
    iget v1, p0, Lengine/touchpanel/Pad;->enterX:I

    int-to-float v1, v1

    .line 100
    iget v2, p0, Lengine/touchpanel/Pad;->enterY:I

    int-to-float v2, v2

    .line 98
    invoke-virtual {p1, v0, v1, v2, p2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 103
    :cond_3
    sget v0, Lengine/map/TiledMap;->actualIdPlayer:I

    if-lez v0, :cond_4

    sget v0, Lengine/map/TiledMap;->actualIdPlayer:I

    const/4 v1, 0x3

    if-ge v0, v1, :cond_4

    .line 104
    iget-object v0, p0, Lengine/touchpanel/Pad;->fire:[Landroid/graphics/Bitmap;

    sget v1, Lengine/map/TiledMap;->actualIdPlayer:I

    iget v2, p0, Lengine/touchpanel/Pad;->idFire:I

    add-int/2addr v1, v2

    add-int/lit8 v1, v1, -0x1

    aget-object v0, v0, v1

    if-eqz v0, :cond_4

    .line 105
    iget-object v0, p0, Lengine/touchpanel/Pad;->fire:[Landroid/graphics/Bitmap;

    sget v1, Lengine/map/TiledMap;->actualIdPlayer:I

    iget v2, p0, Lengine/touchpanel/Pad;->idFire:I

    add-int/2addr v1, v2

    add-int/lit8 v1, v1, -0x1

    aget-object v0, v0, v1

    iget v1, p0, Lengine/touchpanel/Pad;->fireX:I

    int-to-float v1, v1

    .line 107
    iget v2, p0, Lengine/touchpanel/Pad;->fireY:I

    int-to-float v2, v2

    .line 105
    invoke-virtual {p1, v0, v1, v2, p2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 110
    :cond_4
    return-void
.end method

.method public resetJoy()V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 267
    iget v0, p0, Lengine/touchpanel/Pad;->x0j:I

    iput v0, p0, Lengine/touchpanel/Pad;->joyX:I

    .line 268
    iget v0, p0, Lengine/touchpanel/Pad;->y0j:I

    iput v0, p0, Lengine/touchpanel/Pad;->joyY:I

    .line 269
    iput v1, p0, Lengine/touchpanel/Pad;->idFire:I

    .line 270
    iput v1, p0, Lengine/touchpanel/Pad;->idEnter:I

    .line 271
    iput v1, p0, Lengine/touchpanel/Pad;->idJoy:I

    .line 272
    iput-boolean v1, p0, Lengine/touchpanel/Pad;->joy_pressed:Z

    .line 273
    return-void
.end method

.method public setJoyX(I)V
    .locals 0
    .param p1, "x"    # I

    .prologue
    .line 276
    iput p1, p0, Lengine/touchpanel/Pad;->joyX:I

    .line 277
    return-void
.end method

.method public setJoyY(I)V
    .locals 0
    .param p1, "y"    # I

    .prologue
    .line 280
    iput p1, p0, Lengine/touchpanel/Pad;->joyY:I

    .line 281
    return-void
.end method

.method public setX(I)V
    .locals 0
    .param p1, "x"    # I

    .prologue
    .line 284
    iput p1, p0, Lengine/touchpanel/Pad;->pozX:I

    .line 285
    return-void
.end method

.method public setY(I)V
    .locals 0
    .param p1, "y"    # I

    .prologue
    .line 288
    iput p1, p0, Lengine/touchpanel/Pad;->pozY:I

    .line 289
    return-void
.end method

.method public touchingPad(II)I
    .locals 20
    .param p1, "x"    # I
    .param p2, "y"    # I

    .prologue
    .line 119
    move-object/from16 v0, p0

    iget-boolean v15, v0, Lengine/touchpanel/Pad;->enterShow:Z

    move-object/from16 v0, p0

    iget v14, v0, Lengine/touchpanel/Pad;->enterX:I

    move/from16 v0, p1

    if-le v0, v14, :cond_0

    const/4 v14, 0x1

    :goto_0
    and-int/2addr v15, v14

    .line 120
    move-object/from16 v0, p0

    iget v14, v0, Lengine/touchpanel/Pad;->enterX:I

    move-object/from16 v0, p0

    iget-object v0, v0, Lengine/touchpanel/Pad;->enter:[Landroid/graphics/Bitmap;

    move-object/from16 v16, v0

    const/16 v17, 0x0

    aget-object v16, v16, v17

    invoke-virtual/range {v16 .. v16}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v16

    add-int v14, v14, v16

    move/from16 v0, p1

    if-ge v0, v14, :cond_1

    const/4 v14, 0x1

    .line 119
    :goto_1
    and-int/2addr v15, v14

    .line 121
    move-object/from16 v0, p0

    iget v14, v0, Lengine/touchpanel/Pad;->enterY:I

    move/from16 v0, p2

    if-le v0, v14, :cond_2

    const/4 v14, 0x1

    .line 119
    :goto_2
    and-int/2addr v15, v14

    .line 121
    move-object/from16 v0, p0

    iget v14, v0, Lengine/touchpanel/Pad;->enterY:I

    move-object/from16 v0, p0

    iget-object v0, v0, Lengine/touchpanel/Pad;->enter:[Landroid/graphics/Bitmap;

    move-object/from16 v16, v0

    const/16 v17, 0x0

    aget-object v16, v16, v17

    invoke-virtual/range {v16 .. v16}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v16

    add-int v14, v14, v16

    move/from16 v0, p2

    if-ge v0, v14, :cond_3

    const/4 v14, 0x1

    :goto_3
    and-int/2addr v14, v15

    if-eqz v14, :cond_4

    .line 122
    const/4 v14, 0x1

    move-object/from16 v0, p0

    iput v14, v0, Lengine/touchpanel/Pad;->idEnter:I

    .line 123
    const/4 v14, 0x1

    move-object/from16 v0, p0

    iput-boolean v14, v0, Lengine/touchpanel/Pad;->enterPressed:Z

    .line 124
    const/4 v14, 0x0

    .line 195
    :goto_4
    return v14

    .line 119
    :cond_0
    const/4 v14, 0x0

    goto :goto_0

    .line 120
    :cond_1
    const/4 v14, 0x0

    goto :goto_1

    .line 121
    :cond_2
    const/4 v14, 0x0

    goto :goto_2

    :cond_3
    const/4 v14, 0x0

    goto :goto_3

    .line 127
    :cond_4
    const/4 v14, 0x0

    move-object/from16 v0, p0

    iput v14, v0, Lengine/touchpanel/Pad;->idEnter:I

    .line 128
    const/4 v14, 0x0

    move-object/from16 v0, p0

    iput-boolean v14, v0, Lengine/touchpanel/Pad;->enterPressed:Z

    .line 131
    move-object/from16 v0, p0

    iget v14, v0, Lengine/touchpanel/Pad;->fireX:I

    move/from16 v0, p1

    if-le v0, v14, :cond_5

    const/4 v14, 0x1

    :goto_5
    move-object/from16 v0, p0

    iget v15, v0, Lengine/touchpanel/Pad;->fireX:I

    move-object/from16 v0, p0

    iget-object v0, v0, Lengine/touchpanel/Pad;->fire:[Landroid/graphics/Bitmap;

    move-object/from16 v16, v0

    const/16 v17, 0x0

    aget-object v16, v16, v17

    invoke-virtual/range {v16 .. v16}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v16

    add-int v15, v15, v16

    move/from16 v0, p1

    if-ge v0, v15, :cond_6

    const/4 v15, 0x1

    :goto_6
    and-int/2addr v15, v14

    move-object/from16 v0, p0

    iget v14, v0, Lengine/touchpanel/Pad;->fireY:I

    move/from16 v0, p2

    if-le v0, v14, :cond_7

    const/4 v14, 0x1

    :goto_7
    and-int/2addr v15, v14

    .line 132
    move-object/from16 v0, p0

    iget v14, v0, Lengine/touchpanel/Pad;->fireY:I

    move-object/from16 v0, p0

    iget-object v0, v0, Lengine/touchpanel/Pad;->fire:[Landroid/graphics/Bitmap;

    move-object/from16 v16, v0

    const/16 v17, 0x0

    aget-object v16, v16, v17

    invoke-virtual/range {v16 .. v16}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v16

    add-int v14, v14, v16

    move/from16 v0, p2

    if-ge v0, v14, :cond_8

    const/4 v14, 0x1

    :goto_8
    and-int/2addr v14, v15

    if-eqz v14, :cond_a

    .line 134
    sget v14, Lengine/map/TiledMap;->actualIdPlayer:I

    if-lez v14, :cond_b

    sget v14, Lengine/map/TiledMap;->actualIdPlayer:I

    const/4 v15, 0x3

    if-ge v14, v15, :cond_b

    .line 135
    sget v14, Lengine/map/TiledMap;->actualIdPlayer:I

    const/4 v15, 0x1

    if-ne v14, v15, :cond_9

    .line 136
    const/4 v14, 0x2

    move-object/from16 v0, p0

    iput v14, v0, Lengine/touchpanel/Pad;->idFire:I

    .line 137
    const/16 v14, 0xa

    goto :goto_4

    .line 131
    :cond_5
    const/4 v14, 0x0

    goto :goto_5

    :cond_6
    const/4 v15, 0x0

    goto :goto_6

    :cond_7
    const/4 v14, 0x0

    goto :goto_7

    .line 132
    :cond_8
    const/4 v14, 0x0

    goto :goto_8

    .line 139
    :cond_9
    const/4 v14, 0x2

    move-object/from16 v0, p0

    iput v14, v0, Lengine/touchpanel/Pad;->idFire:I

    .line 140
    const/4 v14, 0x1

    move-object/from16 v0, p0

    iput-boolean v14, v0, Lengine/touchpanel/Pad;->firePressed:Z

    .line 141
    const/4 v14, 0x0

    goto/16 :goto_4

    .line 152
    :cond_a
    const/4 v14, 0x0

    move-object/from16 v0, p0

    iput v14, v0, Lengine/touchpanel/Pad;->idFire:I

    .line 155
    :cond_b
    move-object/from16 v0, p0

    iget v14, v0, Lengine/touchpanel/Pad;->x00:I

    move-object/from16 v0, p0

    iget-object v15, v0, Lengine/touchpanel/Pad;->joy:[Landroid/graphics/Bitmap;

    const/16 v16, 0x0

    aget-object v15, v15, v16

    invoke-virtual {v15}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v15

    div-int/lit8 v15, v15, 0x2

    sub-int/2addr v14, v15

    move/from16 v0, p1

    if-le v0, v14, :cond_c

    const/4 v14, 0x1

    :goto_9
    move-object/from16 v0, p0

    iget v15, v0, Lengine/touchpanel/Pad;->x00:I

    move-object/from16 v0, p0

    iget-object v0, v0, Lengine/touchpanel/Pad;->joy:[Landroid/graphics/Bitmap;

    move-object/from16 v16, v0

    const/16 v17, 0x0

    aget-object v16, v16, v17

    invoke-virtual/range {v16 .. v16}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v16

    div-int/lit8 v16, v16, 0x2

    add-int v15, v15, v16

    move/from16 v0, p1

    if-ge v0, v15, :cond_d

    const/4 v15, 0x1

    :goto_a
    and-int/2addr v15, v14

    .line 156
    move-object/from16 v0, p0

    iget v14, v0, Lengine/touchpanel/Pad;->y00:I

    move-object/from16 v0, p0

    iget-object v0, v0, Lengine/touchpanel/Pad;->joy:[Landroid/graphics/Bitmap;

    move-object/from16 v16, v0

    const/16 v17, 0x0

    aget-object v16, v16, v17

    invoke-virtual/range {v16 .. v16}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v16

    div-int/lit8 v16, v16, 0x2

    sub-int v14, v14, v16

    move/from16 v0, p2

    if-le v0, v14, :cond_e

    const/4 v14, 0x1

    .line 155
    :goto_b
    and-int/2addr v15, v14

    .line 157
    move-object/from16 v0, p0

    iget v14, v0, Lengine/touchpanel/Pad;->y00:I

    move-object/from16 v0, p0

    iget-object v0, v0, Lengine/touchpanel/Pad;->joy:[Landroid/graphics/Bitmap;

    move-object/from16 v16, v0

    const/16 v17, 0x0

    aget-object v16, v16, v17

    invoke-virtual/range {v16 .. v16}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v16

    div-int/lit8 v16, v16, 0x2

    add-int v14, v14, v16

    move/from16 v0, p2

    if-ge v0, v14, :cond_f

    const/4 v14, 0x1

    :goto_c
    and-int/2addr v14, v15

    if-eqz v14, :cond_10

    .line 159
    const/4 v14, 0x1

    move-object/from16 v0, p0

    iput v14, v0, Lengine/touchpanel/Pad;->idJoy:I

    .line 160
    move-object/from16 v0, p0

    iget v14, v0, Lengine/touchpanel/Pad;->x0j:I

    move-object/from16 v0, p0

    iput v14, v0, Lengine/touchpanel/Pad;->joyX:I

    .line 161
    move-object/from16 v0, p0

    iget v14, v0, Lengine/touchpanel/Pad;->y0j:I

    move-object/from16 v0, p0

    iput v14, v0, Lengine/touchpanel/Pad;->joyY:I

    .line 164
    const/4 v14, 0x0

    goto/16 :goto_4

    .line 155
    :cond_c
    const/4 v14, 0x0

    goto :goto_9

    :cond_d
    const/4 v15, 0x0

    goto :goto_a

    .line 156
    :cond_e
    const/4 v14, 0x0

    goto :goto_b

    .line 157
    :cond_f
    const/4 v14, 0x0

    goto :goto_c

    .line 167
    :cond_10
    move-object/from16 v0, p0

    iget v14, v0, Lengine/touchpanel/Pad;->pozX:I

    move-object/from16 v0, p0

    iget-object v15, v0, Lengine/touchpanel/Pad;->background:Landroid/graphics/Bitmap;

    invoke-virtual {v15}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v15

    div-int/lit8 v15, v15, 0x4

    sub-int/2addr v14, v15

    move/from16 v0, p1

    if-le v0, v14, :cond_13

    const/4 v14, 0x1

    :goto_d
    move-object/from16 v0, p0

    iget v15, v0, Lengine/touchpanel/Pad;->pozX:I

    move-object/from16 v0, p0

    iget-object v0, v0, Lengine/touchpanel/Pad;->background:Landroid/graphics/Bitmap;

    move-object/from16 v16, v0

    invoke-virtual/range {v16 .. v16}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v16

    add-int v15, v15, v16

    move-object/from16 v0, p0

    iget-object v0, v0, Lengine/touchpanel/Pad;->background:Landroid/graphics/Bitmap;

    move-object/from16 v16, v0

    invoke-virtual/range {v16 .. v16}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v16

    div-int/lit8 v16, v16, 0x4

    add-int v15, v15, v16

    move/from16 v0, p1

    if-ge v0, v15, :cond_14

    const/4 v15, 0x1

    :goto_e
    and-int/2addr v15, v14

    .line 168
    move-object/from16 v0, p0

    iget v14, v0, Lengine/touchpanel/Pad;->pozY:I

    move-object/from16 v0, p0

    iget-object v0, v0, Lengine/touchpanel/Pad;->background:Landroid/graphics/Bitmap;

    move-object/from16 v16, v0

    invoke-virtual/range {v16 .. v16}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v16

    div-int/lit8 v16, v16, 0x4

    sub-int v14, v14, v16

    move/from16 v0, p2

    if-le v0, v14, :cond_15

    const/4 v14, 0x1

    .line 167
    :goto_f
    and-int/2addr v15, v14

    .line 169
    move-object/from16 v0, p0

    iget v14, v0, Lengine/touchpanel/Pad;->pozY:I

    move-object/from16 v0, p0

    iget-object v0, v0, Lengine/touchpanel/Pad;->background:Landroid/graphics/Bitmap;

    move-object/from16 v16, v0

    invoke-virtual/range {v16 .. v16}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v16

    add-int v14, v14, v16

    move-object/from16 v0, p0

    iget-object v0, v0, Lengine/touchpanel/Pad;->background:Landroid/graphics/Bitmap;

    move-object/from16 v16, v0

    invoke-virtual/range {v16 .. v16}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v16

    div-int/lit8 v16, v16, 0x4

    add-int v14, v14, v16

    move/from16 v0, p2

    if-ge v0, v14, :cond_16

    const/4 v14, 0x1

    :goto_10
    and-int/2addr v14, v15

    if-eqz v14, :cond_11

    .line 170
    const/4 v14, 0x1

    move-object/from16 v0, p0

    iput-boolean v14, v0, Lengine/touchpanel/Pad;->joy_pressed:Z

    .line 173
    :cond_11
    move-object/from16 v0, p0

    iget-boolean v14, v0, Lengine/touchpanel/Pad;->joy_pressed:Z

    if-eqz v14, :cond_17

    .line 174
    move/from16 v0, p1

    int-to-double v14, v0

    move-object/from16 v0, p0

    iget v0, v0, Lengine/touchpanel/Pad;->x00:I

    move/from16 v16, v0

    move-object/from16 v0, p0

    iget v0, v0, Lengine/touchpanel/Pad;->y00:I

    move/from16 v17, v0

    move-object/from16 v0, p0

    move/from16 v1, v16

    move/from16 v2, v17

    move/from16 v3, p1

    move/from16 v4, p2

    invoke-direct {v0, v1, v2, v3, v4}, Lengine/touchpanel/Pad;->getDist(IIII)D

    move-result-wide v16

    div-double v14, v14, v16

    move-object/from16 v0, p0

    iget v0, v0, Lengine/touchpanel/Pad;->x00:I

    move/from16 v16, v0

    move/from16 v0, v16

    int-to-double v0, v0

    move-wide/from16 v16, v0

    .line 175
    move-object/from16 v0, p0

    iget v0, v0, Lengine/touchpanel/Pad;->x00:I

    move/from16 v18, v0

    move-object/from16 v0, p0

    iget v0, v0, Lengine/touchpanel/Pad;->y00:I

    move/from16 v19, v0

    move-object/from16 v0, p0

    move/from16 v1, v18

    move/from16 v2, v19

    move/from16 v3, p1

    move/from16 v4, p2

    invoke-direct {v0, v1, v2, v3, v4}, Lengine/touchpanel/Pad;->getDist(IIII)D

    move-result-wide v18

    div-double v16, v16, v18

    .line 174
    sub-double v10, v14, v16

    .line 176
    .local v10, "cos":D
    move/from16 v0, p2

    int-to-double v14, v0

    move-object/from16 v0, p0

    iget v0, v0, Lengine/touchpanel/Pad;->x00:I

    move/from16 v16, v0

    move-object/from16 v0, p0

    iget v0, v0, Lengine/touchpanel/Pad;->y00:I

    move/from16 v17, v0

    move-object/from16 v0, p0

    move/from16 v1, v16

    move/from16 v2, v17

    move/from16 v3, p1

    move/from16 v4, p2

    invoke-direct {v0, v1, v2, v3, v4}, Lengine/touchpanel/Pad;->getDist(IIII)D

    move-result-wide v16

    div-double v14, v14, v16

    move-object/from16 v0, p0

    iget v0, v0, Lengine/touchpanel/Pad;->y00:I

    move/from16 v16, v0

    move/from16 v0, v16

    int-to-double v0, v0

    move-wide/from16 v16, v0

    .line 177
    move-object/from16 v0, p0

    iget v0, v0, Lengine/touchpanel/Pad;->x00:I

    move/from16 v18, v0

    move-object/from16 v0, p0

    iget v0, v0, Lengine/touchpanel/Pad;->y00:I

    move/from16 v19, v0

    move-object/from16 v0, p0

    move/from16 v1, v18

    move/from16 v2, v19

    move/from16 v3, p1

    move/from16 v4, p2

    invoke-direct {v0, v1, v2, v3, v4}, Lengine/touchpanel/Pad;->getDist(IIII)D

    move-result-wide v18

    div-double v16, v16, v18

    .line 176
    sub-double v12, v14, v16

    .line 178
    .local v12, "sin":D
    invoke-static {v10, v11}, Ljava/lang/Math;->acos(D)D

    move-result-wide v6

    .line 179
    .local v6, "alfax":D
    invoke-static {v12, v13}, Ljava/lang/Math;->asin(D)D

    move-result-wide v8

    .line 188
    .local v8, "alfay":D
    invoke-static {v6, v7}, Ljava/lang/Math;->cos(D)D

    move-result-wide v14

    move-object/from16 v0, p0

    iget v0, v0, Lengine/touchpanel/Pad;->PR:I

    move/from16 v16, v0

    move/from16 v0, v16

    int-to-double v0, v0

    move-wide/from16 v16, v0

    mul-double v14, v14, v16

    move-object/from16 v0, p0

    iget v0, v0, Lengine/touchpanel/Pad;->x0j:I

    move/from16 v16, v0

    move/from16 v0, v16

    int-to-double v0, v0

    move-wide/from16 v16, v0

    add-double v14, v14, v16

    double-to-int v14, v14

    move-object/from16 v0, p0

    iput v14, v0, Lengine/touchpanel/Pad;->joyX:I

    .line 189
    invoke-static {v8, v9}, Ljava/lang/Math;->sin(D)D

    move-result-wide v14

    move-object/from16 v0, p0

    iget v0, v0, Lengine/touchpanel/Pad;->PR:I

    move/from16 v16, v0

    move/from16 v0, v16

    int-to-double v0, v0

    move-wide/from16 v16, v0

    mul-double v14, v14, v16

    move-object/from16 v0, p0

    iget v0, v0, Lengine/touchpanel/Pad;->y0j:I

    move/from16 v16, v0

    move/from16 v0, v16

    int-to-double v0, v0

    move-wide/from16 v16, v0

    add-double v14, v14, v16

    double-to-int v14, v14

    move-object/from16 v0, p0

    iput v14, v0, Lengine/touchpanel/Pad;->joyY:I

    .line 190
    const/4 v14, 0x1

    move-object/from16 v0, p0

    iput v14, v0, Lengine/touchpanel/Pad;->idJoy:I

    .line 191
    move-object/from16 v0, p0

    iget v14, v0, Lengine/touchpanel/Pad;->joyY:I

    move-object/from16 v0, p0

    iget v15, v0, Lengine/touchpanel/Pad;->pozY:I

    move-object/from16 v0, p0

    iget-object v0, v0, Lengine/touchpanel/Pad;->joy:[Landroid/graphics/Bitmap;

    move-object/from16 v16, v0

    const/16 v17, 0x0

    aget-object v16, v16, v17

    invoke-virtual/range {v16 .. v16}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v16

    sub-int v15, v15, v16

    if-ge v14, v15, :cond_12

    move-object/from16 v0, p0

    iget v14, v0, Lengine/touchpanel/Pad;->pozY:I

    move-object/from16 v0, p0

    iget-object v15, v0, Lengine/touchpanel/Pad;->joy:[Landroid/graphics/Bitmap;

    const/16 v16, 0x0

    aget-object v15, v15, v16

    invoke-virtual {v15}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v15

    div-int/lit8 v15, v15, 0x2

    sub-int/2addr v14, v15

    move-object/from16 v0, p0

    iput v14, v0, Lengine/touchpanel/Pad;->joyY:I

    .line 192
    :cond_12
    invoke-static {v6, v7}, Lengine/touchpanel/Pad;->radToDeg(D)D

    move-result-wide v14

    double-to-float v14, v14

    invoke-static {v8, v9}, Lengine/touchpanel/Pad;->radToDeg(D)D

    move-result-wide v16

    move-wide/from16 v0, v16

    double-to-float v15, v0

    move-object/from16 v0, p0

    invoke-virtual {v0, v14, v15}, Lengine/touchpanel/Pad;->action(FF)I

    move-result v14

    goto/16 :goto_4

    .line 167
    .end local v6    # "alfax":D
    .end local v8    # "alfay":D
    .end local v10    # "cos":D
    .end local v12    # "sin":D
    :cond_13
    const/4 v14, 0x0

    goto/16 :goto_d

    :cond_14
    const/4 v15, 0x0

    goto/16 :goto_e

    .line 168
    :cond_15
    const/4 v14, 0x0

    goto/16 :goto_f

    .line 169
    :cond_16
    const/4 v14, 0x0

    goto/16 :goto_10

    .line 195
    :cond_17
    const/4 v14, 0x0

    goto/16 :goto_4
.end method
