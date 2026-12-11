.class public Lengine/sprite/player/Rozum;
.super Lengine/sprite/player/Player;
.source "Rozum.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "Serce"


# instance fields
.field private catchSprite:Lengine/sprite/Sprite;

.field private catchY:F

.field private countNumber:I

.field laderAnim:Lengine/sprite/Animation;

.field left:Lengine/sprite/Animation;

.field nurkujeLeftAnim:Lengine/sprite/Animation;

.field nurkujeRightAnim:Lengine/sprite/Animation;

.field private plus:I

.field plywaLeftAnim:Lengine/sprite/Animation;

.field plywaRightAnim:Lengine/sprite/Animation;

.field pushLeftAnim:Lengine/sprite/Animation;

.field pushRightAnim:Lengine/sprite/Animation;

.field right:Lengine/sprite/Animation;

.field private rozumCDX:I

.field slopeMoveLeftAnim:Lengine/sprite/Animation;

.field slopeMoveRightAnim:Lengine/sprite/Animation;

.field standAnim:Lengine/sprite/Animation;

.field upBoxLeftAnim:Lengine/sprite/Animation;

.field upBoxRightAnim:Lengine/sprite/Animation;


# direct methods
.method public constructor <init>(Landroid/content/Context;IFFIILengine/map/TiledMap;)V
    .locals 22
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "theid"    # I
    .param p3, "posx"    # F
    .param p4, "posy"    # F
    .param p5, "idInVector"    # I
    .param p6, "idSatic"    # I
    .param p7, "tiledMap"    # Lengine/map/TiledMap;

    .prologue
    .line 42
    invoke-direct/range {p0 .. p7}, Lengine/sprite/player/Player;-><init>(Landroid/content/Context;IFFIILengine/map/TiledMap;)V

    .line 35
    const/16 v19, 0x0

    move-object/from16 v0, v19

    move-object/from16 v1, p0

    iput-object v0, v1, Lengine/sprite/player/Rozum;->catchSprite:Lengine/sprite/Sprite;

    .line 36
    const/high16 v19, 0x41200000    # 10.0f

    move/from16 v0, v19

    move-object/from16 v1, p0

    iput v0, v1, Lengine/sprite/player/Rozum;->catchY:F

    .line 44
    const/high16 v19, 0x41200000    # 10.0f

    sget v20, Lengine/game/logic/GameManager;->speedFactor:F

    mul-float v19, v19, v20

    move/from16 v0, v19

    float-to-int v0, v0

    move/from16 v19, v0

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    move-object/from16 v1, p0

    iput-object v0, v1, Lengine/sprite/player/Rozum;->MOVE_SPEED:Ljava/lang/Integer;

    .line 45
    const/high16 v19, 0x40a00000    # 5.0f

    sget v20, Lengine/game/logic/GameManager;->speedFactor:F

    mul-float v19, v19, v20

    move/from16 v0, v19

    float-to-int v0, v0

    move/from16 v19, v0

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    move-object/from16 v1, p0

    iput-object v0, v1, Lengine/sprite/player/Rozum;->WALK_SPEED:Ljava/lang/Integer;

    .line 46
    const/high16 v19, 0x423c0000    # 47.0f

    sget v20, Lengine/game/logic/GameManager;->speedFactor:F

    mul-float v19, v19, v20

    move/from16 v0, v19

    float-to-int v0, v0

    move/from16 v19, v0

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    move-object/from16 v1, p0

    iput-object v0, v1, Lengine/sprite/player/Rozum;->JUMP:Ljava/lang/Integer;

    .line 47
    const/high16 v19, 0x41e00000    # 28.0f

    sget v20, Lengine/game/logic/GameManager;->speedFactor:F

    mul-float v19, v19, v20

    move/from16 v0, v19

    float-to-int v0, v0

    move/from16 v19, v0

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    move-object/from16 v1, p0

    iput-object v0, v1, Lengine/sprite/player/Rozum;->JUMPW:Ljava/lang/Integer;

    .line 48
    const/high16 v19, 0x42080000    # 34.0f

    sget v20, Lengine/game/logic/GameManager;->speedFactor:F

    mul-float v19, v19, v20

    move/from16 v0, v19

    float-to-int v0, v0

    move/from16 v19, v0

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    move-object/from16 v1, p0

    iput-object v0, v1, Lengine/sprite/player/Rozum;->JUMPBOX:Ljava/lang/Integer;

    .line 49
    const/high16 v19, 0x40a00000    # 5.0f

    sget v20, Lengine/game/logic/GameManager;->speedFactor:F

    mul-float v19, v19, v20

    move/from16 v0, v19

    float-to-int v0, v0

    move/from16 v19, v0

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    move-object/from16 v1, p0

    iput-object v0, v1, Lengine/sprite/player/Rozum;->LADER_SPEED:Ljava/lang/Integer;

    .line 50
    const/high16 v19, 0x40800000    # 4.0f

    sget v20, Lengine/game/logic/GameManager;->speedFactor:F

    mul-float v19, v19, v20

    move/from16 v0, v19

    float-to-int v0, v0

    move/from16 v19, v0

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    move-object/from16 v1, p0

    iput-object v0, v1, Lengine/sprite/player/Rozum;->LADER_MOVE_SPEED:Ljava/lang/Integer;

    .line 52
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 53
    .local v5, "tempLeft":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    const/16 v19, 0x0

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v5, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 54
    const/16 v19, 0x1

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v5, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 55
    const/16 v19, 0x2

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v5, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 56
    const/16 v19, 0x3

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v5, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 57
    const/16 v19, 0x4

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v5, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 58
    const/16 v19, 0x5

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v5, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 59
    const/16 v19, 0x6

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v5, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 60
    const/16 v19, 0x7

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v5, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 61
    const/16 v19, 0x8

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v5, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 62
    const/16 v19, 0x9

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v5, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 63
    const/16 v19, 0xa

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v5, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 64
    const/16 v19, 0xb

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v5, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 65
    new-instance v19, Lengine/sprite/Animation;

    const/16 v20, 0x28

    move-object/from16 v0, v19

    move/from16 v1, v20

    invoke-direct {v0, v5, v1}, Lengine/sprite/Animation;-><init>(Ljava/util/ArrayList;I)V

    move-object/from16 v0, v19

    move-object/from16 v1, p0

    iput-object v0, v1, Lengine/sprite/player/Rozum;->left:Lengine/sprite/Animation;

    .line 67
    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    .line 68
    .local v12, "tempRight":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    const/16 v19, 0xc

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v12, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 69
    const/16 v19, 0xd

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v12, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 70
    const/16 v19, 0xe

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v12, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 71
    const/16 v19, 0xf

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v12, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 72
    const/16 v19, 0x10

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v12, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 73
    const/16 v19, 0x11

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v12, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 74
    const/16 v19, 0x12

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v12, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 75
    const/16 v19, 0x13

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v12, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 76
    const/16 v19, 0x14

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v12, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 77
    const/16 v19, 0x15

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v12, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 78
    const/16 v19, 0x16

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v12, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 79
    const/16 v19, 0x17

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v12, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 80
    new-instance v19, Lengine/sprite/Animation;

    const/16 v20, 0x28

    move-object/from16 v0, v19

    move/from16 v1, v20

    invoke-direct {v0, v12, v1}, Lengine/sprite/Animation;-><init>(Ljava/util/ArrayList;I)V

    move-object/from16 v0, v19

    move-object/from16 v1, p0

    iput-object v0, v1, Lengine/sprite/player/Rozum;->right:Lengine/sprite/Animation;

    .line 82
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 83
    .local v4, "tempLader":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    const/16 v19, 0x18

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 84
    const/16 v19, 0x19

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 85
    const/16 v19, 0x1a

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 86
    const/16 v19, 0x1b

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 87
    const/16 v19, 0x1c

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 88
    const/16 v19, 0x1d

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 89
    const/16 v19, 0x1e

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 90
    const/16 v19, 0x1f

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 91
    const/16 v19, 0x20

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 92
    const/16 v19, 0x21

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 93
    new-instance v19, Lengine/sprite/Animation;

    const/16 v20, 0x50

    move-object/from16 v0, v19

    move/from16 v1, v20

    invoke-direct {v0, v4, v1}, Lengine/sprite/Animation;-><init>(Ljava/util/ArrayList;I)V

    move-object/from16 v0, v19

    move-object/from16 v1, p0

    iput-object v0, v1, Lengine/sprite/player/Rozum;->laderAnim:Lengine/sprite/Animation;

    .line 95
    new-instance v17, Ljava/util/ArrayList;

    invoke-direct/range {v17 .. v17}, Ljava/util/ArrayList;-><init>()V

    .line 96
    .local v17, "tempnoszenieL":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    const/16 v19, 0x22

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v17

    move-object/from16 v1, v19

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 97
    const/16 v19, 0x23

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v17

    move-object/from16 v1, v19

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 98
    const/16 v19, 0x24

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v17

    move-object/from16 v1, v19

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 99
    const/16 v19, 0x25

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v17

    move-object/from16 v1, v19

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 100
    const/16 v19, 0x26

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v17

    move-object/from16 v1, v19

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 101
    const/16 v19, 0x27

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v17

    move-object/from16 v1, v19

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 102
    const/16 v19, 0x28

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v17

    move-object/from16 v1, v19

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 103
    const/16 v19, 0x29

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v17

    move-object/from16 v1, v19

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 104
    const/16 v19, 0x2a

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v17

    move-object/from16 v1, v19

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 105
    const/16 v19, 0x2b

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v17

    move-object/from16 v1, v19

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 106
    const/16 v19, 0x2c

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v17

    move-object/from16 v1, v19

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 107
    const/16 v19, 0x2d

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v17

    move-object/from16 v1, v19

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 108
    new-instance v19, Lengine/sprite/Animation;

    const/16 v20, 0x50

    move-object/from16 v0, v19

    move-object/from16 v1, v17

    move/from16 v2, v20

    invoke-direct {v0, v1, v2}, Lengine/sprite/Animation;-><init>(Ljava/util/ArrayList;I)V

    move-object/from16 v0, v19

    move-object/from16 v1, p0

    iput-object v0, v1, Lengine/sprite/player/Rozum;->upBoxLeftAnim:Lengine/sprite/Animation;

    .line 110
    new-instance v18, Ljava/util/ArrayList;

    invoke-direct/range {v18 .. v18}, Ljava/util/ArrayList;-><init>()V

    .line 111
    .local v18, "tempnoszenieR":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    const/16 v19, 0x2e

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    invoke-virtual/range {v18 .. v19}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 112
    const/16 v19, 0x2f

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    invoke-virtual/range {v18 .. v19}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 113
    const/16 v19, 0x30

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    invoke-virtual/range {v18 .. v19}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 114
    const/16 v19, 0x31

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    invoke-virtual/range {v18 .. v19}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 115
    const/16 v19, 0x32

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    invoke-virtual/range {v18 .. v19}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 116
    const/16 v19, 0x33

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    invoke-virtual/range {v18 .. v19}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 117
    const/16 v19, 0x34

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    invoke-virtual/range {v18 .. v19}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 118
    const/16 v19, 0x35

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    invoke-virtual/range {v18 .. v19}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 119
    const/16 v19, 0x36

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    invoke-virtual/range {v18 .. v19}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 120
    const/16 v19, 0x37

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    invoke-virtual/range {v18 .. v19}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 121
    const/16 v19, 0x38

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    invoke-virtual/range {v18 .. v19}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 122
    const/16 v19, 0x39

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    invoke-virtual/range {v18 .. v19}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 123
    new-instance v19, Lengine/sprite/Animation;

    const/16 v20, 0x50

    move-object/from16 v0, v19

    move-object/from16 v1, v18

    move/from16 v2, v20

    invoke-direct {v0, v1, v2}, Lengine/sprite/Animation;-><init>(Ljava/util/ArrayList;I)V

    move-object/from16 v0, v19

    move-object/from16 v1, p0

    iput-object v0, v1, Lengine/sprite/player/Rozum;->upBoxRightAnim:Lengine/sprite/Animation;

    .line 125
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    .line 126
    .local v10, "tempPushL":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    const/16 v19, 0x3a

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v10, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 127
    const/16 v19, 0x3b

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v10, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 128
    const/16 v19, 0x3c

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v10, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 129
    const/16 v19, 0x3d

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v10, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 130
    const/16 v19, 0x3e

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v10, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 131
    const/16 v19, 0x3f

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v10, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 132
    const/16 v19, 0x40

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v10, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 133
    const/16 v19, 0x41

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v10, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 134
    const/16 v19, 0x42

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v10, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 135
    const/16 v19, 0x43

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v10, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 136
    const/16 v19, 0x44

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v10, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 137
    const/16 v19, 0x45

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v10, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 138
    new-instance v19, Lengine/sprite/Animation;

    const/16 v20, 0x50

    move-object/from16 v0, v19

    move/from16 v1, v20

    invoke-direct {v0, v10, v1}, Lengine/sprite/Animation;-><init>(Ljava/util/ArrayList;I)V

    move-object/from16 v0, v19

    move-object/from16 v1, p0

    iput-object v0, v1, Lengine/sprite/player/Rozum;->pushLeftAnim:Lengine/sprite/Animation;

    .line 140
    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    .line 141
    .local v11, "tempPushR":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    const/16 v19, 0x46

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v11, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 142
    const/16 v19, 0x47

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v11, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 143
    const/16 v19, 0x48

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v11, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 144
    const/16 v19, 0x49

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v11, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 145
    const/16 v19, 0x4a

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v11, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 146
    const/16 v19, 0x4b

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v11, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 147
    const/16 v19, 0x4c

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v11, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 148
    const/16 v19, 0x4d

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v11, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 149
    const/16 v19, 0x4e

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v11, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 150
    const/16 v19, 0x4f

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v11, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 151
    const/16 v19, 0x50

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v11, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 152
    const/16 v19, 0x51

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v11, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 153
    new-instance v19, Lengine/sprite/Animation;

    const/16 v20, 0x50

    move-object/from16 v0, v19

    move/from16 v1, v20

    invoke-direct {v0, v11, v1}, Lengine/sprite/Animation;-><init>(Ljava/util/ArrayList;I)V

    move-object/from16 v0, v19

    move-object/from16 v1, p0

    iput-object v0, v1, Lengine/sprite/player/Rozum;->pushRightAnim:Lengine/sprite/Animation;

    .line 156
    new-instance v14, Ljava/util/ArrayList;

    invoke-direct {v14}, Ljava/util/ArrayList;-><init>()V

    .line 157
    .local v14, "tempShiledRmove":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    const/16 v19, 0x52

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v14, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 158
    const/16 v19, 0x53

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v14, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 159
    const/16 v19, 0x54

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v14, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 160
    const/16 v19, 0x55

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v14, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 161
    const/16 v19, 0x56

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v14, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 162
    const/16 v19, 0x57

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v14, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 163
    const/16 v19, 0x58

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v14, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 164
    const/16 v19, 0x59

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v14, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 165
    const/16 v19, 0x5a

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v14, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 166
    const/16 v19, 0x5b

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v14, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 167
    const/16 v19, 0x5c

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v14, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 168
    const/16 v19, 0x5d

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v14, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 169
    new-instance v19, Lengine/sprite/Animation;

    const/16 v20, 0x50

    move-object/from16 v0, v19

    move/from16 v1, v20

    invoke-direct {v0, v14, v1}, Lengine/sprite/Animation;-><init>(Ljava/util/ArrayList;I)V

    move-object/from16 v0, v19

    move-object/from16 v1, p0

    iput-object v0, v1, Lengine/sprite/player/Rozum;->slopeMoveLeftAnim:Lengine/sprite/Animation;

    .line 171
    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13}, Ljava/util/ArrayList;-><init>()V

    .line 172
    .local v13, "tempShieldLMove":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    const/16 v19, 0x5e

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v13, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 173
    const/16 v19, 0x5f

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v13, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 174
    const/16 v19, 0x60

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v13, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 175
    const/16 v19, 0x61

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v13, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 176
    const/16 v19, 0x62

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v13, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 177
    const/16 v19, 0x63

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v13, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 178
    const/16 v19, 0x64

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v13, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 179
    const/16 v19, 0x65

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v13, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 180
    const/16 v19, 0x66

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v13, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 181
    const/16 v19, 0x67

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v13, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 182
    const/16 v19, 0x68

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v13, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 183
    const/16 v19, 0x69

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v13, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 184
    new-instance v19, Lengine/sprite/Animation;

    const/16 v20, 0x50

    move-object/from16 v0, v19

    move/from16 v1, v20

    invoke-direct {v0, v13, v1}, Lengine/sprite/Animation;-><init>(Ljava/util/ArrayList;I)V

    move-object/from16 v0, v19

    move-object/from16 v1, p0

    iput-object v0, v1, Lengine/sprite/player/Rozum;->slopeMoveRightAnim:Lengine/sprite/Animation;

    .line 186
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 187
    .local v6, "tempNurkowanieL":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    const/16 v19, 0x6a

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v6, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 188
    const/16 v19, 0x6b

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v6, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 189
    const/16 v19, 0x6c

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v6, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 190
    const/16 v19, 0x6d

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v6, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 191
    const/16 v19, 0x6e

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v6, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 192
    const/16 v19, 0x6f

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v6, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 193
    const/16 v19, 0x70

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v6, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 194
    const/16 v19, 0x71

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v6, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 195
    const/16 v19, 0x72

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v6, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 196
    const/16 v19, 0x73

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v6, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 197
    const/16 v19, 0x74

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v6, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 198
    const/16 v19, 0x75

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v6, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 199
    new-instance v19, Lengine/sprite/Animation;

    const/16 v20, 0x50

    move-object/from16 v0, v19

    move/from16 v1, v20

    invoke-direct {v0, v6, v1}, Lengine/sprite/Animation;-><init>(Ljava/util/ArrayList;I)V

    move-object/from16 v0, v19

    move-object/from16 v1, p0

    iput-object v0, v1, Lengine/sprite/player/Rozum;->nurkujeLeftAnim:Lengine/sprite/Animation;

    .line 201
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 202
    .local v7, "tempNurkowanieR":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    const/16 v19, 0x76

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v7, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 203
    const/16 v19, 0x77

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v7, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 204
    const/16 v19, 0x78

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v7, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 205
    const/16 v19, 0x79

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v7, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 206
    const/16 v19, 0x7a

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v7, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 207
    const/16 v19, 0x7b

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v7, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 208
    const/16 v19, 0x7c

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v7, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 209
    const/16 v19, 0x7d

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v7, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 210
    const/16 v19, 0x7e

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v7, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 211
    const/16 v19, 0x7f

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v7, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 212
    const/16 v19, 0x80

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v7, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 213
    const/16 v19, 0x81

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v7, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 214
    new-instance v19, Lengine/sprite/Animation;

    const/16 v20, 0x50

    move-object/from16 v0, v19

    move/from16 v1, v20

    invoke-direct {v0, v7, v1}, Lengine/sprite/Animation;-><init>(Ljava/util/ArrayList;I)V

    move-object/from16 v0, v19

    move-object/from16 v1, p0

    iput-object v0, v1, Lengine/sprite/player/Rozum;->nurkujeRightAnim:Lengine/sprite/Animation;

    .line 216
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 217
    .local v8, "tempPlywanieL":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    const/16 v19, 0x82

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v8, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 218
    const/16 v19, 0x83

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v8, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 219
    const/16 v19, 0x84

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v8, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 220
    const/16 v19, 0x85

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v8, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 221
    const/16 v19, 0x86

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v8, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 222
    const/16 v19, 0x87

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v8, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 223
    const/16 v19, 0x88

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v8, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 224
    const/16 v19, 0x89

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v8, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 225
    const/16 v19, 0x8a

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v8, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 226
    const/16 v19, 0x8b

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v8, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 227
    const/16 v19, 0x8c

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v8, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 228
    const/16 v19, 0x8d

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v8, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 229
    new-instance v19, Lengine/sprite/Animation;

    const/16 v20, 0x50

    move-object/from16 v0, v19

    move/from16 v1, v20

    invoke-direct {v0, v8, v1}, Lengine/sprite/Animation;-><init>(Ljava/util/ArrayList;I)V

    move-object/from16 v0, v19

    move-object/from16 v1, p0

    iput-object v0, v1, Lengine/sprite/player/Rozum;->plywaLeftAnim:Lengine/sprite/Animation;

    .line 231
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    .line 232
    .local v9, "tempPlywanieR":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    const/16 v19, 0x8e

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v9, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 233
    const/16 v19, 0x8f

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v9, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 234
    const/16 v19, 0x90

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v9, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 235
    const/16 v19, 0x91

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v9, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 236
    const/16 v19, 0x92

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v9, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 237
    const/16 v19, 0x93

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v9, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 238
    const/16 v19, 0x94

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v9, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 239
    const/16 v19, 0x95

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v9, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 240
    const/16 v19, 0x96

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v9, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 241
    const/16 v19, 0x97

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v9, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 242
    const/16 v19, 0x98

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v9, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 243
    const/16 v19, 0x99

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v9, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 244
    new-instance v19, Lengine/sprite/Animation;

    const/16 v20, 0x50

    move-object/from16 v0, v19

    move/from16 v1, v20

    invoke-direct {v0, v9, v1}, Lengine/sprite/Animation;-><init>(Ljava/util/ArrayList;I)V

    move-object/from16 v0, v19

    move-object/from16 v1, p0

    iput-object v0, v1, Lengine/sprite/player/Rozum;->plywaRightAnim:Lengine/sprite/Animation;

    .line 246
    new-instance v15, Ljava/util/ArrayList;

    invoke-direct {v15}, Ljava/util/ArrayList;-><init>()V

    .line 247
    .local v15, "tempSkokL":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    const/16 v19, 0x9a

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v15, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 248
    const/16 v19, 0x9b

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v15, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 249
    const/16 v19, 0x9c

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v15, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 250
    const/16 v19, 0x9d

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v15, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 251
    const/16 v19, 0x9e

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v15, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 252
    const/16 v19, 0x9f

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v15, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 253
    const/16 v19, 0xa0

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v15, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 254
    const/16 v19, 0xa1

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v15, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 255
    const/16 v19, 0xa2

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v15, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 256
    const/16 v19, 0xa3

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v15, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 257
    new-instance v19, Lengine/sprite/Animation;

    const/16 v20, 0x50

    move-object/from16 v0, v19

    move/from16 v1, v20

    invoke-direct {v0, v15, v1}, Lengine/sprite/Animation;-><init>(Ljava/util/ArrayList;I)V

    move-object/from16 v0, v19

    move-object/from16 v1, p0

    iput-object v0, v1, Lengine/sprite/player/Rozum;->skokLeftAnim:Lengine/sprite/Animation;

    .line 259
    new-instance v16, Ljava/util/ArrayList;

    invoke-direct/range {v16 .. v16}, Ljava/util/ArrayList;-><init>()V

    .line 260
    .local v16, "tempSkokR":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    const/16 v19, 0xa4

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v16

    move-object/from16 v1, v19

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 261
    const/16 v19, 0xa5

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v16

    move-object/from16 v1, v19

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 262
    const/16 v19, 0xa6

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v16

    move-object/from16 v1, v19

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 263
    const/16 v19, 0xa7

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v16

    move-object/from16 v1, v19

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 264
    const/16 v19, 0xa8

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v16

    move-object/from16 v1, v19

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 265
    const/16 v19, 0xa9

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v16

    move-object/from16 v1, v19

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 266
    const/16 v19, 0xaa

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v16

    move-object/from16 v1, v19

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 267
    const/16 v19, 0xab

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v16

    move-object/from16 v1, v19

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 268
    const/16 v19, 0xac

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v16

    move-object/from16 v1, v19

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 269
    const/16 v19, 0xad

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v0, v16

    move-object/from16 v1, v19

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 270
    new-instance v19, Lengine/sprite/Animation;

    const/16 v20, 0x50

    move-object/from16 v0, v19

    move-object/from16 v1, v16

    move/from16 v2, v20

    invoke-direct {v0, v1, v2}, Lengine/sprite/Animation;-><init>(Ljava/util/ArrayList;I)V

    move-object/from16 v0, v19

    move-object/from16 v1, p0

    iput-object v0, v1, Lengine/sprite/player/Rozum;->skokRightAnim:Lengine/sprite/Animation;

    .line 272
    const/16 v19, 0x0

    move-object/from16 v0, p0

    move/from16 v1, v19

    invoke-virtual {v0, v1}, Lengine/sprite/player/Rozum;->setWH(I)V

    .line 273
    move-object/from16 v0, p0

    iget-object v0, v0, Lengine/sprite/player/Rozum;->MOVE_SPEED:Ljava/lang/Integer;

    move-object/from16 v19, v0

    invoke-virtual/range {v19 .. v19}, Ljava/lang/Integer;->intValue()I

    move-result v19

    move/from16 v0, v19

    move-object/from16 v1, p0

    iput v0, v1, Lengine/sprite/player/Rozum;->move_speed:I

    .line 274
    move-object/from16 v0, p0

    iget v0, v0, Lengine/sprite/player/Rozum;->width:F

    move/from16 v19, v0

    const/high16 v20, 0x40000000    # 2.0f

    div-float v19, v19, v20

    const/high16 v20, 0x40a00000    # 5.0f

    sub-float v19, v19, v20

    move/from16 v0, v19

    float-to-int v0, v0

    move/from16 v19, v0

    move/from16 v0, v19

    move-object/from16 v1, p0

    iput v0, v1, Lengine/sprite/player/Rozum;->rozumCDX:I

    .line 275
    move-object/from16 v0, p0

    iget v0, v0, Lengine/sprite/player/Rozum;->rozumCDX:I

    move/from16 v19, v0

    move/from16 v0, v19

    int-to-float v0, v0

    move/from16 v19, v0

    move/from16 v0, v19

    move-object/from16 v1, p0

    iput v0, v1, Lengine/sprite/player/Rozum;->colisionDestX:F

    .line 276
    const/16 v19, 0x0

    move/from16 v0, v19

    move-object/from16 v1, p0

    iput v0, v1, Lengine/sprite/player/Rozum;->colisionDestY:F

    .line 277
    move-object/from16 v0, p0

    iget v0, v0, Lengine/sprite/player/Rozum;->height:F

    move/from16 v19, v0

    const/high16 v20, 0x40a00000    # 5.0f

    div-float v19, v19, v20

    move/from16 v0, v19

    float-to-int v3, v0

    .line 278
    .local v3, "d":I
    const/high16 v19, 0x41200000    # 10.0f

    move-object/from16 v0, p0

    iget v0, v0, Lengine/sprite/player/Rozum;->height:F

    move/from16 v20, v0

    int-to-float v0, v3

    move/from16 v21, v0

    sub-float v20, v20, v21

    move-object/from16 v0, p0

    move/from16 v1, v19

    move/from16 v2, v20

    invoke-virtual {v0, v1, v2}, Lengine/sprite/player/Rozum;->setColisionWH(FF)V

    .line 284
    return-void
