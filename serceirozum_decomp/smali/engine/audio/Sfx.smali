.class public Lengine/audio/Sfx;
.super Ljava/lang/Object;
.source "Sfx.java"


# static fields
.field private static instance:Lengine/audio/Sfx;


# instance fields
.field private context:Landroid/content/Context;

.field private currentMusic:I

.field private dialogCompleted:Landroid/media/MediaPlayer$OnCompletionListener;

.field private dialog_player:Landroid/media/MediaPlayer;

.field private effectCompleted:Landroid/media/MediaPlayer$OnCompletionListener;

.field private effect_player:Landroid/media/MediaPlayer;

.field private jump_player:Landroid/media/MediaPlayer;

.field private music_player:Landroid/media/MediaPlayer;

.field private nurkowanie_player:Landroid/media/MediaPlayer;

.field private play:Z

.field private plywanie_player:Landroid/media/MediaPlayer;

.field private trampolina_player:Landroid/media/MediaPlayer;

.field private zbieranie_player:Landroid/media/MediaPlayer;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 20
    const/4 v0, 0x0

    sput-object v0, Lengine/audio/Sfx;->instance:Lengine/audio/Sfx;

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .locals 4
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    const/4 v3, 0x0

    const/4 v2, 0x0

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 13
    iput-object v2, p0, Lengine/audio/Sfx;->dialog_player:Landroid/media/MediaPlayer;

    iput-object v2, p0, Lengine/audio/Sfx;->jump_player:Landroid/media/MediaPlayer;

    iput-object v2, p0, Lengine/audio/Sfx;->trampolina_player:Landroid/media/MediaPlayer;

    .line 14
    iput-object v2, p0, Lengine/audio/Sfx;->music_player:Landroid/media/MediaPlayer;

    iput-object v2, p0, Lengine/audio/Sfx;->effect_player:Landroid/media/MediaPlayer;

    iput-object v2, p0, Lengine/audio/Sfx;->plywanie_player:Landroid/media/MediaPlayer;

    iput-object v2, p0, Lengine/audio/Sfx;->nurkowanie_player:Landroid/media/MediaPlayer;

    iput-object v2, p0, Lengine/audio/Sfx;->zbieranie_player:Landroid/media/MediaPlayer;

    .line 16
    iput-boolean v3, p0, Lengine/audio/Sfx;->play:Z

    .line 18
    const/4 v2, -0x1

    iput v2, p0, Lengine/audio/Sfx;->currentMusic:I

    .line 219
    new-instance v2, Lengine/audio/Sfx$1;

    invoke-direct {v2, p0}, Lengine/audio/Sfx$1;-><init>(Lengine/audio/Sfx;)V

    iput-object v2, p0, Lengine/audio/Sfx;->dialogCompleted:Landroid/media/MediaPlayer$OnCompletionListener;

    .line 227
    new-instance v2, Lengine/audio/Sfx$2;

    invoke-direct {v2, p0}, Lengine/audio/Sfx$2;-><init>(Lengine/audio/Sfx;)V

    iput-object v2, p0, Lengine/audio/Sfx;->effectCompleted:Landroid/media/MediaPlayer$OnCompletionListener;

    .line 29
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    iput-object v2, p0, Lengine/audio/Sfx;->context:Landroid/content/Context;

    .line 31
    iget-object v2, p0, Lengine/audio/Sfx;->jump_player:Landroid/media/MediaPlayer;

    if-nez v2, :cond_0

    .line 33
    const v2, 0x7f040026

    invoke-static {p1, v2}, Landroid/media/MediaPlayer;->create(Landroid/content/Context;I)Landroid/media/MediaPlayer;

    move-result-object v2

    iput-object v2, p0, Lengine/audio/Sfx;->jump_player:Landroid/media/MediaPlayer;

    .line 34
    iget-object v2, p0, Lengine/audio/Sfx;->jump_player:Landroid/media/MediaPlayer;

    if-eqz v2, :cond_0

    .line 35
    iget-object v2, p0, Lengine/audio/Sfx;->jump_player:Landroid/media/MediaPlayer;

    invoke-virtual {v2, v3}, Landroid/media/MediaPlayer;->setLooping(Z)V

    .line 38
    :cond_0
    iget-object v2, p0, Lengine/audio/Sfx;->plywanie_player:Landroid/media/MediaPlayer;

    if-nez v2, :cond_1

    .line 40
    const v2, 0x7f040016

    invoke-static {p1, v2}, Landroid/media/MediaPlayer;->create(Landroid/content/Context;I)Landroid/media/MediaPlayer;

    move-result-object v2

    iput-object v2, p0, Lengine/audio/Sfx;->plywanie_player:Landroid/media/MediaPlayer;

    .line 43
    :cond_1
    iget-object v2, p0, Lengine/audio/Sfx;->nurkowanie_player:Landroid/media/MediaPlayer;

    if-nez v2, :cond_2

    .line 45
    const v2, 0x7f040007

    invoke-static {p1, v2}, Landroid/media/MediaPlayer;->create(Landroid/content/Context;I)Landroid/media/MediaPlayer;

    move-result-object v2

    iput-object v2, p0, Lengine/audio/Sfx;->nurkowanie_player:Landroid/media/MediaPlayer;

    .line 48
    :cond_2
    iget-object v2, p0, Lengine/audio/Sfx;->trampolina_player:Landroid/media/MediaPlayer;

    if-nez v2, :cond_3

    .line 50
    const v2, 0x7f040045

    invoke-static {p1, v2}, Landroid/media/MediaPlayer;->create(Landroid/content/Context;I)Landroid/media/MediaPlayer;

    move-result-object v2

    iput-object v2, p0, Lengine/audio/Sfx;->trampolina_player:Landroid/media/MediaPlayer;

    .line 51
    iget-object v2, p0, Lengine/audio/Sfx;->trampolina_player:Landroid/media/MediaPlayer;

    if-eqz v2, :cond_3

    .line 52
    iget-object v2, p0, Lengine/audio/Sfx;->trampolina_player:Landroid/media/MediaPlayer;

    invoke-virtual {v2, v3}, Landroid/media/MediaPlayer;->setLooping(Z)V

    .line 55
    :cond_3
    iget-object v2, p0, Lengine/audio/Sfx;->zbieranie_player:Landroid/media/MediaPlayer;

    if-nez v2, :cond_4

    .line 57
    const v2, 0x7f040053

    invoke-static {p1, v2}, Landroid/media/MediaPlayer;->create(Landroid/content/Context;I)Landroid/media/MediaPlayer;

    move-result-object v2

    iput-object v2, p0, Lengine/audio/Sfx;->zbieranie_player:Landroid/media/MediaPlayer;

    .line 58
    iget-object v2, p0, Lengine/audio/Sfx;->zbieranie_player:Landroid/media/MediaPlayer;

    if-eqz v2, :cond_4

    .line 59
    iget-object v2, p0, Lengine/audio/Sfx;->zbieranie_player:Landroid/media/MediaPlayer;

    invoke-virtual {v2, v3}, Landroid/media/MediaPlayer;->setLooping(Z)V

    .line 62
    :cond_4
    const/4 v1, 0x0

    .line 64
    .local v1, "sfx":Ljava/lang/String;
    :try_start_0
    const-string v2, "sfxon"

    invoke-static {v2, p1}, Lengine/tools/DataStatic;->loadJSON(Ljava/lang/String;Landroid/content/Context;)Ljava/lang/String;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v1

    .line 71
    :goto_0
    if-eqz v1, :cond_5

    .line 72
    const-string v2, "yes"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_6

    .line 73
    const/4 v2, 0x1

    iput-boolean v2, p0, Lengine/audio/Sfx;->play:Z

    .line 79
    :cond_5
    :goto_1
    return-void

    .line 66
    :catch_0
    move-exception v0

    .line 68
    .local v0, "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_0

    .line 75
    .end local v0    # "e":Ljava/io/IOException;
    :cond_6
    iput-boolean v3, p0, Lengine/audio/Sfx;->play:Z

    goto :goto_1
