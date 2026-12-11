.class Lengine/game/OpcjeActivty$1;
.super Lengine/tools/DialogApp;
.source "OpcjeActivty.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lengine/game/OpcjeActivty;->errorEvent(Lengine/net/GlobalRequest;Ljava/lang/String;Lengine/tools/MyViewId;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lengine/game/OpcjeActivty;


# direct methods
.method constructor <init>(Lengine/game/OpcjeActivty;Landroid/content/Context;)V
    .locals 0
    .param p2, "$anonymous0"    # Landroid/content/Context;

    .prologue
    .line 1
    iput-object p1, p0, Lengine/game/OpcjeActivty$1;->this$0:Lengine/game/OpcjeActivty;

    .line 311
    invoke-direct {p0, p2}, Lengine/tools/DialogApp;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public endDialog(Ljava/lang/Integer;)V
    .locals 2
    .param p1, "action"    # Ljava/lang/Integer;

    .prologue
    .line 314
    iget-object v0, p0, Lengine/game/OpcjeActivty$1;->this$0:Lengine/game/OpcjeActivty;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lengine/game/OpcjeActivty;->setResult(I)V

    .line 315
    iget-object v0, p0, Lengine/game/OpcjeActivty$1;->this$0:Lengine/game/OpcjeActivty;

    invoke-virtual {v0}, Lengine/game/OpcjeActivty;->finish()V

    .line 317
    return-void
.end method

.method public exitDialog(Ljava/lang/Integer;)V
    .locals 2
    .param p1, "action"    # Ljava/lang/Integer;

    .prologue
    .line 321
    iget-object v0, p0, Lengine/game/OpcjeActivty$1;->this$0:Lengine/game/OpcjeActivty;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lengine/game/OpcjeActivty;->setResult(I)V

    .line 322
    iget-object v0, p0, Lengine/game/OpcjeActivty$1;->this$0:Lengine/game/OpcjeActivty;

    invoke-virtual {v0}, Lengine/game/OpcjeActivty;->finish()V

    .line 323
    return-void
.end method
