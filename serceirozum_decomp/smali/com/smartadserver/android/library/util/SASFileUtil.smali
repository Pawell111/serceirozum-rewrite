.class public Lcom/smartadserver/android/library/util/SASFileUtil;
.super Ljava/lang/Object;
.source "SASFileUtil.java"


# static fields
.field public static final CONNECTION_TIMEOUT:I = 0xbb8

.field public static final READ_TIMEOUT:I = 0xbb8

.field private static final TAG:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 16
    const-class v0, Lcom/smartadserver/android/library/util/SASFileUtil;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/smartadserver/android/library/util/SASFileUtil;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .prologue
    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static deleteRecursive(Ljava/io/File;)V
    .locals 5
    .param p0, "fileOrDirectory"    # Ljava/io/File;

    .prologue
    .line 176
    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v4

    if-eqz v4, :cond_0

    .line 177
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    .local v0, "arr$":[Ljava/io/File;
    array-length v3, v0

    .local v3, "len$":I
    const/4 v2, 0x0

    .local v2, "i$":I
    :goto_0
    if-ge v2, v3, :cond_0

    aget-object v1, v0, v2

    .line 178
    .local v1, "child":Ljava/io/File;
    invoke-static {v1}, Lcom/smartadserver/android/library/util/SASFileUtil;->deleteRecursive(Ljava/io/File;)V

    .line 177
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 180
    .end local v0    # "arr$":[Ljava/io/File;
    .end local v1    # "child":Ljava/io/File;
    .end local v2    # "i$":I
    .end local v3    # "len$":I
    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    .line 181
    return-void
.end method

.method public static downloadFileToPath(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 15
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "sourceURL"    # Ljava/lang/String;
    .param p2, "baseFolderName"    # Ljava/lang/String;
    .param p3, "relativeFilePath"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 66
    const/16 v2, 0x1000

    .line 68
    .local v2, "BUFFER_SIZE":I
    const/4 v3, 0x0

    .line 69
    .local v3, "bis":Ljava/io/BufferedInputStream;
    const/4 v7, 0x0

    .line 74
    .local v7, "fos":Ljava/io/FileOutputStream;
    :try_start_0
    new-instance v11, Ljava/net/URL;

    move-object/from16 v0, p1

    invoke-direct {v11, v0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 75
    .local v11, "url":Ljava/net/URL;
    invoke-virtual {v11}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v10

    .line 76
    .local v10, "ucon":Ljava/net/URLConnection;
    const/16 v12, 0xbb8

    invoke-virtual {v10, v12}, Ljava/net/URLConnection;->setConnectTimeout(I)V

    .line 77
    const/16 v12, 0xbb8

    invoke-virtual {v10, v12}, Ljava/net/URLConnection;->setReadTimeout(I)V

    .line 82
    invoke-virtual {v10}, Ljava/net/URLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v8

    .line 83
    .local v8, "is":Ljava/io/InputStream;
    new-instance v4, Ljava/io/BufferedInputStream;

    const/16 v12, 0x1000

    invoke-direct {v4, v8, v12}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_3
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 84
    .end local v3    # "bis":Ljava/io/BufferedInputStream;
    .local v4, "bis":Ljava/io/BufferedInputStream;
    :try_start_1
    move-object/from16 v0, p2

    move-object/from16 v1, p3

    invoke-static {p0, v0, v1}, Lcom/smartadserver/android/library/util/SASFileUtil;->getFileOutputStreamFromPath(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/io/FileOutputStream;

    move-result-object v7

    .line 86
    if-nez v7, :cond_2

    .line 87
    new-instance v12, Ljava/io/FileNotFoundException;

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "Can not write file to location :"

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    move-object/from16 v0, p2

    invoke-virtual {v13, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    const-string v14, "/"

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    move-object/from16 v0, p3

    invoke-virtual {v13, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-direct {v12, v13}, Ljava/io/FileNotFoundException;-><init>(Ljava/lang/String;)V

    throw v12
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 101
    :catch_0
    move-exception v6

    move-object v3, v4

    .line 102
    .end local v4    # "bis":Ljava/io/BufferedInputStream;
    .end local v8    # "is":Ljava/io/InputStream;
    .end local v10    # "ucon":Ljava/net/URLConnection;
    .end local v11    # "url":Ljava/net/URL;
    .restart local v3    # "bis":Ljava/io/BufferedInputStream;
    .local v6, "e":Ljava/io/IOException;
    :goto_0
    :try_start_2
    throw v6
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 104
    .end local v6    # "e":Ljava/io/IOException;
    :catchall_0
    move-exception v12

    .line 105
    :goto_1
    if-eqz v7, :cond_0

    .line 106
    :try_start_3
    invoke-virtual {v7}, Ljava/io/FileOutputStream;->close()V

    .line 108
    :cond_0
    if-eqz v3, :cond_1

    .line 109
    invoke-virtual {v3}, Ljava/io/BufferedInputStream;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_2

    .line 112
    :cond_1
    throw v12

    .line 93
    .end local v3    # "bis":Ljava/io/BufferedInputStream;
    .restart local v4    # "bis":Ljava/io/BufferedInputStream;
    .restart local v8    # "is":Ljava/io/InputStream;
    .restart local v10    # "ucon":Ljava/net/URLConnection;
    .restart local v11    # "url":Ljava/net/URL;
    :cond_2
    const/4 v9, 0x0

    .line 94
    .local v9, "read":I
    const/16 v12, 0x1000

    :try_start_4
    new-array v5, v12, [B

    .line 95
    .local v5, "byteArray":[B
    :goto_2
    const/4 v12, -0x1

    if-eq v9, v12, :cond_3

    .line 96
    const/4 v12, 0x0

    invoke-virtual {v7, v5, v12, v9}, Ljava/io/FileOutputStream;->write([BII)V

    .line 97
    invoke-virtual {v4, v5}, Ljava/io/BufferedInputStream;->read([B)I
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    move-result v9

    goto :goto_2

    .line 105
    :cond_3
    if-eqz v7, :cond_4

    .line 106
    :try_start_5
    invoke-virtual {v7}, Ljava/io/FileOutputStream;->close()V

    .line 108
    :cond_4
    if-eqz v4, :cond_5

    .line 109
    invoke-virtual {v4}, Ljava/io/BufferedInputStream;->close()V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_1

    .line 117
    :cond_5
    return-void

    .line 111
    :catch_1
    move-exception v6

    .line 112
    .restart local v6    # "e":Ljava/io/IOException;
    throw v6

    .line 111
    .end local v4    # "bis":Ljava/io/BufferedInputStream;
    .end local v5    # "byteArray":[B
    .end local v6    # "e":Ljava/io/IOException;
    .end local v8    # "is":Ljava/io/InputStream;
    .end local v9    # "read":I
    .end local v10    # "ucon":Ljava/net/URLConnection;
    .end local v11    # "url":Ljava/net/URL;
    .restart local v3    # "bis":Ljava/io/BufferedInputStream;
    :catch_2
    move-exception v6

    .line 112
    .restart local v6    # "e":Ljava/io/IOException;
    throw v6

    .line 104
    .end local v3    # "bis":Ljava/io/BufferedInputStream;
    .end local v6    # "e":Ljava/io/IOException;
    .restart local v4    # "bis":Ljava/io/BufferedInputStream;
    .restart local v8    # "is":Ljava/io/InputStream;
    .restart local v10    # "ucon":Ljava/net/URLConnection;
    .restart local v11    # "url":Ljava/net/URL;
    :catchall_1
    move-exception v12

    move-object v3, v4

    .end local v4    # "bis":Ljava/io/BufferedInputStream;
    .restart local v3    # "bis":Ljava/io/BufferedInputStream;
    goto :goto_1

    .line 101
    .end local v8    # "is":Ljava/io/InputStream;
    .end local v10    # "ucon":Ljava/net/URLConnection;
    .end local v11    # "url":Ljava/net/URL;
    :catch_3
    move-exception v6

    goto :goto_0
.end method

.method public static getFileContents(Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    .param p0, "fileURL"    # Ljava/lang/String;

    .prologue
    .line 189
    const/4 v0, 0x0

    .line 192
    .local v0, "contents":Ljava/lang/String;
    :try_start_0
    new-instance v1, Ljava/net/URL;

    invoke-direct {v1, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 193
    .local v1, "url":Ljava/net/URL;
    invoke-static {v1}, Lcom/smartadserver/android/library/util/SASFileUtil;->getFileContentsFromURL(Ljava/net/URL;)Ljava/lang/String;
    :try_end_0
    .catch Ljava/net/MalformedURLException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v0

    .line 197
    .end local v1    # "url":Ljava/net/URL;
    :goto_0
    return-object v0

    .line 194
    :catch_0
    move-exception v2

    goto :goto_0
.end method

.method public static getFileContentsFromURL(Ljava/net/URL;)Ljava/lang/String;
    .locals 1
    .param p0, "url"    # Ljava/net/URL;

    .prologue
    .line 206
    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/smartadserver/android/library/util/SASFileUtil;->getFileContentsFromURL(Ljava/net/URL;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getFileContentsFromURL(Ljava/net/URL;[Ljava/lang/String;)Ljava/lang/String;
    .locals 12
    .param p0, "url"    # Ljava/net/URL;
    .param p1, "finalUrl"    # [Ljava/lang/String;

    .prologue
    .line 215
    const/4 v6, 0x0

    .line 216
    .local v6, "contents":Ljava/lang/String;
    const/16 v0, 0x1000

    .line 218
    .local v0, "BUFFER_SIZE":I
    const/4 v3, 0x0

    .line 219
    .local v3, "bis":Ljava/io/BufferedInputStream;
    const/4 v1, 0x0

    .line 224
    .local v1, "baos":Ljava/io/ByteArrayOutputStream;
    :try_start_0
    invoke-virtual {p0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v9

    .line 229
    .local v9, "ucon":Ljava/net/URLConnection;
    invoke-virtual {v9}, Ljava/net/URLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v7

    .line 232
    .local v7, "is":Ljava/io/InputStream;
    if-eqz p1, :cond_0

    array-length v10, p1

    if-lez v10, :cond_0

    .line 233
    const/4 v10, 0x0

    invoke-virtual {v9}, Ljava/net/URLConnection;->getURL()Ljava/net/URL;

    move-result-object v11

    invoke-virtual {v11}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v11

    aput-object v11, p1, v10

    .line 236
    :cond_0
    new-instance v4, Ljava/io/BufferedInputStream;

    const/16 v10, 0x1000

    invoke-direct {v4, v7, v10}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 238
    .end local v3    # "bis":Ljava/io/BufferedInputStream;
    .local v4, "bis":Ljava/io/BufferedInputStream;
    :try_start_1
    new-instance v2, Ljava/io/ByteArrayOutputStream;

    const/16 v10, 0x1000

    invoke-direct {v2, v10}, Ljava/io/ByteArrayOutputStream;-><init>(I)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_4
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 243
    .end local v1    # "baos":Ljava/io/ByteArrayOutputStream;
    .local v2, "baos":Ljava/io/ByteArrayOutputStream;
    const/4 v8, 0x0

    .line 244
    .local v8, "read":I
    const/16 v10, 0x1000

    :try_start_2
    new-array v5, v10, [B

    .line 245
    .local v5, "byteArray":[B
    :goto_0
    const/4 v10, -0x1

    if-eq v8, v10, :cond_1

    .line 246
    const/4 v10, 0x0

    invoke-virtual {v2, v5, v10, v8}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 247
    invoke-virtual {v4, v5}, Ljava/io/BufferedInputStream;->read([B)I
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_5
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    move-result v8

    goto :goto_0

    .line 253
    :cond_1
    if-eqz v2, :cond_2

    .line 254
    :try_start_3
    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->toString()Ljava/lang/String;

    move-result-object v6

    .line 255
    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->close()V

    .line 257
    :cond_2
    if-eqz v4, :cond_3

    invoke-virtual {v4}, Ljava/io/BufferedInputStream;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_0

    :cond_3
    move-object v1, v2

    .end local v2    # "baos":Ljava/io/ByteArrayOutputStream;
    .restart local v1    # "baos":Ljava/io/ByteArrayOutputStream;
    move-object v3, v4

    .line 263
    .end local v4    # "bis":Ljava/io/BufferedInputStream;
    .end local v5    # "byteArray":[B
    .end local v7    # "is":Ljava/io/InputStream;
    .end local v8    # "read":I
    .end local v9    # "ucon":Ljava/net/URLConnection;
    .restart local v3    # "bis":Ljava/io/BufferedInputStream;
    :cond_4
    :goto_1
    return-object v6

    .line 258
    .end local v1    # "baos":Ljava/io/ByteArrayOutputStream;
    .end local v3    # "bis":Ljava/io/BufferedInputStream;
    .restart local v2    # "baos":Ljava/io/ByteArrayOutputStream;
    .restart local v4    # "bis":Ljava/io/BufferedInputStream;
    .restart local v5    # "byteArray":[B
    .restart local v7    # "is":Ljava/io/InputStream;
    .restart local v8    # "read":I
    .restart local v9    # "ucon":Ljava/net/URLConnection;
    :catch_0
    move-exception v10

    move-object v1, v2

    .end local v2    # "baos":Ljava/io/ByteArrayOutputStream;
    .restart local v1    # "baos":Ljava/io/ByteArrayOutputStream;
    move-object v3, v4

    .line 261
    .end local v4    # "bis":Ljava/io/BufferedInputStream;
    .restart local v3    # "bis":Ljava/io/BufferedInputStream;
    goto :goto_1

    .line 250
    .end local v5    # "byteArray":[B
    .end local v7    # "is":Ljava/io/InputStream;
    .end local v8    # "read":I
    .end local v9    # "ucon":Ljava/net/URLConnection;
    :catch_1
    move-exception v10

    .line 253
    :goto_2
    if-eqz v1, :cond_5

    .line 254
    :try_start_4
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toString()Ljava/lang/String;

    move-result-object v6

    .line 255
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->close()V

    .line 257
    :cond_5
    if-eqz v3, :cond_4

    invoke-virtual {v3}, Ljava/io/BufferedInputStream;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_2

    goto :goto_1

    .line 258
    :catch_2
    move-exception v10

    goto :goto_1

    .line 252
    :catchall_0
    move-exception v10

    .line 253
    :goto_3
    if-eqz v1, :cond_6

    .line 254
    :try_start_5
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toString()Ljava/lang/String;

    move-result-object v6

    .line 255
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->close()V

    .line 257
    :cond_6
    if-eqz v3, :cond_7

    invoke-virtual {v3}, Ljava/io/BufferedInputStream;->close()V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_3

    .line 260
    :cond_7
    :goto_4
    throw v10

    .line 258
    :catch_3
    move-exception v11

    goto :goto_4

    .line 252
    .end local v3    # "bis":Ljava/io/BufferedInputStream;
    .restart local v4    # "bis":Ljava/io/BufferedInputStream;
    .restart local v7    # "is":Ljava/io/InputStream;
    .restart local v9    # "ucon":Ljava/net/URLConnection;
    :catchall_1
    move-exception v10

    move-object v3, v4

    .end local v4    # "bis":Ljava/io/BufferedInputStream;
    .restart local v3    # "bis":Ljava/io/BufferedInputStream;
    goto :goto_3

    .end local v1    # "baos":Ljava/io/ByteArrayOutputStream;
    .end local v3    # "bis":Ljava/io/BufferedInputStream;
    .restart local v2    # "baos":Ljava/io/ByteArrayOutputStream;
    .restart local v4    # "bis":Ljava/io/BufferedInputStream;
    .restart local v8    # "read":I
    :catchall_2
    move-exception v10

    move-object v1, v2

    .end local v2    # "baos":Ljava/io/ByteArrayOutputStream;
    .restart local v1    # "baos":Ljava/io/ByteArrayOutputStream;
    move-object v3, v4

    .end local v4    # "bis":Ljava/io/BufferedInputStream;
    .restart local v3    # "bis":Ljava/io/BufferedInputStream;
    goto :goto_3

    .line 250
    .end local v3    # "bis":Ljava/io/BufferedInputStream;
    .end local v8    # "read":I
    .restart local v4    # "bis":Ljava/io/BufferedInputStream;
    :catch_4
    move-exception v10

    move-object v3, v4

    .end local v4    # "bis":Ljava/io/BufferedInputStream;
    .restart local v3    # "bis":Ljava/io/BufferedInputStream;
    goto :goto_2

    .end local v1    # "baos":Ljava/io/ByteArrayOutputStream;
    .end local v3    # "bis":Ljava/io/BufferedInputStream;
    .restart local v2    # "baos":Ljava/io/ByteArrayOutputStream;
    .restart local v4    # "bis":Ljava/io/BufferedInputStream;
    .restart local v8    # "read":I
    :catch_5
    move-exception v10

    move-object v1, v2

    .end local v2    # "baos":Ljava/io/ByteArrayOutputStream;
    .restart local v1    # "baos":Ljava/io/ByteArrayOutputStream;
    move-object v3, v4

    .end local v4    # "bis":Ljava/io/BufferedInputStream;
    .restart local v3    # "bis":Ljava/io/BufferedInputStream;
    goto :goto_2
.end method

.method public static getFileOutputStreamFromPath(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/io/FileOutputStream;
    .locals 10
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "baseFolderName"    # Ljava/lang/String;
    .param p2, "relativeFilePath"    # Ljava/lang/String;

    .prologue
    .line 23
    const/4 v5, 0x0

    .line 25
    .local v5, "fos":Ljava/io/FileOutputStream;
    if-eqz p0, :cond_2

    if-eqz p2, :cond_2

    if-eqz p1, :cond_2

    .line 28
    const/4 v9, 0x0

    invoke-virtual {p0, p1, v9}, Landroid/content/Context;->getDir(Ljava/lang/String;I)Ljava/io/File;

    move-result-object v0

    .line 30
    .local v0, "baseCacheFolder":Ljava/io/File;
    if-eqz v0, :cond_2

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v9

    if-eqz v9, :cond_2

    .line 32
    const-string v9, "/"

    invoke-virtual {p2, v9}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v8

    .line 33
    .local v8, "pathElements":[Ljava/lang/String;
    move-object v1, v0

    .line 35
    .local v1, "currentFolder":Ljava/io/File;
    const/4 v7, 0x0

    .local v7, "i":I
    :goto_0
    array-length v9, v8

    add-int/lit8 v9, v9, -0x1

    if-ge v7, v9, :cond_1

    .line 36
    new-instance v2, Ljava/io/File;

    aget-object v9, v8, v7

    invoke-direct {v2, v1, v9}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 37
    .end local v1    # "currentFolder":Ljava/io/File;
    .local v2, "currentFolder":Ljava/io/File;
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v9

    if-nez v9, :cond_0

    .line 38
    invoke-virtual {v2}, Ljava/io/File;->mkdir()Z

    .line 35
    :cond_0
    add-int/lit8 v7, v7, 0x1

    move-object v1, v2

    .end local v2    # "currentFolder":Ljava/io/File;
    .restart local v1    # "currentFolder":Ljava/io/File;
    goto :goto_0

    .line 43
    :cond_1
    array-length v9, v8

    add-int/lit8 v9, v9, -0x1

    aget-object v4, v8, v9

    .line 45
    .local v4, "filename":Ljava/lang/String;
    new-instance v3, Ljava/io/File;

    invoke-direct {v3, v1, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 47
    .local v3, "fileToOpen":Ljava/io/File;
    :try_start_0
    new-instance v6, Ljava/io/FileOutputStream;

    invoke-direct {v6, v3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    .end local v5    # "fos":Ljava/io/FileOutputStream;
    .local v6, "fos":Ljava/io/FileOutputStream;
    move-object v5, v6

    .line 52
    .end local v0    # "baseCacheFolder":Ljava/io/File;
    .end local v1    # "currentFolder":Ljava/io/File;
    .end local v3    # "fileToOpen":Ljava/io/File;
    .end local v4    # "filename":Ljava/lang/String;
    .end local v6    # "fos":Ljava/io/FileOutputStream;
    .end local v7    # "i":I
    .end local v8    # "pathElements":[Ljava/lang/String;
    .restart local v5    # "fos":Ljava/io/FileOutputStream;
    :cond_2
    :goto_1
    return-object v5

    .line 48
    .restart local v0    # "baseCacheFolder":Ljava/io/File;
    .restart local v1    # "currentFolder":Ljava/io/File;
    .restart local v3    # "fileToOpen":Ljava/io/File;
    .restart local v4    # "filename":Ljava/lang/String;
    .restart local v7    # "i":I
    .restart local v8    # "pathElements":[Ljava/lang/String;
    :catch_0
    move-exception v9

    goto :goto_1
.end method

.method public static readObjectFromCache(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;
    .locals 15
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "baseFolderName"    # Ljava/lang/String;
    .param p2, "relativeFilePath"    # Ljava/lang/String;

    .prologue
    .line 120
    const/4 v12, 0x0

    .line 121
    .local v12, "readObject":Ljava/lang/Object;
    const/4 v13, 0x0

    move-object/from16 v0, p1

    invoke-virtual {p0, v0, v13}, Landroid/content/Context;->getDir(Ljava/lang/String;I)Ljava/io/File;

    move-result-object v1

    .line 124
    .local v1, "baseCacheFolder":Ljava/io/File;
    if-eqz v1, :cond_1

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v13

    if-eqz v13, :cond_1

    .line 126
    const-string v13, "/"

    move-object/from16 v0, p2

    invoke-virtual {v0, v13}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v11

    .line 127
    .local v11, "pathElements":[Ljava/lang/String;
    move-object v3, v1

    .line 129
    .local v3, "currentFolder":Ljava/io/File;
    const/4 v9, 0x0

    .local v9, "i":I
    :goto_0
    array-length v13, v11

    add-int/lit8 v13, v13, -0x1

    if-ge v9, v13, :cond_0

    .line 130
    new-instance v4, Ljava/io/File;

    aget-object v13, v11, v9

    invoke-direct {v4, v3, v13}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 129
    .end local v3    # "currentFolder":Ljava/io/File;
    .local v4, "currentFolder":Ljava/io/File;
    add-int/lit8 v9, v9, 0x1

    move-object v3, v4

    .end local v4    # "currentFolder":Ljava/io/File;
    .restart local v3    # "currentFolder":Ljava/io/File;
    goto :goto_0

    .line 134
    :cond_0
    array-length v13, v11

    add-int/lit8 v13, v13, -0x1

    aget-object v7, v11, v13

    .line 136
    .local v7, "filename":Ljava/lang/String;
    new-instance v6, Ljava/io/File;

    invoke-direct {v6, v3, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 139
    .local v6, "fileToOpen":Ljava/io/File;
    :try_start_0
    new-instance v8, Ljava/io/FileInputStream;

    invoke-direct {v8, v6}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 140
    .local v8, "fis":Ljava/io/FileInputStream;
    new-instance v2, Ljava/io/BufferedInputStream;

    invoke-direct {v2, v8}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    .line 141
    .local v2, "bis":Ljava/io/BufferedInputStream;
    new-instance v10, Ljava/io/ObjectInputStream;

    invoke-direct {v10, v2}, Ljava/io/ObjectInputStream;-><init>(Ljava/io/InputStream;)V

    .line 142
    .local v10, "ois":Ljava/io/ObjectInputStream;
    invoke-virtual {v10}, Ljava/io/ObjectInputStream;->readObject()Ljava/lang/Object;

    move-result-object v12

    .line 143
    invoke-virtual {v10}, Ljava/io/ObjectInputStream;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 149
    .end local v2    # "bis":Ljava/io/BufferedInputStream;
    .end local v3    # "currentFolder":Ljava/io/File;
    .end local v6    # "fileToOpen":Ljava/io/File;
    .end local v7    # "filename":Ljava/lang/String;
    .end local v8    # "fis":Ljava/io/FileInputStream;
    .end local v9    # "i":I
    .end local v10    # "ois":Ljava/io/ObjectInputStream;
    .end local v11    # "pathElements":[Ljava/lang/String;
    .end local v12    # "readObject":Ljava/lang/Object;
    :cond_1
    :goto_1
    return-object v12

    .line 144
    .restart local v3    # "currentFolder":Ljava/io/File;
    .restart local v6    # "fileToOpen":Ljava/io/File;
    .restart local v7    # "filename":Ljava/lang/String;
    .restart local v9    # "i":I
    .restart local v11    # "pathElements":[Ljava/lang/String;
    :catch_0
    move-exception v5

    .line 145
    .local v5, "e":Ljava/lang/Exception;
    sget-object v13, Lcom/smartadserver/android/library/util/SASFileUtil;->TAG:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v14

    invoke-static {v13, v14}, Lcom/smartadserver/android/library/util/SASUtil;->logDebug(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1
.end method

.method public static writeObjectToCache(Landroid/content/Context;Ljava/io/Serializable;Ljava/lang/String;Ljava/lang/String;)Z
    .locals 7
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "object"    # Ljava/io/Serializable;
    .param p2, "baseFolderName"    # Ljava/lang/String;
    .param p3, "pathname"    # Ljava/lang/String;

    .prologue
    .line 154
    const/4 v6, 0x0

    .line 156
    .local v6, "success":Z
    const/4 v3, 0x0

    .line 157
    .local v3, "fos":Ljava/io/FileOutputStream;
    const/4 v0, 0x0

    .line 158
    .local v0, "bos":Ljava/io/BufferedOutputStream;
    const/4 v4, 0x0

    .line 160
    .local v4, "oos":Ljava/io/ObjectOutputStream;
    :try_start_0
    invoke-static {p0, p2, p3}, Lcom/smartadserver/android/library/util/SASFileUtil;->getFileOutputStreamFromPath(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/io/FileOutputStream;

    move-result-object v3

    .line 161
    new-instance v1, Ljava/io/BufferedOutputStream;

    invoke-direct {v1, v3}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 162
    .end local v0    # "bos":Ljava/io/BufferedOutputStream;
    .local v1, "bos":Ljava/io/BufferedOutputStream;
    :try_start_1
    new-instance v5, Ljava/io/ObjectOutputStream;

    invoke-direct {v5, v1}, Ljava/io/ObjectOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 164
    .end local v4    # "oos":Ljava/io/ObjectOutputStream;
    .local v5, "oos":Ljava/io/ObjectOutputStream;
    :try_start_2
    invoke-virtual {v5, p1}, Ljava/io/ObjectOutputStream;->writeObject(Ljava/lang/Object;)V

    .line 165
    invoke-virtual {v5}, Ljava/io/ObjectOutputStream;->flush()V

    .line 166
    invoke-virtual {v5}, Ljava/io/ObjectOutputStream;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    .line 168
    const/4 v6, 0x1

    move-object v4, v5

    .end local v5    # "oos":Ljava/io/ObjectOutputStream;
    .restart local v4    # "oos":Ljava/io/ObjectOutputStream;
    move-object v0, v1

    .line 172
    .end local v1    # "bos":Ljava/io/BufferedOutputStream;
    .restart local v0    # "bos":Ljava/io/BufferedOutputStream;
    :goto_0
    return v6

    .line 169
    :catch_0
    move-exception v2

    .line 170
    .local v2, "e":Ljava/lang/Exception;
    :goto_1
    const/4 v6, 0x0

    goto :goto_0

    .line 169
    .end local v0    # "bos":Ljava/io/BufferedOutputStream;
    .end local v2    # "e":Ljava/lang/Exception;
    .restart local v1    # "bos":Ljava/io/BufferedOutputStream;
    :catch_1
    move-exception v2

    move-object v0, v1

    .end local v1    # "bos":Ljava/io/BufferedOutputStream;
    .restart local v0    # "bos":Ljava/io/BufferedOutputStream;
    goto :goto_1

    .end local v0    # "bos":Ljava/io/BufferedOutputStream;
    .end local v4    # "oos":Ljava/io/ObjectOutputStream;
    .restart local v1    # "bos":Ljava/io/BufferedOutputStream;
    .restart local v5    # "oos":Ljava/io/ObjectOutputStream;
    :catch_2
    move-exception v2

    move-object v4, v5

    .end local v5    # "oos":Ljava/io/ObjectOutputStream;
    .restart local v4    # "oos":Ljava/io/ObjectOutputStream;
    move-object v0, v1

    .end local v1    # "bos":Ljava/io/BufferedOutputStream;
    .restart local v0    # "bos":Ljava/io/BufferedOutputStream;
    goto :goto_1
.end method
