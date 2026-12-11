.class public Lengine/sprite/match/MathTool;
.super Ljava/lang/Object;
.source "MathTool.java"


# static fields
.field public static final RAND:Ljava/util/Random;

.field private static final SINUS_90:[I


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .prologue
    .line 20
    const/16 v0, 0x13

    new-array v0, v0, [I

    const/4 v1, 0x1

    const/16 v2, 0x57

    aput v2, v0, v1

    const/4 v1, 0x2

    const/16 v2, 0xae

    aput v2, v0, v1

    const/4 v1, 0x3

    const/16 v2, 0x103

    aput v2, v0, v1

    const/4 v1, 0x4

    const/16 v2, 0x156

    aput v2, v0, v1

    const/4 v1, 0x5

    const/16 v2, 0x1a7

    aput v2, v0, v1

    const/4 v1, 0x6

    const/16 v2, 0x1f4

    aput v2, v0, v1

    const/4 v1, 0x7

    const/16 v2, 0x23e

    aput v2, v0, v1

    const/16 v1, 0x8

    const/16 v2, 0x283

    aput v2, v0, v1

    const/16 v1, 0x9

    const/16 v2, 0x2c3

    aput v2, v0, v1

    const/16 v1, 0xa

    const/16 v2, 0x2fe

    aput v2, v0, v1

    const/16 v1, 0xb

    const/16 v2, 0x333

    aput v2, v0, v1

    const/16 v1, 0xc

    const/16 v2, 0x362

    aput v2, v0, v1

    const/16 v1, 0xd

    const/16 v2, 0x38a

    aput v2, v0, v1

    const/16 v1, 0xe

    const/16 v2, 0x3ac

    aput v2, v0, v1

    const/16 v1, 0xf

    const/16 v2, 0x3c6

    aput v2, v0, v1

    const/16 v1, 0x10

    const/16 v2, 0x3d9

    aput v2, v0, v1

    const/16 v1, 0x11

    const/16 v2, 0x3e4

    aput v2, v0, v1

    const/16 v1, 0x12

    const/16 v2, 0x3e8

    aput v2, v0, v1

    sput-object v0, Lengine/sprite/match/MathTool;->SINUS_90:[I

    .line 21
    new-instance v0, Ljava/util/Random;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-direct {v0, v2, v3}, Ljava/util/Random;-><init>(J)V

    sput-object v0, Lengine/sprite/match/MathTool;->RAND:Ljava/util/Random;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .prologue
    .line 120
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 121
    return-void
.end method

.method public static cos(I)I
    .locals 1
    .param p0, "degree"    # I

    .prologue
    .line 61
    add-int/lit8 v0, p0, 0x5a

    invoke-static {v0}, Lengine/sprite/match/MathTool;->sin(I)I

    move-result v0

    return v0
.end method

.method public static getInc(III)I
    .locals 4
    .param p0, "from"    # I
    .param p1, "to"    # I
    .param p2, "divider"    # I

    .prologue
    .line 88
    const/4 v2, 0x0

    .line 90
    .local v2, "inc":I
    if-eq p0, p1, :cond_0

    .line 91
    sub-int v1, p1, p0

    .line 92
    .local v1, "diff":I
    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v0

    .line 93
    .local v0, "abs":I
    :goto_0
    if-lt v0, p2, :cond_1

    .line 96
    const/4 v3, 0x3

    if-ge v0, v3, :cond_2

    .line 97
    sub-int v2, p1, p0

    .line 105
    .end local v0    # "abs":I
    .end local v1    # "diff":I
    :cond_0
    :goto_1
    return v2

    .line 94
    .restart local v0    # "abs":I
    .restart local v1    # "diff":I
    :cond_1
    div-int/lit8 p2, p2, 0x2

    goto :goto_0

    .line 99
    :cond_2
    div-int v2, v1, p2

    .line 100
    if-nez v2, :cond_0

    .line 101
    if-lez v1, :cond_3

    const/4 v2, 0x1

    :goto_2
    goto :goto_1

    :cond_3
    const/4 v2, -0x1

    goto :goto_2
.end method

.method public static getPos(III)I
    .locals 8
    .param p0, "tt"    # I
    .param p1, "totalT"    # I
    .param p2, "a"    # I

    .prologue
    .line 72
    const/4 v4, 0x0

    .line 73
    .local v4, "y":I
    mul-int/lit8 v5, p0, 0x4

    sub-int/2addr v5, p1

    div-int/lit8 v5, v5, 0x4

    div-int/lit8 v3, v5, 0x5

    .line 74
    .local v3, "t":I
    div-int/lit8 v0, p1, 0x5

    .line 76
    .local v0, "T":I
    mul-int/lit8 v5, p0, 0x2

    if-ge v5, p1, :cond_0

    .line 77
    mul-int/lit8 v5, p2, 0x8

    mul-int/2addr v5, v3

    mul-int/2addr v5, v3

    mul-int v6, v0, v0

    div-int v4, v5, v6

    .line 84
    :goto_0
    return v4

    .line 79
    :cond_0
    mul-int/lit8 v5, v3, 0x2

    sub-int v2, v5, v0

    .line 80
    .local v2, "aN":I
    move v1, v0

    .line 81
    .local v1, "aD":I
    mul-int v5, p2, v0

    mul-int/2addr v5, v0

    mul-int/lit8 v6, p2, 0x2

    mul-int v7, v2, v2

    mul-int/2addr v6, v7

    sub-int/2addr v5, v6

    mul-int v6, v1, v1

    div-int v4, v5, v6

    goto :goto_0
.end method

.method public static pow(II)I
    .locals 2
    .param p0, "x"    # I
    .param p1, "toPow"    # I

    .prologue
    .line 65
    const/4 v1, 0x1

    .line 66
    .local v1, "temp":I
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    if-lt v0, p1, :cond_0

    .line 68
    return v1

    .line 67
    :cond_0
    mul-int/2addr v1, p0

    .line 66
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method public static final sgn(I)I
    .locals 1
    .param p0, "a"    # I

    .prologue
    .line 117
    if-gez p0, :cond_0

    const/4 v0, -0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x1

    goto :goto_0
.end method

.method public static sin(I)I
    .locals 9
    .param p0, "degree"    # I

    .prologue
    const/16 v8, 0x5a

    .line 24
    if-gez p0, :cond_1

    .line 25
    neg-int v7, p0

    invoke-static {v7}, Lengine/sprite/match/MathTool;->sin(I)I

    move-result v7

    neg-int v6, v7

    .line 57
    :cond_0
    :goto_0
    return v6

    .line 26
    :cond_1
    const/16 v7, 0x168

    if-lt p0, v7, :cond_2

    .line 27
    rem-int/lit16 v7, p0, 0x168

    invoke-static {v7}, Lengine/sprite/match/MathTool;->sin(I)I

    move-result v6

    goto :goto_0

    .line 28
    :cond_2
    const/16 v7, 0xb4

    if-lt p0, v7, :cond_3

    .line 29
    add-int/lit16 v7, p0, -0xb4

    invoke-static {v7}, Lengine/sprite/match/MathTool;->sin(I)I

    move-result v7

    neg-int v6, v7

    goto :goto_0

    .line 30
    :cond_3
    if-le p0, v8, :cond_4

    .line 31
    add-int/lit8 v7, p0, -0x5a

    rsub-int/lit8 v7, v7, 0x5a

    invoke-static {v7}, Lengine/sprite/match/MathTool;->sin(I)I

    move-result v6

    goto :goto_0

    .line 32
    :cond_4
    if-ne p0, v8, :cond_5

    .line 33
    const/16 v6, 0x3e8

    goto :goto_0

    .line 35
    :cond_5
    sget-object v7, Lengine/sprite/match/MathTool;->SINUS_90:[I

    array-length v7, v7

    div-int v7, v8, v7

    add-int/lit8 v5, v7, 0x1

    .line 36
    .local v5, "step":I
    const/4 v1, 0x0

    .line 37
    .local v1, "minn":I
    sget-object v7, Lengine/sprite/match/MathTool;->SINUS_90:[I

    array-length v7, v7

    add-int/lit8 v0, v7, -0x1

    .line 38
    .local v0, "maxn":I
    sget-object v7, Lengine/sprite/match/MathTool;->SINUS_90:[I

    array-length v7, v7

    div-int/lit8 v3, v7, 0x2

    .line 39
    .local v3, "n":I
    :cond_6
    mul-int v7, v3, v5

    if-gt v7, p0, :cond_7

    add-int/lit8 v7, v3, 0x1

    mul-int/2addr v7, v5

    if-le v7, p0, :cond_7

    .line 50
    sget-object v7, Lengine/sprite/match/MathTool;->SINUS_90:[I

    aget v6, v7, v3

    .line 51
    .local v6, "val":I
    mul-int v7, v5, v3

    if-eq p0, v7, :cond_0

    .line 52
    sget-object v7, Lengine/sprite/match/MathTool;->SINUS_90:[I

    add-int/lit8 v8, v3, 0x1

    aget v7, v7, v8

    sget-object v8, Lengine/sprite/match/MathTool;->SINUS_90:[I

    aget v8, v8, v3

    sub-int v4, v7, v8

    .line 53
    .local v4, "scope":I
    rem-int v2, p0, v5

    .line 54
    .local v2, "mod":I
    mul-int v7, v2, v4

    div-int/2addr v7, v5

    add-int/2addr v6, v7

    goto :goto_0

    .line 40
    .end local v2    # "mod":I
    .end local v4    # "scope":I
    .end local v6    # "val":I
    :cond_7
    mul-int v7, v3, v5

    if-le v7, p0, :cond_8

    .line 41
    add-int v7, v1, v0

    div-int/lit8 v7, v7, 0x2

    sub-int/2addr v7, v1

    sub-int/2addr v0, v7

    .line 42
    add-int v7, v1, v0

    div-int/lit8 v3, v7, 0x2

    .line 44
    :cond_8
    :goto_1
    add-int/lit8 v7, v3, 0x1

    mul-int/2addr v7, v5

    if-gt v7, p0, :cond_6

    .line 45
    add-int v7, v1, v0

    div-int/lit8 v7, v7, 0x2

    sub-int/2addr v7, v1

    add-int/2addr v1, v7

    .line 46
    add-int v7, v1, v0

    div-int/lit8 v3, v7, 0x2

    goto :goto_1
.end method

.method public static sqrt(I)I
    .locals 3
    .param p0, "n"    # I

    .prologue
    .line 109
    const/4 v0, -0x1

    .line 110
    .local v0, "s":I
    :goto_0
    add-int/lit8 v1, v0, 0x1

    add-int/lit8 v2, v0, 0x1

    mul-int/2addr v1, v2

    mul-int/lit8 v2, p0, 0x64

    if-le v1, v2, :cond_0

    .line 113
    return v0

    .line 111
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method
