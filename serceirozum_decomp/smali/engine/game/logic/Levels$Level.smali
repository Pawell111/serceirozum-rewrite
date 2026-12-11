.class public Lengine/game/logic/Levels$Level;
.super Ljava/lang/Object;
.source "Levels.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lengine/game/logic/Levels;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Level"
.end annotation


# instance fields
.field public active:Z

.field public bougth:Z

.field public free:Z

.field public id:I

.field public link:Ljava/lang/String;

.field public name:Ljava/lang/String;

.field public start_date:Ljava/lang/String;

.field public wynik:I


# direct methods
.method public constructor <init>(Lorg/json/JSONObject;Landroid/content/Context;)V
    .locals 11
    .param p1, "level"    # Lorg/json/JSONObject;
    .param p2, "context"    # Landroid/content/Context;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .prologue
    const/4 v8, 0x0

    const/4 v7, 0x1

    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 59
    const-string v6, "id"

    invoke-virtual {p1, v6}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v6

    iput v6, p0, Lengine/game/logic/Levels$Level;->id:I

    .line 60
    const-string v6, "name"

    invoke-virtual {p1, v6}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, p0, Lengine/game/logic/Levels$Level;->name:Ljava/lang/String;

    .line 61
    const-string v6, "link"

    invoke-virtual {p1, v6}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, p0, Lengine/game/logic/Levels$Level;->link:Ljava/lang/String;

    .line 62
    const-string v6, "free"

    invoke-virtual {p1, v6}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v6

    if-ne v6, v7, :cond_3

    move v6, v7

    :goto_0
    iput-boolean v6, p0, Lengine/game/logic/Levels$Level;->free:Z

    .line 63
    const-string v6, "start_date"

    invoke-virtual {p1, v6}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_4

    const/4 v6, 0x0

    :goto_1
    iput-object v6, p0, Lengine/game/logic/Levels$Level;->start_date:Ljava/lang/String;

    .line 64
    const-string v6, "wynik"

    invoke-virtual {p1, v6}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_5

    const/4 v6, -0x1

    :goto_2
    iput v6, p0, Lengine/game/logic/Levels$Level;->wynik:I

    .line 65
    const-string v6, "bougth"

    invoke-virtual {p1, v6}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v6

    if-ne v6, v7, :cond_6

    move v6, v7

    :goto_3
    iput-boolean v6, p0, Lengine/game/logic/Levels$Level;->bougth:Z

    .line 66
    const-string v6, "active"

    invoke-virtual {p1, v6}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v6

    if-ne v6, v7, :cond_7

    :goto_4
    iput-boolean v7, p0, Lengine/game/logic/Levels$Level;->active:Z

    .line 68
    const/4 v4, 0x0

    .line 69
    .local v4, "result":Ljava/lang/String;
    const/4 v3, 0x0

    .line 70
    .local v3, "fis":Ljava/io/FileInputStream;
    const/4 v0, 0x0

    .line 73
    .local v0, "dis":Ljava/io/DataInputStream;
    :try_start_0
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "status"

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v7, p0, Lengine/game/logic/Levels$Level;->id:I

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p2, v6}, Landroid/content/Context;->openFileInput(Ljava/lang/String;)Ljava/io/FileInputStream;

    move-result-object v3

    .line 74
    new-instance v1, Ljava/io/DataInputStream;

    invoke-direct {v1, v3}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_4
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 75
    .end local v0    # "dis":Ljava/io/DataInputStream;
    .local v1, "dis":Ljava/io/DataInputStream;
    :try_start_1
    invoke-virtual {v1}, Ljava/io/DataInputStream;->readUTF()Ljava/lang/String;
    :try_end_1
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_1} :catch_a
    .catch Ljava/io/FileNotFoundException; {:try_start_1 .. :try_end_1} :catch_9
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_8
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    move-result-object v4

    .line 85
    if-eqz v1, :cond_0

    .line 86
    :try_start_2
    invoke-virtual {v1}, Ljava/io/DataInputStream;->close()V

    .line 87
    :cond_0
    if-eqz v3, :cond_e

    .line 88
    invoke-virtual {v3}, Ljava/io/FileInputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_6

    move-object v0, v1

    .line 94
    .end local v1    # "dis":Ljava/io/DataInputStream;
    .restart local v0    # "dis":Ljava/io/DataInputStream;
    :cond_1
    :goto_5
    if-eqz v4, :cond_2

    .line 96
    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    .line 97
    .local v5, "wynikLokalny":I
    iget v6, p0, Lengine/game/logic/Levels$Level;->wynik:I

    if-le v5, v6, :cond_2

    .line 99
    iget-boolean v6, p0, Lengine/game/logic/Levels$Level;->free:Z

    if-eqz v6, :cond_d

    .line 100
    iput v8, p0, Lengine/game/logic/Levels$Level;->wynik:I

    .line 105
    .end local v5    # "wynikLokalny":I
    :cond_2
    :goto_6
    return-void

    .end local v0    # "dis":Ljava/io/DataInputStream;
    .end local v3    # "fis":Ljava/io/FileInputStream;
    .end local v4    # "result":Ljava/lang/String;
    :cond_3
    move v6, v8

    .line 62
    goto :goto_0

    .line 63
    :cond_4
    const-string v6, "start_date"

    invoke-virtual {p1, v6}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const/4 v9, 0x2

    const/16 v10, 0xa

    invoke-virtual {v6, v9, v10}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    goto :goto_1

    .line 64
    :cond_5
    const-string v6, "wynik"

    invoke-virtual {p1, v6}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v6

    goto :goto_2

    :cond_6
    move v6, v8

    .line 65
    goto :goto_3

    :cond_7
    move v7, v8

    .line 66
    goto :goto_4

    .line 76
    .restart local v0    # "dis":Ljava/io/DataInputStream;
    .restart local v3    # "fis":Ljava/io/FileInputStream;
    .restart local v4    # "result":Ljava/lang/String;
    :catch_0
    move-exception v2

    .line 77
    .local v2, "e":Ljava/lang/NumberFormatException;
    :goto_7
    :try_start_3
    invoke-virtual {v2}, Ljava/lang/NumberFormatException;->printStackTrace()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 85
    if-eqz v0, :cond_8

    .line 86
    :try_start_4
    invoke-virtual {v0}, Ljava/io/DataInputStream;->close()V

    .line 87
    :cond_8
    if-eqz v3, :cond_1

    .line 88
    invoke-virtual {v3}, Ljava/io/FileInputStream;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_1

    goto :goto_5

    .line 89
    :catch_1
    move-exception v6

    goto :goto_5

    .line 79
    .end local v2    # "e":Ljava/lang/NumberFormatException;
    :catch_2
    move-exception v2

    .line 80
    .local v2, "e":Ljava/io/FileNotFoundException;
    :goto_8
    :try_start_5
    invoke-virtual {v2}, Ljava/io/FileNotFoundException;->printStackTrace()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 85
    if-eqz v0, :cond_9

    .line 86
    :try_start_6
    invoke-virtual {v0}, Ljava/io/DataInputStream;->close()V

    .line 87
    :cond_9
    if-eqz v3, :cond_1

    .line 88
    invoke-virtual {v3}, Ljava/io/FileInputStream;->close()V
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_3

    goto :goto_5

    .line 89
    :catch_3
    move-exception v6

    goto :goto_5

    .line 81
    .end local v2    # "e":Ljava/io/FileNotFoundException;
    :catch_4
    move-exception v2

    .line 82
    .local v2, "e":Ljava/io/IOException;
    :goto_9
    :try_start_7
    invoke-virtual {v2}, Ljava/io/IOException;->printStackTrace()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    .line 85
    if-eqz v0, :cond_a

    .line 86
    :try_start_8
    invoke-virtual {v0}, Ljava/io/DataInputStream;->close()V

    .line 87
    :cond_a
    if-eqz v3, :cond_1

    .line 88
    invoke-virtual {v3}, Ljava/io/FileInputStream;->close()V
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_5

    goto :goto_5

    .line 89
    :catch_5
    move-exception v6

    goto :goto_5

    .line 83
    .end local v2    # "e":Ljava/io/IOException;
    :catchall_0
    move-exception v6

    .line 85
    :goto_a
    if-eqz v0, :cond_b

    .line 86
    :try_start_9
    invoke-virtual {v0}, Ljava/io/DataInputStream;->close()V

    .line 87
    :cond_b
    if-eqz v3, :cond_c

    .line 88
    invoke-virtual {v3}, Ljava/io/FileInputStream;->close()V
    :try_end_9
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_9} :catch_7

    .line 93
    :cond_c
    :goto_b
    throw v6

    .line 89
    .end local v0    # "dis":Ljava/io/DataInputStream;
    .restart local v1    # "dis":Ljava/io/DataInputStream;
    :catch_6
    move-exception v6

    move-object v0, v1

    .end local v1    # "dis":Ljava/io/DataInputStream;
    .restart local v0    # "dis":Ljava/io/DataInputStream;
    goto :goto_5

    .line 102
    .restart local v5    # "wynikLokalny":I
    :cond_d
    iput v5, p0, Lengine/game/logic/Levels$Level;->wynik:I

    goto :goto_6

    .line 89
    .end local v5    # "wynikLokalny":I
    :catch_7
    move-exception v7

    goto :goto_b

    .line 83
    .end local v0    # "dis":Ljava/io/DataInputStream;
    .restart local v1    # "dis":Ljava/io/DataInputStream;
    :catchall_1
    move-exception v6

    move-object v0, v1

    .end local v1    # "dis":Ljava/io/DataInputStream;
    .restart local v0    # "dis":Ljava/io/DataInputStream;
    goto :goto_a

    .line 81
    .end local v0    # "dis":Ljava/io/DataInputStream;
    .restart local v1    # "dis":Ljava/io/DataInputStream;
    :catch_8
    move-exception v2

    move-object v0, v1

    .end local v1    # "dis":Ljava/io/DataInputStream;
    .restart local v0    # "dis":Ljava/io/DataInputStream;
    goto :goto_9

    .line 79
    .end local v0    # "dis":Ljava/io/DataInputStream;
    .restart local v1    # "dis":Ljava/io/DataInputStream;
    :catch_9
    move-exception v2

    move-object v0, v1

    .end local v1    # "dis":Ljava/io/DataInputStream;
    .restart local v0    # "dis":Ljava/io/DataInputStream;
    goto :goto_8

    .line 76
    .end local v0    # "dis":Ljava/io/DataInputStream;
    .restart local v1    # "dis":Ljava/io/DataInputStream;
    :catch_a
    move-exception v2

    move-object v0, v1

    .end local v1    # "dis":Ljava/io/DataInputStream;
    .restart local v0    # "dis":Ljava/io/DataInputStream;
    goto :goto_7

    .end local v0    # "dis":Ljava/io/DataInputStream;
    .restart local v1    # "dis":Ljava/io/DataInputStream;
    :cond_e
    move-object v0, v1

    .end local v1    # "dis":Ljava/io/DataInputStream;
    .restart local v0    # "dis":Ljava/io/DataInputStream;
    goto :goto_5
.end method
