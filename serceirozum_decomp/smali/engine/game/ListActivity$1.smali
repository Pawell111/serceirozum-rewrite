.class Lengine/game/ListActivity$1;
.super Landroid/os/AsyncTask;
.source "ListActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lengine/game/ListActivity;->setGridViewListener(Landroid/widget/GridView;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask",
        "<",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lengine/game/ListActivity;

.field private final synthetic val$gridView:Landroid/widget/GridView;


# direct methods
.method constructor <init>(Lengine/game/ListActivity;Landroid/widget/GridView;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lengine/game/ListActivity$1;->this$0:Lengine/game/ListActivity;

    iput-object p2, p0, Lengine/game/ListActivity$1;->val$gridView:Landroid/widget/GridView;

    .line 97
    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    return-void
.end method


# virtual methods
.method protected bridge varargs synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .prologue
    .line 1
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lengine/game/ListActivity$1;->doInBackground([Ljava/lang/Void;)Ljava/lang/Void;

    move-result-object v0

    return-object v0
.end method

.method protected varargs doInBackground([Ljava/lang/Void;)Ljava/lang/Void;
    .locals 1
    .param p1, "params"    # [Ljava/lang/Void;

    .prologue
    .line 112
    :cond_0
    iget-object v0, p0, Lengine/game/ListActivity$1;->val$gridView:Landroid/widget/GridView;

    invoke-virtual {v0}, Landroid/widget/GridView;->getWidth()I

    move-result v0

    if-eqz v0, :cond_0

    .line 116
    const/4 v0, 0x0

    return-object v0
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .prologue
    .line 1
    check-cast p1, Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lengine/game/ListActivity$1;->onPostExecute(Ljava/lang/Void;)V

    return-void
.end method

.method protected onPostExecute(Ljava/lang/Void;)V
    .locals 1
    .param p1, "result"    # Ljava/lang/Void;

    .prologue
    .line 101
    iget-object v0, p0, Lengine/game/ListActivity$1;->val$gridView:Landroid/widget/GridView;

    invoke-static {v0}, Lengine/game/ListActivity;->setGridViewHeightBasedOnChildren(Landroid/widget/GridView;)V

    .line 102
    return-void
.end method

.method protected bridge varargs synthetic onProgressUpdate([Ljava/lang/Object;)V
    .locals 0

    .prologue
    .line 1
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lengine/game/ListActivity$1;->onProgressUpdate([Ljava/lang/Void;)V

    return-void
.end method

.method protected varargs onProgressUpdate([Ljava/lang/Void;)V
    .locals 0
    .param p1, "progress"    # [Ljava/lang/Void;

    .prologue
    .line 107
    return-void
.end method
