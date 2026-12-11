.class Lcom/smartadserver/android/library/provider/http/SASHttpAdElementProvider$1;
.super Ljava/lang/Object;
.source "SASHttpAdElementProvider.java"

# interfaces
.implements Lcom/smartadserver/android/library/http/SASAsyncHttpResponseHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/smartadserver/android/library/provider/http/SASHttpAdElementProvider;->loadAd(ILjava/lang/String;ILjava/lang/String;ZLcom/smartadserver/android/library/ui/SASAdView$AdResponseHandler;ILorg/json/JSONObject;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/smartadserver/android/library/provider/http/SASHttpAdElementProvider;

.field final synthetic val$handler:Lcom/smartadserver/android/library/ui/SASAdView$AdResponseHandler;

.field final synthetic val$url:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/smartadserver/android/library/provider/http/SASHttpAdElementProvider;Lcom/smartadserver/android/library/ui/SASAdView$AdResponseHandler;Ljava/lang/String;)V
    .locals 0

    .prologue
    .line 94
    iput-object p1, p0, Lcom/smartadserver/android/library/provider/http/SASHttpAdElementProvider$1;->this$0:Lcom/smartadserver/android/library/provider/http/SASHttpAdElementProvider;

    iput-object p2, p0, Lcom/smartadserver/android/library/provider/http/SASHttpAdElementProvider$1;->val$handler:Lcom/smartadserver/android/library/ui/SASAdView$AdResponseHandler;

    iput-object p3, p0, Lcom/smartadserver/android/library/provider/http/SASHttpAdElementProvider$1;->val$url:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFail(Ljava/lang/Exception;)V
    .locals 4
    .param p1, "e"    # Ljava/lang/Exception;

    .prologue
    .line 118
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Ad call failed with exception : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/smartadserver/android/library/util/SASUtil;->logError(Ljava/lang/String;)V

    .line 119
    iget-object v0, p0, Lcom/smartadserver/android/library/provider/http/SASHttpAdElementProvider$1;->val$handler:Lcom/smartadserver/android/library/ui/SASAdView$AdResponseHandler;

    invoke-interface {v0, p1}, Lcom/smartadserver/android/library/ui/SASAdView$AdResponseHandler;->adLoadingFailed(Ljava/lang/Exception;)V

    .line 120
    iget-object v0, p0, Lcom/smartadserver/android/library/provider/http/SASHttpAdElementProvider$1;->this$0:Lcom/smartadserver/android/library/provider/http/SASHttpAdElementProvider;

    invoke-static {v0}, Lcom/smartadserver/android/library/provider/http/SASHttpAdElementProvider;->access$100(Lcom/smartadserver/android/library/provider/http/SASHttpAdElementProvider;)Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/smartadserver/android/library/provider/http/SASHttpAdElementProvider$1;->val$url:Ljava/lang/String;

    iget-object v2, p0, Lcom/smartadserver/android/library/provider/http/SASHttpAdElementProvider$1;->this$0:Lcom/smartadserver/android/library/provider/http/SASHttpAdElementProvider;

    invoke-static {v2}, Lcom/smartadserver/android/library/provider/http/SASHttpAdElementProvider;->access$200(Lcom/smartadserver/android/library/provider/http/SASHttpAdElementProvider;)Ljava/lang/String;

    move-result-object v2

    invoke-static {}, Lcom/smartadserver/android/library/provider/http/SASHttpAdElementProvider;->access$000()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v1, p1, v2, v3}, Lcom/smartadserver/android/library/exception/SASRemoteErrorHelper;->logRemoteError(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Exception;Ljava/lang/String;Ljava/lang/String;)V

    .line 121
    return-void
.end method

