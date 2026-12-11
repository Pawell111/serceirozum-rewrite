.class public Lcom/smartadserver/android/library/http/SASHttpRequestManager;
.super Ljava/lang/Object;
.source "SASHttpRequestManager.java"


# static fields
.field public static final PENDING_URL_CALLS_FILENAME:Ljava/lang/String; = "pendingURLCalls.bin"

.field private static final TAG:Ljava/lang/String;

.field private static URL_CALL_RETRY_DELAY:J

.field private static sRequestManagerInstance:Lcom/smartadserver/android/library/http/SASHttpRequestManager;

.field private static final sWriteLock:Ljava/lang/Object;


# instance fields
.field private mContext:Landroid/content/Context;

.field private mHttpClient:Lorg/apache/http/client/HttpClient;

.field private mOfflineGetUrls:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector",
            "<",
            "Lorg/apache/http/client/methods/HttpGet;",
            ">;"
        }
    .end annotation
.end field

.field private mPendingUrlCalls:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mRetryCountTable:Ljava/util/Hashtable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Hashtable",
            "<",
            "Lorg/apache/http/client/methods/HttpGet;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private mUrlCallAttemptCount:I

.field private mUrlCallTimerTask:Ljava/util/TimerTask;

.field private mUrlCallTriggerTimer:Ljava/util/Timer;

.field private mUserAgent:Ljava/lang/String;