.end method

.method static synthetic access$0(Lengine/audio/Sfx;Landroid/media/MediaPlayer;)V
    .locals 0

    .prologue
    .line 13
    iput-object p1, p0, Lengine/audio/Sfx;->dialog_player:Landroid/media/MediaPlayer;

    return-void
.end method

.method static synthetic access$1(Lengine/audio/Sfx;Landroid/media/MediaPlayer;)V
    .locals 0

    .prologue
    .line 14
    iput-object p1, p0, Lengine/audio/Sfx;->effect_player:Landroid/media/MediaPlayer;

    return-void
.end method

.method public static getInstance(Landroid/content/Context;)Lengine/audio/Sfx;
    .locals 1
    .param p0, "context"    # Landroid/content/Context;

    .prologue
    .line 23
    sget-object v0, Lengine/audio/Sfx;->instance:Lengine/audio/Sfx;

    if-nez v0, :cond_0

    .line 24
    new-instance v0, Lengine/audio/Sfx;

    invoke-direct {v0, p0}, Lengine/audio/Sfx;-><init>(Landroid/content/Context;)V

    sput-object v0, Lengine/audio/Sfx;->instance:Lengine/audio/Sfx;

    .line 25
    :cond_0
    sget-object v0, Lengine/audio/Sfx;->instance:Lengine/audio/Sfx;

    return-object v0
