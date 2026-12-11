.class public Lengine/sprite/bonus/TrampolinaSprite;
.super Lengine/sprite/bonus/EventSprite;
.source "TrampolinaSprite.java"


# instance fields
.field private anim:Lengine/sprite/Animation;

.field private pressed:Z

.field private time:I


# direct methods
.method public constructor <init>(Landroid/content/Context;IFFII)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "theid"    # I
    .param p3, "posx"    # F
    .param p4, "posy"    # F
    .param p5, "idVector"    # I
    .param p6, "idSatic"    # I

    .prologue
    .line 20
    invoke-direct/range {p0 .. p6}, Lengine/sprite/bonus/EventSprite;-><init>(Landroid/content/Context;IFFII)V

    .line 13
    const/4 v0, 0x0

    iput-boolean v0, p0, Lengine/sprite/bonus/TrampolinaSprite;->pressed:Z

    .line 23
    invoke-virtual {p0}, Lengine/sprite/bonus/TrampolinaSprite;->initMe()V

    .line 24
    invoke-direct {p0}, Lengine/sprite/bonus/TrampolinaSprite;->creatAnim()V

    .line 26
    return-void
.end method

.method private creatAnim()V
    .locals 4

    .prologue
    .line 29
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 30
    .local v1, "temp":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    invoke-static {}, Lengine/cache/LoadMapBitmap;->getBitmapsSprite()Ljava/util/ArrayList;

    move-result-object v2

    iget v3, p0, Lengine/sprite/bonus/TrampolinaSprite;->theid:I

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-lt v0, v2, :cond_0

    .line 33
    invoke-static {}, Lengine/cache/LoadMapBitmap;->getBitmapsSprite()Ljava/util/ArrayList;

    move-result-object v2

    iget v3, p0, Lengine/sprite/bonus/TrampolinaSprite;->theid:I

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v0, v2, -0x1

    :goto_1
    if-gez v0, :cond_1

    .line 36
    new-instance v2, Lengine/sprite/Animation;

    const/16 v3, 0x50

    invoke-direct {v2, v1, v3}, Lengine/sprite/Animation;-><init>(Ljava/util/ArrayList;I)V

    iput-object v2, p0, Lengine/sprite/bonus/TrampolinaSprite;->anim:Lengine/sprite/Animation;

    .line 37
    return-void

    .line 31
    :cond_0
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 30
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 34
    :cond_1
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 33
    add-int/lit8 v0, v0, -0x1

    goto :goto_1
.end method


# virtual methods
.method protected initMe()V
    .locals 2

    .prologue
    .line 48
    iget v0, p0, Lengine/sprite/bonus/TrampolinaSprite;->width:F

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    iget v1, p0, Lengine/sprite/bonus/TrampolinaSprite;->height:F

    invoke-virtual {p0, v0, v1}, Lengine/sprite/bonus/TrampolinaSprite;->setColisionWHSprite(FF)V

    .line 49
    iget v0, p0, Lengine/sprite/bonus/TrampolinaSprite;->width:F

    const/high16 v1, 0x40800000    # 4.0f

    div-float/2addr v0, v1

    iput v0, p0, Lengine/sprite/bonus/TrampolinaSprite;->colisionDestXSprite:F

    .line 50
    const/4 v0, 0x2

    iput v0, p0, Lengine/sprite/bonus/TrampolinaSprite;->idAnim:I

    .line 51
    return-void
.end method

.method public press()V
    .locals 1

    .prologue
    .line 41
    const/4 v0, 0x1

    iput-boolean v0, p0, Lengine/sprite/bonus/TrampolinaSprite;->pressed:Z

    .line 43
    return-void
.end method

.method protected updateMe(II)V
    .locals 3
    .param p1, "elapsedTime"    # I
    .param p2, "id"    # I

    .prologue
    const/4 v2, 0x0

    .line 56
    iget-boolean v0, p0, Lengine/sprite/bonus/TrampolinaSprite;->pressed:Z

    if-eqz v0, :cond_1

    .line 57
    iget-object v0, p0, Lengine/sprite/bonus/TrampolinaSprite;->anim:Lengine/sprite/Animation;

    const/4 v1, 0x1

    invoke-virtual {v0, p1, v1}, Lengine/sprite/Animation;->getBackId(IZ)I

    move-result v0

    iput v0, p0, Lengine/sprite/bonus/TrampolinaSprite;->idAnim:I

    .line 64
    iget v0, p0, Lengine/sprite/bonus/TrampolinaSprite;->time:I

    add-int/2addr v0, p1

    iput v0, p0, Lengine/sprite/bonus/TrampolinaSprite;->time:I

    .line 65
    iget v0, p0, Lengine/sprite/bonus/TrampolinaSprite;->time:I

    const/16 v1, 0x1f4

    if-le v0, v1, :cond_0

    .line 66
    iput-boolean v2, p0, Lengine/sprite/bonus/TrampolinaSprite;->pressed:Z

    .line 67
    iput v2, p0, Lengine/sprite/bonus/TrampolinaSprite;->time:I

    .line 80
    :cond_0
    :goto_0
    return-void

    .line 76
    :cond_1
    iput v2, p0, Lengine/sprite/bonus/TrampolinaSprite;->time:I

    .line 77
    const/4 v0, 0x2

    iput v0, p0, Lengine/sprite/bonus/TrampolinaSprite;->idAnim:I

    goto :goto_0
.end method
