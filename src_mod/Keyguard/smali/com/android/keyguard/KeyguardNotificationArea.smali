.class public Lcom/android/keyguard/KeyguardNotificationArea;
.super Landroid/widget/LinearLayout;
.source "KeyguardNotificationArea.java"

# interfaces
.implements Landroid/view/GestureDetector$OnGestureListener;


# instance fields
.field private mDetector:Landroid/view/GestureDetector;

.field mHeight:D

.field private mHostView:Lcom/android/keyguard/KeyguardHostView;

.field private mStatusBarManager:Landroid/app/StatusBarManager;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    .line 34
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/android/keyguard/KeyguardNotificationArea;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 35
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;

    .prologue
    .line 38
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Lcom/android/keyguard/KeyguardNotificationArea;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 39
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;
    .param p3, "defStyle"    # I

    .prologue
    .line 42
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 31
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/android/keyguard/KeyguardNotificationArea;->mHeight:D

    .line 43
    const-string v0, "KeyguardNotificationArea"

    const-string v1, "KeyguardNotificationArea()"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 44
    new-instance v0, Landroid/view/GestureDetector;

    invoke-direct {v0, p1, p0}, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V

    iput-object v0, p0, Lcom/android/keyguard/KeyguardNotificationArea;->mDetector:Landroid/view/GestureDetector;

    .line 45
    iget-object v0, p0, Landroid/view/View;->mContext:Landroid/content/Context;

    const-string v1, "statusbar"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/StatusBarManager;

    iput-object v0, p0, Lcom/android/keyguard/KeyguardNotificationArea;->mStatusBarManager:Landroid/app/StatusBarManager;

    .line 46
    return-void
.end method

.method private isNotifOpenAllowed()Z
    .locals 4

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 148
    iget-object v2, p0, Landroid/view/View;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const-string v3, "control_panel_on_lock_screen"

    invoke-static {v2, v3, v1}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v2

    if-ne v2, v0, :cond_0

    :goto_0
    return v0

    :cond_0
    move v0, v1

    goto :goto_0
.end method

.method private spawnNotifPanel(Landroid/view/MotionEvent;)V
    .locals 2
    .param p1, "event"    # Landroid/view/MotionEvent;

    .prologue
    .line 62
    iget-object v0, p0, Lcom/android/keyguard/KeyguardNotificationArea;->mHostView:Lcom/android/keyguard/KeyguardHostView;

    if-eqz v0, :cond_0

    .line 64
    iget-object v0, p0, Lcom/android/keyguard/KeyguardNotificationArea;->mHostView:Lcom/android/keyguard/KeyguardHostView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1, p1}, Lcom/android/keyguard/KeyguardHostView;->routeTouchEventToStatusBar(ILandroid/view/MotionEvent;)V

    .line 67
    :cond_0
    return-void
.end method


# virtual methods
.method protected onDetachedFromWindow()V
    .locals 1

    .prologue
    .line 50
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    .line 51
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/keyguard/KeyguardNotificationArea;->mHostView:Lcom/android/keyguard/KeyguardHostView;

    .line 53
    return-void
.end method

.method public onDown(Landroid/view/MotionEvent;)Z
    .locals 1
    .param p1, "e"    # Landroid/view/MotionEvent;

    .prologue
    .line 103
    const/4 v0, 0x0

    return v0
.end method

.method public onFling(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
    .locals 1
    .param p1, "e1"    # Landroid/view/MotionEvent;
    .param p2, "e2"    # Landroid/view/MotionEvent;
    .param p3, "velocityX"    # F
    .param p4, "velocityY"    # F

    .prologue
    .line 139
    const/4 v0, 0x0

    return v0
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1
    .param p1, "ev"    # Landroid/view/MotionEvent;

    .prologue
    .line 97
    const/4 v0, 0x1

    return v0
.end method

.method public onLongPress(Landroid/view/MotionEvent;)V
    .locals 0
    .param p1, "e"    # Landroid/view/MotionEvent;

    .prologue
    .line 132
    return-void
.end method

.method public onScroll(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
    .locals 1
    .param p1, "eventDown"    # Landroid/view/MotionEvent;
    .param p2, "eventMove"    # Landroid/view/MotionEvent;
    .param p3, "distanceX"    # F
    .param p4, "distanceY"    # F

    .prologue
    .line 126
    const/4 v0, 0x0

    return v0
.end method

.method public onShowPress(Landroid/view/MotionEvent;)V
    .locals 0
    .param p1, "e"    # Landroid/view/MotionEvent;

    .prologue
    .line 109
    return-void
.end method

.method public onSingleTapUp(Landroid/view/MotionEvent;)Z
    .locals 1
    .param p1, "e"    # Landroid/view/MotionEvent;

    .prologue
    .line 115
    iget-object v0, p0, Lcom/android/keyguard/KeyguardNotificationArea;->mHostView:Lcom/android/keyguard/KeyguardHostView;

    if-eqz v0, :cond_0

    .line 116
    iget-object v0, p0, Lcom/android/keyguard/KeyguardNotificationArea;->mHostView:Lcom/android/keyguard/KeyguardHostView;

    invoke-virtual {v0}, Lcom/android/keyguard/KeyguardHostView;->userActivity()V

    .line 119
    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method protected onSizeChanged(IIII)V
    .locals 2
    .param p1, "w"    # I
    .param p2, "h"    # I
    .param p3, "oldw"    # I
    .param p4, "oldh"    # I

    .prologue
    .line 71
    int-to-double v0, p2

    iput-wide v0, p0, Lcom/android/keyguard/KeyguardNotificationArea;->mHeight:D

    .line 72
    iget-object v0, p0, Lcom/android/keyguard/KeyguardNotificationArea;->mHostView:Lcom/android/keyguard/KeyguardHostView;

    if-eqz v0, :cond_0

    .line 73
    iget-object v0, p0, Lcom/android/keyguard/KeyguardNotificationArea;->mHostView:Lcom/android/keyguard/KeyguardHostView;

    invoke-virtual {v0, p2}, Lcom/android/keyguard/KeyguardHostView;->setNotificationAreaSize(I)V

    .line 75
    :cond_0
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1
    .param p1, "event"    # Landroid/view/MotionEvent;

    .prologue
    .line 79
    iget-object v0, p0, Lcom/android/keyguard/KeyguardNotificationArea;->mDetector:Landroid/view/GestureDetector;

    invoke-virtual {v0, p1}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    .line 84
    invoke-direct {p0}, Lcom/android/keyguard/KeyguardNotificationArea;->isNotifOpenAllowed()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_0

    .line 86
    invoke-direct {p0, p1}, Lcom/android/keyguard/KeyguardNotificationArea;->spawnNotifPanel(Landroid/view/MotionEvent;)V

    .line 89
    :cond_0
    const/4 v0, 0x1

    return v0
.end method

.method public setHost(Lcom/android/keyguard/KeyguardHostView;)V
    .locals 0
    .param p1, "keyguardHostView"    # Lcom/android/keyguard/KeyguardHostView;

    .prologue
    .line 144
    iput-object p1, p0, Lcom/android/keyguard/KeyguardNotificationArea;->mHostView:Lcom/android/keyguard/KeyguardHostView;

    .line 145
    return-void
.end method
