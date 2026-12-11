.class public Lengine/game/logic/GameManager;
.super Lengine/game/logic/Manager;
.source "GameManager.java"


# static fields
.field public static canvasH:I

.field public static canvasH2:I

.field public static canvasW:I

.field public static canvasW2:I

.field public static currentMap:Lengine/map/AbstractMap;

.field public static pad:Lengine/touchpanel/Pad;

.field public static showDialog:Z

.field public static speedFactor:F

.field public static textDialog:Ljava/lang/String;


# instance fields
.field private final TAG:Ljava/lang/String;

.field private final TOAST_HISTORY_SIZE:I

.field private changeStat:Z

.field private context:Landroid/content/Context;

.field private dialog:Lengine/tools/DialogApp;

.field public gameOver:Z

.field private gamePanel:Lengine/game/MainGamePanel;

.field private gameover:Z

.field public isWin:Z

.field public level:Ljava/lang/Integer;

.field loadMapBitmap:Lengine/cache/LoadMapBitmap;

.field private mainMenu:Z

.field private map:Lengine/map/AbstractMap;

.field private nextLevel:Z

.field paint:Landroid/graphics/Paint;

.field public pause:Z

.field public pauseDialog:Z

.field public reloading:Z

.field private restart:Z

.field public sfx:Lengine/audio/Sfx;

.field private startActivty:Landroid/app/Activity;

.field public startDialogListener:Z

.field public tmgame:Lengine/touchpanel/TouchPanel;

.field public tmp:Lengine/touchpanel/TouchPanel;

.field private toast:Landroid/widget/Toast;

.field public tpEvent:Lengine/touchpanel/TouchPanel;

.field private win:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 64
    const/4 v0, 0x0

    sput-object v0, Lengine/game/logic/GameManager;->currentMap:Lengine/map/AbstractMap;

    .line 66
    sput v1, Lengine/game/logic/GameManager;->canvasW:I

    .line 67
    sput v1, Lengine/game/logic/GameManager;->canvasH:I

    .line 95
    sput-boolean v1, Lengine/game/logic/GameManager;->showDialog:Z

    .line 96
    const-string v0, ""

    sput-object v0, Lengine/game/logic/GameManager;->textDialog:Ljava/lang/String;

    .line 101
    const/high16 v0, 0x3f800000    # 1.0f

    sput v0, Lengine/game/logic/GameManager;->speedFactor:F

    return-void
.end method

.method public constructor <init>(ILandroid/app/Activity;Landroid/content/Context;)V
    .locals 3
    .param p1, "level"    # I
    .param p2, "startActivty"    # Landroid/app/Activity;
    .param p3, "context"    # Landroid/content/Context;

    .prologue
    const/4 v2, 0x0

    const/4 v1, 0x0

    .line 103
    invoke-direct {p0}, Lengine/game/logic/Manager;-><init>()V

    .line 60
    const/16 v0, 0xa

    iput v0, p0, Lengine/game/logic/GameManager;->TOAST_HISTORY_SIZE:I

    .line 62
    const-string v0, "GameManager"

    iput-object v0, p0, Lengine/game/logic/GameManager;->TAG:Ljava/lang/String;

    .line 65
    iput-object v2, p0, Lengine/game/logic/GameManager;->level:Ljava/lang/Integer;

    .line 70
    iput-boolean v1, p0, Lengine/game/logic/GameManager;->isWin:Z

    iput-boolean v1, p0, Lengine/game/logic/GameManager;->gameOver:Z

    .line 73
    iput-object v2, p0, Lengine/game/logic/GameManager;->map:Lengine/map/AbstractMap;

    .line 79
    iput-object v2, p0, Lengine/game/logic/GameManager;->tmp:Lengine/touchpanel/TouchPanel;

    iput-object v2, p0, Lengine/game/logic/GameManager;->tpEvent:Lengine/touchpanel/TouchPanel;

    iput-object v2, p0, Lengine/game/logic/GameManager;->tmgame:Lengine/touchpanel/TouchPanel;

    .line 84
    iput-boolean v1, p0, Lengine/game/logic/GameManager;->pause:Z

    iput-boolean v1, p0, Lengine/game/logic/GameManager;->pauseDialog:Z

    iput-boolean v1, p0, Lengine/game/logic/GameManager;->startDialogListener:Z

    .line 85
    const/4 v0, 0x1

    iput-boolean v0, p0, Lengine/game/logic/GameManager;->reloading:Z

    .line 88
    iput-boolean v1, p0, Lengine/game/logic/GameManager;->mainMenu:Z

    iput-boolean v1, p0, Lengine/game/logic/GameManager;->changeStat:Z

    iput-boolean v1, p0, Lengine/game/logic/GameManager;->restart:Z

    .line 105
    invoke-virtual {p3}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lengine/game/logic/GameManager;->context:Landroid/content/Context;

    .line 106
    sput-boolean v1, Lengine/game/logic/GameManager;->showDialog:Z

    .line 107
    iput-object p2, p0, Lengine/game/logic/GameManager;->startActivty:Landroid/app/Activity;

    .line 108
    invoke-virtual {p0}, Lengine/game/logic/GameManager;->initDialog()V

    .line 111
    iget-object v0, p0, Lengine/game/logic/GameManager;->context:Landroid/content/Context;

    invoke-static {v0}, Lengine/audio/Sfx;->getInstance(Landroid/content/Context;)Lengine/audio/Sfx;

    move-result-object v0

    iput-object v0, p0, Lengine/game/logic/GameManager;->sfx:Lengine/audio/Sfx;

    .line 112
    new-instance v0, Landroid/widget/Toast;

    invoke-direct {v0, p3}, Landroid/widget/Toast;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lengine/game/logic/GameManager;->toast:Landroid/widget/Toast;

    .line 115
    return-void
.end method

.method private cancelToasts()V
    .locals 1

    .prologue
    .line 605
    iget-object v0, p0, Lengine/game/logic/GameManager;->toast:Landroid/widget/Toast;

    invoke-virtual {v0}, Landroid/widget/Toast;->cancel()V

    .line 606
    return-void
.end method

.method private mainMenu()V
    .locals 8

    .prologue
    const/4 v7, 0x0

    const/4 v6, 0x0

    .line 646
    iput-boolean v7, p0, Lengine/game/logic/GameManager;->isWin:Z

    .line 647
    iput-boolean v7, p0, Lengine/game/logic/GameManager;->mainMenu:Z

    .line 653
    sput-object v6, Lengine/game/logic/GameManager;->pad:Lengine/touchpanel/Pad;

    .line 654
    iput-object v6, p0, Lengine/game/logic/GameManager;->tpEvent:Lengine/touchpanel/TouchPanel;

    .line 655
    new-instance v3, Lengine/touchpanel/TouchPanelMenu;

    iget-object v4, p0, Lengine/game/logic/GameManager;->context:Landroid/content/Context;

    iget-object v5, p0, Lengine/game/logic/GameManager;->startActivty:Landroid/app/Activity;

    invoke-direct {v3, v4, v5}, Lengine/touchpanel/TouchPanelMenu;-><init>(Landroid/content/Context;Landroid/app/Activity;)V

    iput-object v3, p0, Lengine/game/logic/GameManager;->tmp:Lengine/touchpanel/TouchPanel;

    .line 657
    sget-object v3, Lengine/game/logic/GameManager;->currentMap:Lengine/map/AbstractMap;

    if-eqz v3, :cond_0

    .line 659
    sget-object v3, Lengine/game/logic/GameManager;->currentMap:Lengine/map/AbstractMap;

    invoke-virtual {v3}, Lengine/map/AbstractMap;->clear()V

    .line 660
    sput-object v6, Lengine/game/logic/GameManager;->currentMap:Lengine/map/AbstractMap;

    .line 662
    :cond_0
    iput-object v6, p0, Lengine/game/logic/GameManager;->map:Lengine/map/AbstractMap;

    .line 665
    invoke-static {}, Lengine/cache/LoadMapBitmap;->clear()V

    .line 667
    iput-object v6, p0, Lengine/game/logic/GameManager;->tmgame:Lengine/touchpanel/TouchPanel;

    .line 668
    invoke-static {}, Ljava/lang/System;->gc()V

    .line 670
    new-instance v0, Landroid/content/Intent;

    iget-object v3, p0, Lengine/game/logic/GameManager;->context:Landroid/content/Context;

    const-class v4, Lengine/game/ZacznijActivty;

    invoke-direct {v0, v3, v4}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 671
    .local v0, "dialog":Landroid/content/Intent;
    iget-object v3, p0, Lengine/game/logic/GameManager;->startActivty:Landroid/app/Activity;

    invoke-virtual {v3, v0, v7}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V

    .line 672
    const/4 v2, 0x0

    .line 674
    .local v2, "musicon":Ljava/lang/String;
    :try_start_0
    const-string v3, "musicon"

    iget-object v4, p0, Lengine/game/logic/GameManager;->context:Landroid/content/Context;

    invoke-static {v3, v4}, Lengine/tools/DataStatic;->loadJSON(Ljava/lang/String;Landroid/content/Context;)Ljava/lang/String;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v2

    .line 682
    :goto_0
    return-void

    .line 676
    :catch_0
    move-exception v1

    .line 678
    .local v1, "e":Ljava/io/IOException;
    invoke-virtual {v1}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_0
.end method

