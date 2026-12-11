.class Lengine/touchpanel/TouchPanelManager$2;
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
    iput-object p1, p0, Lengine/touchpanel/TouchPanelManager$2;->this$0:Lengine/touchpanel/TouchPanelManager;

    move-object v0, p0

    move v1, p2

    move v2, p3

    move v3, p4

    move v4, p5

    move-object v5, p6

    .line 56
    invoke-direct/range {v0 .. v5}, Lengine/touchpanel/ButtonPlayer;-><init>(IIIILandroid/content/Context;)V

    return-void
.end method


# virtual methods
.method protected reactionUp()V
    .locals 2

    .prologue
    .line 59
    const/4 v0, 0x2

    sput v0, Lengine/map/TiledMap;->actualIdPlayer:I

    .line 60
    sget v0, Lengine/map/TiledMap;->actualIdPlayer:I

    invoke-static {v0}, Lengine/map/TiledMap;->centerScreenToPlayer(I)V

    .line 63
    iget-object v0, p0, Lengine/touchpanel/TouchPanelManager$2;->this$0:Lengine/touchpanel/TouchPanelManager;

    iget-object v0, v0, Lengine/touchpanel/TouchPanelManager;->serce:Lengine/touchpanel/ButtonPlayer;

    const/4 v1, 0x0

    iput-boolean v1, v0, Lengine/touchpanel/ButtonPlayer;->push:Z

    .line 64
    const/4 v0, 0x1

    iput-boolean v0, p0, Lengine/touchpanel/TouchPanelManager$2;->push:Z

    .line 65
    return-void
.end method
