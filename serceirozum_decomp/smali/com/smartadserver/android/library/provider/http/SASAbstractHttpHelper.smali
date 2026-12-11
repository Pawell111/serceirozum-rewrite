.class public abstract Lcom/smartadserver/android/library/provider/http/SASAbstractHttpHelper;
.super Ljava/lang/Object;
.source "SASAbstractHttpHelper.java"


# instance fields
.field public mAppName:Ljava/lang/String;

.field protected mConnectivityManager:Landroid/net/ConnectivityManager;

.field private mTimestamp:J

.field public mUID:Ljava/lang/String;

.field public mUserAgent:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/net/ConnectivityManager;)V
    .locals 2
    .param p1, "appName"    # Ljava/lang/String;
    .param p2, "UID"    # Ljava/lang/String;
    .param p3, "userAgent"    # Ljava/lang/String;
    .param p4, "connectivityManager"    # Landroid/net/ConnectivityManager;

    .prologue
    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/smartadserver/android/library/provider/http/SASAbstractHttpHelper;->mTimestamp:J

    .line 32
    iput-object p1, p0, Lcom/smartadserver/android/library/provider/http/SASAbstractHttpHelper;->mAppName:Ljava/lang/String;

    .line 33
    iput-object p2, p0, Lcom/smartadserver/android/library/provider/http/SASAbstractHttpHelper;->mUID:Ljava/lang/String;

    .line 34
    iput-object p3, p0, Lcom/smartadserver/android/library/provider/http/SASAbstractHttpHelper;->mUserAgent:Ljava/lang/String;

    .line 35
    iput-object p4, p0, Lcom/smartadserver/android/library/provider/http/SASAbstractHttpHelper;->mConnectivityManager:Landroid/net/ConnectivityManager;

    .line 36
    return-void
.end method

.method private generateTimestamp()J
    .locals 2

    .prologue
    .line 51
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    return-wide v0
.end method


# virtual methods
.method public abstract buildPost(Ljava/lang/String;Lorg/json/JSONObject;)Lorg/apache/http/client/methods/HttpPost;
.end method

.method public abstract buildURL(ILjava/lang/String;ILjava/lang/String;Z)Ljava/lang/String;
.end method

.method protected getConnexion()Ljava/lang/String;
    .locals 4

    .prologue
    .line 59
    const-string v0, "cell"

    .line 60
    .local v0, "connection":Ljava/lang/String;
    iget-object v2, p0, Lcom/smartadserver/android/library/provider/http/SASAbstractHttpHelper;->mConnectivityManager:Landroid/net/ConnectivityManager;

    if-eqz v2, :cond_0

    .line 61
    iget-object v2, p0, Lcom/smartadserver/android/library/provider/http/SASAbstractHttpHelper;->mConnectivityManager:Landroid/net/ConnectivityManager;

    invoke-virtual {v2}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object v1

    .line 62
    .local v1, "info":Landroid/net/NetworkInfo;
    if-eqz v1, :cond_0

    .line 63
    invoke-virtual {v1}, Landroid/net/NetworkInfo;->getType()I

    move-result v2

    const/4 v3, 0x1

    if-ne v2, v3, :cond_0

    .line 64
    const-string v0, "wifi"

    .line 68
    .end local v1    # "info":Landroid/net/NetworkInfo;
    :cond_0
    return-object v0
.end method

.method protected getTimestamp(Z)Ljava/lang/String;
    .locals 4
    .param p1, "master"    # Z

    .prologue
    .line 44
    if-nez p1, :cond_0

    iget-wide v0, p0, Lcom/smartadserver/android/library/provider/http/SASAbstractHttpHelper;->mTimestamp:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_1

    .line 45
    :cond_0
    invoke-direct {p0}, Lcom/smartadserver/android/library/provider/http/SASAbstractHttpHelper;->generateTimestamp()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/smartadserver/android/library/provider/http/SASAbstractHttpHelper;->mTimestamp:J

    .line 47
    :cond_1
    iget-wide v0, p0, Lcom/smartadserver/android/library/provider/http/SASAbstractHttpHelper;->mTimestamp:J

    invoke-static {v0, v1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
