.class Lcom/smartadserver/android/library/ui/SASAdView$2;
.super Ljava/lang/Object;
.source "SASAdView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/smartadserver/android/library/ui/SASAdView;->expand(Ljava/lang/String;IIIIZZZLjava/lang/String;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/smartadserver/android/library/ui/SASAdView;

.field final synthetic val$allowOffscreen:Z

.field final synthetic val$height:I

.field final synthetic val$isModal:Z

.field final synthetic val$offsetX:I

.field final synthetic val$offsetY:I

.field final synthetic val$url:Ljava/lang/String;

.field final synthetic val$useExpandPolicy:Z

.field final synthetic val$width:I


# direct methods
.method constructor <init>(Lcom/smartadserver/android/library/ui/SASAdView;Ljava/lang/String;IIIIZZZ)V
    .locals 0

    .prologue
    .line 826
    iput-object p1, p0, Lcom/smartadserver/android/library/ui/SASAdView$2;->this$0:Lcom/smartadserver/android/library/ui/SASAdView;

    iput-object p2, p0, Lcom/smartadserver/android/library/ui/SASAdView$2;->val$url:Ljava/lang/String;

    iput p3, p0, Lcom/smartadserver/android/library/ui/SASAdView$2;->val$width:I

    iput p4, p0, Lcom/smartadserver/android/library/ui/SASAdView$2;->val$height:I

    iput p5, p0, Lcom/smartadserver/android/library/ui/SASAdView$2;->val$offsetX:I

    iput p6, p0, Lcom/smartadserver/android/library/ui/SASAdView$2;->val$offsetY:I

    iput-boolean p7, p0, Lcom/smartadserver/android/library/ui/SASAdView$2;->val$useExpandPolicy:Z

    iput-boolean p8, p0, Lcom/smartadserver/android/library/ui/SASAdView$2;->val$allowOffscreen:Z

    iput-boolean p9, p0, Lcom/smartadserver/android/library/ui/SASAdView$2;->val$isModal:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 32

    .prologue
    .line 829
    const/16 v21, 0x0

    .line 830
    .local v21, "inApp":Z
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/smartadserver/android/library/ui/SASAdView$2;->this$0:Lcom/smartadserver/android/library/ui/SASAdView;

    move-object/from16 v28, v0

    move-object/from16 v0, v28

    iget-object v0, v0, Lcom/smartadserver/android/library/ui/SASAdView;->mAdElement:Lcom/smartadserver/android/library/model/SASAdElement;

    move-object/from16 v28, v0

    if-eqz v28, :cond_0

    .line 831
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/smartadserver/android/library/ui/SASAdView$2;->this$0:Lcom/smartadserver/android/library/ui/SASAdView;

    move-object/from16 v28, v0

    move-object/from16 v0, v28

    iget-object v0, v0, Lcom/smartadserver/android/library/ui/SASAdView;->mAdElement:Lcom/smartadserver/android/library/model/SASAdElement;

    move-object/from16 v28, v0

    invoke-virtual/range {v28 .. v28}, Lcom/smartadserver/android/library/model/SASAdElement;->isOpenClickInApplication()Z

    move-result v21

    .line 835
    :cond_0
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/smartadserver/android/library/ui/SASAdView$2;->val$url:Ljava/lang/String;

    move-object/from16 v28, v0

    if-eqz v28, :cond_1

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/smartadserver/android/library/ui/SASAdView$2;->this$0:Lcom/smartadserver/android/library/ui/SASAdView;

    move-object/from16 v28, v0

    invoke-static/range {v28 .. v28}, Lcom/smartadserver/android/library/ui/SASAdView;->access$000(Lcom/smartadserver/android/library/ui/SASAdView;)Z

    move-result v28

    if-nez v28, :cond_1

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/smartadserver/android/library/ui/SASAdView$2;->this$0:Lcom/smartadserver/android/library/ui/SASAdView;

    move-object/from16 v28, v0

    move-object/from16 v0, v28

    iget-object v0, v0, Lcom/smartadserver/android/library/ui/SASAdView;->mSecondaryWebView:Lcom/smartadserver/android/library/ui/SASWebView;

    move-object/from16 v28, v0

    invoke-virtual/range {v28 .. v28}, Lcom/smartadserver/android/library/ui/SASWebView;->isInAppBrowserMode()Z

    move-result v28

    if-nez v28, :cond_2

    :cond_1
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/smartadserver/android/library/ui/SASAdView$2;->this$0:Lcom/smartadserver/android/library/ui/SASAdView;

    move-object/from16 v28, v0

    invoke-static/range {v28 .. v28}, Lcom/smartadserver/android/library/ui/SASAdView;->access$000(Lcom/smartadserver/android/library/ui/SASAdView;)Z

    move-result v28

    if-eqz v28, :cond_3

    if-eqz v21, :cond_3

    .line 836
    :cond_2
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/smartadserver/android/library/ui/SASAdView$2;->this$0:Lcom/smartadserver/android/library/ui/SASAdView;

    move-object/from16 v28, v0

    const/16 v29, 0x1

    move/from16 v0, v29

    move-object/from16 v1, v28

    iput-boolean v0, v1, Lcom/smartadserver/android/library/ui/SASAdView;->mCollapseAfterAdOpened:Z

    .line 839
    :cond_3
    move-object/from16 v0, p0

    iget v0, v0, Lcom/smartadserver/android/library/ui/SASAdView$2;->val$width:I

    move/from16 v28, v0

    const/16 v29, -0x1

    move/from16 v0, v28

    move/from16 v1, v29

    if-ne v0, v1, :cond_5

    const/4 v14, -0x1

    .line 840
    .local v14, "dpWidth":I
    :goto_0
    move-object/from16 v0, p0

    iget v0, v0, Lcom/smartadserver/android/library/ui/SASAdView$2;->val$height:I

    move/from16 v28, v0

    const/16 v29, -0x1

    move/from16 v0, v28

    move/from16 v1, v29

    if-ne v0, v1, :cond_6

    const/4 v13, -0x1

    .line 844
    .local v13, "dpHeight":I
    :goto_1
    new-instance v16, Landroid/widget/FrameLayout$LayoutParams;

    move-object/from16 v0, v16

    invoke-direct {v0, v14, v13}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 846
    .local v16, "expandLayoutParams":Landroid/widget/FrameLayout$LayoutParams;
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/smartadserver/android/library/ui/SASAdView$2;->this$0:Lcom/smartadserver/android/library/ui/SASAdView;

    move-object/from16 v28, v0

    move-object/from16 v0, v28

    iget-object v0, v0, Lcom/smartadserver/android/library/ui/SASAdView;->mSecondaryWebView:Lcom/smartadserver/android/library/ui/SASWebView;

    move-object/from16 v28, v0

    invoke-virtual/range {v28 .. v28}, Lcom/smartadserver/android/library/ui/SASWebView;->getVisibility()I

    move-result v28

    const/16 v29, 0x8

    move/from16 v0, v28

    move/from16 v1, v29

    if-ne v0, v1, :cond_7

    const/16 v25, 0x1

    .line 848
    .local v25, "notFullScreen":Z
    :goto_2
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/smartadserver/android/library/ui/SASAdView$2;->this$0:Lcom/smartadserver/android/library/ui/SASAdView;

    move-object/from16 v28, v0

    invoke-virtual/range {v28 .. v28}, Lcom/smartadserver/android/library/ui/SASAdView;->getExpandParentView()Landroid/widget/FrameLayout;

    move-result-object v8

    .line 850
    .local v8, "contentView":Landroid/view/View;
    move-object/from16 v0, p0

    iget v0, v0, Lcom/smartadserver/android/library/ui/SASAdView$2;->val$width:I

    move/from16 v28, v0

    const/16 v29, -0x1

    move/from16 v0, v28

    move/from16 v1, v29

    if-ne v0, v1, :cond_8

    move-object/from16 v0, p0

    iget v0, v0, Lcom/smartadserver/android/library/ui/SASAdView$2;->val$height:I

    move/from16 v28, v0

    const/16 v29, -0x1

    move/from16 v0, v28

    move/from16 v1, v29

    if-ne v0, v1, :cond_8

    .line 964
    :goto_3
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/smartadserver/android/library/ui/SASAdView$2;->this$0:Lcom/smartadserver/android/library/ui/SASAdView;

    move-object/from16 v28, v0

    invoke-static/range {v28 .. v28}, Lcom/smartadserver/android/library/ui/SASAdView;->access$000(Lcom/smartadserver/android/library/ui/SASAdView;)Z

    move-result v28

    if-nez v28, :cond_4

    .line 965
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/smartadserver/android/library/ui/SASAdView$2;->this$0:Lcom/smartadserver/android/library/ui/SASAdView;

    move-object/from16 v28, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/smartadserver/android/library/ui/SASAdView$2;->this$0:Lcom/smartadserver/android/library/ui/SASAdView;

    move-object/from16 v29, v0

    invoke-static/range {v29 .. v29}, Lcom/smartadserver/android/library/ui/SASAdView;->access$300(Lcom/smartadserver/android/library/ui/SASAdView;)Z

    move-result v29

    invoke-static/range {v28 .. v29}, Lcom/smartadserver/android/library/ui/SASAdView;->access$002(Lcom/smartadserver/android/library/ui/SASAdView;Z)Z

    .line 968
    :cond_4
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/smartadserver/android/library/ui/SASAdView$2;->this$0:Lcom/smartadserver/android/library/ui/SASAdView;

    move-object/from16 v28, v0

    invoke-static/range {v28 .. v28}, Lcom/smartadserver/android/library/ui/SASAdView;->access$000(Lcom/smartadserver/android/library/ui/SASAdView;)Z

    move-result v28

    if-nez v28, :cond_16

    .line 1049
    :goto_4
    return-void

    .line 839
    .end local v8    # "contentView":Landroid/view/View;
    .end local v13    # "dpHeight":I
    .end local v14    # "dpWidth":I
    .end local v16    # "expandLayoutParams":Landroid/widget/FrameLayout$LayoutParams;
    .end local v25    # "notFullScreen":Z
    :cond_5
    move-object/from16 v0, p0

    iget v14, v0, Lcom/smartadserver/android/library/ui/SASAdView$2;->val$width:I

    goto/16 :goto_0

    .line 840
    .restart local v14    # "dpWidth":I
    :cond_6
    move-object/from16 v0, p0

    iget v13, v0, Lcom/smartadserver/android/library/ui/SASAdView$2;->val$height:I

    goto :goto_1

    .line 846
    .restart local v13    # "dpHeight":I
    .restart local v16    # "expandLayoutParams":Landroid/widget/FrameLayout$LayoutParams;
    :cond_7
    const/16 v25, 0x0

    goto :goto_2

    .line 855
    .restart local v8    # "contentView":Landroid/view/View;
    .restart local v25    # "notFullScreen":Z
    :cond_8
    new-instance v7, Landroid/graphics/Rect;

    invoke-direct {v7}, Landroid/graphics/Rect;-><init>()V

    .line 856
    .local v7, "adViewRect":Landroid/graphics/Rect;
    new-instance v9, Landroid/graphics/Rect;

    invoke-direct {v9}, Landroid/graphics/Rect;-><init>()V

    .line 859
    .local v9, "contentViewRect":Landroid/graphics/Rect;
    invoke-virtual {v8, v9}, Landroid/view/View;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    .line 860
    iget v0, v9, Landroid/graphics/Rect;->top:I

    move/from16 v28, v0

    invoke-virtual {v8}, Landroid/view/View;->getPaddingTop()I

    move-result v29

    add-int v28, v28, v29

    move/from16 v0, v28

    iput v0, v9, Landroid/graphics/Rect;->top:I

    .line 861
    iget v0, v9, Landroid/graphics/Rect;->bottom:I

    move/from16 v28, v0

    invoke-virtual {v8}, Landroid/view/View;->getPaddingBottom()I

    move-result v29

    sub-int v28, v28, v29

    move/from16 v0, v28

    iput v0, v9, Landroid/graphics/Rect;->bottom:I

    .line 862
    iget v0, v9, Landroid/graphics/Rect;->left:I

    move/from16 v28, v0

    invoke-virtual {v8}, Landroid/view/View;->getPaddingLeft()I

    move-result v29

    add-int v28, v28, v29

    move/from16 v0, v28

    iput v0, v9, Landroid/graphics/Rect;->left:I

    .line 863
    iget v0, v9, Landroid/graphics/Rect;->right:I

    move/from16 v28, v0

    invoke-virtual {v8}, Landroid/view/View;->getPaddingRight()I

    move-result v29

    sub-int v28, v28, v29

    move/from16 v0, v28

    iput v0, v9, Landroid/graphics/Rect;->right:I

    .line 866
    const/16 v28, 0x2

    move/from16 v0, v28

    new-array v0, v0, [I

    move-object/from16 v24, v0

    .line 867
    .local v24, "locationOnScreen":[I
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/smartadserver/android/library/ui/SASAdView$2;->this$0:Lcom/smartadserver/android/library/ui/SASAdView;

    move-object/from16 v28, v0

    move-object/from16 v0, v28

    move-object/from16 v1, v24

    invoke-virtual {v0, v1}, Lcom/smartadserver/android/library/ui/SASAdView;->getLocationOnScreen([I)V

    .line 870
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/smartadserver/android/library/ui/SASAdView$2;->this$0:Lcom/smartadserver/android/library/ui/SASAdView;

    move-object/from16 v28, v0

    invoke-virtual/range {v28 .. v28}, Lcom/smartadserver/android/library/ui/SASAdView;->getDefaultBounds()Landroid/graphics/Rect;

    move-result-object v7

    .line 871
    iget v0, v7, Landroid/graphics/Rect;->top:I

    move/from16 v28, v0

    iget v0, v9, Landroid/graphics/Rect;->top:I

    move/from16 v29, v0

    add-int v28, v28, v29

    move/from16 v0, v28

    iput v0, v7, Landroid/graphics/Rect;->top:I

    .line 872
    iget v0, v7, Landroid/graphics/Rect;->left:I

    move/from16 v28, v0

    iget v0, v9, Landroid/graphics/Rect;->left:I

    move/from16 v29, v0

    add-int v28, v28, v29

    move/from16 v0, v28

    iput v0, v7, Landroid/graphics/Rect;->left:I

    .line 874
    move-object/from16 v0, p0

    iget v10, v0, Lcom/smartadserver/android/library/ui/SASAdView$2;->val$offsetX:I

    .line 875
    .local v10, "correctedOffsetX":I
    move-object/from16 v0, p0

    iget v11, v0, Lcom/smartadserver/android/library/ui/SASAdView$2;->val$offsetY:I

    .line 879
    .local v11, "correctedOffsetY":I
    move-object/from16 v0, p0

    iget-boolean v0, v0, Lcom/smartadserver/android/library/ui/SASAdView$2;->val$useExpandPolicy:Z

    move/from16 v28, v0

    if-eqz v28, :cond_11

    .line 880
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/smartadserver/android/library/ui/SASAdView$2;->this$0:Lcom/smartadserver/android/library/ui/SASAdView;

    move-object/from16 v28, v0

    invoke-static/range {v28 .. v28}, Lcom/smartadserver/android/library/ui/SASAdView;->access$100(Lcom/smartadserver/android/library/ui/SASAdView;)I

    move-result v22

    .line 888
    .local v22, "localExpandPolicy":I
    :goto_5
    move-object/from16 v0, p0

    iget-boolean v0, v0, Lcom/smartadserver/android/library/ui/SASAdView$2;->val$allowOffscreen:Z

    move/from16 v28, v0

    if-nez v28, :cond_f

    .line 890
    const-wide/high16 v18, 0x3ff0000000000000L    # 1.0

    .line 891
    .local v18, "expandScalingFactor":D
    if-lez v14, :cond_9

    .line 892
    invoke-virtual {v9}, Landroid/graphics/Rect;->width()I

    move-result v28

    move/from16 v0, v28

    int-to-double v0, v0

    move-wide/from16 v28, v0

    int-to-double v0, v14

    move-wide/from16 v30, v0

    div-double v28, v28, v30

    move-wide/from16 v0, v18

    move-wide/from16 v2, v28

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->min(DD)D

    move-result-wide v18

    .line 894
    :cond_9
    if-lez v13, :cond_a

    .line 895
    invoke-virtual {v9}, Landroid/graphics/Rect;->height()I

    move-result v28

    move/from16 v0, v28

    int-to-double v0, v0

    move-wide/from16 v28, v0

    int-to-double v0, v13

    move-wide/from16 v30, v0

    div-double v28, v28, v30

    move-wide/from16 v0, v18

    move-wide/from16 v2, v28

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->min(DD)D

    move-result-wide v18

    .line 898
    :cond_a
    const-wide/high16 v28, 0x3ff0000000000000L    # 1.0

    cmpg-double v28, v18, v28

    if-gez v28, :cond_d

    .line 900
    if-lez v14, :cond_b

    .line 901
    int-to-double v0, v14

    move-wide/from16 v28, v0

    mul-double v28, v28, v18

    move-wide/from16 v0, v28

    double-to-int v14, v0

    .line 904
    :cond_b
    if-lez v13, :cond_c

    .line 905
    int-to-double v0, v13

    move-wide/from16 v28, v0

    mul-double v28, v28, v18

    move-wide/from16 v0, v28

    double-to-int v13, v0

    .line 908
    :cond_c
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/smartadserver/android/library/ui/SASAdView$2;->this$0:Lcom/smartadserver/android/library/ui/SASAdView;

    move-object/from16 v28, v0

    move-object/from16 v0, v28

    iget-object v0, v0, Lcom/smartadserver/android/library/ui/SASAdView;->mAdViewController:Lcom/smartadserver/android/library/controller/SASAdViewController;

    move-object/from16 v28, v0

    move-object/from16 v0, v28

    iget-object v0, v0, Lcom/smartadserver/android/library/controller/SASAdViewController;->mMRAIDController:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;

    move-object/from16 v28, v0

    const-string v29, "Resize properties are wider than max size but offscreen is not allowed => cropping"

    const/16 v30, 0x0

    invoke-virtual/range {v28 .. v30}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->fireErrorEvent(Ljava/lang/String;Ljava/lang/String;)V

    .line 912
    :cond_d
    if-lez v14, :cond_e

    .line 913
    iget v0, v7, Landroid/graphics/Rect;->left:I

    move/from16 v28, v0

    move/from16 v0, v28

    neg-int v0, v0

    move/from16 v28, v0

    move/from16 v0, v28

    invoke-static {v10, v0}, Ljava/lang/Math;->max(II)I

    move-result v10

    .line 914
    invoke-virtual {v9}, Landroid/graphics/Rect;->width()I

    move-result v28

    sub-int v28, v28, v14

    iget v0, v7, Landroid/graphics/Rect;->left:I

    move/from16 v29, v0

    sub-int v28, v28, v29

    move/from16 v0, v28

    invoke-static {v10, v0}, Ljava/lang/Math;->min(II)I

    move-result v10

    .line 916
    :cond_e
    if-lez v13, :cond_f

    .line 917
    iget v0, v7, Landroid/graphics/Rect;->top:I

    move/from16 v28, v0

    iget v0, v9, Landroid/graphics/Rect;->top:I

    move/from16 v29, v0

    sub-int v28, v28, v29

    move/from16 v0, v28

    neg-int v0, v0

    move/from16 v28, v0

    move/from16 v0, v28

    invoke-static {v11, v0}, Ljava/lang/Math;->max(II)I

    move-result v11

    .line 918
    invoke-virtual {v9}, Landroid/graphics/Rect;->height()I

    move-result v28

    iget v0, v9, Landroid/graphics/Rect;->top:I

    move/from16 v29, v0

    add-int v28, v28, v29

    sub-int v28, v28, v13

    iget v0, v7, Landroid/graphics/Rect;->top:I

    move/from16 v29, v0

    sub-int v28, v28, v29

    move/from16 v0, v28

    invoke-static {v11, v0}, Ljava/lang/Math;->min(II)I

    move-result v11

    .line 922
    .end local v18    # "expandScalingFactor":D
    :cond_f
    move-object/from16 v0, v16

    iput v14, v0, Landroid/widget/FrameLayout$LayoutParams;->width:I

    .line 923
    move-object/from16 v0, v16

    iput v13, v0, Landroid/widget/FrameLayout$LayoutParams;->height:I

    .line 926
    and-int/lit8 v28, v22, 0x2

    if-lez v28, :cond_12

    .line 927
    const/16 v17, 0x50

    .line 928
    .local v17, "gravity":I
    iget v0, v9, Landroid/graphics/Rect;->bottom:I

    move/from16 v28, v0

    iget v0, v7, Landroid/graphics/Rect;->bottom:I

    move/from16 v29, v0

    sub-int v28, v28, v29

    add-int v28, v28, v11

    move/from16 v0, v28

    move-object/from16 v1, v16

    iput v0, v1, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 936
    :goto_6
    and-int/lit8 v28, v22, 0x4

    if-gtz v28, :cond_10

    if-gez v14, :cond_13

    .line 938
    :cond_10
    or-int/lit8 v17, v17, 0x3

    .line 939
    iget v0, v7, Landroid/graphics/Rect;->left:I

    move/from16 v28, v0

    iget v0, v9, Landroid/graphics/Rect;->left:I

    move/from16 v29, v0

    sub-int v28, v28, v29

    add-int v28, v28, v10

    move/from16 v0, v28

    move-object/from16 v1, v16

    iput v0, v1, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 952
    :goto_7
    move/from16 v0, v17

    move-object/from16 v1, v16

    iput v0, v1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 954
    if-eqz v25, :cond_15

    .line 955
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/smartadserver/android/library/ui/SASAdView$2;->this$0:Lcom/smartadserver/android/library/ui/SASAdView;

    move-object/from16 v28, v0

    move-object/from16 v0, v28

    move-object/from16 v1, v16

    invoke-static {v0, v1}, Lcom/smartadserver/android/library/ui/SASAdView;->access$202(Lcom/smartadserver/android/library/ui/SASAdView;Landroid/view/ViewGroup$LayoutParams;)Landroid/view/ViewGroup$LayoutParams;

    goto/16 :goto_3

    .line 883
    .end local v17    # "gravity":I
    .end local v22    # "localExpandPolicy":I
    :cond_11
    const/16 v22, 0x5

    .restart local v22    # "localExpandPolicy":I
    goto/16 :goto_5

    .line 931
    :cond_12
    const/16 v17, 0x30

    .line 932
    .restart local v17    # "gravity":I
    iget v0, v7, Landroid/graphics/Rect;->top:I

    move/from16 v28, v0

    iget v0, v9, Landroid/graphics/Rect;->top:I

    move/from16 v29, v0

    sub-int v28, v28, v29

    add-int v28, v28, v11

    move/from16 v0, v28

    move-object/from16 v1, v16

    iput v0, v1, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    goto :goto_6

    .line 942
    :cond_13
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/smartadserver/android/library/ui/SASAdView$2;->this$0:Lcom/smartadserver/android/library/ui/SASAdView;

    move-object/from16 v28, v0

    invoke-static/range {v28 .. v28}, Lcom/smartadserver/android/library/ui/SASAdView;->access$100(Lcom/smartadserver/android/library/ui/SASAdView;)I

    move-result v28

    and-int/lit8 v28, v28, 0x10

    if-lez v28, :cond_14

    .line 943
    or-int/lit8 v17, v17, 0x5

    .line 944
    iget v0, v9, Landroid/graphics/Rect;->right:I

    move/from16 v28, v0

    iget v0, v7, Landroid/graphics/Rect;->right:I

    move/from16 v29, v0

    sub-int v28, v28, v29

    add-int v28, v28, v10

    move/from16 v0, v28

    move-object/from16 v1, v16

    iput v0, v1, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    goto :goto_7

    .line 948
    :cond_14
    or-int/lit8 v17, v17, 0x3

    .line 949
    invoke-virtual {v7}, Landroid/graphics/Rect;->centerX()I

    move-result v28

    div-int/lit8 v29, v14, 0x2

    sub-int v28, v28, v29

    iget v0, v9, Landroid/graphics/Rect;->left:I

    move/from16 v29, v0

    move/from16 v0, v29

    neg-int v0, v0

    move/from16 v29, v0

    sub-int v28, v28, v29

    add-int v28, v28, v10

    move/from16 v0, v28

    move-object/from16 v1, v16

    iput v0, v1, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    goto :goto_7

    .line 958
    :cond_15
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/smartadserver/android/library/ui/SASAdView$2;->this$0:Lcom/smartadserver/android/library/ui/SASAdView;

    move-object/from16 v28, v0

    invoke-static/range {v28 .. v28}, Lcom/smartadserver/android/library/ui/SASAdView;->access$200(Lcom/smartadserver/android/library/ui/SASAdView;)Landroid/view/ViewGroup$LayoutParams;

    move-result-object v28

    move-object/from16 v0, v16

    iget v0, v0, Landroid/widget/FrameLayout$LayoutParams;->height:I

    move/from16 v29, v0

    move/from16 v0, v29

    move-object/from16 v1, v28

    iput v0, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 959
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/smartadserver/android/library/ui/SASAdView$2;->this$0:Lcom/smartadserver/android/library/ui/SASAdView;

    move-object/from16 v28, v0

    invoke-static/range {v28 .. v28}, Lcom/smartadserver/android/library/ui/SASAdView;->access$200(Lcom/smartadserver/android/library/ui/SASAdView;)Landroid/view/ViewGroup$LayoutParams;

    move-result-object v28

    move-object/from16 v0, v16

    iget v0, v0, Landroid/widget/FrameLayout$LayoutParams;->width:I

    move/from16 v29, v0

    move/from16 v0, v29

    move-object/from16 v1, v28

    iput v0, v1, Landroid/view/ViewGroup$LayoutParams;->width:I

    goto/16 :goto_3

    .line 975
    .end local v7    # "adViewRect":Landroid/graphics/Rect;
    .end local v9    # "contentViewRect":Landroid/graphics/Rect;
    .end local v10    # "correctedOffsetX":I
    .end local v11    # "correctedOffsetY":I
    .end local v17    # "gravity":I
    .end local v22    # "localExpandPolicy":I
    .end local v24    # "locationOnScreen":[I
    :cond_16
    const/16 v26, 0x0

    .line 976
    .local v26, "paddingTop":I
    const/16 v28, 0x2

    move/from16 v0, v28

    new-array v0, v0, [I

    move-object/from16 v24, v0

    .line 977
    .restart local v24    # "locationOnScreen":[I
    move-object/from16 v0, v24

    invoke-virtual {v8, v0}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 978
    const/16 v28, 0x1

    aget v28, v24, v28

    if-nez v28, :cond_17

    move-object/from16 v0, p0

    iget-boolean v0, v0, Lcom/smartadserver/android/library/ui/SASAdView$2;->val$useExpandPolicy:Z

    move/from16 v28, v0

    if-eqz v28, :cond_17

    .line 980
    new-instance v27, Landroid/graphics/Rect;

    invoke-direct/range {v27 .. v27}, Landroid/graphics/Rect;-><init>()V

    .line 981
    .local v27, "r":Landroid/graphics/Rect;
    move-object/from16 v0, v27

    invoke-virtual {v8, v0}, Landroid/view/View;->getWindowVisibleDisplayFrame(Landroid/graphics/Rect;)V

    .line 982
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/smartadserver/android/library/ui/SASAdView$2;->this$0:Lcom/smartadserver/android/library/ui/SASAdView;

    move-object/from16 v28, v0

    move-object/from16 v0, v28

    move-object/from16 v1, v24

    invoke-virtual {v0, v1}, Lcom/smartadserver/android/library/ui/SASAdView;->getLocationOnScreen([I)V

    .line 983
    move-object/from16 v0, v27

    iget v0, v0, Landroid/graphics/Rect;->top:I

    move/from16 v26, v0

    .line 985
    .end local v27    # "r":Landroid/graphics/Rect;
    :cond_17
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/smartadserver/android/library/ui/SASAdView$2;->this$0:Lcom/smartadserver/android/library/ui/SASAdView;

    move-object/from16 v28, v0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    move-object/from16 v0, v28

    move/from16 v1, v29

    move/from16 v2, v26

    move/from16 v3, v30

    move/from16 v4, v31

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/smartadserver/android/library/ui/SASAdView;->setPadding(IIII)V

    .line 989
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/smartadserver/android/library/ui/SASAdView$2;->this$0:Lcom/smartadserver/android/library/ui/SASAdView;

    move-object/from16 v28, v0

    invoke-virtual/range {v28 .. v28}, Lcom/smartadserver/android/library/ui/SASAdView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v6

    .line 990
    .local v6, "adViewParams":Landroid/view/ViewGroup$LayoutParams;
    new-instance v12, Landroid/widget/RelativeLayout$LayoutParams;

    iget v0, v6, Landroid/view/ViewGroup$LayoutParams;->width:I

    move/from16 v28, v0

    iget v0, v6, Landroid/view/ViewGroup$LayoutParams;->height:I

    move/from16 v29, v0

    move/from16 v0, v28

    move/from16 v1, v29

    invoke-direct {v12, v0, v1}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    .line 992
    .local v12, "currentLayoutParams":Landroid/view/ViewGroup$LayoutParams;
    if-eqz v25, :cond_18

    .line 993
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/smartadserver/android/library/ui/SASAdView$2;->this$0:Lcom/smartadserver/android/library/ui/SASAdView;

    move-object/from16 v28, v0

    move-object/from16 v0, v28

    move-object/from16 v1, v16

    invoke-virtual {v0, v1}, Lcom/smartadserver/android/library/ui/SASAdView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 996
    :cond_18
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/smartadserver/android/library/ui/SASAdView$2;->val$url:Ljava/lang/String;

    move-object/from16 v28, v0

    if-eqz v28, :cond_1a

    .line 997
    if-eqz v25, :cond_19

    .line 998
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/smartadserver/android/library/ui/SASAdView$2;->this$0:Lcom/smartadserver/android/library/ui/SASAdView;

    move-object/from16 v28, v0

    move-object/from16 v0, v28

    iget-object v0, v0, Lcom/smartadserver/android/library/ui/SASAdView;->mWebView:Lcom/smartadserver/android/library/ui/SASWebView;

    move-object/from16 v28, v0

    move-object/from16 v0, v28

    invoke-virtual {v0, v12}, Lcom/smartadserver/android/library/ui/SASWebView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 999
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/smartadserver/android/library/ui/SASAdView$2;->this$0:Lcom/smartadserver/android/library/ui/SASAdView;

    move-object/from16 v28, v0

    move-object/from16 v0, v28

    iget-object v0, v0, Lcom/smartadserver/android/library/ui/SASAdView;->mSecondaryWebView:Lcom/smartadserver/android/library/ui/SASWebView;

    move-object/from16 v28, v0

    const/16 v29, 0x0

    invoke-virtual/range {v28 .. v29}, Lcom/smartadserver/android/library/ui/SASWebView;->setVisibility(I)V

    .line 1003
    :cond_19
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/smartadserver/android/library/ui/SASAdView$2;->this$0:Lcom/smartadserver/android/library/ui/SASAdView;

    move-object/from16 v28, v0

    move-object/from16 v0, v28

    iget-object v0, v0, Lcom/smartadserver/android/library/ui/SASAdView;->mSecondaryWebView:Lcom/smartadserver/android/library/ui/SASWebView;

    move-object/from16 v28, v0

    invoke-virtual/range {v28 .. v28}, Lcom/smartadserver/android/library/ui/SASWebView;->isInAppBrowserMode()Z

    move-result v28

    if-nez v28, :cond_1c

    .line 1005
    :try_start_0
    new-instance v23, Ljava/net/URL;

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/smartadserver/android/library/ui/SASAdView$2;->val$url:Ljava/lang/String;

    move-object/from16 v28, v0

    move-object/from16 v0, v23

    move-object/from16 v1, v28

    invoke-direct {v0, v1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 1006
    .local v23, "localURL":Ljava/net/URL;
    new-instance v20, Lcom/smartadserver/android/library/ui/SASAdView$2$1;

    move-object/from16 v0, v20

    move-object/from16 v1, p0

    move-object/from16 v2, v23

    invoke-direct {v0, v1, v2}, Lcom/smartadserver/android/library/ui/SASAdView$2$1;-><init>(Lcom/smartadserver/android/library/ui/SASAdView$2;Ljava/net/URL;)V

    .line 1024
    .local v20, "htmlThread":Ljava/lang/Thread;
    invoke-virtual/range {v20 .. v20}, Ljava/lang/Thread;->start()V
    :try_end_0
    .catch Ljava/net/MalformedURLException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1035
    .end local v20    # "htmlThread":Ljava/lang/Thread;
    .end local v23    # "localURL":Ljava/net/URL;
    :cond_1a
    :goto_8
    move-object/from16 v0, p0

    iget-boolean v0, v0, Lcom/smartadserver/android/library/ui/SASAdView$2;->val$isModal:Z

    move/from16 v28, v0

    if-eqz v28, :cond_1b

    .line 1036
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/smartadserver/android/library/ui/SASAdView$2;->this$0:Lcom/smartadserver/android/library/ui/SASAdView;

    move-object/from16 v28, v0

    invoke-static/range {v28 .. v28}, Lcom/smartadserver/android/library/ui/SASAdView;->access$400(Lcom/smartadserver/android/library/ui/SASAdView;)Landroid/view/View;

    move-result-object v28

    const/16 v29, 0x0

    invoke-virtual/range {v28 .. v29}, Landroid/view/View;->setVisibility(I)V

    .line 1043
    :cond_1b
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/smartadserver/android/library/ui/SASAdView$2;->this$0:Lcom/smartadserver/android/library/ui/SASAdView;

    move-object/from16 v28, v0

    new-instance v29, Lcom/smartadserver/android/library/ui/SASAdView$2$2;

    move-object/from16 v0, v29

    move-object/from16 v1, p0

    invoke-direct {v0, v1}, Lcom/smartadserver/android/library/ui/SASAdView$2$2;-><init>(Lcom/smartadserver/android/library/ui/SASAdView$2;)V

    invoke-virtual/range {v28 .. v29}, Lcom/smartadserver/android/library/ui/SASAdView;->post(Ljava/lang/Runnable;)Z

    goto/16 :goto_4

    .line 1026
    :catch_0
    move-exception v15

    .line 1027
    .local v15, "e":Ljava/net/MalformedURLException;
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/smartadserver/android/library/ui/SASAdView$2;->this$0:Lcom/smartadserver/android/library/ui/SASAdView;

    move-object/from16 v28, v0

    move-object/from16 v0, v28

    iget-object v0, v0, Lcom/smartadserver/android/library/ui/SASAdView;->mSecondaryWebView:Lcom/smartadserver/android/library/ui/SASWebView;

    move-object/from16 v28, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/smartadserver/android/library/ui/SASAdView$2;->val$url:Ljava/lang/String;

    move-object/from16 v29, v0

    invoke-virtual/range {v28 .. v29}, Lcom/smartadserver/android/library/ui/SASWebView;->loadUrl(Ljava/lang/String;)V

    goto :goto_8

    .line 1030
    .end local v15    # "e":Ljava/net/MalformedURLException;
    :cond_1c
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/smartadserver/android/library/ui/SASAdView$2;->this$0:Lcom/smartadserver/android/library/ui/SASAdView;

    move-object/from16 v28, v0

    move-object/from16 v0, v28

    iget-object v0, v0, Lcom/smartadserver/android/library/ui/SASAdView;->mSecondaryWebView:Lcom/smartadserver/android/library/ui/SASWebView;

    move-object/from16 v28, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/smartadserver/android/library/ui/SASAdView$2;->val$url:Ljava/lang/String;

    move-object/from16 v29, v0

    invoke-virtual/range {v28 .. v29}, Lcom/smartadserver/android/library/ui/SASWebView;->loadUrl(Ljava/lang/String;)V

    goto :goto_8
.end method
