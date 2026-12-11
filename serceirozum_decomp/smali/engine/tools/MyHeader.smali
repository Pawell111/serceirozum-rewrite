.class public Lengine/tools/MyHeader;
.super Ljava/lang/Object;
.source "MyHeader.java"


# instance fields
.field private bitmap:[Landroid/graphics/Bitmap;

.field private contentLength:Ljava/lang/String;

.field private contentPlus:[[Ljava/lang/String;

.field private contentType:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .param p1, "contentType"    # Ljava/lang/String;
    .param p2, "contentLength"    # Ljava/lang/String;

    .prologue
    const/4 v0, 0x0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 7
    iput-object v0, p0, Lengine/tools/MyHeader;->contentType:Ljava/lang/String;

    .line 8
    iput-object v0, p0, Lengine/tools/MyHeader;->contentLength:Ljava/lang/String;

    .line 9
    iput-object v0, p0, Lengine/tools/MyHeader;->contentPlus:[[Ljava/lang/String;

    .line 10
    iput-object v0, p0, Lengine/tools/MyHeader;->bitmap:[Landroid/graphics/Bitmap;

    .line 13
    invoke-virtual {p0, p1}, Lengine/tools/MyHeader;->setContentType(Ljava/lang/String;)V

    .line 14
    invoke-virtual {p0, p2}, Lengine/tools/MyHeader;->setContentLength(Ljava/lang/String;)V

    .line 15
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;[[Ljava/lang/String;)V
    .locals 1
    .param p1, "contentType"    # Ljava/lang/String;
    .param p2, "contentLength"    # Ljava/lang/String;
    .param p3, "contentPlus"    # [[Ljava/lang/String;

    .prologue
    const/4 v0, 0x0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 7
    iput-object v0, p0, Lengine/tools/MyHeader;->contentType:Ljava/lang/String;

    .line 8
    iput-object v0, p0, Lengine/tools/MyHeader;->contentLength:Ljava/lang/String;

    .line 9
    iput-object v0, p0, Lengine/tools/MyHeader;->contentPlus:[[Ljava/lang/String;

    .line 10
    iput-object v0, p0, Lengine/tools/MyHeader;->bitmap:[Landroid/graphics/Bitmap;

    .line 18
    invoke-virtual {p0, p1}, Lengine/tools/MyHeader;->setContentType(Ljava/lang/String;)V

    .line 19
    invoke-virtual {p0, p2}, Lengine/tools/MyHeader;->setContentLength(Ljava/lang/String;)V

    .line 20
    invoke-virtual {p0, p3}, Lengine/tools/MyHeader;->setContentPlus([[Ljava/lang/String;)V

    .line 21
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;[[Ljava/lang/String;[Landroid/graphics/Bitmap;)V
    .locals 1
    .param p1, "contentType"    # Ljava/lang/String;
    .param p2, "contentLength"    # Ljava/lang/String;
    .param p3, "contentPlus"    # [[Ljava/lang/String;
    .param p4, "bitmap"    # [Landroid/graphics/Bitmap;

    .prologue
    const/4 v0, 0x0

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 7
    iput-object v0, p0, Lengine/tools/MyHeader;->contentType:Ljava/lang/String;

    .line 8
    iput-object v0, p0, Lengine/tools/MyHeader;->contentLength:Ljava/lang/String;

    .line 9
    iput-object v0, p0, Lengine/tools/MyHeader;->contentPlus:[[Ljava/lang/String;

    .line 10
    iput-object v0, p0, Lengine/tools/MyHeader;->bitmap:[Landroid/graphics/Bitmap;

    .line 24
    invoke-virtual {p0, p1}, Lengine/tools/MyHeader;->setContentType(Ljava/lang/String;)V

    .line 25
    invoke-virtual {p0, p2}, Lengine/tools/MyHeader;->setContentLength(Ljava/lang/String;)V

    .line 26
    invoke-virtual {p0, p3}, Lengine/tools/MyHeader;->setContentPlus([[Ljava/lang/String;)V

    .line 27
    invoke-virtual {p0, p4}, Lengine/tools/MyHeader;->setBitmap([Landroid/graphics/Bitmap;)V

    .line 28
    return-void
.end method


# virtual methods
.method public getBitmap()[Landroid/graphics/Bitmap;
    .locals 1

    .prologue
    .line 59
    iget-object v0, p0, Lengine/tools/MyHeader;->bitmap:[Landroid/graphics/Bitmap;

    return-object v0
.end method

.method public getContentLength()Ljava/lang/String;
    .locals 1

    .prologue
    .line 43
    iget-object v0, p0, Lengine/tools/MyHeader;->contentLength:Ljava/lang/String;

    return-object v0
.end method

.method public getContentPlus()[[Ljava/lang/String;
    .locals 1

    .prologue
    .line 51
    iget-object v0, p0, Lengine/tools/MyHeader;->contentPlus:[[Ljava/lang/String;

    return-object v0
.end method

.method public getContentType()Ljava/lang/String;
    .locals 1

    .prologue
    .line 35
    iget-object v0, p0, Lengine/tools/MyHeader;->contentType:Ljava/lang/String;

    return-object v0
.end method

.method public setBitmap([Landroid/graphics/Bitmap;)V
    .locals 0
    .param p1, "bitmap"    # [Landroid/graphics/Bitmap;

    .prologue
    .line 55
    iput-object p1, p0, Lengine/tools/MyHeader;->bitmap:[Landroid/graphics/Bitmap;

    .line 56
    return-void
.end method

.method public setContentLength(Ljava/lang/String;)V
    .locals 0
    .param p1, "contentLength"    # Ljava/lang/String;

    .prologue
    .line 39
    iput-object p1, p0, Lengine/tools/MyHeader;->contentLength:Ljava/lang/String;

    .line 40
    return-void
.end method

.method public setContentPlus([[Ljava/lang/String;)V
    .locals 0
    .param p1, "contentPlus"    # [[Ljava/lang/String;

    .prologue
    .line 47
    iput-object p1, p0, Lengine/tools/MyHeader;->contentPlus:[[Ljava/lang/String;

    .line 48
    return-void
.end method

.method public setContentType(Ljava/lang/String;)V
    .locals 0
    .param p1, "contentType"    # Ljava/lang/String;

    .prologue
    .line 31
    iput-object p1, p0, Lengine/tools/MyHeader;->contentType:Ljava/lang/String;

    .line 32
    return-void
.end method