.method public onSuccess(Ljava/lang/String;)V
    .locals 7
    .param p1, "response"    # Ljava/lang/String;

    .prologue
    .line 96
    const/4 v0, 0x0

    .line 98
    .local v0, "adElement":Lcom/smartadserver/android/library/model/SASAdElement;
    :try_start_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_0

    .line 99
    invoke-static {}, Lcom/smartadserver/android/library/provider/http/SASHttpAdElementProvider;->access$000()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "onSuccess:\n"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/smartadserver/android/library/util/SASUtil;->logDebug(Ljava/lang/String;Ljava/lang/String;)V

    .line 100
    invoke-static {p1}, Lcom/smartadserver/android/library/json/SASAdElementJSONParser;->adFromJsonString(Ljava/lang/String;)Lcom/smartadserver/android/library/model/SASAdElement;

    move-result-object v0

    .line 102
    :cond_0
    if-eqz v0, :cond_1

    .line 103
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Ad call succeeded with response: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/smartadserver/android/library/util/SASUtil;->logInfo(Ljava/lang/String;)V

    .line 104
    iget-object v3, p0, Lcom/smartadserver/android/library/provider/http/SASHttpAdElementProvider$1;->val$handler:Lcom/smartadserver/android/library/ui/SASAdView$AdResponseHandler;

    invoke-interface {v3, v0}, Lcom/smartadserver/android/library/ui/SASAdView$AdResponseHandler;->adLoadingCompleted(Lcom/smartadserver/android/library/model/SASAdElement;)V

    .line 115
    :goto_0
    return-void

    .line 106
    :cond_1
    const-string v3, "There is no ad to deliver on this placement. Please check the ad request parameters (in the loadAd method) and the ad programming on the manage interface: "

    invoke-static {v3}, Lcom/smartadserver/android/library/util/SASUtil;->logWarning(Ljava/lang/String;)V

    .line 107
    iget-object v3, p0, Lcom/smartadserver/android/library/provider/http/SASHttpAdElementProvider$1;->val$handler:Lcom/smartadserver/android/library/ui/SASAdView$AdResponseHandler;

    new-instance v4, Lcom/smartadserver/android/library/exception/SASNoAdToDeliverException;

    const-string v5, "No ad to deliver or invalid ad request parameters"

    invoke-direct {v4, v5}, Lcom/smartadserver/android/library/exception/SASNoAdToDeliverException;-><init>(Ljava/lang/String;)V

    invoke-interface {v3, v4}, Lcom/smartadserver/android/library/ui/SASAdView$AdResponseHandler;->adLoadingFailed(Ljava/lang/Exception;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 109
    :catch_0
    move-exception v1

    .line 110
    .local v1, "e":Lorg/json/JSONException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "An error occurred when parsing the JSON received from the server. Please check the ad programming on the manage interface. JSON : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/smartadserver/android/library/util/SASUtil;->logError(Ljava/lang/String;)V

    .line 111
    new-instance v2, Lcom/smartadserver/android/library/exception/SASInvalidJSONException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "An error occurred when parsing JSON ad content. "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v1}, Lorg/json/JSONException;->getMessage()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Lcom/smartadserver/android/library/exception/SASInvalidJSONException;-><init>(Ljava/lang/String;)V

    .line 112
    .local v2, "ie":Lcom/smartadserver/android/library/exception/SASInvalidJSONException;
    iget-object v3, p0, Lcom/smartadserver/android/library/provider/http/SASHttpAdElementProvider$1;->val$handler:Lcom/smartadserver/android/library/ui/SASAdView$AdResponseHandler;

    invoke-interface {v3, v2}, Lcom/smartadserver/android/library/ui/SASAdView$AdResponseHandler;->adLoadingFailed(Ljava/lang/Exception;)V

    .line 113
    iget-object v3, p0, Lcom/smartadserver/android/library/provider/http/SASHttpAdElementProvider$1;->this$0:Lcom/smartadserver/android/library/provider/http/SASHttpAdElementProvider;

    invoke-static {v3}, Lcom/smartadserver/android/library/provider/http/SASHttpAdElementProvider;->access$100(Lcom/smartadserver/android/library/provider/http/SASHttpAdElementProvider;)Landroid/content/Context;

    move-result-object v3

    iget-object v4, p0, Lcom/smartadserver/android/library/provider/http/SASHttpAdElementProvider$1;->val$url:Ljava/lang/String;

    iget-object v5, p0, Lcom/smartadserver/android/library/provider/http/SASHttpAdElementProvider$1;->this$0:Lcom/smartadserver/android/library/provider/http/SASHttpAdElementProvider;

    invoke-static {v5}, Lcom/smartadserver/android/library/provider/http/SASHttpAdElementProvider;->access$200(Lcom/smartadserver/android/library/provider/http/SASHttpAdElementProvider;)Ljava/lang/String;

    move-result-object v5

    invoke-static {}, Lcom/smartadserver/android/library/provider/http/SASHttpAdElementProvider;->access$000()Ljava/lang/String;

    move-result-object v6

    invoke-static {v3, v4, v2, v5, v6}, Lcom/smartadserver/android/library/exception/SASRemoteErrorHelper;->logRemoteError(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Exception;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0
.end method