.field private networkStateReceiver:Landroid/content/BroadcastReceiver;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .prologue
    .line 33
    const-class v0, Lcom/smartadserver/android/library/http/SASHttpRequestManager;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/smartadserver/android/library/http/SASHttpRequestManager;->TAG:Ljava/lang/String;

    .line 37
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/smartadserver/android/library/http/SASHttpRequestManager;->sWriteLock:Ljava/lang/Object;

    .line 52
    const-wide/16 v0, 0x1388

    sput-wide v0, Lcom/smartadserver/android/library/http/SASHttpRequestManager;->URL_CALL_RETRY_DELAY:J

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 10
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    .line 77
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 49
    const/4 v6, 0x3

    iput v6, p0, Lcom/smartadserver/android/library/http/SASHttpRequestManager;->mUrlCallAttemptCount:I

    .line 80
    new-instance v6, Ljava/util/Vector;

    invoke-direct {v6}, Ljava/util/Vector;-><init>()V

    iput-object v6, p0, Lcom/smartadserver/android/library/http/SASHttpRequestManager;->mOfflineGetUrls:Ljava/util/Vector;

    .line 81
    new-instance v6, Ljava/util/Vector;

    invoke-direct {v6}, Ljava/util/Vector;-><init>()V

    iput-object v6, p0, Lcom/smartadserver/android/library/http/SASHttpRequestManager;->mPendingUrlCalls:Ljava/util/Vector;

    .line 83
    new-instance v6, Ljava/util/Hashtable;

    invoke-direct {v6}, Ljava/util/Hashtable;-><init>()V

    iput-object v6, p0, Lcom/smartadserver/android/library/http/SASHttpRequestManager;->mRetryCountTable:Ljava/util/Hashtable;

    .line 84
    invoke-static {p1}, Lcom/smartadserver/android/library/util/SASUtil;->getUserAgent(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, p0, Lcom/smartadserver/android/library/http/SASHttpRequestManager;->mUserAgent:Ljava/lang/String;

    .line 85
    invoke-virtual {p0, p1}, Lcom/smartadserver/android/library/http/SASHttpRequestManager;->attachToContext(Landroid/content/Context;)V

    .line 88
    const/4 v4, 0x0

    .line 89
    .local v4, "restoredUrls":Ljava/util/Vector;, "Ljava/util/Vector<Ljava/lang/String;>;"
    sget-object v7, Lcom/smartadserver/android/library/http/SASHttpRequestManager;->sWriteLock:Ljava/lang/Object;

    monitor-enter v7

    .line 91
    :try_start_0
    iget-object v6, p0, Lcom/smartadserver/android/library/http/SASHttpRequestManager;->mContext:Landroid/content/Context;

    const-string v8, "SmartAdServerCache"

    const-string v9, "pendingURLCalls.bin"

    invoke-static {v6, v8, v9}, Lcom/smartadserver/android/library/util/SASFileUtil;->readObjectFromCache(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    move-object v0, v6

    check-cast v0, Ljava/util/Vector;

    move-object v4, v0

    .line 93
    iget-object v6, p0, Lcom/smartadserver/android/library/http/SASHttpRequestManager;->mContext:Landroid/content/Context;

    const-string v8, "SmartAdServerCache"

    const/4 v9, 0x0

    invoke-virtual {v6, v8, v9}, Landroid/content/Context;->getDir(Ljava/lang/String;I)Ljava/io/File;

    move-result-object v1

    .line 94
    .local v1, "baseCacheFolder":Ljava/io/File;
    new-instance v3, Ljava/io/File;

    const-string v6, "pendingURLCalls.bin"

    invoke-direct {v3, v1, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 95
    .local v3, "pendingCallsFile":Ljava/io/File;
    invoke-static {v3}, Lcom/smartadserver/android/library/util/SASFileUtil;->deleteRecursive(Ljava/io/File;)V

    .line 96
    monitor-exit v7
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 99
    if-eqz v4, :cond_0

    .line 100
    invoke-virtual {v4}, Ljava/util/Vector;->iterator()Ljava/util/Iterator;

    move-result-object v2

    .local v2, "iterator":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/lang/String;>;"
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_0

    .line 101
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 102
    .local v5, "url":Ljava/lang/String;
    const/4 v6, 0x1

    invoke-virtual {p0, v5, v6}, Lcom/smartadserver/android/library/http/SASHttpRequestManager;->callUrl(Ljava/lang/String;Z)V

    goto :goto_0

    .line 96
    .end local v1    # "baseCacheFolder":Ljava/io/File;
    .end local v2    # "iterator":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/lang/String;>;"
    .end local v3    # "pendingCallsFile":Ljava/io/File;
    .end local v5    # "url":Ljava/lang/String;
    :catchall_0
    move-exception v6

    :try_start_1
    monitor-exit v7
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v6

    .line 105
    .restart local v1    # "baseCacheFolder":Ljava/io/File;
    .restart local v3    # "pendingCallsFile":Ljava/io/File;
    :cond_0
    return-void
.end method

.method static synthetic access$000(Lcom/smartadserver/android/library/http/SASHttpRequestManager;)V
    .locals 0
    .param p0, "x0"    # Lcom/smartadserver/android/library/http/SASHttpRequestManager;

    .prologue
    .line 31
    invoke-direct {p0}, Lcom/smartadserver/android/library/http/SASHttpRequestManager;->processStoredRequests()V

    return-void
.end method

.method static synthetic access$100(Lcom/smartadserver/android/library/http/SASHttpRequestManager;)Ljava/util/Hashtable;
    .locals 1
    .param p0, "x0"    # Lcom/smartadserver/android/library/http/SASHttpRequestManager;

    .prologue
    .line 31
    iget-object v0, p0, Lcom/smartadserver/android/library/http/SASHttpRequestManager;->mRetryCountTable:Ljava/util/Hashtable;

    return-object v0
.end method

.method static synthetic access$200(Lcom/smartadserver/android/library/http/SASHttpRequestManager;Lorg/apache/http/client/methods/HttpGet;)V
    .locals 0
    .param p0, "x0"    # Lcom/smartadserver/android/library/http/SASHttpRequestManager;
    .param p1, "x1"    # Lorg/apache/http/client/methods/HttpGet;

    .prologue
    .line 31
    invoke-direct {p0, p1}, Lcom/smartadserver/android/library/http/SASHttpRequestManager;->pushUrl(Lorg/apache/http/client/methods/HttpGet;)V

    return-void
.end method

.method private callUrlImpl(Lorg/apache/http/client/methods/HttpGet;Z)V
    .locals 2
    .param p1, "httpGet"    # Lorg/apache/http/client/methods/HttpGet;
    .param p2, "cacheIfOffline"    # Z

    .prologue
    .line 220
    new-instance v0, Lcom/smartadserver/android/library/http/SASAsyncHttpClient;

    iget-object v1, p0, Lcom/smartadserver/android/library/http/SASHttpRequestManager;->mUserAgent:Ljava/lang/String;

    invoke-direct {v0, v1}, Lcom/smartadserver/android/library/http/SASAsyncHttpClient;-><init>(Ljava/lang/String;)V

    .line 222
    .local v0, "client":Lcom/smartadserver/android/library/http/SASAsyncHttpClient;
    iget-object v1, p0, Lcom/smartadserver/android/library/http/SASHttpRequestManager;->mHttpClient:Lorg/apache/http/client/HttpClient;

    if-eqz v1, :cond_0

    .line 223
    iget-object v1, p0, Lcom/smartadserver/android/library/http/SASHttpRequestManager;->mHttpClient:Lorg/apache/http/client/HttpClient;

    invoke-virtual {v0, v1}, Lcom/smartadserver/android/library/http/SASAsyncHttpClient;->setHttpClient(Lorg/apache/http/client/HttpClient;)V

    .line 226
    :cond_0
    new-instance v1, Lcom/smartadserver/android/library/http/SASHttpRequestManager$2;

    invoke-direct {v1, p0, p1, p2}, Lcom/smartadserver/android/library/http/SASHttpRequestManager$2;-><init>(Lcom/smartadserver/android/library/http/SASHttpRequestManager;Lorg/apache/http/client/methods/HttpGet;Z)V

    invoke-virtual {v0, p1, v1}, Lcom/smartadserver/android/library/http/SASAsyncHttpClient;->get(Lorg/apache/http/client/methods/HttpGet;Lcom/smartadserver/android/library/http/SASAsyncHttpResponseHandler;)V

    .line 261
    return-void
.end method

.method public static declared-synchronized getInstance(Landroid/content/Context;)Lcom/smartadserver/android/library/http/SASHttpRequestManager;
    .locals 2
    .param p0, "context"    # Landroid/content/Context;

    .prologue
    .line 57
    const-class v1, Lcom/smartadserver/android/library/http/SASHttpRequestManager;

    monitor-enter v1

    if-eqz p0, :cond_0

    .line 58
    :try_start_0
    sget-object v0, Lcom/smartadserver/android/library/http/SASHttpRequestManager;->sRequestManagerInstance:Lcom/smartadserver/android/library/http/SASHttpRequestManager;

    if-nez v0, :cond_1

    .line 59
    new-instance v0, Lcom/smartadserver/android/library/http/SASHttpRequestManager;

    invoke-direct {v0, p0}, Lcom/smartadserver/android/library/http/SASHttpRequestManager;-><init>(Landroid/content/Context;)V

    sput-object v0, Lcom/smartadserver/android/library/http/SASHttpRequestManager;->sRequestManagerInstance:Lcom/smartadserver/android/library/http/SASHttpRequestManager;

    .line 64
    :cond_0
    :goto_0
    sget-object v0, Lcom/smartadserver/android/library/http/SASHttpRequestManager;->sRequestManagerInstance:Lcom/smartadserver/android/library/http/SASHttpRequestManager;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v1

    return-object v0

    .line 60
    :cond_1
    :try_start_1
    sget-object v0, Lcom/smartadserver/android/library/http/SASHttpRequestManager;->sRequestManagerInstance:Lcom/smartadserver/android/library/http/SASHttpRequestManager;

    iget-object v0, v0, Lcom/smartadserver/android/library/http/SASHttpRequestManager;->mContext:Landroid/content/Context;

    if-nez v0, :cond_0

    .line 61
    sget-object v0, Lcom/smartadserver/android/library/http/SASHttpRequestManager;->sRequestManagerInstance:Lcom/smartadserver/android/library/http/SASHttpRequestManager;

    invoke-virtual {v0, p0}, Lcom/smartadserver/android/library/http/SASHttpRequestManager;->attachToContext(Landroid/content/Context;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 57
    :catchall_0
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method private popUrl()Lorg/apache/http/client/methods/HttpGet;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IndexOutOfBoundsException;
        }
    .end annotation

    .prologue
    .line 174
    const/4 v1, 0x0

    .line 175
    .local v1, "urlGet":Lorg/apache/http/client/methods/HttpGet;
    sget-object v3, Lcom/smartadserver/android/library/http/SASHttpRequestManager;->sWriteLock:Ljava/lang/Object;

    monitor-enter v3

    .line 176
    :try_start_0
    iget-object v2, p0, Lcom/smartadserver/android/library/http/SASHttpRequestManager;->mOfflineGetUrls:Ljava/util/Vector;

    const/4 v4, 0x0

    invoke-virtual {v2, v4}, Ljava/util/Vector;->remove(I)Ljava/lang/Object;

    move-result-object v2

    move-object v0, v2

    check-cast v0, Lorg/apache/http/client/methods/HttpGet;

    move-object v1, v0

    .line 177
    iget-object v2, p0, Lcom/smartadserver/android/library/http/SASHttpRequestManager;->mPendingUrlCalls:Ljava/util/Vector;

    const/4 v4, 0x0

    invoke-virtual {v2, v4}, Ljava/util/Vector;->remove(I)Ljava/lang/Object;

    .line 178
    iget-object v2, p0, Lcom/smartadserver/android/library/http/SASHttpRequestManager;->mContext:Landroid/content/Context;

    iget-object v4, p0, Lcom/smartadserver/android/library/http/SASHttpRequestManager;->mPendingUrlCalls:Ljava/util/Vector;

    const-string v5, "SmartAdServerCache"

    const-string v6, "pendingURLCalls.bin"

    invoke-static {v2, v4, v5, v6}, Lcom/smartadserver/android/library/util/SASFileUtil;->writeObjectToCache(Landroid/content/Context;Ljava/io/Serializable;Ljava/lang/String;Ljava/lang/String;)Z

    .line 179
    monitor-exit v3

    .line 180
    return-object v1

    .line 179
    :catchall_0
    move-exception v2

    monitor-exit v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v2
.end method

.method private declared-synchronized processStoredRequests()V
    .locals 2

    .prologue
    .line 150
    monitor-enter p0

    :try_start_0
    iget-object v1, p0, Lcom/smartadserver/android/library/http/SASHttpRequestManager;->mContext:Landroid/content/Context;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v1, :cond_1

    .line 163
    :cond_0
    :goto_0
    monitor-exit p0

    return-void

    .line 156
    :cond_1
    :goto_1
    :try_start_1
    iget-object v1, p0, Lcom/smartadserver/android/library/http/SASHttpRequestManager;->mContext:Landroid/content/Context;

    invoke-static {v1}, Lcom/smartadserver/android/library/util/SASUtil;->isConnected(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 157
    invoke-direct {p0}, Lcom/smartadserver/android/library/http/SASHttpRequestManager;->popUrl()Lorg/apache/http/client/methods/HttpGet;

    move-result-object v0

    .line 158
    .local v0, "url":Lorg/apache/http/client/methods/HttpGet;
    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Lcom/smartadserver/android/library/http/SASHttpRequestManager;->callUrlImpl(Lorg/apache/http/client/methods/HttpGet;Z)V
    :try_end_1
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    .line 160
    .end local v0    # "url":Lorg/apache/http/client/methods/HttpGet;
    :catch_0
    move-exception v1

    goto :goto_0

    .line 150
    :catchall_0
    move-exception v1

    monitor-exit p0

    throw v1
.end method

.method private pushUrl(Lorg/apache/http/client/methods/HttpGet;)V
    .locals 5
    .param p1, "httpGet"    # Lorg/apache/http/client/methods/HttpGet;

    .prologue
    .line 166
    sget-object v1, Lcom/smartadserver/android/library/http/SASHttpRequestManager;->sWriteLock:Ljava/lang/Object;

    monitor-enter v1

    .line 167
    :try_start_0
    iget-object v0, p0, Lcom/smartadserver/android/library/http/SASHttpRequestManager;->mOfflineGetUrls:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    .line 168
    iget-object v0, p0, Lcom/smartadserver/android/library/http/SASHttpRequestManager;->mPendingUrlCalls:Ljava/util/Vector;

    invoke-virtual {p1}, Lorg/apache/http/client/methods/HttpGet;->getURI()Ljava/net/URI;

    move-result-object v2

    invoke-virtual {v2}, Ljava/net/URI;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    .line 169
    iget-object v0, p0, Lcom/smartadserver/android/library/http/SASHttpRequestManager;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/smartadserver/android/library/http/SASHttpRequestManager;->mPendingUrlCalls:Ljava/util/Vector;

    const-string v3, "SmartAdServerCache"

    const-string v4, "pendingURLCalls.bin"

    invoke-static {v0, v2, v3, v4}, Lcom/smartadserver/android/library/util/SASFileUtil;->writeObjectToCache(Landroid/content/Context;Ljava/io/Serializable;Ljava/lang/String;Ljava/lang/String;)Z

    .line 170
    monitor-exit v1

    .line 171
    return-void

    .line 170
    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method


# virtual methods
.method public declared-synchronized attachToContext(Landroid/content/Context;)V
    .locals 4
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    .line 110
    monitor-enter p0

    :try_start_0
    iget-object v1, p0, Lcom/smartadserver/android/library/http/SASHttpRequestManager;->mContext:Landroid/content/Context;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-ne p1, v1, :cond_1

    .line 146
    :cond_0
    :goto_0
    monitor-exit p0

    return-void

    .line 113
    :cond_1
    :try_start_1
    iget-object v1, p0, Lcom/smartadserver/android/library/http/SASHttpRequestManager;->mContext:Landroid/content/Context;

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/smartadserver/android/library/http/SASHttpRequestManager;->networkStateReceiver:Landroid/content/BroadcastReceiver;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v1, :cond_2

    .line 116
    :try_start_2
    iget-object v1, p0, Lcom/smartadserver/android/library/http/SASHttpRequestManager;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/smartadserver/android/library/http/SASHttpRequestManager;->networkStateReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v1, v2}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 117
    const-string v1, "SASHttpRequestManager"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "UN-REGISTER for context "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/smartadserver/android/library/http/SASHttpRequestManager;->mContext:Landroid/content/Context;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/smartadserver/android/library/util/SASUtil;->logDebug(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2
    .catch Ljava/lang/IllegalArgumentException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 122
    :cond_2
    :goto_1
    :try_start_3
    iput-object p1, p0, Lcom/smartadserver/android/library/http/SASHttpRequestManager;->mContext:Landroid/content/Context;

    .line 125
    iget-object v1, p0, Lcom/smartadserver/android/library/http/SASHttpRequestManager;->networkStateReceiver:Landroid/content/BroadcastReceiver;

    if-nez v1, :cond_3

    .line 126
    new-instance v1, Lcom/smartadserver/android/library/http/SASHttpRequestManager$1;

    invoke-direct {v1, p0}, Lcom/smartadserver/android/library/http/SASHttpRequestManager$1;-><init>(Lcom/smartadserver/android/library/http/SASHttpRequestManager;)V

    iput-object v1, p0, Lcom/smartadserver/android/library/http/SASHttpRequestManager;->networkStateReceiver:Landroid/content/BroadcastReceiver;

    .line 135
    :cond_3
    iget-object v1, p0, Lcom/smartadserver/android/library/http/SASHttpRequestManager;->mContext:Landroid/content/Context;

    if-eqz v1, :cond_4

    .line 136
    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "android.net.conn.CONNECTIVITY_CHANGE"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 137
    .local v0, "filter":Landroid/content/IntentFilter;
    iget-object v1, p0, Lcom/smartadserver/android/library/http/SASHttpRequestManager;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/smartadserver/android/library/http/SASHttpRequestManager;->networkStateReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 138
    const-string v1, "SASHttpRequestManager"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "attach to context "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/smartadserver/android/library/http/SASHttpRequestManager;->mContext:Landroid/content/Context;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/smartadserver/android/library/util/SASUtil;->logDebug(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_0

    .line 110
    .end local v0    # "filter":Landroid/content/IntentFilter;
    :catchall_0
    move-exception v1

    monitor-exit p0

    throw v1

    .line 141
    :cond_4
    :try_start_4
    iget-object v1, p0, Lcom/smartadserver/android/library/http/SASHttpRequestManager;->mUrlCallTriggerTimer:Ljava/util/Timer;

    if-eqz v1, :cond_0

    .line 142
    iget-object v1, p0, Lcom/smartadserver/android/library/http/SASHttpRequestManager;->mUrlCallTriggerTimer:Ljava/util/Timer;

    invoke-virtual {v1}, Ljava/util/Timer;->cancel()V

    .line 143
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/smartadserver/android/library/http/SASHttpRequestManager;->mUrlCallTriggerTimer:Ljava/util/Timer;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    goto :goto_0

    .line 118
    :catch_0
    move-exception v1

    goto :goto_1
.end method

.method public declared-synchronized callUrl(Ljava/lang/String;Z)V
    .locals 6
    .param p1, "url"    # Ljava/lang/String;
    .param p2, "cacheIfOffline"    # Z

    .prologue
    .line 190
    monitor-enter p0

    :try_start_0
    iget-object v3, p0, Lcom/smartadserver/android/library/http/SASHttpRequestManager;->mContext:Landroid/content/Context;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v3, :cond_1

    .line 215
    :cond_0
    :goto_0
    monitor-exit p0

    return-void

    .line 195
    :cond_1
    const/4 v1, 0x0

    .line 197
    .local v1, "httpGet":Lorg/apache/http/client/methods/HttpGet;
    :try_start_1
    new-instance v2, Lorg/apache/http/client/methods/HttpGet;

    invoke-direct {v2, p1}, Lorg/apache/http/client/methods/HttpGet;-><init>(Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .end local v1    # "httpGet":Lorg/apache/http/client/methods/HttpGet;
    .local v2, "httpGet":Lorg/apache/http/client/methods/HttpGet;
    move-object v1, v2

    .line 203
    .end local v2    # "httpGet":Lorg/apache/http/client/methods/HttpGet;
    .restart local v1    # "httpGet":Lorg/apache/http/client/methods/HttpGet;
    :goto_1
    if-eqz v1, :cond_0

    .line 205
    if-eqz p2, :cond_2

    .line 206
    :try_start_2
    iget-object v3, p0, Lcom/smartadserver/android/library/http/SASHttpRequestManager;->mRetryCountTable:Ljava/util/Hashtable;

    iget v4, p0, Lcom/smartadserver/android/library/http/SASHttpRequestManager;->mUrlCallAttemptCount:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v1, v4}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 209
    :cond_2
    iget-object v3, p0, Lcom/smartadserver/android/library/http/SASHttpRequestManager;->mContext:Landroid/content/Context;

    invoke-static {v3}, Lcom/smartadserver/android/library/util/SASUtil;->isConnected(Landroid/content/Context;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 210
    invoke-direct {p0, v1, p2}, Lcom/smartadserver/android/library/http/SASHttpRequestManager;->callUrlImpl(Lorg/apache/http/client/methods/HttpGet;Z)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    .line 190
    .end local v1    # "httpGet":Lorg/apache/http/client/methods/HttpGet;
    :catchall_0
    move-exception v3

    monitor-exit p0

    throw v3

    .line 198
    .restart local v1    # "httpGet":Lorg/apache/http/client/methods/HttpGet;
    :catch_0
    move-exception v0

    .line 200
    .local v0, "e":Ljava/lang/Exception;
    :try_start_3
    iget-object v3, p0, Lcom/smartadserver/android/library/http/SASHttpRequestManager;->mContext:Landroid/content/Context;

    iget-object v4, p0, Lcom/smartadserver/android/library/http/SASHttpRequestManager;->mUserAgent:Ljava/lang/String;

    sget-object v5, Lcom/smartadserver/android/library/http/SASHttpRequestManager;->TAG:Ljava/lang/String;

    invoke-static {v3, p1, v0, v4, v5}, Lcom/smartadserver/android/library/exception/SASRemoteErrorHelper;->logRemoteError(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Exception;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 211
    .end local v0    # "e":Ljava/lang/Exception;
    :cond_3
    if-eqz p2, :cond_0

    .line 212
    invoke-direct {p0, v1}, Lcom/smartadserver/android/library/http/SASHttpRequestManager;->pushUrl(Lorg/apache/http/client/methods/HttpGet;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_0
.end method

.method public getUrlCallAttemptCount()I
    .locals 1

    .prologue
    .line 68
    iget v0, p0, Lcom/smartadserver/android/library/http/SASHttpRequestManager;->mUrlCallAttemptCount:I

    return v0
.end method

.method protected scheduleUrlCall()V
    .locals 4

    .prologue
    .line 267
    iget-object v0, p0, Lcom/smartadserver/android/library/http/SASHttpRequestManager;->mUrlCallTriggerTimer:Ljava/util/Timer;

    if-nez v0, :cond_0

    .line 268
    new-instance v0, Ljava/util/Timer;

    const-string v1, "DelayedURLCallTimer"

    invoke-direct {v0, v1}, Ljava/util/Timer;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/smartadserver/android/library/http/SASHttpRequestManager;->mUrlCallTriggerTimer:Ljava/util/Timer;

    .line 270
    :cond_0
    iget-object v0, p0, Lcom/smartadserver/android/library/http/SASHttpRequestManager;->mUrlCallTimerTask:Ljava/util/TimerTask;

    if-eqz v0, :cond_1

    .line 271
    iget-object v0, p0, Lcom/smartadserver/android/library/http/SASHttpRequestManager;->mUrlCallTimerTask:Ljava/util/TimerTask;

    invoke-virtual {v0}, Ljava/util/TimerTask;->cancel()Z

    .line 274
    :cond_1
    new-instance v0, Lcom/smartadserver/android/library/http/SASHttpRequestManager$3;

    invoke-direct {v0, p0}, Lcom/smartadserver/android/library/http/SASHttpRequestManager$3;-><init>(Lcom/smartadserver/android/library/http/SASHttpRequestManager;)V

    iput-object v0, p0, Lcom/smartadserver/android/library/http/SASHttpRequestManager;->mUrlCallTimerTask:Ljava/util/TimerTask;

    .line 279
    iget-object v0, p0, Lcom/smartadserver/android/library/http/SASHttpRequestManager;->mUrlCallTriggerTimer:Ljava/util/Timer;

    iget-object v1, p0, Lcom/smartadserver/android/library/http/SASHttpRequestManager;->mUrlCallTimerTask:Ljava/util/TimerTask;

    sget-wide v2, Lcom/smartadserver/android/library/http/SASHttpRequestManager;->URL_CALL_RETRY_DELAY:J

    invoke-virtual {v0, v1, v2, v3}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;J)V

    .line 280
    return-void
.end method

.method public setHttpClient(Lorg/apache/http/client/HttpClient;)V
    .locals 0
    .param p1, "httpClient"    # Lorg/apache/http/client/HttpClient;

    .prologue
    .line 185
    iput-object p1, p0, Lcom/smartadserver/android/library/http/SASHttpRequestManager;->mHttpClient:Lorg/apache/http/client/HttpClient;

    .line 186
    return-void
.end method

.method public setUrlCallAttemptCount(I)V
    .locals 0
    .param p1, "urlCallAttemptCount"    # I

    .prologue
    .line 72
    iput p1, p0, Lcom/smartadserver/android/library/http/SASHttpRequestManager;->mUrlCallAttemptCount:I

    .line 73
    return-void
.end method
