.class public Lengine/sprite/bonus/EventForEnd;
.super Lengine/sprite/bonus/Event;
.source "EventForEnd.java"


# direct methods
.method public constructor <init>(Lengine/game/logic/GameManager;)V
    .locals 0
    .param p1, "gameManager"    # Lengine/game/logic/GameManager;

    .prologue
    .line 8
    invoke-direct {p0}, Lengine/sprite/bonus/Event;-><init>()V

    .line 9
    iput-object p1, p0, Lengine/sprite/bonus/EventForEnd;->gameManager:Lengine/game/logic/GameManager;

    .line 10
    return-void
.end method


# virtual methods
.method public isPress(I)Z
    .locals 1
    .param p1, "idEvent"    # I

    .prologue
    .line 20
    const/4 v0, 0x1

    return v0
.end method

.method public start(Lengine/sprite/Sprite;)V
    .locals 2
    .param p1, "idEvent"    # Lengine/sprite/Sprite;

    .prologue
    .line 14
    iget-object v0, p0, Lengine/sprite/bonus/EventForEnd;->gameManager:Lengine/game/logic/GameManager;

    invoke-virtual {v0}, Lengine/game/logic/GameManager;->goToWin()V

    .line 15
    iget-object v0, p0, Lengine/sprite/bonus/EventForEnd;->gameManager:Lengine/game/logic/GameManager;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lengine/game/logic/GameManager;->pause:Z

    .line 16
    return-void
.end method
