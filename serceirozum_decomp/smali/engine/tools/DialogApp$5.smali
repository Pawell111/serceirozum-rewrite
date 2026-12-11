.class Lengine/tools/DialogApp$5;
.super Ljava/lang/Object;
.source "DialogApp.java"

# interfaces
.implements Landroid/content/DialogInterface$OnCancelListener;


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


# direct methods
.method constructor <init>(Lengine/tools/DialogApp;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lengine/tools/DialogApp$5;->this$0:Lengine/tools/DialogApp;

    .line 144
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCancel(Landroid/content/DialogInterface;)V
    .locals 2
    .param p1, "dialog"    # Landroid/content/DialogInterface;

    .prologue
    .line 148
    iget-object v0, p0, Lengine/tools/DialogApp$5;->this$0:Lengine/tools/DialogApp;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lengine/tools/DialogApp;->exitDialog(Ljava/lang/Integer;)V

    .line 149
    return-void
.end method
