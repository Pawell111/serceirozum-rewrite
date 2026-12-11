.class Lcom/smartadserver/android/library/controller/SASAdViewController$ProxyHandler;
.super Ljava/lang/Object;
.source "SASAdViewController.java"

# interfaces
.implements Lcom/smartadserver/android/library/ui/SASAdView$AdResponseHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/smartadserver/android/library/controller/SASAdViewController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ProxyHandler"
.end annotation


# instance fields
.field delegateHandler:Lcom/smartadserver/android/library/ui/SASAdView$AdResponseHandler;

.field prefetch:Z

.field final synthetic this$0:Lcom/smartadserver/android/library/controller/SASAdViewController;


# direct methods
.method public constructor <init>(Lcom/smartadserver/android/library/controller/SASAdViewController;Lcom/smartadserver/android/library/ui/SASAdView$AdResponseHandler;Z)V
    .locals 0
    .param p2, "delegateHandler"    # Lcom/smartadserver/android/library/ui/SASAdView$AdResponseHandler;
    .param p3, "prefetch"    # Z

    .prologue
    .line 84
    iput-object p1, p0, Lcom/smartadserver/android/library/controller/SASAdViewController$ProxyHandler;->this$0:Lcom/smartadserver/android/library/controller/SASAdViewController;

    .line 85
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 86
    iput-object p2, p0, Lcom/smartadserver/android/library/controller/SASAdViewController$ProxyHandler;->delegateHandler:Lcom/smartadserver/android/library/ui/SASAdView$AdResponseHandler;

    .line 87
    iput-boolean p3, p0, Lcom/smartadserver/android/library/controller/SASAdViewController$ProxyHandler;->prefetch:Z

    .line 88
    return-void
.end method

.method private fail(Ljava/lang/Exception;)V
    .locals 3
    .param p1, "e"    # Ljava/lang/Exception;

    .prologue
    .line 134
    iget-object v0, p0, Lcom/smartadserver/android/library/controller/SASAdViewController$ProxyHandler;->this$0:Lcom/smartadserver/android/library/controller/SASAdViewController;

    invoke-static {v0}, Lcom/smartadserver/android/library/controller/SASAdViewController;->access$000(Lcom/smartadserver/android/library/controller/SASAdViewController;)Lcom/smartadserver/android/library/ui/SASAdView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/smartadserver/android/library/ui/SASAdView;->getCurrentLoaderView()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 135
    iget-object v0, p0, Lcom/smartadserver/android/library/controller/SASAdViewController$ProxyHandler;->this$0:Lcom/smartadserver/android/library/controller/SASAdViewController;

    invoke-static {v0}, Lcom/smartadserver/android/library/controller/SASAdViewController;->access$000(Lcom/smartadserver/android/library/controller/SASAdViewController;)Lcom/smartadserver/android/library/ui/SASAdView;

    move-result-object v0

    iget-object v1, p0, Lcom/smartadserver/android/library/controller/SASAdViewController$ProxyHandler;->this$0:Lcom/smartadserver/android/library/controller/SASAdViewController;

    invoke-static {v1}, Lcom/smartadserver/android/library/controller/SASAdViewController;->access$000(Lcom/smartadserver/android/library/controller/SASAdViewController;)Lcom/smartadserver/android/library/ui/SASAdView;

    move-result-object v1

    invoke-virtual {v1}, Lcom/smartadserver/android/library/ui/SASAdView;->getCurrentLoaderView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/smartadserver/android/library/ui/SASAdView;->removeLoaderView(Landroid/view/View;)V

    .line 138
    :cond_0
    iget-object v0, p0, Lcom/smartadserver/android/library/controller/SASAdViewController$ProxyHandler;->this$0:Lcom/smartadserver/android/library/controller/SASAdViewController;

    invoke-virtual {v0}, Lcom/smartadserver/android/library/controller/SASAdViewController;->releasePendingLoadAd()V

    .line 140
    if-eqz p1, :cond_1

    .line 141
    invoke-static {}, Lcom/smartadserver/android/library/controller/SASAdViewController;->access$100()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "adElementLoadFail: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/smartadserver/android/library/util/SASUtil;->logDebug(Ljava/lang/String;Ljava/lang/String;)V

    .line 142
    iget-object v0, p0, Lcom/smartadserver/android/library/controller/SASAdViewController$ProxyHandler;->delegateHandler:Lcom/smartadserver/android/library/ui/SASAdView$AdResponseHandler;

    if-eqz v0, :cond_1

    .line 143
    iget-object v0, p0, Lcom/smartadserver/android/library/controller/SASAdViewController$ProxyHandler;->delegateHandler:Lcom/smartadserver/android/library/ui/SASAdView$AdResponseHandler;

    invoke-interface {v0, p1}, Lcom/smartadserver/android/library/ui/SASAdView$AdResponseHandler;->adLoadingFailed(Ljava/lang/Exception;)V

    .line 146
    :cond_1
    return-void
