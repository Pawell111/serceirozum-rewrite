.class Lcom/smartadserver/android/library/SASInterstitialView$3;
.super Ljava/lang/Object;
.source "SASInterstitialView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/smartadserver/android/library/SASInterstitialView;->removeLoaderView(Landroid/view/View;)V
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
    .line 247
    iput-object p1, p0, Lcom/smartadserver/android/library/SASInterstitialView$3;->this$0:Lcom/smartadserver/android/library/SASInterstitialView;

    iput-object p2, p0, Lcom/smartadserver/android/library/SASInterstitialView$3;->val$loaderView:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .prologue
    .line 250
    invoke-static {}, Lcom/smartadserver/android/library/SASInterstitialView;->access$000()Ljava/lang/String;

    move-result-object v1

    const-string v2, "REMOVE INTERSTITIAL LOADER VIEW"

    invoke-static {v1, v2}, Lcom/smartadserver/android/library/util/SASUtil;->logDebug(Ljava/lang/String;Ljava/lang/String;)V

    .line 251
    iget-object v1, p0, Lcom/smartadserver/android/library/SASInterstitialView$3;->this$0:Lcom/smartadserver/android/library/SASInterstitialView;

    invoke-virtual {v1}, Lcom/smartadserver/android/library/SASInterstitialView;->getExpandParentView()Landroid/widget/FrameLayout;

    move-result-object v0

    .line 252
    .local v0, "contentView":Landroid/widget/FrameLayout;
    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/smartadserver/android/library/SASInterstitialView$3;->val$loaderView:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->indexOfChild(Landroid/view/View;)I

    move-result v1

    const/4 v2, -0x1

    if-le v1, v2, :cond_0

    .line 253
    iget-object v1, p0, Lcom/smartadserver/android/library/SASInterstitialView$3;->val$loaderView:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    .line 255
    :cond_0
    return-void
.end method
