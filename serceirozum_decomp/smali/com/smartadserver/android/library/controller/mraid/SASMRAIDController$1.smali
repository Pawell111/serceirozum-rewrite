.class Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController$1;
.super Ljava/lang/Object;
.source "SASMRAIDController.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->reset()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;


# direct methods
.method constructor <init>(Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;)V
    .locals 0

    .prologue
    .line 94
    iput-object p1, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController$1;->this$0:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .prologue
    .line 96
    iget-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController$1;->this$0:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;

    invoke-virtual {v0}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->initMRAIDProperties()V

    .line 97
    iget-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController$1;->this$0:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->access$002(Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;Ljava/lang/String;)Ljava/lang/String;

    .line 98
    return-void
.end method
