.class public Lcom/android/keyguard/ClockView;
.super Landroid/widget/LinearLayout;
.source "ClockView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/keyguard/ClockView$FormatChangeObserver;,
        Lcom/android/keyguard/ClockView$TimeChangedReceiver;
    }
.end annotation


# instance fields
.field private mAttached:I

.field private mCalendar:Ljava/util/Calendar;

.field private mFormat:Ljava/lang/String;

.field private mFormatChangeObserver:Landroid/database/ContentObserver;

.field private final mHandler:Landroid/os/Handler;

.field private mIntentReceiver:Landroid/content/BroadcastReceiver;

.field private mTimeViewHour:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    .line 115
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/android/keyguard/ClockView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 116
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;

    .prologue
    .line 119
    invoke-direct {p0, p1, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 50
    const/4 v0, 0x0

    iput v0, p0, Lcom/android/keyguard/ClockView;->mAttached:I

    .line 53
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lcom/android/keyguard/ClockView;->mHandler:Landroid/os/Handler;

    .line 120
    return-void
.end method

.method static synthetic access$002(Lcom/android/keyguard/ClockView;Ljava/util/Calendar;)Ljava/util/Calendar;
    .locals 0
    .param p0, "x0"    # Lcom/android/keyguard/ClockView;
    .param p1, "x1"    # Ljava/util/Calendar;

    .prologue
    .line 41
    iput-object p1, p0, Lcom/android/keyguard/ClockView;->mCalendar:Ljava/util/Calendar;

    return-object p1
.end method

.method static synthetic access$100(Lcom/android/keyguard/ClockView;)Landroid/os/Handler;
    .locals 1
    .param p0, "x0"    # Lcom/android/keyguard/ClockView;

    .prologue
    .line 41
    iget-object v0, p0, Lcom/android/keyguard/ClockView;->mHandler:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$200(Lcom/android/keyguard/ClockView;)V
    .locals 0
    .param p0, "x0"    # Lcom/android/keyguard/ClockView;

    .prologue
    .line 41
    invoke-direct {p0}, Lcom/android/keyguard/ClockView;->setDateFormat()V

    return-void
.end method

.method private setDateFormat()V
    .locals 1

    .prologue
    .line 189
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_24h

    invoke-static {v0}, Landroid/text/format/DateFormat;->is24HourFormat(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    :cond_24h
    const-string v0, "HH"

    :goto_0
    iput-object v0, p0, Lcom/android/keyguard/ClockView;->mFormat:Ljava/lang/String;

    .line 190
    return-void

    .line 189
    :cond_0
    const-string v0, "h"

    goto :goto_0
.end method


# virtual methods
.method public getHourFormat()Ljava/lang/String;
    .locals 1

    .prologue
    .line 193
    iget-object v0, p0, Lcom/android/keyguard/ClockView;->mFormat:Ljava/lang/String;

    return-object v0
.end method

.method protected onAttachedToWindow()V
    .locals 6

    .prologue
    const/4 v4, 0x0

    .line 133
    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    .line 135
    iget v0, p0, Lcom/android/keyguard/ClockView;->mAttached:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/android/keyguard/ClockView;->mAttached:I

    .line 138
    iget-object v0, p0, Lcom/android/keyguard/ClockView;->mIntentReceiver:Landroid/content/BroadcastReceiver;

    if-nez v0, :cond_0

    .line 139
    new-instance v0, Lcom/android/keyguard/ClockView$TimeChangedReceiver;

    invoke-direct {v0, p0}, Lcom/android/keyguard/ClockView$TimeChangedReceiver;-><init>(Lcom/android/keyguard/ClockView;)V

    iput-object v0, p0, Lcom/android/keyguard/ClockView;->mIntentReceiver:Landroid/content/BroadcastReceiver;

    .line 140
    new-instance v3, Landroid/content/IntentFilter;

    invoke-direct {v3}, Landroid/content/IntentFilter;-><init>()V

    .line 141
    .local v3, "filter":Landroid/content/IntentFilter;
    const-string v0, "android.intent.action.TIME_TICK"

    invoke-virtual {v3, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 142
    const-string v0, "android.intent.action.TIME_SET"

    invoke-virtual {v3, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 143
    const-string v0, "android.intent.action.TIMEZONE_CHANGED"

    invoke-virtual {v3, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 144
    iget-object v0, p0, Landroid/view/View;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/android/keyguard/ClockView;->mIntentReceiver:Landroid/content/BroadcastReceiver;

    sget-object v2, Landroid/os/UserHandle;->OWNER:Landroid/os/UserHandle;

    move-object v5, v4

    :try_start_reg
    invoke-virtual/range {v0 .. v5}, Landroid/content/Context;->registerReceiverAsUser(Landroid/content/BroadcastReceiver;Landroid/os/UserHandle;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;
    :try_end_reg
    .catch Ljava/lang/Throwable; {:try_start_reg .. :try_end_reg} :catch_reg

    goto :cond_0

    :catch_reg
    move-exception v0

    .line 148
    .end local v3    # "filter":Landroid/content/IntentFilter;
    :cond_0
    iget-object v0, p0, Lcom/android/keyguard/ClockView;->mFormatChangeObserver:Landroid/database/ContentObserver;

    if-nez v0, :cond_1

    .line 149
    iget-object v0, p0, Landroid/view/View;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    if-eqz v0, :cond_1

    new-instance v1, Lcom/android/keyguard/ClockView$FormatChangeObserver;

    invoke-direct {v1, p0}, Lcom/android/keyguard/ClockView$FormatChangeObserver;-><init>(Lcom/android/keyguard/ClockView;)V

    iput-object v1, p0, Lcom/android/keyguard/ClockView;->mFormatChangeObserver:Landroid/database/ContentObserver;

    sget-object v1, Landroid/provider/Settings$System;->CONTENT_URI:Landroid/net/Uri;

    const/4 v2, 0x1

    iget-object v4, p0, Lcom/android/keyguard/ClockView;->mFormatChangeObserver:Landroid/database/ContentObserver;

    :try_start_obs
    invoke-virtual {v0, v1, v2, v4}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V
    :try_end_obs
    .catch Ljava/lang/Throwable; {:try_start_obs .. :try_end_obs} :catch_obs

    goto :cond_1

    :catch_obs
    move-exception v0

    .line 154
    :cond_1
    invoke-virtual {p0}, Lcom/android/keyguard/ClockView;->updateTime()V

    .line 155
    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 159
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    .line 161
    iget v0, p0, Lcom/android/keyguard/ClockView;->mAttached:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lcom/android/keyguard/ClockView;->mAttached:I

    .line 163
    iget-object v0, p0, Lcom/android/keyguard/ClockView;->mIntentReceiver:Landroid/content/BroadcastReceiver;

    if-eqz v0, :cond_0

    iget-object v0, p0, Landroid/view/View;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_0

    :try_start_ur
    iget-object v1, p0, Lcom/android/keyguard/ClockView;->mIntentReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_ur
    .catch Ljava/lang/Throwable; {:try_start_ur .. :try_end_ur} :catch_ur

    goto :cond_0

    :catch_ur
    move-exception v0

    .line 166
    :cond_0
    iget-object v0, p0, Lcom/android/keyguard/ClockView;->mFormatChangeObserver:Landroid/database/ContentObserver;

    if-eqz v0, :cond_1

    iget-object v0, p0, Landroid/view/View;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    if-eqz v0, :cond_1

    :try_start_uo
    iget-object v1, p0, Lcom/android/keyguard/ClockView;->mFormatChangeObserver:Landroid/database/ContentObserver;

    invoke-virtual {v0, v1}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V
    :try_end_uo
    .catch Ljava/lang/Throwable; {:try_start_uo .. :try_end_uo} :catch_uo

    goto :cond_1

    :catch_uo
    move-exception v0

    .line 171
    :cond_1
    iput-object v2, p0, Lcom/android/keyguard/ClockView;->mFormatChangeObserver:Landroid/database/ContentObserver;

    .line 172
    iput-object v2, p0, Lcom/android/keyguard/ClockView;->mIntentReceiver:Landroid/content/BroadcastReceiver;

    .line 173
    return-void
.end method

.method protected onFinishInflate()V
    .locals 1

    .prologue
    .line 124
    invoke-super {p0}, Landroid/view/View;->onFinishInflate()V

    .line 125
    const v0, 0x7f080051

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/keyguard/ClockView;->mTimeViewHour:Landroid/widget/TextView;

    .line 127
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    iput-object v0, p0, Lcom/android/keyguard/ClockView;->mCalendar:Ljava/util/Calendar;

    .line 128
    invoke-direct {p0}, Lcom/android/keyguard/ClockView;->setDateFormat()V

    .line 129
    return-void
.end method

.method public updateTime()V
    .locals 5

    .prologue
    :try_start_0
    iget-object v2, p0, Lcom/android/keyguard/ClockView;->mCalendar:Ljava/util/Calendar;

    if-nez v2, :cond_cal_ok

    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v2

    iput-object v2, p0, Lcom/android/keyguard/ClockView;->mCalendar:Ljava/util/Calendar;

    :cond_cal_ok
    iget-object v2, p0, Lcom/android/keyguard/ClockView;->mTimeViewHour:Landroid/widget/TextView;

    if-nez v2, :cond_tv_ok

    return-void

    :cond_tv_ok
    invoke-direct {p0}, Lcom/android/keyguard/ClockView;->setDateFormat()V

    iget-object v2, p0, Lcom/android/keyguard/ClockView;->mCalendar:Ljava/util/Calendar;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/util/Calendar;->setTimeInMillis(J)V

    iget-object v2, p0, Lcom/android/keyguard/ClockView;->mFormat:Ljava/lang/String;

    if-nez v2, :cond_fmt_ok

    const-string v2, "HH"

    :cond_fmt_ok
    iget-object v3, p0, Lcom/android/keyguard/ClockView;->mCalendar:Ljava/util/Calendar;

    invoke-static {v2, v3}, Landroid/text/format/DateFormat;->format(Ljava/lang/CharSequence;Ljava/util/Calendar;)Ljava/lang/CharSequence;

    move-result-object v0

    const-string v2, "mm"

    iget-object v3, p0, Lcom/android/keyguard/ClockView;->mCalendar:Ljava/util/Calendar;

    invoke-static {v2, v3}, Landroid/text/format/DateFormat;->format(Ljava/lang/CharSequence;Ljava/util/Calendar;)Ljava/lang/CharSequence;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz v0, :cond_skip_h

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    :cond_skip_h
    const-string v3, "line.separator"

    invoke-static {v3}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_sep_ok

    const-string v3, "\n"

    :cond_sep_ok
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v1, :cond_skip_m

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    :cond_skip_m
    iget-object v3, p0, Lcom/android/keyguard/ClockView;->mTimeViewHour:Landroid/widget/TextView;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :goto_done
    return-void

    :catch_0
    move-exception v0

    goto :goto_done
.end method
