.class public Lcom/smartadserver/android/library/provider/http/SASHttpAdElementProvider;
.super Ljava/lang/Object;
.source "SASHttpAdElementProvider.java"

# interfaces
.implements Lcom/smartadserver/android/library/provider/SASAdElementProvider;


# static fields
.field private static final TAG:Ljava/lang/String;


# instance fields
.field private mContext:Landroid/content/Context;

.field private mHttpClient:Lorg/apache/http/client/HttpClient;

.field private mHttpHelper:Lcom/smartadserver/android/library/provider/http/SASAbstractHttpHelper;

.field private mUserAgent:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 27
    const-class v0, Lcom/smartadserver/android/library/provider/http/SASHttpAdElementProvider;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/smartadserver/android/library/provider/http/SASHttpAdElementProvider;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 0
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    invoke-virtual {p0, p1}, Lcom/smartadserver/android/library/provider/http/SASHttpAdElementProvider;->attachToContext(Landroid/content/Context;)V

    .line 40
    return-void
.end method

.method static synthetic access$000()Ljava/lang/String;
    .locals 1

    .prologue
    .line 25
    sget-object v0, Lcom/smartadserver/android/library/provider/http/SASHttpAdElementProvider;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$100(Lcom/smartadserver/android/library/provider/http/SASHttpAdElementProvider;)Landroid/content/Context;
    .locals 1
    .param p0, "x0"    # Lcom/smartadserver/android/library/provider/http/SASHttpAdElementProvider;

    .prologue
    .line 25
    iget-object v0, p0, Lcom/smartadserver/android/library/provider/http/SASHttpAdElementProvider;->mContext:Landroid/content/Context;

    return-object v0
.end method

