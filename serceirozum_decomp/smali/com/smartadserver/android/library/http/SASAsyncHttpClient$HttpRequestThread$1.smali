.class Lcom/smartadserver/android/library/http/SASAsyncHttpClient$HttpRequestThread$1;
.super Ljava/util/TimerTask;
.source "SASAsyncHttpClient.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/smartadserver/android/library/http/SASAsyncHttpClient$HttpRequestThread;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/smartadserver/android/library/http/SASAsyncHttpClient$HttpRequestThread;


# direct methods
.method constructor <init>(Lcom/smartadserver/android/library/http/SASAsyncHttpClient$HttpRequestThread;)V
    .locals 0

    .prologue
    .line 118
    iput-object p1, p0, Lcom/smartadserver/android/library/http/SASAsyncHttpClient$HttpRequestThread$1;->this$1:Lcom/smartadserver/android/library/http/SASAsyncHttpClient$HttpRequestThread;

    invoke-direct {p0}, Ljava/util/TimerTask;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .prologue
    .line 122
    iget-object v1, p0, Lcom/smartadserver/android/library/http/SASAsyncHttpClient$HttpRequestThread$1;->this$1:Lcom/smartadserver/android/library/http/SASAsyncHttpClient$HttpRequestThread;

    monitor-enter v1

    .line 123
    :try_start_0
    iget-object v0, p0, Lcom/smartadserver/android/library/http/SASAsyncHttpClient$HttpRequestThread$1;->this$1:Lcom/smartadserver/android/library/http/SASAsyncHttpClient$HttpRequestThread;

    invoke-static {v0}, Lcom/smartadserver/android/library/http/SASAsyncHttpClient$HttpRequestThread;->access$200(Lcom/smartadserver/android/library/http/SASAsyncHttpClient$HttpRequestThread;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 124
    iget-object v0, p0, Lcom/smartadserver/android/library/http/SASAsyncHttpClient$HttpRequestThread$1;->this$1:Lcom/smartadserver/android/library/http/SASAsyncHttpClient$HttpRequestThread;

    const/4 v2, 0x1

    invoke-static {v0, v2}, Lcom/smartadserver/android/library/http/SASAsyncHttpClient$HttpRequestThread;->access$302(Lcom/smartadserver/android/library/http/SASAsyncHttpClient$HttpRequestThread;Z)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 126
    :try_start_1
    iget-object v0, p0, Lcom/smartadserver/android/library/http/SASAsyncHttpClient$HttpRequestThread$1;->this$1:Lcom/smartadserver/android/library/http/SASAsyncHttpClient$HttpRequestThread;

    invoke-static {v0}, Lcom/smartadserver/android/library/http/SASAsyncHttpClient$HttpRequestThread;->access$400(Lcom/smartadserver/android/library/http/SASAsyncHttpClient$HttpRequestThread;)Lorg/apache/http/client/methods/HttpUriRequest;

    move-result-object v0

    invoke-interface {v0}, Lorg/apache/http/client/methods/HttpUriRequest;->abort()V
    :try_end_1
    .catch Ljava/lang/UnsupportedOperationException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 130
    :goto_0
    :try_start_2
    iget-object v0, p0, Lcom/smartadserver/android/library/http/SASAsyncHttpClient$HttpRequestThread$1;->this$1:Lcom/smartadserver/android/library/http/SASAsyncHttpClient$HttpRequestThread;

    iget-object v0, v0, Lcom/smartadserver/android/library/http/SASAsyncHttpClient$HttpRequestThread;->timer:Ljava/util/Timer;

    invoke-virtual {v0}, Ljava/util/Timer;->cancel()V

    .line 131
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "The ad connection timed out after "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/smartadserver/android/library/http/SASAsyncHttpClient$HttpRequestThread$1;->this$1:Lcom/smartadserver/android/library/http/SASAsyncHttpClient$HttpRequestThread;

    iget-object v2, v2, Lcom/smartadserver/android/library/http/SASAsyncHttpClient$HttpRequestThread;->this$0:Lcom/smartadserver/android/library/http/SASAsyncHttpClient;

    invoke-static {v2}, Lcom/smartadserver/android/library/http/SASAsyncHttpClient;->access$000(Lcom/smartadserver/android/library/http/SASAsyncHttpClient;)I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "ms"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/smartadserver/android/library/util/SASUtil;->logWarning(Ljava/lang/String;)V

    .line 132
    iget-object v0, p0, Lcom/smartadserver/android/library/http/SASAsyncHttpClient$HttpRequestThread$1;->this$1:Lcom/smartadserver/android/library/http/SASAsyncHttpClient$HttpRequestThread;

    invoke-static {v0}, Lcom/smartadserver/android/library/http/SASAsyncHttpClient$HttpRequestThread;->access$500(Lcom/smartadserver/android/library/http/SASAsyncHttpClient$HttpRequestThread;)Lcom/smartadserver/android/library/http/SASAsyncHttpResponseHandler;

    move-result-object v0

    new-instance v2, Lcom/smartadserver/android/library/exception/SASAdTimeoutException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Ad was not delivered before specified timeout ("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/smartadserver/android/library/http/SASAsyncHttpClient$HttpRequestThread$1;->this$1:Lcom/smartadserver/android/library/http/SASAsyncHttpClient$HttpRequestThread;

    iget-object v4, v4, Lcom/smartadserver/android/library/http/SASAsyncHttpClient$HttpRequestThread;->this$0:Lcom/smartadserver/android/library/http/SASAsyncHttpClient;

    invoke-static {v4}, Lcom/smartadserver/android/library/http/SASAsyncHttpClient;->access$000(Lcom/smartadserver/android/library/http/SASAsyncHttpClient;)I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "ms)"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Lcom/smartadserver/android/library/exception/SASAdTimeoutException;-><init>(Ljava/lang/String;)V

    invoke-interface {v0, v2}, Lcom/smartadserver/android/library/http/SASAsyncHttpResponseHandler;->onFail(Ljava/lang/Exception;)V

    .line 134
    :cond_0
    monitor-exit v1

    .line 135
    return-void

    .line 134
    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v0

    .line 127
    :catch_0
    move-exception v0

    goto :goto_0
.end method
