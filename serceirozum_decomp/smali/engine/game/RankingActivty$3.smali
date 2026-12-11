.class Lengine/game/RankingActivty$3;
.super Lengine/tools/DialogApp;
.source "RankingActivty.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lengine/game/RankingActivty;->errorEvent(Lengine/net/GlobalRequest;Ljava/lang/String;Lengine/tools/MyViewId;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lengine/game/RankingActivty;


# direct methods
.method constructor <init>(Lengine/game/RankingActivty;Landroid/content/Context;)V
    .locals 0
    .param p2, "$anonymous0"    # Landroid/content/Context;

    .prologue
    .line 1
    iput-object p1, p0, Lengine/game/RankingActivty$3;->this$0:Lengine/game/RankingActivty;

    .line 252
    invoke-direct {p0, p2}, Lengine/tools/DialogApp;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public endDialog(Ljava/lang/Integer;)V
    .locals 1
    .param p1, "action"    # Ljava/lang/Integer;

    .prologue
    .line 256
    iget-object v0, p0, Lengine/game/RankingActivty$3;->this$0:Lengine/game/RankingActivty;

    invoke-virtual {v0}, Lengine/game/RankingActivty;->finish()V

    .line 258
    return-void
.end method

.method public exitDialog(Ljava/lang/Integer;)V
    .locals 1
    .param p1, "action"    # Ljava/lang/Integer;

    .prologue
    .line 263
    iget-object v0, p0, Lengine/game/RankingActivty$3;->this$0:Lengine/game/RankingActivty;

    invoke-virtual {v0}, Lengine/game/RankingActivty;->finish()V

    .line 264
    return-void
.end method
