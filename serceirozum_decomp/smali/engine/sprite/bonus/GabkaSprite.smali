.class public Lengine/sprite/bonus/GabkaSprite;
.super Lengine/sprite/Sprite;
.source "GabkaSprite.java"


# instance fields
.field anim:Lengine/sprite/Animation;


# direct methods
.method public constructor <init>(Landroid/content/Context;IFFII)V
    .locals 0
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "theid"    # I
    .param p3, "posx"    # F
    .param p4, "posy"    # F
    .param p5, "idInVector"    # I
    .param p6, "idSatic"    # I

    .prologue
    .line 16
    invoke-direct/range {p0 .. p6}, Lengine/sprite/Sprite;-><init>(Landroid/content/Context;IFFII)V

    .line 18
    invoke-direct {p0}, Lengine/sprite/bonus/GabkaSprite;->creatAnim()V

    .line 20
    return-void
.end method

.method private creatAnim()V
    .locals 4

    .prologue
    .line 23
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 24
    .local v1, "temp":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    invoke-static {}, Lengine/cache/LoadMapBitmap;->getBitmapsSprite()Ljava/util/ArrayList;

    move-result-object v2

    iget v3, p0, Lengine/sprite/bonus/GabkaSprite;->theid:I

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-lt v0, v2, :cond_0

    .line 27
    new-instance v2, Lengine/sprite/Animation;

    const/16 v3, 0xc8

    invoke-direct {v2, v1, v3}, Lengine/sprite/Animation;-><init>(Ljava/util/ArrayList;I)V

    iput-object v2, p0, Lengine/sprite/bonus/GabkaSprite;->anim:Lengine/sprite/Animation;

    .line 28
    return-void

    .line 25
    :cond_0
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 24
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method


# virtual methods
.method protected initMe()V
    .locals 0

    .prologue
    .line 34
    return-void
.end method

.method protected updateMe(II)V
    .locals 2
    .param p1, "elapsedTime"    # I
    .param p2, "id"    # I

    .prologue
    .line 44
    iget-object v0, p0, Lengine/sprite/bonus/GabkaSprite;->anim:Lengine/sprite/Animation;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Lengine/sprite/Animation;->getNextId(IZ)I

    move-result v0

    iput v0, p0, Lengine/sprite/bonus/GabkaSprite;->idAnim:I

    .line 45
    return-void
.end method
