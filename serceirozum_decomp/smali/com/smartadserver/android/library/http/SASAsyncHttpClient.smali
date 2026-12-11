.class public Lcom/smartadserver/android/library/http/SASAsyncHttpClient;
.super Ljava/lang/Object;
.source "SASAsyncHttpClient.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/smartadserver/android/library/http/SASAsyncHttpClient$HttpRequestThread;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String;

.field private static separatorPattern:Ljava/util/regex/Pattern;

.field private static valuePattern:Ljava/util/regex/Pattern;


# instance fields
.field private mCompletionTimeout:I

.field private mHttpClient:Lorg/apache/http/client/HttpClient;

.field private mUserAgent:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 43
    const-class v0, Lcom/smartadserver/android/library/http/SASAsyncHttpClient;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/smartadserver/android/library/http/SASAsyncHttpClient;->TAG:Ljava/lang/String;

    .line 229
    const-string v0, ";"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/smartadserver/android/library/http/SASAsyncHttpClient;->separatorPattern:Ljava/util/regex/Pattern;

    .line 230
    const-string v0, "="

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/smartadserver/android/library/http/SASAsyncHttpClient;->valuePattern:Ljava/util/regex/Pattern;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 1
    .param p1, "userAgent"    # Ljava/lang/String;

    .prologue
    .line 57
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/smartadserver/android/library/http/SASAsyncHttpClient;-><init>(Ljava/lang/String;I)V

    .line 58
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .param p1, "userAgent"    # Ljava/lang/String;
    .param p2, "completionTimeout"    # I

    .prologue
    .line 60
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 61
    iput-object p1, p0, Lcom/smartadserver/android/library/http/SASAsyncHttpClient;->mUserAgent:Ljava/lang/String;

    .line 62
    iput p2, p0, Lcom/smartadserver/android/library/http/SASAsyncHttpClient;->mCompletionTimeout:I

    .line 63
    return-void
.end method

.method static synthetic access$000(Lcom/smartadserver/android/library/http/SASAsyncHttpClient;)I
    .locals 1
    .param p0, "x0"    # Lcom/smartadserver/android/library/http/SASAsyncHttpClient;

    .prologue
    .line 41
    iget v0, p0, Lcom/smartadserver/android/library/http/SASAsyncHttpClient;->mCompletionTimeout:I

    return v0
.end method

