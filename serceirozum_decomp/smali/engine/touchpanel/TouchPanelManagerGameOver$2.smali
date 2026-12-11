.class Lengine/touchpanel/TouchPanelManagerGameOver$2;
.super Lengine/touchpanel/ButtonEngine;
.source "TouchPanelManagerGameOver.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lengine/touchpanel/TouchPanelManagerGameOver;-><init>(Landroid/content/Context;Lengine/game/MainGamePanel;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lengine/touchpanel/TouchPanelManagerGameOver;


# direct methods
.method constructor <init>(Lengine/touchpanel/TouchPanelManagerGameOver;IIIILandroid/content/Context;)V
    .locals 6
    .param p2, "$anonymous0"    # I
    .param p3, "$anonymous1"    # I
    .param p4, "$anonymous2"    # I
    .param p5, "$anonymous3"    # I
    .param p6, "$anonymous4"    # Landroid/content/Context;

    .prologue
    .line 1
    iput-object p1, p0, Lengine/touchpanel/TouchPanelManagerGameOver$2;->this$0:Lengine/touchpanel/TouchPanelManagerGameOver;

    move-object v0, p0

    move v1, p2

    move v2, p3

    move v3, p4

    move v4, p5

    move-object v5, p6

    .line 48
    invoke-direct/range {v0 .. v5}, Lengine/touchpanel/ButtonEngine;-><init>(IIIILandroid/content/Context;)V

    return-void
.end method


# virtual methods
.method protected reactionUp()V
    .locals 3

    .prologue
    .line 51
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lengine/touchpanel/TouchPanelManagerGameOver$2;->context:Landroid/content/Context;

    const-class v2, Lengine/game/RankingActivty;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 52
    .local v0, "dialog":Landroid/content/Intent;
    iget-object v1, p0, Lengine/touchpanel/TouchPanelManagerGameOver$2;->context:Landroid/content/Context;

    invoke-virtual {v1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 53
    return-void
.end method
