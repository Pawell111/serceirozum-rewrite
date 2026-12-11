.class Lengine/game/ListActivity$2;
.super Landroid/os/AsyncTask;
.source "ListActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lengine/game/ListActivity;->creatRootList(ILjava/lang/String;Lengine/tools/MyHeader;Ljava/lang/String;Ljava/util/ArrayList;Ljava/lang/String;Lengine/tools/MyViewId;Z)V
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
        "Lengine/net/GlobalRequest;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lengine/game/ListActivity;

.field private final synthetic val$connectionKey:I

.field private final synthetic val$data:Ljava/util/ArrayList;

.field private final synthetic val$myHeader:Lengine/tools/MyHeader;

.field private final synthetic val$myViewId:Lengine/tools/MyViewId;

.field private final synthetic val$progress:Landroid/app/ProgressDialog;

.field private final synthetic val$progressb:Z

.field private final synthetic val$sessionkey:Ljava/lang/String;

.field private final synthetic val$sufix:Ljava/lang/String;

.field private final synthetic val$typ:Ljava/lang/String;


# direct methods
.method constructor <init>(Lengine/game/ListActivity;Lengine/tools/MyViewId;Lengine/tools/MyHeader;ZLandroid/app/ProgressDialog;ILjava/lang/String;Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lengine/game/ListActivity$2;->this$0:Lengine/game/ListActivity;

    iput-object p2, p0, Lengine/game/ListActivity$2;->val$myViewId:Lengine/tools/MyViewId;

    iput-object p3, p0, Lengine/game/ListActivity$2;->val$myHeader:Lengine/tools/MyHeader;

    iput-boolean p4, p0, Lengine/game/ListActivity$2;->val$progressb:Z

    iput-object p5, p0, Lengine/game/ListActivity$2;->val$progress:Landroid/app/ProgressDialog;

    iput p6, p0, Lengine/game/ListActivity$2;->val$connectionKey:I

    iput-object p7, p0, Lengine/game/ListActivity$2;->val$sufix:Ljava/lang/String;

    iput-object p8, p0, Lengine/game/ListActivity$2;->val$data:Ljava/util/ArrayList;

    iput-object p9, p0, Lengine/game/ListActivity$2;->val$sessionkey:Ljava/lang/String;

    iput-object p10, p0, Lengine/game/ListActivity$2;->val$typ:Ljava/lang/String;

    .line 183
    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    return-void
.end method


# virtual methods
.method protected varargs doInBackground([Ljava/lang/Void;)Lengine/net/GlobalRequest;
    .locals 12
    .param p1, "params"    # [Ljava/lang/Void;

    .prologue
    .line 226
    const/4 v11, 0x0

    .line 228
    .local v11, "request":Lengine/net/GlobalRequest;
    :try_start_0
    new-instance v0, Lengine/net/GlobalRequest;

    iget v1, p0, Lengine/game/ListActivity$2;->val$connectionKey:I

    .line 229
    iget-object v2, p0, Lengine/game/ListActivity$2;->this$0:Lengine/game/ListActivity;

    iget-object v3, p0, Lengine/game/ListActivity$2;->val$sufix:Ljava/lang/String;

    iget-object v4, p0, Lengine/game/ListActivity$2;->val$myHeader:Lengine/tools/MyHeader;

    iget-object v5, p0, Lengine/game/ListActivity$2;->val$data:Ljava/util/ArrayList;

    iget-object v6, p0, Lengine/game/ListActivity$2;->val$sessionkey:Ljava/lang/String;

    .line 230
    iget-object v7, p0, Lengine/game/ListActivity$2;->val$typ:Ljava/lang/String;

    iget-object v8, p0, Lengine/game/ListActivity$2;->val$myViewId:Lengine/tools/MyViewId;

    invoke-virtual {v8}, Lengine/tools/MyViewId;->getSizeImage()Ljava/lang/Integer;

    move-result-object v8

    iget-object v9, p0, Lengine/game/ListActivity$2;->val$myViewId:Lengine/tools/MyViewId;

    invoke-virtual {v9}, Lengine/tools/MyViewId;->getImagename()Ljava/lang/String;

    move-result-object v9

    .line 228
    invoke-direct/range {v0 .. v9}, Lengine/net/GlobalRequest;-><init>(ILandroid/content/Context;Ljava/lang/String;Lengine/tools/MyHeader;Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/String;)V
    :try_end_0
    .catch Lengine/net/NetException; {:try_start_0 .. :try_end_0} :catch_0

    .line 237
    .end local v11    # "request":Lengine/net/GlobalRequest;
    .local v0, "request":Lengine/net/GlobalRequest;
    :goto_0
    return-object v0

    .line 231
    .end local v0    # "request":Lengine/net/GlobalRequest;
    .restart local v11    # "request":Lengine/net/GlobalRequest;
    :catch_0
    move-exception v10

    .line 233
    .local v10, "e":Lengine/net/NetException;
    invoke-virtual {v10}, Lengine/net/NetException;->printStackTrace()V

    move-object v0, v11

    .end local v11    # "request":Lengine/net/GlobalRequest;
    .restart local v0    # "request":Lengine/net/GlobalRequest;
    goto :goto_0
.end method

.method protected bridge varargs synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .prologue
    .line 1
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lengine/game/ListActivity$2;->doInBackground([Ljava/lang/Void;)Lengine/net/GlobalRequest;

    move-result-object v0

    return-object v0
.end method

.method protected onPostExecute(Lengine/net/GlobalRequest;)V
    .locals 4
    .param p1, "request"    # Lengine/net/GlobalRequest;

    .prologue
    .line 187
    if-eqz p1, :cond_2

    .line 188
    invoke-virtual {p1}, Lengine/net/GlobalRequest;->getCode()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_1

    .line 193
    :try_start_0
    iget-object v1, p0, Lengine/game/ListActivity$2;->this$0:Lengine/game/ListActivity;

    iget-object v2, p0, Lengine/game/ListActivity$2;->val$myViewId:Lengine/tools/MyViewId;

    iget-object v3, p0, Lengine/game/ListActivity$2;->val$myHeader:Lengine/tools/MyHeader;

    invoke-virtual {v1, v2, p1, v3}, Lengine/game/ListActivity;->initPostConnection(Lengine/tools/MyViewId;Lengine/net/GlobalRequest;Lengine/tools/MyHeader;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 213
    :goto_0
    iget-boolean v1, p0, Lengine/game/ListActivity$2;->val$progressb:Z

    if-eqz v1, :cond_0

    .line 214
    iget-object v1, p0, Lengine/game/ListActivity$2;->val$progress:Landroid/app/ProgressDialog;

    invoke-virtual {v1}, Landroid/app/ProgressDialog;->dismiss()V

    .line 216
    :cond_0
    return-void

    .line 194
    :catch_0
    move-exception v0

    .line 195
    .local v0, "e":Lorg/json/JSONException;
    iget-object v1, p0, Lengine/game/ListActivity$2;->this$0:Lengine/game/ListActivity;

    .line 197
    iget-object v2, p0, Lengine/game/ListActivity$2;->this$0:Lengine/game/ListActivity;

    const v3, 0x7f050020

    invoke-virtual {v2, v3}, Lengine/game/ListActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 198
    iget-object v3, p0, Lengine/game/ListActivity$2;->val$myViewId:Lengine/tools/MyViewId;

    .line 195
    invoke-virtual {v1, p1, v2, v3}, Lengine/game/ListActivity;->errorEvent(Lengine/net/GlobalRequest;Ljava/lang/String;Lengine/tools/MyViewId;)V

    .line 199
    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    goto :goto_0

    .line 206
    .end local v0    # "e":Lorg/json/JSONException;
    :cond_1
    iget-object v1, p0, Lengine/game/ListActivity$2;->this$0:Lengine/game/ListActivity;

    invoke-virtual {p1}, Lengine/net/GlobalRequest;->getCode()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lengine/game/ListActivity$2;->val$myViewId:Lengine/tools/MyViewId;

    invoke-virtual {v1, p1, v2, v3}, Lengine/game/ListActivity;->errorEvent(Lengine/net/GlobalRequest;Ljava/lang/String;Lengine/tools/MyViewId;)V

    goto :goto_0

    .line 210
    :cond_2
    iget-object v1, p0, Lengine/game/ListActivity$2;->this$0:Lengine/game/ListActivity;

    const-string v2, "Nie wykonano po\u0139\u201a\u00c4\u2026czenia"

    iget-object v3, p0, Lengine/game/ListActivity$2;->val$myViewId:Lengine/tools/MyViewId;

    invoke-virtual {v1, p1, v2, v3}, Lengine/game/ListActivity;->errorEvent(Lengine/net/GlobalRequest;Ljava/lang/String;Lengine/tools/MyViewId;)V

    goto :goto_0
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .prologue
    .line 1
    check-cast p1, Lengine/net/GlobalRequest;

    invoke-virtual {p0, p1}, Lengine/game/ListActivity$2;->onPostExecute(Lengine/net/GlobalRequest;)V

    return-void
.end method

.method protected bridge varargs synthetic onProgressUpdate([Ljava/lang/Object;)V
    .locals 0

    .prologue
    .line 1
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lengine/game/ListActivity$2;->onProgressUpdate([Ljava/lang/Void;)V

    return-void
.end method

.method protected varargs onProgressUpdate([Ljava/lang/Void;)V
    .locals 0
    .param p1, "progress"    # [Ljava/lang/Void;

    .prologue
    .line 221
    return-void
.end method
