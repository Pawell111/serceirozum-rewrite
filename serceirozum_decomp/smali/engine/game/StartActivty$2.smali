.class Lengine/game/StartActivty$2;
.super Ljava/lang/Object;
.source "StartActivty.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lengine/game/StartActivty;->showSiR3Baner()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lengine/game/StartActivty;


# direct methods
.method constructor <init>(Lengine/game/StartActivty;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lengine/game/StartActivty$2;->this$0:Lengine/game/StartActivty;

    .line 224
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .prologue
    .line 228
    iget-object v0, p0, Lengine/game/StartActivty$2;->this$0:Lengine/game/StartActivty;

    invoke-static {v0}, Lengine/game/StartActivty;->access$1(Lengine/game/StartActivty;)Landroid/app/Dialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 229
    iget-object v0, p0, Lengine/game/StartActivty$2;->this$0:Lengine/game/StartActivty;

    invoke-static {v0}, Lengine/game/StartActivty;->access$1(Lengine/game/StartActivty;)Landroid/app/Dialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    .line 230
    :cond_0
    return-void
.end method
