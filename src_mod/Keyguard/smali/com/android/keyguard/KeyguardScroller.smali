.class public Lcom/android/keyguard/KeyguardScroller;
.super Landroid/widget/ScrollView;
.source "KeyguardScroller.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/keyguard/KeyguardScroller$SimpleLinearBounce;,
        Lcom/android/keyguard/KeyguardScroller$KeyguardScrollerListener;
    }
.end annotation


# instance fields
.field private mActivePointerId:I

.field private mBackgroundImg:Landroid/graphics/drawable/BitmapDrawable;

.field private mFingerMoved:Z

.field private final mFlingResetter:Ljava/lang/Runnable;

.field private final mHandler:Landroid/os/Handler;

.field private mHintAnimation:Z

.field private mHostView:Lcom/android/keyguard/KeyguardHostView;

.field private mIgnorePointerUp:[Z

.field private mInsideNotificationArea:Z

.field private mIsBeingDraggedX:Z

.field private mIsFling:Z

.field private mLastMotionX:I

.field private mLastMotionY:I

.field private mPointerDownCount:I

.field private mPrevResetWasAtEnd:Z

.field mResetAnimatorListener:Landroid/animation/Animator$AnimatorListener;

.field private mScreenHeight:I

.field private mScreenWidth:I

.field private mScrollEnabled:Z

.field private mScrolledToEnd:Z

.field private mScrollerAnimating:Z

.field private mStateListener:Lcom/android/keyguard/KeyguardScroller$KeyguardScrollerListener;

.field private mTouchSlopHorz:I

.field private mTouchSlopVert:I

.field private resetAnimator:Landroid/animation/ObjectAnimator;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    .line 97
    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-direct {p0, p1, v0, v1}, Lcom/android/keyguard/KeyguardScroller;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 98
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;

    .prologue
    .line 101
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Lcom/android/keyguard/KeyguardScroller;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 102
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 6
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;
    .param p3, "defStyle"    # I

    .prologue
    const/4 v5, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x0

    .line 105
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 65
    const/16 v2, 0xa

    new-array v2, v2, [Z

    iput-object v2, p0, Lcom/android/keyguard/KeyguardScroller;->mIgnorePointerUp:[Z

    .line 67
    iput-object v3, p0, Lcom/android/keyguard/KeyguardScroller;->mStateListener:Lcom/android/keyguard/KeyguardScroller$KeyguardScrollerListener;

    .line 68
    iput-object v3, p0, Lcom/android/keyguard/KeyguardScroller;->mHostView:Lcom/android/keyguard/KeyguardHostView;

    .line 69
    new-instance v2, Landroid/os/Handler;

    invoke-direct {v2}, Landroid/os/Handler;-><init>()V

    iput-object v2, p0, Lcom/android/keyguard/KeyguardScroller;->mHandler:Landroid/os/Handler;

    .line 71
    iput-boolean v4, p0, Lcom/android/keyguard/KeyguardScroller;->mScrolledToEnd:Z

    .line 73
    iput-boolean v4, p0, Lcom/android/keyguard/KeyguardScroller;->mIsBeingDraggedX:Z

    .line 74
    iput-boolean v4, p0, Lcom/android/keyguard/KeyguardScroller;->mScrollerAnimating:Z

    .line 75
    iput-boolean v5, p0, Lcom/android/keyguard/KeyguardScroller;->mScrollEnabled:Z

    .line 76
    iput-boolean v4, p0, Lcom/android/keyguard/KeyguardScroller;->mInsideNotificationArea:Z

    .line 78
    iput-boolean v4, p0, Lcom/android/keyguard/KeyguardScroller;->mHintAnimation:Z

    .line 79
    iput-boolean v4, p0, Lcom/android/keyguard/KeyguardScroller;->mPrevResetWasAtEnd:Z

    .line 81
    const/4 v2, -0x1

    iput v2, p0, Lcom/android/keyguard/KeyguardScroller;->mActivePointerId:I

    .line 85
    iput-object v3, p0, Lcom/android/keyguard/KeyguardScroller;->mBackgroundImg:Landroid/graphics/drawable/BitmapDrawable;

    .line 210
    new-instance v2, Lcom/android/keyguard/KeyguardScroller$1;

    invoke-direct {v2, p0}, Lcom/android/keyguard/KeyguardScroller$1;-><init>(Lcom/android/keyguard/KeyguardScroller;)V

    iput-object v2, p0, Lcom/android/keyguard/KeyguardScroller;->mResetAnimatorListener:Landroid/animation/Animator$AnimatorListener;

    .line 757
    new-instance v2, Lcom/android/keyguard/KeyguardScroller$2;

    invoke-direct {v2, p0}, Lcom/android/keyguard/KeyguardScroller$2;-><init>(Lcom/android/keyguard/KeyguardScroller;)V

    iput-object v2, p0, Lcom/android/keyguard/KeyguardScroller;->mFlingResetter:Ljava/lang/Runnable;

    .line 107
    const-string v2, "KeyguardScroller"

    const-string v3, "KeyguardScroller()"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 109
    const/4 v2, 0x2

    invoke-virtual {p0, v2}, Landroid/widget/ScrollView;->setOverScrollMode(I)V

    .line 111
    const-string v2, "scrollY"

    new-array v3, v5, [I

    aput v4, v3, v4

    invoke-static {p0, v2, v3}, Landroid/animation/ObjectAnimator;->ofInt(Ljava/lang/Object;Ljava/lang/String;[I)Landroid/animation/ObjectAnimator;

    move-result-object v2

    iput-object v2, p0, Lcom/android/keyguard/KeyguardScroller;->resetAnimator:Landroid/animation/ObjectAnimator;

    .line 112
    iget-object v2, p0, Lcom/android/keyguard/KeyguardScroller;->resetAnimator:Landroid/animation/ObjectAnimator;

    iget-object v3, p0, Lcom/android/keyguard/KeyguardScroller;->mResetAnimatorListener:Landroid/animation/Animator$AnimatorListener;

    invoke-virtual {v2, v3}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 114
    iget-object v2, p0, Landroid/view/View;->mContext:Landroid/content/Context;

    invoke-static {v2}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v0

    .line 115
    .local v0, "configuration":Landroid/view/ViewConfiguration;
    invoke-virtual {v0}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result v2

    iput v2, p0, Lcom/android/keyguard/KeyguardScroller;->mTouchSlopVert:I

    .line 117
    iget v2, p0, Lcom/android/keyguard/KeyguardScroller;->mTouchSlopVert:I

    mul-int/lit8 v2, v2, 0x2

    iput v2, p0, Lcom/android/keyguard/KeyguardScroller;->mTouchSlopHorz:I

    .line 118
    iget-object v2, p0, Landroid/view/View;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    .line 119
    .local v1, "res":Landroid/content/res/Resources;
    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->heightPixels:I

    iput v2, p0, Lcom/android/keyguard/KeyguardScroller;->mScreenHeight:I

    .line 120
    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->widthPixels:I

    iput v2, p0, Lcom/android/keyguard/KeyguardScroller;->mScreenWidth:I

    .line 121
    iput v4, p0, Lcom/android/keyguard/KeyguardScroller;->mPointerDownCount:I

    .line 122
    return-void
.end method

.method static synthetic access$000(Lcom/android/keyguard/KeyguardScroller;)Z
    .locals 1
    .param p0, "x0"    # Lcom/android/keyguard/KeyguardScroller;

    .prologue
    .line 51
    iget-boolean v0, p0, Lcom/android/keyguard/KeyguardScroller;->mHintAnimation:Z

    return v0
.end method

.method static synthetic access$002(Lcom/android/keyguard/KeyguardScroller;Z)Z
    .locals 0
    .param p0, "x0"    # Lcom/android/keyguard/KeyguardScroller;
    .param p1, "x1"    # Z

    .prologue
    .line 51
    iput-boolean p1, p0, Lcom/android/keyguard/KeyguardScroller;->mHintAnimation:Z

    return p1
.end method

.method static synthetic access$100(Lcom/android/keyguard/KeyguardScroller;)Lcom/android/keyguard/KeyguardScroller$KeyguardScrollerListener;
    .locals 1
    .param p0, "x0"    # Lcom/android/keyguard/KeyguardScroller;

    .prologue
    .line 51
    iget-object v0, p0, Lcom/android/keyguard/KeyguardScroller;->mStateListener:Lcom/android/keyguard/KeyguardScroller$KeyguardScrollerListener;

    return-object v0
.end method

.method static synthetic access$200(Lcom/android/keyguard/KeyguardScroller;)Landroid/animation/ObjectAnimator;
    .locals 1
    .param p0, "x0"    # Lcom/android/keyguard/KeyguardScroller;

    .prologue
    .line 51
    iget-object v0, p0, Lcom/android/keyguard/KeyguardScroller;->resetAnimator:Landroid/animation/ObjectAnimator;

    return-object v0
.end method

.method static synthetic access$300(Lcom/android/keyguard/KeyguardScroller;)Landroid/os/Handler;
    .locals 1
    .param p0, "x0"    # Lcom/android/keyguard/KeyguardScroller;

    .prologue
    .line 51
    iget-object v0, p0, Lcom/android/keyguard/KeyguardScroller;->mHandler:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$402(Lcom/android/keyguard/KeyguardScroller;Z)Z
    .locals 0
    .param p0, "x0"    # Lcom/android/keyguard/KeyguardScroller;
    .param p1, "x1"    # Z

    .prologue
    .line 51
    iput-boolean p1, p0, Lcom/android/keyguard/KeyguardScroller;->mScrollerAnimating:Z

    return p1
.end method

.method static synthetic access$500(Lcom/android/keyguard/KeyguardScroller;)Z
    .locals 1
    .param p0, "x0"    # Lcom/android/keyguard/KeyguardScroller;

    .prologue
    .line 51
    iget-boolean v0, p0, Lcom/android/keyguard/KeyguardScroller;->mIsFling:Z

    return v0
.end method

.method static synthetic access$502(Lcom/android/keyguard/KeyguardScroller;Z)Z
    .locals 0
    .param p0, "x0"    # Lcom/android/keyguard/KeyguardScroller;
    .param p1, "x1"    # Z

    .prologue
    .line 51
    iput-boolean p1, p0, Lcom/android/keyguard/KeyguardScroller;->mIsFling:Z

    return p1
.end method

.method static synthetic access$600(Lcom/android/keyguard/KeyguardScroller;)Z
    .locals 1
    .param p0, "x0"    # Lcom/android/keyguard/KeyguardScroller;

    .prologue
    .line 51
    iget-boolean v0, p0, Lcom/android/keyguard/KeyguardScroller;->mScrolledToEnd:Z

    return v0
.end method

.method static synthetic access$700(Lcom/android/keyguard/KeyguardScroller;)I
    .locals 1
    .param p0, "x0"    # Lcom/android/keyguard/KeyguardScroller;

    .prologue
    .line 51
    iget v0, p0, Lcom/android/keyguard/KeyguardScroller;->mPointerDownCount:I

    return v0
.end method

.method static synthetic access$800(Lcom/android/keyguard/KeyguardScroller;)V
    .locals 0
    .param p0, "x0"    # Lcom/android/keyguard/KeyguardScroller;

    .prologue
    .line 51
    invoke-direct {p0}, Lcom/android/keyguard/KeyguardScroller;->resetView()V

    return-void
.end method

.method private atLeastOnePointerInsideFirstChild(Landroid/view/MotionEvent;)Z
    .locals 3
    .param p1, "ev"    # Landroid/view/MotionEvent;

    .prologue
    const/4 v1, 0x1

    .line 417
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v2

    if-le v2, v1, :cond_2

    .line 418
    const/4 v0, 0x0

    .local v0, "idx":I
    :goto_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v2

    if-ge v0, v2, :cond_1

    .line 419
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getY(I)F

    move-result v2

    float-to-int v2, v2

    invoke-direct {p0, v2}, Lcom/android/keyguard/KeyguardScroller;->insideFirstChild(I)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 426
    .end local v0    # "idx":I
    :goto_1
    return v1

    .line 418
    .restart local v0    # "idx":I
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 423
    :cond_1
    const/4 v1, 0x0

    goto :goto_1

    .line 426
    .end local v0    # "idx":I
    :cond_2
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v1

    float-to-int v1, v1

    invoke-direct {p0, v1}, Lcom/android/keyguard/KeyguardScroller;->insideFirstChild(I)Z

    move-result v1

    goto :goto_1
.end method

.method private firstChildHasSize()Z
    .locals 4

    .prologue
    const/4 v2, 0x0

    .line 272
    invoke-virtual {p0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 274
    .local v0, "container":Landroid/view/ViewGroup;
    if-eqz v0, :cond_0

    .line 275
    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    .line 276
    .local v1, "firstChild":Landroid/view/ViewGroup;
    if-nez v1, :cond_1

    .line 279
    .end local v1    # "firstChild":Landroid/view/ViewGroup;
    :cond_0
    :goto_0
    return v2

    .line 277
    .restart local v1    # "firstChild":Landroid/view/ViewGroup;
    :cond_1
    invoke-virtual {v1}, Landroid/view/View;->getMeasuredHeight()I

    move-result v3

    if-lez v3, :cond_0

    const/4 v2, 0x1

    goto :goto_0
.end method

.method private getIgnorePointerUp(I)Z
    .locals 1
    .param p1, "pointerId"    # I

    .prologue
    .line 779
    iget-object v0, p0, Lcom/android/keyguard/KeyguardScroller;->mIgnorePointerUp:[Z

    array-length v0, v0

    if-ge p1, v0, :cond_0

    .line 780
    iget-object v0, p0, Lcom/android/keyguard/KeyguardScroller;->mIgnorePointerUp:[Z

    aget-boolean v0, v0, p1

    .line 782
    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private insideFirstChild(I)Z
    .locals 5
    .param p1, "y"    # I

    .prologue
    const/4 v2, 0x0

    .line 295
    invoke-virtual {p0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 297
    .local v0, "container":Landroid/view/ViewGroup;
    if-eqz v0, :cond_0

    .line 298
    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    .line 299
    .local v1, "firstChild":Landroid/view/ViewGroup;
    if-nez v1, :cond_1

    .line 302
    .end local v1    # "firstChild":Landroid/view/ViewGroup;
    :cond_0
    :goto_0
    return v2

    .line 300
    .restart local v1    # "firstChild":Landroid/view/ViewGroup;
    :cond_1
    invoke-virtual {v1}, Landroid/view/View;->getBottom()I

    move-result v3

    invoke-virtual {p0}, Landroid/view/View;->getScrollY()I

    move-result v4

    sub-int/2addr v3, v4

    if-ge p1, v3, :cond_0

    const/4 v2, 0x1

    goto :goto_0
.end method

.method private resetView()V
    .locals 7

    .prologue
    const-wide/16 v5, 0x190

    const/4 v2, 0x2

    const/4 v4, 0x1

    const/4 v3, 0x0

    .line 336
    iget-boolean v0, p0, Lcom/android/keyguard/KeyguardScroller;->mScrollEnabled:Z

    if-nez v0, :cond_1

    .line 361
    :cond_0
    :goto_0
    return-void

    .line 337
    :cond_1
    invoke-virtual {p0}, Landroid/view/View;->getScrollY()I

    move-result v0

    if-lez v0, :cond_3

    .line 338
    iget-object v0, p0, Lcom/android/keyguard/KeyguardScroller;->resetAnimator:Landroid/animation/ObjectAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->isRunning()Z

    move-result v0

    if-nez v0, :cond_0

    .line 339
    invoke-virtual {p0}, Landroid/view/View;->getScrollY()I

    move-result v0

    invoke-direct {p0}, Lcom/android/keyguard/KeyguardScroller;->secondChildSize()I

    move-result v1

    add-int/lit8 v1, v1, -0x23

    if-le v0, v1, :cond_2

    iget-boolean v0, p0, Lcom/android/keyguard/KeyguardScroller;->mPrevResetWasAtEnd:Z

    if-nez v0, :cond_2

    .line 341
    iget-object v0, p0, Lcom/android/keyguard/KeyguardScroller;->resetAnimator:Landroid/animation/ObjectAnimator;

    new-instance v1, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v1}, Landroid/view/animation/LinearInterpolator;-><init>()V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 342
    iget-object v0, p0, Lcom/android/keyguard/KeyguardScroller;->resetAnimator:Landroid/animation/ObjectAnimator;

    new-array v1, v2, [I

    invoke-virtual {p0}, Landroid/view/View;->getScrollY()I

    move-result v2

    aput v2, v1, v3

    invoke-direct {p0}, Lcom/android/keyguard/KeyguardScroller;->secondChildSize()I

    move-result v2

    aput v2, v1, v4

    invoke-virtual {v0, v1}, Landroid/animation/ObjectAnimator;->setIntValues([I)V

    .line 343
    iget-object v0, p0, Lcom/android/keyguard/KeyguardScroller;->resetAnimator:Landroid/animation/ObjectAnimator;

    invoke-virtual {v0, v5, v6}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 344
    iget-object v0, p0, Lcom/android/keyguard/KeyguardScroller;->resetAnimator:Landroid/animation/ObjectAnimator;

    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    goto :goto_0

    .line 347
    :cond_2
    iput-boolean v4, p0, Lcom/android/keyguard/KeyguardScroller;->mHintAnimation:Z

    .line 348
    iget-object v0, p0, Lcom/android/keyguard/KeyguardScroller;->resetAnimator:Landroid/animation/ObjectAnimator;

    new-instance v1, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v1}, Landroid/view/animation/LinearInterpolator;-><init>()V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 349
    iget-object v0, p0, Lcom/android/keyguard/KeyguardScroller;->resetAnimator:Landroid/animation/ObjectAnimator;

    new-array v1, v2, [I

    invoke-virtual {p0}, Landroid/view/View;->getScrollY()I

    move-result v2

    aput v2, v1, v3

    aput v3, v1, v4

    invoke-virtual {v0, v1}, Landroid/animation/ObjectAnimator;->setIntValues([I)V

    .line 350
    iget-object v0, p0, Lcom/android/keyguard/KeyguardScroller;->resetAnimator:Landroid/animation/ObjectAnimator;

    invoke-virtual {v0, v5, v6}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 351
    iget-object v0, p0, Lcom/android/keyguard/KeyguardScroller;->resetAnimator:Landroid/animation/ObjectAnimator;

    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    goto :goto_0

    .line 356
    :cond_3
    iget-object v0, p0, Lcom/android/keyguard/KeyguardScroller;->mStateListener:Lcom/android/keyguard/KeyguardScroller$KeyguardScrollerListener;

    if-eqz v0, :cond_0

    .line 357
    iget-object v0, p0, Lcom/android/keyguard/KeyguardScroller;->mStateListener:Lcom/android/keyguard/KeyguardScroller$KeyguardScrollerListener;

    invoke-interface {v0, v3}, Lcom/android/keyguard/KeyguardScroller$KeyguardScrollerListener;->onKeyguardScrollerStateChanged(I)V

    .line 358
    iget-object v0, p0, Lcom/android/keyguard/KeyguardScroller;->mStateListener:Lcom/android/keyguard/KeyguardScroller$KeyguardScrollerListener;

    invoke-interface {v0, v2}, Lcom/android/keyguard/KeyguardScroller$KeyguardScrollerListener;->onKeyguardScrollerStateChanged(I)V

    goto :goto_0
.end method

.method private secondChildSize()I
    .locals 4

    .prologue
    const/4 v2, 0x0

    .line 306
    invoke-virtual {p0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 308
    .local v0, "container":Landroid/view/ViewGroup;
    if-eqz v0, :cond_0

    .line 309
    const/4 v3, 0x1

    invoke-virtual {v0, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    .line 310
    .local v1, "firstChild":Landroid/view/ViewGroup;
    if-nez v1, :cond_1

    .line 313
    .end local v1    # "firstChild":Landroid/view/ViewGroup;
    :cond_0
    :goto_0
    return v2

    .line 311
    .restart local v1    # "firstChild":Landroid/view/ViewGroup;
    :cond_1
    invoke-virtual {v1}, Landroid/view/View;->getMeasuredHeight()I

    move-result v2

    goto :goto_0
.end method

.method private setIgnorePointerUp(IZ)V
    .locals 1
    .param p1, "pointerId"    # I
    .param p2, "ignored"    # Z

    .prologue
    .line 773
    iget-object v0, p0, Lcom/android/keyguard/KeyguardScroller;->mIgnorePointerUp:[Z

    array-length v0, v0

    if-ge p1, v0, :cond_0

    .line 774
    iget-object v0, p0, Lcom/android/keyguard/KeyguardScroller;->mIgnorePointerUp:[Z

    aput-boolean p2, v0, p1

    .line 776
    :cond_0
    return-void
.end method

.method private updateBackground()V
    .locals 15

    .prologue
    const/4 v6, 0x1

    const/4 v1, 0x0

    .line 155
    const/4 v0, 0x0

    .line 156
    .local v0, "bg":Landroid/graphics/Bitmap;
    invoke-static {}, Landroid/app/ActivityManagerNative;->getDefault()Landroid/app/IActivityManager;

    move-result-object v7

    .line 158
    .local v7, "actMan":Landroid/app/IActivityManager;
    :try_start_0
    invoke-interface {v7}, Landroid/app/IActivityManager;->getLastAppBitmap()Landroid/graphics/Bitmap;
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v0

    .line 162
    :goto_0
    if-eqz v0, :cond_0

    .line 163
    const-string v2, "KeyguardScroller"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "updateBackground() "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "x"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 165
    :cond_0
    iget-object v2, p0, Lcom/android/keyguard/KeyguardScroller;->mBackgroundImg:Landroid/graphics/drawable/BitmapDrawable;

    if-eqz v2, :cond_1

    .line 166
    const-string v1, "KeyguardScroller"

    const-string v2, "updateBackground(), not redoing!"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 208
    :goto_1
    return-void

    .line 171
    :cond_1
    iget-object v2, p0, Lcom/android/keyguard/KeyguardScroller;->mHostView:Lcom/android/keyguard/KeyguardHostView;

    if-nez v2, :cond_2

    move v12, v6

    .line 172
    .local v12, "simSec":Z
    :goto_2
    if-eqz v0, :cond_5

    if-nez v12, :cond_5

    .line 176
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    iget v3, p0, Lcom/android/keyguard/KeyguardScroller;->mScreenHeight:I

    if-ne v2, v3, :cond_3

    .line 177
    new-instance v5, Landroid/graphics/Matrix;

    invoke-direct {v5}, Landroid/graphics/Matrix;-><init>()V

    .line 178
    .local v5, "matrix":Landroid/graphics/Matrix;
    const/high16 v2, 0x42b40000    # 90.0f

    invoke-virtual {v5, v2}, Landroid/graphics/Matrix;->postRotate(F)Z

    .line 179
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    move v2, v1

    invoke-static/range {v0 .. v6}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIIILandroid/graphics/Matrix;Z)Landroid/graphics/Bitmap;

    move-result-object v8

    .line 180
    .local v8, "bBackBit":Landroid/graphics/Bitmap;
    new-instance v1, Landroid/graphics/drawable/BitmapDrawable;

    iget-object v2, p0, Landroid/view/View;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-direct {v1, v2, v8}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    iput-object v1, p0, Lcom/android/keyguard/KeyguardScroller;->mBackgroundImg:Landroid/graphics/drawable/BitmapDrawable;

    .line 207
    .end local v5    # "matrix":Landroid/graphics/Matrix;
    .end local v8    # "bBackBit":Landroid/graphics/Bitmap;
    :goto_3
    iget-object v1, p0, Lcom/android/keyguard/KeyguardScroller;->mBackgroundImg:Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {p0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_1

    .line 171
    .end local v12    # "simSec":Z
    :cond_2
    iget-object v2, p0, Lcom/android/keyguard/KeyguardScroller;->mHostView:Lcom/android/keyguard/KeyguardHostView;

    invoke-virtual {v2}, Lcom/android/keyguard/KeyguardHostView;->isSimSecurity()Z

    move-result v12

    goto :goto_2

    .line 186
    .restart local v12    # "simSec":Z
    :cond_3
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    iget v3, p0, Lcom/android/keyguard/KeyguardScroller;->mScreenHeight:I

    if-ge v2, v3, :cond_4

    .line 187
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    iget v3, p0, Lcom/android/keyguard/KeyguardScroller;->mScreenHeight:I

    sget-object v4, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v2, v3, v4}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v8

    .line 188
    .restart local v8    # "bBackBit":Landroid/graphics/Bitmap;
    new-instance v9, Landroid/graphics/Canvas;

    invoke-direct {v9, v8}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 189
    .local v9, "cnvs":Landroid/graphics/Canvas;
    new-instance v10, Landroid/graphics/RectF;

    const/4 v2, 0x0

    iget v3, p0, Lcom/android/keyguard/KeyguardScroller;->mScreenHeight:I

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    sub-int/2addr v3, v4

    int-to-float v3, v3

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    int-to-float v4, v4

    iget v6, p0, Lcom/android/keyguard/KeyguardScroller;->mScreenHeight:I

    int-to-float v6, v6

    invoke-direct {v10, v2, v3, v4, v6}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 190
    .local v10, "dstRect":Landroid/graphics/RectF;
    new-instance v13, Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    invoke-direct {v13, v1, v1, v2, v3}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 191
    .local v13, "srcRect":Landroid/graphics/Rect;
    new-instance v1, Landroid/graphics/Paint;

    const/4 v2, 0x2

    invoke-direct {v1, v2}, Landroid/graphics/Paint;-><init>(I)V

    invoke-virtual {v9, v0, v13, v10, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 192
    new-instance v1, Landroid/graphics/drawable/BitmapDrawable;

    iget-object v2, p0, Landroid/view/View;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-direct {v1, v2, v8}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    iput-object v1, p0, Lcom/android/keyguard/KeyguardScroller;->mBackgroundImg:Landroid/graphics/drawable/BitmapDrawable;

    goto :goto_3

    .line 195
    .end local v8    # "bBackBit":Landroid/graphics/Bitmap;
    .end local v9    # "cnvs":Landroid/graphics/Canvas;
    .end local v10    # "dstRect":Landroid/graphics/RectF;
    .end local v13    # "srcRect":Landroid/graphics/Rect;
    :cond_4
    new-instance v1, Landroid/graphics/drawable/BitmapDrawable;

    iget-object v2, p0, Landroid/view/View;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    iput-object v1, p0, Lcom/android/keyguard/KeyguardScroller;->mBackgroundImg:Landroid/graphics/drawable/BitmapDrawable;

    goto :goto_3

    .line 199
    :cond_5
    iget v2, p0, Lcom/android/keyguard/KeyguardScroller;->mScreenWidth:I

    iget v3, p0, Lcom/android/keyguard/KeyguardScroller;->mScreenHeight:I

    sget-object v4, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v2, v3, v4}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v8

    .line 200
    .restart local v8    # "bBackBit":Landroid/graphics/Bitmap;
    new-instance v9, Landroid/graphics/Canvas;

    invoke-direct {v9, v8}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 201
    .restart local v9    # "cnvs":Landroid/graphics/Canvas;
    new-instance v14, Landroid/graphics/Rect;

    iget v2, p0, Lcom/android/keyguard/KeyguardScroller;->mScreenWidth:I

    iget v3, p0, Lcom/android/keyguard/KeyguardScroller;->mScreenHeight:I

    invoke-direct {v14, v1, v1, v2, v3}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 202
    .local v14, "topRect":Landroid/graphics/Rect;
    new-instance v11, Landroid/graphics/Paint;

    invoke-direct {v11}, Landroid/graphics/Paint;-><init>()V

    .line 203
    .local v11, "paint":Landroid/graphics/Paint;
    const/high16 v1, -0x1000000

    invoke-virtual {v11, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 204
    invoke-virtual {v9, v14, v11}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 205
    new-instance v1, Landroid/graphics/drawable/BitmapDrawable;

    iget-object v2, p0, Landroid/view/View;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-direct {v1, v2, v8}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    iput-object v1, p0, Lcom/android/keyguard/KeyguardScroller;->mBackgroundImg:Landroid/graphics/drawable/BitmapDrawable;

    goto/16 :goto_3

    .line 160
    .end local v8    # "bBackBit":Landroid/graphics/Bitmap;
    .end local v9    # "cnvs":Landroid/graphics/Canvas;
    .end local v11    # "paint":Landroid/graphics/Paint;
    .end local v12    # "simSec":Z
    .end local v14    # "topRect":Landroid/graphics/Rect;
    :catch_0
    move-exception v2

    goto/16 :goto_0
.end method


# virtual methods
.method public fling(I)V
    .locals 1
    .param p1, "velocityY"    # I

    .prologue
    .line 266
    invoke-super {p0, p1}, Landroid/widget/ScrollView;->fling(I)V

    .line 267
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/keyguard/KeyguardScroller;->mIsFling:Z

    .line 269
    return-void
.end method

.method public handleBackKey()V
    .locals 3

    .prologue
    const/4 v1, 0x1

    .line 393
    invoke-virtual {p0}, Landroid/view/View;->getScrollY()I

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/android/keyguard/KeyguardScroller;->resetAnimator:Landroid/animation/ObjectAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->isRunning()Z

    move-result v0

    if-nez v0, :cond_2

    .line 394
    iget-object v0, p0, Lcom/android/keyguard/KeyguardScroller;->mStateListener:Lcom/android/keyguard/KeyguardScroller$KeyguardScrollerListener;

    if-eqz v0, :cond_0

    .line 395
    iget-object v0, p0, Lcom/android/keyguard/KeyguardScroller;->mStateListener:Lcom/android/keyguard/KeyguardScroller$KeyguardScrollerListener;

    invoke-interface {v0, v1}, Lcom/android/keyguard/KeyguardScroller$KeyguardScrollerListener;->hideText(Z)V

    .line 397
    :cond_0
    iput-boolean v1, p0, Lcom/android/keyguard/KeyguardScroller;->mHintAnimation:Z

    .line 398
    iget-object v0, p0, Lcom/android/keyguard/KeyguardScroller;->resetAnimator:Landroid/animation/ObjectAnimator;

    new-instance v1, Lcom/android/keyguard/KeyguardScroller$SimpleLinearBounce;

    const v2, 0x3ec4ec4f

    invoke-direct {v1, v2}, Lcom/android/keyguard/KeyguardScroller$SimpleLinearBounce;-><init>(F)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 399
    iget-object v0, p0, Lcom/android/keyguard/KeyguardScroller;->resetAnimator:Landroid/animation/ObjectAnimator;

    const/4 v1, 0x2

    new-array v1, v1, [I

    fill-array-data v1, :array_0

    invoke-virtual {v0, v1}, Landroid/animation/ObjectAnimator;->setIntValues([I)V

    .line 400
    iget-object v0, p0, Lcom/android/keyguard/KeyguardScroller;->resetAnimator:Landroid/animation/ObjectAnimator;

    const-wide/16 v1, 0x28a

    invoke-virtual {v0, v1, v2}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 401
    iget-object v0, p0, Lcom/android/keyguard/KeyguardScroller;->resetAnimator:Landroid/animation/ObjectAnimator;

    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 406
    :cond_1
    :goto_0
    return-void

    .line 403
    :cond_2
    invoke-virtual {p0}, Landroid/view/View;->getScrollY()I

    move-result v0

    if-lez v0, :cond_1

    .line 404
    invoke-direct {p0}, Lcom/android/keyguard/KeyguardScroller;->resetView()V

    goto :goto_0

    .line 399
    nop

    :array_0
    .array-data 4
        0x0
        0x2d
    .end array-data
.end method

.method public onDetachedFromWindow()V
    .locals 1

    .prologue
    const/4 v0, 0x0

    .line 126
    invoke-super {p0}, Landroid/widget/ScrollView;->onDetachedFromWindow()V

    .line 127
    iput-object v0, p0, Lcom/android/keyguard/KeyguardScroller;->mHostView:Lcom/android/keyguard/KeyguardHostView;

    .line 128
    iput-object v0, p0, Lcom/android/keyguard/KeyguardScroller;->mStateListener:Lcom/android/keyguard/KeyguardScroller$KeyguardScrollerListener;

    .line 129
    iput-object v0, p0, Landroid/view/View;->mParent:Landroid/view/ViewParent;

    .line 131
    return-void
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 14
    .param p1, "ev"    # Landroid/view/MotionEvent;

    .prologue
    const/4 v13, -0x1

    const/4 v10, 0x1

    const/4 v9, 0x0

    .line 449
    const/4 v4, 0x0

    .line 452
    .local v4, "ret":Z
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v1

    .line 454
    .local v1, "actionMasked":I
    if-eqz v1, :cond_0

    const/4 v11, 0x5

    if-ne v1, v11, :cond_2

    .line 456
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v11

    iput v11, p0, Lcom/android/keyguard/KeyguardScroller;->mPointerDownCount:I

    .line 464
    :cond_1
    :goto_0
    iget-boolean v11, p0, Lcom/android/keyguard/KeyguardScroller;->mScrollEnabled:Z

    if-nez v11, :cond_4

    .line 465
    const-string v10, "KeyguardScroller"

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "onInterceptTouchEvent(), mScrollEnabled = "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    iget-boolean v12, p0, Lcom/android/keyguard/KeyguardScroller;->mScrollEnabled:Z

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v10, v11}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 560
    :goto_1
    return v9

    .line 457
    :cond_2
    if-ne v1, v10, :cond_1

    .line 458
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v11

    if-ne v11, v10, :cond_3

    .line 459
    iput v9, p0, Lcom/android/keyguard/KeyguardScroller;->mPointerDownCount:I

    goto :goto_0

    .line 461
    :cond_3
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v11

    iput v11, p0, Lcom/android/keyguard/KeyguardScroller;->mPointerDownCount:I

    goto :goto_0

    .line 469
    :cond_4
    iget-boolean v11, p0, Lcom/android/keyguard/KeyguardScroller;->mScrollerAnimating:Z

    if-nez v11, :cond_5

    iget-boolean v11, p0, Lcom/android/keyguard/KeyguardScroller;->mIsFling:Z

    if-eqz v11, :cond_7

    .line 470
    :cond_5
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v11

    if-nez v11, :cond_7

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v11

    float-to-int v11, v11

    invoke-direct {p0, v11}, Lcom/android/keyguard/KeyguardScroller;->insideFirstChild(I)Z

    move-result v11

    if-eqz v11, :cond_7

    .line 472
    iget-object v11, p0, Lcom/android/keyguard/KeyguardScroller;->mStateListener:Lcom/android/keyguard/KeyguardScroller$KeyguardScrollerListener;

    invoke-interface {v11, v9}, Lcom/android/keyguard/KeyguardScroller$KeyguardScrollerListener;->hideText(Z)V

    .line 473
    invoke-virtual {p0}, Landroid/view/View;->getScrollY()I

    move-result v11

    const/16 v12, 0x14

    if-le v11, v12, :cond_6

    move v9, v10

    .line 476
    goto :goto_1

    .line 478
    :cond_6
    iput-boolean v9, p0, Lcom/android/keyguard/KeyguardScroller;->mHintAnimation:Z

    .line 480
    iget-object v11, p0, Lcom/android/keyguard/KeyguardScroller;->resetAnimator:Landroid/animation/ObjectAnimator;

    invoke-virtual {v11}, Landroid/animation/ValueAnimator;->cancel()V

    .line 481
    invoke-virtual {p0}, Lcom/android/keyguard/KeyguardScroller;->resetScroll()V

    .line 482
    iput-boolean v9, p0, Lcom/android/keyguard/KeyguardScroller;->mScrollerAnimating:Z

    .line 487
    :cond_7
    iget-boolean v11, p0, Lcom/android/keyguard/KeyguardScroller;->mScrollerAnimating:Z

    if-eqz v11, :cond_8

    .line 488
    const-string v9, "KeyguardScroller"

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "onInterceptTouchEvent(), mScrollerAnimating = "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    iget-boolean v12, p0, Lcom/android/keyguard/KeyguardScroller;->mScrollerAnimating:Z

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v9, v11}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    move v9, v10

    .line 489
    goto :goto_1

    .line 492
    :cond_8
    iget-boolean v11, p0, Lcom/android/keyguard/KeyguardScroller;->mScrolledToEnd:Z

    if-nez v11, :cond_9

    iget-object v11, p0, Lcom/android/keyguard/KeyguardScroller;->mHostView:Lcom/android/keyguard/KeyguardHostView;

    if-eqz v11, :cond_9

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v11

    iget-object v12, p0, Lcom/android/keyguard/KeyguardScroller;->mHostView:Lcom/android/keyguard/KeyguardHostView;

    invoke-virtual {v12}, Lcom/android/keyguard/KeyguardHostView;->getNotificationAreaSize()I

    move-result v12

    int-to-float v12, v12

    cmpg-float v11, v11, v12

    if-gez v11, :cond_9

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v11

    if-nez v11, :cond_9

    .line 496
    iput-boolean v10, p0, Lcom/android/keyguard/KeyguardScroller;->mInsideNotificationArea:Z

    goto/16 :goto_1

    .line 500
    :cond_9
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    .line 501
    .local v0, "action":I
    and-int/lit16 v11, v0, 0xff

    packed-switch v11, :pswitch_data_0

    .line 545
    :cond_a
    :goto_2
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v9

    float-to-int v9, v9

    invoke-direct {p0, v9}, Lcom/android/keyguard/KeyguardScroller;->insideFirstChild(I)Z

    move-result v9

    if-eqz v9, :cond_10

    iget-boolean v9, p0, Lcom/android/keyguard/KeyguardScroller;->mIsBeingDraggedX:Z

    if-nez v9, :cond_10

    .line 547
    iget-boolean v9, p0, Lcom/android/keyguard/KeyguardScroller;->mInsideNotificationArea:Z

    if-nez v9, :cond_b

    .line 548
    invoke-super {p0, p1}, Landroid/widget/ScrollView;->onInterceptTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v4

    .line 555
    :cond_b
    :goto_3
    iget-boolean v9, p0, Lcom/android/keyguard/KeyguardScroller;->mScrolledToEnd:Z

    if-eqz v9, :cond_c

    invoke-direct {p0, p1}, Lcom/android/keyguard/KeyguardScroller;->atLeastOnePointerInsideFirstChild(Landroid/view/MotionEvent;)Z

    move-result v9

    if-eqz v9, :cond_c

    .line 556
    const/4 v4, 0x1

    :cond_c
    move v9, v4

    .line 560
    goto/16 :goto_1

    .line 503
    :pswitch_0
    iget v2, p0, Lcom/android/keyguard/KeyguardScroller;->mActivePointerId:I

    .line 504
    .local v2, "activePointerId":I
    if-eq v2, v13, :cond_a

    .line 508
    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->findPointerIndex(I)I

    move-result v3

    .line 509
    .local v3, "pointerIndex":I
    if-ne v3, v13, :cond_d

    .line 510
    const-string v9, "KeyguardScroller"

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "Invalid pointerId="

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, " in onInterceptTouchEvent"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2

    .line 514
    :cond_d
    invoke-virtual {p1, v3}, Landroid/view/MotionEvent;->getX(I)F

    move-result v9

    float-to-int v5, v9

    .line 515
    .local v5, "x":I
    invoke-virtual {p1, v3}, Landroid/view/MotionEvent;->getY(I)F

    move-result v9

    float-to-int v7, v9

    .line 516
    .local v7, "y":I
    iget v9, p0, Lcom/android/keyguard/KeyguardScroller;->mLastMotionX:I

    sub-int v9, v5, v9

    invoke-static {v9}, Ljava/lang/Math;->abs(I)I

    move-result v6

    .line 517
    .local v6, "xDiff":I
    iget v9, p0, Lcom/android/keyguard/KeyguardScroller;->mLastMotionY:I

    sub-int v9, v7, v9

    invoke-static {v9}, Ljava/lang/Math;->abs(I)I

    move-result v8

    .line 518
    .local v8, "yDiff":I
    iget v9, p0, Lcom/android/keyguard/KeyguardScroller;->mTouchSlopHorz:I

    if-le v6, v9, :cond_e

    .line 519
    iput-boolean v10, p0, Lcom/android/keyguard/KeyguardScroller;->mIsBeingDraggedX:Z

    .line 520
    iput v5, p0, Lcom/android/keyguard/KeyguardScroller;->mLastMotionX:I

    .line 522
    :cond_e
    iget v9, p0, Lcom/android/keyguard/KeyguardScroller;->mTouchSlopVert:I

    if-gt v6, v9, :cond_f

    iget v9, p0, Lcom/android/keyguard/KeyguardScroller;->mTouchSlopVert:I

    if-le v8, v9, :cond_a

    .line 524
    :cond_f
    iput v7, p0, Lcom/android/keyguard/KeyguardScroller;->mLastMotionY:I

    .line 525
    iput-boolean v10, p0, Lcom/android/keyguard/KeyguardScroller;->mFingerMoved:Z

    goto :goto_2

    .line 529
    .end local v2    # "activePointerId":I
    .end local v3    # "pointerIndex":I
    .end local v5    # "x":I
    .end local v6    # "xDiff":I
    .end local v7    # "y":I
    .end local v8    # "yDiff":I
    :pswitch_1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v10

    float-to-int v10, v10

    iput v10, p0, Lcom/android/keyguard/KeyguardScroller;->mLastMotionX:I

    .line 530
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v10

    float-to-int v10, v10

    iput v10, p0, Lcom/android/keyguard/KeyguardScroller;->mLastMotionY:I

    .line 531
    invoke-virtual {p1, v9}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v10

    iput v10, p0, Lcom/android/keyguard/KeyguardScroller;->mActivePointerId:I

    .line 532
    iput-boolean v9, p0, Lcom/android/keyguard/KeyguardScroller;->mFingerMoved:Z

    .line 533
    iput-boolean v9, p0, Lcom/android/keyguard/KeyguardScroller;->mIsBeingDraggedX:Z

    .line 534
    iget-boolean v9, p0, Lcom/android/keyguard/KeyguardScroller;->mScrolledToEnd:Z

    iput-boolean v9, p0, Lcom/android/keyguard/KeyguardScroller;->mPrevResetWasAtEnd:Z

    goto/16 :goto_2

    .line 539
    :pswitch_2
    iput-boolean v9, p0, Lcom/android/keyguard/KeyguardScroller;->mInsideNotificationArea:Z

    .line 540
    iput-boolean v9, p0, Lcom/android/keyguard/KeyguardScroller;->mIsBeingDraggedX:Z

    .line 541
    iput v13, p0, Lcom/android/keyguard/KeyguardScroller;->mActivePointerId:I

    goto/16 :goto_2

    .line 553
    :cond_10
    const/4 v4, 0x0

    goto/16 :goto_3

    .line 501
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_2
        :pswitch_0
        :pswitch_2
    .end packed-switch
.end method

.method protected onLayout(ZIIII)V
    .locals 2
    .param p1, "changed"    # Z
    .param p2, "left"    # I
    .param p3, "top"    # I
    .param p4, "right"    # I
    .param p5, "bottom"    # I

    .prologue
    .line 135
    invoke-super/range {p0 .. p5}, Landroid/widget/ScrollView;->onLayout(ZIIII)V

    .line 137
    iget-object v1, p0, Lcom/android/keyguard/KeyguardScroller;->mHostView:Lcom/android/keyguard/KeyguardHostView;

    if-nez v1, :cond_0

    .line 138
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    .line 140
    .local v0, "parent":Landroid/view/ViewParent;
    instance-of v1, v0, Lcom/android/keyguard/KeyguardHostView;

    if-eqz v1, :cond_0

    .line 141
    check-cast v0, Lcom/android/keyguard/KeyguardHostView;

    .end local v0    # "parent":Landroid/view/ViewParent;
    iput-object v0, p0, Lcom/android/keyguard/KeyguardScroller;->mHostView:Lcom/android/keyguard/KeyguardHostView;

    .line 144
    :cond_0
    return-void
.end method

.method protected onScrollChanged(IIII)V
    .locals 9
    .param p1, "l"    # I
    .param p2, "t"    # I
    .param p3, "oldl"    # I
    .param p4, "oldt"    # I

    .prologue
    const-wide/16 v7, 0x23

    const/4 v6, 0x3

    const/4 v2, 0x1

    const/4 v3, 0x0

    .line 686
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onScrollChanged(IIII)V

    .line 687
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 689
    .local v0, "view":Landroid/view/View;
    if-nez v0, :cond_1

    .line 755
    :cond_0
    :goto_0
    return-void

    .line 691
    :cond_1
    iget-object v1, p0, Lcom/android/keyguard/KeyguardScroller;->mStateListener:Lcom/android/keyguard/KeyguardScroller$KeyguardScrollerListener;

    if-eqz v1, :cond_2

    .line 692
    iget-object v1, p0, Lcom/android/keyguard/KeyguardScroller;->mStateListener:Lcom/android/keyguard/KeyguardScroller$KeyguardScrollerListener;

    invoke-interface {v1, p1, p2}, Lcom/android/keyguard/KeyguardScroller$KeyguardScrollerListener;->onKeyguardScrollChanged(II)V

    .line 694
    :cond_2
    iget-object v1, p0, Lcom/android/keyguard/KeyguardScroller;->mHostView:Lcom/android/keyguard/KeyguardHostView;

    if-eqz v1, :cond_3

    .line 695
    iget-object v1, p0, Lcom/android/keyguard/KeyguardScroller;->mHostView:Lcom/android/keyguard/KeyguardHostView;

    invoke-virtual {v0}, Landroid/view/View;->getBottom()I

    move-result v4

    invoke-virtual {p0}, Landroid/view/View;->getMeasuredHeight()I

    move-result v5

    sub-int/2addr v4, v5

    invoke-virtual {v1, p2, v4}, Lcom/android/keyguard/KeyguardHostView;->onScrolled(II)V

    .line 708
    :cond_3
    invoke-virtual {p0}, Landroid/view/View;->getScrollY()I

    move-result v1

    invoke-virtual {p0}, Landroid/view/View;->getMeasuredHeight()I

    move-result v4

    add-int/2addr v1, v4

    invoke-virtual {v0}, Landroid/view/View;->getBottom()I

    move-result v4

    if-lt v1, v4, :cond_7

    .line 709
    iput-boolean v2, p0, Lcom/android/keyguard/KeyguardScroller;->mScrolledToEnd:Z

    .line 710
    iget-object v1, p0, Lcom/android/keyguard/KeyguardScroller;->mStateListener:Lcom/android/keyguard/KeyguardScroller$KeyguardScrollerListener;

    if-eqz v1, :cond_4

    .line 711
    iget-object v1, p0, Lcom/android/keyguard/KeyguardScroller;->mStateListener:Lcom/android/keyguard/KeyguardScroller$KeyguardScrollerListener;

    invoke-interface {v1, v2}, Lcom/android/keyguard/KeyguardScroller$KeyguardScrollerListener;->onKeyguardScrollerStateChanged(I)V

    .line 712
    iget-object v4, p0, Lcom/android/keyguard/KeyguardScroller;->mStateListener:Lcom/android/keyguard/KeyguardScroller$KeyguardScrollerListener;

    iget v1, p0, Lcom/android/keyguard/KeyguardScroller;->mPointerDownCount:I

    if-lez v1, :cond_6

    move v1, v2

    :goto_1
    invoke-interface {v4, v2, v1}, Lcom/android/keyguard/KeyguardScroller$KeyguardScrollerListener;->onKeyguardScrollFinished(ZZ)Z

    .line 728
    :cond_4
    :goto_2
    iget-boolean v1, p0, Lcom/android/keyguard/KeyguardScroller;->mIsFling:Z

    if-eqz v1, :cond_0

    .line 729
    sub-int v1, p2, p4

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    if-gt v1, v6, :cond_a

    .line 737
    iget-object v1, p0, Lcom/android/keyguard/KeyguardScroller;->mHandler:Landroid/os/Handler;

    iget-object v2, p0, Lcom/android/keyguard/KeyguardScroller;->mFlingResetter:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 738
    iget-object v1, p0, Lcom/android/keyguard/KeyguardScroller;->mHandler:Landroid/os/Handler;

    iget-object v2, p0, Lcom/android/keyguard/KeyguardScroller;->mFlingResetter:Ljava/lang/Runnable;

    invoke-virtual {v1, v2, v7, v8}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 750
    :cond_5
    :goto_3
    iget-boolean v1, p0, Lcom/android/keyguard/KeyguardScroller;->mScrolledToEnd:Z

    if-eqz v1, :cond_0

    .line 751
    iput-boolean v3, p0, Lcom/android/keyguard/KeyguardScroller;->mIsFling:Z

    goto :goto_0

    :cond_6
    move v1, v3

    .line 712
    goto :goto_1

    .line 715
    :cond_7
    invoke-virtual {p0}, Landroid/view/View;->getScrollY()I

    move-result v1

    if-nez v1, :cond_9

    .line 716
    iput-boolean v3, p0, Lcom/android/keyguard/KeyguardScroller;->mScrolledToEnd:Z

    .line 717
    iget-object v1, p0, Lcom/android/keyguard/KeyguardScroller;->mStateListener:Lcom/android/keyguard/KeyguardScroller$KeyguardScrollerListener;

    if-eqz v1, :cond_4

    .line 718
    iget-object v1, p0, Lcom/android/keyguard/KeyguardScroller;->mStateListener:Lcom/android/keyguard/KeyguardScroller$KeyguardScrollerListener;

    const/4 v4, 0x2

    invoke-interface {v1, v4}, Lcom/android/keyguard/KeyguardScroller$KeyguardScrollerListener;->onKeyguardScrollerStateChanged(I)V

    .line 719
    iget-object v1, p0, Lcom/android/keyguard/KeyguardScroller;->mStateListener:Lcom/android/keyguard/KeyguardScroller$KeyguardScrollerListener;

    iget v4, p0, Lcom/android/keyguard/KeyguardScroller;->mPointerDownCount:I

    if-lez v4, :cond_8

    :goto_4
    invoke-interface {v1, v3, v2}, Lcom/android/keyguard/KeyguardScroller$KeyguardScrollerListener;->onKeyguardScrollFinished(ZZ)Z

    goto :goto_2

    :cond_8
    move v2, v3

    goto :goto_4

    .line 723
    :cond_9
    iput-boolean v3, p0, Lcom/android/keyguard/KeyguardScroller;->mScrolledToEnd:Z

    .line 724
    iget-object v1, p0, Lcom/android/keyguard/KeyguardScroller;->mStateListener:Lcom/android/keyguard/KeyguardScroller$KeyguardScrollerListener;

    if-eqz v1, :cond_4

    .line 725
    iget-object v1, p0, Lcom/android/keyguard/KeyguardScroller;->mStateListener:Lcom/android/keyguard/KeyguardScroller$KeyguardScrollerListener;

    invoke-interface {v1, v6}, Lcom/android/keyguard/KeyguardScroller$KeyguardScrollerListener;->onKeyguardScrollerStateChanged(I)V

    goto :goto_2

    .line 740
    :cond_a
    iget-object v1, p0, Lcom/android/keyguard/KeyguardScroller;->mHandler:Landroid/os/Handler;

    iget-object v2, p0, Lcom/android/keyguard/KeyguardScroller;->mFlingResetter:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->hasCallbacks(Ljava/lang/Runnable;)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 747
    iget-object v1, p0, Lcom/android/keyguard/KeyguardScroller;->mHandler:Landroid/os/Handler;

    iget-object v2, p0, Lcom/android/keyguard/KeyguardScroller;->mFlingResetter:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 748
    iget-object v1, p0, Lcom/android/keyguard/KeyguardScroller;->mHandler:Landroid/os/Handler;

    iget-object v2, p0, Lcom/android/keyguard/KeyguardScroller;->mFlingResetter:Ljava/lang/Runnable;

    invoke-virtual {v1, v2, v7, v8}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_3
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 10
    .param p1, "ev"    # Landroid/view/MotionEvent;

    .prologue
    const/4 v9, 0x5

    const/4 v4, 0x1

    const/4 v5, 0x0

    .line 565
    const/4 v3, 0x0

    .line 566
    .local v3, "ret":Z
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    .line 567
    .local v0, "actionMasked":I
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionIndex()I

    move-result v6

    invoke-virtual {p1, v6}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v1

    .line 570
    .local v1, "pointerId":I
    if-eqz v0, :cond_0

    if-ne v0, v9, :cond_4

    .line 572
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v6

    iput v6, p0, Lcom/android/keyguard/KeyguardScroller;->mPointerDownCount:I

    .line 580
    :cond_1
    :goto_0
    iget-boolean v6, p0, Lcom/android/keyguard/KeyguardScroller;->mScrollEnabled:Z

    if-nez v6, :cond_6

    .line 581
    const-string v6, "KeyguardScroller"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "onTouchEvent(), mScrollEnabled = "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    iget-boolean v8, p0, Lcom/android/keyguard/KeyguardScroller;->mScrollEnabled:Z

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 583
    if-eqz v0, :cond_2

    if-ne v0, v9, :cond_3

    .line 585
    :cond_2
    invoke-direct {p0, v1, v4}, Lcom/android/keyguard/KeyguardScroller;->setIgnorePointerUp(IZ)V

    .line 681
    :cond_3
    :goto_1
    return v5

    .line 573
    :cond_4
    if-ne v0, v4, :cond_1

    .line 574
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v6

    if-ne v6, v4, :cond_5

    .line 575
    iput v5, p0, Lcom/android/keyguard/KeyguardScroller;->mPointerDownCount:I

    goto :goto_0

    .line 577
    :cond_5
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v6

    iput v6, p0, Lcom/android/keyguard/KeyguardScroller;->mPointerDownCount:I

    goto :goto_0

    .line 590
    :cond_6
    iget-boolean v6, p0, Lcom/android/keyguard/KeyguardScroller;->mScrollerAnimating:Z

    if-nez v6, :cond_7

    iget-boolean v6, p0, Lcom/android/keyguard/KeyguardScroller;->mIsFling:Z

    if-eqz v6, :cond_8

    .line 591
    :cond_7
    if-nez v0, :cond_8

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v6

    float-to-int v6, v6

    invoke-direct {p0, v6}, Lcom/android/keyguard/KeyguardScroller;->insideFirstChild(I)Z

    move-result v6

    if-eqz v6, :cond_8

    .line 593
    iget-object v4, p0, Lcom/android/keyguard/KeyguardScroller;->mStateListener:Lcom/android/keyguard/KeyguardScroller$KeyguardScrollerListener;

    invoke-interface {v4, v5}, Lcom/android/keyguard/KeyguardScroller$KeyguardScrollerListener;->hideText(Z)V

    .line 597
    iput-boolean v5, p0, Lcom/android/keyguard/KeyguardScroller;->mIsFling:Z

    .line 598
    iput-boolean v5, p0, Lcom/android/keyguard/KeyguardScroller;->mHintAnimation:Z

    .line 599
    iget-object v4, p0, Lcom/android/keyguard/KeyguardScroller;->resetAnimator:Landroid/animation/ObjectAnimator;

    invoke-virtual {v4}, Landroid/animation/ValueAnimator;->cancel()V

    .line 600
    invoke-super {p0, p1}, Landroid/widget/ScrollView;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v5

    goto :goto_1

    .line 604
    :cond_8
    iget-boolean v6, p0, Lcom/android/keyguard/KeyguardScroller;->mScrollerAnimating:Z

    if-eqz v6, :cond_b

    .line 605
    const-string v5, "KeyguardScroller"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "onTouchEvent(), mScrollerAnimating = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-boolean v7, p0, Lcom/android/keyguard/KeyguardScroller;->mScrollerAnimating:Z

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 607
    if-eqz v0, :cond_9

    if-ne v0, v9, :cond_a

    .line 609
    :cond_9
    invoke-direct {p0, v1, v4}, Lcom/android/keyguard/KeyguardScroller;->setIgnorePointerUp(IZ)V

    :cond_a
    move v5, v4

    .line 611
    goto :goto_1

    .line 614
    :cond_b
    const/4 v6, 0x6

    if-ne v0, v6, :cond_c

    invoke-direct {p0, v1}, Lcom/android/keyguard/KeyguardScroller;->getIgnorePointerUp(I)Z

    move-result v6

    if-eqz v6, :cond_c

    .line 616
    const-string v6, "KeyguardScroller"

    const-string v7, "onTouchEvent() : ACTION_POINTER_UP"

    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 617
    invoke-direct {p0, v1, v5}, Lcom/android/keyguard/KeyguardScroller;->setIgnorePointerUp(IZ)V

    move v5, v4

    .line 618
    goto :goto_1

    .line 621
    :cond_c
    iget-boolean v6, p0, Lcom/android/keyguard/KeyguardScroller;->mScrolledToEnd:Z

    if-nez v6, :cond_d

    iget-object v6, p0, Lcom/android/keyguard/KeyguardScroller;->mHostView:Lcom/android/keyguard/KeyguardHostView;

    if-eqz v6, :cond_d

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v6

    iget-object v7, p0, Lcom/android/keyguard/KeyguardScroller;->mHostView:Lcom/android/keyguard/KeyguardHostView;

    invoke-virtual {v7}, Lcom/android/keyguard/KeyguardHostView;->getNotificationAreaSize()I

    move-result v7

    int-to-float v7, v7

    cmpg-float v6, v6, v7

    if-gez v6, :cond_d

    if-nez v0, :cond_d

    .line 625
    iput-boolean v4, p0, Lcom/android/keyguard/KeyguardScroller;->mInsideNotificationArea:Z

    .line 626
    const-string v4, "KeyguardScroller"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "onTouchEvent(), mInsideNotificationArea : "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-boolean v7, p0, Lcom/android/keyguard/KeyguardScroller;->mInsideNotificationArea:Z

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v4, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_1

    .line 630
    :cond_d
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v6

    float-to-int v6, v6

    invoke-direct {p0, v6}, Lcom/android/keyguard/KeyguardScroller;->insideFirstChild(I)Z

    move-result v6

    if-eqz v6, :cond_11

    iget-boolean v6, p0, Lcom/android/keyguard/KeyguardScroller;->mIsBeingDraggedX:Z

    if-nez v6, :cond_11

    .line 632
    iget-boolean v6, p0, Lcom/android/keyguard/KeyguardScroller;->mInsideNotificationArea:Z

    if-nez v6, :cond_e

    .line 633
    invoke-super {p0, p1}, Landroid/widget/ScrollView;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v3

    .line 642
    :cond_e
    :goto_2
    iget-object v6, p0, Lcom/android/keyguard/KeyguardScroller;->mHostView:Lcom/android/keyguard/KeyguardHostView;

    if-eqz v6, :cond_f

    .line 643
    iget-object v6, p0, Lcom/android/keyguard/KeyguardScroller;->mHostView:Lcom/android/keyguard/KeyguardHostView;

    invoke-virtual {v6}, Lcom/android/keyguard/KeyguardHostView;->userActivity()V

    .line 653
    :cond_f
    packed-switch v0, :pswitch_data_0

    .line 676
    :goto_3
    :pswitch_0
    iget-boolean v4, p0, Lcom/android/keyguard/KeyguardScroller;->mScrolledToEnd:Z

    if-eqz v4, :cond_10

    invoke-direct {p0, p1}, Lcom/android/keyguard/KeyguardScroller;->atLeastOnePointerInsideFirstChild(Landroid/view/MotionEvent;)Z

    move-result v4

    if-eqz v4, :cond_10

    .line 677
    const/4 v3, 0x1

    :cond_10
    move v5, v3

    .line 681
    goto/16 :goto_1

    .line 638
    :cond_11
    const/4 v3, 0x0

    goto :goto_2

    .line 656
    :pswitch_1
    iput-boolean v5, p0, Lcom/android/keyguard/KeyguardScroller;->mInsideNotificationArea:Z

    .line 657
    const-string v6, "KeyguardScroller"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "  mScrolledToEnd : "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    iget-boolean v8, p0, Lcom/android/keyguard/KeyguardScroller;->mScrolledToEnd:Z

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " mIsFling : "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    iget-boolean v8, p0, Lcom/android/keyguard/KeyguardScroller;->mIsFling:Z

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 659
    const/4 v2, 0x1

    .line 660
    .local v2, "reset":Z
    iget-object v6, p0, Lcom/android/keyguard/KeyguardScroller;->mStateListener:Lcom/android/keyguard/KeyguardScroller$KeyguardScrollerListener;

    if-eqz v6, :cond_12

    .line 661
    iget-object v6, p0, Lcom/android/keyguard/KeyguardScroller;->mStateListener:Lcom/android/keyguard/KeyguardScroller$KeyguardScrollerListener;

    iget-boolean v7, p0, Lcom/android/keyguard/KeyguardScroller;->mScrolledToEnd:Z

    iget v8, p0, Lcom/android/keyguard/KeyguardScroller;->mPointerDownCount:I

    if-lez v8, :cond_15

    :goto_4
    invoke-interface {v6, v7, v4}, Lcom/android/keyguard/KeyguardScroller$KeyguardScrollerListener;->onKeyguardScrollFinished(ZZ)Z

    move-result v2

    .line 664
    :cond_12
    iget-boolean v4, p0, Lcom/android/keyguard/KeyguardScroller;->mIsFling:Z

    if-nez v4, :cond_13

    iget-boolean v4, p0, Lcom/android/keyguard/KeyguardScroller;->mScrolledToEnd:Z

    if-nez v4, :cond_13

    if-eqz v2, :cond_13

    .line 666
    invoke-direct {p0}, Lcom/android/keyguard/KeyguardScroller;->resetView()V

    .line 669
    :cond_13
    iget-boolean v4, p0, Lcom/android/keyguard/KeyguardScroller;->mFingerMoved:Z

    if-nez v4, :cond_14

    iget-boolean v4, p0, Lcom/android/keyguard/KeyguardScroller;->mScrolledToEnd:Z

    if-eqz v4, :cond_14

    .line 670
    invoke-direct {p0}, Lcom/android/keyguard/KeyguardScroller;->resetView()V

    .line 672
    :cond_14
    invoke-direct {p0, v1, v5}, Lcom/android/keyguard/KeyguardScroller;->setIgnorePointerUp(IZ)V

    goto :goto_3

    :cond_15
    move v4, v5

    .line 661
    goto :goto_4

    .line 653
    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method public onWindowFocusChanged(Z)V
    .locals 0
    .param p1, "hasWindowFocus"    # Z

    .prologue
    .line 148
    invoke-super {p0, p1}, Landroid/view/View;->onWindowFocusChanged(Z)V

    .line 149
    if-eqz p1, :cond_0

    .line 150
    invoke-direct {p0}, Lcom/android/keyguard/KeyguardScroller;->updateBackground()V

    .line 152
    :cond_0
    return-void
.end method

.method public resetScroll()V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 325
    iget-object v0, p0, Lcom/android/keyguard/KeyguardScroller;->resetAnimator:Landroid/animation/ObjectAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->isStarted()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 326
    iget-object v0, p0, Lcom/android/keyguard/KeyguardScroller;->resetAnimator:Landroid/animation/ObjectAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 328
    :cond_0
    invoke-super {p0, v1}, Landroid/widget/ScrollView;->fling(I)V

    .line 331
    invoke-virtual {p0, v1, v1}, Landroid/widget/ScrollView;->smoothScrollTo(II)V

    .line 332
    return-void
.end method

.method public setChallengeVisibility(Z)V
    .locals 3
    .param p1, "visible"    # Z

    .prologue
    const/4 v2, 0x0

    .line 410
    if-eqz p1, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->getScrollY()I

    move-result v1

    if-nez v1, :cond_0

    .line 411
    invoke-virtual {p0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 412
    .local v0, "view":Landroid/view/View;
    invoke-virtual {v0}, Landroid/view/View;->getBottom()I

    move-result v1

    invoke-virtual {p0, v2, v1}, Landroid/widget/ScrollView;->scrollTo(II)V

    .line 414
    .end local v0    # "view":Landroid/view/View;
    :cond_0
    return-void
.end method

.method public setScrollEnabled(Z)V
    .locals 3
    .param p1, "scrollEnabled"    # Z

    .prologue
    .line 317
    iget-boolean v0, p0, Lcom/android/keyguard/KeyguardScroller;->mScrollEnabled:Z

    if-eq v0, p1, :cond_0

    .line 318
    iput-boolean p1, p0, Lcom/android/keyguard/KeyguardScroller;->mScrollEnabled:Z

    .line 319
    const-string v0, "KeyguardScroller"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setScrollEnabled("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "), mScrollEnabled = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-boolean v2, p0, Lcom/android/keyguard/KeyguardScroller;->mScrollEnabled:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 321
    :cond_0
    return-void
.end method

.method public setStateListener(Lcom/android/keyguard/KeyguardScroller$KeyguardScrollerListener;)V
    .locals 2
    .param p1, "listener"    # Lcom/android/keyguard/KeyguardScroller$KeyguardScrollerListener;

    .prologue
    .line 283
    if-nez p1, :cond_0

    .line 292
    :goto_0
    return-void

    .line 284
    :cond_0
    iput-object p1, p0, Lcom/android/keyguard/KeyguardScroller;->mStateListener:Lcom/android/keyguard/KeyguardScroller$KeyguardScrollerListener;

    .line 286
    invoke-virtual {p0}, Landroid/view/View;->getScrollY()I

    move-result v0

    if-nez v0, :cond_1

    invoke-direct {p0}, Lcom/android/keyguard/KeyguardScroller;->firstChildHasSize()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 287
    iget-object v0, p0, Lcom/android/keyguard/KeyguardScroller;->mStateListener:Lcom/android/keyguard/KeyguardScroller$KeyguardScrollerListener;

    const/4 v1, 0x2

    invoke-interface {v0, v1}, Lcom/android/keyguard/KeyguardScroller$KeyguardScrollerListener;->onKeyguardScrollerStateChanged(I)V

    goto :goto_0

    .line 290
    :cond_1
    iget-object v0, p0, Lcom/android/keyguard/KeyguardScroller;->mStateListener:Lcom/android/keyguard/KeyguardScroller$KeyguardScrollerListener;

    const/4 v1, 0x1

    invoke-interface {v0, v1}, Lcom/android/keyguard/KeyguardScroller$KeyguardScrollerListener;->onKeyguardScrollerStateChanged(I)V

    goto :goto_0
.end method
