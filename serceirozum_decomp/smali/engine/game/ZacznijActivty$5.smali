.class Lengine/game/ZacznijActivty$5;
.super Lengine/tools/DialogApp;
.source "ZacznijActivty.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lengine/game/ZacznijActivty;->errorEvent(Lengine/net/GlobalRequest;Ljava/lang/String;Lengine/tools/MyViewId;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lengine/game/ZacznijActivty;


# direct methods
.method constructor <init>(Lengine/game/ZacznijActivty;Landroid/content/Context;)V
    .locals 0
    .param p2, "$anonymous0"    # Landroid/content/Context;

    .prologue
    .line 1
    iput-object p1, p0, Lengine/game/ZacznijActivty$5;->this$0:Lengine/game/ZacznijActivty;

    .line 353
    invoke-direct {p0, p2}, Lengine/tools/DialogApp;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public endDialog(Ljava/lang/Integer;)V
    .locals 1
    .param p1, "action"    # Ljava/lang/Integer;

    .prologue
    .line 356
    iget-object v0, p0, Lengine/game/ZacznijActivty$5;->this$0:Lengine/game/ZacznijActivty;

    invoke-virtual {v0}, Lengine/game/ZacznijActivty;->ladujSD()V

    .line 357
    return-void
.end method

.method public exitDialog(Ljava/lang/Integer;)V
    .locals 1
    .param p1, "action"    # Ljava/lang/Integer;

    .prologue
    .line 361
    iget-object v0, p0, Lengine/game/ZacznijActivty$5;->this$0:Lengine/game/ZacznijActivty;

    invoke-virtual {v0}, Lengine/game/ZacznijActivty;->ladujSD()V

    .line 362
    return-void
.end method
