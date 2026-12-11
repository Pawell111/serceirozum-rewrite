.class public Lengine/game/StartActivty;
.super Landroid/app/Activity;
.source "StartActivty.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "StartActivity"


# instance fields
.field private bannerViews:I

.field private dialog:Landroid/app/Dialog;

.field private mFullBannerView:Lcom/smartadserver/android/library/SASInterstitialView;

.field main:Lengine/game/MainGamePanel;


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 38
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method static synthetic access$0(Lengine/game/StartActivty;)Lcom/smartadserver/android/library/SASInterstitialView;
    .locals 1

    .prologue
    .line 47
    iget-object v0, p0, Lengine/game/StartActivty;->mFullBannerView:Lcom/smartadserver/android/library/SASInterstitialView;

    return-object v0
.end method

.method static synthetic access$1(Lengine/game/StartActivty;)Landroid/app/Dialog;
    .locals 1

    .prologue
    .line 41
    iget-object v0, p0, Lengine/game/StartActivty;->dialog:Landroid/app/Dialog;

    return-object v0
.end method


# virtual methods
.method public closeDialog(Landroid/view/View;)V
    .locals 1
    .param p1, "v"    # Landroid/view/View;

    .prologue
    .line 185
    iget-object v0, p0, Lengine/game/StartActivty;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    .line 186
    return-void
.end method

.method public dpToPx(I)I
    .locals 5
    .param p1, "dp"    # I

    .prologue
    .line 169
    invoke-virtual {p0}, Lengine/game/StartActivty;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    .line 170
    .local v0, "displayMetrics":Landroid/util/DisplayMetrics;
    int-to-float v2, p1

    iget v3, v0, Landroid/util/DisplayMetrics;->xdpi:F

    const/high16 v4, 0x43200000    # 160.0f

    div-float/2addr v3, v4

    mul-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v1

    .line 171
    .local v1, "px":I
    return v1
.end method

