.class public Lengine/net/HttpHelper;
.super Ljava/lang/Object;
.source "HttpHelper.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static request(Lorg/apache/http/HttpResponse;)Lengine/tools/MyResult;
    .locals 13
    .param p0, "response"    # Lorg/apache/http/HttpResponse;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lengine/net/NetException;
        }
    .end annotation

    .prologue
    .line 19
    new-instance v6, Lengine/tools/MyResult;

    invoke-direct {v6}, Lengine/tools/MyResult;-><init>()V

    .line 20
    .local v6, "myResult":Lengine/tools/MyResult;
    invoke-interface {p0}, Lorg/apache/http/HttpResponse;->getAllHeaders()[Lorg/apache/http/Header;

    move-result-object v3

    .line 21
    .local v3, "headers":[Lorg/apache/http/Header;
    invoke-virtual {v6, v3}, Lengine/tools/MyResult;->setHeaders([Lorg/apache/http/Header;)V

    .line 23
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_0
    array-length v11, v3

    if-lt v4, v11, :cond_0

    .line 33
    const-string v9, ""

    .line 34
    .local v9, "result":Ljava/lang/String;
    const/4 v10, 0x1

    .line 35
    .local v10, "start":Z
    const/4 v8, 0x0

    .line 37
    .local v8, "offset":I
    :try_start_0
    invoke-interface {p0}, Lorg/apache/http/HttpResponse;->getEntity()Lorg/apache/http/HttpEntity;

    move-result-object v11

    invoke-interface {v11}, Lorg/apache/http/HttpEntity;->getContent()Ljava/io/InputStream;

    move-result-object v5

    .line 38
    .local v5, "is":Ljava/io/InputStream;
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 39
    .local v0, "baos":Ljava/io/ByteArrayOutputStream;
    const/16 v11, 0x400

    new-array v1, v11, [B

    .line 41
    .local v1, "buffer":[B
    :goto_1
    invoke-virtual {v5, v1}, Ljava/io/InputStream;->read([B)I

    move-result v7

    .local v7, "n":I
    const/4 v11, -0x1

    if-ne v7, v11, :cond_2

    .line 49
    invoke-virtual {v5}, Ljava/io/InputStream;->close()V

    .line 51
    const-string v11, "UTF8"

    invoke-virtual {v0, v11}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v9

    .line 55
    .end local v0    # "baos":Ljava/io/ByteArrayOutputStream;
    .end local v1    # "buffer":[B
    .end local v5    # "is":Ljava/io/InputStream;
    .end local v7    # "n":I
    :goto_2
    invoke-virtual {v6, v9}, Lengine/tools/MyResult;->setResult(Ljava/lang/String;)V

    .line 56
    invoke-interface {p0}, Lorg/apache/http/HttpResponse;->getStatusLine()Lorg/apache/http/StatusLine;

    move-result-object v11

    invoke-interface {v11}, Lorg/apache/http/StatusLine;->getStatusCode()I

    move-result v11

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-virtual {v6, v11}, Lengine/tools/MyResult;->setResponseCode(Ljava/lang/Integer;)V

    .line 57
    return-object v6

    .line 25
    .end local v8    # "offset":I
    .end local v9    # "result":Ljava/lang/String;
    .end local v10    # "start":Z
    :cond_0
    aget-object v11, v3, v4

    invoke-interface {v11}, Lorg/apache/http/Header;->getName()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v11

    const-string v12, "Content-type"

    invoke-virtual {v11, v12}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_1

    .line 26
    aget-object v11, v3, v4

    invoke-interface {v11}, Lorg/apache/http/Header;->getValue()Ljava/lang/String;

    move-result-object v11

    const-string v12, "text/html"

    invoke-virtual {v11, v12}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_1

    .line 27
    new-instance v11, Lengine/net/NetException;

    invoke-direct {v11}, Lengine/net/NetException;-><init>()V

    throw v11

    .line 23
    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 43
    .restart local v0    # "baos":Ljava/io/ByteArrayOutputStream;
    .restart local v1    # "buffer":[B
    .restart local v5    # "is":Ljava/io/InputStream;
    .restart local v7    # "n":I
    .restart local v8    # "offset":I
    .restart local v9    # "result":Ljava/lang/String;
    .restart local v10    # "start":Z
    :cond_2
    if-eqz v10, :cond_3

    const/4 v11, 0x0

    :try_start_1
    aget-byte v11, v1, v11

    const/16 v12, -0x11

    if-ne v11, v12, :cond_3

    const/4 v11, 0x1

    aget-byte v11, v1, v11

    const/16 v12, -0x45

    if-ne v11, v12, :cond_3

    const/4 v11, 0x2

    aget-byte v11, v1, v11

    const/16 v12, -0x41

    if-ne v11, v12, :cond_3

    .line 44
    const/4 v8, 0x3

    .line 45
    :cond_3
    sub-int v11, v7, v8

    invoke-virtual {v0, v1, v8, v11}, Ljava/io/ByteArrayOutputStream;->write([BII)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 46
    const/4 v10, 0x0

    .line 47
    const/4 v8, 0x0

    goto :goto_1

    .line 52
    .end local v0    # "baos":Ljava/io/ByteArrayOutputStream;
    .end local v1    # "buffer":[B
    .end local v5    # "is":Ljava/io/InputStream;
    .end local v7    # "n":I
    :catch_0
    move-exception v2

    .line 53
    .local v2, "ex":Ljava/lang/Exception;
    const-string v9, "Error"

    goto :goto_2
.end method

.method public static requestFileByte(Lorg/apache/http/HttpResponse;Ljava/lang/String;Landroid/content/Context;)Lengine/tools/MyResult;
    .locals 12
    .param p0, "response"    # Lorg/apache/http/HttpResponse;
    .param p1, "filename"    # Ljava/lang/String;
    .param p2, "context"    # Landroid/content/Context;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lengine/net/NetException;
        }
    .end annotation

    .prologue
    .line 61
    new-instance v8, Lengine/tools/MyResult;

    invoke-direct {v8}, Lengine/tools/MyResult;-><init>()V

    .line 62
    .local v8, "myResult":Lengine/tools/MyResult;
    invoke-interface {p0}, Lorg/apache/http/HttpResponse;->getAllHeaders()[Lorg/apache/http/Header;

    move-result-object v3

    .line 63
    .local v3, "headers":[Lorg/apache/http/Header;
    invoke-virtual {v8, v3}, Lengine/tools/MyResult;->setHeaders([Lorg/apache/http/Header;)V

    .line 65
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_0
    array-length v10, v3

    if-lt v4, v10, :cond_0

    .line 75
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 88
    .local v0, "bos":Ljava/io/ByteArrayOutputStream;
    const/4 v10, 0x0

    :try_start_0
    invoke-virtual {p2, p1, v10}, Landroid/content/Context;->openFileOutput(Ljava/lang/String;I)Ljava/io/FileOutputStream;

    move-result-object v9

    .line 90
    .local v9, "outStream":Ljava/io/FileOutputStream;
    invoke-interface {p0}, Lorg/apache/http/HttpResponse;->getEntity()Lorg/apache/http/HttpEntity;

    move-result-object v10

    invoke-interface {v10}, Lorg/apache/http/HttpEntity;->getContent()Ljava/io/InputStream;

    move-result-object v6

    .line 92
    .local v6, "is":Ljava/io/InputStream;
    new-instance v5, Ljava/io/BufferedInputStream;

    const/16 v10, 0x1400

    invoke-direct {v5, v6, v10}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;I)V

    .line 93
    .local v5, "inStream":Ljava/io/BufferedInputStream;
    const/16 v10, 0x2800

    new-array v1, v10, [B

    .line 97
    .local v1, "buff":[B
    :goto_1
    invoke-virtual {v5, v1}, Ljava/io/BufferedInputStream;->read([B)I

    move-result v7

    .local v7, "len":I
    const/4 v10, -0x1

    if-ne v7, v10, :cond_2

    .line 104
    invoke-virtual {v9}, Ljava/io/FileOutputStream;->flush()V

    .line 105
    invoke-virtual {v9}, Ljava/io/FileOutputStream;->close()V

    .line 106
    invoke-virtual {v5}, Ljava/io/BufferedInputStream;->close()V

    .line 120
    invoke-virtual {v8, v0}, Lengine/tools/MyResult;->setFilebyte(Ljava/io/ByteArrayOutputStream;)V

    .line 121
    invoke-interface {p0}, Lorg/apache/http/HttpResponse;->getStatusLine()Lorg/apache/http/StatusLine;

    move-result-object v10

    invoke-interface {v10}, Lorg/apache/http/StatusLine;->getStatusCode()I

    move-result v10

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-virtual {v8, v10}, Lengine/tools/MyResult;->setResponseCode(Ljava/lang/Integer;)V

    .line 122
    const-string v10, "OK"

    invoke-virtual {v8, v10}, Lengine/tools/MyResult;->setResult(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 123
    return-object v8

    .line 67
    .end local v0    # "bos":Ljava/io/ByteArrayOutputStream;
    .end local v1    # "buff":[B
    .end local v5    # "inStream":Ljava/io/BufferedInputStream;
    .end local v6    # "is":Ljava/io/InputStream;
    .end local v7    # "len":I
    .end local v9    # "outStream":Ljava/io/FileOutputStream;
    :cond_0
    aget-object v10, v3, v4

    invoke-interface {v10}, Lorg/apache/http/Header;->getName()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v10

    const-string v11, "Content-type"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_1

    .line 68
    aget-object v10, v3, v4

    invoke-interface {v10}, Lorg/apache/http/Header;->getValue()Ljava/lang/String;

    move-result-object v10

    const-string v11, "text/html"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_1

    .line 69
    new-instance v10, Lengine/net/NetException;

    invoke-direct {v10}, Lengine/net/NetException;-><init>()V

    throw v10

    .line 65
    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 100
    .restart local v0    # "bos":Ljava/io/ByteArrayOutputStream;
    .restart local v1    # "buff":[B
    .restart local v5    # "inStream":Ljava/io/BufferedInputStream;
    .restart local v6    # "is":Ljava/io/InputStream;
    .restart local v7    # "len":I
    .restart local v9    # "outStream":Ljava/io/FileOutputStream;
    :cond_2
    const/4 v10, 0x0

    :try_start_1
    invoke-virtual {v9, v1, v10, v7}, Ljava/io/FileOutputStream;->write([BII)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1

    .line 125
    .end local v1    # "buff":[B
    .end local v5    # "inStream":Ljava/io/BufferedInputStream;
    .end local v6    # "is":Ljava/io/InputStream;
    .end local v7    # "len":I
    .end local v9    # "outStream":Ljava/io/FileOutputStream;
    :catch_0
    move-exception v2

    .line 127
    .local v2, "e":Ljava/io/IOException;
    new-instance v10, Lengine/net/NetException;

    invoke-direct {v10}, Lengine/net/NetException;-><init>()V

    throw v10
.end method
