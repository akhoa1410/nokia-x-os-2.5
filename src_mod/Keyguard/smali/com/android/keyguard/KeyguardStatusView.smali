.class public Lcom/android/keyguard/KeyguardStatusView;
.super Landroid/widget/GridLayout;
.source "KeyguardStatusView.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/keyguard/KeyguardStatusView$Patterns;
    }
.end annotation


# instance fields
.field private mAlarmStatusView:Landroid/widget/TextView;

.field private mAltClock:Landroid/widget/TextView;

.field private mBatteryIcon:Landroid/widget/ImageView;

.field private mClockView:Lcom/android/keyguard/ClockView;

.field private mDateView:Landroid/widget/TextClock;

.field private mInfoCallback:Lcom/android/keyguard/KeyguardUpdateMonitorCallback;

.field private mLockPatternUtils:Lcom/android/internal/widget/LockPatternUtils;

.field private mRingerMode:Landroid/widget/ImageView;

.field private mWifiIcon:Landroid/widget/ImageView;

.field private mShowAltClock:Z

.field private mSwipeChallenge:Lcom/android/keyguard/SwipeChallengeLayout;

.field mUserActivityCallback:Lcom/android/keyguard/KeyguardHostView$UserActivityCallback;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    .line 98
    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-direct {p0, p1, v0, v1}, Lcom/android/keyguard/KeyguardStatusView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 99
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;

    .prologue
    .line 102
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Lcom/android/keyguard/KeyguardStatusView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 103
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;
    .param p3, "defStyle"    # I

    .prologue
    const/4 v1, 0x0

    .line 106
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/GridLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 54
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/keyguard/KeyguardStatusView;->mShowAltClock:Z

    .line 60
    iput-object v1, p0, Lcom/android/keyguard/KeyguardStatusView;->mSwipeChallenge:Lcom/android/keyguard/SwipeChallengeLayout;

    .line 66
    iput-object v1, p0, Lcom/android/keyguard/KeyguardStatusView;->mUserActivityCallback:Lcom/android/keyguard/KeyguardHostView$UserActivityCallback;

    .line 68
    new-instance v0, Lcom/android/keyguard/KeyguardStatusView$1;

    invoke-direct {v0, p0}, Lcom/android/keyguard/KeyguardStatusView$1;-><init>(Lcom/android/keyguard/KeyguardStatusView;)V

    iput-object v0, p0, Lcom/android/keyguard/KeyguardStatusView;->mInfoCallback:Lcom/android/keyguard/KeyguardUpdateMonitorCallback;

    .line 107
    const-string v0, "KeyguardStatusView"

    const-string v1, "KeyguardStatusView()"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 109
    invoke-virtual {p0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 110
    return-void
.end method

.method static synthetic access$000(Lcom/android/keyguard/KeyguardStatusView;Lcom/android/keyguard/KeyguardUpdateMonitor$BatteryStatus;)V
    .locals 0
    .param p0, "x0"    # Lcom/android/keyguard/KeyguardStatusView;
    .param p1, "x1"    # Lcom/android/keyguard/KeyguardUpdateMonitor$BatteryStatus;

    .prologue
    .line 49
    invoke-direct {p0, p1}, Lcom/android/keyguard/KeyguardStatusView;->updateChargeState(Lcom/android/keyguard/KeyguardUpdateMonitor$BatteryStatus;)V

    return-void
.end method

.method static synthetic access$100(Lcom/android/keyguard/KeyguardStatusView;)V
    .locals 0
    .param p0, "x0"    # Lcom/android/keyguard/KeyguardStatusView;

    .prologue
    .line 49
    invoke-direct {p0}, Lcom/android/keyguard/KeyguardStatusView;->updateVolume()V

    return-void
.end method

.method private updateChargeState(Lcom/android/keyguard/KeyguardUpdateMonitor$BatteryStatus;)V
    .locals 12
    .param p1, "bat_status"    # Lcom/android/keyguard/KeyguardUpdateMonitor$BatteryStatus;

    .prologue
    .line 145
    iget v3, p1, Lcom/android/keyguard/KeyguardUpdateMonitor$BatteryStatus;->level:I

    .line 146
    .local v3, "level":I
    iget v4, p1, Lcom/android/keyguard/KeyguardUpdateMonitor$BatteryStatus;->plugged:I

    .line 147
    .local v4, "plugged":I
    if-eqz v4, :cond_0

    const v1, 0x7f020030

    .line 163
    .local v1, "icon":I
    :goto_0
    iget-object v6, p0, Lcom/android/keyguard/KeyguardStatusView;->mBatteryIcon:Landroid/widget/ImageView;

    invoke-virtual {v6, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    const/4 v7, 0x0

    invoke-virtual {v6, v7}, Landroid/widget/ImageView;->setImageLevel(I)V

    .line 164
    invoke-virtual {v6, v3}, Landroid/widget/ImageView;->setImageLevel(I)V

    invoke-virtual {v6}, Landroid/view/View;->invalidate()V

    .line 165
    iget-object v6, p0, Lcom/android/keyguard/KeyguardStatusView;->mBatteryIcon:Landroid/widget/ImageView;

    iget-object v7, p0, Landroid/view/View;->mContext:Landroid/content/Context;

    const v8, 0x7f0500a7

    const/4 v9, 0x1

    new-array v9, v9, [Ljava/lang/Object;

    const/4 v10, 0x0

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    aput-object v11, v9, v10

    invoke-virtual {v7, v8, v9}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    invoke-direct {p0}, Lcom/android/keyguard/KeyguardStatusView;->updateWifiStatus()V

    .line 167
    return-void

    .line 160
    .end local v1    # "icon":I
    :cond_0
    const v1, 0x7f020027

    goto :goto_0
.end method

.method private updateVolume()V
    .locals 8

    .prologue
    const/4 v4, 0x0

    const/4 v5, 0x1

    .line 123
    iget-object v6, p0, Landroid/view/View;->mContext:Landroid/content/Context;

    const-string v7, "audio"

    invoke-virtual {v6, v7}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    .line 124
    .local v0, "audioManager":Landroid/media/AudioManager;
    invoke-virtual {v0}, Landroid/media/AudioManager;->getRingerMode()I

    move-result v2

    .line 126
    .local v2, "ringerMode":I
    if-eqz v2, :cond_0

    if-ne v2, v5, :cond_2

    :cond_0
    move v3, v5

    .line 129
    .local v3, "visible":Z
    :goto_0
    const/4 v1, 0x0

    .line 130
    .local v1, "iconId":I
    if-ne v2, v5, :cond_3

    .line 131
    const v1, 0x7f02003b

    .line 135
    :cond_1
    :goto_1
    if-eqz v3, :cond_4

    .line 136
    iget-object v5, p0, Lcom/android/keyguard/KeyguardStatusView;->mRingerMode:Landroid/widget/ImageView;

    invoke-virtual {v5, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 137
    iget-object v5, p0, Lcom/android/keyguard/KeyguardStatusView;->mRingerMode:Landroid/widget/ImageView;

    invoke-virtual {v5, v4}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 142
    :goto_2
    return-void

    .end local v1    # "iconId":I
    .end local v3    # "visible":Z
    :cond_2
    move v3, v4

    .line 126
    goto :goto_0

    .line 132
    .restart local v1    # "iconId":I
    .restart local v3    # "visible":Z
    :cond_3
    if-nez v2, :cond_1

    .line 133
    const v1, 0x7f02003a

    goto :goto_1

    .line 140
    :cond_4
    iget-object v4, p0, Lcom/android/keyguard/KeyguardStatusView;->mRingerMode:Landroid/widget/ImageView;

    const/16 v5, 0x8

    invoke-virtual {v4, v5}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_2
.end method

.method private updateWifiStatus()V
    .locals 6

    .prologue
    :try_start_0
    iget-object v0, p0, Lcom/android/keyguard/KeyguardStatusView;->mWifiIcon:Landroid/widget/ImageView;

    if-nez v0, :cond_have_view

    const v0, 0x7f080067

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/android/keyguard/KeyguardStatusView;->mWifiIcon:Landroid/widget/ImageView;

    if-nez v0, :cond_have_view

    return-void

    :cond_have_view
    iget-object v1, p0, Landroid/view/View;->mContext:Landroid/content/Context;

    if-nez v1, :cond_ctx_ok

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    return-void

    :cond_ctx_ok
    const-string v2, "connectivity"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/ConnectivityManager;

    if-nez v2, :cond_cm_ok

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    return-void

    :cond_cm_ok
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/net/ConnectivityManager;->getNetworkInfo(I)Landroid/net/NetworkInfo;

    move-result-object v2

    if-eqz v2, :cond_hide

    invoke-virtual {v2}, Landroid/net/NetworkInfo;->isConnected()Z

    move-result v2

    if-nez v2, :cond_connected

    :cond_hide
    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    return-void

    :cond_connected
    const-string v2, "wifi"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/wifi/WifiManager;

    const/4 v3, 0x4

    if-eqz v2, :cond_pick_icon

    invoke-virtual {v2}, Landroid/net/wifi/WifiManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object v2

    if-eqz v2, :cond_pick_icon

    invoke-virtual {v2}, Landroid/net/wifi/WifiInfo;->getRssi()I

    move-result v2

    const/4 v4, 0x5

    invoke-static {v2, v4}, Landroid/net/wifi/WifiManager;->calculateSignalLevel(II)I

    move-result v3

    :cond_pick_icon
    const/4 v4, 0x1

    if-gt v3, v4, :cond_chk2

    const v5, 0x7f02003f

    goto :goto_apply

    :cond_chk2
    const/4 v4, 0x2

    if-ne v3, v4, :cond_chk3

    const v5, 0x7f020040

    goto :goto_apply

    :cond_chk3
    const/4 v4, 0x3

    if-ne v3, v4, :cond_lvl4

    const v5, 0x7f020041

    goto :goto_apply

    :cond_lvl4
    const v5, 0x7f020042

    :goto_apply
    invoke-virtual {v0, v5}, Landroid/widget/ImageView;->setImageResource(I)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_sec
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_any

    :goto_done
    return-void

    :catch_sec
    move-exception v0

    iget-object v1, p0, Lcom/android/keyguard/KeyguardStatusView;->mWifiIcon:Landroid/widget/ImageView;

    if-eqz v1, :cond_done

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    :cond_done
    goto :goto_done

    :catch_any
    move-exception v0

    goto :goto_done
.end method


# virtual methods
.method public getAppWidgetId()I
    .locals 1

    .prologue
    .line 256
    const/4 v0, -0x2

    return v0
.end method

.method protected onAttachedToWindow()V
    .locals 2

    .prologue
    .line 241
    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    .line 242
    iget-object v0, p0, Landroid/view/View;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/android/keyguard/KeyguardUpdateMonitor;->getInstance(Landroid/content/Context;)Lcom/android/keyguard/KeyguardUpdateMonitor;

    move-result-object v0

    iget-object v1, p0, Lcom/android/keyguard/KeyguardStatusView;->mInfoCallback:Lcom/android/keyguard/KeyguardUpdateMonitorCallback;

    invoke-virtual {v0, v1}, Lcom/android/keyguard/KeyguardUpdateMonitor;->registerCallback(Lcom/android/keyguard/KeyguardUpdateMonitorCallback;)V

    invoke-virtual {p0}, Lcom/android/keyguard/KeyguardStatusView;->refresh()V

    .line 243
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 1
    .param p1, "v"    # Landroid/view/View;

    .prologue
    .line 192
    invoke-virtual {p0}, Lcom/android/keyguard/KeyguardStatusView;->userActivity()V

    .line 194
    iget-object v0, p0, Lcom/android/keyguard/KeyguardStatusView;->mSwipeChallenge:Lcom/android/keyguard/SwipeChallengeLayout;

    if-eqz v0, :cond_0

    .line 195
    iget-object v0, p0, Lcom/android/keyguard/KeyguardStatusView;->mSwipeChallenge:Lcom/android/keyguard/SwipeChallengeLayout;

    invoke-virtual {v0}, Lcom/android/keyguard/SwipeChallengeLayout;->handleBackKey()V

    .line 197
    :cond_0
    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 247
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    .line 248
    const-string v0, "KeyguardStatusView"

    const-string v1, "onDetachedFromWindow()"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 250
    iput-object v2, p0, Lcom/android/keyguard/KeyguardStatusView;->mSwipeChallenge:Lcom/android/keyguard/SwipeChallengeLayout;

    .line 251
    iput-object v2, p0, Lcom/android/keyguard/KeyguardStatusView;->mUserActivityCallback:Lcom/android/keyguard/KeyguardHostView$UserActivityCallback;

    .line 252
    iget-object v0, p0, Landroid/view/View;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/android/keyguard/KeyguardUpdateMonitor;->getInstance(Landroid/content/Context;)Lcom/android/keyguard/KeyguardUpdateMonitor;

    move-result-object v0

    iget-object v1, p0, Lcom/android/keyguard/KeyguardStatusView;->mInfoCallback:Lcom/android/keyguard/KeyguardUpdateMonitorCallback;

    invoke-virtual {v0, v1}, Lcom/android/keyguard/KeyguardUpdateMonitor;->removeCallback(Lcom/android/keyguard/KeyguardUpdateMonitorCallback;)V

    .line 253
    return-void
.end method

.method protected onFinishInflate()V
    .locals 2

    .prologue
    .line 171
    invoke-super {p0}, Landroid/view/View;->onFinishInflate()V

    .line 172
    const v0, 0x7f08004b

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextClock;

    iput-object v0, p0, Lcom/android/keyguard/KeyguardStatusView;->mDateView:Landroid/widget/TextClock;

    .line 173
    const v0, 0x7f080056

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/keyguard/KeyguardStatusView;->mAltClock:Landroid/widget/TextView;

    .line 174
    const v0, 0x7f080055

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/keyguard/KeyguardStatusView;->mAlarmStatusView:Landroid/widget/TextView;

    .line 175
    const v0, 0x7f080050

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/keyguard/ClockView;

    iput-object v0, p0, Lcom/android/keyguard/KeyguardStatusView;->mClockView:Lcom/android/keyguard/ClockView;

    .line 176
    const v0, 0x7f080053

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/android/keyguard/KeyguardStatusView;->mBatteryIcon:Landroid/widget/ImageView;

    .line 177
    const v0, 0x7f080054

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/android/keyguard/KeyguardStatusView;->mRingerMode:Landroid/widget/ImageView;

    const v0, 0x7f080067

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/android/keyguard/KeyguardStatusView;->mWifiIcon:Landroid/widget/ImageView;

    .line 179
    new-instance v0, Lcom/android/internal/widget/LockPatternUtils;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/android/internal/widget/LockPatternUtils;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/android/keyguard/KeyguardStatusView;->mLockPatternUtils:Lcom/android/internal/widget/LockPatternUtils;

    .line 181
    invoke-virtual {p0}, Lcom/android/keyguard/KeyguardStatusView;->refresh()V

    .line 182
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 0
    .param p1, "w"    # I
    .param p2, "h"    # I
    .param p3, "oldw"    # I
    .param p4, "oldh"    # I

    .prologue
    .line 261
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    .line 262
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    .line 263
    return-void
.end method


.method protected refresh()V
    .locals 4

    .prologue
    .line 207
    iget-object v2, p0, Lcom/android/keyguard/KeyguardStatusView;->mClockView:Lcom/android/keyguard/ClockView;

    if-eqz v2, :cond_clk_skip

    invoke-virtual {v2}, Lcom/android/keyguard/ClockView;->updateTime()V

    :cond_clk_skip
    .line 209
    iget-object v2, p0, Landroid/view/View;->mContext:Landroid/content/Context;

    invoke-static {v2}, Lcom/android/keyguard/KeyguardStatusView$Patterns;->update(Landroid/content/Context;)V

    .line 211
    iget-object v2, p0, Lcom/android/keyguard/KeyguardStatusView;->mDateView:Landroid/widget/TextClock;

    if-eqz v2, :cond_date_skip

    sget-object v3, Lcom/android/keyguard/KeyguardStatusView$Patterns;->dateView:Ljava/lang/String;

    invoke-virtual {v2, v3}, Landroid/widget/TextClock;->setFormat24Hour(Ljava/lang/CharSequence;)V

    .line 212
    iget-object v2, p0, Lcom/android/keyguard/KeyguardStatusView;->mDateView:Landroid/widget/TextClock;

    sget-object v3, Lcom/android/keyguard/KeyguardStatusView$Patterns;->dateView:Ljava/lang/String;

    invoke-virtual {v2, v3}, Landroid/widget/TextClock;->setFormat12Hour(Ljava/lang/CharSequence;)V

    :cond_date_skip

    .line 214
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    .line 215
    .local v0, "rightNow":Ljava/util/Calendar;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/android/keyguard/KeyguardStatusView;->mClockView:Lcom/android/keyguard/ClockView;

    if-eqz v3, :cond_alt_fmt

    invoke-virtual {v3}, Lcom/android/keyguard/ClockView;->getHourFormat()Ljava/lang/String;

    move-result-object v3

    goto :goto_alt_append

    :cond_alt_fmt
    const-string v3, "HH"

    :goto_alt_append
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ":mm"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/text/format/DateFormat;->format(Ljava/lang/CharSequence;Ljava/util/Date;)Ljava/lang/CharSequence;

    move-result-object v1

    .line 217
    .local v1, "time":Ljava/lang/CharSequence;
    iget-boolean v2, p0, Lcom/android/keyguard/KeyguardStatusView;->mShowAltClock:Z

    if-nez v2, :cond_0

    .line 218
    iget-object v2, p0, Lcom/android/keyguard/KeyguardStatusView;->mAltClock:Landroid/widget/TextView;

    const/16 v3, 0x8

    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V

    .line 224
    :goto_0
    invoke-virtual {p0}, Lcom/android/keyguard/KeyguardStatusView;->refreshAlarmStatus()V

    invoke-direct {p0}, Lcom/android/keyguard/KeyguardStatusView;->updateWifiStatus()V

    .line 225
    return-void

    .line 220
    :cond_0
    iget-object v2, p0, Lcom/android/keyguard/KeyguardStatusView;->mAltClock:Landroid/widget/TextView;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V

    .line 221
    iget-object v2, p0, Lcom/android/keyguard/KeyguardStatusView;->mAltClock:Landroid/widget/TextView;

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0
.end method

.method refreshAlarmStatus()V
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 229
    iget-object v1, p0, Lcom/android/keyguard/KeyguardStatusView;->mLockPatternUtils:Lcom/android/internal/widget/LockPatternUtils;

    invoke-virtual {v1}, Lcom/android/internal/widget/LockPatternUtils;->getNextAlarm()Ljava/lang/String;

    move-result-object v0

    .line 230
    .local v0, "nextAlarm":Ljava/lang/String;
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 231
    iget-object v1, p0, Lcom/android/keyguard/KeyguardStatusView;->mAlarmStatusView:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 232
    iget-object v1, p0, Lcom/android/keyguard/KeyguardStatusView;->mAlarmStatusView:Landroid/widget/TextView;

    const v2, 0x7f020026

    invoke-virtual {v1, v2, v3, v3, v3}, Landroid/widget/TextView;->setCompoundDrawablesWithIntrinsicBounds(IIII)V

    .line 233
    iget-object v1, p0, Lcom/android/keyguard/KeyguardStatusView;->mAlarmStatusView:Landroid/widget/TextView;

    invoke-virtual {v1, v3}, Landroid/view/View;->setVisibility(I)V

    .line 237
    :goto_0
    return-void

    .line 235
    :cond_0
    iget-object v1, p0, Lcom/android/keyguard/KeyguardStatusView;->mAlarmStatusView:Landroid/widget/TextView;

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0
.end method

.method public resetBackground()V
    .locals 1

    .prologue
    .line 200
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/keyguard/KeyguardStatusView;->mShowAltClock:Z

    .line 202
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    .line 203
    invoke-virtual {p0}, Lcom/android/keyguard/KeyguardStatusView;->refresh()V

    .line 204
    return-void
.end method

.method public setSwipeChallenge(Lcom/android/keyguard/SwipeChallengeLayout;)V
    .locals 1
    .param p1, "swiper"    # Lcom/android/keyguard/SwipeChallengeLayout;

    .prologue
    .line 185
    iget-object v0, p0, Lcom/android/keyguard/KeyguardStatusView;->mSwipeChallenge:Lcom/android/keyguard/SwipeChallengeLayout;

    if-nez v0, :cond_0

    .line 186
    iput-object p1, p0, Lcom/android/keyguard/KeyguardStatusView;->mSwipeChallenge:Lcom/android/keyguard/SwipeChallengeLayout;

    .line 188
    :cond_0
    return-void
.end method

.method public setUserActivityCallback(Lcom/android/keyguard/KeyguardHostView$UserActivityCallback;)V
    .locals 0
    .param p1, "userActivityCallback"    # Lcom/android/keyguard/KeyguardHostView$UserActivityCallback;

    .prologue
    .line 94
    iput-object p1, p0, Lcom/android/keyguard/KeyguardStatusView;->mUserActivityCallback:Lcom/android/keyguard/KeyguardHostView$UserActivityCallback;

    .line 95
    return-void
.end method

.method public showClockNotAlarm(Z)V
    .locals 0
    .param p1, "showAltClock"    # Z

    .prologue
    .line 113
    iput-boolean p1, p0, Lcom/android/keyguard/KeyguardStatusView;->mShowAltClock:Z

    .line 114
    return-void
.end method

.method public userActivity()V
    .locals 1

    .prologue
    .line 117
    iget-object v0, p0, Lcom/android/keyguard/KeyguardStatusView;->mUserActivityCallback:Lcom/android/keyguard/KeyguardHostView$UserActivityCallback;

    if-eqz v0, :cond_0

    .line 118
    iget-object v0, p0, Lcom/android/keyguard/KeyguardStatusView;->mUserActivityCallback:Lcom/android/keyguard/KeyguardHostView$UserActivityCallback;

    invoke-interface {v0}, Lcom/android/keyguard/KeyguardHostView$UserActivityCallback;->userActivity()V

    .line 120
    :cond_0
    return-void
.end method
