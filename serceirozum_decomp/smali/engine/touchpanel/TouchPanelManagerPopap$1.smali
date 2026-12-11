.class Lengine/touchpanel/TouchPanelManagerPopap$1;
.super Lengine/touchpanel/ButtonEngine;
.source "TouchPanelManagerPopap.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lengine/touchpanel/TouchPanelManagerPopap;-><init>(Landroid/content/Context;Lengine/touchpanel/ButtonEngine;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lengine/touchpanel/TouchPanelManagerPopap;


# direct methods
.method constructor <init>(Lengine/touchpanel/TouchPanelManagerPopap;IIIIILandroid/content/Context;)V
    .locals 7
    .param p2, "$anonymous0"    # I
    .param p3, "$anonymous1"    # I
    .param p4, "$anonymous2"    # I
    .param p5, "$anonymous3"    # I
    .param p6, "$anonymous4"    # I
    .param p7, "$anonymous5"    # Landroid/content/Context;

    .prologue
    .line 1
    iput-object p1, p0, Lengine/touchpanel/TouchPanelManagerPopap$1;->this$0:Lengine/touchpanel/TouchPanelManagerPopap;

    move-object v0, p0

    move v1, p2

    move v2, p3

    move v3, p4

    move v4, p5

    move v5, p6

    move-object v6, p7

    .line 26
    invoke-direct/range {v0 .. v6}, Lengine/touchpanel/ButtonEngine;-><init>(IIIIILandroid/content/Context;)V

    return-void
.end method


# virtual methods
.method protected reaction()V
    .locals 0

    .prologue
    .line 34
    invoke-static {}, Lengine/map/TiledMap;->testReset()V

    .line 35
    return-void
.end method
