.class public abstract Lengine/sprite/bonus/Event;
.super Ljava/lang/Object;
.source "Event.java"


# instance fields
.field gameManager:Lengine/game/logic/GameManager;


# direct methods
.method public constructor <init>()V
    .locals 1

    .prologue
    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 7
    const/4 v0, 0x0

    iput-object v0, p0, Lengine/sprite/bonus/Event;->gameManager:Lengine/game/logic/GameManager;

    .line 11
    return-void
.end method


# virtual methods
.method public abstract isPress(I)Z
.end method

.method public abstract start(Lengine/sprite/Sprite;)V
.end method