.method public loadFullBanner()V
    .locals 5

    .prologue
    const/4 v4, 0x0

    .line 51
    iget-object v0, p0, Lengine/game/StartActivty;->mFullBannerView:Lcom/smartadserver/android/library/SASInterstitialView;

    invoke-virtual {v0, v4}, Lcom/smartadserver/android/library/SASInterstitialView;->setVisibility(I)V

    .line 52
    iget-object v0, p0, Lengine/game/StartActivty;->mFullBannerView:Lcom/smartadserver/android/library/SASInterstitialView;

    const v1, 0xc65b

    const-string v2, "366866"

    const/16 v3, 0x3a62

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/smartadserver/android/library/SASInterstitialView;->loadAd(ILjava/lang/String;IZ)V

    .line 53
    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 3
    .param p1, "requestCode"    # I
    .param p2, "resultCode"    # I
    .param p3, "intent"    # Landroid/content/Intent;

    .prologue
    const/4 v2, 0x0

    .line 249
    const/4 v1, 0x2

    if-ne p2, v1, :cond_1

    .line 251
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lengine/game/ZacznijActivty;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 252
    .local v0, "dialog":Landroid/content/Intent;
    invoke-virtual {p0, v0, v2}, Lengine/game/StartActivty;->startActivityForResult(Landroid/content/Intent;I)V

    .line 266
    .end local v0    # "dialog":Landroid/content/Intent;
    :cond_0
    :goto_0
    return-void

    .line 254
    :cond_1
    const/16 v1, 0x63

    if-le p2, v1, :cond_2

    .line 257
    add-int/lit8 v1, p2, -0x64

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    sput-object v1, Lengine/cache/StaticIDMap;->eventStartGame:Ljava/lang/Integer;

    .line 258
    sput-boolean v2, Lengine/cache/StaticIDMap;->platny:Z

    goto :goto_0

    .line 260
    :cond_2
    const/16 v1, 0xc7

    if-le p2, v1, :cond_0

    .line 263
    add-int/lit8 v1, p2, -0x64

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    sput-object v1, Lengine/cache/StaticIDMap;->eventStartGame:Ljava/lang/Integer;

    .line 264
    const/4 v1, 0x1

    sput-boolean v1, Lengine/cache/StaticIDMap;->platny:Z

    goto :goto_0
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 13
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    const/16 v11, 0x400

    const/4 v12, 0x0

    .line 59
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 61
    const/4 v10, 0x1

    invoke-virtual {p0, v10}, Lengine/game/StartActivty;->requestWindowFeature(I)Z

    .line 62
    invoke-virtual {p0}, Lengine/game/StartActivty;->getWindow()Landroid/view/Window;

    move-result-object v10

    invoke-virtual {v10, v11, v11}, Landroid/view/Window;->setFlags(II)V

    .line 63
    const/4 v7, 0x0

    .line 66
    .local v7, "sfx":Ljava/lang/String;
    :try_start_0
    const-string v10, "sfxon"

    invoke-static {v10, p0}, Lengine/tools/DataStatic;->loadJSON(Ljava/lang/String;Landroid/content/Context;)Ljava/lang/String;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v7

    .line 74
    :goto_0
    if-nez v7, :cond_0

    .line 76
    const-string v10, "sfxon"

    const-string v11, "yes"

    invoke-static {v10, v11, p0}, Lengine/tools/DataStatic;->saveJSON(Ljava/lang/String;Ljava/lang/String;Landroid/content/Context;)Z

    .line 78
    :cond_0
    new-instance v10, Lengine/game/MainGamePanel;

    invoke-direct {v10, p0, v12, p0}, Lengine/game/MainGamePanel;-><init>(Landroid/content/Context;ILandroid/app/Activity;)V

    iput-object v10, p0, Lengine/game/StartActivty;->main:Lengine/game/MainGamePanel;

    .line 81
    iget-object v10, p0, Lengine/game/StartActivty;->main:Lengine/game/MainGamePanel;

    invoke-virtual {p0, v10}, Lengine/game/StartActivty;->setContentView(Landroid/view/View;)V

    .line 83
    const-string v10, "bannerViews"

    invoke-virtual {p0, v10, v12}, Lengine/game/StartActivty;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v8

    .line 84
    .local v8, "sharedPreferences":Landroid/content/SharedPreferences;
    const-string v10, "count"

    invoke-interface {v8, v10, v12}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    .line 85
    .local v0, "count":I
    const-string v10, "wasSeen"

    invoke-interface {v8, v10, v12}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    .line 86
    .local v3, "firstView":Z
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v10

    invoke-virtual {v10}, Ljava/util/Locale;->getDisplayLanguage()Ljava/lang/String;

    move-result-object v4

    .line 87
    .local v4, "lang":Ljava/lang/String;
    const/4 v10, 0x3

    if-ge v0, v10, :cond_1

    if-nez v3, :cond_1

    const-string v10, "polski"

    invoke-virtual {v4, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_1

    .line 88
    invoke-virtual {p0}, Lengine/game/StartActivty;->showSiR3Baner()V

    .line 91
    :cond_1
    new-instance v10, Lcom/smartadserver/android/library/SASInterstitialView;

    invoke-direct {v10, p0}, Lcom/smartadserver/android/library/SASInterstitialView;-><init>(Landroid/content/Context;)V

    iput-object v10, p0, Lengine/game/StartActivty;->mFullBannerView:Lcom/smartadserver/android/library/SASInterstitialView;

    .line 92
    iget-object v10, p0, Lengine/game/StartActivty;->mFullBannerView:Lcom/smartadserver/android/library/SASInterstitialView;

    new-instance v11, Lengine/game/StartActivty$1;

    invoke-direct {v11, p0}, Lengine/game/StartActivty$1;-><init>(Lengine/game/StartActivty;)V

    invoke-virtual {v10, v11}, Lcom/smartadserver/android/library/SASInterstitialView;->addCloseButton(Landroid/view/View$OnClickListener;)V

    .line 101
    invoke-virtual {p0}, Lengine/game/StartActivty;->loadFullBanner()V

    .line 104
    const/4 v6, 0x0

    .line 107
    .local v6, "musicidid":Ljava/lang/String;
    :try_start_1
    const-string v10, "musicid"

    invoke-static {v10, p0}, Lengine/tools/DataStatic;->loadJSON(Ljava/lang/String;Landroid/content/Context;)Ljava/lang/String;
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    move-result-object v6

    .line 114
    :goto_1
    if-nez v6, :cond_2

    .line 116
    const-string v10, "musicid"

    const-string v11, "1"

    invoke-static {v10, v11, p0}, Lengine/tools/DataStatic;->saveJSON(Ljava/lang/String;Ljava/lang/String;Landroid/content/Context;)Z

    .line 119
    :cond_2
    const/4 v5, 0x0

    .line 122
    .local v5, "music":Ljava/lang/String;
    :try_start_2
    const-string v10, "musicon"

    invoke-static {v10, p0}, Lengine/tools/DataStatic;->loadJSON(Ljava/lang/String;Landroid/content/Context;)Ljava/lang/String;
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_2

    move-result-object v5

    .line 129
    :goto_2
    if-nez v5, :cond_3

    .line 131
    const-string v10, "musicon"

    const-string v11, "yes"

    invoke-static {v10, v11, p0}, Lengine/tools/DataStatic;->saveJSON(Ljava/lang/String;Ljava/lang/String;Landroid/content/Context;)Z

    .line 134
    :cond_3
    const/4 v1, 0x0

    .line 137
    .local v1, "dial":Ljava/lang/String;
    :try_start_3
    const-string v10, "dialon"

    invoke-static {v10, p0}, Lengine/tools/DataStatic;->loadJSON(Ljava/lang/String;Landroid/content/Context;)Ljava/lang/String;
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_3

    move-result-object v1

    .line 145
    :goto_3
    if-nez v1, :cond_4

    .line 147
    const-string v10, "dialon"

    const-string v11, "yes"

    invoke-static {v10, v11, p0}, Lengine/tools/DataStatic;->saveJSON(Ljava/lang/String;Ljava/lang/String;Landroid/content/Context;)Z

    .line 150
    :cond_4
    const/4 v9, 0x0

    .line 153
    .local v9, "zapiss":Ljava/lang/String;
    :try_start_4
    const-string v10, "zapiss"

    invoke-static {v10, p0}, Lengine/tools/DataStatic;->loadJSON(Ljava/lang/String;Landroid/content/Context;)Ljava/lang/String;
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_4

    move-result-object v9

    .line 160
    :goto_4
    if-nez v9, :cond_5

    .line 162
    const-string v10, "zapiss"

    const-string v11, "no"

    invoke-static {v10, v11, p0}, Lengine/tools/DataStatic;->saveJSON(Ljava/lang/String;Ljava/lang/String;Landroid/content/Context;)Z

    .line 164
    :cond_5
    return-void

    .line 68
    .end local v0    # "count":I
    .end local v1    # "dial":Ljava/lang/String;
    .end local v3    # "firstView":Z
    .end local v4    # "lang":Ljava/lang/String;
    .end local v5    # "music":Ljava/lang/String;
    .end local v6    # "musicidid":Ljava/lang/String;
    .end local v8    # "sharedPreferences":Landroid/content/SharedPreferences;
    .end local v9    # "zapiss":Ljava/lang/String;
    :catch_0
    move-exception v2

    .line 71
    .local v2, "e":Ljava/io/IOException;
    invoke-virtual {v2}, Ljava/io/IOException;->printStackTrace()V

    goto/16 :goto_0

    .line 108
    .end local v2    # "e":Ljava/io/IOException;
    .restart local v0    # "count":I
    .restart local v3    # "firstView":Z
    .restart local v4    # "lang":Ljava/lang/String;
    .restart local v6    # "musicidid":Ljava/lang/String;
    .restart local v8    # "sharedPreferences":Landroid/content/SharedPreferences;
    :catch_1
    move-exception v2

    .line 111
    .restart local v2    # "e":Ljava/io/IOException;
    invoke-virtual {v2}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_1

    .line 123
    .end local v2    # "e":Ljava/io/IOException;
    .restart local v5    # "music":Ljava/lang/String;
    :catch_2
    move-exception v2

    .line 126
    .restart local v2    # "e":Ljava/io/IOException;
    invoke-virtual {v2}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_2

    .line 139
    .end local v2    # "e":Ljava/io/IOException;
    .restart local v1    # "dial":Ljava/lang/String;
    :catch_3
    move-exception v2

    .line 142
    .restart local v2    # "e":Ljava/io/IOException;
    invoke-virtual {v2}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_3

    .line 154
    .end local v2    # "e":Ljava/io/IOException;
    .restart local v9    # "zapiss":Ljava/lang/String;
    :catch_4
    move-exception v2

    .line 157
    .restart local v2    # "e":Ljava/io/IOException;
    invoke-virtual {v2}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_4
.end method

.method protected onDestroy()V
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 390
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 391
    iget-object v2, p0, Lengine/game/StartActivty;->mFullBannerView:Lcom/smartadserver/android/library/SASInterstitialView;

    invoke-virtual {v2}, Lcom/smartadserver/android/library/SASInterstitialView;->onDestroy()V

    .line 393
    iget-object v2, p0, Lengine/game/StartActivty;->main:Lengine/game/MainGamePanel;

    invoke-virtual {v2}, Lengine/game/MainGamePanel;->destroyDrawingCache()V

    .line 394
    const/4 v2, 0x0

    iput-object v2, p0, Lengine/game/StartActivty;->main:Lengine/game/MainGamePanel;

    .line 396
    const-string v2, "bannerViews"

    invoke-virtual {p0, v2, v3}, Lengine/game/StartActivty;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 397
    .local v1, "sharedPreferences":Landroid/content/SharedPreferences;
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 398
    .local v0, "editor":Landroid/content/SharedPreferences$Editor;
    const-string v2, "wasSeen"

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 399
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 404
    return-void
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 3
    .param p1, "keyCode"    # I
    .param p2, "event"    # Landroid/view/KeyEvent;

    .prologue
    const/4 v0, 0x1

    .line 354
    const/4 v1, 0x4

    if-ne p1, v1, :cond_3

    .line 357
    sget-object v1, Lengine/game/logic/GameManager;->currentMap:Lengine/map/AbstractMap;

    if-eqz v1, :cond_1

    iget-object v1, p0, Lengine/game/StartActivty;->main:Lengine/game/MainGamePanel;

    invoke-virtual {v1}, Lengine/game/MainGamePanel;->getGameManager()Lengine/game/logic/GameManager;

    move-result-object v1

    iget-boolean v1, v1, Lengine/game/logic/GameManager;->reloading:Z

    if-nez v1, :cond_1

    iget-object v1, p0, Lengine/game/StartActivty;->main:Lengine/game/MainGamePanel;

    invoke-virtual {v1}, Lengine/game/MainGamePanel;->getGameManager()Lengine/game/logic/GameManager;

    move-result-object v1

    iget-boolean v1, v1, Lengine/game/logic/GameManager;->pause:Z

    if-nez v1, :cond_1

    .line 360
    iget-object v1, p0, Lengine/game/StartActivty;->main:Lengine/game/MainGamePanel;

    invoke-virtual {v1}, Lengine/game/MainGamePanel;->getGameManager()Lengine/game/logic/GameManager;

    move-result-object v1

    iput-boolean v0, v1, Lengine/game/logic/GameManager;->pause:Z

    .line 361
    iget-object v1, p0, Lengine/game/StartActivty;->main:Lengine/game/MainGamePanel;

    invoke-virtual {v1}, Lengine/game/MainGamePanel;->getGameManager()Lengine/game/logic/GameManager;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lengine/game/logic/GameManager;->pause(Lengine/map/AbstractMap;)V

    .line 379
    :cond_0
    :goto_0
    return v0

    .line 363
    :cond_1
    sget-object v1, Lengine/game/logic/GameManager;->currentMap:Lengine/map/AbstractMap;

    if-eqz v1, :cond_2

    iget-object v1, p0, Lengine/game/StartActivty;->main:Lengine/game/MainGamePanel;

    invoke-virtual {v1}, Lengine/game/MainGamePanel;->getGameManager()Lengine/game/logic/GameManager;

    move-result-object v1

    iget-boolean v1, v1, Lengine/game/logic/GameManager;->reloading:Z

    if-nez v1, :cond_2

    iget-object v1, p0, Lengine/game/StartActivty;->main:Lengine/game/MainGamePanel;

    invoke-virtual {v1}, Lengine/game/MainGamePanel;->getGameManager()Lengine/game/logic/GameManager;

    move-result-object v1

    iget-boolean v1, v1, Lengine/game/logic/GameManager;->pause:Z

    if-eqz v1, :cond_2

    .line 365
    iget-object v1, p0, Lengine/game/StartActivty;->main:Lengine/game/MainGamePanel;

    invoke-virtual {v1}, Lengine/game/MainGamePanel;->getGameManager()Lengine/game/logic/GameManager;

    move-result-object v1

    invoke-virtual {v1}, Lengine/game/logic/GameManager;->goToMainMenu()V

    goto :goto_0

    .line 369
    :cond_2
    invoke-super {p0, p1, p2}, Landroid/app/Activity;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result v0

    goto :goto_0

    .line 374
    :cond_3
    const/16 v1, 0x54

    if-eq p1, v1, :cond_0

    .line 379
    invoke-super {p0, p1, p2}, Landroid/app/Activity;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result v0

    goto :goto_0
.end method

.method protected onPause()V
    .locals 2

    .prologue
    .line 272
    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    .line 275
    sget-object v0, Lengine/game/logic/GameManager;->currentMap:Lengine/map/AbstractMap;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lengine/game/StartActivty;->main:Lengine/game/MainGamePanel;

    invoke-virtual {v0}, Lengine/game/MainGamePanel;->getGameManager()Lengine/game/logic/GameManager;

    move-result-object v0

    iget-boolean v0, v0, Lengine/game/logic/GameManager;->isWin:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lengine/game/StartActivty;->main:Lengine/game/MainGamePanel;

    invoke-virtual {v0}, Lengine/game/MainGamePanel;->getGameManager()Lengine/game/logic/GameManager;

    move-result-object v0

    iget-boolean v0, v0, Lengine/game/logic/GameManager;->pause:Z

    if-nez v0, :cond_0

    .line 276
    iget-object v0, p0, Lengine/game/StartActivty;->main:Lengine/game/MainGamePanel;

    invoke-virtual {v0}, Lengine/game/MainGamePanel;->getGameManager()Lengine/game/logic/GameManager;

    move-result-object v0

    sget-object v1, Lengine/game/logic/GameManager;->currentMap:Lengine/map/AbstractMap;

    invoke-virtual {v0, v1}, Lengine/game/logic/GameManager;->pause(Lengine/map/AbstractMap;)V

    .line 277
    :cond_0
    iget-object v0, p0, Lengine/game/StartActivty;->main:Lengine/game/MainGamePanel;

    invoke-virtual {v0}, Lengine/game/MainGamePanel;->getGameManager()Lengine/game/logic/GameManager;

    move-result-object v0

    iget-object v0, v0, Lengine/game/logic/GameManager;->sfx:Lengine/audio/Sfx;

    invoke-virtual {v0}, Lengine/audio/Sfx;->pauseMusic()V

    .line 284
    return-void
.end method

.method protected onResume()V
    .locals 5

    .prologue
    .line 290
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 296
    const/4 v1, 0x0

    .line 299
    .local v1, "music":Ljava/lang/String;
    :try_start_0
    const-string v3, "musicon"

    invoke-static {v3, p0}, Lengine/tools/DataStatic;->loadJSON(Ljava/lang/String;Landroid/content/Context;)Ljava/lang/String;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v1

    .line 306
    :goto_0
    if-eqz v1, :cond_0

    .line 308
    const-string v3, "yes"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 310
    sget-object v3, Lengine/game/logic/GameManager;->currentMap:Lengine/map/AbstractMap;

    if-nez v3, :cond_1

    .line 311
    iget-object v3, p0, Lengine/game/StartActivty;->main:Lengine/game/MainGamePanel;

    invoke-virtual {v3}, Lengine/game/MainGamePanel;->getGameManager()Lengine/game/logic/GameManager;

    move-result-object v3

    iget-object v3, v3, Lengine/game/logic/GameManager;->sfx:Lengine/audio/Sfx;

    const v4, 0x7f040003

    invoke-virtual {v3, v4}, Lengine/audio/Sfx;->playMusic(I)V

    .line 348
    :cond_0
    :goto_1
    return-void

    .line 300
    :catch_0
    move-exception v0

    .line 303
    .local v0, "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_0

    .line 314
    .end local v0    # "e":Ljava/io/IOException;
    :cond_1
    const/4 v2, 0x0

    .line 317
    .local v2, "musicidid":Ljava/lang/String;
    :try_start_1
    const-string v3, "musicid"

    invoke-static {v3, p0}, Lengine/tools/DataStatic;->loadJSON(Ljava/lang/String;Landroid/content/Context;)Ljava/lang/String;
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    move-result-object v2

    .line 324
    :goto_2
    if-nez v2, :cond_2

    .line 326
    const-string v3, "musicid"

    const-string v4, "1"

    invoke-static {v3, v4, p0}, Lengine/tools/DataStatic;->saveJSON(Ljava/lang/String;Ljava/lang/String;Landroid/content/Context;)Z

    .line 329
    :cond_2
    const-string v3, "1"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 330
    iget-object v3, p0, Lengine/game/StartActivty;->main:Lengine/game/MainGamePanel;

    invoke-virtual {v3}, Lengine/game/MainGamePanel;->getGameManager()Lengine/game/logic/GameManager;

    move-result-object v3

    iget-object v3, v3, Lengine/game/logic/GameManager;->sfx:Lengine/audio/Sfx;

    const v4, 0x7f040001

    invoke-virtual {v3, v4}, Lengine/audio/Sfx;->playMusic(I)V

    goto :goto_1

    .line 318
    :catch_1
    move-exception v0

    .line 321
    .restart local v0    # "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_2

    .line 332
    .end local v0    # "e":Ljava/io/IOException;
    :cond_3
    iget-object v3, p0, Lengine/game/StartActivty;->main:Lengine/game/MainGamePanel;

    invoke-virtual {v3}, Lengine/game/MainGamePanel;->getGameManager()Lengine/game/logic/GameManager;

    move-result-object v3

    iget-object v3, v3, Lengine/game/logic/GameManager;->sfx:Lengine/audio/Sfx;

    const v4, 0x7f040002

    invoke-virtual {v3, v4}, Lengine/audio/Sfx;->playMusic(I)V

    goto :goto_1
.end method

.method public openURL(Landroid/view/View;)V
    .locals 3
    .param p1, "v"    # Landroid/view/View;

    .prologue
    .line 176
    const-string v1, "https://play.google.com/store/apps/details?id=pl.orange.sir3"

    .line 177
    .local v1, "url":Ljava/lang/String;
    new-instance v0, Landroid/content/Intent;

    const-string v2, "android.intent.action.VIEW"

    invoke-direct {v0, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 178
    .local v0, "i":Landroid/content/Intent;
    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 179
    invoke-virtual {p0, v0}, Lengine/game/StartActivty;->startActivity(Landroid/content/Intent;)V

    .line 180
    iget-object v2, p0, Lengine/game/StartActivty;->dialog:Landroid/app/Dialog;

    invoke-virtual {v2}, Landroid/app/Dialog;->dismiss()V

    .line 181
    return-void
.end method

.method public showSiR3Baner()V
    .locals 11

    .prologue
    const/4 v9, 0x1

    const/4 v8, 0x0

    .line 190
    const-string v7, "bannerViews"

    invoke-virtual {p0, v7, v8}, Lengine/game/StartActivty;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v5

    .line 191
    .local v5, "sharedPreferences":Landroid/content/SharedPreferences;
    const-string v7, "count"

    invoke-interface {v5, v7, v8}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v7

    iput v7, p0, Lengine/game/StartActivty;->bannerViews:I

    .line 193
    iget v7, p0, Lengine/game/StartActivty;->bannerViews:I

    add-int/lit8 v7, v7, 0x1

    iput v7, p0, Lengine/game/StartActivty;->bannerViews:I

    .line 195
    invoke-interface {v5}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 196
    .local v0, "editor":Landroid/content/SharedPreferences$Editor;
    const-string v7, "count"

    iget v8, p0, Lengine/game/StartActivty;->bannerViews:I

    invoke-interface {v0, v7, v8}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 197
    const-string v7, "wasSeen"

    invoke-interface {v0, v7, v9}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 198
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 200
    new-instance v7, Landroid/app/Dialog;

    invoke-direct {v7, p0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    iput-object v7, p0, Lengine/game/StartActivty;->dialog:Landroid/app/Dialog;

    .line 202
    iget-object v7, p0, Lengine/game/StartActivty;->dialog:Landroid/app/Dialog;

    invoke-virtual {v7}, Landroid/app/Dialog;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-virtual {v7}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    .line 203
    invoke-virtual {v7}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    .line 204
    .local v3, "metrics":Landroid/util/DisplayMetrics;
    iget v6, v3, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 213
    .local v6, "width":I
    iget-object v7, p0, Lengine/game/StartActivty;->dialog:Landroid/app/Dialog;

    invoke-virtual {v7}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v7

    invoke-virtual {v7, v9}, Landroid/view/Window;->requestFeature(I)Z

    .line 214
    iget-object v7, p0, Lengine/game/StartActivty;->dialog:Landroid/app/Dialog;

    invoke-virtual {p0}, Lengine/game/StartActivty;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v8

    const v9, 0x7f030009

    .line 215
    const/4 v10, 0x0

    .line 214
    invoke-virtual {v8, v9, v10}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v8

    invoke-virtual {v7, v8}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 216
    iget-object v7, p0, Lengine/game/StartActivty;->dialog:Landroid/app/Dialog;

    invoke-virtual {v7}, Landroid/app/Dialog;->show()V

    .line 218
    iget-object v7, p0, Lengine/game/StartActivty;->dialog:Landroid/app/Dialog;

    invoke-virtual {v7}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v7

    invoke-virtual {v7}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v2

    .line 219
    .local v2, "layoutParams":Landroid/view/WindowManager$LayoutParams;
    mul-int/lit8 v7, v6, 0x4

    div-int/lit8 v7, v7, 0x5

    iput v7, v2, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 220
    iget-object v7, p0, Lengine/game/StartActivty;->dialog:Landroid/app/Dialog;

    invoke-virtual {v7}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v7

    invoke-virtual {v7, v2}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 223
    new-instance v1, Landroid/os/Handler;

    invoke-direct {v1}, Landroid/os/Handler;-><init>()V

    .line 224
    .local v1, "handler":Landroid/os/Handler;
    new-instance v4, Lengine/game/StartActivty$2;

    invoke-direct {v4, p0}, Lengine/game/StartActivty$2;-><init>(Lengine/game/StartActivty;)V

    .line 233
    .local v4, "runnable":Ljava/lang/Runnable;
    iget-object v7, p0, Lengine/game/StartActivty;->dialog:Landroid/app/Dialog;

    new-instance v8, Lengine/game/StartActivty$3;

    invoke-direct {v8, p0, v1, v4}, Lengine/game/StartActivty$3;-><init>(Lengine/game/StartActivty;Landroid/os/Handler;Ljava/lang/Runnable;)V

    invoke-virtual {v7, v8}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 242
    const-wide/16 v8, 0x1388

    invoke-virtual {v1, v4, v8, v9}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 243
    return-void
.end method
