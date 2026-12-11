.class public abstract Lengine/sprite/enemy/EnemyMatrixSprite;
.super Lengine/sprite/bonus/EventColisionSprite;
.source "EnemyMatrixSprite.java"


# instance fields
.field protected matrixUsed:Landroid/graphics/Matrix;


# direct methods
.method public constructor <init>(Landroid/content/Context;IFFII)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "theid"    # I
    .param p3, "posx"    # F
    .param p4, "posy"    # F
    .param p5, "idInVector"    # I
    .param p6, "idStatic"    # I

    .prologue
    .line 14
    invoke-direct/range {p0 .. p6}, Lengine/sprite/bonus/EventColisionSprite;-><init>(Landroid/content/Context;IFFII)V

    .line 16
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, Lengine/sprite/enemy/EnemyMatrixSprite;->matrixUsed:Landroid/graphics/Matrix;

    .line 17
    return-void
.end method


# virtual methods
.method protected initMe()V
    .locals 0

    .prologue
    .line 23
    return-void
.end method

.method public press()V
    .locals 0

    .prologue
    .line 41
    return-void
.end method

.method protected setMatrixLeft()V
    .locals 3

    .prologue
    .line 32
    iget-object v0, p0, Lengine/sprite/enemy/EnemyMatrixSprite;->matrixUsed:Landroid/graphics/Matrix;

    const/high16 v1, -0x40800000    # -1.0f

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Matrix;->setScale(FF)V

    .line 33
    iget-object v1, p0, Lengine/sprite/enemy/EnemyMatrixSprite;->matrixUsed:Landroid/graphics/Matrix;

    invoke-static {}, Lengine/cache/LoadMapBitmap;->getBitmapsSprite()Ljava/util/ArrayList;

    move-result-object v0

    iget v2, p0, Lengine/sprite/enemy/EnemyMatrixSprite;->theid:I

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    iget v2, p0, Lengine/sprite/enemy/EnemyMatrixSprite;->idAnim:I

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0}, Lengine/sprite/enemy/EnemyMatrixSprite;->getX()F

    move-result v2

    add-float/2addr v0, v2

    invoke-virtual {p0}, Lengine/sprite/enemy/EnemyMatrixSprite;->getY()F

    move-result v2

    invoke-virtual {v1, v0, v2}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 34
    return-void
.end method

.method protected setMatrixRight()V
    .locals 3

    .prologue
    const/high16 v1, 0x3f800000    # 1.0f

    .line 37
    iget-object v0, p0, Lengine/sprite/enemy/EnemyMatrixSprite;->matrixUsed:Landroid/graphics/Matrix;

    invoke-virtual {v0, v1, v1}, Landroid/graphics/Matrix;->setScale(FF)V

    .line 38
    iget-object v0, p0, Lengine/sprite/enemy/EnemyMatrixSprite;->matrixUsed:Landroid/graphics/Matrix;

    invoke-virtual {p0}, Lengine/sprite/enemy/EnemyMatrixSprite;->getX()F

    move-result v1

    invoke-virtual {p0}, Lengine/sprite/enemy/EnemyMatrixSprite;->getY()F

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 39
    return-void
.end method

.method protected updateMe(II)V
    .locals 0
    .param p1, "elapsedTime"    # I
    .param p2, "id"    # I

    .prologue
    .line 29
    return-void
.end method
