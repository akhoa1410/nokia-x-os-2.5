.class public Lcom/android/keyguard/KeyguardViewManager;
.super Ljava/lang/Object;
.source "KeyguardViewManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/keyguard/KeyguardViewManager$ViewManagerHost;,
        Lcom/android/keyguard/KeyguardViewManager$ShowListener;
    }
.end annotation


# static fields
.field private static TAG:Ljava/lang/String;


# instance fields
.field private mBackgroundChanger:Lcom/android/keyguard/KeyguardUpdateMonitorCallback;

.field private final mContext:Landroid/content/Context;

.field private mHideRunnable:Ljava/lang/Runnable;

.field private mKeyguardHost:Lcom/android/keyguard/KeyguardViewManager$ViewManagerHost;

.field private mKeyguardView:Lcom/android/keyguard/KeyguardHostView;

.field private mLockPatternUtils:Lcom/android/internal/widget/LockPatternUtils;

.field private mNeedsInput:Z

.field private mRouteEventsToStatusBar:I

.field private mScreenOn:Z

.field mStateContainer:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray",
            "<",
            "Landroid/os/Parcelable;",
            ">;"
        }
    .end annotation
.end field

.field private mStatusBarManager:Landroid/app/StatusBarManager;

.field private final mViewManager:Landroid/view/ViewManager;

.field private final mViewMediatorCallback:Lcom/android/keyguard/KeyguardViewMediator$ViewMediatorCallback;

.field private mWindowLayoutParams:Landroid/view/WindowManager$LayoutParams;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 62
    const-string v0, "KeyguardViewManager"

    sput-object v0, Lcom/android/keyguard/KeyguardViewManager;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/view/ViewManager;Lcom/android/keyguard/KeyguardViewMediator$ViewMediatorCallback;Lcom/android/internal/widget/LockPatternUtils;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "viewManager"    # Landroid/view/ViewManager;
    .param p3, "callback"    # Lcom/android/keyguard/KeyguardViewMediator$ViewMediatorCallback;
    .param p4, "lockPatternUtils"    # Lcom/android/internal/widget/LockPatternUtils;

    .prologue
    const/4 v0, 0x0

    .line 116
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 79
    iput-boolean v0, p0, Lcom/android/keyguard/KeyguardViewManager;->mNeedsInput:Z

    .line 83
    iput v0, p0, Lcom/android/keyguard/KeyguardViewManager;->mRouteEventsToStatusBar:I

    .line 86
    iput-boolean v0, p0, Lcom/android/keyguard/KeyguardViewManager;->mScreenOn:Z

    .line 95
    new-instance v0, Lcom/android/keyguard/KeyguardViewManager$1;

    invoke-direct {v0, p0}, Lcom/android/keyguard/KeyguardViewManager$1;-><init>(Lcom/android/keyguard/KeyguardViewManager;)V

    iput-object v0, p0, Lcom/android/keyguard/KeyguardViewManager;->mBackgroundChanger:Lcom/android/keyguard/KeyguardUpdateMonitorCallback;

    .line 286
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lcom/android/keyguard/KeyguardViewManager;->mStateContainer:Landroid/util/SparseArray;

    .line 117
    iput-object p1, p0, Lcom/android/keyguard/KeyguardViewManager;->mContext:Landroid/content/Context;

    .line 118
    iput-object p2, p0, Lcom/android/keyguard/KeyguardViewManager;->mViewManager:Landroid/view/ViewManager;

    .line 119
    iput-object p3, p0, Lcom/android/keyguard/KeyguardViewManager;->mViewMediatorCallback:Lcom/android/keyguard/KeyguardViewMediator$ViewMediatorCallback;

    .line 120
    iput-object p4, p0, Lcom/android/keyguard/KeyguardViewManager;->mLockPatternUtils:Lcom/android/internal/widget/LockPatternUtils;

    .line 121
    return-void
.end method

.method static synthetic access$000(Lcom/android/keyguard/KeyguardViewManager;)Landroid/content/Context;
    .locals 1
    .param p0, "x0"    # Lcom/android/keyguard/KeyguardViewManager;

    .prologue
    .line 60
    iget-object v0, p0, Lcom/android/keyguard/KeyguardViewManager;->mContext:Landroid/content/Context;

    return-object v0
.end method

.method static synthetic access$100(Lcom/android/keyguard/KeyguardViewManager;)Lcom/android/keyguard/KeyguardViewManager$ViewManagerHost;
    .locals 1
    .param p0, "x0"    # Lcom/android/keyguard/KeyguardViewManager;

    .prologue
    .line 60
    iget-object v0, p0, Lcom/android/keyguard/KeyguardViewManager;->mKeyguardHost:Lcom/android/keyguard/KeyguardViewManager$ViewManagerHost;

    return-object v0
.end method

.method static synthetic access$200(Lcom/android/keyguard/KeyguardViewManager;)Lcom/android/keyguard/KeyguardHostView;
    .locals 1
    .param p0, "x0"    # Lcom/android/keyguard/KeyguardViewManager;

    .prologue
    .line 60
    iget-object v0, p0, Lcom/android/keyguard/KeyguardViewManager;->mKeyguardView:Lcom/android/keyguard/KeyguardHostView;

    return-object v0
.end method

.method static synthetic access$300(Lcom/android/keyguard/KeyguardViewManager;)Z
    .locals 1
    .param p0, "x0"    # Lcom/android/keyguard/KeyguardViewManager;

    .prologue
    .line 60
    invoke-direct {p0}, Lcom/android/keyguard/KeyguardViewManager;->shouldEnableScreenRotation()Z

    move-result v0

    return v0
.end method

.method static synthetic access$400(Lcom/android/keyguard/KeyguardViewManager;ZZLandroid/os/Bundle;)V
    .locals 0
    .param p0, "x0"    # Lcom/android/keyguard/KeyguardViewManager;
    .param p1, "x1"    # Z
    .param p2, "x2"    # Z
    .param p3, "x3"    # Landroid/os/Bundle;

    .prologue
    .line 60
    invoke-direct {p0, p1, p2, p3}, Lcom/android/keyguard/KeyguardViewManager;->maybeCreateKeyguardLocked(ZZLandroid/os/Bundle;)V

    return-void
.end method

