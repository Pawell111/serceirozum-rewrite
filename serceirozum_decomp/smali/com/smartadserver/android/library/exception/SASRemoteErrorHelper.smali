.class public Lcom/smartadserver/android/library/exception/SASRemoteErrorHelper;
.super Ljava/lang/Object;
.source "SASRemoteErrorHelper.java"


# static fields
.field private static final BASE_URL:Ljava/lang/String; = "http://mobile.smartadserver.com"

.field private static final DOMAIN:Ljava/lang/String; = "MobileSDK"

.field private static MAX_MESSAGE_SIZE:I = 0x0

.field private static final POOL_ID:Ljava/lang/String; = "17"


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 25
    const/16 v0, 0xc8

    sput v0, Lcom/smartadserver/android/library/exception/SASRemoteErrorHelper;->MAX_MESSAGE_SIZE:I

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .prologue
    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static buildKey()Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/NoSuchAlgorithmException;
        }
    .end annotation

    .prologue
    .line 83
    const-string v1, "GMT"

    invoke-static {v1}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Calendar;->getInstance(Ljava/util/TimeZone;)Ljava/util/Calendar;

    move-result-object v0

    .line 84
    .local v0, "gmtCalendar":Ljava/util/Calendar;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "#"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/16 v2, 0xb

    invoke-virtual {v0, v2}, Ljava/util/Calendar;->get(I)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "#"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/4 v2, 0x6

    invoke-virtual {v0, v2}, Ljava/util/Calendar;->get(I)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "#sm@RT4dserv3r"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/smartadserver/android/library/util/SASUtil;->getMD5Hash(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method private static buildURL(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 9
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "userAgent"    # Ljava/lang/String;
    .param p2, "adCallURL"    # Ljava/lang/String;
    .param p3, "tag"    # Ljava/lang/String;
    .param p4, "message"    # Ljava/lang/String;

    .prologue
    .line 37
    const/4 v5, 0x0

    .line 39
    .local v5, "url":Ljava/lang/String;
    invoke-static {p2}, Lcom/smartadserver/android/library/util/SASUtil;->URLEncode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 41
    invoke-virtual {p4}, Ljava/lang/String;->length()I

    move-result v7

    sget v8, Lcom/smartadserver/android/library/exception/SASRemoteErrorHelper;->MAX_MESSAGE_SIZE:I

    if-le v7, v8, :cond_0

    .line 42
    const/4 v7, 0x0

    sget v8, Lcom/smartadserver/android/library/exception/SASRemoteErrorHelper;->MAX_MESSAGE_SIZE:I

    invoke-virtual {p4, v7, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p4

    .line 46
    :cond_0
    const-string v7, "<"

    const-string v8, "&lt;"

    invoke-virtual {p4, v7, v8}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p4

    .line 47
    const-string v7, ">"

    const-string v8, "&gt;"

    invoke-virtual {p4, v7, v8}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p4

    .line 49
    invoke-static {p4}, Lcom/smartadserver/android/library/util/SASUtil;->URLEncode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p4

    .line 50
    invoke-static {p1}, Lcom/smartadserver/android/library/util/SASUtil;->URLEncode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 52
    invoke-static {}, Lcom/smartadserver/android/library/util/SASUtil;->getLocalIpAddress()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lcom/smartadserver/android/library/util/SASUtil;->URLEncode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 53
    .local v6, "userHostAddress":Ljava/lang/String;
    const-string v0, "SDKAndroid%204.0.0"

    .line 54
    .local v0, "categorie":Ljava/lang/String;
    invoke-static {p0}, Lcom/smartadserver/android/library/util/SASUtil;->getUID(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lcom/smartadserver/android/library/util/SASUtil;->URLEncode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 55
    .local v1, "cookies":Ljava/lang/String;
    invoke-static {p3}, Lcom/smartadserver/android/library/util/SASUtil;->URLEncode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 59
    .local v4, "path":Ljava/lang/String;
    :try_start_0
    invoke-static {}, Lcom/smartadserver/android/library/exception/SASRemoteErrorHelper;->buildKey()Ljava/lang/String;

    move-result-object v3

    .line 60
    .local v3, "key":Ljava/lang/String;
    const-string v5, "http://mobile.smartadserver.com"

    .line 61
    const-string v7, "/Diffx/ErrorHandler/RemoteErrorHandler.ashx"

    invoke-virtual {v5, v7}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 62
    const-string v7, "?PoolId="

    invoke-virtual {v5, v7}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v8, "17"

    invoke-virtual {v7, v8}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 63
    const-string v7, "&ServerFront="

    invoke-virtual {v5, v7}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v8, "SDKAndroid"

    invoke-virtual {v7, v8}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 64
    const-string v7, "&UserHostAddress="

    invoke-virtual {v5, v7}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 65
    const-string v7, "&UserAgent="

    invoke-virtual {v5, v7}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 66
    const-string v7, "&Categorie="

    invoke-virtual {v5, v7}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 67
    const-string v7, "&Cookies="

    invoke-virtual {v5, v7}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 68
    const-string v7, "&RemoteURL="

    invoke-virtual {v5, v7}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7, p2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 69
    const-string v7, "&Domain="

    invoke-virtual {v5, v7}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v8, "MobileSDK"

    invoke-virtual {v7, v8}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 70
    const-string v7, "&Path="

    invoke-virtual {v5, v7}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7, v4}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 71
    const-string v7, "&URLReferrer="

    invoke-virtual {v5, v7}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {p0}, Lcom/smartadserver/android/library/util/SASUtil;->getAppName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 72
    const-string v7, "&Key="

    invoke-virtual {v5, v7}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 73
    const-string v7, "&Message="

    invoke-virtual {v5, v7}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7, p4}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    :try_end_0
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v5

    move-object v7, v5

    .line 78
    .end local v3    # "key":Ljava/lang/String;
    :goto_0
    return-object v7

    .line 74
    :catch_0
    move-exception v2

    .line 75
    .local v2, "e":Ljava/security/NoSuchAlgorithmException;
    const/4 v7, 0x0

    goto :goto_0
.end method

.method public static logRemoteError(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Exception;Ljava/lang/String;Ljava/lang/String;)V
    .locals 7
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "failingUrl"    # Ljava/lang/String;
    .param p2, "e"    # Ljava/lang/Exception;
    .param p3, "userAgent"    # Ljava/lang/String;
    .param p4, "tag"    # Ljava/lang/String;

    .prologue
    .line 88
    if-eqz p0, :cond_1

    .line 90
    :try_start_0
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v4

    .line 92
    .local v4, "message":Ljava/lang/String;
    invoke-virtual {p2}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_0

    .line 93
    const-string v5, " : "

    invoke-virtual {v4, v5}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p2}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 95
    :cond_0
    invoke-static {p0, p3, p1, p4, v4}, Lcom/smartadserver/android/library/exception/SASRemoteErrorHelper;->buildURL(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 97
    .local v3, "logUrl":Ljava/lang/String;
    if-eqz v3, :cond_1

    .line 98
    new-instance v2, Lorg/apache/http/client/methods/HttpGet;

    invoke-direct {v2, v3}, Lorg/apache/http/client/methods/HttpGet;-><init>(Ljava/lang/String;)V

    .line 99
    .local v2, "logHttpGet":Lorg/apache/http/client/methods/HttpGet;
    new-instance v0, Lcom/smartadserver/android/library/http/SASAsyncHttpClient;

    invoke-direct {v0, p3}, Lcom/smartadserver/android/library/http/SASAsyncHttpClient;-><init>(Ljava/lang/String;)V

    .line 100
    .local v0, "client":Lcom/smartadserver/android/library/http/SASAsyncHttpClient;
    new-instance v5, Lcom/smartadserver/android/library/exception/SASRemoteErrorHelper$1;

    invoke-direct {v5, p4, v3}, Lcom/smartadserver/android/library/exception/SASRemoteErrorHelper$1;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v2, v5}, Lcom/smartadserver/android/library/http/SASAsyncHttpClient;->get(Lorg/apache/http/client/methods/HttpGet;Lcom/smartadserver/android/library/http/SASAsyncHttpResponseHandler;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 114
    .end local v0    # "client":Lcom/smartadserver/android/library/http/SASAsyncHttpClient;
    .end local v2    # "logHttpGet":Lorg/apache/http/client/methods/HttpGet;
    .end local v3    # "logUrl":Ljava/lang/String;
    .end local v4    # "message":Ljava/lang/String;
    :cond_1
    :goto_0
    return-void

    .line 110
    :catch_0
    move-exception v1

    .line 111
    .local v1, "ex":Ljava/lang/Exception;
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Log RemoteError failed: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/smartadserver/android/library/util/SASUtil;->logError(Ljava/lang/String;)V

    goto :goto_0
.end method
