.class public Lcom/android/keyguard/SwipeChallengeLayout$LayoutParams;
.super Landroid/widget/LinearLayout$LayoutParams;
.source "SwipeChallengeLayout.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/keyguard/SwipeChallengeLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "LayoutParams"
.end annotation


# instance fields
.field public childType:I

.field public maxHeight:I


# direct methods
.method public constructor <init>()V
    .locals 2

    .prologue
    .line 543
    const/4 v0, -0x1

    const/4 v1, -0x2

    invoke-direct {p0, v0, v1}, Lcom/android/keyguard/SwipeChallengeLayout$LayoutParams;-><init>(II)V

    .line 544
    return-void
.end method

.method public constructor <init>(II)V
    .locals 1
    .param p1, "width"    # I
    .param p2, "height"    # I

    .prologue
    .line 547
    invoke-direct {p0, p1, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 533
    const/4 v0, 0x0

    iput v0, p0, Lcom/android/keyguard/SwipeChallengeLayout$LayoutParams;->childType:I

    .line 548
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 3
    .param p1, "c"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;

    .prologue
    const/4 v2, 0x0

    .line 565
    invoke-direct {p0, p1, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 533
    iput v2, p0, Lcom/android/keyguard/SwipeChallengeLayout$LayoutParams;->childType:I

    .line 567
    sget-object v1, Lcom/android/keyguard/R$styleable;->SwipeChallengeLayout_Layout:[I

    invoke-virtual {p1, p2, v1}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object v0

    .line 568
    .local v0, "a":Landroid/content/res/TypedArray;
    invoke-virtual {v0, v2, v2}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v1

    iput v1, p0, Lcom/android/keyguard/SwipeChallengeLayout$LayoutParams;->childType:I

    .line 569
    const/4 v1, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v1

    iput v1, p0, Lcom/android/keyguard/SwipeChallengeLayout$LayoutParams;->maxHeight:I

    .line 570
    invoke-virtual {v0}, Landroid/content/res/TypedArray;->recycle()V

    .line 571
    return-void
.end method

.method public constructor <init>(Landroid/view/ViewGroup$LayoutParams;)V
    .locals 1
    .param p1, "source"    # Landroid/view/ViewGroup$LayoutParams;

    .prologue
    .line 551
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(Landroid/view/ViewGroup$LayoutParams;)V

    .line 533
    const/4 v0, 0x0

    iput v0, p0, Lcom/android/keyguard/SwipeChallengeLayout$LayoutParams;->childType:I

    .line 552
    return-void
.end method

.method public constructor <init>(Landroid/view/ViewGroup$MarginLayoutParams;)V
    .locals 1
    .param p1, "source"    # Landroid/view/ViewGroup$MarginLayoutParams;

    .prologue
    .line 555
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(Landroid/view/ViewGroup$MarginLayoutParams;)V

    .line 533
    const/4 v0, 0x0

    iput v0, p0, Lcom/android/keyguard/SwipeChallengeLayout$LayoutParams;->childType:I

    .line 556
    return-void
.end method

.method public constructor <init>(Lcom/android/keyguard/SwipeChallengeLayout$LayoutParams;)V
    .locals 1
    .param p1, "source"    # Lcom/android/keyguard/SwipeChallengeLayout$LayoutParams;

    .prologue
    .line 559
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(Landroid/view/ViewGroup$MarginLayoutParams;)V

    .line 533
    const/4 v0, 0x0

    iput v0, p0, Lcom/android/keyguard/SwipeChallengeLayout$LayoutParams;->childType:I

    .line 561
    iget v0, p1, Lcom/android/keyguard/SwipeChallengeLayout$LayoutParams;->childType:I

    iput v0, p0, Lcom/android/keyguard/SwipeChallengeLayout$LayoutParams;->childType:I

    .line 562
    return-void
.end method
