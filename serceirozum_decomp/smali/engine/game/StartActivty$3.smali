.class Lengine/game/StartActivty$3;
.super Ljava/lang/Object;
.source "StartActivty.java"

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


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

.field private final synthetic val$handler:Landroid/os/Handler;

.field private final synthetic val$runnable:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Lengine/game/StartActivty;Landroid/os/Handler;Ljava/lang/Runnable;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lengine/game/StartActivty$3;->this$0:Lengine/game/StartActivty;

    iput-object p2, p0, Lengine/game/StartActivty$3;->val$handler:Landroid/os/Handler;

    iput-object p3, p0, Lengine/game/StartActivty$3;->val$runnable:Ljava/lang/Runnable;

    .line 233
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDismiss(Landroid/content/DialogInterface;)V
    .locals 2
    .param p1, "dialog"    # Landroid/content/DialogInterface;

    .prologue
    .line 237
    iget-object v0, p0, Lengine/game/StartActivty$3;->val$handler:Landroid/os/Handler;

    iget-object v1, p0, Lengine/game/StartActivty$3;->val$runnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 239
    return-void
.end method
