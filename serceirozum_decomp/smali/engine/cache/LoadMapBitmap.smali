.class public Lengine/cache/LoadMapBitmap;
.super Ljava/lang/Object;
.source "LoadMapBitmap.java"


# static fields
.field private static align:Ljava/lang/Integer;

.field private static arrayBitmapsMap:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private static arrayBitmapsSprite:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Ljava/util/ArrayList",
            "<",
            "Landroid/graphics/Bitmap;",
            ">;>;"
        }
    .end annotation
.end field

.field private static arrayIDMap:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static background:Landroid/graphics/Bitmap;

.field private static id:I

.field public static idCzajnikRight:Ljava/lang/Integer;

.field public static idKeyMiniCzerwony:Ljava/lang/Integer;

.field public static idKeyMiniNiebieski:Ljava/lang/Integer;

.field public static idKeyMiniZielony:Ljava/lang/Integer;

.field public static idKeyMiniZolty:Ljava/lang/Integer;

.field public static idLaptopm:Ljava/lang/Integer;

.field public static idLina:Ljava/lang/Integer;

.field public static idSluzu:Ljava/lang/Integer;

.field public static idStrzalaFire:Ljava/lang/Integer;

.field public static idStrzalaJajo:Ljava/lang/Integer;

.field public static idWykalaczka_pion:Ljava/lang/Integer;

.field public static idWykalaczka_poziom:Ljava/lang/Integer;

.field public static idZeroMini:Ljava/lang/Integer;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    const/4 v0, 0x0

    .line 16
    sput-object v0, Lengine/cache/LoadMapBitmap;->arrayBitmapsSprite:Ljava/util/ArrayList;

    .line 17
    sput-object v0, Lengine/cache/LoadMapBitmap;->arrayBitmapsMap:Ljava/util/ArrayList;

    .line 18
    sput-object v0, Lengine/cache/LoadMapBitmap;->arrayIDMap:Ljava/util/ArrayList;

    .line 19
    sput-object v0, Lengine/cache/LoadMapBitmap;->background:Landroid/graphics/Bitmap;

    .line 21
    sput-object v0, Lengine/cache/LoadMapBitmap;->idStrzalaFire:Ljava/lang/Integer;

    sput-object v0, Lengine/cache/LoadMapBitmap;->idStrzalaJajo:Ljava/lang/Integer;

    sput-object v0, Lengine/cache/LoadMapBitmap;->idSluzu:Ljava/lang/Integer;

    sput-object v0, Lengine/cache/LoadMapBitmap;->idWykalaczka_pion:Ljava/lang/Integer;

    sput-object v0, Lengine/cache/LoadMapBitmap;->idWykalaczka_poziom:Ljava/lang/Integer;

    sput-object v0, Lengine/cache/LoadMapBitmap;->idLina:Ljava/lang/Integer;

    sput-object v0, Lengine/cache/LoadMapBitmap;->idLaptopm:Ljava/lang/Integer;

    sput-object v0, Lengine/cache/LoadMapBitmap;->idCzajnikRight:Ljava/lang/Integer;

    sput-object v0, Lengine/cache/LoadMapBitmap;->idZeroMini:Ljava/lang/Integer;

    .line 22
    sput-object v0, Lengine/cache/LoadMapBitmap;->idKeyMiniCzerwony:Ljava/lang/Integer;

    .line 23
    sput-object v0, Lengine/cache/LoadMapBitmap;->idKeyMiniZielony:Ljava/lang/Integer;

    .line 24
    sput-object v0, Lengine/cache/LoadMapBitmap;->idKeyMiniNiebieski:Ljava/lang/Integer;

    .line 25
    sput-object v0, Lengine/cache/LoadMapBitmap;->idKeyMiniZolty:Ljava/lang/Integer;

    .line 544
    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .prologue
    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static clear()V
    .locals 6

    .prologue
    const/4 v5, 0x0

    .line 39
    sget-object v2, Lengine/cache/LoadMapBitmap;->arrayBitmapsSprite:Ljava/util/ArrayList;

    if-eqz v2, :cond_0

    .line 41
    sget-object v2, Lengine/cache/LoadMapBitmap;->arrayBitmapsSprite:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    .local v1, "bitmapsList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/graphics/Bitmap;>;"
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_4

    .line 47
    sget-object v2, Lengine/cache/LoadMapBitmap;->arrayBitmapsSprite:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    .line 48
    sput-object v5, Lengine/cache/LoadMapBitmap;->arrayBitmapsSprite:Ljava/util/ArrayList;

    .line 51
    :cond_0
    sget-object v2, Lengine/cache/LoadMapBitmap;->arrayBitmapsMap:Ljava/util/ArrayList;

    if-eqz v2, :cond_1

    .line 53
    sget-object v2, Lengine/cache/LoadMapBitmap;->arrayBitmapsMap:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_6

    .line 56
    sget-object v2, Lengine/cache/LoadMapBitmap;->arrayBitmapsMap:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    .line 57
    sput-object v5, Lengine/cache/LoadMapBitmap;->arrayBitmapsMap:Ljava/util/ArrayList;

    .line 60
    :cond_1
    sget-object v2, Lengine/cache/LoadMapBitmap;->arrayIDMap:Ljava/util/ArrayList;

    if-eqz v2, :cond_2

    .line 62
    sget-object v2, Lengine/cache/LoadMapBitmap;->arrayIDMap:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    .line 63
    sput-object v5, Lengine/cache/LoadMapBitmap;->arrayIDMap:Ljava/util/ArrayList;

    .line 66
    :cond_2
    sget-object v2, Lengine/cache/LoadMapBitmap;->background:Landroid/graphics/Bitmap;

    if-eqz v2, :cond_3

    .line 68
    sget-object v2, Lengine/cache/LoadMapBitmap;->background:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->recycle()V

    .line 69
    sput-object v5, Lengine/cache/LoadMapBitmap;->background:Landroid/graphics/Bitmap;

    .line 73
    :cond_3
    sput-object v5, Lengine/cache/LoadMapBitmap;->idStrzalaFire:Ljava/lang/Integer;

    .line 74
    sput-object v5, Lengine/cache/LoadMapBitmap;->idStrzalaJajo:Ljava/lang/Integer;

    .line 75
    sput-object v5, Lengine/cache/LoadMapBitmap;->idSluzu:Ljava/lang/Integer;

    .line 76
    sput-object v5, Lengine/cache/LoadMapBitmap;->idWykalaczka_pion:Ljava/lang/Integer;

    .line 77
    sput-object v5, Lengine/cache/LoadMapBitmap;->idWykalaczka_poziom:Ljava/lang/Integer;

    .line 78
    sput-object v5, Lengine/cache/LoadMapBitmap;->idLina:Ljava/lang/Integer;

    .line 79
    sput-object v5, Lengine/cache/LoadMapBitmap;->idLaptopm:Ljava/lang/Integer;

    .line 81
    invoke-static {}, Ljava/lang/System;->gc()V

    .line 83
    return-void

    .line 41
    :cond_4
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .end local v1    # "bitmapsList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/graphics/Bitmap;>;"
    check-cast v1, Ljava/util/ArrayList;

    .line 42
    .restart local v1    # "bitmapsList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/graphics/Bitmap;>;"
    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_2
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-nez v4, :cond_5

    .line 45
    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    goto :goto_0

    .line 42
    :cond_5
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    .line 43
    .local v0, "bitmap":Landroid/graphics/Bitmap;
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    goto :goto_2

    .line 53
    .end local v0    # "bitmap":Landroid/graphics/Bitmap;
    :cond_6
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    .line 54
    .restart local v0    # "bitmap":Landroid/graphics/Bitmap;
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    goto :goto_1
.end method

.method public static getBackground()Landroid/graphics/Bitmap;
    .locals 1

    .prologue
    .line 453
    sget-object v0, Lengine/cache/LoadMapBitmap;->background:Landroid/graphics/Bitmap;

    return-object v0
.end method

.method public static getBitmapsMap()Ljava/util/ArrayList;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList",
            "<",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation

    .prologue
    .line 449
    sget-object v0, Lengine/cache/LoadMapBitmap;->arrayBitmapsMap:Ljava/util/ArrayList;

    return-object v0
.end method

.method public static getBitmapsSprite()Ljava/util/ArrayList;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList",
            "<",
            "Ljava/util/ArrayList",
            "<",
            "Landroid/graphics/Bitmap;",
            ">;>;"
        }
    .end annotation

    .prologue
    .line 445
    sget-object v0, Lengine/cache/LoadMapBitmap;->arrayBitmapsSprite:Ljava/util/ArrayList;

    return-object v0
.end method

