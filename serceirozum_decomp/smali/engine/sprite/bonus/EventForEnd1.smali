.class public Lengine/sprite/bonus/EventForEnd1;
.super Lengine/sprite/bonus/Event;
.source "EventForEnd1.java"


# direct methods
.method public constructor <init>(Lengine/game/logic/GameManager;)V
    .locals 0
    .param p1, "gameManager"    # Lengine/game/logic/GameManager;

    .prologue
    .line 11
    invoke-direct {p0}, Lengine/sprite/bonus/Event;-><init>()V

    .line 12
    iput-object p1, p0, Lengine/sprite/bonus/EventForEnd1;->gameManager:Lengine/game/logic/GameManager;

    .line 13
    return-void
.end method


# virtual methods
.method public isPress(I)Z
    .locals 3
    .param p1, "idEvent"    # I

    .prologue
    .line 23
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    sget-object v1, Lengine/sprite/player/Player;->staff:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lt v0, v1, :cond_0

    .line 28
    const/4 v1, 0x0

    :goto_1
    return v1

    .line 25
    :cond_0
    sget-object v1, Lengine/sprite/player/Player;->staff:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    sget-object v2, Lengine/cache/LoadMapBitmap;->idLaptopm:Ljava/lang/Integer;

    if-ne v1, v2, :cond_1

    const/4 v1, 0x1

    goto :goto_1

    .line 23
    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method public start(Lengine/sprite/Sprite;)V
    .locals 2
    .param p1, "idEvent"    # Lengine/sprite/Sprite;

    .prologue
    .line 17
    iget-object v0, p0, Lengine/sprite/bonus/EventForEnd1;->gameManager:Lengine/game/logic/GameManager;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lengine/game/logic/GameManager;->pause:Z

    .line 18
    iget-object v0, p0, Lengine/sprite/bonus/EventForEnd1;->gameManager:Lengine/game/logic/GameManager;

    invoke-virtual {v0}, Lengine/game/logic/GameManager;->goToWin()V

    .line 19
    return-void
.end method
