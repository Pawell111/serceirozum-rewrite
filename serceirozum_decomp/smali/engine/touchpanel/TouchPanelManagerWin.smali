.class public Lengine/touchpanel/TouchPanelManagerWin;
.super Lengine/touchpanel/TouchPanel;
.source "TouchPanelManagerWin.java"


# instance fields
.field private arrButtons:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Lengine/touchpanel/ButtonEngine;",
            ">;"
        }
    .end annotation
.end field

.field private arrElements:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Lengine/touchpanel/ImageElemet;",
            ">;"
        }
    .end annotation
.end field

.field private background:Lengine/touchpanel/ImageElemet;

.field private gratulacje:Ljava/lang/String;

.field private final mgp2:Lengine/game/MainGamePanel;

.field private minscore:F

.field private wynik:Ljava/lang/String;

.field private wynikPunkty:I

.field private zapis:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;Lengine/game/MainGamePanel;)V
    .locals 20
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "mgp"    # Lengine/game/MainGamePanel;

    .prologue
    .line 37
    invoke-direct/range {p0 .. p0}, Lengine/touchpanel/TouchPanel;-><init>()V

    .line 35
    const/4 v6, 0x0

    move-object/from16 v0, p0

    iput-boolean v6, v0, Lengine/touchpanel/TouchPanelManagerWin;->zapis:Z

    .line 38
    move-object/from16 v0, p1

    move-object/from16 v1, p0

    iput-object v0, v1, Lengine/touchpanel/TouchPanelManagerWin;->context:Landroid/content/Context;

    .line 39
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    move-object/from16 v0, p0

    iput-object v6, v0, Lengine/touchpanel/TouchPanelManagerWin;->arrButtons:Ljava/util/ArrayList;

    .line 40
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    move-object/from16 v0, p0

    iput-object v6, v0, Lengine/touchpanel/TouchPanelManagerWin;->arrElements:Ljava/util/ArrayList;

    .line 41
    move-object/from16 v0, p2

    move-object/from16 v1, p0

    iput-object v0, v1, Lengine/touchpanel/TouchPanelManagerWin;->mgp2:Lengine/game/MainGamePanel;

    .line 42
    const/4 v6, 0x0

    move-object/from16 v0, p0

    iput-boolean v6, v0, Lengine/touchpanel/TouchPanelManagerWin;->zapis:Z

    .line 43
    new-instance v6, Lengine/touchpanel/ImageElemet;

    const v7, 0x7f020031

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object/from16 v0, p1

    invoke-direct {v6, v7, v8, v9, v0}, Lengine/touchpanel/ImageElemet;-><init>(IIILandroid/content/Context;)V

    move-object/from16 v0, p0

    iput-object v6, v0, Lengine/touchpanel/TouchPanelManagerWin;->background:Lengine/touchpanel/ImageElemet;

    .line 44
    move-object/from16 v0, p0

    iget-object v6, v0, Lengine/touchpanel/TouchPanelManagerWin;->background:Lengine/touchpanel/ImageElemet;

    sget v7, Lengine/game/logic/GameManager;->canvasW2:I

    move-object/from16 v0, p0

    iget-object v8, v0, Lengine/touchpanel/TouchPanelManagerWin;->background:Lengine/touchpanel/ImageElemet;

    iget-object v8, v8, Lengine/touchpanel/ImageElemet;->background:Landroid/graphics/Bitmap;

    invoke-virtual {v8}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v8

    div-int/lit8 v8, v8, 0x2

    sub-int/2addr v7, v8

    iput v7, v6, Lengine/touchpanel/ImageElemet;->pxX:I

    .line 45
    move-object/from16 v0, p0

    iget-object v6, v0, Lengine/touchpanel/TouchPanelManagerWin;->background:Lengine/touchpanel/ImageElemet;

    sget v7, Lengine/game/logic/GameManager;->canvasH2:I

    move-object/from16 v0, p0

    iget-object v8, v0, Lengine/touchpanel/TouchPanelManagerWin;->background:Lengine/touchpanel/ImageElemet;

    iget-object v8, v8, Lengine/touchpanel/ImageElemet;->background:Landroid/graphics/Bitmap;

    invoke-virtual {v8}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v8

    div-int/lit8 v8, v8, 0x2

    sub-int/2addr v7, v8

    iput v7, v6, Lengine/touchpanel/ImageElemet;->pxY:I

    .line 49
    new-instance v2, Lengine/touchpanel/TouchPanelManagerWin$1;

    const v4, 0x7f02005b

    const v5, 0x7f02005d

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object/from16 v3, p0

    move-object/from16 v8, p1

    invoke-direct/range {v2 .. v8}, Lengine/touchpanel/TouchPanelManagerWin$1;-><init>(Lengine/touchpanel/TouchPanelManagerWin;IIIILandroid/content/Context;)V

    .line 55
    .local v2, "menu":Lengine/touchpanel/ButtonEngine;
    move-object/from16 v0, p0

    iget-object v6, v0, Lengine/touchpanel/TouchPanelManagerWin;->background:Lengine/touchpanel/ImageElemet;

    iget v6, v6, Lengine/touchpanel/ImageElemet;->pxX:I

    move-object/from16 v0, p0

    iget-object v7, v0, Lengine/touchpanel/TouchPanelManagerWin;->background:Lengine/touchpanel/ImageElemet;

    iget v7, v7, Lengine/touchpanel/ImageElemet;->pxW:I

    div-int/lit8 v7, v7, 0x14

    add-int/2addr v6, v7

    iput v6, v2, Lengine/touchpanel/ButtonEngine;->pxX:I

    .line 56
    move-object/from16 v0, p0

    iget-object v6, v0, Lengine/touchpanel/TouchPanelManagerWin;->background:Lengine/touchpanel/ImageElemet;

    iget v6, v6, Lengine/touchpanel/ImageElemet;->pxY:I

    move-object/from16 v0, p0

    iget-object v7, v0, Lengine/touchpanel/TouchPanelManagerWin;->background:Lengine/touchpanel/ImageElemet;

    iget-object v7, v7, Lengine/touchpanel/ImageElemet;->background:Landroid/graphics/Bitmap;

    invoke-virtual {v7}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v7

    add-int/2addr v6, v7

    move-object/from16 v0, p0

    iget-object v7, v0, Lengine/touchpanel/TouchPanelManagerWin;->background:Lengine/touchpanel/ImageElemet;

    iget-object v7, v7, Lengine/touchpanel/ImageElemet;->background:Landroid/graphics/Bitmap;

    invoke-virtual {v7}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v7

    div-int/lit8 v7, v7, 0x6

    sub-int/2addr v6, v7

    iput v6, v2, Lengine/touchpanel/ButtonEngine;->pxY:I

    .line 60
    new-instance v3, Lengine/touchpanel/TouchPanelManagerWin$2;

    const v5, 0x7f02008e

    const v6, 0x7f02008f

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object/from16 v4, p0

    move-object/from16 v9, p1

    invoke-direct/range {v3 .. v9}, Lengine/touchpanel/TouchPanelManagerWin$2;-><init>(Lengine/touchpanel/TouchPanelManagerWin;IIIILandroid/content/Context;)V

    .line 67
    .local v3, "ranking":Lengine/touchpanel/ButtonEngine;
    move-object/from16 v0, p0

    iget-object v6, v0, Lengine/touchpanel/TouchPanelManagerWin;->background:Lengine/touchpanel/ImageElemet;

    iget v6, v6, Lengine/touchpanel/ImageElemet;->pxX:I

    move-object/from16 v0, p0

    iget-object v7, v0, Lengine/touchpanel/TouchPanelManagerWin;->background:Lengine/touchpanel/ImageElemet;

    iget-object v7, v7, Lengine/touchpanel/ImageElemet;->background:Landroid/graphics/Bitmap;

    invoke-virtual {v7}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v7

    div-int/lit8 v7, v7, 0x4

    add-int/2addr v6, v7

    move-object/from16 v0, p0

    iget-object v7, v0, Lengine/touchpanel/TouchPanelManagerWin;->background:Lengine/touchpanel/ImageElemet;

    iget v7, v7, Lengine/touchpanel/ImageElemet;->pxW:I

    div-int/lit8 v7, v7, 0x1e

    add-int/2addr v6, v7

    iput v6, v3, Lengine/touchpanel/ButtonEngine;->pxX:I

    .line 68
    move-object/from16 v0, p0

    iget-object v6, v0, Lengine/touchpanel/TouchPanelManagerWin;->background:Lengine/touchpanel/ImageElemet;

    iget v6, v6, Lengine/touchpanel/ImageElemet;->pxY:I

    move-object/from16 v0, p0

    iget-object v7, v0, Lengine/touchpanel/TouchPanelManagerWin;->background:Lengine/touchpanel/ImageElemet;

    iget-object v7, v7, Lengine/touchpanel/ImageElemet;->background:Landroid/graphics/Bitmap;

    invoke-virtual {v7}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v7

    add-int/2addr v6, v7

    move-object/from16 v0, p0

    iget-object v7, v0, Lengine/touchpanel/TouchPanelManagerWin;->background:Lengine/touchpanel/ImageElemet;

    iget-object v7, v7, Lengine/touchpanel/ImageElemet;->background:Landroid/graphics/Bitmap;

    invoke-virtual {v7}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v7

    div-int/lit8 v7, v7, 0x6

    sub-int/2addr v6, v7

    iput v6, v3, Lengine/touchpanel/ButtonEngine;->pxY:I

    .line 72
    new-instance v4, Lengine/touchpanel/TouchPanelManagerWin$3;

    const v6, 0x7f020035

    const v7, 0x7f020036

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object/from16 v5, p0

    move-object/from16 v10, p1

    invoke-direct/range {v4 .. v10}, Lengine/touchpanel/TouchPanelManagerWin$3;-><init>(Lengine/touchpanel/TouchPanelManagerWin;IIIILandroid/content/Context;)V

    .line 79
    .local v4, "jeszczeraz":Lengine/touchpanel/ButtonEngine;
    move-object/from16 v0, p0

    iget-object v6, v0, Lengine/touchpanel/TouchPanelManagerWin;->background:Lengine/touchpanel/ImageElemet;

    iget v6, v6, Lengine/touchpanel/ImageElemet;->pxX:I

    move-object/from16 v0, p0

    iget-object v7, v0, Lengine/touchpanel/TouchPanelManagerWin;->background:Lengine/touchpanel/ImageElemet;

    iget-object v7, v7, Lengine/touchpanel/ImageElemet;->background:Landroid/graphics/Bitmap;

    invoke-virtual {v7}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v7

    div-int/lit8 v7, v7, 0x2

    add-int/2addr v6, v7

    move-object/from16 v0, p0

    iget-object v7, v0, Lengine/touchpanel/TouchPanelManagerWin;->background:Lengine/touchpanel/ImageElemet;

    iget v7, v7, Lengine/touchpanel/ImageElemet;->pxW:I

    div-int/lit8 v7, v7, 0x3c

    add-int/2addr v6, v7

    iput v6, v4, Lengine/touchpanel/ButtonEngine;->pxX:I

    .line 80
    move-object/from16 v0, p0

    iget-object v6, v0, Lengine/touchpanel/TouchPanelManagerWin;->background:Lengine/touchpanel/ImageElemet;

    iget v6, v6, Lengine/touchpanel/ImageElemet;->pxY:I

    move-object/from16 v0, p0

    iget-object v7, v0, Lengine/touchpanel/TouchPanelManagerWin;->background:Lengine/touchpanel/ImageElemet;

    iget-object v7, v7, Lengine/touchpanel/ImageElemet;->background:Landroid/graphics/Bitmap;

    invoke-virtual {v7}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v7

    add-int/2addr v6, v7

    move-object/from16 v0, p0

    iget-object v7, v0, Lengine/touchpanel/TouchPanelManagerWin;->background:Lengine/touchpanel/ImageElemet;

    iget-object v7, v7, Lengine/touchpanel/ImageElemet;->background:Landroid/graphics/Bitmap;

    invoke-virtual {v7}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v7

    div-int/lit8 v7, v7, 0x6

    sub-int/2addr v6, v7

    iput v6, v4, Lengine/touchpanel/ButtonEngine;->pxY:I

    .line 85
    new-instance v5, Lengine/touchpanel/TouchPanelManagerWin$4;

    const v7, 0x7f020021

    const v8, 0x7f020022

    const/4 v9, 0x0

    const/4 v10, 0x0

    move-object/from16 v6, p0

    move-object/from16 v11, p1

    invoke-direct/range {v5 .. v11}, Lengine/touchpanel/TouchPanelManagerWin$4;-><init>(Lengine/touchpanel/TouchPanelManagerWin;IIIILandroid/content/Context;)V

    .line 92
    .local v5, "dalej":Lengine/touchpanel/ButtonEngine;
    move-object/from16 v0, p0

    iget-object v6, v0, Lengine/touchpanel/TouchPanelManagerWin;->background:Lengine/touchpanel/ImageElemet;

    iget v6, v6, Lengine/touchpanel/ImageElemet;->pxX:I

    move-object/from16 v0, p0

    iget-object v7, v0, Lengine/touchpanel/TouchPanelManagerWin;->background:Lengine/touchpanel/ImageElemet;

    iget-object v7, v7, Lengine/touchpanel/ImageElemet;->background:Landroid/graphics/Bitmap;

    invoke-virtual {v7}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v7

    add-int/2addr v6, v7

    iget v7, v5, Lengine/touchpanel/ButtonEngine;->pxW:I

    sub-int/2addr v6, v7

    move-object/from16 v0, p0

    iget-object v7, v0, Lengine/touchpanel/TouchPanelManagerWin;->background:Lengine/touchpanel/ImageElemet;

    iget v7, v7, Lengine/touchpanel/ImageElemet;->pxW:I

    div-int/lit8 v7, v7, 0x14

    sub-int/2addr v6, v7

    iput v6, v5, Lengine/touchpanel/ButtonEngine;->pxX:I

    .line 93
    move-object/from16 v0, p0

    iget-object v6, v0, Lengine/touchpanel/TouchPanelManagerWin;->background:Lengine/touchpanel/ImageElemet;

    iget v6, v6, Lengine/touchpanel/ImageElemet;->pxY:I

    move-object/from16 v0, p0

    iget-object v7, v0, Lengine/touchpanel/TouchPanelManagerWin;->background:Lengine/touchpanel/ImageElemet;

    iget-object v7, v7, Lengine/touchpanel/ImageElemet;->background:Landroid/graphics/Bitmap;

    invoke-virtual {v7}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v7

    add-int/2addr v6, v7

    move-object/from16 v0, p0

    iget-object v7, v0, Lengine/touchpanel/TouchPanelManagerWin;->background:Lengine/touchpanel/ImageElemet;

    iget-object v7, v7, Lengine/touchpanel/ImageElemet;->background:Landroid/graphics/Bitmap;

    invoke-virtual {v7}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v7

    div-int/lit8 v7, v7, 0x6

    sub-int/2addr v6, v7

    iput v6, v5, Lengine/touchpanel/ButtonEngine;->pxY:I

    .line 101
    move-object/from16 v0, p0

    iget-object v6, v0, Lengine/touchpanel/TouchPanelManagerWin;->arrButtons:Ljava/util/ArrayList;

    invoke-virtual {v6, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 102
    move-object/from16 v0, p0

    iget-object v6, v0, Lengine/touchpanel/TouchPanelManagerWin;->arrButtons:Ljava/util/ArrayList;

    invoke-virtual {v6, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 103
    move-object/from16 v0, p0

    iget-object v6, v0, Lengine/touchpanel/TouchPanelManagerWin;->arrButtons:Ljava/util/ArrayList;

    invoke-virtual {v6, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 106
    invoke-virtual/range {p2 .. p2}, Lengine/game/MainGamePanel;->getGameManager()Lengine/game/logic/GameManager;

    move-result-object v6

    iget-object v6, v6, Lengine/game/logic/GameManager;->level:Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    add-int/lit8 v17, v6, 0x1

    .line 107
    .local v17, "nextLevelId":I
    sget-object v6, Lengine/game/logic/Levels;->levels:Ljava/util/ArrayList;

    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v6

    move/from16 v0, v17

    if-le v6, v0, :cond_2

    .line 109
    sget-object v6, Lengine/game/logic/Levels;->levels:Ljava/util/ArrayList;

    move/from16 v0, v17

    invoke-virtual {v6, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v16

    check-cast v16, Lengine/game/logic/Levels$Level;

    .line 110
    .local v16, "nextLevel":Lengine/game/logic/Levels$Level;
    move-object/from16 v0, v16

    iget-boolean v6, v0, Lengine/game/logic/Levels$Level;->active:Z

    if-eqz v6, :cond_0

    move-object/from16 v0, v16

    iget-boolean v6, v0, Lengine/game/logic/Levels$Level;->free:Z

    if-nez v6, :cond_1

    :cond_0
    move-object/from16 v0, v16

    iget-boolean v6, v0, Lengine/game/logic/Levels$Level;->bougth:Z

    if-eqz v6, :cond_2

    move-object/from16 v0, v16

    iget-boolean v6, v0, Lengine/game/logic/Levels$Level;->free:Z

    if-nez v6, :cond_2

    .line 111
    :cond_1
    move-object/from16 v0, p0

    iget-object v6, v0, Lengine/touchpanel/TouchPanelManagerWin;->arrButtons:Ljava/util/ArrayList;

    invoke-virtual {v6, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 156
    .end local v16    # "nextLevel":Lengine/game/logic/Levels$Level;
    :cond_2
    invoke-virtual/range {p2 .. p2}, Lengine/game/MainGamePanel;->getGameManager()Lengine/game/logic/GameManager;

    move-result-object v6

    iget-object v6, v6, Lengine/game/logic/GameManager;->level:Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    mul-int/lit8 v6, v6, 0x32

    add-int/lit16 v6, v6, 0xc8

    int-to-float v6, v6

    move-object/from16 v0, p0

    iput v6, v0, Lengine/touchpanel/TouchPanelManagerWin;->minscore:F

    .line 157
    move-object/from16 v0, p0

    iget v6, v0, Lengine/touchpanel/TouchPanelManagerWin;->minscore:F

    const v7, 0x48927c00    # 300000.0f

    mul-float/2addr v6, v7

    const-wide/32 v8, 0x493e0

    sget-wide v10, Lengine/map/TiledMap;->TimeMap:J

    invoke-static {v8, v9, v10, v11}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v8

    const-wide/32 v10, 0xea60

    invoke-static {v8, v9, v10, v11}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v8

    long-to-float v7, v8

    div-float v18, v6, v7

    .line 158
    .local v18, "tempwyn":F
    move/from16 v0, v18

    float-to-double v6, v0

    invoke-static {v6, v7}, Ljava/lang/Math;->floor(D)D

    move-result-wide v6

    double-to-int v6, v6

    move-object/from16 v0, p0

    iput v6, v0, Lengine/touchpanel/TouchPanelManagerWin;->wynikPunkty:I

    .line 161
    :try_start_0
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "status"

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v7, Lengine/cache/LevelDef;->levelID:Ljava/lang/Integer;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    move-object/from16 v0, p1

    invoke-static {v6, v0}, Lengine/tools/DataStatic;->loadJSON(Ljava/lang/String;Landroid/content/Context;)Ljava/lang/String;

    move-result-object v15

    .line 163
    .local v15, "loadwynik":Ljava/lang/String;
    if-eqz v15, :cond_5

    .line 164
    invoke-virtual {v15}, Ljava/lang/String;->length()I

    move-result v6

    if-lez v6, :cond_4

    .line 166
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "status"

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v7, Lengine/cache/LevelDef;->levelID:Ljava/lang/Integer;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v0, p0

    iget v8, v0, Lengine/touchpanel/TouchPanelManagerWin;->wynikPunkty:I

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    move-object/from16 v0, p1

    invoke-static {v6, v7, v0}, Lengine/tools/DataStatic;->saveJSON(Ljava/lang/String;Ljava/lang/String;Landroid/content/Context;)Z

    .line 167
    const/4 v6, 0x1

    move-object/from16 v0, p0

    iput-boolean v6, v0, Lengine/touchpanel/TouchPanelManagerWin;->zapis:Z
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 187
    .end local v15    # "loadwynik":Ljava/lang/String;
    :goto_0
    const/16 v19, 0x0

    .line 189
    .local v19, "zapiss":Ljava/lang/String;
    :try_start_1
    const-string v6, "zapiss"

    move-object/from16 v0, p1

    invoke-static {v6, v0}, Lengine/tools/DataStatic;->loadJSON(Ljava/lang/String;Landroid/content/Context;)Ljava/lang/String;

    move-result-object v19

    .line 193
    if-eqz v19, :cond_3

    move-object/from16 v0, p0

    iget-boolean v6, v0, Lengine/touchpanel/TouchPanelManagerWin;->zapis:Z

    if-eqz v6, :cond_3

    .line 195
    const-string v6, "yes"

    move-object/from16 v0, v19

    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_3

    .line 199
    new-instance v12, Landroid/content/Intent;

    const-class v6, Lengine/game/ZapiszWynikActivty;

    move-object/from16 v0, p1

    invoke-direct {v12, v0, v6}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 200
    .local v12, "dialog":Landroid/content/Intent;
    const-string v6, "point"

    move-object/from16 v0, p0

    iget v7, v0, Lengine/touchpanel/TouchPanelManagerWin;->wynikPunkty:I

    invoke-virtual {v12, v6, v7}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 202
    move-object/from16 v0, p1

    invoke-virtual {v0, v12}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    .line 210
    .end local v12    # "dialog":Landroid/content/Intent;
    :cond_3
    :goto_1
    return-void

    .line 173
    .end local v19    # "zapiss":Ljava/lang/String;
    .restart local v15    # "loadwynik":Ljava/lang/String;
    :cond_4
    :try_start_2
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "status"

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v7, Lengine/cache/LevelDef;->levelID:Ljava/lang/Integer;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v0, p0

    iget v8, v0, Lengine/touchpanel/TouchPanelManagerWin;->wynikPunkty:I

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    move-object/from16 v0, p1

    invoke-static {v6, v7, v0}, Lengine/tools/DataStatic;->saveJSON(Ljava/lang/String;Ljava/lang/String;Landroid/content/Context;)Z

    .line 174
    const/4 v6, 0x1

    move-object/from16 v0, p0

    iput-boolean v6, v0, Lengine/touchpanel/TouchPanelManagerWin;->zapis:Z
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_0

    .line 180
    .end local v15    # "loadwynik":Ljava/lang/String;
    :catch_0
    move-exception v14

    .line 181
    .local v14, "e1":Ljava/io/IOException;
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "status"

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v7, Lengine/cache/LevelDef;->levelID:Ljava/lang/Integer;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v0, p0

    iget v8, v0, Lengine/touchpanel/TouchPanelManagerWin;->wynikPunkty:I

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    move-object/from16 v0, p1

    invoke-static {v6, v7, v0}, Lengine/tools/DataStatic;->saveJSON(Ljava/lang/String;Ljava/lang/String;Landroid/content/Context;)Z

    .line 182
    const/4 v6, 0x1

    move-object/from16 v0, p0

    iput-boolean v6, v0, Lengine/touchpanel/TouchPanelManagerWin;->zapis:Z

    .line 183
    invoke-virtual {v14}, Ljava/io/IOException;->printStackTrace()V

    goto/16 :goto_0

    .line 177
    .end local v14    # "e1":Ljava/io/IOException;
    .restart local v15    # "loadwynik":Ljava/lang/String;
    :cond_5
    :try_start_3
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "status"

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v7, Lengine/cache/LevelDef;->levelID:Ljava/lang/Integer;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v0, p0

    iget v8, v0, Lengine/touchpanel/TouchPanelManagerWin;->wynikPunkty:I

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    move-object/from16 v0, p1

    invoke-static {v6, v7, v0}, Lengine/tools/DataStatic;->saveJSON(Ljava/lang/String;Ljava/lang/String;Landroid/content/Context;)Z

    .line 178
    const/4 v6, 0x1

    move-object/from16 v0, p0

    iput-boolean v6, v0, Lengine/touchpanel/TouchPanelManagerWin;->zapis:Z
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_0

    goto/16 :goto_0

    .line 205
    .end local v15    # "loadwynik":Ljava/lang/String;
    .restart local v19    # "zapiss":Ljava/lang/String;
    :catch_1
    move-exception v13

    .line 207
    .local v13, "e":Ljava/io/IOException;
    invoke-virtual {v13}, Ljava/io/IOException;->printStackTrace()V

    goto/16 :goto_1
.end method

.method static synthetic access$0(Lengine/touchpanel/TouchPanelManagerWin;)Lengine/game/MainGamePanel;
    .locals 1

    .prologue
    .line 30
    iget-object v0, p0, Lengine/touchpanel/TouchPanelManagerWin;->mgp2:Lengine/game/MainGamePanel;

    return-object v0
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V
    .locals 7
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "paint"    # Landroid/graphics/Paint;

    .prologue
    const/4 v6, -0x1

    const/high16 v5, 0x42200000    # 40.0f

    .line 214
    iget-object v1, p0, Lengine/touchpanel/TouchPanelManagerWin;->background:Lengine/touchpanel/ImageElemet;

    invoke-virtual {v1, p1, p2}, Lengine/touchpanel/ImageElemet;->meDraw(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V

    .line 216
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v1, p0, Lengine/touchpanel/TouchPanelManagerWin;->arrElements:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lt v0, v1, :cond_0

    .line 220
    const/4 v0, 0x0

    :goto_1
    iget-object v1, p0, Lengine/touchpanel/TouchPanelManagerWin;->arrButtons:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lt v0, v1, :cond_1

    .line 224
    const-string v1, "Gratulacje!!!"

    iput-object v1, p0, Lengine/touchpanel/TouchPanelManagerWin;->gratulacje:Ljava/lang/String;

    .line 225
    const-string v1, "Tw\u0102\u0142j wynik to:"

    iput-object v1, p0, Lengine/touchpanel/TouchPanelManagerWin;->wynik:Ljava/lang/String;

    .line 227
    sget-object v1, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {p2, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 229
    invoke-virtual {p2, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 230
    invoke-virtual {p2, v5}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 231
    iget-object v1, p0, Lengine/touchpanel/TouchPanelManagerWin;->gratulacje:Ljava/lang/String;

    sget v2, Lengine/game/logic/GameManager;->canvasW2:I

    int-to-float v2, v2

    iget-object v3, p0, Lengine/touchpanel/TouchPanelManagerWin;->background:Lengine/touchpanel/ImageElemet;

    iget v3, v3, Lengine/touchpanel/ImageElemet;->pxY:I

    iget-object v4, p0, Lengine/touchpanel/TouchPanelManagerWin;->background:Lengine/touchpanel/ImageElemet;

    iget v4, v4, Lengine/touchpanel/ImageElemet;->pxH:I

    div-int/lit8 v4, v4, 0x4

    add-int/2addr v3, v4

    int-to-float v3, v3

    invoke-virtual {p1, v1, v2, v3, p2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 233
    const/16 v1, 0x42

    const/16 v2, 0x50

    const/16 v3, 0x97

    invoke-static {v1, v2, v3}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    invoke-virtual {p2, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 234
    const/high16 v1, 0x41a00000    # 20.0f

    invoke-virtual {p2, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 235
    iget-object v1, p0, Lengine/touchpanel/TouchPanelManagerWin;->wynik:Ljava/lang/String;

    sget v2, Lengine/game/logic/GameManager;->canvasW2:I

    int-to-float v2, v2

    iget-object v3, p0, Lengine/touchpanel/TouchPanelManagerWin;->background:Lengine/touchpanel/ImageElemet;

    iget v3, v3, Lengine/touchpanel/ImageElemet;->pxY:I

    iget-object v4, p0, Lengine/touchpanel/TouchPanelManagerWin;->background:Lengine/touchpanel/ImageElemet;

    iget v4, v4, Lengine/touchpanel/ImageElemet;->pxH:I

    div-int/lit8 v4, v4, 0x2

    add-int/2addr v3, v4

    int-to-float v3, v3

    invoke-virtual {p1, v1, v2, v3, p2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 237
    invoke-virtual {p2, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 238
    invoke-virtual {p2, v5}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 239
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget v2, p0, Lengine/touchpanel/TouchPanelManagerWin;->wynikPunkty:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    sget v2, Lengine/game/logic/GameManager;->canvasW2:I

    int-to-float v2, v2

    iget-object v3, p0, Lengine/touchpanel/TouchPanelManagerWin;->background:Lengine/touchpanel/ImageElemet;

    iget v3, v3, Lengine/touchpanel/ImageElemet;->pxY:I

    iget-object v4, p0, Lengine/touchpanel/TouchPanelManagerWin;->background:Lengine/touchpanel/ImageElemet;

    iget v4, v4, Lengine/touchpanel/ImageElemet;->pxH:I

    div-int/lit8 v4, v4, 0x2

    add-int/2addr v3, v4

    iget-object v4, p0, Lengine/touchpanel/TouchPanelManagerWin;->background:Lengine/touchpanel/ImageElemet;

    iget v4, v4, Lengine/touchpanel/ImageElemet;->pxH:I

    div-int/lit8 v4, v4, 0x4

    add-int/2addr v3, v4

    int-to-float v3, v3

    invoke-virtual {p1, v1, v2, v3, p2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 242
    return-void

    .line 217
    :cond_0
    iget-object v1, p0, Lengine/touchpanel/TouchPanelManagerWin;->arrElements:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lengine/touchpanel/ImageElemet;

    invoke-virtual {v1, p1, p2}, Lengine/touchpanel/ImageElemet;->meDraw(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V

    .line 216
    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_0

    .line 221
    :cond_1
    iget-object v1, p0, Lengine/touchpanel/TouchPanelManagerWin;->arrButtons:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lengine/touchpanel/ButtonEngine;

    invoke-virtual {v1, p1, p2}, Lengine/touchpanel/ButtonEngine;->meDraw(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V

    .line 220
    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_1
.end method

.method public touch(II)V
    .locals 2
    .param p1, "touchPxX"    # I
    .param p2, "touchPxY"    # I

    .prologue
    .line 246
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v1, p0, Lengine/touchpanel/TouchPanelManagerWin;->arrButtons:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lt v0, v1, :cond_0

    .line 249
    return-void

    .line 247
    :cond_0
    iget-object v1, p0, Lengine/touchpanel/TouchPanelManagerWin;->arrButtons:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lengine/touchpanel/ButtonEngine;

    invoke-virtual {v1, p1, p2}, Lengine/touchpanel/ButtonEngine;->action(II)V

    .line 246
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method public touchPress(II)V
    .locals 2
    .param p1, "touchPxX"    # I
    .param p2, "touchPxY"    # I

    .prologue
    .line 261
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v1, p0, Lengine/touchpanel/TouchPanelManagerWin;->arrButtons:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lt v0, v1, :cond_0

    .line 264
    return-void

    .line 262
    :cond_0
    iget-object v1, p0, Lengine/touchpanel/TouchPanelManagerWin;->arrButtons:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lengine/touchpanel/ButtonEngine;

    invoke-virtual {v1, p1, p2}, Lengine/touchpanel/ButtonEngine;->actionPress(II)V

    .line 261
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method public touchUp(II)V
    .locals 2
    .param p1, "touchPxX"    # I
    .param p2, "touchPxY"    # I

    .prologue
    .line 254
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v1, p0, Lengine/touchpanel/TouchPanelManagerWin;->arrButtons:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lt v0, v1, :cond_0

    .line 257
    return-void

    .line 255
    :cond_0
    iget-object v1, p0, Lengine/touchpanel/TouchPanelManagerWin;->arrButtons:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lengine/touchpanel/ButtonEngine;

    invoke-virtual {v1, p1, p2}, Lengine/touchpanel/ButtonEngine;->actionUp(II)V

    .line 254
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method
