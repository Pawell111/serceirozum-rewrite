.class public Lengine/sprite/bonus/EventForPlatform;
.super Lengine/sprite/bonus/Event;
.source "EventForPlatform.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 7
    invoke-direct {p0}, Lengine/sprite/bonus/Event;-><init>()V

    .line 9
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
    .locals 0
    .param p1, "idEvent"    # Lengine/sprite/Sprite;

    .prologue
    .line 15
    check-cast p1, Lengine/sprite/bonus/EventColisionSprite;

    .end local p1    # "idEvent":Lengine/sprite/Sprite;
    invoke-virtual {p1}, Lengine/sprite/bonus/EventColisionSprite;->press()V

    .line 16
    return-void
.end method
