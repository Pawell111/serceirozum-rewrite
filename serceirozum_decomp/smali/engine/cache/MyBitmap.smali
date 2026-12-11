.class public Lengine/cache/MyBitmap;
.super Ljava/lang/Object;
.source "MyBitmap.java"


# instance fields
.field public countH:I

.field public countW:I

.field public filename:Ljava/lang/String;

.field public h:I

.field public id:I

.field public resource:I

.field public w:I


# direct methods
.method public constructor <init>(III)V
    .locals 0
    .param p1, "resource"    # I
    .param p2, "countW"    # I
    .param p3, "countH"    # I

    .prologue
    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 8
    iput p1, p0, Lengine/cache/MyBitmap;->resource:I

    .line 9
    iput p2, p0, Lengine/cache/MyBitmap;->countW:I

    .line 10
    iput p3, p0, Lengine/cache/MyBitmap;->countH:I

    .line 11
    return-void
.end method

.method public constructor <init>(IIILjava/lang/Integer;)V
    .locals 0
    .param p1, "resource"    # I
    .param p2, "w"    # I
    .param p3, "h"    # I
    .param p4, "nulll"    # Ljava/lang/Integer;

    .prologue
    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    iput p1, p0, Lengine/cache/MyBitmap;->resource:I

    .line 15
    iput p2, p0, Lengine/cache/MyBitmap;->w:I

    .line 16
    iput p3, p0, Lengine/cache/MyBitmap;->h:I

    .line 17
    return-void
.end method

.method public constructor <init>(IILjava/lang/String;I)V
    .locals 0
    .param p1, "w"    # I
    .param p2, "h"    # I
    .param p3, "filename"    # Ljava/lang/String;
    .param p4, "id"    # I

    .prologue
    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 20
    iput p1, p0, Lengine/cache/MyBitmap;->countW:I

    .line 21
    iput p2, p0, Lengine/cache/MyBitmap;->countH:I

    .line 22
    iput-object p3, p0, Lengine/cache/MyBitmap;->filename:Ljava/lang/String;

    .line 23
    iput p4, p0, Lengine/cache/MyBitmap;->id:I

    .line 24
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;III)V
    .locals 0
    .param p1, "filename"    # Ljava/lang/String;
    .param p2, "id"    # I
    .param p3, "w"    # I
    .param p4, "h"    # I

    .prologue
    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    iput p3, p0, Lengine/cache/MyBitmap;->w:I

    .line 28
    iput p4, p0, Lengine/cache/MyBitmap;->h:I

    .line 29
    iput-object p1, p0, Lengine/cache/MyBitmap;->filename:Ljava/lang/String;

    .line 30
    iput p2, p0, Lengine/cache/MyBitmap;->id:I

    .line 31
    return-void
.end method
