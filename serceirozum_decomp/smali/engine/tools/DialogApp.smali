.class public Lengine/tools/DialogApp;
.super Ljava/lang/Object;
.source "DialogApp.java"


# instance fields
.field private canc:Z

.field private dialog:Landroid/app/Dialog;

.field private okk:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    .prologue
    const/4 v0, 0x0

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 80
    iput-boolean v0, p0, Lengine/tools/DialogApp;->okk:Z

    .line 81
    iput-boolean v0, p0, Lengine/tools/DialogApp;->canc:Z

    .line 24
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    const/4 v0, 0x0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 80
    iput-boolean v0, p0, Lengine/tools/DialogApp;->okk:Z

    .line 81
    iput-boolean v0, p0, Lengine/tools/DialogApp;->canc:Z

    .line 19
    new-instance v0, Landroid/app/Dialog;

    const v1, 0x7f060001

    invoke-direct {v0, p1, v1}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    iput-object v0, p0, Lengine/tools/DialogApp;->dialog:Landroid/app/Dialog;

    .line 20
    return-void
.end method

.method public static ShowDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 8
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "code"    # Ljava/lang/String;
    .param p2, "titlev"    # Ljava/lang/String;
    .param p3, "titleButtonOk"    # Ljava/lang/String;

    .prologue
    const/16 v7, 0x8

    const/4 v6, 0x1

    .line 28
    new-instance v1, Landroid/app/Dialog;

    const v5, 0x7f060001

    invoke-direct {v1, p0, v5}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    .line 32
    .local v1, "dialog":Landroid/app/Dialog;
    invoke-virtual {v1, v6}, Landroid/app/Dialog;->setCancelable(Z)V

    .line 33
    invoke-virtual {v1, v6}, Landroid/app/Dialog;->setCanceledOnTouchOutside(Z)V

    .line 35
    if-eqz p2, :cond_0

    .line 36
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Landroid/app/Dialog;->setTitle(Ljava/lang/CharSequence;)V

    .line 41
    :goto_0
    const v5, 0x7f030005

    invoke-virtual {v1, v5}, Landroid/app/Dialog;->setContentView(I)V

    .line 43
    const v5, 0x7f07001b

    invoke-virtual {v1, v5}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/Button;

    .line 44
    .local v4, "ok":Landroid/widget/Button;
    if-eqz p3, :cond_1

    .line 46
    invoke-virtual {v4, p3}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 48
    new-instance v5, Lengine/tools/DialogApp$1;

    invoke-direct {v5, v1}, Lengine/tools/DialogApp$1;-><init>(Landroid/app/Dialog;)V

    invoke-virtual {v4, v5}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 60
    :goto_1
    const v5, 0x7f07001c

    invoke-virtual {v1, v5}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 61
    .local v0, "cancel":Landroid/widget/Button;
    invoke-virtual {v0, v7}, Landroid/widget/Button;->setVisibility(I)V

    .line 64
    const v5, 0x7f070019

    invoke-virtual {v1, v5}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    .line 65
    .local v3, "message":Landroid/widget/TextView;
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 69
    new-instance v5, Lengine/tools/DialogApp$2;

    invoke-direct {v5}, Lengine/tools/DialogApp$2;-><init>()V

    invoke-virtual {v1, v5}, Landroid/app/Dialog;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)V

    .line 76
    invoke-virtual {v1}, Landroid/app/Dialog;->show()V

    .line 78
    return-void

    .line 38
    .end local v0    # "cancel":Landroid/widget/Button;
    .end local v3    # "message":Landroid/widget/TextView;
    .end local v4    # "ok":Landroid/widget/Button;
    :cond_0
    invoke-virtual {v1, v6}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    goto :goto_0

    .line 55
    .restart local v4    # "ok":Landroid/widget/Button;
    :cond_1
    invoke-virtual {v4, v7}, Landroid/widget/Button;->setVisibility(I)V

    .line 56
    const v5, 0x7f07001a

    invoke-virtual {v1, v5}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/FrameLayout;

    .line 57
    .local v2, "fr":Landroid/widget/FrameLayout;
    invoke-virtual {v2, v7}, Landroid/widget/FrameLayout;->setVisibility(I)V

    goto :goto_1
