.class Lengine/tools/DialogApp$3;
.super Ljava/lang/Object;
.source "DialogApp.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lengine/tools/DialogApp;->ShowDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lengine/tools/DialogApp;

.field private final synthetic val$dialog:Landroid/app/Dialog;


# direct methods
.method constructor <init>(Lengine/tools/DialogApp;Landroid/app/Dialog;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lengine/tools/DialogApp$3;->this$0:Lengine/tools/DialogApp;

    iput-object p2, p0, Lengine/tools/DialogApp$3;->val$dialog:Landroid/app/Dialog;

    .line 104
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2
    .param p1, "arg0"    # Landroid/view/View;

    .prologue
    .line 107
    iget-object v0, p0, Lengine/tools/DialogApp$3;->val$dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    .line 108
    iget-object v0, p0, Lengine/tools/DialogApp$3;->this$0:Lengine/tools/DialogApp;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lengine/tools/DialogApp;->endDialog(Ljava/lang/Integer;)V

    .line 109
    return-void
.end method
