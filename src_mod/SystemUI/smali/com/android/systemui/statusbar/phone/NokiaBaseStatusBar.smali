.class public Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;
.super Lcom/android/systemui/statusbar/BaseStatusBar;
.source "NokiaBaseStatusBar.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar$MyTicker;,
        Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar$H;
    }
.end annotation


# instance fields
.field final FLIP_DURATION:I

.field final FLIP_DURATION_IN:I

.field final FLIP_DURATION_OUT:I

.field mAbsPos:[I

.field final mAccelerateInterpolator:Landroid/animation/TimeInterpolator;

.field mBatteryController:Lcom/android/systemui/statusbar/policy/BatteryController;

.field mBluetoothController:Lcom/android/systemui/statusbar/policy/BluetoothController;

.field private mBroadcastReceiver:Landroid/content/BroadcastReceiver;

.field private mCarrierLabel:Landroid/widget/TextView;

.field private mCarrierLabelHeight:I

.field private mCarrierLabelVisible:Z

.field mClearButtonAnim:Landroid/animation/Animator;

.field private mCling:Landroid/view/ViewGroup;

.field private mClingShown:Z

.field private mCollapseAccelPx:F

.field private mCollapseMinDisplayFraction:F

.field mCurrentDisplaySize:Landroid/graphics/Point;

.field final mDecelerateInterpolator:Landroid/animation/TimeInterpolator;

.field mDisabled:I

.field mDisplayMetrics:Landroid/util/DisplayMetrics;

.field mDreamManager:Landroid/service/dreams/IDreamManager;

.field mEdgeBorder:I

.field private mEmergencyCallLabel:Landroid/widget/TextView;

.field private mExpandAccelPx:F

.field private mExpandMinDisplayFraction:F

.field mExpandedVisible:Z

.field private mFlingCollapseMinVelocityPx:F

.field private mFlingExpandMinVelocityPx:F

.field private mFlingGestureMaxOutputVelocityPx:F

.field private mFlingGestureMaxXVelocityPx:F

.field mFlipSettingsViewAnim:Landroid/animation/Animator;

.field mFocusChangeListener:Landroid/view/View$OnFocusChangeListener;

.field private final mGestureRec:Lcom/android/systemui/statusbar/GestureRecorder;

.field mHasFlipSettings:Z

.field mHasSettingsPanel:Z

.field mHomeSearchActionListener:Landroid/view/View$OnTouchListener;

.field mIconHPadding:I

.field mIconPolicy:Lcom/android/systemui/statusbar/phone/PhoneStatusBarPolicy;

.field mIconSize:I

.field mInputMethodWindowOpen:Z

.field mLegacyMenuIndicator:Landroid/widget/ImageView;

.field mLegacyMenuIndicatorBitmap:Landroid/graphics/drawable/BitmapDrawable;

.field mLegacyMenuIndicatorNeeded:Z

.field mLegacyMenuIndicatorView:Landroid/widget/RelativeLayout;

.field mLegacyMenuOpen:Z

.field private mLightsOnAnimation:Landroid/animation/Animator;

.field private mLightsOutAnimation:Landroid/animation/Animator;

.field mLocationController:Lcom/android/systemui/statusbar/policy/LocationController;

.field mMSimNetworkController:Lcom/android/systemui/statusbar/policy/MSimNetworkController;

.field private final mMakeIconsInvisible:Landroid/animation/Animator$AnimatorListener;

.field mMoreIcon:Landroid/view/View;

.field mNaturalBarHeight:I

.field private mNavigationBarView:Lcom/android/systemui/statusbar/phone/NavigationBarView;

.field private mNavigationIconHints:I

.field mNetworkController:Lcom/android/systemui/statusbar/policy/NetworkController;

.field mNotificationButtonAnim:Landroid/animation/Animator;

.field private mNotificationHeaderHeight:I

.field mNotificationIcons:Lcom/android/systemui/statusbar/phone/IconMerger;

.field mNotificationPanelGravity:I

.field mNotificationPanelIsFullScreenWidth:Z

.field mNotificationPanelMarginBottomPx:I

.field mNotificationPanelMarginPx:I

.field mNotificationPanelMinHeightFrac:F

.field mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

.field mPixelFormat:I

.field mPositionTmp:[I

.field mPostCollapseCleanup:Ljava/lang/Runnable;

.field mQueueLock:Ljava/lang/Object;

.field private mRecentsClickListener:Landroid/view/View$OnClickListener;

.field protected mRemoteDispatchEventMode:I

.field mScrollViewAnim:Landroid/animation/Animator;

.field private mSelfCollapseVelocityPx:F

.field private mSelfExpandVelocityPx:F

.field mSettingsButtonAnim:Landroid/animation/Animator;

.field mSettingsPanelGravity:I

.field private mShowCarrierInPanel:Z

.field private mShowSearchHoldoff:I

.field private mShowSearchPanel:Ljava/lang/Runnable;

.field mStartTracing:Ljava/lang/Runnable;

.field mStatusBarContents:Landroid/widget/LinearLayout;

.field mStatusBarView:Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBarView;

.field mStatusBarWindow:Lcom/android/systemui/statusbar/phone/NokiaStatusBarWindowView;

.field mStatusIcons:Landroid/widget/LinearLayout;

.field mStopTracing:Ljava/lang/Runnable;

.field private mSubsLabel:Landroid/widget/TextView;

.field private mSuppressStatusBarDrags:Z

.field mSystemIconArea:Landroid/widget/LinearLayout;

.field mSystemUiVisibility:I

.field protected mTicker:Lcom/android/systemui/statusbar/phone/Ticker;

.field private mTickerView:Landroid/view/View;

.field private mTicking:Z

.field mTickingDoneListener:Landroid/view/animation/Animation$AnimationListener;

.field mTracking:Z

.field mTrackingPosition:I

.field private mUserSetup:Z

.field private mUserSetupObserver:Landroid/database/ContentObserver;


# direct methods
.method public constructor <init>()V
    .locals 4

    .prologue
    const/4 v2, 0x2

    const/4 v0, -0x1

    const/4 v1, 0x0

    const/4 v3, 0x0

    .line 130
    invoke-direct {p0}, Lcom/android/systemui/statusbar/BaseStatusBar;-><init>()V

    .line 165
    iput v3, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mRemoteDispatchEventMode:I

    .line 191
    iput v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mNaturalBarHeight:I

    .line 192
    iput v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mIconSize:I

    .line 193
    iput v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mIconHPadding:I

    .line 194
    new-instance v0, Landroid/graphics/Point;

    invoke-direct {v0}, Landroid/graphics/Point;-><init>()V

    iput-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mCurrentDisplaySize:Landroid/graphics/Point;

    .line 206
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mQueueLock:Ljava/lang/Object;

    .line 234
    iput-boolean v3, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mCarrierLabelVisible:Z

    .line 239
    iput-boolean v3, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mShowCarrierInPanel:Z

    .line 242
    new-array v0, v2, [I

    iput-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPositionTmp:[I

    .line 269
    new-array v0, v2, [I

    iput-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mAbsPos:[I

    .line 270
    iput-object v1, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPostCollapseCleanup:Ljava/lang/Runnable;

    .line 276
    iput v3, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mDisabled:I

    .line 279
    iput v3, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mSystemUiVisibility:I

    .line 281
    new-instance v0, Landroid/util/DisplayMetrics;

    invoke-direct {v0}, Landroid/util/DisplayMetrics;-><init>()V

    iput-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mDisplayMetrics:Landroid/util/DisplayMetrics;

    move-object v0, v1

    .line 284
    check-cast v0, Lcom/android/systemui/statusbar/GestureRecorder;

    iput-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mGestureRec:Lcom/android/systemui/statusbar/GestureRecorder;

    .line 288
    iput v3, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mNavigationIconHints:I

    .line 289
    new-instance v0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar$1;

    invoke-direct {v0, p0}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar$1;-><init>(Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;)V

    iput-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mMakeIconsInvisible:Landroid/animation/Animator$AnimatorListener;

    .line 301
    iput-boolean v3, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mUserSetup:Z

    .line 302
    new-instance v0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar$2;

    new-instance v2, Landroid/os/Handler;

    invoke-direct {v2}, Landroid/os/Handler;-><init>()V

    invoke-direct {v0, p0, v2}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar$2;-><init>(Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;Landroid/os/Handler;)V

    iput-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mUserSetupObserver:Landroid/database/ContentObserver;

    .line 329
    iput-object v1, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mLegacyMenuIndicatorView:Landroid/widget/RelativeLayout;

    .line 330
    iput-object v1, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mLegacyMenuIndicator:Landroid/widget/ImageView;

    .line 331
    iput-boolean v3, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mLegacyMenuIndicatorNeeded:Z

    .line 332
    iput-boolean v3, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mInputMethodWindowOpen:Z

    .line 333
    iput-boolean v3, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mLegacyMenuOpen:Z

    .line 334
    iput-object v1, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mLegacyMenuIndicatorBitmap:Landroid/graphics/drawable/BitmapDrawable;

    .line 640
    new-instance v0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar$9;

    invoke-direct {v0, p0}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar$9;-><init>(Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;)V

    iput-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mRecentsClickListener:Landroid/view/View$OnClickListener;

    .line 647
    iput v3, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mShowSearchHoldoff:I

    .line 648
    new-instance v0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar$10;

    invoke-direct {v0, p0}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar$10;-><init>(Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;)V

    iput-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mShowSearchPanel:Ljava/lang/Runnable;

    .line 655
    new-instance v0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar$11;

    invoke-direct {v0, p0}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar$11;-><init>(Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;)V

    iput-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mHomeSearchActionListener:Landroid/view/View$OnTouchListener;

    .line 1334
    new-instance v0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar$15;

    invoke-direct {v0, p0}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar$15;-><init>(Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;)V

    iput-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mFocusChangeListener:Landroid/view/View$OnFocusChangeListener;

    .line 1438
    new-instance v0, Landroid/view/animation/AccelerateInterpolator;

    invoke-direct {v0}, Landroid/view/animation/AccelerateInterpolator;-><init>()V

    iput-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mAccelerateInterpolator:Landroid/animation/TimeInterpolator;

    .line 1439
    new-instance v0, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v0}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    iput-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mDecelerateInterpolator:Landroid/animation/TimeInterpolator;

    .line 1440
    const/16 v0, 0x7d

    iput v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->FLIP_DURATION_OUT:I

    .line 1441
    const/16 v0, 0xe1

    iput v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->FLIP_DURATION_IN:I

    .line 1442
    const/16 v0, 0x15e

    iput v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->FLIP_DURATION:I

    .line 2006
    new-instance v0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar$22;

    invoke-direct {v0, p0}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar$22;-><init>(Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;)V

    iput-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mTickingDoneListener:Landroid/view/animation/Animation$AnimationListener;

    .line 2326
    new-instance v0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar$24;

    invoke-direct {v0, p0}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar$24;-><init>(Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;)V

    iput-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mBroadcastReceiver:Landroid/content/BroadcastReceiver;

    .line 2528
    new-instance v0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar$27;

    invoke-direct {v0, p0}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar$27;-><init>(Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;)V

    iput-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mStartTracing:Ljava/lang/Runnable;

    .line 2538
    new-instance v0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar$28;

    invoke-direct {v0, p0}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar$28;-><init>(Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;)V

    iput-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mStopTracing:Ljava/lang/Runnable;

    return-void
.end method

.method static synthetic access$000(Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;)I
    .locals 1
    .param p0, "x0"    # Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;

    .prologue
    .line 130
    iget v0, p0, Lcom/android/systemui/statusbar/BaseStatusBar;->mCurrentUserId:I

    return v0
.end method

.method static synthetic access$100(Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;)Z
    .locals 1
    .param p0, "x0"    # Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;

    .prologue
    .line 130
    iget-boolean v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mUserSetup:Z

    return v0
.end method

.method static synthetic access$102(Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;Z)Z
    .locals 0
    .param p0, "x0"    # Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;
    .param p1, "x1"    # Z

    .prologue
    .line 130
    iput-boolean p1, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mUserSetup:Z

    return p1
.end method

.method static synthetic access$1100(Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;Z)V
    .locals 0
    .param p0, "x0"    # Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;
    .param p1, "x1"    # Z

    .prologue
    .line 130
    invoke-direct {p0, p1}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->setIntruderAlertVisibility(Z)V

    return-void
.end method

.method static synthetic access$1202(Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;Landroid/service/notification/StatusBarNotification;)Landroid/service/notification/StatusBarNotification;
    .locals 0
    .param p0, "x0"    # Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;
    .param p1, "x1"    # Landroid/service/notification/StatusBarNotification;

    .prologue
    .line 130
    iput-object p1, p0, Lcom/android/systemui/statusbar/BaseStatusBar;->mCurrentlyIntrudingNotification:Landroid/service/notification/StatusBarNotification;

    return-object p1
.end method

.method static synthetic access$1300(Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;)Landroid/view/ViewGroup;
    .locals 1
    .param p0, "x0"    # Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;

    .prologue
    .line 130
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mCling:Landroid/view/ViewGroup;

    return-object v0
.end method

.method static synthetic access$1302(Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;Landroid/view/ViewGroup;)Landroid/view/ViewGroup;
    .locals 0
    .param p0, "x0"    # Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;
    .param p1, "x1"    # Landroid/view/ViewGroup;

    .prologue
    .line 130
    iput-object p1, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mCling:Landroid/view/ViewGroup;

    return-object p1
.end method

.method static synthetic access$1402(Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;Z)Z
    .locals 0
    .param p0, "x0"    # Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;
    .param p1, "x1"    # Z

    .prologue
    .line 130
    iput-boolean p1, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mClingShown:Z

    return p1
.end method

.method static synthetic access$1502(Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;Z)Z
    .locals 0
    .param p0, "x0"    # Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;
    .param p1, "x1"    # Z

    .prologue
    .line 130
    iput-boolean p1, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mSuppressStatusBarDrags:Z

    return p1
.end method

.method static synthetic access$1602(Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;Z)Z
    .locals 0
    .param p0, "x0"    # Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;
    .param p1, "x1"    # Z

    .prologue
    .line 130
    iput-boolean p1, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mTicking:Z

    return p1
.end method

.method static synthetic access$1700(Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;)Landroid/view/View;
    .locals 1
    .param p0, "x0"    # Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;

    .prologue
    .line 130
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mTickerView:Landroid/view/View;

    return-object v0
.end method

.method static synthetic access$1800(Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;ILandroid/view/animation/Animation$AnimationListener;)Landroid/view/animation/Animation;
    .locals 1
    .param p0, "x0"    # Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;
    .param p1, "x1"    # I
    .param p2, "x2"    # Landroid/view/animation/Animation$AnimationListener;

    .prologue
    .line 130
    invoke-direct {p0, p1, p2}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->loadAnim(ILandroid/view/animation/Animation$AnimationListener;)Landroid/view/animation/Animation;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$1900(Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;Z)V
    .locals 0
    .param p0, "x0"    # Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;
    .param p1, "x1"    # Z

    .prologue
    .line 130
    invoke-direct {p0, p1}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->notifyNavigationBarScreenOn(Z)V

    return-void
.end method

.method static synthetic access$200(Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;)V
    .locals 0
    .param p0, "x0"    # Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;

    .prologue
    .line 130
    invoke-direct {p0}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->awakenDreams()V

    return-void
.end method

.method static synthetic access$2000(Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;)Landroid/view/Display;
    .locals 1
    .param p0, "x0"    # Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;

    .prologue
    .line 130
    iget-object v0, p0, Lcom/android/systemui/statusbar/BaseStatusBar;->mDisplay:Landroid/view/Display;

    return-object v0
.end method

.method static synthetic access$2100(Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;)V
    .locals 0
    .param p0, "x0"    # Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;

    .prologue
    .line 130
    invoke-direct {p0}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->repositionNavigationBar()V

    return-void
.end method

.method static synthetic access$2200(Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;)V
    .locals 0
    .param p0, "x0"    # Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;

    .prologue
    .line 130
    invoke-direct {p0}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->updateShowSearchHoldoff()V

    return-void
.end method

.method static synthetic access$2300(Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;)Lcom/android/systemui/statusbar/policy/NotificationRowLayout;
    .locals 1
    .param p0, "x0"    # Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;

    .prologue
    .line 130
    iget-object v0, p0, Lcom/android/systemui/statusbar/BaseStatusBar;->mPile:Lcom/android/systemui/statusbar/policy/NotificationRowLayout;

    return-object v0
.end method

.method static synthetic access$2400(Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;)Lcom/android/systemui/statusbar/BaseStatusBar$H;
    .locals 1
    .param p0, "x0"    # Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;

    .prologue
    .line 130
    iget-object v0, p0, Lcom/android/systemui/statusbar/BaseStatusBar;->mHandler:Lcom/android/systemui/statusbar/BaseStatusBar$H;

    return-object v0
.end method

.method static synthetic access$300(Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;)Ljava/lang/Runnable;
    .locals 1
    .param p0, "x0"    # Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;

    .prologue
    .line 130
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mShowSearchPanel:Ljava/lang/Runnable;

    return-object v0
.end method

.method static synthetic access$400(Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;)Lcom/android/systemui/statusbar/BaseStatusBar$H;
    .locals 1
    .param p0, "x0"    # Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;

    .prologue
    .line 130
    iget-object v0, p0, Lcom/android/systemui/statusbar/BaseStatusBar;->mHandler:Lcom/android/systemui/statusbar/BaseStatusBar$H;

    return-object v0
.end method

.method static synthetic access$500(Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;)I
    .locals 1
    .param p0, "x0"    # Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;

    .prologue
    .line 130
    iget v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mShowSearchHoldoff:I

    return v0
.end method

.method static synthetic access$600(Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;)Lcom/android/systemui/statusbar/BaseStatusBar$H;
    .locals 1
    .param p0, "x0"    # Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;

    .prologue
    .line 130
    iget-object v0, p0, Lcom/android/systemui/statusbar/BaseStatusBar;->mHandler:Lcom/android/systemui/statusbar/BaseStatusBar$H;

    return-object v0
.end method

.method static synthetic access$700(Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;)Lcom/android/systemui/statusbar/BaseStatusBar$H;
    .locals 1
    .param p0, "x0"    # Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;

    .prologue
    .line 130
    iget-object v0, p0, Lcom/android/systemui/statusbar/BaseStatusBar;->mHandler:Lcom/android/systemui/statusbar/BaseStatusBar$H;

    return-object v0
.end method

.method static synthetic access$800(Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;)Z
    .locals 1
    .param p0, "x0"    # Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;

    .prologue
    .line 130
    iget-boolean v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mCarrierLabelVisible:Z

    return v0
.end method

.method static synthetic access$900(Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;)Landroid/widget/TextView;
    .locals 1
    .param p0, "x0"    # Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;

    .prologue
    .line 130
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mCarrierLabel:Landroid/widget/TextView;

    return-object v0
.end method

.method private addLegacyMenuIndicatorWindow()V
    .locals 6

    .prologue
    .line 2143
    new-instance v0, Landroid/widget/RelativeLayout;

    iget-object v1, p0, Lcom/android/systemui/SystemUI;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mLegacyMenuIndicatorView:Landroid/widget/RelativeLayout;

    .line 2144
    new-instance v0, Landroid/view/WindowManager$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    const/16 v3, 0x7de

    const/16 v4, 0x338

    const/4 v5, -0x3

    invoke-direct/range {v0 .. v5}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    .line 2155
    const/16 v1, 0x51

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 2156
    const-string v1, "StatusBarLegacyMenuIndicator"

    invoke-virtual {v0, v1}, Landroid/view/WindowManager$LayoutParams;->setTitle(Ljava/lang/CharSequence;)V

    .line 2158
    invoke-virtual {p0}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->makeLegacyMenuIndicatorView()V

    .line 2159
    iget-object v1, p0, Lcom/android/systemui/statusbar/BaseStatusBar;->mWindowManager:Landroid/view/WindowManager;

    iget-object v2, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mLegacyMenuIndicatorView:Landroid/widget/RelativeLayout;

    invoke-interface {v1, v2, v0}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2160
    return-void
.end method

.method private addNavigationBar()V
    .locals 3

    .prologue
    .line 700
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mNavigationBarView:Lcom/android/systemui/statusbar/phone/NavigationBarView;

    if-nez v0, :cond_0

    .line 705
    :goto_0
    return-void

    .line 702
    :cond_0
    invoke-direct {p0}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->prepareNavigationBarView()V

    .line 704
    iget-object v0, p0, Lcom/android/systemui/statusbar/BaseStatusBar;->mWindowManager:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mNavigationBarView:Lcom/android/systemui/statusbar/phone/NavigationBarView;

    invoke-direct {p0}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->getNavigationBarLayoutParams()Landroid/view/WindowManager$LayoutParams;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_0
.end method

.method private addStatusBarPanelWindow()V
    .locals 6

    .prologue
    const/4 v2, 0x0

    .line 2201
    invoke-static {}, Landroid/telephony/MSimTelephonyManager;->getDefault()Landroid/telephony/MSimTelephonyManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/telephony/MSimTelephonyManager;->isMultiSimEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2202
    iget-object v0, p0, Lcom/android/systemui/SystemUI;->mContext:Landroid/content/Context;

    const v1, 0x7f04000a

    invoke-static {v0, v1, v2}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    iput-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    .line 2207
    :goto_0
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    invoke-virtual {v0, p0}, Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;->setBar(Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;)V

    .line 2212
    new-instance v0, Landroid/view/WindowManager$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, 0x0

    const/16 v3, 0x7de

    const/16 v4, 0x8

    const/4 v5, -0x3

    invoke-direct/range {v0 .. v5}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    .line 2221
    iget v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    const/high16 v2, 0x1000000

    or-int/2addr v1, v2

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    .line 2222
    iget v1, v0, Landroid/view/WindowManager$LayoutParams;->privateFlags:I

    or-int/lit16 v1, v1, 0x80

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->privateFlags:I

    .line 2223
    invoke-virtual {p0}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->getStatusBarGravity()I

    move-result v1

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 2224
    const-string v1, "StatusBarPanel"

    invoke-virtual {v0, v1}, Landroid/view/WindowManager$LayoutParams;->setTitle(Ljava/lang/CharSequence;)V

    .line 2225
    iget-object v1, p0, Lcom/android/systemui/SystemUI;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Landroid/view/WindowManager$LayoutParams;->packageName:Ljava/lang/String;

    .line 2227
    invoke-virtual {p0}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->makePanelBarView()Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    .line 2228
    iget-object v1, p0, Lcom/android/systemui/statusbar/BaseStatusBar;->mWindowManager:Landroid/view/WindowManager;

    iget-object v2, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    invoke-interface {v1, v2, v0}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2229
    return-void

    .line 2204
    :cond_0
    iget-object v0, p0, Lcom/android/systemui/SystemUI;->mContext:Landroid/content/Context;

    const v1, 0x7f040023

    invoke-static {v0, v1, v2}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    iput-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    goto :goto_0
.end method

.method private addStatusBarWindow()V
    .locals 6

    .prologue
    const/4 v3, 0x0

    .line 2164
    invoke-virtual {p0}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->getStatusBarHeight()I

    move-result v2

    .line 2166
    invoke-static {}, Landroid/telephony/MSimTelephonyManager;->getDefault()Landroid/telephony/MSimTelephonyManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/telephony/MSimTelephonyManager;->isMultiSimEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2167
    iget-object v0, p0, Lcom/android/systemui/SystemUI;->mContext:Landroid/content/Context;

    const v1, 0x7f04000b

    invoke-static {v0, v1, v3}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/systemui/statusbar/phone/NokiaStatusBarWindowView;

    iput-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mStatusBarWindow:Lcom/android/systemui/statusbar/phone/NokiaStatusBarWindowView;

    .line 2174
    :goto_0
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mStatusBarWindow:Lcom/android/systemui/statusbar/phone/NokiaStatusBarWindowView;

    invoke-virtual {v0, p0}, Lcom/android/systemui/statusbar/phone/NokiaStatusBarWindowView;->setStatusBar(Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;)V

    .line 2179
    new-instance v0, Landroid/view/WindowManager$LayoutParams;

    const/4 v1, -0x1

    const/16 v3, 0x7d0

    const v4, 0x800048

    const/4 v5, -0x3

    invoke-direct/range {v0 .. v5}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    .line 2188
    iget v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    const/high16 v2, 0x1000000

    or-int/2addr v1, v2

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    .line 2189
    iget v1, v0, Landroid/view/WindowManager$LayoutParams;->privateFlags:I

    or-int/lit16 v1, v1, 0x80

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->privateFlags:I

    .line 2191
    invoke-virtual {p0}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->getStatusBarGravity()I

    move-result v1

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 2192
    const-string v1, "StatusBar"

    invoke-virtual {v0, v1}, Landroid/view/WindowManager$LayoutParams;->setTitle(Ljava/lang/CharSequence;)V

    .line 2193
    iget-object v1, p0, Lcom/android/systemui/SystemUI;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Landroid/view/WindowManager$LayoutParams;->packageName:Ljava/lang/String;

    .line 2195
    invoke-virtual {p0}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->makeStatusBarView()Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBarView;

    .line 2197
    iget-object v1, p0, Lcom/android/systemui/statusbar/BaseStatusBar;->mWindowManager:Landroid/view/WindowManager;

    iget-object v2, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mStatusBarWindow:Lcom/android/systemui/statusbar/phone/NokiaStatusBarWindowView;

    invoke-interface {v1, v2, v0}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2198
    return-void

    .line 2170
    :cond_0
    iget-object v0, p0, Lcom/android/systemui/SystemUI;->mContext:Landroid/content/Context;

    const v1, 0x7f040029

    invoke-static {v0, v1, v3}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/systemui/statusbar/phone/NokiaStatusBarWindowView;

    iput-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mStatusBarWindow:Lcom/android/systemui/statusbar/phone/NokiaStatusBarWindowView;

    goto :goto_0
.end method

.method private areLightsOn()Z
    .locals 1

    .prologue
    .line 1897
    iget v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mSystemUiVisibility:I

    and-int/lit8 v0, v0, 0x1

    if-nez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private awakenDreams()V
    .locals 1

    .prologue
    .line 676
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mDreamManager:Landroid/service/dreams/IDreamManager;

    if-eqz v0, :cond_0

    .line 678
    :try_start_0
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mDreamManager:Landroid/service/dreams/IDreamManager;

    invoke-interface {v0}, Landroid/service/dreams/IDreamManager;->awaken()V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 683
    :cond_0
    :goto_0
    return-void

    .line 679
    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method private getNavigationBarLayoutParams()Landroid/view/WindowManager$LayoutParams;
    .locals 6

    .prologue
    const/4 v1, -0x1

    .line 735
    new-instance v0, Landroid/view/WindowManager$LayoutParams;

    const/16 v3, 0x7e3

    const v4, 0x840068

    move v2, v1

    move v5, v1

    invoke-direct/range {v0 .. v5}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    .line 746
    .local v0, "lp":Landroid/view/WindowManager$LayoutParams;
    invoke-static {}, Landroid/app/ActivityManager;->isHighEndGfx()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 747
    iget v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    const/high16 v2, 0x1000000

    or-int/2addr v1, v2

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    .line 750
    :cond_0
    const-string v1, "NavigationBar"

    invoke-virtual {v0, v1}, Landroid/view/WindowManager$LayoutParams;->setTitle(Ljava/lang/CharSequence;)V

    .line 751
    const/4 v1, 0x0

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->windowAnimations:I

    .line 752
    return-object v0
.end method

.method private initializeControllers()V
    .locals 2

    .prologue
    .line 2600
    new-instance v0, Lcom/android/systemui/statusbar/policy/BluetoothController;

    iget-object v1, p0, Lcom/android/systemui/SystemUI;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/android/systemui/statusbar/policy/BluetoothController;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mBluetoothController:Lcom/android/systemui/statusbar/policy/BluetoothController;

    .line 2601
    new-instance v0, Lcom/android/systemui/statusbar/policy/BatteryController;

    iget-object v1, p0, Lcom/android/systemui/SystemUI;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/android/systemui/statusbar/policy/BatteryController;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mBatteryController:Lcom/android/systemui/statusbar/policy/BatteryController;

    .line 2602
    new-instance v0, Lcom/android/systemui/statusbar/policy/LocationController;

    iget-object v1, p0, Lcom/android/systemui/SystemUI;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/android/systemui/statusbar/policy/LocationController;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mLocationController:Lcom/android/systemui/statusbar/policy/LocationController;

    .line 2603
    invoke-static {}, Landroid/telephony/MSimTelephonyManager;->getDefault()Landroid/telephony/MSimTelephonyManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/telephony/MSimTelephonyManager;->isMultiSimEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2604
    new-instance v0, Lcom/android/systemui/statusbar/policy/MSimNetworkController;

    iget-object v1, p0, Lcom/android/systemui/SystemUI;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/android/systemui/statusbar/policy/MSimNetworkController;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mMSimNetworkController:Lcom/android/systemui/statusbar/policy/MSimNetworkController;

    .line 2608
    :goto_0
    return-void

    .line 2606
    :cond_0
    new-instance v0, Lcom/android/systemui/statusbar/policy/NetworkController;

    iget-object v1, p0, Lcom/android/systemui/SystemUI;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/android/systemui/statusbar/policy/NetworkController;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mNetworkController:Lcom/android/systemui/statusbar/policy/NetworkController;

    goto :goto_0
.end method

.method private loadAnim(ILandroid/view/animation/Animation$AnimationListener;)Landroid/view/animation/Animation;
    .locals 2
    .param p1, "id"    # I
    .param p2, "listener"    # Landroid/view/animation/Animation$AnimationListener;

    .prologue
    .line 2017
    iget-object v1, p0, Lcom/android/systemui/SystemUI;->mContext:Landroid/content/Context;

    invoke-static {v1, p1}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object v0

    .line 2018
    .local v0, "anim":Landroid/view/animation/Animation;
    if-eqz p2, :cond_0

    .line 2019
    invoke-virtual {v0, p2}, Landroid/view/animation/Animation;->setAnimationListener(Landroid/view/animation/Animation$AnimationListener;)V

    .line 2021
    :cond_0
    return-object v0
.end method

.method private loadNotificationShade()V
    .locals 12

    .prologue
    .line 946
    iget-object v10, p0, Lcom/android/systemui/statusbar/BaseStatusBar;->mPile:Lcom/android/systemui/statusbar/policy/NotificationRowLayout;

    if-nez v10, :cond_1

    .line 983
    :cond_0
    :goto_0
    return-void

    .line 948
    :cond_1
    iget-object v10, p0, Lcom/android/systemui/statusbar/BaseStatusBar;->mNotificationData:Lcom/android/systemui/statusbar/NotificationData;

    invoke-virtual {v10}, Lcom/android/systemui/statusbar/NotificationData;->size()I

    move-result v0

    .line 950
    .local v0, "N":I
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 952
    .local v8, "toShow":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/View;>;"
    invoke-virtual {p0}, Lcom/android/systemui/statusbar/BaseStatusBar;->isDeviceProvisioned()Z

    move-result v5

    .line 954
    .local v5, "provisioned":Z
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_1
    if-ge v3, v0, :cond_4

    .line 955
    iget-object v10, p0, Lcom/android/systemui/statusbar/BaseStatusBar;->mNotificationData:Lcom/android/systemui/statusbar/NotificationData;

    sub-int v11, v0, v3

    add-int/lit8 v11, v11, -0x1

    invoke-virtual {v10, v11}, Lcom/android/systemui/statusbar/NotificationData;->get(I)Lcom/android/systemui/statusbar/NotificationData$Entry;

    move-result-object v2

    .line 956
    .local v2, "ent":Lcom/android/systemui/statusbar/NotificationData$Entry;
    if-nez v5, :cond_3

    iget-object v10, v2, Lcom/android/systemui/statusbar/NotificationData$Entry;->notification:Landroid/service/notification/StatusBarNotification;

    invoke-virtual {p0, v10}, Lcom/android/systemui/statusbar/BaseStatusBar;->showNotificationEvenIfUnprovisioned(Landroid/service/notification/StatusBarNotification;)Z

    move-result v10

    if-nez v10, :cond_3

    .line 954
    :cond_2
    :goto_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 957
    :cond_3
    iget-object v10, v2, Lcom/android/systemui/statusbar/NotificationData$Entry;->notification:Landroid/service/notification/StatusBarNotification;

    invoke-virtual {p0, v10}, Lcom/android/systemui/statusbar/BaseStatusBar;->notificationIsForCurrentUser(Landroid/service/notification/StatusBarNotification;)Z

    move-result v10

    if-eqz v10, :cond_2

    .line 958
    iget-object v10, v2, Lcom/android/systemui/statusbar/NotificationData$Entry;->row:Landroid/view/View;

    invoke-virtual {v8, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 961
    .end local v2    # "ent":Lcom/android/systemui/statusbar/NotificationData$Entry;
    :cond_4
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 962
    .local v7, "toRemove":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/View;>;"
    const/4 v3, 0x0

    :goto_3
    iget-object v10, p0, Lcom/android/systemui/statusbar/BaseStatusBar;->mPile:Lcom/android/systemui/statusbar/policy/NotificationRowLayout;

    invoke-virtual {v10}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v10

    if-ge v3, v10, :cond_6

    .line 963
    iget-object v10, p0, Lcom/android/systemui/statusbar/BaseStatusBar;->mPile:Lcom/android/systemui/statusbar/policy/NotificationRowLayout;

    invoke-virtual {v10, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 964
    .local v1, "child":Landroid/view/View;
    invoke-virtual {v8, v1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_5

    .line 965
    invoke-virtual {v7, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 962
    :cond_5
    add-int/lit8 v3, v3, 0x1

    goto :goto_3

    .line 969
    .end local v1    # "child":Landroid/view/View;
    :cond_6
    invoke-virtual {v7}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    .local v4, "i$":Ljava/util/Iterator;
    :goto_4
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_7

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/view/View;

    .line 970
    .local v6, "remove":Landroid/view/View;
    iget-object v10, p0, Lcom/android/systemui/statusbar/BaseStatusBar;->mPile:Lcom/android/systemui/statusbar/policy/NotificationRowLayout;

    invoke-virtual {v10, v6}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    goto :goto_4

    .line 973
    .end local v6    # "remove":Landroid/view/View;
    :cond_7
    const/4 v3, 0x0

    :goto_5
    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v10

    if-ge v3, v10, :cond_9

    .line 974
    invoke-virtual {v8, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroid/view/View;

    .line 975
    .local v9, "v":Landroid/view/View;
    invoke-virtual {v9}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v10

    if-nez v10, :cond_8

    .line 976
    iget-object v10, p0, Lcom/android/systemui/statusbar/BaseStatusBar;->mPile:Lcom/android/systemui/statusbar/policy/NotificationRowLayout;

    invoke-virtual {v10, v9, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;I)V

    .line 973
    :cond_8
    add-int/lit8 v3, v3, 0x1

    goto :goto_5

    .line 980
    .end local v9    # "v":Landroid/view/View;
    :cond_9
    iget-object v10, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    iget-object v10, v10, Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;->mSettingsButton:Landroid/widget/ImageView;

    if-eqz v10, :cond_0

    .line 981
    iget-object v10, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    iget-object v10, v10, Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;->mSettingsButton:Landroid/widget/ImageView;

    invoke-virtual {p0}, Lcom/android/systemui/statusbar/BaseStatusBar;->isDeviceProvisioned()Z

    move-result v11

    invoke-virtual {v10, v11}, Landroid/view/View;->setEnabled(Z)V

    goto/16 :goto_0
.end method

.method private notifyNavigationBarScreenOn(Z)V
    .locals 1
    .param p1, "screenOn"    # Z

    .prologue
    .line 716
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mNavigationBarView:Lcom/android/systemui/statusbar/phone/NavigationBarView;

    if-nez v0, :cond_0

    .line 718
    :goto_0
    return-void

    .line 717
    :cond_0
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mNavigationBarView:Lcom/android/systemui/statusbar/phone/NavigationBarView;

    invoke-virtual {v0, p1}, Lcom/android/systemui/statusbar/phone/NavigationBarView;->notifyScreenOn(Z)V

    goto :goto_0
.end method

.method private notifyUiVisibilityChanged()V
    .locals 2

    .prologue
    .line 1911
    :try_start_0
    iget-object v0, p0, Lcom/android/systemui/statusbar/BaseStatusBar;->mWindowManagerService:Landroid/view/IWindowManager;

    iget v1, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mSystemUiVisibility:I

    invoke-interface {v0, v1}, Landroid/view/IWindowManager;->statusBarVisibilityChanged(I)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1914
    :goto_0
    return-void

    .line 1912
    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method private prepareNavigationBarView()V
    .locals 2

    .prologue
    .line 686
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mNavigationBarView:Lcom/android/systemui/statusbar/phone/NavigationBarView;

    if-nez v0, :cond_0

    .line 695
    :goto_0
    return-void

    .line 688
    :cond_0
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mNavigationBarView:Lcom/android/systemui/statusbar/phone/NavigationBarView;

    invoke-virtual {v0}, Lcom/android/systemui/statusbar/phone/NavigationBarView;->reorient()V

    .line 690
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mNavigationBarView:Lcom/android/systemui/statusbar/phone/NavigationBarView;

    invoke-virtual {v0}, Lcom/android/systemui/statusbar/phone/NavigationBarView;->getRecentsButton()Landroid/view/View;

    move-result-object v0

    iget-object v1, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mRecentsClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 691
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mNavigationBarView:Lcom/android/systemui/statusbar/phone/NavigationBarView;

    invoke-virtual {v0}, Lcom/android/systemui/statusbar/phone/NavigationBarView;->getRecentsButton()Landroid/view/View;

    move-result-object v0

    iget-object v1, p0, Lcom/android/systemui/statusbar/BaseStatusBar;->mRecentsPreloadOnTouchListener:Landroid/view/View$OnTouchListener;

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 692
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mNavigationBarView:Lcom/android/systemui/statusbar/phone/NavigationBarView;

    invoke-virtual {v0}, Lcom/android/systemui/statusbar/phone/NavigationBarView;->getHomeButton()Landroid/view/View;

    move-result-object v0

    iget-object v1, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mHomeSearchActionListener:Landroid/view/View$OnTouchListener;

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 693
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mNavigationBarView:Lcom/android/systemui/statusbar/phone/NavigationBarView;

    invoke-virtual {v0}, Lcom/android/systemui/statusbar/phone/NavigationBarView;->getSearchLight()Landroid/view/View;

    move-result-object v0

    iget-object v1, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mHomeSearchActionListener:Landroid/view/View$OnTouchListener;

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 694
    invoke-virtual {p0}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->updateSearchPanel()V

    goto :goto_0
.end method

.method private refreshAllIconsForLayout(Landroid/widget/LinearLayout;)V
    .locals 4
    .param p1, "ll"    # Landroid/widget/LinearLayout;

    .prologue
    .line 784
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    .line 785
    .local v1, "count":I
    const/4 v2, 0x0

    .local v2, "n":I
    :goto_0
    if-ge v2, v1, :cond_1

    .line 786
    invoke-virtual {p1, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 787
    .local v0, "child":Landroid/view/View;
    instance-of v3, v0, Lcom/android/systemui/statusbar/StatusBarIconView;

    if-eqz v3, :cond_0

    .line 788
    check-cast v0, Lcom/android/systemui/statusbar/StatusBarIconView;

    .end local v0    # "child":Landroid/view/View;
    invoke-virtual {v0}, Lcom/android/systemui/statusbar/StatusBarIconView;->updateDrawable()V

    .line 785
    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 791
    :cond_1
    return-void
.end method

.method private repositionNavigationBar()V
    .locals 3

    .prologue
    .line 708
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mNavigationBarView:Lcom/android/systemui/statusbar/phone/NavigationBarView;

    if-nez v0, :cond_0

    .line 713
    :goto_0
    return-void

    .line 710
    :cond_0
    invoke-direct {p0}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->prepareNavigationBarView()V

    .line 712
    iget-object v0, p0, Lcom/android/systemui/statusbar/BaseStatusBar;->mWindowManager:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mNavigationBarView:Lcom/android/systemui/statusbar/phone/NavigationBarView;

    invoke-direct {p0}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->getNavigationBarLayoutParams()Landroid/view/WindowManager$LayoutParams;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_0
.end method

.method private resetUserSetupObserver()V
    .locals 5

    .prologue
    .line 2385
    iget-object v0, p0, Lcom/android/systemui/SystemUI;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object v1, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mUserSetupObserver:Landroid/database/ContentObserver;

    invoke-virtual {v0, v1}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V

    .line 2386
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mUserSetupObserver:Landroid/database/ContentObserver;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/database/ContentObserver;->onChange(Z)V

    .line 2387
    iget-object v0, p0, Lcom/android/systemui/SystemUI;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "user_setup_complete"

    invoke-static {v1}, Landroid/provider/Settings$Secure;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    const/4 v2, 0x1

    iget-object v3, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mUserSetupObserver:Landroid/database/ContentObserver;

    iget v4, p0, Lcom/android/systemui/statusbar/BaseStatusBar;->mCurrentUserId:I

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;I)V

    .line 2391
    return-void
.end method

.method private setIntruderAlertVisibility(Z)V
    .locals 0
    .param p1, "vis"    # Z

    .prologue
    .line 2394
    return-void
.end method

.method private setStatusBarLowProfile(Z)V
    .locals 13

    .prologue
    .line 1851
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mLightsOutAnimation:Landroid/animation/Animator;

    if-nez v0, :cond_0

    .line 1852
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mStatusBarView:Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBarView;

    const v1, 0x7f070038

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 1853
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mStatusBarView:Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBarView;

    const v2, 0x7f07003b

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    .line 1855
    invoke-static {}, Landroid/telephony/MSimTelephonyManager;->getDefault()Landroid/telephony/MSimTelephonyManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/telephony/MSimTelephonyManager;->isMultiSimEnabled()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1856
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mStatusBarView:Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBarView;

    const v3, 0x7f07003d

    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 1860
    :goto_0
    iget-object v3, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mStatusBarView:Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBarView;

    const v4, 0x7f07003e

    invoke-virtual {v3, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    .line 1861
    iget-object v4, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mStatusBarView:Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBarView;

    const v5, 0x7f07003f

    invoke-virtual {v4, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    .line 1863
    new-instance v5, Landroid/animation/AnimatorSet;

    invoke-direct {v5}, Landroid/animation/AnimatorSet;-><init>()V

    .line 1864
    const/4 v6, 0x5

    new-array v6, v6, [Landroid/animation/Animator;

    const/4 v7, 0x0

    sget-object v8, Landroid/view/View;->ALPHA:Landroid/util/Property;

    const/4 v9, 0x1

    new-array v9, v9, [F

    const/4 v10, 0x0

    const/4 v11, 0x0

    aput v11, v9, v10

    invoke-static {v1, v8, v9}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object v8

    aput-object v8, v6, v7

    const/4 v7, 0x1

    sget-object v8, Landroid/view/View;->ALPHA:Landroid/util/Property;

    const/4 v9, 0x1

    new-array v9, v9, [F

    const/4 v10, 0x0

    const/4 v11, 0x0

    aput v11, v9, v10

    invoke-static {v2, v8, v9}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object v8

    aput-object v8, v6, v7

    const/4 v7, 0x2

    sget-object v8, Landroid/view/View;->ALPHA:Landroid/util/Property;

    const/4 v9, 0x1

    new-array v9, v9, [F

    const/4 v10, 0x0

    const/4 v11, 0x0

    aput v11, v9, v10

    invoke-static {v0, v8, v9}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object v8

    aput-object v8, v6, v7

    const/4 v7, 0x3

    sget-object v8, Landroid/view/View;->ALPHA:Landroid/util/Property;

    const/4 v9, 0x1

    new-array v9, v9, [F

    const/4 v10, 0x0

    const/high16 v11, 0x3f000000    # 0.5f

    aput v11, v9, v10

    invoke-static {v3, v8, v9}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object v8

    aput-object v8, v6, v7

    const/4 v7, 0x4

    sget-object v8, Landroid/view/View;->ALPHA:Landroid/util/Property;

    const/4 v9, 0x1

    new-array v9, v9, [F

    const/4 v10, 0x0

    const/high16 v11, 0x3f000000    # 0.5f

    aput v11, v9, v10

    invoke-static {v4, v8, v9}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object v8

    aput-object v8, v6, v7

    invoke-virtual {v5, v6}, Landroid/animation/AnimatorSet;->playTogether([Landroid/animation/Animator;)V

    .line 1871
    const-wide/16 v6, 0x2ee

    invoke-virtual {v5, v6, v7}, Landroid/animation/AnimatorSet;->setDuration(J)Landroid/animation/AnimatorSet;

    .line 1873
    new-instance v6, Landroid/animation/AnimatorSet;

    invoke-direct {v6}, Landroid/animation/AnimatorSet;-><init>()V

    .line 1874
    const/4 v7, 0x5

    new-array v7, v7, [Landroid/animation/Animator;

    const/4 v8, 0x0

    sget-object v9, Landroid/view/View;->ALPHA:Landroid/util/Property;

    const/4 v10, 0x1

    new-array v10, v10, [F

    const/4 v11, 0x0

    const/high16 v12, 0x3f800000    # 1.0f

    aput v12, v10, v11

    invoke-static {v1, v9, v10}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object v1

    aput-object v1, v7, v8

    const/4 v1, 0x1

    sget-object v8, Landroid/view/View;->ALPHA:Landroid/util/Property;

    const/4 v9, 0x1

    new-array v9, v9, [F

    const/4 v10, 0x0

    const/high16 v11, 0x3f800000    # 1.0f

    aput v11, v9, v10

    invoke-static {v2, v8, v9}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object v2

    aput-object v2, v7, v1

    const/4 v1, 0x2

    sget-object v2, Landroid/view/View;->ALPHA:Landroid/util/Property;

    const/4 v8, 0x1

    new-array v8, v8, [F

    const/4 v9, 0x0

    const/high16 v10, 0x3f800000    # 1.0f

    aput v10, v8, v9

    invoke-static {v0, v2, v8}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    aput-object v0, v7, v1

    const/4 v0, 0x3

    sget-object v1, Landroid/view/View;->ALPHA:Landroid/util/Property;

    const/4 v2, 0x1

    new-array v2, v2, [F

    const/4 v8, 0x0

    const/high16 v9, 0x3f800000    # 1.0f

    aput v9, v2, v8

    invoke-static {v3, v1, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object v1

    aput-object v1, v7, v0

    const/4 v0, 0x4

    sget-object v1, Landroid/view/View;->ALPHA:Landroid/util/Property;

    const/4 v2, 0x1

    new-array v2, v2, [F

    const/4 v3, 0x0

    const/high16 v8, 0x3f800000    # 1.0f

    aput v8, v2, v3

    invoke-static {v4, v1, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object v1

    aput-object v1, v7, v0

    invoke-virtual {v6, v7}, Landroid/animation/AnimatorSet;->playTogether([Landroid/animation/Animator;)V

    .line 1881
    const-wide/16 v0, 0xfa

    invoke-virtual {v6, v0, v1}, Landroid/animation/AnimatorSet;->setDuration(J)Landroid/animation/AnimatorSet;

    .line 1883
    iput-object v5, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mLightsOutAnimation:Landroid/animation/Animator;

    .line 1884
    iput-object v6, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mLightsOnAnimation:Landroid/animation/Animator;

    .line 1887
    :cond_0
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mLightsOutAnimation:Landroid/animation/Animator;

    invoke-virtual {v0}, Landroid/animation/Animator;->cancel()V

    .line 1888
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mLightsOnAnimation:Landroid/animation/Animator;

    invoke-virtual {v0}, Landroid/animation/Animator;->cancel()V

    .line 1890
    if-eqz p1, :cond_2

    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mLightsOutAnimation:Landroid/animation/Animator;

    .line 1891
    :goto_1
    invoke-virtual {v0}, Landroid/animation/Animator;->start()V

    .line 1893
    invoke-virtual {p0}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->setAreThereNotifications()V

    .line 1894
    return-void

    .line 1858
    :cond_1
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mStatusBarView:Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBarView;

    const v3, 0x7f07008f

    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    goto/16 :goto_0

    .line 1890
    :cond_2
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mLightsOnAnimation:Landroid/animation/Animator;

    goto :goto_1
.end method

.method private showHideLegacyMenuIndicator(Z)V
    .locals 3
    .param p1, "show"    # Z

    .prologue
    .line 721
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mLegacyMenuIndicator:Landroid/widget/ImageView;

    if-nez v0, :cond_0

    .line 727
    :goto_0
    return-void

    .line 723
    :cond_0
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mLegacyMenuIndicator:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    if-eqz p1, :cond_1

    const/high16 v0, 0x3f800000    # 1.0f

    :goto_1
    invoke-virtual {v1, v0}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0xc8

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    goto :goto_1
.end method

.method private updateLegacyMenuIndicator()V
    .locals 2

    .prologue
    .line 730
    iget-boolean v1, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mLegacyMenuIndicatorNeeded:Z

    if-eqz v1, :cond_0

    iget-boolean v1, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mInputMethodWindowOpen:Z

    if-nez v1, :cond_0

    iget-boolean v1, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mLegacyMenuOpen:Z

    if-nez v1, :cond_0

    const/4 v0, 0x1

    .line 731
    .local v0, "visible":Z
    :goto_0
    invoke-direct {p0, v0}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->showHideLegacyMenuIndicator(Z)V

    .line 732
    return-void

    .line 730
    .end local v0    # "visible":Z
    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private updateShowSearchHoldoff()V
    .locals 2

    .prologue
    .line 941
    iget-object v0, p0, Lcom/android/systemui/SystemUI;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0b0001

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v0

    iput v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mShowSearchHoldoff:I

    .line 943
    return-void
.end method

.method public static viewInfo(Landroid/view/View;)Ljava/lang/String;
    .locals 2

    .prologue
    .line 2025
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Landroid/view/View;->getLeft()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Landroid/view/View;->getTop()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Landroid/view/View;->getRight()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Landroid/view/View;->getBottom()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ") "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "x"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public addIcon(Ljava/lang/String;IILcom/android/internal/statusbar/StatusBarIcon;)V
    .locals 5
    .param p1, "slot"    # Ljava/lang/String;
    .param p2, "index"    # I
    .param p3, "viewIndex"    # I
    .param p4, "icon"    # Lcom/android/internal/statusbar/StatusBarIcon;

    .prologue
    .line 796
    new-instance v0, Lcom/android/systemui/statusbar/StatusBarIconView;

    iget-object v1, p0, Lcom/android/systemui/SystemUI;->mContext:Landroid/content/Context;

    const/4 v2, 0x0

    invoke-direct {v0, v1, p1, v2}, Lcom/android/systemui/statusbar/StatusBarIconView;-><init>(Landroid/content/Context;Ljava/lang/String;Landroid/app/Notification;)V

    .line 797
    .local v0, "view":Lcom/android/systemui/statusbar/StatusBarIconView;
    invoke-virtual {v0, p4}, Lcom/android/systemui/statusbar/StatusBarIconView;->set(Lcom/android/internal/statusbar/StatusBarIcon;)Z

    .line 798
    iget-object v1, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mStatusIcons:Landroid/widget/LinearLayout;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    iget v3, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mIconSize:I

    iget v4, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mIconSize:I

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v0, p3, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 799
    return-void
.end method

.method public addNotification(Landroid/os/IBinder;Landroid/service/notification/StatusBarNotification;)V
    .locals 4
    .param p1, "key"    # Landroid/os/IBinder;
    .param p2, "notification"    # Landroid/service/notification/StatusBarNotification;

    .prologue
    .line 816
    invoke-virtual {p0, p1, p2}, Lcom/android/systemui/statusbar/BaseStatusBar;->addNotificationViews(Landroid/os/IBinder;Landroid/service/notification/StatusBarNotification;)Lcom/android/systemui/statusbar/StatusBarIconView;

    move-result-object v0

    .line 817
    .local v0, "iconView":Lcom/android/systemui/statusbar/StatusBarIconView;
    if-nez v0, :cond_0

    .line 887
    :goto_0
    return-void

    .line 819
    :cond_0
    const/4 v1, 0x0

    .line 821
    .local v1, "immersive":Z
    :try_start_0
    invoke-static {}, Landroid/app/ActivityManagerNative;->getDefault()Landroid/app/IActivityManager;

    move-result-object v2

    invoke-interface {v2}, Landroid/app/IActivityManager;->isTopActivityImmersive()Z
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_1

    move-result v1

    .line 864
    :goto_1
    invoke-virtual {p2}, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;

    move-result-object v2

    iget-object v2, v2, Landroid/app/Notification;->fullScreenIntent:Landroid/app/PendingIntent;

    if-eqz v2, :cond_2

    .line 867
    invoke-direct {p0}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->awakenDreams()V

    .line 872
    :try_start_1
    invoke-virtual {p2}, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;

    move-result-object v2

    iget-object v2, v2, Landroid/app/Notification;->fullScreenIntent:Landroid/app/PendingIntent;

    invoke-virtual {v2}, Landroid/app/PendingIntent;->send()V
    :try_end_1
    .catch Landroid/app/PendingIntent$CanceledException; {:try_start_1 .. :try_end_1} :catch_0

    .line 885
    :cond_1
    :goto_2
    invoke-virtual {p0}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->setAreThereNotifications()V

    .line 886
    const/16 v2, -0x2710

    invoke-virtual {p0, v2}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->updateExpandedViewPos(I)V

    goto :goto_0

    .line 879
    :cond_2
    iget-object v2, p0, Lcom/android/systemui/statusbar/BaseStatusBar;->mCurrentlyIntrudingNotification:Landroid/service/notification/StatusBarNotification;

    if-nez v2, :cond_1

    .line 880
    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-virtual {p0, v2, p2, v3}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->tick(Landroid/os/IBinder;Landroid/service/notification/StatusBarNotification;Z)V

    goto :goto_2

    .line 873
    :catch_0
    move-exception v2

    goto :goto_2

    .line 825
    :catch_1
    move-exception v2

    goto :goto_1
.end method

.method public animateCollapsePanels()V
    .locals 1

    .prologue
    .line 1376
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->animateCollapsePanels(I)V

    .line 1377
    return-void
.end method

.method public animateCollapsePanels(I)V
    .locals 3
    .param p1, "flags"    # I

    .prologue
    const/16 v2, 0x401

    const/16 v1, 0x3fd

    .line 1386
    and-int/lit8 v0, p1, 0x2

    if-nez v0, :cond_0

    .line 1387
    iget-object v0, p0, Lcom/android/systemui/statusbar/BaseStatusBar;->mHandler:Lcom/android/systemui/statusbar/BaseStatusBar$H;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 1388
    iget-object v0, p0, Lcom/android/systemui/statusbar/BaseStatusBar;->mHandler:Lcom/android/systemui/statusbar/BaseStatusBar$H;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    .line 1391
    :cond_0
    and-int/lit8 v0, p1, 0x1

    if-nez v0, :cond_1

    .line 1392
    iget-object v0, p0, Lcom/android/systemui/statusbar/BaseStatusBar;->mHandler:Lcom/android/systemui/statusbar/BaseStatusBar$H;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->removeMessages(I)V

    .line 1393
    iget-object v0, p0, Lcom/android/systemui/statusbar/BaseStatusBar;->mHandler:Lcom/android/systemui/statusbar/BaseStatusBar$H;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    .line 1396
    :cond_1
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    invoke-virtual {v0}, Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;->cancelExpandHelper()V

    .line 1397
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;->collapseAllPanels(Z)V

    .line 1398
    return-void
.end method

.method public animateCollapseQuickSettings()V
    .locals 2

    .prologue
    .line 1596
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;->collapseAllPanels(Z)V

    .line 1597
    return-void
.end method

.method public animateExpandNotificationsPanel()V
    .locals 2

    .prologue
    .line 1450
    iget v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mDisabled:I

    const/high16 v1, 0x10000

    and-int/2addr v0, v1

    if-eqz v0, :cond_1

    .line 1461
    :cond_0
    :goto_0
    return-void

    .line 1454
    :cond_1
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    invoke-virtual {v0}, Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;->getNotificationPanel()Lcom/android/systemui/statusbar/phone/NokiaNotificationPanelView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/systemui/statusbar/phone/PanelView;->expand()V

    .line 1455
    iget-boolean v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mHasFlipSettings:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    iget-object v0, v0, Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;->mScrollView:Landroid/widget/ScrollView;

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_0

    .line 1457
    invoke-virtual {p0}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->flipToNotifications()V

    goto :goto_0
.end method

.method public animateExpandSettingsPanel()V
    .locals 2

    .prologue
    .line 1506
    iget v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mDisabled:I

    const/high16 v1, 0x10000

    and-int/2addr v0, v1

    if-eqz v0, :cond_1

    .line 1523
    :cond_0
    :goto_0
    return-void

    .line 1511
    :cond_1
    iget-boolean v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mUserSetup:Z

    if-eqz v0, :cond_0

    .line 1513
    iget-boolean v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mHasFlipSettings:Z

    if-eqz v0, :cond_2

    .line 1514
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    invoke-virtual {v0}, Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;->getNotificationPanel()Lcom/android/systemui/statusbar/phone/NokiaNotificationPanelView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/systemui/statusbar/phone/PanelView;->expand()V

    .line 1515
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    iget-object v0, v0, Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;->mFlipSettingsView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_0

    .line 1516
    invoke-virtual {p0}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->flipToSettings()V

    goto :goto_0

    .line 1518
    :cond_2
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    iget-object v0, v0, Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;->mSettingsPanel:Lcom/android/systemui/statusbar/phone/SettingsPanelView;

    if-eqz v0, :cond_0

    .line 1519
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    iget-object v0, v0, Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;->mSettingsPanel:Lcom/android/systemui/statusbar/phone/SettingsPanelView;

    invoke-virtual {v0}, Lcom/android/systemui/statusbar/phone/PanelView;->expand()V

    goto :goto_0
.end method

.method public animatePanelHint()V
    .locals 2

    .prologue
    .line 2560
    iget v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mDisabled:I

    const/high16 v1, 0x10000

    and-int/2addr v0, v1

    if-eqz v0, :cond_0

    .line 2567
    :goto_0
    return-void

    .line 2565
    :cond_0
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    invoke-virtual {v0}, Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;->resetPeekAnimatorOnNotificationPanel()V

    .line 2566
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    invoke-virtual {v0}, Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;->getNotificationPanel()Lcom/android/systemui/statusbar/phone/NokiaNotificationPanelView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/systemui/statusbar/phone/PanelView;->animateHint()V

    goto :goto_0
.end method

.method public closeRemoteDispatch()V
    .locals 1

    .prologue
    .line 2587
    const/4 v0, 0x0

    iput v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mRemoteDispatchEventMode:I

    .line 2588
    return-void
.end method

.method public createAndAddWindows()V
    .locals 3

    .prologue
    .line 2119
    invoke-virtual {p0}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->updateDisplaySize()V

    .line 2120
    invoke-virtual {p0}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->loadDimens()V

    .line 2121
    invoke-direct {p0}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->updateShowSearchHoldoff()V

    .line 2123
    iget-object v0, p0, Lcom/android/systemui/SystemUI;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f090009

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mHasSettingsPanel:Z

    .line 2124
    iget-object v0, p0, Lcom/android/systemui/SystemUI;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f09000a

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mHasFlipSettings:Z

    .line 2126
    invoke-direct {p0}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->addStatusBarWindow()V

    .line 2127
    invoke-direct {p0}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->addStatusBarPanelWindow()V

    .line 2128
    invoke-direct {p0}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->addLegacyMenuIndicatorWindow()V

    .line 2131
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 2132
    const-string v1, "android.intent.action.CONFIGURATION_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 2133
    const-string v1, "android.intent.action.CLOSE_SYSTEM_DIALOGS"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 2134
    const-string v1, "android.intent.action.SCREEN_OFF"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 2135
    const-string v1, "android.intent.action.SCREEN_ON"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 2137
    iget-object v1, p0, Lcom/android/systemui/SystemUI;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mBroadcastReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 2139
    invoke-direct {p0}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->resetUserSetupObserver()V

    .line 2140
    return-void
.end method

.method protected createHandler()Lcom/android/systemui/statusbar/BaseStatusBar$H;
    .locals 2

    .prologue
    .line 1300
    new-instance v0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar$H;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar$H;-><init>(Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar$1;)V

    return-object v0
.end method

.method public disable(I)V
    .locals 9

    .prologue
    const/high16 v8, 0x80000

    const/high16 v7, 0x20000

    const/high16 v6, 0x10000

    const/high16 v5, 0x3fc00000    # 1.5f

    const/4 v4, 0x0

    .line 1183
    iget v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mDisabled:I

    .line 1184
    xor-int v1, p1, v0

    .line 1185
    iput p1, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mDisabled:I

    .line 1192
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 1193
    const-string v0, "disable: < "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1194
    and-int v0, p1, v6

    if-eqz v0, :cond_7

    const-string v0, "EXPAND"

    :goto_0
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1195
    and-int v0, v1, v6

    if-eqz v0, :cond_8

    const-string v0, "* "

    :goto_1
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1196
    and-int v0, p1, v7

    if-eqz v0, :cond_9

    const-string v0, "ICONS"

    :goto_2
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1197
    and-int v0, v1, v7

    if-eqz v0, :cond_a

    const-string v0, "* "

    :goto_3
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1198
    const/high16 v0, 0x40000

    and-int/2addr v0, p1

    if-eqz v0, :cond_b

    const-string v0, "ALERTS"

    :goto_4
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1199
    const/high16 v0, 0x40000

    and-int/2addr v0, v1

    if-eqz v0, :cond_c

    const-string v0, "* "

    :goto_5
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1200
    and-int v0, p1, v8

    if-eqz v0, :cond_d

    const-string v0, "TICKER"

    :goto_6
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1201
    and-int v0, v1, v8

    if-eqz v0, :cond_e

    const-string v0, "* "

    :goto_7
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1202
    const/high16 v0, 0x100000

    and-int/2addr v0, p1

    if-eqz v0, :cond_f

    const-string v0, "SYSTEM_INFO"

    :goto_8
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1203
    const/high16 v0, 0x100000

    and-int/2addr v0, v1

    if-eqz v0, :cond_10

    const-string v0, "* "

    :goto_9
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1204
    const/high16 v0, 0x400000

    and-int/2addr v0, p1

    if-eqz v0, :cond_11

    const-string v0, "BACK"

    :goto_a
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1205
    const/high16 v0, 0x400000

    and-int/2addr v0, v1

    if-eqz v0, :cond_12

    const-string v0, "* "

    :goto_b
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1206
    const/high16 v0, 0x200000

    and-int/2addr v0, p1

    if-eqz v0, :cond_13

    const-string v0, "HOME"

    :goto_c
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1207
    const/high16 v0, 0x200000

    and-int/2addr v0, v1

    if-eqz v0, :cond_14

    const-string v0, "* "

    :goto_d
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1208
    const/high16 v0, 0x1000000

    and-int/2addr v0, p1

    if-eqz v0, :cond_15

    const-string v0, "RECENT"

    :goto_e
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1209
    const/high16 v0, 0x1000000

    and-int/2addr v0, v1

    if-eqz v0, :cond_16

    const-string v0, "* "

    :goto_f
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1210
    const/high16 v0, 0x800000

    and-int/2addr v0, p1

    if-eqz v0, :cond_17

    const-string v0, "CLOCK"

    :goto_10
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1211
    const/high16 v0, 0x800000

    and-int/2addr v0, v1

    if-eqz v0, :cond_18

    const-string v0, "* "

    :goto_11
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1212
    const/high16 v0, 0x2000000

    and-int/2addr v0, p1

    if-eqz v0, :cond_19

    const-string v0, "SEARCH"

    :goto_12
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1213
    const/high16 v0, 0x2000000

    and-int/2addr v0, v1

    if-eqz v0, :cond_1a

    const-string v0, "* "

    :goto_13
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1214
    const-string v0, ">"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1215
    const-string v0, "NokiaBaseStatusBar"

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1217
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mSystemIconArea:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_0

    .line 1218
    const/high16 v0, 0x100000

    and-int/2addr v0, v1

    if-eqz v0, :cond_0

    .line 1219
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mSystemIconArea:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 1220
    const/high16 v0, 0x100000

    and-int/2addr v0, p1

    if-eqz v0, :cond_1b

    .line 1221
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mSystemIconArea:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v4}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    iget v2, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mNaturalBarHeight:I

    int-to-float v2, v2

    const/high16 v3, 0x3f000000    # 0.5f

    mul-float/2addr v2, v3

    invoke-virtual {v0, v2}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v2, 0xaf

    invoke-virtual {v0, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v2, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v2, v5}, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V

    invoke-virtual {v0, v2}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    iget-object v2, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mMakeIconsInvisible:Landroid/animation/Animator$AnimatorListener;

    invoke-virtual {v0, v2}, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 1241
    :cond_0
    :goto_14
    const/high16 v0, 0x800000

    and-int/2addr v0, v1

    if-eqz v0, :cond_1

    .line 1242
    const/high16 v0, 0x800000

    and-int/2addr v0, p1

    if-nez v0, :cond_1c

    const/4 v0, 0x1

    .line 1243
    :goto_15
    invoke-virtual {p0, v0}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->showClock(Z)V

    .line 1245
    :cond_1
    and-int v0, v1, v6

    if-eqz v0, :cond_2

    .line 1246
    and-int v0, p1, v6

    if-eqz v0, :cond_2

    .line 1249
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    invoke-virtual {v0}, Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;->refuseAcceptingEvents()V

    .line 1250
    invoke-virtual {p0}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->animateCollapsePanels()V

    .line 1254
    :cond_2
    const/high16 v0, 0x3600000

    and-int/2addr v0, v1

    if-eqz v0, :cond_4

    .line 1259
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mNavigationBarView:Lcom/android/systemui/statusbar/phone/NavigationBarView;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mNavigationBarView:Lcom/android/systemui/statusbar/phone/NavigationBarView;

    invoke-virtual {v0, p1}, Lcom/android/systemui/statusbar/phone/NavigationBarView;->setDisabledFlags(I)V

    .line 1261
    :cond_3
    const/high16 v0, 0x1000000

    and-int/2addr v0, p1

    if-eqz v0, :cond_4

    .line 1263
    iget-object v0, p0, Lcom/android/systemui/statusbar/BaseStatusBar;->mHandler:Lcom/android/systemui/statusbar/BaseStatusBar$H;

    const/16 v2, 0x3fd

    invoke-virtual {v0, v2}, Landroid/os/Handler;->removeMessages(I)V

    .line 1264
    iget-object v0, p0, Lcom/android/systemui/statusbar/BaseStatusBar;->mHandler:Lcom/android/systemui/statusbar/BaseStatusBar$H;

    const/16 v2, 0x3fd

    invoke-virtual {v0, v2}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    .line 1268
    :cond_4
    and-int v0, v1, v7

    if-eqz v0, :cond_1e

    .line 1269
    and-int v0, p1, v7

    if-eqz v0, :cond_1d

    .line 1270
    iget-boolean v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mTicking:Z

    if-eqz v0, :cond_5

    .line 1271
    invoke-virtual {p0}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->haltTicker()V

    .line 1274
    :cond_5
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mNotificationIcons:Lcom/android/systemui/statusbar/phone/IconMerger;

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v4}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    iget v1, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mNaturalBarHeight:I

    int-to-float v1, v1

    const/high16 v2, 0x3f000000    # 0.5f

    mul-float/2addr v1, v2

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0xaf

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v1, v5}, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    iget-object v1, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mMakeIconsInvisible:Landroid/animation/Animator$AnimatorListener;

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 1296
    :cond_6
    :goto_16
    return-void

    .line 1194
    :cond_7
    const-string v0, "expand"

    goto/16 :goto_0

    .line 1195
    :cond_8
    const-string v0, " "

    goto/16 :goto_1

    .line 1196
    :cond_9
    const-string v0, "icons"

    goto/16 :goto_2

    .line 1197
    :cond_a
    const-string v0, " "

    goto/16 :goto_3

    .line 1198
    :cond_b
    const-string v0, "alerts"

    goto/16 :goto_4

    .line 1199
    :cond_c
    const-string v0, " "

    goto/16 :goto_5

    .line 1200
    :cond_d
    const-string v0, "ticker"

    goto/16 :goto_6

    .line 1201
    :cond_e
    const-string v0, " "

    goto/16 :goto_7

    .line 1202
    :cond_f
    const-string v0, "system_info"

    goto/16 :goto_8

    .line 1203
    :cond_10
    const-string v0, " "

    goto/16 :goto_9

    .line 1204
    :cond_11
    const-string v0, "back"

    goto/16 :goto_a

    .line 1205
    :cond_12
    const-string v0, " "

    goto/16 :goto_b

    .line 1206
    :cond_13
    const-string v0, "home"

    goto/16 :goto_c

    .line 1207
    :cond_14
    const-string v0, " "

    goto/16 :goto_d

    .line 1208
    :cond_15
    const-string v0, "recent"

    goto/16 :goto_e

    .line 1209
    :cond_16
    const-string v0, " "

    goto/16 :goto_f

    .line 1210
    :cond_17
    const-string v0, "clock"

    goto/16 :goto_10

    .line 1211
    :cond_18
    const-string v0, " "

    goto/16 :goto_11

    .line 1212
    :cond_19
    const-string v0, "search"

    goto/16 :goto_12

    .line 1213
    :cond_1a
    const-string v0, " "

    goto/16 :goto_13

    .line 1229
    :cond_1b
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mSystemIconArea:Landroid/widget/LinearLayout;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 1230
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mSystemIconArea:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v0, v2}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v4}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v2, 0x0

    invoke-virtual {v0, v2, v3}, Landroid/view/ViewPropertyAnimator;->setStartDelay(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v2, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v2, v5}, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V

    invoke-virtual {v0, v2}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v2, 0xaf

    invoke-virtual {v0, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    goto/16 :goto_14

    .line 1242
    :cond_1c
    const/4 v0, 0x0

    goto/16 :goto_15

    .line 1282
    :cond_1d
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mNotificationIcons:Lcom/android/systemui/statusbar/phone/IconMerger;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 1283
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mNotificationIcons:Lcom/android/systemui/statusbar/phone/IconMerger;

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v4}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setStartDelay(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v1, v5}, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0xaf

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    goto/16 :goto_16

    .line 1291
    :cond_1e
    and-int v0, v1, v8

    if-eqz v0, :cond_6

    .line 1292
    iget-boolean v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mTicking:Z

    if-eqz v0, :cond_6

    and-int v0, p1, v8

    if-eqz v0, :cond_6

    .line 1293
    invoke-virtual {p0}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->haltTicker()V

    goto/16 :goto_16
.end method

.method public dismissIntruder()V
    .locals 4

    .prologue
    .line 2402
    iget-object v0, p0, Lcom/android/systemui/statusbar/BaseStatusBar;->mCurrentlyIntrudingNotification:Landroid/service/notification/StatusBarNotification;

    if-nez v0, :cond_0

    .line 2412
    :goto_0
    return-void

    .line 2405
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/android/systemui/statusbar/BaseStatusBar;->mBarService:Lcom/android/internal/statusbar/IStatusBarService;

    iget-object v1, p0, Lcom/android/systemui/statusbar/BaseStatusBar;->mCurrentlyIntrudingNotification:Landroid/service/notification/StatusBarNotification;

    invoke-virtual {v1}, Landroid/service/notification/StatusBarNotification;->getPackageName()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/android/systemui/statusbar/BaseStatusBar;->mCurrentlyIntrudingNotification:Landroid/service/notification/StatusBarNotification;

    invoke-virtual {v2}, Landroid/service/notification/StatusBarNotification;->getTag()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/android/systemui/statusbar/BaseStatusBar;->mCurrentlyIntrudingNotification:Landroid/service/notification/StatusBarNotification;

    invoke-virtual {v3}, Landroid/service/notification/StatusBarNotification;->getId()I

    move-result v3

    invoke-interface {v0, v1, v2, v3}, Lcom/android/internal/statusbar/IStatusBarService;->onNotificationClear(Ljava/lang/String;Ljava/lang/String;I)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 2409
    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method public dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .locals 7

    .prologue
    const/4 v1, 0x0

    .line 2030
    iget-object v2, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mQueueLock:Ljava/lang/Object;

    monitor-enter v2

    .line 2031
    :try_start_0
    const-string v0, "Current Status Bar state:"

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2032
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "  mExpandedVisible="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v3, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mExpandedVisible:Z

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ", mTrackingPosition="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v3, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mTrackingPosition:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2034
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "  mTicking="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v3, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mTicking:Z

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2035
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "  mTracking="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v3, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mTracking:Z

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2036
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "  mDisplayMetrics="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v3, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mDisplayMetrics:Landroid/util/DisplayMetrics;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2037
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "  mPile: "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v3, p0, Lcom/android/systemui/statusbar/BaseStatusBar;->mPile:Lcom/android/systemui/statusbar/policy/NotificationRowLayout;

    invoke-static {v3}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->viewInfo(Landroid/view/View;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2038
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "  mTickerView: "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v3, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mTickerView:Landroid/view/View;

    invoke-static {v3}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->viewInfo(Landroid/view/View;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2039
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "  mScrollView: "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v3, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    iget-object v3, v3, Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;->mScrollView:Landroid/widget/ScrollView;

    invoke-static {v3}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->viewInfo(Landroid/view/View;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " scroll "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v3, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    iget-object v3, v3, Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;->mScrollView:Landroid/widget/ScrollView;

    invoke-virtual {v3}, Landroid/view/View;->getScrollX()I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ","

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v3, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    iget-object v3, v3, Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;->mScrollView:Landroid/widget/ScrollView;

    invoke-virtual {v3}, Landroid/view/View;->getScrollY()I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2041
    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2043
    const-string v0, "  mNavigationBarView="

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 2044
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mNavigationBarView:Lcom/android/systemui/statusbar/phone/NavigationBarView;

    if-nez v0, :cond_2

    .line 2045
    const-string v0, "null"

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2050
    :goto_0
    const-string v0, "  Panels: "

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2051
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    invoke-virtual {v0}, Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;->getNotificationPanel()Lcom/android/systemui/statusbar/phone/NokiaNotificationPanelView;

    move-result-object v0

    .line 2052
    iget-object v2, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    invoke-virtual {v2}, Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;->getSettingsPanel()Lcom/android/systemui/statusbar/phone/SettingsPanelView;

    move-result-object v2

    .line 2054
    if-eqz v0, :cond_0

    .line 2055
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "    notificationPanel="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " params="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    const-string v5, ""

    invoke-virtual {v4, v5}, Landroid/view/ViewGroup$LayoutParams;->debug(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p2, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2057
    const-string v3, "      "

    invoke-virtual {p2, v3}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 2058
    invoke-virtual {v0, p1, p2, p3}, Lcom/android/systemui/statusbar/phone/PanelView;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    .line 2060
    :cond_0
    if-eqz v2, :cond_1

    .line 2061
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "    settingsPanel="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " params="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    const-string v4, ""

    invoke-virtual {v3, v4}, Landroid/view/ViewGroup$LayoutParams;->debug(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2063
    const-string v0, "      "

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 2064
    invoke-virtual {v2, p1, p2, p3}, Lcom/android/systemui/statusbar/phone/PanelView;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    .line 2068
    :cond_1
    iget-object v2, p0, Lcom/android/systemui/statusbar/BaseStatusBar;->mNotificationData:Lcom/android/systemui/statusbar/NotificationData;

    monitor-enter v2

    .line 2069
    :try_start_1
    iget-object v0, p0, Lcom/android/systemui/statusbar/BaseStatusBar;->mNotificationData:Lcom/android/systemui/statusbar/NotificationData;

    invoke-virtual {v0}, Lcom/android/systemui/statusbar/NotificationData;->size()I

    move-result v3

    .line 2070
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "  notification icons: "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    move v0, v1

    .line 2071
    :goto_1
    if-ge v0, v3, :cond_3

    .line 2072
    iget-object v4, p0, Lcom/android/systemui/statusbar/BaseStatusBar;->mNotificationData:Lcom/android/systemui/statusbar/NotificationData;

    invoke-virtual {v4, v0}, Lcom/android/systemui/statusbar/NotificationData;->get(I)Lcom/android/systemui/statusbar/NotificationData$Entry;

    move-result-object v4

    .line 2073
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "    ["

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "] key="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v6, v4, Lcom/android/systemui/statusbar/NotificationData$Entry;->key:Landroid/os/IBinder;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " icon="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v6, v4, Lcom/android/systemui/statusbar/NotificationData$Entry;->icon:Lcom/android/systemui/statusbar/StatusBarIconView;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p2, v5}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2074
    iget-object v4, v4, Lcom/android/systemui/statusbar/NotificationData$Entry;->notification:Landroid/service/notification/StatusBarNotification;

    .line 2075
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "         pkg="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v4}, Landroid/service/notification/StatusBarNotification;->getPackageName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " id="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v4}, Landroid/service/notification/StatusBarNotification;->getId()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " score="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v4}, Landroid/service/notification/StatusBarNotification;->getScore()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p2, v5}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2076
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "         notification="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v4}, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p2, v5}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2077
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "         tickerText=\""

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v4}, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;

    move-result-object v4

    iget-object v4, v4, Landroid/app/Notification;->tickerText:Ljava/lang/CharSequence;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "\""

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p2, v4}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 2071
    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_1

    .line 2041
    :catchall_0
    move-exception v0

    :try_start_2
    monitor-exit v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v0

    .line 2047
    :cond_2
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mNavigationBarView:Lcom/android/systemui/statusbar/phone/NavigationBarView;

    invoke-virtual {v0, p1, p2, p3}, Lcom/android/systemui/statusbar/phone/NavigationBarView;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    goto/16 :goto_0

    .line 2079
    :cond_3
    :try_start_3
    monitor-exit v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 2081
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mStatusIcons:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3

    .line 2082
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "  system icons: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    move v2, v1

    .line 2083
    :goto_2
    if-ge v2, v3, :cond_4

    .line 2084
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mStatusIcons:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/systemui/statusbar/StatusBarIconView;

    .line 2085
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "    ["

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "] icon="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2083
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_2

    .line 2079
    :catchall_1
    move-exception v0

    :try_start_4
    monitor-exit v2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    throw v0

    .line 2108
    :cond_4
    invoke-static {}, Landroid/telephony/MSimTelephonyManager;->getDefault()Landroid/telephony/MSimTelephonyManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/telephony/MSimTelephonyManager;->isMultiSimEnabled()Z

    move-result v0

    if-eqz v0, :cond_5

    move v0, v1

    .line 2109
    :goto_3
    invoke-static {}, Landroid/telephony/MSimTelephonyManager;->getDefault()Landroid/telephony/MSimTelephonyManager;

    move-result-object v1

    invoke-virtual {v1}, Landroid/telephony/MSimTelephonyManager;->getPhoneCount()I

    move-result v1

    if-ge v0, v1, :cond_6

    .line 2110
    iget-object v1, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mMSimNetworkController:Lcom/android/systemui/statusbar/policy/MSimNetworkController;

    invoke-virtual {v1, p1, p2, p3, v0}, Lcom/android/systemui/statusbar/policy/MSimNetworkController;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;I)V

    .line 2109
    add-int/lit8 v0, v0, 0x1

    goto :goto_3

    .line 2113
    :cond_5
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mNetworkController:Lcom/android/systemui/statusbar/policy/NetworkController;

    invoke-virtual {v0, p1, p2, p3}, Lcom/android/systemui/statusbar/policy/NetworkController;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    .line 2115
    :cond_6
    return-void
.end method

.method public flipToNotifications()V
    .locals 10

    .prologue
    const/4 v9, 0x4

    const/4 v8, 0x2

    const/4 v7, 0x1

    const/4 v6, 0x0

    const/4 v5, 0x0

    .line 1464
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mFlipSettingsViewAnim:Landroid/animation/Animator;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mFlipSettingsViewAnim:Landroid/animation/Animator;

    invoke-virtual {v0}, Landroid/animation/Animator;->cancel()V

    .line 1465
    :cond_0
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mScrollViewAnim:Landroid/animation/Animator;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mScrollViewAnim:Landroid/animation/Animator;

    invoke-virtual {v0}, Landroid/animation/Animator;->cancel()V

    .line 1466
    :cond_1
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mSettingsButtonAnim:Landroid/animation/Animator;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mSettingsButtonAnim:Landroid/animation/Animator;

    invoke-virtual {v0}, Landroid/animation/Animator;->cancel()V

    .line 1467
    :cond_2
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mNotificationButtonAnim:Landroid/animation/Animator;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mNotificationButtonAnim:Landroid/animation/Animator;

    invoke-virtual {v0}, Landroid/animation/Animator;->cancel()V

    .line 1468
    :cond_3
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mClearButtonAnim:Landroid/animation/Animator;

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mClearButtonAnim:Landroid/animation/Animator;

    invoke-virtual {v0}, Landroid/animation/Animator;->cancel()V

    .line 1470
    :cond_4
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    iget-object v0, v0, Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;->mScrollView:Landroid/widget/ScrollView;

    invoke-virtual {v0, v5}, Landroid/view/View;->setVisibility(I)V

    .line 1471
    const/16 v0, 0x7d

    iget-object v1, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mDecelerateInterpolator:Landroid/animation/TimeInterpolator;

    iget-object v2, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    iget-object v2, v2, Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;->mScrollView:Landroid/widget/ScrollView;

    sget-object v3, Landroid/view/View;->SCALE_X:Landroid/util/Property;

    new-array v4, v8, [F

    fill-array-data v4, :array_0

    invoke-static {v2, v3, v4}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object v2

    const-wide/16 v3, 0xe1

    invoke-virtual {v2, v3, v4}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    move-result-object v2

    invoke-virtual {p0, v1, v2}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->interpolator(Landroid/animation/TimeInterpolator;Landroid/animation/Animator;)Landroid/animation/Animator;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->startDelay(ILandroid/animation/Animator;)Landroid/animation/Animator;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->start(Landroid/animation/Animator;)Landroid/animation/Animator;

    move-result-object v0

    iput-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mScrollViewAnim:Landroid/animation/Animator;

    .line 1477
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mAccelerateInterpolator:Landroid/animation/TimeInterpolator;

    iget-object v1, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    iget-object v1, v1, Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;->mFlipSettingsView:Landroid/view/View;

    sget-object v2, Landroid/view/View;->SCALE_X:Landroid/util/Property;

    new-array v3, v8, [F

    fill-array-data v3, :array_1

    invoke-static {v1, v2, v3}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->interpolator(Landroid/animation/TimeInterpolator;Landroid/animation/Animator;)Landroid/animation/Animator;

    move-result-object v0

    const-wide/16 v1, 0x7d

    invoke-virtual {v0, v1, v2}, Landroid/animation/Animator;->setDuration(J)Landroid/animation/Animator;

    move-result-object v0

    iget-object v1, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    iget-object v1, v1, Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;->mFlipSettingsView:Landroid/view/View;

    invoke-virtual {p0, v0, v1, v9}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->setVisibilityWhenDone(Landroid/animation/Animator;Landroid/view/View;I)Landroid/animation/Animator;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->start(Landroid/animation/Animator;)Landroid/animation/Animator;

    move-result-object v0

    iput-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mFlipSettingsViewAnim:Landroid/animation/Animator;

    .line 1484
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    iget-object v0, v0, Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;->mNotificationButton:Landroid/widget/ImageView;

    sget-object v1, Landroid/view/View;->ALPHA:Landroid/util/Property;

    new-array v2, v7, [F

    aput v6, v2, v5

    invoke-static {v0, v1, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    const-wide/16 v1, 0x15e

    invoke-virtual {v0, v1, v2}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    move-result-object v0

    iget-object v1, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    iget-object v1, v1, Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;->mNotificationButton:Landroid/widget/ImageView;

    invoke-virtual {p0, v0, v1, v9}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->setVisibilityWhenDone(Landroid/animation/Animator;Landroid/view/View;I)Landroid/animation/Animator;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->start(Landroid/animation/Animator;)Landroid/animation/Animator;

    move-result-object v0

    iput-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mNotificationButtonAnim:Landroid/animation/Animator;

    .line 1489
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    iget-object v0, v0, Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;->mSettingsButton:Landroid/widget/ImageView;

    invoke-virtual {v0, v5}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 1490
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    iget-object v0, v0, Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;->mSettingsButton:Landroid/widget/ImageView;

    sget-object v1, Landroid/view/View;->ALPHA:Landroid/util/Property;

    new-array v2, v7, [F

    const/high16 v3, 0x3f800000    # 1.0f

    aput v3, v2, v5

    invoke-static {v0, v1, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    const-wide/16 v1, 0x15e

    invoke-virtual {v0, v1, v2}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->start(Landroid/animation/Animator;)Landroid/animation/Animator;

    move-result-object v0

    iput-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mSettingsButtonAnim:Landroid/animation/Animator;

    .line 1493
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    iget-object v0, v0, Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;->mClearButton:Landroid/view/View;

    invoke-virtual {v0, v5}, Landroid/view/View;->setVisibility(I)V

    .line 1494
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    iget-object v0, v0, Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;->mClearButton:Landroid/view/View;

    invoke-virtual {v0, v6}, Landroid/view/View;->setAlpha(F)V

    .line 1495
    invoke-virtual {p0}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->setAreThereNotifications()V

    .line 1496
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    invoke-virtual {v0}, Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;->getNotificationPanel()Lcom/android/systemui/statusbar/phone/NokiaNotificationPanelView;

    move-result-object v0

    new-instance v1, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar$18;

    invoke-direct {v1, p0}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar$18;-><init>(Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;)V

    const-wide/16 v2, 0xc8

    invoke-virtual {v0, v1, v2, v3}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1501
    return-void

    .line 1471
    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data

    .line 1477
    :array_1
    .array-data 4
        0x3f800000    # 1.0f
        0x0
    .end array-data
.end method

.method public flipToSettings()V
    .locals 11

    .prologue
    const-wide/16 v9, 0x15e

    const/4 v8, 0x4

    const/4 v7, 0x1

    const/4 v6, 0x0

    const/4 v5, 0x0

    .line 1541
    iget-boolean v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mUserSetup:Z

    if-nez v0, :cond_0

    .line 1583
    :goto_0
    return-void

    .line 1543
    :cond_0
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mFlipSettingsViewAnim:Landroid/animation/Animator;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mFlipSettingsViewAnim:Landroid/animation/Animator;

    invoke-virtual {v0}, Landroid/animation/Animator;->cancel()V

    .line 1544
    :cond_1
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mScrollViewAnim:Landroid/animation/Animator;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mScrollViewAnim:Landroid/animation/Animator;

    invoke-virtual {v0}, Landroid/animation/Animator;->cancel()V

    .line 1545
    :cond_2
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mSettingsButtonAnim:Landroid/animation/Animator;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mSettingsButtonAnim:Landroid/animation/Animator;

    invoke-virtual {v0}, Landroid/animation/Animator;->cancel()V

    .line 1546
    :cond_3
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mNotificationButtonAnim:Landroid/animation/Animator;

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mNotificationButtonAnim:Landroid/animation/Animator;

    invoke-virtual {v0}, Landroid/animation/Animator;->cancel()V

    .line 1547
    :cond_4
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mClearButtonAnim:Landroid/animation/Animator;

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mClearButtonAnim:Landroid/animation/Animator;

    invoke-virtual {v0}, Landroid/animation/Animator;->cancel()V

    .line 1549
    :cond_5
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    iget-object v0, v0, Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;->mFlipSettingsView:Landroid/view/View;

    invoke-virtual {v0, v5}, Landroid/view/View;->setVisibility(I)V

    .line 1550
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    iget-object v0, v0, Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;->mFlipSettingsView:Landroid/view/View;

    invoke-virtual {v0, v6}, Landroid/view/View;->setScaleX(F)V

    .line 1551
    const/16 v0, 0x7d

    iget-object v1, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mDecelerateInterpolator:Landroid/animation/TimeInterpolator;

    iget-object v2, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    iget-object v2, v2, Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;->mFlipSettingsView:Landroid/view/View;

    sget-object v3, Landroid/view/View;->SCALE_X:Landroid/util/Property;

    const/4 v4, 0x2

    new-array v4, v4, [F

    fill-array-data v4, :array_0

    invoke-static {v2, v3, v4}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object v2

    const-wide/16 v3, 0xe1

    invoke-virtual {v2, v3, v4}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    move-result-object v2

    invoke-virtual {p0, v1, v2}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->interpolator(Landroid/animation/TimeInterpolator;Landroid/animation/Animator;)Landroid/animation/Animator;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->startDelay(ILandroid/animation/Animator;)Landroid/animation/Animator;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->start(Landroid/animation/Animator;)Landroid/animation/Animator;

    move-result-object v0

    iput-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mFlipSettingsViewAnim:Landroid/animation/Animator;

    .line 1557
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mAccelerateInterpolator:Landroid/animation/TimeInterpolator;

    iget-object v1, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    iget-object v1, v1, Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;->mScrollView:Landroid/widget/ScrollView;

    sget-object v2, Landroid/view/View;->SCALE_X:Landroid/util/Property;

    const/4 v3, 0x2

    new-array v3, v3, [F

    fill-array-data v3, :array_1

    invoke-static {v1, v2, v3}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->interpolator(Landroid/animation/TimeInterpolator;Landroid/animation/Animator;)Landroid/animation/Animator;

    move-result-object v0

    const-wide/16 v1, 0x7d

    invoke-virtual {v0, v1, v2}, Landroid/animation/Animator;->setDuration(J)Landroid/animation/Animator;

    move-result-object v0

    iget-object v1, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    iget-object v1, v1, Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;->mScrollView:Landroid/widget/ScrollView;

    invoke-virtual {p0, v0, v1, v8}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->setVisibilityWhenDone(Landroid/animation/Animator;Landroid/view/View;I)Landroid/animation/Animator;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->start(Landroid/animation/Animator;)Landroid/animation/Animator;

    move-result-object v0

    iput-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mScrollViewAnim:Landroid/animation/Animator;

    .line 1564
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    iget-object v0, v0, Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;->mSettingsButton:Landroid/widget/ImageView;

    sget-object v1, Landroid/view/View;->ALPHA:Landroid/util/Property;

    new-array v2, v7, [F

    aput v6, v2, v5

    invoke-static {v0, v1, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    invoke-virtual {v0, v9, v10}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    move-result-object v0

    iget-object v1, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    iget-object v1, v1, Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;->mScrollView:Landroid/widget/ScrollView;

    invoke-virtual {p0, v0, v1, v8}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->setVisibilityWhenDone(Landroid/animation/Animator;Landroid/view/View;I)Landroid/animation/Animator;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->start(Landroid/animation/Animator;)Landroid/animation/Animator;

    move-result-object v0

    iput-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mSettingsButtonAnim:Landroid/animation/Animator;

    .line 1569
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    iget-object v0, v0, Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;->mNotificationButton:Landroid/widget/ImageView;

    invoke-virtual {v0, v5}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 1570
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    iget-object v0, v0, Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;->mNotificationButton:Landroid/widget/ImageView;

    sget-object v1, Landroid/view/View;->ALPHA:Landroid/util/Property;

    new-array v2, v7, [F

    const/high16 v3, 0x3f800000    # 1.0f

    aput v3, v2, v5

    invoke-static {v0, v1, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    invoke-virtual {v0, v9, v10}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->start(Landroid/animation/Animator;)Landroid/animation/Animator;

    move-result-object v0

    iput-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mNotificationButtonAnim:Landroid/animation/Animator;

    .line 1573
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    iget-object v0, v0, Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;->mClearButton:Landroid/view/View;

    sget-object v1, Landroid/view/View;->ALPHA:Landroid/util/Property;

    new-array v2, v7, [F

    aput v6, v2, v5

    invoke-static {v0, v1, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    invoke-virtual {v0, v9, v10}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    move-result-object v0

    iget-object v1, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    iget-object v1, v1, Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;->mClearButton:Landroid/view/View;

    invoke-virtual {p0, v0, v1, v8}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->setVisibilityWhenDone(Landroid/animation/Animator;Landroid/view/View;I)Landroid/animation/Animator;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->start(Landroid/animation/Animator;)Landroid/animation/Animator;

    move-result-object v0

    iput-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mClearButtonAnim:Landroid/animation/Animator;

    .line 1578
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    invoke-virtual {v0}, Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;->getNotificationPanel()Lcom/android/systemui/statusbar/phone/NokiaNotificationPanelView;

    move-result-object v0

    new-instance v1, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar$19;

    invoke-direct {v1, p0}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar$19;-><init>(Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;)V

    const-wide/16 v2, 0xc8

    invoke-virtual {v0, v1, v2, v3}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    goto/16 :goto_0

    .line 1551
    nop

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data

    .line 1557
    :array_1
    .array-data 4
        0x3f800000    # 1.0f
        0x0
    .end array-data
.end method

.method public getBatteryController()Lcom/android/systemui/statusbar/policy/BatteryController;
    .locals 1

    .prologue
    .line 2251
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mBatteryController:Lcom/android/systemui/statusbar/policy/BatteryController;

    return-object v0
.end method

.method public getBluetoothController()Lcom/android/systemui/statusbar/policy/BluetoothController;
    .locals 1

    .prologue
    .line 2255
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mBluetoothController:Lcom/android/systemui/statusbar/policy/BluetoothController;

    return-object v0
.end method

.method public getGestureRecorder()Lcom/android/systemui/statusbar/GestureRecorder;
    .locals 1

    .prologue
    .line 1807
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mGestureRec:Lcom/android/systemui/statusbar/GestureRecorder;

    return-object v0
.end method

.method public getLocationController()Lcom/android/systemui/statusbar/policy/LocationController;
    .locals 1

    .prologue
    .line 2247
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mLocationController:Lcom/android/systemui/statusbar/policy/LocationController;

    return-object v0
.end method

.method public getMSimNetworkController()Lcom/android/systemui/statusbar/policy/MSimNetworkController;
    .locals 1

    .prologue
    .line 2243
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mMSimNetworkController:Lcom/android/systemui/statusbar/policy/MSimNetworkController;

    return-object v0
.end method

.method public getNetworkController()Lcom/android/systemui/statusbar/policy/NetworkController;
    .locals 1

    .prologue
    .line 2239
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mNetworkController:Lcom/android/systemui/statusbar/policy/NetworkController;

    return-object v0
.end method

.method public getNotificationData()Lcom/android/systemui/statusbar/NotificationData;
    .locals 1

    .prologue
    .line 364
    iget-object v0, p0, Lcom/android/systemui/statusbar/BaseStatusBar;->mNotificationData:Lcom/android/systemui/statusbar/NotificationData;

    return-object v0
.end method

.method public getNotificationLongClicker()Landroid/view/View$OnLongClickListener;
    .locals 1

    .prologue
    .line 377
    invoke-super {p0}, Lcom/android/systemui/statusbar/BaseStatusBar;->getNotificationLongClicker()Landroid/view/View$OnLongClickListener;

    move-result-object v0

    return-object v0
.end method

.method public getPanelBarWindow()Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;
    .locals 1

    .prologue
    .line 368
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    return-object v0
.end method

.method public getPile()Lcom/android/systemui/statusbar/policy/NotificationRowLayout;
    .locals 1

    .prologue
    .line 360
    iget-object v0, p0, Lcom/android/systemui/statusbar/BaseStatusBar;->mPile:Lcom/android/systemui/statusbar/policy/NotificationRowLayout;

    return-object v0
.end method

.method protected getSearchLayoutParams(Landroid/view/ViewGroup$LayoutParams;)Landroid/view/WindowManager$LayoutParams;
    .locals 6
    .param p1, "layoutParams"    # Landroid/view/ViewGroup$LayoutParams;

    .prologue
    const/4 v1, -0x1

    .line 570
    new-instance v0, Landroid/view/WindowManager$LayoutParams;

    const/16 v3, 0x7e8

    const v4, 0x820100

    const/4 v5, -0x3

    move v2, v1

    invoke-direct/range {v0 .. v5}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    .line 578
    .local v0, "lp":Landroid/view/WindowManager$LayoutParams;
    invoke-static {}, Landroid/app/ActivityManager;->isHighEndGfx()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 579
    iget v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    const/high16 v2, 0x1000000

    or-int/2addr v1, v2

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    .line 581
    :cond_0
    const v1, 0x800053

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 582
    const-string v1, "SearchPanel"

    invoke-virtual {v0, v1}, Landroid/view/WindowManager$LayoutParams;->setTitle(Ljava/lang/CharSequence;)V

    .line 584
    const v1, 0x10301f1

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->windowAnimations:I

    .line 585
    const/16 v1, 0x31

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->softInputMode:I

    .line 587
    return-object v0
.end method

.method protected getStatusBarGravity()I
    .locals 1

    .prologue
    .line 628
    const/16 v0, 0x37

    return v0
.end method

.method public getStatusBarHeight()I
    .locals 2

    .prologue
    .line 632
    iget v1, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mNaturalBarHeight:I

    if-gez v1, :cond_0

    .line 633
    iget-object v1, p0, Lcom/android/systemui/SystemUI;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 634
    .local v0, "res":Landroid/content/res/Resources;
    const v1, 0x105000c

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    iput v1, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mNaturalBarHeight:I

    .line 637
    .end local v0    # "res":Landroid/content/res/Resources;
    :cond_0
    iget v1, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mNaturalBarHeight:I

    return v1
.end method

.method protected getStatusBarView()Landroid/view/View;
    .locals 1

    .prologue
    .line 541
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mStatusBarView:Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBarView;

    return-object v0
.end method

.method protected haltTicker()V
    .locals 1

    .prologue
    .line 2548
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mTicker:Lcom/android/systemui/statusbar/phone/Ticker;

    invoke-virtual {v0}, Lcom/android/systemui/statusbar/phone/Ticker;->halt()V

    .line 2549
    return-void
.end method

.method public hideCling()V
    .locals 3

    .prologue
    .line 1711
    invoke-virtual {p0}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->isClinging()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1712
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mCling:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0xfa

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 1713
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mCling:Landroid/view/ViewGroup;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 1714
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mSuppressStatusBarDrags:Z

    .line 1716
    :cond_0
    return-void
.end method

.method public hideSearchPanel()V
    .locals 3

    .prologue
    .line 617
    invoke-super {p0}, Lcom/android/systemui/statusbar/BaseStatusBar;->hideSearchPanel()V

    .line 619
    iget-object v1, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mNavigationBarView:Lcom/android/systemui/statusbar/phone/NavigationBarView;

    if-eqz v1, :cond_0

    .line 620
    iget-object v1, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mNavigationBarView:Lcom/android/systemui/statusbar/phone/NavigationBarView;

    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager$LayoutParams;

    .line 622
    .local v0, "lp":Landroid/view/WindowManager$LayoutParams;
    iget v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    or-int/lit8 v1, v1, 0x20

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    .line 623
    iget-object v1, p0, Lcom/android/systemui/statusbar/BaseStatusBar;->mWindowManager:Landroid/view/WindowManager;

    iget-object v2, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mNavigationBarView:Lcom/android/systemui/statusbar/phone/NavigationBarView;

    invoke-interface {v1, v2, v0}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 625
    .end local v0    # "lp":Landroid/view/WindowManager$LayoutParams;
    :cond_0
    return-void
.end method

.method public interceptTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 3
    .param p1, "event"    # Landroid/view/MotionEvent;

    .prologue
    const/4 v1, 0x1

    .line 1794
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    .line 1795
    .local v0, "act":I
    iget-boolean v2, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mSuppressStatusBarDrags:Z

    if-eqz v2, :cond_0

    .line 1803
    :goto_0
    return v1

    .line 1797
    :cond_0
    if-ne v0, v1, :cond_1

    iget-boolean v1, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mClingShown:Z

    if-nez v1, :cond_1

    .line 1798
    invoke-virtual {p0}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->showCling()V

    .line 1803
    :goto_1
    const/4 v1, 0x0

    goto :goto_0

    .line 1800
    :cond_1
    invoke-virtual {p0}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->hideCling()V

    goto :goto_1
.end method

.method public interpolator(Landroid/animation/TimeInterpolator;Landroid/animation/Animator;)Landroid/animation/Animator;
    .locals 0
    .param p1, "ti"    # Landroid/animation/TimeInterpolator;
    .param p2, "a"    # Landroid/animation/Animator;

    .prologue
    .line 1424
    invoke-virtual {p2, p1}, Landroid/animation/Animator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 1425
    return-object p2
.end method

.method public isClinging()Z
    .locals 1

    .prologue
    .line 1707
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mCling:Landroid/view/ViewGroup;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mCling:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method protected loadDimens()V
    .locals 6

    .prologue
    const/4 v5, 0x0

    const/4 v4, 0x1

    .line 2436
    iget-object v0, p0, Lcom/android/systemui/SystemUI;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 2438
    const v1, 0x105000c

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    iput v1, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mNaturalBarHeight:I

    .line 2441
    const v1, 0x1050010

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    .line 2443
    const v2, 0x7f0c001e

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    .line 2446
    iget v3, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mIconHPadding:I

    if-ne v2, v3, :cond_0

    iget v3, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mIconSize:I

    if-eq v1, v3, :cond_1

    .line 2448
    :cond_0
    iput v2, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mIconHPadding:I

    .line 2449
    iput v1, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mIconSize:I

    .line 2453
    :cond_1
    const/high16 v1, 0x7f0c0000

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    iput v1, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mEdgeBorder:I

    .line 2455
    const v1, 0x7f0c0020

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v1

    iput v1, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mSelfExpandVelocityPx:F

    .line 2456
    const v1, 0x7f0c0021

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v1

    iput v1, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mSelfCollapseVelocityPx:F

    .line 2457
    const v1, 0x7f0c0022

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v1

    iput v1, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mFlingExpandMinVelocityPx:F

    .line 2458
    const v1, 0x7f0c0023

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v1

    iput v1, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mFlingCollapseMinVelocityPx:F

    .line 2460
    const v1, 0x7f0c0027

    invoke-virtual {v0, v1, v4, v4}, Landroid/content/res/Resources;->getFraction(III)F

    move-result v1

    iput v1, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mCollapseMinDisplayFraction:F

    .line 2461
    const v1, 0x7f0c0028

    invoke-virtual {v0, v1, v4, v4}, Landroid/content/res/Resources;->getFraction(III)F

    move-result v1

    iput v1, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mExpandMinDisplayFraction:F

    .line 2463
    const v1, 0x7f0c0029

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v1

    iput v1, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mExpandAccelPx:F

    .line 2464
    const v1, 0x7f0c002a

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v1

    iput v1, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mCollapseAccelPx:F

    .line 2466
    const v1, 0x7f0c0024

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v1

    iput v1, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mFlingGestureMaxXVelocityPx:F

    .line 2468
    const v1, 0x7f0c0025

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v1

    iput v1, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mFlingGestureMaxOutputVelocityPx:F

    .line 2470
    const v1, 0x7f0c0038

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v1

    float-to-int v1, v1

    iput v1, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mNotificationPanelMarginBottomPx:I

    .line 2472
    const v1, 0x7f0c0039

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v1

    float-to-int v1, v1

    iput v1, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mNotificationPanelMarginPx:I

    .line 2474
    const v1, 0x7f0b000f

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v1

    iput v1, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mNotificationPanelGravity:I

    .line 2475
    iget v1, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mNotificationPanelGravity:I

    if-gtz v1, :cond_2

    .line 2476
    const v1, 0x800033

    iput v1, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mNotificationPanelGravity:I

    .line 2478
    :cond_2
    const v1, 0x7f0b0010

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v1

    iput v1, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mSettingsPanelGravity:I

    .line 2479
    const-string v1, "NokiaBaseStatusBar"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "mSettingsPanelGravity = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mSettingsPanelGravity:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2480
    iget v1, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mSettingsPanelGravity:I

    if-gtz v1, :cond_3

    .line 2481
    const v1, 0x800035

    iput v1, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mSettingsPanelGravity:I

    .line 2484
    :cond_3
    const v1, 0x7f0c003c

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    iput v1, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mCarrierLabelHeight:I

    .line 2485
    const v1, 0x7f0c0035

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    iput v1, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mNotificationHeaderHeight:I

    .line 2487
    const v1, 0x7f0c0040

    invoke-virtual {v0, v1, v4, v4}, Landroid/content/res/Resources;->getFraction(III)F

    move-result v0

    iput v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mNotificationPanelMinHeightFrac:F

    .line 2488
    iget v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mNotificationPanelMinHeightFrac:F

    cmpg-float v0, v0, v5

    if-ltz v0, :cond_4

    iget v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mNotificationPanelMinHeightFrac:F

    const/high16 v1, 0x3f800000    # 1.0f

    cmpl-float v0, v0, v1

    if-lez v0, :cond_5

    .line 2489
    :cond_4
    iput v5, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mNotificationPanelMinHeightFrac:F

    .line 2493
    :cond_5
    return-void
.end method

.method makeExpandedInvisible()V
    .locals 4

    .prologue
    const/high16 v2, 0x3f800000    # 1.0f

    const/16 v3, 0x8

    const/4 v1, 0x0

    .line 1607
    iget-boolean v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mExpandedVisible:Z

    if-nez v0, :cond_1

    .line 1657
    :cond_0
    :goto_0
    return-void

    .line 1612
    :cond_1
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    invoke-virtual {v0, v1}, Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;->collapseAllPanels(Z)V

    .line 1614
    iget-boolean v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mHasFlipSettings:Z

    if-eqz v0, :cond_7

    .line 1616
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mFlipSettingsViewAnim:Landroid/animation/Animator;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mFlipSettingsViewAnim:Landroid/animation/Animator;

    invoke-virtual {v0}, Landroid/animation/Animator;->cancel()V

    .line 1617
    :cond_2
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mScrollViewAnim:Landroid/animation/Animator;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mScrollViewAnim:Landroid/animation/Animator;

    invoke-virtual {v0}, Landroid/animation/Animator;->cancel()V

    .line 1618
    :cond_3
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mSettingsButtonAnim:Landroid/animation/Animator;

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mSettingsButtonAnim:Landroid/animation/Animator;

    invoke-virtual {v0}, Landroid/animation/Animator;->cancel()V

    .line 1619
    :cond_4
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mNotificationButtonAnim:Landroid/animation/Animator;

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mNotificationButtonAnim:Landroid/animation/Animator;

    invoke-virtual {v0}, Landroid/animation/Animator;->cancel()V

    .line 1620
    :cond_5
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mClearButtonAnim:Landroid/animation/Animator;

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mClearButtonAnim:Landroid/animation/Animator;

    invoke-virtual {v0}, Landroid/animation/Animator;->cancel()V

    .line 1622
    :cond_6
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    iget-object v0, v0, Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;->mScrollView:Landroid/widget/ScrollView;

    invoke-virtual {v0, v2}, Landroid/view/View;->setScaleX(F)V

    .line 1623
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    iget-object v0, v0, Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;->mScrollView:Landroid/widget/ScrollView;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 1624
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    iget-object v0, v0, Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;->mSettingsButton:Landroid/widget/ImageView;

    invoke-virtual {v0, v2}, Landroid/view/View;->setAlpha(F)V

    .line 1625
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    iget-object v0, v0, Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;->mSettingsButton:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 1626
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    invoke-virtual {v0}, Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;->getNotificationPanel()Lcom/android/systemui/statusbar/phone/NokiaNotificationPanelView;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    .line 1627
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    iget-object v0, v0, Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;->mFlipSettingsView:Landroid/view/View;

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    .line 1628
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    iget-object v0, v0, Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;->mNotificationButton:Landroid/widget/ImageView;

    invoke-virtual {v0, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 1629
    invoke-virtual {p0}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->setAreThereNotifications()V

    .line 1632
    :cond_7
    iput-boolean v1, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mExpandedVisible:Z

    .line 1633
    iget-object v0, p0, Lcom/android/systemui/statusbar/BaseStatusBar;->mPile:Lcom/android/systemui/statusbar/policy/NotificationRowLayout;

    invoke-virtual {v0, v1}, Lcom/android/systemui/statusbar/policy/NotificationRowLayout;->setLayoutTransitionsEnabled(Z)V

    .line 1634
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mNavigationBarView:Lcom/android/systemui/statusbar/phone/NavigationBarView;

    if-eqz v0, :cond_8

    .line 1635
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mNavigationBarView:Lcom/android/systemui/statusbar/phone/NavigationBarView;

    invoke-virtual {v0, v1}, Lcom/android/systemui/statusbar/phone/NavigationBarView;->setSlippery(Z)V

    .line 1636
    :cond_8
    invoke-virtual {p0, v1}, Lcom/android/systemui/statusbar/BaseStatusBar;->visibilityChanged(Z)V

    .line 1639
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager$LayoutParams;

    .line 1640
    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 1641
    iget v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    or-int/lit8 v1, v1, 0x8

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    .line 1642
    iget v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    const v2, -0x20001

    and-int/2addr v1, v2

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    .line 1643
    iget-object v1, p0, Lcom/android/systemui/statusbar/BaseStatusBar;->mWindowManager:Landroid/view/WindowManager;

    iget-object v2, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    invoke-interface {v1, v2, v0}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1644
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    .line 1646
    iget v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mDisabled:I

    const/high16 v1, 0x20000

    and-int/2addr v0, v1

    if-nez v0, :cond_9

    .line 1647
    const/4 v0, 0x1

    const/high16 v1, 0x10a0000

    invoke-virtual {p0, v0, v1}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->setNotificationIconVisibility(ZI)V

    .line 1651
    :cond_9
    invoke-virtual {p0}, Lcom/android/systemui/statusbar/BaseStatusBar;->dismissPopups()V

    .line 1653
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPostCollapseCleanup:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    .line 1654
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPostCollapseCleanup:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 1655
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPostCollapseCleanup:Ljava/lang/Runnable;

    goto/16 :goto_0
.end method

.method makeExpandedInvisibleSoon()V
    .locals 4

    .prologue
    .line 1600
    iget-object v0, p0, Lcom/android/systemui/statusbar/BaseStatusBar;->mHandler:Lcom/android/systemui/statusbar/BaseStatusBar$H;

    new-instance v1, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar$20;

    invoke-direct {v1, p0}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar$20;-><init>(Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;)V

    const-wide/16 v2, 0x32

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1601
    return-void
.end method

.method makeExpandedVisible(Z)V
    .locals 4

    .prologue
    const/4 v3, 0x1

    .line 1344
    iget-boolean v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mExpandedVisible:Z

    if-eqz v0, :cond_0

    .line 1373
    :goto_0
    return-void

    .line 1348
    :cond_0
    iput-boolean v3, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mExpandedVisible:Z

    .line 1349
    iget-object v0, p0, Lcom/android/systemui/statusbar/BaseStatusBar;->mPile:Lcom/android/systemui/statusbar/policy/NotificationRowLayout;

    invoke-virtual {v0, v3}, Lcom/android/systemui/statusbar/policy/NotificationRowLayout;->setLayoutTransitionsEnabled(Z)V

    .line 1350
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mNavigationBarView:Lcom/android/systemui/statusbar/phone/NavigationBarView;

    if-eqz v0, :cond_1

    .line 1351
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mNavigationBarView:Lcom/android/systemui/statusbar/phone/NavigationBarView;

    invoke-virtual {v0, v3}, Lcom/android/systemui/statusbar/phone/NavigationBarView;->setSlippery(Z)V

    .line 1353
    :cond_1
    invoke-virtual {p0, v3}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->updateCarrierLabelVisibility(Z)V

    .line 1355
    const/16 v0, -0x2710

    invoke-virtual {p0, v0}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->updateExpandedViewPos(I)V

    .line 1359
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager$LayoutParams;

    .line 1360
    iget v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    and-int/lit8 v1, v1, -0x9

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    .line 1361
    iget v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    const/high16 v2, 0x20000

    or-int/2addr v1, v2

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    .line 1362
    const/4 v1, -0x1

    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 1363
    iget-object v1, p0, Lcom/android/systemui/statusbar/BaseStatusBar;->mWindowManager:Landroid/view/WindowManager;

    iget-object v2, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    invoke-interface {v1, v2, v0}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1364
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 1368
    if-eqz p1, :cond_2

    .line 1372
    :cond_2
    invoke-virtual {p0, v3}, Lcom/android/systemui/statusbar/BaseStatusBar;->visibilityChanged(Z)V

    goto :goto_0
.end method

.method protected makeLegacyMenuIndicatorView()V
    .locals 3

    .prologue
    .line 384
    iget-object v1, p0, Lcom/android/systemui/SystemUI;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f020148

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    check-cast v1, Landroid/graphics/drawable/BitmapDrawable;

    iput-object v1, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mLegacyMenuIndicatorBitmap:Landroid/graphics/drawable/BitmapDrawable;

    .line 386
    new-instance v0, Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/android/systemui/SystemUI;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 387
    .local v0, "imageView":Landroid/widget/ImageView;
    iput-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mLegacyMenuIndicator:Landroid/widget/ImageView;

    .line 388
    iget-object v1, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mLegacyMenuIndicator:Landroid/widget/ImageView;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/view/View;->setAlpha(F)V

    .line 389
    iget-object v1, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mLegacyMenuIndicator:Landroid/widget/ImageView;

    iget-object v2, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mLegacyMenuIndicatorBitmap:Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 390
    iget-object v1, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mLegacyMenuIndicatorView:Landroid/widget/RelativeLayout;

    iget-object v2, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mLegacyMenuIndicator:Landroid/widget/ImageView;

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 391
    iget-object v1, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mLegacyMenuIndicatorView:Landroid/widget/RelativeLayout;

    const/16 v2, 0x51

    invoke-virtual {v1, v2}, Landroid/widget/RelativeLayout;->setGravity(I)V

    .line 392
    return-void
.end method

.method protected makePanelBarView()Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;
    .locals 1

    .prologue
    .line 2232
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    invoke-virtual {v0}, Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;->makePanelView()V

    .line 2234
    invoke-virtual {p0}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->setAreThereNotifications()V

    .line 2235
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    return-object v0
.end method

.method protected makeStatusBarView()Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBarView;
    .locals 14

    .prologue
    .line 395
    iget-object v0, p0, Lcom/android/systemui/SystemUI;->mContext:Landroid/content/Context;

    .line 397
    .local v0, "context":Landroid/content/Context;
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    .line 399
    .local v6, "res":Landroid/content/res/Resources;
    const v11, 0x1050010

    invoke-virtual {v6, v11}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v11

    iput v11, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mIconSize:I

    .line 402
    const/4 v11, -0x1

    iput v11, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPixelFormat:I

    .line 404
    invoke-static {}, Landroid/telephony/MSimTelephonyManager;->getDefault()Landroid/telephony/MSimTelephonyManager;

    move-result-object v11

    invoke-virtual {v11}, Landroid/telephony/MSimTelephonyManager;->isMultiSimEnabled()Z

    move-result v11

    if-eqz v11, :cond_0

    .line 405
    iget-object v11, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mStatusBarWindow:Lcom/android/systemui/statusbar/phone/NokiaStatusBarWindowView;

    const v12, 0x7f070033

    invoke-virtual {v11, v12}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v11

    check-cast v11, Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBarView;

    iput-object v11, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mStatusBarView:Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBarView;

    .line 411
    :goto_0
    iget-object v11, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mStatusBarView:Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBarView;

    invoke-virtual {v11, p0}, Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBarView;->setBar(Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;)V

    .line 413
    iget-object v11, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mStatusBarView:Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBarView;

    const v12, 0x7f07008d

    invoke-virtual {v11, v12}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v11

    check-cast v11, Landroid/widget/LinearLayout;

    iput-object v11, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mSystemIconArea:Landroid/widget/LinearLayout;

    .line 414
    iget-object v11, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mStatusBarView:Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBarView;

    const v12, 0x7f07003b

    invoke-virtual {v11, v12}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v11

    check-cast v11, Landroid/widget/LinearLayout;

    iput-object v11, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mStatusIcons:Landroid/widget/LinearLayout;

    .line 415
    iget-object v11, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mStatusBarView:Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBarView;

    const v12, 0x7f07003a

    invoke-virtual {v11, v12}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v11

    check-cast v11, Lcom/android/systemui/statusbar/phone/IconMerger;

    iput-object v11, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mNotificationIcons:Lcom/android/systemui/statusbar/phone/IconMerger;

    .line 416
    iget-object v11, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mStatusBarView:Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBarView;

    const v12, 0x7f070039

    invoke-virtual {v11, v12}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v11

    iput-object v11, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mMoreIcon:Landroid/view/View;

    .line 419
    iget-object v11, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mStatusBarView:Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBarView;

    const v12, 0x7f070035

    invoke-virtual {v11, v12}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v11

    check-cast v11, Landroid/widget/LinearLayout;

    iput-object v11, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mStatusBarContents:Landroid/widget/LinearLayout;

    .line 420
    iget-object v11, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mStatusBarView:Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBarView;

    const v12, 0x7f070040

    invoke-virtual {v11, v12}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v11

    iput-object v11, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mTickerView:Landroid/view/View;

    .line 422
    new-instance v11, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar$MyTicker;

    iget-object v12, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mStatusBarView:Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBarView;

    invoke-direct {v11, p0, v0, v12}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar$MyTicker;-><init>(Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;Landroid/content/Context;Landroid/view/View;)V

    iput-object v11, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mTicker:Lcom/android/systemui/statusbar/phone/Ticker;

    .line 424
    iget-object v11, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mStatusBarView:Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBarView;

    const v12, 0x7f070042

    invoke-virtual {v11, v12}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v9

    check-cast v9, Lcom/android/systemui/statusbar/phone/TickerView;

    .line 425
    .local v9, "tickerView":Lcom/android/systemui/statusbar/phone/TickerView;
    iget-object v11, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mTicker:Lcom/android/systemui/statusbar/phone/Ticker;

    iput-object v11, v9, Lcom/android/systemui/statusbar/phone/TickerView;->mTicker:Lcom/android/systemui/statusbar/phone/Ticker;

    .line 427
    const/high16 v11, 0x7f0c0000

    invoke-virtual {v6, v11}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v11

    iput v11, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mEdgeBorder:I

    .line 429
    iget-object v12, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mBatteryController:Lcom/android/systemui/statusbar/policy/BatteryController;

    iget-object v11, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mStatusBarView:Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBarView;

    const v13, 0x7f07003e

    invoke-virtual {v11, v13}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v11

    check-cast v11, Landroid/widget/ImageView;

    invoke-virtual {v12, v11}, Lcom/android/systemui/statusbar/policy/BatteryController;->addIconView(Landroid/widget/ImageView;)V

    iget-object v11, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mStatusBarView:Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBarView;

    invoke-virtual {v12, v11}, Lcom/android/systemui/statusbar/policy/BatteryController;->attachPercentView(Landroid/view/View;)V

    .line 431
    invoke-static {}, Landroid/telephony/MSimTelephonyManager;->getDefault()Landroid/telephony/MSimTelephonyManager;

    move-result-object v11

    invoke-virtual {v11}, Landroid/telephony/MSimTelephonyManager;->isMultiSimEnabled()Z

    move-result v11

    if-eqz v11, :cond_7

    .line 432
    invoke-virtual {p0}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->getMSimNetworkController()Lcom/android/systemui/statusbar/policy/MSimNetworkController;

    move-result-object v5

    .line 434
    .local v5, "msimController":Lcom/android/systemui/statusbar/policy/MSimNetworkController;
    iget-object v11, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mStatusBarView:Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBarView;

    const v12, 0x7f07003d

    invoke-virtual {v11, v12}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/LinearLayout;

    .line 435
    .local v4, "mSimSignalView":Landroid/widget/LinearLayout;
    const v11, 0x7f040006

    const/4 v12, 0x0

    invoke-static {v0, v11, v12}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lcom/android/systemui/statusbar/MSimSignalClusterView;

    .line 436
    .local v3, "mSimSignalCluster":Lcom/android/systemui/statusbar/MSimSignalClusterView;
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v12, -0x2

    const/4 v1, -0x1

    invoke-direct {v11, v12, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v3, v11}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 437
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_1
    invoke-static {}, Landroid/telephony/MSimTelephonyManager;->getDefault()Landroid/telephony/MSimTelephonyManager;

    move-result-object v11

    invoke-virtual {v11}, Landroid/telephony/MSimTelephonyManager;->getPhoneCount()I

    move-result v11

    if-ge v1, v11, :cond_1

    .line 438
    invoke-virtual {v5, v3, v1}, Lcom/android/systemui/statusbar/policy/MSimNetworkController;->addSignalCluster(Lcom/android/systemui/statusbar/policy/MSimNetworkController$MSimSignalCluster;I)V

    .line 437
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 408
    .end local v1    # "i":I
    .end local v3    # "mSimSignalCluster":Lcom/android/systemui/statusbar/MSimSignalClusterView;
    .end local v4    # "mSimSignalView":Landroid/widget/LinearLayout;
    .end local v5    # "msimController":Lcom/android/systemui/statusbar/policy/MSimNetworkController;
    .end local v9    # "tickerView":Lcom/android/systemui/statusbar/phone/TickerView;
    :cond_0
    iget-object v11, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mStatusBarWindow:Lcom/android/systemui/statusbar/phone/NokiaStatusBarWindowView;

    const v12, 0x7f07008c

    invoke-virtual {v11, v12}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v11

    check-cast v11, Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBarView;

    iput-object v11, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mStatusBarView:Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBarView;

    goto/16 :goto_0

    .line 440
    .restart local v1    # "i":I
    .restart local v3    # "mSimSignalCluster":Lcom/android/systemui/statusbar/MSimSignalClusterView;
    .restart local v4    # "mSimSignalView":Landroid/widget/LinearLayout;
    .restart local v5    # "msimController":Lcom/android/systemui/statusbar/policy/MSimNetworkController;
    .restart local v9    # "tickerView":Lcom/android/systemui/statusbar/phone/TickerView;
    :cond_1
    invoke-virtual {v3, v5}, Lcom/android/systemui/statusbar/MSimSignalClusterView;->setNetworkController(Lcom/android/systemui/statusbar/policy/MSimNetworkController;)V

    .line 443
    iget-object v11, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mStatusBarView:Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBarView;

    const v12, 0x7f07003c

    invoke-virtual {v11, v12}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v10

    check-cast v10, Landroid/widget/FrameLayout;

    .line 444
    .local v10, "wifiLayout":Landroid/widget/FrameLayout;
    invoke-virtual {v3, v10}, Lcom/android/systemui/statusbar/MSimSignalClusterView;->setExWifiLayout(Landroid/view/ViewGroup;)V

    .line 446
    iget-object v11, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mStatusBarWindow:Lcom/android/systemui/statusbar/phone/NokiaStatusBarWindowView;

    const v12, 0x7f070008

    invoke-virtual {v11, v12}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v11

    check-cast v11, Landroid/widget/TextView;

    iput-object v11, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mEmergencyCallLabel:Landroid/widget/TextView;

    .line 448
    iget-object v11, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mEmergencyCallLabel:Landroid/widget/TextView;

    if-eqz v11, :cond_2

    .line 449
    iget-object v11, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mEmergencyCallLabel:Landroid/widget/TextView;

    invoke-virtual {v5, v11}, Lcom/android/systemui/statusbar/policy/NetworkController;->addEmergencyLabelView(Landroid/widget/TextView;)V

    .line 450
    iget-object v11, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mEmergencyCallLabel:Landroid/widget/TextView;

    new-instance v12, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar$3;

    invoke-direct {v12, p0}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar$3;-><init>(Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;)V

    invoke-virtual {v11, v12}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 452
    iget-object v11, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mEmergencyCallLabel:Landroid/widget/TextView;

    new-instance v12, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar$4;

    invoke-direct {v12, p0}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar$4;-><init>(Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;)V

    invoke-virtual {v11, v12}, Landroid/view/View;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 460
    :cond_2
    iget-object v11, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mStatusBarWindow:Lcom/android/systemui/statusbar/phone/NokiaStatusBarWindowView;

    const v12, 0x7f07000e

    invoke-virtual {v11, v12}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v11

    check-cast v11, Landroid/widget/TextView;

    iput-object v11, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mCarrierLabel:Landroid/widget/TextView;

    .line 461
    iget-object v11, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mStatusBarWindow:Lcom/android/systemui/statusbar/phone/NokiaStatusBarWindowView;

    const v12, 0x7f0700bb

    invoke-virtual {v11, v12}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v11

    check-cast v11, Landroid/widget/TextView;

    iput-object v11, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mSubsLabel:Landroid/widget/TextView;

    .line 462
    iget-object v11, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mCarrierLabel:Landroid/widget/TextView;

    if-eqz v11, :cond_4

    const/4 v11, 0x1

    :goto_2
    iput-boolean v11, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mShowCarrierInPanel:Z

    .line 465
    iget-boolean v11, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mShowCarrierInPanel:Z

    if-eqz v11, :cond_3

    .line 466
    iget-object v12, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mCarrierLabel:Landroid/widget/TextView;

    iget-boolean v11, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mCarrierLabelVisible:Z

    if-eqz v11, :cond_5

    const/4 v11, 0x0

    :goto_3
    invoke-virtual {v12, v11}, Landroid/view/View;->setVisibility(I)V

    .line 470
    invoke-virtual {v5}, Lcom/android/systemui/statusbar/policy/NetworkController;->hasMobileDataFeature()Z

    move-result v11

    if-eqz v11, :cond_6

    .line 471
    iget-object v11, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mCarrierLabel:Landroid/widget/TextView;

    invoke-virtual {v5, v11}, Lcom/android/systemui/statusbar/policy/NetworkController;->addMobileLabelView(Landroid/widget/TextView;)V

    .line 475
    :goto_4
    iget-object v11, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mSubsLabel:Landroid/widget/TextView;

    const/4 v12, 0x0

    invoke-virtual {v11, v12}, Landroid/view/View;->setVisibility(I)V

    .line 476
    iget-object v11, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mSubsLabel:Landroid/widget/TextView;

    invoke-virtual {v5, v11}, Lcom/android/systemui/statusbar/policy/MSimNetworkController;->addSubsLabelView(Landroid/widget/TextView;)V

    .line 478
    iget-object v11, p0, Lcom/android/systemui/statusbar/BaseStatusBar;->mPile:Lcom/android/systemui/statusbar/policy/NotificationRowLayout;

    new-instance v12, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar$5;

    invoke-direct {v12, p0}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar$5;-><init>(Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;)V

    invoke-virtual {v11, v12}, Lcom/android/systemui/statusbar/policy/NotificationRowLayout;->setOnSizeChangedListener(Lcom/android/systemui/statusbar/policy/OnSizeChangedListener;)V

    .line 536
    .end local v1    # "i":I
    .end local v3    # "mSimSignalCluster":Lcom/android/systemui/statusbar/MSimSignalClusterView;
    .end local v4    # "mSimSignalView":Landroid/widget/LinearLayout;
    .end local v5    # "msimController":Lcom/android/systemui/statusbar/policy/MSimNetworkController;
    .end local v10    # "wifiLayout":Landroid/widget/FrameLayout;
    :cond_3
    :goto_5
    iget-object v11, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mStatusBarView:Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBarView;

    return-object v11

    .line 462
    .restart local v1    # "i":I
    .restart local v3    # "mSimSignalCluster":Lcom/android/systemui/statusbar/MSimSignalClusterView;
    .restart local v4    # "mSimSignalView":Landroid/widget/LinearLayout;
    .restart local v5    # "msimController":Lcom/android/systemui/statusbar/policy/MSimNetworkController;
    .restart local v10    # "wifiLayout":Landroid/widget/FrameLayout;
    :cond_4
    const/4 v11, 0x0

    goto :goto_2

    .line 466
    :cond_5
    const/4 v11, 0x4

    goto :goto_3

    .line 473
    :cond_6
    iget-object v11, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mCarrierLabel:Landroid/widget/TextView;

    invoke-virtual {v5, v11}, Lcom/android/systemui/statusbar/policy/NetworkController;->addCombinedLabelView(Landroid/widget/TextView;)V

    goto :goto_4

    .line 486
    .end local v1    # "i":I
    .end local v3    # "mSimSignalCluster":Lcom/android/systemui/statusbar/MSimSignalClusterView;
    .end local v4    # "mSimSignalView":Landroid/widget/LinearLayout;
    .end local v5    # "msimController":Lcom/android/systemui/statusbar/policy/MSimNetworkController;
    .end local v10    # "wifiLayout":Landroid/widget/FrameLayout;
    :cond_7
    invoke-virtual {p0}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->getNetworkController()Lcom/android/systemui/statusbar/policy/NetworkController;

    move-result-object v8

    .line 487
    .local v8, "simController":Lcom/android/systemui/statusbar/policy/NetworkController;
    iget-object v11, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mStatusBarView:Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBarView;

    const v12, 0x7f07008f

    invoke-virtual {v11, v12}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v7

    check-cast v7, Lcom/android/systemui/statusbar/SignalClusterView;

    .line 490
    .local v7, "signalCluster":Lcom/android/systemui/statusbar/SignalClusterView;
    invoke-virtual {v8, v7}, Lcom/android/systemui/statusbar/policy/NetworkController;->addSignalCluster(Lcom/android/systemui/statusbar/policy/NetworkController$SignalCluster;)V

    .line 491
    invoke-virtual {v7, v8}, Lcom/android/systemui/statusbar/SignalClusterView;->setNetworkController(Lcom/android/systemui/statusbar/policy/NetworkController;)V

    .line 493
    invoke-virtual {v8}, Lcom/android/systemui/statusbar/policy/NetworkController;->hasVoiceCallingFeature()Z

    move-result v2

    .line 494
    .local v2, "isAPhone":Z
    if-eqz v2, :cond_8

    .line 495
    iget-object v11, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mStatusBarWindow:Lcom/android/systemui/statusbar/phone/NokiaStatusBarWindowView;

    const v12, 0x7f070008

    invoke-virtual {v11, v12}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v11

    check-cast v11, Landroid/widget/TextView;

    iput-object v11, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mEmergencyCallLabel:Landroid/widget/TextView;

    .line 497
    iget-object v11, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mEmergencyCallLabel:Landroid/widget/TextView;

    if-eqz v11, :cond_8

    .line 498
    iget-object v11, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mEmergencyCallLabel:Landroid/widget/TextView;

    invoke-virtual {v8, v11}, Lcom/android/systemui/statusbar/policy/NetworkController;->addEmergencyLabelView(Landroid/widget/TextView;)V

    .line 499
    iget-object v11, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mEmergencyCallLabel:Landroid/widget/TextView;

    new-instance v12, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar$6;

    invoke-direct {v12, p0}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar$6;-><init>(Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;)V

    invoke-virtual {v11, v12}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 501
    iget-object v11, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mEmergencyCallLabel:Landroid/widget/TextView;

    new-instance v12, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar$7;

    invoke-direct {v12, p0}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar$7;-><init>(Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;)V

    invoke-virtual {v11, v12}, Landroid/view/View;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 511
    :cond_8
    iget-object v11, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mStatusBarWindow:Lcom/android/systemui/statusbar/phone/NokiaStatusBarWindowView;

    const v12, 0x7f07000e

    invoke-virtual {v11, v12}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v11

    check-cast v11, Landroid/widget/TextView;

    iput-object v11, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mCarrierLabel:Landroid/widget/TextView;

    .line 512
    iget-object v11, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mCarrierLabel:Landroid/widget/TextView;

    if-eqz v11, :cond_9

    const/4 v11, 0x1

    :goto_6
    iput-boolean v11, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mShowCarrierInPanel:Z

    .line 515
    iget-boolean v11, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mShowCarrierInPanel:Z

    if-eqz v11, :cond_3

    .line 516
    iget-object v12, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mCarrierLabel:Landroid/widget/TextView;

    iget-boolean v11, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mCarrierLabelVisible:Z

    if-eqz v11, :cond_a

    const/4 v11, 0x0

    :goto_7
    invoke-virtual {v12, v11}, Landroid/view/View;->setVisibility(I)V

    .line 520
    invoke-virtual {v8}, Lcom/android/systemui/statusbar/policy/NetworkController;->hasMobileDataFeature()Z

    move-result v11

    if-eqz v11, :cond_b

    .line 521
    iget-object v11, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mCarrierLabel:Landroid/widget/TextView;

    invoke-virtual {v8, v11}, Lcom/android/systemui/statusbar/policy/NetworkController;->addMobileLabelView(Landroid/widget/TextView;)V

    .line 527
    :goto_8
    iget-object v11, p0, Lcom/android/systemui/statusbar/BaseStatusBar;->mPile:Lcom/android/systemui/statusbar/policy/NotificationRowLayout;

    new-instance v12, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar$8;

    invoke-direct {v12, p0}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar$8;-><init>(Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;)V

    invoke-virtual {v11, v12}, Lcom/android/systemui/statusbar/policy/NotificationRowLayout;->setOnSizeChangedListener(Lcom/android/systemui/statusbar/policy/OnSizeChangedListener;)V

    goto/16 :goto_5

    .line 512
    :cond_9
    const/4 v11, 0x0

    goto :goto_6

    .line 516
    :cond_a
    const/4 v11, 0x4

    goto :goto_7

    .line 523
    :cond_b
    iget-object v11, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mCarrierLabel:Landroid/widget/TextView;

    invoke-virtual {v8, v11}, Lcom/android/systemui/statusbar/policy/NetworkController;->addCombinedLabelView(Landroid/widget/TextView;)V

    goto :goto_8
.end method

.method protected onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 0
    .param p1, "newConfig"    # Landroid/content/res/Configuration;

    .prologue
    .line 2596
    invoke-super {p0, p1}, Lcom/android/systemui/statusbar/BaseStatusBar;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 2597
    return-void
.end method

.method public onInputMethodWindowState(Z)V
    .locals 0
    .param p1, "open"    # Z

    .prologue
    .line 2366
    iput-boolean p1, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mInputMethodWindowOpen:Z

    .line 2367
    invoke-direct {p0}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->updateLegacyMenuIndicator()V

    .line 2368
    return-void
.end method

.method public onLegacyMenuState(Z)V
    .locals 0
    .param p1, "open"    # Z

    .prologue
    .line 2372
    iput-boolean p1, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mLegacyMenuOpen:Z

    .line 2373
    invoke-direct {p0}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->updateLegacyMenuIndicator()V

    .line 2374
    return-void
.end method

.method postAnimateCollapsePanels(I)V
    .locals 4
    .param p1, "delay"    # I

    .prologue
    .line 2514
    iget-object v0, p0, Lcom/android/systemui/statusbar/BaseStatusBar;->mHandler:Lcom/android/systemui/statusbar/BaseStatusBar$H;

    new-instance v1, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar$26;

    invoke-direct {v1, p0}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar$26;-><init>(Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;)V

    int-to-long v2, p1

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 2520
    return-void
.end method

.method postDismissRowAnimated(Landroid/view/View;II)V
    .locals 4
    .param p1, "v"    # Landroid/view/View;
    .param p2, "velocity"    # I
    .param p3, "delay"    # I

    .prologue
    .line 2505
    iget-object v0, p0, Lcom/android/systemui/statusbar/BaseStatusBar;->mHandler:Lcom/android/systemui/statusbar/BaseStatusBar$H;

    new-instance v1, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar$25;

    invoke-direct {v1, p0, p1, p2}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar$25;-><init>(Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;Landroid/view/View;I)V

    int-to-long v2, p3

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 2511
    return-void
.end method

.method public refreshAllStatusBarIcons()V
    .locals 1

    .prologue
    .line 779
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mStatusIcons:Landroid/widget/LinearLayout;

    invoke-direct {p0, v0}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->refreshAllIconsForLayout(Landroid/widget/LinearLayout;)V

    .line 780
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mNotificationIcons:Lcom/android/systemui/statusbar/phone/IconMerger;

    invoke-direct {p0, v0}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->refreshAllIconsForLayout(Landroid/widget/LinearLayout;)V

    .line 781
    return-void
.end method

.method protected refreshLayout(I)V
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 914
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mNavigationBarView:Lcom/android/systemui/statusbar/phone/NavigationBarView;

    if-eqz v0, :cond_0

    .line 915
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mNavigationBarView:Lcom/android/systemui/statusbar/phone/NavigationBarView;

    invoke-virtual {v0, p1}, Lcom/android/systemui/statusbar/phone/NavigationBarView;->setLayoutDirection(I)V

    .line 918
    :cond_0
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    iget-object v0, v0, Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;->mClearButton:Landroid/view/View;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    iget-object v0, v0, Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;->mClearButton:Landroid/view/View;

    instance-of v0, v0, Landroid/widget/ImageView;

    if-eqz v0, :cond_1

    .line 921
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    iget-object v0, v0, Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;->mClearButton:Landroid/view/View;

    check-cast v0, Landroid/widget/ImageView;

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 922
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    iget-object v0, v0, Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;->mClearButton:Landroid/view/View;

    check-cast v0, Landroid/widget/ImageView;

    const v1, 0x7f020027

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 925
    :cond_1
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    iget-object v0, v0, Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;->mSettingsButton:Landroid/widget/ImageView;

    if-eqz v0, :cond_2

    .line 927
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    iget-object v0, v0, Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;->mSettingsButton:Landroid/widget/ImageView;

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 928
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    iget-object v0, v0, Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;->mSettingsButton:Landroid/widget/ImageView;

    const v1, 0x7f02002d

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 931
    :cond_2
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    iget-object v0, v0, Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;->mNotificationButton:Landroid/widget/ImageView;

    if-eqz v0, :cond_3

    .line 933
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    iget-object v0, v0, Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;->mNotificationButton:Landroid/widget/ImageView;

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 934
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    iget-object v0, v0, Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;->mNotificationButton:Landroid/widget/ImageView;

    const v1, 0x7f020024

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 937
    :cond_3
    invoke-virtual {p0}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->refreshAllStatusBarIcons()V

    .line 938
    return-void
.end method

.method public remoteDispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 1
    .param p1, "e"    # Landroid/view/KeyEvent;

    .prologue
    .line 2574
    const/4 v0, 0x0

    return v0
.end method

.method public remoteDispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1
    .param p1, "e"    # Landroid/view/MotionEvent;

    .prologue
    .line 2582
    const/4 v0, 0x0

    return v0
.end method

.method public removeIcon(Ljava/lang/String;II)V
    .locals 1
    .param p1, "slot"    # Ljava/lang/String;
    .param p2, "index"    # I
    .param p3, "viewIndex"    # I

    .prologue
    .line 811
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mStatusIcons:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p3}, Landroid/view/ViewGroup;->removeViewAt(I)V

    .line 812
    return-void
.end method

.method public removeNotification(Landroid/os/IBinder;)V
    .locals 2
    .param p1, "key"    # Landroid/os/IBinder;

    .prologue
    .line 890
    invoke-virtual {p0, p1}, Lcom/android/systemui/statusbar/BaseStatusBar;->removeNotificationViews(Landroid/os/IBinder;)Landroid/service/notification/StatusBarNotification;

    move-result-object v0

    .line 893
    .local v0, "old":Landroid/service/notification/StatusBarNotification;
    if-eqz v0, :cond_0

    .line 895
    iget-object v1, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mTicker:Lcom/android/systemui/statusbar/phone/Ticker;

    invoke-virtual {v1, v0}, Lcom/android/systemui/statusbar/phone/Ticker;->removeEntry(Landroid/service/notification/StatusBarNotification;)V

    .line 898
    const/16 v1, -0x2710

    invoke-virtual {p0, v1}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->updateExpandedViewPos(I)V

    .line 904
    iget-object v1, p0, Lcom/android/systemui/statusbar/BaseStatusBar;->mNotificationData:Lcom/android/systemui/statusbar/NotificationData;

    invoke-virtual {v1}, Lcom/android/systemui/statusbar/NotificationData;->size()I

    move-result v1

    if-nez v1, :cond_0

    .line 905
    invoke-virtual {p0}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->animateCollapsePanels()V

    .line 909
    :cond_0
    invoke-virtual {p0}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->setAreThereNotifications()V

    .line 910
    return-void
.end method

.method protected setAreThereNotifications()V
    .locals 10

    .prologue
    const/4 v6, 0x4

    const/4 v5, 0x0

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 1106
    iget-object v0, p0, Lcom/android/systemui/statusbar/BaseStatusBar;->mNotificationData:Lcom/android/systemui/statusbar/NotificationData;

    invoke-virtual {v0}, Lcom/android/systemui/statusbar/NotificationData;->size()I

    move-result v0

    if-lez v0, :cond_3

    move v7, v1

    .line 1108
    :goto_0
    if-eqz v7, :cond_4

    iget-object v0, p0, Lcom/android/systemui/statusbar/BaseStatusBar;->mNotificationData:Lcom/android/systemui/statusbar/NotificationData;

    invoke-virtual {v0}, Lcom/android/systemui/statusbar/NotificationData;->hasClearableItems()Z

    move-result v0

    if-eqz v0, :cond_4

    move v0, v1

    .line 1115
    :goto_1
    iget-boolean v3, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mHasFlipSettings:Z

    if-eqz v3, :cond_5

    iget-object v3, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    iget-object v3, v3, Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;->mFlipSettingsView:Landroid/view/View;

    if-eqz v3, :cond_5

    iget-object v3, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    iget-object v3, v3, Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;->mFlipSettingsView:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getVisibility()I

    move-result v3

    if-nez v3, :cond_5

    iget-object v3, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    iget-object v3, v3, Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;->mScrollView:Landroid/widget/ScrollView;

    invoke-virtual {v3}, Landroid/view/View;->getVisibility()I

    move-result v3

    if-eqz v3, :cond_5

    .line 1120
    iget-object v3, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    iget-object v3, v3, Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;->mClearButton:Landroid/view/View;

    invoke-virtual {v3, v6}, Landroid/view/View;->setVisibility(I)V

    .line 1146
    :cond_0
    :goto_2
    iget-object v3, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    iget-object v3, v3, Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;->mClearButton:Landroid/view/View;

    invoke-virtual {v3, v0}, Landroid/view/View;->setEnabled(Z)V

    .line 1148
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mStatusBarView:Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBarView;

    const v3, 0x7f070034

    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    .line 1149
    if-eqz v7, :cond_b

    invoke-direct {p0}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->areLightsOn()Z

    move-result v0

    if-nez v0, :cond_b

    move v0, v1

    .line 1150
    :goto_3
    invoke-virtual {v6}, Landroid/view/View;->getAlpha()F

    move-result v3

    cmpl-float v3, v3, v4

    if-nez v3, :cond_c

    :goto_4
    if-eq v0, v1, :cond_2

    .line 1151
    if-eqz v0, :cond_1

    .line 1152
    invoke-virtual {v6, v5}, Landroid/view/View;->setAlpha(F)V

    .line 1153
    invoke-virtual {v6, v2}, Landroid/view/View;->setVisibility(I)V

    .line 1155
    :cond_1
    invoke-virtual {v6}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    if-eqz v0, :cond_d

    :goto_5
    invoke-virtual {v1, v4}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    if-eqz v0, :cond_e

    const-wide/16 v3, 0x2ee

    :goto_6
    invoke-virtual {v1, v3, v4}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    new-instance v3, Landroid/view/animation/AccelerateInterpolator;

    const/high16 v4, 0x40000000    # 2.0f

    invoke-direct {v3, v4}, Landroid/view/animation/AccelerateInterpolator;-><init>(F)V

    invoke-virtual {v1, v3}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    if-eqz v0, :cond_f

    const/4 v0, 0x0

    :goto_7
    invoke-virtual {v1, v0}, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 1168
    :cond_2
    invoke-virtual {p0, v2}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->updateCarrierLabelVisibility(Z)V

    .line 1169
    return-void

    :cond_3
    move v7, v2

    .line 1106
    goto/16 :goto_0

    :cond_4
    move v0, v2

    .line 1108
    goto :goto_1

    .line 1121
    :cond_5
    iget-object v3, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    iget-object v3, v3, Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;->mClearButton:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->isShown()Z

    move-result v3

    if-eqz v3, :cond_8

    .line 1122
    iget-object v3, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    iget-object v3, v3, Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;->mClearButton:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getAlpha()F

    move-result v3

    cmpl-float v3, v3, v4

    if-nez v3, :cond_6

    move v3, v1

    :goto_8
    if-eq v0, v3, :cond_0

    .line 1123
    iget-object v3, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    iget-object v6, v3, Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;->mClearButton:Landroid/view/View;

    const-string v8, "alpha"

    new-array v9, v1, [F

    if-eqz v0, :cond_7

    move v3, v4

    :goto_9
    aput v3, v9, v2

    invoke-static {v6, v8, v9}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v3

    const-wide/16 v8, 0xfa

    invoke-virtual {v3, v8, v9}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    move-result-object v3

    .line 1125
    new-instance v6, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar$13;

    invoke-direct {v6, p0}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar$13;-><init>(Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;)V

    invoke-virtual {v3, v6}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 1140
    invoke-virtual {v3}, Landroid/animation/ObjectAnimator;->start()V

    goto/16 :goto_2

    :cond_6
    move v3, v2

    .line 1122
    goto :goto_8

    :cond_7
    move v3, v5

    .line 1123
    goto :goto_9

    .line 1143
    :cond_8
    iget-object v3, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    iget-object v8, v3, Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;->mClearButton:Landroid/view/View;

    if-eqz v0, :cond_9

    move v3, v4

    :goto_a
    invoke-virtual {v8, v3}, Landroid/view/View;->setAlpha(F)V

    .line 1144
    iget-object v3, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    iget-object v8, v3, Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;->mClearButton:Landroid/view/View;

    if-eqz v0, :cond_a

    move v3, v2

    :goto_b
    invoke-virtual {v8, v3}, Landroid/view/View;->setVisibility(I)V

    goto/16 :goto_2

    :cond_9
    move v3, v5

    .line 1143
    goto :goto_a

    :cond_a
    move v3, v6

    .line 1144
    goto :goto_b

    :cond_b
    move v0, v2

    .line 1149
    goto/16 :goto_3

    :cond_c
    move v1, v2

    .line 1150
    goto/16 :goto_4

    :cond_d
    move v4, v5

    .line 1155
    goto/16 :goto_5

    :cond_e
    const-wide/16 v3, 0xfa

    goto/16 :goto_6

    :cond_f
    new-instance v0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar$14;

    invoke-direct {v0, p0, v6}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar$14;-><init>(Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;Landroid/view/View;)V

    goto :goto_7
.end method

.method public setHardKeyboardStatus(ZZ)V
    .locals 0
    .param p1, "available"    # Z
    .param p2, "enabled"    # Z

    .prologue
    .line 1946
    return-void
.end method

.method public setImeWindowStatus(Landroid/os/IBinder;II)V
    .locals 5
    .param p1, "token"    # Landroid/os/IBinder;
    .param p2, "vis"    # I
    .param p3, "backDisposition"    # I

    .prologue
    const/4 v2, 0x1

    const/4 v1, 0x0

    .line 1936
    const/4 v3, 0x2

    if-eq p3, v3, :cond_0

    and-int/lit8 v3, p2, 0x2

    if-eqz v3, :cond_2

    :cond_0
    move v0, v2

    .line 1939
    .local v0, "altBack":Z
    :goto_0
    iget-object v4, p0, Lcom/android/systemui/statusbar/BaseStatusBar;->mCommandQueue:Lcom/android/systemui/statusbar/CommandQueue;

    if-eqz v0, :cond_3

    iget v3, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mNavigationIconHints:I

    or-int/lit8 v3, v3, 0x8

    :goto_1
    invoke-virtual {v4, v3}, Lcom/android/systemui/statusbar/CommandQueue;->setNavigationIconHints(I)V

    .line 1942
    iget-object v3, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    iget-object v3, v3, Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;->mQS:Lcom/android/systemui/statusbar/phone/QuickSettings;

    if-eqz v3, :cond_1

    iget-object v3, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    iget-object v3, v3, Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;->mQS:Lcom/android/systemui/statusbar/phone/QuickSettings;

    if-lez p2, :cond_4

    :goto_2
    invoke-virtual {v3, v2}, Lcom/android/systemui/statusbar/phone/QuickSettings;->setImeWindowStatus(Z)V

    .line 1943
    :cond_1
    return-void

    .end local v0    # "altBack":Z
    :cond_2
    move v0, v1

    .line 1936
    goto :goto_0

    .line 1939
    .restart local v0    # "altBack":Z
    :cond_3
    iget v3, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mNavigationIconHints:I

    and-int/lit8 v3, v3, -0x9

    goto :goto_1

    :cond_4
    move v2, v1

    .line 1942
    goto :goto_2
.end method

.method public setLightsOn(Z)V
    .locals 4

    .prologue
    const/4 v3, 0x1

    .line 1901
    const-string v0, "NokiaBaseStatusBar"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setLightsOn("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1902
    if-eqz p1, :cond_0

    .line 1903
    const/4 v0, 0x0

    invoke-virtual {p0, v0, v3}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->setSystemUiVisibility(II)V

    .line 1907
    :goto_0
    return-void

    .line 1905
    :cond_0
    invoke-virtual {p0, v3, v3}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->setSystemUiVisibility(II)V

    goto :goto_0
.end method

.method public setNavigationIconHints(I)V
    .locals 1
    .param p1, "hints"    # I

    .prologue
    .line 1812
    iget v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mNavigationIconHints:I

    if-ne p1, v0, :cond_1

    .line 1819
    :cond_0
    :goto_0
    return-void

    .line 1814
    :cond_1
    iput p1, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mNavigationIconHints:I

    .line 1816
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mNavigationBarView:Lcom/android/systemui/statusbar/phone/NavigationBarView;

    if-eqz v0, :cond_0

    .line 1817
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mNavigationBarView:Lcom/android/systemui/statusbar/phone/NavigationBarView;

    invoke-virtual {v0, p1}, Lcom/android/systemui/statusbar/phone/NavigationBarView;->setNavigationIconHints(I)V

    goto :goto_0
.end method

.method setNotificationIconVisibility(ZI)V
    .locals 4
    .param p1, "visible"    # Z
    .param p2, "anim"    # I

    .prologue
    .line 2259
    iget-object v2, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mNotificationIcons:Lcom/android/systemui/statusbar/phone/IconMerger;

    invoke-virtual {v2}, Landroid/view/View;->getVisibility()I

    move-result v0

    .line 2260
    .local v0, "old":I
    if-eqz p1, :cond_1

    const/4 v1, 0x0

    .line 2261
    .local v1, "v":I
    :goto_0
    if-eq v0, v1, :cond_0

    .line 2262
    iget-object v2, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mNotificationIcons:Lcom/android/systemui/statusbar/phone/IconMerger;

    invoke-virtual {v2, v1}, Landroid/view/View;->setVisibility(I)V

    .line 2263
    iget-object v2, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mNotificationIcons:Lcom/android/systemui/statusbar/phone/IconMerger;

    const/4 v3, 0x0

    invoke-direct {p0, p2, v3}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->loadAnim(ILandroid/view/animation/Animation$AnimationListener;)Landroid/view/animation/Animation;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    .line 2265
    :cond_0
    return-void

    .line 2260
    .end local v1    # "v":I
    :cond_1
    const/4 v1, 0x4

    goto :goto_0
.end method

.method public setPile(Lcom/android/systemui/statusbar/policy/NotificationRowLayout;)V
    .locals 0
    .param p1, "pile"    # Lcom/android/systemui/statusbar/policy/NotificationRowLayout;

    .prologue
    .line 356
    iput-object p1, p0, Lcom/android/systemui/statusbar/BaseStatusBar;->mPile:Lcom/android/systemui/statusbar/policy/NotificationRowLayout;

    .line 357
    return-void
.end method

.method public setSystemUiVisibility(II)V
    .locals 6
    .param p1, "vis"    # I
    .param p2, "mask"    # I

    .prologue
    .line 1823
    iget v3, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mSystemUiVisibility:I

    .line 1824
    .local v3, "oldVal":I
    xor-int/lit8 v4, p2, -0x1

    and-int/2addr v4, v3

    and-int v5, p1, p2

    or-int v2, v4, v5

    .line 1825
    .local v2, "newVal":I
    xor-int v0, v2, v3

    .line 1827
    .local v0, "diff":I
    if-eqz v0, :cond_3

    .line 1828
    iput v2, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mSystemUiVisibility:I

    .line 1830
    and-int/lit8 v4, v0, 0x1

    if-eqz v4, :cond_2

    .line 1831
    and-int/lit8 v4, p1, 0x1

    if-eqz v4, :cond_4

    const/4 v1, 0x1

    .line 1832
    .local v1, "lightsOut":Z
    :goto_0
    if-eqz v1, :cond_0

    .line 1833
    invoke-virtual {p0}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->animateCollapsePanels()V

    .line 1834
    iget-boolean v4, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mTicking:Z

    if-eqz v4, :cond_0

    .line 1835
    invoke-virtual {p0}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->haltTicker()V

    .line 1839
    :cond_0
    iget-object v4, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mNavigationBarView:Lcom/android/systemui/statusbar/phone/NavigationBarView;

    if-eqz v4, :cond_1

    .line 1840
    iget-object v4, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mNavigationBarView:Lcom/android/systemui/statusbar/phone/NavigationBarView;

    invoke-virtual {v4, v1}, Lcom/android/systemui/statusbar/phone/NavigationBarView;->setLowProfile(Z)V

    .line 1843
    :cond_1
    invoke-direct {p0, v1}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->setStatusBarLowProfile(Z)V

    .line 1846
    .end local v1    # "lightsOut":Z
    :cond_2
    invoke-direct {p0}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->notifyUiVisibilityChanged()V

    .line 1848
    :cond_3
    return-void

    .line 1831
    :cond_4
    const/4 v1, 0x0

    goto :goto_0
.end method

.method public setVisibilityWhenDone(Landroid/animation/Animator;Landroid/view/View;I)Landroid/animation/Animator;
    .locals 1
    .param p1, "a"    # Landroid/animation/Animator;
    .param p2, "v"    # Landroid/view/View;
    .param p3, "vis"    # I

    .prologue
    .line 1414
    new-instance v0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar$17;

    invoke-direct {v0, p0, p2, p3}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar$17;-><init>(Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;Landroid/view/View;I)V

    invoke-virtual {p1, v0}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 1420
    return-object p1
.end method

.method protected shouldDisableNavbarGestures()Z
    .locals 2

    .prologue
    .line 2553
    invoke-virtual {p0}, Lcom/android/systemui/statusbar/BaseStatusBar;->isDeviceProvisioned()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mExpandedVisible:Z

    if-nez v0, :cond_0

    iget v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mDisabled:I

    const/high16 v1, 0x2000000

    and-int/2addr v0, v1

    if-eqz v0, :cond_1

    :cond_0
    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public showCling()V
    .locals 5

    .prologue
    const/4 v2, 0x1

    .line 1720
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mStatusBarWindow:Lcom/android/systemui/statusbar/phone/NokiaStatusBarWindowView;

    const v1, 0x7f070005

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewStub;

    .line 1721
    if-nez v0, :cond_0

    .line 1722
    iput-boolean v2, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mClingShown:Z

    .line 1761
    :goto_0
    return-void

    .line 1726
    :cond_0
    iput-boolean v2, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mSuppressStatusBarDrags:Z

    .line 1728
    iget-object v1, p0, Lcom/android/systemui/statusbar/BaseStatusBar;->mHandler:Lcom/android/systemui/statusbar/BaseStatusBar$H;

    new-instance v2, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar$21;

    invoke-direct {v2, p0, v0}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar$21;-><init>(Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;Landroid/view/ViewStub;)V

    const-wide/16 v3, 0x1f4

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1760
    invoke-virtual {p0}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->animateExpandNotificationsPanel()V

    goto :goto_0
.end method

.method public showClock(Z)V
    .locals 2

    .prologue
    .line 1172
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mStatusBarView:Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBarView;

    if-nez v0, :cond_1

    .line 1177
    :cond_0
    :goto_0
    return-void

    .line 1173
    :cond_1
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mStatusBarView:Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBarView;

    const v1, 0x7f07003f

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 1174
    if-eqz v1, :cond_0

    .line 1175
    if-eqz p1, :cond_2

    const/4 v0, 0x0

    :goto_1
    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    :cond_2
    const/16 v0, 0x8

    goto :goto_1
.end method

.method public showSearchPanel()V
    .locals 3

    .prologue
    .line 601
    invoke-super {p0}, Lcom/android/systemui/statusbar/BaseStatusBar;->showSearchPanel()V

    .line 602
    iget-object v1, p0, Lcom/android/systemui/statusbar/BaseStatusBar;->mHandler:Lcom/android/systemui/statusbar/BaseStatusBar$H;

    iget-object v2, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mShowSearchPanel:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 605
    iget-object v1, p0, Lcom/android/systemui/statusbar/BaseStatusBar;->mSearchPanelView:Lcom/android/systemui/SearchPanelView;

    iget v2, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mSystemUiVisibility:I

    invoke-virtual {v1, v2}, Landroid/view/View;->setSystemUiVisibility(I)V

    .line 607
    iget-object v1, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mNavigationBarView:Lcom/android/systemui/statusbar/phone/NavigationBarView;

    if-eqz v1, :cond_0

    .line 608
    iget-object v1, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mNavigationBarView:Lcom/android/systemui/statusbar/phone/NavigationBarView;

    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager$LayoutParams;

    .line 610
    .local v0, "lp":Landroid/view/WindowManager$LayoutParams;
    iget v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    and-int/lit8 v1, v1, -0x21

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    .line 611
    iget-object v1, p0, Lcom/android/systemui/statusbar/BaseStatusBar;->mWindowManager:Landroid/view/WindowManager;

    iget-object v2, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mNavigationBarView:Lcom/android/systemui/statusbar/phone/NavigationBarView;

    invoke-interface {v1, v2, v0}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 613
    .end local v0    # "lp":Landroid/view/WindowManager$LayoutParams;
    :cond_0
    return-void
.end method

.method public start(Landroid/animation/Animator;)Landroid/animation/Animator;
    .locals 0
    .param p1, "a"    # Landroid/animation/Animator;

    .prologue
    .line 1434
    invoke-virtual {p1}, Landroid/animation/Animator;->start()V

    .line 1435
    return-object p1
.end method

.method public start()V
    .locals 2

    .prologue
    .line 338
    const-string v0, "dreams"

    invoke-static {v0}, Landroid/os/ServiceManager;->checkService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/service/dreams/IDreamManager$Stub;->asInterface(Landroid/os/IBinder;)Landroid/service/dreams/IDreamManager;

    move-result-object v0

    iput-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mDreamManager:Landroid/service/dreams/IDreamManager;

    .line 341
    invoke-direct {p0}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->initializeControllers()V

    .line 343
    invoke-super {p0}, Lcom/android/systemui/statusbar/BaseStatusBar;->start()V

    .line 345
    invoke-direct {p0}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->addNavigationBar()V

    .line 352
    new-instance v0, Lcom/android/systemui/statusbar/phone/PhoneStatusBarPolicy;

    iget-object v1, p0, Lcom/android/systemui/SystemUI;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/android/systemui/statusbar/phone/PhoneStatusBarPolicy;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mIconPolicy:Lcom/android/systemui/statusbar/phone/PhoneStatusBarPolicy;

    .line 353
    return-void
.end method

.method public startActivityDismissingKeyguard(Landroid/content/Intent;Z)V
    .locals 3

    .prologue
    .line 2315
    if-eqz p2, :cond_0

    invoke-virtual {p0}, Lcom/android/systemui/statusbar/BaseStatusBar;->isDeviceProvisioned()Z

    move-result v0

    if-nez v0, :cond_0

    .line 2324
    :goto_0
    return-void

    .line 2318
    :cond_0
    :try_start_0
    invoke-static {}, Landroid/app/ActivityManagerNative;->getDefault()Landroid/app/IActivityManager;

    move-result-object v0

    invoke-interface {v0}, Landroid/app/IActivityManager;->dismissKeyguardOnNextActivity()V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 2321
    :goto_1
    const/high16 v0, 0x14000000

    invoke-virtual {p1, v0}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 2322
    iget-object v0, p0, Lcom/android/systemui/SystemUI;->mContext:Landroid/content/Context;

    new-instance v1, Landroid/os/UserHandle;

    const/4 v2, -0x2

    invoke-direct {v1, v2}, Landroid/os/UserHandle;-><init>(I)V

    invoke-virtual {v0, p1, v1}, Landroid/content/Context;->startActivityAsUser(Landroid/content/Intent;Landroid/os/UserHandle;)V

    .line 2323
    invoke-virtual {p0}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->animateCollapsePanels()V

    goto :goto_0

    .line 2319
    :catch_0
    move-exception v0

    goto :goto_1
.end method

.method public startDelay(ILandroid/animation/Animator;)Landroid/animation/Animator;
    .locals 2
    .param p1, "d"    # I
    .param p2, "a"    # Landroid/animation/Animator;

    .prologue
    .line 1429
    int-to-long v0, p1

    invoke-virtual {p2, v0, v1}, Landroid/animation/Animator;->setStartDelay(J)V

    .line 1430
    return-object p2
.end method

.method public switchToSettings()V
    .locals 5

    .prologue
    const/4 v4, 0x0

    const/high16 v3, 0x3f800000    # 1.0f

    const/16 v2, 0x8

    .line 1527
    iget-boolean v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mUserSetup:Z

    if-nez v0, :cond_0

    .line 1537
    :goto_0
    return-void

    .line 1529
    :cond_0
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    iget-object v0, v0, Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;->mFlipSettingsView:Landroid/view/View;

    invoke-virtual {v0, v3}, Landroid/view/View;->setScaleX(F)V

    .line 1530
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    iget-object v0, v0, Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;->mFlipSettingsView:Landroid/view/View;

    invoke-virtual {v0, v4}, Landroid/view/View;->setVisibility(I)V

    .line 1531
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    iget-object v0, v0, Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;->mSettingsButton:Landroid/widget/ImageView;

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 1532
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    iget-object v0, v0, Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;->mScrollView:Landroid/widget/ScrollView;

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 1533
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    iget-object v0, v0, Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;->mScrollView:Landroid/widget/ScrollView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setScaleX(F)V

    .line 1534
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    iget-object v0, v0, Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;->mNotificationButton:Landroid/widget/ImageView;

    invoke-virtual {v0, v4}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 1535
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    iget-object v0, v0, Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;->mNotificationButton:Landroid/widget/ImageView;

    invoke-virtual {v0, v3}, Landroid/view/View;->setAlpha(F)V

    .line 1536
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    iget-object v0, v0, Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;->mClearButton:Landroid/view/View;

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0
.end method

.method protected tick(Landroid/os/IBinder;Landroid/service/notification/StatusBarNotification;Z)V
    .locals 0
    .param p1, "key"    # Landroid/os/IBinder;
    .param p2, "n"    # Landroid/service/notification/StatusBarNotification;
    .param p3, "firstTime"    # Z

    .prologue
    .line 1951
    return-void
.end method

.method public topAppWindowChanged(Z)V
    .locals 1
    .param p1, "showMenu"    # Z

    .prologue
    .line 1921
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mLegacyMenuIndicator:Landroid/widget/ImageView;

    if-eqz v0, :cond_0

    .line 1922
    iput-boolean p1, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mLegacyMenuIndicatorNeeded:Z

    .line 1923
    invoke-direct {p0}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->updateLegacyMenuIndicator()V

    .line 1926
    :cond_0
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mNavigationBarView:Lcom/android/systemui/statusbar/phone/NavigationBarView;

    if-eqz v0, :cond_1

    .line 1927
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mNavigationBarView:Lcom/android/systemui/statusbar/phone/NavigationBarView;

    invoke-virtual {v0, p1}, Lcom/android/systemui/statusbar/phone/NavigationBarView;->setMenuVisibility(Z)V

    .line 1931
    :cond_1
    if-eqz p1, :cond_2

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->setLightsOn(Z)V

    .line 1932
    :cond_2
    return-void
.end method

.method protected updateCarrierLabelVisibility(Z)V
    .locals 7
    .param p1, "force"    # Z

    .prologue
    const/4 v2, 0x1

    const/4 v3, 0x0

    .line 1055
    iget-boolean v4, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mShowCarrierInPanel:Z

    if-nez v4, :cond_1

    .line 1102
    :cond_0
    :goto_0
    return-void

    .line 1063
    :cond_1
    iget-object v4, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mEmergencyCallLabel:Landroid/widget/TextView;

    if-eqz v4, :cond_5

    move v0, v2

    .line 1065
    .local v0, "emergencyCallsShownElsewhere":Z
    :goto_1
    invoke-static {}, Landroid/telephony/MSimTelephonyManager;->getDefault()Landroid/telephony/MSimTelephonyManager;

    move-result-object v4

    invoke-virtual {v4}, Landroid/telephony/MSimTelephonyManager;->isMultiSimEnabled()Z

    move-result v4

    if-eqz v4, :cond_7

    .line 1066
    if-eqz v0, :cond_2

    iget-object v4, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mMSimNetworkController:Lcom/android/systemui/statusbar/policy/MSimNetworkController;

    invoke-virtual {v4}, Lcom/android/systemui/statusbar/policy/NetworkController;->isEmergencyOnly()Z

    move-result v4

    if-nez v4, :cond_6

    :cond_2
    iget-object v4, p0, Lcom/android/systemui/statusbar/BaseStatusBar;->mPile:Lcom/android/systemui/statusbar/policy/NotificationRowLayout;

    invoke-virtual {v4}, Landroid/view/View;->getHeight()I

    move-result v4

    iget-object v5, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    invoke-virtual {v5}, Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;->getNotificationPanel()Lcom/android/systemui/statusbar/phone/NokiaNotificationPanelView;

    move-result-object v5

    invoke-virtual {v5}, Landroid/view/View;->getHeight()I

    move-result v5

    iget v6, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mCarrierLabelHeight:I

    sub-int/2addr v5, v6

    iget v6, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mNotificationHeaderHeight:I

    sub-int/2addr v5, v6

    if-ge v4, v5, :cond_6

    iget-object v4, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    iget-object v4, v4, Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;->mScrollView:Landroid/widget/ScrollView;

    invoke-virtual {v4}, Landroid/view/View;->getVisibility()I

    move-result v4

    if-nez v4, :cond_6

    move v1, v2

    .line 1077
    .local v1, "makeVisible":Z
    :goto_2
    if-nez p1, :cond_3

    iget-boolean v2, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mCarrierLabelVisible:Z

    if-eq v2, v1, :cond_0

    .line 1078
    :cond_3
    iput-boolean v1, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mCarrierLabelVisible:Z

    .line 1082
    iget-object v2, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mCarrierLabel:Landroid/widget/TextView;

    invoke-virtual {v2}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 1083
    if-eqz v1, :cond_4

    .line 1084
    iget-object v2, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mCarrierLabel:Landroid/widget/TextView;

    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V

    .line 1086
    :cond_4
    iget-object v2, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mCarrierLabel:Landroid/widget/TextView;

    invoke-virtual {v2}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v3

    if-eqz v1, :cond_a

    const/high16 v2, 0x3f800000    # 1.0f

    :goto_3
    invoke-virtual {v3, v2}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    const-wide/16 v3, 0x96

    invoke-virtual {v2, v3, v4}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v3

    if-eqz v1, :cond_b

    const/4 v2, 0x0

    :goto_4
    invoke-virtual {v3, v2}, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/ViewPropertyAnimator;->start()V

    goto :goto_0

    .end local v0    # "emergencyCallsShownElsewhere":Z
    .end local v1    # "makeVisible":Z
    :cond_5
    move v0, v3

    .line 1063
    goto :goto_1

    .restart local v0    # "emergencyCallsShownElsewhere":Z
    :cond_6
    move v1, v3

    .line 1066
    goto :goto_2

    .line 1071
    :cond_7
    if-eqz v0, :cond_8

    iget-object v4, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mNetworkController:Lcom/android/systemui/statusbar/policy/NetworkController;

    invoke-virtual {v4}, Lcom/android/systemui/statusbar/policy/NetworkController;->isEmergencyOnly()Z

    move-result v4

    if-nez v4, :cond_9

    :cond_8
    iget-object v4, p0, Lcom/android/systemui/statusbar/BaseStatusBar;->mPile:Lcom/android/systemui/statusbar/policy/NotificationRowLayout;

    invoke-virtual {v4}, Landroid/view/View;->getHeight()I

    move-result v4

    iget-object v5, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    invoke-virtual {v5}, Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;->getNotificationPanel()Lcom/android/systemui/statusbar/phone/NokiaNotificationPanelView;

    move-result-object v5

    invoke-virtual {v5}, Landroid/view/View;->getHeight()I

    move-result v5

    iget v6, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mCarrierLabelHeight:I

    sub-int/2addr v5, v6

    iget v6, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mNotificationHeaderHeight:I

    sub-int/2addr v5, v6

    if-ge v4, v5, :cond_9

    iget-object v4, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    iget-object v4, v4, Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;->mScrollView:Landroid/widget/ScrollView;

    invoke-virtual {v4}, Landroid/view/View;->getVisibility()I

    move-result v4

    if-nez v4, :cond_9

    move v1, v2

    .restart local v1    # "makeVisible":Z
    :goto_5
    goto :goto_2

    .end local v1    # "makeVisible":Z
    :cond_9
    move v1, v3

    goto :goto_5

    .line 1086
    .restart local v1    # "makeVisible":Z
    :cond_a
    const/4 v2, 0x0

    goto :goto_3

    :cond_b
    new-instance v2, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar$12;

    invoke-direct {v2, p0}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar$12;-><init>(Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;)V

    goto :goto_4
.end method

.method updateDisplaySize()V
    .locals 2

    .prologue
    .line 2307
    iget-object v0, p0, Lcom/android/systemui/statusbar/BaseStatusBar;->mDisplay:Landroid/view/Display;

    iget-object v1, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mDisplayMetrics:Landroid/util/DisplayMetrics;

    invoke-virtual {v0, v1}, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V

    .line 2312
    return-void
.end method

.method public updateExpandedViewPos(I)V
    .locals 5
    .param p1, "thingy"    # I

    .prologue
    .line 2283
    iget-object v3, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    invoke-virtual {v3}, Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;->getNotificationPanel()Lcom/android/systemui/statusbar/phone/NokiaNotificationPanelView;

    move-result-object v1

    .line 2284
    .local v1, "notificationPanel":Lcom/android/systemui/statusbar/phone/NokiaNotificationPanelView;
    iget-object v3, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    invoke-virtual {v3}, Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;->getSettingsPanel()Lcom/android/systemui/statusbar/phone/SettingsPanelView;

    move-result-object v2

    .line 2287
    .local v2, "settingsPanel":Lcom/android/systemui/statusbar/phone/SettingsPanelView;
    iget v3, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mNotificationPanelMinHeightFrac:F

    iget-object v4, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mCurrentDisplaySize:Landroid/graphics/Point;

    iget v4, v4, Landroid/graphics/Point;->y:I

    int-to-float v4, v4

    mul-float/2addr v3, v4

    float-to-int v3, v3

    invoke-virtual {v1, v3}, Landroid/view/View;->setMinimumHeight(I)V

    .line 2290
    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    .line 2291
    .local v0, "lp":Landroid/widget/FrameLayout$LayoutParams;
    iget v3, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mNotificationPanelGravity:I

    iput v3, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 2292
    iget v3, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mNotificationPanelMarginPx:I

    invoke-virtual {v0, v3}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginStart(I)V

    .line 2293
    invoke-virtual {v1, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 2295
    if-eqz v2, :cond_0

    .line 2296
    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .end local v0    # "lp":Landroid/widget/FrameLayout$LayoutParams;
    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    .line 2297
    .restart local v0    # "lp":Landroid/widget/FrameLayout$LayoutParams;
    iget v3, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mSettingsPanelGravity:I

    iput v3, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 2298
    iget v3, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mNotificationPanelMarginPx:I

    invoke-virtual {v0, v3}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    .line 2299
    invoke-virtual {v2, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 2302
    :cond_0
    const/4 v3, 0x0

    invoke-virtual {p0, v3}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->updateCarrierLabelVisibility(Z)V

    .line 2303
    return-void
.end method

.method public updateIcon(Ljava/lang/String;IILcom/android/internal/statusbar/StatusBarIcon;Lcom/android/internal/statusbar/StatusBarIcon;)V
    .locals 2
    .param p1, "slot"    # Ljava/lang/String;
    .param p2, "index"    # I
    .param p3, "viewIndex"    # I
    .param p4, "old"    # Lcom/android/internal/statusbar/StatusBarIcon;
    .param p5, "icon"    # Lcom/android/internal/statusbar/StatusBarIcon;

    .prologue
    .line 805
    iget-object v1, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mStatusIcons:Landroid/widget/LinearLayout;

    invoke-virtual {v1, p3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/systemui/statusbar/StatusBarIconView;

    .line 806
    .local v0, "view":Lcom/android/systemui/statusbar/StatusBarIconView;
    invoke-virtual {v0, p5}, Lcom/android/systemui/statusbar/StatusBarIconView;->set(Lcom/android/internal/statusbar/StatusBarIcon;)Z

    .line 807
    return-void
.end method

.method protected updateNotificationIcons()V
    .locals 17

    .prologue
    .line 987
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mNotificationIcons:Lcom/android/systemui/statusbar/phone/IconMerger;

    if-nez v15, :cond_1

    .line 1052
    :cond_0
    return-void

    .line 989
    :cond_1
    invoke-direct/range {p0 .. p0}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->loadNotificationShade()V

    .line 991
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    move-object/from16 v0, p0

    iget v15, v0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mIconSize:I

    move-object/from16 v0, p0

    iget v0, v0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mIconHPadding:I

    move/from16 v16, v0

    mul-int/lit8 v16, v16, 0x2

    add-int v15, v15, v16

    move-object/from16 v0, p0

    iget v0, v0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mNaturalBarHeight:I

    move/from16 v16, v0

    move/from16 v0, v16

    invoke-direct {v9, v15, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 994
    .local v9, "params":Landroid/widget/LinearLayout$LayoutParams;
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/android/systemui/statusbar/BaseStatusBar;->mNotificationData:Lcom/android/systemui/statusbar/NotificationData;

    invoke-virtual {v15}, Lcom/android/systemui/statusbar/NotificationData;->size()I

    move-result v1

    .line 1000
    .local v1, "N":I
    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13}, Ljava/util/ArrayList;-><init>()V

    .line 1002
    .local v13, "toShow":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/View;>;"
    invoke-virtual/range {p0 .. p0}, Lcom/android/systemui/statusbar/BaseStatusBar;->isDeviceProvisioned()Z

    move-result v10

    .line 1004
    .local v10, "provisioned":Z
    const/4 v5, 0x0

    .local v5, "i":I
    :goto_0
    if-ge v5, v1, :cond_7

    .line 1005
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/android/systemui/statusbar/BaseStatusBar;->mNotificationData:Lcom/android/systemui/statusbar/NotificationData;

    sub-int v16, v1, v5

    add-int/lit8 v16, v16, -0x1

    invoke-virtual/range {v15 .. v16}, Lcom/android/systemui/statusbar/NotificationData;->get(I)Lcom/android/systemui/statusbar/NotificationData$Entry;

    move-result-object v4

    .line 1006
    .local v4, "ent":Lcom/android/systemui/statusbar/NotificationData$Entry;
    if-eqz v10, :cond_2

    iget-object v15, v4, Lcom/android/systemui/statusbar/NotificationData$Entry;->notification:Landroid/service/notification/StatusBarNotification;

    invoke-virtual {v15}, Landroid/service/notification/StatusBarNotification;->getScore()I

    move-result v15

    const/16 v16, -0xa

    move/from16 v0, v16

    if-ge v15, v0, :cond_4

    :cond_2
    iget-object v15, v4, Lcom/android/systemui/statusbar/NotificationData$Entry;->notification:Landroid/service/notification/StatusBarNotification;

    move-object/from16 v0, p0

    invoke-virtual {v0, v15}, Lcom/android/systemui/statusbar/BaseStatusBar;->showNotificationEvenIfUnprovisioned(Landroid/service/notification/StatusBarNotification;)Z

    move-result v15

    if-nez v15, :cond_4

    .line 1004
    :cond_3
    :goto_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 1008
    :cond_4
    iget-object v15, v4, Lcom/android/systemui/statusbar/NotificationData$Entry;->notification:Landroid/service/notification/StatusBarNotification;

    move-object/from16 v0, p0

    invoke-virtual {v0, v15}, Lcom/android/systemui/statusbar/BaseStatusBar;->notificationIsForCurrentUser(Landroid/service/notification/StatusBarNotification;)Z

    move-result v15

    if-eqz v15, :cond_3

    .line 1010
    const/4 v2, 0x1

    .line 1011
    .local v2, "addIcon":Z
    invoke-virtual {v13}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v15

    if-nez v15, :cond_5

    .line 1013
    const/4 v7, 0x0

    .local v7, "j":I
    :goto_2
    invoke-virtual {v13}, Ljava/util/ArrayList;->size()I

    move-result v15

    if-ge v7, v15, :cond_5

    .line 1014
    invoke-virtual {v13, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/android/systemui/statusbar/StatusBarIconView;

    .line 1020
    .local v8, "listItem":Lcom/android/systemui/statusbar/StatusBarIconView;
    invoke-virtual {v8}, Lcom/android/systemui/statusbar/StatusBarIconView;->getStatusBarIcon()Lcom/android/internal/statusbar/StatusBarIcon;

    move-result-object v15

    iget-object v15, v15, Lcom/android/internal/statusbar/StatusBarIcon;->iconPackage:Ljava/lang/String;

    iget-object v0, v4, Lcom/android/systemui/statusbar/NotificationData$Entry;->icon:Lcom/android/systemui/statusbar/StatusBarIconView;

    move-object/from16 v16, v0

    invoke-virtual/range {v16 .. v16}, Lcom/android/systemui/statusbar/StatusBarIconView;->getStatusBarIcon()Lcom/android/internal/statusbar/StatusBarIcon;

    move-result-object v16

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/android/internal/statusbar/StatusBarIcon;->iconPackage:Ljava/lang/String;

    move-object/from16 v16, v0

    invoke-virtual/range {v15 .. v16}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v15

    if-eqz v15, :cond_6

    invoke-virtual {v8}, Lcom/android/systemui/statusbar/StatusBarIconView;->getStatusBarIcon()Lcom/android/internal/statusbar/StatusBarIcon;

    move-result-object v15

    iget v15, v15, Lcom/android/internal/statusbar/StatusBarIcon;->iconId:I

    iget-object v0, v4, Lcom/android/systemui/statusbar/NotificationData$Entry;->icon:Lcom/android/systemui/statusbar/StatusBarIconView;

    move-object/from16 v16, v0

    invoke-virtual/range {v16 .. v16}, Lcom/android/systemui/statusbar/StatusBarIconView;->getStatusBarIcon()Lcom/android/internal/statusbar/StatusBarIcon;

    move-result-object v16

    move-object/from16 v0, v16

    iget v0, v0, Lcom/android/internal/statusbar/StatusBarIcon;->iconId:I

    move/from16 v16, v0

    move/from16 v0, v16

    if-ne v15, v0, :cond_6

    .line 1023
    const/4 v2, 0x0

    .line 1029
    .end local v7    # "j":I
    .end local v8    # "listItem":Lcom/android/systemui/statusbar/StatusBarIconView;
    :cond_5
    if-eqz v2, :cond_3

    .line 1030
    iget-object v15, v4, Lcom/android/systemui/statusbar/NotificationData$Entry;->icon:Lcom/android/systemui/statusbar/StatusBarIconView;

    invoke-virtual {v13, v15}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 1013
    .restart local v7    # "j":I
    .restart local v8    # "listItem":Lcom/android/systemui/statusbar/StatusBarIconView;
    :cond_6
    add-int/lit8 v7, v7, 0x1

    goto :goto_2

    .line 1034
    .end local v2    # "addIcon":Z
    .end local v4    # "ent":Lcom/android/systemui/statusbar/NotificationData$Entry;
    .end local v7    # "j":I
    .end local v8    # "listItem":Lcom/android/systemui/statusbar/StatusBarIconView;
    :cond_7
    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    .line 1035
    .local v12, "toRemove":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/View;>;"
    const/4 v5, 0x0

    :goto_3
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mNotificationIcons:Lcom/android/systemui/statusbar/phone/IconMerger;

    invoke-virtual {v15}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v15

    if-ge v5, v15, :cond_9

    .line 1036
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mNotificationIcons:Lcom/android/systemui/statusbar/phone/IconMerger;

    invoke-virtual {v15, v5}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 1037
    .local v3, "child":Landroid/view/View;
    invoke-virtual {v13, v3}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v15

    if-nez v15, :cond_8

    .line 1038
    invoke-virtual {v12, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1035
    :cond_8
    add-int/lit8 v5, v5, 0x1

    goto :goto_3

    .line 1042
    .end local v3    # "child":Landroid/view/View;
    :cond_9
    invoke-virtual {v12}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v6

    .local v6, "i$":Ljava/util/Iterator;
    :goto_4
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-eqz v15, :cond_a

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Landroid/view/View;

    .line 1043
    .local v11, "remove":Landroid/view/View;
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mNotificationIcons:Lcom/android/systemui/statusbar/phone/IconMerger;

    invoke-virtual {v15, v11}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    goto :goto_4

    .line 1046
    .end local v11    # "remove":Landroid/view/View;
    :cond_a
    const/4 v5, 0x0

    :goto_5
    invoke-virtual {v13}, Ljava/util/ArrayList;->size()I

    move-result v15

    if-ge v5, v15, :cond_0

    .line 1047
    invoke-virtual {v13, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Landroid/view/View;

    .line 1048
    .local v14, "v":Landroid/view/View;
    invoke-virtual {v14}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v15

    if-nez v15, :cond_b

    .line 1049
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mNotificationIcons:Lcom/android/systemui/statusbar/phone/IconMerger;

    invoke-virtual {v15, v14, v5, v9}, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 1046
    :cond_b
    add-int/lit8 v5, v5, 0x1

    goto :goto_5
.end method

.method updateResources()V
    .locals 3

    .prologue
    .line 2422
    iget-object v1, p0, Lcom/android/systemui/SystemUI;->mContext:Landroid/content/Context;

    .line 2423
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 2425
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    iget-object v0, v0, Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;->mClearButton:Landroid/view/View;

    instance-of v0, v0, Landroid/widget/TextView;

    if-eqz v0, :cond_0

    .line 2426
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    iget-object v0, v0, Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;->mClearButton:Landroid/view/View;

    check-cast v0, Landroid/widget/TextView;

    const v2, 0x7f0a0005

    invoke-virtual {v1, v2}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2430
    :cond_0
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    iget-object v0, v0, Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;->mQS:Lcom/android/systemui/statusbar/phone/QuickSettings;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    iget-object v0, v0, Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;->mQS:Lcom/android/systemui/statusbar/phone/QuickSettings;

    invoke-virtual {v0}, Lcom/android/systemui/statusbar/phone/QuickSettings;->updateResources()V

    .line 2432
    :cond_1
    invoke-virtual {p0}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->loadDimens()V

    .line 2433
    return-void
.end method

.method public updateRtlProperties(I)V
    .locals 0
    .param p1, "layoutDirection"    # I

    .prologue
    .line 2592
    return-void
.end method

.method protected updateSearchPanel()V
    .locals 2

    .prologue
    .line 592
    invoke-super {p0}, Lcom/android/systemui/statusbar/BaseStatusBar;->updateSearchPanel()V

    .line 593
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mNavigationBarView:Lcom/android/systemui/statusbar/phone/NavigationBarView;

    if-eqz v0, :cond_0

    .line 594
    iget-object v0, p0, Lcom/android/systemui/statusbar/BaseStatusBar;->mSearchPanelView:Lcom/android/systemui/SearchPanelView;

    iget-object v1, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mNavigationBarView:Lcom/android/systemui/statusbar/phone/NavigationBarView;

    invoke-virtual {v0, v1}, Lcom/android/systemui/SearchPanelView;->setStatusBarView(Landroid/view/View;)V

    .line 595
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mNavigationBarView:Lcom/android/systemui/statusbar/phone/NavigationBarView;

    iget-object v1, p0, Lcom/android/systemui/statusbar/BaseStatusBar;->mSearchPanelView:Lcom/android/systemui/SearchPanelView;

    invoke-virtual {v0, v1}, Lcom/android/systemui/statusbar/phone/NavigationBarView;->setDelegateView(Landroid/view/View;)V

    .line 597
    :cond_0
    return-void
.end method

.method public userSwitched(I)V
    .locals 0
    .param p1, "newUserId"    # I

    .prologue
    .line 2379
    invoke-virtual {p0}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->animateCollapsePanels()V

    .line 2380
    invoke-virtual {p0}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->updateNotificationIcons()V

    .line 2381
    invoke-direct {p0}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->resetUserSetupObserver()V

    .line 2382
    return-void
.end method

.method vibrate()V
    .locals 3

    .prologue
    .line 2523
    iget-object v0, p0, Lcom/android/systemui/SystemUI;->mContext:Landroid/content/Context;

    const-string v1, "vibrator"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Vibrator;

    .line 2525
    const-wide/16 v1, 0xfa

    invoke-virtual {v0, v1, v2}, Landroid/os/Vibrator;->vibrate(J)V

    .line 2526
    return-void
.end method
