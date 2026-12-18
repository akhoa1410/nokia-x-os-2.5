.class public Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutCalendar;
.super Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcut;
.source "AppsMenuShortcutCalendar.java"


# static fields
.field private static final TAG:Ljava/lang/String;


# instance fields
.field private mHandler:Landroid/os/Handler;

.field private mIsRegistered:Z

.field private final mOnTimeChangedReceiver:Landroid/content/BroadcastReceiver;

.field private final mUpdateRunnable:Ljava/lang/Runnable;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 37
    const-class v0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutCalendar;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutCalendar;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    .line 57
    invoke-direct {p0, p1}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcut;-><init>(Landroid/content/Context;)V

    .line 39
    new-instance v0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutCalendar$1;

    invoke-direct {v0, p0}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutCalendar$1;-><init>(Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutCalendar;)V

    iput-object v0, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutCalendar;->mOnTimeChangedReceiver:Landroid/content/BroadcastReceiver;

    .line 46
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutCalendar;->mIsRegistered:Z

    .line 49
    new-instance v0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutCalendar$2;

    invoke-direct {v0, p0}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutCalendar$2;-><init>(Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutCalendar;)V

    iput-object v0, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutCalendar;->mUpdateRunnable:Ljava/lang/Runnable;

    .line 58
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutCalendar;->mHandler:Landroid/os/Handler;

    .line 59
    return-void
.end method