.method public static getIDArray(I)I
    .locals 2
    .param p0, "id"    # I

    .prologue
    .line 86
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    sget-object v1, Lengine/cache/LoadMapBitmap;->arrayIDMap:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lt v0, v1, :cond_1

    .line 91
    const/4 v0, -0x1

    .end local v0    # "i":I
    :cond_0
    return v0

    .line 87
    .restart local v0    # "i":I
    :cond_1
    sget-object v1, Lengine/cache/LoadMapBitmap;->arrayIDMap:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-eq v1, p0, :cond_0

    .line 86
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method public static getIDArray0(I)I
    .locals 2
    .param p0, "id"    # I

    .prologue
    .line 95
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    sget-object v1, Lengine/cache/LoadMapBitmap;->arrayIDMap:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lt v0, v1, :cond_1

    .line 100
    const/4 v0, 0x0

    .end local v0    # "i":I
    :cond_0
    return v0

    .line 96
    .restart local v0    # "i":I
    :cond_1
    sget-object v1, Lengine/cache/LoadMapBitmap;->arrayIDMap:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-eq v1, p0, :cond_0

    .line 95
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method public static getXAlign(II)I
    .locals 3
    .param p0, "idStatic"    # I
    .param p1, "x"    # I

    .prologue
    const/4 v2, 0x0

    .line 547
    invoke-static {p0}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v0

    sput v0, Lengine/cache/LoadMapBitmap;->id:I

    .line 548
    sget-object v0, Lengine/cache/LevelDef;->hashAlign:Ljava/util/HashMap;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    sput-object v0, Lengine/cache/LoadMapBitmap;->align:Ljava/lang/Integer;

    .line 549
    sget-object v0, Lengine/cache/LoadMapBitmap;->align:Ljava/lang/Integer;

    if-eqz v0, :cond_0

    .line 550
    sget-object v0, Lengine/cache/LoadMapBitmap;->align:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/4 v1, 0x4

    if-ne v0, v1, :cond_1

    .line 588
    .end local p1    # "x":I
    :cond_0
    :goto_0
    return p1

    .line 553
    .restart local p1    # "x":I
    :cond_1
    sget-object v0, Lengine/cache/LoadMapBitmap;->align:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/16 v1, 0x8

    if-ne v0, v1, :cond_2

    .line 555
    sget-object v0, Lengine/cache/LoadMapBitmap;->arrayBitmapsSprite:Ljava/util/ArrayList;

    sget v1, Lengine/cache/LoadMapBitmap;->id:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    sub-int v0, p1, v0

    sget v1, Lengine/map/TiledMap;->pxWoneBrick:I

    add-int p1, v0, v1

    goto :goto_0

    .line 556
    :cond_2
    sget-object v0, Lengine/cache/LoadMapBitmap;->align:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_3

    .line 558
    sget-object v0, Lengine/cache/LoadMapBitmap;->arrayBitmapsSprite:Ljava/util/ArrayList;

    sget v1, Lengine/cache/LoadMapBitmap;->id:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    sub-int v0, p1, v0

    sget v1, Lengine/map/TiledMap;->pxWoneBrick:I

    div-int/lit8 v1, v1, 0x2

    add-int p1, v0, v1

    goto :goto_0

    .line 559
    :cond_3
    sget-object v0, Lengine/cache/LoadMapBitmap;->align:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/16 v1, 0x14

    if-eq v0, v1, :cond_0

    .line 562
    sget-object v0, Lengine/cache/LoadMapBitmap;->align:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/16 v1, 0x24

    if-eq v0, v1, :cond_0

    .line 565
    sget-object v0, Lengine/cache/LoadMapBitmap;->align:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/4 v1, 0x6

    if-eq v0, v1, :cond_0

    .line 568
    sget-object v0, Lengine/cache/LoadMapBitmap;->align:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/16 v1, 0xa

    if-ne v0, v1, :cond_4

    .line 570
    sget-object v0, Lengine/cache/LoadMapBitmap;->arrayBitmapsSprite:Ljava/util/ArrayList;

    sget v1, Lengine/cache/LoadMapBitmap;->id:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    sub-int v0, p1, v0

    sget v1, Lengine/map/TiledMap;->pxWoneBrick:I

    add-int p1, v0, v1

    goto/16 :goto_0

    .line 571
    :cond_4
    sget-object v0, Lengine/cache/LoadMapBitmap;->align:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/16 v1, 0x18

    if-ne v0, v1, :cond_5

    .line 573
    sget-object v0, Lengine/cache/LoadMapBitmap;->arrayBitmapsSprite:Ljava/util/ArrayList;

    sget v1, Lengine/cache/LoadMapBitmap;->id:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    sub-int v0, p1, v0

    sget v1, Lengine/map/TiledMap;->pxWoneBrick:I

    add-int p1, v0, v1

    goto/16 :goto_0

    .line 574
    :cond_5
    sget-object v0, Lengine/cache/LoadMapBitmap;->align:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/16 v1, 0x28

    if-ne v0, v1, :cond_6

    .line 576
    sget-object v0, Lengine/cache/LoadMapBitmap;->arrayBitmapsSprite:Ljava/util/ArrayList;

    sget v1, Lengine/cache/LoadMapBitmap;->id:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    sub-int v0, p1, v0

    sget v1, Lengine/map/TiledMap;->pxWoneBrick:I

    add-int p1, v0, v1

    goto/16 :goto_0

    .line 577
    :cond_6
    sget-object v0, Lengine/cache/LoadMapBitmap;->align:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/4 v1, 0x3

    if-ne v0, v1, :cond_7

    .line 579
    sget-object v0, Lengine/cache/LoadMapBitmap;->arrayBitmapsSprite:Ljava/util/ArrayList;

    sget v1, Lengine/cache/LoadMapBitmap;->id:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    sub-int v0, p1, v0

    sget v1, Lengine/map/TiledMap;->pxWoneBrick:I

    div-int/lit8 v1, v1, 0x2

    add-int p1, v0, v1

    goto/16 :goto_0

    .line 580
    :cond_7
    sget-object v0, Lengine/cache/LoadMapBitmap;->align:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/16 v1, 0x11

    if-ne v0, v1, :cond_8

    .line 582
    sget-object v0, Lengine/cache/LoadMapBitmap;->arrayBitmapsSprite:Ljava/util/ArrayList;

    sget v1, Lengine/cache/LoadMapBitmap;->id:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    sub-int v0, p1, v0

    sget v1, Lengine/map/TiledMap;->pxWoneBrick:I

    div-int/lit8 v1, v1, 0x2

    add-int p1, v0, v1

    goto/16 :goto_0

    .line 583
    :cond_8
    sget-object v0, Lengine/cache/LoadMapBitmap;->align:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/16 v1, 0x21

    if-ne v0, v1, :cond_0

    .line 585
    sget-object v0, Lengine/cache/LoadMapBitmap;->arrayBitmapsSprite:Ljava/util/ArrayList;

    sget v1, Lengine/cache/LoadMapBitmap;->id:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    sub-int v0, p1, v0

    sget v1, Lengine/map/TiledMap;->pxWoneBrick:I

    div-int/lit8 v1, v1, 0x2

    add-int p1, v0, v1

    goto/16 :goto_0
.end method

