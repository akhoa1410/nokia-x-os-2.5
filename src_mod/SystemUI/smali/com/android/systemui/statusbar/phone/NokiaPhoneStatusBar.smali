.class public Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;
.super Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;
.source "NokiaPhoneStatusBar.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar$CallTimerRunnable;
    }
.end annotation


# instance fields
.field private mActivePanel:I

.field private mBrightnessController:Lcom/android/systemui/settings/BrightnessController;

.field private final mBroadcastReceiver:Landroid/content/BroadcastReceiver;

.field private mCallOngoing:Z

.field mCallingLayout:Landroid/widget/LinearLayout;

.field mCallingTimer:Landroid/widget/TextView;

.field private final mControlPanelOnClickListener:Landroid/view/View$OnTouchListener;

.field private mControlPanelTab:Landroid/widget/ImageView;

.field private final mControlPanelTabOnClickListener:Landroid/view/View$OnClickListener;

.field private mControlPanelView:Landroid/widget/FrameLayout;

.field private mCurrentLanguage:Ljava/lang/String;

.field private mCurrentOrientation:I

.field private final mHandlerOpn:Landroid/os/Handler;

.field private mLayoutDirection:I

.field private final mNotificationLabelOnClickListener:Landroid/view/View$OnClickListener;

.field private mNotificationsLabel:Landroid/widget/TextView;

.field private mNtfClearButton:Landroid/widget/TextView;

.field private final mNtfClearButtonListener:Landroid/view/View$OnClickListener;

.field private mOnGoingTime:J

.field public mOpenToToggles:Z

.field private mShowClearAll:Z

.field private mTimerCallback:Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar$CallTimerRunnable;


# direct methods
.method public constructor <init>()V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 99
    invoke-direct {p0}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;-><init>()V

    .line 76
    iput-boolean v1, p0, Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;->mOpenToToggles:Z

    .line 77
    iput-boolean v1, p0, Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;->mShowClearAll:Z

    .line 78
    iput v1, p0, Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;->mLayoutDirection:I

    .line 80
    const/4 v0, 0x1

    iput v0, p0, Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;->mCurrentOrientation:I

    .line 92
    invoke-virtual {p0}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->createHandler()Lcom/android/systemui/statusbar/BaseStatusBar$H;

    move-result-object v0

    iput-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;->mHandlerOpn:Landroid/os/Handler;

    .line 95
    iput-boolean v1, p0, Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;->mCallOngoing:Z

    .line 183
    new-instance v0, Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar$1;

    invoke-direct {v0, p0}, Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar$1;-><init>(Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;)V

    iput-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;->mNotificationLabelOnClickListener:Landroid/view/View$OnClickListener;

    .line 194
    new-instance v0, Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar$2;

    invoke-direct {v0, p0}, Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar$2;-><init>(Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;)V

    iput-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;->mControlPanelTabOnClickListener:Landroid/view/View$OnClickListener;

    .line 205
    new-instance v0, Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar$3;

    invoke-direct {v0, p0}, Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar$3;-><init>(Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;)V

    iput-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;->mNtfClearButtonListener:Landroid/view/View$OnClickListener;

    .line 297
    new-instance v0, Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar$4;

    invoke-direct {v0, p0}, Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar$4;-><init>(Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;)V

    iput-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;->mControlPanelOnClickListener:Landroid/view/View$OnTouchListener;

    .line 340
    new-instance v0, Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar$5;

    invoke-direct {v0, p0}, Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar$5;-><init>(Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;)V

    iput-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;->mBroadcastReceiver:Landroid/content/BroadcastReceiver;

    .line 101
    return-void
.end method

.method static synthetic access$100(Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;)I
    .locals 1
    .param p0, "x0"    # Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;

    .prologue
    .line 55
    iget v0, p0, Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;->mActivePanel:I

    return v0
.end method

.method static synthetic access$1000(Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;)Lcom/android/internal/statusbar/IStatusBarService;
    .locals 1
    .param p0, "x0"    # Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;

    .prologue
    .line 55
    iget-object v0, p0, Lcom/android/systemui/statusbar/BaseStatusBar;->mBarService:Lcom/android/internal/statusbar/IStatusBarService;

    return-object v0
.end method

.method static synthetic access$102(Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;I)I
    .locals 0
    .param p0, "x0"    # Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;
    .param p1, "x1"    # I

    .prologue
    .line 55
    iput p1, p0, Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;->mActivePanel:I

    return p1
.end method

.method static synthetic access$1100(Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;)Lcom/android/systemui/statusbar/policy/NotificationRowLayout;
    .locals 1
    .param p0, "x0"    # Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;

    .prologue
    .line 55
    iget-object v0, p0, Lcom/android/systemui/statusbar/BaseStatusBar;->mPile:Lcom/android/systemui/statusbar/policy/NotificationRowLayout;

    return-object v0
.end method

.method static synthetic access$1200(Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;)Lcom/android/systemui/statusbar/BaseStatusBar$H;
    .locals 1
    .param p0, "x0"    # Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;

    .prologue
    .line 55
    iget-object v0, p0, Lcom/android/systemui/statusbar/BaseStatusBar;->mHandler:Lcom/android/systemui/statusbar/BaseStatusBar$H;

    return-object v0
.end method

