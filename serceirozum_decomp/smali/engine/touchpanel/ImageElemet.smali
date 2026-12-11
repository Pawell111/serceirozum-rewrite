.class public Lengine/touchpanel/ImageElemet;
.super Lengine/touchpanel/TouchPanelElement;
.source "ImageElemet.java"


# direct methods
.method public constructor <init>(IIIIILandroid/content/Context;)V
    .locals 7
    .param p1, "backgroundRes"    # I
    .param p2, "pxX"    # I
    .param p3, "pxY"    # I
    .param p4, "pxW"    # I
    .param p5, "pxH"    # I
    .param p6, "context"    # Landroid/content/Context;

    .prologue
    .line 8
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    move-object v0, p0

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    move-object v6, p6

    invoke-direct/range {v0 .. v6}, Lengine/touchpanel/TouchPanelElement;-><init>(Ljava/lang/Integer;IIIILandroid/content/Context;)V

    .line 9
    return-void
.end method

.method public constructor <init>(IIILandroid/content/Context;)V
    .locals 1
    .param p1, "backgroundRes"    # I
    .param p2, "pxX"    # I
    .param p3, "pxY"    # I
    .param p4, "context"    # Landroid/content/Context;

    .prologue
    .line 12
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-direct {p0, v0, p2, p3, p4}, Lengine/touchpanel/TouchPanelElement;-><init>(Ljava/lang/Integer;IILandroid/content/Context;)V

    .line 13
    return-void
.end method
