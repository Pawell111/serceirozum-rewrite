.class Lcom/smartadserver/android/library/http/SASAsyncHttpClient$HttpRequestThread;
.super Ljava/lang/Thread;
.source "SASAsyncHttpClient.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/smartadserver/android/library/http/SASAsyncHttpClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "HttpRequestThread"
.end annotation


# instance fields
.field private mHttpClient:Lorg/apache/http/client/HttpClient;

.field private mHttpUriRequest:Lorg/apache/http/client/methods/HttpUriRequest;

.field private mResponseHandler:Lcom/smartadserver/android/library/http/SASAsyncHttpResponseHandler;

.field private mWasAborted:Z

.field private mWasCompleted:Z

.field final synthetic this$0:Lcom/smartadserver/android/library/http/SASAsyncHttpClient;

.field timer:Ljava/util/Timer;


# direct methods
.method public constructor <init>(Lcom/smartadserver/android/library/http/SASAsyncHttpClient;Lorg/apache/http/client/methods/HttpUriRequest;Lcom/smartadserver/android/library/http/SASAsyncHttpResponseHandler;Lorg/apache/http/client/HttpClient;)V
    .locals 1
    .param p2, "request"    # Lorg/apache/http/client/methods/HttpUriRequest;
    .param p3, "handler"    # Lcom/smartadserver/android/library/http/SASAsyncHttpResponseHandler;
    .param p4, "httpClient"    # Lorg/apache/http/client/HttpClient;

    .prologue
    const/4 v0, 0x0

    .line 89
    iput-object p1, p0, Lcom/smartadserver/android/library/http/SASAsyncHttpClient$HttpRequestThread;->this$0:Lcom/smartadserver/android/library/http/SASAsyncHttpClient;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    .line 84
    iput-boolean v0, p0, Lcom/smartadserver/android/library/http/SASAsyncHttpClient$HttpRequestThread;->mWasAborted:Z

    .line 85
    iput-boolean v0, p0, Lcom/smartadserver/android/library/http/SASAsyncHttpClient$HttpRequestThread;->mWasCompleted:Z

    .line 86
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/smartadserver/android/library/http/SASAsyncHttpClient$HttpRequestThread;->timer:Ljava/util/Timer;

    .line 90
    const-string v0, "SASHttpRequestThread"

    invoke-virtual {p0, v0}, Lcom/smartadserver/android/library/http/SASAsyncHttpClient$HttpRequestThread;->setName(Ljava/lang/String;)V

    .line 91
    iput-object p2, p0, Lcom/smartadserver/android/library/http/SASAsyncHttpClient$HttpRequestThread;->mHttpUriRequest:Lorg/apache/http/client/methods/HttpUriRequest;

    .line 92
    iput-object p3, p0, Lcom/smartadserver/android/library/http/SASAsyncHttpClient$HttpRequestThread;->mResponseHandler:Lcom/smartadserver/android/library/http/SASAsyncHttpResponseHandler;

    .line 93
    iput-object p4, p0, Lcom/smartadserver/android/library/http/SASAsyncHttpClient$HttpRequestThread;->mHttpClient:Lorg/apache/http/client/HttpClient;

    .line 94
    return-void
.end method

.method static synthetic access$200(Lcom/smartadserver/android/library/http/SASAsyncHttpClient$HttpRequestThread;)Z
    .locals 1
    .param p0, "x0"    # Lcom/smartadserver/android/library/http/SASAsyncHttpClient$HttpRequestThread;

    .prologue
    .line 79
    iget-boolean v0, p0, Lcom/smartadserver/android/library/http/SASAsyncHttpClient$HttpRequestThread;->mWasCompleted:Z

    return v0
.end method

.method static synthetic access$302(Lcom/smartadserver/android/library/http/SASAsyncHttpClient$HttpRequestThread;Z)Z
    .locals 0
    .param p0, "x0"    # Lcom/smartadserver/android/library/http/SASAsyncHttpClient$HttpRequestThread;
    .param p1, "x1"    # Z

    .prologue
    .line 79
    iput-boolean p1, p0, Lcom/smartadserver/android/library/http/SASAsyncHttpClient$HttpRequestThread;->mWasAborted:Z

    return p1
