.class public Lcom/android/keyguard/SwipeChallengeLayout;
.super Landroid/widget/LinearLayout;
.source "SwipeChallengeLayout.java"

# interfaces
.implements Lcom/android/keyguard/ChallengeLayout;
.implements Lcom/android/keyguard/KeyguardScroller$KeyguardScrollerListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/keyguard/SwipeChallengeLayout$LayoutParams;,
        Lcom/android/keyguard/SwipeChallengeLayout$OnChallengeScrolledListener;
    }
.end annotation


# instance fields
.field mAnimationListener:Landroid/animation/Animator$AnimatorListener;

.field private mBouncerListener:Lcom/android/keyguard/ChallengeLayout$OnBouncerStateChangedListener;

.field protected mCallback:Lcom/android/keyguard/KeyguardSecurityCallback;

.field private mChallengeOffset:F

.field private mChallengeShowing:Z

.field private mChallengeView:Lcom/android/keyguard/KeyguardSecurityContainer;

.field private mDismissed:Z

.field private mDisplayMetrics:Landroid/util/DisplayMetrics;

.field private mHasLayout:Z

.field private mIsBouncing:Z

.field mKeyguardScroller:Lcom/android/keyguard/KeyguardScroller;

.field private mScrollListener:Lcom/android/keyguard/SwipeChallengeLayout$OnChallengeScrolledListener;

.field private mScrollState:I

.field private mSetChallengeVisible:Z

.field private mWidgetsView:Landroid/view/View;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    .line 72
    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-direct {p0, p1, v0, v1}, Lcom/android/keyguard/SwipeChallengeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 73
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;

    .prologue
    .line 76
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Lcom/android/keyguard/SwipeChallengeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 77
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;
    .param p3, "defStyle"    # I

    .prologue
    const/4 v1, 0x0

    const/4 v0, 0x0

    .line 80
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 40
    iput-boolean v0, p0, Lcom/android/keyguard/SwipeChallengeLayout;->mChallengeShowing:Z

    .line 41
    iput-boolean v0, p0, Lcom/android/keyguard/SwipeChallengeLayout;->mIsBouncing:Z

    .line 42
    iput-boolean v0, p0, Lcom/android/keyguard/SwipeChallengeLayout;->mSetChallengeVisible:Z

    .line 43
    iput-object v1, p0, Lcom/android/keyguard/SwipeChallengeLayout;->mKeyguardScroller:Lcom/android/keyguard/KeyguardScroller;

    .line 44
    iput-object v1, p0, Lcom/android/keyguard/SwipeChallengeLayout;->mCallback:Lcom/android/keyguard/KeyguardSecurityCallback;

    .line 45
    iput-boolean v0, p0, Lcom/android/keyguard/SwipeChallengeLayout;->mDismissed:Z

    .line 52
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/android/keyguard/SwipeChallengeLayout;->mChallengeOffset:F

    .line 170
    new-instance v0, Lcom/android/keyguard/SwipeChallengeLayout$1;

    invoke-direct {v0, p0}, Lcom/android/keyguard/SwipeChallengeLayout$1;-><init>(Lcom/android/keyguard/SwipeChallengeLayout;)V

    iput-object v0, p0, Lcom/android/keyguard/SwipeChallengeLayout;->mAnimationListener:Landroid/animation/Animator$AnimatorListener;

    .line 83
    invoke-virtual {p0}, Lcom/android/keyguard/SwipeChallengeLayout;->init()V

    .line 84
    return-void
.end method

.method static synthetic access$002(Lcom/android/keyguard/SwipeChallengeLayout;Z)Z
    .locals 0
    .param p0, "x0"    # Lcom/android/keyguard/SwipeChallengeLayout;
    .param p1, "x1"    # Z

    .prologue
    .line 34
    iput-boolean p1, p0, Lcom/android/keyguard/SwipeChallengeLayout;->mDismissed:Z

    return p1
.end method

