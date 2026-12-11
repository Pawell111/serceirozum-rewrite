.class public Lengine/game/RankingActivty;
.super Lengine/game/ListActivity;
.source "RankingActivty.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field facebook:Lcom/facebook/android/Facebook;

.field private mBannerView:Lcom/smartadserver/android/library/ui/SASAdView;

.field tak:Z

.field private wynik:Ljava/lang/Integer;


# direct methods
.method public constructor <init>()V
    .locals 2

    .prologue
    .line 38
    invoke-direct {p0}, Lengine/game/ListActivity;-><init>()V

    .line 40
    new-instance v0, Lcom/facebook/android/Facebook;

    const-string v1, "150683695028447"

    invoke-direct {v0, v1}, Lcom/facebook/android/Facebook;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lengine/game/RankingActivty;->facebook:Lcom/facebook/android/Facebook;

    .line 41
    const/4 v0, 0x1

    iput-boolean v0, p0, Lengine/game/RankingActivty;->tak:Z

    .line 42
    const/4 v0, 0x0

    iput-object v0, p0, Lengine/game/RankingActivty;->wynik:Ljava/lang/Integer;

    .line 38
    return-void
.end method

.method static synthetic access$0(Lengine/game/RankingActivty;)Lcom/smartadserver/android/library/ui/SASAdView;
    .locals 1

    .prologue
    .line 43
    iget-object v0, p0, Lengine/game/RankingActivty;->mBannerView:Lcom/smartadserver/android/library/ui/SASAdView;

    return-object v0
.end method

.method static synthetic access$1(Lengine/game/RankingActivty;)Ljava/lang/Integer;
    .locals 1

    .prologue
    .line 42
    iget-object v0, p0, Lengine/game/RankingActivty;->wynik:Ljava/lang/Integer;

    return-object v0
.end method


# virtual methods
.method public errorEvent(Lengine/net/GlobalRequest;Ljava/lang/String;Lengine/tools/MyViewId;)V
    .locals 6
    .param p1, "request"    # Lengine/net/GlobalRequest;
    .param p2, "code"    # Ljava/lang/String;
    .param p3, "myViewId"    # Lengine/tools/MyViewId;

    .prologue
    const/4 v3, 0x0

    .line 252
    new-instance v0, Lengine/game/RankingActivty$3;

    invoke-direct {v0, p0, p0}, Lengine/game/RankingActivty$3;-><init>(Lengine/game/RankingActivty;Landroid/content/Context;)V

    .line 267
    .local v0, "dialog":Lengine/tools/DialogApp;
    const-string v2, "Niestety nie uda\u0139\u201ao si\u00c4\u2122 pobra\u00c4\u2021 aktualnego rankingu. Sprawd\u0139\u015f swoje po\u0139\u201a\u00c4\u2026czenie z internetem i spr\u0102\u0142buj ponownie"

    move-object v1, p0

    move-object v4, v3

    move-object v5, v3

    invoke-virtual/range {v0 .. v5}, Lengine/tools/DialogApp;->ShowDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 269
    return-void
.end method

.method public loadBanner()V
    .locals 5

    .prologue
    .line 81
    iget-object v0, p0, Lengine/game/RankingActivty;->mBannerView:Lcom/smartadserver/android/library/ui/SASAdView;

    const v1, 0xc65b

    const-string v2, "366864"

    const/16 v3, 0x3a62

    const/4 v4, 0x0

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/smartadserver/android/library/ui/SASAdView;->loadAd(ILjava/lang/String;IZ)V

    .line 82
    return-void
.end method