.end method

.method static synthetic access$400(Lcom/smartadserver/android/library/http/SASAsyncHttpClient$HttpRequestThread;)Lorg/apache/http/client/methods/HttpUriRequest;
    .locals 1
    .param p0, "x0"    # Lcom/smartadserver/android/library/http/SASAsyncHttpClient$HttpRequestThread;

    .prologue
    .line 79
    iget-object v0, p0, Lcom/smartadserver/android/library/http/SASAsyncHttpClient$HttpRequestThread;->mHttpUriRequest:Lorg/apache/http/client/methods/HttpUriRequest;

    return-object v0
.end method

.method static synthetic access$500(Lcom/smartadserver/android/library/http/SASAsyncHttpClient$HttpRequestThread;)Lcom/smartadserver/android/library/http/SASAsyncHttpResponseHandler;
    .locals 1
    .param p0, "x0"    # Lcom/smartadserver/android/library/http/SASAsyncHttpClient$HttpRequestThread;

    .prologue
    .line 79
    iget-object v0, p0, Lcom/smartadserver/android/library/http/SASAsyncHttpClient$HttpRequestThread;->mResponseHandler:Lcom/smartadserver/android/library/http/SASAsyncHttpResponseHandler;

    return-object v0
.end method


# virtual methods
.method public run()V
    .locals 14

    .prologue
    .line 101
    :try_start_0
    new-instance v5, Lorg/apache/http/params/BasicHttpParams;

    invoke-direct {v5}, Lorg/apache/http/params/BasicHttpParams;-><init>()V

    .line 102
    .local v5, "httpParameters":Lorg/apache/http/params/HttpParams;
    const-string v10, "http.protocol.version"

    sget-object v11, Lorg/apache/http/HttpVersion;->HTTP_1_1:Lorg/apache/http/HttpVersion;

    invoke-interface {v5, v10, v11}, Lorg/apache/http/params/HttpParams;->setParameter(Ljava/lang/String;Ljava/lang/Object;)Lorg/apache/http/params/HttpParams;

    .line 103
    const/4 v4, 0x0

    .line 105
    .local v4, "httpClient":Lorg/apache/http/client/HttpClient;
    iget-object v10, p0, Lcom/smartadserver/android/library/http/SASAsyncHttpClient$HttpRequestThread;->mHttpClient:Lorg/apache/http/client/HttpClient;

    if-nez v10, :cond_3

    .line 106
    new-instance v4, Lorg/apache/http/impl/client/DefaultHttpClient;

    .end local v4    # "httpClient":Lorg/apache/http/client/HttpClient;
    invoke-direct {v4, v5}, Lorg/apache/http/impl/client/DefaultHttpClient;-><init>(Lorg/apache/http/params/HttpParams;)V

    .line 107
    .restart local v4    # "httpClient":Lorg/apache/http/client/HttpClient;
    iget-object v10, p0, Lcom/smartadserver/android/library/http/SASAsyncHttpClient$HttpRequestThread;->this$0:Lcom/smartadserver/android/library/http/SASAsyncHttpClient;

    invoke-static {v10}, Lcom/smartadserver/android/library/http/SASAsyncHttpClient;->access$000(Lcom/smartadserver/android/library/http/SASAsyncHttpClient;)I

    move-result v10

    invoke-static {v5, v10}, Lorg/apache/http/params/HttpConnectionParams;->setConnectionTimeout(Lorg/apache/http/params/HttpParams;I)V

    .line 108
    iget-object v10, p0, Lcom/smartadserver/android/library/http/SASAsyncHttpClient$HttpRequestThread;->this$0:Lcom/smartadserver/android/library/http/SASAsyncHttpClient;

    invoke-static {v10}, Lcom/smartadserver/android/library/http/SASAsyncHttpClient;->access$000(Lcom/smartadserver/android/library/http/SASAsyncHttpClient;)I

    move-result v10

    invoke-static {v5, v10}, Lorg/apache/http/params/HttpConnectionParams;->setSoTimeout(Lorg/apache/http/params/HttpParams;I)V

    .line 112
    :goto_0
    iget-object v10, p0, Lcom/smartadserver/android/library/http/SASAsyncHttpClient$HttpRequestThread;->mHttpUriRequest:Lorg/apache/http/client/methods/HttpUriRequest;

    const-string v11, "User-Agent"

    iget-object v12, p0, Lcom/smartadserver/android/library/http/SASAsyncHttpClient$HttpRequestThread;->this$0:Lcom/smartadserver/android/library/http/SASAsyncHttpClient;

    invoke-static {v12}, Lcom/smartadserver/android/library/http/SASAsyncHttpClient;->access$100(Lcom/smartadserver/android/library/http/SASAsyncHttpClient;)Ljava/lang/String;

    move-result-object v12

    invoke-interface {v10, v11, v12}, Lorg/apache/http/client/methods/HttpUriRequest;->setHeader(Ljava/lang/String;Ljava/lang/String;)V

    .line 116
    iget-object v10, p0, Lcom/smartadserver/android/library/http/SASAsyncHttpClient$HttpRequestThread;->this$0:Lcom/smartadserver/android/library/http/SASAsyncHttpClient;

    invoke-static {v10}, Lcom/smartadserver/android/library/http/SASAsyncHttpClient;->access$000(Lcom/smartadserver/android/library/http/SASAsyncHttpClient;)I

    move-result v10

    if-lez v10, :cond_0

    .line 117
    new-instance v10, Ljava/util/Timer;

    invoke-direct {v10}, Ljava/util/Timer;-><init>()V

    iput-object v10, p0, Lcom/smartadserver/android/library/http/SASAsyncHttpClient$HttpRequestThread;->timer:Ljava/util/Timer;

    .line 118
    new-instance v9, Lcom/smartadserver/android/library/http/SASAsyncHttpClient$HttpRequestThread$1;

    invoke-direct {v9, p0}, Lcom/smartadserver/android/library/http/SASAsyncHttpClient$HttpRequestThread$1;-><init>(Lcom/smartadserver/android/library/http/SASAsyncHttpClient$HttpRequestThread;)V

    .line 139
    .local v9, "task":Ljava/util/TimerTask;
    iget-object v10, p0, Lcom/smartadserver/android/library/http/SASAsyncHttpClient$HttpRequestThread;->timer:Ljava/util/Timer;

    iget-object v11, p0, Lcom/smartadserver/android/library/http/SASAsyncHttpClient$HttpRequestThread;->this$0:Lcom/smartadserver/android/library/http/SASAsyncHttpClient;

    invoke-static {v11}, Lcom/smartadserver/android/library/http/SASAsyncHttpClient;->access$000(Lcom/smartadserver/android/library/http/SASAsyncHttpClient;)I

    move-result v11

    int-to-long v12, v11

    invoke-virtual {v10, v9, v12, v13}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;J)V

    .line 142
    .end local v9    # "task":Ljava/util/TimerTask;
    :cond_0
    iget-object v10, p0, Lcom/smartadserver/android/library/http/SASAsyncHttpClient$HttpRequestThread;->mHttpUriRequest:Lorg/apache/http/client/methods/HttpUriRequest;

    invoke-interface {v10}, Lorg/apache/http/client/methods/HttpUriRequest;->getURI()Ljava/net/URI;

    move-result-object v10

    invoke-virtual {v10}, Ljava/net/URI;->getHost()Ljava/lang/String;

    move-result-object v3

    .line 146
    .local v3, "host":Ljava/lang/String;
    instance-of v10, v4, Lorg/apache/http/impl/client/DefaultHttpClient;

    if-eqz v10, :cond_1

    .line 147
    move-object v0, v4

    check-cast v0, Lorg/apache/http/impl/client/DefaultHttpClient;

    move-object v10, v0

    invoke-static {v3, v10}, Lcom/smartadserver/android/library/http/SASAsyncHttpClient;->syncCookiesFromAppCookieManager(Ljava/lang/String;Lorg/apache/http/impl/client/DefaultHttpClient;)V

    .line 150
    :cond_1
    iget-object v10, p0, Lcom/smartadserver/android/library/http/SASAsyncHttpClient$HttpRequestThread;->mHttpUriRequest:Lorg/apache/http/client/methods/HttpUriRequest;

    invoke-interface {v4, v10}, Lorg/apache/http/client/HttpClient;->execute(Lorg/apache/http/client/methods/HttpUriRequest;)Lorg/apache/http/HttpResponse;

    move-result-object v6

    .line 152
    .local v6, "httpResponse":Lorg/apache/http/HttpResponse;
    monitor-enter p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 153
    :try_start_1
    iget-boolean v10, p0, Lcom/smartadserver/android/library/http/SASAsyncHttpClient$HttpRequestThread;->mWasAborted:Z

    if-eqz v10, :cond_4

    .line 154
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 198
    .end local v3    # "host":Ljava/lang/String;
    .end local v4    # "httpClient":Lorg/apache/http/client/HttpClient;
    .end local v5    # "httpParameters":Lorg/apache/http/params/HttpParams;
    .end local v6    # "httpResponse":Lorg/apache/http/HttpResponse;
    :cond_2
    :goto_1
    return-void

    .line 110
    .restart local v4    # "httpClient":Lorg/apache/http/client/HttpClient;
    .restart local v5    # "httpParameters":Lorg/apache/http/params/HttpParams;
    :cond_3
    :try_start_2
    iget-object v4, p0, Lcom/smartadserver/android/library/http/SASAsyncHttpClient$HttpRequestThread;->mHttpClient:Lorg/apache/http/client/HttpClient;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_0

    .line 156
    .restart local v3    # "host":Ljava/lang/String;
    .restart local v6    # "httpResponse":Lorg/apache/http/HttpResponse;
    :cond_4
    const/4 v10, 0x1

    :try_start_3
    iput-boolean v10, p0, Lcom/smartadserver/android/library/http/SASAsyncHttpClient$HttpRequestThread;->mWasCompleted:Z

    .line 157
    iget-object v10, p0, Lcom/smartadserver/android/library/http/SASAsyncHttpClient$HttpRequestThread;->timer:Ljava/util/Timer;

    if-eqz v10, :cond_5

    .line 158
    iget-object v10, p0, Lcom/smartadserver/android/library/http/SASAsyncHttpClient$HttpRequestThread;->timer:Ljava/util/Timer;

    invoke-virtual {v10}, Ljava/util/Timer;->cancel()V

    .line 160
    :cond_5
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 162
    if-eqz v6, :cond_7

    .line 164
    :try_start_4
    invoke-interface {v6}, Lorg/apache/http/HttpResponse;->getStatusLine()Lorg/apache/http/StatusLine;

    move-result-object v10

    invoke-interface {v10}, Lorg/apache/http/StatusLine;->getStatusCode()I

    move-result v8

    .line 166
    .local v8, "status":I
    const/16 v10, 0xc8

    if-ne v8, v10, :cond_6

    .line 168
    invoke-interface {v6}, Lorg/apache/http/HttpResponse;->getEntity()Lorg/apache/http/HttpEntity;

    move-result-object v10

    invoke-static {v10}, Lorg/apache/http/util/EntityUtils;->toString(Lorg/apache/http/HttpEntity;)Ljava/lang/String;

    move-result-object v7

    .line 169
    .local v7, "response":Ljava/lang/String;
    iget-object v10, p0, Lcom/smartadserver/android/library/http/SASAsyncHttpClient$HttpRequestThread;->mResponseHandler:Lcom/smartadserver/android/library/http/SASAsyncHttpResponseHandler;

    invoke-interface {v10, v7}, Lcom/smartadserver/android/library/http/SASAsyncHttpResponseHandler;->onSuccess(Ljava/lang/String;)V

    .line 171
    instance-of v10, v4, Lorg/apache/http/impl/client/DefaultHttpClient;

    if-eqz v10, :cond_2

    .line 172
    check-cast v4, Lorg/apache/http/impl/client/DefaultHttpClient;

    .end local v4    # "httpClient":Lorg/apache/http/client/HttpClient;
    invoke-static {v3, v4}, Lcom/smartadserver/android/library/http/SASAsyncHttpClient;->syncCookiesToAppCookieManager(Ljava/lang/String;Lorg/apache/http/impl/client/DefaultHttpClient;)V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    goto :goto_1

    .line 183
    .end local v3    # "host":Ljava/lang/String;
    .end local v5    # "httpParameters":Lorg/apache/http/params/HttpParams;
    .end local v6    # "httpResponse":Lorg/apache/http/HttpResponse;
    .end local v7    # "response":Ljava/lang/String;
    .end local v8    # "status":I
    :catch_0
    move-exception v2

    .line 184
    .local v2, "e":Ljava/lang/Exception;
    monitor-enter p0

    .line 186
    :try_start_5
    iget-boolean v10, p0, Lcom/smartadserver/android/library/http/SASAsyncHttpClient$HttpRequestThread;->mWasAborted:Z

    if-eqz v10, :cond_8

    .line 187
    monitor-exit p0

    goto :goto_1

    .line 195
    :catchall_0
    move-exception v10

    monitor-exit p0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    throw v10

    .line 160
    .end local v2    # "e":Ljava/lang/Exception;
    .restart local v3    # "host":Ljava/lang/String;
    .restart local v4    # "httpClient":Lorg/apache/http/client/HttpClient;
    .restart local v5    # "httpParameters":Lorg/apache/http/params/HttpParams;
    .restart local v6    # "httpResponse":Lorg/apache/http/HttpResponse;
    :catchall_1
    move-exception v10

    :try_start_6
    monitor-exit p0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    :try_start_7
    throw v10

    .line 176
    .restart local v8    # "status":I
    :cond_6
    iget-object v10, p0, Lcom/smartadserver/android/library/http/SASAsyncHttpClient$HttpRequestThread;->mResponseHandler:Lcom/smartadserver/android/library/http/SASAsyncHttpResponseHandler;

    new-instance v11, Lorg/apache/http/HttpException;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "HTTP error code: "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-direct {v11, v12}, Lorg/apache/http/HttpException;-><init>(Ljava/lang/String;)V

    invoke-interface {v10, v11}, Lcom/smartadserver/android/library/http/SASAsyncHttpResponseHandler;->onFail(Ljava/lang/Exception;)V

    goto :goto_1

    .line 180
    .end local v8    # "status":I
    :cond_7
    iget-object v10, p0, Lcom/smartadserver/android/library/http/SASAsyncHttpClient$HttpRequestThread;->mResponseHandler:Lcom/smartadserver/android/library/http/SASAsyncHttpResponseHandler;

    new-instance v11, Lorg/apache/http/HttpException;

    const-string v12, "Null Http response"

    invoke-direct {v11, v12}, Lorg/apache/http/HttpException;-><init>(Ljava/lang/String;)V

    invoke-interface {v10, v11}, Lcom/smartadserver/android/library/http/SASAsyncHttpResponseHandler;->onFail(Ljava/lang/Exception;)V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_0

    goto :goto_1

    .line 189
    .end local v3    # "host":Ljava/lang/String;
    .end local v4    # "httpClient":Lorg/apache/http/client/HttpClient;
    .end local v5    # "httpParameters":Lorg/apache/http/params/HttpParams;
    .end local v6    # "httpResponse":Lorg/apache/http/HttpResponse;
    .restart local v2    # "e":Ljava/lang/Exception;
    :cond_8
    const/4 v10, 0x1

    :try_start_8
    iput-boolean v10, p0, Lcom/smartadserver/android/library/http/SASAsyncHttpClient$HttpRequestThread;->mWasCompleted:Z

    .line 190
    iget-object v10, p0, Lcom/smartadserver/android/library/http/SASAsyncHttpClient$HttpRequestThread;->timer:Ljava/util/Timer;

    if-eqz v10, :cond_9

    .line 191
    iget-object v10, p0, Lcom/smartadserver/android/library/http/SASAsyncHttpClient$HttpRequestThread;->timer:Ljava/util/Timer;

    invoke-virtual {v10}, Ljava/util/Timer;->cancel()V

    .line 194
    :cond_9
    iget-object v10, p0, Lcom/smartadserver/android/library/http/SASAsyncHttpClient$HttpRequestThread;->mResponseHandler:Lcom/smartadserver/android/library/http/SASAsyncHttpResponseHandler;

    invoke-interface {v10, v2}, Lcom/smartadserver/android/library/http/SASAsyncHttpResponseHandler;->onFail(Ljava/lang/Exception;)V

    .line 195
    monitor-exit p0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    goto/16 :goto_1
.end method