.end method


# virtual methods
.method public adLoadingCompleted(Lcom/smartadserver/android/library/model/SASAdElement;)V
    .locals 9
    .param p1, "adElement"    # Lcom/smartadserver/android/library/model/SASAdElement;

    .prologue
    .line 93
    iget-object v7, p0, Lcom/smartadserver/android/library/controller/SASAdViewController$ProxyHandler;->this$0:Lcom/smartadserver/android/library/controller/SASAdViewController;

    invoke-static {v7}, Lcom/smartadserver/android/library/controller/SASAdViewController;->access$000(Lcom/smartadserver/android/library/controller/SASAdViewController;)Lcom/smartadserver/android/library/ui/SASAdView;

    move-result-object v7

    iput-object p1, v7, Lcom/smartadserver/android/library/ui/SASAdView;->mAdElement:Lcom/smartadserver/android/library/model/SASAdElement;

    .line 95
    iget-boolean v7, p0, Lcom/smartadserver/android/library/controller/SASAdViewController$ProxyHandler;->prefetch:Z

    if-nez v7, :cond_0

    .line 97
    const/4 v7, 0x0

    invoke-virtual {p1, v7}, Lcom/smartadserver/android/library/model/SASAdElement;->setPrefetchable(Z)V

    .line 101
    :cond_0
    iget-object v7, p0, Lcom/smartadserver/android/library/controller/SASAdViewController$ProxyHandler;->this$0:Lcom/smartadserver/android/library/controller/SASAdViewController;

    invoke-virtual {v7, p1}, Lcom/smartadserver/android/library/controller/SASAdViewController;->displayAd(Lcom/smartadserver/android/library/model/SASAdElement;)Z

    move-result v6

    .line 104
    .local v6, "success":Z
    invoke-virtual {p1}, Lcom/smartadserver/android/library/model/SASAdElement;->getImpUrls()[Ljava/lang/String;

    move-result-object v3

    .line 105
    .local v3, "impUrls":[Ljava/lang/String;
    if-eqz v6, :cond_1

    array-length v7, v3

    if-eqz v7, :cond_1

    .line 106
    iget-object v7, p0, Lcom/smartadserver/android/library/controller/SASAdViewController$ProxyHandler;->this$0:Lcom/smartadserver/android/library/controller/SASAdViewController;

    invoke-static {v7}, Lcom/smartadserver/android/library/controller/SASAdViewController;->access$000(Lcom/smartadserver/android/library/controller/SASAdViewController;)Lcom/smartadserver/android/library/ui/SASAdView;

    move-result-object v7

    iget-object v5, v7, Lcom/smartadserver/android/library/ui/SASAdView;->mHttpRequestManager:Lcom/smartadserver/android/library/http/SASHttpRequestManager;

    .line 107
    .local v5, "requestManager":Lcom/smartadserver/android/library/http/SASHttpRequestManager;
    move-object v0, v3

    .local v0, "arr$":[Ljava/lang/String;
    array-length v4, v0

    .local v4, "len$":I
    const/4 v1, 0x0

    .local v1, "i$":I
    :goto_0
    if-ge v1, v4, :cond_1

    aget-object v2, v0, v1

    .line 108
    .local v2, "impUrl":Ljava/lang/String;
    const/4 v7, 0x1

    invoke-virtual {v5, v2, v7}, Lcom/smartadserver/android/library/http/SASHttpRequestManager;->callUrl(Ljava/lang/String;Z)V

    .line 107
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 113
    .end local v0    # "arr$":[Ljava/lang/String;
    .end local v1    # "i$":I
    .end local v2    # "impUrl":Ljava/lang/String;
    .end local v4    # "len$":I
    .end local v5    # "requestManager":Lcom/smartadserver/android/library/http/SASHttpRequestManager;
    :cond_1
    iget-object v7, p0, Lcom/smartadserver/android/library/controller/SASAdViewController$ProxyHandler;->this$0:Lcom/smartadserver/android/library/controller/SASAdViewController;

    invoke-static {v7}, Lcom/smartadserver/android/library/controller/SASAdViewController;->access$000(Lcom/smartadserver/android/library/controller/SASAdViewController;)Lcom/smartadserver/android/library/ui/SASAdView;

    move-result-object v7

    invoke-virtual {v7}, Lcom/smartadserver/android/library/ui/SASAdView;->getCurrentLoaderView()Landroid/view/View;

    move-result-object v7

    if-eqz v7, :cond_2

    .line 114
    iget-object v7, p0, Lcom/smartadserver/android/library/controller/SASAdViewController$ProxyHandler;->this$0:Lcom/smartadserver/android/library/controller/SASAdViewController;

    invoke-static {v7}, Lcom/smartadserver/android/library/controller/SASAdViewController;->access$000(Lcom/smartadserver/android/library/controller/SASAdViewController;)Lcom/smartadserver/android/library/ui/SASAdView;

    move-result-object v7

    iget-object v8, p0, Lcom/smartadserver/android/library/controller/SASAdViewController$ProxyHandler;->this$0:Lcom/smartadserver/android/library/controller/SASAdViewController;

    invoke-static {v8}, Lcom/smartadserver/android/library/controller/SASAdViewController;->access$000(Lcom/smartadserver/android/library/controller/SASAdViewController;)Lcom/smartadserver/android/library/ui/SASAdView;

    move-result-object v8

    invoke-virtual {v8}, Lcom/smartadserver/android/library/ui/SASAdView;->getCurrentLoaderView()Landroid/view/View;

    move-result-object v8

    invoke-virtual {v7, v8}, Lcom/smartadserver/android/library/ui/SASAdView;->removeLoaderView(Landroid/view/View;)V

    .line 117
    :cond_2
    iget-object v7, p0, Lcom/smartadserver/android/library/controller/SASAdViewController$ProxyHandler;->this$0:Lcom/smartadserver/android/library/controller/SASAdViewController;

    invoke-virtual {v7}, Lcom/smartadserver/android/library/controller/SASAdViewController;->releasePendingLoadAd()V

    .line 119
    invoke-static {}, Lcom/smartadserver/android/library/controller/SASAdViewController;->access$100()Ljava/lang/String;

    move-result-object v7

    const-string v8, "Display ad finished"

    invoke-static {v7, v8}, Lcom/smartadserver/android/library/util/SASUtil;->logDebug(Ljava/lang/String;Ljava/lang/String;)V

    .line 120
    iget-object v7, p0, Lcom/smartadserver/android/library/controller/SASAdViewController$ProxyHandler;->delegateHandler:Lcom/smartadserver/android/library/ui/SASAdView$AdResponseHandler;

    if-eqz v7, :cond_3

    .line 121
    if-eqz v6, :cond_4

    .line 122
    iget-object v7, p0, Lcom/smartadserver/android/library/controller/SASAdViewController$ProxyHandler;->delegateHandler:Lcom/smartadserver/android/library/ui/SASAdView$AdResponseHandler;

    invoke-interface {v7, p1}, Lcom/smartadserver/android/library/ui/SASAdView$AdResponseHandler;->adLoadingCompleted(Lcom/smartadserver/android/library/model/SASAdElement;)V

    .line 126
    :cond_3
    :goto_1
    return-void

    .line 124
    :cond_4
    new-instance v7, Lcom/smartadserver/android/library/exception/SASAdDisplayException;

    const-string v8, "Ad was not properly displayed"

    invoke-direct {v7, v8}, Lcom/smartadserver/android/library/exception/SASAdDisplayException;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, v7}, Lcom/smartadserver/android/library/controller/SASAdViewController$ProxyHandler;->fail(Ljava/lang/Exception;)V

    goto :goto_1
.end method

.method public adLoadingFailed(Ljava/lang/Exception;)V
    .locals 0
    .param p1, "e"    # Ljava/lang/Exception;

    .prologue
    .line 129
    invoke-direct {p0, p1}, Lcom/smartadserver/android/library/controller/SASAdViewController$ProxyHandler;->fail(Ljava/lang/Exception;)V

    .line 130
    return-void
.end method
