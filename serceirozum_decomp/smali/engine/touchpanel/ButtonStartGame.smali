.class public Lengine/touchpanel/ButtonStartGame;
.super Lengine/touchpanel/ButtonEngine;
.source "ButtonStartGame.java"


# instance fields
.field id:Ljava/lang/Integer;


# direct methods
.method public constructor <init>(IIIIILandroid/content/Context;)V
    .locals 1
    .param p1, "backgroundRes"    # I
    .param p2, "pxX"    # I
    .param p3, "pxY"    # I
    .param p4, "pxW"    # I
    .param p5, "pxH"    # I
    .param p6, "context"    # Landroid/content/Context;

    .prologue
    .line 10
    invoke-direct/range {p0 .. p6}, Lengine/touchpanel/ButtonEngine;-><init>(IIIIILandroid/content/Context;)V

    .line 7
    const/4 v0, 0x0

    iput-object v0, p0, Lengine/touchpanel/ButtonStartGame;->id:Ljava/lang/Integer;

    .line 11
    return-void
.end method

.method public constructor <init>(IIIILandroid/content/Context;)V
    .locals 1
    .param p1, "backgroundRes"    # I
    .param p2, "backgroundPushResint"    # I
    .param p3, "pxX"    # I
    .param p4, "pxY"    # I
    .param p5, "context"    # Landroid/content/Context;

    .prologue
    .line 18
    invoke-direct/range {p0 .. p5}, Lengine/touchpanel/ButtonEngine;-><init>(IIIILandroid/content/Context;)V

    .line 7
    const/4 v0, 0x0

    iput-object v0, p0, Lengine/touchpanel/ButtonStartGame;->id:Ljava/lang/Integer;

    .line 19
    return-void
.end method

.method public constructor <init>(IIILandroid/content/Context;)V
    .locals 1
    .param p1, "backgroundRes"    # I
    .param p2, "pxX"    # I
    .param p3, "pxY"    # I
    .param p4, "context"    # Landroid/content/Context;

    .prologue
    .line 14
    invoke-direct {p0, p1, p2, p3, p4}, Lengine/touchpanel/ButtonEngine;-><init>(IIILandroid/content/Context;)V

    .line 7
    const/4 v0, 0x0

    iput-object v0, p0, Lengine/touchpanel/ButtonStartGame;->id:Ljava/lang/Integer;

    .line 15
    return-void
.end method


# virtual methods
.method protected reactionUp()V
    .locals 1

    .prologue
    .line 23
    iget-object v0, p0, Lengine/touchpanel/ButtonStartGame;->id:Ljava/lang/Integer;

    sput-object v0, Lengine/cache/StaticIDMap;->eventStartGame:Ljava/lang/Integer;

    .line 24
    return-void
.end method
