.class public abstract Lengine/sprite/bonus/EventColisionSprite;
.super Lengine/sprite/SpriteColision;
.source "EventColisionSprite.java"


# instance fields
.field protected event:Lengine/sprite/bonus/Event;


# direct methods
.method public constructor <init>(Landroid/content/Context;IFFII)V
    .locals 0
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "theid"    # I
    .param p3, "posx"    # F
    .param p4, "posy"    # F
    .param p5, "idVector"    # I
    .param p6, "idSatic"    # I

    .prologue
    .line 10
    invoke-direct/range {p0 .. p6}, Lengine/sprite/SpriteColision;-><init>(Landroid/content/Context;IFFII)V

    .line 12
    return-void
.end method


# virtual methods
.method public getEvent()Lengine/sprite/bonus/Event;
    .locals 1

    .prologue
    .line 21
    iget-object v0, p0, Lengine/sprite/bonus/EventColisionSprite;->event:Lengine/sprite/bonus/Event;

    return-object v0
.end method

.method public press()V
    .locals 0

    .prologue
    .line 14
    return-void
.end method

.method public setEvent(Lengine/sprite/bonus/Event;)V
    .locals 0
    .param p1, "event"    # Lengine/sprite/bonus/Event;

    .prologue
    .line 17
    iput-object p1, p0, Lengine/sprite/bonus/EventColisionSprite;->event:Lengine/sprite/bonus/Event;

    .line 18
    return-void
.end method
