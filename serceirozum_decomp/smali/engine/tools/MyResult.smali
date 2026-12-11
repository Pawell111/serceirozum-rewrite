.class public Lengine/tools/MyResult;
.super Ljava/lang/Object;
.source "MyResult.java"


# instance fields
.field private bitmap:Landroid/graphics/Bitmap;

.field private filebyte:Ljava/io/ByteArrayOutputStream;

.field private headers:[Lorg/apache/http/Header;

.field private responseCode:Ljava/lang/Integer;

.field private result:Ljava/lang/String;

.field private sesionKey:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .prologue
    const/4 v0, 0x0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 11
    iput-object v0, p0, Lengine/tools/MyResult;->result:Ljava/lang/String;

    .line 12
    iput-object v0, p0, Lengine/tools/MyResult;->responseCode:Ljava/lang/Integer;

    .line 15
    iput-object v0, p0, Lengine/tools/MyResult;->sesionKey:Ljava/lang/String;

    .line 16
    iput-object v0, p0, Lengine/tools/MyResult;->filebyte:Ljava/io/ByteArrayOutputStream;

    .line 20
    return-void
.end method


# virtual methods
.method public getBitmap()Landroid/graphics/Bitmap;
    .locals 1

    .prologue
    .line 59
    iget-object v0, p0, Lengine/tools/MyResult;->bitmap:Landroid/graphics/Bitmap;

    return-object v0
.end method

.method public getFilebyte()Ljava/io/ByteArrayOutputStream;
    .locals 1

    .prologue
    .line 71
    iget-object v0, p0, Lengine/tools/MyResult;->filebyte:Ljava/io/ByteArrayOutputStream;

    return-object v0
.end method

.method public getHeaders()[Lorg/apache/http/Header;
    .locals 1

    .prologue
    .line 51
    iget-object v0, p0, Lengine/tools/MyResult;->headers:[Lorg/apache/http/Header;

    return-object v0
.end method

.method public getResponseCode()Ljava/lang/Integer;
    .locals 1

    .prologue
    .line 35
    iget-object v0, p0, Lengine/tools/MyResult;->responseCode:Ljava/lang/Integer;

    return-object v0
.end method

.method public getResult()Ljava/lang/String;
    .locals 1

    .prologue
    .line 27
    iget-object v0, p0, Lengine/tools/MyResult;->result:Ljava/lang/String;

    return-object v0
.end method

.method public getSesionKey()Ljava/lang/String;
    .locals 1

    .prologue
    .line 63
    iget-object v0, p0, Lengine/tools/MyResult;->sesionKey:Ljava/lang/String;

    return-object v0
.end method

.method public setBitmap(Landroid/graphics/Bitmap;)V
    .locals 0
    .param p1, "bitmap"    # Landroid/graphics/Bitmap;

    .prologue
    .line 55
    iput-object p1, p0, Lengine/tools/MyResult;->bitmap:Landroid/graphics/Bitmap;

    .line 56
    return-void
.end method

.method public setFilebyte(Ljava/io/ByteArrayOutputStream;)V
    .locals 0
    .param p1, "filebyte"    # Ljava/io/ByteArrayOutputStream;

    .prologue
    .line 67
    iput-object p1, p0, Lengine/tools/MyResult;->filebyte:Ljava/io/ByteArrayOutputStream;

    .line 68
    return-void
.end method

.method public setHeaders([Lorg/apache/http/Header;)V
    .locals 3
    .param p1, "headers"    # [Lorg/apache/http/Header;

    .prologue
    .line 39
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    array-length v1, p1

    if-lt v0, v1, :cond_0

    .line 46
    iput-object p1, p0, Lengine/tools/MyResult;->headers:[Lorg/apache/http/Header;

    .line 47
    return-void

    .line 41
    :cond_0
    aget-object v1, p1, v0

    invoke-interface {v1}, Lorg/apache/http/Header;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Set-Cookie"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 42
    aget-object v1, p1, v0

    invoke-interface {v1}, Lorg/apache/http/Header;->getValue()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lengine/tools/MyResult;->sesionKey:Ljava/lang/String;

    .line 39
    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method public setResponseCode(Ljava/lang/Integer;)V
    .locals 0
    .param p1, "responseCode"    # Ljava/lang/Integer;

    .prologue
    .line 31
    iput-object p1, p0, Lengine/tools/MyResult;->responseCode:Ljava/lang/Integer;

    .line 32
    return-void
.end method

.method public setResult(Ljava/lang/String;)V
    .locals 0
    .param p1, "result"    # Ljava/lang/String;

    .prologue
    .line 23
    iput-object p1, p0, Lengine/tools/MyResult;->result:Ljava/lang/String;

    .line 24
    return-void
.end method
