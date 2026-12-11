.class Lcom/smartadserver/android/library/ui/SASRotatingImageLoader$3;
.super Ljava/lang/Object;
.source "SASRotatingImageLoader.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/smartadserver/android/library/ui/SASRotatingImageLoader;->setLoaderBitmap(Landroid/graphics/Bitmap;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/smartadserver/android/library/ui/SASRotatingImageLoader;

.field final synthetic val$loaderBitmap:Landroid/graphics/Bitmap;


# direct methods
.method constructor <init>(Lcom/smartadserver/android/library/ui/SASRotatingImageLoader;Landroid/graphics/Bitmap;)V
    .locals 0

    .prologue
    .line 100
    iput-object p1, p0, Lcom/smartadserver/android/library/ui/SASRotatingImageLoader$3;->this$0:Lcom/smartadserver/android/library/ui/SASRotatingImageLoader;

    iput-object p2, p0, Lcom/smartadserver/android/library/ui/SASRotatingImageLoader$3;->val$loaderBitmap:Landroid/graphics/Bitmap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    .prologue
    .line 104
    iget-object v6, p0, Lcom/smartadserver/android/library/ui/SASRotatingImageLoader$3;->this$0:Lcom/smartadserver/android/library/ui/SASRotatingImageLoader;

    invoke-static {v6}, Lcom/smartadserver/android/library/ui/SASRotatingImageLoader;->access$100(Lcom/smartadserver/android/library/ui/SASRotatingImageLoader;)Landroid/widget/ImageView;

    move-result-object v6

    iget-object v7, p0, Lcom/smartadserver/android/library/ui/SASRotatingImageLoader$3;->val$loaderBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v6, v7}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 105
    iget-object v6, p0, Lcom/smartadserver/android/library/ui/SASRotatingImageLoader$3;->this$0:Lcom/smartadserver/android/library/ui/SASRotatingImageLoader;

    invoke-virtual {v6}, Lcom/smartadserver/android/library/ui/SASRotatingImageLoader;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    .line 106
    .local v1, "dm":Landroid/util/DisplayMetrics;
    iget v6, v1, Landroid/util/DisplayMetrics;->density:F

    const/high16 v7, 0x3fc00000    # 1.5f

    div-float v0, v6, v7

    .line 108
    .local v0, "densityFactor":F
    iget-object v6, p0, Lcom/smartadserver/android/library/ui/SASRotatingImageLoader$3;->val$loaderBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v6

    int-to-float v6, v6

    mul-float/2addr v6, v0

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v5

    .line 109
    .local v5, "width":I
    iget-object v6, p0, Lcom/smartadserver/android/library/ui/SASRotatingImageLoader$3;->val$loaderBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    int-to-float v6, v6

    mul-float/2addr v6, v0

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v2

    .line 111
    .local v2, "height":I
    new-instance v3, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v3, v5, v2}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    .line 112
    .local v3, "iconLp":Landroid/widget/RelativeLayout$LayoutParams;
    const/high16 v6, 0x40e00000    # 7.0f

    mul-float/2addr v6, v0

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v4

    .line 113
    .local v4, "margin":I
    invoke-virtual {v3, v4, v4, v4, v4}, Landroid/widget/RelativeLayout$LayoutParams;->setMargins(IIII)V

    .line 114
    const/16 v6, 0xd

    invoke-virtual {v3, v6}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 115
    iget-object v6, p0, Lcom/smartadserver/android/library/ui/SASRotatingImageLoader$3;->this$0:Lcom/smartadserver/android/library/ui/SASRotatingImageLoader;

    invoke-static {v6}, Lcom/smartadserver/android/library/ui/SASRotatingImageLoader;->access$100(Lcom/smartadserver/android/library/ui/SASRotatingImageLoader;)Landroid/widget/ImageView;

    move-result-object v6

    invoke-virtual {v6, v3}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 116
    return-void
.end method
