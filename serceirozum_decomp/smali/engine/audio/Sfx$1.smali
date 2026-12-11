.class Lengine/audio/Sfx$1;
.super Ljava/lang/Object;
.source "Sfx.java"

# interfaces
.implements Landroid/media/MediaPlayer$OnCompletionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lengine/audio/Sfx;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lengine/audio/Sfx;


# direct methods
.method constructor <init>(Lengine/audio/Sfx;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lengine/audio/Sfx$1;->this$0:Lengine/audio/Sfx;

    .line 219
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCompletion(Landroid/media/MediaPlayer;)V
    .locals 2
    .param p1, "arg0"    # Landroid/media/MediaPlayer;

    .prologue
    .line 222
    invoke-virtual {p1}, Landroid/media/MediaPlayer;->release()V

    .line 223
    iget-object v0, p0, Lengine/audio/Sfx$1;->this$0:Lengine/audio/Sfx;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lengine/audio/Sfx;->access$0(Lengine/audio/Sfx;Landroid/media/MediaPlayer;)V

    .line 224
    return-void
.end method
