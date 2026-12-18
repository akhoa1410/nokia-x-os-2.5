.class final Lcom/nokia/homescreen/views/CustomScrollView$SmoothScroller;
.super Landroid/os/Handler;
.source "CustomScrollView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/nokia/homescreen/views/CustomScrollView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "SmoothScroller"
.end annotation


# instance fields
.field private mDown:Z

.field private mFromPostion:I

.field private mScrolableView:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference",
            "<",
            "Landroid/view/ViewGroup;",
            ">;"
        }
    .end annotation
.end field

.field private mStepsTaken:I

.field private mToPosition:I


# direct methods
.method public constructor <init>(Landroid/view/ViewGroup;)V
    .locals 1
    .param p1, "view"    # Landroid/view/ViewGroup;

    .prologue
    .line 120
    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    .line 121
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/nokia/homescreen/views/CustomScrollView$SmoothScroller;->mScrolableView:Ljava/lang/ref/WeakReference;

    .line 122
    return-void
.end method

.method private doScrollStep()V
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 149
    iget-boolean v1, p0, Lcom/nokia/homescreen/views/CustomScrollView$SmoothScroller;->mDown:Z

    if-eqz v1, :cond_2

    .line 150
    iget v1, p0, Lcom/nokia/homescreen/views/CustomScrollView$SmoothScroller;->mFromPostion:I

    iget v2, p0, Lcom/nokia/homescreen/views/CustomScrollView$SmoothScroller;->mStepsTaken:I

    mul-int/lit8 v2, v2, 0xf

    add-int v0, v1, v2

    .line 151
    .local v0, "newScroll":I
    iget v1, p0, Lcom/nokia/homescreen/views/CustomScrollView$SmoothScroller;->mToPosition:I

    if-le v0, v1, :cond_0

    .line 152
    iget v0, p0, Lcom/nokia/homescreen/views/CustomScrollView$SmoothScroller;->mToPosition:I

    .line 160
    :cond_0
    :goto_0
    iget-object v1, p0, Lcom/nokia/homescreen/views/CustomScrollView$SmoothScroller;->mScrolableView:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 161
    iget-object v1, p0, Lcom/nokia/homescreen/views/CustomScrollView$SmoothScroller;->mScrolableView:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    invoke-virtual {v1, v3, v0}, Landroid/view/View;->scrollTo(II)V

    .line 163
    :cond_1
    iget v1, p0, Lcom/nokia/homescreen/views/CustomScrollView$SmoothScroller;->mStepsTaken:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/nokia/homescreen/views/CustomScrollView$SmoothScroller;->mStepsTaken:I

    .line 164
    const-wide/16 v1, 0xf

    invoke-virtual {p0, v3, v1, v2}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    .line 165
    return-void

    .line 155
    .end local v0    # "newScroll":I
    :cond_2
    iget v1, p0, Lcom/nokia/homescreen/views/CustomScrollView$SmoothScroller;->mFromPostion:I

    iget v2, p0, Lcom/nokia/homescreen/views/CustomScrollView$SmoothScroller;->mStepsTaken:I

    mul-int/lit8 v2, v2, 0xf

    sub-int v0, v1, v2

    .line 156
    .restart local v0    # "newScroll":I
    iget v1, p0, Lcom/nokia/homescreen/views/CustomScrollView$SmoothScroller;->mToPosition:I

    if-ge v0, v1, :cond_0

    .line 157
    iget v0, p0, Lcom/nokia/homescreen/views/CustomScrollView$SmoothScroller;->mToPosition:I

    goto :goto_0
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 1
    .param p1, "msg"    # Landroid/os/Message;

    .prologue
    .line 126
    iget v0, p1, Landroid/os/Message;->what:I

    packed-switch v0, :pswitch_data_0

    .line 132
    invoke-super {p0, p1}, Landroid/os/Handler;->handleMessage(Landroid/os/Message;)V

    .line 134
    :goto_0
    return-void

    .line 128
    :pswitch_0
    invoke-direct {p0}, Lcom/nokia/homescreen/views/CustomScrollView$SmoothScroller;->doScrollStep()V

    goto :goto_0

    .line 126
    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public scroll(IZ)V
    .locals 2
    .param p1, "to"    # I
    .param p2, "down"    # Z

    .prologue
    const/4 v1, 0x0

    .line 137
    invoke-virtual {p0, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 138
    iget-object v0, p0, Lcom/nokia/homescreen/views/CustomScrollView$SmoothScroller;->mScrolableView:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 139
    iput v1, p0, Lcom/nokia/homescreen/views/CustomScrollView$SmoothScroller;->mStepsTaken:I

    .line 140
    iget-object v0, p0, Lcom/nokia/homescreen/views/CustomScrollView$SmoothScroller;->mScrolableView:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/View;->getScrollY()I

    move-result v0

    iput v0, p0, Lcom/nokia/homescreen/views/CustomScrollView$SmoothScroller;->mFromPostion:I

    .line 141
    iput p1, p0, Lcom/nokia/homescreen/views/CustomScrollView$SmoothScroller;->mToPosition:I

    .line 142
    iput-boolean p2, p0, Lcom/nokia/homescreen/views/CustomScrollView$SmoothScroller;->mDown:Z

    .line 143
    invoke-virtual {p0, v1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    .line 145
    :cond_0
    return-void
.end method
