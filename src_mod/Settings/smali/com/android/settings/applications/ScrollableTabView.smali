.class public Lcom/android/settings/applications/ScrollableTabView;
.super Landroid/widget/LinearLayout;
.source "ScrollableTabView.java"


# instance fields
.field private mAdapter:Lcom/android/settings/applications/TabAdapter;

.field private final mContainer:Landroid/widget/LinearLayout;

.field private final mContext:Landroid/content/Context;

.field private final mDividerColor:I

.field private mDividerMarginBottom:I

.field private mDividerMarginTop:I

.field private mDividerWidth:I

.field private mPager:Lcom/android/settings/widget/BounceViewPager;

.field private final mTabs:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    .line 45
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/android/settings/applications/ScrollableTabView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 46
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;

    .prologue
    .line 49
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Lcom/android/settings/applications/ScrollableTabView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 50
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 5
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;
    .param p3, "defStyle"    # I

    .prologue
    const/16 v2, 0xc

    const/4 v4, 0x0

    const/4 v3, -0x1

    .line 53
    invoke-direct {p0, p1, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 38
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/android/settings/applications/ScrollableTabView;->mTabs:Ljava/util/ArrayList;

    .line 39
    iput v4, p0, Lcom/android/settings/applications/ScrollableTabView;->mDividerColor:I

    .line 40
    iput v2, p0, Lcom/android/settings/applications/ScrollableTabView;->mDividerMarginTop:I

    .line 41
    iput v2, p0, Lcom/android/settings/applications/ScrollableTabView;->mDividerMarginBottom:I

    .line 42
    const/4 v1, 0x1

    iput v1, p0, Lcom/android/settings/applications/ScrollableTabView;->mDividerWidth:I

    .line 55
    iput-object p1, p0, Lcom/android/settings/applications/ScrollableTabView;->mContext:Landroid/content/Context;

    .line 57
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    iget v2, p0, Lcom/android/settings/applications/ScrollableTabView;->mDividerMarginTop:I

    int-to-float v2, v2

    mul-float/2addr v1, v2

    float-to-int v1, v1

    iput v1, p0, Lcom/android/settings/applications/ScrollableTabView;->mDividerMarginTop:I

    .line 58
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    iget v2, p0, Lcom/android/settings/applications/ScrollableTabView;->mDividerMarginBottom:I

    int-to-float v2, v2

    mul-float/2addr v1, v2

    float-to-int v1, v1

    iput v1, p0, Lcom/android/settings/applications/ScrollableTabView;->mDividerMarginBottom:I

    .line 59
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    iget v2, p0, Lcom/android/settings/applications/ScrollableTabView;->mDividerWidth:I

    int-to-float v2, v2

    mul-float/2addr v1, v2

    float-to-int v1, v1

    iput v1, p0, Lcom/android/settings/applications/ScrollableTabView;->mDividerWidth:I

    .line 61
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/android/settings/applications/ScrollableTabView;->mContainer:Landroid/widget/LinearLayout;

    .line 62
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 65
    .local v0, "params":Landroid/widget/LinearLayout$LayoutParams;
    iget-object v1, p0, Lcom/android/settings/applications/ScrollableTabView;->mContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 66
    iget-object v1, p0, Lcom/android/settings/applications/ScrollableTabView;->mContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 68
    iget-object v1, p0, Lcom/android/settings/applications/ScrollableTabView;->mContainer:Landroid/widget/LinearLayout;

    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 69
    return-void
.end method

.method static synthetic access$000(Lcom/android/settings/applications/ScrollableTabView;)Lcom/android/settings/widget/BounceViewPager;
    .locals 1
    .param p0, "x0"    # Lcom/android/settings/applications/ScrollableTabView;

    .prologue
    .line 32
    iget-object v0, p0, Lcom/android/settings/applications/ScrollableTabView;->mPager:Lcom/android/settings/widget/BounceViewPager;

    return-object v0
.end method

.method private initTabs()V
    .locals 7

    .prologue
    .line 89
    iget-object v4, p0, Lcom/android/settings/applications/ScrollableTabView;->mContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v4}, Landroid/view/ViewGroup;->removeAllViews()V

    .line 90
    iget-object v4, p0, Lcom/android/settings/applications/ScrollableTabView;->mTabs:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->clear()V

    .line 92
    iget-object v4, p0, Lcom/android/settings/applications/ScrollableTabView;->mAdapter:Lcom/android/settings/applications/TabAdapter;

    if-nez v4, :cond_0

    .line 123
    :goto_0
    return-void

    .line 95
    :cond_0
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1
    iget-object v4, p0, Lcom/android/settings/applications/ScrollableTabView;->mPager:Lcom/android/settings/widget/BounceViewPager;

    invoke-virtual {v4}, Landroid/support/v4/view/ViewPager;->getAdapter()Landroid/support/v4/view/PagerAdapter;

    move-result-object v4

    invoke-virtual {v4}, Landroid/support/v4/view/PagerAdapter;->getCount()I

    move-result v4

    if-ge v0, v4, :cond_1

    .line 97
    move v1, v0

    .line 99
    .local v1, "index":I
    iget-object v4, p0, Lcom/android/settings/applications/ScrollableTabView;->mAdapter:Lcom/android/settings/applications/TabAdapter;

    invoke-interface {v4, v0}, Lcom/android/settings/applications/TabAdapter;->getView(I)Landroid/view/View;

    move-result-object v3

    .line 100
    .local v3, "tab":Landroid/view/View;
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, 0x0

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    const v6, 0x7f0d0031

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v5

    float-to-int v5, v5

    invoke-direct {v2, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 103
    .local v2, "lp":Landroid/widget/LinearLayout$LayoutParams;
    const/high16 v4, 0x3f800000    # 1.0f

    iput v4, v2, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    .line 104
    iget-object v4, p0, Lcom/android/settings/applications/ScrollableTabView;->mContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 105
    invoke-virtual {v3, v2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 106
    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Landroid/view/View;->setFocusable(Z)V

    .line 108
    iget-object v4, p0, Lcom/android/settings/applications/ScrollableTabView;->mTabs:Ljava/util/ArrayList;

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 110
    new-instance v4, Lcom/android/settings/applications/ScrollableTabView$1;

    invoke-direct {v4, p0, v1}, Lcom/android/settings/applications/ScrollableTabView$1;-><init>(Lcom/android/settings/applications/ScrollableTabView;I)V

    invoke-virtual {v3, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 95
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 122
    .end local v1    # "index":I
    .end local v2    # "lp":Landroid/widget/LinearLayout$LayoutParams;
    .end local v3    # "tab":Landroid/view/View;
    :cond_1
    iget-object v4, p0, Lcom/android/settings/applications/ScrollableTabView;->mPager:Lcom/android/settings/widget/BounceViewPager;

    invoke-virtual {v4}, Landroid/support/v4/view/ViewPager;->getCurrentItem()I

    move-result v4

    invoke-virtual {p0, v4}, Lcom/android/settings/applications/ScrollableTabView;->selectTab(I)V

    goto :goto_0
.end method


# virtual methods
.method protected onLayout(ZIIII)V
    .locals 1
    .param p1, "changed"    # Z
    .param p2, "l"    # I
    .param p3, "t"    # I
    .param p4, "r"    # I
    .param p5, "b"    # I

    .prologue
    .line 127
    invoke-super/range {p0 .. p5}, Landroid/widget/LinearLayout;->onLayout(ZIIII)V

    .line 129
    if-eqz p1, :cond_0

    .line 130
    iget-object v0, p0, Lcom/android/settings/applications/ScrollableTabView;->mPager:Lcom/android/settings/widget/BounceViewPager;

    invoke-virtual {v0}, Landroid/support/v4/view/ViewPager;->getCurrentItem()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/android/settings/applications/ScrollableTabView;->selectTab(I)V

    .line 131
    :cond_0
    return-void
.end method

.method public selectTab(I)V
    .locals 3
    .param p1, "position"    # I

    .prologue
    .line 148
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v2, p0, Lcom/android/settings/applications/ScrollableTabView;->mContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-ge v0, v2, :cond_1

    .line 149
    iget-object v2, p0, Lcom/android/settings/applications/ScrollableTabView;->mContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 150
    .local v1, "tab":Landroid/view/View;
    if-ne v0, p1, :cond_0

    const/4 v2, 0x1

    :goto_1
    invoke-virtual {v1, v2}, Landroid/view/View;->setSelected(Z)V

    .line 148
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 150
    :cond_0
    const/4 v2, 0x0

    goto :goto_1

    .line 152
    .end local v1    # "tab":Landroid/view/View;
    :cond_1
    return-void
.end method

.method public setAdapter(Lcom/android/settings/applications/TabAdapter;)V
    .locals 1
    .param p1, "adapter"    # Lcom/android/settings/applications/TabAdapter;

    .prologue
    .line 72
    iput-object p1, p0, Lcom/android/settings/applications/ScrollableTabView;->mAdapter:Lcom/android/settings/applications/TabAdapter;

    .line 74
    iget-object v0, p0, Lcom/android/settings/applications/ScrollableTabView;->mPager:Lcom/android/settings/widget/BounceViewPager;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/settings/applications/ScrollableTabView;->mAdapter:Lcom/android/settings/applications/TabAdapter;

    if-eqz v0, :cond_0

    .line 75
    invoke-direct {p0}, Lcom/android/settings/applications/ScrollableTabView;->initTabs()V

    .line 77
    :cond_0
    return-void
.end method

.method public setViewPager(Lcom/android/settings/widget/BounceViewPager;)V
    .locals 1
    .param p1, "pager"    # Lcom/android/settings/widget/BounceViewPager;

    .prologue
    .line 80
    iput-object p1, p0, Lcom/android/settings/applications/ScrollableTabView;->mPager:Lcom/android/settings/widget/BounceViewPager;

    .line 82
    iget-object v0, p0, Lcom/android/settings/applications/ScrollableTabView;->mPager:Lcom/android/settings/widget/BounceViewPager;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/settings/applications/ScrollableTabView;->mAdapter:Lcom/android/settings/applications/TabAdapter;

    if-eqz v0, :cond_0

    .line 83
    invoke-direct {p0}, Lcom/android/settings/applications/ScrollableTabView;->initTabs()V

    .line 85
    :cond_0
    return-void
.end method
