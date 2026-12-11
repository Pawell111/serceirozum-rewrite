.class public Lengine/map/LoadMAP;
.super Ljava/lang/Object;
.source "LoadMAP.java"


# static fields
.field public static final TAG:Ljava/lang/String; = "LoadMAP"

.field private static data:[B

.field public static idForLoading:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getNrH()I
    .locals 2

    .prologue
    .line 147
    sget-object v0, Lengine/map/LoadMAP;->data:[B

    const/4 v1, 0x1

    aget-byte v0, v0, v1

    invoke-static {v0}, Lengine/map/LoadMAP;->unsignedByteToInt(B)I

    move-result v0

    return v0
.end method

.method public static getNrW()I
    .locals 2

    .prologue
    .line 143
    sget-object v0, Lengine/map/LoadMAP;->data:[B

    const/4 v1, 0x0

    aget-byte v0, v0, v1

    invoke-static {v0}, Lengine/map/LoadMAP;->unsignedByteToInt(B)I

    move-result v0

    return v0
.end method

.method public static initMask(II)Ljava/util/ArrayList;
    .locals 23
    .param p0, "w"    # I
    .param p1, "h"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)",
            "Ljava/util/ArrayList",
            "<",
            "Ljava/util/ArrayList",
            "<",
            "Lengine/sprite/Tiled;",
            ">;>;"
        }
    .end annotation

    .prologue
    .line 99
    sget-object v2, Lengine/map/LoadMAP;->data:[B

    const/4 v4, 0x0

    aget-byte v2, v2, v4

    invoke-static {v2}, Lengine/map/LoadMAP;->unsignedByteToInt(B)I

    move-result v21

    .line 100
    .local v21, "wt":I
    sget-object v2, Lengine/map/LoadMAP;->data:[B

    const/4 v4, 0x1

    aget-byte v2, v2, v4

    invoke-static {v2}, Lengine/map/LoadMAP;->unsignedByteToInt(B)I

    move-result v13

    .line 101
    .local v13, "ht":I
    new-instance v20, Ljava/util/ArrayList;

    invoke-direct/range {v20 .. v20}, Ljava/util/ArrayList;-><init>()V

    .line 102
    .local v20, "tiledsVector":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/util/ArrayList<Lengine/sprite/Tiled;>;>;"
    new-instance v18, Ljava/util/ArrayList;

    invoke-direct/range {v18 .. v18}, Ljava/util/ArrayList;-><init>()V

    .line 106
    .local v18, "tempVector":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lengine/sprite/Tiled;>;"
    const-string v19, "MASK#"

    .line 108
    .local v19, "temps":Ljava/lang/String;
    const/16 v16, 0x0

    .line 109
    .local v16, "px":I
    const/16 v17, 0x0

    .line 110
    .local v17, "py":I
    mul-int v2, v21, v13

    add-int/lit8 v22, v2, 0x2

    .local v22, "x":I
    :goto_0
    sget-object v2, Lengine/map/LoadMAP;->data:[B

    array-length v2, v2

    move/from16 v0, v22

    if-lt v0, v2, :cond_0

    .line 139
    return-object v20

    .line 111
    :cond_0
    sget-object v2, Lengine/map/LoadMAP;->data:[B

    aget-byte v2, v2, v22

    invoke-static {v2}, Lengine/map/LoadMAP;->unsignedByteToInt(B)I

    move-result v3

    .line 115
    .local v3, "datax":I
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-static/range {v19 .. v19}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v4, "|"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v19

    .line 116
    new-instance v2, Lengine/sprite/Tiled;

    mul-int v4, v16, p0

    mul-int v5, v17, p1

    const/16 v8, 0xff

    const/4 v9, 0x0

    const/4 v10, 0x0

    move/from16 v6, p0

    move/from16 v7, p1

    invoke-direct/range {v2 .. v10}, Lengine/sprite/Tiled;-><init>(IIIIIIII)V

    move-object/from16 v0, v18

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 118
    const/4 v15, 0x0

    .line 119
    .local v15, "is":Z
    const/4 v14, 0x0

    .local v14, "i":I
    :goto_1
    sget-object v2, Lengine/map/LoadMAP;->idForLoading:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-lt v14, v2, :cond_3

    .line 125
    if-nez v15, :cond_1

    const/4 v2, 0x3

    if-le v3, v2, :cond_1

    .line 127
    sget-object v2, Lengine/map/LoadMAP;->idForLoading:Ljava/util/ArrayList;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 129
    :cond_1
    add-int/lit8 v16, v16, 0x1

    move/from16 v0, v16

    move/from16 v1, v21

    if-ne v0, v1, :cond_2

    .line 130
    new-instance v4, Lengine/sprite/Tiled;

    const/4 v5, 0x4

    mul-int v6, v16, p0

    mul-int v7, v17, p1

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/16 v12, 0xff

    move/from16 v8, p0

    move/from16 v9, p1

    invoke-direct/range {v4 .. v12}, Lengine/sprite/Tiled;-><init>(IIIIIIII)V

    move-object/from16 v0, v18

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 131
    move-object/from16 v0, v20

    move-object/from16 v1, v18

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 132
    new-instance v18, Ljava/util/ArrayList;

    .end local v18    # "tempVector":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lengine/sprite/Tiled;>;"
    invoke-direct/range {v18 .. v18}, Ljava/util/ArrayList;-><init>()V

    .line 133
    .restart local v18    # "tempVector":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lengine/sprite/Tiled;>;"
    const/16 v16, 0x0

    .line 134
    add-int/lit8 v17, v17, 0x1

    .line 110
    :cond_2
    add-int/lit8 v22, v22, 0x1

    goto/16 :goto_0

    .line 120
    :cond_3
    sget-object v2, Lengine/map/LoadMAP;->idForLoading:Ljava/util/ArrayList;

    invoke-virtual {v2, v14}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-ne v2, v3, :cond_4

    .line 121
    const/4 v15, 0x1

    .line 119
    :cond_4
    add-int/lit8 v14, v14, 0x1

    goto :goto_1
.end method

.method public static initTileds(II)Ljava/util/ArrayList;
    .locals 18
    .param p0, "w"    # I
    .param p1, "h"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)",
            "Ljava/util/ArrayList",
            "<",
            "Ljava/util/ArrayList",
            "<",
            "Lengine/sprite/Tiled;",
            ">;>;"
        }
    .end annotation

    .prologue
    .line 57
    sget-object v1, Lengine/map/LoadMAP;->data:[B

    const/4 v3, 0x0

    aget-byte v1, v1, v3

    invoke-static {v1}, Lengine/map/LoadMAP;->unsignedByteToInt(B)I

    move-result v16

    .line 58
    .local v16, "wt":I
    sget-object v1, Lengine/map/LoadMAP;->data:[B

    const/4 v3, 0x1

    aget-byte v1, v1, v3

    invoke-static {v1}, Lengine/map/LoadMAP;->unsignedByteToInt(B)I

    move-result v10

    .line 59
    .local v10, "ht":I
    new-instance v15, Ljava/util/ArrayList;

    invoke-direct {v15}, Ljava/util/ArrayList;-><init>()V

    .line 60
    .local v15, "tiledsVector":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/util/ArrayList<Lengine/sprite/Tiled;>;>;"
    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13}, Ljava/util/ArrayList;-><init>()V

    .line 62
    .local v13, "tempVector":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lengine/sprite/Tiled;>;"
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    sput-object v1, Lengine/map/LoadMAP;->idForLoading:Ljava/util/ArrayList;

    .line 65
    const-string v14, "TILED#"

    .line 66
    .local v14, "temps":Ljava/lang/String;
    const/4 v11, 0x0

    .line 67
    .local v11, "px":I
    const/4 v12, 0x0

    .line 68
    .local v12, "py":I
    const/16 v17, 0x2

    .local v17, "x":I
    :goto_0
    mul-int v1, v16, v10

    add-int/lit8 v1, v1, 0x2

    move/from16 v0, v17

    if-lt v0, v1, :cond_0

    .line 95
    return-object v15

    .line 70
    :cond_0
    sget-object v1, Lengine/map/LoadMAP;->data:[B

    aget-byte v1, v1, v17

    invoke-static {v1}, Lengine/map/LoadMAP;->unsignedByteToInt(B)I

    move-result v2

    .line 71
    .local v2, "datax":I
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-static {v14}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v3, "|"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    .line 73
    new-instance v1, Lengine/sprite/Tiled;

    mul-int v3, v11, p0

    mul-int v4, v12, p1

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/16 v9, 0xff

    move/from16 v5, p0

    move/from16 v6, p1

    invoke-direct/range {v1 .. v9}, Lengine/sprite/Tiled;-><init>(IIIIIIII)V

    invoke-virtual {v13, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 75
    add-int/lit8 v11, v11, 0x1

    move/from16 v0, v16

    if-ne v11, v0, :cond_1

    .line 76
    invoke-virtual {v15, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 77
    new-instance v13, Ljava/util/ArrayList;

    .end local v13    # "tempVector":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lengine/sprite/Tiled;>;"
    invoke-direct {v13}, Ljava/util/ArrayList;-><init>()V

    .line 78
    .restart local v13    # "tempVector":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lengine/sprite/Tiled;>;"
    const/4 v11, 0x0

    .line 79
    add-int/lit8 v12, v12, 0x1

    .line 68
    :cond_1
    add-int/lit8 v17, v17, 0x1

    goto :goto_0
.end method

.method public static loadMAP(Ljava/lang/String;Landroid/content/Context;)V
    .locals 6
    .param p0, "fileName"    # Ljava/lang/String;
    .param p1, "context"    # Landroid/content/Context;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 21
    const/4 v2, 0x0

    .line 23
    .local v2, "iS":Ljava/io/InputStream;
    :try_start_0
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/res/Resources;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v5

    invoke-virtual {v5, p0}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v2

    .line 29
    :goto_0
    if-nez v2, :cond_0

    .line 30
    invoke-virtual {p1, p0}, Landroid/content/Context;->openFileInput(Ljava/lang/String;)Ljava/io/FileInputStream;

    move-result-object v2

    .line 34
    :cond_0
    const/high16 v5, 0x80000

    new-array v3, v5, [B

    .line 37
    .local v3, "readBuf":[B
    :try_start_1
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 39
    .local v0, "bout":Ljava/io/ByteArrayOutputStream;
    invoke-virtual {v2, v3}, Ljava/io/InputStream;->read([B)I

    move-result v4

    .line 40
    .local v4, "readCnt":I
    :goto_1
    if-gtz v4, :cond_1

    .line 45
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    .line 47
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v5

    sput-object v5, Lengine/map/LoadMAP;->data:[B
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 53
    .end local v0    # "bout":Ljava/io/ByteArrayOutputStream;
    .end local v4    # "readCnt":I
    :goto_2
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    .line 54
    return-void

    .line 24
    .end local v3    # "readBuf":[B
    :catch_0
    move-exception v1

    .line 25
    .local v1, "e":Ljava/lang/Exception;
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_0

    .line 41
    .end local v1    # "e":Ljava/lang/Exception;
    .restart local v0    # "bout":Ljava/io/ByteArrayOutputStream;
    .restart local v3    # "readBuf":[B
    .restart local v4    # "readCnt":I
    :cond_1
    const/4 v5, 0x0

    :try_start_2
    invoke-virtual {v0, v3, v5, v4}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 42
    invoke-virtual {v2, v3}, Ljava/io/InputStream;->read([B)I
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    move-result v4

    goto :goto_1

    .line 48
    .end local v0    # "bout":Ljava/io/ByteArrayOutputStream;
    .end local v4    # "readCnt":I
    :catch_1
    move-exception v1

    .line 50
    .restart local v1    # "e":Ljava/lang/Exception;
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_2
.end method

.method public static unsignedByteToInt(B)I
    .locals 1
    .param p0, "b"    # B

    .prologue
    .line 151
    and-int/lit16 v0, p0, 0xff

    return v0
.end method
