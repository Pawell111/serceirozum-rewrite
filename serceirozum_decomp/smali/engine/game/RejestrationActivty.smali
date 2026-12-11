.class public Lengine/game/RejestrationActivty;
.super Lengine/game/ListActivity;
.source "RejestrationActivty.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field tak:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    .prologue
    .line 18
    invoke-direct {p0}, Lengine/game/ListActivity;-><init>()V

    .line 20
    const/4 v0, 0x1

    iput-boolean v0, p0, Lengine/game/RejestrationActivty;->tak:Z

    .line 18
    return-void
.end method

.method private rejestration()V
    .locals 17

    .prologue
    .line 36
    const v1, 0x7f07002e

    move-object/from16 v0, p0

    invoke-virtual {v0, v1}, Lengine/game/RejestrationActivty;->findViewById(I)Landroid/view/View;

    move-result-object v10

    check-cast v10, Landroid/widget/TextView;

    .line 37
    .local v10, "info":Landroid/widget/TextView;
    const-string v1, ""

    invoke-virtual {v10, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 40
    const-string v1, "phone"

    move-object/from16 v0, p0

    invoke-virtual {v0, v1}, Lengine/game/RejestrationActivty;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Landroid/telephony/TelephonyManager;

    .line 41
    .local v11, "tManager":Landroid/telephony/TelephonyManager;
    invoke-virtual {v11}, Landroid/telephony/TelephonyManager;->getDeviceId()Ljava/lang/String;

    move-result-object v16

    .line 45
    .local v16, "uid":Ljava/lang/String;
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 46
    .local v6, "send":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/util/ArrayList<Ljava/lang/String;>;>;"
    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    .line 48
    .local v12, "temp":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    const-string v1, "data"

    invoke-virtual {v12, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 49
    const-string v1, "_method"

    invoke-virtual {v12, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 50
    const-string v1, "POST"

    invoke-virtual {v12, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 51
    invoke-virtual {v6, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 53
    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13}, Ljava/util/ArrayList;-><init>()V

    .line 54
    .local v13, "temp2":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    const-string v1, "data"

    invoke-virtual {v13, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 55
    const-string v1, "data[Installation][platform]"

    invoke-virtual {v13, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 56
    const-string v1, "android"

    invoke-virtual {v13, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 57
    invoke-virtual {v6, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 59
    new-instance v14, Ljava/util/ArrayList;

    invoke-direct {v14}, Ljava/util/ArrayList;-><init>()V

    .line 60
    .local v14, "temp3":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    const-string v1, "data"

    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 61
    const-string v1, "data[Installation][model]"

    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 62
    sget-object v1, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 63
    invoke-virtual {v6, v14}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 65
    new-instance v15, Ljava/util/ArrayList;

    invoke-direct {v15}, Ljava/util/ArrayList;-><init>()V

    .line 66
    .local v15, "temp4":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    const-string v1, "data"

    invoke-virtual {v15, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 67
    const-string v1, "data[User][token]"

    invoke-virtual {v15, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 68
    invoke-virtual/range {v15 .. v16}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 69
    invoke-virtual {v6, v15}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 77
    new-instance v8, Lengine/tools/MyViewId;

    const/16 v1, 0xb

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v5, 0x0

    invoke-direct {v8, v1, v2, v3, v5}, Lengine/tools/MyViewId;-><init>(Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/String;Lengine/tools/MyAdapterId;)V

    .line 81
    .local v8, "myViewId2":Lengine/tools/MyViewId;
    new-instance v4, Lengine/tools/MyHeader;

    const-string v1, "application/x-www-form-urlencoded"

    const/4 v2, 0x0

    invoke-direct {v4, v1, v2}, Lengine/tools/MyHeader;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 83
    .local v4, "myHeader":Lengine/tools/MyHeader;
    const/4 v2, 0x0

    const-string v3, "http://api.serceirozum.atomclick.co/installations/register_installation"

    const-string v5, "POST"

    .line 84
    const/4 v7, 0x0

    const/4 v9, 0x1

    move-object/from16 v1, p0

    .line 83
    invoke-virtual/range {v1 .. v9}, Lengine/game/RejestrationActivty;->creatRootList(ILjava/lang/String;Lengine/tools/MyHeader;Ljava/lang/String;Ljava/util/ArrayList;Ljava/lang/String;Lengine/tools/MyViewId;Z)V

    .line 85
    return-void
.end method


# virtual methods
.method public errorEvent(Lengine/net/GlobalRequest;Ljava/lang/String;Lengine/tools/MyViewId;)V
    .locals 0
    .param p1, "request"    # Lengine/net/GlobalRequest;
    .param p2, "code"    # Ljava/lang/String;
    .param p3, "myViewId"    # Lengine/tools/MyViewId;

    .prologue
    .line 128
    invoke-virtual {p0}, Lengine/game/RejestrationActivty;->finish()V

    .line 129
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 0
    .param p1, "arg0"    # Landroid/view/View;

    .prologue
    .line 108
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 1
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    .line 23
    invoke-super {p0, p1}, Lengine/game/ListActivity;->onCreate(Landroid/os/Bundle;)V

    .line 27
    const v0, 0x7f03000a

    invoke-virtual {p0, v0}, Lengine/game/RejestrationActivty;->setContentView(I)V

    .line 30
    invoke-direct {p0}, Lengine/game/RejestrationActivty;->rejestration()V

    .line 33
    return-void
.end method

.method protected onDestroy()V
    .locals 4

    .prologue
    .line 99
    invoke-super {p0}, Lengine/game/ListActivity;->onDestroy()V

    .line 100
    const-string v2, "bannerViews"

    const/4 v3, 0x0

    invoke-virtual {p0, v2, v3}, Lengine/game/RejestrationActivty;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 101
    .local v1, "sharedPreferences":Landroid/content/SharedPreferences;
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 102
    .local v0, "editor":Landroid/content/SharedPreferences$Editor;
    const-string v2, "wasSeen"

    const/4 v3, 0x1

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 103
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 104
    return-void
.end method

.method protected onPause()V
    .locals 0

    .prologue
    .line 90
    invoke-super {p0}, Lengine/game/ListActivity;->onPause()V

    .line 91
    return-void
.end method

.method public somethingEvent(Lengine/net/GlobalRequest;)V
    .locals 3
    .param p1, "request"    # Lengine/net/GlobalRequest;

    .prologue
    .line 115
    const-string v2, "phone"

    invoke-virtual {p0, v2}, Lengine/game/RejestrationActivty;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/TelephonyManager;

    .line 116
    .local v0, "tManager":Landroid/telephony/TelephonyManager;
    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getDeviceId()Ljava/lang/String;

    move-result-object v1

    .line 117
    .local v1, "uid":Ljava/lang/String;
    const-string v2, "rejrej"

    invoke-virtual {p0, v2, v1}, Lengine/game/RejestrationActivty;->saveJSON(Ljava/lang/String;Ljava/lang/String;)Z

    .line 120
    const/4 v2, 0x3

    invoke-virtual {p0, v2}, Lengine/game/RejestrationActivty;->setResult(I)V

    .line 121
    invoke-virtual {p0}, Lengine/game/RejestrationActivty;->finish()V

    .line 122
    return-void
.end method