.method static synthetic access$1300(Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;)Lcom/android/systemui/statusbar/BaseStatusBar$H;
    .locals 1
    .param p0, "x0"    # Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;

    .prologue
    .line 55
    iget-object v0, p0, Lcom/android/systemui/statusbar/BaseStatusBar;->mHandler:Lcom/android/systemui/statusbar/BaseStatusBar$H;

    return-object v0
.end method

.method static synthetic access$1400(Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;)V
    .locals 0
    .param p0, "x0"    # Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;

    .prologue
    .line 55
    invoke-direct {p0}, Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;->updateTimer()V

    return-void
.end method

.method static synthetic access$200(Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;)V
    .locals 0
    .param p0, "x0"    # Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;

    .prologue
    .line 55
    invoke-direct {p0}, Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;->updateNotificationControlPanelControl()V

    return-void
.end method

.method static synthetic access$300(Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;)Lcom/android/systemui/statusbar/policy/NotificationRowLayout;
    .locals 1
    .param p0, "x0"    # Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;

    .prologue
    .line 55
    iget-object v0, p0, Lcom/android/systemui/statusbar/BaseStatusBar;->mPile:Lcom/android/systemui/statusbar/policy/NotificationRowLayout;

    return-object v0
.end method

.method static synthetic access$400(Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;)Lcom/android/systemui/statusbar/NotificationData;
    .locals 1
    .param p0, "x0"    # Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;

    .prologue
    .line 55
    iget-object v0, p0, Lcom/android/systemui/statusbar/BaseStatusBar;->mNotificationData:Lcom/android/systemui/statusbar/NotificationData;

    return-object v0
.end method

.method static synthetic access$500(Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;)Lcom/android/systemui/statusbar/policy/NotificationRowLayout;
    .locals 1
    .param p0, "x0"    # Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;

    .prologue
    .line 55
    iget-object v0, p0, Lcom/android/systemui/statusbar/BaseStatusBar;->mPile:Lcom/android/systemui/statusbar/policy/NotificationRowLayout;

    return-object v0
.end method

.method static synthetic access$600(Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;)Lcom/android/systemui/statusbar/policy/NotificationRowLayout;
    .locals 1
    .param p0, "x0"    # Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;

    .prologue
    .line 55
    iget-object v0, p0, Lcom/android/systemui/statusbar/BaseStatusBar;->mPile:Lcom/android/systemui/statusbar/policy/NotificationRowLayout;

    return-object v0
.end method

.method static synthetic access$700(Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;)Lcom/android/systemui/statusbar/policy/NotificationRowLayout;
    .locals 1
    .param p0, "x0"    # Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;

    .prologue
    .line 55
    iget-object v0, p0, Lcom/android/systemui/statusbar/BaseStatusBar;->mPile:Lcom/android/systemui/statusbar/policy/NotificationRowLayout;

    return-object v0
.end method

.method static synthetic access$800(Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;)Lcom/android/systemui/statusbar/policy/NotificationRowLayout;
    .locals 1
    .param p0, "x0"    # Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;

    .prologue
    .line 55
    iget-object v0, p0, Lcom/android/systemui/statusbar/BaseStatusBar;->mPile:Lcom/android/systemui/statusbar/policy/NotificationRowLayout;

    return-object v0
.end method

.method static synthetic access$900(Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;)Lcom/android/systemui/statusbar/policy/NotificationRowLayout;
    .locals 1
    .param p0, "x0"    # Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;

    .prologue
    .line 55
    iget-object v0, p0, Lcom/android/systemui/statusbar/BaseStatusBar;->mPile:Lcom/android/systemui/statusbar/policy/NotificationRowLayout;

    return-object v0
.end method