.end method


# virtual methods
.method public initSfx()V
    .locals 4

    .prologue
    .line 82
    const/4 v1, 0x0

    .line 84
    .local v1, "sfx":Ljava/lang/String;
    :try_start_0
    const-string v2, "sfxon"

    iget-object v3, p0, Lengine/audio/Sfx;->context:Landroid/content/Context;

    invoke-static {v2, v3}, Lengine/tools/DataStatic;->loadJSON(Ljava/lang/String;Landroid/content/Context;)Ljava/lang/String;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v1

    .line 91
    :goto_0
    const-string v2, "yes"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 92
    const/4 v2, 0x1

    iput-boolean v2, p0, Lengine/audio/Sfx;->play:Z

    .line 96
    :goto_1
    return-void

    .line 86
    :catch_0
    move-exception v0

    .line 88
    .local v0, "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_0

    .line 94
    .end local v0    # "e":Ljava/io/IOException;
    :cond_0
    const/4 v2, 0x0

    iput-boolean v2, p0, Lengine/audio/Sfx;->play:Z

    goto :goto_1
.end method

.method public pauseMusic()V
    .locals 1

    .prologue
    .line 175
    iget-object v0, p0, Lengine/audio/Sfx;->music_player:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lengine/audio/Sfx;->music_player:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 176
    iget-object v0, p0, Lengine/audio/Sfx;->music_player:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->pause()V

    .line 177
    :cond_0
    return-void
.end method

.method public playDialog(I)V
    .locals 3
    .param p1, "raw"    # I

    .prologue
    .line 141
    :try_start_0
    iget-object v1, p0, Lengine/audio/Sfx;->dialog_player:Landroid/media/MediaPlayer;

    if-nez v1, :cond_0

    iget-boolean v1, p0, Lengine/audio/Sfx;->play:Z

    if-eqz v1, :cond_0

    .line 142
    iget-object v1, p0, Lengine/audio/Sfx;->context:Landroid/content/Context;

    invoke-static {v1, p1}, Landroid/media/MediaPlayer;->create(Landroid/content/Context;I)Landroid/media/MediaPlayer;

    move-result-object v1

    iput-object v1, p0, Lengine/audio/Sfx;->dialog_player:Landroid/media/MediaPlayer;

    .line 143
    iget-object v1, p0, Lengine/audio/Sfx;->dialog_player:Landroid/media/MediaPlayer;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/media/MediaPlayer;->setLooping(Z)V

    .line 144
    iget-object v1, p0, Lengine/audio/Sfx;->dialog_player:Landroid/media/MediaPlayer;

    iget-object v2, p0, Lengine/audio/Sfx;->dialogCompleted:Landroid/media/MediaPlayer$OnCompletionListener;

    invoke-virtual {v1, v2}, Landroid/media/MediaPlayer;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V

    .line 145
    iget-object v1, p0, Lengine/audio/Sfx;->dialog_player:Landroid/media/MediaPlayer;

    invoke-virtual {v1}, Landroid/media/MediaPlayer;->start()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 150
    :cond_0
    :goto_0
    return-void

    .line 147
    :catch_0
    move-exception v0

    .line 148
    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_0