.method private makeChildMeasureSpec(II)I
    .locals 3
    .param p1, "maxSize"    # I
    .param p2, "childDimen"    # I

    .prologue
    .line 320
    packed-switch p2, :pswitch_data_0

    .line 330
    const/high16 v0, 0x40000000    # 2.0f

    .line 331
    .local v0, "mode":I
    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 334
    .local v1, "size":I
    :goto_0
    invoke-static {v1, v0}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v2

    return v2

    .line 322
    .end local v0    # "mode":I
    .end local v1    # "size":I
    :pswitch_0
    const/high16 v0, -0x80000000

    .line 323
    .restart local v0    # "mode":I
    move v1, p1

    .line 324
    .restart local v1    # "size":I
    goto :goto_0

    .line 326
    .end local v0    # "mode":I
    .end local v1    # "size":I
    :pswitch_1
    const/high16 v0, 0x40000000    # 2.0f

    .line 327
    .restart local v0    # "mode":I
    move v1, p1

    .line 328
    .restart local v1    # "size":I
    goto :goto_0

    .line 320
    :pswitch_data_0
    .packed-switch -0x2
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method private sendInitialListenerUpdates()V
    .locals 3

    .prologue
    .line 198
    iget-object v1, p0, Lcom/android/keyguard/SwipeChallengeLayout;->mScrollListener:Lcom/android/keyguard/SwipeChallengeLayout$OnChallengeScrolledListener;

    if-eqz v1, :cond_0

    .line 199
    iget-object v1, p0, Lcom/android/keyguard/SwipeChallengeLayout;->mChallengeView:Lcom/android/keyguard/KeyguardSecurityContainer;

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/android/keyguard/SwipeChallengeLayout;->mChallengeView:Lcom/android/keyguard/KeyguardSecurityContainer;

    invoke-virtual {v1}, Landroid/view/View;->getTop()I

    move-result v0

    .line 200
    .local v0, "challengeTop":I
    :goto_0
    iget-object v1, p0, Lcom/android/keyguard/SwipeChallengeLayout;->mScrollListener:Lcom/android/keyguard/SwipeChallengeLayout$OnChallengeScrolledListener;

    iget v2, p0, Lcom/android/keyguard/SwipeChallengeLayout;->mChallengeOffset:F

    invoke-interface {v1, v2, v0}, Lcom/android/keyguard/SwipeChallengeLayout$OnChallengeScrolledListener;->onScrollPositionChanged(FI)V

    .line 201
    iget-object v1, p0, Lcom/android/keyguard/SwipeChallengeLayout;->mScrollListener:Lcom/android/keyguard/SwipeChallengeLayout$OnChallengeScrolledListener;

    iget v2, p0, Lcom/android/keyguard/SwipeChallengeLayout;->mScrollState:I

    invoke-interface {v1, v2}, Lcom/android/keyguard/SwipeChallengeLayout$OnChallengeScrolledListener;->onScrollStateChanged(I)V

    .line 203
    .end local v0    # "challengeTop":I
    :cond_0
    return-void

    .line 199
    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private setChallengeShowing(Z)V
    .locals 2
    .param p1, "showChallenge"    # Z

    .prologue
    .line 241
    if-nez p1, :cond_0

    .line 242
    iget-object v0, p0, Lcom/android/keyguard/SwipeChallengeLayout;->mChallengeView:Lcom/android/keyguard/KeyguardSecurityContainer;

    invoke-virtual {v0}, Lcom/android/keyguard/KeyguardSecurityContainer;->reset()V

    .line 243
    iget-object v0, p0, Lcom/android/keyguard/SwipeChallengeLayout;->mChallengeView:Lcom/android/keyguard/KeyguardSecurityContainer;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/android/keyguard/KeyguardSecurityContainer;->disableInput(Z)V

    .line 248
    :goto_0
    iget-boolean v0, p0, Lcom/android/keyguard/SwipeChallengeLayout;->mChallengeShowing:Z

    if-ne v0, p1, :cond_1

    .line 253
    :goto_1
    return-void

    .line 246
    :cond_0
    iget-object v0, p0, Lcom/android/keyguard/SwipeChallengeLayout;->mChallengeView:Lcom/android/keyguard/KeyguardSecurityContainer;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/keyguard/KeyguardSecurityContainer;->disableInput(Z)V

    goto :goto_0

    .line 252
    :cond_1
    iput-boolean p1, p0, Lcom/android/keyguard/SwipeChallengeLayout;->mChallengeShowing:Z

    goto :goto_1
.end method


