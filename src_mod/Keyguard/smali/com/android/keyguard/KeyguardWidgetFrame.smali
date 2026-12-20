.class public Lcom/android/keyguard/KeyguardWidgetFrame;
.super Landroid/widget/LinearLayout;
.source "KeyguardWidgetFrame.java"


# static fields
.field private static final sAddBlendMode:Landroid/graphics/PorterDuffXfermode;


# instance fields
.field private mChallengeInteractive:Z

.field private mContentAlpha:F

.field private mDisableTouchFromWidget:Z

.field private mGradientPaint:Landroid/graphics/Paint;

.field private mIsHoveringOverDeleteDropTarget:Z

.field private mIsSmall:Z

.field private mLongPressHelper:Lcom/android/keyguard/CheckLongPressHelper;

.field private mPerformAppWidgetSizeUpdateOnBootComplete:Z

.field private mSmallFrameHeight:I

.field private mSmallWidgetHeight:I

.field private mUpdateMonitorCallbacks:Lcom/android/keyguard/KeyguardUpdateMonitorCallback;

.field private mViewStateManager:Lcom/android/keyguard/KeyguardViewStateManager;

.field private mWidgetLockedSmall:Z

.field private mWorkerHandler:Landroid/os/Handler;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .prologue
    .line 43
    new-instance v0, Landroid/graphics/PorterDuffXfermode;

    sget-object v1, Landroid/graphics/PorterDuff$Mode;->ADD:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v0, v1}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    sput-object v0, Lcom/android/keyguard/KeyguardWidgetFrame;->sAddBlendMode:Landroid/graphics/PorterDuffXfermode;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    .line 76
    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-direct {p0, p1, v0, v1}, Lcom/android/keyguard/KeyguardWidgetFrame;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 77
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;

    .prologue
    .line 80
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Lcom/android/keyguard/KeyguardWidgetFrame;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 81
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 5
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;
    .param p3, "defStyle"    # I

    .prologue
    const/4 v3, 0x1

    const/4 v4, 0x0

    .line 84
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 53
    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2}, Landroid/graphics/Paint;-><init>()V

    iput-object v2, p0, Lcom/android/keyguard/KeyguardWidgetFrame;->mGradientPaint:Landroid/graphics/Paint;

    .line 56
    iput-boolean v4, p0, Lcom/android/keyguard/KeyguardWidgetFrame;->mIsSmall:Z

    .line 65
    iput-boolean v4, p0, Lcom/android/keyguard/KeyguardWidgetFrame;->mWidgetLockedSmall:Z

    .line 73
    iput-boolean v3, p0, Lcom/android/keyguard/KeyguardWidgetFrame;->mChallengeInteractive:Z

    .line 115
    new-instance v2, Lcom/android/keyguard/KeyguardWidgetFrame$1;

    invoke-direct {v2, p0}, Lcom/android/keyguard/KeyguardWidgetFrame$1;-><init>(Lcom/android/keyguard/KeyguardWidgetFrame;)V

    iput-object v2, p0, Lcom/android/keyguard/KeyguardWidgetFrame;->mUpdateMonitorCallbacks:Lcom/android/keyguard/KeyguardUpdateMonitorCallback;

    .line 86
    new-instance v2, Lcom/android/keyguard/CheckLongPressHelper;

    invoke-direct {v2, p0}, Lcom/android/keyguard/CheckLongPressHelper;-><init>(Landroid/view/View;)V

    iput-object v2, p0, Lcom/android/keyguard/KeyguardWidgetFrame;->mLongPressHelper:Lcom/android/keyguard/CheckLongPressHelper;

    .line 88
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 89
    .local v0, "res":Landroid/content/res/Resources;
    invoke-virtual {p0, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 93
    const v2, 0x7f0a0018

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    iput v2, p0, Lcom/android/keyguard/KeyguardWidgetFrame;->mSmallWidgetHeight:I

    .line 96
    iget-object v2, p0, Lcom/android/keyguard/KeyguardWidgetFrame;->mGradientPaint:Landroid/graphics/Paint;

    sget-object v3, Lcom/android/keyguard/KeyguardWidgetFrame;->sAddBlendMode:Landroid/graphics/PorterDuffXfermode;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 98
    const v2, 0x7f0a0035

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v2

    float-to-int v1, v2

    .line 99
    .local v1, "topDownPadding":I
    invoke-virtual {p0, v4, v1, v4, v1}, Landroid/view/View;->setPadding(IIII)V

    .line 100
    return-void
.end method

.method static synthetic access$000(Lcom/android/keyguard/KeyguardWidgetFrame;)Z
    .locals 1
    .param p0, "x0"    # Lcom/android/keyguard/KeyguardWidgetFrame;

    .prologue
    .line 42
    iget-boolean v0, p0, Lcom/android/keyguard/KeyguardWidgetFrame;->mPerformAppWidgetSizeUpdateOnBootComplete:Z

    return v0
.end method

.method static synthetic access$002(Lcom/android/keyguard/KeyguardWidgetFrame;Z)Z
    .locals 0
    .param p0, "x0"    # Lcom/android/keyguard/KeyguardWidgetFrame;
    .param p1, "x1"    # Z

    .prologue
    .line 42
    iput-boolean p1, p0, Lcom/android/keyguard/KeyguardWidgetFrame;->mPerformAppWidgetSizeUpdateOnBootComplete:Z

    return p1
.end method

.method static synthetic access$100(Lcom/android/keyguard/KeyguardWidgetFrame;)V
    .locals 0
    .param p0, "x0"    # Lcom/android/keyguard/KeyguardWidgetFrame;

    .prologue
    .line 42
    invoke-direct {p0}, Lcom/android/keyguard/KeyguardWidgetFrame;->performAppWidgetSizeCallbacksIfNecessary()V

    return-void
.end method

.method private drawHoveringOverDeleteOverlay(Landroid/graphics/Canvas;)V
    .locals 1
    .param p1, "c"    # Landroid/graphics/Canvas;

    .prologue
    .line 222
    iget-boolean v0, p0, Lcom/android/keyguard/KeyguardWidgetFrame;->mIsHoveringOverDeleteDropTarget:Z

    if-eqz v0, :cond_0

    .line 223
    const/high16 v0, -0x66010000

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 225
    :cond_0
    return-void
.end method

.method private enableChallenge(Z)V
    .locals 1
    .param p1, "enable"    # Z

    .prologue
    .line 167
    iget-boolean v0, p0, Lcom/android/keyguard/KeyguardWidgetFrame;->mChallengeInteractive:Z

    if-eq v0, p1, :cond_0

    iget-object v0, p0, Lcom/android/keyguard/KeyguardWidgetFrame;->mViewStateManager:Lcom/android/keyguard/KeyguardViewStateManager;

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/android/keyguard/KeyguardWidgetFrame;->mDisableTouchFromWidget:Z

    if-nez v0, :cond_0

    .line 168
    iput-boolean p1, p0, Lcom/android/keyguard/KeyguardWidgetFrame;->mChallengeInteractive:Z

    .line 169
    iget-object v0, p0, Lcom/android/keyguard/KeyguardWidgetFrame;->mViewStateManager:Lcom/android/keyguard/KeyguardViewStateManager;

    invoke-virtual {v0, p1}, Lcom/android/keyguard/KeyguardViewStateManager;->setChallengeInteractive(Z)V

    .line 171
    :cond_0
    return-void
.end method

.method private performAppWidgetSizeCallbacksIfNecessary()V
    .locals 9

    .prologue
    const/4 v6, 0x1

    .line 375
    invoke-virtual {p0}, Lcom/android/keyguard/KeyguardWidgetFrame;->getContent()Landroid/view/View;

    move-result-object v7

    .line 376
    .local v7, "content":Landroid/view/View;
    instance-of v1, v7, Landroid/appwidget/AppWidgetHostView;

    if-nez v1, :cond_0

    .line 392
    :goto_0
    return-void

    .line 378
    :cond_0
    iget-object v1, p0, Landroid/view/View;->mContext:Landroid/content/Context;

    invoke-static {v1}, Lcom/android/keyguard/KeyguardUpdateMonitor;->getInstance(Landroid/content/Context;)Lcom/android/keyguard/KeyguardUpdateMonitor;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/keyguard/KeyguardUpdateMonitor;->hasBootCompleted()Z

    move-result v1

    if-nez v1, :cond_1

    .line 379
    iput-boolean v6, p0, Lcom/android/keyguard/KeyguardWidgetFrame;->mPerformAppWidgetSizeUpdateOnBootComplete:Z

    goto :goto_0

    :cond_1
    move-object v0, v7

    .line 386
    check-cast v0, Landroid/appwidget/AppWidgetHostView;

    .line 387
    .local v0, "awhv":Landroid/appwidget/AppWidgetHostView;
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v8, v1, Landroid/util/DisplayMetrics;->density:F

    .line 389
    .local v8, "density":F
    invoke-virtual {v7}, Landroid/view/View;->getMeasuredWidth()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v1, v8

    float-to-int v2, v1

    .line 390
    .local v2, "width":I
    invoke-virtual {v7}, Landroid/view/View;->getMeasuredHeight()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v1, v8

    float-to-int v3, v1

    .line 391
    .local v3, "height":I
    const/4 v1, 0x0

    move v4, v2

    move v5, v3

    invoke-virtual/range {v0 .. v6}, Landroid/appwidget/AppWidgetHostView;->updateAppWidgetSize(Landroid/os/Bundle;IIIIZ)V

    goto :goto_0
.end method

.method private setWidgetHeight(I)V
    .locals 4
    .param p1, "height"    # I

    .prologue
    .line 304
    const/4 v1, 0x0

    .line 305
    .local v1, "needLayout":Z
    invoke-virtual {p0}, Lcom/android/keyguard/KeyguardWidgetFrame;->getContent()Landroid/view/View;

    move-result-object v2

    .line 306
    .local v2, "widget":Landroid/view/View;
    if-eqz v2, :cond_0

    .line 307
    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout$LayoutParams;

    .line 308
    .local v0, "lp":Landroid/widget/LinearLayout$LayoutParams;
    iget v3, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    if-eq v3, p1, :cond_0

    .line 309
    const/4 v1, 0x1

    .line 310
    iput p1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 313
    .end local v0    # "lp":Landroid/widget/LinearLayout$LayoutParams;
    :cond_0
    if-eqz v1, :cond_1

    .line 314
    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    .line 316
    :cond_1
    return-void
.end method


# virtual methods
.method public adjustFrame(I)V
    .locals 2
    .param p1, "challengeTop"    # I

    .prologue
    .line 323
    invoke-virtual {p0}, Landroid/view/View;->getPaddingBottom()I

    move-result v1

    add-int v0, p1, v1

    .line 324
    .local v0, "frameHeight":I
    invoke-virtual {p0, v0}, Lcom/android/keyguard/KeyguardWidgetFrame;->setFrameHeight(I)V

    .line 325
    return-void
.end method

.method public cancelLongPress()V
    .locals 1

    .prologue
    .line 217
    invoke-super {p0}, Landroid/view/View;->cancelLongPress()V

    .line 218
    iget-object v0, p0, Lcom/android/keyguard/KeyguardWidgetFrame;->mLongPressHelper:Lcom/android/keyguard/CheckLongPressHelper;

    invoke-virtual {v0}, Lcom/android/keyguard/CheckLongPressHelper;->cancelLongPress()V

    .line 219
    return-void
.end method

.method protected dispatchDraw(Landroid/graphics/Canvas;)V
    .locals 0
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    .prologue
    .line 230
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 232
    invoke-super {p0, p1}, Landroid/view/ViewGroup;->dispatchDraw(Landroid/graphics/Canvas;)V

    .line 234
    invoke-direct {p0, p1}, Lcom/android/keyguard/KeyguardWidgetFrame;->drawHoveringOverDeleteOverlay(Landroid/graphics/Canvas;)V

    .line 235
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 237
    return-void
.end method

.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1
    .param p1, "ev"    # Landroid/view/MotionEvent;

    .prologue
    .line 199
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    packed-switch v0, :pswitch_data_0

    .line 206
    :goto_0
    :pswitch_0
    invoke-super {p0, p1}, Landroid/view/ViewGroup;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    return v0

    .line 203
    :pswitch_1
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/android/keyguard/KeyguardWidgetFrame;->enableChallenge(Z)V

    goto :goto_0

    .line 199
    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_0
        :pswitch_1
        :pswitch_0
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method public enableHardwareLayersForContent()V
    .locals 3

    .prologue
    .line 245
    invoke-virtual {p0}, Lcom/android/keyguard/KeyguardWidgetFrame;->getContent()Landroid/view/View;

    move-result-object v0

    .line 246
    .local v0, "widget":Landroid/view/View;
    if-eqz v0, :cond_0

    .line 247
    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/View;->setLayerType(ILandroid/graphics/Paint;)V

    .line 249
    :cond_0
    return-void
.end method

.method public fadeFrame(Ljava/lang/Object;ZFI)V
    .locals 0
    .param p1, "caller"    # Ljava/lang/Object;
    .param p2, "takeControl"    # Z
    .param p3, "alpha"    # F
    .param p4, "duration"    # I

    .prologue
    .line 360
    return-void
.end method

.method public getContent()Landroid/view/View;
    .locals 1

    .prologue
    .line 272
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    return-object v0
.end method

.method public getContentAlpha()F
    .locals 1

    .prologue
    .line 287
    iget v0, p0, Lcom/android/keyguard/KeyguardWidgetFrame;->mContentAlpha:F

    return v0
.end method

.method public getContentAppWidgetId()I
    .locals 2

    .prologue
    .line 276
    invoke-virtual {p0}, Lcom/android/keyguard/KeyguardWidgetFrame;->getContent()Landroid/view/View;

    move-result-object v0

    .line 277
    .local v0, "content":Landroid/view/View;
    instance-of v1, v0, Landroid/appwidget/AppWidgetHostView;

    if-eqz v1, :cond_0

    .line 278
    check-cast v0, Landroid/appwidget/AppWidgetHostView;

    .end local v0    # "content":Landroid/view/View;
    invoke-virtual {v0}, Landroid/appwidget/AppWidgetHostView;->getAppWidgetId()I

    move-result v1

    .line 282
    :goto_0
    return v1

    .line 279
    .restart local v0    # "content":Landroid/view/View;
    :cond_0
    instance-of v1, v0, Lcom/android/keyguard/KeyguardStatusView;

    if-eqz v1, :cond_1

    .line 280
    check-cast v0, Lcom/android/keyguard/KeyguardStatusView;

    .end local v0    # "content":Landroid/view/View;
    invoke-virtual {v0}, Lcom/android/keyguard/KeyguardStatusView;->getAppWidgetId()I

    move-result v1

    goto :goto_0

    .line 282
    .restart local v0    # "content":Landroid/view/View;
    :cond_1
    const/4 v1, 0x0

    goto :goto_0
.end method

.method public getSmallFrameHeight()I
    .locals 1

    .prologue
    .line 328
    iget v0, p0, Lcom/android/keyguard/KeyguardWidgetFrame;->mSmallFrameHeight:I

    return v0
.end method

.method public getWorkerHandler()Landroid/os/Handler;
    .locals 1

    .prologue
    .line 412
    iget-object v0, p0, Lcom/android/keyguard/KeyguardWidgetFrame;->mWorkerHandler:Landroid/os/Handler;

    return-object v0
.end method

.method public hideFrame(Ljava/lang/Object;)V
    .locals 3
    .param p1, "caller"    # Ljava/lang/Object;

    .prologue
    .line 351
    const/4 v0, 0x0

    const/4 v1, 0x0

    const/16 v2, 0x177

    invoke-virtual {p0, p1, v0, v1, v2}, Lcom/android/keyguard/KeyguardWidgetFrame;->fadeFrame(Ljava/lang/Object;ZFI)V

    .line 352
    return-void
.end method

.method public isSmall()Z
    .locals 1

    .prologue
    .line 319
    iget-boolean v0, p0, Lcom/android/keyguard/KeyguardWidgetFrame;->mIsSmall:Z

    return v0
.end method

.method public onActive(Z)V
    .locals 0
    .param p1, "isActive"    # Z

    .prologue
    .line 396
    return-void
.end method

.method protected onAttachedToWindow()V
    .locals 2

    .prologue
    .line 111
    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    .line 112
    iget-object v0, p0, Landroid/view/View;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/android/keyguard/KeyguardUpdateMonitor;->getInstance(Landroid/content/Context;)Lcom/android/keyguard/KeyguardUpdateMonitor;

    move-result-object v0

    iget-object v1, p0, Lcom/android/keyguard/KeyguardWidgetFrame;->mUpdateMonitorCallbacks:Lcom/android/keyguard/KeyguardUpdateMonitorCallback;

    invoke-virtual {v0, v1}, Lcom/android/keyguard/KeyguardUpdateMonitor;->registerCallback(Lcom/android/keyguard/KeyguardUpdateMonitorCallback;)V

    .line 113
    return-void
.end method

.method public onBouncerShowing(Z)V
    .locals 0
    .param p1, "showing"    # Z

    .prologue
    .line 405
    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 2

    .prologue
    .line 104
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    .line 105
    invoke-virtual {p0}, Lcom/android/keyguard/KeyguardWidgetFrame;->cancelLongPress()V

    .line 106
    iget-object v0, p0, Landroid/view/View;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/android/keyguard/KeyguardUpdateMonitor;->getInstance(Landroid/content/Context;)Lcom/android/keyguard/KeyguardUpdateMonitor;

    move-result-object v0

    iget-object v1, p0, Lcom/android/keyguard/KeyguardWidgetFrame;->mUpdateMonitorCallbacks:Lcom/android/keyguard/KeyguardUpdateMonitorCallback;

    invoke-virtual {v0, v1}, Lcom/android/keyguard/KeyguardUpdateMonitor;->removeCallback(Lcom/android/keyguard/KeyguardUpdateMonitorCallback;)V

    .line 107
    return-void
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 2
    .param p1, "ev"    # Landroid/view/MotionEvent;

    .prologue
    const/4 v1, 0x1

    .line 139
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    packed-switch v0, :pswitch_data_0

    .line 163
    :goto_0
    :pswitch_0
    iget-boolean v0, p0, Lcom/android/keyguard/KeyguardWidgetFrame;->mDisableTouchFromWidget:Z

    return v0

    .line 141
    :pswitch_1
    invoke-direct {p0, v1}, Lcom/android/keyguard/KeyguardWidgetFrame;->enableChallenge(Z)V

    .line 142
    iget-object v0, p0, Lcom/android/keyguard/KeyguardWidgetFrame;->mLongPressHelper:Lcom/android/keyguard/CheckLongPressHelper;

    invoke-virtual {v0, p1}, Lcom/android/keyguard/CheckLongPressHelper;->postCheckForLongPress(Landroid/view/MotionEvent;)V

    goto :goto_0

    .line 145
    :pswitch_2
    iget-object v0, p0, Lcom/android/keyguard/KeyguardWidgetFrame;->mLongPressHelper:Lcom/android/keyguard/CheckLongPressHelper;

    invoke-virtual {v0, p1}, Lcom/android/keyguard/CheckLongPressHelper;->onMove(Landroid/view/MotionEvent;)V

    goto :goto_0

    .line 148
    :pswitch_3
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/android/keyguard/KeyguardWidgetFrame;->enableChallenge(Z)V

    .line 149
    iget-object v0, p0, Lcom/android/keyguard/KeyguardWidgetFrame;->mLongPressHelper:Lcom/android/keyguard/CheckLongPressHelper;

    invoke-virtual {v0}, Lcom/android/keyguard/CheckLongPressHelper;->cancelLongPress()V

    goto :goto_0

    .line 152
    :pswitch_4
    invoke-direct {p0, v1}, Lcom/android/keyguard/KeyguardWidgetFrame;->enableChallenge(Z)V

    goto :goto_0

    .line 156
    :pswitch_5
    invoke-direct {p0, v1}, Lcom/android/keyguard/KeyguardWidgetFrame;->enableChallenge(Z)V

    .line 157
    iget-object v0, p0, Lcom/android/keyguard/KeyguardWidgetFrame;->mLongPressHelper:Lcom/android/keyguard/CheckLongPressHelper;

    invoke-virtual {v0}, Lcom/android/keyguard/CheckLongPressHelper;->cancelLongPress()V

    goto :goto_0

    .line 139
    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_5
        :pswitch_2
        :pswitch_5
        :pswitch_0
        :pswitch_3
        :pswitch_4
    .end packed-switch
.end method

.method protected onMeasure(II)V
    .locals 0
    .param p1, "widthMeasureSpec"    # I
    .param p2, "heightMeasureSpec"    # I

    .prologue
    .line 370
    invoke-super {p0, p1, p2}, Landroid/widget/LinearLayout;->onMeasure(II)V

    .line 371
    invoke-direct {p0}, Lcom/android/keyguard/KeyguardWidgetFrame;->performAppWidgetSizeCallbacksIfNecessary()V

    .line 372
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 0
    .param p1, "w"    # I
    .param p2, "h"    # I
    .param p3, "oldw"    # I
    .param p4, "oldh"    # I

    .prologue
    .line 364
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    .line 366
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    .line 367
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1
    .param p1, "ev"    # Landroid/view/MotionEvent;

    .prologue
    .line 177
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    packed-switch v0, :pswitch_data_0

    .line 190
    :goto_0
    :pswitch_0
    const/4 v0, 0x1

    return v0

    .line 179
    :pswitch_1
    iget-object v0, p0, Lcom/android/keyguard/KeyguardWidgetFrame;->mLongPressHelper:Lcom/android/keyguard/CheckLongPressHelper;

    invoke-virtual {v0, p1}, Lcom/android/keyguard/CheckLongPressHelper;->onMove(Landroid/view/MotionEvent;)V

    goto :goto_0

    .line 184
    :pswitch_2
    iget-object v0, p0, Lcom/android/keyguard/KeyguardWidgetFrame;->mLongPressHelper:Lcom/android/keyguard/CheckLongPressHelper;

    invoke-virtual {v0}, Lcom/android/keyguard/CheckLongPressHelper;->cancelLongPress()V

    goto :goto_0

    .line 177
    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_2
        :pswitch_1
        :pswitch_2
        :pswitch_0
        :pswitch_2
    .end packed-switch
.end method

.method public onUserInteraction(Landroid/view/MotionEvent;)Z
    .locals 1
    .param p1, "event"    # Landroid/view/MotionEvent;

    .prologue
    .line 400
    const/4 v0, 0x0

    return v0
.end method

.method public requestDisallowInterceptTouchEvent(Z)V
    .locals 0
    .param p1, "disallowIntercept"    # Z

    .prologue
    .line 211
    invoke-super {p0, p1}, Landroid/view/ViewGroup;->requestDisallowInterceptTouchEvent(Z)V

    .line 212
    invoke-virtual {p0}, Lcom/android/keyguard/KeyguardWidgetFrame;->cancelLongPress()V

    .line 213
    return-void
.end method

.method public resetSize()V
    .locals 1

    .prologue
    .line 339
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/keyguard/KeyguardWidgetFrame;->mIsSmall:Z

    .line 340
    iget-boolean v0, p0, Lcom/android/keyguard/KeyguardWidgetFrame;->mWidgetLockedSmall:Z

    if-nez v0, :cond_0

    .line 341
    const/4 v0, -0x1

    invoke-direct {p0, v0}, Lcom/android/keyguard/KeyguardWidgetFrame;->setWidgetHeight(I)V

    .line 343
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getMeasuredHeight()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/android/keyguard/KeyguardWidgetFrame;->setFrameHeight(I)V

    .line 344
    return-void
.end method

.method public setContentAlpha(F)V
    .locals 1
    .param p1, "alpha"    # F

    .prologue
    .line 291
    iput p1, p0, Lcom/android/keyguard/KeyguardWidgetFrame;->mContentAlpha:F

    .line 292
    invoke-virtual {p0}, Lcom/android/keyguard/KeyguardWidgetFrame;->getContent()Landroid/view/View;

    move-result-object v0

    .line 293
    .local v0, "content":Landroid/view/View;
    if-eqz v0, :cond_0

    .line 294
    invoke-virtual {v0, p1}, Landroid/view/View;->setAlpha(F)V

    .line 296
    :cond_0
    return-void
.end method

.method public setDisableTouchFromWidget(Z)V
    .locals 0
    .param p1, "disable"    # Z

    .prologue
    .line 416
    iput-boolean p1, p0, Lcom/android/keyguard/KeyguardWidgetFrame;->mDisableTouchFromWidget:Z

    .line 417
    return-void
.end method

.method public setFrameHeight(I)V
    .locals 0
    .param p1, "height"    # I

    .prologue
    .line 347
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    .line 348
    return-void
.end method

.method setIsHoveringOverDeleteDropTarget(Z)V
    .locals 1
    .param p1, "isHovering"    # Z

    .prologue
    .line 128
    iget-boolean v0, p0, Lcom/android/keyguard/KeyguardWidgetFrame;->mIsHoveringOverDeleteDropTarget:Z

    if-eq v0, p1, :cond_0

    .line 129
    iput-boolean p1, p0, Lcom/android/keyguard/KeyguardWidgetFrame;->mIsHoveringOverDeleteDropTarget:Z

    .line 130
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    .line 133
    :cond_0
    return-void
.end method

.method public setViewStateManager(Lcom/android/keyguard/KeyguardViewStateManager;)V
    .locals 0
    .param p1, "viewStateManager"    # Lcom/android/keyguard/KeyguardViewStateManager;

    .prologue
    .line 420
    iput-object p1, p0, Lcom/android/keyguard/KeyguardWidgetFrame;->mViewStateManager:Lcom/android/keyguard/KeyguardViewStateManager;

    .line 421
    return-void
.end method

.method public setWidgetLockedSmall(Z)V
    .locals 1
    .param p1, "locked"    # Z

    .prologue
    .line 332
    if-eqz p1, :cond_0

    .line 333
    iget v0, p0, Lcom/android/keyguard/KeyguardWidgetFrame;->mSmallWidgetHeight:I

    invoke-direct {p0, v0}, Lcom/android/keyguard/KeyguardWidgetFrame;->setWidgetHeight(I)V

    .line 335
    :cond_0
    iput-boolean p1, p0, Lcom/android/keyguard/KeyguardWidgetFrame;->mWidgetLockedSmall:Z

    .line 336
    return-void
.end method

.method public setWorkerHandler(Landroid/os/Handler;)V
    .locals 0
    .param p1, "workerHandler"    # Landroid/os/Handler;

    .prologue
    .line 408
    iput-object p1, p0, Lcom/android/keyguard/KeyguardWidgetFrame;->mWorkerHandler:Landroid/os/Handler;

    .line 409
    return-void
.end method

.method public showFrame(Ljava/lang/Object;)V
    .locals 3
    .param p1, "caller"    # Ljava/lang/Object;

    .prologue
    .line 355
    const/4 v0, 0x1

    const v1, 0x3f19999a    # 0.6f

    const/16 v2, 0x64

    invoke-virtual {p0, p1, v0, v1, v2}, Lcom/android/keyguard/KeyguardWidgetFrame;->fadeFrame(Ljava/lang/Object;ZFI)V

    .line 357
    return-void
.end method
