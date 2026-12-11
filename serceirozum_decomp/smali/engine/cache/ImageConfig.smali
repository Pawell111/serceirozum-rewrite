.class public Lengine/cache/ImageConfig;
.super Ljava/lang/Object;
.source "ImageConfig.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lengine/cache/ImageConfig$ImageConfigHolder;
    }
.end annotation


# instance fields
.field private nonScaledOptions:Landroid/graphics/BitmapFactory$Options;

.field private options:Landroid/graphics/BitmapFactory$Options;


# direct methods
.method protected constructor <init>()V
    .locals 3

    .prologue
    const/4 v2, 0x1

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 11
    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    iput-object v0, p0, Lengine/cache/ImageConfig;->options:Landroid/graphics/BitmapFactory$Options;

    .line 12
    iget-object v0, p0, Lengine/cache/ImageConfig;->options:Landroid/graphics/BitmapFactory$Options;

    sget-object v1, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    iput-object v1, v0, Landroid/graphics/BitmapFactory$Options;->inPreferredConfig:Landroid/graphics/Bitmap$Config;

    .line 13
    iget-object v0, p0, Lengine/cache/ImageConfig;->options:Landroid/graphics/BitmapFactory$Options;

    iput-boolean v2, v0, Landroid/graphics/BitmapFactory$Options;->inPurgeable:Z

    .line 14
    iget-object v0, p0, Lengine/cache/ImageConfig;->options:Landroid/graphics/BitmapFactory$Options;

    iput-boolean v2, v0, Landroid/graphics/BitmapFactory$Options;->inInputShareable:Z

    .line 15
    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    iput-object v0, p0, Lengine/cache/ImageConfig;->nonScaledOptions:Landroid/graphics/BitmapFactory$Options;

    .line 16
    iget-object v0, p0, Lengine/cache/ImageConfig;->nonScaledOptions:Landroid/graphics/BitmapFactory$Options;

    sget-object v1, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    iput-object v1, v0, Landroid/graphics/BitmapFactory$Options;->inPreferredConfig:Landroid/graphics/Bitmap$Config;

    .line 17
    iget-object v0, p0, Lengine/cache/ImageConfig;->nonScaledOptions:Landroid/graphics/BitmapFactory$Options;

    iput-boolean v2, v0, Landroid/graphics/BitmapFactory$Options;->inPurgeable:Z

    .line 18
    iget-object v0, p0, Lengine/cache/ImageConfig;->nonScaledOptions:Landroid/graphics/BitmapFactory$Options;

    iput-boolean v2, v0, Landroid/graphics/BitmapFactory$Options;->inInputShareable:Z

    .line 19
    iget-object v0, p0, Lengine/cache/ImageConfig;->nonScaledOptions:Landroid/graphics/BitmapFactory$Options;

    const/4 v1, 0x0

    iput-boolean v1, v0, Landroid/graphics/BitmapFactory$Options;->inScaled:Z

    .line 20
    return-void
.end method

.method public static getInstance()Lengine/cache/ImageConfig;
    .locals 1

    .prologue
    .line 27
    invoke-static {}, Lengine/cache/ImageConfig$ImageConfigHolder;->access$0()Lengine/cache/ImageConfig;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public getNonScaledOptions()Landroid/graphics/BitmapFactory$Options;
    .locals 1

    .prologue
    .line 37
    iget-object v0, p0, Lengine/cache/ImageConfig;->nonScaledOptions:Landroid/graphics/BitmapFactory$Options;

    return-object v0
.end method

.method public getOptions()Landroid/graphics/BitmapFactory$Options;
    .locals 1

    .prologue
    .line 32
    iget-object v0, p0, Lengine/cache/ImageConfig;->options:Landroid/graphics/BitmapFactory$Options;

    return-object v0
.end method
