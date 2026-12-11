.class public Lengine/game/ListActivity;
.super Lengine/game/StartActivty;
.source "ListActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Landroid/widget/AdapterView$OnItemClickListener;
.implements Landroid/widget/AdapterView$OnItemSelectedListener;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lengine/game/StartActivty;",
        "Landroid/view/View$OnClickListener;",
        "Landroid/widget/AdapterView$OnItemClickListener;",
        "Landroid/widget/AdapterView$OnItemSelectedListener;"
    }
.end annotation


# static fields
.field public static con:Landroid/content/Context;


# instance fields
.field private final TAG:Ljava/lang/String;

.field public TYP:Ljava/lang/String;

.field public bigImage:[Landroid/graphics/Bitmap;

.field public category:Ljava/lang/String;

.field public dialog:Landroid/app/Dialog;

.field public idView:I

.field public jsonObject:Lorg/json/JSONObject;

.field public jsonTampObj:Lorg/json/JSONObject;

.field public latitude:Ljava/lang/String;

.field public longtitude:Ljava/lang/String;

.field public maxdist:Ljava/lang/String;

.field public smallImage:[Landroid/graphics/Bitmap;

.field public stringJsonTampObj:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 43
    invoke-direct {p0}, Lengine/game/StartActivty;-><init>()V

    .line 46
    const-string v0, "LISTactivity"

    iput-object v0, p0, Lengine/game/ListActivity;->TAG:Ljava/lang/String;

    .line 47
    const-string v0, "-1"

    iput-object v0, p0, Lengine/game/ListActivity;->TYP:Ljava/lang/String;

    .line 48
    iput-object v1, p0, Lengine/game/ListActivity;->latitude:Ljava/lang/String;

    .line 49
    iput-object v1, p0, Lengine/game/ListActivity;->longtitude:Ljava/lang/String;

    .line 50
    iput-object v1, p0, Lengine/game/ListActivity;->maxdist:Ljava/lang/String;

    .line 51
    iput-object v1, p0, Lengine/game/ListActivity;->category:Ljava/lang/String;

    .line 52
    const/4 v0, 0x0

    iput v0, p0, Lengine/game/ListActivity;->idView:I

    .line 53
    iput-object v1, p0, Lengine/game/ListActivity;->jsonObject:Lorg/json/JSONObject;

    .line 54
    iput-object v1, p0, Lengine/game/ListActivity;->jsonTampObj:Lorg/json/JSONObject;

    .line 55
    const-string v0, ""

    iput-object v0, p0, Lengine/game/ListActivity;->stringJsonTampObj:Ljava/lang/String;

    .line 56
    iput-object v1, p0, Lengine/game/ListActivity;->smallImage:[Landroid/graphics/Bitmap;

    .line 57
    iput-object v1, p0, Lengine/game/ListActivity;->bigImage:[Landroid/graphics/Bitmap;

    .line 58
    iput-object v1, p0, Lengine/game/ListActivity;->dialog:Landroid/app/Dialog;

    .line 43
    return-void
.end method

.method public static setGridViewHeightBasedOnChildren(Landroid/widget/GridView;)V
    .locals 9
    .param p0, "listView"    # Landroid/widget/GridView;

    .prologue
    const/4 v8, 0x0

    .line 125
    invoke-virtual {p0}, Landroid/widget/GridView;->getAdapter()Landroid/widget/ListAdapter;

    move-result-object v1

    .line 126
    .local v1, "listAdapter":Landroid/widget/ListAdapter;
    invoke-virtual {p0, v8, v8}, Landroid/widget/GridView;->measure(II)V

    .line 127
    if-nez v1, :cond_0

    .line 157
    :goto_0
    return-void

    .line 132
    :cond_0
    const/4 v5, 0x0

    .line 133
    .local v5, "totalHeight":I
    const/4 v4, 0x0

    .line 134
    .local v4, "tempWidth":I
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1
    invoke-interface {v1}, Landroid/widget/ListAdapter;->getCount()I

    move-result v6

    if-lt v0, v6, :cond_1

    .line 154
    invoke-virtual {p0}, Landroid/widget/GridView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    .line 155
    .local v3, "params":Landroid/view/ViewGroup$LayoutParams;
    iput v5, v3, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 156
    invoke-virtual {p0, v3}, Landroid/widget/GridView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_0

    .line 135
    .end local v3    # "params":Landroid/view/ViewGroup$LayoutParams;
    :cond_1
    const/4 v6, 0x0

    invoke-interface {v1, v0, v6, p0}, Landroid/widget/ListAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v2

    .line 136
    .local v2, "listItem":Landroid/view/View;
    invoke-virtual {v2, v8, v8}, Landroid/view/View;->measure(II)V

    .line 138
    if-nez v0, :cond_2

    invoke-virtual {v2}, Landroid/view/View;->getMeasuredHeight()I

    move-result v6

    add-int/lit8 v6, v6, 0x14

    add-int/2addr v5, v6

    .line 140
    :cond_2
    invoke-virtual {p0}, Landroid/widget/GridView;->getWidth()I

    move-result v6

    if-le v4, v6, :cond_3

    .line 141
    invoke-virtual {v2}, Landroid/view/View;->getMeasuredHeight()I

    move-result v6

    invoke-virtual {v2}, Landroid/view/View;->getPaddingBottom()I

    move-result v7

    add-int/2addr v6, v7

    add-int/lit8 v6, v6, 0x14

    add-int/2addr v5, v6

    .line 142
    invoke-virtual {v2}, Landroid/view/View;->getMeasuredWidth()I

    move-result v6

    invoke-virtual {v2}, Landroid/view/View;->getPaddingRight()I

    move-result v7

    add-int v4, v6, v7

    .line 144
    :cond_3
    invoke-virtual {v2}, Landroid/view/View;->getMeasuredWidth()I

    move-result v6

    invoke-virtual {v2}, Landroid/view/View;->getPaddingRight()I

    move-result v7

    add-int/2addr v6, v7

    add-int/2addr v4, v6

    .line 134
    add-int/lit8 v0, v0, 0x1

    goto :goto_1
.end method

.method public static setListViewHeightBasedOnChildren(Landroid/widget/ListView;)V
    .locals 8
    .param p0, "listView"    # Landroid/widget/ListView;

    .prologue
    const/4 v6, 0x0

    .line 78
    invoke-virtual {p0}, Landroid/widget/ListView;->getAdapter()Landroid/widget/ListAdapter;

    move-result-object v1

    .line 79
    .local v1, "listAdapter":Landroid/widget/ListAdapter;
    if-nez v1, :cond_0

    .line 94
    :goto_0
    return-void

    .line 84
    :cond_0
    const/4 v4, 0x0

    .line 85
    .local v4, "totalHeight":I
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1
    invoke-interface {v1}, Landroid/widget/ListAdapter;->getCount()I

    move-result v5

    if-lt v0, v5, :cond_1

    .line 91
    invoke-virtual {p0}, Landroid/widget/ListView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    .line 92
    .local v3, "params":Landroid/view/ViewGroup$LayoutParams;
    add-int/lit8 v5, v4, 0x28

    invoke-virtual {p0}, Landroid/widget/ListView;->getDividerHeight()I

    move-result v6

    invoke-interface {v1}, Landroid/widget/ListAdapter;->getCount()I

    move-result v7

    add-int/lit8 v7, v7, -0x1

    mul-int/2addr v6, v7

    add-int/2addr v5, v6

    iput v5, v3, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 93
    invoke-virtual {p0, v3}, Landroid/widget/ListView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_0

    .line 86
    .end local v3    # "params":Landroid/view/ViewGroup$LayoutParams;
    :cond_1
    const/4 v5, 0x0

    invoke-interface {v1, v0, v5, p0}, Landroid/widget/ListAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v2

    .line 87
    .local v2, "listItem":Landroid/view/View;
    invoke-virtual {v2, v6, v6}, Landroid/view/View;->measure(II)V

    .line 88
    invoke-virtual {v2}, Landroid/view/View;->getMeasuredHeight()I

    move-result v5

    add-int/2addr v4, v5

    .line 85
    add-int/lit8 v0, v0, 0x1

    goto :goto_1
.end method


# virtual methods
.method public cancelThread()V
    .locals 0

    .prologue
    .line 259
    return-void
.end method

.method public creatId(Lorg/json/JSONArray;Ljava/lang/String;)[Ljava/lang/String;
    .locals 3
    .param p1, "jsonArray"    # Lorg/json/JSONArray;
    .param p2, "keyJson"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .prologue
    .line 163
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v2

    new-array v1, v2, [Ljava/lang/String;

    .line 164
    .local v1, "result":[Ljava/lang/String;
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-lt v0, v2, :cond_0

    .line 169
    return-object v1

    .line 165
    :cond_0
    invoke-virtual {p1, v0}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    invoke-virtual {v2, p2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 166
    invoke-virtual {v2}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v2

    .line 165
    aput-object v2, v1, v0

    .line 164
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method public creatLocalList(Lengine/tools/MyViewId;Lorg/json/JSONObject;)V
    .locals 4
    .param p1, "myViewId"    # Lengine/tools/MyViewId;
    .param p2, "localJson"    # Lorg/json/JSONObject;

    .prologue
    const/4 v3, 0x0

    .line 263
    new-instance v1, Lengine/net/GlobalRequest;

    invoke-direct {v1}, Lengine/net/GlobalRequest;-><init>()V

    .line 264
    .local v1, "request":Lengine/net/GlobalRequest;
    invoke-virtual {v1, p2}, Lengine/net/GlobalRequest;->setJsonObject(Lorg/json/JSONObject;)V

    .line 265
    invoke-virtual {v1}, Lengine/net/GlobalRequest;->getJsonObject()Lorg/json/JSONObject;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 267
    const/4 v2, 0x0

    :try_start_0
    invoke-virtual {p0, p1, v1, v2}, Lengine/game/ListActivity;->initPostConnection(Lengine/tools/MyViewId;Lengine/net/GlobalRequest;Lengine/tools/MyHeader;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 280
    :goto_0
    return-void

    .line 268
    :catch_0
    move-exception v0

    .line 270
    .local v0, "e":Lorg/json/JSONException;
    const v2, 0x7f050020

    invoke-virtual {p0, v2}, Lengine/game/ListActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 269
    invoke-virtual {p0, v3, v2, p1}, Lengine/game/ListActivity;->errorEvent(Lengine/net/GlobalRequest;Ljava/lang/String;Lengine/tools/MyViewId;)V

    .line 272
    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    goto :goto_0

    .line 276
    .end local v0    # "e":Lorg/json/JSONException;
    :cond_0
    const-string v2, "Brak danych, zaktualizuj aplikacje"

    invoke-virtual {p0, v3, v2, p1}, Lengine/game/ListActivity;->errorEvent(Lengine/net/GlobalRequest;Ljava/lang/String;Lengine/tools/MyViewId;)V

    goto :goto_0
.end method

.method public creatRootList(ILjava/lang/String;Lengine/tools/MyHeader;Ljava/lang/String;Ljava/util/ArrayList;Ljava/lang/String;Lengine/tools/MyViewId;Z)V
    .locals 11
    .param p1, "connectionKey"    # I
    .param p2, "sufix"    # Ljava/lang/String;
    .param p3, "myHeader"    # Lengine/tools/MyHeader;
    .param p4, "typ"    # Ljava/lang/String;
    .param p6, "sessionkey"    # Ljava/lang/String;
    .param p7, "myViewId"    # Lengine/tools/MyViewId;
    .param p8, "progressb"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            "Lengine/tools/MyHeader;",
            "Ljava/lang/String;",
            "Ljava/util/ArrayList",
            "<",
            "Ljava/util/ArrayList",
            "<",
            "Ljava/lang/String;",
            ">;>;",
            "Ljava/lang/String;",
            "Lengine/tools/MyViewId;",
            "Z)V"
        }
    .end annotation

    .prologue
    .line 177
    .local p5, "data":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/util/ArrayList<Ljava/lang/String;>;>;"
    new-instance v5, Landroid/app/ProgressDialog;

    sget-object v1, Lengine/game/ListActivity;->con:Landroid/content/Context;

    const v2, 0x7f060001

    invoke-direct {v5, v1, v2}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;I)V

    .line 178
    .local v5, "progress":Landroid/app/ProgressDialog;
    if-eqz p8, :cond_0

    .line 179
    const v1, 0x7f05001c

    invoke-virtual {p0, v1}, Lengine/game/ListActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v5, v1}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    .line 180
    const/4 v1, 0x1

    invoke-virtual {v5, v1}, Landroid/app/ProgressDialog;->setCancelable(Z)V

    .line 183
    :cond_0
    new-instance v0, Lengine/game/ListActivity$2;

    move-object v1, p0

    move-object/from16 v2, p7

    move-object v3, p3

    move/from16 v4, p8

    move v6, p1

    move-object v7, p2

    move-object/from16 v8, p5

    move-object/from16 v9, p6

    move-object v10, p4

    invoke-direct/range {v0 .. v10}, Lengine/game/ListActivity$2;-><init>(Lengine/game/ListActivity;Lengine/tools/MyViewId;Lengine/tools/MyHeader;ZLandroid/app/ProgressDialog;ILjava/lang/String;Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;)V

    .line 241
    .local v0, "t":Landroid/os/AsyncTask;, "Landroid/os/AsyncTask<Ljava/lang/Void;Ljava/lang/Void;Lengine/net/GlobalRequest;>;"
    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Void;

    invoke-virtual {v0, v1}, Landroid/os/AsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    .line 243
    if-eqz p8, :cond_1

    .line 244
    new-instance v1, Lengine/game/ListActivity$3;

    invoke-direct {v1, p0, v0}, Lengine/game/ListActivity$3;-><init>(Lengine/game/ListActivity;Landroid/os/AsyncTask;)V

    invoke-virtual {v5, v1}, Landroid/app/ProgressDialog;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)V

    .line 253
    :cond_1
    if-eqz p8, :cond_2

    .line 254
    invoke-virtual {v5}, Landroid/app/ProgressDialog;->show()V

    .line 255
    :cond_2
    return-void
.end method

.method public deleteFilen(Ljava/lang/String;)V
    .locals 0
    .param p1, "name"    # Ljava/lang/String;

    .prologue
    .line 411
    invoke-virtual {p0, p1}, Lengine/game/ListActivity;->deleteFile(Ljava/lang/String;)Z

    .line 416
    return-void
.end method

.method protected endDialog()V
    .locals 0

    .prologue
    .line 388
    return-void
.end method

.method public errorEvent(Lengine/net/GlobalRequest;Ljava/lang/String;Lengine/tools/MyViewId;)V
    .locals 2
    .param p1, "request"    # Lengine/net/GlobalRequest;
    .param p2, "code"    # Ljava/lang/String;
    .param p3, "myViewId"    # Lengine/tools/MyViewId;

    .prologue
    const/4 v1, 0x0

    .line 407
    sget-object v0, Lengine/game/ListActivity;->con:Landroid/content/Context;

    invoke-static {v0, p2, v1, v1}, Lengine/tools/DialogApp;->ShowDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 408
    return-void
.end method

.method public eventToClickItem_ShowDialogListView2([Ljava/lang/String;[Ljava/lang/Integer;Landroid/view/View;ILjava/lang/String;Ljava/lang/Integer;)V
    .locals 0
    .param p1, "categoryS"    # [Ljava/lang/String;
    .param p2, "idCategory"    # [Ljava/lang/Integer;
    .param p3, "arg1"    # Landroid/view/View;
    .param p4, "position"    # I
    .param p5, "title"    # Ljava/lang/String;
    .param p6, "buttonID"    # Ljava/lang/Integer;

    .prologue
    .line 384
    return-void
.end method

.method public getTyp()Ljava/lang/String;
    .locals 1

    .prologue
    .line 522
    iget-object v0, p0, Lengine/game/ListActivity;->TYP:Ljava/lang/String;

    return-object v0
.end method

.method public initPostConnection(Lengine/tools/MyViewId;Lengine/net/GlobalRequest;Lengine/tools/MyHeader;)V
    .locals 3
    .param p1, "myViewId"    # Lengine/tools/MyViewId;
    .param p2, "request"    # Lengine/net/GlobalRequest;
    .param p3, "myHeader"    # Lengine/tools/MyHeader;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .prologue
    const/4 v2, 0x0

    .line 316
    invoke-virtual {p1}, Lengine/tools/MyViewId;->getTyp()Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    sparse-switch v0, :sswitch_data_0

    .line 353
    sget-object v0, Lengine/game/ListActivity;->con:Landroid/content/Context;

    .line 354
    const-string v1, "Nie rozpoznano id widoku"

    .line 353
    invoke-static {v0, v1, v2, v2}, Lengine/tools/DialogApp;->ShowDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 356
    :goto_0
    :sswitch_0
    return-void

    .line 335
    :sswitch_1
    invoke-virtual {p0, p2}, Lengine/game/ListActivity;->startNewActivity(Lengine/net/GlobalRequest;)V

    goto :goto_0

    .line 338
    :sswitch_2
    invoke-virtual {p0, p2}, Lengine/game/ListActivity;->loginNewActivity(Lengine/net/GlobalRequest;)V

    goto :goto_0

    .line 344
    :sswitch_3
    invoke-virtual {p0, p2}, Lengine/game/ListActivity;->somethingEvent(Lengine/net/GlobalRequest;)V

    goto :goto_0

    .line 347
    :sswitch_4
    invoke-virtual {p0, p2}, Lengine/game/ListActivity;->somethingEvent2(Lengine/net/GlobalRequest;)V

    goto :goto_0

    .line 316
    :sswitch_data_0
    .sparse-switch
        0x8 -> :sswitch_1
        0x9 -> :sswitch_2
        0xa -> :sswitch_0
        0xb -> :sswitch_3
        0x13 -> :sswitch_4
    .end sparse-switch
.end method

.method public loadJSON(Ljava/lang/String;)Ljava/lang/String;
    .locals 6
    .param p1, "name"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 450
    const/4 v4, 0x0

    .line 451
    .local v4, "result":Ljava/lang/String;
    const/4 v3, 0x0

    .line 452
    .local v3, "fis":Ljava/io/FileInputStream;
    const/4 v0, 0x0

    .line 454
    .local v0, "dis":Ljava/io/DataInputStream;
    :try_start_0
    invoke-virtual {p0, p1}, Lengine/game/ListActivity;->openFileInput(Ljava/lang/String;)Ljava/io/FileInputStream;

    move-result-object v3

    .line 455
    new-instance v1, Ljava/io/DataInputStream;

    invoke-direct {v1, v3}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 456
    .end local v0    # "dis":Ljava/io/DataInputStream;
    .local v1, "dis":Ljava/io/DataInputStream;
    :try_start_1
    invoke-virtual {v1}, Ljava/io/DataInputStream;->readUTF()Ljava/lang/String;
    :try_end_1
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_1} :catch_3
    .catch Ljava/io/FileNotFoundException; {:try_start_1 .. :try_end_1} :catch_2
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    move-result-object v4

    .line 464
    if-eqz v1, :cond_0

    .line 465
    invoke-virtual {v1}, Ljava/io/DataInputStream;->close()V

    .line 466
    :cond_0
    if-eqz v3, :cond_1

    .line 467
    invoke-virtual {v3}, Ljava/io/FileInputStream;->close()V

    :cond_1
    move-object v0, v1

    .line 470
    .end local v1    # "dis":Ljava/io/DataInputStream;
    .restart local v0    # "dis":Ljava/io/DataInputStream;
    :cond_2
    :goto_0
    return-object v4

    .line 457
    :catch_0
    move-exception v2

    .line 458
    .local v2, "e":Ljava/lang/NumberFormatException;
    :goto_1
    :try_start_2
    invoke-virtual {v2}, Ljava/lang/NumberFormatException;->printStackTrace()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 464
    if-eqz v0, :cond_3

    .line 465
    invoke-virtual {v0}, Ljava/io/DataInputStream;->close()V

    .line 466
    :cond_3
    if-eqz v3, :cond_2

    .line 467
    invoke-virtual {v3}, Ljava/io/FileInputStream;->close()V

    goto :goto_0

    .line 460
    .end local v2    # "e":Ljava/lang/NumberFormatException;
    :catch_1
    move-exception v2

    .line 461
    .local v2, "e":Ljava/io/FileNotFoundException;
    :goto_2
    :try_start_3
    invoke-virtual {v2}, Ljava/io/FileNotFoundException;->printStackTrace()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 464
    if-eqz v0, :cond_4

    .line 465
    invoke-virtual {v0}, Ljava/io/DataInputStream;->close()V

    .line 466
    :cond_4
    if-eqz v3, :cond_2

    .line 467
    invoke-virtual {v3}, Ljava/io/FileInputStream;->close()V

    goto :goto_0

    .line 463
    .end local v2    # "e":Ljava/io/FileNotFoundException;
    :catchall_0
    move-exception v5

    .line 464
    :goto_3
    if-eqz v0, :cond_5

    .line 465
    invoke-virtual {v0}, Ljava/io/DataInputStream;->close()V

    .line 466
    :cond_5
    if-eqz v3, :cond_6

    .line 467
    invoke-virtual {v3}, Ljava/io/FileInputStream;->close()V

    .line 468
    :cond_6
    throw v5

    .line 463
    .end local v0    # "dis":Ljava/io/DataInputStream;
    .restart local v1    # "dis":Ljava/io/DataInputStream;
    :catchall_1
    move-exception v5

    move-object v0, v1

    .end local v1    # "dis":Ljava/io/DataInputStream;
    .restart local v0    # "dis":Ljava/io/DataInputStream;
    goto :goto_3

    .line 460
    .end local v0    # "dis":Ljava/io/DataInputStream;
    .restart local v1    # "dis":Ljava/io/DataInputStream;
    :catch_2
    move-exception v2

    move-object v0, v1

    .end local v1    # "dis":Ljava/io/DataInputStream;
    .restart local v0    # "dis":Ljava/io/DataInputStream;
    goto :goto_2

    .line 457
    .end local v0    # "dis":Ljava/io/DataInputStream;
    .restart local v1    # "dis":Ljava/io/DataInputStream;
    :catch_3
    move-exception v2

    move-object v0, v1

    .end local v1    # "dis":Ljava/io/DataInputStream;
    .restart local v0    # "dis":Ljava/io/DataInputStream;
    goto :goto_1
.end method

.method public loginNewActivity(Lengine/net/GlobalRequest;)V
    .locals 0
    .param p1, "request"    # Lengine/net/GlobalRequest;

    .prologue
    .line 396
    return-void
.end method

.method public myActivityResult(IILandroid/content/Intent;)V
    .locals 0
    .param p1, "requestCode"    # I
    .param p2, "resultCode"    # I
    .param p3, "intent"    # Landroid/content/Intent;

    .prologue
    .line 485
    return-void
.end method

.method public myOnItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0
    .param p2, "arg1"    # Landroid/view/View;
    .param p3, "arg2"    # I
    .param p4, "arg3"    # J
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView",
            "<*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .prologue
    .line 513
    .local p1, "arg0":Landroid/widget/AdapterView;, "Landroid/widget/AdapterView<*>;"
    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 0
    .param p1, "requestCode"    # I
    .param p2, "resultCode"    # I
    .param p3, "intent"    # Landroid/content/Intent;

    .prologue
    .line 480
    invoke-virtual {p0, p1, p2, p3}, Lengine/game/ListActivity;->myActivityResult(IILandroid/content/Intent;)V

    .line 481
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 0
    .param p1, "v"    # Landroid/view/View;

    .prologue
    .line 519
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 1
    .param p1, "icicle"    # Landroid/os/Bundle;

    .prologue
    .line 63
    invoke-super {p0, p1}, Lengine/game/StartActivty;->onCreate(Landroid/os/Bundle;)V

    .line 67
    const v0, 0x7f030004

    invoke-virtual {p0, v0}, Lengine/game/ListActivity;->setContentView(I)V

    .line 69
    invoke-virtual {p0}, Lengine/game/ListActivity;->getParent()Landroid/app/Activity;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 70
    invoke-virtual {p0}, Lengine/game/ListActivity;->getParent()Landroid/app/Activity;

    move-result-object v0

    sput-object v0, Lengine/game/ListActivity;->con:Landroid/content/Context;

    .line 75
    :goto_0
    return-void

    .line 72
    :cond_0
    sput-object p0, Lengine/game/ListActivity;->con:Landroid/content/Context;

    goto :goto_0
.end method

.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0
    .param p2, "arg1"    # Landroid/view/View;
    .param p3, "arg2"    # I
    .param p4, "arg3"    # J
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView",
            "<*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .prologue
    .line 508
    .local p1, "arg0":Landroid/widget/AdapterView;, "Landroid/widget/AdapterView<*>;"
    invoke-virtual/range {p0 .. p5}, Lengine/game/ListActivity;->myOnItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V

    .line 509
    return-void
.end method

.method public onItemSelected(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0
    .param p2, "arg1"    # Landroid/view/View;
    .param p3, "arg2"    # I
    .param p4, "arg3"    # J
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView",
            "<*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .prologue
    .line 498
    .local p1, "arg0":Landroid/widget/AdapterView;, "Landroid/widget/AdapterView<*>;"
    return-void
.end method

.method public onNothingSelected(Landroid/widget/AdapterView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView",
            "<*>;)V"
        }
    .end annotation

    .prologue
    .line 503
    .local p1, "arg0":Landroid/widget/AdapterView;, "Landroid/widget/AdapterView<*>;"
    return-void
.end method

.method public onResume()V
    .locals 1

    .prologue
    .line 527
    invoke-virtual {p0}, Lengine/game/ListActivity;->getParent()Landroid/app/Activity;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 528
    invoke-virtual {p0}, Lengine/game/ListActivity;->getParent()Landroid/app/Activity;

    move-result-object v0

    sput-object v0, Lengine/game/ListActivity;->con:Landroid/content/Context;

    .line 532
    :goto_0
    invoke-super {p0}, Lengine/game/StartActivty;->onResume()V

    .line 533
    return-void

    .line 530
    :cond_0
    sput-object p0, Lengine/game/ListActivity;->con:Landroid/content/Context;

    goto :goto_0
.end method

.method public onSearchRequested()Z
    .locals 1

    .prologue
    .line 538
    const/4 v0, 0x1

    return v0
.end method

.method public removeListData(Lengine/tools/MyViewId;)V
    .locals 2
    .param p1, "myViewId"    # Lengine/tools/MyViewId;

    .prologue
    .line 374
    invoke-virtual {p1}, Lengine/tools/MyViewId;->getId()Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {p0, v1}, Lengine/game/ListActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ListView;

    .line 376
    .local v0, "root":Landroid/widget/ListView;
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 377
    invoke-virtual {v0}, Landroid/widget/ListView;->invalidateViews()V

    .line 378
    return-void
.end method

.method public resume()V
    .locals 2

    .prologue
    .line 488
    new-instance v0, Landroid/app/ProgressDialog;

    sget-object v1, Lengine/game/ListActivity;->con:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V

    .line 489
    .local v0, "progress":Landroid/app/ProgressDialog;
    invoke-virtual {v0}, Landroid/app/ProgressDialog;->show()V

    .line 490
    invoke-virtual {v0}, Landroid/app/ProgressDialog;->dismiss()V

    .line 491
    return-void
.end method

.method public saveJSON(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 7
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "json"    # Ljava/lang/String;

    .prologue
    const/4 v5, 0x0

    .line 420
    const/4 v4, 0x0

    .line 421
    .local v4, "fos":Ljava/io/FileOutputStream;
    const/4 v0, 0x0

    .line 423
    .local v0, "dos":Ljava/io/DataOutputStream;
    const/4 v6, 0x0

    :try_start_0
    invoke-virtual {p0, p1, v6}, Lengine/game/ListActivity;->openFileOutput(Ljava/lang/String;I)Ljava/io/FileOutputStream;

    move-result-object v4

    .line 424
    new-instance v1, Ljava/io/DataOutputStream;

    invoke-direct {v1, v4}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 426
    .end local v0    # "dos":Ljava/io/DataOutputStream;
    .local v1, "dos":Ljava/io/DataOutputStream;
    :try_start_1
    invoke-virtual {v1, p2}, Ljava/io/DataOutputStream;->writeUTF(Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/io/FileNotFoundException; {:try_start_1 .. :try_end_1} :catch_4
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 439
    if-eqz v1, :cond_0

    .line 440
    :try_start_2
    invoke-virtual {v1}, Ljava/io/DataOutputStream;->close()V

    .line 441
    :cond_0
    if-eqz v4, :cond_1

    .line 442
    invoke-virtual {v4}, Ljava/io/FileOutputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_6

    .line 427
    :cond_1
    :goto_0
    const/4 v5, 0x1

    move-object v0, v1

    .line 436
    .end local v1    # "dos":Ljava/io/DataOutputStream;
    .restart local v0    # "dos":Ljava/io/DataOutputStream;
    :cond_2
    :goto_1
    return v5

    .line 428
    .end local v0    # "dos":Ljava/io/DataOutputStream;
    .restart local v1    # "dos":Ljava/io/DataOutputStream;
    :catch_0
    move-exception v3

    .line 430
    .local v3, "e1":Ljava/io/IOException;
    :try_start_3
    invoke-virtual {v3}, Ljava/io/IOException;->printStackTrace()V
    :try_end_3
    .catch Ljava/io/FileNotFoundException; {:try_start_3 .. :try_end_3} :catch_4
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 439
    if-eqz v1, :cond_3

    .line 440
    :try_start_4
    invoke-virtual {v1}, Ljava/io/DataOutputStream;->close()V

    .line 441
    :cond_3
    if-eqz v4, :cond_4

    .line 442
    invoke-virtual {v4}, Ljava/io/FileOutputStream;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_5

    :cond_4
    :goto_2
    move-object v0, v1

    .line 431
    .end local v1    # "dos":Ljava/io/DataOutputStream;
    .restart local v0    # "dos":Ljava/io/DataOutputStream;
    goto :goto_1

    .line 434
    .end local v3    # "e1":Ljava/io/IOException;
    :catch_1
    move-exception v2

    .line 435
    .local v2, "e":Ljava/io/FileNotFoundException;
    :goto_3
    :try_start_5
    invoke-virtual {v2}, Ljava/io/FileNotFoundException;->printStackTrace()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 439
    if-eqz v0, :cond_5

    .line 440
    :try_start_6
    invoke-virtual {v0}, Ljava/io/DataOutputStream;->close()V

    .line 441
    :cond_5
    if-eqz v4, :cond_2

    .line 442
    invoke-virtual {v4}, Ljava/io/FileOutputStream;->close()V
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_2

    goto :goto_1

    .line 443
    :catch_2
    move-exception v6

    goto :goto_1

    .line 437
    .end local v2    # "e":Ljava/io/FileNotFoundException;
    :catchall_0
    move-exception v5

    .line 439
    :goto_4
    if-eqz v0, :cond_6

    .line 440
    :try_start_7
    invoke-virtual {v0}, Ljava/io/DataOutputStream;->close()V

    .line 441
    :cond_6
    if-eqz v4, :cond_7

    .line 442
    invoke-virtual {v4}, Ljava/io/FileOutputStream;->close()V
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_3

    .line 445
    :cond_7
    :goto_5
    throw v5

    .line 443
    :catch_3
    move-exception v6

    goto :goto_5

    .line 437
    .end local v0    # "dos":Ljava/io/DataOutputStream;
    .restart local v1    # "dos":Ljava/io/DataOutputStream;
    :catchall_1
    move-exception v5

    move-object v0, v1

    .end local v1    # "dos":Ljava/io/DataOutputStream;
    .restart local v0    # "dos":Ljava/io/DataOutputStream;
    goto :goto_4

    .line 434
    .end local v0    # "dos":Ljava/io/DataOutputStream;
    .restart local v1    # "dos":Ljava/io/DataOutputStream;
    :catch_4
    move-exception v2

    move-object v0, v1

    .end local v1    # "dos":Ljava/io/DataOutputStream;
    .restart local v0    # "dos":Ljava/io/DataOutputStream;
    goto :goto_3

    .line 443
    .end local v0    # "dos":Ljava/io/DataOutputStream;
    .restart local v1    # "dos":Ljava/io/DataOutputStream;
    .restart local v3    # "e1":Ljava/io/IOException;
    :catch_5
    move-exception v6

    goto :goto_2

    .end local v3    # "e1":Ljava/io/IOException;
    :catch_6
    move-exception v5

    goto :goto_0
.end method

.method public setGridViewListener(Landroid/widget/GridView;)V
    .locals 2
    .param p1, "gridView"    # Landroid/widget/GridView;

    .prologue
    .line 97
    new-instance v0, Lengine/game/ListActivity$1;

    invoke-direct {v0, p0, p1}, Lengine/game/ListActivity$1;-><init>(Lengine/game/ListActivity;Landroid/widget/GridView;)V

    .line 121
    .local v0, "t":Landroid/os/AsyncTask;, "Landroid/os/AsyncTask<Ljava/lang/Void;Ljava/lang/Void;Ljava/lang/Void;>;"
    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Void;

    invoke-virtual {v0, v1}, Landroid/os/AsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    .line 122
    return-void
.end method

.method public somethingEvent(Lengine/net/GlobalRequest;)V
    .locals 0
    .param p1, "request"    # Lengine/net/GlobalRequest;

    .prologue
    .line 400
    return-void
.end method

.method public somethingEvent2(Lengine/net/GlobalRequest;)V
    .locals 0
    .param p1, "request"    # Lengine/net/GlobalRequest;

    .prologue
    .line 404
    return-void
.end method

.method public startNewActivity(Lengine/net/GlobalRequest;)V
    .locals 0
    .param p1, "request"    # Lengine/net/GlobalRequest;

    .prologue
    .line 392
    return-void
.end method