.method public static getYAlign(II)I
    .locals 3
    .param p0, "idStatic"    # I
    .param p1, "y"    # I

    .prologue
    const/4 v2, 0x0

    .line 600
    invoke-static {p0}, Lengine/cache/LoadMapBitmap;->getIDArray0(I)I

    move-result v0

    sput v0, Lengine/cache/LoadMapBitmap;->id:I

    .line 601
    sget-object v0, Lengine/cache/LevelDef;->hashAlign:Ljava/util/HashMap;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    sput-object v0, Lengine/cache/LoadMapBitmap;->align:Ljava/lang/Integer;

    .line 603
    sget-object v0, Lengine/cache/LoadMapBitmap;->align:Ljava/lang/Integer;

    if-eqz v0, :cond_8

    .line 604
    sget-object v0, Lengine/cache/LoadMapBitmap;->align:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_1

    .line 606
    sget-object v0, Lengine/cache/LoadMapBitmap;->arrayBitmapsSprite:Ljava/util/ArrayList;

    sget v1, Lengine/cache/LoadMapBitmap;->id:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    sub-int v0, p1, v0

    sget v1, Lengine/map/TiledMap;->pxHoneBrick:I

    div-int/lit8 v1, v1, 0x2

    add-int p1, v0, v1

    .line 642
    .end local p1    # "y":I
    :cond_0
    :goto_0
    return p1

    .line 607
    .restart local p1    # "y":I
    :cond_1
    sget-object v0, Lengine/cache/LoadMapBitmap;->align:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/16 v1, 0x10

    if-eq v0, v1, :cond_0

    .line 610
    sget-object v0, Lengine/cache/LoadMapBitmap;->align:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/16 v1, 0x20

    if-ne v0, v1, :cond_2

    .line 612
    sget-object v0, Lengine/cache/LoadMapBitmap;->arrayBitmapsSprite:Ljava/util/ArrayList;

    sget v1, Lengine/cache/LoadMapBitmap;->id:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    sub-int v0, p1, v0

    sget v1, Lengine/map/TiledMap;->pxHoneBrick:I

    add-int p1, v0, v1

    goto :goto_0

    .line 613
    :cond_2
    sget-object v0, Lengine/cache/LoadMapBitmap;->align:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/4 v1, 0x6

    if-ne v0, v1, :cond_3

    .line 615
    sget-object v0, Lengine/cache/LoadMapBitmap;->arrayBitmapsSprite:Ljava/util/ArrayList;

    sget v1, Lengine/cache/LoadMapBitmap;->id:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    sub-int v0, p1, v0

    sget v1, Lengine/map/TiledMap;->pxHoneBrick:I

    div-int/lit8 v1, v1, 0x2

    add-int p1, v0, v1

    goto :goto_0

    .line 616
    :cond_3
    sget-object v0, Lengine/cache/LoadMapBitmap;->align:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/16 v1, 0xa

    if-ne v0, v1, :cond_4

    .line 618
    sget-object v0, Lengine/cache/LoadMapBitmap;->arrayBitmapsSprite:Ljava/util/ArrayList;

    sget v1, Lengine/cache/LoadMapBitmap;->id:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    sub-int v0, p1, v0

    sget v1, Lengine/map/TiledMap;->pxHoneBrick:I

    div-int/lit8 v1, v1, 0x2

    add-int p1, v0, v1

    goto :goto_0

    .line 619
    :cond_4
    sget-object v0, Lengine/cache/LoadMapBitmap;->align:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/4 v1, 0x3

    if-ne v0, v1, :cond_5

    .line 621
    sget-object v0, Lengine/cache/LoadMapBitmap;->arrayBitmapsSprite:Ljava/util/ArrayList;

    sget v1, Lengine/cache/LoadMapBitmap;->id:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    sub-int v0, p1, v0

    sget v1, Lengine/map/TiledMap;->pxHoneBrick:I

    div-int/lit8 v1, v1, 0x2

    add-int p1, v0, v1

    goto/16 :goto_0

    .line 622
    :cond_5
    sget-object v0, Lengine/cache/LoadMapBitmap;->align:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/16 v1, 0x11

    if-eq v0, v1, :cond_0

    .line 625
    sget-object v0, Lengine/cache/LoadMapBitmap;->align:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/16 v1, 0x14

    if-eq v0, v1, :cond_0

    .line 628
    sget-object v0, Lengine/cache/LoadMapBitmap;->align:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/16 v1, 0x18

    if-eq v0, v1, :cond_0

    .line 631
    sget-object v0, Lengine/cache/LoadMapBitmap;->align:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/16 v1, 0x21

    if-ne v0, v1, :cond_6

    .line 633
    sget-object v0, Lengine/cache/LoadMapBitmap;->arrayBitmapsSprite:Ljava/util/ArrayList;

    sget v1, Lengine/cache/LoadMapBitmap;->id:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    sub-int v0, p1, v0

    sget v1, Lengine/map/TiledMap;->pxHoneBrick:I

    add-int p1, v0, v1

    goto/16 :goto_0

    .line 634
    :cond_6
    sget-object v0, Lengine/cache/LoadMapBitmap;->align:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/16 v1, 0x24

    if-ne v0, v1, :cond_7

    .line 636
    sget-object v0, Lengine/cache/LoadMapBitmap;->arrayBitmapsSprite:Ljava/util/ArrayList;

    sget v1, Lengine/cache/LoadMapBitmap;->id:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    sub-int v0, p1, v0

    sget v1, Lengine/map/TiledMap;->pxHoneBrick:I

    add-int p1, v0, v1

    goto/16 :goto_0

    .line 637
    :cond_7
    sget-object v0, Lengine/cache/LoadMapBitmap;->align:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/16 v1, 0x28

    if-ne v0, v1, :cond_8

    .line 639
    sget-object v0, Lengine/cache/LoadMapBitmap;->arrayBitmapsSprite:Ljava/util/ArrayList;

    sget v1, Lengine/cache/LoadMapBitmap;->id:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    sub-int v0, p1, v0

    sget v1, Lengine/map/TiledMap;->pxHoneBrick:I

    add-int p1, v0, v1

    goto/16 :goto_0

    .line 642
    :cond_8
    sget-object v0, Lengine/cache/LoadMapBitmap;->arrayBitmapsSprite:Ljava/util/ArrayList;

    sget v1, Lengine/cache/LoadMapBitmap;->id:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    sub-int v0, p1, v0

    sget v1, Lengine/map/TiledMap;->pxHoneBrick:I

    add-int p1, v0, v1

    goto/16 :goto_0
.end method

.method public static initBitmapLevel(IILandroid/content/Context;)V
    .locals 9
    .param p0, "pxWoneBrick"    # I
    .param p1, "pxHoneBrick"    # I
    .param p2, "c"    # Landroid/content/Context;

    .prologue
    const/4 v8, 0x0

    const/4 v7, 0x1

    .line 204
    invoke-static {}, Lengine/cache/LoadMapBitmap;->clear()V

    .line 207
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 208
    .local v3, "tempArrayBitmapsMap":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lengine/cache/MyBitmap;>;"
    new-instance v4, Lengine/cache/MyBitmap;

    sget-object v5, Lengine/cache/LevelDef;->tiles:Ljava/lang/String;

    invoke-direct {v4, v5, v8, p0, p1}, Lengine/cache/MyBitmap;-><init>(Ljava/lang/String;III)V

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 209
    invoke-static {v3, p2}, Lengine/cache/LoadMapBitmap;->initMoreBitmapsMAP(Ljava/util/ArrayList;Landroid/content/Context;)Ljava/util/ArrayList;

    move-result-object v4

    sput-object v4, Lengine/cache/LoadMapBitmap;->arrayBitmapsMap:Ljava/util/ArrayList;

    .line 212
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    sput-object v4, Lengine/cache/LoadMapBitmap;->arrayBitmapsSprite:Ljava/util/ArrayList;

    .line 213
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    sput-object v4, Lengine/cache/LoadMapBitmap;->arrayIDMap:Ljava/util/ArrayList;

    .line 214
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 218
    .local v2, "temp":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/graphics/Bitmap;>;"
    const/4 v0, 0x0

    .line 220
    .local v0, "bitmap":Landroid/graphics/Bitmap;
    const/4 v4, 0x1

    const/4 v5, 0x1

    :try_start_0
    sget-object v6, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    invoke-static {v4, v5, v6}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;
    :try_end_0
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v0

    .line 228
    :goto_0
    if-nez v0, :cond_0

    .line 229
    new-instance v4, Ljava/lang/NullPointerException;

    invoke-direct {v4}, Ljava/lang/NullPointerException;-><init>()V

    throw v4

    .line 222
    :catch_0
    move-exception v1

    .line 224
    .local v1, "e":Ljava/lang/OutOfMemoryError;
    invoke-static {}, Ljava/lang/System;->gc()V

    .line 225
    sget-object v4, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    invoke-static {v7, v7, v4}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    goto :goto_0

    .line 230
    .end local v1    # "e":Ljava/lang/OutOfMemoryError;
    :cond_0
    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 234
    sget-object v4, Lengine/cache/LoadMapBitmap;->arrayBitmapsSprite:Ljava/util/ArrayList;

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 235
    sget-object v4, Lengine/cache/LoadMapBitmap;->arrayIDMap:Ljava/util/ArrayList;

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 237
    invoke-static {p2}, Lengine/cache/LoadMapBitmap;->initSerce(Landroid/content/Context;)V

    .line 238
    invoke-static {p2}, Lengine/cache/LoadMapBitmap;->initRozum(Landroid/content/Context;)V

    .line 241
    invoke-static {p2}, Lengine/cache/LoadMapBitmap;->initImages_Global(Landroid/content/Context;)V

    .line 243
    sget-object v4, Lengine/cache/LevelDef;->bkg:Ljava/lang/String;

    invoke-static {v4, p2}, Lengine/cache/ImageCache;->decodeBitmap(Ljava/lang/String;Landroid/content/Context;)Landroid/graphics/Bitmap;

    move-result-object v4

    sput-object v4, Lengine/cache/LoadMapBitmap;->background:Landroid/graphics/Bitmap;

    .line 245
    return-void
.end method