.method static synthetic access$100(Lcom/smartadserver/android/library/http/SASAsyncHttpClient;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/smartadserver/android/library/http/SASAsyncHttpClient;

    .prologue
    .line 41
    iget-object v0, p0, Lcom/smartadserver/android/library/http/SASAsyncHttpClient;->mUserAgent:Ljava/lang/String;

    return-object v0
.end method

.method private executeInThread(Lorg/apache/http/client/methods/HttpUriRequest;Lcom/smartadserver/android/library/http/SASAsyncHttpResponseHandler;Lorg/apache/http/client/HttpClient;)V
    .locals 1
    .param p1, "request"    # Lorg/apache/http/client/methods/HttpUriRequest;
    .param p2, "responseHandler"    # Lcom/smartadserver/android/library/http/SASAsyncHttpResponseHandler;
    .param p3, "httpClient"    # Lorg/apache/http/client/HttpClient;

    .prologue
    .line 74
    new-instance v0, Lcom/smartadserver/android/library/http/SASAsyncHttpClient$HttpRequestThread;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/smartadserver/android/library/http/SASAsyncHttpClient$HttpRequestThread;-><init>(Lcom/smartadserver/android/library/http/SASAsyncHttpClient;Lorg/apache/http/client/methods/HttpUriRequest;Lcom/smartadserver/android/library/http/SASAsyncHttpResponseHandler;Lorg/apache/http/client/HttpClient;)V

    .line 75
    .local v0, "thread":Lcom/smartadserver/android/library/http/SASAsyncHttpClient$HttpRequestThread;
    invoke-virtual {v0}, Lcom/smartadserver/android/library/http/SASAsyncHttpClient$HttpRequestThread;->start()V

    .line 76
    return-void
.end method

.method public static declared-synchronized syncCookiesFromAppCookieManager(Ljava/lang/String;Lorg/apache/http/impl/client/DefaultHttpClient;)V
    .locals 11
    .param p0, "host"    # Ljava/lang/String;
    .param p1, "httpClient"    # Lorg/apache/http/impl/client/DefaultHttpClient;

    .prologue
    .line 203
    const-class v8, Lcom/smartadserver/android/library/http/SASAsyncHttpClient;

    monitor-enter v8

    :try_start_0
    new-instance v1, Lorg/apache/http/impl/client/BasicCookieStore;

    invoke-direct {v1}, Lorg/apache/http/impl/client/BasicCookieStore;-><init>()V

    .line 204
    .local v1, "cookieStore":Lorg/apache/http/impl/client/BasicCookieStore;
    invoke-virtual {p1, v1}, Lorg/apache/http/impl/client/DefaultHttpClient;->setCookieStore(Lorg/apache/http/client/CookieStore;)V

    .line 206
    invoke-static {}, Landroid/webkit/CookieManager;->getInstance()Landroid/webkit/CookieManager;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-result-object v0

    .line 207
    .local v0, "cookieManager":Landroid/webkit/CookieManager;
    if-nez v0, :cond_1

    .line 227
    :cond_0
    monitor-exit v8

    return-void

    .line 209
    :cond_1
    const/4 v6, 0x0

    .line 212
    .local v6, "rawCookieHeader":Ljava/lang/String;
    :try_start_1
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "http://"

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Landroid/webkit/CookieManager;->getCookie(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 213
    sget-object v7, Lcom/smartadserver/android/library/http/SASAsyncHttpClient;->TAG:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "rawCookieHeader: "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v7, v9}, Lcom/smartadserver/android/library/util/SASUtil;->logDebug(Ljava/lang/String;Ljava/lang/String;)V

    .line 215
    if-eqz v6, :cond_0

    .line 218
    sget-object v7, Lcom/smartadserver/android/library/http/SASAsyncHttpClient;->separatorPattern:Ljava/util/regex/Pattern;

    invoke-virtual {v7, v6}, Ljava/util/regex/Pattern;->split(Ljava/lang/CharSequence;)[Ljava/lang/String;

    move-result-object v5

    .line 220
    .local v5, "nameValuePairs":[Ljava/lang/String;
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_0
    array-length v7, v5

    if-ge v3, v7, :cond_0

    .line 221
    sget-object v7, Lcom/smartadserver/android/library/http/SASAsyncHttpClient;->valuePattern:Ljava/util/regex/Pattern;

    aget-object v9, v5, v3

    invoke-virtual {v7, v9}, Ljava/util/regex/Pattern;->split(Ljava/lang/CharSequence;)[Ljava/lang/String;

    move-result-object v4

    .line 222
    .local v4, "nameValue":[Ljava/lang/String;
    new-instance v2, Lorg/apache/http/impl/cookie/BasicClientCookie;

    const/4 v7, 0x0

    aget-object v7, v4, v7

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    const/4 v9, 0x1

    aget-object v9, v4, v9

    invoke-virtual {v9}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v9

    invoke-direct {v2, v7, v9}, Lorg/apache/http/impl/cookie/BasicClientCookie;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 223
    .local v2, "currentCookie":Lorg/apache/http/impl/cookie/BasicClientCookie;
    invoke-virtual {v2, p0}, Lorg/apache/http/impl/cookie/BasicClientCookie;->setDomain(Ljava/lang/String;)V

    .line 224
    const-string v7, "/"

    invoke-virtual {v2, v7}, Lorg/apache/http/impl/cookie/BasicClientCookie;->setPath(Ljava/lang/String;)V

    .line 225
    invoke-virtual {v1, v2}, Lorg/apache/http/impl/client/BasicCookieStore;->addCookie(Lorg/apache/http/cookie/Cookie;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 220
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 203
    .end local v0    # "cookieManager":Landroid/webkit/CookieManager;
    .end local v1    # "cookieStore":Lorg/apache/http/impl/client/BasicCookieStore;
    .end local v2    # "currentCookie":Lorg/apache/http/impl/cookie/BasicClientCookie;
    .end local v3    # "i":I
    .end local v4    # "nameValue":[Ljava/lang/String;
    .end local v5    # "nameValuePairs":[Ljava/lang/String;
    .end local v6    # "rawCookieHeader":Ljava/lang/String;
    :catchall_0
    move-exception v7

    monitor-exit v8

    throw v7
.end method

.method public static declared-synchronized syncCookiesToAppCookieManager(Ljava/lang/String;Lorg/apache/http/impl/client/DefaultHttpClient;)V
    .locals 11
    .param p0, "host"    # Ljava/lang/String;
    .param p1, "httpClient"    # Lorg/apache/http/impl/client/DefaultHttpClient;

    .prologue
    .line 234
    const-class v8, Lcom/smartadserver/android/library/http/SASAsyncHttpClient;

    monitor-enter v8

    :try_start_0
    invoke-virtual {p1}, Lorg/apache/http/impl/client/DefaultHttpClient;->getCookieStore()Lorg/apache/http/client/CookieStore;

    move-result-object v1

    .line 235
    .local v1, "clientCookieStore":Lorg/apache/http/client/CookieStore;
    invoke-interface {v1}, Lorg/apache/http/client/CookieStore;->getCookies()Ljava/util/List;

    move-result-object v3

    .line 236
    .local v3, "cookies":Ljava/util/List;, "Ljava/util/List<Lorg/apache/http/cookie/Cookie;>;"
    invoke-interface {v3}, Ljava/util/List;->size()I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-result v7

    const/4 v9, 0x1

    if-ge v7, v9, :cond_1

    .line 255
    :cond_0
    :goto_0
    monitor-exit v8

    return-void

    .line 238
    :cond_1
    :try_start_1
    invoke-static {}, Landroid/webkit/CookieSyncManager;->getInstance()Landroid/webkit/CookieSyncManager;

    move-result-object v6

    .line 239
    .local v6, "syncManager":Landroid/webkit/CookieSyncManager;
    invoke-static {}, Landroid/webkit/CookieManager;->getInstance()Landroid/webkit/CookieManager;

    move-result-object v0

    .line 240
    .local v0, "appCookieManager":Landroid/webkit/CookieManager;
    if-eqz v0, :cond_0

    .line 244
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    .local v4, "i$":Ljava/util/Iterator;
    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_2

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/apache/http/cookie/Cookie;

    .line 246
    .local v2, "cookie":Lorg/apache/http/cookie/Cookie;
    invoke-interface {v2}, Lorg/apache/http/cookie/Cookie;->getName()Ljava/lang/String;

    move-result-object v7

    const-string v9, "$Version"

    if-ne v7, v9, :cond_3

    .line 254
    .end local v2    # "cookie":Lorg/apache/http/cookie/Cookie;
    :cond_2
    invoke-virtual {v6}, Landroid/webkit/CookieSyncManager;->sync()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 234
    .end local v0    # "appCookieManager":Landroid/webkit/CookieManager;
    .end local v1    # "clientCookieStore":Lorg/apache/http/client/CookieStore;
    .end local v3    # "cookies":Ljava/util/List;, "Ljava/util/List<Lorg/apache/http/cookie/Cookie;>;"
    .end local v4    # "i$":Ljava/util/Iterator;
    .end local v6    # "syncManager":Landroid/webkit/CookieSyncManager;
    :catchall_0
    move-exception v7

    monitor-exit v8

    throw v7

    .line 248
    .restart local v0    # "appCookieManager":Landroid/webkit/CookieManager;
    .restart local v1    # "clientCookieStore":Lorg/apache/http/client/CookieStore;
    .restart local v2    # "cookie":Lorg/apache/http/cookie/Cookie;
    .restart local v3    # "cookies":Ljava/util/List;, "Ljava/util/List<Lorg/apache/http/cookie/Cookie;>;"
    .restart local v4    # "i$":Ljava/util/Iterator;
    .restart local v6    # "syncManager":Landroid/webkit/CookieSyncManager;
    :cond_3
    :try_start_2
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {v2}, Lorg/apache/http/cookie/Cookie;->getName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v9, "="

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-interface {v2}, Lorg/apache/http/cookie/Cookie;->getValue()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v9, "; Domain="

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 249
    .local v5, "setCookieHeader":Ljava/lang/String;
    sget-object v7, Lcom/smartadserver/android/library/http/SASAsyncHttpClient;->TAG:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "setCookieHeader: "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v7, v9}, Lcom/smartadserver/android/library/util/SASUtil;->logDebug(Ljava/lang/String;Ljava/lang/String;)V

    .line 250
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "http://"

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7, v5}, Landroid/webkit/CookieManager;->setCookie(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_1
.end method


# virtual methods
.method public get(Lorg/apache/http/client/methods/HttpGet;Lcom/smartadserver/android/library/http/SASAsyncHttpResponseHandler;)V
    .locals 1
    .param p1, "get"    # Lorg/apache/http/client/methods/HttpGet;
    .param p2, "responseHandler"    # Lcom/smartadserver/android/library/http/SASAsyncHttpResponseHandler;

    .prologue
    .line 66
    iget-object v0, p0, Lcom/smartadserver/android/library/http/SASAsyncHttpClient;->mHttpClient:Lorg/apache/http/client/HttpClient;

    invoke-direct {p0, p1, p2, v0}, Lcom/smartadserver/android/library/http/SASAsyncHttpClient;->executeInThread(Lorg/apache/http/client/methods/HttpUriRequest;Lcom/smartadserver/android/library/http/SASAsyncHttpResponseHandler;Lorg/apache/http/client/HttpClient;)V

    .line 67
    return-void
.end method

.method public post(Lorg/apache/http/client/methods/HttpPost;Lcom/smartadserver/android/library/http/SASAsyncHttpResponseHandler;)V
    .locals 1
    .param p1, "post"    # Lorg/apache/http/client/methods/HttpPost;
    .param p2, "responseHandler"    # Lcom/smartadserver/android/library/http/SASAsyncHttpResponseHandler;

    .prologue
    .line 70
    iget-object v0, p0, Lcom/smartadserver/android/library/http/SASAsyncHttpClient;->mHttpClient:Lorg/apache/http/client/HttpClient;

    invoke-direct {p0, p1, p2, v0}, Lcom/smartadserver/android/library/http/SASAsyncHttpClient;->executeInThread(Lorg/apache/http/client/methods/HttpUriRequest;Lcom/smartadserver/android/library/http/SASAsyncHttpResponseHandler;Lorg/apache/http/client/HttpClient;)V

    .line 71
    return-void
.end method

.method public setHttpClient(Lorg/apache/http/client/HttpClient;)V
    .locals 0
    .param p1, "httpClient"    # Lorg/apache/http/client/HttpClient;

    .prologue
    .line 52
    iput-object p1, p0, Lcom/smartadserver/android/library/http/SASAsyncHttpClient;->mHttpClient:Lorg/apache/http/client/HttpClient;

    .line 53
    return-void
.end method
