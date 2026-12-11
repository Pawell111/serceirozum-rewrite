.class Lengine/touchpanel/TouchPanelMenu$5;
.super Lengine/touchpanel/ButtonEngine;
.source "TouchPanelMenu.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lengine/touchpanel/TouchPanelMenu;-><init>(Landroid/content/Context;Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lengine/touchpanel/TouchPanelMenu;

.field private final synthetic val$startActivity:Landroid/app/Activity;


# direct methods
.method constructor <init>(Lengine/touchpanel/TouchPanelMenu;IIIILandroid/content/Context;Landroid/app/Activity;)V
    .locals 6
    .param p2, "$anonymous0"    # I
    .param p3, "$anonymous1"    # I
    .param p4, "$anonymous2"    # I
    .param p5, "$anonymous3"    # I
    .param p6, "$anonymous4"    # Landroid/content/Context;

    .prologue
    .line 1
    iput-object p1, p0, Lengine/touchpanel/TouchPanelMenu$5;->this$0:Lengine/touchpanel/TouchPanelMenu;

    iput-object p7, p0, Lengine/touchpanel/TouchPanelMenu$5;->val$startActivity:Landroid/app/Activity;

    move-object v0, p0

    move v1, p2

    move v2, p3

    move v3, p4

    move v4, p5

    move-object v5, p6

    .line 128
    invoke-direct/range {v0 .. v5}, Lengine/touchpanel/ButtonEngine;-><init>(IIIILandroid/content/Context;)V

    return-void
.end method


# virtual methods
.method protected reactionUp()V
    .locals 5

    .prologue
    .line 135
    :try_start_0
    const-string v3, "setsetset"

    iget-object v4, p0, Lengine/touchpanel/TouchPanelMenu$5;->context:Landroid/content/Context;

    invoke-static {v3, v4}, Lengine/tools/DataStatic;->loadJSON(Ljava/lang/String;Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    .line 138
    .local v2, "rej":Ljava/lang/String;
    if-nez v2, :cond_0

    .line 140
    new-instance v0, Landroid/content/Intent;

    iget-object v3, p0, Lengine/touchpanel/TouchPanelMenu$5;->context:Landroid/content/Context;

    const-class v4, Lengine/game/MenuActivty;

    invoke-direct {v0, v3, v4}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 141
    .local v0, "dialog":Landroid/content/Intent;
    iget-object v3, p0, Lengine/touchpanel/TouchPanelMenu$5;->val$startActivity:Landroid/app/Activity;

    const/4 v4, 0x0

    invoke-virtual {v3, v0, v4}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V

    .line 162
    .end local v2    # "rej":Ljava/lang/String;
    :goto_0
    return-void

    .line 143
    .end local v0    # "dialog":Landroid/content/Intent;
    .restart local v2    # "rej":Ljava/lang/String;
    :cond_0
    const-string v3, "yes"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 145
    new-instance v0, Landroid/content/Intent;

    iget-object v3, p0, Lengine/touchpanel/TouchPanelMenu$5;->context:Landroid/content/Context;

    .line 146
    const-class v4, Lengine/game/ZacznijActivty;

    .line 145
    invoke-direct {v0, v3, v4}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 147
    .restart local v0    # "dialog":Landroid/content/Intent;
    iget-object v3, p0, Lengine/touchpanel/TouchPanelMenu$5;->val$startActivity:Landroid/app/Activity;

    const/4 v4, 0x0

    invoke-virtual {v3, v0, v4}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 156
    .end local v0    # "dialog":Landroid/content/Intent;
    .end local v2    # "rej":Ljava/lang/String;
    :catch_0
    move-exception v1

    .line 158
    .local v1, "e":Ljava/io/IOException;
    new-instance v0, Landroid/content/Intent;

    iget-object v3, p0, Lengine/touchpanel/TouchPanelMenu$5;->context:Landroid/content/Context;

    const-class v4, Lengine/game/MenuActivty;

    invoke-direct {v0, v3, v4}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 159
    .restart local v0    # "dialog":Landroid/content/Intent;
    iget-object v3, p0, Lengine/touchpanel/TouchPanelMenu$5;->context:Landroid/content/Context;

    invoke-virtual {v3, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 160
    invoke-virtual {v1}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_0

    .line 150
    .end local v0    # "dialog":Landroid/content/Intent;
    .end local v1    # "e":Ljava/io/IOException;
    .restart local v2    # "rej":Ljava/lang/String;
    :cond_1
    :try_start_1
    new-instance v0, Landroid/content/Intent;

    iget-object v3, p0, Lengine/touchpanel/TouchPanelMenu$5;->context:Landroid/content/Context;

    const-class v4, Lengine/game/MenuActivty;

    invoke-direct {v0, v3, v4}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 151
    .restart local v0    # "dialog":Landroid/content/Intent;
    iget-object v3, p0, Lengine/touchpanel/TouchPanelMenu$5;->val$startActivity:Landroid/app/Activity;

    const/4 v4, 0x0

    invoke-virtual {v3, v0, v4}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0
.end method
