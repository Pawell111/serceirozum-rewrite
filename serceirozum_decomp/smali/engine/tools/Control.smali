.class public Lengine/tools/Control;
.super Ljava/lang/Object;
.source "Control.java"


# instance fields
.field public pozycja_x:F

.field public pozycja_y:F

.field public real_time:J


# direct methods
.method public constructor <init>(FFJ)V
    .locals 1
    .param p1, "pozycja_x"    # F
    .param p2, "pozycja_y"    # F
    .param p3, "real_time"    # J

    .prologue
    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 9
    iput p1, p0, Lengine/tools/Control;->pozycja_x:F

    .line 10
    iput p2, p0, Lengine/tools/Control;->pozycja_y:F

    .line 11
    iput-wide p3, p0, Lengine/tools/Control;->real_time:J

    .line 12
    return-void
.end method