.method private updateNotificationControlPanelControl()V
    .locals 6

    .prologue
    const v5, 0x7f08000f

    const v4, 0x7f080008

    const/16 v2, 0x8

    const/4 v1, 0x0

    .line 309
    iget v0, p0, Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;->mActivePanel:I

    if-nez v0, :cond_1

    .line 311
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;->mNotificationsLabel:Landroid/widget/TextView;

    iget-object v3, p0, Lcom/android/systemui/SystemUI;->mContext:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getColor(I)I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/view/View;->setBackgroundColor(I)V

    .line 312
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;->mNotificationsLabel:Landroid/widget/TextView;

    iget-object v3, p0, Lcom/android/systemui/SystemUI;->mContext:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f08000d

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getColor(I)I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 313
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;->mNotificationsLabel:Landroid/widget/TextView;

    iget-object v3, p0, Lcom/android/systemui/SystemUI;->mContext:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f0c005a

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v3

    invoke-virtual {v0, v3, v1, v1, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 314
    iget-object v3, p0, Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;->mNtfClearButton:Landroid/widget/TextView;

    iget-boolean v0, p0, Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;->mShowClearAll:Z

    if-eqz v0, :cond_0

    move v0, v1

    :goto_0
    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 315
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;->mControlPanelTab:Landroid/widget/ImageView;

    iget-object v3, p0, Lcom/android/systemui/SystemUI;->mContext:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v5}, Landroid/content/res/Resources;->getColor(I)I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/view/View;->setBackgroundColor(I)V

    .line 316
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;->mControlPanelTab:Landroid/widget/ImageView;

    const v3, 0x7f020103

    invoke-virtual {v0, v3}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 318
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    iget-object v0, v0, Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;->mScrollView:Landroid/widget/ScrollView;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 319
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;->mControlPanelView:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 338
    :goto_1
    return-void

    :cond_0
    move v0, v2

    .line 314
    goto :goto_0

    .line 322
    :cond_1
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;->mControlPanelTab:Landroid/widget/ImageView;

    iget-object v3, p0, Lcom/android/systemui/SystemUI;->mContext:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getColor(I)I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/view/View;->setBackgroundColor(I)V

    .line 323
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;->mControlPanelTab:Landroid/widget/ImageView;

    const v3, 0x7f020101

    invoke-virtual {v0, v3}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 324
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;->mNotificationsLabel:Landroid/widget/TextView;

    iget-object v3, p0, Lcom/android/systemui/SystemUI;->mContext:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v5}, Landroid/content/res/Resources;->getColor(I)I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/view/View;->setBackgroundColor(I)V

    .line 325
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;->mNotificationsLabel:Landroid/widget/TextView;

    iget-object v3, p0, Lcom/android/systemui/SystemUI;->mContext:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f08001e

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getColorStateList(I)Landroid/content/res/ColorStateList;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTextColor(Landroid/content/res/ColorStateList;)V

    .line 326
    iget v0, p0, Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;->mLayoutDirection:I

    const/4 v3, 0x1

    if-ne v0, v3, :cond_2

    .line 327
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;->mNotificationsLabel:Landroid/widget/TextView;

    iget-object v3, p0, Lcom/android/systemui/SystemUI;->mContext:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f0c005b

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v3

    invoke-virtual {v0, v3, v1, v1, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 329
    :cond_2
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;->mNtfClearButton:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 331
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    iget-object v0, v0, Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;->mScrollView:Landroid/widget/ScrollView;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 332
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;->mControlPanelView:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 333
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    invoke-virtual {v0}, Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;->getSingleSimPanelView()Lcom/android/systemui/statusbar/phone/NokiaSingleSimPanelView;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 334
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    invoke-virtual {v0}, Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;->getSingleSimPanelView()Lcom/android/systemui/statusbar/phone/NokiaSingleSimPanelView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/systemui/statusbar/phone/NokiaSingleSimPanelView;->panelActive()V

    .line 336
    :cond_3
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    invoke-virtual {v0}, Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;->getDualSimControlPanel()Lcom/android/systemui/statusbar/phone/DualSimControlPanel;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/systemui/statusbar/phone/DualSimControlPanel;->controlPanelActive()V

    goto :goto_1
.end method

.method private updateTimer()V
    .locals 8

    .prologue
    const-wide/16 v6, 0x3e8

    .line 565
    iget-object v2, p0, Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;->mHandlerOpn:Landroid/os/Handler;

    iget-object v3, p0, Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;->mTimerCallback:Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar$CallTimerRunnable;

    invoke-virtual {v2, v3}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 566
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iget-wide v4, p0, Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;->mOnGoingTime:J

    sub-long/2addr v2, v4

    div-long v0, v2, v6

    .line 567
    .local v0, "timeElapsed":J
    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-nez v2, :cond_0

    .line 568
    iget-object v2, p0, Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;->mCallingTimer:Landroid/widget/TextView;

    const-string v3, ""

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 573
    :goto_0
    iget-object v2, p0, Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;->mHandlerOpn:Landroid/os/Handler;

    iget-object v3, p0, Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;->mTimerCallback:Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar$CallTimerRunnable;

    invoke-virtual {v2, v3, v6, v7}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 574
    return-void

    .line 570
    :cond_0
    iget-object v2, p0, Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;->mCallingTimer:Landroid/widget/TextView;

    invoke-static {v0, v1}, Landroid/text/format/DateUtils;->formatElapsedTime(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0
.end method


# virtual methods
.method public addIcon(Ljava/lang/String;IILcom/android/internal/statusbar/StatusBarIcon;)V
    .locals 5
    .param p1, "slot"    # Ljava/lang/String;
    .param p2, "index"    # I
    .param p3, "viewIndex"    # I
    .param p4, "icon"    # Lcom/android/internal/statusbar/StatusBarIcon;

    .prologue
    .line 485
    const-string v1, "ongoing"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 486
    iget-object v1, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mStatusBarView:Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBarView;

    iget-object v2, p0, Lcom/android/systemui/SystemUI;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f08001c

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/view/View;->setBackgroundColor(I)V

    .line 487
    iget-object v1, p0, Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;->mCallingLayout:Landroid/widget/LinearLayout;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 488
    iget-object v1, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mNotificationIcons:Lcom/android/systemui/statusbar/phone/IconMerger;

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 489
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;->mCallOngoing:Z

    .line 492
    iget v1, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mDisabled:I

    const/high16 v2, 0x20000

    or-int/2addr v1, v2

    iput v1, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mDisabled:I

    .line 493
    iget v1, p4, Lcom/android/internal/statusbar/StatusBarIcon;->iconId:I

    if-lez v1, :cond_0

    .line 494
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iget v3, p4, Lcom/android/internal/statusbar/StatusBarIcon;->iconId:I

    int-to-long v3, v3

    sub-long/2addr v1, v3

    iput-wide v1, p0, Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;->mOnGoingTime:J

    .line 495
    invoke-direct {p0}, Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;->updateTimer()V

    .line 505
    :goto_0
    return-void

    .line 497
    :cond_0
    iget-object v1, p0, Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;->mCallingTimer:Landroid/widget/TextView;

    const-string v2, ""

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 502
    :cond_1
    new-instance v0, Lcom/android/systemui/statusbar/StatusBarIconView;

    iget-object v1, p0, Lcom/android/systemui/SystemUI;->mContext:Landroid/content/Context;

    const/4 v2, 0x0

    invoke-direct {v0, v1, p1, v2}, Lcom/android/systemui/statusbar/StatusBarIconView;-><init>(Landroid/content/Context;Ljava/lang/String;Landroid/app/Notification;)V

    .line 503
    .local v0, "view":Lcom/android/systemui/statusbar/StatusBarIconView;
    invoke-virtual {v0, p4}, Lcom/android/systemui/statusbar/StatusBarIconView;->set(Lcom/android/internal/statusbar/StatusBarIcon;)Z

    .line 504
    iget-object v1, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mStatusIcons:Landroid/widget/LinearLayout;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    iget v4, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mIconSize:I

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v0, p3, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    goto :goto_0
.end method

.method public disable(I)V
    .locals 1
    .param p1, "state"    # I

    .prologue
    .line 547
    iget-boolean v0, p0, Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;->mCallOngoing:Z

    if-eqz v0, :cond_0

    .line 549
    const/high16 v0, 0x20000

    or-int/2addr p1, v0

    .line 551
    :cond_0
    invoke-super {p0, p1}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->disable(I)V

    .line 552
    return-void
.end method

.method public interceptTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 7
    .param p1, "event"    # Landroid/view/MotionEvent;

    .prologue
    const/4 v4, 0x0

    const/4 v3, 0x1

    .line 369
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v5

    if-nez v5, :cond_0

    .line 373
    iget-object v5, p0, Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;->mControlPanelTab:Landroid/widget/ImageView;

    invoke-virtual {v5}, Landroid/view/View;->getWidth()I

    move-result v2

    .line 374
    .local v2, "toggleWidth":I
    iget v5, p0, Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;->mCurrentOrientation:I

    if-ne v5, v3, :cond_1

    iget-object v5, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mDisplayMetrics:Landroid/util/DisplayMetrics;

    iget v1, v5, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 376
    .local v1, "screenWidth":I
    :goto_0
    sub-int v0, v1, v2

    .line 378
    .local v0, "notificationWidth":I
    iget v5, p0, Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;->mLayoutDirection:I

    if-ne v5, v3, :cond_3

    .line 380
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v5

    int-to-float v6, v2

    cmpg-float v5, v5, v6

    if-gez v5, :cond_2

    :goto_1
    iput-boolean v3, p0, Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;->mOpenToToggles:Z

    .line 386
    .end local v0    # "notificationWidth":I
    .end local v1    # "screenWidth":I
    .end local v2    # "toggleWidth":I
    :cond_0
    :goto_2
    invoke-super {p0, p1}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->interceptTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v3

    return v3

    .line 374
    .restart local v2    # "toggleWidth":I
    :cond_1
    iget-object v5, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mDisplayMetrics:Landroid/util/DisplayMetrics;

    iget v1, v5, Landroid/util/DisplayMetrics;->heightPixels:I

    goto :goto_0

    .restart local v0    # "notificationWidth":I
    .restart local v1    # "screenWidth":I
    :cond_2
    move v3, v4

    .line 380
    goto :goto_1

    .line 383
    :cond_3
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v5

    int-to-float v6, v0

    cmpl-float v5, v5, v6

    if-lez v5, :cond_4

    :goto_3
    iput-boolean v3, p0, Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;->mOpenToToggles:Z

    goto :goto_2

    :cond_4
    move v3, v4

    goto :goto_3
.end method

.method makeExpandedVisible(Z)V
    .locals 4
    .param p1, "revealAfterDraw"    # Z

    .prologue
    const/4 v3, 0x0

    .line 438
    invoke-super {p0, p1}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->makeExpandedVisible(Z)V

    .line 440
    iget-boolean v1, p0, Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;->mOpenToToggles:Z

    if-eqz v1, :cond_0

    .line 441
    const/4 v1, 0x1

    iput v1, p0, Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;->mActivePanel:I

    .line 445
    :goto_0
    invoke-direct {p0}, Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;->updateNotificationControlPanelControl()V

    .line 448
    iget-object v1, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    const v2, 0x7f070051

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ScrollView;

    .line 449
    .local v0, "controlScrollview":Landroid/widget/ScrollView;
    invoke-virtual {v0, v3, v3}, Landroid/widget/ScrollView;->scrollTo(II)V

    .line 451
    iget-object v1, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    invoke-virtual {v1}, Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;->getDualSimControlPanel()Lcom/android/systemui/statusbar/phone/DualSimControlPanel;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/systemui/statusbar/phone/ControlPanelItem;->refresh()V

    .line 452
    iget-object v1, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    invoke-virtual {v1}, Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;->getWifiControlPanel()Lcom/android/systemui/statusbar/phone/WifiControlPanel;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/systemui/statusbar/phone/ControlPanelItem;->refresh()V

    .line 453
    iget-object v1, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    invoke-virtual {v1}, Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;->getBtControlPanel()Lcom/android/systemui/statusbar/phone/BtControlPanel;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/systemui/statusbar/phone/ControlPanelItem;->refresh()V

    .line 454
    iget-object v1, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    invoke-virtual {v1}, Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;->getDataControlPanel()Lcom/android/systemui/statusbar/phone/DataControlPanel;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/systemui/statusbar/phone/DataControlPanel;->refresh()V

    .line 455
    iget-object v1, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    invoke-virtual {v1}, Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;->getSettingsControlPanel()Lcom/android/systemui/statusbar/phone/SettingsControlPanel;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/systemui/statusbar/phone/ControlPanelItem;->refresh()V

    invoke-static {}, Lcom/android/systemui/statusbar/phone/WP81BrightnessHelper;->sync()V

    .line 456
    iget-object v1, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    invoke-virtual {v1}, Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;->getLocationControlPanel()Lcom/android/systemui/statusbar/phone/LocationControlPanel;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/systemui/statusbar/phone/LocationControlPanel;->refresh()V

    .line 457
    iget-object v1, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    invoke-virtual {v1}, Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;->getSilentControlPanel()Lcom/android/systemui/statusbar/phone/SilentControlPanel;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/systemui/statusbar/phone/SilentControlPanel;->refresh()V

    .line 458
    return-void

    .line 443
    .end local v0    # "controlScrollview":Landroid/widget/ScrollView;
    :cond_0
    iput v3, p0, Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;->mActivePanel:I

    goto :goto_0
.end method

.method protected makePanelBarView()Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;
    .locals 8

    .prologue
    const v7, 0x7f080008

    const/16 v6, 0x8

    .line 112
    invoke-super {p0}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->makePanelBarView()Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    .line 114
    const/4 v1, 0x0

    iput v1, p0, Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;->mActivePanel:I

    .line 117
    iget-object v1, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    iget-object v1, v1, Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;->mDateView:Lcom/android/systemui/statusbar/policy/DateView;

    invoke-virtual {v1, v6}, Landroid/view/View;->setVisibility(I)V

    .line 118
    iget-object v1, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    iget-object v1, v1, Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;->mDateTimeView:Landroid/view/View;

    invoke-virtual {v1, v6}, Landroid/view/View;->setVisibility(I)V

    .line 121
    new-instance v2, Lcom/android/systemui/settings/BrightnessController;

    iget-object v3, p0, Lcom/android/systemui/SystemUI;->mContext:Landroid/content/Context;

    const/4 v4, 0x0

    iget-object v1, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    const v5, 0x7f07007c

    invoke-virtual {v1, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/android/systemui/settings/ToggleSlider;

    invoke-direct {v2, v3, v4, v1}, Lcom/android/systemui/settings/BrightnessController;-><init>(Landroid/content/Context;Landroid/widget/ImageView;Lcom/android/systemui/settings/ToggleSlider;)V

    iput-object v2, p0, Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;->mBrightnessController:Lcom/android/systemui/settings/BrightnessController;

    .line 126
    iget-object v1, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    const v2, 0x7f070099

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;->mNotificationsLabel:Landroid/widget/TextView;

    .line 127
    iget-object v1, p0, Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;->mNotificationsLabel:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;->mNotificationLabelOnClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 128
    iget-object v1, p0, Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;->mNotificationsLabel:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/android/systemui/SystemUI;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v7}, Landroid/content/res/Resources;->getColor(I)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/view/View;->setBackgroundColor(I)V

    .line 130
    iget-object v1, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    const v2, 0x7f07009b

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, p0, Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;->mControlPanelTab:Landroid/widget/ImageView;

    .line 131
    iget-object v1, p0, Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;->mControlPanelTab:Landroid/widget/ImageView;

    iget-object v2, p0, Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;->mControlPanelTabOnClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 134
    iget-object v1, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    const v2, 0x7f07009a

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;->mNtfClearButton:Landroid/widget/TextView;

    .line 136
    iget-object v1, p0, Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;->mNtfClearButton:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;->mNtfClearButtonListener:Landroid/view/View$OnClickListener;

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    # Bind Action Center live battery percent view directly below status bar battery icon
    iget-object v1, p0, Lcom/android/systemui/SystemUI;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "ac_battery_percent"

    const-string v3, "id"

    const-string v4, "com.android.systemui"

    invoke-virtual {v1, v2, v3, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    if-lez v1, :cond_ac_batt_skip

    iget-object v2, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    invoke-virtual {v2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    instance-of v2, v1, Landroid/widget/TextView;

    if-eqz v2, :cond_ac_batt_skip

    check-cast v1, Landroid/widget/TextView;

    iget-object v2, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mBatteryController:Lcom/android/systemui/statusbar/policy/BatteryController;

    if-eqz v2, :cond_ac_batt_skip

    invoke-virtual {v2, v1}, Lcom/android/systemui/statusbar/policy/BatteryController;->addLabelView(Landroid/widget/TextView;)V

    :cond_ac_batt_skip
    iget-object v1, p0, Lcom/android/systemui/SystemUI;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    invoke-static {v1, v2}, Lcom/android/systemui/statusbar/phone/WP81BrightnessHelper;->attach(Landroid/content/Context;Landroid/view/View;)V

    .line 139
    iget-object v1, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    const v2, 0x7f070050

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/FrameLayout;

    iput-object v1, p0, Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;->mControlPanelView:Landroid/widget/FrameLayout;

    .line 140
    iget-object v1, p0, Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;->mControlPanelView:Landroid/widget/FrameLayout;

    iget-object v2, p0, Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;->mControlPanelOnClickListener:Landroid/view/View$OnTouchListener;

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 141
    iget-object v1, p0, Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;->mControlPanelView:Landroid/widget/FrameLayout;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 144
    iget-object v1, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    invoke-virtual {v1}, Landroid/view/View;->getLayoutDirection()I

    move-result v1

    iput v1, p0, Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;->mLayoutDirection:I

    .line 145
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;->mCurrentLanguage:Ljava/lang/String;

    .line 149
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 151
    .local v0, "filter":Landroid/content/IntentFilter;
    const-string v1, "android.bluetooth.adapter.action.STATE_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 152
    const-string v1, "android.bluetooth.adapter.action.CONNECTION_STATE_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 153
    const-string v1, "android.net.wifi.RSSI_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 154
    const-string v1, "android.net.wifi.WIFI_STATE_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 155
    const-string v1, "android.net.wifi.STATE_CHANGE"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 156
    const-string v1, "android.net.wifi.SCAN_RESULTS"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 157
    const-string v1, "android.bluetooth.adapter.action.SCAN_MODE_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 158
    const-string v1, "android.bluetooth.adapter.action.LOCAL_NAME_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 166
    iget-object v1, p0, Lcom/android/systemui/SystemUI;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;->mBroadcastReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 168
    iget-object v1, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    return-object v1
.end method

.method protected makeStatusBarView()Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBarView;
    .locals 2

    .prologue
    .line 174
    invoke-super {p0}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->makeStatusBarView()Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBarView;

    .line 176
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mStatusBarWindow:Lcom/android/systemui/statusbar/phone/NokiaStatusBarWindowView;

    const v1, 0x7f070036

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;->mCallingLayout:Landroid/widget/LinearLayout;

    .line 177
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mStatusBarWindow:Lcom/android/systemui/statusbar/phone/NokiaStatusBarWindowView;

    const v1, 0x7f070037

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;->mCallingTimer:Landroid/widget/TextView;

    .line 178
    new-instance v0, Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar$CallTimerRunnable;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar$CallTimerRunnable;-><init>(Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar$1;)V

    iput-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;->mTimerCallback:Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar$CallTimerRunnable;

    .line 180
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mStatusBarView:Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBarView;

    return-object v0
.end method

.method protected onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 2
    .param p1, "newConfig"    # Landroid/content/res/Configuration;

    .prologue
    .line 586
    invoke-super {p0, p1}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 587
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;->mCurrentLanguage:Ljava/lang/String;

    iget-object v1, p1, Landroid/content/res/Configuration;->locale:Ljava/util/Locale;

    invoke-virtual {v1}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v1

    if-eq v0, v1, :cond_0

    .line 589
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;->mNotificationsLabel:Landroid/widget/TextView;

    const v1, 0x7f0a00cf

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(I)V

    .line 591
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;->mNtfClearButton:Landroid/widget/TextView;

    const v1, 0x7f0a0005

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(I)V

    .line 594
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    invoke-virtual {v0}, Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;->onConfigurationChanged()V

    .line 596
    :cond_0
    iget v0, p0, Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;->mCurrentOrientation:I

    iget v1, p1, Landroid/content/res/Configuration;->orientation:I

    if-eq v0, v1, :cond_1

    .line 597
    iget v0, p1, Landroid/content/res/Configuration;->orientation:I

    invoke-virtual {p0, v0}, Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;->updateOrientationParams(I)V

    .line 599
    :cond_1
    return-void
.end method

.method public remoteDispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 5
    .param p1, "e"    # Landroid/view/KeyEvent;

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 391
    const/4 v0, 0x0

    .line 392
    .local v0, "handled":Z
    invoke-super {p0, p1}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->remoteDispatchKeyEvent(Landroid/view/KeyEvent;)Z

    .line 394
    iget v3, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mRemoteDispatchEventMode:I

    if-eqz v3, :cond_1

    .line 397
    iget v3, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mRemoteDispatchEventMode:I

    const/4 v4, 0x2

    if-ne v3, v4, :cond_0

    .line 398
    iput v2, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mRemoteDispatchEventMode:I

    .line 401
    :cond_0
    iget-object v3, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mStatusBarWindow:Lcom/android/systemui/statusbar/phone/NokiaStatusBarWindowView;

    invoke-virtual {v3, p1}, Lcom/android/systemui/statusbar/phone/NokiaStatusBarWindowView;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result v0

    .line 407
    :cond_1
    iget v3, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mRemoteDispatchEventMode:I

    if-ne v3, v1, :cond_2

    :goto_0
    return v1

    :cond_2
    move v1, v2

    goto :goto_0
.end method

.method public remoteDispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 4
    .param p1, "e"    # Landroid/view/MotionEvent;

    .prologue
    const/4 v1, 0x1

    .line 412
    const/4 v0, 0x0

    .line 413
    .local v0, "handled":Z
    invoke-super {p0, p1}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->remoteDispatchTouchEvent(Landroid/view/MotionEvent;)Z

    .line 415
    iget v2, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mDisabled:I

    const/high16 v3, 0x10000

    and-int/2addr v2, v3

    if-nez v2, :cond_2

    .line 416
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v2

    if-eq v2, v1, :cond_0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v2

    const/4 v3, 0x3

    if-ne v2, v3, :cond_3

    .line 419
    :cond_0
    const/4 v2, 0x2

    iput v2, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mRemoteDispatchEventMode:I

    .line 427
    :cond_1
    :goto_0
    iget-object v2, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mStatusBarWindow:Lcom/android/systemui/statusbar/phone/NokiaStatusBarWindowView;

    invoke-virtual {v2, p1}, Lcom/android/systemui/statusbar/phone/NokiaStatusBarWindowView;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    .line 433
    :cond_2
    iget v2, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mRemoteDispatchEventMode:I

    if-ne v2, v1, :cond_4

    :goto_1
    return v1

    .line 420
    :cond_3
    iget v2, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mRemoteDispatchEventMode:I

    if-eq v2, v1, :cond_1

    .line 422
    iget-object v2, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    invoke-virtual {v2}, Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;->resetPeekAnimatorOnNotificationPanel()V

    .line 424
    iput v1, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mRemoteDispatchEventMode:I

    goto :goto_0

    .line 433
    :cond_4
    const/4 v1, 0x0

    goto :goto_1
.end method

.method public removeIcon(Ljava/lang/String;II)V
    .locals 4
    .param p1, "slot"    # Ljava/lang/String;
    .param p2, "index"    # I
    .param p3, "viewIndex"    # I

    .prologue
    const/4 v3, 0x0

    .line 529
    const-string v0, "ongoing"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 530
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mStatusBarView:Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBarView;

    iget-object v1, p0, Lcom/android/systemui/SystemUI;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f08001b

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 531
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;->mCallingLayout:Landroid/widget/LinearLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 532
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mNotificationIcons:Lcom/android/systemui/statusbar/phone/IconMerger;

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    .line 534
    iget v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mDisabled:I

    const v1, -0x20001

    and-int/2addr v0, v1

    iput v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mDisabled:I

    .line 536
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;->mHandlerOpn:Landroid/os/Handler;

    iget-object v1, p0, Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;->mTimerCallback:Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar$CallTimerRunnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 537
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;->mOnGoingTime:J

    .line 538
    iput-boolean v3, p0, Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;->mCallOngoing:Z

    .line 542
    :goto_0
    return-void

    .line 541
    :cond_0
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mStatusIcons:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p3}, Landroid/view/ViewGroup;->removeViewAt(I)V

    goto :goto_0
.end method

.method public removeNotification(Landroid/os/IBinder;)V
    .locals 2
    .param p1, "key"    # Landroid/os/IBinder;

    .prologue
    .line 684
    invoke-virtual {p0, p1}, Lcom/android/systemui/statusbar/BaseStatusBar;->removeNotificationViews(Landroid/os/IBinder;)Landroid/service/notification/StatusBarNotification;

    move-result-object v0

    .line 687
    .local v0, "old":Landroid/service/notification/StatusBarNotification;
    if-eqz v0, :cond_0

    .line 689
    iget-object v1, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mTicker:Lcom/android/systemui/statusbar/phone/Ticker;

    invoke-virtual {v1, v0}, Lcom/android/systemui/statusbar/phone/Ticker;->removeEntry(Landroid/service/notification/StatusBarNotification;)V

    .line 692
    const/16 v1, -0x2710

    invoke-virtual {p0, v1}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->updateExpandedViewPos(I)V

    .line 698
    iget-object v1, p0, Lcom/android/systemui/statusbar/BaseStatusBar;->mNotificationData:Lcom/android/systemui/statusbar/NotificationData;

    invoke-virtual {v1}, Lcom/android/systemui/statusbar/NotificationData;->size()I

    move-result v1

    if-nez v1, :cond_0

    iget v1, p0, Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;->mActivePanel:I

    if-nez v1, :cond_0

    .line 699
    invoke-virtual {p0}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->animateCollapsePanels()V

    .line 703
    :cond_0
    invoke-virtual {p0}, Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;->setAreThereNotifications()V

    .line 704
    return-void
.end method

.method protected setAreThereNotifications()V
    .locals 4

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 468
    iget-object v3, p0, Lcom/android/systemui/statusbar/BaseStatusBar;->mNotificationData:Lcom/android/systemui/statusbar/NotificationData;

    invoke-virtual {v3}, Lcom/android/systemui/statusbar/NotificationData;->size()I

    move-result v3

    if-lez v3, :cond_1

    move v0, v1

    .line 469
    .local v0, "any":Z
    :goto_0
    if-eqz v0, :cond_2

    iget-object v3, p0, Lcom/android/systemui/statusbar/BaseStatusBar;->mNotificationData:Lcom/android/systemui/statusbar/NotificationData;

    invoke-virtual {v3}, Lcom/android/systemui/statusbar/NotificationData;->hasClearableItems()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 471
    .local v1, "clearable":Z
    :goto_1
    iput-boolean v1, p0, Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;->mShowClearAll:Z

    .line 473
    iget-object v2, p0, Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;->mNtfClearButton:Landroid/widget/TextView;

    if-eqz v2, :cond_0

    iget v2, p0, Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;->mActivePanel:I

    if-nez v2, :cond_0

    .line 474
    invoke-direct {p0}, Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;->updateNotificationControlPanelControl()V

    .line 477
    :cond_0
    invoke-super {p0}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->setAreThereNotifications()V

    .line 478
    return-void

    .end local v0    # "any":Z
    .end local v1    # "clearable":Z
    :cond_1
    move v0, v2

    .line 468
    goto :goto_0

    .restart local v0    # "any":Z
    :cond_2
    move v1, v2

    .line 469
    goto :goto_1
.end method

.method setViewMargins(Landroid/view/View;II)V
    .locals 4
    .param p1, "v"    # Landroid/view/View;
    .param p2, "marginStart"    # I
    .param p3, "marginEnd"    # I

    .prologue
    .line 673
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 674
    .local v0, "lp":Landroid/view/ViewGroup$LayoutParams;
    instance-of v3, v0, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v3, :cond_0

    move-object v3, v0

    .line 675
    check-cast v3, Landroid/view/ViewGroup$MarginLayoutParams;

    iget v2, v3, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .local v2, "marginTop":I
    move-object v3, v0

    .line 676
    check-cast v3, Landroid/view/ViewGroup$MarginLayoutParams;

    iget v1, v3, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    .local v1, "marginBottom":I
    move-object v3, v0

    .line 677
    check-cast v3, Landroid/view/ViewGroup$MarginLayoutParams;

    invoke-virtual {v3, p2, v2, p3, v1}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginsRelative(IIII)V

    .line 678
    invoke-virtual {p1, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 680
    .end local v1    # "marginBottom":I
    .end local v2    # "marginTop":I
    :cond_0
    return-void
.end method

.method setViewWidth(Landroid/view/View;I)V
    .locals 1
    .param p1, "v"    # Landroid/view/View;
    .param p2, "width"    # I

    .prologue
    return-void
.end method

.method public start()V
    .locals 0

    .prologue
    .line 106
    invoke-super {p0}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->start()V

    .line 107
    return-void
.end method

.method public startActivityDismissingKeyguard(Landroid/content/Intent;Z)V
    .locals 0
    .param p1, "intent"    # Landroid/content/Intent;
    .param p2, "onlyProvisioned"    # Z

    .prologue
    .line 463
    invoke-super {p0, p1, p2}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->startActivityDismissingKeyguard(Landroid/content/Intent;Z)V

    .line 464
    return-void
.end method

.method public updateIcon(Ljava/lang/String;IILcom/android/internal/statusbar/StatusBarIcon;Lcom/android/internal/statusbar/StatusBarIcon;)V
    .locals 5
    .param p1, "slot"    # Ljava/lang/String;
    .param p2, "index"    # I
    .param p3, "viewIndex"    # I
    .param p4, "old"    # Lcom/android/internal/statusbar/StatusBarIcon;
    .param p5, "icon"    # Lcom/android/internal/statusbar/StatusBarIcon;

    .prologue
    .line 512
    const-string v1, "ongoing"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 513
    iget v1, p5, Lcom/android/internal/statusbar/StatusBarIcon;->iconId:I

    if-lez v1, :cond_0

    .line 514
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iget v3, p5, Lcom/android/internal/statusbar/StatusBarIcon;->iconId:I

    int-to-long v3, v3

    sub-long/2addr v1, v3

    iput-wide v1, p0, Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;->mOnGoingTime:J

    .line 515
    invoke-direct {p0}, Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;->updateTimer()V

    .line 524
    :goto_0
    return-void

    .line 517
    :cond_0
    iget-object v1, p0, Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;->mCallingTimer:Landroid/widget/TextView;

    const-string v2, ""

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 522
    :cond_1
    iget-object v1, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mStatusIcons:Landroid/widget/LinearLayout;

    invoke-virtual {v1, p3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/systemui/statusbar/StatusBarIconView;

    .line 523
    .local v0, "view":Lcom/android/systemui/statusbar/StatusBarIconView;
    invoke-virtual {v0, p5}, Lcom/android/systemui/statusbar/StatusBarIconView;->set(Lcom/android/internal/statusbar/StatusBarIcon;)Z

    goto :goto_0
.end method

.method updateOrientationParams(I)V
    .locals 0
    .param p1, "orientation"    # I

    .prologue
    iput p1, p0, Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;->mCurrentOrientation:I

    return-void
.end method

.method public updateRtlProperties(I)V
    .locals 1
    .param p1, "layoutDirection"    # I

    .prologue
    .line 578
    invoke-super {p0, p1}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->updateRtlProperties(I)V

    .line 579
    iput p1, p0, Lcom/android/systemui/statusbar/phone/NokiaPhoneStatusBar;->mLayoutDirection:I

    .line 581
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    invoke-virtual {v0, p1}, Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;->updateRtlProperties(I)V

    .line 582
    return-void
.end method