.end method


# virtual methods
.method protected actionColisionDown(IIII)V
    .locals 5
    .param p1, "id"    # I
    .param p2, "elapsedTime"    # I
    .param p3, "x"    # I
    .param p4, "y"    # I

    .prologue
    const/4 v1, 0x0

    const/4 v4, 0x1

    const/4 v3, 0x0

    .line 798
    sparse-switch p1, :sswitch_data_0

    .line 886
    :cond_0
    :goto_0
    return-void

    .line 801
    :sswitch_0
    iget-boolean v0, p0, Lengine/sprite/player/Rozum;->slopeStart:Z

    if-eqz v0, :cond_1

    .line 802
    iget-object v0, p0, Lengine/sprite/player/Rozum;->WALK_SPEED:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, p0, Lengine/sprite/player/Rozum;->move_speed:I

    .line 803
    iput-boolean v4, p0, Lengine/sprite/player/Rozum;->slope:Z

    .line 805
    :cond_1
    iget-boolean v0, p0, Lengine/sprite/player/Rozum;->skillJump:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lengine/sprite/player/Rozum;->startJumping:Z

    if-nez v0, :cond_0

    .line 806
    iput-boolean v4, p0, Lengine/sprite/player/Rozum;->skillLaderDown:Z

    .line 807
    iput-boolean v4, p0, Lengine/sprite/player/Rozum;->skillLader:Z

    goto :goto_0

    .line 818
    :sswitch_1
    sget v0, Lengine/map/TiledMap;->actualIdPlayer:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    .line 819
    invoke-virtual {p0, p1, p3, p4}, Lengine/sprite/player/Rozum;->collsionOnText(III)V

    goto :goto_0

    .line 822
    :sswitch_2
    iget-boolean v0, p0, Lengine/sprite/player/Rozum;->catcher:Z

    if-nez v0, :cond_0

    .line 823
    iget-boolean v0, p0, Lengine/sprite/player/Rozum;->startJumping:Z

    if-nez v0, :cond_0

    .line 824
    iput-boolean v3, p0, Lengine/sprite/player/Rozum;->skillJump:Z

    .line 825
    iput v3, p0, Lengine/sprite/player/Rozum;->dystansJump:I

    .line 826
    const/4 v0, 0x0

    iput v0, p0, Lengine/sprite/player/Rozum;->jump:F

    .line 828
    iput-boolean v4, p0, Lengine/sprite/player/Rozum;->skillLader:Z

    goto :goto_0

    .line 835
    :sswitch_3
    const/4 v0, 0x3

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    invoke-virtual {p0, v0}, Lengine/sprite/player/Rozum;->randomTextSound([I)V

    .line 836
    const/16 v0, -0x64

    invoke-virtual {p0, v0}, Lengine/sprite/player/Rozum;->changeLife(I)V

    goto :goto_0

    .line 839
    :sswitch_4
    iput-boolean v3, p0, Lengine/sprite/player/Rozum;->catcher:Z

    .line 840
    iget-object v0, p0, Lengine/sprite/player/Rozum;->catchSprite:Lengine/sprite/Sprite;

    if-eqz v0, :cond_2

    .line 841
    iget-object v0, p0, Lengine/sprite/player/Rozum;->catchSprite:Lengine/sprite/Sprite;

    check-cast v0, Lengine/sprite/player/BoxSprite;

    invoke-virtual {v0, v3}, Lengine/sprite/player/BoxSprite;->setCatch(Z)V

    .line 842
    iput-object v1, p0, Lengine/sprite/player/Rozum;->catchSprite:Lengine/sprite/Sprite;

    .line 844
    :cond_2
    iput-boolean v4, p0, Lengine/sprite/player/Rozum;->plywa:Z

    .line 845
    iput-boolean v4, p0, Lengine/sprite/player/Rozum;->clickedUp:Z

    .line 846
    iget-object v0, p0, Lengine/sprite/player/Rozum;->WALK_SPEED:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, p0, Lengine/sprite/player/Rozum;->move_speed:I

    .line 847
    sget-object v0, Lengine/map/TiledMap;->maskVector:Ljava/util/ArrayList;

    invoke-virtual {v0, p4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lengine/sprite/Tiled;

    invoke-virtual {v0}, Lengine/sprite/Tiled;->getMapColisionY()F

    move-result v0

    const/high16 v1, 0x41a00000    # 20.0f

    add-float/2addr v0, v1

    invoke-virtual {p0}, Lengine/sprite/player/Rozum;->getMapColisionY()F

    move-result v1

    .line 848
    invoke-virtual {p0}, Lengine/sprite/player/Rozum;->getColisionHeight()F

    move-result v2

    add-float/2addr v1, v2

    cmpl-float v0, v0, v1

    if-lez v0, :cond_4

    .line 849
    iput v3, p0, Lengine/sprite/player/Rozum;->plus:I

    .line 855
    :goto_1
    iget-boolean v0, p0, Lengine/sprite/player/Rozum;->slope:Z

    if-eqz v0, :cond_3

    .line 856
    iput-boolean v3, p0, Lengine/sprite/player/Rozum;->slope:Z

    .line 857
    iput-boolean v3, p0, Lengine/sprite/player/Rozum;->clickedUp:Z

    .line 858
    iput-boolean v3, p0, Lengine/sprite/player/Rozum;->slopeStart:Z

    .line 865
    :cond_3
    iget-object v0, p0, Lengine/sprite/player/Rozum;->tiledMap:Lengine/map/TiledMap;

    iget-object v0, v0, Lengine/map/TiledMap;->sfx:Lengine/audio/Sfx;

    invoke-virtual {v0}, Lengine/audio/Sfx;->playPlywanie()V

    goto/16 :goto_0

    .line 851
    :cond_4
    const/16 v0, 0xa

    iput v0, p0, Lengine/sprite/player/Rozum;->plus:I

    .line 852
    iput-boolean v4, p0, Lengine/sprite/player/Rozum;->nurkowanie:Z

    goto :goto_1

    .line 869
    :sswitch_5
    iget-object v0, p0, Lengine/sprite/player/Rozum;->catchSprite:Lengine/sprite/Sprite;

    if-eqz v0, :cond_5

    .line 870
    iget-object v0, p0, Lengine/sprite/player/Rozum;->catchSprite:Lengine/sprite/Sprite;

    check-cast v0, Lengine/sprite/player/BoxSprite;

    invoke-virtual {v0, v3}, Lengine/sprite/player/BoxSprite;->setCatch(Z)V

    .line 871
    iput-object v1, p0, Lengine/sprite/player/Rozum;->catchSprite:Lengine/sprite/Sprite;

    .line 873
    :cond_5
    iput v3, p0, Lengine/sprite/player/Rozum;->plus:I

    .line 874
    iput-boolean v4, p0, Lengine/sprite/player/Rozum;->nurkowanie:Z

    .line 875
    iput-boolean v3, p0, Lengine/sprite/player/Rozum;->slopeStart:Z

    .line 882
    iget-object v0, p0, Lengine/sprite/player/Rozum;->WALK_SPEED:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, p0, Lengine/sprite/player/Rozum;->move_speed:I

    .line 883
    iget-object v0, p0, Lengine/sprite/player/Rozum;->tiledMap:Lengine/map/TiledMap;

    iget-object v0, v0, Lengine/map/TiledMap;->sfx:Lengine/audio/Sfx;

    invoke-virtual {v0}, Lengine/audio/Sfx;->playNurkowanie()V

    goto/16 :goto_0

    .line 798
    nop

    :sswitch_data_0
    .sparse-switch
        0x3 -> :sswitch_3
        0x6 -> :sswitch_2
        0xa -> :sswitch_0
        0x16 -> :sswitch_4
        0x17 -> :sswitch_5
        0xb0 -> :sswitch_1
        0xb1 -> :sswitch_1
        0xb2 -> :sswitch_1
        0xb3 -> :sswitch_1
        0xb4 -> :sswitch_1
        0xb8 -> :sswitch_1
        0xb9 -> :sswitch_1
        0xba -> :sswitch_1
    .end sparse-switch

    .line 835
    :array_0
    .array-data 4
        0x7f04003a
        0x7f04003b
        0x7f04003c
    .end array-data
.end method

.method protected actionColisionDownFloor(IIII)V
    .locals 4
    .param p1, "id"    # I
    .param p2, "elapsedTime"    # I
    .param p3, "x"    # I
    .param p4, "y"    # I

    .prologue
    const/4 v3, 0x0

    const/4 v2, 0x1

    const/4 v1, 0x0

    .line 891
    sparse-switch p1, :sswitch_data_0

    .line 955
    :cond_0
    :goto_0
    return-void

    .line 893
    :sswitch_0
    iget-boolean v0, p0, Lengine/sprite/player/Rozum;->laderNowDown:Z

    if-nez v0, :cond_0

    .line 895
    iput v1, p0, Lengine/sprite/player/Rozum;->destY:F

    .line 896
    iput v1, p0, Lengine/sprite/player/Rozum;->jump:F

    .line 897
    sget-object v0, Lengine/map/TiledMap;->maskVector:Ljava/util/ArrayList;

    invoke-virtual {v0, p4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lengine/sprite/Tiled;

    invoke-virtual {v0}, Lengine/sprite/Tiled;->getMapColisionY()F

    move-result v0

    invoke-virtual {p0}, Lengine/sprite/player/Rozum;->getColisionHeight()F

    move-result v1

    sub-float/2addr v0, v1

    invoke-virtual {p0, v0}, Lengine/sprite/player/Rozum;->setObY(F)V

    .line 898
    iput-boolean v2, p0, Lengine/sprite/player/Rozum;->colisionOnFloor:Z

    .line 899
    iput-boolean v3, p0, Lengine/sprite/player/Rozum;->skillLader:Z

    .line 900
    iput-boolean v2, p0, Lengine/sprite/player/Rozum;->skillLaderDown:Z

    goto :goto_0

    .line 905
    :sswitch_1
    iput v1, p0, Lengine/sprite/player/Rozum;->destY:F

    .line 906
    iput v1, p0, Lengine/sprite/player/Rozum;->jump:F

    .line 908
    sget-object v0, Lengine/map/TiledMap;->maskVector:Ljava/util/ArrayList;

    invoke-virtual {v0, p4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lengine/sprite/Tiled;

    invoke-virtual {v0}, Lengine/sprite/Tiled;->getMapColisionY()F

    move-result v0

    invoke-virtual {p0}, Lengine/sprite/player/Rozum;->getColisionHeight()F

    move-result v1

    sub-float/2addr v0, v1

    invoke-virtual {p0, v0}, Lengine/sprite/player/Rozum;->setObY(F)V

    .line 910
    iput-boolean v2, p0, Lengine/sprite/player/Rozum;->colisionOnFloor:Z

    .line 912
    iget-boolean v0, p0, Lengine/sprite/player/Rozum;->jumpPower:Z

    if-nez v0, :cond_1

    .line 915
    const v0, -0x3824d100    # -112222.0f

    iput v0, p0, Lengine/sprite/player/Rozum;->destYB:F

    .line 917
    :cond_1
    iput-boolean v3, p0, Lengine/sprite/player/Rozum;->laderNow:Z

    .line 918
    iput-boolean v3, p0, Lengine/sprite/player/Rozum;->laderNowDown:Z

    .line 920
    iget-boolean v0, p0, Lengine/sprite/player/Rozum;->slopeStart:Z

    if-eqz v0, :cond_0

    .line 921
    iget-object v0, p0, Lengine/sprite/player/Rozum;->WALK_SPEED:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, p0, Lengine/sprite/player/Rozum;->move_speed:I

    .line 922
    iput-boolean v2, p0, Lengine/sprite/player/Rozum;->slope:Z

    goto :goto_0

    .line 946
    :sswitch_2
    sget v0, Lengine/map/TiledMap;->actualIdPlayer:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    .line 947
    invoke-virtual {p0, p1, p3, p4}, Lengine/sprite/player/Rozum;->collsionOnText(III)V

    goto :goto_0

    .line 950
    :sswitch_3
    const/4 v0, 0x3

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    invoke-virtual {p0, v0}, Lengine/sprite/player/Rozum;->randomTextSound([I)V

    .line 951
    const/16 v0, -0x64

    invoke-virtual {p0, v0}, Lengine/sprite/player/Rozum;->changeLife(I)V

    goto :goto_0

    .line 891
    :sswitch_data_0
    .sparse-switch
        0x3 -> :sswitch_3
        0x4 -> :sswitch_1
        0xa -> :sswitch_0
        0xb0 -> :sswitch_2
        0xb1 -> :sswitch_2
        0xb2 -> :sswitch_2
        0xb3 -> :sswitch_2
        0xb4 -> :sswitch_2
        0xb8 -> :sswitch_2
        0xb9 -> :sswitch_2
        0xba -> :sswitch_2
    .end sparse-switch

    .line 950
    :array_0
    .array-data 4
        0x7f04003a
        0x7f04003b
        0x7f04003c
    .end array-data
.end method

.method protected actionColisionUp(IIII)V
    .locals 4
    .param p1, "id"    # I
    .param p2, "elapsedTime"    # I
    .param p3, "x"    # I
    .param p4, "y"    # I

    .prologue
    const/4 v3, 0x0

    const/4 v2, 0x1

    const/4 v1, 0x0

    .line 756
    sparse-switch p1, :sswitch_data_0

    .line 794
    :cond_0
    :goto_0
    return-void

    .line 758
    :sswitch_0
    iget-boolean v0, p0, Lengine/sprite/player/Rozum;->catcher:Z

    if-nez v0, :cond_0

    .line 759
    iget-boolean v0, p0, Lengine/sprite/player/Rozum;->startJumping:Z

    if-nez v0, :cond_1

    .line 760
    iput-boolean v1, p0, Lengine/sprite/player/Rozum;->skillJump:Z

    .line 761
    iput v1, p0, Lengine/sprite/player/Rozum;->dystansJump:I

    .line 762
    iput v3, p0, Lengine/sprite/player/Rozum;->jump:F

    .line 763
    iput-boolean v2, p0, Lengine/sprite/player/Rozum;->skillLader:Z

    .line 765
    :cond_1
    iput-boolean v2, p0, Lengine/sprite/player/Rozum;->skillLader:Z

    goto :goto_0

    .line 771
    :sswitch_1
    iput-boolean v2, p0, Lengine/sprite/player/Rozum;->colisionOnCeiling:Z

    .line 772
    iput-boolean v1, p0, Lengine/sprite/player/Rozum;->skillJump:Z

    .line 773
    sget-object v0, Lengine/map/TiledMap;->maskVector:Ljava/util/ArrayList;

    invoke-virtual {v0, p4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lengine/sprite/Tiled;

    invoke-virtual {v0}, Lengine/sprite/Tiled;->getObY()I

    move-result v0

    .line 774
    sget v1, Lengine/map/TiledMap;->pxHoneBrick:I

    add-int/2addr v0, v1

    int-to-float v0, v0

    .line 773
    iput v0, p0, Lengine/sprite/player/Rozum;->obYJ:F

    .line 775
    iput v3, p0, Lengine/sprite/player/Rozum;->jump:F

    goto :goto_0

    .line 779
    :sswitch_2
    const/4 v0, 0x3

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    invoke-virtual {p0, v0}, Lengine/sprite/player/Rozum;->randomTextSound([I)V

    .line 780
    const/16 v0, -0x64

    invoke-virtual {p0, v0}, Lengine/sprite/player/Rozum;->changeLife(I)V

    goto :goto_0

    .line 790
    :sswitch_3
    sget v0, Lengine/map/TiledMap;->actualIdPlayer:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    .line 791
    invoke-virtual {p0, p1, p3, p4}, Lengine/sprite/player/Rozum;->collsionOnText(III)V

    goto :goto_0

    .line 756
    nop

    :sswitch_data_0
    .sparse-switch
        0x3 -> :sswitch_2
        0x4 -> :sswitch_1
        0x6 -> :sswitch_0
        0xb0 -> :sswitch_3
        0xb1 -> :sswitch_3
        0xb2 -> :sswitch_3
        0xb3 -> :sswitch_3
        0xb4 -> :sswitch_3
        0xb8 -> :sswitch_3
        0xb9 -> :sswitch_3
        0xba -> :sswitch_3
    .end sparse-switch

    .line 779
    :array_0
    .array-data 4
        0x7f04003a
        0x7f04003b
        0x7f04003c
    .end array-data
.end method

.method protected actionColisonLeft(IIII)V
    .locals 2
    .param p1, "id"    # I
    .param p2, "elapsedTime"    # I
    .param p3, "x"    # I
    .param p4, "y"    # I

    .prologue
    const/4 v1, 0x0

    .line 706
    sparse-switch p1, :sswitch_data_0

    .line 727
    :cond_0
    :goto_0
    return-void

    .line 708
    :sswitch_0
    iget v0, p0, Lengine/sprite/player/Rozum;->destX:F

    cmpg-float v0, v0, v1

    if-gez v0, :cond_0

    .line 709
    iput v1, p0, Lengine/sprite/player/Rozum;->destX:F

    goto :goto_0

    .line 712
    :sswitch_1
    const/4 v0, 0x3

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    invoke-virtual {p0, v0}, Lengine/sprite/player/Rozum;->randomTextSound([I)V

    .line 713
    const/16 v0, -0x64

    invoke-virtual {p0, v0}, Lengine/sprite/player/Rozum;->changeLife(I)V

    goto :goto_0

    .line 723
    :sswitch_2
    sget v0, Lengine/map/TiledMap;->actualIdPlayer:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    .line 724
    invoke-virtual {p0, p1, p3, p4}, Lengine/sprite/player/Rozum;->collsionOnText(III)V

    goto :goto_0

    .line 706
    :sswitch_data_0
    .sparse-switch
        0x3 -> :sswitch_1
        0x4 -> :sswitch_0
        0xb0 -> :sswitch_2
        0xb1 -> :sswitch_2
        0xb2 -> :sswitch_2
        0xb3 -> :sswitch_2
        0xb4 -> :sswitch_2
        0xb8 -> :sswitch_2
        0xb9 -> :sswitch_2
        0xba -> :sswitch_2
    .end sparse-switch

    .line 712
    :array_0
    .array-data 4
        0x7f04003a
        0x7f04003b
        0x7f04003c
    .end array-data
.end method

.method protected actionColisonOnSprite(Lengine/sprite/Sprite;I)V
    .locals 6
    .param p1, "s"    # Lengine/sprite/Sprite;
    .param p2, "result"    # I

    .prologue
    const v5, 0x7f04000e

    const/4 v1, 0x0

    const v4, 0x7f040015

    const/4 v3, 0x0

    const/4 v2, 0x3

    .line 1002
    invoke-virtual {p1}, Lengine/sprite/Sprite;->getIdInStatic()I

    move-result v0

    sparse-switch v0, :sswitch_data_0

    .line 1357
    :cond_0
    :goto_0
    invoke-virtual {p1}, Lengine/sprite/Sprite;->getIdInStatic()I

    move-result v0

    const/16 v2, 0x85

    if-lt v0, v2, :cond_5

    const/4 v0, 0x1

    .line 1358
    :goto_1
    invoke-virtual {p1}, Lengine/sprite/Sprite;->getIdInStatic()I

    move-result v2

    const/16 v3, 0x8d

    if-gt v2, v3, :cond_1

    const/4 v1, 0x1

    :cond_1
    and-int/2addr v0, v1

    if-eqz v0, :cond_6

    .line 1361
    invoke-virtual {p1}, Lengine/sprite/Sprite;->getIdInStatic()I

    move-result v0

    add-int/lit16 v0, v0, -0x85

    iput v0, p0, Lengine/sprite/player/Rozum;->countNumber:I

    move-object v0, p1

    .line 1364
    check-cast v0, Lengine/sprite/bonus/NumberSprite;

    invoke-virtual {v0}, Lengine/sprite/bonus/NumberSprite;->getInMap()Z

    move-result v0

    if-eqz v0, :cond_2

    move-object v0, p1

    .line 1365
    check-cast v0, Lengine/sprite/bonus/NumberSprite;

    invoke-virtual {v0}, Lengine/sprite/bonus/NumberSprite;->wes()V

    .line 1366
    sget-object v1, Lengine/sprite/player/Rozum;->tabNumber:[Z

    move-object v0, p1

    check-cast v0, Lengine/sprite/bonus/NumberSprite;

    iget v0, v0, Lengine/sprite/bonus/NumberSprite;->idInNumberTab:I

    const/4 v2, 0x1

    aput-boolean v2, v1, v0

    .line 1367
    iget-object v0, p0, Lengine/sprite/player/Rozum;->tiledMap:Lengine/map/TiledMap;

    iget-object v0, v0, Lengine/map/TiledMap;->sfx:Lengine/audio/Sfx;

    invoke-virtual {v0}, Lengine/audio/Sfx;->playZbieranie()V

    .line 1369
    invoke-virtual {p1}, Lengine/sprite/Sprite;->getIdInStatic()I

    move-result v0

    sget-object v1, Lengine/cache/LoadMapBitmap;->idZeroMini:Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iget v2, p0, Lengine/sprite/player/Rozum;->countNumber:I

    add-int/2addr v1, v2

    invoke-virtual {p0, v0, v1}, Lengine/sprite/player/Rozum;->setStaff(II)V

    .line 1382
    :cond_2
    :goto_2
    return-void

    .line 1005
    :sswitch_0
    new-array v0, v2, [I

    fill-array-data v0, :array_0

    invoke-virtual {p0, p1, v3, v0}, Lengine/sprite/player/Rozum;->collsionOnDzwignia(Lengine/sprite/Sprite;Ljava/lang/Integer;[I)V

    goto :goto_0

    .line 1008
    :sswitch_1
    new-array v0, v2, [I

    fill-array-data v0, :array_1

    invoke-virtual {p0, p1, v3, v0}, Lengine/sprite/player/Rozum;->collsionOnDzwignia(Lengine/sprite/Sprite;Ljava/lang/Integer;[I)V

    goto :goto_0

    .line 1014
    :sswitch_2
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 1015
    new-array v2, v2, [I

    fill-array-data v2, :array_2

    .line 1014
    invoke-virtual {p0, p1, v0, v2}, Lengine/sprite/player/Rozum;->collsionOnKludka(Lengine/sprite/Sprite;Ljava/lang/Integer;[I)V

    goto :goto_0

    .line 1020
    :sswitch_3
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 1021
    new-array v2, v2, [I

    fill-array-data v2, :array_3

    .line 1020
    invoke-virtual {p0, p1, v0, v2}, Lengine/sprite/player/Rozum;->collsionOnKludka(Lengine/sprite/Sprite;Ljava/lang/Integer;[I)V

    goto :goto_0

    .line 1026
    :sswitch_4
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 1027
    new-array v2, v2, [I

    fill-array-data v2, :array_4

    .line 1026
    invoke-virtual {p0, p1, v0, v2}, Lengine/sprite/player/Rozum;->collsionOnKludka(Lengine/sprite/Sprite;Ljava/lang/Integer;[I)V

    goto/16 :goto_0

    .line 1032
    :sswitch_5
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 1033
    new-array v2, v2, [I

    fill-array-data v2, :array_5

    .line 1032
    invoke-virtual {p0, p1, v0, v2}, Lengine/sprite/player/Rozum;->collsionOnKludka(Lengine/sprite/Sprite;Ljava/lang/Integer;[I)V

    goto/16 :goto_0

    .line 1041
    :sswitch_6
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 1042
    new-array v2, v2, [I

    fill-array-data v2, :array_6

    .line 1041
    invoke-virtual {p0, p1, p2, v0, v2}, Lengine/sprite/player/Rozum;->collisionOnKrata(Lengine/sprite/Sprite;ILjava/lang/Integer;[I)V

    goto/16 :goto_0

    .line 1047
    :sswitch_7
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 1048
    new-array v2, v2, [I

    fill-array-data v2, :array_7

    .line 1047
    invoke-virtual {p0, p1, p2, v0, v2}, Lengine/sprite/player/Rozum;->collisionOnKrata(Lengine/sprite/Sprite;ILjava/lang/Integer;[I)V

    goto/16 :goto_0

    .line 1053
    :sswitch_8
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 1054
    new-array v2, v2, [I

    fill-array-data v2, :array_8

    .line 1053
    invoke-virtual {p0, p1, p2, v0, v2}, Lengine/sprite/player/Rozum;->collisionOnKrata(Lengine/sprite/Sprite;ILjava/lang/Integer;[I)V

    goto/16 :goto_0

    .line 1059
    :sswitch_9
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 1060
    new-array v2, v2, [I

    fill-array-data v2, :array_9

    .line 1059
    invoke-virtual {p0, p1, p2, v0, v2}, Lengine/sprite/player/Rozum;->collisionOnKrata(Lengine/sprite/Sprite;ILjava/lang/Integer;[I)V

    goto/16 :goto_0

    .line 1068
    :sswitch_a
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 1069
    new-array v2, v2, [I

    fill-array-data v2, :array_a

    .line 1068
    invoke-virtual {p0, p1, p2, v0, v2}, Lengine/sprite/player/Rozum;->collisionOnKrata(Lengine/sprite/Sprite;ILjava/lang/Integer;[I)V

    goto/16 :goto_0

    .line 1074
    :sswitch_b
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 1075
    new-array v2, v2, [I

    fill-array-data v2, :array_b

    .line 1074
    invoke-virtual {p0, p1, p2, v0, v2}, Lengine/sprite/player/Rozum;->collisionOnKrata(Lengine/sprite/Sprite;ILjava/lang/Integer;[I)V

    goto/16 :goto_0

    .line 1080
    :sswitch_c
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 1081
    new-array v2, v2, [I

    fill-array-data v2, :array_c

    .line 1080
    invoke-virtual {p0, p1, p2, v0, v2}, Lengine/sprite/player/Rozum;->collisionOnKrata(Lengine/sprite/Sprite;ILjava/lang/Integer;[I)V

    goto/16 :goto_0

    .line 1086
    :sswitch_d
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 1087
    new-array v2, v2, [I

    fill-array-data v2, :array_d

    .line 1086
    invoke-virtual {p0, p1, p2, v0, v2}, Lengine/sprite/player/Rozum;->collisionOnKrata(Lengine/sprite/Sprite;ILjava/lang/Integer;[I)V

    goto/16 :goto_0

    .line 1095
    :sswitch_e
    const/high16 v0, 0x7f040000

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 1096
    new-array v2, v1, [I

    .line 1095
    invoke-virtual {p0, p1, v0, v2}, Lengine/sprite/player/Rozum;->collsionOnDzwignia(Lengine/sprite/Sprite;Ljava/lang/Integer;[I)V

    goto/16 :goto_0

    .line 1099
    :sswitch_f
    const/high16 v0, 0x7f040000

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 1100
    new-array v2, v1, [I

    .line 1099
    invoke-virtual {p0, p1, v0, v2}, Lengine/sprite/player/Rozum;->collsionOnDzwignia(Lengine/sprite/Sprite;Ljava/lang/Integer;[I)V

    goto/16 :goto_0

    .line 1103
    :sswitch_10
    const/high16 v0, 0x7f040000

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 1104
    new-array v2, v1, [I

    .line 1103
    invoke-virtual {p0, p1, v0, v2}, Lengine/sprite/player/Rozum;->collsionOnDzwignia(Lengine/sprite/Sprite;Ljava/lang/Integer;[I)V

    goto/16 :goto_0

    .line 1107
    :sswitch_11
    const/high16 v0, 0x7f040000

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 1108
    new-array v2, v1, [I

    .line 1107
    invoke-virtual {p0, p1, v0, v2}, Lengine/sprite/player/Rozum;->collsionOnDzwignia(Lengine/sprite/Sprite;Ljava/lang/Integer;[I)V

    goto/16 :goto_0

    .line 1114
    :sswitch_12
    const v0, 0x7f040018

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 1115
    new-array v2, v1, [I

    .line 1114
    invoke-virtual {p0, p1, v0, v2}, Lengine/sprite/player/Rozum;->collsionOnDzwignia(Lengine/sprite/Sprite;Ljava/lang/Integer;[I)V

    goto/16 :goto_0

    .line 1118
    :sswitch_13
    const v0, 0x7f040018

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 1119
    new-array v2, v1, [I

    .line 1118
    invoke-virtual {p0, p1, v0, v2}, Lengine/sprite/player/Rozum;->collsionOnDzwignia(Lengine/sprite/Sprite;Ljava/lang/Integer;[I)V

    goto/16 :goto_0

    .line 1122
    :sswitch_14
    const v0, 0x7f040018

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 1123
    new-array v2, v1, [I

    .line 1122
    invoke-virtual {p0, p1, v0, v2}, Lengine/sprite/player/Rozum;->collsionOnDzwignia(Lengine/sprite/Sprite;Ljava/lang/Integer;[I)V

    goto/16 :goto_0

    .line 1126
    :sswitch_15
    const v0, 0x7f040018

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 1127
    new-array v2, v1, [I

    .line 1126
    invoke-virtual {p0, p1, v0, v2}, Lengine/sprite/player/Rozum;->collsionOnDzwignia(Lengine/sprite/Sprite;Ljava/lang/Integer;[I)V

    goto/16 :goto_0

    .line 1133
    :sswitch_16
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 1134
    new-array v2, v2, [I

    fill-array-data v2, :array_e

    .line 1133
    invoke-virtual {p0, p1, v0, v2}, Lengine/sprite/player/Rozum;->collsionOnDzwignia(Lengine/sprite/Sprite;Ljava/lang/Integer;[I)V

    goto/16 :goto_0

    .line 1139
    :sswitch_17
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 1140
    new-array v2, v2, [I

    fill-array-data v2, :array_f

    .line 1139
    invoke-virtual {p0, p1, v0, v2}, Lengine/sprite/player/Rozum;->collsionOnDzwignia(Lengine/sprite/Sprite;Ljava/lang/Integer;[I)V

    goto/16 :goto_0

    .line 1145
    :sswitch_18
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 1146
    new-array v2, v2, [I

    fill-array-data v2, :array_10

    .line 1145
    invoke-virtual {p0, p1, v0, v2}, Lengine/sprite/player/Rozum;->collsionOnDzwignia(Lengine/sprite/Sprite;Ljava/lang/Integer;[I)V

    goto/16 :goto_0

    .line 1151
    :sswitch_19
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 1152
    new-array v2, v2, [I

    fill-array-data v2, :array_11

    .line 1151
    invoke-virtual {p0, p1, v0, v2}, Lengine/sprite/player/Rozum;->collsionOnDzwignia(Lengine/sprite/Sprite;Ljava/lang/Integer;[I)V

    goto/16 :goto_0

    .line 1160
    :sswitch_1a
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 1161
    new-array v2, v2, [I

    fill-array-data v2, :array_12

    .line 1160
    invoke-virtual {p0, p1, v0, v2}, Lengine/sprite/player/Rozum;->collsionOnDzwignia(Lengine/sprite/Sprite;Ljava/lang/Integer;[I)V

    goto/16 :goto_0

    .line 1169
    :sswitch_1b
    const v0, 0x7f040044

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p0, p1, p2, v0}, Lengine/sprite/player/Rozum;->collisionOnEndMap(Lengine/sprite/Sprite;ILjava/lang/Integer;)V

    goto/16 :goto_0

    .line 1172
    :sswitch_1c
    invoke-virtual {p0, p1, p2, v3}, Lengine/sprite/player/Rozum;->collisionOnEndMap(Lengine/sprite/Sprite;ILjava/lang/Integer;)V

    goto/16 :goto_0

    .line 1175
    :sswitch_1d
    invoke-virtual {p0, p1, p2, v3}, Lengine/sprite/player/Rozum;->collisionOnEndMap(Lengine/sprite/Sprite;ILjava/lang/Integer;)V

    goto/16 :goto_0

    .line 1178
    :sswitch_1e
    invoke-virtual {p0, p1, p2, v3}, Lengine/sprite/player/Rozum;->collisionOnEndMap(Lengine/sprite/Sprite;ILjava/lang/Integer;)V

    goto/16 :goto_0

    .line 1181
    :sswitch_1f
    invoke-virtual {p0, p1, p2, v3}, Lengine/sprite/player/Rozum;->collisionOnEndMap(Lengine/sprite/Sprite;ILjava/lang/Integer;)V

    goto/16 :goto_0

    .line 1184
    :sswitch_20
    invoke-virtual {p0, p1, p2, v3}, Lengine/sprite/player/Rozum;->collisionOnEndMap(Lengine/sprite/Sprite;ILjava/lang/Integer;)V

    goto/16 :goto_0

    .line 1187
    :sswitch_21
    invoke-virtual {p0, p1, p2, v3}, Lengine/sprite/player/Rozum;->collisionOnEndMap(Lengine/sprite/Sprite;ILjava/lang/Integer;)V

    goto/16 :goto_0

    .line 1190
    :sswitch_22
    invoke-virtual {p0, p1, p2, v3}, Lengine/sprite/player/Rozum;->collisionOnEndMap(Lengine/sprite/Sprite;ILjava/lang/Integer;)V

    goto/16 :goto_0

    .line 1193
    :sswitch_23
    invoke-virtual {p0, p1, p2, v3}, Lengine/sprite/player/Rozum;->collisionOnEndMap(Lengine/sprite/Sprite;ILjava/lang/Integer;)V

    goto/16 :goto_0

    .line 1196
    :sswitch_24
    invoke-virtual {p0, p1, p2, v3}, Lengine/sprite/player/Rozum;->collisionOnEndMap(Lengine/sprite/Sprite;ILjava/lang/Integer;)V

    goto/16 :goto_0

    .line 1199
    :sswitch_25
    invoke-virtual {p0, p1, p2, v3}, Lengine/sprite/player/Rozum;->collisionOnEndMap(Lengine/sprite/Sprite;ILjava/lang/Integer;)V

    goto/16 :goto_0

    .line 1202
    :sswitch_26
    invoke-virtual {p0, p1, p2, v3}, Lengine/sprite/player/Rozum;->collisionOnEndMap(Lengine/sprite/Sprite;ILjava/lang/Integer;)V

    goto/16 :goto_0

    .line 1205
    :sswitch_27
    invoke-virtual {p0, p1, p2, v3}, Lengine/sprite/player/Rozum;->collisionOnEndMap(Lengine/sprite/Sprite;ILjava/lang/Integer;)V

    goto/16 :goto_0

    .line 1208
    :sswitch_28
    invoke-virtual {p0, p1, p2, v3}, Lengine/sprite/player/Rozum;->collisionOnEndMap(Lengine/sprite/Sprite;ILjava/lang/Integer;)V

    goto/16 :goto_0

    .line 1214
    :sswitch_29
    invoke-virtual {p1}, Lengine/sprite/Sprite;->getIdInStatic()I

    move-result v0

    .line 1215
    const v2, 0x7f040053

    sget-object v3, Lengine/cache/LoadMapBitmap;->idKeyMiniCzerwony:Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    .line 1214
    invoke-virtual {p0, p1, v0, v2, v3}, Lengine/sprite/player/Rozum;->giveKey(Lengine/sprite/Sprite;III)V

    goto/16 :goto_0

    .line 1218
    :sswitch_2a
    invoke-virtual {p1}, Lengine/sprite/Sprite;->getIdInStatic()I

    move-result v0

    .line 1219
    const v2, 0x7f040053

    sget-object v3, Lengine/cache/LoadMapBitmap;->idKeyMiniZielony:Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    .line 1218
    invoke-virtual {p0, p1, v0, v2, v3}, Lengine/sprite/player/Rozum;->giveKey(Lengine/sprite/Sprite;III)V

    goto/16 :goto_0

    .line 1222
    :sswitch_2b
    invoke-virtual {p1}, Lengine/sprite/Sprite;->getIdInStatic()I

    move-result v0

    .line 1223
    const v2, 0x7f040053

    sget-object v3, Lengine/cache/LoadMapBitmap;->idKeyMiniNiebieski:Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    .line 1222
    invoke-virtual {p0, p1, v0, v2, v3}, Lengine/sprite/player/Rozum;->giveKey(Lengine/sprite/Sprite;III)V

    goto/16 :goto_0

    .line 1226
    :sswitch_2c
    invoke-virtual {p1}, Lengine/sprite/Sprite;->getIdInStatic()I

    move-result v0

    .line 1227
    const v2, 0x7f040053

    sget-object v3, Lengine/cache/LoadMapBitmap;->idKeyMiniZolty:Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    .line 1226
    invoke-virtual {p0, p1, v0, v2, v3}, Lengine/sprite/player/Rozum;->giveKey(Lengine/sprite/Sprite;III)V

    goto/16 :goto_0

    .line 1233
    :sswitch_2d
    invoke-virtual {p0, p1, p2}, Lengine/sprite/player/Rozum;->colisionOnPlatform(Lengine/sprite/Sprite;I)V

    goto/16 :goto_0

    .line 1236
    :sswitch_2e
    invoke-virtual {p0, p1, p2}, Lengine/sprite/player/Rozum;->colisionOnPlatform(Lengine/sprite/Sprite;I)V

    goto/16 :goto_0

    .line 1239
    :sswitch_2f
    invoke-virtual {p0, p1, p2}, Lengine/sprite/player/Rozum;->colisionOnPlatform(Lengine/sprite/Sprite;I)V

    goto/16 :goto_0

    .line 1242
    :sswitch_30
    invoke-virtual {p0, p1, p2}, Lengine/sprite/player/Rozum;->colisionOnPlatform(Lengine/sprite/Sprite;I)V

    goto/16 :goto_0

    .line 1248
    :sswitch_31
    invoke-virtual {p0, p1, p2}, Lengine/sprite/player/Rozum;->colisionOnCzajnik(Lengine/sprite/Sprite;I)V

    goto/16 :goto_0

    .line 1251
    :sswitch_32
    invoke-virtual {p0, p1, p2}, Lengine/sprite/player/Rozum;->colisionOnCzajnik(Lengine/sprite/Sprite;I)V

    goto/16 :goto_0

    .line 1254
    :sswitch_33
    invoke-virtual {p0, p1, p2}, Lengine/sprite/player/Rozum;->colisionOnCzajnik(Lengine/sprite/Sprite;I)V

    goto/16 :goto_0

    .line 1257
    :sswitch_34
    invoke-virtual {p0, p1, p2}, Lengine/sprite/player/Rozum;->colisionOnCzajnik(Lengine/sprite/Sprite;I)V

    goto/16 :goto_0

    .line 1263
    :sswitch_35
    invoke-virtual {p0, p1, p2}, Lengine/sprite/player/Rozum;->colisionOnCzajnik(Lengine/sprite/Sprite;I)V

    goto/16 :goto_0

    .line 1266
    :sswitch_36
    invoke-virtual {p0, p1, p2}, Lengine/sprite/player/Rozum;->colisionOnCzajnik(Lengine/sprite/Sprite;I)V

    goto/16 :goto_0

    .line 1272
    :sswitch_37
    new-array v0, v2, [I

    fill-array-data v0, :array_13

    invoke-virtual {p0, p1, p2, v0}, Lengine/sprite/player/Rozum;->collisionOnJajo(Lengine/sprite/Sprite;I[I)V

    goto/16 :goto_0

    .line 1277
    :sswitch_38
    new-array v0, v2, [I

    fill-array-data v0, :array_14

    invoke-virtual {p0, p1, p2, v0}, Lengine/sprite/player/Rozum;->collisionOnSluz(Lengine/sprite/Sprite;I[I)V

    goto/16 :goto_0

    .line 1285
    :sswitch_39
    new-array v0, v2, [I

    fill-array-data v0, :array_15

    invoke-virtual {p0, p1, p2, v0}, Lengine/sprite/player/Rozum;->colisionOnRobot(Lengine/sprite/Sprite;I[I)V

    goto/16 :goto_0

    .line 1293
    :sswitch_3a
    invoke-virtual {p0, p1, p2}, Lengine/sprite/player/Rozum;->collisionOnAmortization(Lengine/sprite/Sprite;I)V

    goto/16 :goto_0

    .line 1299
    :sswitch_3b
    iget-object v0, p0, Lengine/sprite/player/Rozum;->JUMP:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const v2, 0x7f040045

    invoke-virtual {p0, p1, p2, v0, v2}, Lengine/sprite/player/Rozum;->collisionOnPowerJump(Lengine/sprite/Sprite;III)V

    goto/16 :goto_0

    .line 1305
    :sswitch_3c
    if-eqz p2, :cond_0

    move-object v0, p1

    .line 1307
    check-cast v0, Lengine/sprite/bonus/WykalaczkaSprite;

    invoke-virtual {v0}, Lengine/sprite/bonus/WykalaczkaSprite;->getZgon()Z

    move-result v0

    if-nez v0, :cond_0

    .line 1309
    iget-boolean v0, p0, Lengine/sprite/player/Rozum;->standLeft:Z

    if-eqz v0, :cond_3

    iget-boolean v0, p0, Lengine/sprite/player/Rozum;->slopeOld:Z

    if-eqz v0, :cond_3

    const/4 v0, 0x1

    if-eq p2, v0, :cond_3

    move-object v0, p1

    .line 1311
    check-cast v0, Lengine/sprite/bonus/WykalaczkaSprite;

    invoke-virtual {v0}, Lengine/sprite/bonus/WykalaczkaSprite;->setZgon()V

    goto/16 :goto_0

    .line 1312
    :cond_3
    iget-boolean v0, p0, Lengine/sprite/player/Rozum;->standRight:Z

    if-eqz v0, :cond_4

    iget-boolean v0, p0, Lengine/sprite/player/Rozum;->slopeOld:Z

    if-eqz v0, :cond_4

    const/4 v0, 0x2

    if-eq p2, v0, :cond_4

    move-object v0, p1

    .line 1314
    check-cast v0, Lengine/sprite/bonus/WykalaczkaSprite;

    invoke-virtual {v0}, Lengine/sprite/bonus/WykalaczkaSprite;->setZgon()V

    goto/16 :goto_0

    .line 1316
    :cond_4
    new-array v0, v2, [I

    fill-array-data v0, :array_16

    invoke-virtual {p0, v0}, Lengine/sprite/player/Rozum;->randomTextSound([I)V

    .line 1318
    const/16 v0, -0x64

    invoke-virtual {p0, v0}, Lengine/sprite/player/Rozum;->changeLife(I)V

    goto/16 :goto_0

    .line 1325
    :sswitch_3d
    new-array v0, v2, [I

    fill-array-data v0, :array_17

    invoke-virtual {p0, v0}, Lengine/sprite/player/Rozum;->randomTextSound([I)V

    .line 1326
    const/16 v0, -0x64

    invoke-virtual {p0, v0}, Lengine/sprite/player/Rozum;->changeLife(I)V

    goto/16 :goto_0

    .line 1333
    :sswitch_3e
    invoke-virtual {p0, p1, p2}, Lengine/sprite/player/Rozum;->collisionOnBigBox(Lengine/sprite/Sprite;I)V

    goto/16 :goto_0

    .line 1336
    :sswitch_3f
    invoke-virtual {p0, p1, p2}, Lengine/sprite/player/Rozum;->collisionOnBoxSmall(Lengine/sprite/Sprite;I)V

    goto/16 :goto_0

    .line 1340
    :sswitch_40
    new-array v0, v2, [I

    fill-array-data v0, :array_18

    invoke-virtual {p0, v0}, Lengine/sprite/player/Rozum;->randomTextSound([I)V

    .line 1341
    const/16 v0, -0x64

    invoke-virtual {p0, v0}, Lengine/sprite/player/Rozum;->changeLife(I)V

    goto/16 :goto_0

    :cond_5
    move v0, v1

    .line 1357
    goto/16 :goto_1

    .line 1371
    :cond_6
    invoke-virtual {p1}, Lengine/sprite/Sprite;->getIdInStatic()I

    move-result v0

    const/16 v1, 0x8e

    if-lt v0, v1, :cond_2

    .line 1372
    invoke-virtual {p1}, Lengine/sprite/Sprite;->getIdInStatic()I

    move-result v0

    const/16 v1, 0xa9

    if-gt v0, v1, :cond_2

    .line 1374
    invoke-virtual {p1}, Lengine/sprite/Sprite;->getInMap()Z

    move-result v0

    if-eqz v0, :cond_2

    move-object v0, p1

    .line 1375
    check-cast v0, Lengine/sprite/player/ZbieraneSprite;

    invoke-virtual {v0}, Lengine/sprite/player/ZbieraneSprite;->wes()V

    .line 1377
    sget-object v0, Lengine/sprite/player/Rozum;->staff:Ljava/util/ArrayList;

    invoke-virtual {p1}, Lengine/sprite/Sprite;->getIdInStatic()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1378
    sget-object v0, Lengine/sprite/player/Rozum;->staffid:Ljava/util/ArrayList;

    invoke-virtual {p1}, Lengine/sprite/Sprite;->getId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1379
    iget-object v0, p0, Lengine/sprite/player/Rozum;->tiledMap:Lengine/map/TiledMap;

    iget-object v0, v0, Lengine/map/TiledMap;->sfx:Lengine/audio/Sfx;

    invoke-virtual {v0}, Lengine/audio/Sfx;->playZbieranie()V

    goto/16 :goto_2

    .line 1002
    :sswitch_data_0
    .sparse-switch
        0x1a -> :sswitch_3a
        0x1b -> :sswitch_3b
        0x1e -> :sswitch_12
        0x1f -> :sswitch_13
        0x20 -> :sswitch_14
        0x21 -> :sswitch_15
        0x22 -> :sswitch_17
        0x23 -> :sswitch_18
        0x24 -> :sswitch_16
        0x25 -> :sswitch_19
        0x26 -> :sswitch_e
        0x27 -> :sswitch_f
        0x28 -> :sswitch_10
        0x29 -> :sswitch_11
        0x2a -> :sswitch_1a
        0x2e -> :sswitch_1c
        0x2f -> :sswitch_1b
        0x30 -> :sswitch_1e
        0x31 -> :sswitch_1d
        0x32 -> :sswitch_1f
        0x33 -> :sswitch_20
        0x34 -> :sswitch_21
        0x35 -> :sswitch_22
        0x36 -> :sswitch_23
        0x37 -> :sswitch_24
        0x38 -> :sswitch_25
        0x39 -> :sswitch_26
        0x3a -> :sswitch_27
        0x3b -> :sswitch_28
        0x3c -> :sswitch_3e
        0x42 -> :sswitch_3f
        0x50 -> :sswitch_40
        0x5e -> :sswitch_32
        0x5f -> :sswitch_33
        0x60 -> :sswitch_31
        0x61 -> :sswitch_34
        0x62 -> :sswitch_35
        0x63 -> :sswitch_36
        0x69 -> :sswitch_2e
        0x6a -> :sswitch_2f
        0x6b -> :sswitch_2d
        0x6c -> :sswitch_30
        0x6d -> :sswitch_2
        0x6e -> :sswitch_4
        0x6f -> :sswitch_3
        0x70 -> :sswitch_5
        0x72 -> :sswitch_7
        0x73 -> :sswitch_6
        0x74 -> :sswitch_8
        0x75 -> :sswitch_9
        0x76 -> :sswitch_b
        0x77 -> :sswitch_a
        0x78 -> :sswitch_d
        0x79 -> :sswitch_c
        0x7a -> :sswitch_29
        0x7b -> :sswitch_2a
        0x7c -> :sswitch_2b
        0x7d -> :sswitch_2c
        0xc2 -> :sswitch_0
        0xc3 -> :sswitch_1
        0xc4 -> :sswitch_39
        0x271b -> :sswitch_37
        0x271c -> :sswitch_38
        0x271d -> :sswitch_3c
        0x271e -> :sswitch_3d
    .end sparse-switch

    .line 1005
    :array_0
    .array-data 4
        0x7f040028
        0x7f040029
        0x7f04002a
    .end array-data

    .line 1008
    :array_1
    .array-data 4
        0x7f040028
        0x7f040029
        0x7f04002a
    .end array-data

    .line 1015
    :array_2
    .array-data 4
        0x7f040008
        0x7f040009
        0x7f04000a
    .end array-data

    .line 1021
    :array_3
    .array-data 4
        0x7f040008
        0x7f040009
        0x7f04000a
    .end array-data

    .line 1027
    :array_4
    .array-data 4
        0x7f040008
        0x7f040009
        0x7f04000a
    .end array-data

    .line 1033
    :array_5
    .array-data 4
        0x7f040008
        0x7f040009
        0x7f04000a
    .end array-data

    .line 1042
    :array_6
    .array-data 4
        0x7f040008
        0x7f040009
        0x7f04000a
    .end array-data

    .line 1048
    :array_7
    .array-data 4
        0x7f040008
        0x7f040009
        0x7f04000a
    .end array-data

    .line 1054
    :array_8
    .array-data 4
        0x7f040008
        0x7f040009
        0x7f04000a
    .end array-data

    .line 1060
    :array_9
    .array-data 4
        0x7f040008
        0x7f040009
        0x7f04000a
    .end array-data

    .line 1069
    :array_a
    .array-data 4
        0x7f040008
        0x7f040009
        0x7f04000a
    .end array-data

    .line 1075
    :array_b
    .array-data 4
        0x7f040008
        0x7f040009
        0x7f04000a
    .end array-data

    .line 1081
    :array_c
    .array-data 4
        0x7f040008
        0x7f040009
        0x7f04000a
    .end array-data

    .line 1087
    :array_d
    .array-data 4
        0x7f040008
        0x7f040009
        0x7f04000a
    .end array-data

    .line 1134
    :array_e
    .array-data 4
        0x7f040004
        0x7f040005
        0x7f040006
    .end array-data

    .line 1140
    :array_f
    .array-data 4
        0x7f040004
        0x7f040005
        0x7f040006
    .end array-data

    .line 1146
    :array_10
    .array-data 4
        0x7f040004
        0x7f040005
        0x7f040006
    .end array-data

    .line 1152
    :array_11
    .array-data 4
        0x7f040004
        0x7f040005
        0x7f040006
    .end array-data

    .line 1161
    :array_12
    .array-data 4
        0x7f040049
        0x7f04004a
        0x7f04004b
    .end array-data

    .line 1272
    :array_13
    .array-data 4
        0x7f04000f
        0x7f040010
        0x7f040011
    .end array-data

    .line 1277
    :array_14
    .array-data 4
        0x7f04004c
        0x7f04004d
        0x7f04004e
    .end array-data

    .line 1285
    :array_15
    .array-data 4
        0x7f04001a
        0x7f04001b
        0x7f04001c
    .end array-data

    .line 1316
    :array_16
    .array-data 4
        0x7f04003a
        0x7f04003b
        0x7f04003c
    .end array-data

    .line 1325
    :array_17
    .array-data 4
        0x7f04003a
        0x7f04003b
        0x7f04003c
    .end array-data

    .line 1340
    :array_18
    .array-data 4
        0x7f04003a
        0x7f04003b
        0x7f04003c
    .end array-data
.end method

.method protected actionColisonRight(IIII)V
    .locals 2
    .param p1, "id"    # I
    .param p2, "elapsedTime"    # I
    .param p3, "x"    # I
    .param p4, "y"    # I

    .prologue
    const/4 v1, 0x0

    .line 731
    sparse-switch p1, :sswitch_data_0

    .line 752
    :cond_0
    :goto_0
    return-void

    .line 733
    :sswitch_0
    iget v0, p0, Lengine/sprite/player/Rozum;->destX:F

    cmpl-float v0, v0, v1

    if-lez v0, :cond_0

    .line 734
    iput v1, p0, Lengine/sprite/player/Rozum;->destX:F

    goto :goto_0

    .line 737
    :sswitch_1
    const/4 v0, 0x3

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    invoke-virtual {p0, v0}, Lengine/sprite/player/Rozum;->randomTextSound([I)V

    .line 738
    const/16 v0, -0x64

    invoke-virtual {p0, v0}, Lengine/sprite/player/Rozum;->changeLife(I)V

    goto :goto_0

    .line 748
    :sswitch_2
    sget v0, Lengine/map/TiledMap;->actualIdPlayer:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    .line 749
    invoke-virtual {p0, p1, p3, p4}, Lengine/sprite/player/Rozum;->collsionOnText(III)V

    goto :goto_0

    .line 731
    :sswitch_data_0
    .sparse-switch
        0x3 -> :sswitch_1
        0x4 -> :sswitch_0
        0xb0 -> :sswitch_2
        0xb1 -> :sswitch_2
        0xb2 -> :sswitch_2
        0xb3 -> :sswitch_2
        0xb4 -> :sswitch_2
        0xb8 -> :sswitch_2
        0xb9 -> :sswitch_2
        0xba -> :sswitch_2
    .end sparse-switch

    .line 737
    :array_0
    .array-data 4
        0x7f04003a
        0x7f04003b
        0x7f04003c
    .end array-data
.end method

.method protected actionDown(I)V
    .locals 4
    .param p1, "elapsedTime"    # I

    .prologue
    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 428
    iget-boolean v0, p0, Lengine/sprite/player/Rozum;->skillLaderDown:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lengine/sprite/player/Rozum;->skillLader:Z

    if-eqz v0, :cond_2

    :cond_0
    iget-boolean v0, p0, Lengine/sprite/player/Rozum;->slope:Z

    if-nez v0, :cond_2

    iget-boolean v0, p0, Lengine/sprite/player/Rozum;->catcher:Z

    if-nez v0, :cond_2

    .line 429
    iget-object v0, p0, Lengine/sprite/player/Rozum;->LADER_MOVE_SPEED:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, p0, Lengine/sprite/player/Rozum;->move_speed:I

    .line 430
    iput-boolean v3, p0, Lengine/sprite/player/Rozum;->laderNow:Z

    .line 431
    iput-boolean v3, p0, Lengine/sprite/player/Rozum;->laderNowDown:Z

    .line 432
    iget v0, p0, Lengine/sprite/player/Rozum;->destY:F

    iget-object v1, p0, Lengine/sprite/player/Rozum;->LADER_SPEED:Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    mul-int/2addr v1, p1

    div-int/lit8 v1, v1, 0x64

    int-to-float v1, v1

    add-float/2addr v0, v1

    iput v0, p0, Lengine/sprite/player/Rozum;->destY:F

    .line 433
    iget-object v0, p0, Lengine/sprite/player/Rozum;->laderAnim:Lengine/sprite/Animation;

    invoke-virtual {v0, p1, v2}, Lengine/sprite/Animation;->getNextId(IZ)I

    move-result v0

    iput v0, p0, Lengine/sprite/player/Rozum;->idAnim:I

    .line 435
    iput-boolean v3, p0, Lengine/sprite/player/Rozum;->clickedUp:Z

    .line 488
    :cond_1
    :goto_0
    return-void

    .line 437
    :cond_2
    iget-boolean v0, p0, Lengine/sprite/player/Rozum;->plywa:Z

    if-nez v0, :cond_3

    iget-boolean v0, p0, Lengine/sprite/player/Rozum;->plywag:Z

    if-eqz v0, :cond_5

    .line 438
    :cond_3
    iget-boolean v0, p0, Lengine/sprite/player/Rozum;->standLeft:Z

    if-eqz v0, :cond_4

    .line 439
    iget-object v0, p0, Lengine/sprite/player/Rozum;->plywaLeftAnim:Lengine/sprite/Animation;

    invoke-virtual {v0, p1, v2}, Lengine/sprite/Animation;->getNextId(IZ)I

    move-result v0

    iput v0, p0, Lengine/sprite/player/Rozum;->idAnim:I

    goto :goto_0

    .line 441
    :cond_4
    iget-object v0, p0, Lengine/sprite/player/Rozum;->plywaRightAnim:Lengine/sprite/Animation;

    invoke-virtual {v0, p1, v2}, Lengine/sprite/Animation;->getNextId(IZ)I

    move-result v0

    iput v0, p0, Lengine/sprite/player/Rozum;->idAnim:I

    goto :goto_0

    .line 446
    :cond_5
    iget-boolean v0, p0, Lengine/sprite/player/Rozum;->nurkowanie:Z

    if-eqz v0, :cond_7

    .line 447
    iget-boolean v0, p0, Lengine/sprite/player/Rozum;->standLeft:Z

    if-eqz v0, :cond_6

    .line 448
    iget-object v0, p0, Lengine/sprite/player/Rozum;->nurkujeLeftAnim:Lengine/sprite/Animation;

    invoke-virtual {v0, p1, v2}, Lengine/sprite/Animation;->getNextId(IZ)I

    move-result v0

    iput v0, p0, Lengine/sprite/player/Rozum;->idAnim:I

    goto :goto_0

    .line 450
    :cond_6
    iget-object v0, p0, Lengine/sprite/player/Rozum;->nurkujeRightAnim:Lengine/sprite/Animation;

    invoke-virtual {v0, p1, v2}, Lengine/sprite/Animation;->getNextId(IZ)I

    move-result v0

    iput v0, p0, Lengine/sprite/player/Rozum;->idAnim:I

    goto :goto_0

    .line 455
    :cond_7
    iget-boolean v0, p0, Lengine/sprite/player/Rozum;->slope:Z

    if-eqz v0, :cond_9

    .line 456
    iget-boolean v0, p0, Lengine/sprite/player/Rozum;->standLeft:Z

    if-eqz v0, :cond_8

    .line 457
    iget-object v0, p0, Lengine/sprite/player/Rozum;->slopeMoveLeftAnim:Lengine/sprite/Animation;

    invoke-virtual {v0, v2}, Lengine/sprite/Animation;->getFrame(I)I

    move-result v0

    iput v0, p0, Lengine/sprite/player/Rozum;->idAnim:I

    goto :goto_0

    .line 459
    :cond_8
    iget-object v0, p0, Lengine/sprite/player/Rozum;->slopeMoveRightAnim:Lengine/sprite/Animation;

    invoke-virtual {v0, v2}, Lengine/sprite/Animation;->getFrame(I)I

    move-result v0

    iput v0, p0, Lengine/sprite/player/Rozum;->idAnim:I

    goto :goto_0

    .line 461
    :cond_9
    iget-boolean v0, p0, Lengine/sprite/player/Rozum;->catcher:Z

    if-eqz v0, :cond_b

    .line 462
    iget-boolean v0, p0, Lengine/sprite/player/Rozum;->standLeft:Z

    if-eqz v0, :cond_a

    .line 463
    iget-object v0, p0, Lengine/sprite/player/Rozum;->upBoxLeftAnim:Lengine/sprite/Animation;

    invoke-virtual {v0, v2}, Lengine/sprite/Animation;->getFrame(I)I

    move-result v0

    iput v0, p0, Lengine/sprite/player/Rozum;->idAnim:I

    goto :goto_0

    .line 465
    :cond_a
    iget-object v0, p0, Lengine/sprite/player/Rozum;->upBoxRightAnim:Lengine/sprite/Animation;

    invoke-virtual {v0, v2}, Lengine/sprite/Animation;->getFrame(I)I

    move-result v0

    iput v0, p0, Lengine/sprite/player/Rozum;->idAnim:I

    goto :goto_0

    .line 469
    :cond_b
    iget-boolean v0, p0, Lengine/sprite/player/Rozum;->colisionOnFloor:Z

    if-nez v0, :cond_1

    .line 470
    iget-boolean v0, p0, Lengine/sprite/player/Rozum;->standLeft:Z

    if-eqz v0, :cond_c

    .line 471
    iget-object v0, p0, Lengine/sprite/player/Rozum;->MOVE_SPEED:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, p0, Lengine/sprite/player/Rozum;->move_speed:I

    .line 472
    iget-object v0, p0, Lengine/sprite/player/Rozum;->skokLeftAnim:Lengine/sprite/Animation;

    invoke-virtual {v0, p1, v2}, Lengine/sprite/Animation;->getNextId(IZ)I

    move-result v0

    iput v0, p0, Lengine/sprite/player/Rozum;->idAnim:I

    goto/16 :goto_0

    .line 479
    :cond_c
    iget-object v0, p0, Lengine/sprite/player/Rozum;->MOVE_SPEED:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, p0, Lengine/sprite/player/Rozum;->move_speed:I

    .line 480
    iget-object v0, p0, Lengine/sprite/player/Rozum;->skokRightAnim:Lengine/sprite/Animation;

    invoke-virtual {v0, p1, v2}, Lengine/sprite/Animation;->getNextId(IZ)I

    move-result v0

    iput v0, p0, Lengine/sprite/player/Rozum;->idAnim:I

    goto/16 :goto_0
.end method

.method protected actionEnter(I)V
    .locals 5
    .param p1, "elapsedTime"    # I

    .prologue
    const/4 v3, 0x1

    const/4 v4, 0x0

    .line 547
    iget-object v1, p0, Lengine/sprite/player/Rozum;->press:Lengine/sprite/Sprite;

    if-eqz v1, :cond_1

    .line 549
    iget-object v1, p0, Lengine/sprite/player/Rozum;->press:Lengine/sprite/Sprite;

    invoke-virtual {v1}, Lengine/sprite/Sprite;->getIdInStatic()I

    move-result v1

    const/16 v2, 0xc2

    if-eq v1, v2, :cond_0

    .line 550
    iget-object v1, p0, Lengine/sprite/player/Rozum;->press:Lengine/sprite/Sprite;

    invoke-virtual {v1}, Lengine/sprite/Sprite;->getIdInStatic()I

    move-result v1

    const/16 v2, 0xc3

    if-ne v1, v2, :cond_5

    .line 551
    :cond_0
    iget-object v1, p0, Lengine/sprite/player/Rozum;->press:Lengine/sprite/Sprite;

    check-cast v1, Lengine/sprite/enemy/OkoSprite;

    invoke-virtual {v1}, Lengine/sprite/enemy/OkoSprite;->press()V

    .line 577
    :cond_1
    :goto_0
    iget-object v1, p0, Lengine/sprite/player/Rozum;->drzwi:Lengine/sprite/Sprite;

    if-eqz v1, :cond_2

    .line 579
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1
    sget-object v1, Lengine/sprite/player/Rozum;->arrayKeyStatic:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lt v0, v1, :cond_7

    .line 591
    .end local v0    # "i":I
    :cond_2
    iget-boolean v1, p0, Lengine/sprite/player/Rozum;->catcher:Z

    if-eqz v1, :cond_9

    .line 592
    iput-boolean v4, p0, Lengine/sprite/player/Rozum;->catcher:Z

    .line 593
    iget-object v1, p0, Lengine/sprite/player/Rozum;->catchSprite:Lengine/sprite/Sprite;

    check-cast v1, Lengine/sprite/player/BoxSprite;

    invoke-virtual {v1, v4}, Lengine/sprite/player/BoxSprite;->setCatch(Z)V

    .line 594
    iget-object v1, p0, Lengine/sprite/player/Rozum;->catchSprite:Lengine/sprite/Sprite;

    check-cast v1, Lengine/sprite/player/BoxSprite;

    invoke-virtual {v1, v3}, Lengine/sprite/player/BoxSprite;->setSkillJump(Z)V

    .line 595
    iget-object v1, p0, Lengine/sprite/player/Rozum;->catchSprite:Lengine/sprite/Sprite;

    check-cast v1, Lengine/sprite/player/BoxSprite;

    iget-object v2, p0, Lengine/sprite/player/Rozum;->JUMPBOX:Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-virtual {v1, v2}, Lengine/sprite/player/BoxSprite;->setJumpPower(I)V

    .line 616
    :cond_3
    :goto_2
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    sput-object v1, Lengine/map/TiledMap;->touchAction:Ljava/lang/Integer;

    .line 617
    :cond_4
    :goto_3
    return-void

    .line 554
    :cond_5
    iget-object v1, p0, Lengine/sprite/player/Rozum;->press:Lengine/sprite/Sprite;

    check-cast v1, Lengine/sprite/bonus/EventSprite;

    iget-boolean v1, v1, Lengine/sprite/bonus/EventSprite;->button:Z

    if-eqz v1, :cond_6

    .line 555
    iget-object v1, p0, Lengine/sprite/player/Rozum;->press:Lengine/sprite/Sprite;

    check-cast v1, Lengine/sprite/bonus/EventSprite;

    iget-boolean v1, v1, Lengine/sprite/bonus/EventSprite;->pressed:Z

    if-nez v1, :cond_1

    .line 556
    iget-object v1, p0, Lengine/sprite/player/Rozum;->press:Lengine/sprite/Sprite;

    check-cast v1, Lengine/sprite/bonus/EventSprite;

    invoke-virtual {v1}, Lengine/sprite/bonus/EventSprite;->press()V

    .line 557
    iget-object v1, p0, Lengine/sprite/player/Rozum;->idSfx:Ljava/lang/Integer;

    if-eqz v1, :cond_1

    .line 558
    iget-object v1, p0, Lengine/sprite/player/Rozum;->idSfx:Ljava/lang/Integer;

    if-eqz v1, :cond_1

    iget-object v1, p0, Lengine/sprite/player/Rozum;->tiledMap:Lengine/map/TiledMap;

    iget-object v1, v1, Lengine/map/TiledMap;->sfx:Lengine/audio/Sfx;

    iget-object v2, p0, Lengine/sprite/player/Rozum;->idSfx:Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-virtual {v1, v2}, Lengine/audio/Sfx;->playEffect(I)V

    goto :goto_0

    .line 563
    :cond_6
    iget-object v1, p0, Lengine/sprite/player/Rozum;->press:Lengine/sprite/Sprite;

    check-cast v1, Lengine/sprite/bonus/EventSprite;

    invoke-virtual {v1}, Lengine/sprite/bonus/EventSprite;->press()V

    .line 564
    iget-object v1, p0, Lengine/sprite/player/Rozum;->idSfx:Ljava/lang/Integer;

    if-eqz v1, :cond_1

    .line 565
    iget-object v1, p0, Lengine/sprite/player/Rozum;->idSfx:Ljava/lang/Integer;

    if-eqz v1, :cond_1

    iget-object v1, p0, Lengine/sprite/player/Rozum;->tiledMap:Lengine/map/TiledMap;

    iget-object v1, v1, Lengine/map/TiledMap;->sfx:Lengine/audio/Sfx;

    iget-object v2, p0, Lengine/sprite/player/Rozum;->idSfx:Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-virtual {v1, v2}, Lengine/audio/Sfx;->playEffect(I)V

    goto :goto_0

    .line 580
    .restart local v0    # "i":I
    :cond_7
    iget-object v1, p0, Lengine/sprite/player/Rozum;->drzwi:Lengine/sprite/Sprite;

    check-cast v1, Lengine/sprite/bonus/DrzwiSprite;

    sget-object v2, Lengine/sprite/player/Rozum;->arrayKeyStatic:Ljava/util/ArrayList;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-virtual {v1, v2}, Lengine/sprite/bonus/DrzwiSprite;->press(I)Z

    move-result v1

    if-eqz v1, :cond_8

    .line 581
    sget-object v1, Lengine/sprite/player/Rozum;->arrayKeyStatic:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 582
    sget-object v1, Lengine/sprite/player/Rozum;->arrayKey:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 583
    sget-object v1, Lengine/sprite/player/Rozum;->arrayKeyMini:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 584
    iget-object v1, p0, Lengine/sprite/player/Rozum;->idSfx:Ljava/lang/Integer;

    if-eqz v1, :cond_4

    iget-object v1, p0, Lengine/sprite/player/Rozum;->tiledMap:Lengine/map/TiledMap;

    iget-object v1, v1, Lengine/map/TiledMap;->sfx:Lengine/audio/Sfx;

    iget-object v2, p0, Lengine/sprite/player/Rozum;->idSfx:Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-virtual {v1, v2}, Lengine/audio/Sfx;->playEffect(I)V

    goto/16 :goto_3

    .line 579
    :cond_8
    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_1

    .line 597
    .end local v0    # "i":I
    :cond_9
    iget-object v1, p0, Lengine/sprite/player/Rozum;->box:Lengine/sprite/Sprite;

    if-eqz v1, :cond_3

    iget-boolean v1, p0, Lengine/sprite/player/Rozum;->slope:Z

    if-nez v1, :cond_3

    iget-boolean v1, p0, Lengine/sprite/player/Rozum;->laderNow:Z

    if-nez v1, :cond_3

    .line 598
    iget-object v1, p0, Lengine/sprite/player/Rozum;->box:Lengine/sprite/Sprite;

    check-cast v1, Lengine/sprite/player/BoxSprite;

    invoke-virtual {v1, v3}, Lengine/sprite/player/BoxSprite;->setCatch(Z)V

    .line 599
    iput-boolean v3, p0, Lengine/sprite/player/Rozum;->catcher:Z

    .line 600
    iget-object v1, p0, Lengine/sprite/player/Rozum;->box:Lengine/sprite/Sprite;

    iput-object v1, p0, Lengine/sprite/player/Rozum;->catchSprite:Lengine/sprite/Sprite;

    .line 601
    iget-boolean v1, p0, Lengine/sprite/player/Rozum;->standLeft:Z

    if-eqz v1, :cond_a

    .line 604
    iget-object v1, p0, Lengine/sprite/player/Rozum;->catchSprite:Lengine/sprite/Sprite;

    invoke-virtual {p0}, Lengine/sprite/player/Rozum;->getObX()F

    move-result v2

    const/high16 v3, 0x41a00000    # 20.0f

    sub-float/2addr v2, v3

    invoke-virtual {v1, v2}, Lengine/sprite/Sprite;->setObX(F)V

    goto/16 :goto_2

    .line 606
    :cond_a
    iget-boolean v1, p0, Lengine/sprite/player/Rozum;->standRight:Z

    if-eqz v1, :cond_3

    .line 609
    iget-object v1, p0, Lengine/sprite/player/Rozum;->catchSprite:Lengine/sprite/Sprite;

    invoke-virtual {p0}, Lengine/sprite/player/Rozum;->getObX()F

    move-result v2

    iget v3, p0, Lengine/sprite/player/Rozum;->width:F

    add-float/2addr v2, v3

    const/high16 v3, 0x41f00000    # 30.0f

    sub-float/2addr v2, v3

    invoke-virtual {v1, v2}, Lengine/sprite/Sprite;->setObX(F)V

    goto/16 :goto_2
.end method

.method protected actionFire(I)V
    .locals 3
    .param p1, "elapsedTime"    # I

    .prologue
    const/4 v1, 0x0

    .line 622
    iget-boolean v0, p0, Lengine/sprite/player/Rozum;->colisionOnFloor:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lengine/sprite/player/Rozum;->colisionOnPlatform:Z

    if-eqz v0, :cond_1

    :cond_0
    iget-boolean v0, p0, Lengine/sprite/player/Rozum;->laderNow:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lengine/sprite/player/Rozum;->catcher:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lengine/sprite/player/Rozum;->nurkowanie:Z

    if-nez v0, :cond_1

    .line 623
    iget-object v0, p0, Lengine/sprite/player/Rozum;->WALK_SPEED:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, p0, Lengine/sprite/player/Rozum;->move_speed:I

    .line 624
    iget-boolean v0, p0, Lengine/sprite/player/Rozum;->slopeStart:Z

    if-eqz v0, :cond_2

    move v0, v1

    :goto_0
    iput-boolean v0, p0, Lengine/sprite/player/Rozum;->slopeStart:Z

    .line 625
    iget-object v0, p0, Lengine/sprite/player/Rozum;->tiledMap:Lengine/map/TiledMap;

    iget-object v0, v0, Lengine/map/TiledMap;->sfx:Lengine/audio/Sfx;

    const v2, 0x7f040052

    invoke-virtual {v0, v2}, Lengine/audio/Sfx;->playEffect(I)V

    .line 626
    iget-boolean v0, p0, Lengine/sprite/player/Rozum;->slopeStart:Z

    if-eqz v0, :cond_4

    .line 628
    iget-boolean v0, p0, Lengine/sprite/player/Rozum;->standRight:Z

    if-eqz v0, :cond_3

    .line 629
    iget-object v0, p0, Lengine/sprite/player/Rozum;->slopeMoveRightAnim:Lengine/sprite/Animation;

    invoke-virtual {v0, v1}, Lengine/sprite/Animation;->getFrame(I)I

    move-result v0

    iput v0, p0, Lengine/sprite/player/Rozum;->idAnim:I

    .line 642
    :cond_1
    :goto_1
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    sput-object v0, Lengine/map/TiledMap;->touchAction:Ljava/lang/Integer;

    .line 643
    return-void

    .line 624
    :cond_2
    const/4 v0, 0x1

    goto :goto_0

    .line 631
    :cond_3
    iget-object v0, p0, Lengine/sprite/player/Rozum;->slopeMoveLeftAnim:Lengine/sprite/Animation;

    invoke-virtual {v0, v1}, Lengine/sprite/Animation;->getFrame(I)I

    move-result v0

    iput v0, p0, Lengine/sprite/player/Rozum;->idAnim:I

    goto :goto_1

    .line 635
    :cond_4
    iget-boolean v0, p0, Lengine/sprite/player/Rozum;->standRight:Z

    if-eqz v0, :cond_5

    .line 636
    iget-object v0, p0, Lengine/sprite/player/Rozum;->right:Lengine/sprite/Animation;

    invoke-virtual {v0, v1}, Lengine/sprite/Animation;->getFrame(I)I

    move-result v0

    iput v0, p0, Lengine/sprite/player/Rozum;->idAnim:I

    goto :goto_1

    .line 638
    :cond_5
    iget-object v0, p0, Lengine/sprite/player/Rozum;->left:Lengine/sprite/Animation;

    invoke-virtual {v0, v1}, Lengine/sprite/Animation;->getFrame(I)I

    move-result v0

    iput v0, p0, Lengine/sprite/player/Rozum;->idAnim:I

    goto :goto_1
.end method

.method protected actionLeft(I)V
    .locals 2
    .param p1, "elapsedTime"    # I

    .prologue
    const/4 v1, 0x0

    .line 289
    const/4 v0, 0x1

    iput-boolean v0, p0, Lengine/sprite/player/Rozum;->standLeft:Z

    .line 290
    iput-boolean v1, p0, Lengine/sprite/player/Rozum;->standRight:Z

    .line 291
    iget-boolean v0, p0, Lengine/sprite/player/Rozum;->skillLader:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lengine/sprite/player/Rozum;->colisionOnFloor:Z

    if-nez v0, :cond_0

    .line 292
    iget-object v0, p0, Lengine/sprite/player/Rozum;->laderAnim:Lengine/sprite/Animation;

    invoke-virtual {v0, p1, v1}, Lengine/sprite/Animation;->getNextId(IZ)I

    move-result v0

    iput v0, p0, Lengine/sprite/player/Rozum;->idAnim:I

    .line 293
    iget-object v0, p0, Lengine/sprite/player/Rozum;->LADER_MOVE_SPEED:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, p0, Lengine/sprite/player/Rozum;->move_speed:I

    .line 311
    :goto_0
    return-void

    .line 294
    :cond_0
    iget-boolean v0, p0, Lengine/sprite/player/Rozum;->slope:Z

    if-eqz v0, :cond_1

    .line 295
    iget-object v0, p0, Lengine/sprite/player/Rozum;->slopeMoveLeftAnim:Lengine/sprite/Animation;

    invoke-virtual {v0, p1, v1}, Lengine/sprite/Animation;->getNextId(IZ)I

    move-result v0

    iput v0, p0, Lengine/sprite/player/Rozum;->idAnim:I

    goto :goto_0

    .line 296
    :cond_1
    iget-boolean v0, p0, Lengine/sprite/player/Rozum;->plywa:Z

    if-nez v0, :cond_2

    iget-boolean v0, p0, Lengine/sprite/player/Rozum;->plywag:Z

    if-eqz v0, :cond_3

    .line 297
    :cond_2
    iget-object v0, p0, Lengine/sprite/player/Rozum;->plywaLeftAnim:Lengine/sprite/Animation;

    invoke-virtual {v0, p1, v1}, Lengine/sprite/Animation;->getNextId(IZ)I

    move-result v0

    iput v0, p0, Lengine/sprite/player/Rozum;->idAnim:I

    .line 298
    const/high16 v0, 0x41200000    # 10.0f

    iget v1, p0, Lengine/sprite/player/Rozum;->height:F

    invoke-virtual {p0, v0, v1}, Lengine/sprite/player/Rozum;->setColisionWH(FF)V

    goto :goto_0

    .line 299
    :cond_3
    iget-boolean v0, p0, Lengine/sprite/player/Rozum;->nurkowanie:Z

    if-eqz v0, :cond_4

    .line 300
    iget-object v0, p0, Lengine/sprite/player/Rozum;->nurkujeLeftAnim:Lengine/sprite/Animation;

    invoke-virtual {v0, p1, v1}, Lengine/sprite/Animation;->getNextId(IZ)I

    move-result v0

    iput v0, p0, Lengine/sprite/player/Rozum;->idAnim:I

    goto :goto_0

    .line 301
    :cond_4
    iget-boolean v0, p0, Lengine/sprite/player/Rozum;->pushBox:Z

    if-eqz v0, :cond_5

    .line 302
    iget-object v0, p0, Lengine/sprite/player/Rozum;->pushLeftAnim:Lengine/sprite/Animation;

    invoke-virtual {v0, p1, v1}, Lengine/sprite/Animation;->getNextId(IZ)I

    move-result v0

    iput v0, p0, Lengine/sprite/player/Rozum;->idAnim:I

    goto :goto_0

    .line 303
    :cond_5
    iget-boolean v0, p0, Lengine/sprite/player/Rozum;->catcher:Z

    if-eqz v0, :cond_6

    .line 304
    iget-object v0, p0, Lengine/sprite/player/Rozum;->upBoxLeftAnim:Lengine/sprite/Animation;

    invoke-virtual {v0, p1, v1}, Lengine/sprite/Animation;->getNextId(IZ)I

    move-result v0

    iput v0, p0, Lengine/sprite/player/Rozum;->idAnim:I

    goto :goto_0

    .line 305
    :cond_6
    iget-boolean v0, p0, Lengine/sprite/player/Rozum;->skillJump:Z

    if-eqz v0, :cond_7

    .line 306
    iget-object v0, p0, Lengine/sprite/player/Rozum;->skokLeftAnim:Lengine/sprite/Animation;

    invoke-virtual {v0, p1, v1}, Lengine/sprite/Animation;->getNextId(IZ)I

    move-result v0

    iput v0, p0, Lengine/sprite/player/Rozum;->idAnim:I

    goto :goto_0

    .line 308
    :cond_7
    iget-object v0, p0, Lengine/sprite/player/Rozum;->MOVE_SPEED:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, p0, Lengine/sprite/player/Rozum;->move_speed:I

    .line 309
    iget-object v0, p0, Lengine/sprite/player/Rozum;->left:Lengine/sprite/Animation;

    invoke-virtual {v0, p1, v1}, Lengine/sprite/Animation;->getNextId(IZ)I

    move-result v0

    iput v0, p0, Lengine/sprite/player/Rozum;->idAnim:I

    goto :goto_0
.end method

.method protected actionNone(I)V
    .locals 2
    .param p1, "elapsedTime"    # I

    .prologue
    const/4 v1, 0x0

    .line 492
    iput-boolean v1, p0, Lengine/sprite/player/Rozum;->startJumping:Z

    .line 493
    iget-boolean v0, p0, Lengine/sprite/player/Rozum;->laderNow:Z

    if-nez v0, :cond_12

    .line 494
    iget-boolean v0, p0, Lengine/sprite/player/Rozum;->standLeft:Z

    if-eqz v0, :cond_9

    .line 495
    iget-boolean v0, p0, Lengine/sprite/player/Rozum;->slope:Z

    if-eqz v0, :cond_1

    .line 496
    iget-object v0, p0, Lengine/sprite/player/Rozum;->slopeMoveLeftAnim:Lengine/sprite/Animation;

    invoke-virtual {v0, v1}, Lengine/sprite/Animation;->getFrame(I)I

    move-result v0

    iput v0, p0, Lengine/sprite/player/Rozum;->idAnim:I

    .line 542
    :cond_0
    :goto_0
    return-void

    .line 497
    :cond_1
    iget-boolean v0, p0, Lengine/sprite/player/Rozum;->plywa:Z

    if-nez v0, :cond_2

    iget-boolean v0, p0, Lengine/sprite/player/Rozum;->plywag:Z

    if-eqz v0, :cond_3

    .line 498
    :cond_2
    iget-object v0, p0, Lengine/sprite/player/Rozum;->plywaLeftAnim:Lengine/sprite/Animation;

    invoke-virtual {v0, p1, v1}, Lengine/sprite/Animation;->getNextId(IZ)I

    move-result v0

    iput v0, p0, Lengine/sprite/player/Rozum;->idAnim:I

    goto :goto_0

    .line 499
    :cond_3
    iget-boolean v0, p0, Lengine/sprite/player/Rozum;->nurkowanie:Z

    if-eqz v0, :cond_4

    .line 500
    iget-object v0, p0, Lengine/sprite/player/Rozum;->nurkujeLeftAnim:Lengine/sprite/Animation;

    invoke-virtual {v0, p1, v1}, Lengine/sprite/Animation;->getNextId(IZ)I

    move-result v0

    iput v0, p0, Lengine/sprite/player/Rozum;->idAnim:I

    goto :goto_0

    .line 502
    :cond_4
    iget-boolean v0, p0, Lengine/sprite/player/Rozum;->catcher:Z

    if-eqz v0, :cond_5

    .line 504
    iget-object v0, p0, Lengine/sprite/player/Rozum;->upBoxLeftAnim:Lengine/sprite/Animation;

    invoke-virtual {v0, v1}, Lengine/sprite/Animation;->getFrame(I)I

    move-result v0

    iput v0, p0, Lengine/sprite/player/Rozum;->idAnim:I

    goto :goto_0

    .line 506
    :cond_5
    iget-boolean v0, p0, Lengine/sprite/player/Rozum;->colisionOnFloor:Z

    if-nez v0, :cond_8

    .line 507
    iget-boolean v0, p0, Lengine/sprite/player/Rozum;->skillLader:Z

    if-nez v0, :cond_6

    iget-boolean v0, p0, Lengine/sprite/player/Rozum;->skillLaderDown:Z

    if-eqz v0, :cond_7

    .line 508
    :cond_6
    iget-object v0, p0, Lengine/sprite/player/Rozum;->laderAnim:Lengine/sprite/Animation;

    invoke-virtual {v0, v1}, Lengine/sprite/Animation;->getFrame(I)I

    move-result v0

    iput v0, p0, Lengine/sprite/player/Rozum;->idAnim:I

    goto :goto_0

    .line 510
    :cond_7
    iget-object v0, p0, Lengine/sprite/player/Rozum;->skokLeftAnim:Lengine/sprite/Animation;

    invoke-virtual {v0, p1, v1}, Lengine/sprite/Animation;->getNextId(IZ)I

    move-result v0

    iput v0, p0, Lengine/sprite/player/Rozum;->idAnim:I

    goto :goto_0

    .line 513
    :cond_8
    iput v1, p0, Lengine/sprite/player/Rozum;->idAnim:I

    goto :goto_0

    .line 515
    :cond_9
    iget-boolean v0, p0, Lengine/sprite/player/Rozum;->standRight:Z

    if-eqz v0, :cond_0

    .line 516
    iget-boolean v0, p0, Lengine/sprite/player/Rozum;->slope:Z

    if-eqz v0, :cond_a

    .line 517
    iget-object v0, p0, Lengine/sprite/player/Rozum;->slopeMoveRightAnim:Lengine/sprite/Animation;

    invoke-virtual {v0, v1}, Lengine/sprite/Animation;->getFrame(I)I

    move-result v0

    iput v0, p0, Lengine/sprite/player/Rozum;->idAnim:I

    goto :goto_0

    .line 518
    :cond_a
    iget-boolean v0, p0, Lengine/sprite/player/Rozum;->plywa:Z

    if-nez v0, :cond_b

    iget-boolean v0, p0, Lengine/sprite/player/Rozum;->plywag:Z

    if-eqz v0, :cond_c

    .line 519
    :cond_b
    iget-object v0, p0, Lengine/sprite/player/Rozum;->plywaRightAnim:Lengine/sprite/Animation;

    invoke-virtual {v0, p1, v1}, Lengine/sprite/Animation;->getNextId(IZ)I

    move-result v0

    iput v0, p0, Lengine/sprite/player/Rozum;->idAnim:I

    goto :goto_0

    .line 520
    :cond_c
    iget-boolean v0, p0, Lengine/sprite/player/Rozum;->nurkowanie:Z

    if-eqz v0, :cond_d

    .line 521
    iget-object v0, p0, Lengine/sprite/player/Rozum;->nurkujeRightAnim:Lengine/sprite/Animation;

    invoke-virtual {v0, p1, v1}, Lengine/sprite/Animation;->getNextId(IZ)I

    move-result v0

    iput v0, p0, Lengine/sprite/player/Rozum;->idAnim:I

    goto :goto_0

    .line 522
    :cond_d
    iget-boolean v0, p0, Lengine/sprite/player/Rozum;->catcher:Z

    if-eqz v0, :cond_e

    .line 524
    iget-object v0, p0, Lengine/sprite/player/Rozum;->upBoxRightAnim:Lengine/sprite/Animation;

    invoke-virtual {v0, v1}, Lengine/sprite/Animation;->getFrame(I)I

    move-result v0

    iput v0, p0, Lengine/sprite/player/Rozum;->idAnim:I

    goto/16 :goto_0

    .line 526
    :cond_e
    iget-boolean v0, p0, Lengine/sprite/player/Rozum;->colisionOnFloor:Z

    if-nez v0, :cond_11

    .line 527
    iget-boolean v0, p0, Lengine/sprite/player/Rozum;->skillLader:Z

    if-nez v0, :cond_f

    iget-boolean v0, p0, Lengine/sprite/player/Rozum;->skillLaderDown:Z

    if-eqz v0, :cond_10

    .line 528
    :cond_f
    iget-object v0, p0, Lengine/sprite/player/Rozum;->LADER_MOVE_SPEED:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, p0, Lengine/sprite/player/Rozum;->move_speed:I

    .line 529
    iget-object v0, p0, Lengine/sprite/player/Rozum;->laderAnim:Lengine/sprite/Animation;

    invoke-virtual {v0, v1}, Lengine/sprite/Animation;->getFrame(I)I

    move-result v0

    iput v0, p0, Lengine/sprite/player/Rozum;->idAnim:I

    goto/16 :goto_0

    .line 531
    :cond_10
    iget-object v0, p0, Lengine/sprite/player/Rozum;->skokRightAnim:Lengine/sprite/Animation;

    invoke-virtual {v0, p1, v1}, Lengine/sprite/Animation;->getNextId(IZ)I

    move-result v0

    iput v0, p0, Lengine/sprite/player/Rozum;->idAnim:I

    goto/16 :goto_0

    .line 534
    :cond_11
    const/16 v0, 0xd

    iput v0, p0, Lengine/sprite/player/Rozum;->idAnim:I

    goto/16 :goto_0

    .line 539
    :cond_12
    iget-object v0, p0, Lengine/sprite/player/Rozum;->LADER_MOVE_SPEED:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, p0, Lengine/sprite/player/Rozum;->move_speed:I

    goto/16 :goto_0
.end method

.method protected actionRight(I)V
    .locals 2
    .param p1, "elapsedTime"    # I

    .prologue
    const/4 v1, 0x0

    .line 317
    iput-boolean v1, p0, Lengine/sprite/player/Rozum;->standLeft:Z

    .line 318
    const/4 v0, 0x1

    iput-boolean v0, p0, Lengine/sprite/player/Rozum;->standRight:Z

    .line 319
    iget-boolean v0, p0, Lengine/sprite/player/Rozum;->skillLader:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lengine/sprite/player/Rozum;->colisionOnFloor:Z

    if-nez v0, :cond_0

    .line 320
    iget-object v0, p0, Lengine/sprite/player/Rozum;->laderAnim:Lengine/sprite/Animation;

    invoke-virtual {v0, p1, v1}, Lengine/sprite/Animation;->getNextId(IZ)I

    move-result v0

    iput v0, p0, Lengine/sprite/player/Rozum;->idAnim:I

    .line 321
    iget-object v0, p0, Lengine/sprite/player/Rozum;->LADER_MOVE_SPEED:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, p0, Lengine/sprite/player/Rozum;->move_speed:I

    .line 339
    :goto_0
    return-void

    .line 322
    :cond_0
    iget-boolean v0, p0, Lengine/sprite/player/Rozum;->slope:Z

    if-eqz v0, :cond_1

    .line 323
    iget-object v0, p0, Lengine/sprite/player/Rozum;->slopeMoveRightAnim:Lengine/sprite/Animation;

    invoke-virtual {v0, p1, v1}, Lengine/sprite/Animation;->getNextId(IZ)I

    move-result v0

    iput v0, p0, Lengine/sprite/player/Rozum;->idAnim:I

    goto :goto_0

    .line 324
    :cond_1
    iget-boolean v0, p0, Lengine/sprite/player/Rozum;->plywa:Z

    if-nez v0, :cond_2

    iget-boolean v0, p0, Lengine/sprite/player/Rozum;->plywag:Z

    if-eqz v0, :cond_3

    .line 325
    :cond_2
    iget-object v0, p0, Lengine/sprite/player/Rozum;->plywaRightAnim:Lengine/sprite/Animation;

    invoke-virtual {v0, p1, v1}, Lengine/sprite/Animation;->getNextId(IZ)I

    move-result v0

    iput v0, p0, Lengine/sprite/player/Rozum;->idAnim:I

    goto :goto_0

    .line 326
    :cond_3
    iget-boolean v0, p0, Lengine/sprite/player/Rozum;->nurkowanie:Z

    if-eqz v0, :cond_4

    .line 327
    iget-object v0, p0, Lengine/sprite/player/Rozum;->nurkujeRightAnim:Lengine/sprite/Animation;

    invoke-virtual {v0, p1, v1}, Lengine/sprite/Animation;->getNextId(IZ)I

    move-result v0

    iput v0, p0, Lengine/sprite/player/Rozum;->idAnim:I

    goto :goto_0

    .line 328
    :cond_4
    iget-boolean v0, p0, Lengine/sprite/player/Rozum;->pushBox:Z

    if-eqz v0, :cond_5

    .line 329
    iget-object v0, p0, Lengine/sprite/player/Rozum;->pushRightAnim:Lengine/sprite/Animation;

    invoke-virtual {v0, p1, v1}, Lengine/sprite/Animation;->getNextId(IZ)I

    move-result v0

    iput v0, p0, Lengine/sprite/player/Rozum;->idAnim:I

    goto :goto_0

    .line 330
    :cond_5
    iget-boolean v0, p0, Lengine/sprite/player/Rozum;->catcher:Z

    if-eqz v0, :cond_6

    .line 331
    iget-object v0, p0, Lengine/sprite/player/Rozum;->upBoxRightAnim:Lengine/sprite/Animation;

    invoke-virtual {v0, p1, v1}, Lengine/sprite/Animation;->getNextId(IZ)I

    move-result v0

    iput v0, p0, Lengine/sprite/player/Rozum;->idAnim:I

    goto :goto_0

    .line 332
    :cond_6
    iget-boolean v0, p0, Lengine/sprite/player/Rozum;->skillJump:Z

    if-eqz v0, :cond_7

    .line 333
    iget-object v0, p0, Lengine/sprite/player/Rozum;->skokRightAnim:Lengine/sprite/Animation;

    invoke-virtual {v0, p1, v1}, Lengine/sprite/Animation;->getNextId(IZ)I

    move-result v0

    iput v0, p0, Lengine/sprite/player/Rozum;->idAnim:I

    goto :goto_0

    .line 335
    :cond_7
    iget-object v0, p0, Lengine/sprite/player/Rozum;->MOVE_SPEED:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, p0, Lengine/sprite/player/Rozum;->move_speed:I

    .line 336
    iget-object v0, p0, Lengine/sprite/player/Rozum;->right:Lengine/sprite/Animation;

    invoke-virtual {v0, p1, v1}, Lengine/sprite/Animation;->getNextId(IZ)I

    move-result v0

    iput v0, p0, Lengine/sprite/player/Rozum;->idAnim:I

    goto :goto_0
.end method

.method protected actionStartColsionOnSprite(I)V
    .locals 6
    .param p1, "elapsedTime"    # I

    .prologue
    const/4 v1, 0x1

    const/4 v0, 0x0

    const/4 v2, 0x0

    .line 959
    int-to-double v4, p1

    iput-wide v4, p0, Lengine/sprite/player/Rozum;->elapsedTime:D

    .line 960
    iput-boolean v2, p0, Lengine/sprite/player/Rozum;->colisionOnPlatform:Z

    .line 961
    iput-object v0, p0, Lengine/sprite/player/Rozum;->press:Lengine/sprite/Sprite;

    .line 962
    iput-object v0, p0, Lengine/sprite/player/Rozum;->drzwi:Lengine/sprite/Sprite;

    .line 963
    iput-object v0, p0, Lengine/sprite/player/Rozum;->klucz:Lengine/sprite/Sprite;

    .line 964
    iput-object v0, p0, Lengine/sprite/player/Rozum;->idSfx:Ljava/lang/Integer;

    .line 965
    iput-object v0, p0, Lengine/sprite/player/Rozum;->box:Lengine/sprite/Sprite;

    .line 967
    iput-object v0, p0, Lengine/sprite/player/Rozum;->bigBoxSprite:Lengine/sprite/Sprite;

    .line 968
    iput-boolean v2, p0, Lengine/sprite/player/Rozum;->pushBox:Z

    .line 969
    iput-boolean v2, p0, Lengine/sprite/player/Rozum;->colisionOnRobot:Z

    .line 970
    iput-boolean v2, p0, Lengine/sprite/player/Rozum;->nojump:Z

    .line 971
    iput-boolean v2, p0, Lengine/sprite/player/Rozum;->amortyzation:Z

    .line 972
    iput-boolean v2, p0, Lengine/sprite/player/Rozum;->jumpPower:Z

    .line 973
    iput-boolean v2, p0, Lengine/sprite/player/Rozum;->skillLader:Z

    .line 974
    iput-boolean v2, p0, Lengine/sprite/player/Rozum;->skillLaderDown:Z

    .line 975
    iput-boolean v2, p0, Lengine/sprite/player/Rozum;->colisionOnFloor:Z

    .line 976
    iput-boolean v2, p0, Lengine/sprite/player/Rozum;->colisionOnCeiling:Z

    .line 977
    iput-boolean v2, p0, Lengine/sprite/player/Rozum;->plywa:Z

    .line 978
    iput-boolean v2, p0, Lengine/sprite/player/Rozum;->plywag:Z

    .line 979
    iput-boolean v2, p0, Lengine/sprite/player/Rozum;->nurkowanie:Z

    .line 980
    iget-boolean v0, p0, Lengine/sprite/player/Rozum;->slope:Z

    iput-boolean v0, p0, Lengine/sprite/player/Rozum;->slopeOld:Z

    .line 981
    iput-boolean v2, p0, Lengine/sprite/player/Rozum;->slope:Z

    .line 982
    iput-boolean v2, p0, Lengine/sprite/player/Rozum;->blockTouch:Z

    .line 983
    iput-boolean v2, p0, Lengine/sprite/player/Rozum;->colisionBogBox:Z

    .line 985
    iget-boolean v0, p0, Lengine/sprite/player/Rozum;->collisionEnd:Z

    if-nez v0, :cond_0

    iput-boolean v2, p0, Lengine/sprite/player/Rozum;->showEndText:Z

    .line 986
    :cond_0
    iput-boolean v2, p0, Lengine/sprite/player/Rozum;->collisionEnd:Z

    .line 989
    iput-boolean v2, p0, Lengine/sprite/player/Rozum;->no_xup:Z

    .line 992
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lengine/sprite/player/Rozum;->jumpMn:F

    .line 994
    sget-object v0, Lengine/game/logic/GameManager;->pad:Lengine/touchpanel/Pad;

    if-eqz v0, :cond_2

    move v0, v1

    :goto_0
    sget v3, Lengine/map/TiledMap;->actualIDID:I

    iget v4, p0, Lengine/sprite/player/Rozum;->idINVector:I

    if-ne v3, v4, :cond_3

    :goto_1
    and-int/2addr v0, v1

    if-eqz v0, :cond_1

    .line 995
    sget-object v0, Lengine/game/logic/GameManager;->pad:Lengine/touchpanel/Pad;

    iput-boolean v2, v0, Lengine/touchpanel/Pad;->enterShow:Z

    .line 997
    :cond_1
    return-void

    :cond_2
    move v0, v2

    .line 994
    goto :goto_0

    :cond_3
    move v1, v2

    goto :goto_1
.end method

.method protected actionUp(I)V
    .locals 4
    .param p1, "elapsedTime"    # I

    .prologue
    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 343
    iget-boolean v0, p0, Lengine/sprite/player/Rozum;->skillLader:Z

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lengine/sprite/player/Rozum;->slope:Z

    if-nez v0, :cond_1

    .line 344
    iput-boolean v3, p0, Lengine/sprite/player/Rozum;->laderNow:Z

    .line 345
    iget-object v0, p0, Lengine/sprite/player/Rozum;->LADER_MOVE_SPEED:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, p0, Lengine/sprite/player/Rozum;->move_speed:I

    .line 347
    iget v0, p0, Lengine/sprite/player/Rozum;->destY:F

    iget-object v1, p0, Lengine/sprite/player/Rozum;->LADER_SPEED:Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    mul-int/2addr v1, p1

    div-int/lit8 v1, v1, 0x64

    int-to-float v1, v1

    sub-float/2addr v0, v1

    iput v0, p0, Lengine/sprite/player/Rozum;->destY:F

    .line 348
    iget-object v0, p0, Lengine/sprite/player/Rozum;->laderAnim:Lengine/sprite/Animation;

    invoke-virtual {v0, p1, v2}, Lengine/sprite/Animation;->getNextId(IZ)I

    move-result v0

    iput v0, p0, Lengine/sprite/player/Rozum;->idAnim:I

    .line 421
    :cond_0
    :goto_0
    return-void

    .line 349
    :cond_1
    iget-boolean v0, p0, Lengine/sprite/player/Rozum;->plywa:Z

    if-nez v0, :cond_2

    iget-boolean v0, p0, Lengine/sprite/player/Rozum;->plywag:Z

    if-nez v0, :cond_2

    iget-boolean v0, p0, Lengine/sprite/player/Rozum;->nurkowanie:Z

    if-eqz v0, :cond_6

    .line 351
    :cond_2
    iget-boolean v0, p0, Lengine/sprite/player/Rozum;->nurkowanie:Z

    if-eqz v0, :cond_4

    .line 352
    iput-boolean v3, p0, Lengine/sprite/player/Rozum;->skillJump:Z

    .line 353
    iget-object v0, p0, Lengine/sprite/player/Rozum;->JUMPW:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iget v1, p0, Lengine/sprite/player/Rozum;->plus:I

    add-int/2addr v0, v1

    int-to-float v0, v0

    iput v0, p0, Lengine/sprite/player/Rozum;->jump:F

    .line 354
    iput-boolean v3, p0, Lengine/sprite/player/Rozum;->startJumping:Z

    .line 356
    iget-boolean v0, p0, Lengine/sprite/player/Rozum;->standLeft:Z

    if-eqz v0, :cond_3

    .line 357
    iget-object v0, p0, Lengine/sprite/player/Rozum;->nurkujeLeftAnim:Lengine/sprite/Animation;

    invoke-virtual {v0, p1, v2}, Lengine/sprite/Animation;->getNextId(IZ)I

    move-result v0

    iput v0, p0, Lengine/sprite/player/Rozum;->idAnim:I

    goto :goto_0

    .line 359
    :cond_3
    iget-object v0, p0, Lengine/sprite/player/Rozum;->nurkujeRightAnim:Lengine/sprite/Animation;

    invoke-virtual {v0, p1, v2}, Lengine/sprite/Animation;->getNextId(IZ)I

    move-result v0

    iput v0, p0, Lengine/sprite/player/Rozum;->idAnim:I

    goto :goto_0

    .line 369
    :cond_4
    iget-boolean v0, p0, Lengine/sprite/player/Rozum;->standLeft:Z

    if-eqz v0, :cond_5

    .line 370
    iget-object v0, p0, Lengine/sprite/player/Rozum;->plywaLeftAnim:Lengine/sprite/Animation;

    invoke-virtual {v0, p1, v2}, Lengine/sprite/Animation;->getNextId(IZ)I

    move-result v0

    iput v0, p0, Lengine/sprite/player/Rozum;->idAnim:I

    goto :goto_0

    .line 372
    :cond_5
    iget-object v0, p0, Lengine/sprite/player/Rozum;->plywaRightAnim:Lengine/sprite/Animation;

    invoke-virtual {v0, p1, v2}, Lengine/sprite/Animation;->getNextId(IZ)I

    move-result v0

    iput v0, p0, Lengine/sprite/player/Rozum;->idAnim:I

    goto :goto_0

    .line 379
    :cond_6
    iget-boolean v0, p0, Lengine/sprite/player/Rozum;->slope:Z

    if-eqz v0, :cond_7

    .line 380
    iput-boolean v3, p0, Lengine/sprite/player/Rozum;->clickedUp:Z

    goto :goto_0

    .line 381
    :cond_7
    iget-boolean v0, p0, Lengine/sprite/player/Rozum;->colisionOnFloor:Z

    if-nez v0, :cond_8

    iget-boolean v0, p0, Lengine/sprite/player/Rozum;->laderNow:Z

    if-eqz v0, :cond_a

    .line 383
    :cond_8
    iget-object v0, p0, Lengine/sprite/player/Rozum;->tiledMap:Lengine/map/TiledMap;

    iget-object v0, v0, Lengine/map/TiledMap;->sfx:Lengine/audio/Sfx;

    const v1, 0x7f040026

    invoke-virtual {v0, v1}, Lengine/audio/Sfx;->playSkok(I)V

    .line 384
    iget-boolean v0, p0, Lengine/sprite/player/Rozum;->skillJump:Z

    if-nez v0, :cond_9

    .line 386
    iget-object v0, p0, Lengine/sprite/player/Rozum;->JUMP:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    int-to-float v0, v0

    iget v1, p0, Lengine/sprite/player/Rozum;->jumpMn:F

    mul-float/2addr v0, v1

    iput v0, p0, Lengine/sprite/player/Rozum;->jump:F

    .line 387
    iput-boolean v3, p0, Lengine/sprite/player/Rozum;->startJumping:Z

    .line 389
    :cond_9
    iput-boolean v3, p0, Lengine/sprite/player/Rozum;->skillJump:Z

    .line 390
    iput-boolean v2, p0, Lengine/sprite/player/Rozum;->laderNow:Z

    goto :goto_0

    .line 394
    :cond_a
    iget-boolean v0, p0, Lengine/sprite/player/Rozum;->colisionOnFloor:Z

    if-nez v0, :cond_0

    .line 395
    iget-boolean v0, p0, Lengine/sprite/player/Rozum;->standLeft:Z

    if-eqz v0, :cond_c

    .line 396
    iget-boolean v0, p0, Lengine/sprite/player/Rozum;->catcher:Z

    if-eqz v0, :cond_b

    .line 397
    iget-object v0, p0, Lengine/sprite/player/Rozum;->upBoxLeftAnim:Lengine/sprite/Animation;

    invoke-virtual {v0, p1, v2}, Lengine/sprite/Animation;->getNextId(IZ)I

    move-result v0

    iput v0, p0, Lengine/sprite/player/Rozum;->idAnim:I

    goto/16 :goto_0

    .line 399
    :cond_b
    iget-object v0, p0, Lengine/sprite/player/Rozum;->skokLeftAnim:Lengine/sprite/Animation;

    invoke-virtual {v0, p1, v2}, Lengine/sprite/Animation;->getNextId(IZ)I

    move-result v0

    iput v0, p0, Lengine/sprite/player/Rozum;->idAnim:I

    goto/16 :goto_0

    .line 407
    :cond_c
    iget-boolean v0, p0, Lengine/sprite/player/Rozum;->catcher:Z

    if-eqz v0, :cond_d

    .line 408
    iget-object v0, p0, Lengine/sprite/player/Rozum;->upBoxRightAnim:Lengine/sprite/Animation;

    invoke-virtual {v0, p1, v2}, Lengine/sprite/Animation;->getNextId(IZ)I

    move-result v0

    iput v0, p0, Lengine/sprite/player/Rozum;->idAnim:I

    goto/16 :goto_0

    .line 410
    :cond_d
    iget-object v0, p0, Lengine/sprite/player/Rozum;->skokRightAnim:Lengine/sprite/Animation;

    invoke-virtual {v0, p1, v2}, Lengine/sprite/Animation;->getNextId(IZ)I

    move-result v0

    iput v0, p0, Lengine/sprite/player/Rozum;->idAnim:I

    goto/16 :goto_0
.end method

.method protected colisionPlus(I)V
    .locals 5
    .param p1, "elapsedTime"    # I

    .prologue
    const/4 v4, 0x0

    const/4 v3, 0x1

    .line 652
    iget v0, p0, Lengine/sprite/player/Rozum;->rozumCDX:I

    int-to-float v0, v0

    iput v0, p0, Lengine/sprite/player/Rozum;->colisionDestX:F

    .line 653
    iget-boolean v0, p0, Lengine/sprite/player/Rozum;->catcher:Z

    if-eqz v0, :cond_1

    .line 655
    iget v0, p0, Lengine/sprite/player/Rozum;->colisionH:F

    const/high16 v1, 0x40400000    # 3.0f

    div-float/2addr v0, v1

    iput v0, p0, Lengine/sprite/player/Rozum;->catchY:F

    .line 656
    iget-object v0, p0, Lengine/sprite/player/Rozum;->catchSprite:Lengine/sprite/Sprite;

    invoke-virtual {p0}, Lengine/sprite/player/Rozum;->getObY()F

    move-result v1

    iget v2, p0, Lengine/sprite/player/Rozum;->catchY:F

    add-float/2addr v1, v2

    invoke-virtual {v0, v1}, Lengine/sprite/Sprite;->setObY(F)V

    .line 657
    iget-boolean v0, p0, Lengine/sprite/player/Rozum;->standLeft:Z

    if-eqz v0, :cond_2

    .line 658
    iget-object v0, p0, Lengine/sprite/player/Rozum;->catchSprite:Lengine/sprite/Sprite;

    check-cast v0, Lengine/sprite/player/BoxSprite;

    invoke-virtual {v0, v3}, Lengine/sprite/player/BoxSprite;->setStandLeft(Z)V

    .line 659
    iget-object v0, p0, Lengine/sprite/player/Rozum;->catchSprite:Lengine/sprite/Sprite;

    check-cast v0, Lengine/sprite/player/BoxSprite;

    invoke-virtual {v0, v4}, Lengine/sprite/player/BoxSprite;->setStandRight(Z)V

    .line 660
    iget-object v0, p0, Lengine/sprite/player/Rozum;->catchSprite:Lengine/sprite/Sprite;

    invoke-virtual {p0}, Lengine/sprite/player/Rozum;->getObX()F

    move-result v1

    iget v2, p0, Lengine/sprite/player/Rozum;->colisionDestX:F

    add-float/2addr v1, v2

    iget-object v2, p0, Lengine/sprite/player/Rozum;->catchSprite:Lengine/sprite/Sprite;

    invoke-virtual {v2}, Lengine/sprite/Sprite;->getHeight()F

    move-result v2

    sub-float/2addr v1, v2

    invoke-virtual {v0, v1}, Lengine/sprite/Sprite;->setObX(F)V

    .line 672
    :cond_0
    :goto_0
    sget v0, Lengine/map/TiledMap;->actualIDID:I

    iget v1, p0, Lengine/sprite/player/Rozum;->idINVector:I

    if-ne v0, v1, :cond_1

    .line 674
    sget-object v0, Lengine/game/logic/GameManager;->pad:Lengine/touchpanel/Pad;

    iput-boolean v3, v0, Lengine/touchpanel/Pad;->enterShow:Z

    .line 697
    :cond_1
    return-void

    .line 664
    :cond_2
    iget-boolean v0, p0, Lengine/sprite/player/Rozum;->standRight:Z

    if-eqz v0, :cond_0

    .line 665
    iget-object v0, p0, Lengine/sprite/player/Rozum;->catchSprite:Lengine/sprite/Sprite;

    check-cast v0, Lengine/sprite/player/BoxSprite;

    invoke-virtual {v0, v4}, Lengine/sprite/player/BoxSprite;->setStandLeft(Z)V

    .line 666
    iget-object v0, p0, Lengine/sprite/player/Rozum;->catchSprite:Lengine/sprite/Sprite;

    check-cast v0, Lengine/sprite/player/BoxSprite;

    invoke-virtual {v0, v3}, Lengine/sprite/player/BoxSprite;->setStandRight(Z)V

    .line 667
    iget-object v0, p0, Lengine/sprite/player/Rozum;->catchSprite:Lengine/sprite/Sprite;

    invoke-virtual {p0}, Lengine/sprite/player/Rozum;->getObX()F

    move-result v1

    iget v2, p0, Lengine/sprite/player/Rozum;->colisionDestX:F

    add-float/2addr v1, v2

    invoke-virtual {v0, v1}, Lengine/sprite/Sprite;->setObX(F)V

    goto :goto_0
.end method

.method public drawMore(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V
    .locals 3
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "paint"    # Landroid/graphics/Paint;

    .prologue
    .line 1426
    iget-boolean v0, p0, Lengine/sprite/player/Rozum;->catcher:Z

    if-eqz v0, :cond_0

    .line 1427
    iget-object v0, p0, Lengine/sprite/player/Rozum;->catchSprite:Lengine/sprite/Sprite;

    if-eqz v0, :cond_0

    .line 1428
    invoke-static {}, Lengine/cache/LoadMapBitmap;->getBitmapsSprite()Ljava/util/ArrayList;

    move-result-object v1

    iget-object v0, p0, Lengine/sprite/player/Rozum;->catchSprite:Lengine/sprite/Sprite;

    check-cast v0, Lengine/sprite/player/BoxSprite;

    invoke-virtual {v0}, Lengine/sprite/player/BoxSprite;->getId()I

    move-result v0

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    iget-object v1, p0, Lengine/sprite/player/Rozum;->catchSprite:Lengine/sprite/Sprite;

    check-cast v1, Lengine/sprite/player/BoxSprite;

    invoke-virtual {v1}, Lengine/sprite/player/BoxSprite;->getX()F

    move-result v2

    iget-object v1, p0, Lengine/sprite/player/Rozum;->catchSprite:Lengine/sprite/Sprite;

    check-cast v1, Lengine/sprite/player/BoxSprite;

    invoke-virtual {v1}, Lengine/sprite/player/BoxSprite;->getY()F

    move-result v1

    invoke-virtual {p1, v0, v2, v1, p2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 1436
    :cond_0
    return-void
.end method

.method protected gravitationalDeath()V
    .locals 6

    .prologue
    .line 1417
    iget v0, p0, Lengine/sprite/player/Rozum;->sumaSpadania:F

    float-to-double v0, v0

    const-wide/high16 v2, 0x401e000000000000L    # 7.5

    sget v4, Lengine/map/TiledMap;->pxHoneBrick:I

    int-to-double v4, v4

    mul-double/2addr v2, v4

    cmpl-double v0, v0, v2

    if-lez v0, :cond_0

    iget-boolean v0, p0, Lengine/sprite/player/Rozum;->amortyzation:Z

    if-nez v0, :cond_0

    .line 1418
    iget-boolean v0, p0, Lengine/sprite/player/Rozum;->nurkowanie:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lengine/sprite/player/Rozum;->jumpPower:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lengine/sprite/player/Rozum;->plywa:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lengine/sprite/player/Rozum;->plywag:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lengine/sprite/player/Rozum;->colisionOnPlatform:Z

    if-nez v0, :cond_0

    .line 1419
    const/4 v0, 0x3

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    invoke-virtual {p0, v0}, Lengine/sprite/player/Rozum;->randomTextSound([I)V

    .line 1420
    const/16 v0, -0x64

    invoke-virtual {p0, v0}, Lengine/sprite/player/Rozum;->changeLife(I)V

    .line 1422
    :cond_0
    return-void

    .line 1419
    :array_0
    .array-data 4
        0x7f04003a
        0x7f04003b
        0x7f04003c
    .end array-data
.end method

.method protected mesageNone(I)V
    .locals 0
    .param p1, "elapsedTime"    # I

    .prologue
    .line 648
    return-void
.end method

.method protected startColision(I)V
    .locals 0
    .param p1, "elapsedTime"    # I

    .prologue
    .line 701
    return-void
.end method