.method private restartGame()V
    .locals 10

    .prologue
    const/4 v0, 0x0

    const/4 v9, 0x0

    .line 697
    iput-boolean v9, p0, Lengine/game/logic/GameManager;->isWin:Z

    .line 698
    iput-object v0, p0, Lengine/game/logic/GameManager;->tmp:Lengine/touchpanel/TouchPanel;

    .line 699
    iput-object v0, p0, Lengine/game/logic/GameManager;->tmgame:Lengine/touchpanel/TouchPanel;

    .line 700
    const/4 v0, 0x1

    iput-boolean v0, p0, Lengine/game/logic/GameManager;->reloading:Z

    .line 701
    sget-object v0, Lengine/game/logic/GameManager;->currentMap:Lengine/map/AbstractMap;

    invoke-virtual {v0}, Lengine/map/AbstractMap;->getLevel()I

    move-result v1

    .line 702
    .local v1, "level":I
    new-instance v0, Lengine/map/TiledMap;

    sget v2, Lengine/tools/DataStatic;->SIZE_VIEW_VAL:I

    sget v3, Lengine/tools/DataStatic;->SIZE_VIEW_VAL:I

    iget-object v5, p0, Lengine/game/logic/GameManager;->sfx:Lengine/audio/Sfx;

    move-object v4, p0

    invoke-direct/range {v0 .. v5}, Lengine/map/TiledMap;-><init>(IIILengine/game/logic/GameManager;Lengine/audio/Sfx;)V

    sput-object v0, Lengine/game/logic/GameManager;->currentMap:Lengine/map/AbstractMap;

    .line 703
    sget-object v0, Lengine/game/logic/GameManager;->currentMap:Lengine/map/AbstractMap;

    iget-object v2, p0, Lengine/game/logic/GameManager;->context:Landroid/content/Context;

    invoke-virtual {v0, v2}, Lengine/map/AbstractMap;->load(Landroid/content/Context;)V

    .line 707
    new-instance v0, Lengine/touchpanel/TouchPanelManager;

    iget-object v2, p0, Lengine/game/logic/GameManager;->context:Landroid/content/Context;

    iget-object v3, p0, Lengine/game/logic/GameManager;->gamePanel:Lengine/game/MainGamePanel;

    invoke-direct {v0, v2, v3}, Lengine/touchpanel/TouchPanelManager;-><init>(Landroid/content/Context;Lengine/game/MainGamePanel;)V

    iput-object v0, p0, Lengine/game/logic/GameManager;->tmgame:Lengine/touchpanel/TouchPanel;

    .line 708
    new-instance v2, Lengine/touchpanel/Pad;

    const v0, 0x7f020038

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const v0, 0x7f020011

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    .line 709
    const v0, 0x7f020037

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    iget-object v6, p0, Lengine/game/logic/GameManager;->context:Landroid/content/Context;

    const/16 v7, 0xa

    sget v8, Lengine/game/logic/GameManager;->canvasH:I

    .line 708
    invoke-direct/range {v2 .. v8}, Lengine/touchpanel/Pad;-><init>(Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Landroid/content/Context;II)V

    sput-object v2, Lengine/game/logic/GameManager;->pad:Lengine/touchpanel/Pad;

    .line 712
    invoke-static {}, Ljava/lang/System;->gc()V

    .line 713
    iput-boolean v9, p0, Lengine/game/logic/GameManager;->reloading:Z

    .line 714
    iput-boolean v9, p0, Lengine/game/logic/GameManager;->pause:Z

    .line 716
    return-void
.end method

