.class Lengine/game/MainGamePanel$1;
.super Ljava/lang/Object;
.source "MainGamePanel.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lengine/game/MainGamePanel;->loadMap()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lengine/game/MainGamePanel;


# direct methods
.method constructor <init>(Lengine/game/MainGamePanel;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lengine/game/MainGamePanel$1;->this$0:Lengine/game/MainGamePanel;

    .line 123
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .prologue
    .line 126
    iget-object v0, p0, Lengine/game/MainGamePanel$1;->this$0:Lengine/game/MainGamePanel;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lengine/game/MainGamePanel;->access$0(Lengine/game/MainGamePanel;Z)V

    .line 127
    iget-object v0, p0, Lengine/game/MainGamePanel$1;->this$0:Lengine/game/MainGamePanel;

    invoke-static {v0}, Lengine/game/MainGamePanel;->access$1(Lengine/game/MainGamePanel;)Lengine/game/logic/GameManager;

    move-result-object v0

    iget-object v1, p0, Lengine/game/MainGamePanel$1;->this$0:Lengine/game/MainGamePanel;

    iget-object v1, v1, Lengine/game/MainGamePanel;->mainGamePanel:Lengine/game/MainGamePanel;

    iget-object v2, p0, Lengine/game/MainGamePanel$1;->this$0:Lengine/game/MainGamePanel;

    iget-object v2, v2, Lengine/game/MainGamePanel;->levelGlobal:Ljava/lang/Integer;

    invoke-virtual {v0, v1, v2}, Lengine/game/logic/GameManager;->init(Lengine/game/MainGamePanel;Ljava/lang/Integer;)V

    .line 128
    iget-object v0, p0, Lengine/game/MainGamePanel$1;->this$0:Lengine/game/MainGamePanel;

    invoke-static {v0}, Lengine/game/MainGamePanel;->access$1(Lengine/game/MainGamePanel;)Lengine/game/logic/GameManager;

    move-result-object v0

    invoke-virtual {v0}, Lengine/game/logic/GameManager;->startNew()V

    .line 129
    iget-object v0, p0, Lengine/game/MainGamePanel$1;->this$0:Lengine/game/MainGamePanel;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lengine/game/MainGamePanel;->access$0(Lengine/game/MainGamePanel;Z)V

    .line 130
    return-void
.end method
