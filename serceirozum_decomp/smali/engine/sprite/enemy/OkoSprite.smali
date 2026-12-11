.class public Lengine/sprite/enemy/OkoSprite;
.super Lengine/sprite/enemy/EnemySprite;
.source "OkoSprite.java"


# instance fields
.field private look:Z

.field private pressed:Z

.field stand:Lengine/sprite/Animation;

.field stand2:Lengine/sprite/Animation;

.field private time:J

.field private time2:I


# direct methods
.method public constructor <init>(Landroid/content/Context;IFFIILjava/lang/Integer;)V
    .locals 7
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "theid"    # I
    .param p3, "posx"    # F
    .param p4, "posy"    # F
    .param p5, "idVector"    # I
    .param p6, "idSatic"    # I
    .param p7, "idStaticEvent"    # Ljava/lang/Integer;

    .prologue
    const/16 v6, 0x64

    const/4 v5, 0x1

    const/4 v4, 0x0

    .line 28
    invoke-direct/range {p0 .. p6}, Lengine/sprite/enemy/EnemySprite;-><init>(Landroid/content/Context;IFFII)V

    .line 15
    iput-boolean v4, p0, Lengine/sprite/enemy/OkoSprite;->pressed:Z

    .line 17
    const-wide/16 v2, 0x0

    iput-wide v2, p0, Lengine/sprite/enemy/OkoSprite;->time:J

    .line 22
    iput v4, p0, Lengine/sprite/enemy/OkoSprite;->time2:I

    .line 30
    new-array v2, v5, [I

    invoke-virtual {p7}, Ljava/lang/Integer;->intValue()I

    move-result v3

    aput v3, v2, v4

    iput-object v2, p0, Lengine/sprite/enemy/OkoSprite;->idStaticEvent:[I

    .line 32
    invoke-virtual {p0}, Lengine/sprite/enemy/OkoSprite;->initMe()V

    .line 33
    iput-boolean v4, p0, Lengine/sprite/enemy/OkoSprite;->pressed:Z

    .line 35
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 36
    .local v0, "tempstand":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 37
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 38
    const/4 v2, 0x2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 39
    const/4 v2, 0x3

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 40
    const/4 v2, 0x4

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 41
    const/4 v2, 0x5

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 42
    const/4 v2, 0x6

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 43
    const/4 v2, 0x7

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 44
    const/16 v2, 0x8

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 45
    const/16 v2, 0x9

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 46
    new-instance v2, Lengine/sprite/Animation;

    invoke-direct {v2, v0, v6}, Lengine/sprite/Animation;-><init>(Ljava/util/ArrayList;I)V

    iput-object v2, p0, Lengine/sprite/enemy/OkoSprite;->stand:Lengine/sprite/Animation;

    .line 48
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 49
    .local v1, "tempstand2":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    const/16 v2, 0xa

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 50
    const/16 v2, 0xb

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 51
    const/16 v2, 0xc

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 52
    const/16 v2, 0xd

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 53
    const/16 v2, 0xe

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 54
    const/16 v2, 0xf

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 55
    const/16 v2, 0x10

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 56
    const/16 v2, 0x11

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 57
    const/16 v2, 0x12

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 58
    const/16 v2, 0x13

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 59
    const/16 v2, 0x14

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 60
    const/16 v2, 0x15

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 61
    const/16 v2, 0x16

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 62
    const/16 v2, 0x17

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 63
    const/16 v2, 0x18

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 64
    const/16 v2, 0x19

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 65
    const/16 v2, 0x1a

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 66
    const/16 v2, 0x1b

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 67
    const/16 v2, 0x1c

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 68
    const/16 v2, 0x1d

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 69
    new-instance v2, Lengine/sprite/Animation;

    invoke-direct {v2, v1, v6}, Lengine/sprite/Animation;-><init>(Ljava/util/ArrayList;I)V

    iput-object v2, p0, Lengine/sprite/enemy/OkoSprite;->stand2:Lengine/sprite/Animation;

    .line 71
    return-void
.end method


# virtual methods
.method protected actionColisionDown(IIII)V
    .locals 0
    .param p1, "id"    # I
    .param p2, "elapsedTime"    # I
    .param p3, "x"    # I
    .param p4, "y"    # I

    .prologue
    .line 142
    return-void
.end method

.method protected actionColisionUp(IIII)V
    .locals 0
    .param p1, "id"    # I
    .param p2, "elapsedTime"    # I
    .param p3, "x"    # I
    .param p4, "y"    # I

    .prologue
    .line 139
    return-void
.end method

.method protected actionColisonLeft(IIII)V
    .locals 0
    .param p1, "id"    # I
    .param p2, "elapsedTime"    # I
    .param p3, "x"    # I
    .param p4, "y"    # I

    .prologue
    .line 133
    return-void
.end method

.method protected actionColisonRight(IIII)V
    .locals 0
    .param p1, "id"    # I
    .param p2, "elapsedTime"    # I
    .param p3, "x"    # I
    .param p4, "y"    # I

    .prologue
    .line 136
    return-void
.end method

.method protected drawMe(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V
    .locals 3
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "paint"    # Landroid/graphics/Paint;

    .prologue
    .line 145
    .line 146
    invoke-static {}, Lengine/cache/LoadMapBitmap;->getBitmapsSprite()Ljava/util/ArrayList;

    move-result-object v0

    iget v1, p0, Lengine/sprite/enemy/OkoSprite;->theid:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    iget v1, p0, Lengine/sprite/enemy/OkoSprite;->idAnim:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    .line 147
    invoke-virtual {p0}, Lengine/sprite/enemy/OkoSprite;->getX()F

    move-result v1

    invoke-virtual {p0}, Lengine/sprite/enemy/OkoSprite;->getY()F

    move-result v2

    .line 145
    invoke-virtual {p1, v0, v1, v2, p2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 149
    return-void
.end method

.method protected initMe()V
    .locals 2

    .prologue
    .line 89
    iget v0, p0, Lengine/sprite/enemy/OkoSprite;->width:F

    iget v1, p0, Lengine/sprite/enemy/OkoSprite;->height:F

    invoke-virtual {p0, v0, v1}, Lengine/sprite/enemy/OkoSprite;->setColisionWHSprite(FF)V

    .line 90
    iget v0, p0, Lengine/sprite/enemy/OkoSprite;->width:F

    iget v1, p0, Lengine/sprite/enemy/OkoSprite;->height:F

    invoke-virtual {p0, v0, v1}, Lengine/sprite/enemy/OkoSprite;->setColisionWH(FF)V

    .line 91
    iget v0, p0, Lengine/sprite/enemy/OkoSprite;->width:F

    iget v1, p0, Lengine/sprite/enemy/OkoSprite;->height:F

    invoke-virtual {p0, v0, v1}, Lengine/sprite/enemy/OkoSprite;->setWH(FF)V

    .line 92
    return-void
.end method

.method public press()V
    .locals 1

    .prologue
    .line 83
    const/4 v0, 0x1

    iput-boolean v0, p0, Lengine/sprite/enemy/OkoSprite;->pressed:Z

    .line 85
    return-void
.end method

.method protected startColision(I)V
    .locals 0
    .param p1, "elapsedTime"    # I

    .prologue
    .line 130
    return-void
.end method

.method protected updateMe(II)V
    .locals 6
    .param p1, "elapsedTime"    # I
    .param p2, "id"    # I

    .prologue
    const/4 v5, 0x1

    const/4 v4, 0x0

    .line 96
    iget-wide v0, p0, Lengine/sprite/enemy/OkoSprite;->time:J

    int-to-long v2, p1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lengine/sprite/enemy/OkoSprite;->time:J

    .line 97
    iget-wide v0, p0, Lengine/sprite/enemy/OkoSprite;->time:J

    const-wide/16 v2, 0x2328

    cmp-long v0, v0, v2

    if-lez v0, :cond_3

    .line 98
    iget-object v0, p0, Lengine/sprite/enemy/OkoSprite;->stand2:Lengine/sprite/Animation;

    invoke-virtual {v0, p1, v4}, Lengine/sprite/Animation;->getNextId(IZ)I

    move-result v0

    iput v0, p0, Lengine/sprite/enemy/OkoSprite;->idAnim:I

    .line 99
    const/16 v0, 0x1d

    iget v1, p0, Lengine/sprite/enemy/OkoSprite;->idAnim:I

    if-ne v0, v1, :cond_0

    .line 100
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lengine/sprite/enemy/OkoSprite;->time:J

    .line 101
    iget-object v0, p0, Lengine/sprite/enemy/OkoSprite;->stand2:Lengine/sprite/Animation;

    invoke-virtual {v0}, Lengine/sprite/Animation;->reset()V

    .line 107
    :cond_0
    :goto_0
    iget-boolean v0, p0, Lengine/sprite/enemy/OkoSprite;->pressed:Z

    if-eqz v0, :cond_1

    .line 108
    sput-boolean v5, Lengine/map/TiledMap;->pauseAction:Z

    .line 110
    iget-object v0, p0, Lengine/sprite/enemy/OkoSprite;->Event:Lengine/sprite/Sprite;

    check-cast v0, Lengine/sprite/enemy/OkoSprite;

    iput-boolean v5, v0, Lengine/sprite/enemy/OkoSprite;->look:Z

    .line 111
    iput-boolean v4, p0, Lengine/sprite/enemy/OkoSprite;->pressed:Z

    .line 112
    iget-object v0, p0, Lengine/sprite/enemy/OkoSprite;->Event:Lengine/sprite/Sprite;

    invoke-static {v0}, Lengine/map/TiledMap;->centerScreenToPlayerUpdate(Lengine/sprite/Sprite;)V

    .line 117
    :cond_1
    iget-boolean v0, p0, Lengine/sprite/enemy/OkoSprite;->look:Z

    if-eqz v0, :cond_2

    .line 118
    iget v0, p0, Lengine/sprite/enemy/OkoSprite;->time2:I

    add-int/2addr v0, p1

    iput v0, p0, Lengine/sprite/enemy/OkoSprite;->time2:I

    .line 119
    invoke-static {p2}, Lengine/map/TiledMap;->centerScreenToPlayerUpdate(I)V

    .line 120
    iget v0, p0, Lengine/sprite/enemy/OkoSprite;->time2:I

    const/16 v1, 0xbb8

    if-le v0, v1, :cond_2

    .line 121
    sput-boolean v4, Lengine/map/TiledMap;->pauseAction:Z

    .line 122
    iput v4, p0, Lengine/sprite/enemy/OkoSprite;->time2:I

    .line 123
    iput-boolean v4, p0, Lengine/sprite/enemy/OkoSprite;->look:Z

    .line 127
    :cond_2
    return-void

    .line 104
    :cond_3
    iget-object v0, p0, Lengine/sprite/enemy/OkoSprite;->stand:Lengine/sprite/Animation;

    invoke-virtual {v0, p1, v4}, Lengine/sprite/Animation;->getNextId(IZ)I

    move-result v0

    iput v0, p0, Lengine/sprite/enemy/OkoSprite;->idAnim:I

    goto :goto_0
.end method
