.class Lengine/game/ZapiszWynikActivty$1;
.super Lengine/tools/DialogApp;
.source "ZapiszWynikActivty.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lengine/game/ZapiszWynikActivty;->errorEvent(Lengine/net/GlobalRequest;Ljava/lang/String;Lengine/tools/MyViewId;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lengine/game/ZapiszWynikActivty;


# direct methods
.method constructor <init>(Lengine/game/ZapiszWynikActivty;Landroid/content/Context;)V
    .locals 0
    .param p2, "$anonymous0"    # Landroid/content/Context;

    .prologue
    .line 1
    iput-object p1, p0, Lengine/game/ZapiszWynikActivty$1;->this$0:Lengine/game/ZapiszWynikActivty;

    .line 145
    invoke-direct {p0, p2}, Lengine/tools/DialogApp;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public endDialog(Ljava/lang/Integer;)V
    .locals 1
    .param p1, "action"    # Ljava/lang/Integer;

    .prologue
    .line 149
    iget-object v0, p0, Lengine/game/ZapiszWynikActivty$1;->this$0:Lengine/game/ZapiszWynikActivty;

    invoke-virtual {v0}, Lengine/game/ZapiszWynikActivty;->finish()V

    .line 151
    return-void
.end method

.method public exitDialog(Ljava/lang/Integer;)V
    .locals 1
    .param p1, "action"    # Ljava/lang/Integer;

    .prologue
    .line 156
    iget-object v0, p0, Lengine/game/ZapiszWynikActivty$1;->this$0:Lengine/game/ZapiszWynikActivty;

    invoke-virtual {v0}, Lengine/game/ZapiszWynikActivty;->finish()V

    .line 157
    return-void
.end method
