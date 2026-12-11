.class public Lengine/touchpanel/ButtonTouch;
.super Lengine/touchpanel/ButtonEngine;
.source "ButtonTouch.java"


# direct methods
.method public constructor <init>(IIIIILandroid/content/Context;)V
    .locals 0
    .param p1, "backgroundRes"    # I
    .param p2, "pxX"    # I
    .param p3, "pxY"    # I
    .param p4, "pxW"    # I
    .param p5, "pxH"    # I
    .param p6, "context"    # Landroid/content/Context;

    .prologue
    .line 8
    invoke-direct/range {p0 .. p6}, Lengine/touchpanel/ButtonEngine;-><init>(IIIIILandroid/content/Context;)V

    .line 9
    return-void
.end method


# virtual methods
.method protected reaction()V
    .locals 0

    .prologue
    .line 14
    return-void
.end method