.end method

.method public playEffect(I)V
    .locals 3
    .param p1, "raw"    # I

    .prologue
    .line 206
    :try_start_0
    iget-object v1, p0, Lengine/audio/Sfx;->effect_player:Landroid/media/MediaPlayer;

    if-nez v1, :cond_0

    iget-boolean v1, p0, Lengine/audio/Sfx;->play:Z

    if-eqz v1, :cond_0

    .line 207
    iget-object v1, p0, Lengine/audio/Sfx;->context:Landroid/content/Context;

    invoke-static {v1, p1}, Landroid/media/MediaPlayer;->create(Landroid/content/Context;I)Landroid/media/MediaPlayer;

    move-result-object v1

    iput-object v1, p0, Lengine/audio/Sfx;->effect_player:Landroid/media/MediaPlayer;

    .line 208
    iget-object v1, p0, Lengine/audio/Sfx;->effect_player:Landroid/media/MediaPlayer;

    if-eqz v1, :cond_0

    .line 210
    iget-object v1, p0, Lengine/audio/Sfx;->effect_player:Landroid/media/MediaPlayer;

    invoke-virtual {v1}, Landroid/media/MediaPlayer;->start()V

    .line 211
    iget-object v1, p0, Lengine/audio/Sfx;->effect_player:Landroid/media/MediaPlayer;

    iget-object v2, p0, Lengine/audio/Sfx;->effectCompleted:Landroid/media/MediaPlayer$OnCompletionListener;

    invoke-virtual {v1, v2}, Landroid/media/MediaPlayer;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 217
    :cond_0
    :goto_0
    return-void

    .line 214
    :catch_0
    move-exception v0

    .line 215
    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_0
.end method

.method public playMusic(I)V
    .locals 4
    .param p1, "raw"    # I

    .prologue
    .line 155
    :try_start_0
    iget v1, p0, Lengine/audio/Sfx;->currentMusic:I

    if-eq p1, v1, :cond_1

    .line 157
    invoke-virtual {p0}, Lengine/audio/Sfx;->stopMusic()V

    .line 158
    iget-object v1, p0, Lengine/audio/Sfx;->context:Landroid/content/Context;

    invoke-static {v1, p1}, Landroid/media/MediaPlayer;->create(Landroid/content/Context;I)Landroid/media/MediaPlayer;

    move-result-object v1

    iput-object v1, p0, Lengine/audio/Sfx;->music_player:Landroid/media/MediaPlayer;

    .line 159
    iput p1, p0, Lengine/audio/Sfx;->currentMusic:I

    .line 160
    iget-object v1, p0, Lengine/audio/Sfx;->music_player:Landroid/media/MediaPlayer;

    if-eqz v1, :cond_0

    .line 162
    iget-object v1, p0, Lengine/audio/Sfx;->music_player:Landroid/media/MediaPlayer;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/media/MediaPlayer;->setLooping(Z)V

    .line 163
    iget-object v1, p0, Lengine/audio/Sfx;->music_player:Landroid/media/MediaPlayer;

    invoke-virtual {v1}, Landroid/media/MediaPlayer;->start()V

    .line 164
    iget-object v1, p0, Lengine/audio/Sfx;->music_player:Landroid/media/MediaPlayer;

    const/high16 v2, 0x3e800000    # 0.25f

    const/high16 v3, 0x3e800000    # 0.25f

    invoke-virtual {v1, v2, v3}, Landroid/media/MediaPlayer;->setVolume(FF)V

    .line 172
    :cond_0
    :goto_0
    return-void

    .line 166
    :cond_1
    iget-object v1, p0, Lengine/audio/Sfx;->music_player:Landroid/media/MediaPlayer;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lengine/audio/Sfx;->music_player:Landroid/media/MediaPlayer;

    invoke-virtual {v1}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v1

    if-nez v1, :cond_0

    .line 167
    iget-object v1, p0, Lengine/audio/Sfx;->music_player:Landroid/media/MediaPlayer;

    invoke-virtual {v1}, Landroid/media/MediaPlayer;->start()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 169
    :catch_0
    move-exception v0

    .line 170
    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_0
