.class Lcom/smartadserver/android/library/SASInterstitialView$2;
.super Ljava/lang/Object;
.source "SASInterstitialView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/smartadserver/android/library/SASInterstitialView;->installLoaderView(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/smartadserver/android/library/SASInterstitialView;

.field final synthetic val$loaderView:Landroid/view/View;


# direct methods
.method constructor <init>(Lcom/smartadserver/android/library/SASInterstitialView;Landroid/view/View;)V
    .locals 0

    .prologue
    .line 230
    iput-object p1, p0, Lcom/smartadserver/android/library/SASInterstitialView$2;->this$0:Lcom/smartadserver/android/library/SASInterstitialView;

    iput-object p2, p0, Lcom/smartadserver/android/library/SASInterstitialView$2;->val$loaderView:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .prologue
    .line 232
    iget-object v1, p0, Lcom/smartadserver/android/library/SASInterstitialView$2;->this$0:Lcom/smartadserver/android/library/SASInterstitialView;

    invoke-virtual {v1}, Lcom/smartadserver/android/library/SASInterstitialView;->getExpandParentView()Landroid/widget/FrameLayout;

    move-result-object v0

    .line 233
    .local v0, "contentView":Landroid/widget/FrameLayout;
    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/smartadserver/android/library/SASInterstitialView$2;->val$loaderView:Landroid/view/View;

    if-eqz v1, :cond_0

    .line 234
    iget-object v1, p0, Lcom/smartadserver/android/library/SASInterstitialView$2;->val$loaderView:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 236
    :cond_0
    return-void
.end method
