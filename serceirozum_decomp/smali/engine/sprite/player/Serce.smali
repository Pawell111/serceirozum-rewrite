.class public Lengine/sprite/player/Serce;
.super Lengine/sprite/player/Player;
.source "Serce.java"


# instance fields
.field private count:I

.field fireLeft:Lengine/sprite/Animation;

.field fireRight:Lengine/sprite/Animation;

.field private fired:Z

.field laderAnim:Lengine/sprite/Animation;

.field left:Lengine/sprite/Animation;

.field plywanieLeft:Lengine/sprite/Animation;

.field plywanieRight:Lengine/sprite/Animation;

.field right:Lengine/sprite/Animation;

.field slopeLeftAnim:Lengine/sprite/Animation;

.field slopeMoveLeftAnim:Lengine/sprite/Animation;

.field slopeMoveRightAnim:Lengine/sprite/Animation;

.field slopeRightAnim:Lengine/sprite/Animation;

.field stand:Lengine/sprite/Animation;

.field private textSoundFire:[I

.field private time:I


# direct methods
.method public constructor <init>(Landroid/content/Context;IFFIILengine/map/TiledMap;)V
    .locals 21
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "theid"    # I
    .param p3, "posx"    # F
    .param p4, "posy"    # F
    .param p5, "idInVector"    # I
    .param p6, "idSatic"    # I
    .param p7, "tiledMap"    # Lengine/map/TiledMap;

    .prologue
    .line 48
    invoke-direct/range {p0 .. p7}, Lengine/sprite/player/Player;-><init>(Landroid/content/Context;IFFIILengine/map/TiledMap;)V

    .line 25
    const/16 v18, 0x3

    move/from16 v0, v18

    new-array v0, v0, [I

    move-object/from16 v18, v0

    fill-array-data v18, :array_0

    .line 26
    move-object/from16 v0, v18

    move-object/from16 v1, p0

    iput-object v0, v1, Lengine/sprite/player/Serce;->textSoundFire:[I

    .line 50
    const/high16 v18, 0x41a00000    # 20.0f

    sget v19, Lengine/game/logic/GameManager;->speedFactor:F

    mul-float v18, v18, v19

    move/from16 v0, v18

    float-to-int v0, v0

    move/from16 v18, v0

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    move-object/from16 v1, p0

    iput-object v0, v1, Lengine/sprite/player/Serce;->MOVE_SPEED:Ljava/lang/Integer;

    .line 51
    const/high16 v18, 0x41200000    # 10.0f

    sget v19, Lengine/game/logic/GameManager;->speedFactor:F

    mul-float v18, v18, v19

    move/from16 v0, v18

    float-to-int v0, v0

    move/from16 v18, v0

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    move-object/from16 v1, p0

    iput-object v0, v1, Lengine/sprite/player/Serce;->WALK_SPEED:Ljava/lang/Integer;

    .line 52
    const/high16 v18, 0x42580000    # 54.0f

    sget v19, Lengine/game/logic/GameManager;->speedFactor:F

    mul-float v18, v18, v19

    move/from16 v0, v18

    float-to-int v0, v0

    move/from16 v18, v0

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    move-object/from16 v1, p0

    iput-object v0, v1, Lengine/sprite/player/Serce;->JUMP:Ljava/lang/Integer;

    .line 53
    const/high16 v18, 0x41e00000    # 28.0f

    sget v19, Lengine/game/logic/GameManager;->speedFactor:F

    mul-float v18, v18, v19

    move/from16 v0, v18

    float-to-int v0, v0

    move/from16 v18, v0

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    move-object/from16 v1, p0

    iput-object v0, v1, Lengine/sprite/player/Serce;->JUMPW:Ljava/lang/Integer;

    .line 54
    const/high16 v18, 0x41200000    # 10.0f

    sget v19, Lengine/game/logic/GameManager;->speedFactor:F

    mul-float v18, v18, v19

    move/from16 v0, v18

    float-to-int v0, v0

    move/from16 v18, v0

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    move-object/from16 v1, p0

    iput-object v0, v1, Lengine/sprite/player/Serce;->LADER_SPEED:Ljava/lang/Integer;

    .line 55
    const/high16 v18, 0x40800000    # 4.0f

    sget v19, Lengine/game/logic/GameManager;->speedFactor:F

    mul-float v18, v18, v19

    move/from16 v0, v18

    float-to-int v0, v0

    move/from16 v18, v0

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    move-object/from16 v1, p0

    iput-object v0, v1, Lengine/sprite/player/Serce;->LADER_MOVE_SPEED:Ljava/lang/Integer;

    .line 57
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 58
    .local v5, "tempLeft":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    const/16 v18, 0x0

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v5, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 59
    const/16 v18, 0x1

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v5, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 60
    const/16 v18, 0x2

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v5, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 61
    const/16 v18, 0x3

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v5, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 62
    const/16 v18, 0x4

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v5, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 63
    const/16 v18, 0x5

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v5, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 64
    const/16 v18, 0x6

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v5, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 65
    const/16 v18, 0x7

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v5, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 66
    const/16 v18, 0x8

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v5, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 67
    const/16 v18, 0x9

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v5, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 68
    new-instance v18, Lengine/sprite/Animation;

    const/16 v19, 0x28

    move-object/from16 v0, v18

    move/from16 v1, v19

    invoke-direct {v0, v5, v1}, Lengine/sprite/Animation;-><init>(Ljava/util/ArrayList;I)V

    move-object/from16 v0, v18

    move-object/from16 v1, p0

    iput-object v0, v1, Lengine/sprite/player/Serce;->left:Lengine/sprite/Animation;

    .line 70
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 71
    .local v8, "tempRight":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    const/16 v18, 0xa

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v8, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 72
    const/16 v18, 0xb

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v8, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 73
    const/16 v18, 0xc

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v8, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 74
    const/16 v18, 0xd

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v8, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 75
    const/16 v18, 0xe

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v8, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 76
    const/16 v18, 0xf

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v8, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 77
    const/16 v18, 0x10

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v8, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 78
    const/16 v18, 0x11

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v8, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 79
    const/16 v18, 0x12

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v8, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 80
    const/16 v18, 0x13

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v8, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 81
    new-instance v18, Lengine/sprite/Animation;

    const/16 v19, 0x28

    move-object/from16 v0, v18

    move/from16 v1, v19

    invoke-direct {v0, v8, v1}, Lengine/sprite/Animation;-><init>(Ljava/util/ArrayList;I)V

    move-object/from16 v0, v18

    move-object/from16 v1, p0

    iput-object v0, v1, Lengine/sprite/player/Serce;->right:Lengine/sprite/Animation;

    .line 83
    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    .line 84
    .local v11, "tempSlope":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    const/16 v18, 0x91

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v11, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 85
    const/16 v18, 0x92

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v11, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 86
    const/16 v18, 0x93

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v11, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 87
    new-instance v18, Lengine/sprite/Animation;

    const/16 v19, 0xa0

    move-object/from16 v0, v18

    move/from16 v1, v19

    invoke-direct {v0, v11, v1}, Lengine/sprite/Animation;-><init>(Ljava/util/ArrayList;I)V

    move-object/from16 v0, v18

    move-object/from16 v1, p0

    iput-object v0, v1, Lengine/sprite/player/Serce;->slopeRightAnim:Lengine/sprite/Animation;

    .line 89
    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    .line 90
    .local v12, "tempSlopeL":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    const/16 v18, 0x8e

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v12, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 91
    const/16 v18, 0x8f

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v12, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 92
    const/16 v18, 0x90

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v12, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 93
    new-instance v18, Lengine/sprite/Animation;

    const/16 v19, 0xa0

    move-object/from16 v0, v18

    move/from16 v1, v19

    invoke-direct {v0, v12, v1}, Lengine/sprite/Animation;-><init>(Ljava/util/ArrayList;I)V

    move-object/from16 v0, v18

    move-object/from16 v1, p0

    iput-object v0, v1, Lengine/sprite/player/Serce;->slopeLeftAnim:Lengine/sprite/Animation;

    .line 95
    new-instance v14, Ljava/util/ArrayList;

    invoke-direct {v14}, Ljava/util/ArrayList;-><init>()V

    .line 96
    .local v14, "tempSlopeRmove":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    const/16 v18, 0x38

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v14, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 97
    const/16 v18, 0x39

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v14, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 98
    const/16 v18, 0x3a

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v14, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 99
    const/16 v18, 0x3b

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v14, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 100
    const/16 v18, 0x3c

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v14, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 101
    const/16 v18, 0x3d

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v14, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 102
    const/16 v18, 0x3e

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v14, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 103
    const/16 v18, 0x3f

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v14, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 104
    const/16 v18, 0x40

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v14, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 105
    const/16 v18, 0x41

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v14, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 106
    const/16 v18, 0x42

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v14, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 107
    const/16 v18, 0x43

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v14, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 108
    new-instance v18, Lengine/sprite/Animation;

    const/16 v19, 0x50

    move-object/from16 v0, v18

    move/from16 v1, v19

    invoke-direct {v0, v14, v1}, Lengine/sprite/Animation;-><init>(Ljava/util/ArrayList;I)V

    move-object/from16 v0, v18

    move-object/from16 v1, p0

    iput-object v0, v1, Lengine/sprite/player/Serce;->slopeMoveRightAnim:Lengine/sprite/Animation;

    .line 110
    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13}, Ljava/util/ArrayList;-><init>()V

    .line 111
    .local v13, "tempSlopeLmove":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    const/16 v18, 0x2c

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v13, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 112
    const/16 v18, 0x2d

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v13, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 113
    const/16 v18, 0x2e

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v13, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 114
    const/16 v18, 0x2f

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v13, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 115
    const/16 v18, 0x30

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v13, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 116
    const/16 v18, 0x31

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v13, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 117
    const/16 v18, 0x32

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v13, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 118
    const/16 v18, 0x33

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v13, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 119
    const/16 v18, 0x34

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v13, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 120
    const/16 v18, 0x35

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v13, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 121
    const/16 v18, 0x36

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v13, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 122
    const/16 v18, 0x37

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v13, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 123
    new-instance v18, Lengine/sprite/Animation;

    const/16 v19, 0x50

    move-object/from16 v0, v18

    move/from16 v1, v19

    invoke-direct {v0, v13, v1}, Lengine/sprite/Animation;-><init>(Ljava/util/ArrayList;I)V

    move-object/from16 v0, v18

    move-object/from16 v1, p0

    iput-object v0, v1, Lengine/sprite/player/Serce;->slopeMoveLeftAnim:Lengine/sprite/Animation;

    .line 125
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 126
    .local v4, "tempLader":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    const/16 v18, 0x44

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 127
    const/16 v18, 0x45

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 128
    const/16 v18, 0x46

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 129
    const/16 v18, 0x47

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 130
    const/16 v18, 0x48

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 131
    const/16 v18, 0x49

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 132
    const/16 v18, 0x4a

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 133
    const/16 v18, 0x4b

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 134
    const/16 v18, 0x4c

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 135
    const/16 v18, 0x4d

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 136
    new-instance v18, Lengine/sprite/Animation;

    const/16 v19, 0x50

    move-object/from16 v0, v18

    move/from16 v1, v19

    invoke-direct {v0, v4, v1}, Lengine/sprite/Animation;-><init>(Ljava/util/ArrayList;I)V

    move-object/from16 v0, v18

    move-object/from16 v1, p0

    iput-object v0, v1, Lengine/sprite/player/Serce;->laderAnim:Lengine/sprite/Animation;

    .line 138
    new-instance v16, Ljava/util/ArrayList;

    invoke-direct/range {v16 .. v16}, Ljava/util/ArrayList;-><init>()V

    .line 139
    .local v16, "tempfireleft":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    const/16 v18, 0x4e

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v16

    move-object/from16 v1, v18

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 140
    const/16 v18, 0x4f

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v16

    move-object/from16 v1, v18

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 141
    const/16 v18, 0x50

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v16

    move-object/from16 v1, v18

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 142
    const/16 v18, 0x51

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v16

    move-object/from16 v1, v18

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 143
    const/16 v18, 0x52

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v16

    move-object/from16 v1, v18

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 144
    const/16 v18, 0x53

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v16

    move-object/from16 v1, v18

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 145
    const/16 v18, 0x54

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v16

    move-object/from16 v1, v18

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 146
    const/16 v18, 0x55

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v16

    move-object/from16 v1, v18

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 147
    const/16 v18, 0x56

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v16

    move-object/from16 v1, v18

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 148
    const/16 v18, 0x57

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v16

    move-object/from16 v1, v18

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 149
    const/16 v18, 0x58

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v16

    move-object/from16 v1, v18

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 150
    const/16 v18, 0x59

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v16

    move-object/from16 v1, v18

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 151
    const/16 v18, 0x5a

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v16

    move-object/from16 v1, v18

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 152
    const/16 v18, 0x5b

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v16

    move-object/from16 v1, v18

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 153
    const/16 v18, 0x82

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v16

    move-object/from16 v1, v18

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 154
    const/16 v18, 0x83

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v16

    move-object/from16 v1, v18

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 155
    const/16 v18, 0x84

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v16

    move-object/from16 v1, v18

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 156
    const/16 v18, 0x85

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v16

    move-object/from16 v1, v18

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 157
    const/16 v18, 0x86

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v16

    move-object/from16 v1, v18

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 158
    const/16 v18, 0x87

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v16

    move-object/from16 v1, v18

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 159
    new-instance v18, Lengine/sprite/Animation;

    const/16 v19, 0x28

    move-object/from16 v0, v18

    move-object/from16 v1, v16

    move/from16 v2, v19

    invoke-direct {v0, v1, v2}, Lengine/sprite/Animation;-><init>(Ljava/util/ArrayList;I)V

    move-object/from16 v0, v18

    move-object/from16 v1, p0

    iput-object v0, v1, Lengine/sprite/player/Serce;->fireLeft:Lengine/sprite/Animation;

    .line 161
    new-instance v17, Ljava/util/ArrayList;

    invoke-direct/range {v17 .. v17}, Ljava/util/ArrayList;-><init>()V

    .line 162
    .local v17, "tempfireright":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    const/16 v18, 0x5c

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    invoke-virtual/range {v17 .. v18}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 163
    const/16 v18, 0x5d

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    invoke-virtual/range {v17 .. v18}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 164
    const/16 v18, 0x5e

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    invoke-virtual/range {v17 .. v18}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 165
    const/16 v18, 0x5f

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    invoke-virtual/range {v17 .. v18}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 166
    const/16 v18, 0x60

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    invoke-virtual/range {v17 .. v18}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 167
    const/16 v18, 0x61

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    invoke-virtual/range {v17 .. v18}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 168
    const/16 v18, 0x62

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    invoke-virtual/range {v17 .. v18}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 169
    const/16 v18, 0x63

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    invoke-virtual/range {v17 .. v18}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 170
    const/16 v18, 0x64

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    invoke-virtual/range {v17 .. v18}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 171
    const/16 v18, 0x65

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    invoke-virtual/range {v17 .. v18}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 172
    const/16 v18, 0x66

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    invoke-virtual/range {v17 .. v18}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 173
    const/16 v18, 0x67

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    invoke-virtual/range {v17 .. v18}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 174
    const/16 v18, 0x68

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    invoke-virtual/range {v17 .. v18}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 175
    const/16 v18, 0x69

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    invoke-virtual/range {v17 .. v18}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 176
    const/16 v18, 0x88

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    invoke-virtual/range {v17 .. v18}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 177
    const/16 v18, 0x89

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    invoke-virtual/range {v17 .. v18}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 178
    const/16 v18, 0x8a

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    invoke-virtual/range {v17 .. v18}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 179
    const/16 v18, 0x8b

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    invoke-virtual/range {v17 .. v18}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 180
    const/16 v18, 0x8c

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    invoke-virtual/range {v17 .. v18}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 181
    const/16 v18, 0x8d

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    invoke-virtual/range {v17 .. v18}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 182
    new-instance v18, Lengine/sprite/Animation;

    const/16 v19, 0x28

    move-object/from16 v0, v18

    move-object/from16 v1, v17

    move/from16 v2, v19

    invoke-direct {v0, v1, v2}, Lengine/sprite/Animation;-><init>(Ljava/util/ArrayList;I)V

    move-object/from16 v0, v18

    move-object/from16 v1, p0

    iput-object v0, v1, Lengine/sprite/player/Serce;->fireRight:Lengine/sprite/Animation;

    .line 184
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 186
    .local v6, "tempPlywanieLeft":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    const/16 v18, 0x94

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v6, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 187
    const/16 v18, 0x95

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v6, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 188
    const/16 v18, 0x96

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v6, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 189
    const/16 v18, 0x97

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v6, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 190
    const/16 v18, 0x98

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v6, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 191
    const/16 v18, 0x99

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v6, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 192
    const/16 v18, 0x9a

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v6, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 193
    const/16 v18, 0x9b

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v6, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 194
    const/16 v18, 0x9c

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v6, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 195
    const/16 v18, 0x9d

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v6, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 196
    const/16 v18, 0x9e

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v6, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 197
    const/16 v18, 0x9f

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v6, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 198
    new-instance v18, Lengine/sprite/Animation;

    const/16 v19, 0x50

    move-object/from16 v0, v18

    move/from16 v1, v19

    invoke-direct {v0, v6, v1}, Lengine/sprite/Animation;-><init>(Ljava/util/ArrayList;I)V

    move-object/from16 v0, v18

    move-object/from16 v1, p0

    iput-object v0, v1, Lengine/sprite/player/Serce;->plywanieLeft:Lengine/sprite/Animation;

    .line 200
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 202
    .local v7, "tempPlywanieRight":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    const/16 v18, 0xa0

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v7, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 203
    const/16 v18, 0xa1

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v7, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 204
    const/16 v18, 0xa2

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v7, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 205
    const/16 v18, 0xa3

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v7, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 206
    const/16 v18, 0xa4

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v7, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 207
    const/16 v18, 0xa5

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v7, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 208
    const/16 v18, 0xa6

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v7, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 209
    const/16 v18, 0xa7

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v7, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 210
    const/16 v18, 0xa8

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v7, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 211
    const/16 v18, 0xa9

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v7, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 212
    const/16 v18, 0xaa

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v7, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 213
    const/16 v18, 0xab

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v7, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 214
    new-instance v18, Lengine/sprite/Animation;

    const/16 v19, 0x50

    move-object/from16 v0, v18

    move/from16 v1, v19

    invoke-direct {v0, v7, v1}, Lengine/sprite/Animation;-><init>(Ljava/util/ArrayList;I)V

    move-object/from16 v0, v18

    move-object/from16 v1, p0

    iput-object v0, v1, Lengine/sprite/player/Serce;->plywanieRight:Lengine/sprite/Animation;

    .line 216
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    .line 219
    .local v9, "tempSkokLeft":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    const/16 v18, 0xac

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v9, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 220
    const/16 v18, 0xad

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v9, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 221
    const/16 v18, 0xae

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v9, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 222
    const/16 v18, 0xaf

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v9, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 223
    const/16 v18, 0xb0

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v9, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 224
    const/16 v18, 0xb1

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v9, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 225
    const/16 v18, 0xb2

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v9, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 226
    const/16 v18, 0xb3

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v9, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 227
    const/16 v18, 0xb4

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v9, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 228
    const/16 v18, 0xb5

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v9, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 230
    new-instance v18, Lengine/sprite/Animation;

    const/16 v19, 0x50

    move-object/from16 v0, v18

    move/from16 v1, v19

    invoke-direct {v0, v9, v1}, Lengine/sprite/Animation;-><init>(Ljava/util/ArrayList;I)V

    move-object/from16 v0, v18

    move-object/from16 v1, p0

    iput-object v0, v1, Lengine/sprite/player/Serce;->skokLeftAnim:Lengine/sprite/Animation;

    .line 232
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    .line 235
    .local v10, "tempSkokRight":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    const/16 v18, 0xb6

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v10, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 236
    const/16 v18, 0xb7

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v10, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 237
    const/16 v18, 0xb8

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v10, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 238
    const/16 v18, 0xb9

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v10, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 239
    const/16 v18, 0xba

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v10, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 240
    const/16 v18, 0xbb

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v10, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 241
    const/16 v18, 0xbc

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v10, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 242
    const/16 v18, 0xbd

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v10, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 243
    const/16 v18, 0xbe

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v10, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 244
    const/16 v18, 0xbf

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v10, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 246
    new-instance v18, Lengine/sprite/Animation;

    const/16 v19, 0x50

    move-object/from16 v0, v18

    move/from16 v1, v19

    invoke-direct {v0, v10, v1}, Lengine/sprite/Animation;-><init>(Ljava/util/ArrayList;I)V

    move-object/from16 v0, v18

    move-object/from16 v1, p0

    iput-object v0, v1, Lengine/sprite/player/Serce;->skokRightAnim:Lengine/sprite/Animation;

    .line 248
    new-instance v15, Ljava/util/ArrayList;

    invoke-direct {v15}, Ljava/util/ArrayList;-><init>()V

    .line 249
    .local v15, "tempStand":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    const/16 v18, 0xc0

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v15, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 250
    const/16 v18, 0xc1

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v15, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 251
    const/16 v18, 0xc2

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v15, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 252
    const/16 v18, 0xc3

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v15, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 253
    const/16 v18, 0xc4

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v15, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 254
    const/16 v18, 0xc5

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v15, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 255
    const/16 v18, 0xc6

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v15, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 256
    const/16 v18, 0xc7

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v15, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 257
    const/16 v18, 0xc8

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v15, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 258
    const/16 v18, 0xc9

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v15, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 259
    const/16 v18, 0xca

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v15, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 260
    const/16 v18, 0xcb

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v15, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 261
    const/16 v18, 0xcc

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v15, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 262
    const/16 v18, 0xcd

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v15, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 263
    const/16 v18, 0xce

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v15, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 264
    const/16 v18, 0xcf

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v15, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 265
    const/16 v18, 0xd0

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v15, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 266
    const/16 v18, 0xd1

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v15, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 267
    const/16 v18, 0xd2

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v15, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 268
    const/16 v18, 0xd3

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v15, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 269
    const/16 v18, 0xd4

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v15, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 270
    const/16 v18, 0xd5

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v15, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 271
    const/16 v18, 0xd6

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v15, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 272
    const/16 v18, 0xd7

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v15, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 273
    const/16 v18, 0xd8

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v15, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 274
    const/16 v18, 0xd9

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v15, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 275
    const/16 v18, 0xda

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v15, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 276
    const/16 v18, 0xdb

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v15, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 277
    new-instance v18, Lengine/sprite/Animation;

    const/16 v19, 0x50

    move-object/from16 v0, v18

    move/from16 v1, v19

    invoke-direct {v0, v15, v1}, Lengine/sprite/Animation;-><init>(Ljava/util/ArrayList;I)V

    move-object/from16 v0, v18

    move-object/from16 v1, p0

    iput-object v0, v1, Lengine/sprite/player/Serce;->stand:Lengine/sprite/Animation;

    .line 279
    move-object/from16 v0, p0

    iget-object v0, v0, Lengine/sprite/player/Serce;->MOVE_SPEED:Ljava/lang/Integer;

    move-object/from16 v18, v0

    invoke-virtual/range {v18 .. v18}, Ljava/lang/Integer;->intValue()I

    move-result v18

    move/from16 v0, v18

    move-object/from16 v1, p0

    iput v0, v1, Lengine/sprite/player/Serce;->move_speed:I

    .line 281
    const/16 v18, 0x0

    move-object/from16 v0, p0

    move/from16 v1, v18

    invoke-virtual {v0, v1}, Lengine/sprite/player/Serce;->setWH(I)V

    .line 282
    move-object/from16 v0, p0

    iget v0, v0, Lengine/sprite/player/Serce;->height:F

    move/from16 v18, v0

    const/high16 v19, 0x40e00000    # 7.0f

    div-float v18, v18, v19

    move/from16 v0, v18

    float-to-int v3, v0

    .line 283
    .local v3, "d":I
    const/high16 v18, 0x41200000    # 10.0f

    move-object/from16 v0, p0

    iget v0, v0, Lengine/sprite/player/Serce;->height:F

    move/from16 v19, v0

    mul-int/lit8 v20, v3, 0x2

    move/from16 v0, v20

    int-to-float v0, v0

    move/from16 v20, v0

    sub-float v19, v19, v20

    move-object/from16 v0, p0

    move/from16 v1, v18

    move/from16 v2, v19

    invoke-virtual {v0, v1, v2}, Lengine/sprite/player/Serce;->setColisionWH(FF)V

    .line 284
    move-object/from16 v0, p0

    iget v0, v0, Lengine/sprite/player/Serce;->width:F

    move/from16 v18, v0

    const/high16 v19, 0x40000000    # 2.0f

    div-float v18, v18, v19

    const/high16 v19, 0x40a00000    # 5.0f

    sub-float v18, v18, v19

    move/from16 v0, v18

    move-object/from16 v1, p0

    iput v0, v1, Lengine/sprite/player/Serce;->colisionDestX:F

    .line 285
    const/16 v18, 0x0

    move/from16 v0, v18

    move-object/from16 v1, p0

    iput v0, v1, Lengine/sprite/player/Serce;->colisionDestY:F

    .line 286
    return-void

    .line 25
    nop

    :array_0
    .array-data 4
        0x7f040040
        0x7f040041
        0x7f040042
    .end array-data
.end method


# virtual methods
.method protected actionColisionDown(IIII)V
    .locals 4
    .param p1, "id"    # I
    .param p2, "elapsedTime"    # I
    .param p3, "x"    # I
    .param p4, "y"    # I

    .prologue
    const/4 v3, 0x0

    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 759
    sparse-switch p1, :sswitch_data_0

    .line 862
    :cond_0
    :goto_0
    return-void

    .line 761
    :sswitch_0
    iget-boolean v0, p0, Lengine/sprite/player/Serce;->skillJump:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lengine/sprite/player/Serce;->startJumping:Z

    if-nez v0, :cond_0

    .line 762
    iput-boolean v1, p0, Lengine/sprite/player/Serce;->skillLaderDown:Z

    .line 763
    iput-boolean v1, p0, Lengine/sprite/player/Serce;->skillLader:Z

    goto :goto_0

    .line 769
    :sswitch_1
    iget-boolean v0, p0, Lengine/sprite/player/Serce;->skillJump:Z

    if-nez v0, :cond_0

    .line 770
    iput-boolean v1, p0, Lengine/sprite/player/Serce;->skillLaderDown:Z

    .line 771
    iput-boolean v1, p0, Lengine/sprite/player/Serce;->skillLader:Z

    goto :goto_0

    .line 780
    :sswitch_2
    iget-boolean v0, p0, Lengine/sprite/player/Serce;->startJumping:Z

    if-nez v0, :cond_0

    .line 782
    iput-boolean v2, p0, Lengine/sprite/player/Serce;->skillJump:Z

    .line 783
    iput v2, p0, Lengine/sprite/player/Serce;->dystansJump:I

    .line 784
    iput v3, p0, Lengine/sprite/player/Serce;->jump:F

    .line 785
    iput-boolean v1, p0, Lengine/sprite/player/Serce;->skillLader:Z

    goto :goto_0

    .line 795
    :sswitch_3
    iget-boolean v0, p0, Lengine/sprite/player/Serce;->startJumping:Z

    if-nez v0, :cond_0

    .line 796
    iput-boolean v2, p0, Lengine/sprite/player/Serce;->skillJump:Z

    .line 797
    iput v2, p0, Lengine/sprite/player/Serce;->dystansJump:I

    .line 798
    iput v3, p0, Lengine/sprite/player/Serce;->jump:F

    .line 800
    iput-boolean v1, p0, Lengine/sprite/player/Serce;->skillLader:Z

    goto :goto_0

    .line 811
    :sswitch_4
    const/4 v0, 0x3

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    invoke-virtual {p0, v0}, Lengine/sprite/player/Serce;->randomTextSound([I)V

    .line 813
    const/16 v0, -0x64

    invoke-virtual {p0, v0}, Lengine/sprite/player/Serce;->changeLife(I)V

    goto :goto_0

    .line 816
    :sswitch_5
    iput-boolean v1, p0, Lengine/sprite/player/Serce;->plywa:Z

    .line 817
    iput-boolean v1, p0, Lengine/sprite/player/Serce;->clickedUp:Z

    .line 818
    iget-object v0, p0, Lengine/sprite/player/Serce;->MOVE_SPEED:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    iput v0, p0, Lengine/sprite/player/Serce;->move_speed:I

    .line 820
    iget-boolean v0, p0, Lengine/sprite/player/Serce;->slope:Z

    if-eqz v0, :cond_0

    .line 821
    iput-boolean v2, p0, Lengine/sprite/player/Serce;->slope:Z

    .line 822
    iput-boolean v2, p0, Lengine/sprite/player/Serce;->clickedUp:Z

    .line 823
    iput-boolean v2, p0, Lengine/sprite/player/Serce;->slopeStart:Z

    .line 829
    iget-object v0, p0, Lengine/sprite/player/Serce;->tiledMap:Lengine/map/TiledMap;

    iget-object v0, v0, Lengine/map/TiledMap;->sfx:Lengine/audio/Sfx;

    invoke-virtual {v0}, Lengine/audio/Sfx;->playPlywanie()V

    goto :goto_0

    .line 833
    :sswitch_6
    iput-boolean v1, p0, Lengine/sprite/player/Serce;->plywag:Z

    .line 834
    iput-boolean v2, p0, Lengine/sprite/player/Serce;->slopeStart:Z

    .line 835
    iget-object v0, p0, Lengine/sprite/player/Serce;->MOVE_SPEED:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    iput v0, p0, Lengine/sprite/player/Serce;->move_speed:I

    .line 836
    sget-object v0, Lengine/map/TiledMap;->maskVector:Ljava/util/ArrayList;

    invoke-virtual {v0, p4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lengine/sprite/Tiled;

    invoke-virtual {v0}, Lengine/sprite/Tiled;->getMapColisionY()F

    move-result v0

    .line 837
    invoke-virtual {p0}, Lengine/sprite/player/Serce;->getColisionHeight()F

    move-result v1

    sub-float/2addr v0, v1

    .line 836
    invoke-virtual {p0, v0}, Lengine/sprite/player/Serce;->setObY(F)V

    .line 838
    iget-boolean v0, p0, Lengine/sprite/player/Serce;->slope:Z

    if-eqz v0, :cond_1

    .line 839
    iput-boolean v2, p0, Lengine/sprite/player/Serce;->slope:Z

    .line 840
    iput-boolean v2, p0, Lengine/sprite/player/Serce;->clickedUp:Z

    .line 841
    iput-boolean v2, p0, Lengine/sprite/player/Serce;->slopeStart:Z

    .line 848
    :cond_1
    iget-object v0, p0, Lengine/sprite/player/Serce;->tiledMap:Lengine/map/TiledMap;

    iget-object v0, v0, Lengine/map/TiledMap;->sfx:Lengine/audio/Sfx;

    invoke-virtual {v0}, Lengine/audio/Sfx;->playPlywanie()V

    goto/16 :goto_0

    .line 858
    :sswitch_7
    sget v0, Lengine/map/TiledMap;->actualIdPlayer:I

    if-ne v0, v1, :cond_0

    .line 859
    invoke-virtual {p0, p1, p3, p4}, Lengine/sprite/player/Serce;->collsionOnText(III)V

    goto/16 :goto_0

    .line 759
    :sswitch_data_0
    .sparse-switch
        0x3 -> :sswitch_4
        0x6 -> :sswitch_3
        0xa -> :sswitch_0
        0xb -> :sswitch_2
        0xc -> :sswitch_1
        0x16 -> :sswitch_5
        0x17 -> :sswitch_6
        0xb0 -> :sswitch_7
        0xb1 -> :sswitch_7
        0xb2 -> :sswitch_7
        0xb3 -> :sswitch_7
        0xb4 -> :sswitch_7
        0xb5 -> :sswitch_7
        0xb6 -> :sswitch_7
        0xb7 -> :sswitch_7
    .end sparse-switch

    .line 811
    :array_0
    .array-data 4
        0x7f04003d
        0x7f04003e
        0x7f04003f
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

    const/4 v1, 0x0

    const/4 v2, 0x1

    .line 866
    sparse-switch p1, :sswitch_data_0

    .line 935
    :cond_0
    :goto_0
    return-void

    .line 868
    :sswitch_0
    iget-boolean v0, p0, Lengine/sprite/player/Serce;->laderNowDown:Z

    if-nez v0, :cond_0

    .line 869
    iput v1, p0, Lengine/sprite/player/Serce;->destY:F

    .line 870
    iput v1, p0, Lengine/sprite/player/Serce;->jump:F

    .line 871
    sget-object v0, Lengine/map/TiledMap;->maskVector:Ljava/util/ArrayList;

    invoke-virtual {v0, p4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lengine/sprite/Tiled;

    invoke-virtual {v0}, Lengine/sprite/Tiled;->getMapColisionY()F

    move-result v0

    .line 872
    invoke-virtual {p0}, Lengine/sprite/player/Serce;->getColisionHeight()F

    move-result v1

    sub-float/2addr v0, v1

    .line 871
    invoke-virtual {p0, v0}, Lengine/sprite/player/Serce;->setObY(F)V

    .line 873
    iput-boolean v2, p0, Lengine/sprite/player/Serce;->colisionOnFloor:Z

    .line 874
    iput-boolean v3, p0, Lengine/sprite/player/Serce;->skillLader:Z

    .line 875
    iput-boolean v2, p0, Lengine/sprite/player/Serce;->skillLaderDown:Z

    goto :goto_0

    .line 883
    :sswitch_1
    iput v1, p0, Lengine/sprite/player/Serce;->destY:F

    .line 884
    iput v1, p0, Lengine/sprite/player/Serce;->jump:F

    .line 885
    sget-object v0, Lengine/map/TiledMap;->maskVector:Ljava/util/ArrayList;

    invoke-virtual {v0, p4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lengine/sprite/Tiled;

    invoke-virtual {v0}, Lengine/sprite/Tiled;->getMapColisionY()F

    move-result v0

    .line 886
    invoke-virtual {p0}, Lengine/sprite/player/Serce;->getColisionHeight()F

    move-result v1

    sub-float/2addr v0, v1

    .line 885
    invoke-virtual {p0, v0}, Lengine/sprite/player/Serce;->setObY(F)V

    .line 888
    iput-boolean v2, p0, Lengine/sprite/player/Serce;->colisionOnFloor:Z

    .line 890
    iget-boolean v0, p0, Lengine/sprite/player/Serce;->jumpPower:Z

    if-nez v0, :cond_1

    .line 894
    const v0, -0x3824d100    # -112222.0f

    iput v0, p0, Lengine/sprite/player/Serce;->destYB:F

    .line 896
    :cond_1
    iput-boolean v3, p0, Lengine/sprite/player/Serce;->laderNow:Z

    .line 897
    iput-boolean v3, p0, Lengine/sprite/player/Serce;->laderNowDown:Z

    .line 899
    iget-boolean v0, p0, Lengine/sprite/player/Serce;->slopeStart:Z

    if-eqz v0, :cond_0

    .line 900
    iget-object v0, p0, Lengine/sprite/player/Serce;->WALK_SPEED:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, p0, Lengine/sprite/player/Serce;->move_speed:I

    .line 901
    iput-boolean v2, p0, Lengine/sprite/player/Serce;->slope:Z

    goto :goto_0

    .line 924
    :sswitch_2
    sget v0, Lengine/map/TiledMap;->actualIdPlayer:I

    if-ne v0, v2, :cond_0

    .line 925
    invoke-virtual {p0, p1, p3, p4}, Lengine/sprite/player/Serce;->collsionOnText(III)V

    goto :goto_0

    .line 929
    :sswitch_3
    const/4 v0, 0x3

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    invoke-virtual {p0, v0}, Lengine/sprite/player/Serce;->randomTextSound([I)V

    .line 931
    const/16 v0, -0x64

    invoke-virtual {p0, v0}, Lengine/sprite/player/Serce;->changeLife(I)V

    goto :goto_0

    .line 866
    nop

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
        0xb5 -> :sswitch_2
        0xb6 -> :sswitch_2
        0xb7 -> :sswitch_2
    .end sparse-switch

    .line 929
    :array_0
    .array-data 4
        0x7f04003d
        0x7f04003e
        0x7f04003f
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

    .line 694
    sparse-switch p1, :sswitch_data_0

    .line 754
    :cond_0
    :goto_0
    return-void

    .line 698
    :sswitch_0
    iget-boolean v0, p0, Lengine/sprite/player/Serce;->startJumping:Z

    if-nez v0, :cond_0

    .line 699
    iput-boolean v1, p0, Lengine/sprite/player/Serce;->skillJump:Z

    .line 700
    iput v1, p0, Lengine/sprite/player/Serce;->dystansJump:I

    .line 701
    iput v3, p0, Lengine/sprite/player/Serce;->jump:F

    .line 702
    iput-boolean v2, p0, Lengine/sprite/player/Serce;->skillLader:Z

    goto :goto_0

    .line 711
    :sswitch_1
    iput-boolean v2, p0, Lengine/sprite/player/Serce;->colisionOnCeiling:Z

    .line 712
    iput-boolean v1, p0, Lengine/sprite/player/Serce;->skillJump:Z

    .line 713
    sget-object v0, Lengine/map/TiledMap;->maskVector:Ljava/util/ArrayList;

    invoke-virtual {v0, p4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lengine/sprite/Tiled;

    invoke-virtual {v0}, Lengine/sprite/Tiled;->getObY()I

    move-result v0

    .line 714
    sget v1, Lengine/map/TiledMap;->pxHoneBrick:I

    add-int/2addr v0, v1

    int-to-float v0, v0

    .line 713
    iput v0, p0, Lengine/sprite/player/Serce;->obYJ:F

    .line 715
    iput v3, p0, Lengine/sprite/player/Serce;->jump:F

    goto :goto_0

    .line 722
    :sswitch_2
    iget-boolean v0, p0, Lengine/sprite/player/Serce;->startJumping:Z

    if-nez v0, :cond_0

    .line 723
    iput-boolean v1, p0, Lengine/sprite/player/Serce;->skillJump:Z

    .line 724
    iput v1, p0, Lengine/sprite/player/Serce;->dystansJump:I

    .line 725
    iput v3, p0, Lengine/sprite/player/Serce;->jump:F

    .line 726
    iput-boolean v2, p0, Lengine/sprite/player/Serce;->skillLader:Z

    goto :goto_0

    .line 732
    :sswitch_3
    iget-boolean v0, p0, Lengine/sprite/player/Serce;->skillJump:Z

    if-nez v0, :cond_0

    .line 733
    iput-boolean v2, p0, Lengine/sprite/player/Serce;->skillLader:Z

    goto :goto_0

    .line 738
    :sswitch_4
    const/4 v0, 0x3

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    invoke-virtual {p0, v0}, Lengine/sprite/player/Serce;->randomTextSound([I)V

    .line 740
    const/16 v0, -0x64

    invoke-virtual {p0, v0}, Lengine/sprite/player/Serce;->changeLife(I)V

    goto :goto_0

    .line 750
    :sswitch_5
    sget v0, Lengine/map/TiledMap;->actualIdPlayer:I

    if-ne v0, v2, :cond_0

    .line 751
    invoke-virtual {p0, p1, p3, p4}, Lengine/sprite/player/Serce;->collsionOnText(III)V

    goto :goto_0

    .line 694
    :sswitch_data_0
    .sparse-switch
        0x3 -> :sswitch_4
        0x4 -> :sswitch_1
        0x6 -> :sswitch_0
        0xb -> :sswitch_2
        0xc -> :sswitch_3
        0xb0 -> :sswitch_5
        0xb1 -> :sswitch_5
        0xb2 -> :sswitch_5
        0xb3 -> :sswitch_5
        0xb4 -> :sswitch_5
        0xb5 -> :sswitch_5
        0xb6 -> :sswitch_5
        0xb7 -> :sswitch_5
    .end sparse-switch

    .line 738
    :array_0
    .array-data 4
        0x7f04003d
        0x7f04003e
        0x7f04003f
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

    .line 637
    sparse-switch p1, :sswitch_data_0

    .line 662
    :cond_0
    :goto_0
    return-void

    .line 639
    :sswitch_0
    iget v0, p0, Lengine/sprite/player/Serce;->destX:F

    cmpg-float v0, v0, v1

    if-gez v0, :cond_0

    .line 640
    iput v1, p0, Lengine/sprite/player/Serce;->destX:F

    goto :goto_0

    .line 643
    :sswitch_1
    const/4 v0, 0x3

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    invoke-virtual {p0, v0}, Lengine/sprite/player/Serce;->randomTextSound([I)V

    .line 645
    const/16 v0, -0x64

    invoke-virtual {p0, v0}, Lengine/sprite/player/Serce;->changeLife(I)V

    goto :goto_0

    .line 658
    :sswitch_2
    sget v0, Lengine/map/TiledMap;->actualIdPlayer:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 659
    invoke-virtual {p0, p1, p3, p4}, Lengine/sprite/player/Serce;->collsionOnText(III)V

    goto :goto_0

    .line 637
    :sswitch_data_0
    .sparse-switch
        0x3 -> :sswitch_1
        0x4 -> :sswitch_0
        0xb0 -> :sswitch_2
        0xb1 -> :sswitch_2
        0xb2 -> :sswitch_2
        0xb3 -> :sswitch_2
        0xb4 -> :sswitch_2
        0xb5 -> :sswitch_2
        0xb6 -> :sswitch_2
        0xb7 -> :sswitch_2
    .end sparse-switch

    .line 643
    :array_0
    .array-data 4
        0x7f04003d
        0x7f04003e
        0x7f04003f
    .end array-data
.end method

.method protected actionColisonOnSprite(Lengine/sprite/Sprite;I)V
    .locals 6
    .param p1, "s"    # Lengine/sprite/Sprite;
    .param p2, "result"    # I

    .prologue
    const/4 v1, 0x1

    const v5, 0x7f040015

    const/4 v2, 0x0

    const/4 v4, 0x0

    const/4 v3, 0x3

    .line 990
    invoke-virtual {p1}, Lengine/sprite/Sprite;->getIdInStatic()I

    move-result v0

    sparse-switch v0, :sswitch_data_0

    .line 1280
    :cond_0
    :goto_0
    invoke-virtual {p1}, Lengine/sprite/Sprite;->getIdInStatic()I

    move-result v0

    const/16 v3, 0x85

    if-lt v0, v3, :cond_3

    move v0, v1

    .line 1281
    :goto_1
    invoke-virtual {p1}, Lengine/sprite/Sprite;->getIdInStatic()I

    move-result v3

    const/16 v4, 0x8d

    if-gt v3, v4, :cond_1

    move v2, v1

    :cond_1
    and-int/2addr v0, v2

    if-eqz v0, :cond_4

    move-object v0, p1

    .line 1286
    check-cast v0, Lengine/sprite/bonus/NumberSprite;

    invoke-virtual {v0}, Lengine/sprite/bonus/NumberSprite;->getInMap()Z

    move-result v0

    if-eqz v0, :cond_2

    move-object v0, p1

    .line 1287
    check-cast v0, Lengine/sprite/bonus/NumberSprite;

    invoke-virtual {v0}, Lengine/sprite/bonus/NumberSprite;->wes()V

    .line 1288
    sget-object v2, Lengine/sprite/player/Serce;->tabNumber:[Z

    move-object v0, p1

    check-cast v0, Lengine/sprite/bonus/NumberSprite;

    invoke-virtual {v0}, Lengine/sprite/bonus/NumberSprite;->getIdInStatic()I

    move-result v0

    .line 1289
    add-int/lit16 v0, v0, -0x85

    .line 1288
    aput-boolean v1, v2, v0

    .line 1290
    iget-object v0, p0, Lengine/sprite/player/Serce;->tiledMap:Lengine/map/TiledMap;

    iget-object v0, v0, Lengine/map/TiledMap;->sfx:Lengine/audio/Sfx;

    invoke-virtual {v0}, Lengine/audio/Sfx;->playZbieranie()V

    .line 1291
    invoke-virtual {p1}, Lengine/sprite/Sprite;->getIdInStatic()I

    move-result v0

    sget-object v1, Lengine/cache/LoadMapBitmap;->idZeroMini:Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {p0, v0, v1}, Lengine/sprite/player/Serce;->setStaff(II)V

    .line 1304
    :cond_2
    :goto_2
    return-void

    .line 1009
    :sswitch_0
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 1010
    new-array v3, v3, [I

    fill-array-data v3, :array_0

    .line 1009
    invoke-virtual {p0, p1, p2, v0, v3}, Lengine/sprite/player/Serce;->collisionOnKrataSerce(Lengine/sprite/Sprite;ILjava/lang/Integer;[I)V

    goto :goto_0

    .line 1014
    :sswitch_1
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 1015
    new-array v3, v3, [I

    fill-array-data v3, :array_1

    .line 1014
    invoke-virtual {p0, p1, p2, v0, v3}, Lengine/sprite/player/Serce;->collisionOnKrataSerce(Lengine/sprite/Sprite;ILjava/lang/Integer;[I)V

    goto :goto_0

    .line 1019
    :sswitch_2
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 1020
    new-array v3, v3, [I

    fill-array-data v3, :array_2

    .line 1019
    invoke-virtual {p0, p1, p2, v0, v3}, Lengine/sprite/player/Serce;->collisionOnKrataSerce(Lengine/sprite/Sprite;ILjava/lang/Integer;[I)V

    goto :goto_0

    .line 1024
    :sswitch_3
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 1025
    new-array v3, v3, [I

    fill-array-data v3, :array_3

    .line 1024
    invoke-virtual {p0, p1, p2, v0, v3}, Lengine/sprite/player/Serce;->collisionOnKrataSerce(Lengine/sprite/Sprite;ILjava/lang/Integer;[I)V

    goto :goto_0

    .line 1032
    :sswitch_4
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 1033
    new-array v3, v3, [I

    fill-array-data v3, :array_4

    .line 1032
    invoke-virtual {p0, p1, p2, v0, v3}, Lengine/sprite/player/Serce;->collisionOnKrataSerce(Lengine/sprite/Sprite;ILjava/lang/Integer;[I)V

    goto/16 :goto_0

    .line 1037
    :sswitch_5
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 1038
    new-array v3, v3, [I

    fill-array-data v3, :array_5

    .line 1037
    invoke-virtual {p0, p1, p2, v0, v3}, Lengine/sprite/player/Serce;->collisionOnKrataSerce(Lengine/sprite/Sprite;ILjava/lang/Integer;[I)V

    goto/16 :goto_0

    .line 1042
    :sswitch_6
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 1043
    new-array v3, v3, [I

    fill-array-data v3, :array_6

    .line 1042
    invoke-virtual {p0, p1, p2, v0, v3}, Lengine/sprite/player/Serce;->collisionOnKrataSerce(Lengine/sprite/Sprite;ILjava/lang/Integer;[I)V

    goto/16 :goto_0

    .line 1047
    :sswitch_7
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 1048
    new-array v3, v3, [I

    fill-array-data v3, :array_7

    .line 1047
    invoke-virtual {p0, p1, p2, v0, v3}, Lengine/sprite/player/Serce;->collisionOnKrataSerce(Lengine/sprite/Sprite;ILjava/lang/Integer;[I)V

    goto/16 :goto_0

    .line 1053
    :sswitch_8
    new-array v0, v3, [I

    fill-array-data v0, :array_8

    invoke-virtual {p0, p1, v4, v0}, Lengine/sprite/player/Serce;->collsionOnDzwignia(Lengine/sprite/Sprite;Ljava/lang/Integer;[I)V

    goto/16 :goto_0

    .line 1057
    :sswitch_9
    new-array v0, v3, [I

    fill-array-data v0, :array_9

    invoke-virtual {p0, p1, v4, v0}, Lengine/sprite/player/Serce;->collsionOnDzwignia(Lengine/sprite/Sprite;Ljava/lang/Integer;[I)V

    goto/16 :goto_0

    .line 1064
    :sswitch_a
    const/high16 v0, 0x7f040000

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-array v3, v2, [I

    invoke-virtual {p0, p1, v0, v3}, Lengine/sprite/player/Serce;->collsionOnDzwignia(Lengine/sprite/Sprite;Ljava/lang/Integer;[I)V

    goto/16 :goto_0

    .line 1067
    :sswitch_b
    const/high16 v0, 0x7f040000

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-array v3, v2, [I

    invoke-virtual {p0, p1, v0, v3}, Lengine/sprite/player/Serce;->collsionOnDzwignia(Lengine/sprite/Sprite;Ljava/lang/Integer;[I)V

    goto/16 :goto_0

    .line 1070
    :sswitch_c
    const/high16 v0, 0x7f040000

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-array v3, v2, [I

    invoke-virtual {p0, p1, v0, v3}, Lengine/sprite/player/Serce;->collsionOnDzwignia(Lengine/sprite/Sprite;Ljava/lang/Integer;[I)V

    goto/16 :goto_0

    .line 1073
    :sswitch_d
    const/high16 v0, 0x7f040000

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-array v3, v2, [I

    invoke-virtual {p0, p1, v0, v3}, Lengine/sprite/player/Serce;->collsionOnDzwignia(Lengine/sprite/Sprite;Ljava/lang/Integer;[I)V

    goto/16 :goto_0

    .line 1079
    :sswitch_e
    const v0, 0x7f040018

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-array v3, v2, [I

    invoke-virtual {p0, p1, v0, v3}, Lengine/sprite/player/Serce;->collsionOnDzwignia(Lengine/sprite/Sprite;Ljava/lang/Integer;[I)V

    goto/16 :goto_0

    .line 1082
    :sswitch_f
    const v0, 0x7f040018

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-array v3, v2, [I

    invoke-virtual {p0, p1, v0, v3}, Lengine/sprite/player/Serce;->collsionOnDzwignia(Lengine/sprite/Sprite;Ljava/lang/Integer;[I)V

    goto/16 :goto_0

    .line 1085
    :sswitch_10
    const v0, 0x7f040018

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-array v3, v2, [I

    invoke-virtual {p0, p1, v0, v3}, Lengine/sprite/player/Serce;->collsionOnDzwignia(Lengine/sprite/Sprite;Ljava/lang/Integer;[I)V

    goto/16 :goto_0

    .line 1088
    :sswitch_11
    const v0, 0x7f040018

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-array v3, v2, [I

    invoke-virtual {p0, p1, v0, v3}, Lengine/sprite/player/Serce;->collsionOnDzwignia(Lengine/sprite/Sprite;Ljava/lang/Integer;[I)V

    goto/16 :goto_0

    .line 1094
    :sswitch_12
    invoke-virtual {p1}, Lengine/sprite/Sprite;->getIdInStatic()I

    move-result v0

    const v3, 0x7f040053

    .line 1095
    sget-object v4, Lengine/cache/LoadMapBitmap;->idKeyMiniCzerwony:Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    .line 1094
    invoke-virtual {p0, p1, v0, v3, v4}, Lengine/sprite/player/Serce;->giveKey(Lengine/sprite/Sprite;III)V

    goto/16 :goto_0

    .line 1098
    :sswitch_13
    invoke-virtual {p1}, Lengine/sprite/Sprite;->getIdInStatic()I

    move-result v0

    const v3, 0x7f040053

    .line 1099
    sget-object v4, Lengine/cache/LoadMapBitmap;->idKeyMiniZielony:Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    .line 1098
    invoke-virtual {p0, p1, v0, v3, v4}, Lengine/sprite/player/Serce;->giveKey(Lengine/sprite/Sprite;III)V

    goto/16 :goto_0

    .line 1102
    :sswitch_14
    invoke-virtual {p1}, Lengine/sprite/Sprite;->getIdInStatic()I

    move-result v0

    const v3, 0x7f040053

    .line 1103
    sget-object v4, Lengine/cache/LoadMapBitmap;->idKeyMiniNiebieski:Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    .line 1102
    invoke-virtual {p0, p1, v0, v3, v4}, Lengine/sprite/player/Serce;->giveKey(Lengine/sprite/Sprite;III)V

    goto/16 :goto_0

    .line 1106
    :sswitch_15
    invoke-virtual {p1}, Lengine/sprite/Sprite;->getIdInStatic()I

    move-result v0

    const v3, 0x7f040053

    .line 1107
    sget-object v4, Lengine/cache/LoadMapBitmap;->idKeyMiniZolty:Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    .line 1106
    invoke-virtual {p0, p1, v0, v3, v4}, Lengine/sprite/player/Serce;->giveKey(Lengine/sprite/Sprite;III)V

    goto/16 :goto_0

    .line 1113
    :sswitch_16
    invoke-virtual {p0, p1, p2}, Lengine/sprite/player/Serce;->colisionOnPlatform(Lengine/sprite/Sprite;I)V

    goto/16 :goto_0

    .line 1116
    :sswitch_17
    invoke-virtual {p0, p1, p2}, Lengine/sprite/player/Serce;->colisionOnPlatform(Lengine/sprite/Sprite;I)V

    goto/16 :goto_0

    .line 1119
    :sswitch_18
    invoke-virtual {p0, p1, p2}, Lengine/sprite/player/Serce;->colisionOnPlatform(Lengine/sprite/Sprite;I)V

    goto/16 :goto_0

    .line 1122
    :sswitch_19
    invoke-virtual {p0, p1, p2}, Lengine/sprite/player/Serce;->colisionOnPlatform(Lengine/sprite/Sprite;I)V

    goto/16 :goto_0

    .line 1128
    :sswitch_1a
    invoke-virtual {p0, p1, p2}, Lengine/sprite/player/Serce;->colisionOnCzajnik(Lengine/sprite/Sprite;I)V

    goto/16 :goto_0

    .line 1131
    :sswitch_1b
    invoke-virtual {p0, p1, p2}, Lengine/sprite/player/Serce;->colisionOnCzajnik(Lengine/sprite/Sprite;I)V

    goto/16 :goto_0

    .line 1134
    :sswitch_1c
    invoke-virtual {p0, p1, p2}, Lengine/sprite/player/Serce;->colisionOnCzajnik(Lengine/sprite/Sprite;I)V

    goto/16 :goto_0

    .line 1137
    :sswitch_1d
    invoke-virtual {p0, p1, p2}, Lengine/sprite/player/Serce;->colisionOnCzajnik(Lengine/sprite/Sprite;I)V

    goto/16 :goto_0

    .line 1143
    :sswitch_1e
    invoke-virtual {p0, p1, p2}, Lengine/sprite/player/Serce;->colisionOnCzajnik(Lengine/sprite/Sprite;I)V

    goto/16 :goto_0

    .line 1146
    :sswitch_1f
    invoke-virtual {p0, p1, p2}, Lengine/sprite/player/Serce;->colisionOnCzajnik(Lengine/sprite/Sprite;I)V

    goto/16 :goto_0

    .line 1152
    :sswitch_20
    new-array v0, v3, [I

    fill-array-data v0, :array_a

    invoke-virtual {p0, p1, p2, v0}, Lengine/sprite/player/Serce;->colisionOnRobot(Lengine/sprite/Sprite;I[I)V

    goto/16 :goto_0

    .line 1159
    :sswitch_21
    new-array v0, v3, [I

    fill-array-data v0, :array_b

    invoke-virtual {p0, p1, p2, v0}, Lengine/sprite/player/Serce;->collisionOnSluz(Lengine/sprite/Sprite;I[I)V

    goto/16 :goto_0

    .line 1163
    :sswitch_22
    new-array v0, v3, [I

    fill-array-data v0, :array_c

    invoke-virtual {p0, p1, p2, v0}, Lengine/sprite/player/Serce;->collisionOnJajo(Lengine/sprite/Sprite;I[I)V

    goto/16 :goto_0

    .line 1170
    :sswitch_23
    invoke-virtual {p0, p1, p2}, Lengine/sprite/player/Serce;->collisionOnAmortization(Lengine/sprite/Sprite;I)V

    goto/16 :goto_0

    .line 1176
    :sswitch_24
    iget-object v0, p0, Lengine/sprite/player/Serce;->JUMP:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const v3, 0x7f040045

    invoke-virtual {p0, p1, p2, v0, v3}, Lengine/sprite/player/Serce;->collisionOnPowerJump(Lengine/sprite/Sprite;III)V

    goto/16 :goto_0

    .line 1182
    :sswitch_25
    if-eqz p2, :cond_0

    .line 1183
    new-array v0, v3, [I

    fill-array-data v0, :array_d

    invoke-virtual {p0, v0}, Lengine/sprite/player/Serce;->randomTextSound([I)V

    .line 1185
    const/16 v0, -0x64

    invoke-virtual {p0, v0}, Lengine/sprite/player/Serce;->changeLife(I)V

    goto/16 :goto_0

    .line 1189
    :sswitch_26
    if-eqz p2, :cond_0

    .line 1190
    new-array v0, v3, [I

    fill-array-data v0, :array_e

    invoke-virtual {p0, v0}, Lengine/sprite/player/Serce;->randomTextSound([I)V

    .line 1192
    const/16 v0, -0x64

    invoke-virtual {p0, v0}, Lengine/sprite/player/Serce;->changeLife(I)V

    goto/16 :goto_0

    .line 1199
    :sswitch_27
    const v0, 0x7f040044

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p0, p1, p2, v0}, Lengine/sprite/player/Serce;->collisionOnEndMap(Lengine/sprite/Sprite;ILjava/lang/Integer;)V

    goto/16 :goto_0

    .line 1202
    :sswitch_28
    invoke-virtual {p0, p1, p2, v4}, Lengine/sprite/player/Serce;->collisionOnEndMap(Lengine/sprite/Sprite;ILjava/lang/Integer;)V

    goto/16 :goto_0

    .line 1205
    :sswitch_29
    invoke-virtual {p0, p1, p2, v4}, Lengine/sprite/player/Serce;->collisionOnEndMap(Lengine/sprite/Sprite;ILjava/lang/Integer;)V

    goto/16 :goto_0

    .line 1208
    :sswitch_2a
    invoke-virtual {p0, p1, p2, v4}, Lengine/sprite/player/Serce;->collisionOnEndMap(Lengine/sprite/Sprite;ILjava/lang/Integer;)V

    goto/16 :goto_0

    .line 1211
    :sswitch_2b
    invoke-virtual {p0, p1, p2, v4}, Lengine/sprite/player/Serce;->collisionOnEndMap(Lengine/sprite/Sprite;ILjava/lang/Integer;)V

    goto/16 :goto_0

    .line 1214
    :sswitch_2c
    invoke-virtual {p0, p1, p2, v4}, Lengine/sprite/player/Serce;->collisionOnEndMap(Lengine/sprite/Sprite;ILjava/lang/Integer;)V

    goto/16 :goto_0

    .line 1217
    :sswitch_2d
    invoke-virtual {p0, p1, p2, v4}, Lengine/sprite/player/Serce;->collisionOnEndMap(Lengine/sprite/Sprite;ILjava/lang/Integer;)V

    goto/16 :goto_0

    .line 1220
    :sswitch_2e
    invoke-virtual {p0, p1, p2, v4}, Lengine/sprite/player/Serce;->collisionOnEndMap(Lengine/sprite/Sprite;ILjava/lang/Integer;)V

    goto/16 :goto_0

    .line 1223
    :sswitch_2f
    invoke-virtual {p0, p1, p2, v4}, Lengine/sprite/player/Serce;->collisionOnEndMap(Lengine/sprite/Sprite;ILjava/lang/Integer;)V

    goto/16 :goto_0

    .line 1226
    :sswitch_30
    invoke-virtual {p0, p1, p2, v4}, Lengine/sprite/player/Serce;->collisionOnEndMap(Lengine/sprite/Sprite;ILjava/lang/Integer;)V

    goto/16 :goto_0

    .line 1229
    :sswitch_31
    invoke-virtual {p0, p1, p2, v4}, Lengine/sprite/player/Serce;->collisionOnEndMap(Lengine/sprite/Sprite;ILjava/lang/Integer;)V

    goto/16 :goto_0

    .line 1232
    :sswitch_32
    invoke-virtual {p0, p1, p2, v4}, Lengine/sprite/player/Serce;->collisionOnEndMap(Lengine/sprite/Sprite;ILjava/lang/Integer;)V

    goto/16 :goto_0

    .line 1235
    :sswitch_33
    invoke-virtual {p0, p1, p2, v4}, Lengine/sprite/player/Serce;->collisionOnEndMap(Lengine/sprite/Sprite;ILjava/lang/Integer;)V

    goto/16 :goto_0

    .line 1238
    :sswitch_34
    invoke-virtual {p0, p1, p2, v4}, Lengine/sprite/player/Serce;->collisionOnEndMap(Lengine/sprite/Sprite;ILjava/lang/Integer;)V

    goto/16 :goto_0

    .line 1256
    :sswitch_35
    if-eqz p2, :cond_0

    move-object v0, p1

    check-cast v0, Lengine/sprite/bonus/PlatformSprite;

    invoke-virtual {v0}, Lengine/sprite/bonus/PlatformSprite;->getPressed()Z

    move-result v0

    if-nez v0, :cond_0

    .line 1257
    iget-boolean v0, p0, Lengine/sprite/player/Serce;->startJumping:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lengine/sprite/player/Serce;->colisionOnZaczep2:Z

    if-nez v0, :cond_0

    iget v0, p0, Lengine/sprite/player/Serce;->destYB:F

    const v3, 0x4988fd70    # 1122222.0f

    cmpl-float v0, v0, v3

    if-eqz v0, :cond_0

    .line 1259
    iput-boolean v1, p0, Lengine/sprite/player/Serce;->skillLader:Z

    .line 1260
    iput-boolean v1, p0, Lengine/sprite/player/Serce;->amortyzation:Z

    .line 1261
    const/4 v0, 0x0

    iput v0, p0, Lengine/sprite/player/Serce;->jump:F

    .line 1262
    iput v2, p0, Lengine/sprite/player/Serce;->dystansJump:I

    .line 1263
    invoke-virtual {p1}, Lengine/sprite/Sprite;->getMapColisionY()F

    move-result v0

    invoke-virtual {p0}, Lengine/sprite/player/Serce;->getColisionHeight()F

    move-result v3

    sub-float/2addr v0, v3

    iput v0, p0, Lengine/sprite/player/Serce;->obYJ:F

    goto/16 :goto_0

    .line 1268
    :sswitch_36
    new-array v0, v3, [I

    fill-array-data v0, :array_f

    invoke-virtual {p0, v0}, Lengine/sprite/player/Serce;->randomTextSound([I)V

    .line 1270
    const/16 v0, -0x64

    invoke-virtual {p0, v0}, Lengine/sprite/player/Serce;->changeLife(I)V

    goto/16 :goto_0

    .line 1273
    :sswitch_37
    invoke-virtual {p0, p1, p2}, Lengine/sprite/player/Serce;->onlyCollisionOnBox(Lengine/sprite/Sprite;I)V

    goto/16 :goto_0

    .line 1276
    :sswitch_38
    invoke-virtual {p0, p1, p2}, Lengine/sprite/player/Serce;->onlyCollisionOnBoxSmall(Lengine/sprite/Sprite;I)V

    goto/16 :goto_0

    :cond_3
    move v0, v2

    .line 1280
    goto/16 :goto_1

    .line 1293
    :cond_4
    invoke-virtual {p1}, Lengine/sprite/Sprite;->getIdInStatic()I

    move-result v0

    const/16 v1, 0x8e

    if-lt v0, v1, :cond_2

    .line 1294
    invoke-virtual {p1}, Lengine/sprite/Sprite;->getIdInStatic()I

    move-result v0

    const/16 v1, 0xa9

    if-gt v0, v1, :cond_2

    .line 1296
    invoke-virtual {p1}, Lengine/sprite/Sprite;->getInMap()Z

    move-result v0

    if-eqz v0, :cond_2

    move-object v0, p1

    .line 1297
    check-cast v0, Lengine/sprite/player/ZbieraneSprite;

    invoke-virtual {v0}, Lengine/sprite/player/ZbieraneSprite;->wes()V

    .line 1299
    sget-object v0, Lengine/sprite/player/Serce;->staff:Ljava/util/ArrayList;

    invoke-virtual {p1}, Lengine/sprite/Sprite;->getIdInStatic()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1300
    sget-object v0, Lengine/sprite/player/Serce;->staffid:Ljava/util/ArrayList;

    invoke-virtual {p1}, Lengine/sprite/Sprite;->getId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1301
    iget-object v0, p0, Lengine/sprite/player/Serce;->tiledMap:Lengine/map/TiledMap;

    iget-object v0, v0, Lengine/map/TiledMap;->sfx:Lengine/audio/Sfx;

    invoke-virtual {v0}, Lengine/audio/Sfx;->playZbieranie()V

    goto/16 :goto_2

    .line 990
    nop

    :sswitch_data_0
    .sparse-switch
        0x1a -> :sswitch_23
        0x1b -> :sswitch_24
        0x1e -> :sswitch_e
        0x1f -> :sswitch_f
        0x20 -> :sswitch_10
        0x21 -> :sswitch_11
        0x26 -> :sswitch_a
        0x27 -> :sswitch_b
        0x28 -> :sswitch_c
        0x29 -> :sswitch_d
        0x2e -> :sswitch_28
        0x2f -> :sswitch_27
        0x30 -> :sswitch_2a
        0x31 -> :sswitch_29
        0x32 -> :sswitch_2b
        0x33 -> :sswitch_2c
        0x34 -> :sswitch_2d
        0x35 -> :sswitch_2e
        0x36 -> :sswitch_2f
        0x37 -> :sswitch_30
        0x38 -> :sswitch_31
        0x39 -> :sswitch_32
        0x3a -> :sswitch_33
        0x3b -> :sswitch_34
        0x3c -> :sswitch_37
        0x42 -> :sswitch_38
        0x50 -> :sswitch_36
        0x5e -> :sswitch_1b
        0x5f -> :sswitch_1c
        0x60 -> :sswitch_1a
        0x61 -> :sswitch_1d
        0x62 -> :sswitch_1e
        0x63 -> :sswitch_1f
        0x69 -> :sswitch_17
        0x6a -> :sswitch_18
        0x6b -> :sswitch_16
        0x6c -> :sswitch_19
        0x72 -> :sswitch_1
        0x73 -> :sswitch_0
        0x74 -> :sswitch_2
        0x75 -> :sswitch_3
        0x76 -> :sswitch_5
        0x77 -> :sswitch_4
        0x78 -> :sswitch_7
        0x79 -> :sswitch_6
        0x7a -> :sswitch_12
        0x7b -> :sswitch_13
        0x7c -> :sswitch_14
        0x7d -> :sswitch_15
        0xc2 -> :sswitch_8
        0xc3 -> :sswitch_9
        0xc4 -> :sswitch_20
        0x271b -> :sswitch_22
        0x271c -> :sswitch_21
        0x271d -> :sswitch_25
        0x271e -> :sswitch_26
        0x271f -> :sswitch_35
    .end sparse-switch

    .line 1010
    :array_0
    .array-data 4
        0x7f04000b
        0x7f04000c
        0x7f04000d
    .end array-data

    .line 1015
    :array_1
    .array-data 4
        0x7f04000b
        0x7f04000c
        0x7f04000d
    .end array-data

    .line 1020
    :array_2
    .array-data 4
        0x7f04000b
        0x7f04000c
        0x7f04000d
    .end array-data

    .line 1025
    :array_3
    .array-data 4
        0x7f04000b
        0x7f04000c
        0x7f04000d
    .end array-data

    .line 1033
    :array_4
    .array-data 4
        0x7f04000b
        0x7f04000c
        0x7f04000d
    .end array-data

    .line 1038
    :array_5
    .array-data 4
        0x7f04000b
        0x7f04000c
        0x7f04000d
    .end array-data

    .line 1043
    :array_6
    .array-data 4
        0x7f04000b
        0x7f04000c
        0x7f04000d
    .end array-data

    .line 1048
    :array_7
    .array-data 4
        0x7f04000b
        0x7f04000c
        0x7f04000d
    .end array-data

    .line 1053
    :array_8
    .array-data 4
        0x7f04002b
        0x7f04002c
        0x7f04002d
    .end array-data

    .line 1057
    :array_9
    .array-data 4
        0x7f04002b
        0x7f04002c
        0x7f04002d
    .end array-data

    .line 1152
    :array_a
    .array-data 4
        0x7f04001d
        0x7f04001e
        0x7f04001f
    .end array-data

    .line 1159
    :array_b
    .array-data 4
        0x7f04004f
        0x7f040050
        0x7f040051
    .end array-data

    .line 1163
    :array_c
    .array-data 4
        0x7f040012
        0x7f040013
        0x7f040014
    .end array-data

    .line 1183
    :array_d
    .array-data 4
        0x7f04003d
        0x7f04003e
        0x7f04003f
    .end array-data

    .line 1190
    :array_e
    .array-data 4
        0x7f04003d
        0x7f04003e
        0x7f04003f
    .end array-data

    .line 1268
    :array_f
    .array-data 4
        0x7f04003d
        0x7f04003e
        0x7f04003f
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

    .line 666
    sparse-switch p1, :sswitch_data_0

    .line 690
    :cond_0
    :goto_0
    return-void

    .line 668
    :sswitch_0
    iget v0, p0, Lengine/sprite/player/Serce;->destX:F

    cmpl-float v0, v0, v1

    if-lez v0, :cond_0

    .line 669
    iput v1, p0, Lengine/sprite/player/Serce;->destX:F

    goto :goto_0

    .line 672
    :sswitch_1
    const/4 v0, 0x3

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    invoke-virtual {p0, v0}, Lengine/sprite/player/Serce;->randomTextSound([I)V

    .line 674
    const/16 v0, -0x64

    invoke-virtual {p0, v0}, Lengine/sprite/player/Serce;->changeLife(I)V

    goto :goto_0

    .line 686
    :sswitch_2
    sget v0, Lengine/map/TiledMap;->actualIdPlayer:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 687
    invoke-virtual {p0, p1, p3, p4}, Lengine/sprite/player/Serce;->collsionOnText(III)V

    goto :goto_0

    .line 666
    :sswitch_data_0
    .sparse-switch
        0x3 -> :sswitch_1
        0x4 -> :sswitch_0
        0xb0 -> :sswitch_2
        0xb1 -> :sswitch_2
        0xb2 -> :sswitch_2
        0xb3 -> :sswitch_2
        0xb4 -> :sswitch_2
        0xb5 -> :sswitch_2
        0xb6 -> :sswitch_2
        0xb7 -> :sswitch_2
    .end sparse-switch

    .line 672
    :array_0
    .array-data 4
        0x7f04003d
        0x7f04003e
        0x7f04003f
    .end array-data
.end method

.method protected actionDown(I)V
    .locals 4
    .param p1, "elapsedTime"    # I

    .prologue
    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 412
    iget-boolean v0, p0, Lengine/sprite/player/Serce;->skillLaderDown:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lengine/sprite/player/Serce;->skillLader:Z

    if-eqz v0, :cond_2

    :cond_0
    iget-boolean v0, p0, Lengine/sprite/player/Serce;->slope:Z

    if-nez v0, :cond_2

    .line 413
    iget-object v0, p0, Lengine/sprite/player/Serce;->LADER_MOVE_SPEED:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, p0, Lengine/sprite/player/Serce;->move_speed:I

    .line 414
    iput-boolean v3, p0, Lengine/sprite/player/Serce;->laderNow:Z

    .line 415
    iput-boolean v3, p0, Lengine/sprite/player/Serce;->laderNowDown:Z

    .line 416
    iget v0, p0, Lengine/sprite/player/Serce;->destY:F

    iget-object v1, p0, Lengine/sprite/player/Serce;->LADER_SPEED:Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    mul-int/2addr v1, p1

    div-int/lit8 v1, v1, 0x64

    int-to-float v1, v1

    add-float/2addr v0, v1

    iput v0, p0, Lengine/sprite/player/Serce;->destY:F

    .line 417
    iget-object v0, p0, Lengine/sprite/player/Serce;->laderAnim:Lengine/sprite/Animation;

    invoke-virtual {v0, p1, v2}, Lengine/sprite/Animation;->getNextId(IZ)I

    move-result v0

    iput v0, p0, Lengine/sprite/player/Serce;->idAnim:I

    .line 419
    iput-boolean v3, p0, Lengine/sprite/player/Serce;->clickedUp:Z

    .line 468
    :cond_1
    :goto_0
    return-void

    .line 421
    :cond_2
    iget-boolean v0, p0, Lengine/sprite/player/Serce;->plywa:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lengine/sprite/player/Serce;->plywag:Z

    if-nez v0, :cond_1

    .line 429
    iget-boolean v0, p0, Lengine/sprite/player/Serce;->slope:Z

    if-eqz v0, :cond_4

    .line 430
    iget-boolean v0, p0, Lengine/sprite/player/Serce;->standLeft:Z

    if-eqz v0, :cond_3

    .line 431
    iget-object v0, p0, Lengine/sprite/player/Serce;->slopeMoveLeftAnim:Lengine/sprite/Animation;

    invoke-virtual {v0, v2}, Lengine/sprite/Animation;->getFrame(I)I

    move-result v0

    iput v0, p0, Lengine/sprite/player/Serce;->idAnim:I

    goto :goto_0

    .line 433
    :cond_3
    iget-object v0, p0, Lengine/sprite/player/Serce;->slopeMoveRightAnim:Lengine/sprite/Animation;

    invoke-virtual {v0, v2}, Lengine/sprite/Animation;->getFrame(I)I

    move-result v0

    iput v0, p0, Lengine/sprite/player/Serce;->idAnim:I

    goto :goto_0

    .line 436
    :cond_4
    iget-boolean v0, p0, Lengine/sprite/player/Serce;->colisionOnFloor:Z

    if-nez v0, :cond_6

    .line 437
    iget-boolean v0, p0, Lengine/sprite/player/Serce;->standLeft:Z

    if-eqz v0, :cond_5

    .line 438
    iget-object v0, p0, Lengine/sprite/player/Serce;->MOVE_SPEED:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, p0, Lengine/sprite/player/Serce;->move_speed:I

    .line 439
    iget-object v0, p0, Lengine/sprite/player/Serce;->skokLeftAnim:Lengine/sprite/Animation;

    invoke-virtual {v0, p1, v2}, Lengine/sprite/Animation;->getNextId(IZ)I

    move-result v0

    iput v0, p0, Lengine/sprite/player/Serce;->idAnim:I

    goto :goto_0

    .line 446
    :cond_5
    iget-object v0, p0, Lengine/sprite/player/Serce;->MOVE_SPEED:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, p0, Lengine/sprite/player/Serce;->move_speed:I

    .line 447
    iget-object v0, p0, Lengine/sprite/player/Serce;->skokRightAnim:Lengine/sprite/Animation;

    invoke-virtual {v0, p1, v2}, Lengine/sprite/Animation;->getNextId(IZ)I

    move-result v0

    iput v0, p0, Lengine/sprite/player/Serce;->idAnim:I

    goto :goto_0

    .line 455
    :cond_6
    iget-boolean v0, p0, Lengine/sprite/player/Serce;->colisionOnFloor:Z

    if-nez v0, :cond_7

    iget-boolean v0, p0, Lengine/sprite/player/Serce;->colisionOnPlatform:Z

    if-eqz v0, :cond_1

    .line 456
    :cond_7
    iget-boolean v0, p0, Lengine/sprite/player/Serce;->skillLaderDown:Z

    if-nez v0, :cond_1

    .line 457
    iget-object v0, p0, Lengine/sprite/player/Serce;->WALK_SPEED:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, p0, Lengine/sprite/player/Serce;->move_speed:I

    .line 458
    iput-boolean v3, p0, Lengine/sprite/player/Serce;->slopeStart:Z

    goto :goto_0
.end method

.method protected actionEnter(I)V
    .locals 3
    .param p1, "elapsedTime"    # I

    .prologue
    .line 531
    iget-object v1, p0, Lengine/sprite/player/Serce;->fireLeft:Lengine/sprite/Animation;

    invoke-virtual {v1}, Lengine/sprite/Animation;->reset()V

    .line 532
    iget-object v1, p0, Lengine/sprite/player/Serce;->fireRight:Lengine/sprite/Animation;

    invoke-virtual {v1}, Lengine/sprite/Animation;->reset()V

    .line 536
    iget-object v1, p0, Lengine/sprite/player/Serce;->press:Lengine/sprite/Sprite;

    if-eqz v1, :cond_1

    .line 537
    iget-object v1, p0, Lengine/sprite/player/Serce;->press:Lengine/sprite/Sprite;

    invoke-virtual {v1}, Lengine/sprite/Sprite;->getIdInStatic()I

    move-result v1

    const/16 v2, 0xc2

    if-eq v1, v2, :cond_0

    .line 538
    iget-object v1, p0, Lengine/sprite/player/Serce;->press:Lengine/sprite/Sprite;

    invoke-virtual {v1}, Lengine/sprite/Sprite;->getIdInStatic()I

    move-result v1

    const/16 v2, 0xc3

    if-ne v1, v2, :cond_4

    .line 539
    :cond_0
    iget-object v1, p0, Lengine/sprite/player/Serce;->press:Lengine/sprite/Sprite;

    check-cast v1, Lengine/sprite/enemy/OkoSprite;

    invoke-virtual {v1}, Lengine/sprite/enemy/OkoSprite;->press()V

    .line 559
    :cond_1
    :goto_0
    iget-object v1, p0, Lengine/sprite/player/Serce;->drzwi:Lengine/sprite/Sprite;

    if-eqz v1, :cond_2

    .line 561
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1
    sget-object v1, Lengine/sprite/player/Serce;->arrayKeyStatic:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lt v0, v1, :cond_6

    .line 573
    .end local v0    # "i":I
    :cond_2
    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    sput-object v1, Lengine/map/TiledMap;->touchAction:Ljava/lang/Integer;

    .line 574
    :cond_3
    :goto_2
    return-void

    .line 542
    :cond_4
    iget-object v1, p0, Lengine/sprite/player/Serce;->press:Lengine/sprite/Sprite;

    check-cast v1, Lengine/sprite/bonus/EventSprite;

    iget-boolean v1, v1, Lengine/sprite/bonus/EventSprite;->button:Z

    if-eqz v1, :cond_5

    .line 543
    iget-object v1, p0, Lengine/sprite/player/Serce;->press:Lengine/sprite/Sprite;

    check-cast v1, Lengine/sprite/bonus/EventSprite;

    iget-boolean v1, v1, Lengine/sprite/bonus/EventSprite;->pressed:Z

    if-nez v1, :cond_1

    .line 544
    iget-object v1, p0, Lengine/sprite/player/Serce;->press:Lengine/sprite/Sprite;

    check-cast v1, Lengine/sprite/bonus/EventSprite;

    invoke-virtual {v1}, Lengine/sprite/bonus/EventSprite;->press()V

    .line 545
    iget-object v1, p0, Lengine/sprite/player/Serce;->idSfx:Ljava/lang/Integer;

    if-eqz v1, :cond_1

    .line 546
    iget-object v1, p0, Lengine/sprite/player/Serce;->tiledMap:Lengine/map/TiledMap;

    iget-object v1, v1, Lengine/map/TiledMap;->sfx:Lengine/audio/Sfx;

    iget-object v2, p0, Lengine/sprite/player/Serce;->idSfx:Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-virtual {v1, v2}, Lengine/audio/Sfx;->playEffect(I)V

    goto :goto_0

    .line 549
    :cond_5
    iget-object v1, p0, Lengine/sprite/player/Serce;->press:Lengine/sprite/Sprite;

    check-cast v1, Lengine/sprite/bonus/EventSprite;

    invoke-virtual {v1}, Lengine/sprite/bonus/EventSprite;->press()V

    .line 550
    iget-object v1, p0, Lengine/sprite/player/Serce;->idSfx:Ljava/lang/Integer;

    if-eqz v1, :cond_1

    .line 551
    iget-object v1, p0, Lengine/sprite/player/Serce;->tiledMap:Lengine/map/TiledMap;

    iget-object v1, v1, Lengine/map/TiledMap;->sfx:Lengine/audio/Sfx;

    iget-object v2, p0, Lengine/sprite/player/Serce;->idSfx:Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-virtual {v1, v2}, Lengine/audio/Sfx;->playEffect(I)V

    goto :goto_0

    .line 562
    .restart local v0    # "i":I
    :cond_6
    iget-object v1, p0, Lengine/sprite/player/Serce;->drzwi:Lengine/sprite/Sprite;

    check-cast v1, Lengine/sprite/bonus/DrzwiSprite;

    sget-object v2, Lengine/sprite/player/Serce;->arrayKeyStatic:Ljava/util/ArrayList;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-virtual {v1, v2}, Lengine/sprite/bonus/DrzwiSprite;->press(I)Z

    move-result v1

    if-eqz v1, :cond_7

    .line 563
    sget-object v1, Lengine/sprite/player/Serce;->arrayKeyStatic:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 564
    sget-object v1, Lengine/sprite/player/Serce;->arrayKey:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 565
    sget-object v1, Lengine/sprite/player/Serce;->arrayKeyMini:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 566
    iget-object v1, p0, Lengine/sprite/player/Serce;->idSfx:Ljava/lang/Integer;

    if-eqz v1, :cond_3

    .line 567
    iget-object v1, p0, Lengine/sprite/player/Serce;->tiledMap:Lengine/map/TiledMap;

    iget-object v1, v1, Lengine/map/TiledMap;->sfx:Lengine/audio/Sfx;

    iget-object v2, p0, Lengine/sprite/player/Serce;->idSfx:Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-virtual {v1, v2}, Lengine/audio/Sfx;->playEffect(I)V

    goto :goto_2

    .line 561
    :cond_7
    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_1
.end method

.method protected actionFire(I)V
    .locals 12
    .param p1, "elapsedTime"    # I

    .prologue
    const/16 v6, 0x271a

    const/high16 v9, 0x41000000    # 8.0f

    const/high16 v8, 0x40400000    # 3.0f

    const/4 v11, 0x1

    const/4 v5, 0x0

    .line 578
    iget-boolean v0, p0, Lengine/sprite/player/Serce;->colisionOnFloor:Z

    if-eqz v0, :cond_4

    iget-boolean v0, p0, Lengine/sprite/player/Serce;->slope:Z

    if-nez v0, :cond_4

    iget-boolean v0, p0, Lengine/sprite/player/Serce;->laderNow:Z

    if-nez v0, :cond_4

    .line 579
    iget-boolean v0, p0, Lengine/sprite/player/Serce;->skillJump:Z

    if-nez v0, :cond_4

    .line 581
    iget-boolean v0, p0, Lengine/sprite/player/Serce;->standLeft:Z

    if-eqz v0, :cond_2

    .line 582
    iget-object v0, p0, Lengine/sprite/player/Serce;->fireLeft:Lengine/sprite/Animation;

    invoke-virtual {v0, p1, v5}, Lengine/sprite/Animation;->getNextId(IZ)I

    move-result v0

    iput v0, p0, Lengine/sprite/player/Serce;->idAnim:I

    .line 584
    iget v0, p0, Lengine/sprite/player/Serce;->idAnim:I

    iget-object v1, p0, Lengine/sprite/player/Serce;->fireLeft:Lengine/sprite/Animation;

    .line 585
    iget-object v2, p0, Lengine/sprite/player/Serce;->fireLeft:Lengine/sprite/Animation;

    invoke-virtual {v2}, Lengine/sprite/Animation;->getArraAnim()Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x4

    invoke-virtual {v1, v2}, Lengine/sprite/Animation;->getFrame(I)I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 586
    iput-boolean v5, p0, Lengine/sprite/player/Serce;->fired:Z

    .line 587
    :cond_0
    iget v0, p0, Lengine/sprite/player/Serce;->idAnim:I

    iget-object v1, p0, Lengine/sprite/player/Serce;->fireLeft:Lengine/sprite/Animation;

    .line 588
    iget-object v2, p0, Lengine/sprite/player/Serce;->fireLeft:Lengine/sprite/Animation;

    invoke-virtual {v2}, Lengine/sprite/Animation;->getArraAnim()Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x4

    invoke-virtual {v1, v2}, Lengine/sprite/Animation;->getFrame(I)I

    move-result v1

    .line 587
    if-ne v0, v1, :cond_1

    .line 589
    iget-boolean v0, p0, Lengine/sprite/player/Serce;->fired:Z

    if-nez v0, :cond_1

    .line 590
    iget-object v0, p0, Lengine/sprite/player/Serce;->textSoundFire:[I

    invoke-virtual {p0, v0}, Lengine/sprite/player/Serce;->randomTextSound([I)V

    .line 591
    iget-object v0, p0, Lengine/sprite/player/Serce;->tiledMap:Lengine/map/TiledMap;

    iget-object v0, v0, Lengine/map/TiledMap;->sfx:Lengine/audio/Sfx;

    const v1, 0x7f040043

    invoke-virtual {v0, v1}, Lengine/audio/Sfx;->playEffect(I)V

    .line 592
    sget-object v10, Lengine/map/TiledMap;->spritesVectorErasable:Ljava/util/ArrayList;

    new-instance v0, Lengine/sprite/bonus/FireSprite;

    iget-object v1, p0, Lengine/sprite/player/Serce;->context:Landroid/content/Context;

    .line 593
    sget-object v2, Lengine/cache/LoadMapBitmap;->idStrzalaFire:Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-virtual {p0}, Lengine/sprite/player/Serce;->getObX()F

    move-result v3

    invoke-virtual {p0}, Lengine/sprite/player/Serce;->getObY()F

    move-result v4

    .line 594
    invoke-virtual {p0}, Lengine/sprite/player/Serce;->getHeight()F

    move-result v7

    div-float/2addr v7, v8

    add-float/2addr v4, v7

    invoke-virtual {p0}, Lengine/sprite/player/Serce;->getHeight()F

    move-result v7

    div-float/2addr v7, v9

    add-float/2addr v4, v7

    .line 595
    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    .line 596
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    iget-object v9, p0, Lengine/sprite/player/Serce;->tiledMap:Lengine/map/TiledMap;

    invoke-direct/range {v0 .. v9}, Lengine/sprite/bonus/FireSprite;-><init>(Landroid/content/Context;IFFIILjava/lang/Integer;Ljava/lang/Integer;Lengine/map/TiledMap;)V

    .line 592
    invoke-virtual {v10, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 597
    iput-boolean v11, p0, Lengine/sprite/player/Serce;->fired:Z

    .line 626
    :cond_1
    :goto_0
    return-void

    .line 600
    :cond_2
    iget-boolean v0, p0, Lengine/sprite/player/Serce;->standRight:Z

    if-eqz v0, :cond_1

    .line 601
    iget-object v0, p0, Lengine/sprite/player/Serce;->fireRight:Lengine/sprite/Animation;

    invoke-virtual {v0, p1, v5}, Lengine/sprite/Animation;->getNextId(IZ)I

    move-result v0

    iput v0, p0, Lengine/sprite/player/Serce;->idAnim:I

    .line 602
    iget v0, p0, Lengine/sprite/player/Serce;->idAnim:I

    iget-object v1, p0, Lengine/sprite/player/Serce;->fireLeft:Lengine/sprite/Animation;

    .line 603
    iget-object v2, p0, Lengine/sprite/player/Serce;->fireLeft:Lengine/sprite/Animation;

    invoke-virtual {v2}, Lengine/sprite/Animation;->getArraAnim()Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x4

    invoke-virtual {v1, v2}, Lengine/sprite/Animation;->getFrame(I)I

    move-result v1

    if-ge v0, v1, :cond_3

    .line 604
    iput-boolean v5, p0, Lengine/sprite/player/Serce;->fired:Z

    .line 605
    :cond_3
    iget v0, p0, Lengine/sprite/player/Serce;->idAnim:I

    iget-object v1, p0, Lengine/sprite/player/Serce;->fireRight:Lengine/sprite/Animation;

    .line 606
    iget-object v2, p0, Lengine/sprite/player/Serce;->fireRight:Lengine/sprite/Animation;

    invoke-virtual {v2}, Lengine/sprite/Animation;->getArraAnim()Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x4

    invoke-virtual {v1, v2}, Lengine/sprite/Animation;->getFrame(I)I

    move-result v1

    .line 605
    if-ne v0, v1, :cond_1

    .line 607
    iget-boolean v0, p0, Lengine/sprite/player/Serce;->fired:Z

    if-nez v0, :cond_1

    .line 608
    iget-object v0, p0, Lengine/sprite/player/Serce;->textSoundFire:[I

    invoke-virtual {p0, v0}, Lengine/sprite/player/Serce;->randomTextSound([I)V

    .line 609
    iget-object v0, p0, Lengine/sprite/player/Serce;->tiledMap:Lengine/map/TiledMap;

    iget-object v0, v0, Lengine/map/TiledMap;->sfx:Lengine/audio/Sfx;

    const v1, 0x7f040043

    invoke-virtual {v0, v1}, Lengine/audio/Sfx;->playEffect(I)V

    .line 610
    sget-object v10, Lengine/map/TiledMap;->spritesVectorErasable:Ljava/util/ArrayList;

    new-instance v0, Lengine/sprite/bonus/FireSprite;

    iget-object v1, p0, Lengine/sprite/player/Serce;->context:Landroid/content/Context;

    .line 611
    sget-object v2, Lengine/cache/LoadMapBitmap;->idStrzalaFire:Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-virtual {p0}, Lengine/sprite/player/Serce;->getObX()F

    move-result v3

    invoke-virtual {p0}, Lengine/sprite/player/Serce;->getWidth()F

    move-result v4

    add-float/2addr v3, v4

    .line 612
    invoke-virtual {p0}, Lengine/sprite/player/Serce;->getObY()F

    move-result v4

    invoke-virtual {p0}, Lengine/sprite/player/Serce;->getHeight()F

    move-result v7

    div-float/2addr v7, v8

    add-float/2addr v4, v7

    invoke-virtual {p0}, Lengine/sprite/player/Serce;->getHeight()F

    move-result v7

    div-float/2addr v7, v9

    add-float/2addr v4, v7

    .line 613
    const/4 v7, 0x2

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    .line 614
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    iget-object v9, p0, Lengine/sprite/player/Serce;->tiledMap:Lengine/map/TiledMap;

    invoke-direct/range {v0 .. v9}, Lengine/sprite/bonus/FireSprite;-><init>(Landroid/content/Context;IFFIILjava/lang/Integer;Ljava/lang/Integer;Lengine/map/TiledMap;)V

    .line 610
    invoke-virtual {v10, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 616
    iput-boolean v11, p0, Lengine/sprite/player/Serce;->fired:Z

    goto/16 :goto_0

    .line 621
    :cond_4
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    sput-object v0, Lengine/map/TiledMap;->touchAction:Ljava/lang/Integer;

    .line 623
    iget-object v0, p0, Lengine/sprite/player/Serce;->fireLeft:Lengine/sprite/Animation;

    invoke-virtual {v0}, Lengine/sprite/Animation;->reset()V

    .line 624
    iget-object v0, p0, Lengine/sprite/player/Serce;->fireRight:Lengine/sprite/Animation;

    invoke-virtual {v0}, Lengine/sprite/Animation;->reset()V

    goto/16 :goto_0
.end method

.method protected actionLeft(I)V
    .locals 2
    .param p1, "elapsedTime"    # I

    .prologue
    const/4 v1, 0x0

    .line 291
    const/4 v0, 0x1

    iput-boolean v0, p0, Lengine/sprite/player/Serce;->standLeft:Z

    .line 292
    iput-boolean v1, p0, Lengine/sprite/player/Serce;->standRight:Z

    .line 293
    iget-boolean v0, p0, Lengine/sprite/player/Serce;->skillLader:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lengine/sprite/player/Serce;->colisionOnFloor:Z

    if-nez v0, :cond_0

    .line 294
    iget-object v0, p0, Lengine/sprite/player/Serce;->laderAnim:Lengine/sprite/Animation;

    invoke-virtual {v0, p1, v1}, Lengine/sprite/Animation;->getNextId(IZ)I

    move-result v0

    iput v0, p0, Lengine/sprite/player/Serce;->idAnim:I

    .line 295
    iget-object v0, p0, Lengine/sprite/player/Serce;->LADER_MOVE_SPEED:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, p0, Lengine/sprite/player/Serce;->move_speed:I

    .line 306
    :goto_0
    return-void

    .line 296
    :cond_0
    iget-boolean v0, p0, Lengine/sprite/player/Serce;->slope:Z

    if-eqz v0, :cond_1

    .line 297
    iget-object v0, p0, Lengine/sprite/player/Serce;->slopeMoveLeftAnim:Lengine/sprite/Animation;

    invoke-virtual {v0, p1, v1}, Lengine/sprite/Animation;->getNextId(IZ)I

    move-result v0

    iput v0, p0, Lengine/sprite/player/Serce;->idAnim:I

    goto :goto_0

    .line 298
    :cond_1
    iget-boolean v0, p0, Lengine/sprite/player/Serce;->skillJump:Z

    if-eqz v0, :cond_2

    .line 299
    iget-object v0, p0, Lengine/sprite/player/Serce;->skokLeftAnim:Lengine/sprite/Animation;

    invoke-virtual {v0, p1, v1}, Lengine/sprite/Animation;->getNextId(IZ)I

    move-result v0

    iput v0, p0, Lengine/sprite/player/Serce;->idAnim:I

    goto :goto_0

    .line 300
    :cond_2
    iget-boolean v0, p0, Lengine/sprite/player/Serce;->plywa:Z

    if-nez v0, :cond_3

    iget-boolean v0, p0, Lengine/sprite/player/Serce;->plywag:Z

    if-eqz v0, :cond_4

    .line 301
    :cond_3
    iget-object v0, p0, Lengine/sprite/player/Serce;->plywanieLeft:Lengine/sprite/Animation;

    invoke-virtual {v0, p1, v1}, Lengine/sprite/Animation;->getNextId(IZ)I

    move-result v0

    iput v0, p0, Lengine/sprite/player/Serce;->idAnim:I

    goto :goto_0

    .line 303
    :cond_4
    iget-object v0, p0, Lengine/sprite/player/Serce;->MOVE_SPEED:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, p0, Lengine/sprite/player/Serce;->move_speed:I

    .line 304
    iget-object v0, p0, Lengine/sprite/player/Serce;->left:Lengine/sprite/Animation;

    invoke-virtual {v0, p1, v1}, Lengine/sprite/Animation;->getNextId(IZ)I

    move-result v0

    iput v0, p0, Lengine/sprite/player/Serce;->idAnim:I

    goto :goto_0
.end method

.method protected actionNone(I)V
    .locals 2
    .param p1, "elapsedTime"    # I

    .prologue
    const/4 v1, 0x0

    .line 475
    iget-object v0, p0, Lengine/sprite/player/Serce;->fireLeft:Lengine/sprite/Animation;

    invoke-virtual {v0}, Lengine/sprite/Animation;->reset()V

    .line 476
    iget-object v0, p0, Lengine/sprite/player/Serce;->fireRight:Lengine/sprite/Animation;

    invoke-virtual {v0}, Lengine/sprite/Animation;->reset()V

    .line 477
    iput-boolean v1, p0, Lengine/sprite/player/Serce;->startJumping:Z

    .line 479
    iget-boolean v0, p0, Lengine/sprite/player/Serce;->laderNow:Z

    if-nez v0, :cond_e

    iget-boolean v0, p0, Lengine/sprite/player/Serce;->laderNowDown:Z

    if-nez v0, :cond_e

    .line 480
    iget-boolean v0, p0, Lengine/sprite/player/Serce;->standLeft:Z

    if-eqz v0, :cond_7

    .line 481
    iget-boolean v0, p0, Lengine/sprite/player/Serce;->slope:Z

    if-eqz v0, :cond_1

    .line 482
    iget-object v0, p0, Lengine/sprite/player/Serce;->slopeMoveLeftAnim:Lengine/sprite/Animation;

    invoke-virtual {v0, v1}, Lengine/sprite/Animation;->getFrame(I)I

    move-result v0

    iput v0, p0, Lengine/sprite/player/Serce;->idAnim:I

    .line 522
    :cond_0
    :goto_0
    return-void

    .line 483
    :cond_1
    iget-boolean v0, p0, Lengine/sprite/player/Serce;->plywa:Z

    if-nez v0, :cond_2

    iget-boolean v0, p0, Lengine/sprite/player/Serce;->plywag:Z

    if-eqz v0, :cond_3

    .line 484
    :cond_2
    iget-object v0, p0, Lengine/sprite/player/Serce;->plywanieLeft:Lengine/sprite/Animation;

    invoke-virtual {v0, p1, v1}, Lengine/sprite/Animation;->getNextId(IZ)I

    move-result v0

    iput v0, p0, Lengine/sprite/player/Serce;->idAnim:I

    goto :goto_0

    .line 485
    :cond_3
    iget-boolean v0, p0, Lengine/sprite/player/Serce;->colisionOnFloor:Z

    if-nez v0, :cond_6

    .line 486
    iget-boolean v0, p0, Lengine/sprite/player/Serce;->skillLader:Z

    if-nez v0, :cond_4

    iget-boolean v0, p0, Lengine/sprite/player/Serce;->skillLaderDown:Z

    if-eqz v0, :cond_5

    .line 487
    :cond_4
    iget-object v0, p0, Lengine/sprite/player/Serce;->LADER_MOVE_SPEED:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, p0, Lengine/sprite/player/Serce;->move_speed:I

    .line 488
    iget-object v0, p0, Lengine/sprite/player/Serce;->laderAnim:Lengine/sprite/Animation;

    invoke-virtual {v0, v1}, Lengine/sprite/Animation;->getFrame(I)I

    move-result v0

    iput v0, p0, Lengine/sprite/player/Serce;->idAnim:I

    goto :goto_0

    .line 490
    :cond_5
    iget-object v0, p0, Lengine/sprite/player/Serce;->skokLeftAnim:Lengine/sprite/Animation;

    invoke-virtual {v0, p1, v1}, Lengine/sprite/Animation;->getNextId(IZ)I

    move-result v0

    iput v0, p0, Lengine/sprite/player/Serce;->idAnim:I

    goto :goto_0

    .line 493
    :cond_6
    iput v1, p0, Lengine/sprite/player/Serce;->idAnim:I

    goto :goto_0

    .line 495
    :cond_7
    iget-boolean v0, p0, Lengine/sprite/player/Serce;->standRight:Z

    if-eqz v0, :cond_0

    .line 496
    iget-boolean v0, p0, Lengine/sprite/player/Serce;->slope:Z

    if-eqz v0, :cond_8

    .line 497
    iget-object v0, p0, Lengine/sprite/player/Serce;->slopeMoveRightAnim:Lengine/sprite/Animation;

    invoke-virtual {v0, v1}, Lengine/sprite/Animation;->getFrame(I)I

    move-result v0

    iput v0, p0, Lengine/sprite/player/Serce;->idAnim:I

    goto :goto_0

    .line 498
    :cond_8
    iget-boolean v0, p0, Lengine/sprite/player/Serce;->plywa:Z

    if-nez v0, :cond_9

    iget-boolean v0, p0, Lengine/sprite/player/Serce;->plywag:Z

    if-eqz v0, :cond_a

    .line 499
    :cond_9
    iget-object v0, p0, Lengine/sprite/player/Serce;->plywanieRight:Lengine/sprite/Animation;

    invoke-virtual {v0, p1, v1}, Lengine/sprite/Animation;->getNextId(IZ)I

    move-result v0

    iput v0, p0, Lengine/sprite/player/Serce;->idAnim:I

    goto :goto_0

    .line 501
    :cond_a
    iget-boolean v0, p0, Lengine/sprite/player/Serce;->colisionOnFloor:Z

    if-nez v0, :cond_d

    .line 502
    iget-boolean v0, p0, Lengine/sprite/player/Serce;->skillLader:Z

    if-nez v0, :cond_b

    iget-boolean v0, p0, Lengine/sprite/player/Serce;->skillLaderDown:Z

    if-eqz v0, :cond_c

    .line 503
    :cond_b
    iget-object v0, p0, Lengine/sprite/player/Serce;->laderAnim:Lengine/sprite/Animation;

    invoke-virtual {v0, v1}, Lengine/sprite/Animation;->getFrame(I)I

    move-result v0

    iput v0, p0, Lengine/sprite/player/Serce;->idAnim:I

    goto :goto_0

    .line 506
    :cond_c
    iget-object v0, p0, Lengine/sprite/player/Serce;->skokRightAnim:Lengine/sprite/Animation;

    invoke-virtual {v0, p1, v1}, Lengine/sprite/Animation;->getNextId(IZ)I

    move-result v0

    iput v0, p0, Lengine/sprite/player/Serce;->idAnim:I

    goto :goto_0

    .line 511
    :cond_d
    iget v0, p0, Lengine/sprite/player/Serce;->time:I

    add-int/2addr v0, p1

    iput v0, p0, Lengine/sprite/player/Serce;->time:I

    .line 512
    const/16 v0, 0xb

    iput v0, p0, Lengine/sprite/player/Serce;->idAnim:I

    goto/16 :goto_0

    .line 519
    :cond_e
    iget-object v0, p0, Lengine/sprite/player/Serce;->LADER_MOVE_SPEED:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, p0, Lengine/sprite/player/Serce;->move_speed:I

    goto/16 :goto_0
.end method

.method protected actionRight(I)V
    .locals 2
    .param p1, "elapsedTime"    # I

    .prologue
    const/4 v1, 0x0

    .line 311
    iput-boolean v1, p0, Lengine/sprite/player/Serce;->standLeft:Z

    .line 312
    const/4 v0, 0x1

    iput-boolean v0, p0, Lengine/sprite/player/Serce;->standRight:Z

    .line 313
    iget-boolean v0, p0, Lengine/sprite/player/Serce;->skillLader:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lengine/sprite/player/Serce;->colisionOnFloor:Z

    if-nez v0, :cond_0

    .line 314
    iget-object v0, p0, Lengine/sprite/player/Serce;->laderAnim:Lengine/sprite/Animation;

    invoke-virtual {v0, p1, v1}, Lengine/sprite/Animation;->getNextId(IZ)I

    move-result v0

    iput v0, p0, Lengine/sprite/player/Serce;->idAnim:I

    .line 315
    iget-object v0, p0, Lengine/sprite/player/Serce;->LADER_MOVE_SPEED:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, p0, Lengine/sprite/player/Serce;->move_speed:I

    .line 326
    :goto_0
    return-void

    .line 316
    :cond_0
    iget-boolean v0, p0, Lengine/sprite/player/Serce;->slope:Z

    if-eqz v0, :cond_1

    .line 317
    iget-object v0, p0, Lengine/sprite/player/Serce;->slopeMoveRightAnim:Lengine/sprite/Animation;

    invoke-virtual {v0, p1, v1}, Lengine/sprite/Animation;->getNextId(IZ)I

    move-result v0

    iput v0, p0, Lengine/sprite/player/Serce;->idAnim:I

    goto :goto_0

    .line 318
    :cond_1
    iget-boolean v0, p0, Lengine/sprite/player/Serce;->skillJump:Z

    if-eqz v0, :cond_2

    .line 319
    iget-object v0, p0, Lengine/sprite/player/Serce;->skokRightAnim:Lengine/sprite/Animation;

    invoke-virtual {v0, p1, v1}, Lengine/sprite/Animation;->getNextId(IZ)I

    move-result v0

    iput v0, p0, Lengine/sprite/player/Serce;->idAnim:I

    goto :goto_0

    .line 320
    :cond_2
    iget-boolean v0, p0, Lengine/sprite/player/Serce;->plywa:Z

    if-nez v0, :cond_3

    iget-boolean v0, p0, Lengine/sprite/player/Serce;->plywag:Z

    if-eqz v0, :cond_4

    .line 321
    :cond_3
    iget-object v0, p0, Lengine/sprite/player/Serce;->plywanieRight:Lengine/sprite/Animation;

    invoke-virtual {v0, p1, v1}, Lengine/sprite/Animation;->getNextId(IZ)I

    move-result v0

    iput v0, p0, Lengine/sprite/player/Serce;->idAnim:I

    goto :goto_0

    .line 323
    :cond_4
    iget-object v0, p0, Lengine/sprite/player/Serce;->MOVE_SPEED:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, p0, Lengine/sprite/player/Serce;->move_speed:I

    .line 324
    iget-object v0, p0, Lengine/sprite/player/Serce;->right:Lengine/sprite/Animation;

    invoke-virtual {v0, p1, v1}, Lengine/sprite/Animation;->getNextId(IZ)I

    move-result v0

    iput v0, p0, Lengine/sprite/player/Serce;->idAnim:I

    goto :goto_0
.end method

.method protected actionStartColsionOnSprite(I)V
    .locals 7
    .param p1, "elapsedTime"    # I

    .prologue
    const/4 v1, 0x1

    const/4 v6, 0x0

    const/4 v2, 0x0

    .line 940
    iget-boolean v0, p0, Lengine/sprite/player/Serce;->standLeft:Z

    if-eqz v0, :cond_3

    .line 941
    iget v0, p0, Lengine/sprite/player/Serce;->width:F

    const/high16 v3, 0x40800000    # 4.0f

    div-float/2addr v0, v3

    iput v0, p0, Lengine/sprite/player/Serce;->colisionDestX:F

    .line 946
    :goto_0
    int-to-double v4, p1

    iput-wide v4, p0, Lengine/sprite/player/Serce;->elapsedTime:D

    .line 947
    iput-boolean v2, p0, Lengine/sprite/player/Serce;->colisionOnPlatform:Z

    .line 948
    iput-boolean v2, p0, Lengine/sprite/player/Serce;->colisionOnRobot:Z

    .line 949
    iput-object v6, p0, Lengine/sprite/player/Serce;->press:Lengine/sprite/Sprite;

    .line 950
    iput-object v6, p0, Lengine/sprite/player/Serce;->klucz:Lengine/sprite/Sprite;

    .line 951
    iput-object v6, p0, Lengine/sprite/player/Serce;->drzwi:Lengine/sprite/Sprite;

    .line 952
    iput-boolean v2, p0, Lengine/sprite/player/Serce;->nojump:Z

    .line 953
    iput-boolean v2, p0, Lengine/sprite/player/Serce;->amortyzation:Z

    .line 954
    iput-boolean v2, p0, Lengine/sprite/player/Serce;->jumpPower:Z

    .line 955
    iput-boolean v2, p0, Lengine/sprite/player/Serce;->blockTouch:Z

    .line 957
    iget-boolean v0, p0, Lengine/sprite/player/Serce;->colisionOnZaczep:Z

    if-nez v0, :cond_4

    .line 958
    iget v0, p0, Lengine/sprite/player/Serce;->count:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lengine/sprite/player/Serce;->count:I

    .line 963
    :goto_1
    iput-boolean v2, p0, Lengine/sprite/player/Serce;->colisionOnZaczep:Z

    .line 964
    iget v0, p0, Lengine/sprite/player/Serce;->count:I

    const/4 v3, 0x4

    if-le v0, v3, :cond_0

    .line 965
    iput-boolean v2, p0, Lengine/sprite/player/Serce;->colisionOnZaczep2:Z

    .line 966
    iput v2, p0, Lengine/sprite/player/Serce;->count:I

    .line 969
    :cond_0
    iget-boolean v0, p0, Lengine/sprite/player/Serce;->collisionEnd:Z

    if-nez v0, :cond_1

    .line 970
    iput-boolean v2, p0, Lengine/sprite/player/Serce;->showEndText:Z

    .line 971
    :cond_1
    iput-boolean v2, p0, Lengine/sprite/player/Serce;->collisionEnd:Z

    .line 973
    iput-boolean v2, p0, Lengine/sprite/player/Serce;->skillLader:Z

    .line 974
    iput-boolean v2, p0, Lengine/sprite/player/Serce;->skillLaderDown:Z

    .line 975
    iput-boolean v2, p0, Lengine/sprite/player/Serce;->colisionOnFloor:Z

    .line 976
    iput-boolean v2, p0, Lengine/sprite/player/Serce;->colisionOnCeiling:Z

    .line 977
    iput-boolean v2, p0, Lengine/sprite/player/Serce;->plywa:Z

    .line 978
    iput-boolean v2, p0, Lengine/sprite/player/Serce;->plywag:Z

    .line 979
    iput-boolean v2, p0, Lengine/sprite/player/Serce;->slope:Z

    .line 980
    iput-boolean v2, p0, Lengine/sprite/player/Serce;->no_xup:Z

    .line 981
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lengine/sprite/player/Serce;->jumpMn:F

    .line 983
    sget-object v0, Lengine/game/logic/GameManager;->pad:Lengine/touchpanel/Pad;

    if-eqz v0, :cond_5

    move v0, v1

    :goto_2
    sget v3, Lengine/map/TiledMap;->actualIDID:I

    iget v4, p0, Lengine/sprite/player/Serce;->idINVector:I

    if-ne v3, v4, :cond_6

    :goto_3
    and-int/2addr v0, v1

    if-eqz v0, :cond_2

    .line 984
    sget-object v0, Lengine/game/logic/GameManager;->pad:Lengine/touchpanel/Pad;

    iput-boolean v2, v0, Lengine/touchpanel/Pad;->enterShow:Z

    .line 985
    :cond_2
    return-void

    .line 943
    :cond_3
    iget v0, p0, Lengine/sprite/player/Serce;->width:F

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v0, v3

    iget v3, p0, Lengine/sprite/player/Serce;->width:F

    const/high16 v4, 0x41000000    # 8.0f

    div-float/2addr v3, v4

    add-float/2addr v0, v3

    iput v0, p0, Lengine/sprite/player/Serce;->colisionDestX:F

    goto :goto_0

    .line 960
    :cond_4
    iput v2, p0, Lengine/sprite/player/Serce;->count:I

    goto :goto_1

    :cond_5
    move v0, v2

    .line 983
    goto :goto_2

    :cond_6
    move v1, v2

    goto :goto_3
.end method

.method protected actionUp(I)V
    .locals 4
    .param p1, "elapsedTime"    # I

    .prologue
    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 332
    iput-boolean v2, p0, Lengine/sprite/player/Serce;->slopeStart:Z

    .line 334
    iget-boolean v0, p0, Lengine/sprite/player/Serce;->slope:Z

    if-eqz v0, :cond_1

    .line 335
    iput-boolean v3, p0, Lengine/sprite/player/Serce;->clickedUp:Z

    .line 404
    :cond_0
    :goto_0
    return-void

    .line 336
    :cond_1
    iget-boolean v0, p0, Lengine/sprite/player/Serce;->skillLader:Z

    if-eqz v0, :cond_2

    iget-boolean v0, p0, Lengine/sprite/player/Serce;->startJumping:Z

    if-nez v0, :cond_2

    .line 337
    iget-object v0, p0, Lengine/sprite/player/Serce;->LADER_MOVE_SPEED:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, p0, Lengine/sprite/player/Serce;->move_speed:I

    .line 338
    iput-boolean v3, p0, Lengine/sprite/player/Serce;->laderNow:Z

    .line 340
    iget v0, p0, Lengine/sprite/player/Serce;->destY:F

    iget-object v1, p0, Lengine/sprite/player/Serce;->LADER_SPEED:Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    mul-int/2addr v1, p1

    div-int/lit8 v1, v1, 0x64

    int-to-float v1, v1

    sub-float/2addr v0, v1

    iput v0, p0, Lengine/sprite/player/Serce;->destY:F

    .line 341
    iget-object v0, p0, Lengine/sprite/player/Serce;->laderAnim:Lengine/sprite/Animation;

    invoke-virtual {v0, p1, v2}, Lengine/sprite/Animation;->getNextId(IZ)I

    move-result v0

    iput v0, p0, Lengine/sprite/player/Serce;->idAnim:I

    .line 344
    iput-boolean v3, p0, Lengine/sprite/player/Serce;->clickedUp:Z

    goto :goto_0

    .line 346
    :cond_2
    iget-boolean v0, p0, Lengine/sprite/player/Serce;->plywa:Z

    if-nez v0, :cond_3

    iget-boolean v0, p0, Lengine/sprite/player/Serce;->plywag:Z

    if-eqz v0, :cond_5

    .line 347
    :cond_3
    iget-boolean v0, p0, Lengine/sprite/player/Serce;->plywag:Z

    if-eqz v0, :cond_0

    .line 349
    iget-boolean v0, p0, Lengine/sprite/player/Serce;->skillJump:Z

    if-nez v0, :cond_4

    .line 351
    iget-object v0, p0, Lengine/sprite/player/Serce;->JUMPW:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    int-to-float v0, v0

    iput v0, p0, Lengine/sprite/player/Serce;->jump:F

    .line 352
    iput-boolean v3, p0, Lengine/sprite/player/Serce;->startJumping:Z

    .line 354
    :cond_4
    iput-boolean v3, p0, Lengine/sprite/player/Serce;->skillJump:Z

    goto :goto_0

    .line 367
    :cond_5
    iget-boolean v0, p0, Lengine/sprite/player/Serce;->colisionOnFloor:Z

    if-nez v0, :cond_6

    iget-boolean v0, p0, Lengine/sprite/player/Serce;->laderNow:Z

    if-eqz v0, :cond_9

    .line 369
    :cond_6
    iget-object v0, p0, Lengine/sprite/player/Serce;->tiledMap:Lengine/map/TiledMap;

    iget-object v0, v0, Lengine/map/TiledMap;->sfx:Lengine/audio/Sfx;

    const v1, 0x7f040026

    invoke-virtual {v0, v1}, Lengine/audio/Sfx;->playSkok(I)V

    .line 370
    iget-boolean v0, p0, Lengine/sprite/player/Serce;->skillJump:Z

    if-nez v0, :cond_7

    .line 372
    iget-object v0, p0, Lengine/sprite/player/Serce;->JUMP:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    int-to-float v0, v0

    iget v1, p0, Lengine/sprite/player/Serce;->jumpMn:F

    mul-float/2addr v0, v1

    iput v0, p0, Lengine/sprite/player/Serce;->jump:F

    .line 373
    iput-boolean v3, p0, Lengine/sprite/player/Serce;->startJumping:Z

    .line 375
    :cond_7
    iput-boolean v2, p0, Lengine/sprite/player/Serce;->laderNow:Z

    .line 376
    iput-boolean v3, p0, Lengine/sprite/player/Serce;->skillJump:Z

    .line 378
    iget-boolean v0, p0, Lengine/sprite/player/Serce;->standLeft:Z

    if-eqz v0, :cond_8

    .line 379
    iget-object v0, p0, Lengine/sprite/player/Serce;->skokLeftAnim:Lengine/sprite/Animation;

    invoke-virtual {v0, v2}, Lengine/sprite/Animation;->getFrame(I)I

    move-result v0

    iput v0, p0, Lengine/sprite/player/Serce;->idAnim:I

    .line 383
    :goto_1
    iget-object v0, p0, Lengine/sprite/player/Serce;->slopeRightAnim:Lengine/sprite/Animation;

    invoke-virtual {v0}, Lengine/sprite/Animation;->reset()V

    .line 384
    iget-object v0, p0, Lengine/sprite/player/Serce;->slopeLeftAnim:Lengine/sprite/Animation;

    invoke-virtual {v0}, Lengine/sprite/Animation;->reset()V

    goto/16 :goto_0

    .line 381
    :cond_8
    iget-object v0, p0, Lengine/sprite/player/Serce;->skokRightAnim:Lengine/sprite/Animation;

    invoke-virtual {v0, v2}, Lengine/sprite/Animation;->getFrame(I)I

    move-result v0

    iput v0, p0, Lengine/sprite/player/Serce;->idAnim:I

    goto :goto_1

    .line 385
    :cond_9
    iget-boolean v0, p0, Lengine/sprite/player/Serce;->colisionOnFloor:Z

    if-nez v0, :cond_0

    .line 386
    iget-boolean v0, p0, Lengine/sprite/player/Serce;->standLeft:Z

    if-eqz v0, :cond_a

    .line 387
    iget-object v0, p0, Lengine/sprite/player/Serce;->skokLeftAnim:Lengine/sprite/Animation;

    invoke-virtual {v0, p1, v2}, Lengine/sprite/Animation;->getNextId(IZ)I

    move-result v0

    iput v0, p0, Lengine/sprite/player/Serce;->idAnim:I

    goto/16 :goto_0

    .line 394
    :cond_a
    iget-object v0, p0, Lengine/sprite/player/Serce;->skokRightAnim:Lengine/sprite/Animation;

    invoke-virtual {v0, p1, v2}, Lengine/sprite/Animation;->getNextId(IZ)I

    move-result v0

    iput v0, p0, Lengine/sprite/player/Serce;->idAnim:I

    goto/16 :goto_0
.end method

.method protected gravitationalDeath()V
    .locals 6

    .prologue
    .line 1325
    iget v0, p0, Lengine/sprite/player/Serce;->sumaSpadania:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_0

    .line 1329
    iget v0, p0, Lengine/sprite/player/Serce;->sumaSpadania:F

    float-to-double v0, v0

    const-wide/high16 v2, 0x401a000000000000L    # 6.5

    sget v4, Lengine/map/TiledMap;->pxHoneBrick:I

    int-to-double v4, v4

    mul-double/2addr v2, v4

    cmpl-double v0, v0, v2

    if-lez v0, :cond_0

    iget-boolean v0, p0, Lengine/sprite/player/Serce;->amortyzation:Z

    if-nez v0, :cond_0

    .line 1330
    iget-boolean v0, p0, Lengine/sprite/player/Serce;->nurkowanie:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lengine/sprite/player/Serce;->plywa:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lengine/sprite/player/Serce;->plywag:Z

    if-nez v0, :cond_0

    .line 1331
    iget-boolean v0, p0, Lengine/sprite/player/Serce;->jumpPower:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lengine/sprite/player/Serce;->colisionOnPlatform:Z

    if-nez v0, :cond_0

    .line 1332
    const/4 v0, 0x3

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    invoke-virtual {p0, v0}, Lengine/sprite/player/Serce;->randomTextSound([I)V

    .line 1334
    const/16 v0, -0x64

    invoke-virtual {p0, v0}, Lengine/sprite/player/Serce;->changeLife(I)V

    .line 1336
    :cond_0
    return-void

    .line 1332
    nop

    :array_0
    .array-data 4
        0x7f04003d
        0x7f04003e
        0x7f04003f
    .end array-data
.end method

.method protected mesageNone(I)V
    .locals 0
    .param p1, "elapsedTime"    # I

    .prologue
    .line 527
    return-void
.end method

.method protected startColision(I)V
    .locals 0
    .param p1, "elapsedTime"    # I

    .prologue
    .line 632
    return-void
.end method
