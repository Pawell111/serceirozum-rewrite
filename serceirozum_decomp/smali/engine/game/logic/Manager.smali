.class public abstract Lengine/game/logic/Manager;
.super Ljava/lang/Object;
.source "Manager.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract draw(Landroid/graphics/Canvas;)V
.end method

.method public abstract handleActionDown(II)V
.end method

.method public abstract handleActionMove(II)V
.end method

.method public abstract handleActionUp(II)V
.end method

.method public abstract init(Lengine/game/MainGamePanel;Ljava/lang/Integer;)V
.end method

.method public abstract screenSize(II)V
.end method

.method public abstract startNew()V
.end method

.method public abstract update(I)V
.end method
