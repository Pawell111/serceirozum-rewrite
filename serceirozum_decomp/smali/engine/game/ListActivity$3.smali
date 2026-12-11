.class Lengine/game/ListActivity$3;
.super Ljava/lang/Object;
.source "ListActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnCancelListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lengine/game/ListActivity;->creatRootList(ILjava/lang/String;Lengine/tools/MyHeader;Ljava/lang/String;Ljava/util/ArrayList;Ljava/lang/String;Lengine/tools/MyViewId;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lengine/game/ListActivity;

.field private final synthetic val$t:Landroid/os/AsyncTask;


# direct methods
.method constructor <init>(Lengine/game/ListActivity;Landroid/os/AsyncTask;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lengine/game/ListActivity$3;->this$0:Lengine/game/ListActivity;

    iput-object p2, p0, Lengine/game/ListActivity$3;->val$t:Landroid/os/AsyncTask;

    .line 244
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCancel(Landroid/content/DialogInterface;)V
    .locals 2
    .param p1, "dialog"    # Landroid/content/DialogInterface;

    .prologue
    .line 249
    iget-object v0, p0, Lengine/game/ListActivity$3;->val$t:Landroid/os/AsyncTask;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/os/AsyncTask;->cancel(Z)Z

    .line 250
    iget-object v0, p0, Lengine/game/ListActivity$3;->this$0:Lengine/game/ListActivity;

    invoke-virtual {v0}, Lengine/game/ListActivity;->cancelThread()V

    .line 251
    return-void
.end method
