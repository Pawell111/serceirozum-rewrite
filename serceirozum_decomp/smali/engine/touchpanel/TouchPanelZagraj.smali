.class public Lengine/touchpanel/TouchPanelZagraj;
.super Lengine/touchpanel/TouchPanel;
.source "TouchPanelZagraj.java"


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

.field private count:I

.field private county:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 14
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    const/4 v2, 0x0

    .line 25
    invoke-direct {p0}, Lengine/touchpanel/TouchPanel;-><init>()V

    .line 26
    iput-object p1, p0, Lengine/touchpanel/TouchPanelZagraj;->context:Landroid/content/Context;

    .line 27
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    iput-object v5, p0, Lengine/touchpanel/TouchPanelZagraj;->arrButtons:Ljava/util/ArrayList;

    .line 28
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    iput-object v5, p0, Lengine/touchpanel/TouchPanelZagraj;->arrElements:Ljava/util/ArrayList;

    .line 29
    new-instance v0, Lengine/touchpanel/ImageElemet;

    const v1, 0x7f02005c

    sget v4, Lengine/game/logic/GameManager;->canvasW:I

    sget v5, Lengine/game/logic/GameManager;->canvasH:I

    move v3, v2

    move-object v6, p1

    invoke-direct/range {v0 .. v6}, Lengine/touchpanel/ImageElemet;-><init>(IIIIILandroid/content/Context;)V

    .line 30
    .local v0, "backGround":Lengine/touchpanel/ImageElemet;
    invoke-virtual {v0}, Lengine/touchpanel/ImageElemet;->setCenter()V

    .line 32
    new-instance v13, Lengine/touchpanel/ImageElemet;

    const v5, 0x7f020053

    invoke-direct {v13, v5, v2, v2, p1}, Lengine/touchpanel/ImageElemet;-><init>(IIILandroid/content/Context;)V

    .line 33
    .local v13, "tlo":Lengine/touchpanel/ImageElemet;
    invoke-virtual {v13}, Lengine/touchpanel/ImageElemet;->setCenter()V

    .line 35
    new-instance v1, Lengine/touchpanel/TouchPanelZagraj$1;

    const v3, 0x7f02008e

    const v4, 0x7f02008f

    iget v5, v13, Lengine/touchpanel/ImageElemet;->pxX:I

    iget v6, v13, Lengine/touchpanel/ImageElemet;->pxW:I

    div-int/lit8 v6, v6, 0x2

    add-int/2addr v5, v6

    iget v6, v13, Lengine/touchpanel/ImageElemet;->pxY:I

    iget v7, v13, Lengine/touchpanel/ImageElemet;->pxH:I

    add-int/2addr v6, v7

    add-int/lit8 v6, v6, -0x46

    move-object v2, p0

    move-object v7, p1

    invoke-direct/range {v1 .. v7}, Lengine/touchpanel/TouchPanelZagraj$1;-><init>(Lengine/touchpanel/TouchPanelZagraj;IIIILandroid/content/Context;)V

    .line 42
    .local v1, "ranking":Lengine/touchpanel/ButtonEngine;
    new-instance v2, Lengine/touchpanel/TouchPanelZagraj$2;

    const v4, 0x7f02005b

    const v5, 0x7f02005d

    iget v6, v13, Lengine/touchpanel/ImageElemet;->pxX:I

    add-int/lit8 v6, v6, 0x32

    iget v7, v13, Lengine/touchpanel/ImageElemet;->pxY:I

    iget v8, v13, Lengine/touchpanel/ImageElemet;->pxH:I

    add-int/2addr v7, v8

    add-int/lit8 v7, v7, -0x46

    move-object v3, p0

    move-object v8, p1

    invoke-direct/range {v2 .. v8}, Lengine/touchpanel/TouchPanelZagraj$2;-><init>(Lengine/touchpanel/TouchPanelZagraj;IIIILandroid/content/Context;)V

    .line 50
    .local v2, "menu":Lengine/touchpanel/ButtonEngine;
    new-instance v3, Lengine/touchpanel/TouchPanelZagraj$3;

    const v5, 0x7f02008c

    const v6, 0x7f02008d

    iget v7, v13, Lengine/touchpanel/ImageElemet;->pxX:I

    iget v8, v13, Lengine/touchpanel/ImageElemet;->pxW:I

    add-int/2addr v7, v8

    add-int/lit8 v7, v7, -0x64

    iget v8, v13, Lengine/touchpanel/ImageElemet;->pxY:I

    iget v9, v13, Lengine/touchpanel/ImageElemet;->pxH:I

    add-int/2addr v8, v9

    add-int/lit8 v8, v8, -0x46

    move-object v4, p0

    move-object v9, p1

    invoke-direct/range {v3 .. v9}, Lengine/touchpanel/TouchPanelZagraj$3;-><init>(Lengine/touchpanel/TouchPanelZagraj;IIIILandroid/content/Context;)V

    .line 59
    .local v3, "publikuj":Lengine/touchpanel/ButtonEngine;
    :try_start_0
    new-instance v12, Lorg/json/JSONObject;

    const-string v5, "levels"

    invoke-static {v5, p1}, Lengine/tools/DataStatic;->LoadFile(Ljava/lang/String;Landroid/content/Context;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v12, v5}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 60
    .local v12, "jsonObject":Lorg/json/JSONObject;
    const/4 v5, 0x0

    iput v5, p0, Lengine/touchpanel/TouchPanelZagraj;->count:I

    .line 61
    const/4 v5, 0x0

    iput v5, p0, Lengine/touchpanel/TouchPanelZagraj;->county:I

    .line 62
    const/4 v11, 0x0

    .local v11, "i":I
    :goto_0
    const-string v5, "Levels"

    invoke-virtual {v12, v5}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v5

    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1

    move-result v5

    if-lt v11, v5, :cond_0

    .line 120
    .end local v11    # "i":I
    .end local v12    # "jsonObject":Lorg/json/JSONObject;
    :goto_1
    iget-object v5, p0, Lengine/touchpanel/TouchPanelZagraj;->arrButtons:Ljava/util/ArrayList;

    invoke-virtual {v5, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 121
    iget-object v5, p0, Lengine/touchpanel/TouchPanelZagraj;->arrButtons:Ljava/util/ArrayList;

    invoke-virtual {v5, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 122
    iget-object v5, p0, Lengine/touchpanel/TouchPanelZagraj;->arrButtons:Ljava/util/ArrayList;

    invoke-virtual {v5, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 125
    iget-object v5, p0, Lengine/touchpanel/TouchPanelZagraj;->arrElements:Ljava/util/ArrayList;

    invoke-virtual {v5, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 126
    iget-object v5, p0, Lengine/touchpanel/TouchPanelZagraj;->arrElements:Ljava/util/ArrayList;

    invoke-virtual {v5, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 128
    return-void

    .line 64
    .restart local v11    # "i":I
    .restart local v12    # "jsonObject":Lorg/json/JSONObject;
    :cond_0
    :try_start_1
    const-string v5, "Levels"

    invoke-virtual {v12, v5}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v5

    invoke-virtual {v5, v11}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    const-string v6, "free"

    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v5

    if-nez v5, :cond_2

    .line 69
    new-instance v4, Lengine/touchpanel/ButtonStartGame;

    const v5, 0x7f020023

    const v6, 0x7f020024

    iget v7, v13, Lengine/touchpanel/ImageElemet;->pxX:I

    add-int/lit8 v7, v7, 0x14

    iget v8, v13, Lengine/touchpanel/ImageElemet;->pxY:I

    add-int/lit8 v8, v8, 0x32

    move-object v9, p1

    invoke-direct/range {v4 .. v9}, Lengine/touchpanel/ButtonStartGame;-><init>(IIIILandroid/content/Context;)V

    .line 70
    .local v4, "temp":Lengine/touchpanel/ButtonStartGame;
    iget v5, v13, Lengine/touchpanel/ImageElemet;->pxX:I

    add-int/lit8 v5, v5, 0x14

    iget-object v6, v4, Lengine/touchpanel/ButtonStartGame;->background:Landroid/graphics/Bitmap;

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v6

    add-int/lit8 v6, v6, 0xa

    iget v7, p0, Lengine/touchpanel/TouchPanelZagraj;->count:I

    mul-int/2addr v6, v7

    add-int/2addr v5, v6

    iput v5, v4, Lengine/touchpanel/ButtonStartGame;->pxX:I

    .line 71
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Levels"

    invoke-virtual {v12, v6}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v6

    invoke-virtual {v6, v11}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    const-string v7, "id"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v6

    add-int/lit8 v6, v6, 0x1

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    iput-object v5, v4, Lengine/touchpanel/ButtonStartGame;->text:Ljava/lang/String;

    .line 72
    const-string v5, "Levels"

    invoke-virtual {v12, v5}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v5

    invoke-virtual {v5, v11}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    const-string v6, "id"

    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    iput-object v5, v4, Lengine/touchpanel/ButtonStartGame;->id:Ljava/lang/Integer;

    .line 73
    iget v5, v4, Lengine/touchpanel/ButtonStartGame;->pxX:I

    iget-object v6, v4, Lengine/touchpanel/ButtonStartGame;->background:Landroid/graphics/Bitmap;

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v6

    add-int/2addr v5, v6

    iget v6, v13, Lengine/touchpanel/ImageElemet;->pxX:I

    iget-object v7, v13, Lengine/touchpanel/ImageElemet;->background:Landroid/graphics/Bitmap;

    invoke-virtual {v7}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v7

    add-int/2addr v6, v7

    if-le v5, v6, :cond_1

    .line 76
    const/4 v5, 0x0

    iput v5, p0, Lengine/touchpanel/TouchPanelZagraj;->count:I

    .line 77
    iget v5, v13, Lengine/touchpanel/ImageElemet;->pxX:I

    add-int/lit8 v5, v5, 0x14

    iget-object v6, v4, Lengine/touchpanel/ButtonStartGame;->background:Landroid/graphics/Bitmap;

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v6

    add-int/lit8 v6, v6, 0xa

    iget v7, p0, Lengine/touchpanel/TouchPanelZagraj;->count:I

    mul-int/2addr v6, v7

    add-int/2addr v5, v6

    iput v5, v4, Lengine/touchpanel/ButtonStartGame;->pxX:I

    .line 78
    iget v5, p0, Lengine/touchpanel/TouchPanelZagraj;->county:I

    add-int/lit8 v5, v5, 0x1

    iput v5, p0, Lengine/touchpanel/TouchPanelZagraj;->county:I

    .line 80
    :cond_1
    iget v5, v13, Lengine/touchpanel/ImageElemet;->pxY:I

    add-int/lit8 v5, v5, 0x14

    iget-object v6, v4, Lengine/touchpanel/ButtonStartGame;->background:Landroid/graphics/Bitmap;

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    add-int/lit8 v6, v6, 0x14

    iget v7, p0, Lengine/touchpanel/TouchPanelZagraj;->county:I

    mul-int/2addr v6, v7

    add-int/2addr v5, v6

    iput v5, v4, Lengine/touchpanel/ButtonStartGame;->pxY:I

    .line 81
    iget v5, p0, Lengine/touchpanel/TouchPanelZagraj;->count:I

    add-int/lit8 v5, v5, 0x1

    iput v5, p0, Lengine/touchpanel/TouchPanelZagraj;->count:I

    .line 82
    iget-object v5, p0, Lengine/touchpanel/TouchPanelZagraj;->arrButtons:Ljava/util/ArrayList;

    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 62
    :goto_2
    add-int/lit8 v11, v11, 0x1

    goto/16 :goto_0

    .line 93
    .end local v4    # "temp":Lengine/touchpanel/ButtonStartGame;
    :cond_2
    new-instance v4, Lengine/touchpanel/ButtonStartGame;

    const v5, 0x7f02006b

    const v6, 0x7f02006c

    iget v7, v13, Lengine/touchpanel/ImageElemet;->pxX:I

    add-int/lit8 v7, v7, 0x14

    iget v8, v13, Lengine/touchpanel/ImageElemet;->pxY:I

    add-int/lit8 v8, v8, 0x32

    move-object v9, p1

    invoke-direct/range {v4 .. v9}, Lengine/touchpanel/ButtonStartGame;-><init>(IIIILandroid/content/Context;)V

    .line 94
    .restart local v4    # "temp":Lengine/touchpanel/ButtonStartGame;
    iget v5, v13, Lengine/touchpanel/ImageElemet;->pxX:I

    add-int/lit8 v5, v5, 0x14

    iget-object v6, v4, Lengine/touchpanel/ButtonStartGame;->background:Landroid/graphics/Bitmap;

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v6

    add-int/lit8 v6, v6, 0x14

    iget v7, p0, Lengine/touchpanel/TouchPanelZagraj;->count:I

    mul-int/2addr v6, v7

    add-int/2addr v5, v6

    iput v5, v4, Lengine/touchpanel/ButtonStartGame;->pxX:I

    .line 95
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Levels"

    invoke-virtual {v12, v6}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v6

    invoke-virtual {v6, v11}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    const-string v7, "id"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    iput-object v5, v4, Lengine/touchpanel/ButtonStartGame;->text:Ljava/lang/String;

    .line 96
    const/4 v5, 0x0

    iput-object v5, v4, Lengine/touchpanel/ButtonStartGame;->id:Ljava/lang/Integer;

    .line 97
    iget v5, v4, Lengine/touchpanel/ButtonStartGame;->pxX:I

    iget v6, v4, Lengine/touchpanel/ButtonStartGame;->pxW:I

    add-int/2addr v5, v6

    iget v6, v13, Lengine/touchpanel/ImageElemet;->pxX:I

    iget v7, v13, Lengine/touchpanel/ImageElemet;->pxW:I

    add-int/2addr v6, v7

    if-le v5, v6, :cond_3

    .line 98
    iget v5, v4, Lengine/touchpanel/ButtonStartGame;->pxY:I

    iget v6, v4, Lengine/touchpanel/ButtonStartGame;->pxH:I

    add-int/lit8 v6, v6, 0x14

    add-int/2addr v5, v6

    iput v5, v4, Lengine/touchpanel/ButtonStartGame;->pxY:I

    .line 99
    const/4 v5, -0x1

    iput v5, p0, Lengine/touchpanel/TouchPanelZagraj;->count:I

    .line 101
    :cond_3
    iget v5, p0, Lengine/touchpanel/TouchPanelZagraj;->count:I

    add-int/lit8 v5, v5, 0x1

    iput v5, p0, Lengine/touchpanel/TouchPanelZagraj;->count:I

    .line 102
    iget-object v5, p0, Lengine/touchpanel/TouchPanelZagraj;->arrButtons:Ljava/util/ArrayList;

    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_2

    .line 109
    .end local v4    # "temp":Lengine/touchpanel/ButtonStartGame;
    .end local v11    # "i":I
    .end local v12    # "jsonObject":Lorg/json/JSONObject;
    :catch_0
    move-exception v10

    .line 111
    .local v10, "e":Lorg/json/JSONException;
    invoke-virtual {v10}, Lorg/json/JSONException;->printStackTrace()V

    goto/16 :goto_1

    .line 112
    .end local v10    # "e":Lorg/json/JSONException;
    :catch_1
    move-exception v10

    .line 114
    .local v10, "e":Ljava/io/IOException;
    invoke-virtual {v10}, Ljava/io/IOException;->printStackTrace()V

    goto/16 :goto_1
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V
    .locals 2
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "paint"    # Landroid/graphics/Paint;

    .prologue
    .line 133
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v1, p0, Lengine/touchpanel/TouchPanelZagraj;->arrElements:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lt v0, v1, :cond_0

    .line 137
    const/4 v0, 0x0

    :goto_1
    iget-object v1, p0, Lengine/touchpanel/TouchPanelZagraj;->arrButtons:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lt v0, v1, :cond_1

    .line 141
    return-void

    .line 134
    :cond_0
    iget-object v1, p0, Lengine/touchpanel/TouchPanelZagraj;->arrElements:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lengine/touchpanel/ImageElemet;

    invoke-virtual {v1, p1, p2}, Lengine/touchpanel/ImageElemet;->meDraw(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V

    .line 133
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 138
    :cond_1
    iget-object v1, p0, Lengine/touchpanel/TouchPanelZagraj;->arrButtons:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lengine/touchpanel/ButtonEngine;

    invoke-virtual {v1, p1, p2}, Lengine/touchpanel/ButtonEngine;->meDraw(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V

    .line 137
    add-int/lit8 v0, v0, 0x1

    goto :goto_1
.end method

.method public touch(II)V
    .locals 2
    .param p1, "touchPxX"    # I
    .param p2, "touchPxY"    # I

    .prologue
    .line 145
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v1, p0, Lengine/touchpanel/TouchPanelZagraj;->arrButtons:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lt v0, v1, :cond_0

    .line 149
    return-void

    .line 146
    :cond_0
    iget-object v1, p0, Lengine/touchpanel/TouchPanelZagraj;->arrButtons:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lengine/touchpanel/ButtonEngine;

    invoke-virtual {v1, p1, p2}, Lengine/touchpanel/ButtonEngine;->action(II)V

    .line 145
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method public touchPress(II)V
    .locals 2
    .param p1, "touchPxX"    # I
    .param p2, "touchPxY"    # I

    .prologue
    .line 161
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v1, p0, Lengine/touchpanel/TouchPanelZagraj;->arrButtons:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lt v0, v1, :cond_0

    .line 164
    return-void

    .line 162
    :cond_0
    iget-object v1, p0, Lengine/touchpanel/TouchPanelZagraj;->arrButtons:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lengine/touchpanel/ButtonEngine;

    invoke-virtual {v1, p1, p2}, Lengine/touchpanel/ButtonEngine;->actionPress(II)V

    .line 161
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method public touchUp(II)V
    .locals 2
    .param p1, "touchPxX"    # I
    .param p2, "touchPxY"    # I

    .prologue
    .line 153
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v1, p0, Lengine/touchpanel/TouchPanelZagraj;->arrButtons:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lt v0, v1, :cond_0

    .line 157
    return-void

    .line 154
    :cond_0
    iget-object v1, p0, Lengine/touchpanel/TouchPanelZagraj;->arrButtons:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lengine/touchpanel/ButtonEngine;

    invoke-virtual {v1, p1, p2}, Lengine/touchpanel/ButtonEngine;->actionUp(II)V

    .line 153
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method
