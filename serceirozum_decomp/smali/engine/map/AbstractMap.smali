.class public abstract Lengine/map/AbstractMap;
.super Ljava/lang/Object;
.source "AbstractMap.java"


# static fields
.field public static TimeMap:J

.field public static maskVector:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Ljava/util/ArrayList",
            "<",
            "Lengine/sprite/Tiled;",
            ">;>;"
        }
    .end annotation
.end field

.field public static pxM:F

.field public static pyM:F

.field public static spritesForRemove:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Lengine/sprite/Sprite;",
            ">;"
        }
    .end annotation
.end field

.field public static spritesVector:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Lengine/sprite/Sprite;",
            ">;"
        }
    .end annotation
.end field

.field public static spritesVectorErasable:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Lengine/sprite/Sprite;",
            ">;"
        }
    .end annotation
.end field

.field public static startMapY:I

.field public static startMapYTouch:I

.field public static tiledsVector:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Ljava/util/ArrayList",
            "<",
            "Lengine/sprite/Tiled;",
            ">;>;"
        }
    .end annotation
.end field

.field public static touchAction:Ljava/lang/Integer;


# instance fields
.field protected background:Lengine/map/IBackground;

.field protected delegate:Lengine/map/IMapDelegate;

.field public gameManager:Lengine/game/logic/GameManager;

.field protected height:I

.field private level:I

.field protected mapOffsetX:I

.field protected mapOffsetY:I

.field protected name:Ljava/lang/String;

.field protected width:I


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .prologue
    const/4 v3, 0x0

    const/4 v2, 0x0

    .line 33
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lengine/map/AbstractMap;->spritesVector:Ljava/util/ArrayList;

    .line 34
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lengine/map/AbstractMap;->spritesVectorErasable:Ljava/util/ArrayList;

    .line 35
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lengine/map/AbstractMap;->spritesForRemove:Ljava/util/ArrayList;

    .line 37
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lengine/map/AbstractMap;->tiledsVector:Ljava/util/ArrayList;

    .line 38
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lengine/map/AbstractMap;->maskVector:Ljava/util/ArrayList;

    .line 39
    const-wide/16 v0, 0x0

    sput-wide v0, Lengine/map/AbstractMap;->TimeMap:J

    .line 41
    sput v3, Lengine/map/AbstractMap;->pxM:F

    .line 42
    sput v3, Lengine/map/AbstractMap;->pyM:F

    .line 44
    sput v2, Lengine/map/AbstractMap;->startMapY:I

    sput v2, Lengine/map/AbstractMap;->startMapYTouch:I

    .line 46
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    sput-object v0, Lengine/map/AbstractMap;->touchAction:Ljava/lang/Integer;

    return-void
.end method

.method public constructor <init>(I)V
    .locals 4
    .param p1, "level"    # I

    .prologue
    const/4 v0, 0x0

    const/4 v3, 0x0

    const/4 v2, 0x0

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    iput-object v0, p0, Lengine/map/AbstractMap;->background:Lengine/map/IBackground;

    .line 23
    iput-object v0, p0, Lengine/map/AbstractMap;->gameManager:Lengine/game/logic/GameManager;

    .line 29
    iput v2, p0, Lengine/map/AbstractMap;->mapOffsetX:I

    .line 30
    iput v2, p0, Lengine/map/AbstractMap;->mapOffsetY:I

    .line 52
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "map"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ".MAP"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lengine/map/AbstractMap;->name:Ljava/lang/String;

    .line 53
    iput p1, p0, Lengine/map/AbstractMap;->level:I

    .line 54
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lengine/map/AbstractMap;->spritesVector:Ljava/util/ArrayList;

    .line 55
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lengine/map/AbstractMap;->tiledsVector:Ljava/util/ArrayList;

    .line 56
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lengine/map/AbstractMap;->maskVector:Ljava/util/ArrayList;

    .line 57
    sput v3, Lengine/map/AbstractMap;->pxM:F

    .line 58
    sput v3, Lengine/map/AbstractMap;->pyM:F

    .line 59
    sput v2, Lengine/map/AbstractMap;->startMapY:I

    .line 60
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    sput-object v0, Lengine/map/AbstractMap;->touchAction:Ljava/lang/Integer;

    .line 61
    const-wide/16 v0, 0x0

    sput-wide v0, Lengine/map/AbstractMap;->TimeMap:J

    .line 62
    return-void
.end method


# virtual methods
.method public clear()V
    .locals 1

    .prologue
    .line 82
    sget-object v0, Lengine/map/AbstractMap;->spritesVector:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 83
    sget-object v0, Lengine/map/AbstractMap;->spritesVectorErasable:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 84
    sget-object v0, Lengine/map/AbstractMap;->spritesForRemove:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 85
    return-void
.end method

.method public final draw(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V
    .locals 0
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "paint"    # Landroid/graphics/Paint;

    .prologue
    .line 78
    invoke-virtual {p0, p1, p2}, Lengine/map/AbstractMap;->drawMe(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V

    .line 79
    return-void
.end method

.method protected abstract drawMe(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V
.end method

.method public getHeight()I
    .locals 1

    .prologue
    .line 93
    iget v0, p0, Lengine/map/AbstractMap;->height:I

    return v0
.end method

.method public getLevel()I
    .locals 1

    .prologue
    .line 105
    iget v0, p0, Lengine/map/AbstractMap;->level:I

    return v0
.end method

.method public getWidth()I
    .locals 1

    .prologue
    .line 89
    iget v0, p0, Lengine/map/AbstractMap;->width:I

    return v0
.end method

.method public abstract load(Landroid/content/Context;)V
.end method

.method public setBackground(Lengine/map/IBackground;)V
    .locals 0
    .param p1, "background"    # Lengine/map/IBackground;

    .prologue
    .line 101
    iput-object p1, p0, Lengine/map/AbstractMap;->background:Lengine/map/IBackground;

    .line 102
    return-void
.end method

.method public setDelegate(Lengine/map/IMapDelegate;)V
    .locals 0
    .param p1, "delegate"    # Lengine/map/IMapDelegate;

    .prologue
    .line 97
    iput-object p1, p0, Lengine/map/AbstractMap;->delegate:Lengine/map/IMapDelegate;

    .line 98
    return-void
.end method

.method public update(I)V
    .locals 2
    .param p1, "elapsedTime"    # I

    .prologue
    .line 71
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    sget-object v1, Lengine/map/AbstractMap;->spritesVector:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lt v0, v1, :cond_0

    .line 74
    return-void

    .line 72
    :cond_0
    sget-object v1, Lengine/map/AbstractMap;->spritesVector:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lengine/sprite/Sprite;

    invoke-virtual {v1, p1, v0}, Lengine/sprite/Sprite;->update(II)V

    .line 71
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method