.end method


# virtual methods
.method public ShowDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 9
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "code"    # Ljava/lang/String;
    .param p3, "titlev"    # Ljava/lang/String;
    .param p4, "textOkButton"    # Ljava/lang/String;
    .param p5, "textEndButton"    # Ljava/lang/String;

    .prologue
    const/4 v8, 0x0

    const/16 v7, 0x8

    const/4 v6, 0x1

    .line 84
    new-instance v1, Landroid/app/Dialog;

    const v5, 0x7f060001

    invoke-direct {v1, p1, v5}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    .line 85
    .local v1, "dialog":Landroid/app/Dialog;
    invoke-virtual {v1, v6}, Landroid/app/Dialog;->setCancelable(Z)V

    .line 86
    invoke-virtual {v1, v6}, Landroid/app/Dialog;->setCanceledOnTouchOutside(Z)V

    .line 88
    iput-boolean v8, p0, Lengine/tools/DialogApp;->okk:Z

    .line 89
    iput-boolean v8, p0, Lengine/tools/DialogApp;->canc:Z

    .line 91
    if-eqz p3, :cond_1

    .line 92
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Landroid/app/Dialog;->setTitle(Ljava/lang/CharSequence;)V

    .line 97
    :goto_0
    const v5, 0x7f030005

    invoke-virtual {v1, v5}, Landroid/app/Dialog;->setContentView(I)V

    .line 99
    const v5, 0x7f07001b

    invoke-virtual {v1, v5}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/Button;

    .line 100
    .local v4, "ok":Landroid/widget/Button;
    if-eqz p4, :cond_2

    .line 102
    invoke-virtual {v4, p4}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 104
    new-instance v5, Lengine/tools/DialogApp$3;

    invoke-direct {v5, p0, v1}, Lengine/tools/DialogApp$3;-><init>(Lengine/tools/DialogApp;Landroid/app/Dialog;)V

    invoke-virtual {v4, v5}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 116
    :goto_1
    const v5, 0x7f07001c

    invoke-virtual {v1, v5}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 117
    .local v0, "cancel":Landroid/widget/Button;
    if-eqz p5, :cond_3

    .line 119
    invoke-virtual {v0, p5}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 121
    new-instance v5, Lengine/tools/DialogApp$4;

    invoke-direct {v5, p0, v1}, Lengine/tools/DialogApp$4;-><init>(Lengine/tools/DialogApp;Landroid/app/Dialog;)V

    invoke-virtual {v0, v5}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 134
    :goto_2
    iget-boolean v5, p0, Lengine/tools/DialogApp;->okk:Z

    if-eqz v5, :cond_0

    iget-boolean v5, p0, Lengine/tools/DialogApp;->canc:Z

    if-eqz v5, :cond_0

    .line 135
    const v5, 0x7f07001a

    invoke-virtual {v1, v5}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/FrameLayout;

    .line 136
    .local v2, "fr":Landroid/widget/FrameLayout;
    invoke-virtual {v2, v7}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 139
    .end local v2    # "fr":Landroid/widget/FrameLayout;
    :cond_0
    const v5, 0x7f070019

    invoke-virtual {v1, v5}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    .line 140
    .local v3, "message":Landroid/widget/TextView;
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 144
    new-instance v5, Lengine/tools/DialogApp$5;

    invoke-direct {v5, p0}, Lengine/tools/DialogApp$5;-><init>(Lengine/tools/DialogApp;)V

    invoke-virtual {v1, v5}, Landroid/app/Dialog;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)V

    .line 154
    invoke-virtual {v1}, Landroid/app/Dialog;->show()V

    .line 155
    return-void

    .line 94
    .end local v0    # "cancel":Landroid/widget/Button;
    .end local v3    # "message":Landroid/widget/TextView;
    .end local v4    # "ok":Landroid/widget/Button;
    :cond_1
    invoke-virtual {v1, v6}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    goto :goto_0

    .line 112
    .restart local v4    # "ok":Landroid/widget/Button;
    :cond_2
    invoke-virtual {v4, v7}, Landroid/widget/Button;->setVisibility(I)V

    .line 113
    iput-boolean v6, p0, Lengine/tools/DialogApp;->okk:Z

    goto :goto_1

    .line 130
    .restart local v0    # "cancel":Landroid/widget/Button;
    :cond_3
    invoke-virtual {v0, v7}, Landroid/widget/Button;->setVisibility(I)V

    .line 131
    iput-boolean v6, p0, Lengine/tools/DialogApp;->canc:Z

    goto :goto_2
