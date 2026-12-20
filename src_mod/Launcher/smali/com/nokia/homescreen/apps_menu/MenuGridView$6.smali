.class Lcom/nokia/homescreen/apps_menu/MenuGridView$6;
.super Landroid/os/Handler;
.source "MenuGridView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/nokia/homescreen/apps_menu/MenuGridView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final mInterpolator:Landroid/view/animation/DecelerateInterpolator;

.field private final mStartPos:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray",
            "<",
            "Landroid/graphics/Point;",
            ">;"
        }
    .end annotation
.end field

.field private mStartTime:J

.field final synthetic this$0:Lcom/nokia/homescreen/apps_menu/MenuGridView;


# direct methods
.method constructor <init>(Lcom/nokia/homescreen/apps_menu/MenuGridView;)V
    .locals 2

    .prologue
    .line 848
    iput-object p1, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$6;->this$0:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    new-instance v0, Landroid/view/animation/DecelerateInterpolator;

    const/high16 v1, 0x40000000    # 2.0f

    invoke-direct {v0, v1}, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V

    iput-object v0, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$6;->mInterpolator:Landroid/view/animation/DecelerateInterpolator;

    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$6;->mStartPos:Landroid/util/SparseArray;

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$6;->mStartTime:J

    return-void
.end method


# virtual methods
.method public reset()V
    .locals 2

    .prologue
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$6;->mStartTime:J

    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$6;->mStartPos:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->clear()V

    return-void
.end method

