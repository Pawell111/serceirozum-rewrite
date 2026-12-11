.class public Lengine/net/GlobalRequest;
.super Lengine/net/NetRequest;
.source "GlobalRequest.java"


# instance fields
.field private TAG:Ljava/lang/String;

.field private bitmap:Landroid/graphics/Bitmap;

.field private bitmapToSend:[Landroid/graphics/Bitmap;

.field private code:Ljava/lang/String;

.field private connectionKey:I

.field private context:Landroid/content/Context;

.field private dataSend:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Ljava/util/ArrayList",
            "<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field private diffTime:J

.field private endTime:J

.field private filename:Ljava/lang/String;

.field private jsonObject:Lorg/json/JSONObject;

.field private myHeader:Lengine/tools/MyHeader;

.field private myResult:Lengine/tools/MyResult;

.field private sessionkey:Ljava/lang/String;

.field private startTime:J

.field private typeConnection:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 4

    .prologue
    const-wide/16 v2, 0x0

    const/4 v1, 0x0

    .line 59
    invoke-direct {p0}, Lengine/net/NetRequest;-><init>()V

    .line 40
    const-string v0, "GlobalRequest"

    iput-object v0, p0, Lengine/net/GlobalRequest;->TAG:Ljava/lang/String;

    .line 42
    iput-object v1, p0, Lengine/net/GlobalRequest;->sessionkey:Ljava/lang/String;

    .line 43
    iput-object v1, p0, Lengine/net/GlobalRequest;->dataSend:Ljava/util/ArrayList;

    .line 44
    iput-object v1, p0, Lengine/net/GlobalRequest;->typeConnection:Ljava/lang/String;

    .line 45
    iput-object v1, p0, Lengine/net/GlobalRequest;->code:Ljava/lang/String;

    .line 47
    iput-object v1, p0, Lengine/net/GlobalRequest;->context:Landroid/content/Context;

    .line 48
    iput-wide v2, p0, Lengine/net/GlobalRequest;->startTime:J

    .line 49
    iput-wide v2, p0, Lengine/net/GlobalRequest;->endTime:J

    .line 50
    iput-wide v2, p0, Lengine/net/GlobalRequest;->diffTime:J

    .line 51
    iput-object v1, p0, Lengine/net/GlobalRequest;->jsonObject:Lorg/json/JSONObject;

    .line 53
    iput-object v1, p0, Lengine/net/GlobalRequest;->bitmap:Landroid/graphics/Bitmap;

    .line 54
    iput-object v1, p0, Lengine/net/GlobalRequest;->myHeader:Lengine/tools/MyHeader;

    .line 55
    iput-object v1, p0, Lengine/net/GlobalRequest;->myResult:Lengine/tools/MyResult;

    .line 56
    iput-object v1, p0, Lengine/net/GlobalRequest;->bitmapToSend:[Landroid/graphics/Bitmap;

    .line 57
    iput-object v1, p0, Lengine/net/GlobalRequest;->filename:Ljava/lang/String;

    .line 61
    return-void
.end method

.method public constructor <init>(ILandroid/content/Context;Ljava/lang/String;Lengine/tools/MyHeader;Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/String;)V
    .locals 4
    .param p1, "connectionKey"    # I
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "sufix"    # Ljava/lang/String;
    .param p4, "myHeader"    # Lengine/tools/MyHeader;
    .param p6, "sessionKey"    # Ljava/lang/String;
    .param p7, "typeConnection"    # Ljava/lang/String;
    .param p8, "sizeImage"    # Ljava/lang/Integer;
    .param p9, "filename"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Lengine/tools/MyHeader;",
            "Ljava/util/ArrayList",
            "<",
            "Ljava/util/ArrayList",
            "<",
            "Ljava/lang/String;",
            ">;>;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lengine/net/NetException;
        }
    .end annotation

    .prologue
    .local p5, "dataSend":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/util/ArrayList<Ljava/lang/String;>;>;"
    const-wide/16 v2, 0x0

    const/4 v1, 0x0

    .line 66
    invoke-direct {p0}, Lengine/net/NetRequest;-><init>()V

    .line 40
    const-string v0, "GlobalRequest"

    iput-object v0, p0, Lengine/net/GlobalRequest;->TAG:Ljava/lang/String;

    .line 42
    iput-object v1, p0, Lengine/net/GlobalRequest;->sessionkey:Ljava/lang/String;

    .line 43
    iput-object v1, p0, Lengine/net/GlobalRequest;->dataSend:Ljava/util/ArrayList;

    .line 44
    iput-object v1, p0, Lengine/net/GlobalRequest;->typeConnection:Ljava/lang/String;

    .line 45
    iput-object v1, p0, Lengine/net/GlobalRequest;->code:Ljava/lang/String;

    .line 47
    iput-object v1, p0, Lengine/net/GlobalRequest;->context:Landroid/content/Context;

    .line 48
    iput-wide v2, p0, Lengine/net/GlobalRequest;->startTime:J

    .line 49
    iput-wide v2, p0, Lengine/net/GlobalRequest;->endTime:J

    .line 50
    iput-wide v2, p0, Lengine/net/GlobalRequest;->diffTime:J

    .line 51
    iput-object v1, p0, Lengine/net/GlobalRequest;->jsonObject:Lorg/json/JSONObject;

    .line 53
    iput-object v1, p0, Lengine/net/GlobalRequest;->bitmap:Landroid/graphics/Bitmap;

    .line 54
    iput-object v1, p0, Lengine/net/GlobalRequest;->myHeader:Lengine/tools/MyHeader;

    .line 55
    iput-object v1, p0, Lengine/net/GlobalRequest;->myResult:Lengine/tools/MyResult;

    .line 56
    iput-object v1, p0, Lengine/net/GlobalRequest;->bitmapToSend:[Landroid/graphics/Bitmap;

    .line 57
    iput-object v1, p0, Lengine/net/GlobalRequest;->filename:Ljava/lang/String;

    .line 67
    iput-object p2, p0, Lengine/net/GlobalRequest;->context:Landroid/content/Context;

    .line 68
    iput-object p5, p0, Lengine/net/GlobalRequest;->dataSend:Ljava/util/ArrayList;

    .line 69
    iput-object p6, p0, Lengine/net/GlobalRequest;->sessionkey:Ljava/lang/String;

    .line 70
    iput-object p7, p0, Lengine/net/GlobalRequest;->typeConnection:Ljava/lang/String;

    .line 71
    iput p1, p0, Lengine/net/GlobalRequest;->connectionKey:I

    .line 72
    iput-object p4, p0, Lengine/net/GlobalRequest;->myHeader:Lengine/tools/MyHeader;

    .line 73
    iput-object p9, p0, Lengine/net/GlobalRequest;->filename:Ljava/lang/String;

    .line 90
    iget v0, p0, Lengine/net/GlobalRequest;->connectionKey:I

    packed-switch v0, :pswitch_data_0

    .line 114
    const-string v0, "Nie rozpoznano klucza po\u0139\u201a\u00c4\u2026czenia"

    iput-object v0, p0, Lengine/net/GlobalRequest;->code:Ljava/lang/String;

    .line 119
    :goto_0
    if-eqz p5, :cond_1

    .line 120
    invoke-virtual {p5}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_0

    .line 121
    invoke-virtual {p0}, Lengine/net/GlobalRequest;->performApache()Ljava/lang/String;

    .line 128
    :goto_1
    return-void

    .line 92
    :pswitch_0
    iput-object p3, p0, Lengine/net/GlobalRequest;->url:Ljava/lang/String;

    goto :goto_0

    .line 107
    :pswitch_1
    iput-object p3, p0, Lengine/net/GlobalRequest;->url:Ljava/lang/String;

    goto :goto_0

    .line 111
    :pswitch_2
    iput-object p3, p0, Lengine/net/GlobalRequest;->url:Ljava/lang/String;

    goto :goto_0

    .line 123
    :cond_0
    invoke-virtual {p0}, Lengine/net/GlobalRequest;->perform()Ljava/lang/String;

    goto :goto_1

    .line 126
    :cond_1
    invoke-virtual {p0}, Lengine/net/GlobalRequest;->perform()Ljava/lang/String;

    goto :goto_1

    .line 90
    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
        :pswitch_2
    .end packed-switch
.end method


# virtual methods
.method public getBitmap()Landroid/graphics/Bitmap;
    .locals 1

    .prologue
    .line 378
    iget-object v0, p0, Lengine/net/GlobalRequest;->bitmap:Landroid/graphics/Bitmap;

    return-object v0
.end method

.method public getCode()Ljava/lang/String;
    .locals 1

    .prologue
    .line 374
    iget-object v0, p0, Lengine/net/GlobalRequest;->code:Ljava/lang/String;

    return-object v0
.end method

.method public getConnectionKey()Ljava/lang/Integer;
    .locals 1

    .prologue
    .line 382
    iget v0, p0, Lengine/net/GlobalRequest;->connectionKey:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method public getDiffTime()J
    .locals 2

    .prologue
    .line 358
    iget-wide v0, p0, Lengine/net/GlobalRequest;->diffTime:J

    return-wide v0
.end method

.method public getEndTime()J
    .locals 2

    .prologue
    .line 354
    iget-wide v0, p0, Lengine/net/GlobalRequest;->endTime:J

    return-wide v0
.end method

.method public getJsonObject()Lorg/json/JSONObject;
    .locals 1

    .prologue
    .line 362
    iget-object v0, p0, Lengine/net/GlobalRequest;->jsonObject:Lorg/json/JSONObject;

    return-object v0
.end method

.method public getMyResult()Lengine/tools/MyResult;
    .locals 1

    .prologue
    .line 386
    iget-object v0, p0, Lengine/net/GlobalRequest;->myResult:Lengine/tools/MyResult;

    return-object v0
.end method

.method public getStartTime()J
    .locals 2

    .prologue
    .line 350
    iget-wide v0, p0, Lengine/net/GlobalRequest;->startTime:J

    return-wide v0
.end method

.method public initConnection(Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;)V
    .locals 3
    .param p2, "sessionKey"    # Ljava/lang/String;
    .param p3, "typeConnection"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList",
            "<",
            "Ljava/util/ArrayList",
            "<",
            "Ljava/lang/String;",
            ">;>;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/net/URISyntaxException;,
            Lengine/net/NetException;
        }
    .end annotation

    .prologue
    .line 276
    .local p1, "dataSend":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/util/ArrayList<Ljava/lang/String;>;>;"
    const/4 v0, 0x0

    .line 277
    .local v0, "response":Lorg/apache/http/HttpResponse;
    const-string v1, "POST"

    invoke-virtual {p3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 278
    invoke-virtual {p0}, Lengine/net/GlobalRequest;->initPost()Lorg/apache/http/HttpResponse;

    move-result-object v0

    .line 289
    :goto_0
    iget v1, p0, Lengine/net/GlobalRequest;->connectionKey:I

    packed-switch v1, :pswitch_data_0

    .line 304
    const-string v1, "Nie rozpoznano klucza po\u0139\u201a\u00c4\u2026czenia"

    iput-object v1, p0, Lengine/net/GlobalRequest;->code:Ljava/lang/String;

    .line 347
    :cond_0
    :goto_1
    return-void

    .line 279
    :cond_1
    const-string v1, "GET"

    invoke-virtual {p3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 280
    invoke-virtual {p0}, Lengine/net/GlobalRequest;->initGet()Lorg/apache/http/HttpResponse;

    move-result-object v0

    .line 281
    goto :goto_0

    .line 291
    :pswitch_0
    invoke-static {v0}, Lengine/net/HttpHelper;->request(Lorg/apache/http/HttpResponse;)Lengine/tools/MyResult;

    move-result-object v1

    iput-object v1, p0, Lengine/net/GlobalRequest;->myResult:Lengine/tools/MyResult;

    .line 292
    iget-object v1, p0, Lengine/net/GlobalRequest;->myResult:Lengine/tools/MyResult;

    invoke-virtual {v1}, Lengine/tools/MyResult;->getResult()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lengine/net/GlobalRequest;->initJson(Ljava/lang/String;)V

    goto :goto_1

    .line 295
    :pswitch_1
    iget-object v1, p0, Lengine/net/GlobalRequest;->filename:Ljava/lang/String;

    iget-object v2, p0, Lengine/net/GlobalRequest;->context:Landroid/content/Context;

    invoke-static {v0, v1, v2}, Lengine/net/HttpHelper;->requestFileByte(Lorg/apache/http/HttpResponse;Ljava/lang/String;Landroid/content/Context;)Lengine/tools/MyResult;

    move-result-object v1

    iput-object v1, p0, Lengine/net/GlobalRequest;->myResult:Lengine/tools/MyResult;

    goto :goto_1

    .line 300
    :pswitch_2
    iget-object v1, p0, Lengine/net/GlobalRequest;->filename:Ljava/lang/String;

    iget-object v2, p0, Lengine/net/GlobalRequest;->context:Landroid/content/Context;

    invoke-static {v0, v1, v2}, Lengine/net/HttpHelper;->requestFileByte(Lorg/apache/http/HttpResponse;Ljava/lang/String;Landroid/content/Context;)Lengine/tools/MyResult;

    move-result-object v1

    iput-object v1, p0, Lengine/net/GlobalRequest;->myResult:Lengine/tools/MyResult;

    goto :goto_1

    .line 289
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
        :pswitch_2
    .end packed-switch
.end method

.method public initGet()Lorg/apache/http/HttpResponse;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/net/URISyntaxException;,
            Lorg/apache/http/client/ClientProtocolException;,
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 265
    new-instance v0, Lorg/apache/http/impl/client/DefaultHttpClient;

    invoke-direct {v0}, Lorg/apache/http/impl/client/DefaultHttpClient;-><init>()V

    .line 266
    .local v0, "httpclient":Lorg/apache/http/client/HttpClient;
    new-instance v1, Lorg/apache/http/client/methods/HttpGet;

    new-instance v3, Ljava/net/URI;

    iget-object v4, p0, Lengine/net/GlobalRequest;->url:Ljava/lang/String;

    invoke-direct {v3, v4}, Ljava/net/URI;-><init>(Ljava/lang/String;)V

    invoke-direct {v1, v3}, Lorg/apache/http/client/methods/HttpGet;-><init>(Ljava/net/URI;)V

    .line 267
    .local v1, "httpget":Lorg/apache/http/client/methods/HttpGet;
    new-instance v3, Lorg/apache/http/auth/UsernamePasswordCredentials;

    .line 268
    const-string v4, "ls"

    const-string v5, "maslo"

    invoke-direct {v3, v4, v5}, Lorg/apache/http/auth/UsernamePasswordCredentials;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const-string v4, "UTF-8"

    const/4 v5, 0x0

    .line 267
    invoke-static {v3, v4, v5}, Lorg/apache/http/impl/auth/BasicScheme;->authenticate(Lorg/apache/http/auth/Credentials;Ljava/lang/String;Z)Lorg/apache/http/Header;

    move-result-object v3

    invoke-virtual {v1, v3}, Lorg/apache/http/client/methods/HttpGet;->addHeader(Lorg/apache/http/Header;)V

    .line 270
    invoke-interface {v0, v1}, Lorg/apache/http/client/HttpClient;->execute(Lorg/apache/http/client/methods/HttpUriRequest;)Lorg/apache/http/HttpResponse;

    move-result-object v2

    .line 271
    .local v2, "response":Lorg/apache/http/HttpResponse;
    return-object v2
.end method

.method public initJson(Ljava/lang/String;)V
    .locals 8
    .param p1, "output"    # Ljava/lang/String;

    .prologue
    const v7, 0x7f050023

    const v6, 0x7f050020

    .line 198
    :try_start_0
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    iput-object v2, p0, Lengine/net/GlobalRequest;->jsonObject:Lorg/json/JSONObject;

    .line 200
    iget-object v2, p0, Lengine/net/GlobalRequest;->jsonObject:Lorg/json/JSONObject;

    const-string v3, "status"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 201
    iget-object v2, p0, Lengine/net/GlobalRequest;->jsonObject:Lorg/json/JSONObject;

    const-string v3, "status"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v2

    .line 202
    const-string v3, "ERROR"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    iget-object v2, p0, Lengine/net/GlobalRequest;->jsonObject:Lorg/json/JSONObject;

    const-string v3, "code"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_2

    move-result v2

    const/16 v3, 0x192

    if-eq v2, v3, :cond_0

    .line 203
    const/4 v1, 0x0

    .line 205
    .local v1, "idField":Ljava/lang/reflect/Field;
    :try_start_1
    const-class v2, Lengine/game/R$string;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Message_Request_"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lengine/net/GlobalRequest;->jsonObject:Lorg/json/JSONObject;

    const-string v5, "code"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;
    :try_end_1
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/SecurityException; {:try_start_1 .. :try_end_1} :catch_4
    .catch Ljava/lang/NoSuchFieldException; {:try_start_1 .. :try_end_1} :catch_5
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_2

    move-result-object v1

    .line 208
    if-eqz v1, :cond_0

    :try_start_2
    iget-object v2, p0, Lengine/net/GlobalRequest;->context:Landroid/content/Context;

    invoke-virtual {v1, v1}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lengine/net/GlobalRequest;->code:Ljava/lang/String;
    :try_end_2
    .catch Ljava/lang/IllegalArgumentException; {:try_start_2 .. :try_end_2} :catch_0
    .catch Ljava/lang/IllegalAccessException; {:try_start_2 .. :try_end_2} :catch_3
    .catch Ljava/lang/NumberFormatException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/lang/SecurityException; {:try_start_2 .. :try_end_2} :catch_4
    .catch Ljava/lang/NoSuchFieldException; {:try_start_2 .. :try_end_2} :catch_5
    .catch Lorg/json/JSONException; {:try_start_2 .. :try_end_2} :catch_2

    .line 239
    .end local v1    # "idField":Ljava/lang/reflect/Field;
    :cond_0
    :goto_0
    return-void

    .line 209
    .restart local v1    # "idField":Ljava/lang/reflect/Field;
    :catch_0
    move-exception v0

    .line 210
    .local v0, "e":Ljava/lang/IllegalArgumentException;
    :try_start_3
    iget-object v2, p0, Lengine/net/GlobalRequest;->context:Landroid/content/Context;

    const v3, 0x7f050020

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lengine/net/GlobalRequest;->code:Ljava/lang/String;

    .line 211
    invoke-virtual {v0}, Ljava/lang/IllegalArgumentException;->printStackTrace()V
    :try_end_3
    .catch Ljava/lang/NumberFormatException; {:try_start_3 .. :try_end_3} :catch_1
    .catch Ljava/lang/SecurityException; {:try_start_3 .. :try_end_3} :catch_4
    .catch Ljava/lang/NoSuchFieldException; {:try_start_3 .. :try_end_3} :catch_5
    .catch Lorg/json/JSONException; {:try_start_3 .. :try_end_3} :catch_2

    goto :goto_0

    .line 216
    .end local v0    # "e":Ljava/lang/IllegalArgumentException;
    :catch_1
    move-exception v0

    .line 217
    .local v0, "e":Ljava/lang/NumberFormatException;
    :try_start_4
    iget-object v2, p0, Lengine/net/GlobalRequest;->context:Landroid/content/Context;

    const v3, 0x7f050020

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lengine/net/GlobalRequest;->code:Ljava/lang/String;

    .line 218
    invoke-virtual {v0}, Ljava/lang/NumberFormatException;->printStackTrace()V
    :try_end_4
    .catch Lorg/json/JSONException; {:try_start_4 .. :try_end_4} :catch_2

    goto :goto_0

    .line 233
    .end local v0    # "e":Ljava/lang/NumberFormatException;
    .end local v1    # "idField":Ljava/lang/reflect/Field;
    :catch_2
    move-exception v0

    .line 234
    .local v0, "e":Lorg/json/JSONException;
    new-instance v2, Ljava/lang/StringBuilder;

    iget-object v3, p0, Lengine/net/GlobalRequest;->context:Landroid/content/Context;

    invoke-virtual {v3, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 235
    iget-object v3, p0, Lengine/net/GlobalRequest;->context:Landroid/content/Context;

    invoke-virtual {v3, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 234
    iput-object v2, p0, Lengine/net/GlobalRequest;->code:Ljava/lang/String;

    .line 236
    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    goto :goto_0

    .line 212
    .end local v0    # "e":Lorg/json/JSONException;
    .restart local v1    # "idField":Ljava/lang/reflect/Field;
    :catch_3
    move-exception v0

    .line 213
    .local v0, "e":Ljava/lang/IllegalAccessException;
    :try_start_5
    iget-object v2, p0, Lengine/net/GlobalRequest;->context:Landroid/content/Context;

    const v3, 0x7f050020

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lengine/net/GlobalRequest;->code:Ljava/lang/String;

    .line 214
    invoke-virtual {v0}, Ljava/lang/IllegalAccessException;->printStackTrace()V
    :try_end_5
    .catch Ljava/lang/NumberFormatException; {:try_start_5 .. :try_end_5} :catch_1
    .catch Ljava/lang/SecurityException; {:try_start_5 .. :try_end_5} :catch_4
    .catch Ljava/lang/NoSuchFieldException; {:try_start_5 .. :try_end_5} :catch_5
    .catch Lorg/json/JSONException; {:try_start_5 .. :try_end_5} :catch_2

    goto :goto_0

    .line 219
    .end local v0    # "e":Ljava/lang/IllegalAccessException;
    :catch_4
    move-exception v0

    .line 220
    .local v0, "e":Ljava/lang/SecurityException;
    :try_start_6
    iget-object v2, p0, Lengine/net/GlobalRequest;->context:Landroid/content/Context;

    const v3, 0x7f050021

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lengine/net/GlobalRequest;->code:Ljava/lang/String;

    .line 221
    invoke-virtual {v0}, Ljava/lang/SecurityException;->printStackTrace()V

    goto :goto_0

    .line 222
    .end local v0    # "e":Ljava/lang/SecurityException;
    :catch_5
    move-exception v0

    .line 223
    .local v0, "e":Ljava/lang/NoSuchFieldException;
    iget-object v2, p0, Lengine/net/GlobalRequest;->context:Landroid/content/Context;

    const v3, 0x7f05001d

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lengine/net/GlobalRequest;->code:Ljava/lang/String;

    .line 224
    invoke-virtual {v0}, Ljava/lang/NoSuchFieldException;->printStackTrace()V

    goto :goto_0

    .line 229
    .end local v0    # "e":Ljava/lang/NoSuchFieldException;
    .end local v1    # "idField":Ljava/lang/reflect/Field;
    :cond_1
    new-instance v2, Ljava/lang/StringBuilder;

    iget-object v3, p0, Lengine/net/GlobalRequest;->context:Landroid/content/Context;

    .line 230
    const v4, 0x7f050020

    invoke-virtual {v3, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 231
    iget-object v3, p0, Lengine/net/GlobalRequest;->context:Landroid/content/Context;

    const v4, 0x7f050023

    invoke-virtual {v3, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 229
    iput-object v2, p0, Lengine/net/GlobalRequest;->code:Ljava/lang/String;
    :try_end_6
    .catch Lorg/json/JSONException; {:try_start_6 .. :try_end_6} :catch_2

    goto/16 :goto_0
.end method

.method public initPost()Lorg/apache/http/HttpResponse;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/http/client/ClientProtocolException;,
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const/4 v6, 0x0

    .line 242
    new-instance v2, Lorg/apache/http/client/methods/HttpPost;

    iget-object v4, p0, Lengine/net/GlobalRequest;->url:Ljava/lang/String;

    invoke-direct {v2, v4}, Lorg/apache/http/client/methods/HttpPost;-><init>(Ljava/lang/String;)V

    .line 243
    .local v2, "httppost":Lorg/apache/http/client/methods/HttpPost;
    const-string v4, "Content-Type"

    const-string v5, "application/x-www-form-urlencoded"

    invoke-virtual {v2, v4, v5}, Lorg/apache/http/client/methods/HttpPost;->addHeader(Ljava/lang/String;Ljava/lang/String;)V

    .line 247
    iget-object v4, p0, Lengine/net/GlobalRequest;->dataSend:Ljava/util/ArrayList;

    if-eqz v4, :cond_0

    .line 248
    new-instance v0, Lorg/apache/http/entity/BasicHttpEntity;

    invoke-direct {v0}, Lorg/apache/http/entity/BasicHttpEntity;-><init>()V

    .line 249
    .local v0, "be":Lorg/apache/http/entity/BasicHttpEntity;
    iget-object v4, p0, Lengine/net/GlobalRequest;->dataSend:Ljava/util/ArrayList;

    invoke-virtual {v4, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/ArrayList;

    invoke-virtual {v4, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->getBytes()[B

    move-result-object v1

    .line 250
    .local v1, "bytes":[B
    new-instance v4, Ljava/io/ByteArrayInputStream;

    invoke-direct {v4, v1}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-virtual {v0, v4}, Lorg/apache/http/entity/BasicHttpEntity;->setContent(Ljava/io/InputStream;)V

    .line 251
    invoke-virtual {v2, v0}, Lorg/apache/http/client/methods/HttpPost;->setEntity(Lorg/apache/http/HttpEntity;)V

    .line 257
    .end local v0    # "be":Lorg/apache/http/entity/BasicHttpEntity;
    .end local v1    # "bytes":[B
    :cond_0
    iget-object v4, p0, Lengine/net/GlobalRequest;->httpclient:Lorg/apache/http/impl/client/DefaultHttpClient;

    invoke-virtual {v4, v2}, Lorg/apache/http/impl/client/DefaultHttpClient;->execute(Lorg/apache/http/client/methods/HttpUriRequest;)Lorg/apache/http/HttpResponse;

    move-result-object v3

    .line 259
    .local v3, "response":Lorg/apache/http/HttpResponse;
    return-object v3
.end method

.method public perform()Ljava/lang/String;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lengine/net/NetException;
        }
    .end annotation

    .prologue
    const v4, 0x7f050022

    .line 176
    iget-object v1, p0, Lengine/net/GlobalRequest;->code:Ljava/lang/String;

    if-nez v1, :cond_0

    .line 180
    :try_start_0
    iget-object v1, p0, Lengine/net/GlobalRequest;->dataSend:Ljava/util/ArrayList;

    iget-object v2, p0, Lengine/net/GlobalRequest;->sessionkey:Ljava/lang/String;

    iget-object v3, p0, Lengine/net/GlobalRequest;->typeConnection:Ljava/lang/String;

    invoke-virtual {p0, v1, v2, v3}, Lengine/net/GlobalRequest;->initConnection(Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/net/URISyntaxException; {:try_start_0 .. :try_end_0} :catch_1

    .line 190
    :cond_0
    :goto_0
    iget-object v1, p0, Lengine/net/GlobalRequest;->code:Ljava/lang/String;

    return-object v1

    .line 181
    :catch_0
    move-exception v0

    .line 182
    .local v0, "e":Ljava/io/IOException;
    iget-object v1, p0, Lengine/net/GlobalRequest;->context:Landroid/content/Context;

    invoke-virtual {v1, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lengine/net/GlobalRequest;->code:Ljava/lang/String;

    .line 183
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_0

    .line 184
    .end local v0    # "e":Ljava/io/IOException;
    :catch_1
    move-exception v0

    .line 185
    .local v0, "e":Ljava/net/URISyntaxException;
    iget-object v1, p0, Lengine/net/GlobalRequest;->context:Landroid/content/Context;

    invoke-virtual {v1, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lengine/net/GlobalRequest;->code:Ljava/lang/String;

    .line 186
    invoke-virtual {v0}, Ljava/net/URISyntaxException;->printStackTrace()V

    goto :goto_0
.end method

.method public performApache()Ljava/lang/String;
    .locals 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lengine/net/NetException;
        }
    .end annotation

    .prologue
    const v13, 0x7f050022

    .line 135
    iget-object v8, p0, Lengine/net/GlobalRequest;->myHeader:Lengine/tools/MyHeader;

    invoke-virtual {v8}, Lengine/tools/MyHeader;->getBitmap()[Landroid/graphics/Bitmap;

    move-result-object v8

    invoke-virtual {p0, v8}, Lengine/net/GlobalRequest;->setBitmapToSend([Landroid/graphics/Bitmap;)V

    .line 136
    new-instance v5, Lorg/apache/http/client/methods/HttpPost;

    iget-object v8, p0, Lengine/net/GlobalRequest;->url:Ljava/lang/String;

    invoke-direct {v5, v8}, Lorg/apache/http/client/methods/HttpPost;-><init>(Ljava/lang/String;)V

    .line 140
    .local v5, "httppost":Lorg/apache/http/client/methods/HttpPost;
    :try_start_0
    new-instance v3, Lorg/apache/http/entity/mime/MultipartEntity;

    invoke-direct {v3}, Lorg/apache/http/entity/mime/MultipartEntity;-><init>()V

    .line 141
    .local v3, "entity":Lorg/apache/http/entity/mime/MultipartEntity;
    const/4 v6, 0x0

    .local v6, "i":I
    :goto_0
    iget-object v8, p0, Lengine/net/GlobalRequest;->dataSend:Ljava/util/ArrayList;

    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v8

    if-lt v6, v8, :cond_0

    .line 158
    invoke-virtual {v5, v3}, Lorg/apache/http/client/methods/HttpPost;->setEntity(Lorg/apache/http/HttpEntity;)V

    .line 159
    iget-object v8, p0, Lengine/net/GlobalRequest;->httpclient:Lorg/apache/http/impl/client/DefaultHttpClient;

    invoke-virtual {v8, v5}, Lorg/apache/http/impl/client/DefaultHttpClient;->execute(Lorg/apache/http/client/methods/HttpUriRequest;)Lorg/apache/http/HttpResponse;

    move-result-object v7

    .line 160
    .local v7, "response":Lorg/apache/http/HttpResponse;
    invoke-static {v7}, Lengine/net/HttpHelper;->request(Lorg/apache/http/HttpResponse;)Lengine/tools/MyResult;

    move-result-object v8

    iput-object v8, p0, Lengine/net/GlobalRequest;->myResult:Lengine/tools/MyResult;

    .line 161
    iget-object v8, p0, Lengine/net/GlobalRequest;->myResult:Lengine/tools/MyResult;

    invoke-virtual {v8}, Lengine/tools/MyResult;->getResult()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {p0, v8}, Lengine/net/GlobalRequest;->initJson(Ljava/lang/String;)V

    .line 163
    invoke-virtual {v7}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v8

    .line 172
    .end local v3    # "entity":Lorg/apache/http/entity/mime/MultipartEntity;
    .end local v6    # "i":I
    .end local v7    # "response":Lorg/apache/http/HttpResponse;
    :goto_1
    return-object v8

    .line 143
    .restart local v3    # "entity":Lorg/apache/http/entity/mime/MultipartEntity;
    .restart local v6    # "i":I
    :cond_0
    iget-object v8, p0, Lengine/net/GlobalRequest;->dataSend:Ljava/util/ArrayList;

    invoke-virtual {v8, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/util/ArrayList;

    const/4 v9, 0x0

    invoke-virtual {v8, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    const-string v9, "data"

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_2

    .line 144
    iget-object v8, p0, Lengine/net/GlobalRequest;->dataSend:Ljava/util/ArrayList;

    invoke-virtual {v8, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/util/ArrayList;

    const/4 v9, 0x1

    invoke-virtual {v8, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-virtual {v8}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v9

    .line 145
    new-instance v10, Lorg/apache/http/entity/mime/content/StringBody;

    iget-object v8, p0, Lengine/net/GlobalRequest;->dataSend:Ljava/util/ArrayList;

    invoke-virtual {v8, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/util/ArrayList;

    const/4 v11, 0x2

    invoke-virtual {v8, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-virtual {v8}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-direct {v10, v8}, Lorg/apache/http/entity/mime/content/StringBody;-><init>(Ljava/lang/String;)V

    .line 144
    invoke-virtual {v3, v9, v10}, Lorg/apache/http/entity/mime/MultipartEntity;->addPart(Ljava/lang/String;Lorg/apache/http/entity/mime/content/ContentBody;)V

    .line 141
    :cond_1
    :goto_2
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 146
    :cond_2
    iget-object v8, p0, Lengine/net/GlobalRequest;->dataSend:Ljava/util/ArrayList;

    invoke-virtual {v8, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/util/ArrayList;

    const/4 v9, 0x0

    invoke-virtual {v8, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    const-string v9, "file"

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_1

    .line 148
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 150
    .local v1, "baos":Ljava/io/ByteArrayOutputStream;
    iget-object v9, p0, Lengine/net/GlobalRequest;->bitmapToSend:[Landroid/graphics/Bitmap;

    iget-object v8, p0, Lengine/net/GlobalRequest;->dataSend:Ljava/util/ArrayList;

    invoke-virtual {v8, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/util/ArrayList;

    const/4 v10, 0x2

    invoke-virtual {v8, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-virtual {v8}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v8

    aget-object v8, v9, v8

    sget-object v9, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v10, 0x64

    invoke-virtual {v8, v9, v10, v1}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    .line 151
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    .line 153
    .local v0, "b":[B
    new-instance v4, Lorg/apache/http/entity/mime/FormBodyPart;

    iget-object v8, p0, Lengine/net/GlobalRequest;->dataSend:Ljava/util/ArrayList;

    invoke-virtual {v8, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/util/ArrayList;

    const/4 v9, 0x1

    invoke-virtual {v8, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-virtual {v8}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v9

    .line 154
    new-instance v10, Lorg/apache/http/entity/mime/content/ByteArrayBody;

    const-string v11, "image/jpeg"

    iget-object v8, p0, Lengine/net/GlobalRequest;->dataSend:Ljava/util/ArrayList;

    invoke-virtual {v8, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/util/ArrayList;

    const/4 v12, 0x3

    invoke-virtual {v8, v12}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-virtual {v8}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v8

    .line 153
    invoke-direct {v10, v0, v11, v8}, Lorg/apache/http/entity/mime/content/ByteArrayBody;-><init>([BLjava/lang/String;Ljava/lang/String;)V

    invoke-direct {v4, v9, v10}, Lorg/apache/http/entity/mime/FormBodyPart;-><init>(Ljava/lang/String;Lorg/apache/http/entity/mime/content/ContentBody;)V

    .line 155
    .local v4, "form":Lorg/apache/http/entity/mime/FormBodyPart;
    invoke-virtual {v3, v4}, Lorg/apache/http/entity/mime/MultipartEntity;->addPart(Lorg/apache/http/entity/mime/FormBodyPart;)V
    :try_end_0
    .catch Lorg/apache/http/client/ClientProtocolException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2

    goto :goto_2

    .line 164
    .end local v0    # "b":[B
    .end local v1    # "baos":Ljava/io/ByteArrayOutputStream;
    .end local v3    # "entity":Lorg/apache/http/entity/mime/MultipartEntity;
    .end local v4    # "form":Lorg/apache/http/entity/mime/FormBodyPart;
    .end local v6    # "i":I
    :catch_0
    move-exception v2

    .line 165
    .local v2, "e":Lorg/apache/http/client/ClientProtocolException;
    iget-object v8, p0, Lengine/net/GlobalRequest;->context:Landroid/content/Context;

    invoke-virtual {v8, v13}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v8

    iput-object v8, p0, Lengine/net/GlobalRequest;->code:Ljava/lang/String;

    .line 172
    .end local v2    # "e":Lorg/apache/http/client/ClientProtocolException;
    :goto_3
    const/4 v8, 0x0

    goto/16 :goto_1

    .line 166
    :catch_1
    move-exception v2

    .line 167
    .local v2, "e":Ljava/io/IOException;
    iget-object v8, p0, Lengine/net/GlobalRequest;->context:Landroid/content/Context;

    invoke-virtual {v8, v13}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v8

    iput-object v8, p0, Lengine/net/GlobalRequest;->code:Ljava/lang/String;

    goto :goto_3

    .line 168
    .end local v2    # "e":Ljava/io/IOException;
    :catch_2
    move-exception v2

    .line 169
    .local v2, "e":Ljava/lang/Exception;
    new-instance v8, Lengine/net/NetException;

    invoke-direct {v8}, Lengine/net/NetException;-><init>()V

    throw v8
.end method

.method public setBitmapToSend([Landroid/graphics/Bitmap;)V
    .locals 0
    .param p1, "bitmap"    # [Landroid/graphics/Bitmap;

    .prologue
    .line 131
    iput-object p1, p0, Lengine/net/GlobalRequest;->bitmapToSend:[Landroid/graphics/Bitmap;

    .line 132
    return-void
.end method

.method public setJsonObject(Lorg/json/JSONObject;)V
    .locals 0
    .param p1, "jsonObject"    # Lorg/json/JSONObject;

    .prologue
    .line 366
    iput-object p1, p0, Lengine/net/GlobalRequest;->jsonObject:Lorg/json/JSONObject;

    .line 367
    return-void
.end method
