.class public Lcom/nokia/homescreen/fastlane/FastlaneView;
.super Landroid/widget/LinearLayout;
.source "FastlaneView.java"

# interfaces
.implements Lcom/nokia/homescreen/fastlane/FastlanePage$FastlaneScrollInfo;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/nokia/homescreen/fastlane/FastlaneView$SmoothScroller;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String;


# instance fields
.field private mFutureView:Landroid/view/View;

.field private mFutureViewLayoutParams:Landroid/widget/LinearLayout$LayoutParams;

.field mIsScrolling:Z

.field private mLastY:F

.field private mLongClickHelper:Lcom/nokia/homescreen/utils/LongClickHelper;

.field private mRecentAdapter:Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;

.field private mRecentHeaderView:Landroid/view/View;

.field private mRecentList:Landroid/widget/ListView;

.field private mSmoothScroller:Lcom/nokia/homescreen/fastlane/FastlaneView$SmoothScroller;

.field private mTouchSlop:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 48
    const-class v0, Lcom/nokia/homescreen/fastlane/FastlaneView;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/nokia/homescreen/fastlane/FastlaneView;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    .line 78
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 63
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/nokia/homescreen/fastlane/FastlaneView;->mIsScrolling:Z

    .line 79
    invoke-direct {p0}, Lcom/nokia/homescreen/fastlane/FastlaneView;->init()V

    .line 80
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;

    .prologue
    .line 73
    invoke-direct {p0, p1, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 63
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/nokia/homescreen/fastlane/FastlaneView;->mIsScrolling:Z

    .line 74
    invoke-direct {p0}, Lcom/nokia/homescreen/fastlane/FastlaneView;->init()V

    .line 75
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;
    .param p3, "defStyle"    # I

    .prologue
    .line 68
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 63
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/nokia/homescreen/fastlane/FastlaneView;->mIsScrolling:Z

    .line 69
    invoke-direct {p0}, Lcom/nokia/homescreen/fastlane/FastlaneView;->init()V

    .line 70
    return-void
.end method

.method static synthetic access$000(Lcom/nokia/homescreen/fastlane/FastlaneView;)Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;
    .locals 1
    .param p0, "x0"    # Lcom/nokia/homescreen/fastlane/FastlaneView;

    .prologue
    .line 46
    iget-object v0, p0, Lcom/nokia/homescreen/fastlane/FastlaneView;->mRecentAdapter:Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;

    return-object v0
.end method

.method private handleMove(Landroid/view/MotionEvent;)Z
    .locals 4
    .param p1, "ev"    # Landroid/view/MotionEvent;

    .prologue
    .line 295
    iget v2, p0, Lcom/nokia/homescreen/fastlane/FastlaneView;->mLastY:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    sub-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 296
    .local v0, "diff":I
    if-gez v0, :cond_0

    const/4 v1, 0x1

    .line 297
    .local v1, "isMoveDown":Z
    :goto_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    iput v2, p0, Lcom/nokia/homescreen/fastlane/FastlaneView;->mLastY:F

    .line 298
    if-eqz v1, :cond_1

    .line 299
    invoke-direct {p0, v0}, Lcom/nokia/homescreen/fastlane/FastlaneView;->performMoveDown(I)Z

    move-result v2

    .line 301
    :goto_1
    return v2

    .line 296
    .end local v1    # "isMoveDown":Z
    :cond_0
    const/4 v1, 0x0

    goto :goto_0

    .line 301
    .restart local v1    # "isMoveDown":Z
    :cond_1
    invoke-direct {p0, v0}, Lcom/nokia/homescreen/fastlane/FastlaneView;->performMoveUp(I)Z

    move-result v2

    goto :goto_1
.end method

.method private handleUp(Landroid/view/MotionEvent;)Z
    .locals 5
    .param p1, "ev"    # Landroid/view/MotionEvent;

    .prologue
    const/4 v4, 0x0

    .line 340
    iget-object v1, p0, Lcom/nokia/homescreen/fastlane/FastlaneView;->mFutureView:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getHeight()I

    move-result v0

    .line 341
    .local v0, "futureHeight":I
    invoke-virtual {p0}, Landroid/view/View;->getScrollY()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    int-to-float v1, v1

    int-to-float v2, v0

    const v3, 0x3f19999a    # 0.6f

    mul-float/2addr v2, v3

    cmpg-float v1, v1, v2

    if-gez v1, :cond_0

    .line 342
    iget-object v1, p0, Lcom/nokia/homescreen/fastlane/FastlaneView;->mSmoothScroller:Lcom/nokia/homescreen/fastlane/FastlaneView$SmoothScroller;

    invoke-virtual {v1, v4}, Lcom/nokia/homescreen/fastlane/FastlaneView$SmoothScroller;->scroll(I)V

    .line 346
    :goto_0
    iput-boolean v4, p0, Lcom/nokia/homescreen/fastlane/FastlaneView;->mIsScrolling:Z

    .line 347
    const/4 v1, 0x1

    return v1

    .line 344
    :cond_0
    iget-object v1, p0, Lcom/nokia/homescreen/fastlane/FastlaneView;->mSmoothScroller:Lcom/nokia/homescreen/fastlane/FastlaneView$SmoothScroller;

    neg-int v2, v0

    invoke-virtual {v1, v2}, Lcom/nokia/homescreen/fastlane/FastlaneView$SmoothScroller;->scroll(I)V

    goto :goto_0
.end method

.method private init()V
    .locals 5

    .prologue
    .line 83
    const/4 v2, 0x1

    invoke-virtual {p0, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 85
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x2

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iput-object v2, p0, Lcom/nokia/homescreen/fastlane/FastlaneView;->mFutureViewLayoutParams:Landroid/widget/LinearLayout$LayoutParams;

    .line 88
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v1

    .line 89
    .local v1, "vc":Landroid/view/ViewConfiguration;
    invoke-virtual {v1}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result v2

    iput v2, p0, Lcom/nokia/homescreen/fastlane/FastlaneView;->mTouchSlop:I

    .line 92
    new-instance v0, Landroid/view/ViewStub;

    iget-object v2, p0, Landroid/view/View;->mContext:Landroid/content/Context;

    invoke-direct {v0, v2}, Landroid/view/ViewStub;-><init>(Landroid/content/Context;)V

    .line 93
    .local v0, "stub":Landroid/view/ViewStub;
    invoke-virtual {p0, v0}, Lcom/nokia/homescreen/fastlane/FastlaneView;->setFutureView(Landroid/view/View;)V

    .line 95
    invoke-direct {p0}, Lcom/nokia/homescreen/fastlane/FastlaneView;->initRecentList()V

    .line 97
    new-instance v2, Lcom/nokia/homescreen/fastlane/FastlaneView$SmoothScroller;

    invoke-direct {v2, p0}, Lcom/nokia/homescreen/fastlane/FastlaneView$SmoothScroller;-><init>(Landroid/view/ViewGroup;)V

    iput-object v2, p0, Lcom/nokia/homescreen/fastlane/FastlaneView;->mSmoothScroller:Lcom/nokia/homescreen/fastlane/FastlaneView$SmoothScroller;

    .line 98
    new-instance v2, Lcom/nokia/homescreen/utils/LongClickHelper;

    invoke-direct {v2, p0}, Lcom/nokia/homescreen/utils/LongClickHelper;-><init>(Landroid/view/View;)V

    iput-object v2, p0, Lcom/nokia/homescreen/fastlane/FastlaneView;->mLongClickHelper:Lcom/nokia/homescreen/utils/LongClickHelper;

    .line 99
    return-void
.end method

.method private initRecentList()V
    .locals 7

    .prologue
    const/4 v6, -0x1

    const/4 v5, 0x0

    const/4 v4, 0x0

    .line 102
    new-instance v2, Lcom/nokia/homescreen/fastlane/FastlaneView$1;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v2, p0, v3}, Lcom/nokia/homescreen/fastlane/FastlaneView$1;-><init>(Lcom/nokia/homescreen/fastlane/FastlaneView;Landroid/content/Context;)V

    iput-object v2, p0, Lcom/nokia/homescreen/fastlane/FastlaneView;->mRecentList:Landroid/widget/ListView;

    .line 116
    iget-object v2, p0, Lcom/nokia/homescreen/fastlane/FastlaneView;->mRecentList:Landroid/widget/ListView;

    invoke-virtual {v2, v5}, Landroid/widget/ListView;->setDivider(Landroid/graphics/drawable/Drawable;)V

    .line 117
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 118
    .local v1, "lp":Landroid/widget/LinearLayout$LayoutParams;
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    const-string v3, "layout_inflater"

    invoke-virtual {v2, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/LayoutInflater;

    .line 120
    .local v0, "li":Landroid/view/LayoutInflater;
    const v2, 0x7f030012

    invoke-virtual {v0, v2, v5}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v2

    iput-object v2, p0, Lcom/nokia/homescreen/fastlane/FastlaneView;->mRecentHeaderView:Landroid/view/View;

    .line 122
    iget-object v2, p0, Lcom/nokia/homescreen/fastlane/FastlaneView;->mRecentHeaderView:Landroid/view/View;

    new-instance v3, Lcom/nokia/homescreen/fastlane/FastlaneView$2;

    invoke-direct {v3, p0}, Lcom/nokia/homescreen/fastlane/FastlaneView$2;-><init>(Lcom/nokia/homescreen/fastlane/FastlaneView;)V

    invoke-virtual {v2, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 129
    iget-object v2, p0, Lcom/nokia/homescreen/fastlane/FastlaneView;->mRecentList:Landroid/widget/ListView;

    invoke-virtual {v2, v4}, Landroid/view/View;->setVerticalFadingEdgeEnabled(Z)V

    .line 130
    iget-object v2, p0, Lcom/nokia/homescreen/fastlane/FastlaneView;->mRecentList:Landroid/widget/ListView;

    invoke-virtual {v2, v4}, Landroid/view/View;->setVerticalScrollBarEnabled(Z)V

    .line 131
    iget-object v2, p0, Lcom/nokia/homescreen/fastlane/FastlaneView;->mRecentList:Landroid/widget/ListView;

    const v3, 0x3f266666    # 0.65f

    invoke-virtual {v2, v3}, Landroid/widget/AbsListView;->setVelocityScale(F)V

    .line 133
    iget-object v2, p0, Lcom/nokia/homescreen/fastlane/FastlaneView;->mRecentList:Landroid/widget/ListView;

    const/4 v3, 0x1

    invoke-virtual {p0, v2, v3, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 134
    iget-object v2, p0, Lcom/nokia/homescreen/fastlane/FastlaneView;->mRecentList:Landroid/widget/ListView;

    iget-object v3, p0, Lcom/nokia/homescreen/fastlane/FastlaneView;->mRecentHeaderView:Landroid/view/View;

    invoke-virtual {v2, v3, v5, v4}, Landroid/widget/ListView;->addHeaderView(Landroid/view/View;Ljava/lang/Object;Z)V

    .line 135
    iget-object v2, p0, Lcom/nokia/homescreen/fastlane/FastlaneView;->mRecentList:Landroid/widget/ListView;

    iget-object v3, p0, Lcom/nokia/homescreen/fastlane/FastlaneView;->mRecentAdapter:Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;

    invoke-virtual {v2, v3}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 136
    iget-object v2, p0, Lcom/nokia/homescreen/fastlane/FastlaneView;->mRecentList:Landroid/widget/ListView;

    new-instance v3, Lcom/nokia/homescreen/fastlane/FastlaneView$3;

    invoke-direct {v3, p0}, Lcom/nokia/homescreen/fastlane/FastlaneView$3;-><init>(Lcom/nokia/homescreen/fastlane/FastlaneView;)V

    invoke-virtual {v2, v3}, Landroid/widget/AbsListView;->setOnScrollListener(Landroid/widget/AbsListView$OnScrollListener;)V

    .line 147
    return-void
.end method

.method private isAfterItems(I)Z
    .locals 6
    .param p1, "y"    # I

    .prologue
    const/4 v3, 0x0

    .line 327
    iget-object v4, p0, Lcom/nokia/homescreen/fastlane/FastlaneView;->mRecentList:Landroid/widget/ListView;

    invoke-virtual {v4}, Landroid/widget/AdapterView;->getCount()I

    move-result v4

    add-int/lit8 v2, v4, -0x1

    .line 328
    .local v2, "lastPos":I
    iget-object v4, p0, Lcom/nokia/homescreen/fastlane/FastlaneView;->mRecentList:Landroid/widget/ListView;

    invoke-virtual {v4}, Landroid/widget/AdapterView;->getLastVisiblePosition()I

    move-result v4

    if-ne v4, v2, :cond_0

    .line 329
    iget-object v4, p0, Lcom/nokia/homescreen/fastlane/FastlaneView;->mRecentList:Landroid/widget/ListView;

    invoke-virtual {v4, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 330
    .local v1, "lastChild":Landroid/view/View;
    if-eqz v1, :cond_0

    .line 332
    invoke-virtual {p0}, Landroid/view/View;->getScrollY()I

    move-result v4

    neg-int v4, v4

    invoke-virtual {v1}, Landroid/view/View;->getBottom()I

    move-result v5

    add-int v0, v4, v5

    .line 333
    .local v0, "itemBottom":I
    if-le p1, v0, :cond_0

    const/4 v3, 0x1

    .line 336
    .end local v0    # "itemBottom":I
    .end local v1    # "lastChild":Landroid/view/View;
    :cond_0
    return v3
.end method

.method private isFirstItemVisible()Z
    .locals 2

    .prologue
    const/4 v0, 0x0

    .line 310
    iget-object v1, p0, Lcom/nokia/homescreen/fastlane/FastlaneView;->mRecentList:Landroid/widget/ListView;

    invoke-virtual {v1}, Landroid/widget/AdapterView;->getFirstVisiblePosition()I

    move-result v1

    if-nez v1, :cond_0

    iget-object v1, p0, Lcom/nokia/homescreen/fastlane/FastlaneView;->mRecentList:Landroid/widget/ListView;

    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getTop()I

    move-result v1

    if-ltz v1, :cond_0

    const/4 v0, 0x1

    :cond_0
    return v0
.end method

.method private isFutureViewVisible()Z
    .locals 1

    .prologue
    .line 306
    invoke-virtual {p0}, Landroid/view/View;->getScrollY()I

    move-result v0

    if-gez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private isLastItemVisible()Z
    .locals 7

    .prologue
    const/4 v4, 0x0

    .line 315
    iget-object v5, p0, Lcom/nokia/homescreen/fastlane/FastlaneView;->mRecentList:Landroid/widget/ListView;

    invoke-virtual {v5}, Landroid/widget/AdapterView;->getCount()I

    move-result v5

    add-int/lit8 v1, v5, -0x1

    .line 316
    .local v1, "lastPos":I
    iget-object v5, p0, Lcom/nokia/homescreen/fastlane/FastlaneView;->mRecentList:Landroid/widget/ListView;

    invoke-virtual {v5}, Landroid/widget/AdapterView;->getLastVisiblePosition()I

    move-result v5

    if-ne v5, v1, :cond_0

    .line 318
    iget-object v5, p0, Lcom/nokia/homescreen/fastlane/FastlaneView;->mRecentList:Landroid/widget/ListView;

    invoke-virtual {v5}, Landroid/widget/AdapterView;->getLastVisiblePosition()I

    move-result v5

    iget-object v6, p0, Lcom/nokia/homescreen/fastlane/FastlaneView;->mRecentList:Landroid/widget/ListView;

    invoke-virtual {v6}, Landroid/widget/AdapterView;->getFirstVisiblePosition()I

    move-result v6

    sub-int v3, v5, v6

    .line 319
    .local v3, "realChildPos":I
    iget-object v5, p0, Lcom/nokia/homescreen/fastlane/FastlaneView;->mRecentList:Landroid/widget/ListView;

    invoke-virtual {v5, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    invoke-virtual {v5}, Landroid/view/View;->getBottom()I

    move-result v0

    .line 320
    .local v0, "itemBottom":I
    iget-object v5, p0, Lcom/nokia/homescreen/fastlane/FastlaneView;->mRecentList:Landroid/widget/ListView;

    invoke-virtual {v5}, Landroid/view/View;->getBottom()I

    move-result v2

    .line 321
    .local v2, "listBottom":I
    if-lt v2, v0, :cond_0

    const/4 v4, 0x1

    .line 323
    .end local v0    # "itemBottom":I
    .end local v2    # "listBottom":I
    .end local v3    # "realChildPos":I
    :cond_0
    return v4
.end method

.method private performMoveDown(I)Z
    .locals 5
    .param p1, "diff"    # I

    .prologue
    const/4 v2, 0x0

    .line 351
    iget-object v3, p0, Lcom/nokia/homescreen/fastlane/FastlaneView;->mFutureView:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getHeight()I

    move-result v0

    .line 352
    .local v0, "futureHeight":I
    invoke-direct {p0}, Lcom/nokia/homescreen/fastlane/FastlaneView;->isFirstItemVisible()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 353
    invoke-virtual {p0}, Landroid/view/View;->getScrollY()I

    move-result v3

    add-int v1, v3, p1

    .line 354
    .local v1, "newScrollY":I
    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v3

    add-int/lit8 v4, v0, 0x23

    if-le v3, v4, :cond_0

    .line 355
    add-int/lit8 v3, v0, 0x23

    neg-int v1, v3

    .line 357
    :cond_0
    invoke-virtual {p0, v2, v1}, Landroid/view/View;->scrollTo(II)V

    .line 358
    const/4 v2, 0x1

    .line 360
    .end local v1    # "newScrollY":I
    :cond_1
    return v2
.end method

.method private performMoveUp(I)Z
    .locals 4
    .param p1, "diff"    # I

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 364
    invoke-direct {p0}, Lcom/nokia/homescreen/fastlane/FastlaneView;->isFutureViewVisible()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-direct {p0}, Lcom/nokia/homescreen/fastlane/FastlaneView;->isFirstItemVisible()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 365
    invoke-virtual {p0}, Landroid/view/View;->getScrollY()I

    move-result v3

    add-int v0, v3, p1

    .line 366
    .local v0, "newScrollY":I
    if-lez v0, :cond_0

    .line 367
    const/4 v0, 0x0

    .line 369
    :cond_0
    invoke-virtual {p0, v2, v0}, Landroid/view/View;->scrollTo(II)V

    .line 384
    .end local v0    # "newScrollY":I
    :goto_0
    return v1

    .line 373
    :cond_1
    invoke-direct {p0}, Lcom/nokia/homescreen/fastlane/FastlaneView;->isLastItemVisible()Z

    move-result v3

    if-eqz v3, :cond_3

    .line 374
    invoke-virtual {p0}, Landroid/view/View;->getScrollY()I

    move-result v3

    add-int v0, v3, p1

    .line 375
    .restart local v0    # "newScrollY":I
    const/16 v3, 0x23

    if-le v0, v3, :cond_2

    .line 376
    const/16 v0, 0x23

    .line 378
    :cond_2
    invoke-virtual {p0, v2, v0}, Landroid/view/View;->scrollTo(II)V

    goto :goto_0

    .end local v0    # "newScrollY":I
    :cond_3
    move v1, v2

    .line 384
    goto :goto_0
.end method


# virtual methods
.method public disableScroll(Z)V
    .locals 2
    .param p1, "disable"    # Z

    .prologue
    .line 475
    iget-object v1, p0, Lcom/nokia/homescreen/fastlane/FastlaneView;->mRecentList:Landroid/widget/ListView;

    if-nez p1, :cond_0

    const/4 v0, 0x1

    :goto_0
    invoke-virtual {v1, v0}, Landroid/view/View;->setEnabled(Z)V

    .line 476
    return-void

    .line 475
    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 6
    .param p1, "ev"    # Landroid/view/MotionEvent;

    .prologue
    const/4 v2, 0x1

    const/4 v3, 0x0

    .line 213
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v4

    packed-switch v4, :pswitch_data_0

    :cond_0
    :goto_0
    move v2, v3

    .line 271
    :cond_1
    :goto_1
    return v2

    .line 217
    :pswitch_0
    iget-boolean v2, p0, Lcom/nokia/homescreen/fastlane/FastlaneView;->mIsScrolling:Z

    if-nez v2, :cond_3

    .line 218
    iget-object v2, p0, Lcom/nokia/homescreen/fastlane/FastlaneView;->mLongClickHelper:Lcom/nokia/homescreen/utils/LongClickHelper;

    invoke-virtual {v2}, Lcom/nokia/homescreen/utils/LongClickHelper;->hasPerformedLongPress()Z

    move-result v0

    .line 219
    .local v0, "longClick":Z
    iget-object v2, p0, Lcom/nokia/homescreen/fastlane/FastlaneView;->mLongClickHelper:Lcom/nokia/homescreen/utils/LongClickHelper;

    invoke-virtual {v2}, Lcom/nokia/homescreen/utils/LongClickHelper;->cancelLongPress()V

    .line 220
    iget v2, p0, Lcom/nokia/homescreen/fastlane/FastlaneView;->mLastY:F

    float-to-int v2, v2

    invoke-direct {p0, v2}, Lcom/nokia/homescreen/fastlane/FastlaneView;->isAfterItems(I)Z

    move-result v2

    if-eqz v2, :cond_2

    if-nez v0, :cond_2

    .line 221
    invoke-virtual {p0}, Landroid/view/View;->performClick()Z

    goto :goto_0

    .line 223
    :cond_2
    if-eqz v0, :cond_3

    .line 224
    iget-object v2, p0, Lcom/nokia/homescreen/fastlane/FastlaneView;->mRecentAdapter:Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;

    invoke-virtual {v2}, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;->isEditMode()Z

    move-result v2

    if-nez v2, :cond_3

    .line 225
    invoke-virtual {p0}, Landroid/view/View;->performLongClick()Z

    .line 233
    .end local v0    # "longClick":Z
    :cond_3
    :pswitch_1
    iput-boolean v3, p0, Lcom/nokia/homescreen/fastlane/FastlaneView;->mIsScrolling:Z

    .line 234
    iget-object v2, p0, Lcom/nokia/homescreen/fastlane/FastlaneView;->mLongClickHelper:Lcom/nokia/homescreen/utils/LongClickHelper;

    invoke-virtual {v2}, Lcom/nokia/homescreen/utils/LongClickHelper;->cancelLongPress()V

    goto :goto_0

    .line 239
    :pswitch_2
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    iput v2, p0, Lcom/nokia/homescreen/fastlane/FastlaneView;->mLastY:F

    .line 240
    iget-boolean v2, p0, Lcom/nokia/homescreen/fastlane/FastlaneView;->mIsScrolling:Z

    if-nez v2, :cond_0

    .line 241
    iget-object v2, p0, Lcom/nokia/homescreen/fastlane/FastlaneView;->mRecentAdapter:Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;

    invoke-virtual {v2}, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;->isEditMode()Z

    move-result v2

    if-nez v2, :cond_0

    .line 242
    iget-object v2, p0, Lcom/nokia/homescreen/fastlane/FastlaneView;->mLongClickHelper:Lcom/nokia/homescreen/utils/LongClickHelper;

    invoke-virtual {v2}, Lcom/nokia/homescreen/utils/LongClickHelper;->postCheckForLongPress()V

    goto :goto_0

    .line 248
    :pswitch_3
    iget-boolean v4, p0, Lcom/nokia/homescreen/fastlane/FastlaneView;->mIsScrolling:Z

    if-nez v4, :cond_1

    .line 254
    iget v4, p0, Lcom/nokia/homescreen/fastlane/FastlaneView;->mLastY:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v5

    sub-float/2addr v4, v5

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v4

    float-to-int v1, v4

    .line 255
    .local v1, "yDiff":I
    iget v4, p0, Lcom/nokia/homescreen/fastlane/FastlaneView;->mTouchSlop:I

    if-lt v1, v4, :cond_0

    .line 258
    iget-object v4, p0, Lcom/nokia/homescreen/fastlane/FastlaneView;->mLongClickHelper:Lcom/nokia/homescreen/utils/LongClickHelper;

    invoke-virtual {v4}, Lcom/nokia/homescreen/utils/LongClickHelper;->cancelLongPress()V

    .line 260
    invoke-direct {p0, p1}, Lcom/nokia/homescreen/fastlane/FastlaneView;->handleMove(Landroid/view/MotionEvent;)Z

    move-result v4

    iput-boolean v4, p0, Lcom/nokia/homescreen/fastlane/FastlaneView;->mIsScrolling:Z

    .line 261
    iget-boolean v4, p0, Lcom/nokia/homescreen/fastlane/FastlaneView;->mIsScrolling:Z

    if-eqz v4, :cond_0

    goto :goto_1

    .line 213
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_0
        :pswitch_3
        :pswitch_1
    .end packed-switch
.end method

.method protected onMeasure(II)V
    .locals 3
    .param p1, "widthMeasureSpec"    # I
    .param p2, "heightMeasureSpec"    # I

    .prologue
    .line 176
    invoke-super {p0, p1, p2}, Landroid/widget/LinearLayout;->onMeasure(II)V

    .line 178
    iget-object v1, p0, Lcom/nokia/homescreen/fastlane/FastlaneView;->mFutureView:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getMeasuredHeight()I

    move-result v0

    .line 181
    .local v0, "height":I
    iget-object v1, p0, Lcom/nokia/homescreen/fastlane/FastlaneView;->mFutureViewLayoutParams:Landroid/widget/LinearLayout$LayoutParams;

    neg-int v2, v0

    iput v2, v1, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .line 182
    iget-object v1, p0, Lcom/nokia/homescreen/fastlane/FastlaneView;->mFutureView:Landroid/view/View;

    iget-object v2, p0, Lcom/nokia/homescreen/fastlane/FastlaneView;->mFutureViewLayoutParams:Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {v1, v2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 184
    invoke-direct {p0}, Lcom/nokia/homescreen/fastlane/FastlaneView;->isFutureViewVisible()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 185
    const/4 v1, 0x0

    neg-int v2, v0

    invoke-virtual {p0, v1, v2}, Landroid/view/View;->scrollTo(II)V

    .line 187
    :cond_0
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1
    .param p1, "ev"    # Landroid/view/MotionEvent;

    .prologue
    .line 276
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    packed-switch v0, :pswitch_data_0

    .line 291
    :goto_0
    invoke-super {p0, p1}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    :goto_1
    return v0

    .line 278
    :pswitch_0
    invoke-direct {p0, p1}, Lcom/nokia/homescreen/fastlane/FastlaneView;->handleMove(Landroid/view/MotionEvent;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 279
    const/4 v0, 0x1

    goto :goto_1

    .line 281
    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/nokia/homescreen/fastlane/FastlaneView;->mIsScrolling:Z

    goto :goto_0

    .line 286
    :pswitch_1
    invoke-direct {p0, p1}, Lcom/nokia/homescreen/fastlane/FastlaneView;->handleUp(Landroid/view/MotionEvent;)Z

    goto :goto_0

    .line 276
    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method public resetView()V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 464
    iget-object v0, p0, Lcom/nokia/homescreen/fastlane/FastlaneView;->mRecentList:Landroid/widget/ListView;

    invoke-virtual {v0, v1, v1}, Landroid/widget/ListView;->setSelectionFromTop(II)V

    .line 465
    invoke-virtual {p0, v1, v1}, Landroid/view/View;->scrollTo(II)V

    .line 466
    return-void
.end method

.method public setEditMode(Z)V
    .locals 3
    .param p1, "enabled"    # Z

    .prologue
    .line 469
    iget-object v1, p0, Lcom/nokia/homescreen/fastlane/FastlaneView;->mRecentHeaderView:Landroid/view/View;

    const v2, 0x7f08001c

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 470
    .local v0, "dimming":Landroid/view/View;
    if-eqz p1, :cond_0

    const/4 v1, 0x0

    :goto_0
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 471
    return-void

    .line 470
    :cond_0
    const/16 v1, 0x8

    goto :goto_0
.end method

.method public setEmptyRecentViewVisible(Z)V
    .locals 4
    .param p1, "visible"    # Z

    .prologue
    const/16 v3, 0x8

    .line 165
    iget-object v1, p0, Lcom/nokia/homescreen/fastlane/FastlaneView;->mRecentHeaderView:Landroid/view/View;

    const v2, 0x7f08002c

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 166
    .local v0, "emptyTextView":Landroid/view/View;
    iget-object v1, p0, Lcom/nokia/homescreen/fastlane/FastlaneView;->mRecentHeaderView:Landroid/view/View;

    const v2, 0x7f080011

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v3}, Landroid/view/View;->setVisibility(I)V

    .line 167
    if-eqz p1, :cond_0

    .line 168
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 172
    :goto_0
    return-void

    .line 170
    :cond_0
    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0
.end method

.method public setFastlaneListener(Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$FastlaneListener;)V
    .locals 2
    .param p1, "listener"    # Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$FastlaneListener;

    .prologue
    .line 204
    iget-object v0, p0, Lcom/nokia/homescreen/fastlane/FastlaneView;->mRecentAdapter:Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;

    if-nez v0, :cond_0

    .line 205
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "You have to call setTodayListAdapter() first"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 207
    :cond_0
    iget-object v0, p0, Lcom/nokia/homescreen/fastlane/FastlaneView;->mRecentAdapter:Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;

    invoke-virtual {v0, p1}, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;->setFastlaneListener(Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$FastlaneListener;)V

    .line 208
    return-void
.end method

.method public setFutureView(Landroid/view/View;)V
    .locals 2
    .param p1, "view"    # Landroid/view/View;

    .prologue
    const/4 v1, 0x0

    .line 155
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    if-lez v0, :cond_0

    .line 157
    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->removeViewAt(I)V

    .line 160
    :cond_0
    iput-object p1, p0, Lcom/nokia/homescreen/fastlane/FastlaneView;->mFutureView:Landroid/view/View;

    .line 161
    iget-object v0, p0, Lcom/nokia/homescreen/fastlane/FastlaneView;->mFutureView:Landroid/view/View;

    invoke-virtual {p0, v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;I)V

    .line 162
    return-void
.end method

.method public setRecentListAdapter(Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;)V
    .locals 1
    .param p1, "adapter"    # Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;

    .prologue
    .line 199
    iput-object p1, p0, Lcom/nokia/homescreen/fastlane/FastlaneView;->mRecentAdapter:Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;

    .line 200
    iget-object v0, p0, Lcom/nokia/homescreen/fastlane/FastlaneView;->mRecentList:Landroid/widget/ListView;

    invoke-virtual {v0, p1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 201
    return-void
.end method
