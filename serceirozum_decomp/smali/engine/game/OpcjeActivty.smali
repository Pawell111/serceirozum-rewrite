.class public Lengine/game/OpcjeActivty;
.super Lengine/game/ListActivity;
.source "OpcjeActivty.java"


# instance fields
.field private nickString:Ljava/lang/String;

.field tak:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    .prologue
    .line 17
    invoke-direct {p0}, Lengine/game/ListActivity;-><init>()V

    .line 20
    const/4 v0, 0x1

    iput-boolean v0, p0, Lengine/game/OpcjeActivty;->tak:Z

    .line 21
    const/4 v0, 0x0

    iput-object v0, p0, Lengine/game/OpcjeActivty;->nickString:Ljava/lang/String;

    .line 17
    return-void
.end method


# virtual methods
.method public errorEvent(Lengine/net/GlobalRequest;Ljava/lang/String;Lengine/tools/MyViewId;)V
    .locals 7
    .param p1, "request"    # Lengine/net/GlobalRequest;
    .param p2, "code"    # Ljava/lang/String;
    .param p3, "myViewId"    # Lengine/tools/MyViewId;

    .prologue
    const/4 v3, 0x0

    .line 305
    const v1, 0x7f07002e

    invoke-virtual {p0, v1}, Lengine/game/OpcjeActivty;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/TextView;

    .line 308
    .local v6, "info":Landroid/widget/TextView;
    invoke-virtual {p1}, Lengine/net/GlobalRequest;->getCode()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v1

    const v2, 0x7f050004

    invoke-virtual {p0, v2}, Lengine/game/OpcjeActivty;->getString(I)Ljava/lang/String;

    move-result-object v2

    if-ne v1, v2, :cond_0

    .line 311
    new-instance v0, Lengine/game/OpcjeActivty$1;

    invoke-direct {v0, p0, p0}, Lengine/game/OpcjeActivty$1;-><init>(Lengine/game/OpcjeActivty;Landroid/content/Context;)V

    .line 326
    .local v0, "dialog":Lengine/tools/DialogApp;
    sget-object v1, Lengine/game/OpcjeActivty;->con:Landroid/content/Context;

    const-string v2, "Telefon zosta\u0139\u201a zarejestrowany wczesniej, wszystkie dane u\u0139\u013dytkownika zosta\u0139\u201ay przywr\u0102\u0142cone"

    .line 327
    const-string v4, "Ok"

    move-object v5, v3

    .line 326
    invoke-virtual/range {v0 .. v5}, Lengine/tools/DialogApp;->ShowDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 331
    .end local v0    # "dialog":Lengine/tools/DialogApp;
    :goto_0
    return-void

    .line 329
    :cond_0
    invoke-virtual {p1}, Lengine/net/GlobalRequest;->getCode()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v6, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0
.end method