.method public myActivityResult(IILandroid/content/Intent;)V
    .locals 1
    .param p1, "requestCode"    # I
    .param p2, "resultCode"    # I
    .param p3, "intent"    # Landroid/content/Intent;

    .prologue
    .line 285
    iget-object v0, p0, Lengine/game/RankingActivty;->facebook:Lcom/facebook/android/Facebook;

    invoke-virtual {v0, p1, p2, p3}, Lcom/facebook/android/Facebook;->authorizeCallback(IILandroid/content/Intent;)V

    .line 286
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 4
    .param p1, "arg0"    # Landroid/view/View;

    .prologue
    const/4 v1, 0x0

    .line 155
    const v0, 0x7f07000f

    invoke-virtual {p0, v0}, Lengine/game/RankingActivty;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-ne p1, v0, :cond_1

    .line 156
    invoke-virtual {p0}, Lengine/game/RankingActivty;->finish()V

    .line 217
    :cond_0
    :goto_0
    return-void

    .line 157
    :cond_1
    const v0, 0x7f070029

    invoke-virtual {p0, v0}, Lengine/game/RankingActivty;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-ne p1, v0, :cond_0

    .line 159
    iget-object v0, p0, Lengine/game/RankingActivty;->wynik:Ljava/lang/Integer;

    if-eqz v0, :cond_2

    .line 161
    iget-object v0, p0, Lengine/game/RankingActivty;->facebook:Lcom/facebook/android/Facebook;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, "publish_stream"

    aput-object v3, v1, v2

    new-instance v2, Lengine/game/RankingActivty$2;

    invoke-direct {v2, p0}, Lengine/game/RankingActivty$2;-><init>(Lengine/game/RankingActivty;)V

    invoke-virtual {v0, p0, v1, v2}, Lcom/facebook/android/Facebook;->authorize(Landroid/app/Activity;[Ljava/lang/String;Lcom/facebook/android/Facebook$DialogListener;)V

    goto :goto_0

    .line 214
    :cond_2
    const-string v0, "Nie uda\u0139\u201ao si\u00c4\u2122 pobra\u00c4\u2021 wyniku, spr\u0102\u0142buj jeszcze raz"

    invoke-static {p0, v0, v1, v1}, Lengine/tools/DialogApp;->ShowDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 4
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    .line 47
    invoke-super {p0, p1}, Lengine/game/ListActivity;->onCreate(Landroid/os/Bundle;)V

    .line 51
    const v2, 0x7f030008

    invoke-virtual {p0, v2}, Lengine/game/RankingActivty;->setContentView(I)V

    .line 52
    const/4 v2, 0x1

    iput-boolean v2, p0, Lengine/game/RankingActivty;->tak:Z

    .line 53
    const v2, 0x7f07000f

    invoke-virtual {p0, v2}, Lengine/game/RankingActivty;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 54
    .local v0, "menu":Landroid/widget/Button;
    invoke-virtual {v0, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 56
    const v2, 0x7f070029

    invoke-virtual {p0, v2}, Lengine/game/RankingActivty;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    .line 57
    .local v1, "publikuj":Landroid/widget/Button;
    invoke-virtual {v1, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 59
    invoke-virtual {p0}, Lengine/game/RankingActivty;->ranking()V

    .line 64
    const v2, 0x7f07002a

    invoke-virtual {p0, v2}, Lengine/game/RankingActivty;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lcom/smartadserver/android/library/ui/SASAdView;

    iput-object v2, p0, Lengine/game/RankingActivty;->mBannerView:Lcom/smartadserver/android/library/ui/SASAdView;

    .line 65
    iget-object v2, p0, Lengine/game/RankingActivty;->mBannerView:Lcom/smartadserver/android/library/ui/SASAdView;

    new-instance v3, Lengine/game/RankingActivty$1;

    invoke-direct {v3, p0}, Lengine/game/RankingActivty$1;-><init>(Lengine/game/RankingActivty;)V

    invoke-virtual {v2, v3}, Lcom/smartadserver/android/library/ui/SASAdView;->addCloseButton(Landroid/view/View$OnClickListener;)V

    .line 74
    invoke-virtual {p0}, Lengine/game/RankingActivty;->loadBanner()V

    .line 75
    return-void
.end method

.method protected onDestroy()V
    .locals 4

    .prologue
    .line 144
    invoke-super {p0}, Lengine/game/ListActivity;->onDestroy()V

    .line 145
    const-string v2, "bannerViews"

    const/4 v3, 0x0

    invoke-virtual {p0, v2, v3}, Lengine/game/RankingActivty;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 146
    .local v1, "sharedPreferences":Landroid/content/SharedPreferences;
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 147
    .local v0, "editor":Landroid/content/SharedPreferences$Editor;
    const-string v2, "wasSeen"

    const/4 v3, 0x1

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 148
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 149
    return-void
.end method

.method protected onPause()V
    .locals 0

    .prologue
    .line 135
    invoke-super {p0}, Lengine/game/ListActivity;->onPause()V

    .line 136
    return-void
.end method

.method public ranking()V
    .locals 17

    .prologue
    .line 85
    const-string v1, "phone"

    move-object/from16 v0, p0

    invoke-virtual {v0, v1}, Lengine/game/RankingActivty;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Landroid/telephony/TelephonyManager;

    .line 86
    .local v10, "tManager":Landroid/telephony/TelephonyManager;
    invoke-virtual {v10}, Landroid/telephony/TelephonyManager;->getDeviceId()Ljava/lang/String;

    move-result-object v16

    .line 88
    .local v16, "uid":Ljava/lang/String;
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 89
    .local v6, "send":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/util/ArrayList<Ljava/lang/String;>;>;"
    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    .line 91
    .local v11, "temp":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    const-string v1, "data"

    invoke-virtual {v11, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 92
    const-string v1, "_method"

    invoke-virtual {v11, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 93
    const-string v1, "POST"

    invoke-virtual {v11, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 94
    invoke-virtual {v6, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 96
    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    .line 97
    .local v12, "temp2":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    const-string v1, "data"

    invoke-virtual {v12, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 98
    const-string v1, "data[User][token]"

    invoke-virtual {v12, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 99
    move-object/from16 v0, v16

    invoke-virtual {v12, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 100
    invoke-virtual {v6, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 102
    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13}, Ljava/util/ArrayList;-><init>()V

    .line 103
    .local v13, "temp3":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    const-string v1, "data"

    invoke-virtual {v13, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 104
    const-string v1, "data[Installation][platform]"

    invoke-virtual {v13, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 105
    const-string v1, "android"

    invoke-virtual {v13, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 106
    invoke-virtual {v6, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 108
    new-instance v14, Ljava/util/ArrayList;

    invoke-direct {v14}, Ljava/util/ArrayList;-><init>()V

    .line 109
    .local v14, "temp4":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    const-string v1, "data"

    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 110
    const-string v1, "data[Result][count]"

    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 111
    const-string v1, "10"

    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 112
    invoke-virtual {v6, v14}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 114
    new-instance v15, Ljava/util/ArrayList;

    invoke-direct {v15}, Ljava/util/ArrayList;-><init>()V

    .line 115
    .local v15, "temp5":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    const-string v1, "data"

    invoke-virtual {v15, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 116
    const-string v1, "data[Correct][hash]"

    invoke-virtual {v15, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 117
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v0, v16

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "android10"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "dbb578f1731efbdf7cb32eb74851abba"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lengine/tools/DataStatic;->MD5(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v15, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 118
    invoke-virtual {v6, v15}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 122
    new-instance v8, Lengine/tools/MyViewId;

    const/16 v1, 0xb

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v5, 0x0

    invoke-direct {v8, v1, v2, v3, v5}, Lengine/tools/MyViewId;-><init>(Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/String;Lengine/tools/MyAdapterId;)V

    .line 126
    .local v8, "myViewId2":Lengine/tools/MyViewId;
    new-instance v4, Lengine/tools/MyHeader;

    const-string v1, "application/x-www-form-urlencoded"

    const/4 v2, 0x0

    invoke-direct {v4, v1, v2}, Lengine/tools/MyHeader;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 128
    .local v4, "myHeader":Lengine/tools/MyHeader;
    const/4 v2, 0x0

    const-string v3, "http://api.serceirozum.atomclick.co/results/get_results"

    const-string v5, "POST"

    .line 129
    const/4 v7, 0x0

    const/4 v9, 0x1

    move-object/from16 v1, p0

    .line 128
    invoke-virtual/range {v1 .. v9}, Lengine/game/RankingActivty;->creatRootList(ILjava/lang/String;Lengine/tools/MyHeader;Ljava/lang/String;Ljava/util/ArrayList;Ljava/lang/String;Lengine/tools/MyViewId;Z)V

    .line 130
    return-void
.end method

.method public somethingEvent(Lengine/net/GlobalRequest;)V
    .locals 8
    .param p1, "request"    # Lengine/net/GlobalRequest;

    .prologue
    .line 222
    const v6, 0x7f070028

    :try_start_0
    invoke-virtual {p0, v6}, Lengine/game/RankingActivty;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/LinearLayout;

    .line 223
    .local v5, "root":Landroid/widget/LinearLayout;
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    invoke-virtual {p1}, Lengine/net/GlobalRequest;->getJsonObject()Lorg/json/JSONObject;

    move-result-object v6

    const-string v7, "Results"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v6

    invoke-virtual {v6}, Lorg/json/JSONArray;->length()I

    move-result v6

    if-lt v2, v6, :cond_0

    .line 248
    .end local v2    # "i":I
    .end local v5    # "root":Landroid/widget/LinearLayout;
    :goto_1
    return-void

    .line 224
    .restart local v2    # "i":I
    .restart local v5    # "root":Landroid/widget/LinearLayout;
    :cond_0
    invoke-virtual {p1}, Lengine/net/GlobalRequest;->getJsonObject()Lorg/json/JSONObject;

    move-result-object v6

    const-string v7, "Results"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v6

    invoke-virtual {v6, v2}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    .line 226
    .local v4, "result":Lorg/json/JSONObject;
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 227
    .local v1, "element":Landroid/widget/TextView;
    const/16 v6, 0x11

    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setGravity(I)V

    .line 228
    const/4 v6, -0x1

    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 229
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x1

    const/4 v7, -0x2

    invoke-direct {v3, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 230
    .local v3, "params":Landroid/widget/LinearLayout$LayoutParams;
    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 231
    const-string v6, "player"

    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v7, "1"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    .line 232
    const-string v6, "result"

    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    iput-object v6, p0, Lengine/game/RankingActivty;->wynik:Ljava/lang/Integer;

    .line 233
    sget-object v6, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 237
    :cond_1
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "nick"

    invoke-virtual {v4, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 238
    const-string v7, "........................"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    .line 239
    const-string v7, "result"

    invoke-virtual {v4, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 237
    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 240
    invoke-virtual {v5, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 223
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_0

    .line 244
    .end local v1    # "element":Landroid/widget/TextView;
    .end local v2    # "i":I
    .end local v3    # "params":Landroid/widget/LinearLayout$LayoutParams;
    .end local v4    # "result":Lorg/json/JSONObject;
    .end local v5    # "root":Landroid/widget/LinearLayout;
    :catch_0
    move-exception v0

    .line 246
    .local v0, "e":Lorg/json/JSONException;
    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    goto :goto_1
.end method