.method private static initBitmaps(Lengine/cache/MyBitmap;Landroid/content/Context;)Ljava/util/ArrayList;
    .locals 13
    .param p0, "mb"    # Lengine/cache/MyBitmap;
    .param p1, "c"    # Landroid/content/Context;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lengine/cache/MyBitmap;",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/ArrayList",
            "<",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation

    .prologue
    .line 660
    const/4 v6, 0x0

    .line 663
    .local v6, "image":Landroid/graphics/Bitmap;
    :try_start_0
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v10

    iget v11, p0, Lengine/cache/MyBitmap;->resource:I

    invoke-static {}, Lengine/cache/ImageConfig;->getInstance()Lengine/cache/ImageConfig;

    move-result-object v12

    invoke-virtual {v12}, Lengine/cache/ImageConfig;->getNonScaledOptions()Landroid/graphics/BitmapFactory$Options;

    move-result-object v12

    invoke-static {v10, v11, v12}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;ILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;
    :try_end_0
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v6

    .line 671
    :goto_0
    const/4 v1, 0x0

    .line 672
    .local v1, "brickWidth":I
    const/4 v0, 0x0

    .line 676
    .local v0, "brickHeight":I
    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v10

    iget v11, p0, Lengine/cache/MyBitmap;->countW:I

    div-int v1, v10, v11

    .line 677
    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v10

    iget v11, p0, Lengine/cache/MyBitmap;->countH:I

    div-int v0, v10, v11

    .line 682
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 689
    .local v7, "result":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/graphics/Bitmap;>;"
    const/4 v3, 0x0

    .local v3, "currW":I
    const/4 v2, 0x0

    .line 691
    .local v2, "currH":I
    const/4 v5, 0x0

    .local v5, "i":I
    :goto_1
    iget v10, p0, Lengine/cache/MyBitmap;->countH:I

    if-lt v5, v10, :cond_0

    .line 717
    invoke-virtual {v6}, Landroid/graphics/Bitmap;->recycle()V

    .line 718
    const/4 v6, 0x0

    .line 722
    return-object v7

    .line 665
    .end local v0    # "brickHeight":I
    .end local v1    # "brickWidth":I
    .end local v2    # "currH":I
    .end local v3    # "currW":I
    .end local v5    # "i":I
    .end local v7    # "result":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/graphics/Bitmap;>;"
    :catch_0
    move-exception v4

    .line 667
    .local v4, "e":Ljava/lang/OutOfMemoryError;
    invoke-static {}, Ljava/lang/System;->gc()V

    .line 668
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v10

    iget v11, p0, Lengine/cache/MyBitmap;->resource:I

    invoke-static {}, Lengine/cache/ImageConfig;->getInstance()Lengine/cache/ImageConfig;

    move-result-object v12

    invoke-virtual {v12}, Lengine/cache/ImageConfig;->getNonScaledOptions()Landroid/graphics/BitmapFactory$Options;

    move-result-object v12

    invoke-static {v10, v11, v12}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;ILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v6

    goto :goto_0

    .line 692
    .end local v4    # "e":Ljava/lang/OutOfMemoryError;
    .restart local v0    # "brickHeight":I
    .restart local v1    # "brickWidth":I
    .restart local v2    # "currH":I
    .restart local v3    # "currW":I
    .restart local v5    # "i":I
    .restart local v7    # "result":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/graphics/Bitmap;>;"
    :cond_0
    const/4 v9, 0x0

    .local v9, "x":I
    :goto_2
    iget v10, p0, Lengine/cache/MyBitmap;->countW:I

    if-lt v9, v10, :cond_1

    .line 714
    add-int/2addr v2, v0

    .line 691
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 695
    :cond_1
    const/4 v8, 0x0

    .line 697
    .local v8, "smallBitmap":Landroid/graphics/Bitmap;
    :try_start_1
    invoke-static {v6, v3, v2, v1, v0}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;
    :try_end_1
    .catch Ljava/lang/OutOfMemoryError; {:try_start_1 .. :try_end_1} :catch_1

    move-result-object v8

    .line 706
    :goto_3
    if-nez v8, :cond_2

    .line 707
    new-instance v10, Ljava/lang/NullPointerException;

    invoke-direct {v10}, Ljava/lang/NullPointerException;-><init>()V

    throw v10

    .line 700
    :catch_1
    move-exception v4

    .line 702
    .restart local v4    # "e":Ljava/lang/OutOfMemoryError;
    invoke-static {}, Ljava/lang/System;->gc()V

    .line 703
    invoke-static {v6, v3, v2, v1, v0}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object v8

    goto :goto_3

    .line 708
    .end local v4    # "e":Ljava/lang/OutOfMemoryError;
    :cond_2
    invoke-virtual {v7, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 711
    add-int/2addr v3, v1

    .line 692
    add-int/lit8 v9, v9, 0x1

    goto :goto_2
.end method

.method private static initBitmapsMAP(Lengine/cache/MyBitmap;Landroid/content/Context;)Ljava/util/ArrayList;
    .locals 12
    .param p0, "mb"    # Lengine/cache/MyBitmap;
    .param p1, "c"    # Landroid/content/Context;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lengine/cache/MyBitmap;",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/ArrayList",
            "<",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation

    .prologue
    .line 470
    const/4 v8, 0x0

    .line 472
    .local v8, "image":Landroid/graphics/Bitmap;
    :try_start_0
    iget-object v10, p0, Lengine/cache/MyBitmap;->filename:Ljava/lang/String;

    invoke-static {v10, p1}, Lengine/cache/ImageCache;->decodeBitmap(Ljava/lang/String;Landroid/content/Context;)Landroid/graphics/Bitmap;
    :try_end_0
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v8

    .line 479
    :goto_0
    if-nez v8, :cond_0

    .line 480
    new-instance v10, Ljava/lang/NullPointerException;

    invoke-direct {v10}, Ljava/lang/NullPointerException;-><init>()V

    throw v10

    .line 473
    :catch_0
    move-exception v6

    .line 475
    .local v6, "e":Ljava/lang/OutOfMemoryError;
    invoke-static {}, Ljava/lang/System;->gc()V

    .line 476
    iget-object v10, p0, Lengine/cache/MyBitmap;->filename:Ljava/lang/String;

    invoke-static {v10, p1}, Lengine/cache/ImageCache;->decodeBitmap(Ljava/lang/String;Landroid/content/Context;)Landroid/graphics/Bitmap;

    move-result-object v8

    goto :goto_0

    .line 482
    .end local v6    # "e":Ljava/lang/OutOfMemoryError;
    :cond_0
    const/4 v3, 0x0

    .line 483
    .local v3, "brickWidth":I
    const/4 v2, 0x0

    .line 487
    .local v2, "brickHeight":I
    invoke-virtual {v8}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v10

    iget v11, p0, Lengine/cache/MyBitmap;->w:I

    div-int v3, v10, v11

    .line 488
    invoke-virtual {v8}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v10

    iget v11, p0, Lengine/cache/MyBitmap;->h:I

    div-int v2, v10, v11

    .line 490
    mul-int v1, v3, v2

    .line 492
    .local v1, "brickCount":I
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    .line 496
    .local v9, "result":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/graphics/Bitmap;>;"
    const/4 v5, 0x0

    .local v5, "currW":I
    const/4 v4, 0x0

    .line 499
    .local v4, "currH":I
    const/4 v7, 0x0

    .local v7, "i":I
    :goto_1
    if-lt v7, v1, :cond_1

    .line 527
    invoke-virtual {v8}, Landroid/graphics/Bitmap;->recycle()V

    .line 528
    const/4 v8, 0x0

    .line 530
    return-object v9

    .line 503
    :cond_1
    const/4 v0, 0x0

    .line 505
    .local v0, "bitmap":Landroid/graphics/Bitmap;
    :try_start_1
    iget v10, p0, Lengine/cache/MyBitmap;->w:I

    iget v11, p0, Lengine/cache/MyBitmap;->h:I

    invoke-static {v8, v5, v4, v10, v11}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;
    :try_end_1
    .catch Ljava/lang/OutOfMemoryError; {:try_start_1 .. :try_end_1} :catch_1

    move-result-object v0

    .line 512
    :goto_2
    invoke-virtual {v9, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 515
    iget v10, p0, Lengine/cache/MyBitmap;->w:I

    add-int/2addr v5, v10

    .line 516
    invoke-virtual {v8}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v10

    if-lt v5, v10, :cond_2

    .line 519
    const/4 v5, 0x0

    .line 520
    iget v10, p0, Lengine/cache/MyBitmap;->h:I

    add-int/2addr v4, v10

    .line 499
    :cond_2
    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    .line 506
    :catch_1
    move-exception v6

    .line 508
    .restart local v6    # "e":Ljava/lang/OutOfMemoryError;
    invoke-static {}, Ljava/lang/System;->gc()V

    .line 509
    iget v10, p0, Lengine/cache/MyBitmap;->w:I

    iget v11, p0, Lengine/cache/MyBitmap;->h:I

    invoke-static {v8, v5, v4, v10, v11}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object v0

    goto :goto_2
.end method

.method private static initBitmaps_Global(Lengine/cache/MyBitmap;Landroid/content/Context;)Ljava/util/ArrayList;
    .locals 11
    .param p0, "mb"    # Lengine/cache/MyBitmap;
    .param p1, "c"    # Landroid/content/Context;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lengine/cache/MyBitmap;",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/ArrayList",
            "<",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation

    .prologue
    .line 384
    iget-object v9, p0, Lengine/cache/MyBitmap;->filename:Ljava/lang/String;

    invoke-static {v9, p1}, Lengine/cache/ImageCache;->decodeBitmap(Ljava/lang/String;Landroid/content/Context;)Landroid/graphics/Bitmap;

    move-result-object v6

    .line 385
    .local v6, "image":Landroid/graphics/Bitmap;
    const/4 v1, 0x0

    .line 386
    .local v1, "brickWidth":I
    const/4 v0, 0x0

    .line 390
    .local v0, "brickHeight":I
    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v9

    iget v10, p0, Lengine/cache/MyBitmap;->countW:I

    div-int v1, v9, v10

    .line 391
    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v9

    iget v10, p0, Lengine/cache/MyBitmap;->countH:I

    div-int v0, v9, v10

    .line 396
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 403
    .local v7, "result":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/graphics/Bitmap;>;"
    const/4 v3, 0x0

    .local v3, "currW":I
    const/4 v2, 0x0

    .line 405
    .local v2, "currH":I
    const/4 v5, 0x0

    .local v5, "i":I
    :goto_0
    iget v9, p0, Lengine/cache/MyBitmap;->countH:I

    if-lt v5, v9, :cond_0

    .line 434
    const/4 v6, 0x0

    .line 435
    return-object v7

    .line 406
    :cond_0
    const/4 v8, 0x0

    .local v8, "x":I
    :goto_1
    iget v9, p0, Lengine/cache/MyBitmap;->countW:I

    if-lt v8, v9, :cond_1

    .line 427
    add-int/2addr v2, v0

    .line 405
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 411
    :cond_1
    :try_start_0
    invoke-static {v6, v3, v2, v1, v0}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object v9

    invoke-virtual {v7, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_0} :catch_0

    .line 424
    :goto_2
    add-int/2addr v3, v1

    .line 406
    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    .line 414
    :catch_0
    move-exception v4

    .line 416
    .local v4, "e":Ljava/lang/OutOfMemoryError;
    invoke-static {}, Ljava/lang/System;->gc()V

    .line 417
    invoke-static {v6, v3, v2, v1, v0}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object v9

    invoke-virtual {v7, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2
.end method

.method private static initImages_Global(Landroid/content/Context;)V
    .locals 11
    .param p0, "context"    # Landroid/content/Context;

    .prologue
    const/4 v10, 0x0

    .line 265
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    sget-object v5, Lengine/map/LoadMAP;->idForLoading:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-lt v2, v5, :cond_0

    .line 283
    const/4 v2, 0x0

    :goto_1
    sget-object v5, Lengine/cache/LevelDef;->myBitmaps:[[Lengine/cache/MyBitmap;

    array-length v5, v5

    if-lt v2, v5, :cond_3

    .line 297
    return-void

    .line 267
    :cond_0
    sget-object v5, Lengine/cache/LevelDef;->ArraySpritesDef:Ljava/util/HashMap;

    sget-object v6, Lengine/map/LoadMAP;->idForLoading:Ljava/util/ArrayList;

    invoke-virtual {v6, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    if-eqz v5, :cond_2

    .line 269
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 270
    .local v4, "tempArrayBitmaps":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lengine/cache/MyBitmap;>;"
    new-instance v6, Lengine/cache/MyBitmap;

    .line 271
    sget-object v5, Lengine/cache/LevelDef;->ArraySpritesDef:Ljava/util/HashMap;

    sget-object v7, Lengine/map/LoadMAP;->idForLoading:Ljava/util/ArrayList;

    invoke-virtual {v7, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lengine/cache/SpriteDef;

    iget-object v5, v5, Lengine/cache/SpriteDef;->countFrameW:Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v7

    sget-object v5, Lengine/cache/LevelDef;->ArraySpritesDef:Ljava/util/HashMap;

    sget-object v8, Lengine/map/LoadMAP;->idForLoading:Ljava/util/ArrayList;

    invoke-virtual {v8, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    invoke-virtual {v5, v8}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lengine/cache/SpriteDef;

    iget-object v5, v5, Lengine/cache/SpriteDef;->countFrameH:Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v8

    sget-object v5, Lengine/cache/LevelDef;->ArraySpritesDef:Ljava/util/HashMap;

    sget-object v9, Lengine/map/LoadMAP;->idForLoading:Ljava/util/ArrayList;

    invoke-virtual {v9, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    invoke-virtual {v5, v9}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lengine/cache/SpriteDef;

    iget-object v5, v5, Lengine/cache/SpriteDef;->file:Ljava/lang/String;

    invoke-direct {v6, v7, v8, v5, v10}, Lengine/cache/MyBitmap;-><init>(IILjava/lang/String;I)V

    .line 270
    invoke-virtual {v4, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 272
    sget-object v5, Lengine/map/LoadMAP;->idForLoading:Ljava/util/ArrayList;

    invoke-virtual {v5, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v6

    sget-object v5, Lengine/cache/LevelDef;->ArraySpritesDef:Ljava/util/HashMap;

    sget-object v7, Lengine/map/LoadMAP;->idForLoading:Ljava/util/ArrayList;

    invoke-virtual {v7, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lengine/cache/SpriteDef;

    iget-object v5, v5, Lengine/cache/SpriteDef;->file:Ljava/lang/String;

    invoke-static {v6, v5}, Lengine/cache/LoadMapBitmap;->initMore(ILjava/lang/String;)Lengine/cache/MyBitmap;

    move-result-object v3

    .line 273
    .local v3, "secondMB":Lengine/cache/MyBitmap;
    if-eqz v3, :cond_1

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 275
    :cond_1
    invoke-static {v4, p0}, Lengine/cache/LoadMapBitmap;->initMoreBitmaps_Global(Ljava/util/ArrayList;Landroid/content/Context;)Ljava/util/ArrayList;

    move-result-object v0

    .line 277
    .local v0, "arrayBitmaps_TEMP":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/graphics/Bitmap;>;"
    sget-object v5, Lengine/cache/LoadMapBitmap;->arrayBitmapsSprite:Ljava/util/ArrayList;

    invoke-virtual {v5, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 278
    sget-object v6, Lengine/cache/LoadMapBitmap;->arrayIDMap:Ljava/util/ArrayList;

    sget-object v5, Lengine/cache/LevelDef;->ArraySpritesDef:Ljava/util/HashMap;

    sget-object v7, Lengine/map/LoadMAP;->idForLoading:Ljava/util/ArrayList;

    invoke-virtual {v7, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lengine/cache/SpriteDef;

    iget-object v5, v5, Lengine/cache/SpriteDef;->id:Ljava/lang/Integer;

    invoke-virtual {v6, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 265
    .end local v0    # "arrayBitmaps_TEMP":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/graphics/Bitmap;>;"
    .end local v3    # "secondMB":Lengine/cache/MyBitmap;
    .end local v4    # "tempArrayBitmaps":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lengine/cache/MyBitmap;>;"
    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_0

    .line 284
    :cond_3
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 285
    .restart local v4    # "tempArrayBitmaps":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lengine/cache/MyBitmap;>;"
    const/4 v1, 0x0

    .local v1, "c":I
    :goto_2
    sget-object v5, Lengine/cache/LevelDef;->myBitmaps:[[Lengine/cache/MyBitmap;

    aget-object v5, v5, v2

    array-length v5, v5

    if-lt v1, v5, :cond_4

    .line 289
    invoke-static {v4, p0}, Lengine/cache/LoadMapBitmap;->initMoreBitmaps_Global(Ljava/util/ArrayList;Landroid/content/Context;)Ljava/util/ArrayList;

    move-result-object v0

    .line 291
    .restart local v0    # "arrayBitmaps_TEMP":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/graphics/Bitmap;>;"
    sget-object v5, Lengine/cache/LoadMapBitmap;->arrayBitmapsSprite:Ljava/util/ArrayList;

    invoke-virtual {v5, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 292
    sget-object v5, Lengine/cache/LoadMapBitmap;->arrayIDMap:Ljava/util/ArrayList;

    sget-object v6, Lengine/cache/LevelDef;->myBitmaps:[[Lengine/cache/MyBitmap;

    aget-object v6, v6, v2

    aget-object v6, v6, v10

    iget v6, v6, Lengine/cache/MyBitmap;->id:I

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 293
    invoke-static {v2, v10}, Lengine/cache/LoadMapBitmap;->optios(II)V

    .line 283
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_1

    .line 286
    .end local v0    # "arrayBitmaps_TEMP":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/graphics/Bitmap;>;"
    :cond_4
    sget-object v5, Lengine/cache/LevelDef;->myBitmaps:[[Lengine/cache/MyBitmap;

    aget-object v5, v5, v2

    aget-object v5, v5, v1

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 285
    add-int/lit8 v1, v1, 0x1

    goto :goto_2
.end method

.method private static initMore(ILjava/lang/String;)Lengine/cache/MyBitmap;
    .locals 7
    .param p0, "id"    # I
    .param p1, "filename"    # Ljava/lang/String;

    .prologue
    const/16 v6, 0xbf

    const/16 v2, 0xbe

    const/16 v5, 0x14

    const/16 v3, 0xa

    const/4 v4, 0x1

    .line 312
    sget-object v0, Lengine/cache/LevelDef;->ArraySpritesDef:Ljava/util/HashMap;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lengine/cache/SpriteDef;

    iget-object v0, v0, Lengine/cache/SpriteDef;->id:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-ne v0, v2, :cond_0

    .line 313
    new-instance v0, Lengine/cache/MyBitmap;

    const-string v1, "ptak_rzut"

    invoke-direct {v0, v3, v4, v1, v2}, Lengine/cache/MyBitmap;-><init>(IILjava/lang/String;I)V

    .line 326
    :goto_0
    return-object v0

    .line 314
    :cond_0
    sget-object v0, Lengine/cache/LevelDef;->ArraySpritesDef:Ljava/util/HashMap;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lengine/cache/SpriteDef;

    iget-object v0, v0, Lengine/cache/SpriteDef;->id:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-ne v0, v6, :cond_1

    .line 315
    new-instance v0, Lengine/cache/MyBitmap;

    const-string v1, "ptak_rzut"

    invoke-direct {v0, v3, v4, v1, v6}, Lengine/cache/MyBitmap;-><init>(IILjava/lang/String;I)V

    goto :goto_0

    .line 316
    :cond_1
    sget-object v0, Lengine/cache/LevelDef;->ArraySpritesDef:Ljava/util/HashMap;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lengine/cache/SpriteDef;

    iget-object v0, v0, Lengine/cache/SpriteDef;->id:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/16 v1, 0xc2

    if-ne v0, v1, :cond_2

    .line 317
    new-instance v0, Lengine/cache/MyBitmap;

    const-string v1, "oczy_rozgladanie"

    const/16 v2, 0xc2

    invoke-direct {v0, v5, v4, v1, v2}, Lengine/cache/MyBitmap;-><init>(IILjava/lang/String;I)V

    goto :goto_0

    .line 318
    :cond_2
    sget-object v0, Lengine/cache/LevelDef;->ArraySpritesDef:Ljava/util/HashMap;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lengine/cache/SpriteDef;

    iget-object v0, v0, Lengine/cache/SpriteDef;->id:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/16 v1, 0xc3

    if-ne v0, v1, :cond_3

    .line 319
    new-instance v0, Lengine/cache/MyBitmap;

    const-string v1, "oczy_rozgladanie"

    const/16 v2, 0xc3

    invoke-direct {v0, v5, v4, v1, v2}, Lengine/cache/MyBitmap;-><init>(IILjava/lang/String;I)V

    goto :goto_0

    .line 320
    :cond_3
    sget-object v0, Lengine/cache/LevelDef;->ArraySpritesDef:Ljava/util/HashMap;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lengine/cache/SpriteDef;

    iget-object v0, v0, Lengine/cache/SpriteDef;->id:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/16 v1, 0xc4

    if-ne v0, v1, :cond_4

    .line 321
    new-instance v0, Lengine/cache/MyBitmap;

    const-string v1, "robot_stanie"

    const/16 v2, 0xc4

    invoke-direct {v0, v3, v4, v1, v2}, Lengine/cache/MyBitmap;-><init>(IILjava/lang/String;I)V

    goto :goto_0

    .line 322
    :cond_4
    sget-object v0, Lengine/cache/LevelDef;->ArraySpritesDef:Ljava/util/HashMap;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lengine/cache/SpriteDef;

    iget-object v0, v0, Lengine/cache/SpriteDef;->id:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/16 v1, 0x8e

    if-lt v0, v1, :cond_5

    sget-object v0, Lengine/cache/LevelDef;->ArraySpritesDef:Ljava/util/HashMap;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lengine/cache/SpriteDef;

    iget-object v0, v0, Lengine/cache/SpriteDef;->id:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/16 v1, 0xa9

    if-gt v0, v1, :cond_5

    .line 323
    new-instance v1, Lengine/cache/MyBitmap;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, "_mini"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    sget-object v0, Lengine/cache/LevelDef;->ArraySpritesDef:Ljava/util/HashMap;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lengine/cache/SpriteDef;

    iget-object v0, v0, Lengine/cache/SpriteDef;->id:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-direct {v1, v4, v4, v2, v0}, Lengine/cache/MyBitmap;-><init>(IILjava/lang/String;I)V

    move-object v0, v1

    goto/16 :goto_0

    .line 326
    :cond_5
    const/4 v0, 0x0

    goto/16 :goto_0
.end method

.method private static initMoreBitmaps(Ljava/util/ArrayList;Landroid/content/Context;)Ljava/util/ArrayList;
    .locals 3
    .param p1, "c"    # Landroid/content/Context;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList",
            "<",
            "Lengine/cache/MyBitmap;",
            ">;",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/ArrayList",
            "<",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation

    .prologue
    .line 647
    .local p0, "arrMB":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lengine/cache/MyBitmap;>;"
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 649
    .local v1, "temp":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/graphics/Bitmap;>;"
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-lt v0, v2, :cond_0

    .line 653
    return-object v1

    .line 650
    :cond_0
    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/cache/MyBitmap;

    invoke-static {v2, p1}, Lengine/cache/LoadMapBitmap;->initBitmaps(Lengine/cache/MyBitmap;Landroid/content/Context;)Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 649
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method private static initMoreBitmapsMAP(Ljava/util/ArrayList;Landroid/content/Context;)Ljava/util/ArrayList;
    .locals 3
    .param p1, "c"    # Landroid/content/Context;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList",
            "<",
            "Lengine/cache/MyBitmap;",
            ">;",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/ArrayList",
            "<",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation

    .prologue
    .line 458
    .local p0, "arrMB":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lengine/cache/MyBitmap;>;"
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 460
    .local v1, "temp":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/graphics/Bitmap;>;"
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-lt v0, v2, :cond_0

    .line 464
    return-object v1

    .line 461
    :cond_0
    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/cache/MyBitmap;

    invoke-static {v2, p1}, Lengine/cache/LoadMapBitmap;->initBitmapsMAP(Lengine/cache/MyBitmap;Landroid/content/Context;)Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 460
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method private static initMoreBitmaps_Global(Ljava/util/ArrayList;Landroid/content/Context;)Ljava/util/ArrayList;
    .locals 3
    .param p1, "c"    # Landroid/content/Context;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList",
            "<",
            "Lengine/cache/MyBitmap;",
            ">;",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/ArrayList",
            "<",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation

    .prologue
    .line 370
    .local p0, "arrMB":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lengine/cache/MyBitmap;>;"
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 372
    .local v1, "temp":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/graphics/Bitmap;>;"
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-lt v0, v2, :cond_0

    .line 376
    return-object v1

    .line 373
    :cond_0
    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/cache/MyBitmap;

    invoke-static {v2, p1}, Lengine/cache/LoadMapBitmap;->initBitmaps_Global(Lengine/cache/MyBitmap;Landroid/content/Context;)Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 372
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method public static initRozum(Landroid/content/Context;)V
    .locals 7
    .param p0, "c"    # Landroid/content/Context;

    .prologue
    const/16 v6, 0xa

    const/16 v5, 0xc

    const/4 v4, 0x1

    .line 107
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 108
    .local v1, "tempArrayBitmapsRozum":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lengine/cache/MyBitmap;>;"
    new-instance v2, Lengine/cache/MyBitmap;

    .line 109
    const v3, 0x7f020093

    invoke-direct {v2, v3, v5, v4}, Lengine/cache/MyBitmap;-><init>(III)V

    .line 108
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 110
    new-instance v2, Lengine/cache/MyBitmap;

    .line 111
    const v3, 0x7f020094

    invoke-direct {v2, v3, v5, v4}, Lengine/cache/MyBitmap;-><init>(III)V

    .line 110
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 112
    new-instance v2, Lengine/cache/MyBitmap;

    const v3, 0x7f020095

    .line 113
    invoke-direct {v2, v3, v6, v4}, Lengine/cache/MyBitmap;-><init>(III)V

    .line 112
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 114
    new-instance v2, Lengine/cache/MyBitmap;

    .line 115
    const v3, 0x7f02009b

    invoke-direct {v2, v3, v5, v4}, Lengine/cache/MyBitmap;-><init>(III)V

    .line 114
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 116
    new-instance v2, Lengine/cache/MyBitmap;

    .line 117
    const v3, 0x7f02009c

    invoke-direct {v2, v3, v5, v4}, Lengine/cache/MyBitmap;-><init>(III)V

    .line 116
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 118
    new-instance v2, Lengine/cache/MyBitmap;

    .line 119
    const v3, 0x7f02009d

    invoke-direct {v2, v3, v5, v4}, Lengine/cache/MyBitmap;-><init>(III)V

    .line 118
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 120
    new-instance v2, Lengine/cache/MyBitmap;

    .line 121
    const v3, 0x7f02009e

    invoke-direct {v2, v3, v5, v4}, Lengine/cache/MyBitmap;-><init>(III)V

    .line 120
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 122
    new-instance v2, Lengine/cache/MyBitmap;

    .line 123
    const v3, 0x7f0200a5

    invoke-direct {v2, v3, v5, v4}, Lengine/cache/MyBitmap;-><init>(III)V

    .line 122
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 124
    new-instance v2, Lengine/cache/MyBitmap;

    .line 125
    const v3, 0x7f0200a6

    invoke-direct {v2, v3, v5, v4}, Lengine/cache/MyBitmap;-><init>(III)V

    .line 124
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 126
    new-instance v2, Lengine/cache/MyBitmap;

    .line 127
    const v3, 0x7f020098

    invoke-direct {v2, v3, v5, v4}, Lengine/cache/MyBitmap;-><init>(III)V

    .line 126
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 128
    new-instance v2, Lengine/cache/MyBitmap;

    .line 129
    const v3, 0x7f02009f

    invoke-direct {v2, v3, v5, v4}, Lengine/cache/MyBitmap;-><init>(III)V

    .line 128
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 130
    new-instance v2, Lengine/cache/MyBitmap;

    .line 131
    const v3, 0x7f020099

    invoke-direct {v2, v3, v5, v4}, Lengine/cache/MyBitmap;-><init>(III)V

    .line 130
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 132
    new-instance v2, Lengine/cache/MyBitmap;

    .line 133
    const v3, 0x7f0200a0

    invoke-direct {v2, v3, v5, v4}, Lengine/cache/MyBitmap;-><init>(III)V

    .line 132
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 134
    new-instance v2, Lengine/cache/MyBitmap;

    .line 135
    const v3, 0x7f02009a

    invoke-direct {v2, v3, v6, v4}, Lengine/cache/MyBitmap;-><init>(III)V

    .line 134
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 136
    new-instance v2, Lengine/cache/MyBitmap;

    .line 137
    const v3, 0x7f0200a1

    invoke-direct {v2, v3, v6, v4}, Lengine/cache/MyBitmap;-><init>(III)V

    .line 136
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 138
    invoke-static {v1, p0}, Lengine/cache/LoadMapBitmap;->initMoreBitmaps(Ljava/util/ArrayList;Landroid/content/Context;)Ljava/util/ArrayList;

    move-result-object v0

    .line 140
    .local v0, "arrayBitmaps_TEMP_ROZUM":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/graphics/Bitmap;>;"
    sget-object v2, Lengine/cache/LoadMapBitmap;->arrayBitmapsSprite:Ljava/util/ArrayList;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 141
    sget-object v2, Lengine/cache/LoadMapBitmap;->arrayIDMap:Ljava/util/ArrayList;

    const/4 v3, 0x2

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 142
    return-void
.end method

.method public static initSerce(Landroid/content/Context;)V
    .locals 10
    .param p0, "c"    # Landroid/content/Context;

    .prologue
    const/4 v9, 0x6

    const/4 v8, 0x3

    const/16 v7, 0xa

    const/16 v6, 0xc

    const/4 v5, 0x1

    .line 145
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 146
    .local v1, "tempArrayBitmapsSerce":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lengine/cache/MyBitmap;>;"
    new-instance v2, Lengine/cache/MyBitmap;

    const v3, 0x7f0200af

    .line 147
    invoke-direct {v2, v3, v7, v5}, Lengine/cache/MyBitmap;-><init>(III)V

    .line 146
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 148
    new-instance v2, Lengine/cache/MyBitmap;

    const v3, 0x7f0200b0

    .line 149
    invoke-direct {v2, v3, v7, v5}, Lengine/cache/MyBitmap;-><init>(III)V

    .line 148
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 150
    new-instance v2, Lengine/cache/MyBitmap;

    .line 151
    const v3, 0x7f0200b1

    invoke-direct {v2, v3, v6, v5}, Lengine/cache/MyBitmap;-><init>(III)V

    .line 150
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 152
    new-instance v2, Lengine/cache/MyBitmap;

    .line 153
    const v3, 0x7f0200b2

    invoke-direct {v2, v3, v6, v5}, Lengine/cache/MyBitmap;-><init>(III)V

    .line 152
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 154
    new-instance v2, Lengine/cache/MyBitmap;

    .line 155
    const v3, 0x7f0200b1

    invoke-direct {v2, v3, v6, v5}, Lengine/cache/MyBitmap;-><init>(III)V

    .line 154
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 156
    new-instance v2, Lengine/cache/MyBitmap;

    .line 157
    const v3, 0x7f0200b2

    invoke-direct {v2, v3, v6, v5}, Lengine/cache/MyBitmap;-><init>(III)V

    .line 156
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 158
    new-instance v2, Lengine/cache/MyBitmap;

    const v3, 0x7f0200b3

    .line 159
    invoke-direct {v2, v3, v7, v5}, Lengine/cache/MyBitmap;-><init>(III)V

    .line 158
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 160
    new-instance v2, Lengine/cache/MyBitmap;

    const v3, 0x7f0200b7

    const/16 v4, 0xe

    .line 161
    invoke-direct {v2, v3, v4, v5}, Lengine/cache/MyBitmap;-><init>(III)V

    .line 160
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 162
    new-instance v2, Lengine/cache/MyBitmap;

    const v3, 0x7f0200b8

    const/16 v4, 0xe

    .line 163
    invoke-direct {v2, v3, v4, v5}, Lengine/cache/MyBitmap;-><init>(III)V

    .line 162
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 164
    new-instance v2, Lengine/cache/MyBitmap;

    const v3, 0x7f0200b9

    .line 165
    invoke-direct {v2, v3, v6, v5}, Lengine/cache/MyBitmap;-><init>(III)V

    .line 164
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 166
    new-instance v2, Lengine/cache/MyBitmap;

    const v3, 0x7f0200ba

    .line 167
    invoke-direct {v2, v3, v6, v5}, Lengine/cache/MyBitmap;-><init>(III)V

    .line 166
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 168
    new-instance v2, Lengine/cache/MyBitmap;

    .line 169
    const v3, 0x7f0200bf

    invoke-direct {v2, v3, v9, v5}, Lengine/cache/MyBitmap;-><init>(III)V

    .line 168
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 170
    new-instance v2, Lengine/cache/MyBitmap;

    .line 171
    const v3, 0x7f0200c0

    invoke-direct {v2, v3, v9, v5}, Lengine/cache/MyBitmap;-><init>(III)V

    .line 170
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 172
    new-instance v2, Lengine/cache/MyBitmap;

    const v3, 0x7f0200c1

    .line 173
    invoke-direct {v2, v3, v8, v5}, Lengine/cache/MyBitmap;-><init>(III)V

    .line 172
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 174
    new-instance v2, Lengine/cache/MyBitmap;

    const v3, 0x7f0200b8

    .line 175
    invoke-direct {v2, v3, v8, v5}, Lengine/cache/MyBitmap;-><init>(III)V

    .line 174
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 177
    new-instance v2, Lengine/cache/MyBitmap;

    const v3, 0x7f0200b9

    .line 178
    invoke-direct {v2, v3, v6, v5}, Lengine/cache/MyBitmap;-><init>(III)V

    .line 177
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 179
    new-instance v2, Lengine/cache/MyBitmap;

    const v3, 0x7f0200ba

    .line 180
    invoke-direct {v2, v3, v6, v5}, Lengine/cache/MyBitmap;-><init>(III)V

    .line 179
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 182
    new-instance v2, Lengine/cache/MyBitmap;

    const v3, 0x7f0200b6

    .line 183
    invoke-direct {v2, v3, v7, v5}, Lengine/cache/MyBitmap;-><init>(III)V

    .line 182
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 184
    new-instance v2, Lengine/cache/MyBitmap;

    const v3, 0x7f0200bb

    .line 185
    invoke-direct {v2, v3, v7, v5}, Lengine/cache/MyBitmap;-><init>(III)V

    .line 184
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 187
    new-instance v2, Lengine/cache/MyBitmap;

    const v3, 0x7f0200bd

    .line 188
    invoke-direct {v2, v3, v7, v5}, Lengine/cache/MyBitmap;-><init>(III)V

    .line 187
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 189
    new-instance v2, Lengine/cache/MyBitmap;

    const v3, 0x7f0200bc

    const/16 v4, 0x12

    .line 190
    invoke-direct {v2, v3, v4, v5}, Lengine/cache/MyBitmap;-><init>(III)V

    .line 189
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 193
    invoke-static {v1, p0}, Lengine/cache/LoadMapBitmap;->initMoreBitmaps(Ljava/util/ArrayList;Landroid/content/Context;)Ljava/util/ArrayList;

    move-result-object v0

    .line 195
    .local v0, "arrayBitmaps_TEMP_SERCE":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/graphics/Bitmap;>;"
    sget-object v2, Lengine/cache/LoadMapBitmap;->arrayBitmapsSprite:Ljava/util/ArrayList;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 196
    sget-object v2, Lengine/cache/LoadMapBitmap;->arrayIDMap:Ljava/util/ArrayList;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 197
    return-void
.end method

.method private static optios(II)V
    .locals 6
    .param p0, "id"    # I
    .param p1, "c"    # I

    .prologue
    const/16 v5, 0x271e

    const/16 v4, 0x271d

    const/16 v3, 0x271c

    const/16 v2, 0x271b

    const/16 v1, 0x271a

    .line 331
    sget-object v0, Lengine/cache/LevelDef;->myBitmaps:[[Lengine/cache/MyBitmap;

    aget-object v0, v0, p0

    aget-object v0, v0, p1

    iget v0, v0, Lengine/cache/MyBitmap;->id:I

    if-ne v0, v1, :cond_1

    .line 332
    invoke-static {v1}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    sput-object v0, Lengine/cache/LoadMapBitmap;->idStrzalaFire:Ljava/lang/Integer;

    .line 365
    :cond_0
    :goto_0
    return-void

    .line 333
    :cond_1
    sget-object v0, Lengine/cache/LevelDef;->myBitmaps:[[Lengine/cache/MyBitmap;

    aget-object v0, v0, p0

    aget-object v0, v0, p1

    iget v0, v0, Lengine/cache/MyBitmap;->id:I

    if-ne v0, v2, :cond_2

    .line 334
    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    sput-object v0, Lengine/cache/LoadMapBitmap;->idStrzalaJajo:Ljava/lang/Integer;

    goto :goto_0

    .line 335
    :cond_2
    sget-object v0, Lengine/cache/LevelDef;->myBitmaps:[[Lengine/cache/MyBitmap;

    aget-object v0, v0, p0

    aget-object v0, v0, p1

    iget v0, v0, Lengine/cache/MyBitmap;->id:I

    if-ne v0, v3, :cond_3

    .line 336
    invoke-static {v3}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    sput-object v0, Lengine/cache/LoadMapBitmap;->idSluzu:Ljava/lang/Integer;

    goto :goto_0

    .line 337
    :cond_3
    sget-object v0, Lengine/cache/LevelDef;->myBitmaps:[[Lengine/cache/MyBitmap;

    aget-object v0, v0, p0

    aget-object v0, v0, p1

    iget v0, v0, Lengine/cache/MyBitmap;->id:I

    if-ne v0, v5, :cond_4

    .line 338
    invoke-static {v5}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    sput-object v0, Lengine/cache/LoadMapBitmap;->idWykalaczka_pion:Ljava/lang/Integer;

    goto :goto_0

    .line 339
    :cond_4
    sget-object v0, Lengine/cache/LevelDef;->myBitmaps:[[Lengine/cache/MyBitmap;

    aget-object v0, v0, p0

    aget-object v0, v0, p1

    iget v0, v0, Lengine/cache/MyBitmap;->id:I

    if-ne v0, v4, :cond_5

    .line 340
    invoke-static {v4}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    sput-object v0, Lengine/cache/LoadMapBitmap;->idWykalaczka_poziom:Ljava/lang/Integer;

    goto :goto_0

    .line 341
    :cond_5
    sget-object v0, Lengine/cache/LevelDef;->myBitmaps:[[Lengine/cache/MyBitmap;

    aget-object v0, v0, p0

    aget-object v0, v0, p1

    iget v0, v0, Lengine/cache/MyBitmap;->id:I

    const/16 v1, 0x271f

    if-ne v0, v1, :cond_6

    .line 342
    const/16 v0, 0x271f

    invoke-static {v0}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    sput-object v0, Lengine/cache/LoadMapBitmap;->idLina:Ljava/lang/Integer;

    goto :goto_0

    .line 345
    :cond_6
    sget-object v0, Lengine/cache/LevelDef;->myBitmaps:[[Lengine/cache/MyBitmap;

    aget-object v0, v0, p0

    aget-object v0, v0, p1

    iget v0, v0, Lengine/cache/MyBitmap;->id:I

    const/16 v1, 0x2722

    if-ne v0, v1, :cond_7

    .line 346
    const/16 v0, 0x2722

    invoke-static {v0}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    sput-object v0, Lengine/cache/LoadMapBitmap;->idCzajnikRight:Ljava/lang/Integer;

    goto/16 :goto_0

    .line 347
    :cond_7
    sget-object v0, Lengine/cache/LevelDef;->myBitmaps:[[Lengine/cache/MyBitmap;

    aget-object v0, v0, p0

    aget-object v0, v0, p1

    iget v0, v0, Lengine/cache/MyBitmap;->id:I

    const/16 v1, 0x2724

    if-ne v0, v1, :cond_8

    .line 348
    const/16 v0, 0x2724

    invoke-static {v0}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    sput-object v0, Lengine/cache/LoadMapBitmap;->idZeroMini:Ljava/lang/Integer;

    goto/16 :goto_0

    .line 352
    :cond_8
    sget-object v0, Lengine/cache/LevelDef;->myBitmaps:[[Lengine/cache/MyBitmap;

    aget-object v0, v0, p0

    aget-object v0, v0, p1

    iget v0, v0, Lengine/cache/MyBitmap;->id:I

    const/16 v1, 0x272e

    if-ne v0, v1, :cond_9

    .line 353
    sget-object v0, Lengine/cache/LevelDef;->myBitmaps:[[Lengine/cache/MyBitmap;

    aget-object v0, v0, p0

    aget-object v0, v0, p1

    iget v0, v0, Lengine/cache/MyBitmap;->id:I

    invoke-static {v0}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    sput-object v0, Lengine/cache/LoadMapBitmap;->idKeyMiniCzerwony:Ljava/lang/Integer;

    goto/16 :goto_0

    .line 355
    :cond_9
    sget-object v0, Lengine/cache/LevelDef;->myBitmaps:[[Lengine/cache/MyBitmap;

    aget-object v0, v0, p0

    aget-object v0, v0, p1

    iget v0, v0, Lengine/cache/MyBitmap;->id:I

    const/16 v1, 0x2730

    if-ne v0, v1, :cond_a

    .line 356
    sget-object v0, Lengine/cache/LevelDef;->myBitmaps:[[Lengine/cache/MyBitmap;

    aget-object v0, v0, p0

    aget-object v0, v0, p1

    iget v0, v0, Lengine/cache/MyBitmap;->id:I

    invoke-static {v0}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    sput-object v0, Lengine/cache/LoadMapBitmap;->idKeyMiniNiebieski:Ljava/lang/Integer;

    goto/16 :goto_0

    .line 358
    :cond_a
    sget-object v0, Lengine/cache/LevelDef;->myBitmaps:[[Lengine/cache/MyBitmap;

    aget-object v0, v0, p0

    aget-object v0, v0, p1

    iget v0, v0, Lengine/cache/MyBitmap;->id:I

    const/16 v1, 0x272f

    if-ne v0, v1, :cond_b

    .line 359
    sget-object v0, Lengine/cache/LevelDef;->myBitmaps:[[Lengine/cache/MyBitmap;

    aget-object v0, v0, p0

    aget-object v0, v0, p1

    iget v0, v0, Lengine/cache/MyBitmap;->id:I

    invoke-static {v0}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    sput-object v0, Lengine/cache/LoadMapBitmap;->idKeyMiniZielony:Ljava/lang/Integer;

    goto/16 :goto_0

    .line 361
    :cond_b
    sget-object v0, Lengine/cache/LevelDef;->myBitmaps:[[Lengine/cache/MyBitmap;

    aget-object v0, v0, p0

    aget-object v0, v0, p1

    iget v0, v0, Lengine/cache/MyBitmap;->id:I

    const/16 v1, 0x2731

    if-ne v0, v1, :cond_0

    .line 362
    sget-object v0, Lengine/cache/LevelDef;->myBitmaps:[[Lengine/cache/MyBitmap;

    aget-object v0, v0, p0

    aget-object v0, v0, p1

    iget v0, v0, Lengine/cache/MyBitmap;->id:I

    invoke-static {v0}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    sput-object v0, Lengine/cache/LoadMapBitmap;->idKeyMiniZolty:Ljava/lang/Integer;

    goto/16 :goto_0
.end method