.method static synthetic access$200(Lcom/smartadserver/android/library/provider/http/SASHttpAdElementProvider;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/smartadserver/android/library/provider/http/SASHttpAdElementProvider;

    .prologue
    .line 25
    iget-object v0, p0, Lcom/smartadserver/android/library/provider/http/SASHttpAdElementProvider;->mUserAgent:Ljava/lang/String;

    return-object v0
.end method


# virtual methods
.method public attachToContext(Landroid/content/Context;)V
    .locals 5
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    .line 47
    if-eqz p1, :cond_0

    .line 48
    iput-object p1, p0, Lcom/smartadserver/android/library/provider/http/SASHttpAdElementProvider;->mContext:Landroid/content/Context;

    .line 49
    invoke-static {p1}, Lcom/smartadserver/android/library/util/SASUtil;->getUserAgent(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/smartadserver/android/library/provider/http/SASHttpAdElementProvider;->mUserAgent:Ljava/lang/String;

    .line 50
    new-instance v0, Lcom/smartadserver/android/library/provider/http/SASPubmjHelper;

    invoke-static {p1}, Lcom/smartadserver/android/library/util/SASUtil;->getAppName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p1}, Lcom/smartadserver/android/library/util/SASUtil;->getUID(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/smartadserver/android/library/provider/http/SASHttpAdElementProvider;->mUserAgent:Ljava/lang/String;

    invoke-static {p1}, Lcom/smartadserver/android/library/util/SASUtil;->getConnectivityManager(Landroid/content/Context;)Landroid/net/ConnectivityManager;

    move-result-object v4

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/smartadserver/android/library/provider/http/SASPubmjHelper;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/net/ConnectivityManager;)V

    iput-object v0, p0, Lcom/smartadserver/android/library/provider/http/SASHttpAdElementProvider;->mHttpHelper:Lcom/smartadserver/android/library/provider/http/SASAbstractHttpHelper;

    .line 54
    :goto_0
    return-void

    .line 52
    :cond_0
    iget-object v0, p0, Lcom/smartadserver/android/library/provider/http/SASHttpAdElementProvider;->mHttpHelper:Lcom/smartadserver/android/library/provider/http/SASAbstractHttpHelper;

    const/4 v1, 0x0

    iput-object v1, v0, Lcom/smartadserver/android/library/provider/http/SASAbstractHttpHelper;->mConnectivityManager:Landroid/net/ConnectivityManager;

    goto :goto_0
.end method

.method public loadAd(ILjava/lang/String;ILjava/lang/String;ZLcom/smartadserver/android/library/ui/SASAdView$AdResponseHandler;ILorg/json/JSONObject;)V
    .locals 10
    .param p1, "siteId"    # I
    .param p2, "pageId"    # Ljava/lang/String;
    .param p3, "formatId"    # I
    .param p4, "target"    # Ljava/lang/String;
    .param p5, "master"    # Z
    .param p6, "handler"    # Lcom/smartadserver/android/library/ui/SASAdView$AdResponseHandler;
    .param p7, "timeout"    # I
    .param p8, "extraParameters"    # Lorg/json/JSONObject;

    .prologue
    .line 79
    iget-object v1, p0, Lcom/smartadserver/android/library/provider/http/SASHttpAdElementProvider;->mHttpHelper:Lcom/smartadserver/android/library/provider/http/SASAbstractHttpHelper;

    move v2, p1

    move-object v3, p2

    move v4, p3

    move-object v5, p4

    move v6, p5

    invoke-virtual/range {v1 .. v6}, Lcom/smartadserver/android/library/provider/http/SASAbstractHttpHelper;->buildURL(ILjava/lang/String;ILjava/lang/String;Z)Ljava/lang/String;

    move-result-object v9

    .line 80
    .local v9, "url":Ljava/lang/String;
    iget-object v1, p0, Lcom/smartadserver/android/library/provider/http/SASHttpAdElementProvider;->mHttpHelper:Lcom/smartadserver/android/library/provider/http/SASAbstractHttpHelper;

    move-object/from16 v0, p8

    invoke-virtual {v1, v9, v0}, Lcom/smartadserver/android/library/provider/http/SASAbstractHttpHelper;->buildPost(Ljava/lang/String;Lorg/json/JSONObject;)Lorg/apache/http/client/methods/HttpPost;

    move-result-object v8

    .line 82
    .local v8, "post":Lorg/apache/http/client/methods/HttpPost;
    new-instance v7, Lcom/smartadserver/android/library/http/SASAsyncHttpClient;

    iget-object v1, p0, Lcom/smartadserver/android/library/provider/http/SASHttpAdElementProvider;->mUserAgent:Ljava/lang/String;

    move/from16 v0, p7

    invoke-direct {v7, v1, v0}, Lcom/smartadserver/android/library/http/SASAsyncHttpClient;-><init>(Ljava/lang/String;I)V

    .line 84
    .local v7, "client":Lcom/smartadserver/android/library/http/SASAsyncHttpClient;
    iget-object v1, p0, Lcom/smartadserver/android/library/provider/http/SASHttpAdElementProvider;->mHttpClient:Lorg/apache/http/client/HttpClient;

    if-eqz v1, :cond_0

    .line 85
    iget-object v1, p0, Lcom/smartadserver/android/library/provider/http/SASHttpAdElementProvider;->mHttpClient:Lorg/apache/http/client/HttpClient;

    invoke-virtual {v7, v1}, Lcom/smartadserver/android/library/http/SASAsyncHttpClient;->setHttpClient(Lorg/apache/http/client/HttpClient;)V

    .line 90
    :cond_0
    sget-object v1, Lcom/smartadserver/android/library/provider/http/SASHttpAdElementProvider;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "load: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/smartadserver/android/library/util/SASUtil;->logDebug(Ljava/lang/String;Ljava/lang/String;)V

    .line 92
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Will load ad at URL : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/smartadserver/android/library/util/SASUtil;->logInfo(Ljava/lang/String;)V

    .line 94
    new-instance v1, Lcom/smartadserver/android/library/provider/http/SASHttpAdElementProvider$1;

    move-object/from16 v0, p6

    invoke-direct {v1, p0, v0, v9}, Lcom/smartadserver/android/library/provider/http/SASHttpAdElementProvider$1;-><init>(Lcom/smartadserver/android/library/provider/http/SASHttpAdElementProvider;Lcom/smartadserver/android/library/ui/SASAdView$AdResponseHandler;Ljava/lang/String;)V

    invoke-virtual {v7, v8, v1}, Lcom/smartadserver/android/library/http/SASAsyncHttpClient;->post(Lorg/apache/http/client/methods/HttpPost;Lcom/smartadserver/android/library/http/SASAsyncHttpResponseHandler;)V

    .line 123
    return-void
.end method

.method public setHttpClient(Lorg/apache/http/client/HttpClient;)V
    .locals 0
    .param p1, "httpClient"    # Lorg/apache/http/client/HttpClient;

    .prologue
    .line 62
    iput-object p1, p0, Lcom/smartadserver/android/library/provider/http/SASHttpAdElementProvider;->mHttpClient:Lorg/apache/http/client/HttpClient;

    .line 63
    return-void
.end method
