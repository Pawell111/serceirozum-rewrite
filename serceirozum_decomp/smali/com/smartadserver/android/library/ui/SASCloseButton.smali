.class public Lcom/smartadserver/android/library/ui/SASCloseButton;
.super Landroid/widget/ImageView;
.source "SASCloseButton.java"


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    .line 28
    invoke-direct {p0, p1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 29
    invoke-virtual {p0}, Lcom/smartadserver/android/library/ui/SASCloseButton;->reset()V

    .line 30
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;

    .prologue
    .line 38
    invoke-direct {p0, p1, p2}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 39
    invoke-virtual {p0}, Lcom/smartadserver/android/library/ui/SASCloseButton;->reset()V

    .line 40
    return-void
.end method


# virtual methods
.method public reset()V
    .locals 10

    .prologue
    const/high16 v9, 0x40c00000    # 6.0f

    .line 43
    sget-object v7, Lcom/smartadserver/android/library/res/SASBitmapResources;->CLOSE_BUTTON:Landroid/graphics/Bitmap;

    invoke-virtual {p0, v7}, Lcom/smartadserver/android/library/ui/SASCloseButton;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 44
    const/4 v7, 0x0

    invoke-virtual {p0, v7}, Lcom/smartadserver/android/library/ui/SASCloseButton;->setBackgroundColor(I)V

    .line 45
    invoke-virtual {p0}, Lcom/smartadserver/android/library/ui/SASCloseButton;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    invoke-virtual {v7}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    .line 46
    .local v1, "dm":Landroid/util/DisplayMetrics;
    iget v7, v1, Landroid/util/DisplayMetrics;->density:F

    const/high16 v8, 0x3fc00000    # 1.5f

    div-float v0, v7, v8

    .line 48
    .local v0, "densityFactor":F
    sget-object v7, Lcom/smartadserver/android/library/res/SASBitmapResources;->CLOSE_BUTTON:Landroid/graphics/Bitmap;

    invoke-virtual {v7}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v7

    int-to-float v7, v7

    mul-float/2addr v7, v0

    div-float/2addr v7, v9

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v4

    .line 49
    .local v4, "marginX":I
    sget-object v7, Lcom/smartadserver/android/library/res/SASBitmapResources;->CLOSE_BUTTON:Landroid/graphics/Bitmap;

    invoke-virtual {v7}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v7

    int-to-float v7, v7

    mul-float/2addr v7, v0

    div-float/2addr v7, v9

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v5

    .line 50
    .local v5, "marginY":I
    sget-object v7, Lcom/smartadserver/android/library/res/SASBitmapResources;->CLOSE_BUTTON:Landroid/graphics/Bitmap;

    invoke-virtual {v7}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v7

    int-to-float v7, v7

    mul-float/2addr v7, v0

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v7

    mul-int/lit8 v8, v4, 0x2

    add-int v6, v7, v8

    .line 51
    .local v6, "width":I
    sget-object v7, Lcom/smartadserver/android/library/res/SASBitmapResources;->CLOSE_BUTTON:Landroid/graphics/Bitmap;

    invoke-virtual {v7}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v7

    int-to-float v7, v7

    mul-float/2addr v7, v0

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v7

    mul-int/lit8 v8, v5, 0x2

    add-int v2, v7, v8

    .line 54
    .local v2, "height":I
    invoke-virtual {p0}, Lcom/smartadserver/android/library/ui/SASCloseButton;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    .line 55
    .local v3, "iconLp":Landroid/view/ViewGroup$LayoutParams;
    if-nez v3, :cond_0

    .line 56
    new-instance v3, Landroid/widget/RelativeLayout$LayoutParams;

    .end local v3    # "iconLp":Landroid/view/ViewGroup$LayoutParams;
    invoke-direct {v3, v6, v2}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    .line 61
    .restart local v3    # "iconLp":Landroid/view/ViewGroup$LayoutParams;
    :goto_0
    invoke-virtual {p0, v3}, Lcom/smartadserver/android/library/ui/SASCloseButton;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 62
    invoke-virtual {p0, v4, v5, v4, v5}, Lcom/smartadserver/android/library/ui/SASCloseButton;->setPadding(IIII)V

    .line 63
    return-void

    .line 58
    :cond_0
    iput v6, v3, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 59
    iput v2, v3, Landroid/view/ViewGroup$LayoutParams;->height:I

    goto :goto_0
.end method

.method public setCloseArea(II)V
    .locals 10
    .param p1, "width"    # I
    .param p2, "height"    # I

    .prologue
    const/4 v9, 0x0

    .line 67
    sget-object v1, Lcom/smartadserver/android/library/res/SASBitmapResources;->CLOSE_AREA:Landroid/graphics/Bitmap;

    .line 70
    .local v1, "closeAreaBitmap":Landroid/graphics/Bitmap;
    sget-boolean v6, Lcom/smartadserver/android/library/util/SASUtil;->debugModeEnabled:Z

    if-eqz v6, :cond_0

    .line 71
    new-instance v0, Landroid/graphics/Canvas;

    invoke-direct {v0, v1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 72
    .local v0, "canvas":Landroid/graphics/Canvas;
    const/16 v6, 0x80

    const/16 v7, 0xff

    const/16 v8, 0xa5

    invoke-virtual {v0, v6, v7, v8, v9}, Landroid/graphics/Canvas;->drawARGB(IIII)V

    .line 74
    .end local v0    # "canvas":Landroid/graphics/Canvas;
    :cond_0
    invoke-virtual {p0, v1}, Lcom/smartadserver/android/library/ui/SASCloseButton;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 75
    invoke-virtual {p0}, Lcom/smartadserver/android/library/ui/SASCloseButton;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    .line 76
    .local v2, "dm":Landroid/util/DisplayMetrics;
    int-to-float v6, p1

    iget v7, v2, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v6, v7

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v5

    .line 77
    .local v5, "w":I
    int-to-float v6, p2

    iget v7, v2, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v6, v7

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v3

    .line 78
    .local v3, "h":I
    invoke-virtual {p0}, Lcom/smartadserver/android/library/ui/SASCloseButton;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    .line 79
    .local v4, "iconLp":Landroid/view/ViewGroup$LayoutParams;
    if-nez v4, :cond_1

    .line 80
    new-instance v4, Landroid/widget/RelativeLayout$LayoutParams;

    .end local v4    # "iconLp":Landroid/view/ViewGroup$LayoutParams;
    invoke-direct {v4, v5, v3}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    .line 85
    .restart local v4    # "iconLp":Landroid/view/ViewGroup$LayoutParams;
    :goto_0
    invoke-virtual {p0, v9, v9, v9, v9}, Lcom/smartadserver/android/library/ui/SASCloseButton;->setPadding(IIII)V

    .line 86
    return-void

    .line 82
    :cond_1
    iput v5, v4, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 83
    iput v3, v4, Landroid/view/ViewGroup$LayoutParams;->height:I

    goto :goto_0
.end method
