.class Lengine/game/RankingActivty$2;
.super Ljava/lang/Object;
.source "RankingActivty.java"

# interfaces
.implements Lcom/facebook/android/Facebook$DialogListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lengine/game/RankingActivty;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lengine/game/RankingActivty;


# direct methods
.method constructor <init>(Lengine/game/RankingActivty;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lengine/game/RankingActivty$2;->this$0:Lengine/game/RankingActivty;

    .line 161
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCancel()V
    .locals 0

    .prologue
    .line 167
    return-void
.end method

.method public onComplete(Landroid/os/Bundle;)V
    .locals 5
    .param p1, "values"    # Landroid/os/Bundle;

    .prologue
    .line 172
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    .line 174
    .local v1, "params":Landroid/os/Bundle;
    const-string v2, "app_id"

    const-string v3, "20637232276381"

    invoke-virtual {v1, v2, v3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 175
    const-string v2, "link"

    const-string v3, "http://apps.facebook.com/serce_i_rozum"

    invoke-virtual {v1, v2, v3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 176
    const-string v2, "picture"

    const-string v3, "http://serceirozum.atomclick.co/images/wall.jpg"

    invoke-virtual {v1, v2, v3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 177
    const-string v2, "name"

    const-string v3, "Serce i Rozum - zdobyte punkty!"

    invoke-virtual {v1, v2, v3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 178
    const-string v2, "display"

    const-string v3, "touch"

    invoke-virtual {v1, v2, v3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 180
    const-string v2, "description"

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Zdoby\u0139\u201aem wraz z Sercem i Rozumem "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lengine/game/RankingActivty$2;->this$0:Lengine/game/RankingActivty;

    invoke-static {v4}, Lengine/game/RankingActivty;->access$1(Lengine/game/RankingActivty;)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " punkt\u0102\u0142w! My\u0139\u203alisz, \u0139\u013de nas pokonasz?"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 181
    const-string v2, "message"

    const-string v3, ""

    invoke-virtual {v1, v2, v3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 183
    :try_start_0
    iget-object v2, p0, Lengine/game/RankingActivty$2;->this$0:Lengine/game/RankingActivty;

    iget-object v2, v2, Lengine/game/RankingActivty;->facebook:Lcom/facebook/android/Facebook;

    const-string v3, "me/feed"

    const-string v4, "POST"

    invoke-virtual {v2, v3, v1, v4}, Lcom/facebook/android/Facebook;->request(Ljava/lang/String;Landroid/os/Bundle;Ljava/lang/String;)Ljava/lang/String;
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/net/MalformedURLException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2

    .line 194
    :goto_0
    return-void

    .line 184
    :catch_0
    move-exception v0

    .line 186
    .local v0, "e1":Ljava/io/FileNotFoundException;
    invoke-virtual {v0}, Ljava/io/FileNotFoundException;->printStackTrace()V

    goto :goto_0

    .line 187
    .end local v0    # "e1":Ljava/io/FileNotFoundException;
    :catch_1
    move-exception v0

    .line 189
    .local v0, "e1":Ljava/net/MalformedURLException;
    invoke-virtual {v0}, Ljava/net/MalformedURLException;->printStackTrace()V

    goto :goto_0

    .line 190
    .end local v0    # "e1":Ljava/net/MalformedURLException;
    :catch_2
    move-exception v0

    .line 192
    .local v0, "e1":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_0
.end method

.method public onError(Lcom/facebook/android/DialogError;)V
    .locals 0
    .param p1, "e"    # Lcom/facebook/android/DialogError;

    .prologue
    .line 200
    return-void
.end method

.method public onFacebookError(Lcom/facebook/android/FacebookError;)V
    .locals 0
    .param p1, "e"    # Lcom/facebook/android/FacebookError;

    .prologue
    .line 206
    return-void
.end method