.method public onClick(Landroid/view/View;)V
    .locals 13
    .param p1, "arg0"    # Landroid/view/View;

    .prologue
    .line 149
    const v10, 0x7f07000f

    invoke-virtual {p0, v10}, Lengine/game/OpcjeActivty;->findViewById(I)Landroid/view/View;

    move-result-object v10

    if-ne p1, v10, :cond_2

    .line 150
    invoke-virtual {p0}, Lengine/game/OpcjeActivty;->finish()V

    .line 263
    :cond_0
    :goto_0
    const/4 v7, 0x0

    .line 265
    .local v7, "musicidid":Ljava/lang/String;
    :try_start_0
    const-string v10, "musicid"

    invoke-virtual {p0, v10}, Lengine/game/OpcjeActivty;->loadJSON(Ljava/lang/String;)Ljava/lang/String;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_6

    move-result-object v7

    .line 272
    :goto_1
    const v10, 0x7f070021

    invoke-virtual {p0, v10}, Lengine/game/OpcjeActivty;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 273
    .local v0, "button1":Landroid/widget/Button;
    const v10, 0x7f070022

    invoke-virtual {p0, v10}, Lengine/game/OpcjeActivty;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    .line 276
    .local v1, "button2":Landroid/widget/Button;
    const-string v10, "1"

    invoke-virtual {v7, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_10

    .line 278
    const v10, 0x7f020066

    invoke-virtual {v0, v10}, Landroid/widget/Button;->setBackgroundResource(I)V

    .line 279
    const v10, 0x7f020067

    invoke-virtual {v1, v10}, Landroid/widget/Button;->setBackgroundResource(I)V

    .line 289
    :cond_1
    :goto_2
    return-void

    .line 151
    .end local v0    # "button1":Landroid/widget/Button;
    .end local v1    # "button2":Landroid/widget/Button;
    .end local v7    # "musicidid":Ljava/lang/String;
    :cond_2
    const v10, 0x7f070026

    invoke-virtual {p0, v10}, Lengine/game/OpcjeActivty;->findViewById(I)Landroid/view/View;

    move-result-object v10

    if-ne p1, v10, :cond_3

    .line 152
    new-instance v3, Landroid/content/Intent;

    const-class v10, Lengine/game/MenuActivty;

    invoke-direct {v3, p0, v10}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 153
    .local v3, "dialog":Landroid/content/Intent;
    invoke-virtual {p0, v3}, Lengine/game/OpcjeActivty;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    .line 154
    .end local v3    # "dialog":Landroid/content/Intent;
    :cond_3
    const v10, 0x7f070021

    invoke-virtual {p0, v10}, Lengine/game/OpcjeActivty;->findViewById(I)Landroid/view/View;

    move-result-object v10

    if-ne p1, v10, :cond_4

    .line 157
    const-string v10, "musicid"

    const-string v11, "1"

    invoke-virtual {p0, v10, v11}, Lengine/game/OpcjeActivty;->saveJSON(Ljava/lang/String;Ljava/lang/String;)Z

    goto :goto_0

    .line 158
    :cond_4
    const v10, 0x7f070022

    invoke-virtual {p0, v10}, Lengine/game/OpcjeActivty;->findViewById(I)Landroid/view/View;

    move-result-object v10

    if-ne p1, v10, :cond_5

    .line 159
    const-string v10, "musicid"

    const-string v11, "2"

    invoke-virtual {p0, v10, v11}, Lengine/game/OpcjeActivty;->saveJSON(Ljava/lang/String;Ljava/lang/String;)Z

    goto :goto_0

    .line 160
    :cond_5
    const v10, 0x7f070023

    invoke-virtual {p0, v10}, Lengine/game/OpcjeActivty;->findViewById(I)Landroid/view/View;

    move-result-object v10

    if-ne p1, v10, :cond_9

    .line 161
    const/4 v5, 0x0

    .line 164
    .local v5, "music":Ljava/lang/String;
    :try_start_1
    const-string v10, "musicon"

    invoke-virtual {p0, v10}, Lengine/game/OpcjeActivty;->loadJSON(Ljava/lang/String;)Ljava/lang/String;
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    move-result-object v5

    .line 170
    :goto_3
    if-eqz v5, :cond_7

    .line 171
    const-string v10, "no"

    invoke-virtual {v5, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_6

    .line 172
    const-string v10, "musicon"

    const-string v11, "yes"

    invoke-virtual {p0, v10, v11}, Lengine/game/OpcjeActivty;->saveJSON(Ljava/lang/String;Ljava/lang/String;)Z

    .line 181
    :goto_4
    :try_start_2
    const-string v10, "musicon"

    invoke-virtual {p0, v10}, Lengine/game/OpcjeActivty;->loadJSON(Ljava/lang/String;)Ljava/lang/String;
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1

    move-result-object v5

    .line 188
    :goto_5
    const v10, 0x7f070023

    invoke-virtual {p0, v10}, Lengine/game/OpcjeActivty;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/Button;

    .line 190
    .local v6, "musicbutton":Landroid/widget/Button;
    const-string v10, "yes"

    invoke-virtual {v5, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_8

    .line 191
    const v10, 0x7f020064

    invoke-virtual {v6, v10}, Landroid/widget/Button;->setBackgroundResource(I)V

    goto/16 :goto_0

    .line 165
    .end local v6    # "musicbutton":Landroid/widget/Button;
    :catch_0
    move-exception v4

    .line 167
    .local v4, "e":Ljava/io/IOException;
    invoke-virtual {v4}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_3

    .line 17
    .end local v4    # "e":Ljava/io/IOException;
    :cond_6
    const-string v10, "musicon"

    const-string v11, "no"

    invoke-virtual {p0, v10, v11}, Lengine/game/OpcjeActivty;->saveJSON(Ljava/lang/String;Ljava/lang/String;)Z

    goto :goto_4

    .line 177
    :cond_7
    const-string v10, "null musicon"

    const-string v11, "yes"

    invoke-virtual {p0, v10, v11}, Lengine/game/OpcjeActivty;->saveJSON(Ljava/lang/String;Ljava/lang/String;)Z

    goto :goto_4

    .line 183
    :catch_1
    move-exception v4

    .line 185
    .restart local v4    # "e":Ljava/io/IOException;
    invoke-virtual {v4}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_5

    .line 193
    .end local v4    # "e":Ljava/io/IOException;
    .restart local v6    # "musicbutton":Landroid/widget/Button;
    :cond_8
    const v10, 0x7f020063

    invoke-virtual {v6, v10}, Landroid/widget/Button;->setBackgroundResource(I)V

    goto/16 :goto_0

    .line 196
    .end local v5    # "music":Ljava/lang/String;
    .end local v6    # "musicbutton":Landroid/widget/Button;
    :cond_9
    const v10, 0x7f070024

    invoke-virtual {p0, v10}, Lengine/game/OpcjeActivty;->findViewById(I)Landroid/view/View;

    move-result-object v10

    if-ne p1, v10, :cond_c

    .line 197
    const/4 v8, 0x0

    .line 199
    .local v8, "sfx":Ljava/lang/String;
    :try_start_3
    const-string v10, "sfxon"

    invoke-virtual {p0, v10}, Lengine/game/OpcjeActivty;->loadJSON(Ljava/lang/String;)Ljava/lang/String;
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_2

    move-result-object v8

    .line 206
    :goto_6
    const-string v10, "yes"

    invoke-virtual {v8, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_a

    .line 207
    const-string v10, "sfxon"

    const-string v11, "no"

    invoke-virtual {p0, v10, v11}, Lengine/game/OpcjeActivty;->saveJSON(Ljava/lang/String;Ljava/lang/String;)Z

    .line 213
    :goto_7
    :try_start_4
    const-string v10, "sfxon"

    invoke-virtual {p0, v10}, Lengine/game/OpcjeActivty;->loadJSON(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 214
    const-string v10, "OPCJE"

    new-instance v11, Ljava/lang/StringBuilder;

    const-string v12, "sfxon:"

    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v10, v11}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_3

    .line 220
    :goto_8
    const v10, 0x7f070024

    invoke-virtual {p0, v10}, Lengine/game/OpcjeActivty;->findViewById(I)Landroid/view/View;

    move-result-object v9

    check-cast v9, Landroid/widget/Button;

    .line 222
    .local v9, "sfxbutton":Landroid/widget/Button;
    const-string v10, "yes"

    invoke-virtual {v8, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_b

    .line 223
    const v10, 0x7f0200c4

    invoke-virtual {v9, v10}, Landroid/widget/Button;->setBackgroundResource(I)V

    goto/16 :goto_0

    .line 201
    .end local v9    # "sfxbutton":Landroid/widget/Button;
    :catch_2
    move-exception v4

    .line 203
    .restart local v4    # "e":Ljava/io/IOException;
    invoke-virtual {v4}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_6

    .line 209
    .end local v4    # "e":Ljava/io/IOException;
    :cond_a
    const-string v10, "sfxon"

    const-string v11, "yes"

    invoke-virtual {p0, v10, v11}, Lengine/game/OpcjeActivty;->saveJSON(Ljava/lang/String;Ljava/lang/String;)Z

    goto :goto_7

    .line 215
    :catch_3
    move-exception v4

    .line 217
    .restart local v4    # "e":Ljava/io/IOException;
    invoke-virtual {v4}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_8

    .line 225
    .end local v4    # "e":Ljava/io/IOException;
    .restart local v9    # "sfxbutton":Landroid/widget/Button;
    :cond_b
    const v10, 0x7f0200c3

    invoke-virtual {v9, v10}, Landroid/widget/Button;->setBackgroundResource(I)V

    goto/16 :goto_0

    .line 228
    .end local v8    # "sfx":Ljava/lang/String;
    .end local v9    # "sfxbutton":Landroid/widget/Button;
    :cond_c
    const v10, 0x7f070010

    invoke-virtual {p0, v10}, Lengine/game/OpcjeActivty;->findViewById(I)Landroid/view/View;

    move-result-object v10

    if-ne p1, v10, :cond_d

    .line 229
    invoke-virtual {p0}, Lengine/game/OpcjeActivty;->finish()V

    goto/16 :goto_0

    .line 230
    :cond_d
    const v10, 0x7f070027

    invoke-virtual {p0, v10}, Lengine/game/OpcjeActivty;->findViewById(I)Landroid/view/View;

    move-result-object v10

    if-ne p1, v10, :cond_0

    .line 231
    const/4 v2, 0x0

    .line 233
    .local v2, "dial":Ljava/lang/String;
    :try_start_5
    const-string v10, "dialon"

    invoke-virtual {p0, v10}, Lengine/game/OpcjeActivty;->loadJSON(Ljava/lang/String;)Ljava/lang/String;
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_4

    move-result-object v2

    .line 240
    :goto_9
    const-string v10, "yes"

    invoke-virtual {v2, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_e

    .line 241
    const-string v10, "dialon"

    const-string v11, "no"

    invoke-virtual {p0, v10, v11}, Lengine/game/OpcjeActivty;->saveJSON(Ljava/lang/String;Ljava/lang/String;)Z

    .line 246
    :goto_a
    const/4 v2, 0x0

    .line 248
    :try_start_6
    const-string v10, "dialon"

    invoke-virtual {p0, v10}, Lengine/game/OpcjeActivty;->loadJSON(Ljava/lang/String;)Ljava/lang/String;
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_5

    move-result-object v2

    .line 255
    :goto_b
    const v10, 0x7f070027

    invoke-virtual {p0, v10}, Lengine/game/OpcjeActivty;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/CheckBox;

    .line 256
    .local v3, "dialog":Landroid/widget/CheckBox;
    const-string v10, "yes"

    invoke-virtual {v2, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_f

    .line 257
    const/4 v10, 0x1

    invoke-virtual {v3, v10}, Landroid/widget/CheckBox;->setChecked(Z)V

    goto/16 :goto_0

    .line 235
    .end local v3    # "dialog":Landroid/widget/CheckBox;
    :catch_4
    move-exception v4

    .line 237
    .restart local v4    # "e":Ljava/io/IOException;
    invoke-virtual {v4}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_9

    .line 243
    .end local v4    # "e":Ljava/io/IOException;
    :cond_e
    const-string v10, "dialon"

    const-string v11, "yes"

    invoke-virtual {p0, v10, v11}, Lengine/game/OpcjeActivty;->saveJSON(Ljava/lang/String;Ljava/lang/String;)Z

    goto :goto_a

    .line 250
    :catch_5
    move-exception v4

    .line 252
    .restart local v4    # "e":Ljava/io/IOException;
    invoke-virtual {v4}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_b

    .line 259
    .end local v4    # "e":Ljava/io/IOException;
    .restart local v3    # "dialog":Landroid/widget/CheckBox;
    :cond_f
    const/4 v10, 0x0

    invoke-virtual {v3, v10}, Landroid/widget/CheckBox;->setChecked(Z)V

    goto/16 :goto_0

    .line 267
    .end local v2    # "dial":Ljava/lang/String;
    .end local v3    # "dialog":Landroid/widget/CheckBox;
    .restart local v7    # "musicidid":Ljava/lang/String;
    :catch_6
    move-exception v4

    .line 269
    .restart local v4    # "e":Ljava/io/IOException;
    invoke-virtual {v4}, Ljava/io/IOException;->printStackTrace()V

    goto/16 :goto_1

    .line 280
    .end local v4    # "e":Ljava/io/IOException;
    .restart local v0    # "button1":Landroid/widget/Button;
    .restart local v1    # "button2":Landroid/widget/Button;
    :cond_10
    const-string v10, "2"

    invoke-virtual {v7, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_1

    .line 282
    const v10, 0x7f020065

    invoke-virtual {v0, v10}, Landroid/widget/Button;->setBackgroundResource(I)V

    .line 283
    const v10, 0x7f020068

    invoke-virtual {v1, v10}, Landroid/widget/Button;->setBackgroundResource(I)V

    goto/16 :goto_2
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 14
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    .line 24
    invoke-super {p0, p1}, Lengine/game/ListActivity;->onCreate(Landroid/os/Bundle;)V

    .line 28
    const v13, 0x7f030007

    invoke-virtual {p0, v13}, Lengine/game/OpcjeActivty;->setContentView(I)V

    .line 30
    const v13, 0x7f07000f

    invoke-virtual {p0, v13}, Lengine/game/OpcjeActivty;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/Button;

    .line 31
    .local v5, "menu":Landroid/widget/Button;
    invoke-virtual {v5, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 33
    const v13, 0x7f070010

    invoke-virtual {p0, v13}, Lengine/game/OpcjeActivty;->findViewById(I)Landroid/view/View;

    move-result-object v12

    check-cast v12, Landroid/widget/Button;

    .line 34
    .local v12, "zapisz":Landroid/widget/Button;
    invoke-virtual {v12, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 36
    const v13, 0x7f070027

    invoke-virtual {p0, v13}, Lengine/game/OpcjeActivty;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/CheckBox;

    .line 37
    .local v3, "dialog":Landroid/widget/CheckBox;
    invoke-virtual {v3, p0}, Landroid/widget/CheckBox;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 39
    const v13, 0x7f070026

    invoke-virtual {p0, v13}, Lengine/game/OpcjeActivty;->findViewById(I)Landroid/view/View;

    move-result-object v11

    check-cast v11, Landroid/widget/Button;

    .line 40
    .local v11, "zapisywanie":Landroid/widget/Button;
    invoke-virtual {v11, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 42
    const/4 v6, 0x0

    .line 44
    .local v6, "music":Ljava/lang/String;
    :try_start_0
    const-string v13, "musicon"

    invoke-virtual {p0, v13}, Lengine/game/OpcjeActivty;->loadJSON(Ljava/lang/String;)Ljava/lang/String;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v6

    .line 51
    :goto_0
    const v13, 0x7f070023

    invoke-virtual {p0, v13}, Lengine/game/OpcjeActivty;->findViewById(I)Landroid/view/View;

    move-result-object v7

    check-cast v7, Landroid/widget/Button;

    .line 52
    .local v7, "musicbutton":Landroid/widget/Button;
    invoke-virtual {v7, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 53
    const-string v13, "yes"

    invoke-virtual {v6, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_1

    .line 54
    const v13, 0x7f020064

    invoke-virtual {v7, v13}, Landroid/widget/Button;->setBackgroundResource(I)V

    .line 59
    :goto_1
    const/4 v9, 0x0

    .line 61
    .local v9, "sfx":Ljava/lang/String;
    :try_start_1
    const-string v13, "sfxon"

    invoke-virtual {p0, v13}, Lengine/game/OpcjeActivty;->loadJSON(Ljava/lang/String;)Ljava/lang/String;
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    move-result-object v9

    .line 67
    :goto_2
    const v13, 0x7f070024

    invoke-virtual {p0, v13}, Lengine/game/OpcjeActivty;->findViewById(I)Landroid/view/View;

    move-result-object v10

    check-cast v10, Landroid/widget/Button;

    .line 68
    .local v10, "sfxbutton":Landroid/widget/Button;
    invoke-virtual {v10, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 69
    const-string v13, "yes"

    invoke-virtual {v9, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_2

    .line 70
    const v13, 0x7f0200c4

    invoke-virtual {v10, v13}, Landroid/widget/Button;->setBackgroundResource(I)V

    .line 76
    :goto_3
    const/4 v8, 0x0

    .line 78
    .local v8, "musicidid":Ljava/lang/String;
    :try_start_2
    const-string v13, "musicid"

    invoke-virtual {p0, v13}, Lengine/game/OpcjeActivty;->loadJSON(Ljava/lang/String;)Ljava/lang/String;
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_2

    move-result-object v8

    .line 85
    :goto_4
    const v13, 0x7f070021

    invoke-virtual {p0, v13}, Lengine/game/OpcjeActivty;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 86
    .local v0, "button1":Landroid/widget/Button;
    const v13, 0x7f070022

    invoke-virtual {p0, v13}, Lengine/game/OpcjeActivty;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    .line 87
    .local v1, "button2":Landroid/widget/Button;
    invoke-virtual {v0, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 88
    invoke-virtual {v1, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 89
    if-eqz v8, :cond_4

    .line 91
    const-string v13, "1"

    invoke-virtual {v8, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_3

    .line 93
    const v13, 0x7f020066

    invoke-virtual {v0, v13}, Landroid/widget/Button;->setBackgroundResource(I)V

    .line 94
    const v13, 0x7f020067

    invoke-virtual {v1, v13}, Landroid/widget/Button;->setBackgroundResource(I)V

    .line 108
    :cond_0
    :goto_5
    const/4 v2, 0x0

    .line 110
    .local v2, "dial":Ljava/lang/String;
    :try_start_3
    const-string v13, "dialon"

    invoke-virtual {p0, v13}, Lengine/game/OpcjeActivty;->loadJSON(Ljava/lang/String;)Ljava/lang/String;
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_3

    move-result-object v2

    .line 117
    :goto_6
    const-string v13, "yes"

    invoke-virtual {v2, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_5

    .line 118
    const/4 v13, 0x1

    invoke-virtual {v3, v13}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 124
    :goto_7
    return-void

    .line 46
    .end local v0    # "button1":Landroid/widget/Button;
    .end local v1    # "button2":Landroid/widget/Button;
    .end local v2    # "dial":Ljava/lang/String;
    .end local v7    # "musicbutton":Landroid/widget/Button;
    .end local v8    # "musicidid":Ljava/lang/String;
    .end local v9    # "sfx":Ljava/lang/String;
    .end local v10    # "sfxbutton":Landroid/widget/Button;
    :catch_0
    move-exception v4

    .line 48
    .local v4, "e":Ljava/io/IOException;
    invoke-virtual {v4}, Ljava/io/IOException;->printStackTrace()V

    goto/16 :goto_0

    .line 56
    .end local v4    # "e":Ljava/io/IOException;
    .restart local v7    # "musicbutton":Landroid/widget/Button;
    :cond_1
    const v13, 0x7f020063

    invoke-virtual {v7, v13}, Landroid/widget/Button;->setBackgroundResource(I)V

    goto :goto_1

    .line 63
    .restart local v9    # "sfx":Ljava/lang/String;
    :catch_1
    move-exception v4

    .line 65
    .restart local v4    # "e":Ljava/io/IOException;
    invoke-virtual {v4}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_2

    .line 72
    .end local v4    # "e":Ljava/io/IOException;
    .restart local v10    # "sfxbutton":Landroid/widget/Button;
    :cond_2
    const v13, 0x7f0200c3

    invoke-virtual {v10, v13}, Landroid/widget/Button;->setBackgroundResource(I)V

    goto :goto_3

    .line 80
    .restart local v8    # "musicidid":Ljava/lang/String;
    :catch_2
    move-exception v4

    .line 82
    .restart local v4    # "e":Ljava/io/IOException;
    invoke-virtual {v4}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_4

    .line 95
    .end local v4    # "e":Ljava/io/IOException;
    .restart local v0    # "button1":Landroid/widget/Button;
    .restart local v1    # "button2":Landroid/widget/Button;
    :cond_3
    const-string v13, "2"

    invoke-virtual {v8, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_0

    .line 97
    const v13, 0x7f020065

    invoke-virtual {v0, v13}, Landroid/widget/Button;->setBackgroundResource(I)V

    .line 98
    const v13, 0x7f020068

    invoke-virtual {v1, v13}, Landroid/widget/Button;->setBackgroundResource(I)V

    goto :goto_5

    .line 102
    :cond_4
    const v13, 0x7f020066

    invoke-virtual {v0, v13}, Landroid/widget/Button;->setBackgroundResource(I)V

    .line 103
    const v13, 0x7f020067

    invoke-virtual {v1, v13}, Landroid/widget/Button;->setBackgroundResource(I)V

    goto :goto_5

    .line 112
    .restart local v2    # "dial":Ljava/lang/String;
    :catch_3
    move-exception v4

    .line 114
    .restart local v4    # "e":Ljava/io/IOException;
    invoke-virtual {v4}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_6

    .line 120
    .end local v4    # "e":Ljava/io/IOException;
    :cond_5
    const/4 v13, 0x0

    invoke-virtual {v3, v13}, Landroid/widget/CheckBox;->setChecked(Z)V

    goto :goto_7
.end method

.method protected onDestroy()V
    .locals 4

    .prologue
    .line 138
    invoke-super {p0}, Lengine/game/ListActivity;->onDestroy()V

    .line 139
    const-string v2, "bannerViews"

    const/4 v3, 0x0

    invoke-virtual {p0, v2, v3}, Lengine/game/OpcjeActivty;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 140
    .local v1, "sharedPreferences":Landroid/content/SharedPreferences;
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 141
    .local v0, "editor":Landroid/content/SharedPreferences$Editor;
    const-string v2, "wasSeen"

    const/4 v3, 0x1

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 142
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 143
    return-void
.end method

.method protected onPause()V
    .locals 0

    .prologue
    .line 129
    invoke-super {p0}, Lengine/game/ListActivity;->onPause()V

    .line 130
    return-void
.end method

.method public somethingEvent(Lengine/net/GlobalRequest;)V
    .locals 3
    .param p1, "request"    # Lengine/net/GlobalRequest;

    .prologue
    .line 293
    const v1, 0x7f07002e

    invoke-virtual {p0, v1}, Lengine/game/OpcjeActivty;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 294
    .local v0, "info":Landroid/widget/TextView;
    invoke-virtual {p1}, Lengine/net/GlobalRequest;->getCode()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 296
    const-string v1, "setsetset"

    iget-object v2, p0, Lengine/game/OpcjeActivty;->nickString:Ljava/lang/String;

    invoke-virtual {p0, v1, v2}, Lengine/game/OpcjeActivty;->saveJSON(Ljava/lang/String;Ljava/lang/String;)Z

    .line 299
    const/4 v1, 0x2

    invoke-virtual {p0, v1}, Lengine/game/OpcjeActivty;->setResult(I)V

    .line 300
    invoke-virtual {p0}, Lengine/game/OpcjeActivty;->finish()V

    .line 301
    return-void
.end method