# virtual methods
.method public animateEnd()Z
    .locals 13

    .prologue
    const-wide/16 v11, 0x190

    const/4 v6, 0x1

    const/4 v7, 0x0

    .line 141
    invoke-virtual {p0, v7}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 142
    .local v3, "childOne":Landroid/view/View;
    invoke-virtual {p0, v6}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    .line 144
    .local v4, "childTwo":Landroid/view/View;
    if-eqz v3, :cond_0

    if-nez v4, :cond_2

    :cond_0
    move v6, v7

    .line 163
    :cond_1
    :goto_0
    return v6

    .line 147
    :cond_2
    iget-object v8, p0, Lcom/android/keyguard/SwipeChallengeLayout;->mKeyguardScroller:Lcom/android/keyguard/KeyguardScroller;

    if-eqz v8, :cond_3

    .line 148
    iget-object v8, p0, Lcom/android/keyguard/SwipeChallengeLayout;->mKeyguardScroller:Lcom/android/keyguard/KeyguardScroller;

    invoke-virtual {v8, v7}, Lcom/android/keyguard/KeyguardScroller;->setScrollEnabled(Z)V

    .line 151
    :cond_3
    invoke-virtual {v3}, Landroid/view/View;->getMeasuredHeight()I

    move-result v5

    .line 152
    .local v5, "imageHeight":I
    invoke-virtual {v4}, Landroid/view/View;->getMeasuredHeight()I

    move-result v2

    .line 154
    .local v2, "challengeHeight":I
    const-string v8, "y"

    new-array v9, v6, [F

    neg-int v10, v5

    int-to-float v10, v10

    aput v10, v9, v7

    invoke-static {v3, v8, v9}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v1

    .line 155
    .local v1, "animUp":Landroid/animation/ObjectAnimator;
    invoke-virtual {v1, v11, v12}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 156
    invoke-virtual {v1}, Landroid/animation/ObjectAnimator;->start()V

    .line 158
    const-string v8, "y"

    new-array v9, v6, [F

    add-int v10, v5, v2

    int-to-float v10, v10

    aput v10, v9, v7

    invoke-static {v4, v8, v9}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 159
    .local v0, "animDown":Landroid/animation/ObjectAnimator;
    invoke-virtual {v0, v11, v12}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 160
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 161
    iget-object v8, p0, Lcom/android/keyguard/SwipeChallengeLayout;->mAnimationListener:Landroid/animation/Animator$AnimatorListener;

    invoke-virtual {v0, v8}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 163
    iget-object v8, p0, Lcom/android/keyguard/SwipeChallengeLayout;->mCallback:Lcom/android/keyguard/KeyguardSecurityCallback;

    if-nez v8, :cond_1

    move v6, v7

    goto :goto_0
.end method

.method protected checkLayoutParams(Landroid/view/ViewGroup$LayoutParams;)Z
    .locals 1
    .param p1, "p"    # Landroid/view/ViewGroup$LayoutParams;

    .prologue
    .line 529
    instance-of v0, p1, Lcom/android/keyguard/SwipeChallengeLayout$LayoutParams;

    return v0
.end method

.method public dismissed()Z
    .locals 1

    .prologue
    .line 167
    iget-boolean v0, p0, Lcom/android/keyguard/SwipeChallengeLayout;->mDismissed:Z

    return v0
.end method

.method public fadeInChallenge()V
    .locals 0

    .prologue
    .line 490
    return-void
.end method

.method public fadeOutChallenge()V
    .locals 0

    .prologue
    .line 494
    return-void
.end method

.method protected bridge synthetic generateDefaultLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    .locals 1

    .prologue
    .line 34
    invoke-virtual {p0}, Lcom/android/keyguard/SwipeChallengeLayout;->generateDefaultLayoutParams()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    return-object v0
.end method

.method protected generateDefaultLayoutParams()Landroid/widget/LinearLayout$LayoutParams;
    .locals 1

    .prologue
    .line 524
    new-instance v0, Lcom/android/keyguard/SwipeChallengeLayout$LayoutParams;

    invoke-direct {v0}, Lcom/android/keyguard/SwipeChallengeLayout$LayoutParams;-><init>()V

    return-object v0
.end method

.method public bridge synthetic generateLayoutParams(Landroid/util/AttributeSet;)Landroid/view/ViewGroup$LayoutParams;
    .locals 1
    .param p1, "x0"    # Landroid/util/AttributeSet;

    .prologue
    .line 34
    invoke-virtual {p0, p1}, Lcom/android/keyguard/SwipeChallengeLayout;->generateLayoutParams(Landroid/util/AttributeSet;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    return-object v0
.end method

.method protected bridge synthetic generateLayoutParams(Landroid/view/ViewGroup$LayoutParams;)Landroid/view/ViewGroup$LayoutParams;
    .locals 1
    .param p1, "x0"    # Landroid/view/ViewGroup$LayoutParams;

    .prologue
    .line 34
    invoke-virtual {p0, p1}, Lcom/android/keyguard/SwipeChallengeLayout;->generateLayoutParams(Landroid/view/ViewGroup$LayoutParams;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    return-object v0
.end method

.method public generateLayoutParams(Landroid/util/AttributeSet;)Landroid/widget/LinearLayout$LayoutParams;
    .locals 2
    .param p1, "attrs"    # Landroid/util/AttributeSet;

    .prologue
    .line 511
    new-instance v0, Lcom/android/keyguard/SwipeChallengeLayout$LayoutParams;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Lcom/android/keyguard/SwipeChallengeLayout$LayoutParams;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-object v0
.end method

.method protected generateLayoutParams(Landroid/view/ViewGroup$LayoutParams;)Landroid/widget/LinearLayout$LayoutParams;
    .locals 1
    .param p1, "p"    # Landroid/view/ViewGroup$LayoutParams;

    .prologue
    .line 516
    instance-of v0, p1, Lcom/android/keyguard/SwipeChallengeLayout$LayoutParams;

    if-eqz v0, :cond_0

    new-instance v0, Lcom/android/keyguard/SwipeChallengeLayout$LayoutParams;

    check-cast p1, Lcom/android/keyguard/SwipeChallengeLayout$LayoutParams;

    .end local p1    # "p":Landroid/view/ViewGroup$LayoutParams;
    invoke-direct {v0, p1}, Lcom/android/keyguard/SwipeChallengeLayout$LayoutParams;-><init>(Lcom/android/keyguard/SwipeChallengeLayout$LayoutParams;)V

    :goto_0
    return-object v0

    .restart local p1    # "p":Landroid/view/ViewGroup$LayoutParams;
    :cond_0
    instance-of v0, p1, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v0, :cond_1

    new-instance v0, Lcom/android/keyguard/SwipeChallengeLayout$LayoutParams;

    check-cast p1, Landroid/view/ViewGroup$MarginLayoutParams;

    .end local p1    # "p":Landroid/view/ViewGroup$LayoutParams;
    invoke-direct {v0, p1}, Lcom/android/keyguard/SwipeChallengeLayout$LayoutParams;-><init>(Landroid/view/ViewGroup$MarginLayoutParams;)V

    goto :goto_0

    .restart local p1    # "p":Landroid/view/ViewGroup$LayoutParams;
    :cond_1
    instance-of v0, p1, Landroid/view/ViewGroup$LayoutParams;

    if-eqz v0, :cond_2

    new-instance v0, Lcom/android/keyguard/SwipeChallengeLayout$LayoutParams;

    invoke-direct {v0, p1}, Lcom/android/keyguard/SwipeChallengeLayout$LayoutParams;-><init>(Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_0

    :cond_2
    new-instance v0, Lcom/android/keyguard/SwipeChallengeLayout$LayoutParams;

    invoke-direct {v0, p1}, Lcom/android/keyguard/SwipeChallengeLayout$LayoutParams;-><init>(Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_0
.end method

.method public handleBackKey()V
    .locals 1

    .prologue
    .line 135
    iget-object v0, p0, Lcom/android/keyguard/SwipeChallengeLayout;->mKeyguardScroller:Lcom/android/keyguard/KeyguardScroller;

    if-eqz v0, :cond_0

    .line 136
    iget-object v0, p0, Lcom/android/keyguard/SwipeChallengeLayout;->mKeyguardScroller:Lcom/android/keyguard/KeyguardScroller;

    invoke-virtual {v0}, Lcom/android/keyguard/KeyguardScroller;->handleBackKey()V

    .line 138
    :cond_0
    return-void
.end method

.method public hideBouncer()V
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 306
    iget-boolean v0, p0, Lcom/android/keyguard/SwipeChallengeLayout;->mIsBouncing:Z

    if-nez v0, :cond_1

    .line 315
    :cond_0
    :goto_0
    return-void

    .line 307
    :cond_1
    iput-boolean v2, p0, Lcom/android/keyguard/SwipeChallengeLayout;->mIsBouncing:Z

    .line 309
    iget-object v0, p0, Lcom/android/keyguard/SwipeChallengeLayout;->mChallengeView:Lcom/android/keyguard/KeyguardSecurityContainer;

    if-eqz v0, :cond_2

    .line 310
    iget-object v0, p0, Lcom/android/keyguard/SwipeChallengeLayout;->mChallengeView:Lcom/android/keyguard/KeyguardSecurityContainer;

    const/16 v1, 0x190

    invoke-virtual {v0, v1}, Lcom/android/keyguard/KeyguardSecurityContainer;->hideBouncer(I)V

    .line 312
    :cond_2
    iget-object v0, p0, Lcom/android/keyguard/SwipeChallengeLayout;->mBouncerListener:Lcom/android/keyguard/ChallengeLayout$OnBouncerStateChangedListener;

    if-eqz v0, :cond_0

    .line 313
    iget-object v0, p0, Lcom/android/keyguard/SwipeChallengeLayout;->mBouncerListener:Lcom/android/keyguard/ChallengeLayout$OnBouncerStateChangedListener;

    invoke-interface {v0, v2}, Lcom/android/keyguard/ChallengeLayout$OnBouncerStateChangedListener;->onBouncerStateChanged(Z)V

    goto :goto_0
.end method

.method public hideText(Z)V
    .locals 1
    .param p1, "hide"    # Z

    .prologue
    .line 129
    iget-object v0, p0, Lcom/android/keyguard/SwipeChallengeLayout;->mChallengeView:Lcom/android/keyguard/KeyguardSecurityContainer;

    if-eqz v0, :cond_0

    .line 130
    iget-object v0, p0, Lcom/android/keyguard/SwipeChallengeLayout;->mChallengeView:Lcom/android/keyguard/KeyguardSecurityContainer;

    invoke-virtual {v0, p1}, Lcom/android/keyguard/KeyguardSecurityContainer;->hideText(Z)V

    .line 132
    :cond_0
    return-void
.end method

.method protected init()V
    .locals 2

    .prologue
    .line 87
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 88
    .local v0, "res":Landroid/content/res/Resources;
    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iput-object v1, p0, Lcom/android/keyguard/SwipeChallengeLayout;->mDisplayMetrics:Landroid/util/DisplayMetrics;

    .line 89
    return-void
.end method

.method public isBouncing()Z
    .locals 1

    .prologue
    .line 276
    iget-boolean v0, p0, Lcom/android/keyguard/SwipeChallengeLayout;->mIsBouncing:Z

    return v0
.end method

.method public isChallengeOverlapping()Z
    .locals 1

    .prologue
    .line 268
    iget-boolean v0, p0, Lcom/android/keyguard/SwipeChallengeLayout;->mChallengeShowing:Z

    return v0
.end method

.method public isChallengeShowing()Z
    .locals 1

    .prologue
    .line 260
    iget-boolean v0, p0, Lcom/android/keyguard/SwipeChallengeLayout;->mChallengeShowing:Z

    return v0
.end method

.method public onAttachedToWindow()V
    .locals 1

    .prologue
    .line 219
    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    .line 221
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/keyguard/SwipeChallengeLayout;->mHasLayout:Z

    .line 222
    return-void
.end method

.method public onDetachedFromWindow()V
    .locals 1

    .prologue
    const/4 v0, 0x0

    .line 226
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    .line 227
    iput-object v0, p0, Lcom/android/keyguard/SwipeChallengeLayout;->mScrollListener:Lcom/android/keyguard/SwipeChallengeLayout$OnChallengeScrolledListener;

    .line 228
    iput-object v0, p0, Lcom/android/keyguard/SwipeChallengeLayout;->mBouncerListener:Lcom/android/keyguard/ChallengeLayout$OnBouncerStateChangedListener;

    .line 229
    iput-object v0, p0, Lcom/android/keyguard/SwipeChallengeLayout;->mCallback:Lcom/android/keyguard/KeyguardSecurityCallback;

    .line 230
    iput-object v0, p0, Lcom/android/keyguard/SwipeChallengeLayout;->mKeyguardScroller:Lcom/android/keyguard/KeyguardScroller;

    .line 231
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/keyguard/SwipeChallengeLayout;->mHasLayout:Z

    .line 232
    return-void
.end method

.method public onKeyguardScrollChanged(II)V
    .locals 1
    .param p1, "x"    # I
    .param p2, "y"    # I

    .prologue
    .line 114
    iget-object v0, p0, Lcom/android/keyguard/SwipeChallengeLayout;->mChallengeView:Lcom/android/keyguard/KeyguardSecurityContainer;

    if-eqz v0, :cond_0

    .line 115
    iget-object v0, p0, Lcom/android/keyguard/SwipeChallengeLayout;->mChallengeView:Lcom/android/keyguard/KeyguardSecurityContainer;

    invoke-virtual {v0, p1, p2}, Lcom/android/keyguard/KeyguardSecurityContainer;->onKeyguardScrolled(II)V

    .line 117
    :cond_0
    return-void
.end method

.method public onKeyguardScrollFinished(ZZ)Z
    .locals 1
    .param p1, "visible"    # Z
    .param p2, "input"    # Z

    .prologue
    .line 121
    iget-object v0, p0, Lcom/android/keyguard/SwipeChallengeLayout;->mChallengeView:Lcom/android/keyguard/KeyguardSecurityContainer;

    if-eqz v0, :cond_0

    .line 122
    iget-object v0, p0, Lcom/android/keyguard/SwipeChallengeLayout;->mChallengeView:Lcom/android/keyguard/KeyguardSecurityContainer;

    invoke-virtual {v0, p1, p2}, Lcom/android/keyguard/KeyguardSecurityContainer;->onKeyguardScrollFinished(ZZ)Z

    move-result v0

    .line 124
    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x1

    goto :goto_0
.end method

.method public onKeyguardScrollerStateChanged(I)V
    .locals 1
    .param p1, "state"    # I

    .prologue
    .line 97
    packed-switch p1, :pswitch_data_0

    .line 110
    :goto_0
    :pswitch_0
    return-void

    .line 101
    :pswitch_1
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/android/keyguard/SwipeChallengeLayout;->setChallengeShowing(Z)V

    goto :goto_0

    .line 104
    :pswitch_2
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/android/keyguard/SwipeChallengeLayout;->setChallengeShowing(Z)V

    .line 105
    invoke-virtual {p0}, Lcom/android/keyguard/SwipeChallengeLayout;->hideBouncer()V

    goto :goto_0

    .line 97
    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
        :pswitch_2
    .end packed-switch
.end method

.method protected onLayout(ZIIII)V
    .locals 9
    .param p1, "changed"    # Z
    .param p2, "l"    # I
    .param p3, "t"    # I
    .param p4, "r"    # I
    .param p5, "b"    # I

    .prologue
    const/4 v8, 0x1

    .line 448
    invoke-super/range {p0 .. p5}, Landroid/widget/LinearLayout;->onLayout(ZIIII)V

    .line 450
    iget-object v6, p0, Lcom/android/keyguard/SwipeChallengeLayout;->mKeyguardScroller:Lcom/android/keyguard/KeyguardScroller;

    if-nez v6, :cond_0

    .line 451
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v6

    check-cast v6, Lcom/android/keyguard/KeyguardScroller;

    iput-object v6, p0, Lcom/android/keyguard/SwipeChallengeLayout;->mKeyguardScroller:Lcom/android/keyguard/KeyguardScroller;

    .line 452
    iget-object v6, p0, Lcom/android/keyguard/SwipeChallengeLayout;->mKeyguardScroller:Lcom/android/keyguard/KeyguardScroller;

    invoke-virtual {v6, p0}, Lcom/android/keyguard/KeyguardScroller;->setStateListener(Lcom/android/keyguard/KeyguardScroller$KeyguardScrollerListener;)V

    .line 453
    iget-boolean v6, p0, Lcom/android/keyguard/SwipeChallengeLayout;->mSetChallengeVisible:Z

    if-eqz v6, :cond_0

    .line 454
    iget-object v6, p0, Lcom/android/keyguard/SwipeChallengeLayout;->mKeyguardScroller:Lcom/android/keyguard/KeyguardScroller;

    invoke-virtual {v6, v8}, Lcom/android/keyguard/KeyguardScroller;->setChallengeVisibility(Z)V

    .line 455
    const/4 v6, 0x0

    iput-boolean v6, p0, Lcom/android/keyguard/SwipeChallengeLayout;->mSetChallengeVisible:Z

    .line 459
    :cond_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    .line 460
    .local v1, "count":I
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_0
    if-ge v3, v1, :cond_3

    .line 461
    invoke-virtual {p0, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 463
    .local v0, "child":Landroid/view/View;
    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v6

    const/16 v7, 0x8

    if-ne v6, v7, :cond_2

    .line 460
    .end local v0    # "child":Landroid/view/View;
    :cond_1
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 465
    .restart local v0    # "child":Landroid/view/View;
    :cond_2
    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v5

    check-cast v5, Lcom/android/keyguard/SwipeChallengeLayout$LayoutParams;

    .line 467
    .local v5, "lp":Lcom/android/keyguard/SwipeChallengeLayout$LayoutParams;
    iget v6, v5, Lcom/android/keyguard/SwipeChallengeLayout$LayoutParams;->childType:I

    const/4 v7, 0x2

    if-ne v6, v7, :cond_1

    .line 470
    instance-of v6, v0, Lcom/android/keyguard/KeyguardSecurityContainer;

    if-eqz v6, :cond_1

    .line 471
    check-cast v0, Lcom/android/keyguard/KeyguardSecurityContainer;

    .end local v0    # "child":Landroid/view/View;
    invoke-virtual {v0}, Lcom/android/keyguard/KeyguardSecurityContainer;->getFlipper()Lcom/android/keyguard/KeyguardSecurityViewFlipper;

    move-result-object v2

    .line 472
    .local v2, "flipper":Lcom/android/keyguard/KeyguardSecurityViewFlipper;
    if-eqz v2, :cond_1

    .line 473
    invoke-virtual {v2}, Lcom/android/keyguard/KeyguardSecurityViewFlipper;->getSecurityView()Lcom/android/keyguard/KeyguardSecurityView;

    move-result-object v4

    .line 474
    .local v4, "ksv":Lcom/android/keyguard/KeyguardSecurityView;
    if-eqz v4, :cond_1

    goto :goto_1

    .line 482
    .end local v2    # "flipper":Lcom/android/keyguard/KeyguardSecurityViewFlipper;
    .end local v4    # "ksv":Lcom/android/keyguard/KeyguardSecurityView;
    .end local v5    # "lp":Lcom/android/keyguard/SwipeChallengeLayout$LayoutParams;
    :cond_3
    iget-boolean v6, p0, Lcom/android/keyguard/SwipeChallengeLayout;->mHasLayout:Z

    if-nez v6, :cond_4

    .line 483
    iput-boolean v8, p0, Lcom/android/keyguard/SwipeChallengeLayout;->mHasLayout:Z

    .line 485
    :cond_4
    return-void
.end method

.method protected onMeasure(II)V
    .locals 27
    .param p1, "widthMeasureSpec"    # I
    .param p2, "heightMeasureSpec"    # I

    .prologue
    .line 339
    const/16 v20, 0x1

    .line 342
    .local v20, "mChallengeHideable":Z
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/android/keyguard/SwipeChallengeLayout;->mChallengeView:Lcom/android/keyguard/KeyguardSecurityContainer;

    move-object/from16 v22, v0

    .line 343
    .local v22, "oldChallengeView":Landroid/view/View;
    const/4 v2, 0x0

    move-object/from16 v0, p0

    iput-object v2, v0, Lcom/android/keyguard/SwipeChallengeLayout;->mChallengeView:Lcom/android/keyguard/KeyguardSecurityContainer;

    .line 344
    invoke-virtual/range {p0 .. p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v13

    .line 348
    .local v13, "count":I
    const/16 v16, 0x0

    .local v16, "i":I
    :goto_0
    move/from16 v0, v16

    if-ge v0, v13, :cond_5

    .line 349
    move-object/from16 v0, p0

    move/from16 v1, v16

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v8

    .line 350
    .local v8, "child":Landroid/view/View;
    invoke-virtual {v8}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v18

    check-cast v18, Lcom/android/keyguard/SwipeChallengeLayout$LayoutParams;

    .line 351
    .local v18, "lp":Lcom/android/keyguard/SwipeChallengeLayout$LayoutParams;
    move-object/from16 v0, v18

    iget v2, v0, Lcom/android/keyguard/SwipeChallengeLayout$LayoutParams;->childType:I

    const/4 v3, 0x2

    if-ne v2, v3, :cond_4

    .line 352
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/android/keyguard/SwipeChallengeLayout;->mChallengeView:Lcom/android/keyguard/KeyguardSecurityContainer;

    if-eqz v2, :cond_0

    .line 353
    new-instance v2, Ljava/lang/IllegalStateException;

    const-string v3, "There may only be one child with layout_isChallenge=\"true\""

    invoke-direct {v2, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 356
    :cond_0
    instance-of v2, v8, Lcom/android/keyguard/KeyguardSecurityContainer;

    if-nez v2, :cond_1

    .line 357
    new-instance v2, Ljava/lang/IllegalArgumentException;

    const-string v3, "Challenge must be a KeyguardSecurityContainer"

    invoke-direct {v2, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2

    :cond_1
    move-object v2, v8

    .line 360
    check-cast v2, Lcom/android/keyguard/KeyguardSecurityContainer;

    move-object/from16 v0, p0

    iput-object v2, v0, Lcom/android/keyguard/SwipeChallengeLayout;->mChallengeView:Lcom/android/keyguard/KeyguardSecurityContainer;

    .line 361
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/android/keyguard/SwipeChallengeLayout;->mChallengeView:Lcom/android/keyguard/KeyguardSecurityContainer;

    move-object/from16 v0, v22

    if-eq v2, v0, :cond_2

    .line 365
    :cond_2
    check-cast v8, Lcom/android/keyguard/KeyguardSecurityContainer;

    .end local v8    # "child":Landroid/view/View;
    invoke-virtual {v8}, Lcom/android/keyguard/KeyguardSecurityContainer;->getFlipper()Lcom/android/keyguard/KeyguardSecurityViewFlipper;

    move-result-object v15

    .line 366
    .local v15, "flipper":Lcom/android/keyguard/KeyguardSecurityViewFlipper;
    if-eqz v15, :cond_3

    .line 367
    invoke-virtual {v15}, Lcom/android/keyguard/KeyguardSecurityViewFlipper;->getSecurityView()Lcom/android/keyguard/KeyguardSecurityView;

    move-result-object v17

    .line 368
    .local v17, "ksv":Lcom/android/keyguard/KeyguardSecurityView;
    if-eqz v17, :cond_3

    invoke-interface/range {v17 .. v17}, Lcom/android/keyguard/KeyguardSecurityView;->isHideable()Z

    move-result v2

    if-nez v2, :cond_3

    .line 369
    const/16 v20, 0x0

    .line 348
    .end local v15    # "flipper":Lcom/android/keyguard/KeyguardSecurityViewFlipper;
    .end local v17    # "ksv":Lcom/android/keyguard/KeyguardSecurityView;
    :cond_3
    :goto_1
    add-int/lit8 v16, v16, 0x1

    goto :goto_0

    .line 372
    .restart local v8    # "child":Landroid/view/View;
    :cond_4
    move-object/from16 v0, v18

    iget v2, v0, Lcom/android/keyguard/SwipeChallengeLayout$LayoutParams;->childType:I

    const/4 v3, 0x5

    if-ne v2, v3, :cond_3

    .line 373
    move-object/from16 v0, p0

    iput-object v8, v0, Lcom/android/keyguard/SwipeChallengeLayout;->mWidgetsView:Landroid/view/View;

    goto :goto_1

    .line 379
    .end local v8    # "child":Landroid/view/View;
    .end local v18    # "lp":Lcom/android/keyguard/SwipeChallengeLayout$LayoutParams;
    :cond_5
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/android/keyguard/SwipeChallengeLayout;->mChallengeView:Lcom/android/keyguard/KeyguardSecurityContainer;

    if-eqz v2, :cond_7

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/android/keyguard/SwipeChallengeLayout;->mChallengeView:Lcom/android/keyguard/KeyguardSecurityContainer;

    invoke-virtual {v2}, Landroid/view/View;->getVisibility()I

    move-result v2

    const/16 v3, 0x8

    if-eq v2, v3, :cond_7

    .line 386
    move/from16 v6, p2

    .line 387
    .local v6, "challengeHeightSpec":I
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v23

    .line 388
    .local v23, "root":Landroid/view/View;
    if-eqz v23, :cond_6

    .line 389
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/android/keyguard/SwipeChallengeLayout;->mChallengeView:Lcom/android/keyguard/KeyguardSecurityContainer;

    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v18

    check-cast v18, Lcom/android/keyguard/SwipeChallengeLayout$LayoutParams;

    .line 390
    .restart local v18    # "lp":Lcom/android/keyguard/SwipeChallengeLayout$LayoutParams;
    invoke-static/range {p2 .. p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v24

    .line 391
    .local v24, "specSize":I
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/android/keyguard/SwipeChallengeLayout;->mDisplayMetrics:Landroid/util/DisplayMetrics;

    iget v2, v2, Landroid/util/DisplayMetrics;->heightPixels:I

    invoke-virtual/range {v23 .. v23}, Landroid/view/View;->getPaddingTop()I

    move-result v3

    sub-int v25, v2, v3

    .line 392
    .local v25, "windowHeight":I
    sub-int v14, v25, v24

    .line 393
    .local v14, "diff":I
    move-object/from16 v0, v18

    iget v2, v0, Lcom/android/keyguard/SwipeChallengeLayout$LayoutParams;->maxHeight:I

    sub-int v21, v2, v14

    .line 394
    .local v21, "maxChallengeHeight":I
    if-lez v21, :cond_6

    .line 395
    move-object/from16 v0, v18

    iget v2, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    move-object/from16 v0, p0

    move/from16 v1, v21

    invoke-direct {v0, v1, v2}, Lcom/android/keyguard/SwipeChallengeLayout;->makeChildMeasureSpec(II)I

    move-result v6

    .line 398
    .end local v14    # "diff":I
    .end local v18    # "lp":Lcom/android/keyguard/SwipeChallengeLayout$LayoutParams;
    .end local v21    # "maxChallengeHeight":I
    .end local v24    # "specSize":I
    .end local v25    # "windowHeight":I
    :cond_6
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/android/keyguard/SwipeChallengeLayout;->mChallengeView:Lcom/android/keyguard/KeyguardSecurityContainer;

    const/4 v5, 0x0

    const/4 v7, 0x0

    move-object/from16 v2, p0

    move/from16 v4, p1

    invoke-virtual/range {v2 .. v7}, Landroid/view/ViewGroup;->measureChildWithMargins(Landroid/view/View;IIII)V

    .line 402
    .end local v6    # "challengeHeightSpec":I
    .end local v23    # "root":Landroid/view/View;
    :cond_7
    const/16 v16, 0x0

    :goto_2
    move/from16 v0, v16

    if-ge v0, v13, :cond_c

    .line 403
    move-object/from16 v0, p0

    move/from16 v1, v16

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v8

    .line 404
    .restart local v8    # "child":Landroid/view/View;
    invoke-virtual {v8}, Landroid/view/View;->getVisibility()I

    move-result v2

    const/16 v3, 0x8

    if-ne v2, v3, :cond_9

    .line 402
    :cond_8
    :goto_3
    add-int/lit8 v16, v16, 0x1

    goto :goto_2

    .line 408
    :cond_9
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/android/keyguard/SwipeChallengeLayout;->mChallengeView:Lcom/android/keyguard/KeyguardSecurityContainer;

    if-eq v8, v2, :cond_8

    .line 412
    move/from16 v9, p1

    .local v9, "parentWidthSpec":I
    move/from16 v11, p2

    .line 413
    .local v11, "parentHeightSpec":I
    invoke-virtual {v8}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v18

    check-cast v18, Lcom/android/keyguard/SwipeChallengeLayout$LayoutParams;

    .line 414
    .restart local v18    # "lp":Lcom/android/keyguard/SwipeChallengeLayout$LayoutParams;
    move-object/from16 v0, v18

    iget v2, v0, Lcom/android/keyguard/SwipeChallengeLayout$LayoutParams;->childType:I

    const/4 v3, 0x5

    if-ne v2, v3, :cond_b

    .line 415
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v23

    .line 416
    .restart local v23    # "root":Landroid/view/View;
    if-eqz v23, :cond_b

    .line 420
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/android/keyguard/SwipeChallengeLayout;->mDisplayMetrics:Landroid/util/DisplayMetrics;

    iget v0, v2, Landroid/util/DisplayMetrics;->widthPixels:I

    move/from16 v26, v0

    .line 421
    .local v26, "windowWidth":I
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/android/keyguard/SwipeChallengeLayout;->mDisplayMetrics:Landroid/util/DisplayMetrics;

    iget v2, v2, Landroid/util/DisplayMetrics;->heightPixels:I

    invoke-virtual/range {v23 .. v23}, Landroid/view/View;->getPaddingTop()I

    move-result v3

    sub-int v25, v2, v3

    .line 423
    .restart local v25    # "windowHeight":I
    if-nez v20, :cond_a

    .line 424
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/android/keyguard/SwipeChallengeLayout;->mChallengeView:Lcom/android/keyguard/KeyguardSecurityContainer;

    invoke-virtual {v2}, Landroid/view/View;->getMeasuredHeight()I

    move-result v2

    sub-int v25, v25, v2

    .line 427
    :cond_a
    const/high16 v2, 0x40000000    # 2.0f

    move/from16 v0, v26

    invoke-static {v0, v2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v9

    .line 429
    const/high16 v2, 0x40000000    # 2.0f

    move/from16 v0, v25

    invoke-static {v0, v2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v11

    .line 433
    .end local v23    # "root":Landroid/view/View;
    .end local v25    # "windowHeight":I
    .end local v26    # "windowWidth":I
    :cond_b
    const/4 v10, 0x0

    const/4 v12, 0x0

    move-object/from16 v7, p0

    invoke-virtual/range {v7 .. v12}, Landroid/view/ViewGroup;->measureChildWithMargins(Landroid/view/View;IIII)V

    goto :goto_3

    .line 436
    .end local v8    # "child":Landroid/view/View;
    .end local v9    # "parentWidthSpec":I
    .end local v11    # "parentHeightSpec":I
    .end local v18    # "lp":Lcom/android/keyguard/SwipeChallengeLayout$LayoutParams;
    :cond_c
    const/16 v19, 0x0

    .line 437
    .local v19, "mChallengeHeight":I
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/android/keyguard/SwipeChallengeLayout;->mChallengeView:Lcom/android/keyguard/KeyguardSecurityContainer;

    if-eqz v2, :cond_d

    .line 438
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/android/keyguard/SwipeChallengeLayout;->mChallengeView:Lcom/android/keyguard/KeyguardSecurityContainer;

    invoke-virtual {v2}, Landroid/view/View;->getMeasuredHeight()I

    move-result v19

    .line 441
    :cond_d
    invoke-static/range {p1 .. p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v2

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/android/keyguard/SwipeChallengeLayout;->mWidgetsView:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getMeasuredHeight()I

    move-result v3

    add-int v3, v3, v19

    move-object/from16 v0, p0

    invoke-virtual {v0, v2, v3}, Landroid/view/View;->setMeasuredDimension(II)V

    .line 444
    return-void
.end method

.method public resetScroll()V
    .locals 1

    .prologue
    .line 235
    iget-object v0, p0, Lcom/android/keyguard/SwipeChallengeLayout;->mKeyguardScroller:Lcom/android/keyguard/KeyguardScroller;

    if-eqz v0, :cond_0

    .line 236
    iget-object v0, p0, Lcom/android/keyguard/SwipeChallengeLayout;->mKeyguardScroller:Lcom/android/keyguard/KeyguardScroller;

    invoke-virtual {v0}, Lcom/android/keyguard/KeyguardScroller;->resetScroll()V

    .line 238
    :cond_0
    return-void
.end method

.method public setChallengeInteractive(Z)V
    .locals 1
    .param p1, "interactive"    # Z

    .prologue
    .line 192
    iget-object v0, p0, Lcom/android/keyguard/SwipeChallengeLayout;->mKeyguardScroller:Lcom/android/keyguard/KeyguardScroller;

    if-eqz v0, :cond_0

    .line 193
    iget-object v0, p0, Lcom/android/keyguard/SwipeChallengeLayout;->mKeyguardScroller:Lcom/android/keyguard/KeyguardScroller;

    invoke-virtual {v0, p1}, Lcom/android/keyguard/KeyguardScroller;->setScrollEnabled(Z)V

    .line 195
    :cond_0
    return-void
.end method

.method public setKeyguardCallback(Lcom/android/keyguard/KeyguardSecurityCallback;)V
    .locals 0
    .param p1, "callback"    # Lcom/android/keyguard/KeyguardSecurityCallback;

    .prologue
    .line 92
    iput-object p1, p0, Lcom/android/keyguard/SwipeChallengeLayout;->mCallback:Lcom/android/keyguard/KeyguardSecurityCallback;

    .line 93
    return-void
.end method

.method public setOnBouncerStateChangedListener(Lcom/android/keyguard/ChallengeLayout$OnBouncerStateChangedListener;)V
    .locals 0
    .param p1, "listener"    # Lcom/android/keyguard/ChallengeLayout$OnBouncerStateChangedListener;

    .prologue
    .line 214
    iput-object p1, p0, Lcom/android/keyguard/SwipeChallengeLayout;->mBouncerListener:Lcom/android/keyguard/ChallengeLayout$OnBouncerStateChangedListener;

    .line 215
    return-void
.end method

.method public setOnChallengeScrolledListener(Lcom/android/keyguard/SwipeChallengeLayout$OnChallengeScrolledListener;)V
    .locals 1
    .param p1, "listener"    # Lcom/android/keyguard/SwipeChallengeLayout$OnChallengeScrolledListener;

    .prologue
    .line 206
    iput-object p1, p0, Lcom/android/keyguard/SwipeChallengeLayout;->mScrollListener:Lcom/android/keyguard/SwipeChallengeLayout$OnChallengeScrolledListener;

    .line 207
    iget-boolean v0, p0, Lcom/android/keyguard/SwipeChallengeLayout;->mHasLayout:Z

    if-eqz v0, :cond_0

    .line 208
    invoke-direct {p0}, Lcom/android/keyguard/SwipeChallengeLayout;->sendInitialListenerUpdates()V

    .line 210
    :cond_0
    return-void
.end method

.method public showBouncer()V
    .locals 3

    .prologue
    const/4 v2, 0x1

    .line 289
    iget-boolean v0, p0, Lcom/android/keyguard/SwipeChallengeLayout;->mIsBouncing:Z

    if-eqz v0, :cond_1

    .line 299
    :cond_0
    :goto_0
    return-void

    .line 290
    :cond_1
    iput-boolean v2, p0, Lcom/android/keyguard/SwipeChallengeLayout;->mIsBouncing:Z

    .line 291
    invoke-virtual {p0, v2}, Lcom/android/keyguard/SwipeChallengeLayout;->showChallenge(Z)V

    .line 292
    iget-object v0, p0, Lcom/android/keyguard/SwipeChallengeLayout;->mChallengeView:Lcom/android/keyguard/KeyguardSecurityContainer;

    if-eqz v0, :cond_2

    .line 293
    iget-object v0, p0, Lcom/android/keyguard/SwipeChallengeLayout;->mChallengeView:Lcom/android/keyguard/KeyguardSecurityContainer;

    const/16 v1, 0x190

    invoke-virtual {v0, v1}, Lcom/android/keyguard/KeyguardSecurityContainer;->showBouncer(I)V

    .line 296
    :cond_2
    iget-object v0, p0, Lcom/android/keyguard/SwipeChallengeLayout;->mBouncerListener:Lcom/android/keyguard/ChallengeLayout$OnBouncerStateChangedListener;

    if-eqz v0, :cond_0

    .line 297
    iget-object v0, p0, Lcom/android/keyguard/SwipeChallengeLayout;->mBouncerListener:Lcom/android/keyguard/ChallengeLayout$OnBouncerStateChangedListener;

    invoke-interface {v0, v2}, Lcom/android/keyguard/ChallengeLayout$OnBouncerStateChangedListener;->onBouncerStateChanged(Z)V

    goto :goto_0
.end method

.method public showChallenge(Z)V
    .locals 1
    .param p1, "b"    # Z

    .prologue
    .line 501
    iget-object v0, p0, Lcom/android/keyguard/SwipeChallengeLayout;->mKeyguardScroller:Lcom/android/keyguard/KeyguardScroller;

    if-eqz v0, :cond_0

    .line 502
    iget-object v0, p0, Lcom/android/keyguard/SwipeChallengeLayout;->mKeyguardScroller:Lcom/android/keyguard/KeyguardScroller;

    invoke-virtual {v0, p1}, Lcom/android/keyguard/KeyguardScroller;->setChallengeVisibility(Z)V

    .line 507
    :goto_0
    return-void

    .line 505
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/keyguard/SwipeChallengeLayout;->mSetChallengeVisible:Z

    goto :goto_0
.end method