# virtual methods
.method public animateSizeChange(Z)V
    .locals 9
    .param p1, "enlarge"    # Z

    .prologue
    const/4 v8, 0x2

    const/4 v7, 0x1

    const/4 v6, 0x0

    .line 81
    invoke-super {p0, p1}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->animateSizeChange(Z)V

    .line 83
    iget-object v5, p0, Landroid/view/View;->mContext:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    .line 84
    .local v4, "res":Landroid/content/res/Resources;
    const/high16 v5, 0x7f060000

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v0

    .line 86
    .local v0, "animationDuration":I
    const v5, 0x7f070064

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v3

    .line 87
    .local v3, "marginSmallTile":I
    const v5, 0x7f070067

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    .line 89
    .local v2, "marginLargeTile":I
    if-eqz p1, :cond_0

    .line 90
    new-array v5, v8, [I

    aput v3, v5, v6

    aput v2, v5, v7

    invoke-static {v5}, Landroid/animation/ValueAnimator;->ofInt([I)Landroid/animation/ValueAnimator;

    move-result-object v1

    .line 94
    .local v1, "counterTopMargin":Landroid/animation/ValueAnimator;
    :goto_0
    int-to-long v5, v0

    invoke-virtual {v1, v5, v6}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 95
    new-instance v5, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutCalendar$3;

    invoke-direct {v5, p0}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutCalendar$3;-><init>(Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutCalendar;)V

    invoke-virtual {v1, v5}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 104
    invoke-virtual {v1}, Landroid/animation/ValueAnimator;->start()V

    .line 105
    return-void

    .line 92
    .end local v1    # "counterTopMargin":Landroid/animation/ValueAnimator;
    :cond_0
    new-array v5, v8, [I

    aput v2, v5, v6

    aput v3, v5, v7

    invoke-static {v5}, Landroid/animation/ValueAnimator;->ofInt([I)Landroid/animation/ValueAnimator;

    move-result-object v1

    .restart local v1    # "counterTopMargin":Landroid/animation/ValueAnimator;
    goto :goto_0
.end method

.method protected onWindowVisibilityChanged(I)V
    .locals 3
    .param p1, "visibility"    # I

    .prologue
    .line 63
    if-nez p1, :cond_1

    .line 64
    invoke-virtual {p0}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutCalendar;->updateDate()V

    .line 65
    iget-boolean v1, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutCalendar;->mIsRegistered:Z

    if-nez v1, :cond_0

    .line 66
    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "android.intent.action.TIME_SET"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 67
    .local v0, "intentFilter":Landroid/content/IntentFilter;
    const-string v1, "android.intent.action.TIMEZONE_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 68
    iget-object v1, p0, Landroid/view/View;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutCalendar;->mOnTimeChangedReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 69
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutCalendar;->mIsRegistered:Z

    .line 76
    .end local v0    # "intentFilter":Landroid/content/IntentFilter;
    :cond_0
    :goto_0
    invoke-super {p0, p1}, Landroid/view/View;->onWindowVisibilityChanged(I)V

    .line 77
    return-void

    .line 71
    :cond_1
    iget-boolean v1, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutCalendar;->mIsRegistered:Z

    if-eqz v1, :cond_0

    .line 72
    iget-object v1, p0, Landroid/view/View;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutCalendar;->mOnTimeChangedReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v1, v2}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 73
    iget-object v1, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutCalendar;->mHandler:Landroid/os/Handler;

    iget-object v2, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutCalendar;->mUpdateRunnable:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 74
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutCalendar;->mIsRegistered:Z

    goto :goto_0
.end method

.method public setIcon()V
    .locals 0

    .prologue
    .line 158
    return-void
.end method

.method protected updateDate()V
    .locals 8

    .prologue
    const-wide/32 v6, 0x5265c00

    .line 108
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v3

    .line 109
    .local v3, "today":Ljava/util/Calendar;
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v4

    iget-object v2, v4, Landroid/content/res/Configuration;->locale:Ljava/util/Locale;

    .line 111
    .local v2, "local":Ljava/util/Locale;
    const/4 v4, 0x5

    invoke-virtual {v3, v4}, Ljava/util/Calendar;->get(I)I

    move-result v4

    invoke-virtual {p0, v4}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcut;->setCounter(I)V

    .line 112
    const/4 v4, 0x7

    const/4 v5, 0x2

    invoke-virtual {v3, v4, v5, v2}, Ljava/util/Calendar;->getDisplayName(IILjava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcut;->setLabel(Ljava/lang/String;)V

    .line 113
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 118
    .local v0, "diffTimeToNextDay":J
    invoke-virtual {v3}, Ljava/util/Calendar;->getTimeZone()Ljava/util/TimeZone;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/TimeZone;->getRawOffset()I

    move-result v4

    int-to-long v4, v4

    add-long/2addr v0, v4

    .line 122
    rem-long/2addr v0, v6

    .line 126
    sub-long/2addr v0, v6

    .line 130
    iget-object v4, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutCalendar;->mHandler:Landroid/os/Handler;

    if-eqz v4, :cond_0

    .line 131
    iget-object v4, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutCalendar;->mHandler:Landroid/os/Handler;

    iget-object v5, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutCalendar;->mUpdateRunnable:Ljava/lang/Runnable;

    invoke-virtual {v4, v5}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 132
    iget-object v4, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutCalendar;->mHandler:Landroid/os/Handler;

    iget-object v5, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutCalendar;->mUpdateRunnable:Ljava/lang/Runnable;

    neg-long v6, v0

    invoke-virtual {v4, v5, v6, v7}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 134
    :cond_0
    return-void
.end method

.method protected updateLayout()V
    .locals 6

    .prologue
    const v5, 0x7f07000a

    const/4 v4, 0x0

    .line 138
    invoke-super {p0}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcut;->updateLayout()V

    .line 139
    const v2, 0x7f080033

    invoke-virtual {p0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 140
    .local v0, "counterView":Landroid/widget/TextView;
    if-eqz v0, :cond_0

    .line 141
    iget-object v2, p0, Landroid/view/View;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    .line 143
    .local v1, "res":Landroid/content/res/Resources;
    iget-object v2, p0, Lcom/nokia/homescreen/views/ContentItemView;->mData:Ljava/lang/Object;

    check-cast v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    iget v2, v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->width:I

    const/4 v3, 0x1

    if-ne v2, v3, :cond_1

    .line 144
    invoke-virtual {v1, v5}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v2

    invoke-virtual {v0, v4, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 153
    .end local v1    # "res":Landroid/content/res/Resources;
    :cond_0
    :goto_0
    return-void

    .line 146
    .restart local v1    # "res":Landroid/content/res/Resources;
    :cond_1
    iget-object v2, p0, Lcom/nokia/homescreen/views/ContentItemView;->mData:Ljava/lang/Object;

    check-cast v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    iget v2, v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->width:I

    const/4 v3, 0x2

    if-ne v2, v3, :cond_2

    .line 147
    invoke-virtual {v1, v5}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v2

    invoke-virtual {v0, v4, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    goto :goto_0

    .line 150
    :cond_2
    sget-object v2, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutCalendar;->TAG:Ljava/lang/String;

    const-string v3, "updateLayout. Unknown size"

    invoke-static {v2, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0
.end method