.method public handleMessage(Landroid/os/Message;)V
    .locals 16
    .param p1, "msg"    # Landroid/os/Message;

    .prologue
    .line 851
    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/nokia/homescreen/apps_menu/MenuGridView$6;->this$0:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    invoke-virtual {v12}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3

    .line 852
    .local v3, "size":I
    iget-wide v11, v0, Lcom/nokia/homescreen/apps_menu/MenuGridView$6;->mStartTime:J

    const-wide/16 v13, 0x0

    cmp-long v11, v11, v13

    if-nez v11, :cond_init_done

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v11

    iput-wide v11, v0, Lcom/nokia/homescreen/apps_menu/MenuGridView$6;->mStartTime:J

    iget-object v11, v0, Lcom/nokia/homescreen/apps_menu/MenuGridView$6;->mStartPos:Landroid/util/SparseArray;

    invoke-virtual {v11}, Landroid/util/SparseArray;->clear()V

    const/4 v4, 0x0

    :goto_capture
    if-ge v4, v3, :cond_init_done

    iget-object v12, v0, Lcom/nokia/homescreen/apps_menu/MenuGridView$6;->this$0:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    invoke-virtual {v12, v4}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;

    if-eqz v5, :cond_next_capture

    invoke-virtual {v5}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v6

    check-cast v6, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-virtual {v5}, Lcom/nokia/homescreen/views/ContentItemView;->getTag()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    if-eqz v6, :cond_next_capture

    if-eqz v7, :cond_next_capture

    iget-object v11, v0, Lcom/nokia/homescreen/apps_menu/MenuGridView$6;->mStartPos:Landroid/util/SparseArray;

    iget v12, v7, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->id:I

    new-instance v13, Landroid/graphics/Point;

    iget v14, v6, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    iget v9, v6, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    invoke-direct {v13, v14, v9}, Landroid/graphics/Point;-><init>(II)V

    invoke-virtual {v11, v12, v13}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    :cond_next_capture
    add-int/lit8 v4, v4, 0x1

    goto :goto_capture

    :cond_init_done
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v11

    iget-wide v13, v0, Lcom/nokia/homescreen/apps_menu/MenuGridView$6;->mStartTime:J

    sub-long/2addr v11, v13

    const-wide/16 v13, 0x8c

    cmp-long v9, v11, v13

    if-ltz v9, :cond_running

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v1, 0x0

    goto :goto_interp_ready

    :cond_running
    long-to-float v2, v11

    const/high16 v9, 0x430c0000    # 140.0f

    div-float/2addr v2, v9

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-static {v2, v9}, Ljava/lang/Math;->min(FF)F

    move-result v2

    const/4 v9, 0x0

    invoke-static {v2, v9}, Ljava/lang/Math;->max(FF)F

    move-result v2

    iget-object v9, v0, Lcom/nokia/homescreen/apps_menu/MenuGridView$6;->mInterpolator:Landroid/view/animation/DecelerateInterpolator;

    invoke-virtual {v9, v2}, Landroid/view/animation/DecelerateInterpolator;->getInterpolation(F)F

    move-result v2

    const/4 v1, 0x1

    :goto_interp_ready
    const/4 v14, 0x0

    const/4 v4, 0x0

    .local v4, "n":I
    :goto_0
    if-ge v4, v3, :cond_5

    .line 855
    iget-object v12, v0, Lcom/nokia/homescreen/apps_menu/MenuGridView$6;->this$0:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    invoke-virtual {v12, v4}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;

    .line 856
    .local v5, "item":Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;
    if-eqz v5, :cond_2

    .line 857
    invoke-virtual {v5}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v6

    check-cast v6, Landroid/widget/RelativeLayout$LayoutParams;

    .line 860
    .local v6, "lp":Landroid/widget/RelativeLayout$LayoutParams;
    invoke-virtual {v5}, Lcom/nokia/homescreen/views/ContentItemView;->getTag()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    .line 861
    .local v7, "data":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    if-eqz v6, :cond_2

    if-eqz v7, :cond_2

    iget-object v12, v0, Lcom/nokia/homescreen/apps_menu/MenuGridView$6;->this$0:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    invoke-static {v12}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->access$2800(Lcom/nokia/homescreen/apps_menu/MenuGridView;)Landroid/util/SparseArray;

    move-result-object v12

    iget v13, v7, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->id:I

    invoke-virtual {v12, v13}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/graphics/Point;

    .line 862
    .local v8, "dest":Landroid/graphics/Point;
    if-eqz v8, :cond_2

    iget-object v12, v0, Lcom/nokia/homescreen/apps_menu/MenuGridView$6;->mStartPos:Landroid/util/SparseArray;

    iget v13, v7, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->id:I

    invoke-virtual {v12, v13}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/graphics/Point;

    if-eqz v7, :cond_no_start

    iget v9, v7, Landroid/graphics/Point;->x:I

    iget v10, v8, Landroid/graphics/Point;->x:I

    if-ne v9, v10, :cond_needs_move

    iget v9, v7, Landroid/graphics/Point;->y:I

    iget v10, v8, Landroid/graphics/Point;->y:I

    if-eq v9, v10, :cond_check_cur

    :cond_needs_move
    const/4 v14, 0x1

    :cond_check_cur
    iget v9, v8, Landroid/graphics/Point;->x:I

    iget v10, v7, Landroid/graphics/Point;->x:I

    sub-int/2addr v9, v10

    int-to-float v9, v9

    mul-float/2addr v9, v2

    int-to-float v10, v10

    add-float/2addr v9, v10

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v9

    iget v10, v8, Landroid/graphics/Point;->y:I

    iget v11, v7, Landroid/graphics/Point;->y:I

    sub-int/2addr v10, v11

    int-to-float v10, v10

    mul-float/2addr v10, v2

    int-to-float v11, v11

    add-float/2addr v10, v11

    invoke-static {v10}, Ljava/lang/Math;->round(F)I

    move-result v10

    goto :goto_apply

    :cond_no_start
    iget v9, v8, Landroid/graphics/Point;->x:I

    iget v10, v8, Landroid/graphics/Point;->y:I

    :goto_apply
    iget v11, v6, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    if-ne v11, v9, :cond_set_margins

    iget v11, v6, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    if-eq v11, v10, :cond_2

    :cond_set_margins
    const/4 v11, 0x0

    const/4 v12, 0x0

    invoke-virtual {v6, v9, v10, v11, v12}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    .line 868
    invoke-virtual {v5, v6}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 854
    .end local v6    # "lp":Landroid/widget/RelativeLayout$LayoutParams;
    .end local v7    # "data":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    .end local v8    # "dest":Landroid/graphics/Point;
    :cond_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 877
    .end local v5    # "item":Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;
    :cond_5
    if-nez v14, :cond_check_active

    const/4 v1, 0x0

    :cond_check_active
    if-nez v1, :cond_8

    const-wide/16 v11, 0x0

    iput-wide v11, v0, Lcom/nokia/homescreen/apps_menu/MenuGridView$6;->mStartTime:J

    iget-object v11, v0, Lcom/nokia/homescreen/apps_menu/MenuGridView$6;->mStartPos:Landroid/util/SparseArray;

    invoke-virtual {v11}, Landroid/util/SparseArray;->clear()V

    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/nokia/homescreen/apps_menu/MenuGridView$6;->this$0:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    invoke-static {v12}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->access$2900(Lcom/nokia/homescreen/apps_menu/MenuGridView;)Ljava/util/Timer;

    move-result-object v12

    if-eqz v12, :cond_8

    .line 878
    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/nokia/homescreen/apps_menu/MenuGridView$6;->this$0:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    invoke-static {v12}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->access$2900(Lcom/nokia/homescreen/apps_menu/MenuGridView;)Ljava/util/Timer;

    move-result-object v12

    invoke-virtual {v12}, Ljava/util/Timer;->cancel()V

    .line 879
    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/nokia/homescreen/apps_menu/MenuGridView$6;->this$0:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    const/4 v13, 0x0

    invoke-static {v12, v13}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->access$2902(Lcom/nokia/homescreen/apps_menu/MenuGridView;Ljava/util/Timer;)Ljava/util/Timer;

    .line 880
    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/nokia/homescreen/apps_menu/MenuGridView$6;->this$0:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    invoke-static {v12}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->access$600(Lcom/nokia/homescreen/apps_menu/MenuGridView;)Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    move-result-object v12

    if-eqz v12, :cond_8

    .line 881
    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/nokia/homescreen/apps_menu/MenuGridView$6;->this$0:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/nokia/homescreen/apps_menu/MenuGridView$6;->this$0:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    invoke-static {v13}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->access$600(Lcom/nokia/homescreen/apps_menu/MenuGridView;)Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    move-result-object v13

    iget v13, v13, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->id:I

    invoke-virtual {v12, v13}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->getItemView(I)Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;

    move-result-object v5

    .line 882
    .restart local v5    # "item":Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;
    if-eqz v5, :cond_7

    .line 883
    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/nokia/homescreen/apps_menu/MenuGridView$6;->this$0:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    invoke-static {v12}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->access$600(Lcom/nokia/homescreen/apps_menu/MenuGridView;)Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    move-result-object v12

    iget v12, v12, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->height:I

    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/nokia/homescreen/apps_menu/MenuGridView$6;->this$0:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    invoke-static {v13}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->access$3000(Lcom/nokia/homescreen/apps_menu/MenuGridView;)I

    move-result v13

    mul-int v4, v12, v13

    .line 884
    .local v4, "height":I
    invoke-virtual {v5}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->isActive()Z

    move-result v12

    if-eqz v12, :cond_6

    .line 885
    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/nokia/homescreen/apps_menu/MenuGridView$6;->this$0:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    invoke-static {v12}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->access$300(Lcom/nokia/homescreen/apps_menu/MenuGridView;)I

    move-result v12

    add-int/2addr v4, v12

    .line 887
    :cond_6
    new-instance v7, Landroid/graphics/Rect;

    const/4 v12, 0x0

    const/4 v13, 0x0

    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/nokia/homescreen/apps_menu/MenuGridView$6;->this$0:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    invoke-static {v14}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->access$600(Lcom/nokia/homescreen/apps_menu/MenuGridView;)Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    move-result-object v14

    iget v14, v14, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->width:I

    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/nokia/homescreen/apps_menu/MenuGridView$6;->this$0:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    invoke-static {v15}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->access$3100(Lcom/nokia/homescreen/apps_menu/MenuGridView;)I

    move-result v15

    mul-int/2addr v14, v15

    invoke-direct {v7, v12, v13, v14, v4}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 888
    .local v7, "mTempRect":Landroid/graphics/Rect;
    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/nokia/homescreen/apps_menu/MenuGridView$6;->this$0:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    invoke-static {v12}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->access$500(Lcom/nokia/homescreen/apps_menu/MenuGridView;)Lcom/nokia/homescreen/views/CustomScrollView;

    move-result-object v12

    const/4 v13, 0x0

    invoke-virtual {v12, v5, v7, v13}, Landroid/widget/ScrollView;->requestChildRectangleOnScreen(Landroid/view/View;Landroid/graphics/Rect;Z)Z

    .line 890
    .end local v4    # "height":I
    .end local v7    # "mTempRect":Landroid/graphics/Rect;
    :cond_7
    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/nokia/homescreen/apps_menu/MenuGridView$6;->this$0:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    const/4 v13, 0x0

    invoke-static {v12, v13}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->access$602(Lcom/nokia/homescreen/apps_menu/MenuGridView;Lcom/nokia/homescreen/apps_menu/items/ItemStructure;)Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    .line 893
    .end local v5    # "item":Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;
    :cond_8
    return-void
.end method