.method static synthetic access$500(Lcom/android/keyguard/KeyguardViewManager;)I
    .locals 1
    .param p0, "x0"    # Lcom/android/keyguard/KeyguardViewManager;

    .prologue
    .line 60
    iget v0, p0, Lcom/android/keyguard/KeyguardViewManager;->mRouteEventsToStatusBar:I

    return v0
.end method

.method static synthetic access$600()Ljava/lang/String;
    .locals 1

    .prologue
    .line 60
    sget-object v0, Lcom/android/keyguard/KeyguardViewManager;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method private inflateKeyguardView(Landroid/os/Bundle;)V
    .locals 10
    .param p1, "options"    # Landroid/os/Bundle;

    .prologue
    const v9, 0x7f08001f

    const/4 v6, 0x1

    const/4 v7, 0x0

    .line 424
    iget-object v5, p0, Lcom/android/keyguard/KeyguardViewManager;->mKeyguardHost:Lcom/android/keyguard/KeyguardViewManager$ViewManagerHost;

    invoke-virtual {v5, v9}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    .line 425
    .local v2, "v":Landroid/view/View;
    if-eqz v2, :cond_0

    .line 426
    iget-object v5, p0, Lcom/android/keyguard/KeyguardViewManager;->mKeyguardHost:Lcom/android/keyguard/KeyguardViewManager$ViewManagerHost;

    invoke-virtual {v5, v2}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 428
    :cond_0
    iget-object v5, p0, Lcom/android/keyguard/KeyguardViewManager;->mContext:Landroid/content/Context;

    invoke-static {v5}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    .line 429
    .local v0, "inflater":Landroid/view/LayoutInflater;
    const v5, 0x7f030004

    iget-object v8, p0, Lcom/android/keyguard/KeyguardViewManager;->mKeyguardHost:Lcom/android/keyguard/KeyguardViewManager$ViewManagerHost;

    invoke-virtual {v0, v5, v8, v6}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v3

    .line 430
    .local v3, "view":Landroid/view/View;
    invoke-virtual {v3, v9}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Lcom/android/keyguard/KeyguardHostView;

    iput-object v5, p0, Lcom/android/keyguard/KeyguardViewManager;->mKeyguardView:Lcom/android/keyguard/KeyguardHostView;

    .line 431
    iget-object v5, p0, Lcom/android/keyguard/KeyguardViewManager;->mKeyguardView:Lcom/android/keyguard/KeyguardHostView;

    invoke-virtual {v5, p0}, Lcom/android/keyguard/KeyguardHostView;->setKeyguardViewManager(Lcom/android/keyguard/KeyguardViewManager;)V

    .line 432
    iget-object v5, p0, Lcom/android/keyguard/KeyguardViewManager;->mKeyguardView:Lcom/android/keyguard/KeyguardHostView;

    iget-object v8, p0, Lcom/android/keyguard/KeyguardViewManager;->mLockPatternUtils:Lcom/android/internal/widget/LockPatternUtils;

    invoke-virtual {v5, v8}, Lcom/android/keyguard/KeyguardHostView;->setLockPatternUtils(Lcom/android/internal/widget/LockPatternUtils;)V

    .line 433
    iget-object v5, p0, Lcom/android/keyguard/KeyguardViewManager;->mKeyguardView:Lcom/android/keyguard/KeyguardHostView;

    iget-object v8, p0, Lcom/android/keyguard/KeyguardViewManager;->mViewMediatorCallback:Lcom/android/keyguard/KeyguardViewMediator$ViewMediatorCallback;

    invoke-virtual {v5, v8}, Lcom/android/keyguard/KeyguardViewBase;->setViewMediatorCallback(Lcom/android/keyguard/KeyguardViewMediator$ViewMediatorCallback;)V

    .line 434
    iget-object v8, p0, Lcom/android/keyguard/KeyguardViewManager;->mKeyguardView:Lcom/android/keyguard/KeyguardHostView;

    if-eqz p1, :cond_3

    const-string v5, "is_switching_user"

    invoke-virtual {p1, v5}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_3

    move v5, v6

    :goto_0
    invoke-virtual {v8, v5}, Lcom/android/keyguard/KeyguardHostView;->initializeSwitchingUserState(Z)V

    .line 440
    iget-object v5, p0, Lcom/android/keyguard/KeyguardViewManager;->mViewMediatorCallback:Lcom/android/keyguard/KeyguardViewMediator$ViewMediatorCallback;

    if-eqz v5, :cond_1

    .line 441
    iget-object v5, p0, Lcom/android/keyguard/KeyguardViewManager;->mKeyguardView:Lcom/android/keyguard/KeyguardHostView;

    const v6, 0x7f08003c

    invoke-virtual {v5, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/android/keyguard/KeyguardPasswordView;

    .line 444
    .local v1, "kpv":Lcom/android/keyguard/KeyguardPasswordView;
    if-eqz v1, :cond_1

    .line 445
    iget-object v5, p0, Lcom/android/keyguard/KeyguardViewManager;->mViewMediatorCallback:Lcom/android/keyguard/KeyguardViewMediator$ViewMediatorCallback;

    invoke-virtual {v1}, Lcom/android/keyguard/KeyguardPasswordView;->needsInput()Z

    move-result v6

    invoke-interface {v5, v6}, Lcom/android/keyguard/KeyguardViewMediator$ViewMediatorCallback;->setNeedsInput(Z)V

    .line 449
    .end local v1    # "kpv":Lcom/android/keyguard/KeyguardPasswordView;
    :cond_1
    if-eqz p1, :cond_2

    .line 450
    const-string v5, "showappwidget"

    invoke-virtual {p1, v5, v7}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v4

    .line 452
    .local v4, "widgetToShow":I
    if-eqz v4, :cond_2

    .line 453
    iget-object v5, p0, Lcom/android/keyguard/KeyguardViewManager;->mKeyguardView:Lcom/android/keyguard/KeyguardHostView;

    invoke-virtual {v5, v4}, Lcom/android/keyguard/KeyguardHostView;->goToWidget(I)V

    .line 456
    .end local v4    # "widgetToShow":I
    :cond_2
    return-void

    :cond_3
    move v5, v7

    .line 434
    goto :goto_0
.end method

.method private maybeCreateKeyguardLocked(ZZLandroid/os/Bundle;)V
    .locals 8
    .param p1, "enableScreenRotation"    # Z
    .param p2, "force"    # Z
    .param p3, "options"    # Landroid/os/Bundle;

    .prologue
    const/4 v1, -0x1

    .line 290
    iget-object v2, p0, Lcom/android/keyguard/KeyguardViewManager;->mKeyguardHost:Lcom/android/keyguard/KeyguardViewManager$ViewManagerHost;

    if-eqz v2, :cond_0

    .line 291
    iget-object v2, p0, Lcom/android/keyguard/KeyguardViewManager;->mKeyguardHost:Lcom/android/keyguard/KeyguardViewManager$ViewManagerHost;

    iget-object v3, p0, Lcom/android/keyguard/KeyguardViewManager;->mStateContainer:Landroid/util/SparseArray;

    invoke-virtual {v2, v3}, Landroid/view/View;->saveHierarchyState(Landroid/util/SparseArray;)V

    .line 294
    :cond_0
    iget-object v2, p0, Lcom/android/keyguard/KeyguardViewManager;->mKeyguardHost:Lcom/android/keyguard/KeyguardViewManager$ViewManagerHost;

    if-nez v2, :cond_3

    .line 297
    new-instance v2, Lcom/android/keyguard/KeyguardViewManager$ViewManagerHost;

    iget-object v3, p0, Lcom/android/keyguard/KeyguardViewManager;->mContext:Landroid/content/Context;

    invoke-direct {v2, p0, v3}, Lcom/android/keyguard/KeyguardViewManager$ViewManagerHost;-><init>(Lcom/android/keyguard/KeyguardViewManager;Landroid/content/Context;)V

    iput-object v2, p0, Lcom/android/keyguard/KeyguardViewManager;->mKeyguardHost:Lcom/android/keyguard/KeyguardViewManager$ViewManagerHost;

    .line 299
    const/16 v4, 0x300

    .line 307
    .local v4, "flags":I
    iget-boolean v2, p0, Lcom/android/keyguard/KeyguardViewManager;->mNeedsInput:Z

    if-nez v2, :cond_1

    .line 308
    const/high16 v2, 0x20000

    or-int/2addr v4, v2

    .line 311
    :cond_1
    const/4 v6, -0x1

    .line 312
    .local v6, "stretch":I
    const/16 v7, 0x7d4

    .line 313
    .local v7, "type":I
    new-instance v0, Landroid/view/WindowManager$LayoutParams;

    const/16 v3, 0x7d4

    const/4 v5, -0x3

    move v2, v1

    invoke-direct/range {v0 .. v5}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    .line 315
    .local v0, "lp":Landroid/view/WindowManager$LayoutParams;
    const/16 v1, 0x10

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->softInputMode:I

    .line 316
    if-eqz p1, :cond_5

    const/4 v1, 0x2

    :goto_0
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->screenOrientation:I

    .line 319
    invoke-static {}, Landroid/app/ActivityManager;->isHighEndGfx()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 320
    iget v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    const/high16 v2, 0x1000000

    or-int/2addr v1, v2

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    .line 321
    iget v1, v0, Landroid/view/WindowManager$LayoutParams;->privateFlags:I

    or-int/lit8 v1, v1, 0x2

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->privateFlags:I

    .line 325
    :cond_2
    iget v1, v0, Landroid/view/WindowManager$LayoutParams;->privateFlags:I

    or-int/lit8 v1, v1, 0x8

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->privateFlags:I

    .line 327
    iget v1, v0, Landroid/view/WindowManager$LayoutParams;->privateFlags:I

    or-int/lit16 v1, v1, 0x80

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->privateFlags:I

    .line 329
    iget v1, v0, Landroid/view/WindowManager$LayoutParams;->inputFeatures:I

    or-int/lit8 v1, v1, 0x4

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->inputFeatures:I

    .line 330
    const-string v1, "Keyguard"

    invoke-virtual {v0, v1}, Landroid/view/WindowManager$LayoutParams;->setTitle(Ljava/lang/CharSequence;)V

    .line 331
    iput-object v0, p0, Lcom/android/keyguard/KeyguardViewManager;->mWindowLayoutParams:Landroid/view/WindowManager$LayoutParams;

    .line 332
    iget-object v1, p0, Lcom/android/keyguard/KeyguardViewManager;->mViewManager:Landroid/view/ViewManager;

    iget-object v2, p0, Lcom/android/keyguard/KeyguardViewManager;->mKeyguardHost:Lcom/android/keyguard/KeyguardViewManager$ViewManagerHost;

    invoke-interface {v1, v2, v0}, Landroid/view/ViewManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 334
    iget-object v1, p0, Lcom/android/keyguard/KeyguardViewManager;->mContext:Landroid/content/Context;

    invoke-static {v1}, Lcom/android/keyguard/KeyguardUpdateMonitor;->getInstance(Landroid/content/Context;)Lcom/android/keyguard/KeyguardUpdateMonitor;

    move-result-object v1

    iget-object v2, p0, Lcom/android/keyguard/KeyguardViewManager;->mBackgroundChanger:Lcom/android/keyguard/KeyguardUpdateMonitorCallback;

    invoke-virtual {v1, v2}, Lcom/android/keyguard/KeyguardUpdateMonitor;->registerCallback(Lcom/android/keyguard/KeyguardUpdateMonitorCallback;)V

    .line 337
    .end local v0    # "lp":Landroid/view/WindowManager$LayoutParams;
    .end local v4    # "flags":I
    .end local v6    # "stretch":I
    .end local v7    # "type":I
    :cond_3
    if-nez p2, :cond_4

    iget-object v1, p0, Lcom/android/keyguard/KeyguardViewManager;->mKeyguardView:Lcom/android/keyguard/KeyguardHostView;

    if-nez v1, :cond_6

    .line 338
    :cond_4
    iget-object v1, p0, Lcom/android/keyguard/KeyguardViewManager;->mKeyguardHost:Lcom/android/keyguard/KeyguardViewManager$ViewManagerHost;

    invoke-virtual {v1}, Landroid/view/ViewGroup;->removeAllViews()V

    .line 339
    invoke-direct {p0, p3}, Lcom/android/keyguard/KeyguardViewManager;->inflateKeyguardView(Landroid/os/Bundle;)V

    .line 340
    iget-object v1, p0, Lcom/android/keyguard/KeyguardViewManager;->mKeyguardView:Lcom/android/keyguard/KeyguardHostView;

    invoke-virtual {v1}, Landroid/view/View;->requestFocus()Z

    .line 344
    :goto_1
    iget-object v1, p0, Lcom/android/keyguard/KeyguardViewManager;->mViewManager:Landroid/view/ViewManager;

    iget-object v2, p0, Lcom/android/keyguard/KeyguardViewManager;->mKeyguardHost:Lcom/android/keyguard/KeyguardViewManager$ViewManagerHost;

    iget-object v3, p0, Lcom/android/keyguard/KeyguardViewManager;->mWindowLayoutParams:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {v1, v2, v3}, Landroid/view/ViewManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 346
    iget-object v1, p0, Lcom/android/keyguard/KeyguardViewManager;->mKeyguardHost:Lcom/android/keyguard/KeyguardViewManager$ViewManagerHost;

    iget-object v2, p0, Lcom/android/keyguard/KeyguardViewManager;->mStateContainer:Landroid/util/SparseArray;

    invoke-virtual {v1, v2}, Landroid/view/View;->restoreHierarchyState(Landroid/util/SparseArray;)V

    .line 347
    return-void

    .line 316
    .restart local v0    # "lp":Landroid/view/WindowManager$LayoutParams;
    .restart local v4    # "flags":I
    .restart local v6    # "stretch":I
    .restart local v7    # "type":I
    :cond_5
    const/4 v1, 0x5

    goto :goto_0

    .line 342
    .end local v0    # "lp":Landroid/view/WindowManager$LayoutParams;
    .end local v4    # "flags":I
    .end local v6    # "stretch":I
    .end local v7    # "type":I
    :cond_6
    iget-object v1, p0, Lcom/android/keyguard/KeyguardViewManager;->mKeyguardView:Lcom/android/keyguard/KeyguardHostView;

    invoke-virtual {v1}, Lcom/android/keyguard/KeyguardHostView;->resetScroll()V

    goto :goto_1
.end method

.method private maybeEnableScreenRotation(Z)V
    .locals 3
    .param p1, "enableScreenRotation"    # Z

    .prologue
    .line 479
    if-eqz p1, :cond_0

    .line 481
    iget-object v0, p0, Lcom/android/keyguard/KeyguardViewManager;->mWindowLayoutParams:Landroid/view/WindowManager$LayoutParams;

    const/4 v1, 0x2

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->screenOrientation:I

    .line 486
    :goto_0
    iget-object v0, p0, Lcom/android/keyguard/KeyguardViewManager;->mViewManager:Landroid/view/ViewManager;

    iget-object v1, p0, Lcom/android/keyguard/KeyguardViewManager;->mKeyguardHost:Lcom/android/keyguard/KeyguardViewManager$ViewManagerHost;

    iget-object v2, p0, Lcom/android/keyguard/KeyguardViewManager;->mWindowLayoutParams:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {v0, v1, v2}, Landroid/view/ViewManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 487
    return-void

    .line 484
    :cond_0
    iget-object v0, p0, Lcom/android/keyguard/KeyguardViewManager;->mWindowLayoutParams:Landroid/view/WindowManager$LayoutParams;

    const/4 v1, 0x5

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->screenOrientation:I

    goto :goto_0
.end method

.method private shouldEnableScreenRotation()Z
    .locals 3

    .prologue
    const/4 v1, 0x0

    .line 155
    iget-object v2, p0, Lcom/android/keyguard/KeyguardViewManager;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 156
    .local v0, "res":Landroid/content/res/Resources;
    const-string v2, "lockscreen.rot_override"

    invoke-static {v2, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-nez v2, :cond_0

    const v2, 0x7f090007

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v2

    if-eqz v2, :cond_1

    :cond_0
    const/4 v1, 0x1

    :cond_1
    return v1
.end method

.method private updateUserActivityTimeoutInWindowLayoutParams()V
    .locals 5

    .prologue
    .line 465
    iget-object v2, p0, Lcom/android/keyguard/KeyguardViewManager;->mKeyguardView:Lcom/android/keyguard/KeyguardHostView;

    if-eqz v2, :cond_0

    .line 466
    iget-object v2, p0, Lcom/android/keyguard/KeyguardViewManager;->mKeyguardView:Lcom/android/keyguard/KeyguardHostView;

    invoke-virtual {v2}, Lcom/android/keyguard/KeyguardHostView;->getUserActivityTimeout()J

    move-result-wide v0

    .line 467
    .local v0, "timeout":J
    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-ltz v2, :cond_0

    .line 468
    iget-object v2, p0, Lcom/android/keyguard/KeyguardViewManager;->mWindowLayoutParams:Landroid/view/WindowManager$LayoutParams;

    iput-wide v0, v2, Landroid/view/WindowManager$LayoutParams;->userActivityTimeout:J

    .line 475
    .end local v0    # "timeout":J
    :goto_0
    return-void

    .line 474
    :cond_0
    iget-object v2, p0, Lcom/android/keyguard/KeyguardViewManager;->mWindowLayoutParams:Landroid/view/WindowManager$LayoutParams;

    const-wide/16 v3, 0x2710

    iput-wide v3, v2, Landroid/view/WindowManager$LayoutParams;->userActivityTimeout:J

    goto :goto_0
.end method


# virtual methods
.method public declared-synchronized dismiss()V
    .locals 1

    .prologue
    .line 632
    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Lcom/android/keyguard/KeyguardViewManager;->mScreenOn:Z

    if-eqz v0, :cond_0

    .line 633
    iget-object v0, p0, Lcom/android/keyguard/KeyguardViewManager;->mKeyguardView:Lcom/android/keyguard/KeyguardHostView;

    invoke-virtual {v0}, Lcom/android/keyguard/KeyguardHostView;->dismiss()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 635
    :cond_0
    monitor-exit p0

    return-void

    .line 632
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public dispatch(Landroid/view/MotionEvent;)V
    .locals 1
    .param p1, "event"    # Landroid/view/MotionEvent;

    .prologue
    .line 651
    iget-object v0, p0, Lcom/android/keyguard/KeyguardViewManager;->mKeyguardView:Lcom/android/keyguard/KeyguardHostView;

    if-eqz v0, :cond_0

    .line 652
    iget-object v0, p0, Lcom/android/keyguard/KeyguardViewManager;->mKeyguardView:Lcom/android/keyguard/KeyguardHostView;

    invoke-virtual {v0, p1}, Lcom/android/keyguard/KeyguardHostView;->dispatch(Landroid/view/MotionEvent;)V

    .line 654
    :cond_0
    return-void
.end method

.method public getBackground()Landroid/graphics/drawable/Drawable;
    .locals 1

    .prologue
    .line 663
    iget-object v0, p0, Lcom/android/keyguard/KeyguardViewManager;->mKeyguardHost:Lcom/android/keyguard/KeyguardViewManager$ViewManagerHost;

    invoke-virtual {v0}, Lcom/android/keyguard/KeyguardViewManager$ViewManagerHost;->getCustomBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    return-object v0
.end method

.method public declared-synchronized hide(Z)V
    .locals 6
    .param p1, "removeViews"    # Z

    .prologue
    .line 595
    monitor-enter p0

    :try_start_0
    iget-object v2, p0, Lcom/android/keyguard/KeyguardViewManager;->mKeyguardHost:Lcom/android/keyguard/KeyguardViewManager$ViewManagerHost;

    if-eqz v2, :cond_0

    .line 596
    iget-object v2, p0, Lcom/android/keyguard/KeyguardViewManager;->mKeyguardHost:Lcom/android/keyguard/KeyguardViewManager$ViewManagerHost;

    const/16 v3, 0x8

    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V

    .line 601
    iget-object v2, p0, Lcom/android/keyguard/KeyguardViewManager;->mStateContainer:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->clear()V

    .line 605
    iget-object v2, p0, Lcom/android/keyguard/KeyguardViewManager;->mKeyguardView:Lcom/android/keyguard/KeyguardHostView;

    if-eqz v2, :cond_0

    .line 606
    iget-object v0, p0, Lcom/android/keyguard/KeyguardViewManager;->mKeyguardView:Lcom/android/keyguard/KeyguardHostView;

    .line 607
    .local v0, "lastView":Lcom/android/keyguard/KeyguardViewBase;
    move v1, p1

    .line 608
    .local v1, "remove":Z
    const/4 v2, 0x0

    iput-object v2, p0, Lcom/android/keyguard/KeyguardViewManager;->mKeyguardView:Lcom/android/keyguard/KeyguardHostView;

    .line 610
    new-instance v2, Lcom/android/keyguard/KeyguardViewManager$3;

    invoke-direct {v2, p0, v0, v1}, Lcom/android/keyguard/KeyguardViewManager$3;-><init>(Lcom/android/keyguard/KeyguardViewManager;Lcom/android/keyguard/KeyguardViewBase;Z)V

    iput-object v2, p0, Lcom/android/keyguard/KeyguardViewManager;->mHideRunnable:Ljava/lang/Runnable;

    .line 623
    iget-object v2, p0, Lcom/android/keyguard/KeyguardViewManager;->mKeyguardHost:Lcom/android/keyguard/KeyguardViewManager$ViewManagerHost;

    iget-object v3, p0, Lcom/android/keyguard/KeyguardViewManager;->mHideRunnable:Ljava/lang/Runnable;

    const-wide/16 v4, 0x1f4

    invoke-virtual {v2, v3, v4, v5}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 626
    .end local v0    # "lastView":Lcom/android/keyguard/KeyguardViewBase;
    .end local v1    # "remove":Z
    :cond_0
    monitor-exit p0

    return-void

    .line 595
    :catchall_0
    move-exception v2

    monitor-exit p0

    throw v2
.end method

.method public declared-synchronized isShowing()Z
    .locals 1

    .prologue
    .line 641
    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/android/keyguard/KeyguardViewManager;->mKeyguardHost:Lcom/android/keyguard/KeyguardViewManager$ViewManagerHost;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/keyguard/KeyguardViewManager;->mKeyguardHost:Lcom/android/keyguard/KeyguardViewManager$ViewManagerHost;

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    monitor-exit p0

    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public launchCamera()V
    .locals 1

    .prologue
    .line 657
    iget-object v0, p0, Lcom/android/keyguard/KeyguardViewManager;->mKeyguardView:Lcom/android/keyguard/KeyguardHostView;

    if-eqz v0, :cond_0

    .line 658
    iget-object v0, p0, Lcom/android/keyguard/KeyguardViewManager;->mKeyguardView:Lcom/android/keyguard/KeyguardHostView;

    invoke-virtual {v0}, Lcom/android/keyguard/KeyguardHostView;->launchCamera()V

    .line 660
    :cond_0
    return-void
.end method

.method public declared-synchronized onScreenTurnedOff()V
    .locals 1

    .prologue
    .line 530
    monitor-enter p0

    const/4 v0, 0x0

    :try_start_0
    iput-boolean v0, p0, Lcom/android/keyguard/KeyguardViewManager;->mScreenOn:Z

    .line 531
    iget-object v0, p0, Lcom/android/keyguard/KeyguardViewManager;->mKeyguardView:Lcom/android/keyguard/KeyguardHostView;

    if-eqz v0, :cond_0

    .line 532
    iget-object v0, p0, Lcom/android/keyguard/KeyguardViewManager;->mKeyguardView:Lcom/android/keyguard/KeyguardHostView;

    invoke-virtual {v0}, Lcom/android/keyguard/KeyguardHostView;->onScreenTurnedOff()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 534
    :cond_0
    monitor-exit p0

    return-void

    .line 530
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized onScreenTurnedOn(Lcom/android/internal/policy/IKeyguardShowCallback;)V
    .locals 4
    .param p1, "callback"    # Lcom/android/internal/policy/IKeyguardShowCallback;

    .prologue
    .line 538
    monitor-enter p0

    const/4 v2, 0x1

    :try_start_0
    iput-boolean v2, p0, Lcom/android/keyguard/KeyguardViewManager;->mScreenOn:Z

    .line 542
    invoke-virtual {p0}, Lcom/android/keyguard/KeyguardViewManager;->isShowing()Z

    move-result v2

    if-eqz v2, :cond_1

    iget-object v2, p0, Lcom/android/keyguard/KeyguardViewManager;->mKeyguardHost:Lcom/android/keyguard/KeyguardViewManager$ViewManagerHost;

    invoke-virtual {v2}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object v1

    .line 547
    .local v1, "token":Landroid/os/IBinder;
    :goto_0
    iget-object v2, p0, Lcom/android/keyguard/KeyguardViewManager;->mKeyguardView:Lcom/android/keyguard/KeyguardHostView;

    if-eqz v2, :cond_3

    .line 548
    iget-object v2, p0, Lcom/android/keyguard/KeyguardViewManager;->mKeyguardView:Lcom/android/keyguard/KeyguardHostView;

    invoke-virtual {v2}, Lcom/android/keyguard/KeyguardHostView;->onScreenTurnedOn()V

    .line 552
    if-eqz p1, :cond_0

    .line 553
    iget-object v2, p0, Lcom/android/keyguard/KeyguardViewManager;->mKeyguardHost:Lcom/android/keyguard/KeyguardViewManager$ViewManagerHost;

    invoke-virtual {v2}, Landroid/view/View;->getVisibility()I

    move-result v2

    if-nez v2, :cond_2

    .line 556
    iget-object v2, p0, Lcom/android/keyguard/KeyguardViewManager;->mKeyguardHost:Lcom/android/keyguard/KeyguardViewManager$ViewManagerHost;

    new-instance v3, Lcom/android/keyguard/KeyguardViewManager$2;

    invoke-direct {v3, p0, p1, v1}, Lcom/android/keyguard/KeyguardViewManager$2;-><init>(Lcom/android/keyguard/KeyguardViewManager;Lcom/android/internal/policy/IKeyguardShowCallback;Landroid/os/IBinder;)V

    invoke-virtual {v2, v3}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 581
    :cond_0
    :goto_1
    monitor-exit p0

    return-void

    .line 542
    .end local v1    # "token":Landroid/os/IBinder;
    :cond_1
    const/4 v1, 0x0

    goto :goto_0

    .line 568
    .restart local v1    # "token":Landroid/os/IBinder;
    :cond_2
    :try_start_1
    invoke-interface {p1, v1}, Lcom/android/internal/policy/IKeyguardShowCallback;->onShown(Landroid/os/IBinder;)V
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    .line 569
    :catch_0
    move-exception v0

    .line 570
    .local v0, "e":Landroid/os/RemoteException;
    :try_start_2
    sget-object v2, Lcom/android/keyguard/KeyguardViewManager;->TAG:Ljava/lang/String;

    const-string v3, "Exception calling onShown():"

    invoke-static {v2, v3, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_1

    .line 538
    .end local v0    # "e":Landroid/os/RemoteException;
    .end local v1    # "token":Landroid/os/IBinder;
    :catchall_0
    move-exception v2

    monitor-exit p0

    throw v2

    .line 574
    .restart local v1    # "token":Landroid/os/IBinder;
    :cond_3
    if-eqz p1, :cond_0

    .line 576
    :try_start_3
    invoke-interface {p1, v1}, Lcom/android/internal/policy/IKeyguardShowCallback;->onShown(Landroid/os/IBinder;)V
    :try_end_3
    .catch Landroid/os/RemoteException; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_1

    .line 577
    :catch_1
    move-exception v0

    .line 578
    .restart local v0    # "e":Landroid/os/RemoteException;
    :try_start_4
    sget-object v2, Lcom/android/keyguard/KeyguardViewManager;->TAG:Ljava/lang/String;

    const-string v3, "Exception calling onShown():"

    invoke-static {v2, v3, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    goto :goto_1
.end method

.method public declared-synchronized reset(Landroid/os/Bundle;)V
    .locals 3
    .param p1, "options"    # Landroid/os/Bundle;

    .prologue
    const/4 v2, 0x1

    .line 521
    monitor-enter p0

    if-eqz p1, :cond_0

    :try_start_0
    const-string v0, "showing"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-ne v0, v2, :cond_0

    .line 522
    invoke-direct {p0}, Lcom/android/keyguard/KeyguardViewManager;->shouldEnableScreenRotation()Z

    move-result v0

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1, p1}, Lcom/android/keyguard/KeyguardViewManager;->maybeCreateKeyguardLocked(ZZLandroid/os/Bundle;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 526
    :goto_0
    monitor-exit p0

    return-void

    .line 524
    :cond_0
    :try_start_1
    invoke-direct {p0}, Lcom/android/keyguard/KeyguardViewManager;->shouldEnableScreenRotation()Z

    move-result v0

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1, p1}, Lcom/android/keyguard/KeyguardViewManager;->maybeCreateKeyguardLocked(ZZLandroid/os/Bundle;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 521
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public resetScroll()V
    .locals 1

    .prologue
    .line 149
    iget-object v0, p0, Lcom/android/keyguard/KeyguardViewManager;->mKeyguardView:Lcom/android/keyguard/KeyguardHostView;

    if-eqz v0, :cond_0

    .line 150
    iget-object v0, p0, Lcom/android/keyguard/KeyguardViewManager;->mKeyguardView:Lcom/android/keyguard/KeyguardHostView;

    invoke-virtual {v0}, Lcom/android/keyguard/KeyguardHostView;->resetScroll()V

    .line 152
    :cond_0
    return-void
.end method

.method public routeKeyEventToStatusBar(ILandroid/view/KeyEvent;)Z
    .locals 3
    .param p1, "routeMode"    # I
    .param p2, "event"    # Landroid/view/KeyEvent;

    .prologue
    .line 358
    const/4 v0, 0x0

    .line 360
    .local v0, "handled":Z
    iput p1, p0, Lcom/android/keyguard/KeyguardViewManager;->mRouteEventsToStatusBar:I

    .line 365
    iget v1, p0, Lcom/android/keyguard/KeyguardViewManager;->mRouteEventsToStatusBar:I

    if-eqz v1, :cond_1

    .line 368
    iget-object v1, p0, Lcom/android/keyguard/KeyguardViewManager;->mStatusBarManager:Landroid/app/StatusBarManager;

    if-nez v1, :cond_0

    .line 369
    iget-object v1, p0, Lcom/android/keyguard/KeyguardViewManager;->mContext:Landroid/content/Context;

    const-string v2, "statusbar"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/StatusBarManager;

    iput-object v1, p0, Lcom/android/keyguard/KeyguardViewManager;->mStatusBarManager:Landroid/app/StatusBarManager;

    .line 373
    :cond_0
    iget-object v1, p0, Lcom/android/keyguard/KeyguardViewManager;->mStatusBarManager:Landroid/app/StatusBarManager;

    invoke-virtual {v1, p2}, Landroid/app/StatusBarManager;->routeKeyEventToStatusBar(Landroid/view/KeyEvent;)Z

    move-result v0

    .line 376
    iget v1, p0, Lcom/android/keyguard/KeyguardViewManager;->mRouteEventsToStatusBar:I

    const/4 v2, 0x2

    if-ne v1, v2, :cond_1

    .line 377
    const/4 v1, 0x0

    iput v1, p0, Lcom/android/keyguard/KeyguardViewManager;->mRouteEventsToStatusBar:I

    .line 383
    :cond_1
    return v0
.end method

.method public routeTouchEventToStatusBar(ILandroid/view/MotionEvent;)Z
    .locals 3
    .param p1, "routeMode"    # I
    .param p2, "event"    # Landroid/view/MotionEvent;

    .prologue
    .line 395
    const/4 v0, 0x0

    .line 397
    .local v0, "handled":Z
    iput p1, p0, Lcom/android/keyguard/KeyguardViewManager;->mRouteEventsToStatusBar:I

    .line 400
    iget v1, p0, Lcom/android/keyguard/KeyguardViewManager;->mRouteEventsToStatusBar:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_1

    .line 403
    iget-object v1, p0, Lcom/android/keyguard/KeyguardViewManager;->mStatusBarManager:Landroid/app/StatusBarManager;

    if-nez v1, :cond_0

    .line 404
    iget-object v1, p0, Lcom/android/keyguard/KeyguardViewManager;->mContext:Landroid/content/Context;

    const-string v2, "statusbar"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/StatusBarManager;

    iput-object v1, p0, Lcom/android/keyguard/KeyguardViewManager;->mStatusBarManager:Landroid/app/StatusBarManager;

    .line 408
    :cond_0
    iget-object v1, p0, Lcom/android/keyguard/KeyguardViewManager;->mStatusBarManager:Landroid/app/StatusBarManager;

    invoke-virtual {v1, p2}, Landroid/app/StatusBarManager;->routeTouchEventToStatusBar(Landroid/view/MotionEvent;)Z

    move-result v0

    .line 410
    if-nez v0, :cond_1

    .line 414
    const/4 v1, 0x2

    iput v1, p0, Lcom/android/keyguard/KeyguardViewManager;->mRouteEventsToStatusBar:I

    .line 420
    :cond_1
    return v0
.end method

.method public securityModeSim()Z
    .locals 3

    .prologue
    .line 668
    iget-object v1, p0, Lcom/android/keyguard/KeyguardViewManager;->mKeyguardView:Lcom/android/keyguard/KeyguardHostView;

    if-eqz v1, :cond_0

    .line 669
    iget-object v1, p0, Lcom/android/keyguard/KeyguardViewManager;->mKeyguardView:Lcom/android/keyguard/KeyguardHostView;

    invoke-virtual {v1}, Lcom/android/keyguard/KeyguardHostView;->securityModeSim()Z

    move-result v1

    .line 673
    :goto_0
    return v1

    .line 672
    :cond_0
    new-instance v0, Lcom/android/keyguard/KeyguardSecurityModel;

    iget-object v1, p0, Lcom/android/keyguard/KeyguardViewManager;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/android/keyguard/KeyguardSecurityModel;-><init>(Landroid/content/Context;)V

    .line 673
    .local v0, "securityModel":Lcom/android/keyguard/KeyguardSecurityModel;
    invoke-virtual {v0}, Lcom/android/keyguard/KeyguardSecurityModel;->getSecurityMode()Lcom/android/keyguard/KeyguardSecurityModel$SecurityMode;

    move-result-object v1

    sget-object v2, Lcom/android/keyguard/KeyguardSecurityModel$SecurityMode;->SimPin:Lcom/android/keyguard/KeyguardSecurityModel$SecurityMode;

    if-eq v1, v2, :cond_1

    invoke-virtual {v0}, Lcom/android/keyguard/KeyguardSecurityModel;->getSecurityMode()Lcom/android/keyguard/KeyguardSecurityModel$SecurityMode;

    move-result-object v1

    sget-object v2, Lcom/android/keyguard/KeyguardSecurityModel$SecurityMode;->SimPuk:Lcom/android/keyguard/KeyguardSecurityModel$SecurityMode;

    if-eq v1, v2, :cond_1

    invoke-virtual {v0}, Lcom/android/keyguard/KeyguardSecurityModel;->getSecurityMode()Lcom/android/keyguard/KeyguardSecurityModel$SecurityMode;

    move-result-object v1

    sget-object v2, Lcom/android/keyguard/KeyguardSecurityModel$SecurityMode;->PersoLocked:Lcom/android/keyguard/KeyguardSecurityModel$SecurityMode;

    if-ne v1, v2, :cond_2

    :cond_1
    const/4 v1, 0x1

    goto :goto_0

    :cond_2
    const/4 v1, 0x0

    goto :goto_0
.end method

.method public setNeedsInput(Z)V
    .locals 4
    .param p1, "needsInput"    # Z

    .prologue
    .line 494
    iput-boolean p1, p0, Lcom/android/keyguard/KeyguardViewManager;->mNeedsInput:Z

    .line 495
    iget-object v1, p0, Lcom/android/keyguard/KeyguardViewManager;->mWindowLayoutParams:Landroid/view/WindowManager$LayoutParams;

    if-eqz v1, :cond_0

    .line 496
    if-eqz p1, :cond_1

    .line 497
    iget-object v1, p0, Lcom/android/keyguard/KeyguardViewManager;->mWindowLayoutParams:Landroid/view/WindowManager$LayoutParams;

    iget v2, v1, Landroid/view/WindowManager$LayoutParams;->flags:I

    const v3, -0x20001

    and-int/2addr v2, v3

    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->flags:I

    .line 505
    :goto_0
    :try_start_0
    iget-object v1, p0, Lcom/android/keyguard/KeyguardViewManager;->mViewManager:Landroid/view/ViewManager;

    iget-object v2, p0, Lcom/android/keyguard/KeyguardViewManager;->mKeyguardHost:Lcom/android/keyguard/KeyguardViewManager$ViewManagerHost;

    iget-object v3, p0, Lcom/android/keyguard/KeyguardViewManager;->mWindowLayoutParams:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {v1, v2, v3}, Landroid/view/ViewManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    .line 511
    :cond_0
    :goto_1
    return-void

    .line 500
    :cond_1
    iget-object v1, p0, Lcom/android/keyguard/KeyguardViewManager;->mWindowLayoutParams:Landroid/view/WindowManager$LayoutParams;

    iget v2, v1, Landroid/view/WindowManager$LayoutParams;->flags:I

    const/high16 v3, 0x20000

    or-int/2addr v2, v3

    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->flags:I

    goto :goto_0

    .line 506
    :catch_0
    move-exception v0

    .line 508
    .local v0, "e":Ljava/lang/IllegalArgumentException;
    sget-object v1, Lcom/android/keyguard/KeyguardViewManager;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Can\'t update input method on "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/android/keyguard/KeyguardViewManager;->mKeyguardHost:Lcom/android/keyguard/KeyguardViewManager$ViewManagerHost;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " window not attached"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1
.end method

.method public declared-synchronized show(Landroid/os/Bundle;)V
    .locals 4
    .param p1, "options"    # Landroid/os/Bundle;

    .prologue
    .line 130
    monitor-enter p0

    :try_start_0
    invoke-direct {p0}, Lcom/android/keyguard/KeyguardViewManager;->shouldEnableScreenRotation()Z

    move-result v0

    .line 134
    .local v0, "enableScreenRotation":Z
    iget-object v1, p0, Lcom/android/keyguard/KeyguardViewManager;->mKeyguardHost:Lcom/android/keyguard/KeyguardViewManager$ViewManagerHost;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/android/keyguard/KeyguardViewManager;->mHideRunnable:Ljava/lang/Runnable;

    if-eqz v1, :cond_0

    .line 135
    iget-object v1, p0, Lcom/android/keyguard/KeyguardViewManager;->mKeyguardHost:Lcom/android/keyguard/KeyguardViewManager$ViewManagerHost;

    iget-object v2, p0, Lcom/android/keyguard/KeyguardViewManager;->mHideRunnable:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 136
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/android/keyguard/KeyguardViewManager;->mHideRunnable:Ljava/lang/Runnable;

    .line 139
    :cond_0
    const/4 v1, 0x0

    invoke-direct {p0, v0, v1, p1}, Lcom/android/keyguard/KeyguardViewManager;->maybeCreateKeyguardLocked(ZZLandroid/os/Bundle;)V

    .line 140
    invoke-direct {p0, v0}, Lcom/android/keyguard/KeyguardViewManager;->maybeEnableScreenRotation(Z)V

    .line 142
    iget-object v1, p0, Lcom/android/keyguard/KeyguardViewManager;->mViewManager:Landroid/view/ViewManager;

    iget-object v2, p0, Lcom/android/keyguard/KeyguardViewManager;->mKeyguardHost:Lcom/android/keyguard/KeyguardViewManager$ViewManagerHost;

    iget-object v3, p0, Lcom/android/keyguard/KeyguardViewManager;->mWindowLayoutParams:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {v1, v2, v3}, Landroid/view/ViewManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 143
    iget-object v1, p0, Lcom/android/keyguard/KeyguardViewManager;->mKeyguardHost:Lcom/android/keyguard/KeyguardViewManager$ViewManagerHost;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 144
    iget-object v1, p0, Lcom/android/keyguard/KeyguardViewManager;->mKeyguardView:Lcom/android/keyguard/KeyguardHostView;

    invoke-virtual {v1}, Lcom/android/keyguard/KeyguardHostView;->show()V

    .line 145
    iget-object v1, p0, Lcom/android/keyguard/KeyguardViewManager;->mKeyguardView:Lcom/android/keyguard/KeyguardHostView;

    invoke-virtual {v1}, Landroid/view/View;->requestFocus()Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 146
    monitor-exit p0

    return-void

    .line 130
    .end local v0    # "enableScreenRotation":Z
    :catchall_0
    move-exception v1

    monitor-exit p0

    throw v1
.end method

.method public showAssistant()V
    .locals 1

    .prologue
    .line 645
    iget-object v0, p0, Lcom/android/keyguard/KeyguardViewManager;->mKeyguardView:Lcom/android/keyguard/KeyguardHostView;

    if-eqz v0, :cond_0

    .line 646
    iget-object v0, p0, Lcom/android/keyguard/KeyguardViewManager;->mKeyguardView:Lcom/android/keyguard/KeyguardHostView;

    invoke-virtual {v0}, Lcom/android/keyguard/KeyguardHostView;->showAssistant()V

    .line 648
    :cond_0
    return-void
.end method

.method updateShowWallpaper(Z)V
    .locals 3
    .param p1, "show"    # Z

    .prologue
    .line 490
    iget-object v0, p0, Lcom/android/keyguard/KeyguardViewManager;->mViewManager:Landroid/view/ViewManager;

    iget-object v1, p0, Lcom/android/keyguard/KeyguardViewManager;->mKeyguardHost:Lcom/android/keyguard/KeyguardViewManager$ViewManagerHost;

    iget-object v2, p0, Lcom/android/keyguard/KeyguardViewManager;->mWindowLayoutParams:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {v0, v1, v2}, Landroid/view/ViewManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 491
    return-void
.end method

.method public updateUserActivityTimeout()V
    .locals 3

    .prologue
    .line 459
    invoke-direct {p0}, Lcom/android/keyguard/KeyguardViewManager;->updateUserActivityTimeoutInWindowLayoutParams()V

    .line 460
    iget-object v0, p0, Lcom/android/keyguard/KeyguardViewManager;->mViewManager:Landroid/view/ViewManager;

    iget-object v1, p0, Lcom/android/keyguard/KeyguardViewManager;->mKeyguardHost:Lcom/android/keyguard/KeyguardViewManager$ViewManagerHost;

    iget-object v2, p0, Lcom/android/keyguard/KeyguardViewManager;->mWindowLayoutParams:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {v0, v1, v2}, Landroid/view/ViewManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 461
    return-void
.end method

.method public declared-synchronized verifyUnlock()V
    .locals 1

    .prologue
    .line 585
    monitor-enter p0

    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p0, v0}, Lcom/android/keyguard/KeyguardViewManager;->show(Landroid/os/Bundle;)V

    .line 586
    iget-object v0, p0, Lcom/android/keyguard/KeyguardViewManager;->mKeyguardView:Lcom/android/keyguard/KeyguardHostView;

    invoke-virtual {v0}, Lcom/android/keyguard/KeyguardHostView;->verifyUnlock()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 587
    monitor-exit p0

    return-void

    .line 585
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method
