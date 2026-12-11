.class Lengine/touchpanel/TouchPanelManager$1;
.super Lengine/touchpanel/ButtonPlayer;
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
    iput-object p1, p0, Lengine/touchpanel/TouchPanelManager$1;->this$0:Lengine/touchpanel/TouchPanelManager;

    move-object v0, p0

    move v1, p2

    move v2, p3

    move v3, p4

    move v4, p5

    move-object v5, p6

    .line 42
    invoke-direct/range {v0 .. v5}, Lengine/touchpanel/ButtonPlayer;-><init>(IIIILandroid/content/Context;)V

    return-void
.end method


# virtual methods
.method protected reactionUp()V
    .locals 3

    .prologue
    const/4 v2, 0x1

    .line 47
    sput v2, Lengine/map/TiledMap;->actualIdPlayer:I

    .line 48
    sget v0, Lengine/map/TiledMap;->actualIdPlayer:I

    invoke-static {v0}, Lengine/map/TiledMap;->centerScreenToPlayer(I)V

    .line 51
    iget-object v0, p0, Lengine/touchpanel/TouchPanelManager$1;->this$0:Lengine/touchpanel/TouchPanelManager;

    iget-object v0, v0, Lengine/touchpanel/TouchPanelManager;->rozum:Lengine/touchpanel/ButtonPlayer;

    const/4 v1, 0x0

    iput-boolean v1, v0, Lengine/touchpanel/ButtonPlayer;->push:Z

    .line 52
    iput-boolean v2, p0, Lengine/touchpanel/TouchPanelManager$1;->push:Z

    .line 53
    return-void
.end method
