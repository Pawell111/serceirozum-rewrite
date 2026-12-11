.class public Lengine/cache/SpriteDef;
.super Ljava/lang/Object;
.source "SpriteDef.java"


# instance fields
.field align:Ljava/lang/Integer;

.field countFrameH:Ljava/lang/Integer;

.field countFrameW:Ljava/lang/Integer;

.field file:Ljava/lang/String;

.field id:Ljava/lang/Integer;


# direct methods
.method public constructor <init>()V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    iput-object v1, p0, Lengine/cache/SpriteDef;->id:Ljava/lang/Integer;

    const/16 v0, 0x11

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lengine/cache/SpriteDef;->align:Ljava/lang/Integer;

    iput-object v1, p0, Lengine/cache/SpriteDef;->countFrameW:Ljava/lang/Integer;

    iput-object v1, p0, Lengine/cache/SpriteDef;->countFrameH:Ljava/lang/Integer;

    .line 5
    iput-object v1, p0, Lengine/cache/SpriteDef;->file:Ljava/lang/String;

    .line 3
    return-void
.end method
