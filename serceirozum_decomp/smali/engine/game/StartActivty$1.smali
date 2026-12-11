.class Lengine/game/StartActivty$1;
.super Ljava/lang/Object;
.source "StartActivty.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lengine/game/StartActivty;->onCreate(Landroid/os/Bundle;)V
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
    iput-object p1, p0, Lengine/game/StartActivty$1;->this$0:Lengine/game/StartActivty;

    .line 92
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1
    .param p1, "v"    # Landroid/view/View;

    .prologue
    .line 98
    iget-object v0, p0, Lengine/game/StartActivty$1;->this$0:Lengine/game/StartActivty;

    invoke-static {v0}, Lengine/game/StartActivty;->access$0(Lengine/game/StartActivty;)Lcom/smartadserver/android/library/SASInterstitialView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/smartadserver/android/library/SASInterstitialView;->close()V

    .line 99
    return-void
.end method
