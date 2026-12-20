.class public Lcom/nokia/homescreen/HomescreenViewPager;
.super Lcom/nokia/homescreen/views/BounceViewPager;
.source "HomescreenViewPager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/nokia/homescreen/HomescreenViewPager$WallpaperOffsetInterpolator;
    }
.end annotation


# instance fields
.field private mDisplaySize:Landroid/graphics/Point;

.field private mDownX:F

.field private mFastlaneDisabled:Z

.field private final mInEditMode:[Z

.field private mIsStaticWallpaper:Z

.field protected mMaxScrollX:I

.field protected mMinScroll:I

.field private mPageChangeAllowed:Z

.field mUpdateWallpaperOffsetImmediately:Z

.field mWallpaperHeight:I

.field private final mWallpaperManager:Landroid/app/WallpaperManager;

.field mWallpaperOffset:Lcom/nokia/homescreen/HomescreenViewPager$WallpaperOffsetInterpolator;

.field mWallpaperWidth:I

.field private mWindowToken:Landroid/os/IBinder;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    .line 41
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/nokia/homescreen/HomescreenViewPager;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 42
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;

    .prologue
    const/4 v1, 0x1

    .line 45
    invoke-direct {p0, p1, p2}, Lcom/nokia/homescreen/views/BounceViewPager;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 29
    const/4 v0, 0x3

    new-array v0, v0, [Z

    iput-object v0, p0, Lcom/nokia/homescreen/HomescreenViewPager;->mInEditMode:[Z

    .line 30
    iput-boolean v1, p0, Lcom/nokia/homescreen/HomescreenViewPager;->mPageChangeAllowed:Z

    .line 32
    iput-boolean v1, p0, Lcom/nokia/homescreen/HomescreenViewPager;->mUpdateWallpaperOffsetImmediately:Z

    .line 33
    new-instance v0, Landroid/graphics/Point;

    invoke-direct {v0}, Landroid/graphics/Point;-><init>()V

    iput-object v0, p0, Lcom/nokia/homescreen/HomescreenViewPager;->mDisplaySize:Landroid/graphics/Point;

    .line 46
    invoke-static {p1}, Landroid/app/WallpaperManager;->getInstance(Landroid/content/Context;)Landroid/app/WallpaperManager;

    move-result-object v0

    iput-object v0, p0, Lcom/nokia/homescreen/HomescreenViewPager;->mWallpaperManager:Landroid/app/WallpaperManager;

    .line 47
    invoke-direct {p0, p1}, Lcom/nokia/homescreen/HomescreenViewPager;->init(Landroid/content/Context;)V

    .line 48
    return-void
.end method

.method static synthetic access$000(Lcom/nokia/homescreen/HomescreenViewPager;)Landroid/app/WallpaperManager;
    .locals 1
    .param p0, "x0"    # Lcom/nokia/homescreen/HomescreenViewPager;

    .prologue
    .line 27
    iget-object v0, p0, Lcom/nokia/homescreen/HomescreenViewPager;->mWallpaperManager:Landroid/app/WallpaperManager;

    return-object v0
.end method

.method static synthetic access$100(Lcom/nokia/homescreen/HomescreenViewPager;)Landroid/graphics/Point;
    .locals 1
    .param p0, "x0"    # Lcom/nokia/homescreen/HomescreenViewPager;

    .prologue
    .line 27
    iget-object v0, p0, Lcom/nokia/homescreen/HomescreenViewPager;->mDisplaySize:Landroid/graphics/Point;

    return-object v0
.end method

.method private getScrollRange()I
    .locals 5

    .prologue
    .line 244
    const/4 v3, 0x0

    .local v3, "min":I
    const/4 v2, 0x0

    .line 245
    .local v2, "max":I
    const/4 v0, 0x0

    .local v0, "idx":I
    :goto_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v4

    if-ge v0, v4, :cond_2

    .line 246
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    invoke-virtual {v4}, Landroid/view/View;->getLeft()I

    move-result v1

    .line 247
    .local v1, "left":I
    if-ge v1, v3, :cond_0

    move v3, v1

    .line 248
    :cond_0
    if-le v1, v2, :cond_1

    move v2, v1

    .line 245
    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 250
    .end local v1    # "left":I
    :cond_2
    iput v3, p0, Lcom/nokia/homescreen/HomescreenViewPager;->mMinScroll:I

    .line 251
    sub-int v4, v2, v3

    iput v4, p0, Lcom/nokia/homescreen/HomescreenViewPager;->mMaxScrollX:I

    .line 252
    sub-int v4, v2, v3

    return v4
.end method

.method private ignoreTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 2
    .param p1, "ev"    # Landroid/view/MotionEvent;

    .prologue
    .line 73
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_1

    iget-boolean v0, p0, Lcom/nokia/homescreen/HomescreenViewPager;->mPageChangeAllowed:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/nokia/homescreen/HomescreenViewPager;->mInEditMode:[Z

    invoke-virtual {p0}, Landroid/support/v4/view/ViewPager;->getCurrentItem()I

    move-result v1

    aget-boolean v0, v0, v1

    if-eqz v0, :cond_1

    :cond_0
    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private init(Landroid/content/Context;)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    .line 51
    new-instance v1, Lcom/nokia/homescreen/HomescreenViewPager$WallpaperOffsetInterpolator;

    invoke-direct {v1, p0}, Lcom/nokia/homescreen/HomescreenViewPager$WallpaperOffsetInterpolator;-><init>(Lcom/nokia/homescreen/HomescreenViewPager;)V

    iput-object v1, p0, Lcom/nokia/homescreen/HomescreenViewPager;->mWallpaperOffset:Lcom/nokia/homescreen/HomescreenViewPager$WallpaperOffsetInterpolator;

    .line 52
    check-cast p1, Lcom/nokia/homescreen/LauncherActivity;

    .end local p1    # "context":Landroid/content/Context;
    invoke-virtual {p1}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v1

    invoke-interface {v1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    .line 53
    .local v0, "display":Landroid/view/Display;
    iget-object v1, p0, Lcom/nokia/homescreen/HomescreenViewPager;->mDisplaySize:Landroid/graphics/Point;

    invoke-virtual {v0, v1}, Landroid/view/Display;->getSize(Landroid/graphics/Point;)V

    .line 54
    invoke-virtual {p0}, Lcom/nokia/homescreen/HomescreenViewPager;->setWallpaperDimension()V

    .line 55
    iget-object v1, p0, Lcom/nokia/homescreen/HomescreenViewPager;->mWallpaperManager:Landroid/app/WallpaperManager;

    invoke-virtual {v1}, Landroid/app/WallpaperManager;->getWallpaperInfo()Landroid/app/WallpaperInfo;

    move-result-object v1

    if-nez v1, :cond_0

    const/4 v1, 0x1

    :goto_0
    iput-boolean v1, p0, Lcom/nokia/homescreen/HomescreenViewPager;->mIsStaticWallpaper:Z

    invoke-virtual {p0}, Lcom/nokia/homescreen/HomescreenViewPager;->refreshFastlaneSetting()V

    .line 56
    return-void

    .line 55
    :cond_0
    const/4 v1, 0x0

    goto :goto_0
.end method

.method private updateWallpaperOffsets()V
    .locals 6

    .prologue
    .line 276
    const/4 v1, 0x0

    .line 277
    .local v1, "updateNow":Z
    const/4 v0, 0x1

    .line 278
    .local v0, "keepUpdating":Z
    iget-boolean v2, p0, Lcom/nokia/homescreen/HomescreenViewPager;->mUpdateWallpaperOffsetImmediately:Z

    if-eqz v2, :cond_2

    .line 279
    const/4 v1, 0x1

    .line 280
    const/4 v0, 0x0

    .line 281
    iget-object v2, p0, Lcom/nokia/homescreen/HomescreenViewPager;->mWallpaperOffset:Lcom/nokia/homescreen/HomescreenViewPager$WallpaperOffsetInterpolator;

    invoke-virtual {v2}, Lcom/nokia/homescreen/HomescreenViewPager$WallpaperOffsetInterpolator;->jumpToFinal()V

    .line 282
    const/4 v2, 0x0

    iput-boolean v2, p0, Lcom/nokia/homescreen/HomescreenViewPager;->mUpdateWallpaperOffsetImmediately:Z

    .line 286
    :goto_0
    if-eqz v1, :cond_0

    .line 287
    iget-object v2, p0, Lcom/nokia/homescreen/HomescreenViewPager;->mWindowToken:Landroid/os/IBinder;

    if-eqz v2, :cond_0

    .line 288
    iget-object v2, p0, Lcom/nokia/homescreen/HomescreenViewPager;->mWallpaperManager:Landroid/app/WallpaperManager;

    iget-object v3, p0, Lcom/nokia/homescreen/HomescreenViewPager;->mWindowToken:Landroid/os/IBinder;

    iget-object v4, p0, Lcom/nokia/homescreen/HomescreenViewPager;->mWallpaperOffset:Lcom/nokia/homescreen/HomescreenViewPager$WallpaperOffsetInterpolator;

    invoke-virtual {v4}, Lcom/nokia/homescreen/HomescreenViewPager$WallpaperOffsetInterpolator;->getCurrX()F

    move-result v4

    iget-object v5, p0, Lcom/nokia/homescreen/HomescreenViewPager;->mWallpaperOffset:Lcom/nokia/homescreen/HomescreenViewPager$WallpaperOffsetInterpolator;

    invoke-virtual {v5}, Lcom/nokia/homescreen/HomescreenViewPager$WallpaperOffsetInterpolator;->getCurrY()F

    move-result v5

    invoke-virtual {v2, v3, v4, v5}, Landroid/app/WallpaperManager;->setWallpaperOffsets(Landroid/os/IBinder;FF)V

    .line 292
    :cond_0
    if-eqz v0, :cond_1

    .line 293
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    .line 295
    :cond_1
    return-void

    .line 284
    :cond_2
    iget-object v2, p0, Lcom/nokia/homescreen/HomescreenViewPager;->mWallpaperOffset:Lcom/nokia/homescreen/HomescreenViewPager$WallpaperOffsetInterpolator;

    invoke-virtual {v2}, Lcom/nokia/homescreen/HomescreenViewPager$WallpaperOffsetInterpolator;->computeScrollOffset()Z

    move-result v0

    move v1, v0

    goto :goto_0
.end method

.method private wallpaperOffsetForCurrentScroll()F
    .locals 8

    .prologue
    const/high16 v7, 0x3f800000    # 1.0f

    .line 257
    iget-object v5, p0, Lcom/nokia/homescreen/HomescreenViewPager;->mWallpaperManager:Landroid/app/WallpaperManager;

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v6

    add-int/lit8 v6, v6, -0x1

    int-to-float v6, v6

    div-float v6, v7, v6

    invoke-virtual {v5, v6, v7}, Landroid/app/WallpaperManager;->setWallpaperOffsetSteps(FF)V

    .line 259
    invoke-direct {p0}, Lcom/nokia/homescreen/HomescreenViewPager;->getScrollRange()I

    move-result v4

    .line 261
    .local v4, "scrollRange":I
    const/4 v5, 0x0

    invoke-virtual {p0}, Landroid/view/View;->getScrollX()I

    move-result v6

    iget v7, p0, Lcom/nokia/homescreen/HomescreenViewPager;->mMinScroll:I

    sub-int/2addr v6, v7

    iget v7, p0, Lcom/nokia/homescreen/HomescreenViewPager;->mMaxScrollX:I

    invoke-static {v6, v7}, Ljava/lang/Math;->min(II)I

    move-result v6

    invoke-static {v5, v6}, Ljava/lang/Math;->max(II)I

    move-result v5

    int-to-float v0, v5

    .line 263
    .local v0, "adjustedScrollX":F
    int-to-float v5, v4

    div-float v3, v0, v5

    .line 265
    .local v3, "scrollProgress":F
    iget-boolean v5, p0, Lcom/nokia/homescreen/HomescreenViewPager;->mIsStaticWallpaper:Z

    if-eqz v5, :cond_0

    .line 266
    iget v5, p0, Lcom/nokia/homescreen/HomescreenViewPager;->mWallpaperWidth:I

    int-to-float v5, v5

    mul-float/2addr v5, v3

    iget v6, p0, Lcom/nokia/homescreen/HomescreenViewPager;->mWallpaperWidth:I

    iget v7, p0, Lcom/nokia/homescreen/HomescreenViewPager;->mWallpaperWidth:I

    sub-int/2addr v6, v7

    div-int/lit8 v6, v6, 0x2

    int-to-float v6, v6

    add-float v2, v5, v6

    .line 268
    .local v2, "offsetInDips":F
    iget v5, p0, Lcom/nokia/homescreen/HomescreenViewPager;->mWallpaperWidth:I

    int-to-float v5, v5

    div-float v1, v2, v5

    .line 271
    .end local v2    # "offsetInDips":F
    :goto_0
    return v1

    :cond_0
    move v1, v3

    goto :goto_0
.end method


# virtual methods
.method protected canScroll(Landroid/view/View;ZIII)Z
    .locals 1
    .param p1, "v"    # Landroid/view/View;
    .param p2, "checkV"    # Z
    .param p3, "dx"    # I
    .param p4, "x"    # I
    .param p5, "y"    # I

    .prologue
    .line 98
    const/4 v0, 0x0

    return v0
.end method

.method public computeScroll()V
    .locals 2

    .prologue
    .line 222
    invoke-super {p0}, Landroid/support/v4/view/ViewPager;->computeScroll()V

    .line 223
    iget-object v0, p0, Lcom/nokia/homescreen/HomescreenViewPager;->mWallpaperOffset:Lcom/nokia/homescreen/HomescreenViewPager$WallpaperOffsetInterpolator;

    invoke-direct {p0}, Lcom/nokia/homescreen/HomescreenViewPager;->wallpaperOffsetForCurrentScroll()F

    move-result v1

    invoke-virtual {v0, v1}, Lcom/nokia/homescreen/HomescreenViewPager$WallpaperOffsetInterpolator;->setFinalX(F)V

    .line 224
    return-void
.end method

.method protected onAttachedToWindow()V
    .locals 1

    .prologue
    .line 233
    invoke-super {p0}, Landroid/support/v4/view/ViewPager;->onAttachedToWindow()V

    .line 234
    invoke-virtual {p0}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object v0

    iput-object v0, p0, Lcom/nokia/homescreen/HomescreenViewPager;->mWindowToken:Landroid/os/IBinder;

    .line 235
    invoke-virtual {p0}, Lcom/nokia/homescreen/HomescreenViewPager;->computeScroll()V

    .line 236
    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 1

    .prologue
    .line 239
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/nokia/homescreen/HomescreenViewPager;->mWindowToken:Landroid/os/IBinder;

    .line 240
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 0
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    .prologue
    .line 228
    invoke-direct {p0}, Lcom/nokia/homescreen/HomescreenViewPager;->updateWallpaperOffsets()V

    .line 229
    invoke-super {p0, p1}, Landroid/support/v4/view/ViewPager;->onDraw(Landroid/graphics/Canvas;)V

    .line 230
    return-void
.end method

.method public onEditModeChanged(IZ)V
    .locals 1
    .param p1, "page"    # I
    .param p2, "inEditMode"    # Z

    .prologue
    .line 102
    iget-object v0, p0, Lcom/nokia/homescreen/HomescreenViewPager;->mInEditMode:[Z

    aput-boolean p2, v0, p1

    .line 103
    return-void
.end method

.method private isSwipeTowardFastlaneBlocked(Landroid/view/MotionEvent;)Z
    .locals 3
    .param p1, "ev"    # Landroid/view/MotionEvent;

    .prologue
    const/4 v0, 0x0

    iget-boolean v1, p0, Lcom/nokia/homescreen/HomescreenViewPager;->mFastlaneDisabled:Z

    if-nez v1, :cond_check

    return v0

    :cond_check
    if-nez p1, :cond_ev_ok

    return v0

    :cond_ev_ok
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v1

    and-int/lit16 v1, v1, 0xff

    if-nez v1, :cond_not_down

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    iput v1, p0, Lcom/nokia/homescreen/HomescreenViewPager;->mDownX:F

    return v0

    :cond_not_down
    const/4 v2, 0x2

    if-ne v1, v2, :cond_done

    invoke-virtual {p0}, Landroid/support/v4/view/ViewPager;->getCurrentItem()I

    move-result v1

    const/4 v2, 0x1

    if-gt v1, v2, :cond_done

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    iget v2, p0, Lcom/nokia/homescreen/HomescreenViewPager;->mDownX:F

    cmpl-float v1, v1, v2

    if-lez v1, :cond_done

    const/4 v0, 0x1

    :cond_done
    return v0
.end method

.method public isFastlaneDisabled()Z
    .locals 1

    .prologue
    iget-boolean v0, p0, Lcom/nokia/homescreen/HomescreenViewPager;->mFastlaneDisabled:Z

    return v0
.end method

.method public refreshFastlaneSetting()V
    .locals 4

    .prologue
    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    if-eqz v1, :cond_set

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    if-eqz v1, :cond_set

    const-string v2, "nokia_disable_fastlane"

    const/4 v3, 0x0

    invoke-static {v1, v2, v3}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v1
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v2, 0x1

    if-ne v1, v2, :cond_set

    const/4 v0, 0x1

    :cond_set
    :goto_0
    iput-boolean v0, p0, Lcom/nokia/homescreen/HomescreenViewPager;->mFastlaneDisabled:Z

    return-void

    :catch_0
    move-exception v1

    goto :goto_0
.end method

.method public scrollTo(II)V
    .locals 2
    .param p1, "x"    # I
    .param p2, "y"    # I

    .prologue
    iget-boolean v0, p0, Lcom/nokia/homescreen/HomescreenViewPager;->mFastlaneDisabled:Z

    if-eqz v0, :cond_super

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v0

    if-lez v0, :cond_super

    invoke-virtual {p0}, Landroid/support/v4/view/ViewPager;->getPageMargin()I

    move-result v1

    add-int/2addr v0, v1

    if-ge p1, v0, :cond_super

    move p1, v0

    :cond_super
    invoke-super {p0, p1, p2}, Landroid/view/View;->scrollTo(II)V

    return-void
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1
    .param p1, "ev"    # Landroid/view/MotionEvent;

    .prologue
    .line 79
    invoke-direct {p0, p1}, Lcom/nokia/homescreen/HomescreenViewPager;->ignoreTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-direct {p0, p1}, Lcom/nokia/homescreen/HomescreenViewPager;->isSwipeTowardFastlaneBlocked(Landroid/view/MotionEvent;)Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_1
    invoke-super {p0, p1}, Lcom/nokia/homescreen/views/BounceViewPager;->onInterceptTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    goto :goto_0
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1
    .param p1, "ev"    # Landroid/view/MotionEvent;

    .prologue
    .line 88
    invoke-direct {p0, p1}, Lcom/nokia/homescreen/HomescreenViewPager;->ignoreTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-direct {p0, p1}, Lcom/nokia/homescreen/HomescreenViewPager;->isSwipeTowardFastlaneBlocked(Landroid/view/MotionEvent;)Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_1
    invoke-super {p0, p1}, Lcom/nokia/homescreen/views/BounceViewPager;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    goto :goto_0
.end method

.method public setPageChangeAllowed(Z)V
    .locals 0
    .param p1, "allowed"    # Z

    .prologue
    .line 106
    iput-boolean p1, p0, Lcom/nokia/homescreen/HomescreenViewPager;->mPageChangeAllowed:Z

    .line 107
    return-void
.end method

.method protected setWallpaperDimension()V
    .locals 3

    .prologue
    .line 59
    iget-object v1, p0, Lcom/nokia/homescreen/HomescreenViewPager;->mDisplaySize:Landroid/graphics/Point;

    iget v1, v1, Landroid/graphics/Point;->x:I

    iget-object v2, p0, Lcom/nokia/homescreen/HomescreenViewPager;->mDisplaySize:Landroid/graphics/Point;

    iget v2, v2, Landroid/graphics/Point;->y:I

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 60
    .local v0, "largerDimension":I
    iput v0, p0, Lcom/nokia/homescreen/HomescreenViewPager;->mWallpaperWidth:I

    .line 61
    iput v0, p0, Lcom/nokia/homescreen/HomescreenViewPager;->mWallpaperHeight:I

    .line 63
    new-instance v1, Lcom/nokia/homescreen/HomescreenViewPager$1;

    const-string v2, "setWallpaperDimension"

    invoke-direct {v1, p0, v2}, Lcom/nokia/homescreen/HomescreenViewPager$1;-><init>(Lcom/nokia/homescreen/HomescreenViewPager;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 69
    return-void
.end method
