.class Lcom/nokia/homescreen/views/BounceViewPager$OverscrollEffect;
.super Ljava/lang/Object;
.source "BounceViewPager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/nokia/homescreen/views/BounceViewPager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "OverscrollEffect"
.end annotation


# instance fields
.field private mAnimator:Landroid/animation/Animator;

.field private mOverscroll:F

.field final synthetic this$0:Lcom/nokia/homescreen/views/BounceViewPager;


# direct methods
.method private constructor <init>(Lcom/nokia/homescreen/views/BounceViewPager;)V
    .locals 0

    .prologue
    .line 50
    iput-object p1, p0, Lcom/nokia/homescreen/views/BounceViewPager$OverscrollEffect;->this$0:Lcom/nokia/homescreen/views/BounceViewPager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/nokia/homescreen/views/BounceViewPager;Lcom/nokia/homescreen/views/BounceViewPager$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/nokia/homescreen/views/BounceViewPager;
    .param p2, "x1"    # Lcom/nokia/homescreen/views/BounceViewPager$1;

    .prologue
    .line 50
    invoke-direct {p0, p1}, Lcom/nokia/homescreen/views/BounceViewPager$OverscrollEffect;-><init>(Lcom/nokia/homescreen/views/BounceViewPager;)V

    return-void
.end method

.method static synthetic access$1000(Lcom/nokia/homescreen/views/BounceViewPager$OverscrollEffect;)Z
    .locals 1
    .param p0, "x0"    # Lcom/nokia/homescreen/views/BounceViewPager$OverscrollEffect;

    .prologue
    .line 50
    invoke-direct {p0}, Lcom/nokia/homescreen/views/BounceViewPager$OverscrollEffect;->isOverscrolling()Z

    move-result v0

    return v0
.end method

.method static synthetic access$1100(Lcom/nokia/homescreen/views/BounceViewPager$OverscrollEffect;)F
    .locals 1
    .param p0, "x0"    # Lcom/nokia/homescreen/views/BounceViewPager$OverscrollEffect;

    .prologue
    .line 50
    iget v0, p0, Lcom/nokia/homescreen/views/BounceViewPager$OverscrollEffect;->mOverscroll:F

    return v0
.end method

.method static synthetic access$200(Lcom/nokia/homescreen/views/BounceViewPager$OverscrollEffect;F)V
    .locals 0
    .param p0, "x0"    # Lcom/nokia/homescreen/views/BounceViewPager$OverscrollEffect;
    .param p1, "x1"    # F

    .prologue
    .line 50
    invoke-direct {p0, p1}, Lcom/nokia/homescreen/views/BounceViewPager$OverscrollEffect;->startAnimation(F)V

    return-void
.end method

.method static synthetic access$900(Lcom/nokia/homescreen/views/BounceViewPager$OverscrollEffect;)V
    .locals 0
    .param p0, "x0"    # Lcom/nokia/homescreen/views/BounceViewPager$OverscrollEffect;

    .prologue
    .line 50
    invoke-direct {p0}, Lcom/nokia/homescreen/views/BounceViewPager$OverscrollEffect;->onRelease()V

    return-void
.end method

.method private isOverscrolling()Z
    .locals 6

    .prologue
    const/4 v2, 0x0

    const/4 v5, 0x0

    const/4 v1, 0x1

    .line 106
    iget-object v3, p0, Lcom/nokia/homescreen/views/BounceViewPager$OverscrollEffect;->this$0:Lcom/nokia/homescreen/views/BounceViewPager;

    invoke-static {v3}, Lcom/nokia/homescreen/views/BounceViewPager;->access$400(Lcom/nokia/homescreen/views/BounceViewPager;)I

    move-result v3

    if-nez v3, :cond_1

    iget v3, p0, Lcom/nokia/homescreen/views/BounceViewPager$OverscrollEffect;->mOverscroll:F

    cmpg-float v3, v3, v5

    if-gez v3, :cond_1

    .line 115
    :cond_0
    :goto_0
    return v1

    .line 109
    :cond_1
    iget-object v3, p0, Lcom/nokia/homescreen/views/BounceViewPager$OverscrollEffect;->this$0:Lcom/nokia/homescreen/views/BounceViewPager;

    invoke-virtual {v3}, Landroid/support/v4/view/ViewPager;->getAdapter()Landroid/support/v4/view/PagerAdapter;

    move-result-object v3

    if-eqz v3, :cond_2

    .line 110
    iget-object v3, p0, Lcom/nokia/homescreen/views/BounceViewPager$OverscrollEffect;->this$0:Lcom/nokia/homescreen/views/BounceViewPager;

    invoke-virtual {v3}, Landroid/support/v4/view/ViewPager;->getAdapter()Landroid/support/v4/view/PagerAdapter;

    move-result-object v3

    invoke-virtual {v3}, Landroid/support/v4/view/PagerAdapter;->getCount()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    iget-object v4, p0, Lcom/nokia/homescreen/views/BounceViewPager$OverscrollEffect;->this$0:Lcom/nokia/homescreen/views/BounceViewPager;

    invoke-static {v4}, Lcom/nokia/homescreen/views/BounceViewPager;->access$400(Lcom/nokia/homescreen/views/BounceViewPager;)I

    move-result v4

    if-ne v3, v4, :cond_3

    move v0, v1

    .line 111
    .local v0, "isLast":Z
    :goto_1
    if-eqz v0, :cond_2

    iget v3, p0, Lcom/nokia/homescreen/views/BounceViewPager$OverscrollEffect;->mOverscroll:F

    cmpl-float v3, v3, v5

    if-gtz v3, :cond_0

    .end local v0    # "isLast":Z
    :cond_2
    move v1, v2

    .line 115
    goto :goto_0

    :cond_3
    move v0, v2

    .line 110
    goto :goto_1
