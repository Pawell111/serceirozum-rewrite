.class public Lengine/game/ZacznijActivty;
.super Lengine/game/ListActivity;
.source "ZacznijActivty.java"


# instance fields
.field private buttonRes:[Ljava/lang/Integer;

.field private colors:[Ljava/lang/Integer;

.field gridView:Landroid/widget/GridView;

.field private items:[Ljava/lang/String;

.field private mBannerView:Lcom/smartadserver/android/library/ui/SASAdView;

.field private points:[Ljava/lang/String;

.field private press:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    .prologue
    .line 37
    invoke-direct {p0}, Lengine/game/ListActivity;-><init>()V

    .line 44
    const/4 v0, 0x0

    iput-boolean v0, p0, Lengine/game/ZacznijActivty;->press:Z

    .line 37
    return-void
.end method

.method static synthetic access$0(Lengine/game/ZacznijActivty;)Lcom/smartadserver/android/library/ui/SASAdView;
    .locals 1

    .prologue
    .line 47
    iget-object v0, p0, Lengine/game/ZacznijActivty;->mBannerView:Lcom/smartadserver/android/library/ui/SASAdView;

    return-object v0
.end method


# virtual methods
.method public cancelThread()V
    .locals 0

    .prologue
    .line 447
    invoke-virtual {p0}, Lengine/game/ZacznijActivty;->finish()V

    .line 448
    return-void
.end method

.method public errorEvent(Lengine/net/GlobalRequest;Ljava/lang/String;Lengine/tools/MyViewId;)V
    .locals 6
    .param p1, "request"    # Lengine/net/GlobalRequest;
    .param p2, "code"    # Ljava/lang/String;
    .param p3, "myViewId"    # Lengine/tools/MyViewId;

    .prologue
    const/4 v3, 0x0

    .line 353
    new-instance v0, Lengine/game/ZacznijActivty$5;

    invoke-direct {v0, p0, p0}, Lengine/game/ZacznijActivty$5;-><init>(Lengine/game/ZacznijActivty;Landroid/content/Context;)V

    .line 364
    .local v0, "dialog":Lengine/tools/DialogApp;
    const-string v2, "Brak po\u0139\u201a\u00c4\u2026czenia z internetem, dane nie zosta\u0139\u201ay zaktualizowane"

    move-object v1, p0

    move-object v4, v3

    move-object v5, v3

    invoke-virtual/range {v0 .. v5}, Lengine/tools/DialogApp;->ShowDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 366
    return-void
.end method

.method public ladujSD()V
    .locals 9

    .prologue
    const v5, 0x7f050023

    const/4 v3, 0x0

    .line 369
    const/4 v6, 0x0

    .line 371
    .local v6, "dataa":Ljava/lang/String;
    :try_start_0
    const-string v1, "levels"

    invoke-virtual {p0, v1}, Lengine/game/ZacznijActivty;->loadJSON(Ljava/lang/String;)Ljava/lang/String;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v6

    .line 377
    :goto_0
    if-eqz v6, :cond_0

    .line 379
    :try_start_1
    new-instance v1, Lorg/json/JSONObject;

    invoke-virtual {v6}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    iput-object v1, p0, Lengine/game/ZacznijActivty;->jsonObject:Lorg/json/JSONObject;

    .line 380
    iget-object v1, p0, Lengine/game/ZacznijActivty;->jsonObject:Lorg/json/JSONObject;

    sget-object v2, Lengine/game/ZacznijActivty;->con:Landroid/content/Context;

    invoke-static {v1, v2}, Lengine/game/logic/Levels;->readLevels(Lorg/json/JSONObject;Landroid/content/Context;)V

    .line 381
    invoke-static {}, Lengine/game/logic/Levels;->unlockByDates()V

    .line 382
    invoke-virtual {p0}, Lengine/game/ZacznijActivty;->setViewLevel()V
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_1

    .line 443
    :goto_1
    return-void

    .line 372
    :catch_0
    move-exception v8

    .line 374
    .local v8, "e1":Ljava/io/IOException;
    invoke-virtual {v8}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_0

    .line 383
    .end local v8    # "e1":Ljava/io/IOException;
    :catch_1
    move-exception v7

    .line 384
    .local v7, "e":Lorg/json/JSONException;
    new-instance v0, Lengine/game/ZacznijActivty$6;

    invoke-direct {v0, p0, p0}, Lengine/game/ZacznijActivty$6;-><init>(Lengine/game/ZacznijActivty;Landroid/content/Context;)V

    .line 395
    .local v0, "dialog":Lengine/tools/DialogApp;
    sget-object v1, Lengine/game/ZacznijActivty;->con:Landroid/content/Context;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "Wyst\u00c4\u2026pi\u0139\u201a b\u0139\u201a\u00c4\u2026d przetwarzania danych"

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 396
    invoke-virtual {p0, v5}, Lengine/game/ZacznijActivty;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    move-object v4, v3

    move-object v5, v3

    .line 395
    invoke-virtual/range {v0 .. v5}, Lengine/tools/DialogApp;->ShowDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 404
    .end local v0    # "dialog":Lengine/tools/DialogApp;
    .end local v7    # "e":Lorg/json/JSONException;
    :cond_0
    :try_start_2
    new-instance v1, Lorg/json/JSONObject;

    const-string v2, "levels"

    invoke-static {v2, p0}, Lengine/tools/DataStatic;->LoadFile(Ljava/lang/String;Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    iput-object v1, p0, Lengine/game/ZacznijActivty;->jsonObject:Lorg/json/JSONObject;

    .line 405
    iget-object v1, p0, Lengine/game/ZacznijActivty;->jsonObject:Lorg/json/JSONObject;

    sget-object v2, Lengine/game/ZacznijActivty;->con:Landroid/content/Context;

    invoke-static {v1, v2}, Lengine/game/logic/Levels;->readLevels(Lorg/json/JSONObject;Landroid/content/Context;)V

    .line 406
    invoke-static {}, Lengine/game/logic/Levels;->unlockByDates()V

    .line 407
    const-string v1, "levels"

    iget-object v2, p0, Lengine/game/ZacznijActivty;->jsonObject:Lorg/json/JSONObject;

    invoke-virtual {v2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v1, v2}, Lengine/game/ZacznijActivty;->saveJSON(Ljava/lang/String;Ljava/lang/String;)Z

    .line 408
    invoke-virtual {p0}, Lengine/game/ZacznijActivty;->setViewLevel()V
    :try_end_2
    .catch Lorg/json/JSONException; {:try_start_2 .. :try_end_2} :catch_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_3

    goto :goto_1

    .line 409
    :catch_2
    move-exception v7

    .line 410
    .restart local v7    # "e":Lorg/json/JSONException;
    new-instance v0, Lengine/game/ZacznijActivty$7;

    invoke-direct {v0, p0, p0}, Lengine/game/ZacznijActivty$7;-><init>(Lengine/game/ZacznijActivty;Landroid/content/Context;)V

    .line 421
    .restart local v0    # "dialog":Lengine/tools/DialogApp;
    sget-object v1, Lengine/game/ZacznijActivty;->con:Landroid/content/Context;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "Wyst\u00c4\u2026pi\u0139\u201a b\u0139\u201a\u00c4\u2026d przetwarzania danych"

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 422
    invoke-virtual {p0, v5}, Lengine/game/ZacznijActivty;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    move-object v4, v3

    move-object v5, v3

    .line 421
    invoke-virtual/range {v0 .. v5}, Lengine/tools/DialogApp;->ShowDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 425
    .end local v0    # "dialog":Lengine/tools/DialogApp;
    .end local v7    # "e":Lorg/json/JSONException;
    :catch_3
    move-exception v7

    .line 426
    .local v7, "e":Ljava/io/IOException;
    new-instance v0, Lengine/game/ZacznijActivty$8;

    invoke-direct {v0, p0, p0}, Lengine/game/ZacznijActivty$8;-><init>(Lengine/game/ZacznijActivty;Landroid/content/Context;)V

    .line 437
    .restart local v0    # "dialog":Lengine/tools/DialogApp;
    sget-object v1, Lengine/game/ZacznijActivty;->con:Landroid/content/Context;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "Nie znaleziono pliku"

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 438
    invoke-virtual {p0, v5}, Lengine/game/ZacznijActivty;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    move-object v4, v3

    move-object v5, v3

    .line 437
    invoke-virtual/range {v0 .. v5}, Lengine/tools/DialogApp;->ShowDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_1
.end method

.method public loadBanner()V
    .locals 5

    .prologue
    .line 96
    iget-object v0, p0, Lengine/game/ZacznijActivty;->mBannerView:Lcom/smartadserver/android/library/ui/SASAdView;

    const v1, 0xc65b

    const-string v2, "366864"

    const/16 v3, 0x3a62

    const/4 v4, 0x0

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/smartadserver/android/library/ui/SASAdView;->loadAd(ILjava/lang/String;IZ)V

    .line 97
    return-void
.end method

.method public loading()V
    .locals 14

    .prologue
    const/4 v6, 0x0

    .line 189
    const-string v0, "phone"

    invoke-virtual {p0, v0}, Lengine/game/ZacznijActivty;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroid/telephony/TelephonyManager;

    .line 190
    .local v9, "tManager":Landroid/telephony/TelephonyManager;
    invoke-virtual {v9}, Landroid/telephony/TelephonyManager;->getDeviceId()Ljava/lang/String;

    move-result-object v13

    .line 192
    .local v13, "uid":Ljava/lang/String;
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 193
    .local v5, "send":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/util/ArrayList<Ljava/lang/String;>;>;"
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    .line 195
    .local v10, "temp":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    const-string v0, "data"

    invoke-virtual {v10, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 196
    const-string v0, "_method"

    invoke-virtual {v10, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 197
    const-string v0, "POST"

    invoke-virtual {v10, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 198
    invoke-virtual {v5, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 200
    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    .line 201
    .local v11, "temp2":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    const-string v0, "data"

    invoke-virtual {v11, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 202
    const-string v0, "data[User][token]"

    invoke-virtual {v11, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 203
    invoke-virtual {v11, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 204
    invoke-virtual {v5, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 206
    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    .line 207
    .local v12, "temp3":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    const-string v0, "data"

    invoke-virtual {v12, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 208
    const-string v0, "data[Correct][hash]"

    invoke-virtual {v12, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 209
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "dbb578f1731efbdf7cb32eb74851abba"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lengine/tools/DataStatic;->MD5(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v12, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 210
    invoke-virtual {v5, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 214
    new-instance v7, Lengine/tools/MyViewId;

    const/16 v0, 0xb

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-direct {v7, v0, v6, v6, v6}, Lengine/tools/MyViewId;-><init>(Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/String;Lengine/tools/MyAdapterId;)V

    .line 216
    .local v7, "myViewId2":Lengine/tools/MyViewId;
    new-instance v3, Lengine/tools/MyHeader;

    const-string v0, "application/x-www-form-urlencoded"

    invoke-direct {v3, v0, v6}, Lengine/tools/MyHeader;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 219
    .local v3, "myHeader":Lengine/tools/MyHeader;
    const/4 v1, 0x0

    .line 220
    const-string v2, "http://api.serceirozum.atomclick.co/levels/all"

    .line 221
    const-string v4, "POST"

    const/4 v8, 0x1

    move-object v0, p0

    .line 219
    invoke-virtual/range {v0 .. v8}, Lengine/game/ZacznijActivty;->creatRootList(ILjava/lang/String;Lengine/tools/MyHeader;Ljava/lang/String;Ljava/util/ArrayList;Ljava/lang/String;Lengine/tools/MyViewId;Z)V

    .line 222
    return-void
.end method

.method public myOnItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 5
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
    .local p1, "arg0":Landroid/widget/AdapterView;, "Landroid/widget/AdapterView<*>;"
    const/4 v4, 0x0

    .line 228
    iget-boolean v2, p0, Lengine/game/ZacznijActivty;->press:Z

    if-nez v2, :cond_0

    .line 229
    iget-object v2, p0, Lengine/game/ZacznijActivty;->buttonRes:[Ljava/lang/Integer;

    aget-object v2, v2, p3

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    const v3, 0x7f020003

    if-ne v2, v3, :cond_1

    .line 230
    const/4 v2, 0x1

    iput-boolean v2, p0, Lengine/game/ZacznijActivty;->press:Z

    .line 231
    const v2, 0x7f070032

    invoke-virtual {p0, v2}, Lengine/game/ZacznijActivty;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    .line 232
    .local v1, "loading":Landroid/widget/ImageView;
    invoke-virtual {v1, v4}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 236
    add-int/lit8 v2, p3, 0x64

    invoke-virtual {p0, v2}, Lengine/game/ZacznijActivty;->setResult(I)V

    .line 239
    invoke-virtual {p0}, Lengine/game/ZacznijActivty;->finish()V

    .line 249
    .end local v1    # "loading":Landroid/widget/ImageView;
    :cond_0
    :goto_0
    return-void

    .line 240
    :cond_1
    iget-object v2, p0, Lengine/game/ZacznijActivty;->buttonRes:[Ljava/lang/Integer;

    aget-object v2, v2, p3

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    const v3, 0x7f020004

    if-ne v2, v3, :cond_0

    .line 241
    new-instance v0, Landroid/content/Intent;

    const-class v2, Lengine/game/KupActivty;

    invoke-direct {v0, p0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 242
    .local v0, "dialog":Landroid/content/Intent;
    const-string v2, "level"

    add-int/lit8 v3, p3, 0x1

    invoke-virtual {v0, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 244
    invoke-virtual {p0, v0, v4}, Lengine/game/ZacznijActivty;->startActivityForResult(Landroid/content/Intent;I)V

    .line 246
    const/4 v2, 0x2

    invoke-virtual {p0, v2}, Lengine/game/ZacznijActivty;->setResult(I)V

    goto :goto_0
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 0
    .param p1, "requestCode"    # I
    .param p2, "resultCode"    # I
    .param p3, "intent"    # Landroid/content/Intent;

    .prologue
    .line 297
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 1
    .param p1, "arg0"    # Landroid/view/View;

    .prologue
    .line 319
    const v0, 0x7f070031

    invoke-virtual {p0, v0}, Lengine/game/ZacznijActivty;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-ne p1, v0, :cond_0

    .line 320
    invoke-virtual {p0}, Lengine/game/ZacznijActivty;->finish()V

    .line 325
    :cond_0
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 4
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    .line 51
    invoke-super {p0, p1}, Lengine/game/ListActivity;->onCreate(Landroid/os/Bundle;)V

    .line 52
    const v2, 0x7f03000b

    invoke-virtual {p0, v2}, Lengine/game/ZacznijActivty;->setContentView(I)V

    .line 54
    const v2, 0x7f070031

    invoke-virtual {p0, v2}, Lengine/game/ZacznijActivty;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    .line 55
    .local v1, "menu":Landroid/widget/Button;
    invoke-virtual {v1, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 57
    const v2, 0x7f070032

    invoke-virtual {p0, v2}, Lengine/game/ZacznijActivty;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    .line 58
    .local v0, "loading":Landroid/widget/ImageView;
    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 79
    const v2, 0x7f07002a

    invoke-virtual {p0, v2}, Lengine/game/ZacznijActivty;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lcom/smartadserver/android/library/ui/SASAdView;

    iput-object v2, p0, Lengine/game/ZacznijActivty;->mBannerView:Lcom/smartadserver/android/library/ui/SASAdView;

    .line 80
    iget-object v2, p0, Lengine/game/ZacznijActivty;->mBannerView:Lcom/smartadserver/android/library/ui/SASAdView;

    new-instance v3, Lengine/game/ZacznijActivty$1;

    invoke-direct {v3, p0}, Lengine/game/ZacznijActivty$1;-><init>(Lengine/game/ZacznijActivty;)V

    invoke-virtual {v2, v3}, Lcom/smartadserver/android/library/ui/SASAdView;->addCloseButton(Landroid/view/View$OnClickListener;)V

    .line 89
    invoke-virtual {p0}, Lengine/game/ZacznijActivty;->loadBanner()V

    .line 90
    return-void
.end method

.method protected onDestroy()V
    .locals 4

    .prologue
    .line 308
    iget-object v2, p0, Lengine/game/ZacznijActivty;->mBannerView:Lcom/smartadserver/android/library/ui/SASAdView;

    invoke-virtual {v2}, Lcom/smartadserver/android/library/ui/SASAdView;->onDestroy()V

    .line 309
    invoke-super {p0}, Lengine/game/ListActivity;->onDestroy()V

    .line 310
    const-string v2, "bannerViews"

    const/4 v3, 0x0

    invoke-virtual {p0, v2, v3}, Lengine/game/ZacznijActivty;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 311
    .local v1, "sharedPreferences":Landroid/content/SharedPreferences;
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 312
    .local v0, "editor":Landroid/content/SharedPreferences$Editor;
    const-string v2, "wasSeen"

    const/4 v3, 0x1

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 313
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 314
    return-void
.end method

.method protected onPause()V
    .locals 0

    .prologue
    .line 302
    invoke-super {p0}, Lengine/game/ListActivity;->onPause()V

    .line 303
    return-void
.end method

.method public onResume()V
    .locals 9

    .prologue
    const/4 v3, 0x0

    .line 254
    invoke-super {p0}, Lengine/game/ListActivity;->onResume()V

    .line 255
    const-string v1, "connectivity"

    invoke-virtual {p0, v1}, Lengine/game/ZacznijActivty;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/net/ConnectivityManager;

    .line 258
    .local v6, "conMan":Landroid/net/ConnectivityManager;
    const/4 v1, 0x0

    invoke-virtual {v6, v1}, Landroid/net/ConnectivityManager;->getNetworkInfo(I)Landroid/net/NetworkInfo;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/NetworkInfo;->getState()Landroid/net/NetworkInfo$State;

    move-result-object v7

    .line 261
    .local v7, "mobile":Landroid/net/NetworkInfo$State;
    const/4 v1, 0x1

    invoke-virtual {v6, v1}, Landroid/net/ConnectivityManager;->getNetworkInfo(I)Landroid/net/NetworkInfo;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/NetworkInfo;->getState()Landroid/net/NetworkInfo$State;

    move-result-object v8

    .line 263
    .local v8, "wifi":Landroid/net/NetworkInfo$State;
    sget-object v1, Landroid/net/NetworkInfo$State;->CONNECTED:Landroid/net/NetworkInfo$State;

    if-eq v7, v1, :cond_0

    .line 264
    sget-object v1, Landroid/net/NetworkInfo$State;->CONNECTING:Landroid/net/NetworkInfo$State;

    if-ne v7, v1, :cond_1

    .line 265
    :cond_0
    invoke-virtual {p0}, Lengine/game/ZacznijActivty;->loading()V

    .line 285
    :goto_0
    return-void

    .line 266
    :cond_1
    sget-object v1, Landroid/net/NetworkInfo$State;->CONNECTED:Landroid/net/NetworkInfo$State;

    if-eq v8, v1, :cond_2

    .line 267
    sget-object v1, Landroid/net/NetworkInfo$State;->CONNECTING:Landroid/net/NetworkInfo$State;

    if-ne v8, v1, :cond_3

    .line 268
    :cond_2
    invoke-virtual {p0}, Lengine/game/ZacznijActivty;->loading()V

    goto :goto_0

    .line 270
    :cond_3
    new-instance v0, Lengine/game/ZacznijActivty$3;

    invoke-direct {v0, p0, p0}, Lengine/game/ZacznijActivty$3;-><init>(Lengine/game/ZacznijActivty;Landroid/content/Context;)V

    .line 281
    .local v0, "d":Lengine/tools/DialogApp;
    const-string v2, "Brak po\u0139\u201a\u00c4\u2026czenia z internetem, dane nie zosta\u0139\u201ay zaktualizowane"

    move-object v1, p0

    move-object v4, v3

    move-object v5, v3

    invoke-virtual/range {v0 .. v5}, Lengine/tools/DialogApp;->ShowDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0
.end method

.method public setViewLevel()V
    .locals 11

    .prologue
    const/4 v3, 0x0

    const v6, 0x7f020003

    const/4 v5, -0x1

    .line 101
    iget-object v1, p0, Lengine/game/ZacznijActivty;->jsonObject:Lorg/json/JSONObject;

    if-eqz v1, :cond_9

    .line 102
    const v1, 0x7f070030

    invoke-virtual {p0, v1}, Lengine/game/ZacznijActivty;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/GridView;

    iput-object v1, p0, Lengine/game/ZacznijActivty;->gridView:Landroid/widget/GridView;

    .line 103
    sget-object v1, Lengine/game/logic/Levels;->levels:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    new-array v1, v1, [Ljava/lang/String;

    iput-object v1, p0, Lengine/game/ZacznijActivty;->items:[Ljava/lang/String;

    .line 104
    sget-object v1, Lengine/game/logic/Levels;->levels:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    new-array v1, v1, [Ljava/lang/String;

    iput-object v1, p0, Lengine/game/ZacznijActivty;->points:[Ljava/lang/String;

    .line 105
    sget-object v1, Lengine/game/logic/Levels;->levels:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    new-array v1, v1, [Ljava/lang/Integer;

    iput-object v1, p0, Lengine/game/ZacznijActivty;->buttonRes:[Ljava/lang/Integer;

    .line 106
    sget-object v1, Lengine/game/logic/Levels;->levels:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    new-array v1, v1, [Ljava/lang/Integer;

    iput-object v1, p0, Lengine/game/ZacznijActivty;->colors:[Ljava/lang/Integer;

    .line 107
    const/4 v9, 0x0

    .line 108
    .local v9, "previousLevel":Lengine/game/logic/Levels$Level;
    const/4 v7, 0x0

    .local v7, "i":I
    :goto_0
    sget-object v1, Lengine/game/logic/Levels;->levels:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lt v7, v1, :cond_0

    .line 165
    iget-object v10, p0, Lengine/game/ZacznijActivty;->gridView:Landroid/widget/GridView;

    new-instance v0, Lengine/game/LevelsAdapter;

    .line 166
    const v1, 0x7f030002

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget-object v3, p0, Lengine/game/ZacznijActivty;->items:[Ljava/lang/String;

    iget-object v4, p0, Lengine/game/ZacznijActivty;->points:[Ljava/lang/String;

    iget-object v5, p0, Lengine/game/ZacznijActivty;->buttonRes:[Ljava/lang/Integer;

    iget-object v6, p0, Lengine/game/ZacznijActivty;->colors:[Ljava/lang/Integer;

    move-object v1, p0

    invoke-direct/range {v0 .. v6}, Lengine/game/LevelsAdapter;-><init>(Landroid/content/Context;Ljava/lang/Integer;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/Integer;[Ljava/lang/Integer;)V

    .line 165
    invoke-virtual {v10, v0}, Landroid/widget/GridView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 167
    iget-object v1, p0, Lengine/game/ZacznijActivty;->gridView:Landroid/widget/GridView;

    invoke-virtual {v1, p0}, Landroid/widget/GridView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 185
    .end local v7    # "i":I
    .end local v9    # "previousLevel":Lengine/game/logic/Levels$Level;
    :goto_1
    return-void

    .line 110
    .restart local v7    # "i":I
    .restart local v9    # "previousLevel":Lengine/game/logic/Levels$Level;
    :cond_0
    sget-object v1, Lengine/game/logic/Levels;->levels:Ljava/util/ArrayList;

    invoke-virtual {v1, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lengine/game/logic/Levels$Level;

    .line 111
    .local v8, "level":Lengine/game/logic/Levels$Level;
    iget-boolean v1, v8, Lengine/game/logic/Levels$Level;->free:Z

    if-eqz v1, :cond_5

    iget-boolean v1, v8, Lengine/game/logic/Levels$Level;->active:Z

    if-eqz v1, :cond_5

    .line 113
    iget-object v1, p0, Lengine/game/ZacznijActivty;->colors:[Ljava/lang/Integer;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v1, v7

    .line 114
    iget v1, v8, Lengine/game/logic/Levels$Level;->wynik:I

    if-eq v1, v5, :cond_1

    .line 116
    iget-object v1, p0, Lengine/game/ZacznijActivty;->buttonRes:[Ljava/lang/Integer;

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v1, v7

    .line 117
    iget-object v1, p0, Lengine/game/ZacznijActivty;->items:[Ljava/lang/String;

    iget v2, v8, Lengine/game/logic/Levels$Level;->id:I

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v1, v7

    .line 118
    iget-object v1, p0, Lengine/game/ZacznijActivty;->points:[Ljava/lang/String;

    iget v2, v8, Lengine/game/logic/Levels$Level;->wynik:I

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v1, v7

    .line 134
    :goto_2
    move-object v9, v8

    .line 108
    :goto_3
    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    .line 122
    :cond_1
    if-eqz v9, :cond_2

    iget v1, v9, Lengine/game/logic/Levels$Level;->wynik:I

    if-ne v1, v5, :cond_3

    :cond_2
    if-nez v9, :cond_4

    .line 124
    :cond_3
    iget-object v1, p0, Lengine/game/ZacznijActivty;->items:[Ljava/lang/String;

    iget v2, v8, Lengine/game/logic/Levels$Level;->id:I

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v1, v7

    .line 125
    iget-object v1, p0, Lengine/game/ZacznijActivty;->buttonRes:[Ljava/lang/Integer;

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v1, v7

    .line 132
    :goto_4
    iget-object v1, p0, Lengine/game/ZacznijActivty;->points:[Ljava/lang/String;

    const-string v2, ""

    aput-object v2, v1, v7

    goto :goto_2

    .line 129
    :cond_4
    iget-object v1, p0, Lengine/game/ZacznijActivty;->items:[Ljava/lang/String;

    const-string v2, ""

    aput-object v2, v1, v7

    .line 130
    iget-object v1, p0, Lengine/game/ZacznijActivty;->buttonRes:[Ljava/lang/Integer;

    const v2, 0x7f020005

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v1, v7

    goto :goto_4

    .line 136
    :cond_5
    iget-boolean v1, v8, Lengine/game/logic/Levels$Level;->free:Z

    if-eqz v1, :cond_6

    .line 138
    iget-object v1, p0, Lengine/game/ZacznijActivty;->items:[Ljava/lang/String;

    iget v2, v8, Lengine/game/logic/Levels$Level;->id:I

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v1, v7

    .line 139
    iget-object v1, p0, Lengine/game/ZacznijActivty;->colors:[Ljava/lang/Integer;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v1, v7

    .line 140
    iget-object v1, p0, Lengine/game/ZacznijActivty;->buttonRes:[Ljava/lang/Integer;

    const v2, 0x7f020006

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v1, v7

    .line 141
    iget-object v1, p0, Lengine/game/ZacznijActivty;->points:[Ljava/lang/String;

    iget-object v2, v8, Lengine/game/logic/Levels$Level;->start_date:Ljava/lang/String;

    aput-object v2, v1, v7

    goto :goto_3

    .line 145
    :cond_6
    iget-boolean v1, v8, Lengine/game/logic/Levels$Level;->bougth:Z

    if-eqz v1, :cond_7

    .line 147
    iget-object v1, p0, Lengine/game/ZacznijActivty;->items:[Ljava/lang/String;

    iget v2, v8, Lengine/game/logic/Levels$Level;->id:I

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v1, v7

    .line 148
    iget-object v1, p0, Lengine/game/ZacznijActivty;->buttonRes:[Ljava/lang/Integer;

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v1, v7

    .line 155
    :goto_5
    iget-object v1, p0, Lengine/game/ZacznijActivty;->colors:[Ljava/lang/Integer;

    const/16 v2, 0xfc

    const/16 v3, 0xb8

    const/16 v4, 0x29

    invoke-static {v2, v3, v4}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v1, v7

    .line 156
    iget v1, v8, Lengine/game/logic/Levels$Level;->wynik:I

    if-eq v1, v5, :cond_8

    .line 157
    iget-object v1, p0, Lengine/game/ZacznijActivty;->points:[Ljava/lang/String;

    iget v2, v8, Lengine/game/logic/Levels$Level;->wynik:I

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v1, v7

    goto/16 :goto_3

    .line 152
    :cond_7
    iget-object v1, p0, Lengine/game/ZacznijActivty;->items:[Ljava/lang/String;

    const-string v2, ""

    aput-object v2, v1, v7

    .line 153
    iget-object v1, p0, Lengine/game/ZacznijActivty;->buttonRes:[Ljava/lang/Integer;

    const v2, 0x7f020004

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v1, v7

    goto :goto_5

    .line 159
    :cond_8
    iget-object v1, p0, Lengine/game/ZacznijActivty;->points:[Ljava/lang/String;

    const-string v2, ""

    aput-object v2, v1, v7

    goto/16 :goto_3

    .line 170
    .end local v7    # "i":I
    .end local v8    # "level":Lengine/game/logic/Levels$Level;
    .end local v9    # "previousLevel":Lengine/game/logic/Levels$Level;
    :cond_9
    new-instance v0, Lengine/game/ZacznijActivty$2;

    invoke-direct {v0, p0, p0}, Lengine/game/ZacznijActivty$2;-><init>(Lengine/game/ZacznijActivty;Landroid/content/Context;)V

    .line 181
    .local v0, "dialog":Lengine/tools/DialogApp;
    sget-object v1, Lengine/game/ZacznijActivty;->con:Landroid/content/Context;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "Brak danych, "

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 182
    const v4, 0x7f050023

    invoke-virtual {p0, v4}, Lengine/game/ZacznijActivty;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    move-object v4, v3

    move-object v5, v3

    .line 181
    invoke-virtual/range {v0 .. v5}, Lengine/tools/DialogApp;->ShowDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_1
.end method

.method public somethingEvent(Lengine/net/GlobalRequest;)V
    .locals 7
    .param p1, "request"    # Lengine/net/GlobalRequest;

    .prologue
    const/4 v3, 0x0

    .line 329
    invoke-virtual {p1}, Lengine/net/GlobalRequest;->getJsonObject()Lorg/json/JSONObject;

    move-result-object v1

    iput-object v1, p0, Lengine/game/ZacznijActivty;->jsonObject:Lorg/json/JSONObject;

    .line 331
    :try_start_0
    iget-object v1, p0, Lengine/game/ZacznijActivty;->jsonObject:Lorg/json/JSONObject;

    sget-object v2, Lengine/game/ZacznijActivty;->con:Landroid/content/Context;

    invoke-static {v1, v2}, Lengine/game/logic/Levels;->readLevels(Lorg/json/JSONObject;Landroid/content/Context;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 346
    :goto_0
    const-string v1, "levels"

    iget-object v2, p0, Lengine/game/ZacznijActivty;->jsonObject:Lorg/json/JSONObject;

    invoke-virtual {v2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v1, v2}, Lengine/game/ZacznijActivty;->saveJSON(Ljava/lang/String;Ljava/lang/String;)Z

    .line 347
    invoke-virtual {p0}, Lengine/game/ZacznijActivty;->setViewLevel()V

    .line 348
    return-void

    .line 332
    :catch_0
    move-exception v6

    .line 333
    .local v6, "e":Lorg/json/JSONException;
    new-instance v0, Lengine/game/ZacznijActivty$4;

    invoke-direct {v0, p0, p0}, Lengine/game/ZacznijActivty$4;-><init>(Lengine/game/ZacznijActivty;Landroid/content/Context;)V

    .line 344
    .local v0, "dialog":Lengine/tools/DialogApp;
    const-string v2, "B\u0139\u201a\u00c4\u2026d przetwarzania danych"

    move-object v1, p0

    move-object v4, v3

    move-object v5, v3

    invoke-virtual/range {v0 .. v5}, Lengine/tools/DialogApp;->ShowDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0
.end method
