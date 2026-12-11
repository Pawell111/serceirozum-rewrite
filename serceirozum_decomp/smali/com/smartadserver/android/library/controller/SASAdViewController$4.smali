.class Lcom/smartadserver/android/library/controller/SASAdViewController$4;
.super Ljava/lang/Object;
.source "SASAdViewController.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/smartadserver/android/library/controller/SASAdViewController;->displayAd(Lcom/smartadserver/android/library/model/SASAdElement;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/smartadserver/android/library/controller/SASAdViewController;

.field final synthetic val$adElement:Lcom/smartadserver/android/library/model/SASAdElement;

.field final synthetic val$adHtml:Ljava/lang/String;

.field final synthetic val$webView:Lcom/smartadserver/android/library/ui/SASWebView;


# direct methods
.method constructor <init>(Lcom/smartadserver/android/library/controller/SASAdViewController;Lcom/smartadserver/android/library/model/SASAdElement;Lcom/smartadserver/android/library/ui/SASWebView;Ljava/lang/String;)V
    .locals 0

    .prologue
    .line 339
    iput-object p1, p0, Lcom/smartadserver/android/library/controller/SASAdViewController$4;->this$0:Lcom/smartadserver/android/library/controller/SASAdViewController;

    iput-object p2, p0, Lcom/smartadserver/android/library/controller/SASAdViewController$4;->val$adElement:Lcom/smartadserver/android/library/model/SASAdElement;

    iput-object p3, p0, Lcom/smartadserver/android/library/controller/SASAdViewController$4;->val$webView:Lcom/smartadserver/android/library/ui/SASWebView;

    iput-object p4, p0, Lcom/smartadserver/android/library/controller/SASAdViewController$4;->val$adHtml:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    .prologue
    .line 345
    iget-object v0, p0, Lcom/smartadserver/android/library/controller/SASAdViewController$4;->val$adElement:Lcom/smartadserver/android/library/model/SASAdElement;

    invoke-virtual {v0}, Lcom/smartadserver/android/library/model/SASAdElement;->getBaseUrl()Ljava/lang/String;

    move-result-object v1

    .line 346
    .local v1, "baseUrl":Ljava/lang/String;
    if-nez v1, :cond_0

    .line 348
    const-string v1, "SASHtmlContents"

    .line 350
    :cond_0
    iget-object v0, p0, Lcom/smartadserver/android/library/controller/SASAdViewController$4;->val$webView:Lcom/smartadserver/android/library/ui/SASWebView;

    iget-object v2, p0, Lcom/smartadserver/android/library/controller/SASAdViewController$4;->val$adHtml:Ljava/lang/String;

    const-string v3, "text/html"

    const-string v4, "UTF-8"

    const/4 v5, 0x0

    invoke-virtual/range {v0 .. v5}, Lcom/smartadserver/android/library/ui/SASWebView;->loadDataWithBaseURL(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 353
    iget-object v0, p0, Lcom/smartadserver/android/library/controller/SASAdViewController$4;->val$adElement:Lcom/smartadserver/android/library/model/SASAdElement;

    invoke-virtual {v0}, Lcom/smartadserver/android/library/model/SASAdElement;->getCloseButtonPosition()I

    move-result v6

    .line 354
    .local v6, "closePosition":I
    iget-object v0, p0, Lcom/smartadserver/android/library/controller/SASAdViewController$4;->val$webView:Lcom/smartadserver/android/library/ui/SASWebView;

    invoke-virtual {v0, v6}, Lcom/smartadserver/android/library/ui/SASWebView;->setCloseButtonPosition(I)V

    .line 355
    iget-object v0, p0, Lcom/smartadserver/android/library/controller/SASAdViewController$4;->this$0:Lcom/smartadserver/android/library/controller/SASAdViewController;

    invoke-static {v0}, Lcom/smartadserver/android/library/controller/SASAdViewController;->access$000(Lcom/smartadserver/android/library/controller/SASAdViewController;)Lcom/smartadserver/android/library/ui/SASAdView;

    move-result-object v0

    iget-object v0, v0, Lcom/smartadserver/android/library/ui/SASAdView;->mSecondaryWebView:Lcom/smartadserver/android/library/ui/SASWebView;

    invoke-virtual {v0, v6}, Lcom/smartadserver/android/library/ui/SASWebView;->setCloseButtonPosition(I)V

    .line 356
    return-void
.end method
