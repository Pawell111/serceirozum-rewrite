.class Lengine/game/logic/GameManager$1;
.super Lengine/tools/DialogApp;
.source "GameManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lengine/game/logic/GameManager;->initDialog()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lengine/game/logic/GameManager;


# direct methods
.method constructor <init>(Lengine/game/logic/GameManager;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lengine/game/logic/GameManager$1;->this$0:Lengine/game/logic/GameManager;

    .line 118
    invoke-direct {p0}, Lengine/tools/DialogApp;-><init>()V

    return-void
.end method


# virtual methods
.method public endDialog(Ljava/lang/Integer;)V
    .locals 2
    .param p1, "action"    # Ljava/lang/Integer;

    .prologue
    .line 121
    iget-object v0, p0, Lengine/game/logic/GameManager$1;->this$0:Lengine/game/logic/GameManager;

    const/4 v1, 0x0

    iput-boolean v1, v0, Lengine/game/logic/GameManager;->pauseDialog:Z

    .line 122
    iget-object v0, p0, Lengine/game/logic/GameManager$1;->this$0:Lengine/game/logic/GameManager;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lengine/game/logic/GameManager;->startDialogListener:Z

    .line 123
    return-void
.end method

.method public exitDialog(Ljava/lang/Integer;)V
    .locals 2
    .param p1, "action"    # Ljava/lang/Integer;

    .prologue
    .line 127
    iget-object v0, p0, Lengine/game/logic/GameManager$1;->this$0:Lengine/game/logic/GameManager;

    const/4 v1, 0x0

    iput-boolean v1, v0, Lengine/game/logic/GameManager;->pauseDialog:Z

    .line 128
    iget-object v0, p0, Lengine/game/logic/GameManager$1;->this$0:Lengine/game/logic/GameManager;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lengine/game/logic/GameManager;->startDialogListener:Z

    .line 129
    return-void
.end method
