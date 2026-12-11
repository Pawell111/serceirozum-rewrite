.class Lengine/game/MenuActivty$1;
.super Lengine/tools/DialogApp;
.source "MenuActivty.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lengine/game/MenuActivty;->errorEvent(Lengine/net/GlobalRequest;Ljava/lang/String;Lengine/tools/MyViewId;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lengine/game/MenuActivty;


# direct methods
.method constructor <init>(Lengine/game/MenuActivty;Landroid/content/Context;)V
    .locals 0
    .param p2, "$anonymous0"    # Landroid/content/Context;

    .prologue
    .line 1
    iput-object p1, p0, Lengine/game/MenuActivty$1;->this$0:Lengine/game/MenuActivty;

    .line 366
    invoke-direct {p0, p2}, Lengine/tools/DialogApp;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public endDialog(Ljava/lang/Integer;)V
    .locals 0
    .param p1, "action"    # Ljava/lang/Integer;

    .prologue
    .line 370
    return-void
.end method

.method public exitDialog(Ljava/lang/Integer;)V
    .locals 0
    .param p1, "action"    # Ljava/lang/Integer;

    .prologue
    .line 375
    return-void
.end method
