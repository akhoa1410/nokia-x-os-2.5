.class final Lcom/nokia/homescreen/fastlane/FastlaneView$SmoothScroller;
.super Landroid/os/Handler;
.source "FastlaneView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/nokia/homescreen/fastlane/FastlaneView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "SmoothScroller"
.end annotation


# instance fields
.field private mAnimationStartTime:J

.field private mFromPostion:I

.field private final mInterpolator:Landroid/view/animation/Interpolator;

.field private final mScrolableView:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference",
            "<",
            "Landroid/view/ViewGroup;",
            ">;"
        }
    .end annotation
.end field

.field private mToPosition:I


# direct methods
.method public constructor <init>(Landroid/view/ViewGroup;)V
    .locals 1
    .param p1, "view"    # Landroid/view/ViewGroup;

    .prologue
    .line 412
    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    .line 402
    new-instance v0, Landroid/view/animation/AccelerateDecelerateInterpolator;

    invoke-direct {v0}, Landroid/view/animation/AccelerateDecelerateInterpolator;-><init>()V

    iput-object v0, p0, Lcom/nokia/homescreen/fastlane/FastlaneView$SmoothScroller;->mInterpolator:Landroid/view/animation/Interpolator;

    .line 413
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/nokia/homescreen/fastlane/FastlaneView$SmoothScroller;->mScrolableView:Ljava/lang/ref/WeakReference;

    .line 414
    return-void
.end method

.method private doScrollStep()V
    .locals 9

    .prologue
    const/4 v8, 0x0

    .line 441
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    iget-wide v4, p0, Lcom/nokia/homescreen/fastlane/FastlaneView$SmoothScroller;->mAnimationStartTime:J

    const-wide/16 v6, 0xaa

    add-long/2addr v4, v6

    cmp-long v2, v2, v4

    if-gez v2, :cond_2

    .line 442
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    iget-wide v4, p0, Lcom/nokia/homescreen/fastlane/FastlaneView$SmoothScroller;->mAnimationStartTime:J

    sub-long/2addr v2, v4

    long-to-float v2, v2

    const/high16 v3, 0x432a0000    # 170.0f

    div-float v1, v2, v3

    .line 444
    .local v1, "normalizedTime":F
    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    const/4 v3, 0x0

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v1

    .line 445
    iget v2, p0, Lcom/nokia/homescreen/fastlane/FastlaneView$SmoothScroller;->mFromPostion:I

    int-to-float v2, v2

    iget v3, p0, Lcom/nokia/homescreen/fastlane/FastlaneView$SmoothScroller;->mToPosition:I

    iget v4, p0, Lcom/nokia/homescreen/fastlane/FastlaneView$SmoothScroller;->mFromPostion:I

    sub-int/2addr v3, v4

    int-to-float v3, v3

    iget-object v4, p0, Lcom/nokia/homescreen/fastlane/FastlaneView$SmoothScroller;->mInterpolator:Landroid/view/animation/Interpolator;

    invoke-interface {v4, v1}, Landroid/view/animation/Interpolator;->getInterpolation(F)F

    move-result v4

    mul-float/2addr v3, v4

    add-float/2addr v2, v3

    float-to-int v0, v2

    .line 447
    .local v0, "newScroll":I
    iget-object v2, p0, Lcom/nokia/homescreen/fastlane/FastlaneView$SmoothScroller;->mScrolableView:Ljava/lang/ref/WeakReference;

    invoke-virtual {v2}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 448
    iget-object v2, p0, Lcom/nokia/homescreen/fastlane/FastlaneView$SmoothScroller;->mScrolableView:Ljava/lang/ref/WeakReference;

    invoke-virtual {v2}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/ViewGroup;

    invoke-virtual {v2, v8, v0}, Landroid/view/View;->scrollTo(II)V

    .line 450
    :cond_0
    const-wide/16 v2, 0xa

    invoke-virtual {p0, v8, v2, v3}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    .line 459
    .end local v0    # "newScroll":I
    .end local v1    # "normalizedTime":F
    :cond_1
    :goto_0
    return-void

    .line 452
    :cond_2
    iget-object v2, p0, Lcom/nokia/homescreen/fastlane/FastlaneView$SmoothScroller;->mScrolableView:Ljava/lang/ref/WeakReference;

    invoke-virtual {v2}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 453
    iget-object v2, p0, Lcom/nokia/homescreen/fastlane/FastlaneView$SmoothScroller;->mScrolableView:Ljava/lang/ref/WeakReference;

    invoke-virtual {v2}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/ViewGroup;

    iget v3, p0, Lcom/nokia/homescreen/fastlane/FastlaneView$SmoothScroller;->mToPosition:I

    invoke-virtual {v2, v8, v3}, Landroid/view/View;->scrollTo(II)V

    .line 454
    iget-object v2, p0, Lcom/nokia/homescreen/fastlane/FastlaneView$SmoothScroller;->mScrolableView:Ljava/lang/ref/WeakReference;

    invoke-virtual {v2}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v2

    instance-of v2, v2, Lcom/nokia/homescreen/fastlane/FastlaneView;

    if-eqz v2, :cond_1

    .line 455
    iget-object v2, p0, Lcom/nokia/homescreen/fastlane/FastlaneView$SmoothScroller;->mScrolableView:Ljava/lang/ref/WeakReference;

    invoke-virtual {v2}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/nokia/homescreen/fastlane/FastlaneView;

    invoke-virtual {v2, v8}, Lcom/nokia/homescreen/fastlane/FastlaneView;->disableScroll(Z)V

    goto :goto_0
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 1
    .param p1, "msg"    # Landroid/os/Message;

    .prologue
    .line 418
    iget v0, p1, Landroid/os/Message;->what:I

    packed-switch v0, :pswitch_data_0

    .line 424
    invoke-super {p0, p1}, Landroid/os/Handler;->handleMessage(Landroid/os/Message;)V

    .line 426
    :goto_0
    return-void

    .line 420
    :pswitch_0
    invoke-direct {p0}, Lcom/nokia/homescreen/fastlane/FastlaneView$SmoothScroller;->doScrollStep()V

    goto :goto_0

    .line 418
    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public scroll(I)V
    .locals 2
    .param p1, "to"    # I

    .prologue
    .line 429
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/nokia/homescreen/fastlane/FastlaneView$SmoothScroller;->mAnimationStartTime:J

    .line 430
    iget-object v0, p0, Lcom/nokia/homescreen/fastlane/FastlaneView$SmoothScroller;->mScrolableView:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 431
    iget-object v0, p0, Lcom/nokia/homescreen/fastlane/FastlaneView$SmoothScroller;->mScrolableView:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    instance-of v0, v0, Lcom/nokia/homescreen/fastlane/FastlaneView;

    if-eqz v0, :cond_0

    .line 432
    iget-object v0, p0, Lcom/nokia/homescreen/fastlane/FastlaneView$SmoothScroller;->mScrolableView:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/nokia/homescreen/fastlane/FastlaneView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/nokia/homescreen/fastlane/FastlaneView;->disableScroll(Z)V

    .line 434
    :cond_0
    iget-object v0, p0, Lcom/nokia/homescreen/fastlane/FastlaneView$SmoothScroller;->mScrolableView:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/View;->getScrollY()I

    move-result v0

    iput v0, p0, Lcom/nokia/homescreen/fastlane/FastlaneView$SmoothScroller;->mFromPostion:I

    .line 435
    iput p1, p0, Lcom/nokia/homescreen/fastlane/FastlaneView$SmoothScroller;->mToPosition:I

    .line 436
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    .line 438
    :cond_1
    return-void
.end method
