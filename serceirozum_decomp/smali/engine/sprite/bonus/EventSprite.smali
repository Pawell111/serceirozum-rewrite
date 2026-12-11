.class public Lengine/sprite/bonus/EventSprite;
.super Lengine/sprite/Sprite;
.source "EventSprite.java"


# instance fields
.field public button:Z

.field public change:Z

.field protected event:Lengine/sprite/bonus/Event;

.field public pressed:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;IFFII)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "theid"    # I
    .param p3, "posx"    # F
    .param p4, "posy"    # F
    .param p5, "idVector"    # I
    .param p6, "idSatic"    # I

    .prologue
    const/4 v0, 0x0

    .line 11
    invoke-direct/range {p0 .. p6}, Lengine/sprite/Sprite;-><init>(Landroid/content/Context;IFFII)V

    .line 8
    iput-boolean v0, p0, Lengine/sprite/bonus/EventSprite;->button:Z

    iput-boolean v0, p0, Lengine/sprite/bonus/EventSprite;->pressed:Z

    const/4 v0, 0x1

    iput-boolean v0, p0, Lengine/sprite/bonus/EventSprite;->change:Z

    .line 13
    return-void
.end method


# virtual methods
.method public getEvent()Lengine/sprite/bonus/Event;
    .locals 1

    .prologue
    .line 22
    iget-object v0, p0, Lengine/sprite/bonus/EventSprite;->event:Lengine/sprite/bonus/Event;

    return-object v0
.end method

.method protected initMe()V
    .locals 0

    .prologue
    .line 29
    return-void
.end method

.method public press()V
    .locals 0

    .prologue
    .line 15
    return-void
.end method

.method public setEvent(Lengine/sprite/bonus/Event;)V
    .locals 0
    .param p1, "event"    # Lengine/sprite/bonus/Event;

    .prologue
    .line 18
    iput-object p1, p0, Lengine/sprite/bonus/EventSprite;->event:Lengine/sprite/bonus/Event;

    .line 19
    return-void
.end method

.method protected updateMe(II)V
    .locals 0
    .param p1, "elapsedTime"    # I
    .param p2, "id"    # I

    .prologue
    .line 35
    return-void
.end method
