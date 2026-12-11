.class Lengine/cache/ImageConfig$ImageConfigHolder;
.super Ljava/lang/Object;
.source "ImageConfig.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lengine/cache/ImageConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "ImageConfigHolder"
.end annotation


# static fields
.field private static final instance:Lengine/cache/ImageConfig;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 23
    new-instance v0, Lengine/cache/ImageConfig;

    invoke-direct {v0}, Lengine/cache/ImageConfig;-><init>()V

    sput-object v0, Lengine/cache/ImageConfig$ImageConfigHolder;->instance:Lengine/cache/ImageConfig;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .prologue
    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$0()Lengine/cache/ImageConfig;
    .locals 1

    .prologue
    .line 23
    sget-object v0, Lengine/cache/ImageConfig$ImageConfigHolder;->instance:Lengine/cache/ImageConfig;

    return-object v0
.end method
