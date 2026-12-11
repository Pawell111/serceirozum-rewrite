.class public Lengine/factories/BonusFactory;
.super Ljava/lang/Object;
.source "BonusFactory.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getSpritesVector(Landroid/content/Context;Ljava/util/ArrayList;Lengine/game/logic/GameManager;)Ljava/util/ArrayList;
    .locals 16
    .param p0, "context"    # Landroid/content/Context;
    .param p2, "gameManager"    # Lengine/game/logic/GameManager;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/ArrayList",
            "<",
            "Ljava/util/ArrayList",
            "<",
            "Lengine/sprite/Tiled;",
            ">;>;",
            "Lengine/game/logic/GameManager;",
            ")",
            "Ljava/util/ArrayList",
            "<",
            "Lengine/sprite/Sprite;",
            ">;"
        }
    .end annotation

    .prologue
    .line 37
    .local p1, "mask":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/util/ArrayList<Lengine/sprite/Tiled;>;>;"
    new-instance v14, Ljava/util/ArrayList;

    invoke-direct {v14}, Ljava/util/ArrayList;-><init>()V

    .line 38
    .local v14, "result":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lengine/sprite/Sprite;>;"
    const/4 v13, 0x0

    .local v13, "i":I
    :goto_0
    invoke-virtual/range {p1 .. p1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lt v13, v1, :cond_0

    .line 755
    return-object v14

    .line 39
    :cond_0
    const/4 v15, 0x0

    .local v15, "x":I
    :goto_1
    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lt v15, v1, :cond_1

    .line 38
    add-int/lit8 v13, v13, 0x1

    goto :goto_0

    .line 42
    :cond_1
    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/ArrayList;

    invoke-virtual {v1, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lengine/sprite/Tiled;

    invoke-virtual {v1}, Lengine/sprite/Tiled;->getId()I

    move-result v1

    packed-switch v1, :pswitch_data_0

    .line 736
    :goto_2
    :pswitch_0
    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/ArrayList;

    invoke-virtual {v1, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lengine/sprite/Tiled;

    invoke-virtual {v1}, Lengine/sprite/Tiled;->getId()I

    move-result v1

    const/16 v2, 0x9c

    if-lt v1, v2, :cond_2

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/ArrayList;

    invoke-virtual {v1, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lengine/sprite/Tiled;

    invoke-virtual {v1}, Lengine/sprite/Tiled;->getId()I

    move-result v1

    const/16 v2, 0xa9

    if-gt v1, v2, :cond_2

    .line 737
    new-instance v1, Lengine/sprite/player/ZbieraneSprite;

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v2

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray0(I)I

    move-result v3

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getX()I

    move-result v2

    int-to-float v4, v2

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getY()I

    move-result v2

    int-to-float v5, v2

    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v6, v2, -0x1

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v7

    move-object/from16 v2, p0

    invoke-direct/range {v1 .. v7}, Lengine/sprite/player/ZbieraneSprite;-><init>(Landroid/content/Context;IFFII)V

    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 39
    :cond_2
    add-int/lit8 v15, v15, 0x1

    goto/16 :goto_1

    .line 45
    :pswitch_1
    new-instance v1, Lengine/sprite/bonus/KeySprite;

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v2

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v3

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getX()I

    move-result v2

    int-to-float v4, v2

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getY()I

    move-result v2

    int-to-float v5, v2

    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v6, v2, -0x1

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v7

    move-object/from16 v2, p0

    invoke-direct/range {v1 .. v7}, Lengine/sprite/bonus/KeySprite;-><init>(Landroid/content/Context;IFFII)V

    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_2

    .line 48
    :pswitch_2
    new-instance v1, Lengine/sprite/bonus/KeySprite;

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v2

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v3

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getX()I

    move-result v2

    int-to-float v4, v2

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getY()I

    move-result v2

    int-to-float v5, v2

    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v6, v2, -0x1

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v7

    move-object/from16 v2, p0

    invoke-direct/range {v1 .. v7}, Lengine/sprite/bonus/KeySprite;-><init>(Landroid/content/Context;IFFII)V

    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_2

    .line 52
    :pswitch_3
    new-instance v1, Lengine/sprite/bonus/KeySprite;

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v2

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v3

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getX()I

    move-result v2

    int-to-float v4, v2

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getY()I

    move-result v2

    int-to-float v5, v2

    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v6, v2, -0x1

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v7

    move-object/from16 v2, p0

    invoke-direct/range {v1 .. v7}, Lengine/sprite/bonus/KeySprite;-><init>(Landroid/content/Context;IFFII)V

    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_2

    .line 56
    :pswitch_4
    new-instance v1, Lengine/sprite/bonus/KeySprite;

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v2

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v3

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getX()I

    move-result v2

    int-to-float v4, v2

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getY()I

    move-result v2

    int-to-float v5, v2

    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v6, v2, -0x1

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v7

    move-object/from16 v2, p0

    invoke-direct/range {v1 .. v7}, Lengine/sprite/bonus/KeySprite;-><init>(Landroid/content/Context;IFFII)V

    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_2

    .line 63
    :pswitch_5
    new-instance v1, Lengine/sprite/bonus/NumberSprite;

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v2

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v3

    const/4 v4, 0x0

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getX()I

    move-result v2

    int-to-float v5, v2

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getY()I

    move-result v2

    int-to-float v6, v2

    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v7, v2, -0x1

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v8

    move-object/from16 v2, p0

    invoke-direct/range {v1 .. v8}, Lengine/sprite/bonus/NumberSprite;-><init>(Landroid/content/Context;IIFFII)V

    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_2

    .line 67
    :pswitch_6
    new-instance v1, Lengine/sprite/bonus/NumberSprite;

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v2

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v3

    const/4 v4, 0x1

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getX()I

    move-result v2

    int-to-float v5, v2

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getY()I

    move-result v2

    int-to-float v6, v2

    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v7, v2, -0x1

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v8

    move-object/from16 v2, p0

    invoke-direct/range {v1 .. v8}, Lengine/sprite/bonus/NumberSprite;-><init>(Landroid/content/Context;IIFFII)V

    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_2

    .line 71
    :pswitch_7
    new-instance v1, Lengine/sprite/bonus/NumberSprite;

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v2

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v3

    const/4 v4, 0x2

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getX()I

    move-result v2

    int-to-float v5, v2

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getY()I

    move-result v2

    int-to-float v6, v2

    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v7, v2, -0x1

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v8

    move-object/from16 v2, p0

    invoke-direct/range {v1 .. v8}, Lengine/sprite/bonus/NumberSprite;-><init>(Landroid/content/Context;IIFFII)V

    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_2

    .line 75
    :pswitch_8
    new-instance v1, Lengine/sprite/bonus/NumberSprite;

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v2

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v3

    const/4 v4, 0x3

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getX()I

    move-result v2

    int-to-float v5, v2

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getY()I

    move-result v2

    int-to-float v6, v2

    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v7, v2, -0x1

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v8

    move-object/from16 v2, p0

    invoke-direct/range {v1 .. v8}, Lengine/sprite/bonus/NumberSprite;-><init>(Landroid/content/Context;IIFFII)V

    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_2

    .line 79
    :pswitch_9
    new-instance v1, Lengine/sprite/bonus/NumberSprite;

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v2

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v3

    const/4 v4, 0x4

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getX()I

    move-result v2

    int-to-float v5, v2

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getY()I

    move-result v2

    int-to-float v6, v2

    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v7, v2, -0x1

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v8

    move-object/from16 v2, p0

    invoke-direct/range {v1 .. v8}, Lengine/sprite/bonus/NumberSprite;-><init>(Landroid/content/Context;IIFFII)V

    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_2

    .line 83
    :pswitch_a
    new-instance v1, Lengine/sprite/bonus/NumberSprite;

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v2

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v3

    const/4 v4, 0x5

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getX()I

    move-result v2

    int-to-float v5, v2

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getY()I

    move-result v2

    int-to-float v6, v2

    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v7, v2, -0x1

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v8

    move-object/from16 v2, p0

    invoke-direct/range {v1 .. v8}, Lengine/sprite/bonus/NumberSprite;-><init>(Landroid/content/Context;IIFFII)V

    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_2

    .line 87
    :pswitch_b
    new-instance v1, Lengine/sprite/bonus/NumberSprite;

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v2

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v3

    const/4 v4, 0x6

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getX()I

    move-result v2

    int-to-float v5, v2

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getY()I

    move-result v2

    int-to-float v6, v2

    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v7, v2, -0x1

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v8

    move-object/from16 v2, p0

    invoke-direct/range {v1 .. v8}, Lengine/sprite/bonus/NumberSprite;-><init>(Landroid/content/Context;IIFFII)V

    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_2

    .line 91
    :pswitch_c
    new-instance v1, Lengine/sprite/bonus/NumberSprite;

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v2

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v3

    const/4 v4, 0x7

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getX()I

    move-result v2

    int-to-float v5, v2

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getY()I

    move-result v2

    int-to-float v6, v2

    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v7, v2, -0x1

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v8

    move-object/from16 v2, p0

    invoke-direct/range {v1 .. v8}, Lengine/sprite/bonus/NumberSprite;-><init>(Landroid/content/Context;IIFFII)V

    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_2

    .line 95
    :pswitch_d
    new-instance v1, Lengine/sprite/bonus/NumberSprite;

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v2

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v3

    const/16 v4, 0x8

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getX()I

    move-result v2

    int-to-float v5, v2

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getY()I

    move-result v2

    int-to-float v6, v2

    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v7, v2, -0x1

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v8

    move-object/from16 v2, p0

    invoke-direct/range {v1 .. v8}, Lengine/sprite/bonus/NumberSprite;-><init>(Landroid/content/Context;IIFFII)V

    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_2

    .line 102
    :pswitch_e
    new-instance v1, Lengine/sprite/bonus/ImageSprite;

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v2

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v3

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getX()I

    move-result v2

    int-to-float v4, v2

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getY()I

    move-result v2

    int-to-float v5, v2

    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v6, v2, -0x1

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v7

    move-object/from16 v2, p0

    invoke-direct/range {v1 .. v7}, Lengine/sprite/bonus/ImageSprite;-><init>(Landroid/content/Context;IFFII)V

    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_2

    .line 106
    :pswitch_f
    new-instance v1, Lengine/sprite/bonus/ImageSprite;

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v2

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v3

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getX()I

    move-result v2

    int-to-float v4, v2

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getY()I

    move-result v2

    int-to-float v5, v2

    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v6, v2, -0x1

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v7

    move-object/from16 v2, p0

    invoke-direct/range {v1 .. v7}, Lengine/sprite/bonus/ImageSprite;-><init>(Landroid/content/Context;IFFII)V

    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_2

    .line 110
    :pswitch_10
    new-instance v1, Lengine/sprite/bonus/ImageSprite;

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v2

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v3

    .line 111
    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getX()I

    move-result v2

    int-to-float v4, v2

    .line 114
    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getY()I

    move-result v2

    int-to-float v5, v2

    .line 115
    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v6, v2, -0x1

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v7

    move-object/from16 v2, p0

    invoke-direct/range {v1 .. v7}, Lengine/sprite/bonus/ImageSprite;-><init>(Landroid/content/Context;IFFII)V

    .line 110
    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_2

    .line 119
    :pswitch_11
    new-instance v1, Lengine/sprite/bonus/ImageSprite;

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v2

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v3

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getX()I

    move-result v2

    int-to-float v4, v2

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getY()I

    move-result v2

    int-to-float v5, v2

    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v6, v2, -0x1

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v7

    move-object/from16 v2, p0

    invoke-direct/range {v1 .. v7}, Lengine/sprite/bonus/ImageSprite;-><init>(Landroid/content/Context;IFFII)V

    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_2

    .line 123
    :pswitch_12
    new-instance v1, Lengine/sprite/bonus/ImageSprite;

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v2

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v3

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getX()I

    move-result v2

    int-to-float v4, v2

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getY()I

    move-result v2

    int-to-float v5, v2

    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v6, v2, -0x1

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v7

    move-object/from16 v2, p0

    invoke-direct/range {v1 .. v7}, Lengine/sprite/bonus/ImageSprite;-><init>(Landroid/content/Context;IFFII)V

    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_2

    .line 127
    :pswitch_13
    new-instance v1, Lengine/sprite/bonus/ImageSprite;

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v2

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v3

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getX()I

    move-result v2

    int-to-float v4, v2

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getY()I

    move-result v2

    int-to-float v5, v2

    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v6, v2, -0x1

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v7

    move-object/from16 v2, p0

    invoke-direct/range {v1 .. v7}, Lengine/sprite/bonus/ImageSprite;-><init>(Landroid/content/Context;IFFII)V

    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_2

    .line 134
    :pswitch_14
    new-instance v1, Lengine/sprite/bonus/PlatformSprite;

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v2

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v3

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getX()I

    move-result v2

    int-to-float v4, v2

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getY()I

    move-result v2

    int-to-float v5, v2

    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v6, v2, -0x1

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v7

    const/16 v2, 0x2710

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    .line 135
    const/16 v2, 0x2712

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    move-object/from16 v2, p0

    invoke-direct/range {v1 .. v9}, Lengine/sprite/bonus/PlatformSprite;-><init>(Landroid/content/Context;IFFIILjava/lang/Integer;Ljava/lang/Integer;)V

    .line 134
    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_2

    .line 139
    :pswitch_15
    new-instance v1, Lengine/sprite/bonus/PlatformSprite;

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v2

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v3

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getX()I

    move-result v2

    int-to-float v4, v2

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getY()I

    move-result v2

    int-to-float v5, v2

    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v6, v2, -0x1

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v7

    const/16 v2, 0x2710

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    .line 140
    const/16 v2, 0x2713

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    move-object/from16 v2, p0

    invoke-direct/range {v1 .. v9}, Lengine/sprite/bonus/PlatformSprite;-><init>(Landroid/content/Context;IFFIILjava/lang/Integer;Ljava/lang/Integer;)V

    .line 139
    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_2

    .line 147
    :pswitch_16
    new-instance v1, Lengine/sprite/bonus/PlatformSprite;

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v2

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v3

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getX()I

    move-result v2

    int-to-float v4, v2

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getY()I

    move-result v2

    int-to-float v5, v2

    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v6, v2, -0x1

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v7

    const/16 v2, 0x2711

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    .line 148
    const/16 v2, 0x2714

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    move-object/from16 v2, p0

    invoke-direct/range {v1 .. v9}, Lengine/sprite/bonus/PlatformSprite;-><init>(Landroid/content/Context;IFFIILjava/lang/Integer;Ljava/lang/Integer;)V

    .line 147
    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_2

    .line 153
    :pswitch_17
    new-instance v1, Lengine/sprite/bonus/PlatformSprite;

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v2

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v3

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getX()I

    move-result v2

    int-to-float v4, v2

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getY()I

    move-result v2

    int-to-float v5, v2

    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v6, v2, -0x1

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v7

    const/16 v2, 0x2711

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    .line 154
    const/16 v2, 0x2712

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    move-object/from16 v2, p0

    invoke-direct/range {v1 .. v9}, Lengine/sprite/bonus/PlatformSprite;-><init>(Landroid/content/Context;IFFIILjava/lang/Integer;Ljava/lang/Integer;)V

    .line 153
    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_2

    .line 159
    :pswitch_18
    new-instance v1, Lengine/sprite/bonus/PlatformSprite;

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v2

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v3

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getX()I

    move-result v2

    int-to-float v4, v2

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getY()I

    move-result v2

    int-to-float v5, v2

    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v6, v2, -0x1

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v7

    const/16 v2, 0x2711

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    .line 160
    const/16 v2, 0x2713

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    move-object/from16 v2, p0

    invoke-direct/range {v1 .. v9}, Lengine/sprite/bonus/PlatformSprite;-><init>(Landroid/content/Context;IFFIILjava/lang/Integer;Ljava/lang/Integer;)V

    .line 159
    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_2

    .line 165
    :pswitch_19
    new-instance v1, Lengine/sprite/bonus/PlatformSprite;

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v2

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v3

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getX()I

    move-result v2

    int-to-float v4, v2

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getY()I

    move-result v2

    int-to-float v5, v2

    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v6, v2, -0x1

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v7

    const/16 v2, 0x2711

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    .line 166
    const/16 v2, 0x2721

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    move-object/from16 v2, p0

    invoke-direct/range {v1 .. v9}, Lengine/sprite/bonus/PlatformSprite;-><init>(Landroid/content/Context;IFFIILjava/lang/Integer;Ljava/lang/Integer;)V

    .line 165
    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_2

    .line 174
    :pswitch_1a
    new-instance v1, Lengine/sprite/bonus/PlatformSprite;

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v2

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v3

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getX()I

    move-result v2

    int-to-float v4, v2

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getY()I

    move-result v2

    int-to-float v5, v2

    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v6, v2, -0x1

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v7

    const/16 v2, 0x2710

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    .line 175
    const/16 v2, 0x2714

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    move-object/from16 v2, p0

    invoke-direct/range {v1 .. v9}, Lengine/sprite/bonus/PlatformSprite;-><init>(Landroid/content/Context;IFFIILjava/lang/Integer;Ljava/lang/Integer;)V

    .line 174
    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_2

    .line 180
    :pswitch_1b
    new-instance v1, Lengine/sprite/bonus/PlatformSprite;

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v2

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v3

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getX()I

    move-result v2

    int-to-float v4, v2

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getY()I

    move-result v2

    int-to-float v5, v2

    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v6, v2, -0x1

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v7

    const/16 v2, 0x2710

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    .line 181
    const/16 v2, 0x2712

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    move-object/from16 v2, p0

    invoke-direct/range {v1 .. v9}, Lengine/sprite/bonus/PlatformSprite;-><init>(Landroid/content/Context;IFFIILjava/lang/Integer;Ljava/lang/Integer;)V

    .line 180
    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_2

    .line 186
    :pswitch_1c
    new-instance v1, Lengine/sprite/bonus/PlatformSprite;

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v2

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v3

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getX()I

    move-result v2

    int-to-float v4, v2

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getY()I

    move-result v2

    int-to-float v5, v2

    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v6, v2, -0x1

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v7

    const/16 v2, 0x2710

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    .line 187
    const/16 v2, 0x2713

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    move-object/from16 v2, p0

    invoke-direct/range {v1 .. v9}, Lengine/sprite/bonus/PlatformSprite;-><init>(Landroid/content/Context;IFFIILjava/lang/Integer;Ljava/lang/Integer;)V

    .line 186
    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_2

    .line 192
    :pswitch_1d
    new-instance v1, Lengine/sprite/bonus/PlatformSprite;

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v2

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v3

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getX()I

    move-result v2

    int-to-float v4, v2

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getY()I

    move-result v2

    int-to-float v5, v2

    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v6, v2, -0x1

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v7

    const/16 v2, 0x2710

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    .line 193
    const/16 v2, 0x2721

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    move-object/from16 v2, p0

    invoke-direct/range {v1 .. v9}, Lengine/sprite/bonus/PlatformSprite;-><init>(Landroid/content/Context;IFFIILjava/lang/Integer;Ljava/lang/Integer;)V

    .line 192
    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_2

    .line 201
    :pswitch_1e
    new-instance v1, Lengine/sprite/bonus/ButtonSprite;

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v2

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v3

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getX()I

    move-result v2

    int-to-float v4, v2

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getY()I

    move-result v2

    int-to-float v5, v2

    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v6, v2, -0x1

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v7

    .line 202
    const/4 v2, 0x3

    new-array v8, v2, [I

    fill-array-data v8, :array_0

    .line 203
    const/16 v2, 0x2712

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    move-object/from16 v2, p0

    invoke-direct/range {v1 .. v9}, Lengine/sprite/bonus/ButtonSprite;-><init>(Landroid/content/Context;IFFII[ILjava/lang/Integer;)V

    .line 201
    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 205
    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lengine/sprite/bonus/ButtonSprite;

    new-instance v2, Lengine/sprite/bonus/EventForPlatform;

    invoke-direct {v2}, Lengine/sprite/bonus/EventForPlatform;-><init>()V

    invoke-virtual {v1, v2}, Lengine/sprite/bonus/ButtonSprite;->setEvent(Lengine/sprite/bonus/Event;)V

    goto/16 :goto_2

    .line 209
    :pswitch_1f
    new-instance v1, Lengine/sprite/bonus/ButtonSprite;

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v2

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v3

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getX()I

    move-result v2

    int-to-float v4, v2

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getY()I

    move-result v2

    int-to-float v5, v2

    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v6, v2, -0x1

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v7

    .line 210
    const/4 v2, 0x2

    new-array v8, v2, [I

    fill-array-data v8, :array_1

    .line 211
    const/16 v2, 0x2714

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    move-object/from16 v2, p0

    invoke-direct/range {v1 .. v9}, Lengine/sprite/bonus/ButtonSprite;-><init>(Landroid/content/Context;IFFII[ILjava/lang/Integer;)V

    .line 209
    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 213
    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lengine/sprite/bonus/ButtonSprite;

    new-instance v2, Lengine/sprite/bonus/EventForPlatform;

    invoke-direct {v2}, Lengine/sprite/bonus/EventForPlatform;-><init>()V

    invoke-virtual {v1, v2}, Lengine/sprite/bonus/ButtonSprite;->setEvent(Lengine/sprite/bonus/Event;)V

    goto/16 :goto_2

    .line 217
    :pswitch_20
    new-instance v1, Lengine/sprite/bonus/ButtonSprite;

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v2

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v3

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getX()I

    move-result v2

    int-to-float v4, v2

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getY()I

    move-result v2

    int-to-float v5, v2

    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v6, v2, -0x1

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v7

    .line 218
    const/4 v2, 0x3

    new-array v8, v2, [I

    fill-array-data v8, :array_2

    .line 219
    const/16 v2, 0x2713

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    move-object/from16 v2, p0

    invoke-direct/range {v1 .. v9}, Lengine/sprite/bonus/ButtonSprite;-><init>(Landroid/content/Context;IFFII[ILjava/lang/Integer;)V

    .line 217
    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 221
    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lengine/sprite/bonus/ButtonSprite;

    new-instance v2, Lengine/sprite/bonus/EventForPlatform;

    invoke-direct {v2}, Lengine/sprite/bonus/EventForPlatform;-><init>()V

    invoke-virtual {v1, v2}, Lengine/sprite/bonus/ButtonSprite;->setEvent(Lengine/sprite/bonus/Event;)V

    goto/16 :goto_2

    .line 225
    :pswitch_21
    new-instance v1, Lengine/sprite/bonus/ButtonSprite;

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v2

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v3

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getX()I

    move-result v2

    int-to-float v4, v2

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getY()I

    move-result v2

    int-to-float v5, v2

    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v6, v2, -0x1

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v7

    .line 226
    const/4 v2, 0x2

    new-array v8, v2, [I

    fill-array-data v8, :array_3

    .line 227
    const/16 v2, 0x2721

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    move-object/from16 v2, p0

    invoke-direct/range {v1 .. v9}, Lengine/sprite/bonus/ButtonSprite;-><init>(Landroid/content/Context;IFFII[ILjava/lang/Integer;)V

    .line 225
    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 229
    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lengine/sprite/bonus/ButtonSprite;

    new-instance v2, Lengine/sprite/bonus/EventForPlatform;

    invoke-direct {v2}, Lengine/sprite/bonus/EventForPlatform;-><init>()V

    invoke-virtual {v1, v2}, Lengine/sprite/bonus/ButtonSprite;->setEvent(Lengine/sprite/bonus/Event;)V

    goto/16 :goto_2

    .line 236
    :pswitch_22
    new-instance v1, Lengine/sprite/bonus/ButtonSprite;

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v2

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v3

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getX()I

    move-result v2

    int-to-float v4, v2

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getY()I

    move-result v2

    int-to-float v5, v2

    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v6, v2, -0x1

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v7

    .line 237
    const/4 v2, 0x2

    new-array v8, v2, [I

    fill-array-data v8, :array_4

    .line 238
    const/16 v2, 0x2714

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    move-object/from16 v2, p0

    invoke-direct/range {v1 .. v9}, Lengine/sprite/bonus/ButtonSprite;-><init>(Landroid/content/Context;IFFII[ILjava/lang/Integer;)V

    .line 236
    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 240
    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lengine/sprite/bonus/ButtonSprite;

    new-instance v2, Lengine/sprite/bonus/EventForPlatform;

    invoke-direct {v2}, Lengine/sprite/bonus/EventForPlatform;-><init>()V

    invoke-virtual {v1, v2}, Lengine/sprite/bonus/ButtonSprite;->setEvent(Lengine/sprite/bonus/Event;)V

    goto/16 :goto_2

    .line 244
    :pswitch_23
    new-instance v1, Lengine/sprite/bonus/ButtonSprite;

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v2

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v3

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getX()I

    move-result v2

    int-to-float v4, v2

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getY()I

    move-result v2

    int-to-float v5, v2

    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v6, v2, -0x1

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v7

    .line 245
    const/4 v2, 0x3

    new-array v8, v2, [I

    fill-array-data v8, :array_5

    .line 246
    const/16 v2, 0x2712

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    move-object/from16 v2, p0

    invoke-direct/range {v1 .. v9}, Lengine/sprite/bonus/ButtonSprite;-><init>(Landroid/content/Context;IFFII[ILjava/lang/Integer;)V

    .line 244
    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 248
    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lengine/sprite/bonus/ButtonSprite;

    new-instance v2, Lengine/sprite/bonus/EventForPlatform;

    invoke-direct {v2}, Lengine/sprite/bonus/EventForPlatform;-><init>()V

    invoke-virtual {v1, v2}, Lengine/sprite/bonus/ButtonSprite;->setEvent(Lengine/sprite/bonus/Event;)V

    goto/16 :goto_2

    .line 252
    :pswitch_24
    new-instance v1, Lengine/sprite/bonus/ButtonSprite;

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v2

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v3

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getX()I

    move-result v2

    int-to-float v4, v2

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getY()I

    move-result v2

    int-to-float v5, v2

    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v6, v2, -0x1

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v7

    .line 253
    const/4 v2, 0x3

    new-array v8, v2, [I

    fill-array-data v8, :array_6

    .line 254
    const/16 v2, 0x2713

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    move-object/from16 v2, p0

    invoke-direct/range {v1 .. v9}, Lengine/sprite/bonus/ButtonSprite;-><init>(Landroid/content/Context;IFFII[ILjava/lang/Integer;)V

    .line 252
    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 256
    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lengine/sprite/bonus/ButtonSprite;

    new-instance v2, Lengine/sprite/bonus/EventForPlatform;

    invoke-direct {v2}, Lengine/sprite/bonus/EventForPlatform;-><init>()V

    invoke-virtual {v1, v2}, Lengine/sprite/bonus/ButtonSprite;->setEvent(Lengine/sprite/bonus/Event;)V

    goto/16 :goto_2

    .line 260
    :pswitch_25
    new-instance v1, Lengine/sprite/bonus/ButtonSprite;

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v2

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v3

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getX()I

    move-result v2

    int-to-float v4, v2

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getY()I

    move-result v2

    int-to-float v5, v2

    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v6, v2, -0x1

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v7

    .line 261
    const/4 v2, 0x2

    new-array v8, v2, [I

    fill-array-data v8, :array_7

    .line 262
    const/16 v2, 0x2721

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    move-object/from16 v2, p0

    invoke-direct/range {v1 .. v9}, Lengine/sprite/bonus/ButtonSprite;-><init>(Landroid/content/Context;IFFII[ILjava/lang/Integer;)V

    .line 260
    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 264
    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lengine/sprite/bonus/ButtonSprite;

    new-instance v2, Lengine/sprite/bonus/EventForPlatform;

    invoke-direct {v2}, Lengine/sprite/bonus/EventForPlatform;-><init>()V

    invoke-virtual {v1, v2}, Lengine/sprite/bonus/ButtonSprite;->setEvent(Lengine/sprite/bonus/Event;)V

    goto/16 :goto_2

    .line 271
    :pswitch_26
    new-instance v1, Lengine/sprite/bonus/ButtonSprite;

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v2

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v3

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getX()I

    move-result v2

    int-to-float v4, v2

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getY()I

    move-result v2

    int-to-float v5, v2

    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v6, v2, -0x1

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v7

    .line 272
    const/4 v2, 0x1

    new-array v8, v2, [I

    const/4 v2, 0x0

    const/16 v9, 0xc4

    aput v9, v8, v2

    const/4 v9, 0x0

    move-object/from16 v2, p0

    invoke-direct/range {v1 .. v9}, Lengine/sprite/bonus/ButtonSprite;-><init>(Landroid/content/Context;IFFII[ILjava/lang/Integer;)V

    .line 271
    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 274
    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lengine/sprite/bonus/ButtonSprite;

    new-instance v2, Lengine/sprite/bonus/EventForPlatform;

    invoke-direct {v2}, Lengine/sprite/bonus/EventForPlatform;-><init>()V

    invoke-virtual {v1, v2}, Lengine/sprite/bonus/ButtonSprite;->setEvent(Lengine/sprite/bonus/Event;)V

    goto/16 :goto_2

    .line 281
    :pswitch_27
    new-instance v1, Lengine/sprite/bonus/ButtonSprite;

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v2

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v3

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getX()I

    move-result v2

    int-to-float v4, v2

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getY()I

    move-result v2

    int-to-float v5, v2

    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v6, v2, -0x1

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v7

    .line 282
    const/4 v2, 0x1

    new-array v8, v2, [I

    const/4 v2, 0x0

    const/16 v9, 0x10

    aput v9, v8, v2

    const/16 v2, 0x2712

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    move-object/from16 v2, p0

    invoke-direct/range {v1 .. v9}, Lengine/sprite/bonus/ButtonSprite;-><init>(Landroid/content/Context;IFFII[ILjava/lang/Integer;)V

    .line 281
    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 284
    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lengine/sprite/bonus/ButtonSprite;

    new-instance v2, Lengine/sprite/bonus/EventForPlatform;

    invoke-direct {v2}, Lengine/sprite/bonus/EventForPlatform;-><init>()V

    invoke-virtual {v1, v2}, Lengine/sprite/bonus/ButtonSprite;->setEvent(Lengine/sprite/bonus/Event;)V

    goto/16 :goto_2

    .line 288
    :pswitch_28
    new-instance v1, Lengine/sprite/bonus/ButtonSprite;

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v2

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v3

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getX()I

    move-result v2

    int-to-float v4, v2

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getY()I

    move-result v2

    int-to-float v5, v2

    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v6, v2, -0x1

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v7

    .line 289
    const/4 v2, 0x1

    new-array v8, v2, [I

    const/4 v2, 0x0

    const/16 v9, 0x12

    aput v9, v8, v2

    const/16 v2, 0x2714

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    move-object/from16 v2, p0

    invoke-direct/range {v1 .. v9}, Lengine/sprite/bonus/ButtonSprite;-><init>(Landroid/content/Context;IFFII[ILjava/lang/Integer;)V

    .line 288
    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 291
    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lengine/sprite/bonus/ButtonSprite;

    new-instance v2, Lengine/sprite/bonus/EventForPlatform;

    invoke-direct {v2}, Lengine/sprite/bonus/EventForPlatform;-><init>()V

    invoke-virtual {v1, v2}, Lengine/sprite/bonus/ButtonSprite;->setEvent(Lengine/sprite/bonus/Event;)V

    goto/16 :goto_2

    .line 295
    :pswitch_29
    new-instance v1, Lengine/sprite/bonus/ButtonSprite;

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v2

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v3

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getX()I

    move-result v2

    int-to-float v4, v2

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getY()I

    move-result v2

    int-to-float v5, v2

    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v6, v2, -0x1

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v7

    .line 296
    const/4 v2, 0x1

    new-array v8, v2, [I

    const/4 v2, 0x0

    const/16 v9, 0x11

    aput v9, v8, v2

    const/16 v2, 0x2713

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    move-object/from16 v2, p0

    invoke-direct/range {v1 .. v9}, Lengine/sprite/bonus/ButtonSprite;-><init>(Landroid/content/Context;IFFII[ILjava/lang/Integer;)V

    .line 295
    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 298
    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lengine/sprite/bonus/ButtonSprite;

    new-instance v2, Lengine/sprite/bonus/EventForPlatform;

    invoke-direct {v2}, Lengine/sprite/bonus/EventForPlatform;-><init>()V

    invoke-virtual {v1, v2}, Lengine/sprite/bonus/ButtonSprite;->setEvent(Lengine/sprite/bonus/Event;)V

    goto/16 :goto_2

    .line 303
    :pswitch_2a
    new-instance v1, Lengine/sprite/bonus/ButtonSprite;

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v2

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v3

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getX()I

    move-result v2

    int-to-float v4, v2

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getY()I

    move-result v2

    int-to-float v5, v2

    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v6, v2, -0x1

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v7

    .line 304
    const/4 v2, 0x1

    new-array v8, v2, [I

    const/4 v2, 0x0

    const/16 v9, 0x13

    aput v9, v8, v2

    const/16 v2, 0x2721

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    move-object/from16 v2, p0

    invoke-direct/range {v1 .. v9}, Lengine/sprite/bonus/ButtonSprite;-><init>(Landroid/content/Context;IFFII[ILjava/lang/Integer;)V

    .line 303
    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 306
    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lengine/sprite/bonus/ButtonSprite;

    new-instance v2, Lengine/sprite/bonus/EventForPlatform;

    invoke-direct {v2}, Lengine/sprite/bonus/EventForPlatform;-><init>()V

    invoke-virtual {v1, v2}, Lengine/sprite/bonus/ButtonSprite;->setEvent(Lengine/sprite/bonus/Event;)V

    goto/16 :goto_2

    .line 313
    :pswitch_2b
    new-instance v1, Lengine/sprite/bonus/DrzwiSprite;

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v2

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v3

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getX()I

    move-result v2

    int-to-float v4, v2

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getY()I

    move-result v2

    int-to-float v5, v2

    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v6, v2, -0x1

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v7

    .line 314
    const/16 v2, 0x2719

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v8

    .line 315
    const/16 v2, 0x2715

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    .line 316
    const/16 v10, 0x7d

    const/4 v11, 0x1

    const/4 v12, 0x1

    move-object/from16 v2, p0

    invoke-direct/range {v1 .. v12}, Lengine/sprite/bonus/DrzwiSprite;-><init>(Landroid/content/Context;IFFIIILjava/lang/Integer;IIZ)V

    .line 313
    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_2

    .line 321
    :pswitch_2c
    new-instance v1, Lengine/sprite/bonus/DrzwiSprite;

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v2

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v3

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getX()I

    move-result v2

    int-to-float v4, v2

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getY()I

    move-result v2

    int-to-float v5, v2

    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v6, v2, -0x1

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v7

    .line 322
    const/16 v2, 0x2716

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v8

    .line 323
    const/16 v2, 0x2715

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    .line 324
    const/16 v10, 0x7a

    const/4 v11, 0x1

    const/4 v12, 0x1

    move-object/from16 v2, p0

    invoke-direct/range {v1 .. v12}, Lengine/sprite/bonus/DrzwiSprite;-><init>(Landroid/content/Context;IFFIIILjava/lang/Integer;IIZ)V

    .line 321
    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_2

    .line 329
    :pswitch_2d
    new-instance v1, Lengine/sprite/bonus/DrzwiSprite;

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v2

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v3

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getX()I

    move-result v2

    int-to-float v4, v2

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getY()I

    move-result v2

    int-to-float v5, v2

    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v6, v2, -0x1

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v7

    .line 330
    const/16 v2, 0x2718

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v8

    .line 331
    const/16 v2, 0x2715

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    .line 332
    const/16 v10, 0x7c

    const/4 v11, 0x1

    const/4 v12, 0x1

    move-object/from16 v2, p0

    invoke-direct/range {v1 .. v12}, Lengine/sprite/bonus/DrzwiSprite;-><init>(Landroid/content/Context;IFFIIILjava/lang/Integer;IIZ)V

    .line 329
    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_2

    .line 337
    :pswitch_2e
    new-instance v1, Lengine/sprite/bonus/DrzwiSprite;

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v2

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v3

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getX()I

    move-result v2

    int-to-float v4, v2

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getY()I

    move-result v2

    int-to-float v5, v2

    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v6, v2, -0x1

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v7

    .line 338
    const/16 v2, 0x2717

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v8

    .line 339
    const/16 v2, 0x2715

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    .line 340
    const/16 v10, 0x7b

    const/4 v11, 0x1

    const/4 v12, 0x1

    move-object/from16 v2, p0

    invoke-direct/range {v1 .. v12}, Lengine/sprite/bonus/DrzwiSprite;-><init>(Landroid/content/Context;IFFIIILjava/lang/Integer;IIZ)V

    .line 337
    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_2

    .line 348
    :pswitch_2f
    new-instance v1, Lengine/sprite/bonus/DrzwiSprite;

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v2

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v3

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getX()I

    move-result v2

    int-to-float v4, v2

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getY()I

    move-result v2

    int-to-float v5, v2

    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v6, v2, -0x1

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v7

    .line 349
    const/16 v2, 0x2717

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v8

    const/4 v9, 0x0

    .line 350
    const/16 v10, 0x7b

    const/4 v11, 0x2

    const/4 v12, 0x0

    move-object/from16 v2, p0

    invoke-direct/range {v1 .. v12}, Lengine/sprite/bonus/DrzwiSprite;-><init>(Landroid/content/Context;IFFIIILjava/lang/Integer;IIZ)V

    .line 348
    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_2

    .line 355
    :pswitch_30
    new-instance v1, Lengine/sprite/bonus/DrzwiSprite;

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v2

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v3

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getX()I

    move-result v2

    int-to-float v4, v2

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getY()I

    move-result v2

    int-to-float v5, v2

    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v6, v2, -0x1

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v7

    .line 356
    const/16 v2, 0x2719

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v8

    const/4 v9, 0x0

    .line 357
    const/16 v10, 0x7d

    const/4 v11, 0x2

    const/4 v12, 0x0

    move-object/from16 v2, p0

    invoke-direct/range {v1 .. v12}, Lengine/sprite/bonus/DrzwiSprite;-><init>(Landroid/content/Context;IFFIIILjava/lang/Integer;IIZ)V

    .line 355
    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_2

    .line 362
    :pswitch_31
    new-instance v1, Lengine/sprite/bonus/DrzwiSprite;

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v2

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v3

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getX()I

    move-result v2

    int-to-float v4, v2

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getY()I

    move-result v2

    int-to-float v5, v2

    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v6, v2, -0x1

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v7

    .line 363
    const/16 v2, 0x2716

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v8

    const/4 v9, 0x0

    .line 364
    const/16 v10, 0x7a

    const/4 v11, 0x2

    const/4 v12, 0x0

    move-object/from16 v2, p0

    invoke-direct/range {v1 .. v12}, Lengine/sprite/bonus/DrzwiSprite;-><init>(Landroid/content/Context;IFFIIILjava/lang/Integer;IIZ)V

    .line 362
    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_2

    .line 369
    :pswitch_32
    new-instance v1, Lengine/sprite/bonus/DrzwiSprite;

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v2

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v3

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getX()I

    move-result v2

    int-to-float v4, v2

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getY()I

    move-result v2

    int-to-float v5, v2

    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v6, v2, -0x1

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v7

    .line 370
    const/16 v2, 0x2718

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v8

    const/4 v9, 0x0

    .line 371
    const/16 v10, 0x7c

    const/4 v11, 0x2

    const/4 v12, 0x0

    move-object/from16 v2, p0

    invoke-direct/range {v1 .. v12}, Lengine/sprite/bonus/DrzwiSprite;-><init>(Landroid/content/Context;IFFIIILjava/lang/Integer;IIZ)V

    .line 369
    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_2

    .line 379
    :pswitch_33
    new-instance v1, Lengine/sprite/bonus/DrzwiSprite;

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v2

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v3

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getX()I

    move-result v2

    int-to-float v4, v2

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getY()I

    move-result v2

    int-to-float v5, v2

    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v6, v2, -0x1

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v7

    .line 380
    const/16 v2, 0x2717

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v8

    const/4 v9, 0x0

    .line 381
    const/16 v10, 0x7b

    const/4 v11, 0x2

    const/4 v12, 0x0

    move-object/from16 v2, p0

    invoke-direct/range {v1 .. v12}, Lengine/sprite/bonus/DrzwiSprite;-><init>(Landroid/content/Context;IFFIIILjava/lang/Integer;IIZ)V

    .line 379
    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_2

    .line 386
    :pswitch_34
    new-instance v1, Lengine/sprite/bonus/DrzwiSprite;

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v2

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v3

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getX()I

    move-result v2

    int-to-float v4, v2

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getY()I

    move-result v2

    int-to-float v5, v2

    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v6, v2, -0x1

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v7

    .line 387
    const/16 v2, 0x2719

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v8

    const/4 v9, 0x0

    .line 388
    const/16 v10, 0x7d

    const/4 v11, 0x2

    const/4 v12, 0x0

    move-object/from16 v2, p0

    invoke-direct/range {v1 .. v12}, Lengine/sprite/bonus/DrzwiSprite;-><init>(Landroid/content/Context;IFFIIILjava/lang/Integer;IIZ)V

    .line 386
    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_2

    .line 393
    :pswitch_35
    new-instance v1, Lengine/sprite/bonus/DrzwiSprite;

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v2

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v3

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getX()I

    move-result v2

    int-to-float v4, v2

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getY()I

    move-result v2

    int-to-float v5, v2

    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v6, v2, -0x1

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v7

    .line 394
    const/16 v2, 0x2716

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v8

    const/4 v9, 0x0

    .line 395
    const/16 v10, 0x7a

    const/4 v11, 0x2

    const/4 v12, 0x0

    move-object/from16 v2, p0

    invoke-direct/range {v1 .. v12}, Lengine/sprite/bonus/DrzwiSprite;-><init>(Landroid/content/Context;IFFIIILjava/lang/Integer;IIZ)V

    .line 393
    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_2

    .line 400
    :pswitch_36
    new-instance v1, Lengine/sprite/bonus/DrzwiSprite;

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v2

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v3

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getX()I

    move-result v2

    int-to-float v4, v2

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getY()I

    move-result v2

    int-to-float v5, v2

    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v6, v2, -0x1

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v7

    .line 401
    const/16 v2, 0x2718

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v8

    const/4 v9, 0x0

    .line 402
    const/16 v10, 0x7c

    const/4 v11, 0x2

    const/4 v12, 0x0

    move-object/from16 v2, p0

    invoke-direct/range {v1 .. v12}, Lengine/sprite/bonus/DrzwiSprite;-><init>(Landroid/content/Context;IFFIIILjava/lang/Integer;IIZ)V

    .line 400
    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_2

    .line 410
    :pswitch_37
    new-instance v1, Lengine/sprite/bonus/EndSprite;

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v2

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray0(I)I

    move-result v3

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getX()I

    move-result v2

    int-to-float v4, v2

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getY()I

    move-result v2

    int-to-float v5, v2

    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v6, v2, -0x1

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v7

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object/from16 v2, p0

    invoke-direct/range {v1 .. v9}, Lengine/sprite/bonus/EndSprite;-><init>(Landroid/content/Context;IFFII[ILjava/lang/Integer;)V

    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 412
    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lengine/sprite/bonus/EndSprite;

    new-instance v2, Lengine/sprite/bonus/EventForEnd;

    move-object/from16 v0, p2

    invoke-direct {v2, v0}, Lengine/sprite/bonus/EventForEnd;-><init>(Lengine/game/logic/GameManager;)V

    invoke-virtual {v1, v2}, Lengine/sprite/bonus/EndSprite;->setEvent(Lengine/sprite/bonus/Event;)V

    goto/16 :goto_2

    .line 416
    :pswitch_38
    new-instance v1, Lengine/sprite/bonus/EndSprite;

    .line 417
    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v2

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray0(I)I

    move-result v3

    .line 418
    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getX()I

    move-result v2

    int-to-float v4, v2

    .line 419
    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getY()I

    move-result v2

    int-to-float v5, v2

    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v6, v2, -0x1

    .line 420
    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v7

    .line 421
    const/4 v8, 0x0

    .line 422
    const/4 v9, 0x0

    move-object/from16 v2, p0

    invoke-direct/range {v1 .. v9}, Lengine/sprite/bonus/EndSprite;-><init>(Landroid/content/Context;IFFII[ILjava/lang/Integer;)V

    .line 416
    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 424
    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lengine/sprite/bonus/EndSprite;

    new-instance v2, Lengine/sprite/bonus/EventForEnd;

    move-object/from16 v0, p2

    invoke-direct {v2, v0}, Lengine/sprite/bonus/EventForEnd;-><init>(Lengine/game/logic/GameManager;)V

    invoke-virtual {v1, v2}, Lengine/sprite/bonus/EndSprite;->setEvent(Lengine/sprite/bonus/Event;)V

    goto/16 :goto_2

    .line 428
    :pswitch_39
    new-instance v1, Lengine/sprite/bonus/EndSprite;

    .line 429
    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v2

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray0(I)I

    move-result v3

    .line 430
    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getX()I

    move-result v2

    int-to-float v4, v2

    .line 431
    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getY()I

    move-result v2

    int-to-float v5, v2

    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v6, v2, -0x1

    .line 432
    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v7

    .line 433
    const/4 v8, 0x0

    .line 434
    const/4 v9, 0x0

    move-object/from16 v2, p0

    invoke-direct/range {v1 .. v9}, Lengine/sprite/bonus/EndSprite;-><init>(Landroid/content/Context;IFFII[ILjava/lang/Integer;)V

    .line 428
    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 435
    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lengine/sprite/bonus/EndSprite;

    new-instance v2, Lengine/sprite/bonus/EventForEnd;

    move-object/from16 v0, p2

    invoke-direct {v2, v0}, Lengine/sprite/bonus/EventForEnd;-><init>(Lengine/game/logic/GameManager;)V

    invoke-virtual {v1, v2}, Lengine/sprite/bonus/EndSprite;->setEvent(Lengine/sprite/bonus/Event;)V

    goto/16 :goto_2

    .line 439
    :pswitch_3a
    new-instance v1, Lengine/sprite/bonus/EndSprite;

    .line 440
    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v2

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray0(I)I

    move-result v3

    .line 441
    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getX()I

    move-result v2

    int-to-float v4, v2

    .line 442
    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getY()I

    move-result v2

    int-to-float v5, v2

    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v6, v2, -0x1

    .line 443
    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v7

    .line 444
    const/4 v8, 0x0

    .line 445
    const/4 v9, 0x0

    move-object/from16 v2, p0

    invoke-direct/range {v1 .. v9}, Lengine/sprite/bonus/EndSprite;-><init>(Landroid/content/Context;IFFII[ILjava/lang/Integer;)V

    .line 439
    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 446
    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lengine/sprite/bonus/EndSprite;

    new-instance v2, Lengine/sprite/bonus/EventForEnd;

    move-object/from16 v0, p2

    invoke-direct {v2, v0}, Lengine/sprite/bonus/EventForEnd;-><init>(Lengine/game/logic/GameManager;)V

    invoke-virtual {v1, v2}, Lengine/sprite/bonus/EndSprite;->setEvent(Lengine/sprite/bonus/Event;)V

    goto/16 :goto_2

    .line 450
    :pswitch_3b
    new-instance v1, Lengine/sprite/bonus/EndSprite;

    .line 451
    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v2

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray0(I)I

    move-result v3

    .line 452
    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getX()I

    move-result v2

    int-to-float v4, v2

    .line 453
    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getY()I

    move-result v2

    int-to-float v5, v2

    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v6, v2, -0x1

    .line 454
    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v7

    .line 455
    const/4 v8, 0x0

    .line 456
    const/4 v9, 0x0

    move-object/from16 v2, p0

    invoke-direct/range {v1 .. v9}, Lengine/sprite/bonus/EndSprite;-><init>(Landroid/content/Context;IFFII[ILjava/lang/Integer;)V

    .line 450
    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 457
    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lengine/sprite/bonus/EndSprite;

    new-instance v2, Lengine/sprite/bonus/EventForEnd;

    move-object/from16 v0, p2

    invoke-direct {v2, v0}, Lengine/sprite/bonus/EventForEnd;-><init>(Lengine/game/logic/GameManager;)V

    invoke-virtual {v1, v2}, Lengine/sprite/bonus/EndSprite;->setEvent(Lengine/sprite/bonus/Event;)V

    goto/16 :goto_2

    .line 461
    :pswitch_3c
    new-instance v1, Lengine/sprite/bonus/EndSprite;

    .line 462
    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v2

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray0(I)I

    move-result v3

    .line 463
    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getX()I

    move-result v2

    int-to-float v4, v2

    .line 464
    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getY()I

    move-result v2

    int-to-float v5, v2

    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v6, v2, -0x1

    .line 465
    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v7

    .line 466
    const/4 v8, 0x0

    .line 467
    const/4 v9, 0x0

    move-object/from16 v2, p0

    invoke-direct/range {v1 .. v9}, Lengine/sprite/bonus/EndSprite;-><init>(Landroid/content/Context;IFFII[ILjava/lang/Integer;)V

    .line 461
    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 469
    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lengine/sprite/bonus/EndSprite;

    new-instance v2, Lengine/sprite/bonus/EventForEnd;

    move-object/from16 v0, p2

    invoke-direct {v2, v0}, Lengine/sprite/bonus/EventForEnd;-><init>(Lengine/game/logic/GameManager;)V

    invoke-virtual {v1, v2}, Lengine/sprite/bonus/EndSprite;->setEvent(Lengine/sprite/bonus/Event;)V

    goto/16 :goto_2

    .line 473
    :pswitch_3d
    new-instance v1, Lengine/sprite/bonus/EndSprite;

    .line 474
    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v2

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray0(I)I

    move-result v3

    .line 475
    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getX()I

    move-result v2

    int-to-float v4, v2

    .line 476
    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getY()I

    move-result v2

    int-to-float v5, v2

    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v6, v2, -0x1

    .line 477
    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v7

    .line 478
    const/4 v8, 0x0

    .line 479
    const/4 v9, 0x0

    move-object/from16 v2, p0

    invoke-direct/range {v1 .. v9}, Lengine/sprite/bonus/EndSprite;-><init>(Landroid/content/Context;IFFII[ILjava/lang/Integer;)V

    .line 473
    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 481
    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lengine/sprite/bonus/EndSprite;

    new-instance v2, Lengine/sprite/bonus/EventForEnd;

    move-object/from16 v0, p2

    invoke-direct {v2, v0}, Lengine/sprite/bonus/EventForEnd;-><init>(Lengine/game/logic/GameManager;)V

    invoke-virtual {v1, v2}, Lengine/sprite/bonus/EndSprite;->setEvent(Lengine/sprite/bonus/Event;)V

    goto/16 :goto_2

    .line 485
    :pswitch_3e
    new-instance v1, Lengine/sprite/bonus/EndSprite;

    .line 486
    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v2

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray0(I)I

    move-result v3

    .line 487
    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getX()I

    move-result v2

    int-to-float v4, v2

    .line 488
    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getY()I

    move-result v2

    int-to-float v5, v2

    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v6, v2, -0x1

    .line 489
    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v7

    .line 490
    const/4 v8, 0x0

    .line 491
    const/4 v9, 0x0

    move-object/from16 v2, p0

    invoke-direct/range {v1 .. v9}, Lengine/sprite/bonus/EndSprite;-><init>(Landroid/content/Context;IFFII[ILjava/lang/Integer;)V

    .line 485
    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 492
    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lengine/sprite/bonus/EndSprite;

    new-instance v2, Lengine/sprite/bonus/EventForEnd;

    move-object/from16 v0, p2

    invoke-direct {v2, v0}, Lengine/sprite/bonus/EventForEnd;-><init>(Lengine/game/logic/GameManager;)V

    invoke-virtual {v1, v2}, Lengine/sprite/bonus/EndSprite;->setEvent(Lengine/sprite/bonus/Event;)V

    goto/16 :goto_2

    .line 496
    :pswitch_3f
    new-instance v1, Lengine/sprite/bonus/EndSprite;

    .line 497
    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v2

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray0(I)I

    move-result v3

    .line 498
    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getX()I

    move-result v2

    int-to-float v4, v2

    .line 499
    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getY()I

    move-result v2

    int-to-float v5, v2

    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v6, v2, -0x1

    .line 500
    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v7

    .line 501
    const/4 v8, 0x0

    .line 502
    const/4 v9, 0x0

    move-object/from16 v2, p0

    invoke-direct/range {v1 .. v9}, Lengine/sprite/bonus/EndSprite;-><init>(Landroid/content/Context;IFFII[ILjava/lang/Integer;)V

    .line 496
    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 503
    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lengine/sprite/bonus/EndSprite;

    new-instance v2, Lengine/sprite/bonus/EventForEnd;

    move-object/from16 v0, p2

    invoke-direct {v2, v0}, Lengine/sprite/bonus/EventForEnd;-><init>(Lengine/game/logic/GameManager;)V

    invoke-virtual {v1, v2}, Lengine/sprite/bonus/EndSprite;->setEvent(Lengine/sprite/bonus/Event;)V

    goto/16 :goto_2

    .line 507
    :pswitch_40
    new-instance v1, Lengine/sprite/bonus/EndSprite;

    .line 508
    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v2

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray0(I)I

    move-result v3

    .line 509
    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getX()I

    move-result v2

    int-to-float v4, v2

    .line 510
    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getY()I

    move-result v2

    int-to-float v5, v2

    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v6, v2, -0x1

    .line 511
    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v7

    .line 512
    const/4 v8, 0x0

    .line 513
    const/4 v9, 0x0

    move-object/from16 v2, p0

    invoke-direct/range {v1 .. v9}, Lengine/sprite/bonus/EndSprite;-><init>(Landroid/content/Context;IFFII[ILjava/lang/Integer;)V

    .line 507
    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 514
    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lengine/sprite/bonus/EndSprite;

    new-instance v2, Lengine/sprite/bonus/EventForEnd;

    move-object/from16 v0, p2

    invoke-direct {v2, v0}, Lengine/sprite/bonus/EventForEnd;-><init>(Lengine/game/logic/GameManager;)V

    invoke-virtual {v1, v2}, Lengine/sprite/bonus/EndSprite;->setEvent(Lengine/sprite/bonus/Event;)V

    goto/16 :goto_2

    .line 518
    :pswitch_41
    new-instance v1, Lengine/sprite/bonus/EndSprite;

    .line 519
    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v2

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray0(I)I

    move-result v3

    .line 520
    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getX()I

    move-result v2

    int-to-float v4, v2

    .line 521
    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getY()I

    move-result v2

    int-to-float v5, v2

    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v6, v2, -0x1

    .line 522
    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v7

    .line 523
    const/4 v8, 0x0

    .line 524
    const/4 v9, 0x0

    move-object/from16 v2, p0

    invoke-direct/range {v1 .. v9}, Lengine/sprite/bonus/EndSprite;-><init>(Landroid/content/Context;IFFII[ILjava/lang/Integer;)V

    .line 518
    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 525
    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lengine/sprite/bonus/EndSprite;

    new-instance v2, Lengine/sprite/bonus/EventForEnd;

    move-object/from16 v0, p2

    invoke-direct {v2, v0}, Lengine/sprite/bonus/EventForEnd;-><init>(Lengine/game/logic/GameManager;)V

    invoke-virtual {v1, v2}, Lengine/sprite/bonus/EndSprite;->setEvent(Lengine/sprite/bonus/Event;)V

    goto/16 :goto_2

    .line 529
    :pswitch_42
    new-instance v1, Lengine/sprite/bonus/EndSprite;

    .line 530
    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v2

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray0(I)I

    move-result v3

    .line 531
    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getX()I

    move-result v2

    int-to-float v4, v2

    .line 532
    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getY()I

    move-result v2

    int-to-float v5, v2

    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v6, v2, -0x1

    .line 533
    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v7

    .line 534
    const/4 v8, 0x0

    .line 535
    const/4 v9, 0x0

    move-object/from16 v2, p0

    invoke-direct/range {v1 .. v9}, Lengine/sprite/bonus/EndSprite;-><init>(Landroid/content/Context;IFFII[ILjava/lang/Integer;)V

    .line 529
    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 536
    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lengine/sprite/bonus/EndSprite;

    new-instance v2, Lengine/sprite/bonus/EventForEnd;

    move-object/from16 v0, p2

    invoke-direct {v2, v0}, Lengine/sprite/bonus/EventForEnd;-><init>(Lengine/game/logic/GameManager;)V

    invoke-virtual {v1, v2}, Lengine/sprite/bonus/EndSprite;->setEvent(Lengine/sprite/bonus/Event;)V

    goto/16 :goto_2

    .line 540
    :pswitch_43
    new-instance v1, Lengine/sprite/bonus/EndSprite;

    .line 541
    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v2

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray0(I)I

    move-result v3

    .line 542
    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getX()I

    move-result v2

    int-to-float v4, v2

    .line 543
    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getY()I

    move-result v2

    int-to-float v5, v2

    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v6, v2, -0x1

    .line 544
    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v7

    .line 545
    const/4 v8, 0x0

    .line 546
    const/4 v9, 0x0

    move-object/from16 v2, p0

    invoke-direct/range {v1 .. v9}, Lengine/sprite/bonus/EndSprite;-><init>(Landroid/content/Context;IFFII[ILjava/lang/Integer;)V

    .line 540
    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 547
    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lengine/sprite/bonus/EndSprite;

    new-instance v2, Lengine/sprite/bonus/EventForEnd;

    move-object/from16 v0, p2

    invoke-direct {v2, v0}, Lengine/sprite/bonus/EventForEnd;-><init>(Lengine/game/logic/GameManager;)V

    invoke-virtual {v1, v2}, Lengine/sprite/bonus/EndSprite;->setEvent(Lengine/sprite/bonus/Event;)V

    goto/16 :goto_2

    .line 551
    :pswitch_44
    new-instance v1, Lengine/sprite/bonus/EndSprite;

    .line 552
    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v2

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray0(I)I

    move-result v3

    .line 553
    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getX()I

    move-result v2

    int-to-float v4, v2

    .line 554
    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getY()I

    move-result v2

    int-to-float v5, v2

    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v6, v2, -0x1

    .line 555
    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v7

    .line 556
    const/4 v8, 0x0

    .line 557
    const/4 v9, 0x0

    move-object/from16 v2, p0

    invoke-direct/range {v1 .. v9}, Lengine/sprite/bonus/EndSprite;-><init>(Landroid/content/Context;IFFII[ILjava/lang/Integer;)V

    .line 551
    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 558
    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lengine/sprite/bonus/EndSprite;

    new-instance v2, Lengine/sprite/bonus/EventForEnd;

    move-object/from16 v0, p2

    invoke-direct {v2, v0}, Lengine/sprite/bonus/EventForEnd;-><init>(Lengine/game/logic/GameManager;)V

    invoke-virtual {v1, v2}, Lengine/sprite/bonus/EndSprite;->setEvent(Lengine/sprite/bonus/Event;)V

    goto/16 :goto_2

    .line 563
    :pswitch_45
    new-instance v1, Lengine/sprite/enemy/RobotSprite;

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v2

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v3

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getX()I

    move-result v2

    int-to-float v4, v2

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getY()I

    move-result v2

    int-to-float v5, v2

    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v6, v2, -0x1

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v7

    move-object/from16 v2, p0

    invoke-direct/range {v1 .. v7}, Lengine/sprite/enemy/RobotSprite;-><init>(Landroid/content/Context;IFFII)V

    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_2

    .line 568
    :pswitch_46
    new-instance v1, Lengine/sprite/enemy/BirdSprite;

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v2

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v3

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getX()I

    move-result v2

    int-to-float v4, v2

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getY()I

    move-result v2

    int-to-float v5, v2

    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v6, v2, -0x1

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v7

    const/16 v2, 0x2711

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    move-object/from16 v2, p0

    invoke-direct/range {v1 .. v8}, Lengine/sprite/enemy/BirdSprite;-><init>(Landroid/content/Context;IFFIILjava/lang/Integer;)V

    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_2

    .line 573
    :pswitch_47
    new-instance v1, Lengine/sprite/enemy/SlimakSprite;

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v2

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v3

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getX()I

    move-result v2

    int-to-float v4, v2

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getY()I

    move-result v2

    int-to-float v5, v2

    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v6, v2, -0x1

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v7

    const/16 v2, 0x2711

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    move-object/from16 v2, p0

    invoke-direct/range {v1 .. v8}, Lengine/sprite/enemy/SlimakSprite;-><init>(Landroid/content/Context;IFFIILjava/lang/Integer;)V

    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_2

    .line 578
    :pswitch_48
    new-instance v1, Lengine/sprite/enemy/OkoSprite;

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v2

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v3

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getX()I

    move-result v2

    int-to-float v4, v2

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getY()I

    move-result v2

    int-to-float v5, v2

    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v6, v2, -0x1

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v7

    const/16 v2, 0xc3

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    move-object/from16 v2, p0

    invoke-direct/range {v1 .. v8}, Lengine/sprite/enemy/OkoSprite;-><init>(Landroid/content/Context;IFFIILjava/lang/Integer;)V

    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_2

    .line 583
    :pswitch_49
    new-instance v1, Lengine/sprite/enemy/OkoSprite;

    const/16 v2, 0xc2

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v3

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getX()I

    move-result v2

    int-to-float v4, v2

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getY()I

    move-result v2

    int-to-float v5, v2

    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v6, v2, -0x1

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v7

    const/16 v2, 0xc2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    move-object/from16 v2, p0

    invoke-direct/range {v1 .. v8}, Lengine/sprite/enemy/OkoSprite;-><init>(Landroid/content/Context;IFFIILjava/lang/Integer;)V

    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_2

    .line 590
    :pswitch_4a
    new-instance v1, Lengine/sprite/player/BoxSprite;

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v2

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v3

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getX()I

    move-result v2

    int-to-float v4, v2

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getY()I

    move-result v2

    int-to-float v5, v2

    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v6, v2, -0x1

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v7

    move-object/from16 v2, p0

    invoke-direct/range {v1 .. v7}, Lengine/sprite/player/BoxSprite;-><init>(Landroid/content/Context;IFFII)V

    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_2

    .line 595
    :pswitch_4b
    new-instance v1, Lengine/sprite/player/BoxSprite;

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v2

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v3

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getX()I

    move-result v2

    int-to-float v4, v2

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getY()I

    move-result v2

    int-to-float v5, v2

    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v6, v2, -0x1

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v7

    move-object/from16 v2, p0

    invoke-direct/range {v1 .. v7}, Lengine/sprite/player/BoxSprite;-><init>(Landroid/content/Context;IFFII)V

    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_2

    .line 600
    :pswitch_4c
    new-instance v1, Lengine/sprite/bonus/GabkaSprite;

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v2

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v3

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getX()I

    move-result v2

    int-to-float v4, v2

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getY()I

    move-result v2

    int-to-float v5, v2

    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v6, v2, -0x1

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v7

    move-object/from16 v2, p0

    invoke-direct/range {v1 .. v7}, Lengine/sprite/bonus/GabkaSprite;-><init>(Landroid/content/Context;IFFII)V

    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_2

    .line 605
    :pswitch_4d
    new-instance v1, Lengine/sprite/bonus/TrampolinaSprite;

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v2

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v3

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getX()I

    move-result v2

    int-to-float v4, v2

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getY()I

    move-result v2

    int-to-float v5, v2

    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v6, v2, -0x1

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v7

    move-object/from16 v2, p0

    invoke-direct/range {v1 .. v7}, Lengine/sprite/bonus/TrampolinaSprite;-><init>(Landroid/content/Context;IFFII)V

    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_2

    .line 610
    :pswitch_4e
    new-instance v1, Lengine/sprite/bonus/WyrzutniaSprite;

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v2

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v3

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getX()I

    move-result v2

    int-to-float v4, v2

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getY()I

    move-result v2

    int-to-float v5, v2

    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v6, v2, -0x1

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v7

    move-object/from16 v2, p0

    invoke-direct/range {v1 .. v7}, Lengine/sprite/bonus/WyrzutniaSprite;-><init>(Landroid/content/Context;IFFII)V

    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_2

    .line 615
    :pswitch_4f
    new-instance v1, Lengine/sprite/bonus/WyrzutniaSprite;

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v2

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v3

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getX()I

    move-result v2

    int-to-float v4, v2

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getY()I

    move-result v2

    int-to-float v5, v2

    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v6, v2, -0x1

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v7

    move-object/from16 v2, p0

    invoke-direct/range {v1 .. v7}, Lengine/sprite/bonus/WyrzutniaSprite;-><init>(Landroid/content/Context;IFFII)V

    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_2

    .line 620
    :pswitch_50
    new-instance v1, Lengine/sprite/bonus/WyrzutniaSprite;

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v2

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v3

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getX()I

    move-result v2

    int-to-float v4, v2

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getY()I

    move-result v2

    int-to-float v5, v2

    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v6, v2, -0x1

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v7

    move-object/from16 v2, p0

    invoke-direct/range {v1 .. v7}, Lengine/sprite/bonus/WyrzutniaSprite;-><init>(Landroid/content/Context;IFFII)V

    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_2

    .line 625
    :pswitch_51
    new-instance v1, Lengine/sprite/bonus/WyrzutniaSprite;

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v2

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v3

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getX()I

    move-result v2

    int-to-float v4, v2

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getY()I

    move-result v2

    int-to-float v5, v2

    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v6, v2, -0x1

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v7

    move-object/from16 v2, p0

    invoke-direct/range {v1 .. v7}, Lengine/sprite/bonus/WyrzutniaSprite;-><init>(Landroid/content/Context;IFFII)V

    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_2

    .line 631
    :pswitch_52
    new-instance v1, Lengine/sprite/player/ZbieraneSprite;

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v2

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray0(I)I

    move-result v3

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getX()I

    move-result v2

    int-to-float v4, v2

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getY()I

    move-result v2

    int-to-float v5, v2

    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v6, v2, -0x1

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v7

    move-object/from16 v2, p0

    invoke-direct/range {v1 .. v7}, Lengine/sprite/player/ZbieraneSprite;-><init>(Landroid/content/Context;IFFII)V

    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_2

    .line 636
    :pswitch_53
    new-instance v1, Lengine/sprite/player/ZbieraneSprite;

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v2

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray0(I)I

    move-result v3

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getX()I

    move-result v2

    int-to-float v4, v2

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getY()I

    move-result v2

    int-to-float v5, v2

    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v6, v2, -0x1

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v7

    move-object/from16 v2, p0

    invoke-direct/range {v1 .. v7}, Lengine/sprite/player/ZbieraneSprite;-><init>(Landroid/content/Context;IFFII)V

    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_2

    .line 641
    :pswitch_54
    new-instance v1, Lengine/sprite/player/ZbieraneSprite;

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v2

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray0(I)I

    move-result v3

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getX()I

    move-result v2

    int-to-float v4, v2

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getY()I

    move-result v2

    int-to-float v5, v2

    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v6, v2, -0x1

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v7

    move-object/from16 v2, p0

    invoke-direct/range {v1 .. v7}, Lengine/sprite/player/ZbieraneSprite;-><init>(Landroid/content/Context;IFFII)V

    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_2

    .line 646
    :pswitch_55
    new-instance v1, Lengine/sprite/player/ZbieraneSprite;

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v2

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray0(I)I

    move-result v3

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getX()I

    move-result v2

    int-to-float v4, v2

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getY()I

    move-result v2

    int-to-float v5, v2

    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v6, v2, -0x1

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v7

    move-object/from16 v2, p0

    invoke-direct/range {v1 .. v7}, Lengine/sprite/player/ZbieraneSprite;-><init>(Landroid/content/Context;IFFII)V

    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_2

    .line 651
    :pswitch_56
    new-instance v1, Lengine/sprite/player/ZbieraneSprite;

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v2

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray0(I)I

    move-result v3

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getX()I

    move-result v2

    int-to-float v4, v2

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getY()I

    move-result v2

    int-to-float v5, v2

    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v6, v2, -0x1

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v7

    move-object/from16 v2, p0

    invoke-direct/range {v1 .. v7}, Lengine/sprite/player/ZbieraneSprite;-><init>(Landroid/content/Context;IFFII)V

    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_2

    .line 656
    :pswitch_57
    new-instance v1, Lengine/sprite/player/ZbieraneSprite;

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v2

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray0(I)I

    move-result v3

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getX()I

    move-result v2

    int-to-float v4, v2

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getY()I

    move-result v2

    int-to-float v5, v2

    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v6, v2, -0x1

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v7

    move-object/from16 v2, p0

    invoke-direct/range {v1 .. v7}, Lengine/sprite/player/ZbieraneSprite;-><init>(Landroid/content/Context;IFFII)V

    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_2

    .line 661
    :pswitch_58
    new-instance v1, Lengine/sprite/player/ZbieraneSprite;

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v2

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray0(I)I

    move-result v3

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getX()I

    move-result v2

    int-to-float v4, v2

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getY()I

    move-result v2

    int-to-float v5, v2

    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v6, v2, -0x1

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v7

    move-object/from16 v2, p0

    invoke-direct/range {v1 .. v7}, Lengine/sprite/player/ZbieraneSprite;-><init>(Landroid/content/Context;IFFII)V

    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_2

    .line 666
    :pswitch_59
    new-instance v1, Lengine/sprite/player/ZbieraneSprite;

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v2

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray0(I)I

    move-result v3

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getX()I

    move-result v2

    int-to-float v4, v2

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getY()I

    move-result v2

    int-to-float v5, v2

    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v6, v2, -0x1

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v7

    move-object/from16 v2, p0

    invoke-direct/range {v1 .. v7}, Lengine/sprite/player/ZbieraneSprite;-><init>(Landroid/content/Context;IFFII)V

    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_2

    .line 671
    :pswitch_5a
    new-instance v1, Lengine/sprite/player/ZbieraneSprite;

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v2

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray0(I)I

    move-result v3

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getX()I

    move-result v2

    int-to-float v4, v2

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getY()I

    move-result v2

    int-to-float v5, v2

    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v6, v2, -0x1

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v7

    move-object/from16 v2, p0

    invoke-direct/range {v1 .. v7}, Lengine/sprite/player/ZbieraneSprite;-><init>(Landroid/content/Context;IFFII)V

    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_2

    .line 676
    :pswitch_5b
    new-instance v1, Lengine/sprite/player/ZbieraneSprite;

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v2

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray0(I)I

    move-result v3

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getX()I

    move-result v2

    int-to-float v4, v2

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getY()I

    move-result v2

    int-to-float v5, v2

    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v6, v2, -0x1

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v7

    move-object/from16 v2, p0

    invoke-direct/range {v1 .. v7}, Lengine/sprite/player/ZbieraneSprite;-><init>(Landroid/content/Context;IFFII)V

    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_2

    .line 681
    :pswitch_5c
    new-instance v1, Lengine/sprite/player/ZbieraneSprite;

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v2

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray0(I)I

    move-result v3

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getX()I

    move-result v2

    int-to-float v4, v2

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getY()I

    move-result v2

    int-to-float v5, v2

    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v6, v2, -0x1

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v7

    move-object/from16 v2, p0

    invoke-direct/range {v1 .. v7}, Lengine/sprite/player/ZbieraneSprite;-><init>(Landroid/content/Context;IFFII)V

    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_2

    .line 686
    :pswitch_5d
    new-instance v1, Lengine/sprite/player/ZbieraneSprite;

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v2

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray0(I)I

    move-result v3

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getX()I

    move-result v2

    int-to-float v4, v2

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getY()I

    move-result v2

    int-to-float v5, v2

    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v6, v2, -0x1

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v7

    move-object/from16 v2, p0

    invoke-direct/range {v1 .. v7}, Lengine/sprite/player/ZbieraneSprite;-><init>(Landroid/content/Context;IFFII)V

    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_2

    .line 691
    :pswitch_5e
    new-instance v1, Lengine/sprite/player/ZbieraneSprite;

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v2

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray0(I)I

    move-result v3

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getX()I

    move-result v2

    int-to-float v4, v2

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getY()I

    move-result v2

    int-to-float v5, v2

    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v6, v2, -0x1

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v7

    move-object/from16 v2, p0

    invoke-direct/range {v1 .. v7}, Lengine/sprite/player/ZbieraneSprite;-><init>(Landroid/content/Context;IFFII)V

    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_2

    .line 696
    :pswitch_5f
    new-instance v1, Lengine/sprite/player/ZbieraneSprite;

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v2

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray0(I)I

    move-result v3

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getX()I

    move-result v2

    int-to-float v4, v2

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getY()I

    move-result v2

    int-to-float v5, v2

    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v6, v2, -0x1

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v7

    move-object/from16 v2, p0

    invoke-direct/range {v1 .. v7}, Lengine/sprite/player/ZbieraneSprite;-><init>(Landroid/content/Context;IFFII)V

    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_2

    .line 704
    :pswitch_60
    new-instance v1, Lengine/sprite/bonus/ZaczepLineSprite;

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v2

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v3

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getX()I

    move-result v2

    int-to-float v4, v2

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getY()I

    move-result v2

    int-to-float v5, v2

    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v6, v2, -0x1

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v7

    .line 705
    const/16 v2, 0x2712

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v8

    move-object/from16 v2, p0

    invoke-direct/range {v1 .. v8}, Lengine/sprite/bonus/ZaczepLineSprite;-><init>(Landroid/content/Context;IFFIII)V

    .line 704
    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_2

    .line 710
    :pswitch_61
    new-instance v1, Lengine/sprite/bonus/ZaczepLineSprite;

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v2

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v3

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getX()I

    move-result v2

    int-to-float v4, v2

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getY()I

    move-result v2

    int-to-float v5, v2

    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v6, v2, -0x1

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v7

    .line 711
    const/16 v2, 0x2714

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v8

    move-object/from16 v2, p0

    invoke-direct/range {v1 .. v8}, Lengine/sprite/bonus/ZaczepLineSprite;-><init>(Landroid/content/Context;IFFIII)V

    .line 710
    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_2

    .line 716
    :pswitch_62
    new-instance v1, Lengine/sprite/bonus/ZaczepLineSprite;

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v2

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v3

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getX()I

    move-result v2

    int-to-float v4, v2

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getY()I

    move-result v2

    int-to-float v5, v2

    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v6, v2, -0x1

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v7

    .line 717
    const/16 v2, 0x2713

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v8

    move-object/from16 v2, p0

    invoke-direct/range {v1 .. v8}, Lengine/sprite/bonus/ZaczepLineSprite;-><init>(Landroid/content/Context;IFFIII)V

    .line 716
    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_2

    .line 722
    :pswitch_63
    new-instance v1, Lengine/sprite/bonus/ZaczepLineSprite;

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v2

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v3

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getX()I

    move-result v2

    int-to-float v4, v2

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getY()I

    move-result v2

    int-to-float v5, v2

    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v6, v2, -0x1

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v7

    .line 723
    const/16 v2, 0x2721

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v8

    move-object/from16 v2, p0

    invoke-direct/range {v1 .. v8}, Lengine/sprite/bonus/ZaczepLineSprite;-><init>(Landroid/content/Context;IFFIII)V

    .line 722
    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_2

    .line 729
    :pswitch_64
    new-instance v1, Lengine/sprite/bonus/ImageSprite;

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v2

    invoke-static {v2}, Lengine/cache/LoadMapBitmap;->getIDArray(I)I

    move-result v3

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getX()I

    move-result v2

    int-to-float v4, v2

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getY()I

    move-result v2

    int-to-float v5, v2

    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v6, v2, -0x1

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lengine/sprite/Tiled;

    invoke-virtual {v2}, Lengine/sprite/Tiled;->getId()I

    move-result v7

    move-object/from16 v2, p0

    invoke-direct/range {v1 .. v7}, Lengine/sprite/bonus/ImageSprite;-><init>(Landroid/content/Context;IFFII)V

    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_2

    .line 42
    nop

    :pswitch_data_0
    .packed-switch 0x10
        :pswitch_60
        :pswitch_62
        :pswitch_61
        :pswitch_63
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_4c
        :pswitch_4d
        :pswitch_0
        :pswitch_0
        :pswitch_1e
        :pswitch_20
        :pswitch_1f
        :pswitch_21
        :pswitch_23
        :pswitch_24
        :pswitch_22
        :pswitch_25
        :pswitch_27
        :pswitch_29
        :pswitch_28
        :pswitch_2a
        :pswitch_26
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_38
        :pswitch_37
        :pswitch_39
        :pswitch_3b
        :pswitch_3a
        :pswitch_3c
        :pswitch_3d
        :pswitch_3e
        :pswitch_3f
        :pswitch_40
        :pswitch_41
        :pswitch_42
        :pswitch_43
        :pswitch_44
        :pswitch_4a
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_4b
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_64
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_1b
        :pswitch_1c
        :pswitch_1a
        :pswitch_1d
        :pswitch_14
        :pswitch_15
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_17
        :pswitch_18
        :pswitch_16
        :pswitch_19
        :pswitch_2c
        :pswitch_2e
        :pswitch_2d
        :pswitch_2b
        :pswitch_0
        :pswitch_31
        :pswitch_2f
        :pswitch_32
        :pswitch_30
        :pswitch_35
        :pswitch_33
        :pswitch_36
        :pswitch_34
        :pswitch_1
        :pswitch_2
        :pswitch_3
        :pswitch_4
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_5
        :pswitch_6
        :pswitch_7
        :pswitch_8
        :pswitch_9
        :pswitch_a
        :pswitch_b
        :pswitch_c
        :pswitch_d
        :pswitch_52
        :pswitch_53
        :pswitch_54
        :pswitch_55
        :pswitch_56
        :pswitch_57
        :pswitch_58
        :pswitch_59
        :pswitch_5a
        :pswitch_5b
        :pswitch_5c
        :pswitch_5d
        :pswitch_5e
        :pswitch_5f
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_e
        :pswitch_f
        :pswitch_10
        :pswitch_11
        :pswitch_12
        :pswitch_13
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_46
        :pswitch_0
        :pswitch_47
        :pswitch_0
        :pswitch_48
        :pswitch_49
        :pswitch_45
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_4e
        :pswitch_4f
        :pswitch_50
        :pswitch_51
    .end packed-switch

    .line 202
    :array_0
    .array-data 4
        0x62
        0x69
        0x5e
    .end array-data

    .line 210
    :array_1
    .array-data 4
        0x6b
        0x60
    .end array-data

    .line 218
    :array_2
    .array-data 4
        0x63
        0x6a
        0x5f
    .end array-data

    .line 226
    :array_3
    .array-data 4
        0x6c
        0x61
    .end array-data

    .line 237
    :array_4
    .array-data 4
        0x6b
        0x60
    .end array-data

    .line 245
    :array_5
    .array-data 4
        0x62
        0x69
        0x5e
    .end array-data

    .line 253
    :array_6
    .array-data 4
        0x63
        0x6a
        0x5f
    .end array-data

    .line 261
    :array_7
    .array-data 4
        0x6c
        0x61
    .end array-data
.end method
