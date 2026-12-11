.class public Lengine/game/RootAdapter;
.super Landroid/widget/ArrayAdapter;
.source "RootAdapter.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/widget/ArrayAdapter",
        "<",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation


# instance fields
.field private context:Landroid/content/Context;

.field private idviewInImage:Ljava/lang/Integer;

.field private idviewString:[Ljava/lang/Integer;

.field private image:[Landroid/graphics/Bitmap;

.field private imageBig:[Landroid/graphics/Bitmap;

.field private imageName:[Ljava/lang/String;

.field private items:[Ljava/lang/String;

.field private jsonKey:Ljava/lang/String;

.field private jsonObject:Lorg/json/JSONObject;

.field private jsonValKeyString:[[Ljava/lang/String;

.field private layoutId:I

.field private selected:[Ljava/lang/Integer;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/Integer;[Ljava/lang/String;Lorg/json/JSONObject;Ljava/lang/String;[[Ljava/lang/String;[Ljava/lang/Integer;Ljava/lang/Integer;[Ljava/lang/Integer;)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "layoutId"    # Ljava/lang/Integer;
    .param p3, "items"    # [Ljava/lang/String;
    .param p4, "jsonObject"    # Lorg/json/JSONObject;
    .param p5, "jsonKey"    # Ljava/lang/String;
    .param p6, "jsonValKeyString"    # [[Ljava/lang/String;
    .param p7, "idviewString"    # [Ljava/lang/Integer;
    .param p8, "idviewInImage"    # Ljava/lang/Integer;
    .param p9, "selected"    # [Ljava/lang/Integer;

    .prologue
    const/4 v1, 0x0

    .line 32
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-direct {p0, p1, v0, p3}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    .line 16
    iput-object v1, p0, Lengine/game/RootAdapter;->context:Landroid/content/Context;

    .line 17
    iput-object v1, p0, Lengine/game/RootAdapter;->items:[Ljava/lang/String;

    .line 18
    const/4 v0, 0x0

    iput v0, p0, Lengine/game/RootAdapter;->layoutId:I

    .line 19
    iput-object v1, p0, Lengine/game/RootAdapter;->jsonObject:Lorg/json/JSONObject;

    .line 20
    iput-object v1, p0, Lengine/game/RootAdapter;->jsonKey:Ljava/lang/String;

    .line 21
    iput-object v1, p0, Lengine/game/RootAdapter;->jsonValKeyString:[[Ljava/lang/String;

    .line 23
    iput-object v1, p0, Lengine/game/RootAdapter;->image:[Landroid/graphics/Bitmap;

    .line 24
    iput-object v1, p0, Lengine/game/RootAdapter;->imageBig:[Landroid/graphics/Bitmap;

    .line 25
    iput-object v1, p0, Lengine/game/RootAdapter;->imageName:[Ljava/lang/String;

    .line 26
    iput-object v1, p0, Lengine/game/RootAdapter;->idviewInImage:Ljava/lang/Integer;

    .line 27
    iput-object v1, p0, Lengine/game/RootAdapter;->selected:[Ljava/lang/Integer;

    .line 33
    iput-object p1, p0, Lengine/game/RootAdapter;->context:Landroid/content/Context;

    .line 34
    iput-object p3, p0, Lengine/game/RootAdapter;->items:[Ljava/lang/String;

    .line 35
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, p0, Lengine/game/RootAdapter;->layoutId:I

    .line 36
    iput-object p4, p0, Lengine/game/RootAdapter;->jsonObject:Lorg/json/JSONObject;

    .line 37
    iput-object p5, p0, Lengine/game/RootAdapter;->jsonKey:Ljava/lang/String;

    .line 38
    iput-object p6, p0, Lengine/game/RootAdapter;->jsonValKeyString:[[Ljava/lang/String;

    .line 39
    iput-object p7, p0, Lengine/game/RootAdapter;->idviewString:[Ljava/lang/Integer;

    .line 40
    iput-object p8, p0, Lengine/game/RootAdapter;->idviewInImage:Ljava/lang/Integer;

    .line 41
    iput-object p9, p0, Lengine/game/RootAdapter;->selected:[Ljava/lang/Integer;

    .line 43
    return-void
.end method


# virtual methods
.method public getBitmap(I)Landroid/graphics/Bitmap;
    .locals 1
    .param p1, "id"    # I

    .prologue
    .line 155
    iget-object v0, p0, Lengine/game/RootAdapter;->image:[Landroid/graphics/Bitmap;

    aget-object v0, v0, p1

    return-object v0
.end method

.method public getBitmapBig(I)Landroid/graphics/Bitmap;
    .locals 1
    .param p1, "id"    # I

    .prologue
    .line 159
    iget-object v0, p0, Lengine/game/RootAdapter;->imageBig:[Landroid/graphics/Bitmap;

    aget-object v0, v0, p1

    return-object v0
.end method

.method public getBitmapBig()[Landroid/graphics/Bitmap;
    .locals 1

    .prologue
    .line 163
    iget-object v0, p0, Lengine/game/RootAdapter;->imageBig:[Landroid/graphics/Bitmap;

    return-object v0
.end method

.method public getBitmapName(I)Ljava/lang/String;
    .locals 1
    .param p1, "id"    # I

    .prologue
    .line 167
    iget-object v0, p0, Lengine/game/RootAdapter;->imageName:[Ljava/lang/String;

    aget-object v0, v0, p1

    return-object v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 11
    .param p1, "position"    # I
    .param p2, "convertView"    # Landroid/view/View;
    .param p3, "parent"    # Landroid/view/ViewGroup;

    .prologue
    .line 59
    move-object v3, p2

    .line 61
    .local v3, "row":Landroid/view/View;
    if-nez v3, :cond_0

    .line 62
    iget-object v8, p0, Lengine/game/RootAdapter;->context:Landroid/content/Context;

    iget v9, p0, Lengine/game/RootAdapter;->layoutId:I

    const/4 v10, 0x0

    invoke-static {v8, v9, v10}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v3

    .line 64
    :cond_0
    const-string v4, ""

    .line 65
    .local v4, "temp":Ljava/lang/String;
    const-string v7, ""

    .line 66
    .local v7, "znak":Ljava/lang/String;
    iget-object v8, p0, Lengine/game/RootAdapter;->jsonKey:Ljava/lang/String;

    if-eqz v8, :cond_2

    const/4 v8, 0x1

    :goto_0
    iget-object v9, p0, Lengine/game/RootAdapter;->jsonObject:Lorg/json/JSONObject;

    if-eqz v9, :cond_3

    const/4 v9, 0x1

    :goto_1
    and-int/2addr v9, v8

    iget-object v8, p0, Lengine/game/RootAdapter;->jsonValKeyString:[[Ljava/lang/String;

    if-eqz v8, :cond_4

    const/4 v8, 0x1

    :goto_2
    and-int/2addr v9, v8

    .line 67
    iget-object v8, p0, Lengine/game/RootAdapter;->idviewString:[Ljava/lang/Integer;

    if-eqz v8, :cond_5

    const/4 v8, 0x1

    :goto_3
    and-int/2addr v8, v9

    if-eqz v8, :cond_9

    .line 69
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_4
    iget-object v8, p0, Lengine/game/RootAdapter;->jsonValKeyString:[[Ljava/lang/String;

    array-length v8, v8

    if-lt v1, v8, :cond_6

    .line 101
    .end local v1    # "i":I
    :goto_5
    iget-object v8, p0, Lengine/game/RootAdapter;->idviewInImage:Ljava/lang/Integer;

    if-eqz v8, :cond_1

    .line 102
    iget-object v8, p0, Lengine/game/RootAdapter;->idviewInImage:Ljava/lang/Integer;

    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v8

    invoke-virtual {v3, v8}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ImageView;

    .line 103
    .local v2, "ico":Landroid/widget/ImageView;
    iget-object v8, p0, Lengine/game/RootAdapter;->image:[Landroid/graphics/Bitmap;

    aget-object v8, v8, p1

    invoke-virtual {v2, v8}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 106
    .end local v2    # "ico":Landroid/widget/ImageView;
    :cond_1
    return-object v3

    .line 66
    :cond_2
    const/4 v8, 0x0

    goto :goto_0

    :cond_3
    const/4 v9, 0x0

    goto :goto_1

    :cond_4
    const/4 v8, 0x0

    goto :goto_2

    .line 67
    :cond_5
    const/4 v8, 0x0

    goto :goto_3

    .line 70
    .restart local v1    # "i":I
    :cond_6
    iget-object v8, p0, Lengine/game/RootAdapter;->idviewString:[Ljava/lang/Integer;

    aget-object v8, v8, v1

    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v8

    invoke-virtual {v3, v8}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/TextView;

    .line 71
    .local v5, "val":Landroid/widget/TextView;
    const-string v4, ""

    .line 72
    iget-object v8, p0, Lengine/game/RootAdapter;->jsonValKeyString:[[Ljava/lang/String;

    aget-object v8, v8, v1

    array-length v8, v8

    const/4 v9, 0x1

    if-le v8, v9, :cond_7

    .line 73
    const-string v7, ", "

    .line 77
    :goto_6
    const/4 v6, 0x0

    .local v6, "x":I
    :goto_7
    iget-object v8, p0, Lengine/game/RootAdapter;->jsonValKeyString:[[Ljava/lang/String;

    aget-object v8, v8, v1

    array-length v8, v8

    if-lt v6, v8, :cond_8

    .line 88
    invoke-virtual {v5, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 69
    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    .line 75
    .end local v6    # "x":I
    :cond_7
    const-string v7, ""

    goto :goto_6

    .line 79
    .restart local v6    # "x":I
    :cond_8
    :try_start_0
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v9, p0, Lengine/game/RootAdapter;->jsonObject:Lorg/json/JSONObject;

    iget-object v10, p0, Lengine/game/RootAdapter;->jsonKey:Ljava/lang/String;

    invoke-virtual {v9, v10}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v9

    .line 80
    invoke-virtual {v9, p1}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v9

    .line 81
    iget-object v10, p0, Lengine/game/RootAdapter;->jsonValKeyString:[[Ljava/lang/String;

    aget-object v10, v10, v1

    aget-object v10, v10, v6

    invoke-virtual {v9, v10}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    .line 79
    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v4

    .line 77
    :goto_8
    add-int/lit8 v6, v6, 0x1

    goto :goto_7

    .line 83
    :catch_0
    move-exception v0

    .line 84
    .local v0, "e":Lorg/json/JSONException;
    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    goto :goto_8

    .line 92
    .end local v0    # "e":Lorg/json/JSONException;
    .end local v1    # "i":I
    .end local v5    # "val":Landroid/widget/TextView;
    .end local v6    # "x":I
    :cond_9
    iget-object v8, p0, Lengine/game/RootAdapter;->idviewString:[Ljava/lang/Integer;

    const/4 v9, 0x0

    aget-object v8, v8, v9

    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v8

    invoke-virtual {v3, v8}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/TextView;

    .line 93
    .restart local v5    # "val":Landroid/widget/TextView;
    iget-object v8, p0, Lengine/game/RootAdapter;->items:[Ljava/lang/String;

    aget-object v8, v8, p1

    invoke-virtual {v5, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_5
.end method

.method public removeBitmap(Ljava/lang/Integer;)V
    .locals 7
    .param p1, "id"    # Ljava/lang/Integer;

    .prologue
    const/4 v6, 0x0

    .line 126
    iget-object v1, p0, Lengine/game/RootAdapter;->image:[Landroid/graphics/Bitmap;

    .line 127
    .local v1, "imageTemp":[Landroid/graphics/Bitmap;
    iget-object v2, p0, Lengine/game/RootAdapter;->imageBig:[Landroid/graphics/Bitmap;

    .line 128
    .local v2, "imageTempBig":[Landroid/graphics/Bitmap;
    iget-object v3, p0, Lengine/game/RootAdapter;->imageName:[Ljava/lang/String;

    .line 130
    .local v3, "imageTempName":[Ljava/lang/String;
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v4, p0, Lengine/game/RootAdapter;->image:[Landroid/graphics/Bitmap;

    array-length v4, v4

    if-lt v0, v4, :cond_0

    .line 148
    return-void

    .line 131
    :cond_0
    iget-object v4, p0, Lengine/game/RootAdapter;->image:[Landroid/graphics/Bitmap;

    array-length v4, v4

    add-int/lit8 v4, v4, -0x1

    if-eq v0, v4, :cond_2

    .line 132
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v4

    if-lt v0, v4, :cond_1

    .line 133
    iget-object v4, p0, Lengine/game/RootAdapter;->image:[Landroid/graphics/Bitmap;

    add-int/lit8 v5, v0, 0x1

    aget-object v5, v1, v5

    aput-object v5, v4, v0

    .line 134
    iget-object v4, p0, Lengine/game/RootAdapter;->imageBig:[Landroid/graphics/Bitmap;

    add-int/lit8 v5, v0, 0x1

    aget-object v5, v2, v5

    aput-object v5, v4, v0

    .line 135
    iget-object v4, p0, Lengine/game/RootAdapter;->imageName:[Ljava/lang/String;

    add-int/lit8 v5, v0, 0x1

    aget-object v5, v3, v5

    aput-object v5, v4, v0

    .line 130
    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 137
    :cond_1
    iget-object v4, p0, Lengine/game/RootAdapter;->image:[Landroid/graphics/Bitmap;

    aget-object v5, v1, v0

    aput-object v5, v4, v0

    .line 138
    iget-object v4, p0, Lengine/game/RootAdapter;->imageBig:[Landroid/graphics/Bitmap;

    aget-object v5, v2, v0

    aput-object v5, v4, v0

    .line 139
    iget-object v4, p0, Lengine/game/RootAdapter;->imageName:[Ljava/lang/String;

    aget-object v5, v3, v0

    aput-object v5, v4, v0

    goto :goto_1

    .line 142
    :cond_2
    iget-object v4, p0, Lengine/game/RootAdapter;->image:[Landroid/graphics/Bitmap;

    aput-object v6, v4, v0

    .line 143
    iget-object v4, p0, Lengine/game/RootAdapter;->imageBig:[Landroid/graphics/Bitmap;

    aput-object v6, v4, v0

    .line 144
    iget-object v4, p0, Lengine/game/RootAdapter;->imageName:[Ljava/lang/String;

    aput-object v6, v4, v0

    goto :goto_1
.end method

.method public setBitmap(Ljava/lang/Integer;Landroid/graphics/Bitmap;)V
    .locals 2
    .param p1, "id"    # Ljava/lang/Integer;
    .param p2, "bitmap"    # Landroid/graphics/Bitmap;

    .prologue
    .line 121
    iget-object v0, p0, Lengine/game/RootAdapter;->image:[Landroid/graphics/Bitmap;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    aput-object p2, v0, v1

    .line 122
    return-void
.end method

.method public setBitmap(Ljava/lang/Integer;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;Ljava/lang/String;)V
    .locals 2
    .param p1, "id"    # Ljava/lang/Integer;
    .param p2, "bitmap"    # Landroid/graphics/Bitmap;
    .param p3, "bitmapBig"    # Landroid/graphics/Bitmap;
    .param p4, "name"    # Ljava/lang/String;

    .prologue
    .line 112
    iget-object v0, p0, Lengine/game/RootAdapter;->image:[Landroid/graphics/Bitmap;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    aput-object p2, v0, v1

    .line 113
    iget-object v0, p0, Lengine/game/RootAdapter;->imageBig:[Landroid/graphics/Bitmap;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    aput-object p3, v0, v1

    .line 114
    iget-object v0, p0, Lengine/game/RootAdapter;->imageName:[Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    aput-object p4, v0, v1

    .line 116
    return-void
.end method

.method public setItem([Ljava/lang/String;)V
    .locals 0
    .param p1, "items"    # [Ljava/lang/String;

    .prologue
    .line 50
    invoke-virtual {p0, p1}, Lengine/game/RootAdapter;->setItem([Ljava/lang/String;)V

    .line 51
    return-void
.end method

.method public setJsonObject(Lorg/json/JSONObject;)V
    .locals 0
    .param p1, "jsonObject"    # Lorg/json/JSONObject;

    .prologue
    .line 46
    iput-object p1, p0, Lengine/game/RootAdapter;->jsonObject:Lorg/json/JSONObject;

    .line 47
    return-void
.end method

.method public setSelected(I)V
    .locals 0
    .param p1, "id"    # I

    .prologue
    .line 152
    return-void
.end method

.method public setType(Lorg/json/JSONObject;)V
    .locals 0
    .param p1, "jsonObject"    # Lorg/json/JSONObject;

    .prologue
    .line 54
    iput-object p1, p0, Lengine/game/RootAdapter;->jsonObject:Lorg/json/JSONObject;

    .line 55
    return-void
.end method
