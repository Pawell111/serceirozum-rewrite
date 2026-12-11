.class public Lengine/net/NetRequest;
.super Ljava/lang/Object;
.source "NetRequest.java"


# static fields
.field public static final BASE_URL:Ljava/lang/String; = "http://api.serceirozum.atomclick.co"

.field public static final BASE_URL_IMAGE:Ljava/lang/String; = "http://pchelka.eq6.pl/img/photos/"

.field public static final CONNECTION_KEY_FILE:I = 0x2

.field public static final CONNECTION_KEY_IMAGE:I = 0x1

.field public static final CONNECTION_KEY_JSON:I = 0x0

.field public static final ERR:Ljava/lang/String; = "ERROR"

.field public static final GET:Ljava/lang/String; = "GET"

.field public static final IMAGE_BIG:I = 0x1

.field public static final IMAGE_SMALL:I = 0x0

.field public static final INSTALLATIONS_REGISTER_SUFIX:Ljava/lang/String; = "http://api.serceirozum.atomclick.co/installations/register_installation"

.field public static final KEY_JSON_CODE:Ljava/lang/String; = "code"

.field public static final KEY_JSON_DESCRIPTION:Ljava/lang/String; = "description"

.field public static final KEY_JSON_STATUS:Ljava/lang/String; = "status"

.field public static final LEVELS_ALL_SUFIX:Ljava/lang/String; = "http://api.serceirozum.atomclick.co/levels/all"

.field public static final OK:Ljava/lang/String; = "OK"

.field public static final POST:Ljava/lang/String; = "POST"

.field protected static final PROXY:Ljava/lang/String; = "123.123.123.123"

.field protected static final PROXY_HOST:Lorg/apache/http/HttpHost;

.field public static final RESULTS_SUFIX:Ljava/lang/String; = "http://api.serceirozum.atomclick.co/results/get_results"

.field public static final SAVE_RESULT_SUFIX:Ljava/lang/String; = "http://api.serceirozum.atomclick.co/results/save_result"

.field public static final SET_LOGIN_SUFIX:Ljava/lang/String; = "http://api.serceirozum.atomclick.co/users/set_nickname"

.field public static final SMS_SUFIX:Ljava/lang/String; = "http://api.serceirozum.atomclick.co/smscodes/check_code"


# instance fields
.field protected connection:Ljava/net/HttpURLConnection;

.field protected httpParameters:Lorg/apache/http/params/HttpParams;

.field protected httpclient:Lorg/apache/http/impl/client/DefaultHttpClient;

.field protected listener:Lengine/net/NetworkEventInterface;

.field protected sessionKey:Ljava/lang/String;

.field protected url:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .prologue
    .line 15
    new-instance v0, Lorg/apache/http/HttpHost;

    const-string v1, "123.123.123.123"

    const/16 v2, 0x1f90

    invoke-direct {v0, v1, v2}, Lorg/apache/http/HttpHost;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lengine/net/NetRequest;->PROXY_HOST:Lorg/apache/http/HttpHost;

    .line 52
    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .prologue
    .line 58
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    new-instance v0, Lorg/apache/http/params/BasicHttpParams;

    invoke-direct {v0}, Lorg/apache/http/params/BasicHttpParams;-><init>()V

    iput-object v0, p0, Lengine/net/NetRequest;->httpParameters:Lorg/apache/http/params/HttpParams;

    .line 17
    new-instance v0, Lorg/apache/http/impl/client/DefaultHttpClient;

    invoke-direct {v0}, Lorg/apache/http/impl/client/DefaultHttpClient;-><init>()V

    iput-object v0, p0, Lengine/net/NetRequest;->httpclient:Lorg/apache/http/impl/client/DefaultHttpClient;

    .line 61
    return-void
.end method


# virtual methods
.method public getListener()Lengine/net/NetworkEventInterface;
    .locals 1

    .prologue
    .line 68
    iget-object v0, p0, Lengine/net/NetRequest;->listener:Lengine/net/NetworkEventInterface;

    return-object v0
.end method

.method public getSessionKey()Ljava/lang/String;
    .locals 1

    .prologue
    .line 76
    iget-object v0, p0, Lengine/net/NetRequest;->sessionKey:Ljava/lang/String;

    return-object v0
.end method

.method public perform()Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lengine/net/NetException;
        }
    .end annotation

    .prologue
    .line 64
    const/4 v0, 0x0

    return-object v0
.end method

.method public setListener(Lengine/net/NetworkEventInterface;)V
    .locals 0
    .param p1, "listener"    # Lengine/net/NetworkEventInterface;

    .prologue
    .line 72
    iput-object p1, p0, Lengine/net/NetRequest;->listener:Lengine/net/NetworkEventInterface;

    .line 73
    return-void
.end method

.method public setSessionKey(Ljava/lang/String;)V
    .locals 0
    .param p1, "sessionKey"    # Ljava/lang/String;

    .prologue
    .line 80
    iput-object p1, p0, Lengine/net/NetRequest;->sessionKey:Ljava/lang/String;

    .line 81
    return-void
.end method
