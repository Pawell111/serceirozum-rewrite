.class Lengine/game/ZacznijActivty$1;
.super Ljava/lang/Object;
.source "ZacznijActivty.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lengine/game/ZacznijActivty;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lengine/game/ZacznijActivty;


# direct methods
.method constructor <init>(Lengine/game/ZacznijActivty;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lengine/game/ZacznijActivty$1;->this$0:Lengine/game/ZacznijActivty;

    .line 80
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1
    .param p1, "v"    # Landroid/view/View;

    .prologue
    .line 86
    iget-object v0, p0, Lengine/game/ZacznijActivty$1;->this$0:Lengine/game/ZacznijActivty;

    invoke-static {v0}, Lengine/game/ZacznijActivty;->access$0(Lengine/game/ZacznijActivty;)Lcom/smartadserver/android/library/ui/SASAdView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/smartadserver/android/library/ui/SASAdView;->close()V

    .line 87
    return-void
.end method
