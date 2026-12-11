.class Lengine/touchpanel/TouchPanelManager$3;
.super Lengine/touchpanel/ButtonEngine;
.source "TouchPanelManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lengine/touchpanel/TouchPanelManager;-><init>(Landroid/content/Context;Lengine/game/MainGamePanel;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lengine/touchpanel/TouchPanelManager;


# direct methods
.method constructor <init>(Lengine/touchpanel/TouchPanelManager;IIIILandroid/content/Context;)V
    .locals 6
    .param p2, "$anonymous0"    # I
    .param p3, "$anonymous1"    # I
    .param p4, "$anonymous2"    # I
    .param p5, "$anonymous3"    # I
    .param p6, "$anonymous4"    # Landroid/content/Context;

    .prologue
    .line 1
    iput-object p1, p0, Lengine/touchpanel/TouchPanelManager$3;->this$0:Lengine/touchpanel/TouchPanelManager;

    move-object v0, p0

    move v1, p2

    move v2, p3

    move v3, p4

    move v4, p5

    move-object v5, p6

    .line 75
    invoke-direct/range {v0 .. v5}, Lengine/touchpanel/ButtonEngine;-><init>(IIIILandroid/content/Context;)V

    return-void
.end method


# virtual methods
.method protected reactionUp()V
    .locals 2

    .prologue
    .line 79
    iget-object v0, p0, Lengine/touchpanel/TouchPanelManager$3;->this$0:Lengine/touchpanel/TouchPanelManager;

    invoke-static {v0}, Lengine/touchpanel/TouchPanelManager;->access$0(Lengine/touchpanel/TouchPanelManager;)Lengine/game/MainGamePanel;

    move-result-object v0

    invoke-virtual {v0}, Lengine/game/MainGamePanel;->getGameManager()Lengine/game/logic/GameManager;

    move-result-object v0

    const/4 v1, 0x1

    iput-boolean v1, v0, Lengine/game/logic/GameManager;->pause:Z

    .line 80
    iget-object v0, p0, Lengine/touchpanel/TouchPanelManager$3;->this$0:Lengine/touchpanel/TouchPanelManager;

    invoke-static {v0}, Lengine/touchpanel/TouchPanelManager;->access$0(Lengine/touchpanel/TouchPanelManager;)Lengine/game/MainGamePanel;

    move-result-object v0

    invoke-virtual {v0}, Lengine/game/MainGamePanel;->getGameManager()Lengine/game/logic/GameManager;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lengine/game/logic/GameManager;->pause(Lengine/map/AbstractMap;)V

    .line 82
    return-void
.end method