.end method

.method private onRelease()V
    .locals 2

    .prologue
    .line 69
    iget-object v0, p0, Lcom/nokia/homescreen/views/BounceViewPager$OverscrollEffect;->mAnimator:Landroid/animation/Animator;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/nokia/homescreen/views/BounceViewPager$OverscrollEffect;->mAnimator:Landroid/animation/Animator;

    invoke-virtual {v0}, Landroid/animation/Animator;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 70
    iget-object v0, p0, Lcom/nokia/homescreen/views/BounceViewPager$OverscrollEffect;->mAnimator:Landroid/animation/Animator;

    new-instance v1, Lcom/nokia/homescreen/views/BounceViewPager$OverscrollEffect$1;

    invoke-direct {v1, p0}, Lcom/nokia/homescreen/views/BounceViewPager$OverscrollEffect$1;-><init>(Lcom/nokia/homescreen/views/BounceViewPager$OverscrollEffect;)V

    invoke-virtual {v0, v1}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 89
    iget-object v0, p0, Lcom/nokia/homescreen/views/BounceViewPager$OverscrollEffect;->mAnimator:Landroid/animation/Animator;

    invoke-virtual {v0}, Landroid/animation/Animator;->cancel()V

    .line 93
    :goto_0
    return-void

    .line 91
    :cond_0
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/nokia/homescreen/views/BounceViewPager$OverscrollEffect;->startAnimation(F)V

    goto :goto_0
.end method

.method private startAnimation(F)V
    .locals 5
    .param p1, "target"    # F

    .prologue
    .line 96
    const-string v1, "pull"

    const/4 v2, 0x2

    new-array v2, v2, [F

    const/4 v3, 0x0

    iget v4, p0, Lcom/nokia/homescreen/views/BounceViewPager$OverscrollEffect;->mOverscroll:F

    aput v4, v2, v3

    const/4 v3, 0x1

    aput p1, v2, v3

    invoke-static {p0, v1, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v1

    iput-object v1, p0, Lcom/nokia/homescreen/views/BounceViewPager$OverscrollEffect;->mAnimator:Landroid/animation/Animator;

    .line 98
    iget-object v1, p0, Lcom/nokia/homescreen/views/BounceViewPager$OverscrollEffect;->mAnimator:Landroid/animation/Animator;

    new-instance v2, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v2}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    invoke-virtual {v1, v2}, Landroid/animation/Animator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 99
    iget v1, p0, Lcom/nokia/homescreen/views/BounceViewPager$OverscrollEffect;->mOverscroll:F

    sub-float v1, p1, v1

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v0

    .line 100
    .local v0, "scale":F
    iget-object v1, p0, Lcom/nokia/homescreen/views/BounceViewPager$OverscrollEffect;->mAnimator:Landroid/animation/Animator;

    iget-object v2, p0, Lcom/nokia/homescreen/views/BounceViewPager$OverscrollEffect;->this$0:Lcom/nokia/homescreen/views/BounceViewPager;

    invoke-static {v2}, Lcom/nokia/homescreen/views/BounceViewPager;->access$300(Lcom/nokia/homescreen/views/BounceViewPager;)I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, v0

    float-to-long v2, v2

    invoke-virtual {v1, v2, v3}, Landroid/animation/Animator;->setDuration(J)Landroid/animation/Animator;

    .line 102
    iget-object v1, p0, Lcom/nokia/homescreen/views/BounceViewPager$OverscrollEffect;->mAnimator:Landroid/animation/Animator;

    invoke-virtual {v1}, Landroid/animation/Animator;->start()V

    .line 103
    return-void
.end method


# virtual methods
.method public setPull(F)V
    .locals 2
    .param p1, "deltaDistance"    # F

    .prologue
    .line 60
    iput p1, p0, Lcom/nokia/homescreen/views/BounceViewPager$OverscrollEffect;->mOverscroll:F

    .line 61
    iget-object v0, p0, Lcom/nokia/homescreen/views/BounceViewPager$OverscrollEffect;->this$0:Lcom/nokia/homescreen/views/BounceViewPager;

    iget-object v1, p0, Lcom/nokia/homescreen/views/BounceViewPager$OverscrollEffect;->this$0:Lcom/nokia/homescreen/views/BounceViewPager;

    invoke-static {v1}, Lcom/nokia/homescreen/views/BounceViewPager;->access$000(Lcom/nokia/homescreen/views/BounceViewPager;)I

    move-result v1

    invoke-static {v0, v1}, Lcom/nokia/homescreen/views/BounceViewPager;->access$100(Lcom/nokia/homescreen/views/BounceViewPager;I)V

    .line 62
    return-void
.end method
