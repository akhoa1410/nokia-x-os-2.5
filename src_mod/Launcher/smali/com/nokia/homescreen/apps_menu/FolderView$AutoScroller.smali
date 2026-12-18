.class final Lcom/nokia/homescreen/apps_menu/FolderView$AutoScroller;
.super Landroid/os/Handler;
.source "FolderView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/nokia/homescreen/apps_menu/FolderView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "AutoScroller"
.end annotation


# instance fields
.field private mAutoScrolledChange:I

.field private mDown:Z

.field private mGridScrolled:I

.field private mStepsTaken:I

.field final synthetic this$0:Lcom/nokia/homescreen/apps_menu/FolderView;


# direct methods
.method public constructor <init>(Lcom/nokia/homescreen/apps_menu/FolderView;)V
    .locals 0

    .prologue
    .line 840
    iput-object p1, p0, Lcom/nokia/homescreen/apps_menu/FolderView$AutoScroller;->this$0:Lcom/nokia/homescreen/apps_menu/FolderView;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    .line 841
    return-void
.end method

.method private doScrollStep()V
    .locals 7

    .prologue
    const/4 v6, 0x0

    .line 875
    iget-object v4, p0, Lcom/nokia/homescreen/apps_menu/FolderView$AutoScroller;->this$0:Lcom/nokia/homescreen/apps_menu/FolderView;

    invoke-static {v4}, Lcom/nokia/homescreen/apps_menu/FolderView;->access$300(Lcom/nokia/homescreen/apps_menu/FolderView;)Lcom/nokia/homescreen/apps_menu/items/AppsMenuWidget;

    move-result-object v4

    if-eqz v4, :cond_2

    .line 876
    iget-object v4, p0, Lcom/nokia/homescreen/apps_menu/FolderView$AutoScroller;->this$0:Lcom/nokia/homescreen/apps_menu/FolderView;

    invoke-static {v4}, Lcom/nokia/homescreen/apps_menu/FolderView;->access$300(Lcom/nokia/homescreen/apps_menu/FolderView;)Lcom/nokia/homescreen/apps_menu/items/AppsMenuWidget;

    move-result-object v4

    invoke-virtual {v4}, Lcom/nokia/homescreen/views/ContentItemView;->getTag()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    .line 877
    .local v1, "desc":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    const/4 v3, 0x5

    .line 878
    .local v3, "scrollStep":I
    iget v4, p0, Lcom/nokia/homescreen/apps_menu/FolderView$AutoScroller;->mStepsTaken:I

    add-int/lit8 v4, v4, 0x1

    iput v4, p0, Lcom/nokia/homescreen/apps_menu/FolderView$AutoScroller;->mStepsTaken:I

    .line 879
    iget-object v4, p0, Lcom/nokia/homescreen/apps_menu/FolderView$AutoScroller;->this$0:Lcom/nokia/homescreen/apps_menu/FolderView;

    invoke-static {v4}, Lcom/nokia/homescreen/apps_menu/FolderView;->access$400(Lcom/nokia/homescreen/apps_menu/FolderView;)I

    move-result v4

    add-int/lit8 v0, v4, 0x5

    .line 880
    .local v0, "change":I
    iget-boolean v4, p0, Lcom/nokia/homescreen/apps_menu/FolderView$AutoScroller;->mDown:Z

    if-eqz v4, :cond_3

    .line 881
    iget-object v4, p0, Lcom/nokia/homescreen/apps_menu/FolderView$AutoScroller;->this$0:Lcom/nokia/homescreen/apps_menu/FolderView;

    invoke-static {v4}, Lcom/nokia/homescreen/apps_menu/FolderView;->access$300(Lcom/nokia/homescreen/apps_menu/FolderView;)Lcom/nokia/homescreen/apps_menu/items/AppsMenuWidget;

    move-result-object v4

    const/4 v5, 0x4

    invoke-virtual {v4, v5, v0}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuWidget;->resizing(II)I

    move-result v2

    .line 882
    .local v2, "realChange":I
    if-ge v2, v0, :cond_0

    .line 883
    iget-object v4, p0, Lcom/nokia/homescreen/apps_menu/FolderView$AutoScroller;->this$0:Lcom/nokia/homescreen/apps_menu/FolderView;

    invoke-static {v4}, Lcom/nokia/homescreen/apps_menu/FolderView;->access$400(Lcom/nokia/homescreen/apps_menu/FolderView;)I

    move-result v4

    sub-int v3, v4, v2

    .line 884
    move v0, v2

    .line 886
    :cond_0
    iget-object v4, p0, Lcom/nokia/homescreen/apps_menu/FolderView$AutoScroller;->this$0:Lcom/nokia/homescreen/apps_menu/FolderView;

    invoke-static {v4}, Lcom/nokia/homescreen/apps_menu/FolderView;->access$400(Lcom/nokia/homescreen/apps_menu/FolderView;)I

    move-result v4

    if-le v0, v4, :cond_1

    .line 887
    iget v4, p0, Lcom/nokia/homescreen/apps_menu/FolderView$AutoScroller;->mGridScrolled:I

    iget-object v5, p0, Lcom/nokia/homescreen/apps_menu/FolderView$AutoScroller;->this$0:Lcom/nokia/homescreen/apps_menu/FolderView;

    invoke-static {v5}, Lcom/nokia/homescreen/apps_menu/FolderView;->access$500(Lcom/nokia/homescreen/apps_menu/FolderView;)Lcom/nokia/homescreen/apps_menu/MenuGridView;

    move-result-object v5

    invoke-virtual {v5, v1, v3}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->resizeScroll(Lcom/nokia/homescreen/apps_menu/items/ItemStructure;I)I

    move-result v5

    add-int/2addr v4, v5

    iput v4, p0, Lcom/nokia/homescreen/apps_menu/FolderView$AutoScroller;->mGridScrolled:I

    .line 888
    iget v4, p0, Lcom/nokia/homescreen/apps_menu/FolderView$AutoScroller;->mAutoScrolledChange:I

    add-int/2addr v4, v3

    iput v4, p0, Lcom/nokia/homescreen/apps_menu/FolderView$AutoScroller;->mAutoScrolledChange:I

    .line 903
    :cond_1
    :goto_0
    iget-object v4, p0, Lcom/nokia/homescreen/apps_menu/FolderView$AutoScroller;->this$0:Lcom/nokia/homescreen/apps_menu/FolderView;

    invoke-static {v4, v0}, Lcom/nokia/homescreen/apps_menu/FolderView;->access$402(Lcom/nokia/homescreen/apps_menu/FolderView;I)I

    .line 904
    const-wide/16 v4, 0xa

    invoke-virtual {p0, v6, v4, v5}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    .line 906
    .end local v0    # "change":I
    .end local v1    # "desc":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    .end local v2    # "realChange":I
    .end local v3    # "scrollStep":I
    :cond_2
    return-void

    .line 891
    .restart local v0    # "change":I
    .restart local v1    # "desc":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    .restart local v3    # "scrollStep":I
    :cond_3
    const/4 v3, -0x5

    .line 892
    iget-object v4, p0, Lcom/nokia/homescreen/apps_menu/FolderView$AutoScroller;->this$0:Lcom/nokia/homescreen/apps_menu/FolderView;

    invoke-static {v4}, Lcom/nokia/homescreen/apps_menu/FolderView;->access$300(Lcom/nokia/homescreen/apps_menu/FolderView;)Lcom/nokia/homescreen/apps_menu/items/AppsMenuWidget;

    move-result-object v4

    const/4 v5, 0x3

    invoke-virtual {v4, v5, v0}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuWidget;->resizing(II)I

    move-result v2

    .line 893
    .restart local v2    # "realChange":I
    if-ge v2, v0, :cond_4

    .line 894
    sub-int v4, v0, v2

    neg-int v3, v4

    .line 895
    move v0, v2

    .line 897
    :cond_4
    iget-object v4, p0, Lcom/nokia/homescreen/apps_menu/FolderView$AutoScroller;->this$0:Lcom/nokia/homescreen/apps_menu/FolderView;

    invoke-static {v4}, Lcom/nokia/homescreen/apps_menu/FolderView;->access$400(Lcom/nokia/homescreen/apps_menu/FolderView;)I

    move-result v4

    if-le v0, v4, :cond_1

    .line 898
    iget v4, p0, Lcom/nokia/homescreen/apps_menu/FolderView$AutoScroller;->mGridScrolled:I

    iget-object v5, p0, Lcom/nokia/homescreen/apps_menu/FolderView$AutoScroller;->this$0:Lcom/nokia/homescreen/apps_menu/FolderView;

    invoke-static {v5}, Lcom/nokia/homescreen/apps_menu/FolderView;->access$500(Lcom/nokia/homescreen/apps_menu/FolderView;)Lcom/nokia/homescreen/apps_menu/MenuGridView;

    move-result-object v5

    invoke-virtual {v5, v1, v3}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->resizeScroll(Lcom/nokia/homescreen/apps_menu/items/ItemStructure;I)I

    move-result v5

    add-int/2addr v4, v5

    iput v4, p0, Lcom/nokia/homescreen/apps_menu/FolderView$AutoScroller;->mGridScrolled:I

    .line 899
    iget-object v4, p0, Lcom/nokia/homescreen/apps_menu/FolderView$AutoScroller;->this$0:Lcom/nokia/homescreen/apps_menu/FolderView;

    invoke-static {v4}, Lcom/nokia/homescreen/apps_menu/FolderView;->access$500(Lcom/nokia/homescreen/apps_menu/FolderView;)Lcom/nokia/homescreen/apps_menu/MenuGridView;

    move-result-object v4

    invoke-virtual {v4, v1, v6, v2}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->changePos(Lcom/nokia/homescreen/apps_menu/items/ItemStructure;II)V

    .line 900
    iget v4, p0, Lcom/nokia/homescreen/apps_menu/FolderView$AutoScroller;->mAutoScrolledChange:I

    add-int/2addr v4, v3

    iput v4, p0, Lcom/nokia/homescreen/apps_menu/FolderView$AutoScroller;->mAutoScrolledChange:I

    goto :goto_0
