.class public Lengine/game/MenuActivty;
.super Lengine/game/ListActivity;
.source "MenuActivty.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field private nickString:Ljava/lang/String;

.field tak:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    .prologue
    .line 25
    invoke-direct {p0}, Lengine/game/ListActivity;-><init>()V

    .line 28
    const/4 v0, 0x1

    iput-boolean v0, p0, Lengine/game/MenuActivty;->tak:Z

    .line 29
    const/4 v0, 0x0

    iput-object v0, p0, Lengine/game/MenuActivty;->nickString:Ljava/lang/String;

    .line 25
    return-void
.end method


# virtual methods
.method public cancelThread()V
    .locals 0

    .prologue
    .line 404
    invoke-virtual {p0}, Lengine/game/MenuActivty;->finish()V

    .line 405
    return-void
.end method

.method public errorEvent(Lengine/net/GlobalRequest;Ljava/lang/String;Lengine/tools/MyViewId;)V
    .locals 10
    .param p1, "request"    # Lengine/net/GlobalRequest;
    .param p2, "code"    # Ljava/lang/String;
    .param p3, "myViewId"    # Lengine/tools/MyViewId;

    .prologue
    const/4 v9, 0x0

    .line 339
    const v1, 0x7f07002e

    invoke-virtual {p0, v1}, Lengine/game/MenuActivty;->findViewById(I)Landroid/view/View;

    move-result-object v7

    check-cast v7, Landroid/widget/TextView;

    .line 341
    .local v7, "info":Landroid/widget/TextView;
    :try_start_0
    invoke-virtual {p3}, Lengine/tools/MyViewId;->getTyp()Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const/16 v2, 0xb

    if-ne v1, v2, :cond_2

    .line 342
    invoke-virtual {p1}, Lengine/net/GlobalRequest;->getCode()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v1

    const v2, 0x7f050004

    invoke-virtual {p0, v2}, Lengine/game/MenuActivty;->getString(I)Ljava/lang/String;

    move-result-object v2

    if-ne v1, v2, :cond_1

    .line 344
    invoke-virtual {p1}, Lengine/net/GlobalRequest;->getJsonObject()Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "User"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    .line 345
    const-string v2, "nick"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 346
    const v1, 0x7f07002d

    invoke-virtual {p0, v1}, Lengine/game/MenuActivty;->findViewById(I)Landroid/view/View;

    move-result-object v8

    check-cast v8, Landroid/widget/EditText;

    .line 347
    .local v8, "nick":Landroid/widget/EditText;
    invoke-virtual {p1}, Lengine/net/GlobalRequest;->getJsonObject()Lorg/json/JSONObject;

    move-result-object v1

    .line 348
    const-string v2, "User"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "nick"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 347
    invoke-virtual {v8, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 349
    const/4 v1, 0x0

    invoke-virtual {v8, v1}, Landroid/widget/EditText;->setEnabled(Z)V

    .line 350
    const/4 v1, 0x0

    invoke-virtual {v8, v1}, Landroid/widget/EditText;->setInputType(I)V

    .line 352
    const-string v1, "login"

    invoke-virtual {p1}, Lengine/net/GlobalRequest;->getJsonObject()Lorg/json/JSONObject;

    move-result-object v2

    .line 353
    const-string v3, "User"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    const-string v3, "nick"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 352
    invoke-virtual {p0, v1, v2}, Lengine/game/MenuActivty;->saveJSON(Ljava/lang/String;Ljava/lang/String;)Z

    .line 361
    .end local v8    # "nick":Landroid/widget/EditText;
    :cond_0
    const-string v1, "setsetset"

    const-string v2, "yes"

    invoke-virtual {p0, v1, v2}, Lengine/game/MenuActivty;->saveJSON(Ljava/lang/String;Ljava/lang/String;)Z

    .line 400
    :goto_0
    return-void

    .line 366
    :cond_1
    new-instance v0, Lengine/game/MenuActivty$1;

    invoke-direct {v0, p0, p0}, Lengine/game/MenuActivty$1;-><init>(Lengine/game/MenuActivty;Landroid/content/Context;)V

    .line 377
    .local v0, "d":Lengine/tools/DialogApp;
    const-string v2, "Rejestracja nie powiod\u0139\u201aa si\u00c4\u2122"

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v1, p0

    invoke-virtual/range {v0 .. v5}, Lengine/tools/DialogApp;->ShowDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 378
    const-string v1, "setsetset"

    const-string v2, "no"

    invoke-virtual {p0, v1, v2}, Lengine/game/MenuActivty;->saveJSON(Ljava/lang/String;Ljava/lang/String;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 384
    .end local v0    # "d":Lengine/tools/DialogApp;
    :catch_0
    move-exception v6

    .line 385
    .local v6, "e":Ljava/lang/Exception;
    new-instance v0, Lengine/game/MenuActivty$2;

    invoke-direct {v0, p0, p0}, Lengine/game/MenuActivty$2;-><init>(Lengine/game/MenuActivty;Landroid/content/Context;)V

    .line 396
    .restart local v0    # "d":Lengine/tools/DialogApp;
    const-string v2, "Rejestracja nie powiod\u0139\u201aa si\u00c4\u2122"

    move-object v1, p0

    move-object v3, v9

    move-object v4, v9

    move-object v5, v9

    invoke-virtual/range {v0 .. v5}, Lengine/tools/DialogApp;->ShowDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 397
    const-string v1, "setsetset"

    const-string v2, "no"

    invoke-virtual {p0, v1, v2}, Lengine/game/MenuActivty;->saveJSON(Ljava/lang/String;Ljava/lang/String;)Z

    goto :goto_0

    .line 382
    .end local v0    # "d":Lengine/tools/DialogApp;
    .end local v6    # "e":Ljava/lang/Exception;
    :cond_2
    :try_start_1
    invoke-virtual {p1}, Lengine/net/GlobalRequest;->getCode()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v7, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0
.end method

.method public onClick(Landroid/view/View;)V
    .locals 8
    .param p1, "arg0"    # Landroid/view/View;

    .prologue
    const v7, 0x7f07002d

    const/4 v6, 0x2

    const/4 v5, 0x1

    const/4 v4, 0x0

    .line 253
    const v3, 0x7f07000f

    invoke-virtual {p0, v3}, Lengine/game/MenuActivty;->findViewById(I)Landroid/view/View;

    move-result-object v3

    if-ne p1, v3, :cond_1

    .line 254
    invoke-virtual {p0}, Lengine/game/MenuActivty;->finish()V

    .line 317
    :cond_0
    :goto_0
    return-void

    .line 255
    :cond_1
    const v3, 0x7f070010

    invoke-virtual {p0, v3}, Lengine/game/MenuActivty;->findViewById(I)Landroid/view/View;

    move-result-object v3

    if-ne p1, v3, :cond_4

    .line 258
    iget-boolean v3, p0, Lengine/game/MenuActivty;->tak:Z

    if-eqz v3, :cond_3

    .line 259
    const-string v3, "zapiss"

    const-string v4, "yes"

    invoke-virtual {p0, v3, v4}, Lengine/game/MenuActivty;->saveJSON(Ljava/lang/String;Ljava/lang/String;)Z

    .line 261
    const/4 v1, 0x0

    .line 263
    .local v1, "nick":Ljava/lang/String;
    :try_start_0
    const-string v3, "login"

    invoke-virtual {p0, v3}, Lengine/game/MenuActivty;->loadJSON(Ljava/lang/String;)Ljava/lang/String;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v1

    .line 269
    :goto_1
    if-nez v1, :cond_2

    .line 270
    invoke-virtual {p0}, Lengine/game/MenuActivty;->setLogin()V

    goto :goto_0

    .line 264
    :catch_0
    move-exception v0

    .line 266
    .local v0, "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_1

    .line 272
    .end local v0    # "e":Ljava/io/IOException;
    :cond_2
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_0

    .line 273
    invoke-virtual {p0, v6}, Lengine/game/MenuActivty;->setResult(I)V

    .line 274
    invoke-virtual {p0}, Lengine/game/MenuActivty;->finish()V

    goto :goto_0

    .line 278
    .end local v1    # "nick":Ljava/lang/String;
    :cond_3
    const-string v3, "zapiss"

    const-string v4, "no"

    invoke-virtual {p0, v3, v4}, Lengine/game/MenuActivty;->saveJSON(Ljava/lang/String;Ljava/lang/String;)Z

    .line 279
    invoke-virtual {p0, v6}, Lengine/game/MenuActivty;->setResult(I)V

    .line 280
    invoke-virtual {p0}, Lengine/game/MenuActivty;->finish()V

    goto :goto_0

    .line 283
    :cond_4
    const v3, 0x7f07002c

    invoke-virtual {p0, v3}, Lengine/game/MenuActivty;->findViewById(I)Landroid/view/View;

    move-result-object v3

    if-ne p1, v3, :cond_7

    .line 284
    invoke-virtual {p0, v7}, Lengine/game/MenuActivty;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/EditText;

    .line 286
    .local v2, "nickt":Landroid/widget/EditText;
    iput-boolean v5, p0, Lengine/game/MenuActivty;->tak:Z

    .line 288
    const/4 v1, 0x0

    .line 290
    .restart local v1    # "nick":Ljava/lang/String;
    :try_start_1
    const-string v3, "login"

    invoke-virtual {p0, v3}, Lengine/game/MenuActivty;->loadJSON(Ljava/lang/String;)Ljava/lang/String;
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    move-result-object v1

    .line 296
    :goto_2
    if-eqz v1, :cond_6

    .line 297
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_5

    .line 300
    invoke-virtual {v2, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 301
    invoke-virtual {v2, v4}, Landroid/widget/EditText;->setEnabled(Z)V

    .line 302
    invoke-virtual {v2, v4}, Landroid/widget/EditText;->setInputType(I)V

    goto :goto_0

    .line 291
    :catch_1
    move-exception v0

    .line 293
    .restart local v0    # "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_2

    .line 304
    .end local v0    # "e":Ljava/io/IOException;
    :cond_5
    invoke-virtual {v2, v5}, Landroid/widget/EditText;->setEnabled(Z)V

    .line 305
    invoke-virtual {v2, v5}, Landroid/widget/EditText;->setInputType(I)V

    goto :goto_0

    .line 308
    :cond_6
    invoke-virtual {v2, v5}, Landroid/widget/EditText;->setEnabled(Z)V

    .line 309
    invoke-virtual {v2, v5}, Landroid/widget/EditText;->setInputType(I)V

    goto :goto_0

    .line 311
    .end local v1    # "nick":Ljava/lang/String;
    .end local v2    # "nickt":Landroid/widget/EditText;
    :cond_7
    const v3, 0x7f07002f

    invoke-virtual {p0, v3}, Lengine/game/MenuActivty;->findViewById(I)Landroid/view/View;

    move-result-object v3

    if-ne p1, v3, :cond_0

    .line 312
    invoke-virtual {p0, v7}, Lengine/game/MenuActivty;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/EditText;

    .line 313
    .local v1, "nick":Landroid/widget/EditText;
    invoke-virtual {v1, v4}, Landroid/widget/EditText;->setEnabled(Z)V

    .line 314
    invoke-virtual {v1, v4}, Landroid/widget/EditText;->setInputType(I)V

    .line 315
    iput-boolean v4, p0, Lengine/game/MenuActivty;->tak:Z

    goto/16 :goto_0
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 12
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    const/4 v11, 0x0

    const/4 v10, 0x1

    .line 33
    invoke-super {p0, p1}, Lengine/game/ListActivity;->onCreate(Landroid/os/Bundle;)V

    .line 35
    const v9, 0x7f03000a

    invoke-virtual {p0, v9}, Lengine/game/MenuActivty;->setContentView(I)V

    .line 36
    iput-boolean v10, p0, Lengine/game/MenuActivty;->tak:Z

    .line 37
    const v9, 0x7f07000f

    invoke-virtual {p0, v9}, Lengine/game/MenuActivty;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    .line 38
    .local v1, "menu":Landroid/widget/Button;
    invoke-virtual {v1, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 40
    const v9, 0x7f070010

    invoke-virtual {p0, v9}, Lengine/game/MenuActivty;->findViewById(I)Landroid/view/View;

    move-result-object v8

    check-cast v8, Landroid/widget/Button;

    .line 41
    .local v8, "zapisz":Landroid/widget/Button;
    invoke-virtual {v8, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 43
    const v9, 0x7f07002d

    invoke-virtual {p0, v9}, Lengine/game/MenuActivty;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/EditText;

    .line 45
    .local v3, "nicke":Landroid/widget/EditText;
    const v9, 0x7f07002c

    invoke-virtual {p0, v9}, Lengine/game/MenuActivty;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/RadioButton;

    .line 46
    .local v6, "takb":Landroid/widget/RadioButton;
    const v9, 0x7f07002f

    invoke-virtual {p0, v9}, Lengine/game/MenuActivty;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/RadioButton;

    .line 48
    .local v4, "nieb":Landroid/widget/RadioButton;
    invoke-virtual {v6, p0}, Landroid/widget/RadioButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 49
    invoke-virtual {v4, p0}, Landroid/widget/RadioButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 51
    const/4 v2, 0x0

    .line 53
    .local v2, "nick":Ljava/lang/String;
    :try_start_0
    const-string v9, "login"

    invoke-virtual {p0, v9}, Lengine/game/MenuActivty;->loadJSON(Ljava/lang/String;)Ljava/lang/String;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v2

    .line 59
    :goto_0
    if-eqz v2, :cond_3

    .line 60
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v9

    if-lez v9, :cond_2

    .line 61
    invoke-virtual {v3, v2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 62
    invoke-virtual {v3, v11}, Landroid/widget/EditText;->setEnabled(Z)V

    .line 63
    invoke-virtual {v3, v11}, Landroid/widget/EditText;->setInputType(I)V

    .line 74
    :goto_1
    const/4 v5, 0x0

    .line 76
    .local v5, "rej":Ljava/lang/String;
    :try_start_1
    const-string v9, "setsetset"

    invoke-virtual {p0, v9}, Lengine/game/MenuActivty;->loadJSON(Ljava/lang/String;)Ljava/lang/String;
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    move-result-object v5

    .line 82
    :goto_2
    if-eqz v5, :cond_4

    .line 83
    const-string v9, "yes"

    invoke-virtual {v5, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_0

    .line 86
    invoke-virtual {p0}, Lengine/game/MenuActivty;->rejestration()V

    .line 92
    :cond_0
    :goto_3
    const/4 v7, 0x0

    .line 94
    .local v7, "zapiss":Ljava/lang/String;
    :try_start_2
    const-string v9, "zapiss"

    invoke-virtual {p0, v9}, Lengine/game/MenuActivty;->loadJSON(Ljava/lang/String;)Ljava/lang/String;
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_2

    move-result-object v7

    .line 100
    :goto_4
    if-eqz v7, :cond_1

    .line 101
    const-string v9, "yes"

    invoke-virtual {v7, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_5

    .line 102
    iput-boolean v10, p0, Lengine/game/MenuActivty;->tak:Z

    .line 103
    invoke-virtual {v6, v10}, Landroid/widget/RadioButton;->setChecked(Z)V

    .line 104
    invoke-virtual {v4, v11}, Landroid/widget/RadioButton;->setChecked(Z)V

    .line 115
    :cond_1
    :goto_5
    return-void

    .line 54
    .end local v5    # "rej":Ljava/lang/String;
    .end local v7    # "zapiss":Ljava/lang/String;
    :catch_0
    move-exception v0

    .line 56
    .local v0, "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_0

    .line 65
    .end local v0    # "e":Ljava/io/IOException;
    :cond_2
    invoke-virtual {v3, v10}, Landroid/widget/EditText;->setEnabled(Z)V

    .line 66
    invoke-virtual {v3, v10}, Landroid/widget/EditText;->setInputType(I)V

    goto :goto_1

    .line 69
    :cond_3
    invoke-virtual {v3, v10}, Landroid/widget/EditText;->setEnabled(Z)V

    .line 70
    invoke-virtual {v3, v10}, Landroid/widget/EditText;->setInputType(I)V

    goto :goto_1

    .line 77
    .restart local v5    # "rej":Ljava/lang/String;
    :catch_1
    move-exception v0

    .line 79
    .restart local v0    # "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_2

    .line 89
    .end local v0    # "e":Ljava/io/IOException;
    :cond_4
    invoke-virtual {p0}, Lengine/game/MenuActivty;->rejestration()V

    goto :goto_3

    .line 95
    .restart local v7    # "zapiss":Ljava/lang/String;
    :catch_2
    move-exception v0

    .line 97
    .restart local v0    # "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_4

    .line 107
    .end local v0    # "e":Ljava/io/IOException;
    :cond_5
    iput-boolean v11, p0, Lengine/game/MenuActivty;->tak:Z

    .line 108
    invoke-virtual {v6, v11}, Landroid/widget/RadioButton;->setChecked(Z)V

    .line 109
    invoke-virtual {v4, v10}, Landroid/widget/RadioButton;->setChecked(Z)V

    goto :goto_5
.end method

.method protected onDestroy()V
    .locals 0

    .prologue
    .line 126
    invoke-super {p0}, Lengine/game/ListActivity;->onDestroy()V

    .line 127
    return-void
.end method

.method protected onPause()V
    .locals 0

    .prologue
    .line 120
    invoke-super {p0}, Lengine/game/ListActivity;->onPause()V

    .line 121
    return-void
.end method

.method public rejestration()V
    .locals 18

    .prologue
    .line 131
    const v1, 0x7f07002e

    move-object/from16 v0, p0

    invoke-virtual {v0, v1}, Lengine/game/MenuActivty;->findViewById(I)Landroid/view/View;

    move-result-object v10

    check-cast v10, Landroid/widget/TextView;

    .line 132
    .local v10, "info":Landroid/widget/TextView;
    const-string v1, ""

    invoke-virtual {v10, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 135
    const-string v1, "phone"

    move-object/from16 v0, p0

    invoke-virtual {v0, v1}, Lengine/game/MenuActivty;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Landroid/telephony/TelephonyManager;

    .line 136
    .local v11, "tManager":Landroid/telephony/TelephonyManager;
    invoke-virtual {v11}, Landroid/telephony/TelephonyManager;->getDeviceId()Ljava/lang/String;

    move-result-object v17

    .line 141
    .local v17, "uid":Ljava/lang/String;
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 142
    .local v6, "send":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/util/ArrayList<Ljava/lang/String;>;>;"
    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    .line 144
    .local v12, "temp":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    const-string v1, "data"

    invoke-virtual {v12, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 145
    const-string v1, "_method"

    invoke-virtual {v12, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 146
    const-string v1, "POST"

    invoke-virtual {v12, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 147
    invoke-virtual {v6, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 149
    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13}, Ljava/util/ArrayList;-><init>()V

    .line 150
    .local v13, "temp2":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    const-string v1, "data"

    invoke-virtual {v13, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 151
    const-string v1, "data[Installation][platform]"

    invoke-virtual {v13, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 152
    const-string v1, "android"

    invoke-virtual {v13, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 153
    invoke-virtual {v6, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 155
    new-instance v14, Ljava/util/ArrayList;

    invoke-direct {v14}, Ljava/util/ArrayList;-><init>()V

    .line 156
    .local v14, "temp3":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    const-string v1, "data"

    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 157
    const-string v1, "data[Installation][model]"

    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 158
    sget-object v1, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 159
    invoke-virtual {v6, v14}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 161
    new-instance v15, Ljava/util/ArrayList;

    invoke-direct {v15}, Ljava/util/ArrayList;-><init>()V

    .line 162
    .local v15, "temp4":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    const-string v1, "data"

    invoke-virtual {v15, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 163
    const-string v1, "data[User][token]"

    invoke-virtual {v15, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 164
    move-object/from16 v0, v17

    invoke-virtual {v15, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 165
    invoke-virtual {v6, v15}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 167
    new-instance v16, Ljava/util/ArrayList;

    invoke-direct/range {v16 .. v16}, Ljava/util/ArrayList;-><init>()V

    .line 168
    .local v16, "temp5":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    const-string v1, "data"

    move-object/from16 v0, v16

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 169
    const-string v1, "data[Correct][hash]"

    move-object/from16 v0, v16

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 170
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "android"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v2, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move-object/from16 v0, v17

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 171
    const-string v2, "dbb578f1731efbdf7cb32eb74851abba"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 170
    invoke-static {v1}, Lengine/tools/DataStatic;->MD5(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    move-object/from16 v0, v16

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 172
    move-object/from16 v0, v16

    invoke-virtual {v6, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 180
    new-instance v8, Lengine/tools/MyViewId;

    const/16 v1, 0xb

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x0

    .line 181
    const/4 v3, 0x0

    const/4 v5, 0x0

    .line 180
    invoke-direct {v8, v1, v2, v3, v5}, Lengine/tools/MyViewId;-><init>(Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/String;Lengine/tools/MyAdapterId;)V

    .line 185
    .local v8, "myViewId2":Lengine/tools/MyViewId;
    new-instance v4, Lengine/tools/MyHeader;

    const-string v1, "application/x-www-form-urlencoded"

    .line 186
    const/4 v2, 0x0

    .line 185
    invoke-direct {v4, v1, v2}, Lengine/tools/MyHeader;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 188
    .local v4, "myHeader":Lengine/tools/MyHeader;
    const/4 v2, 0x0

    .line 189
    const-string v3, "http://api.serceirozum.atomclick.co/installations/register_installation"

    .line 190
    const-string v5, "POST"

    const/4 v7, 0x0

    const/4 v9, 0x1

    move-object/from16 v1, p0

    .line 188
    invoke-virtual/range {v1 .. v9}, Lengine/game/MenuActivty;->creatRootList(ILjava/lang/String;Lengine/tools/MyHeader;Ljava/lang/String;Ljava/util/ArrayList;Ljava/lang/String;Lengine/tools/MyViewId;Z)V

    .line 191
    return-void
.end method

.method public setLogin()V
    .locals 18

    .prologue
    .line 194
    const v1, 0x7f07002d

    move-object/from16 v0, p0

    invoke-virtual {v0, v1}, Lengine/game/MenuActivty;->findViewById(I)Landroid/view/View;

    move-result-object v11

    check-cast v11, Landroid/widget/EditText;

    .line 195
    .local v11, "nick":Landroid/widget/EditText;
    const v1, 0x7f07002e

    move-object/from16 v0, p0

    invoke-virtual {v0, v1}, Lengine/game/MenuActivty;->findViewById(I)Landroid/view/View;

    move-result-object v10

    check-cast v10, Landroid/widget/TextView;

    .line 196
    .local v10, "info":Landroid/widget/TextView;
    const-string v1, ""

    invoke-virtual {v10, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 197
    invoke-virtual {v11}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-interface {v1}, Landroid/text/Editable;->length()I

    move-result v1

    if-lez v1, :cond_0

    .line 199
    const-string v1, "phone"

    move-object/from16 v0, p0

    invoke-virtual {v0, v1}, Lengine/game/MenuActivty;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Landroid/telephony/TelephonyManager;

    .line 200
    .local v12, "tManager":Landroid/telephony/TelephonyManager;
    invoke-virtual {v12}, Landroid/telephony/TelephonyManager;->getDeviceId()Ljava/lang/String;

    move-result-object v17

    .line 205
    .local v17, "uid":Ljava/lang/String;
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 206
    .local v6, "send":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/util/ArrayList<Ljava/lang/String;>;>;"
    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13}, Ljava/util/ArrayList;-><init>()V

    .line 208
    .local v13, "temp":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    const-string v1, "data"

    invoke-virtual {v13, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 209
    const-string v1, "_method"

    invoke-virtual {v13, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 210
    const-string v1, "POST"

    invoke-virtual {v13, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 211
    invoke-virtual {v6, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 213
    new-instance v14, Ljava/util/ArrayList;

    invoke-direct {v14}, Ljava/util/ArrayList;-><init>()V

    .line 214
    .local v14, "temp2":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    const-string v1, "data"

    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 215
    const-string v1, "data[User][token]"

    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 216
    move-object/from16 v0, v17

    invoke-virtual {v14, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 217
    invoke-virtual {v6, v14}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 219
    new-instance v15, Ljava/util/ArrayList;

    invoke-direct {v15}, Ljava/util/ArrayList;-><init>()V

    .line 220
    .local v15, "temp3":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    const-string v1, "data"

    invoke-virtual {v15, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 221
    const-string v1, "data[User][nick]"

    invoke-virtual {v15, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 222
    invoke-virtual {v11}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-interface {v1}, Landroid/text/Editable;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v15, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 223
    invoke-virtual {v6, v15}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 225
    new-instance v16, Ljava/util/ArrayList;

    invoke-direct/range {v16 .. v16}, Ljava/util/ArrayList;-><init>()V

    .line 226
    .local v16, "temp4":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    const-string v1, "data"

    move-object/from16 v0, v16

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 227
    const-string v1, "data[Correct][hash]"

    move-object/from16 v0, v16

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 228
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v0, v17

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v11}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-interface {v2}, Landroid/text/Editable;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 229
    const-string v2, "dbb578f1731efbdf7cb32eb74851abba"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 228
    invoke-static {v1}, Lengine/tools/DataStatic;->MD5(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    move-object/from16 v0, v16

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 230
    move-object/from16 v0, v16

    invoke-virtual {v6, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 232
    new-instance v8, Lengine/tools/MyViewId;

    const/16 v1, 0x13

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 233
    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v5, 0x0

    .line 232
    invoke-direct {v8, v1, v2, v3, v5}, Lengine/tools/MyViewId;-><init>(Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/String;Lengine/tools/MyAdapterId;)V

    .line 236
    .local v8, "myViewId2":Lengine/tools/MyViewId;
    invoke-virtual {v11}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-interface {v1}, Landroid/text/Editable;->toString()Ljava/lang/String;

    move-result-object v1

    move-object/from16 v0, p0

    iput-object v1, v0, Lengine/game/MenuActivty;->nickString:Ljava/lang/String;

    .line 237
    new-instance v4, Lengine/tools/MyHeader;

    .line 238
    const-string v1, "application/x-www-form-urlencoded"

    const/4 v2, 0x0

    .line 237
    invoke-direct {v4, v1, v2}, Lengine/tools/MyHeader;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 240
    .local v4, "myHeader":Lengine/tools/MyHeader;
    const/4 v2, 0x0

    .line 241
    const-string v3, "http://api.serceirozum.atomclick.co/users/set_nickname"

    .line 242
    const-string v5, "POST"

    const/4 v7, 0x0

    const/4 v9, 0x1

    move-object/from16 v1, p0

    .line 240
    invoke-virtual/range {v1 .. v9}, Lengine/game/MenuActivty;->creatRootList(ILjava/lang/String;Lengine/tools/MyHeader;Ljava/lang/String;Ljava/util/ArrayList;Ljava/lang/String;Lengine/tools/MyViewId;Z)V

    .line 248
    .end local v4    # "myHeader":Lengine/tools/MyHeader;
    .end local v6    # "send":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/util/ArrayList<Ljava/lang/String;>;>;"
    .end local v8    # "myViewId2":Lengine/tools/MyViewId;
    .end local v12    # "tManager":Landroid/telephony/TelephonyManager;
    .end local v13    # "temp":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .end local v14    # "temp2":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .end local v15    # "temp3":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .end local v16    # "temp4":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .end local v17    # "uid":Ljava/lang/String;
    :goto_0
    return-void

    .line 245
    :cond_0
    const/4 v1, 0x0

    move-object/from16 v0, p0

    iput-object v1, v0, Lengine/game/MenuActivty;->nickString:Ljava/lang/String;

    .line 246
    const-string v1, "NICK JEST WYMAGANY"

    invoke-virtual {v10, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0
.end method

.method public somethingEvent(Lengine/net/GlobalRequest;)V
    .locals 3
    .param p1, "request"    # Lengine/net/GlobalRequest;

    .prologue
    .line 321
    const v1, 0x7f07002e

    invoke-virtual {p0, v1}, Lengine/game/MenuActivty;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 322
    .local v0, "info":Landroid/widget/TextView;
    invoke-virtual {p1}, Lengine/net/GlobalRequest;->getCode()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 323
    const-string v1, "setsetset"

    const-string v2, "yes"

    invoke-virtual {p0, v1, v2}, Lengine/game/MenuActivty;->saveJSON(Ljava/lang/String;Ljava/lang/String;)Z

    .line 325
    return-void
.end method

.method public somethingEvent2(Lengine/net/GlobalRequest;)V
    .locals 3
    .param p1, "request"    # Lengine/net/GlobalRequest;

    .prologue
    .line 329
    const v1, 0x7f07002e

    invoke-virtual {p0, v1}, Lengine/game/MenuActivty;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 330
    .local v0, "info":Landroid/widget/TextView;
    invoke-virtual {p1}, Lengine/net/GlobalRequest;->getCode()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 331
    const-string v1, "login"

    iget-object v2, p0, Lengine/game/MenuActivty;->nickString:Ljava/lang/String;

    invoke-virtual {p0, v1, v2}, Lengine/game/MenuActivty;->saveJSON(Ljava/lang/String;Ljava/lang/String;)Z

    .line 333
    const/4 v1, 0x2

    invoke-virtual {p0, v1}, Lengine/game/MenuActivty;->setResult(I)V

    .line 334
    invoke-virtual {p0}, Lengine/game/MenuActivty;->finish()V

    .line 335
    return-void
.end method
