.class Lcom/smartadserver/android/library/http/SASHttpRequestManager$2;
.super Ljava/lang/Object;
.source "SASHttpRequestManager.java"

# interfaces
.implements Lcom/smartadserver/android/library/http/SASAsyncHttpResponseHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/smartadserver/android/library/http/SASHttpRequestManager;->callUrlImpl(Lorg/apache/http/client/methods/HttpGet;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/smartadserver/android/library/http/SASHttpRequestManager;

.field final synthetic val$cacheIfOffline:Z

.field final synthetic val$httpGet:Lorg/apache/http/client/methods/HttpGet;


# direct methods
.method constructor <init>(Lcom/smartadserver/android/library/http/SASHttpRequestManager;Lorg/apache/http/client/methods/HttpGet;Z)V
    .locals 0

    .prologue
    .line 226
    iput-object p1, p0, Lcom/smartadserver/android/library/http/SASHttpRequestManager$2;->this$0:Lcom/smartadserver/android/library/http/SASHttpRequestManager;

    iput-object p2, p0, Lcom/smartadserver/android/library/http/SASHttpRequestManager$2;->val$httpGet:Lorg/apache/http/client/methods/HttpGet;

    iput-boolean p3, p0, Lcom/smartadserver/android/library/http/SASHttpRequestManager$2;->val$cacheIfOffline:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFail(Ljava/lang/Exception;)V
    .locals 5
    .param p1, "e"    # Ljava/lang/Exception;

    .prologue
    .line 236
    instance-of v2, p1, Ljava/net/UnknownHostException;

    if-nez v2, :cond_0

    instance-of v2, p1, Ljava/io/InterruptedIOException;

    if-eqz v2, :cond_2

    :cond_0
    const/4 v0, 0x1

    .line 239
    .local v0, "justifyRetry":Z
    :goto_0
    if-eqz v0, :cond_1

    .line 240
    iget-boolean v2, p0, Lcom/smartadserver/android/library/http/SASHttpRequestManager$2;->val$cacheIfOffline:Z

    if-eqz v2, :cond_1

    .line 241
    const-string v2, "SASHttpRequestManager"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "retry to call url:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/smartadserver/android/library/http/SASHttpRequestManager$2;->val$httpGet:Lorg/apache/http/client/methods/HttpGet;

    invoke-virtual {v4}, Lorg/apache/http/client/methods/HttpGet;->getURI()Ljava/net/URI;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/smartadserver/android/library/util/SASUtil;->logDebug(Ljava/lang/String;Ljava/lang/String;)V

    .line 242
    iget-object v2, p0, Lcom/smartadserver/android/library/http/SASHttpRequestManager$2;->this$0:Lcom/smartadserver/android/library/http/SASHttpRequestManager;

    invoke-static {v2}, Lcom/smartadserver/android/library/http/SASHttpRequestManager;->access$100(Lcom/smartadserver/android/library/http/SASHttpRequestManager;)Ljava/util/Hashtable;

    move-result-object v2

    iget-object v3, p0, Lcom/smartadserver/android/library/http/SASHttpRequestManager$2;->val$httpGet:Lorg/apache/http/client/methods/HttpGet;

    invoke-virtual {v2, v3}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    .line 243
    .local v1, "retries":Ljava/lang/Integer;
    if-eqz v1, :cond_1

    .line 244
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-lez v2, :cond_3

    .line 246
    iget-object v2, p0, Lcom/smartadserver/android/library/http/SASHttpRequestManager$2;->this$0:Lcom/smartadserver/android/library/http/SASHttpRequestManager;

    iget-object v3, p0, Lcom/smartadserver/android/library/http/SASHttpRequestManager$2;->val$httpGet:Lorg/apache/http/client/methods/HttpGet;

    invoke-static {v2, v3}, Lcom/smartadserver/android/library/http/SASHttpRequestManager;->access$200(Lcom/smartadserver/android/library/http/SASHttpRequestManager;Lorg/apache/http/client/methods/HttpGet;)V

    .line 247
    iget-object v2, p0, Lcom/smartadserver/android/library/http/SASHttpRequestManager$2;->this$0:Lcom/smartadserver/android/library/http/SASHttpRequestManager;

    invoke-static {v2}, Lcom/smartadserver/android/library/http/SASHttpRequestManager;->access$100(Lcom/smartadserver/android/library/http/SASHttpRequestManager;)Ljava/util/Hashtable;

    move-result-object v2

    iget-object v3, p0, Lcom/smartadserver/android/library/http/SASHttpRequestManager$2;->val$httpGet:Lorg/apache/http/client/methods/HttpGet;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v4

    add-int/lit8 v4, v4, -0x1

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 249
    iget-object v2, p0, Lcom/smartadserver/android/library/http/SASHttpRequestManager$2;->this$0:Lcom/smartadserver/android/library/http/SASHttpRequestManager;

    invoke-virtual {v2}, Lcom/smartadserver/android/library/http/SASHttpRequestManager;->scheduleUrlCall()V

    .line 258
    .end local v1    # "retries":Ljava/lang/Integer;
    :cond_1
    :goto_1
    return-void

    .line 236
    .end local v0    # "justifyRetry":Z
    :cond_2
    const/4 v0, 0x0

    goto :goto_0

    .line 252
    .restart local v0    # "justifyRetry":Z
    .restart local v1    # "retries":Ljava/lang/Integer;
    :cond_3
    const-string v2, "SASHttpRequestManager"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Failed to call URL (retries limit reached): "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/smartadserver/android/library/http/SASHttpRequestManager$2;->val$httpGet:Lorg/apache/http/client/methods/HttpGet;

    invoke-virtual {v4}, Lorg/apache/http/client/methods/HttpGet;->getURI()Ljava/net/URI;

    move-result-object v4

    invoke-virtual {v4}, Ljava/net/URI;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/smartadserver/android/library/util/SASUtil;->logDebug(Ljava/lang/String;Ljava/lang/String;)V

    .line 253
    iget-object v2, p0, Lcom/smartadserver/android/library/http/SASHttpRequestManager$2;->this$0:Lcom/smartadserver/android/library/http/SASHttpRequestManager;

    invoke-static {v2}, Lcom/smartadserver/android/library/http/SASHttpRequestManager;->access$100(Lcom/smartadserver/android/library/http/SASHttpRequestManager;)Ljava/util/Hashtable;

    move-result-object v2

    iget-object v3, p0, Lcom/smartadserver/android/library/http/SASHttpRequestManager$2;->val$httpGet:Lorg/apache/http/client/methods/HttpGet;

    invoke-virtual {v2, v3}, Ljava/util/Hashtable;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1
.end method

.method public onSuccess(Ljava/lang/String;)V
    .locals 3
    .param p1, "response"    # Ljava/lang/String;

    .prologue
    .line 228
    const-string v0, "SASHttpRequestManager"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Successfully called URL: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/smartadserver/android/library/http/SASHttpRequestManager$2;->val$httpGet:Lorg/apache/http/client/methods/HttpGet;

    invoke-virtual {v2}, Lorg/apache/http/client/methods/HttpGet;->getURI()Ljava/net/URI;

    move-result-object v2

    invoke-virtual {v2}, Ljava/net/URI;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/smartadserver/android/library/util/SASUtil;->logDebug(Ljava/lang/String;Ljava/lang/String;)V

    .line 230
    iget-object v0, p0, Lcom/smartadserver/android/library/http/SASHttpRequestManager$2;->this$0:Lcom/smartadserver/android/library/http/SASHttpRequestManager;

    invoke-static {v0}, Lcom/smartadserver/android/library/http/SASHttpRequestManager;->access$100(Lcom/smartadserver/android/library/http/SASHttpRequestManager;)Ljava/util/Hashtable;

    move-result-object v0

    iget-object v1, p0, Lcom/smartadserver/android/library/http/SASHttpRequestManager$2;->val$httpGet:Lorg/apache/http/client/methods/HttpGet;

    invoke-virtual {v0, v1}, Ljava/util/Hashtable;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 231
    return-void
.end method