.end method

.method public endDialog(Ljava/lang/Integer;)V
    .locals 0
    .param p1, "action"    # Ljava/lang/Integer;

    .prologue
    .line 181
    if-eqz p1, :cond_0

    .line 182
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    .line 187
    :cond_0
    return-void
.end method

.method public exitDialog(Ljava/lang/Integer;)V
    .locals 0
    .param p1, "action"    # Ljava/lang/Integer;

    .prologue
    .line 190
    if-eqz p1, :cond_0

    .line 191
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    .line 196
    :cond_0
    return-void
.end method

.method public idShowing()Z
    .locals 1

    .prologue
    .line 199
    iget-object v0, p0, Lengine/tools/DialogApp;->dialog:Landroid/app/Dialog;

    if-eqz v0, :cond_0

    .line 200
    iget-object v0, p0, Lengine/tools/DialogApp;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    .line 202
    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public showGameDialog(Landroid/content/Context;Ljava/lang/String;)V
    .locals 4
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "code"    # Ljava/lang/String;

    .prologue
    const/4 v3, 0x1

    .line 158
    new-instance v1, Landroid/app/Dialog;

    const v2, 0x7f060001

    invoke-direct {v1, p1, v2}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    iput-object v1, p0, Lengine/tools/DialogApp;->dialog:Landroid/app/Dialog;

    .line 159
    iget-object v1, p0, Lengine/tools/DialogApp;->dialog:Landroid/app/Dialog;

    invoke-virtual {v1, v3}, Landroid/app/Dialog;->setCancelable(Z)V

    .line 160
    iget-object v1, p0, Lengine/tools/DialogApp;->dialog:Landroid/app/Dialog;

    invoke-virtual {v1, v3}, Landroid/app/Dialog;->setCanceledOnTouchOutside(Z)V

    .line 162
    iget-object v1, p0, Lengine/tools/DialogApp;->dialog:Landroid/app/Dialog;

    invoke-virtual {v1, v3}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    .line 164
    iget-object v1, p0, Lengine/tools/DialogApp;->dialog:Landroid/app/Dialog;

    const/high16 v2, 0x7f030000

    invoke-virtual {v1, v2}, Landroid/app/Dialog;->setContentView(I)V

    .line 166
    iget-object v1, p0, Lengine/tools/DialogApp;->dialog:Landroid/app/Dialog;

    const v2, 0x7f070019

    invoke-virtual {v1, v2}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 167
    .local v0, "message":Landroid/widget/TextView;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 169
    iget-object v1, p0, Lengine/tools/DialogApp;->dialog:Landroid/app/Dialog;

    new-instance v2, Lengine/tools/DialogApp$6;

    invoke-direct {v2, p0}, Lengine/tools/DialogApp$6;-><init>(Lengine/tools/DialogApp;)V

    invoke-virtual {v1, v2}, Landroid/app/Dialog;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)V

    .line 177
    iget-object v1, p0, Lengine/tools/DialogApp;->dialog:Landroid/app/Dialog;

    invoke-virtual {v1}, Landroid/app/Dialog;->show()V

    .line 178
    return-void
.end method
