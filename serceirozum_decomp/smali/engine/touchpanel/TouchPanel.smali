.class public abstract Lengine/touchpanel/TouchPanel;
.super Ljava/lang/Object;
.source "TouchPanel.java"


# instance fields
.field protected context:Landroid/content/Context;

.field public eventPanel:Lengine/touchpanel/TouchPanel;

.field public id:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .prologue
    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 10
    const/4 v0, 0x0

    iput-object v0, p0, Lengine/touchpanel/TouchPanel;->eventPanel:Lengine/touchpanel/TouchPanel;

    .line 11
    const/4 v0, -0x1

    iput v0, p0, Lengine/touchpanel/TouchPanel;->id:I

    .line 7
    return-void
.end method


# virtual methods
.method public abstract draw(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V
.end method

.method public abstract touch(II)V
.end method

.method public abstract touchPress(II)V
.end method

.method public abstract touchUp(II)V
.end method
