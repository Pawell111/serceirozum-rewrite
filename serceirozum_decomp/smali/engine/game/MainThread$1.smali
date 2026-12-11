.class Lengine/game/MainThread$1;
.super Landroid/os/Handler;
.source "MainThread.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lengine/game/MainThread;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lengine/game/MainThread;


# direct methods
.method constructor <init>(Lengine/game/MainThread;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lengine/game/MainThread$1;->this$0:Lengine/game/MainThread;

    .line 66
    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 1
    .param p1, "msg"    # Landroid/os/Message;

    .prologue
    .line 71
    invoke-super {p0, p1}, Landroid/os/Handler;->handleMessage(Landroid/os/Message;)V

    .line 75
    iget-object v0, p0, Lengine/game/MainThread$1;->this$0:Lengine/game/MainThread;

    invoke-static {v0}, Lengine/game/MainThread;->access$0(Lengine/game/MainThread;)Lengine/game/MainGamePanel;

    move-result-object v0

    invoke-virtual {v0}, Lengine/game/MainGamePanel;->getGameManager()Lengine/game/logic/GameManager;

    move-result-object v0

    invoke-virtual {v0}, Lengine/game/logic/GameManager;->showToast()V

    .line 76
    return-void
.end method
