.class Lengine/game/KupActivty$1;
.super Lengine/tools/DialogApp;
.source "KupActivty.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lengine/game/KupActivty;->somethingEvent(Lengine/net/GlobalRequest;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lengine/game/KupActivty;


# direct methods
.method constructor <init>(Lengine/game/KupActivty;Landroid/content/Context;)V
    .locals 0
    .param p2, "$anonymous0"    # Landroid/content/Context;

    .prologue
    .line 1
    iput-object p1, p0, Lengine/game/KupActivty$1;->this$0:Lengine/game/KupActivty;

    .line 130
    invoke-direct {p0, p2}, Lengine/tools/DialogApp;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public endDialog(Ljava/lang/Integer;)V
    .locals 2
    .param p1, "action"    # Ljava/lang/Integer;

    .prologue
    .line 133
    iget-object v0, p0, Lengine/game/KupActivty$1;->this$0:Lengine/game/KupActivty;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lengine/game/KupActivty;->setResult(I)V

    .line 134
    iget-object v0, p0, Lengine/game/KupActivty$1;->this$0:Lengine/game/KupActivty;

    invoke-virtual {v0}, Lengine/game/KupActivty;->finish()V

    .line 136
    return-void
.end method

.method public exitDialog(Ljava/lang/Integer;)V
    .locals 2
    .param p1, "action"    # Ljava/lang/Integer;

    .prologue
    .line 140
    iget-object v0, p0, Lengine/game/KupActivty$1;->this$0:Lengine/game/KupActivty;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lengine/game/KupActivty;->setResult(I)V

    .line 141
    iget-object v0, p0, Lengine/game/KupActivty$1;->this$0:Lengine/game/KupActivty;

    invoke-virtual {v0}, Lengine/game/KupActivty;->finish()V

    .line 142
    return-void
.end method
