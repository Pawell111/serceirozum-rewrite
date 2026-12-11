.class public abstract Lengine/sprite/enemy/EnemySprite;
.super Lengine/sprite/bonus/EventColisionSprite;
.source "EnemySprite.java"


# direct methods
.method public constructor <init>(Landroid/content/Context;IFFII)V
    .locals 0
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "theid"    # I
    .param p3, "posx"    # F
    .param p4, "posy"    # F
    .param p5, "idInVector"    # I
    .param p6, "idStatic"    # I

    .prologue
    .line 10
    invoke-direct/range {p0 .. p6}, Lengine/sprite/bonus/EventColisionSprite;-><init>(Landroid/content/Context;IFFII)V

    .line 12
    return-void
.end method


# virtual methods
.method protected initMe()V
    .locals 0

    .prologue
    .line 18
    return-void
.end method

.method public press()V
    .locals 0

    .prologue
    .line 26
    return-void
.end method

.method protected updateMe(II)V
    .locals 0
    .param p1, "elapsedTime"    # I
    .param p2, "id"    # I

    .prologue
    .line 24
    return-void
.end method
