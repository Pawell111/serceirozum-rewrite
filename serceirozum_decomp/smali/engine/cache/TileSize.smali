.class public Lengine/cache/TileSize;
.super Ljava/lang/Object;
.source "TileSize.java"


# instance fields
.field public big:Ljava/lang/Integer;

.field public medium:Ljava/lang/Integer;

.field public small:Ljava/lang/Integer;

.field public vsmall:Ljava/lang/Integer;


# direct methods
.method public constructor <init>()V
    .locals 1

    .prologue
    const/4 v0, 0x0

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    iput-object v0, p0, Lengine/cache/TileSize;->big:Ljava/lang/Integer;

    iput-object v0, p0, Lengine/cache/TileSize;->medium:Ljava/lang/Integer;

    iput-object v0, p0, Lengine/cache/TileSize;->small:Ljava/lang/Integer;

    iput-object v0, p0, Lengine/cache/TileSize;->vsmall:Ljava/lang/Integer;

    .line 3
    return-void
.end method
