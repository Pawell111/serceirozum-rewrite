.class Lcom/smartadserver/android/library/ui/SASRotatingImageLoader$1;
.super Ljava/lang/Object;
.source "SASRotatingImageLoader.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/smartadserver/android/library/ui/SASRotatingImageLoader;-><init>(Landroid/content/Context;Landroid/graphics/Bitmap;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/smartadserver/android/library/ui/SASRotatingImageLoader;


# direct methods
.method constructor <init>(Lcom/smartadserver/android/library/ui/SASRotatingImageLoader;)V
    .locals 0

    .prologue
    .line 47
    iput-object p1, p0, Lcom/smartadserver/android/library/ui/SASRotatingImageLoader$1;->this$0:Lcom/smartadserver/android/library/ui/SASRotatingImageLoader;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 1
    .param p1, "v"    # Landroid/view/View;
    .param p2, "event"    # Landroid/view/MotionEvent;

    .prologue
    .line 50
    const/4 v0, 0x1

    return v0
.end method
