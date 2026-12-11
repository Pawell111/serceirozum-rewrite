.class public Lengine/game/logic/Levels;
.super Ljava/lang/Object;
.source "Levels.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lengine/game/logic/Levels$Level;
    }
.end annotation


# static fields
.field public static levels:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Lengine/game/logic/Levels$Level;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 17
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lengine/game/logic/Levels;->levels:Ljava/util/ArrayList;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .prologue
    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static readLevels(Lorg/json/JSONObject;Landroid/content/Context;)V
    .locals 3
    .param p0, "levels"    # Lorg/json/JSONObject;
    .param p1, "context"    # Landroid/content/Context;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .prologue
    .line 21
    sget-object v2, Lengine/game/logic/Levels;->levels:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    .line 22
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    const-string v2, "Levels"

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-lt v0, v2, :cond_0

    .line 27
    return-void

    .line 24
    :cond_0
    new-instance v1, Lengine/game/logic/Levels$Level;

    const-string v2, "Levels"

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    invoke-virtual {v2, v0}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    invoke-direct {v1, v2, p1}, Lengine/game/logic/Levels$Level;-><init>(Lorg/json/JSONObject;Landroid/content/Context;)V

    .line 25
    .local v1, "level":Lengine/game/logic/Levels$Level;
    sget-object v2, Lengine/game/logic/Levels;->levels:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 22
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method public static unlockByDates()V
    .locals 10

    .prologue
    .line 31
    new-instance v0, Ljava/util/Date;

    invoke-direct {v0}, Ljava/util/Date;-><init>()V

    .line 32
    .local v0, "date":Ljava/util/Date;
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    sget-object v7, Lengine/game/logic/Levels;->levels:Ljava/util/ArrayList;

    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v7

    if-lt v2, v7, :cond_0

    .line 45
    return-void

    .line 34
    :cond_0
    sget-object v7, Lengine/game/logic/Levels;->levels:Ljava/util/ArrayList;

    invoke-virtual {v7, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lengine/game/logic/Levels$Level;

    .line 35
    .local v3, "level":Lengine/game/logic/Levels$Level;
    iget-object v7, v3, Lengine/game/logic/Levels$Level;->start_date:Ljava/lang/String;

    if-eqz v7, :cond_1

    .line 37
    iget-object v7, v3, Lengine/game/logic/Levels$Level;->start_date:Ljava/lang/String;

    const/4 v8, 0x0

    const/4 v9, 0x2

    invoke-virtual {v7, v8, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6

    .line 38
    .local v6, "year":I
    iget-object v7, v3, Lengine/game/logic/Levels$Level;->start_date:Ljava/lang/String;

    const/4 v8, 0x3

    const/4 v9, 0x5

    invoke-virtual {v7, v8, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    .line 39
    .local v4, "month":I
    iget-object v7, v3, Lengine/game/logic/Levels$Level;->start_date:Ljava/lang/String;

    const/4 v8, 0x6

    const/16 v9, 0x8

    invoke-virtual {v7, v8, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    .line 40
    .local v1, "day":I
    new-instance v5, Ljava/util/Date;

    add-int/lit8 v7, v6, 0x64

    add-int/lit8 v8, v4, -0x1

    invoke-direct {v5, v7, v8, v1}, Ljava/util/Date;-><init>(III)V

    .line 41
    .local v5, "startDate":Ljava/util/Date;
    invoke-virtual {v5, v0}, Ljava/util/Date;->compareTo(Ljava/util/Date;)I

    move-result v7

    if-gtz v7, :cond_1

    .line 42
    const/4 v7, 0x1

    iput-boolean v7, v3, Lengine/game/logic/Levels$Level;->active:Z

    .line 32
    .end local v1    # "day":I
    .end local v4    # "month":I
    .end local v5    # "startDate":Ljava/util/Date;
    .end local v6    # "year":I
    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0
.end method