.end method

.method public playNurkowanie()V
    .locals 1

    .prologue
    .line 100
    iget-object v0, p0, Lengine/audio/Sfx;->nurkowanie_player:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lengine/audio/Sfx;->nurkowanie_player:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v0

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lengine/audio/Sfx;->play:Z

    if-eqz v0, :cond_0

    .line 101
    iget-object v0, p0, Lengine/audio/Sfx;->nurkowanie_player:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->start()V

    .line 106
    :cond_0
    return-void
.end method

.method public playPlywanie()V
    .locals 1

    .prologue
    .line 121
    iget-object v0, p0, Lengine/audio/Sfx;->plywanie_player:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lengine/audio/Sfx;->plywanie_player:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v0

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lengine/audio/Sfx;->play:Z

    if-eqz v0, :cond_0

    .line 122
    iget-object v0, p0, Lengine/audio/Sfx;->plywanie_player:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->start()V

    .line 127
    :cond_0
    return-void
.end method

.method public playSkok(I)V
    .locals 1
    .param p1, "raw"    # I

    .prologue
    .line 131
    iget-object v0, p0, Lengine/audio/Sfx;->jump_player:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lengine/audio/Sfx;->jump_player:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v0

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lengine/audio/Sfx;->play:Z

    if-eqz v0, :cond_0

    .line 132
    iget-object v0, p0, Lengine/audio/Sfx;->jump_player:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->start()V

    .line 137
    :cond_0
    return-void
.end method

.method public playTrampolina(I)V
    .locals 2
    .param p1, "raw"    # I

    .prologue
    .line 196
    :try_start_0
    iget-object v1, p0, Lengine/audio/Sfx;->trampolina_player:Landroid/media/MediaPlayer;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lengine/audio/Sfx;->trampolina_player:Landroid/media/MediaPlayer;

    invoke-virtual {v1}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v1

    if-nez v1, :cond_0

    iget-boolean v1, p0, Lengine/audio/Sfx;->play:Z

    if-eqz v1, :cond_0

    .line 197
    iget-object v1, p0, Lengine/audio/Sfx;->trampolina_player:Landroid/media/MediaPlayer;

    invoke-virtual {v1}, Landroid/media/MediaPlayer;->start()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 202
    :cond_0
    :goto_0
    return-void

    .line 199
    :catch_0
    move-exception v0

    .line 200
    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_0
.end method

.method public playZbieranie()V
    .locals 1

    .prologue
    .line 110
    iget-object v0, p0, Lengine/audio/Sfx;->zbieranie_player:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lengine/audio/Sfx;->zbieranie_player:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v0

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lengine/audio/Sfx;->play:Z

    if-eqz v0, :cond_0

    .line 111
    iget-object v0, p0, Lengine/audio/Sfx;->zbieranie_player:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->start()V

    .line 117
    :cond_0
    return-void
.end method

.method public stopMusic()V
    .locals 2

    .prologue
    .line 181
    :try_start_0
    iget-object v1, p0, Lengine/audio/Sfx;->music_player:Landroid/media/MediaPlayer;

    if-eqz v1, :cond_0

    .line 183
    iget-object v1, p0, Lengine/audio/Sfx;->music_player:Landroid/media/MediaPlayer;

    invoke-virtual {v1}, Landroid/media/MediaPlayer;->reset()V

    .line 184
    iget-object v1, p0, Lengine/audio/Sfx;->music_player:Landroid/media/MediaPlayer;

    invoke-virtual {v1}, Landroid/media/MediaPlayer;->release()V

    .line 185
    const/4 v1, 0x0

    iput-object v1, p0, Lengine/audio/Sfx;->music_player:Landroid/media/MediaPlayer;

    .line 186
    const/4 v1, -0x1

    iput v1, p0, Lengine/audio/Sfx;->currentMusic:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 192
    :cond_0
    :goto_0
    return-void

    .line 189
    :catch_0
    move-exception v0

    .line 190
    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_0
.end method
