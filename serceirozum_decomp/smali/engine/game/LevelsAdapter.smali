.class public Lengine/game/LevelsAdapter;
.super Landroid/widget/ArrayAdapter;
.source "LevelsAdapter.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/widget/ArrayAdapter",
        "<",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation


# instance fields
.field private buttonRes:[Ljava/lang/Integer;

.field private colors:[Ljava/lang/Integer;

.field private context:Landroid/content/Context;

.field private items:[Ljava/lang/String;

.field private layoutId:I

.field private points:[Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/Integer;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/Integer;[Ljava/lang/Integer;)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "layoutId"    # Ljava/lang/Integer;
    .param p3, "items"    # [Ljava/lang/String;
    .param p4, "points"    # [Ljava/lang/String;
    .param p5, "buttonRes"    # [Ljava/lang/Integer;
    .param p6, "colors"    # [Ljava/lang/Integer;

    .prologue
    const/4 v1, 0x0

    .line 22
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-direct {p0, p1, v0, p3}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    .line 14
    iput-object v1, p0, Lengine/game/LevelsAdapter;->context:Landroid/content/Context;

    .line 15
    iput-object v1, p0, Lengine/game/LevelsAdapter;->items:[Ljava/lang/String;

    .line 16
    const/4 v0, 0x0

    iput v0, p0, Lengine/game/LevelsAdapter;->layoutId:I

    .line 23
    iput-object p1, p0, Lengine/game/LevelsAdapter;->context:Landroid/content/Context;

    .line 24
    iput-object p3, p0, Lengine/game/LevelsAdapter;->items:[Ljava/lang/String;

    .line 25
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, p0, Lengine/game/LevelsAdapter;->layoutId:I

    .line 26
    iput-object p4, p0, Lengine/game/LevelsAdapter;->points:[Ljava/lang/String;

    .line 27
    iput-object p5, p0, Lengine/game/LevelsAdapter;->buttonRes:[Ljava/lang/Integer;

    .line 28
    iput-object p6, p0, Lengine/game/LevelsAdapter;->colors:[Ljava/lang/Integer;

    .line 29
    return-void
.end method


# virtual methods
.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 7
    .param p1, "position"    # I
    .param p2, "convertView"    # Landroid/view/View;
    .param p3, "parent"    # Landroid/view/ViewGroup;

    .prologue
    .line 37
    move-object v2, p2

    .line 39
    .local v2, "row":Landroid/view/View;
    if-nez v2, :cond_0

    .line 40
    iget-object v4, p0, Lengine/game/LevelsAdapter;->context:Landroid/content/Context;

    iget v5, p0, Lengine/game/LevelsAdapter;->layoutId:I

    const/4 v6, 0x0

    invoke-static {v4, v5, v6}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v2

    .line 43
    :cond_0
    const v4, 0x7f070011

    invoke-virtual {v2, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    .line 44
    .local v0, "imageView":Landroid/widget/ImageView;
    iget-object v4, p0, Lengine/game/LevelsAdapter;->buttonRes:[Ljava/lang/Integer;

    aget-object v4, v4, p1

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    invoke-virtual {v0, v4}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    .line 46
    const v4, 0x7f070012

    invoke-virtual {v2, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 47
    .local v1, "levelId":Landroid/widget/TextView;
    iget-object v4, p0, Lengine/game/LevelsAdapter;->items:[Ljava/lang/String;

    aget-object v4, v4, p1

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 48
    iget-object v4, p0, Lengine/game/LevelsAdapter;->colors:[Ljava/lang/Integer;

    aget-object v4, v4, p1

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 50
    const v4, 0x7f070013

    invoke-virtual {v2, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    .line 51
    .local v3, "val":Landroid/widget/TextView;
    iget-object v4, p0, Lengine/game/LevelsAdapter;->points:[Ljava/lang/String;

    aget-object v4, v4, p1

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 52
    iget-object v4, p0, Lengine/game/LevelsAdapter;->colors:[Ljava/lang/Integer;

    aget-object v4, v4, p1

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 54
    return-object v2
.end method

.method public setItem([Ljava/lang/String;)V
    .locals 0
    .param p1, "items"    # [Ljava/lang/String;

    .prologue
    .line 32
    invoke-virtual {p0, p1}, Lengine/game/LevelsAdapter;->setItem([Ljava/lang/String;)V

    .line 33
    return-void
.end method