.method private startMap(Lengine/map/AbstractMap;)V
    .locals 13
    .param p1, "toLoad"    # Lengine/map/AbstractMap;

    .prologue
    const/4 v1, 0x1

    const/4 v12, 0x0

    .line 479
    iput-boolean v12, p0, Lengine/game/logic/GameManager;->isWin:Z

    .line 482
    iget-object v0, p0, Lengine/game/logic/GameManager;->sfx:Lengine/audio/Sfx;

    invoke-virtual {v0}, Lengine/audio/Sfx;->initSfx()V

    .line 485
    const/4 v7, 0x0

    .line 487
    .local v7, "dial":Ljava/lang/String;
    :try_start_0
    const-string v0, "dialon"

    invoke-virtual {p0, v0}, Lengine/game/logic/GameManager;->loadJSON(Ljava/lang/String;)Ljava/lang/String;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v7

    .line 493
    :goto_0
    if-eqz v7, :cond_4

    .line 494
    const-string v0, "yes"

    invoke-virtual {v7, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 495
    sput-boolean v1, Lengine/tools/DataStatic;->dialog:Z

    .line 503
    :goto_1
    iput-boolean v1, p0, Lengine/game/logic/GameManager;->reloading:Z

    .line 504
    sget-object v0, Lengine/game/logic/GameManager;->currentMap:Lengine/map/AbstractMap;

    if-eqz v0, :cond_0

    .line 505
    sget-object v0, Lengine/game/logic/GameManager;->currentMap:Lengine/map/AbstractMap;

    invoke-virtual {v0}, Lengine/map/AbstractMap;->clear()V

    .line 507
    :cond_0
    iget-object v0, p0, Lengine/game/logic/GameManager;->context:Landroid/content/Context;

    invoke-virtual {p1, v0}, Lengine/map/AbstractMap;->load(Landroid/content/Context;)V

    .line 508
    sput-object p1, Lengine/game/logic/GameManager;->currentMap:Lengine/map/AbstractMap;

    .line 510
    sput-boolean v12, Lengine/game/logic/GameManager;->showDialog:Z

    .line 513
    new-instance v0, Lengine/touchpanel/Pad;

    const v1, 0x7f020038

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const v2, 0x7f020011

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 514
    const v3, 0x7f020037

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iget-object v4, p0, Lengine/game/logic/GameManager;->context:Landroid/content/Context;

    const/16 v5, 0xa

    sget v6, Lengine/game/logic/GameManager;->canvasH:I

    .line 513
    invoke-direct/range {v0 .. v6}, Lengine/touchpanel/Pad;-><init>(Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Landroid/content/Context;II)V

    sput-object v0, Lengine/game/logic/GameManager;->pad:Lengine/touchpanel/Pad;

    .line 515
    const/4 v0, 0x0

    iput-object v0, p0, Lengine/game/logic/GameManager;->tmp:Lengine/touchpanel/TouchPanel;

    .line 516
    iput-boolean v12, p0, Lengine/game/logic/GameManager;->reloading:Z

    .line 517
    iput-boolean v12, p0, Lengine/game/logic/GameManager;->pause:Z

    .line 522
    const/4 v9, 0x0

    .line 524
    .local v9, "musicidid":Ljava/lang/String;
    :try_start_1
    const-string v0, "musicid"

    invoke-virtual {p0, v0}, Lengine/game/logic/GameManager;->loadJSON(Ljava/lang/String;)Ljava/lang/String;
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    move-result-object v9

    .line 530
    :goto_2
    const/4 v11, 0x0

    .line 531
    .local v11, "raw":I
    if-eqz v9, :cond_1

    .line 532
    const-string v0, "1"

    invoke-virtual {v9, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 533
    const v11, 0x7f040001

    .line 540
    :cond_1
    :goto_3
    const/4 v10, 0x0

    .line 542
    .local v10, "musicon":Ljava/lang/String;
    :try_start_2
    const-string v0, "musicon"

    iget-object v1, p0, Lengine/game/logic/GameManager;->context:Landroid/content/Context;

    invoke-static {v0, v1}, Lengine/tools/DataStatic;->loadJSON(Ljava/lang/String;Landroid/content/Context;)Ljava/lang/String;
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_2

    move-result-object v10

    .line 550
    :goto_4
    if-eqz v10, :cond_2

    .line 551
    const-string v0, "yes"

    invoke-virtual {v10, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 552
    iget-object v0, p0, Lengine/game/logic/GameManager;->sfx:Lengine/audio/Sfx;

    invoke-virtual {v0, v11}, Lengine/audio/Sfx;->playMusic(I)V

    .line 555
    :cond_2
    return-void

    .line 489
    .end local v9    # "musicidid":Ljava/lang/String;
    .end local v10    # "musicon":Ljava/lang/String;
    .end local v11    # "raw":I
    :catch_0
    move-exception v8

    .line 491
    .local v8, "e":Ljava/io/IOException;
    invoke-virtual {v8}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_0

    .line 497
    .end local v8    # "e":Ljava/io/IOException;
    :cond_3
    sput-boolean v12, Lengine/tools/DataStatic;->dialog:Z

    goto :goto_1

    .line 500
    :cond_4
    sput-boolean v12, Lengine/tools/DataStatic;->dialog:Z

    goto :goto_1

    .line 526
    .restart local v9    # "musicidid":Ljava/lang/String;
    :catch_1
    move-exception v8

    .line 528
    .restart local v8    # "e":Ljava/io/IOException;
    invoke-virtual {v8}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_2

    .line 535
    .end local v8    # "e":Ljava/io/IOException;
    .restart local v11    # "raw":I
    :cond_5
    const v11, 0x7f040002

    goto :goto_3

    .line 544
    .restart local v10    # "musicon":Ljava/lang/String;
    :catch_2
    move-exception v8

    .line 546
    .restart local v8    # "e":Ljava/io/IOException;
    invoke-virtual {v8}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_4
.end method


# virtual methods
.method public changeStat()V
    .locals 4

    .prologue
    const/4 v3, 0x0

    const/4 v2, 0x1

    const/4 v1, 0x0

    .line 901
    iget-boolean v0, p0, Lengine/game/logic/GameManager;->mainMenu:Z

    if-eqz v0, :cond_1

    .line 902
    invoke-direct {p0}, Lengine/game/logic/GameManager;->mainMenu()V

    .line 903
    iput-boolean v1, p0, Lengine/game/logic/GameManager;->mainMenu:Z

    .line 920
    :cond_0
    :goto_0
    sput-boolean v2, Lengine/game/MainThread;->resetTime:Z

    .line 922
    return-void

    .line 904
    :cond_1
    iget-boolean v0, p0, Lengine/game/logic/GameManager;->restart:Z

    if-eqz v0, :cond_2

    .line 906
    iput-boolean v2, p0, Lengine/game/logic/GameManager;->reloading:Z

    .line 907
    invoke-direct {p0}, Lengine/game/logic/GameManager;->restartGame()V

    .line 908
    iput-boolean v1, p0, Lengine/game/logic/GameManager;->restart:Z

    goto :goto_0

    .line 909
    :cond_2
    iget-boolean v0, p0, Lengine/game/logic/GameManager;->nextLevel:Z

    if-eqz v0, :cond_3

    .line 910
    invoke-virtual {p0}, Lengine/game/logic/GameManager;->nextLevel()V

    .line 911
    iput-boolean v1, p0, Lengine/game/logic/GameManager;->nextLevel:Z

    goto :goto_0

    .line 912
    :cond_3
    iget-boolean v0, p0, Lengine/game/logic/GameManager;->gameover:Z

    if-eqz v0, :cond_4

    .line 913
    invoke-virtual {p0, v3}, Lengine/game/logic/GameManager;->gameOver(Lengine/map/AbstractMap;)V

    .line 914
    iput-boolean v1, p0, Lengine/game/logic/GameManager;->gameover:Z

    goto :goto_0

    .line 915
    :cond_4
    iget-boolean v0, p0, Lengine/game/logic/GameManager;->win:Z

    if-eqz v0, :cond_0

    .line 916
    invoke-virtual {p0, v3}, Lengine/game/logic/GameManager;->win(Lengine/map/AbstractMap;)V

    .line 917
    iput-boolean v1, p0, Lengine/game/logic/GameManager;->win:Z

    goto :goto_0
.end method

.method public dofinally()V
    .locals 1

    .prologue
    .line 889
    iget-boolean v0, p0, Lengine/game/logic/GameManager;->changeStat:Z

    if-eqz v0, :cond_0

    .line 890
    invoke-virtual {p0}, Lengine/game/logic/GameManager;->changeStat()V

    .line 891
    const/4 v0, 0x0

    iput-boolean v0, p0, Lengine/game/logic/GameManager;->changeStat:Z

    .line 898
    :cond_0
    return-void
.end method

.method public draw(Landroid/graphics/Canvas;)V
    .locals 2
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    .prologue
    .line 837
    iget-boolean v0, p0, Lengine/game/logic/GameManager;->reloading:Z

    if-nez v0, :cond_3

    sget-object v0, Lengine/game/logic/GameManager;->currentMap:Lengine/map/AbstractMap;

    if-eqz v0, :cond_3

    .line 839
    sget-object v0, Lengine/game/logic/GameManager;->currentMap:Lengine/map/AbstractMap;

    iget-object v1, p0, Lengine/game/logic/GameManager;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1, v1}, Lengine/map/AbstractMap;->draw(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V

    .line 840
    sget-object v0, Lengine/game/logic/GameManager;->pad:Lengine/touchpanel/Pad;

    if-eqz v0, :cond_0

    .line 842
    sget-object v0, Lengine/game/logic/GameManager;->pad:Lengine/touchpanel/Pad;

    iget-object v1, p0, Lengine/game/logic/GameManager;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1, v1}, Lengine/touchpanel/Pad;->meDraw(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V

    .line 845
    :cond_0
    iget-object v0, p0, Lengine/game/logic/GameManager;->tmgame:Lengine/touchpanel/TouchPanel;

    if-eqz v0, :cond_1

    .line 846
    iget-object v0, p0, Lengine/game/logic/GameManager;->tmgame:Lengine/touchpanel/TouchPanel;

    iget-object v1, p0, Lengine/game/logic/GameManager;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1, v1}, Lengine/touchpanel/TouchPanel;->draw(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V

    .line 848
    :cond_1
    iget-object v0, p0, Lengine/game/logic/GameManager;->tmp:Lengine/touchpanel/TouchPanel;

    if-eqz v0, :cond_2

    iget-boolean v0, p0, Lengine/game/logic/GameManager;->pause:Z

    if-eqz v0, :cond_2

    .line 849
    iget-object v0, p0, Lengine/game/logic/GameManager;->tmp:Lengine/touchpanel/TouchPanel;

    iget-object v1, p0, Lengine/game/logic/GameManager;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1, v1}, Lengine/touchpanel/TouchPanel;->draw(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V

    .line 857
    :cond_2
    :goto_0
    return-void

    .line 853
    :cond_3
    iget-object v0, p0, Lengine/game/logic/GameManager;->tmp:Lengine/touchpanel/TouchPanel;

    if-eqz v0, :cond_2

    .line 854
    iget-object v0, p0, Lengine/game/logic/GameManager;->tmp:Lengine/touchpanel/TouchPanel;

    iget-object v1, p0, Lengine/game/logic/GameManager;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1, v1}, Lengine/touchpanel/TouchPanel;->draw(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V

    goto :goto_0
.end method

.method public gameOver(Lengine/map/AbstractMap;)V
    .locals 3
    .param p1, "map"    # Lengine/map/AbstractMap;

    .prologue
    .line 589
    const/4 v0, 0x0

    iput-boolean v0, p0, Lengine/game/logic/GameManager;->isWin:Z

    .line 591
    const/4 v0, 0x1

    iput-boolean v0, p0, Lengine/game/logic/GameManager;->pause:Z

    .line 592
    new-instance v0, Lengine/touchpanel/TouchPanelManagerGameOver;

    iget-object v1, p0, Lengine/game/logic/GameManager;->context:Landroid/content/Context;

    iget-object v2, p0, Lengine/game/logic/GameManager;->gamePanel:Lengine/game/MainGamePanel;

    invoke-direct {v0, v1, v2}, Lengine/touchpanel/TouchPanelManagerGameOver;-><init>(Landroid/content/Context;Lengine/game/MainGamePanel;)V

    iput-object v0, p0, Lengine/game/logic/GameManager;->tmp:Lengine/touchpanel/TouchPanel;

    .line 593
    const/4 v0, 0x0

    sput-object v0, Lengine/game/logic/GameManager;->pad:Lengine/touchpanel/Pad;

    .line 594
    invoke-direct {p0}, Lengine/game/logic/GameManager;->cancelToasts()V

    .line 601
    invoke-static {}, Ljava/lang/System;->gc()V

    .line 602
    return-void
.end method

.method public getReloadnig()Z
    .locals 1

    .prologue
    .line 962
    iget-boolean v0, p0, Lengine/game/logic/GameManager;->reloading:Z

    return v0
.end method

.method public goToGameOver()V
    .locals 1

    .prologue
    const/4 v0, 0x1

    .line 609
    iput-boolean v0, p0, Lengine/game/logic/GameManager;->changeStat:Z

    .line 610
    iput-boolean v0, p0, Lengine/game/logic/GameManager;->gameover:Z

    .line 611
    return-void
.end method

.method public goToMainMenu()V
    .locals 1

    .prologue
    const/4 v0, 0x1

    .line 691
    iput-boolean v0, p0, Lengine/game/logic/GameManager;->changeStat:Z

    .line 692
    iput-boolean v0, p0, Lengine/game/logic/GameManager;->mainMenu:Z

    .line 693
    return-void
.end method

.method public goToNextLevel()V
    .locals 1

    .prologue
    const/4 v0, 0x1

    .line 748
    iput-boolean v0, p0, Lengine/game/logic/GameManager;->changeStat:Z

    .line 749
    iput-boolean v0, p0, Lengine/game/logic/GameManager;->nextLevel:Z

    .line 750
    return-void
.end method

.method public goToRestartGame()V
    .locals 1

    .prologue
    const/4 v0, 0x1

    .line 719
    iput-boolean v0, p0, Lengine/game/logic/GameManager;->changeStat:Z

    .line 720
    iput-boolean v0, p0, Lengine/game/logic/GameManager;->restart:Z

    .line 721
    return-void
.end method

.method public goToWin()V
    .locals 1

    .prologue
    const/4 v0, 0x1

    .line 582
    iput-boolean v0, p0, Lengine/game/logic/GameManager;->changeStat:Z

    .line 583
    iput-boolean v0, p0, Lengine/game/logic/GameManager;->win:Z

    .line 584
    iput-boolean v0, p0, Lengine/game/logic/GameManager;->isWin:Z

    .line 585
    return-void
.end method

.method public handleActionDown(II)V
    .locals 1
    .param p1, "x"    # I
    .param p2, "y"    # I

    .prologue
    .line 767
    iget-object v0, p0, Lengine/game/logic/GameManager;->tmp:Lengine/touchpanel/TouchPanel;

    if-eqz v0, :cond_0

    .line 768
    iget-object v0, p0, Lengine/game/logic/GameManager;->tmp:Lengine/touchpanel/TouchPanel;

    invoke-virtual {v0, p1, p2}, Lengine/touchpanel/TouchPanel;->touchPress(II)V

    .line 769
    :cond_0
    iget-object v0, p0, Lengine/game/logic/GameManager;->tmgame:Lengine/touchpanel/TouchPanel;

    if-eqz v0, :cond_1

    .line 770
    iget-boolean v0, p0, Lengine/game/logic/GameManager;->pause:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lengine/game/logic/GameManager;->reloading:Z

    if-nez v0, :cond_1

    .line 771
    iget-object v0, p0, Lengine/game/logic/GameManager;->tmgame:Lengine/touchpanel/TouchPanel;

    invoke-virtual {v0, p1, p2}, Lengine/touchpanel/TouchPanel;->touch(II)V

    .line 773
    :cond_1
    sget v0, Lengine/map/TiledMap;->startMapYTouch:I

    if-le p2, v0, :cond_2

    .line 776
    sget-object v0, Lengine/game/logic/GameManager;->pad:Lengine/touchpanel/Pad;

    if-eqz v0, :cond_2

    iget-boolean v0, p0, Lengine/game/logic/GameManager;->pause:Z

    if-nez v0, :cond_2

    iget-boolean v0, p0, Lengine/game/logic/GameManager;->reloading:Z

    if-nez v0, :cond_2

    .line 777
    sget-object v0, Lengine/game/logic/GameManager;->pad:Lengine/touchpanel/Pad;

    invoke-virtual {v0, p1, p2}, Lengine/touchpanel/Pad;->touchingPad(II)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    sput-object v0, Lengine/map/TiledMap;->touchAction:Ljava/lang/Integer;

    .line 782
    :cond_2
    return-void
.end method

.method public handleActionMove(II)V
    .locals 1
    .param p1, "x"    # I
    .param p2, "y"    # I

    .prologue
    .line 788
    iget-object v0, p0, Lengine/game/logic/GameManager;->tmp:Lengine/touchpanel/TouchPanel;

    if-eqz v0, :cond_0

    .line 789
    iget-object v0, p0, Lengine/game/logic/GameManager;->tmp:Lengine/touchpanel/TouchPanel;

    invoke-virtual {v0, p1, p2}, Lengine/touchpanel/TouchPanel;->touch(II)V

    .line 790
    :cond_0
    iget-object v0, p0, Lengine/game/logic/GameManager;->tmgame:Lengine/touchpanel/TouchPanel;

    if-eqz v0, :cond_1

    .line 791
    iget-boolean v0, p0, Lengine/game/logic/GameManager;->pause:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lengine/game/logic/GameManager;->reloading:Z

    if-nez v0, :cond_1

    .line 792
    iget-object v0, p0, Lengine/game/logic/GameManager;->tmgame:Lengine/touchpanel/TouchPanel;

    invoke-virtual {v0, p1, p2}, Lengine/touchpanel/TouchPanel;->touch(II)V

    .line 794
    :cond_1
    sget v0, Lengine/map/TiledMap;->startMapYTouch:I

    if-le p2, v0, :cond_2

    .line 795
    sget-object v0, Lengine/game/logic/GameManager;->pad:Lengine/touchpanel/Pad;

    if-eqz v0, :cond_2

    iget-boolean v0, p0, Lengine/game/logic/GameManager;->pause:Z

    if-nez v0, :cond_2

    iget-boolean v0, p0, Lengine/game/logic/GameManager;->reloading:Z

    if-nez v0, :cond_2

    .line 796
    sget-object v0, Lengine/game/logic/GameManager;->pad:Lengine/touchpanel/Pad;

    invoke-virtual {v0, p1, p2}, Lengine/touchpanel/Pad;->touchingPad(II)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    sput-object v0, Lengine/map/TiledMap;->touchAction:Ljava/lang/Integer;

    .line 799
    :cond_2
    return-void
.end method

.method public handleActionUp(II)V
    .locals 2
    .param p1, "x"    # I
    .param p2, "y"    # I

    .prologue
    const/4 v1, 0x0

    .line 806
    iget-object v0, p0, Lengine/game/logic/GameManager;->tmp:Lengine/touchpanel/TouchPanel;

    if-eqz v0, :cond_0

    .line 807
    iget-object v0, p0, Lengine/game/logic/GameManager;->tmp:Lengine/touchpanel/TouchPanel;

    invoke-virtual {v0, p1, p2}, Lengine/touchpanel/TouchPanel;->touchUp(II)V

    .line 808
    :cond_0
    iget-object v0, p0, Lengine/game/logic/GameManager;->tmgame:Lengine/touchpanel/TouchPanel;

    if-eqz v0, :cond_1

    .line 809
    iget-boolean v0, p0, Lengine/game/logic/GameManager;->pause:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lengine/game/logic/GameManager;->reloading:Z

    if-nez v0, :cond_1

    .line 810
    iget-object v0, p0, Lengine/game/logic/GameManager;->tmgame:Lengine/touchpanel/TouchPanel;

    invoke-virtual {v0, p1, p2}, Lengine/touchpanel/TouchPanel;->touchUp(II)V

    .line 812
    :cond_1
    sget-object v0, Lengine/game/logic/GameManager;->pad:Lengine/touchpanel/Pad;

    if-eqz v0, :cond_2

    iget-boolean v0, p0, Lengine/game/logic/GameManager;->pause:Z

    if-nez v0, :cond_2

    iget-boolean v0, p0, Lengine/game/logic/GameManager;->reloading:Z

    if-nez v0, :cond_2

    .line 813
    sget-object v0, Lengine/game/logic/GameManager;->pad:Lengine/touchpanel/Pad;

    invoke-virtual {v0}, Lengine/touchpanel/Pad;->resetJoy()V

    .line 816
    sget-object v0, Lengine/game/logic/GameManager;->pad:Lengine/touchpanel/Pad;

    iget-boolean v0, v0, Lengine/touchpanel/Pad;->enterPressed:Z

    if-nez v0, :cond_3

    .line 817
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    sput-object v0, Lengine/map/TiledMap;->touchAction:Ljava/lang/Integer;

    .line 823
    :goto_0
    sget-object v0, Lengine/game/logic/GameManager;->pad:Lengine/touchpanel/Pad;

    iget-boolean v0, v0, Lengine/touchpanel/Pad;->firePressed:Z

    if-eqz v0, :cond_2

    .line 826
    const/16 v0, 0xa

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    sput-object v0, Lengine/map/TiledMap;->touchAction:Ljava/lang/Integer;

    .line 827
    sget-object v0, Lengine/game/logic/GameManager;->pad:Lengine/touchpanel/Pad;

    iput-boolean v1, v0, Lengine/touchpanel/Pad;->firePressed:Z

    .line 832
    :cond_2
    return-void

    .line 819
    :cond_3
    const/4 v0, 0x5

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    sput-object v0, Lengine/map/TiledMap;->touchAction:Ljava/lang/Integer;

    .line 820
    sget-object v0, Lengine/game/logic/GameManager;->pad:Lengine/touchpanel/Pad;

    iput-boolean v1, v0, Lengine/touchpanel/Pad;->enterPressed:Z

    goto :goto_0
.end method

.method public init(Lengine/game/MainGamePanel;Ljava/lang/Integer;)V
    .locals 1
    .param p1, "panel"    # Lengine/game/MainGamePanel;
    .param p2, "level"    # Ljava/lang/Integer;

    .prologue
    .line 208
    iput-object p1, p0, Lengine/game/logic/GameManager;->gamePanel:Lengine/game/MainGamePanel;

    .line 209
    invoke-virtual {p1}, Lengine/game/MainGamePanel;->getContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lengine/game/logic/GameManager;->context:Landroid/content/Context;

    .line 210
    const/4 v0, 0x0

    iput-boolean v0, p0, Lengine/game/logic/GameManager;->pauseDialog:Z

    .line 211
    invoke-virtual {p0}, Lengine/game/logic/GameManager;->initPaint()V

    .line 213
    if-nez p2, :cond_0

    .line 214
    invoke-virtual {p0}, Lengine/game/logic/GameManager;->initMenu()V

    .line 219
    :goto_0
    return-void

    .line 216
    :cond_0
    iput-object p2, p0, Lengine/game/logic/GameManager;->level:Ljava/lang/Integer;

    .line 217
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {p0, v0}, Lengine/game/logic/GameManager;->initLevel(I)V

    goto :goto_0
.end method

.method public initDialog()V
    .locals 1

    .prologue
    .line 118
    new-instance v0, Lengine/game/logic/GameManager$1;

    invoke-direct {v0, p0}, Lengine/game/logic/GameManager$1;-><init>(Lengine/game/logic/GameManager;)V

    iput-object v0, p0, Lengine/game/logic/GameManager;->dialog:Lengine/tools/DialogApp;

    .line 131
    return-void
.end method

.method public initLevel(I)V
    .locals 7
    .param p1, "level"    # I

    .prologue
    const/16 v2, 0x1d

    .line 239
    sput v2, Lengine/tools/DataStatic;->SIZE_VIEW_VAL:I

    .line 240
    sget v0, Lengine/tools/DataStatic;->SIZE_VIEW_VAL:I

    int-to-float v0, v0

    const/high16 v1, 0x41e80000    # 29.0f

    div-float/2addr v0, v1

    sput v0, Lengine/game/logic/GameManager;->speedFactor:F

    .line 243
    sget v0, Lengine/tools/DataStatic;->SIZE_VIEW_VAL:I

    const/16 v1, 0x16

    if-ne v0, v1, :cond_1

    .line 244
    const-string v0, "vsmall"

    sput-object v0, Lengine/tools/DataStatic;->SIZE_VIEW:Ljava/lang/String;

    .line 251
    :cond_0
    :goto_0
    iget-object v0, p0, Lengine/game/logic/GameManager;->context:Landroid/content/Context;

    invoke-static {p1, v0}, Lengine/cache/LevelDef;->loadLevelDef(ILandroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 252
    const/4 v0, 0x0

    iput-object v0, p0, Lengine/game/logic/GameManager;->tmp:Lengine/touchpanel/TouchPanel;

    .line 260
    new-instance v0, Lengine/map/TiledMap;

    sget v2, Lengine/tools/DataStatic;->SIZE_VIEW_VAL:I

    sget v3, Lengine/tools/DataStatic;->SIZE_VIEW_VAL:I

    iget-object v5, p0, Lengine/game/logic/GameManager;->sfx:Lengine/audio/Sfx;

    move v1, p1

    move-object v4, p0

    invoke-direct/range {v0 .. v5}, Lengine/map/TiledMap;-><init>(IIILengine/game/logic/GameManager;Lengine/audio/Sfx;)V

    iput-object v0, p0, Lengine/game/logic/GameManager;->map:Lengine/map/AbstractMap;

    .line 264
    invoke-virtual {p0}, Lengine/game/logic/GameManager;->startNewLevel()V

    .line 277
    :goto_1
    return-void

    .line 245
    :cond_1
    sget v0, Lengine/tools/DataStatic;->SIZE_VIEW_VAL:I

    if-ne v0, v2, :cond_2

    .line 246
    const-string v0, "small"

    sput-object v0, Lengine/tools/DataStatic;->SIZE_VIEW:Ljava/lang/String;

    goto :goto_0

    .line 247
    :cond_2
    sget v0, Lengine/tools/DataStatic;->SIZE_VIEW_VAL:I

    const/16 v1, 0x2b

    if-ne v0, v1, :cond_0

    .line 248
    const-string v0, "medium"

    sput-object v0, Lengine/tools/DataStatic;->SIZE_VIEW:Ljava/lang/String;

    goto :goto_0

    .line 268
    :cond_3
    :try_start_0
    invoke-virtual {p0, p1}, Lengine/game/logic/GameManager;->pobieranieLeveli(I)V
    :try_end_0
    .catch Lengine/net/NetException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    .line 269
    :catch_0
    move-exception v6

    .line 271
    .local v6, "e":Lengine/net/NetException;
    iget-object v0, p0, Lengine/game/logic/GameManager;->context:Landroid/content/Context;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "level_"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Context;->deleteFile(Ljava/lang/String;)Z

    .line 272
    const/4 v0, 0x1

    sput-boolean v0, Lengine/game/logic/GameManager;->showDialog:Z

    .line 273
    const-string v0, "B\u0139\u201a\u00c4\u2026d pobierania levelu spr\u0102\u0142buj ponownie"

    sput-object v0, Lengine/game/logic/GameManager;->textDialog:Ljava/lang/String;

    goto :goto_1
.end method

.method public initMenu()V
    .locals 3

    .prologue
    .line 458
    new-instance v0, Lengine/touchpanel/TouchPanelMenu;

    iget-object v1, p0, Lengine/game/logic/GameManager;->context:Landroid/content/Context;

    iget-object v2, p0, Lengine/game/logic/GameManager;->startActivty:Landroid/app/Activity;

    invoke-direct {v0, v1, v2}, Lengine/touchpanel/TouchPanelMenu;-><init>(Landroid/content/Context;Landroid/app/Activity;)V

    iput-object v0, p0, Lengine/game/logic/GameManager;->tmp:Lengine/touchpanel/TouchPanel;

    .line 459
    invoke-virtual {p0}, Lengine/game/logic/GameManager;->startNewMenu()V

    .line 460
    return-void
.end method

.method public initPaint()V
    .locals 4

    .prologue
    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 222
    iput-object v2, p0, Lengine/game/logic/GameManager;->paint:Landroid/graphics/Paint;

    .line 223
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lengine/game/logic/GameManager;->paint:Landroid/graphics/Paint;

    .line 225
    iget-object v0, p0, Lengine/game/logic/GameManager;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 226
    iget-object v0, p0, Lengine/game/logic/GameManager;->paint:Landroid/graphics/Paint;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setDither(Z)V

    .line 227
    iget-object v0, p0, Lengine/game/logic/GameManager;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 228
    iget-object v0, p0, Lengine/game/logic/GameManager;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 229
    iget-object v0, p0, Lengine/game/logic/GameManager;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setMaskFilter(Landroid/graphics/MaskFilter;)Landroid/graphics/MaskFilter;

    .line 230
    iget-object v0, p0, Lengine/game/logic/GameManager;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setPathEffect(Landroid/graphics/PathEffect;)Landroid/graphics/PathEffect;

    .line 231
    iget-object v0, p0, Lengine/game/logic/GameManager;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setRasterizer(Landroid/graphics/Rasterizer;)Landroid/graphics/Rasterizer;

    .line 232
    iget-object v0, p0, Lengine/game/logic/GameManager;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 233
    iget-object v0, p0, Lengine/game/logic/GameManager;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 234
    return-void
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
    .line 935
    const/4 v4, 0x0

    .line 936
    .local v4, "result":Ljava/lang/String;
    const/4 v3, 0x0

    .line 937
    .local v3, "fis":Ljava/io/FileInputStream;
    const/4 v0, 0x0

    .line 939
    .local v0, "dis":Ljava/io/DataInputStream;
    :try_start_0
    iget-object v5, p0, Lengine/game/logic/GameManager;->context:Landroid/content/Context;

    invoke-virtual {v5, p1}, Landroid/content/Context;->openFileInput(Ljava/lang/String;)Ljava/io/FileInputStream;

    move-result-object v3

    .line 940
    new-instance v1, Ljava/io/DataInputStream;

    invoke-direct {v1, v3}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 941
    .end local v0    # "dis":Ljava/io/DataInputStream;
    .local v1, "dis":Ljava/io/DataInputStream;
    :try_start_1
    invoke-virtual {v1}, Ljava/io/DataInputStream;->readUTF()Ljava/lang/String;
    :try_end_1
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_1} :catch_3
    .catch Ljava/io/FileNotFoundException; {:try_start_1 .. :try_end_1} :catch_2
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    move-result-object v4

    .line 949
    if-eqz v1, :cond_0

    .line 950
    invoke-virtual {v1}, Ljava/io/DataInputStream;->close()V

    .line 951
    :cond_0
    if-eqz v3, :cond_1

    .line 952
    invoke-virtual {v3}, Ljava/io/FileInputStream;->close()V

    :cond_1
    move-object v0, v1

    .line 955
    .end local v1    # "dis":Ljava/io/DataInputStream;
    .restart local v0    # "dis":Ljava/io/DataInputStream;
    :cond_2
    :goto_0
    return-object v4

    .line 942
    :catch_0
    move-exception v2

    .line 943
    .local v2, "e":Ljava/lang/NumberFormatException;
    :goto_1
    :try_start_2
    invoke-virtual {v2}, Ljava/lang/NumberFormatException;->printStackTrace()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 949
    if-eqz v0, :cond_3

    .line 950
    invoke-virtual {v0}, Ljava/io/DataInputStream;->close()V

    .line 951
    :cond_3
    if-eqz v3, :cond_2

    .line 952
    invoke-virtual {v3}, Ljava/io/FileInputStream;->close()V

    goto :goto_0

    .line 945
    .end local v2    # "e":Ljava/lang/NumberFormatException;
    :catch_1
    move-exception v2

    .line 946
    .local v2, "e":Ljava/io/FileNotFoundException;
    :goto_2
    :try_start_3
    invoke-virtual {v2}, Ljava/io/FileNotFoundException;->printStackTrace()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 949
    if-eqz v0, :cond_4

    .line 950
    invoke-virtual {v0}, Ljava/io/DataInputStream;->close()V

    .line 951
    :cond_4
    if-eqz v3, :cond_2

    .line 952
    invoke-virtual {v3}, Ljava/io/FileInputStream;->close()V

    goto :goto_0

    .line 948
    .end local v2    # "e":Ljava/io/FileNotFoundException;
    :catchall_0
    move-exception v5

    .line 949
    :goto_3
    if-eqz v0, :cond_5

    .line 950
    invoke-virtual {v0}, Ljava/io/DataInputStream;->close()V

    .line 951
    :cond_5
    if-eqz v3, :cond_6

    .line 952
    invoke-virtual {v3}, Ljava/io/FileInputStream;->close()V

    .line 953
    :cond_6
    throw v5

    .line 948
    .end local v0    # "dis":Ljava/io/DataInputStream;
    .restart local v1    # "dis":Ljava/io/DataInputStream;
    :catchall_1
    move-exception v5

    move-object v0, v1

    .end local v1    # "dis":Ljava/io/DataInputStream;
    .restart local v0    # "dis":Ljava/io/DataInputStream;
    goto :goto_3

    .line 945
    .end local v0    # "dis":Ljava/io/DataInputStream;
    .restart local v1    # "dis":Ljava/io/DataInputStream;
    :catch_2
    move-exception v2

    move-object v0, v1

    .end local v1    # "dis":Ljava/io/DataInputStream;
    .restart local v0    # "dis":Ljava/io/DataInputStream;
    goto :goto_2

    .line 942
    .end local v0    # "dis":Ljava/io/DataInputStream;
    .restart local v1    # "dis":Ljava/io/DataInputStream;
    :catch_3
    move-exception v2

    move-object v0, v1

    .end local v1    # "dis":Ljava/io/DataInputStream;
    .restart local v0    # "dis":Ljava/io/DataInputStream;
    goto :goto_1
.end method

.method public mapAgain(Lengine/map/AbstractMap;)V
    .locals 0
    .param p1, "map"    # Lengine/map/AbstractMap;

    .prologue
    .line 759
    invoke-direct {p0, p1}, Lengine/game/logic/GameManager;->startMap(Lengine/map/AbstractMap;)V

    .line 760
    return-void
.end method

.method public mapLost(Lengine/map/AbstractMap;)V
    .locals 0
    .param p1, "map"    # Lengine/map/AbstractMap;

    .prologue
    .line 755
    return-void
.end method

.method public mapNotLoaded(Lengine/map/AbstractMap;)V
    .locals 0
    .param p1, "map"    # Lengine/map/AbstractMap;

    .prologue
    .line 562
    return-void
.end method

.method public nextLevel()V
    .locals 3

    .prologue
    const/4 v0, 0x0

    const/4 v2, 0x0

    .line 724
    iput-boolean v0, p0, Lengine/game/logic/GameManager;->isWin:Z

    .line 725
    iput-boolean v0, p0, Lengine/game/logic/GameManager;->mainMenu:Z

    .line 726
    sput-object v2, Lengine/game/logic/GameManager;->currentMap:Lengine/map/AbstractMap;

    .line 729
    iput-object v2, p0, Lengine/game/logic/GameManager;->map:Lengine/map/AbstractMap;

    .line 730
    invoke-virtual {p0}, Lengine/game/logic/GameManager;->initPaint()V

    .line 731
    invoke-static {}, Lengine/cache/LoadMapBitmap;->clear()V

    .line 733
    sput-object v2, Lengine/game/logic/GameManager;->pad:Lengine/touchpanel/Pad;

    .line 734
    iput-object v2, p0, Lengine/game/logic/GameManager;->tmgame:Lengine/touchpanel/TouchPanel;

    .line 735
    iput-object v2, p0, Lengine/game/logic/GameManager;->tpEvent:Lengine/touchpanel/TouchPanel;

    .line 738
    invoke-static {}, Ljava/lang/System;->gc()V

    .line 741
    iget-object v0, p0, Lengine/game/logic/GameManager;->gamePanel:Lengine/game/MainGamePanel;

    iget-object v1, v0, Lengine/game/MainGamePanel;->levelGlobal:Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iput-object v1, v0, Lengine/game/MainGamePanel;->levelGlobal:Ljava/lang/Integer;

    .line 742
    sput-object v2, Lengine/cache/StaticIDMap;->eventStartGame:Ljava/lang/Integer;

    .line 743
    iget-object v0, p0, Lengine/game/logic/GameManager;->gamePanel:Lengine/game/MainGamePanel;

    invoke-virtual {v0}, Lengine/game/MainGamePanel;->loadMap()V

    .line 745
    return-void
.end method

.method public pause(Lengine/map/AbstractMap;)V
    .locals 3
    .param p1, "map"    # Lengine/map/AbstractMap;

    .prologue
    .line 617
    const/4 v0, 0x1

    iput-boolean v0, p0, Lengine/game/logic/GameManager;->pause:Z

    .line 618
    new-instance v0, Lengine/touchpanel/TouchPanelManagerPause;

    iget-object v1, p0, Lengine/game/logic/GameManager;->context:Landroid/content/Context;

    iget-object v2, p0, Lengine/game/logic/GameManager;->gamePanel:Lengine/game/MainGamePanel;

    invoke-direct {v0, v1, v2}, Lengine/touchpanel/TouchPanelManagerPause;-><init>(Landroid/content/Context;Lengine/game/MainGamePanel;)V

    iput-object v0, p0, Lengine/game/logic/GameManager;->tmp:Lengine/touchpanel/TouchPanel;

    .line 619
    invoke-direct {p0}, Lengine/game/logic/GameManager;->cancelToasts()V

    .line 626
    invoke-static {}, Ljava/lang/System;->gc()V

    .line 627
    return-void
.end method

.method public pobieranieDanych(ILjava/lang/String;Lengine/tools/MyHeader;Ljava/lang/String;Ljava/util/ArrayList;Ljava/lang/String;)Lengine/tools/MyResult;
    .locals 10
    .param p1, "connectionKey"    # I
    .param p2, "sufix"    # Ljava/lang/String;
    .param p3, "myHeader"    # Lengine/tools/MyHeader;
    .param p4, "typ"    # Ljava/lang/String;
    .param p6, "imagename"    # Ljava/lang/String;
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
            ")",
            "Lengine/tools/MyResult;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lengine/net/NetException;
        }
    .end annotation

    .prologue
    .line 446
    .local p5, "data":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/util/ArrayList<Ljava/lang/String;>;>;"
    new-instance v0, Lengine/net/GlobalRequest;

    .line 447
    iget-object v2, p0, Lengine/game/logic/GameManager;->context:Landroid/content/Context;

    const/4 v6, 0x0

    .line 448
    const/4 v8, 0x0

    move v1, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p5

    move-object v7, p4

    move-object/from16 v9, p6

    .line 446
    invoke-direct/range {v0 .. v9}, Lengine/net/GlobalRequest;-><init>(ILandroid/content/Context;Ljava/lang/String;Lengine/tools/MyHeader;Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/String;)V

    .line 451
    .local v0, "request":Lengine/net/GlobalRequest;
    invoke-virtual {v0}, Lengine/net/GlobalRequest;->getMyResult()Lengine/tools/MyResult;

    move-result-object v1

    return-object v1
.end method

.method public pobieranieLeveli(I)V
    .locals 19
    .param p1, "level"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lengine/net/NetException;
        }
    .end annotation

    .prologue
    .line 280
    const/16 v17, 0x0

    .line 281
    .local v17, "spriteDef":Ljava/lang/String;
    const/4 v8, 0x0

    .line 282
    .local v8, "bg_bitmap":Ljava/lang/String;
    const/16 v16, 0x0

    .line 283
    .local v16, "scena":Ljava/lang/String;
    const/4 v14, 0x0

    .line 285
    .local v14, "levelJson":Lorg/json/JSONObject;
    new-instance v4, Lengine/tools/MyHeader;

    .line 286
    const-string v1, "application/x-www-form-urlencoded"

    const/4 v2, 0x0

    .line 285
    invoke-direct {v4, v1, v2}, Lengine/tools/MyHeader;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 290
    .local v4, "myHeader":Lengine/tools/MyHeader;
    const/4 v2, 0x0

    .line 291
    new-instance v3, Ljava/lang/StringBuilder;

    sget-object v1, Lengine/game/logic/Levels;->levels:Ljava/util/ArrayList;

    move/from16 v0, p1

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lengine/game/logic/Levels$Level;

    iget-object v1, v1, Lengine/game/logic/Levels$Level;->link:Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, "/"

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 292
    const-string v3, "level_"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move/from16 v0, p1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 291
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 293
    const-string v5, "GET"

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object/from16 v1, p0

    .line 289
    invoke-virtual/range {v1 .. v7}, Lengine/game/logic/GameManager;->pobieranieDanych(ILjava/lang/String;Lengine/tools/MyHeader;Ljava/lang/String;Ljava/util/ArrayList;Ljava/lang/String;)Lengine/tools/MyResult;

    move-result-object v15

    .line 294
    .local v15, "result":Lengine/tools/MyResult;
    if-nez v15, :cond_1

    .line 295
    const/4 v1, 0x1

    sput-boolean v1, Lengine/game/logic/GameManager;->showDialog:Z

    .line 296
    const-string v1, "Brak po\u0139\u201a\u00c4\u2026czenia z internetem"

    sput-object v1, Lengine/game/logic/GameManager;->textDialog:Ljava/lang/String;

    .line 440
    :cond_0
    :goto_0
    return-void

    .line 299
    :cond_1
    invoke-virtual {v15}, Lengine/tools/MyResult;->getResult()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "level_"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move/from16 v0, p1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, ""

    move-object/from16 v0, p0

    iget-object v3, v0, Lengine/game/logic/GameManager;->context:Landroid/content/Context;

    invoke-static {v1, v2, v3}, Lengine/tools/DataStatic;->ifFileExists(Ljava/lang/String;Ljava/lang/String;Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 301
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "level_"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move/from16 v0, p1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v15}, Lengine/tools/MyResult;->getResult()Ljava/lang/String;

    move-result-object v2

    move-object/from16 v0, p0

    iget-object v3, v0, Lengine/game/logic/GameManager;->context:Landroid/content/Context;

    invoke-static {v1, v2, v3}, Lengine/tools/DataStatic;->saveJSON(Ljava/lang/String;Ljava/lang/String;Landroid/content/Context;)Z

    .line 303
    :try_start_0
    new-instance v14, Lorg/json/JSONObject;

    .end local v14    # "levelJson":Lorg/json/JSONObject;
    invoke-virtual {v15}, Lengine/tools/MyResult;->getResult()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v14, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 309
    .restart local v14    # "levelJson":Lorg/json/JSONObject;
    :try_start_1
    const-string v1, "spritesFile"

    invoke-virtual {v14, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v17

    .line 310
    const-string v1, "bkg"

    invoke-virtual {v14, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 311
    const-string v1, "tiles"

    invoke-virtual {v14, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_1

    move-result-object v16

    .line 317
    if-eqz v16, :cond_0

    .line 320
    const-string v1, ".png"

    move-object/from16 v0, p0

    iget-object v2, v0, Lengine/game/logic/GameManager;->context:Landroid/content/Context;

    move-object/from16 v0, v16

    invoke-static {v0, v1, v2}, Lengine/tools/DataStatic;->ifFileExists(Ljava/lang/String;Ljava/lang/String;Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 323
    const/4 v15, 0x0

    .line 325
    const/4 v2, 0x1

    .line 326
    new-instance v3, Ljava/lang/StringBuilder;

    sget-object v1, Lengine/game/logic/Levels;->levels:Ljava/util/ArrayList;

    move/from16 v0, p1

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lengine/game/logic/Levels$Level;

    iget-object v1, v1, Lengine/game/logic/Levels$Level;->link:Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, "/"

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v3, Lengine/tools/DataStatic;->SIZE_VIEW:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "/"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 327
    move-object/from16 v0, v16

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, ".png"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 326
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 328
    const-string v5, "GET"

    const/4 v6, 0x0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-static/range {v16 .. v16}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v1, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v7, ".png"

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    move-object/from16 v1, p0

    .line 324
    invoke-virtual/range {v1 .. v7}, Lengine/game/logic/GameManager;->pobieranieDanych(ILjava/lang/String;Lengine/tools/MyHeader;Ljava/lang/String;Ljava/util/ArrayList;Ljava/lang/String;)Lengine/tools/MyResult;

    move-result-object v15

    .line 330
    if-nez v15, :cond_2

    .line 331
    const/4 v1, 0x1

    sput-boolean v1, Lengine/game/logic/GameManager;->showDialog:Z

    .line 332
    const-string v1, "Brak po\u0139\u201a\u00c4\u2026czenia z internetem"

    sput-object v1, Lengine/game/logic/GameManager;->textDialog:Ljava/lang/String;

    goto/16 :goto_0

    .line 304
    .end local v14    # "levelJson":Lorg/json/JSONObject;
    :catch_0
    move-exception v11

    .line 305
    .local v11, "e1":Lorg/json/JSONException;
    invoke-virtual {v11}, Lorg/json/JSONException;->printStackTrace()V

    .line 306
    new-instance v1, Lengine/net/NetException;

    invoke-direct {v1}, Lengine/net/NetException;-><init>()V

    throw v1

    .line 312
    .end local v11    # "e1":Lorg/json/JSONException;
    .restart local v14    # "levelJson":Lorg/json/JSONObject;
    :catch_1
    move-exception v11

    .line 313
    .restart local v11    # "e1":Lorg/json/JSONException;
    invoke-virtual {v11}, Lorg/json/JSONException;->printStackTrace()V

    .line 314
    new-instance v1, Lengine/net/NetException;

    invoke-direct {v1}, Lengine/net/NetException;-><init>()V

    throw v1

    .line 339
    .end local v11    # "e1":Lorg/json/JSONException;
    :cond_2
    if-eqz v17, :cond_0

    .line 344
    if-eqz v8, :cond_0

    .line 347
    const-string v1, ".png"

    move-object/from16 v0, p0

    iget-object v2, v0, Lengine/game/logic/GameManager;->context:Landroid/content/Context;

    invoke-static {v8, v1, v2}, Lengine/tools/DataStatic;->ifFileExists(Ljava/lang/String;Ljava/lang/String;Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_4

    .line 349
    const/4 v15, 0x0

    .line 351
    const/4 v2, 0x1

    .line 352
    new-instance v3, Ljava/lang/StringBuilder;

    sget-object v1, Lengine/game/logic/Levels;->levels:Ljava/util/ArrayList;

    move/from16 v0, p1

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lengine/game/logic/Levels$Level;

    iget-object v1, v1, Lengine/game/logic/Levels$Level;->link:Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, "/"

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v3, Lengine/tools/DataStatic;->SIZE_VIEW:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "/"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 353
    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, ".png"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 352
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 354
    const-string v5, "GET"

    const/4 v6, 0x0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-static {v8}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v1, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v7, ".png"

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    move-object/from16 v1, p0

    .line 350
    invoke-virtual/range {v1 .. v7}, Lengine/game/logic/GameManager;->pobieranieDanych(ILjava/lang/String;Lengine/tools/MyHeader;Ljava/lang/String;Ljava/util/ArrayList;Ljava/lang/String;)Lengine/tools/MyResult;

    move-result-object v15

    .line 356
    if-nez v15, :cond_3

    .line 357
    const/4 v1, 0x1

    sput-boolean v1, Lengine/game/logic/GameManager;->showDialog:Z

    .line 358
    const-string v1, "Brak po\u0139\u201a\u00c4\u2026czenia z internetem"

    sput-object v1, Lengine/game/logic/GameManager;->textDialog:Ljava/lang/String;

    goto/16 :goto_0

    .line 362
    :cond_3
    invoke-virtual {v15}, Lengine/tools/MyResult;->getResult()Ljava/lang/String;

    .line 367
    :cond_4
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "map"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move/from16 v0, p1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, ".MAP"

    move-object/from16 v0, p0

    iget-object v3, v0, Lengine/game/logic/GameManager;->context:Landroid/content/Context;

    invoke-static {v1, v2, v3}, Lengine/tools/DataStatic;->ifFileExists(Ljava/lang/String;Ljava/lang/String;Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_5

    .line 369
    const/4 v15, 0x0

    .line 371
    const/4 v2, 0x2

    .line 372
    new-instance v3, Ljava/lang/StringBuilder;

    sget-object v1, Lengine/game/logic/Levels;->levels:Ljava/util/ArrayList;

    move/from16 v0, p1

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lengine/game/logic/Levels$Level;

    iget-object v1, v1, Lengine/game/logic/Levels$Level;->link:Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, "/"

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 373
    const-string v3, "map"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move/from16 v0, p1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, ".MAP"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 372
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 374
    const-string v5, "GET"

    const/4 v6, 0x0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v7, "map"

    invoke-direct {v1, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move/from16 v0, p1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v7, ".MAP"

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    move-object/from16 v1, p0

    .line 370
    invoke-virtual/range {v1 .. v7}, Lengine/game/logic/GameManager;->pobieranieDanych(ILjava/lang/String;Lengine/tools/MyHeader;Ljava/lang/String;Ljava/util/ArrayList;Ljava/lang/String;)Lengine/tools/MyResult;

    move-result-object v15

    .line 375
    if-nez v15, :cond_5

    .line 376
    const/4 v1, 0x1

    sput-boolean v1, Lengine/game/logic/GameManager;->showDialog:Z

    .line 377
    const-string v1, "Brak po\u0139\u201a\u00c4\u2026czenia z internetem"

    sput-object v1, Lengine/game/logic/GameManager;->textDialog:Ljava/lang/String;

    goto/16 :goto_0

    .line 381
    :cond_5
    invoke-virtual {v15}, Lengine/tools/MyResult;->getResult()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 385
    const/4 v15, 0x0

    .line 387
    const/4 v2, 0x0

    .line 388
    new-instance v3, Ljava/lang/StringBuilder;

    sget-object v1, Lengine/game/logic/Levels;->levels:Ljava/util/ArrayList;

    move/from16 v0, p1

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lengine/game/logic/Levels$Level;

    iget-object v1, v1, Lengine/game/logic/Levels$Level;->link:Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, "/"

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 389
    move-object/from16 v0, v17

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 388
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 390
    const-string v5, "GET"

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object/from16 v1, p0

    .line 386
    invoke-virtual/range {v1 .. v7}, Lengine/game/logic/GameManager;->pobieranieDanych(ILjava/lang/String;Lengine/tools/MyHeader;Ljava/lang/String;Ljava/util/ArrayList;Ljava/lang/String;)Lengine/tools/MyResult;

    move-result-object v15

    .line 391
    if-nez v15, :cond_6

    .line 392
    const/4 v1, 0x1

    sput-boolean v1, Lengine/game/logic/GameManager;->showDialog:Z

    .line 393
    const-string v1, "Brak po\u0139\u201a\u00c4\u2026czenia z internetem"

    sput-object v1, Lengine/game/logic/GameManager;->textDialog:Ljava/lang/String;

    goto/16 :goto_0

    .line 396
    :cond_6
    invoke-virtual {v15}, Lengine/tools/MyResult;->getResult()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_7

    .line 398
    invoke-virtual {v15}, Lengine/tools/MyResult;->getResult()Ljava/lang/String;

    move-result-object v1

    move-object/from16 v0, p0

    iget-object v2, v0, Lengine/game/logic/GameManager;->context:Landroid/content/Context;

    move-object/from16 v0, v17

    invoke-static {v0, v1, v2}, Lengine/tools/DataStatic;->saveJSON(Ljava/lang/String;Ljava/lang/String;Landroid/content/Context;)Z

    .line 401
    :try_start_2
    new-instance v18, Lorg/json/JSONObject;

    invoke-virtual {v15}, Lengine/tools/MyResult;->getResult()Ljava/lang/String;

    move-result-object v1

    move-object/from16 v0, v18

    invoke-direct {v0, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 403
    .local v18, "tempDataSpritesJson":Lorg/json/JSONObject;
    const/4 v9, 0x0

    .local v9, "c":I
    :goto_1
    const-string v1, "mask"

    move-object/from16 v0, v18

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I
    :try_end_2
    .catch Lorg/json/JSONException; {:try_start_2 .. :try_end_2} :catch_2

    move-result v1

    if-lt v9, v1, :cond_8

    .line 433
    .end local v9    # "c":I
    .end local v18    # "tempDataSpritesJson":Lorg/json/JSONObject;
    :cond_7
    invoke-virtual/range {p0 .. p1}, Lengine/game/logic/GameManager;->initLevel(I)V

    goto/16 :goto_0

    .line 404
    .restart local v9    # "c":I
    .restart local v18    # "tempDataSpritesJson":Lorg/json/JSONObject;
    :cond_8
    :try_start_3
    const-string v1, "mask"

    move-object/from16 v0, v18

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    invoke-virtual {v1, v9}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "file"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 405
    .local v12, "file":Ljava/lang/String;
    const-string v1, "mask"

    move-object/from16 v0, v18

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    invoke-virtual {v1, v9}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "id"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v13

    .line 406
    .local v13, "id":I
    const/4 v15, 0x0

    .line 407
    const-string v1, ".png"

    move-object/from16 v0, p0

    iget-object v2, v0, Lengine/game/logic/GameManager;->context:Landroid/content/Context;

    invoke-static {v12, v1, v2}, Lengine/tools/DataStatic;->ifFileExists(Ljava/lang/String;Ljava/lang/String;Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_9

    .line 410
    const/4 v2, 0x1

    .line 411
    new-instance v3, Ljava/lang/StringBuilder;

    sget-object v1, Lengine/game/logic/Levels;->levels:Ljava/util/ArrayList;

    move/from16 v0, p1

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lengine/game/logic/Levels$Level;

    iget-object v1, v1, Lengine/game/logic/Levels$Level;->link:Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, "/"

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v3, Lengine/tools/DataStatic;->SIZE_VIEW:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "/"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 412
    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, ".png"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 411
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 413
    const-string v5, "GET"

    const/4 v6, 0x0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-static {v12}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v1, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v7, ".png"

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    move-object/from16 v1, p0

    .line 409
    invoke-virtual/range {v1 .. v7}, Lengine/game/logic/GameManager;->pobieranieDanych(ILjava/lang/String;Lengine/tools/MyHeader;Ljava/lang/String;Ljava/util/ArrayList;Ljava/lang/String;)Lengine/tools/MyResult;

    move-result-object v15

    .line 415
    :cond_9
    const/16 v1, 0x8f

    if-lt v13, v1, :cond_a

    const/16 v1, 0xa9

    if-gt v13, v1, :cond_a

    const-string v1, "_mini.png"

    move-object/from16 v0, p0

    iget-object v2, v0, Lengine/game/logic/GameManager;->context:Landroid/content/Context;

    invoke-static {v12, v1, v2}, Lengine/tools/DataStatic;->ifFileExists(Ljava/lang/String;Ljava/lang/String;Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_a

    .line 417
    const/4 v15, 0x0

    .line 419
    const/4 v2, 0x1

    .line 420
    new-instance v3, Ljava/lang/StringBuilder;

    sget-object v1, Lengine/game/logic/Levels;->levels:Ljava/util/ArrayList;

    move/from16 v0, p1

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lengine/game/logic/Levels$Level;

    iget-object v1, v1, Lengine/game/logic/Levels$Level;->link:Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, "/"

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v3, Lengine/tools/DataStatic;->SIZE_VIEW:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "/"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 421
    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "_mini.png"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 420
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 422
    const-string v5, "GET"

    const/4 v6, 0x0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-static {v12}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v1, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v7, "_mini.png"

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    move-object/from16 v1, p0

    .line 418
    invoke-virtual/range {v1 .. v7}, Lengine/game/logic/GameManager;->pobieranieDanych(ILjava/lang/String;Lengine/tools/MyHeader;Ljava/lang/String;Ljava/util/ArrayList;Ljava/lang/String;)Lengine/tools/MyResult;
    :try_end_3
    .catch Lorg/json/JSONException; {:try_start_3 .. :try_end_3} :catch_2

    move-result-object v15

    .line 403
    :cond_a
    add-int/lit8 v9, v9, 0x1

    goto/16 :goto_1

    .line 425
    .end local v9    # "c":I
    .end local v12    # "file":Ljava/lang/String;
    .end local v13    # "id":I
    .end local v18    # "tempDataSpritesJson":Lorg/json/JSONObject;
    :catch_2
    move-exception v10

    .line 427
    .local v10, "e":Lorg/json/JSONException;
    invoke-virtual {v10}, Lorg/json/JSONException;->printStackTrace()V

    .line 428
    new-instance v1, Lengine/net/NetException;

    invoke-direct {v1}, Lengine/net/NetException;-><init>()V

    throw v1
.end method

.method public repause(Lengine/map/AbstractMap;)V
    .locals 3
    .param p1, "map"    # Lengine/map/AbstractMap;

    .prologue
    .line 633
    const/4 v0, 0x1

    iput-boolean v0, p0, Lengine/game/logic/GameManager;->pause:Z

    .line 634
    const/4 v0, 0x0

    iput-object v0, p0, Lengine/game/logic/GameManager;->tmp:Lengine/touchpanel/TouchPanel;

    .line 635
    new-instance v0, Lengine/touchpanel/TouchPanelManager;

    iget-object v1, p0, Lengine/game/logic/GameManager;->context:Landroid/content/Context;

    iget-object v2, p0, Lengine/game/logic/GameManager;->gamePanel:Lengine/game/MainGamePanel;

    invoke-direct {v0, v1, v2}, Lengine/touchpanel/TouchPanelManager;-><init>(Landroid/content/Context;Lengine/game/MainGamePanel;)V

    iput-object v0, p0, Lengine/game/logic/GameManager;->tmgame:Lengine/touchpanel/TouchPanel;

    .line 642
    invoke-static {}, Ljava/lang/System;->gc()V

    .line 643
    return-void
.end method

.method public screenSize(II)V
    .locals 1
    .param p1, "w"    # I
    .param p2, "h"    # I

    .prologue
    .line 926
    sput p1, Lengine/game/logic/GameManager;->canvasW:I

    .line 927
    sput p2, Lengine/game/logic/GameManager;->canvasH:I

    .line 928
    div-int/lit8 v0, p1, 0x2

    sput v0, Lengine/game/logic/GameManager;->canvasW2:I

    .line 929
    div-int/lit8 v0, p2, 0x2

    sput v0, Lengine/game/logic/GameManager;->canvasH2:I

    .line 931
    return-void
.end method

.method public showToast()V
    .locals 7

    .prologue
    const/4 v6, 0x0

    .line 176
    iget-object v3, p0, Lengine/game/logic/GameManager;->dialog:Lengine/tools/DialogApp;

    invoke-virtual {v3}, Lengine/tools/DialogApp;->idShowing()Z

    move-result v3

    if-nez v3, :cond_1

    .line 178
    sget-object v3, Lengine/game/logic/GameManager;->textDialog:Ljava/lang/String;

    if-eqz v3, :cond_0

    .line 179
    sget-object v3, Lengine/game/logic/GameManager;->textDialog:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_0

    .line 180
    iget-object v3, p0, Lengine/game/logic/GameManager;->startActivty:Landroid/app/Activity;

    invoke-virtual {v3}, Landroid/app/Activity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    .line 181
    .local v0, "inflater":Landroid/view/LayoutInflater;
    const/high16 v4, 0x7f030000

    .line 182
    iget-object v3, p0, Lengine/game/logic/GameManager;->startActivty:Landroid/app/Activity;

    const/high16 v5, 0x7f070000

    invoke-virtual {v3, v5}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/view/ViewGroup;

    .line 181
    invoke-virtual {v0, v4, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    .line 184
    .local v1, "layout":Landroid/view/View;
    const v3, 0x7f070001

    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 185
    .local v2, "text":Landroid/widget/TextView;
    sget-object v3, Lengine/game/logic/GameManager;->textDialog:Ljava/lang/String;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 186
    iget-object v3, p0, Lengine/game/logic/GameManager;->toast:Landroid/widget/Toast;

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Landroid/widget/Toast;->setDuration(I)V

    .line 187
    iget-object v3, p0, Lengine/game/logic/GameManager;->toast:Landroid/widget/Toast;

    const/16 v4, 0x30

    invoke-virtual {v3, v4, v6, v6}, Landroid/widget/Toast;->setGravity(III)V

    .line 188
    iget-object v3, p0, Lengine/game/logic/GameManager;->toast:Landroid/widget/Toast;

    invoke-virtual {v3, v1}, Landroid/widget/Toast;->setView(Landroid/view/View;)V

    .line 189
    iget-object v3, p0, Lengine/game/logic/GameManager;->toast:Landroid/widget/Toast;

    invoke-virtual {v3}, Landroid/widget/Toast;->show()V

    .line 199
    .end local v0    # "inflater":Landroid/view/LayoutInflater;
    .end local v1    # "layout":Landroid/view/View;
    .end local v2    # "text":Landroid/widget/TextView;
    :cond_0
    sput-boolean v6, Lengine/game/logic/GameManager;->showDialog:Z

    .line 202
    :cond_1
    return-void
.end method

.method public startNew()V
    .locals 0

    .prologue
    .line 476
    return-void
.end method

.method public startNewLevel()V
    .locals 3

    .prologue
    .line 465
    iget-object v0, p0, Lengine/game/logic/GameManager;->map:Lengine/map/AbstractMap;

    invoke-direct {p0, v0}, Lengine/game/logic/GameManager;->startMap(Lengine/map/AbstractMap;)V

    .line 466
    new-instance v0, Lengine/touchpanel/TouchPanelManager;

    iget-object v1, p0, Lengine/game/logic/GameManager;->context:Landroid/content/Context;

    iget-object v2, p0, Lengine/game/logic/GameManager;->gamePanel:Lengine/game/MainGamePanel;

    invoke-direct {v0, v1, v2}, Lengine/touchpanel/TouchPanelManager;-><init>(Landroid/content/Context;Lengine/game/MainGamePanel;)V

    iput-object v0, p0, Lengine/game/logic/GameManager;->tmgame:Lengine/touchpanel/TouchPanel;

    .line 467
    return-void
.end method

.method public startNewMenu()V
    .locals 0

    .prologue
    .line 471
    return-void
.end method

.method public update(I)V
    .locals 2
    .param p1, "elapsedTime"    # I

    .prologue
    .line 862
    iget-boolean v0, p0, Lengine/game/logic/GameManager;->pause:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lengine/game/logic/GameManager;->reloading:Z

    if-nez v0, :cond_1

    sget-object v0, Lengine/game/logic/GameManager;->currentMap:Lengine/map/AbstractMap;

    if-eqz v0, :cond_1

    .line 863
    sget-object v0, Lengine/game/logic/GameManager;->pad:Lengine/touchpanel/Pad;

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lengine/game/logic/GameManager;->pauseDialog:Z

    if-nez v0, :cond_0

    .line 864
    sget-object v0, Lengine/game/logic/GameManager;->currentMap:Lengine/map/AbstractMap;

    invoke-virtual {v0, p1}, Lengine/map/AbstractMap;->update(I)V

    .line 886
    :cond_0
    :goto_0
    return-void

    .line 866
    :cond_1
    iget-object v0, p0, Lengine/game/logic/GameManager;->tmp:Lengine/touchpanel/TouchPanel;

    if-eqz v0, :cond_0

    .line 867
    iget-object v0, p0, Lengine/game/logic/GameManager;->tmp:Lengine/touchpanel/TouchPanel;

    iget-object v0, v0, Lengine/touchpanel/TouchPanel;->eventPanel:Lengine/touchpanel/TouchPanel;

    if-eqz v0, :cond_2

    .line 869
    iget-object v0, p0, Lengine/game/logic/GameManager;->tmp:Lengine/touchpanel/TouchPanel;

    iget-object v0, v0, Lengine/touchpanel/TouchPanel;->eventPanel:Lengine/touchpanel/TouchPanel;

    iput-object v0, p0, Lengine/game/logic/GameManager;->tpEvent:Lengine/touchpanel/TouchPanel;

    .line 870
    iget-object v0, p0, Lengine/game/logic/GameManager;->tpEvent:Lengine/touchpanel/TouchPanel;

    iput-object v0, p0, Lengine/game/logic/GameManager;->tmp:Lengine/touchpanel/TouchPanel;

    .line 871
    invoke-static {}, Ljava/lang/System;->gc()V

    .line 874
    :cond_2
    sget-object v0, Lengine/cache/StaticIDMap;->eventStartGame:Ljava/lang/Integer;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lengine/game/logic/GameManager;->gamePanel:Lengine/game/MainGamePanel;

    iget-boolean v0, v0, Lengine/game/MainGamePanel;->draw:Z

    if-eqz v0, :cond_0

    .line 880
    iget-object v0, p0, Lengine/game/logic/GameManager;->gamePanel:Lengine/game/MainGamePanel;

    sget-object v1, Lengine/cache/StaticIDMap;->eventStartGame:Ljava/lang/Integer;

    iput-object v1, v0, Lengine/game/MainGamePanel;->levelGlobal:Ljava/lang/Integer;

    .line 881
    const/4 v0, 0x0

    sput-object v0, Lengine/cache/StaticIDMap;->eventStartGame:Ljava/lang/Integer;

    .line 882
    iget-object v0, p0, Lengine/game/logic/GameManager;->gamePanel:Lengine/game/MainGamePanel;

    invoke-virtual {v0}, Lengine/game/MainGamePanel;->loadMap()V

    goto :goto_0
.end method

.method public win(Lengine/map/AbstractMap;)V
    .locals 3
    .param p1, "map"    # Lengine/map/AbstractMap;

    .prologue
    .line 566
    const/4 v0, 0x1

    iput-boolean v0, p0, Lengine/game/logic/GameManager;->pause:Z

    .line 569
    new-instance v0, Lengine/touchpanel/TouchPanelManagerWin;

    iget-object v1, p0, Lengine/game/logic/GameManager;->context:Landroid/content/Context;

    iget-object v2, p0, Lengine/game/logic/GameManager;->gamePanel:Lengine/game/MainGamePanel;

    invoke-direct {v0, v1, v2}, Lengine/touchpanel/TouchPanelManagerWin;-><init>(Landroid/content/Context;Lengine/game/MainGamePanel;)V

    iput-object v0, p0, Lengine/game/logic/GameManager;->tmp:Lengine/touchpanel/TouchPanel;

    .line 570
    const/4 v0, 0x0

    sput-object v0, Lengine/game/logic/GameManager;->pad:Lengine/touchpanel/Pad;

    .line 571
    invoke-direct {p0}, Lengine/game/logic/GameManager;->cancelToasts()V

    .line 578
    invoke-static {}, Ljava/lang/System;->gc()V

    .line 579
    return-void
.end method