.end method


# virtual methods
.method public getAutoScrolledChange()I
    .locals 1

    .prologue
    .line 856
    iget v0, p0, Lcom/nokia/homescreen/apps_menu/FolderView$AutoScroller;->mAutoScrolledChange:I

    return v0
.end method

.method public getGridScrolledChange()I
    .locals 1

    .prologue
    .line 860
    iget v0, p0, Lcom/nokia/homescreen/apps_menu/FolderView$AutoScroller;->mGridScrolled:I

    return v0
.end method

.method public handleMessage(Landroid/os/Message;)V
    .locals 1
    .param p1, "msg"    # Landroid/os/Message;

    .prologue
    .line 845
    iget v0, p1, Landroid/os/Message;->what:I

    packed-switch v0, :pswitch_data_0

    .line 851
    invoke-super {p0, p1}, Landroid/os/Handler;->handleMessage(Landroid/os/Message;)V

    .line 853
    :goto_0
    return-void

    .line 847
    :pswitch_0
    invoke-direct {p0}, Lcom/nokia/homescreen/apps_menu/FolderView$AutoScroller;->doScrollStep()V

    goto :goto_0

    .line 845
    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public start(Z)V
    .locals 1
    .param p1, "down"    # Z

    .prologue
    const/4 v0, 0x0

    .line 864
    iput-boolean p1, p0, Lcom/nokia/homescreen/apps_menu/FolderView$AutoScroller;->mDown:Z

    .line 865
    iput v0, p0, Lcom/nokia/homescreen/apps_menu/FolderView$AutoScroller;->mStepsTaken:I

    .line 866
    invoke-virtual {p0, v0}, Landroid/os/Handler;->removeMessages(I)V

    .line 867
    invoke-virtual {p0, v0}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    .line 868
    return-void
.end method

.method public stop()V
    .locals 1

    .prologue
    .line 871
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/os/Handler;->removeMessages(I)V

    .line 872
    return-void
.end method
