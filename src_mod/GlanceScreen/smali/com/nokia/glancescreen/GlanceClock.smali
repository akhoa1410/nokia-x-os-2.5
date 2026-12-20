.class public Lcom/nokia/glancescreen/GlanceClock;
.super Landroid/widget/RelativeLayout;
.source "GlanceClock.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/nokia/glancescreen/GlanceClock$TimeChangedReceiver;
    }
.end annotation


# instance fields
.field private mCalendar:Ljava/util/Calendar;

.field private mContext:Landroid/content/Context;

.field private mFormat:Ljava/lang/String;

.field private final mHandler:Landroid/os/Handler;

.field private mIntentReceiver:Landroid/content/BroadcastReceiver;

.field private mTimeDisplayHours:Landroid/widget/TextView;

.field private mTimeDisplayMinutes:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    .line 45
    invoke-direct {p0, p1}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    .line 41
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lcom/nokia/glancescreen/GlanceClock;->mHandler:Landroid/os/Handler;

    .line 46
    iput-object p1, p0, Lcom/nokia/glancescreen/GlanceClock;->mContext:Landroid/content/Context;

    .line 47
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;

    .prologue
    .line 50
    invoke-direct {p0, p1, p2}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 41
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lcom/nokia/glancescreen/GlanceClock;->mHandler:Landroid/os/Handler;

    .line 51
    iput-object p1, p0, Lcom/nokia/glancescreen/GlanceClock;->mContext:Landroid/content/Context;

    .line 52
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;
    .param p3, "defStyle"    # I

    .prologue
    .line 55
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 41
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lcom/nokia/glancescreen/GlanceClock;->mHandler:Landroid/os/Handler;

    .line 56
    iput-object p1, p0, Lcom/nokia/glancescreen/GlanceClock;->mContext:Landroid/content/Context;

    .line 57
    return-void
.end method

.method static synthetic access$002(Lcom/nokia/glancescreen/GlanceClock;Ljava/util/Calendar;)Ljava/util/Calendar;
    .locals 0
    .param p0, "x0"    # Lcom/nokia/glancescreen/GlanceClock;
    .param p1, "x1"    # Ljava/util/Calendar;

    .prologue
    .line 28
    iput-object p1, p0, Lcom/nokia/glancescreen/GlanceClock;->mCalendar:Ljava/util/Calendar;

    return-object p1
.end method

.method static synthetic access$100(Lcom/nokia/glancescreen/GlanceClock;)V
    .locals 0
    .param p0, "x0"    # Lcom/nokia/glancescreen/GlanceClock;

    .prologue
    .line 28
    invoke-direct {p0}, Lcom/nokia/glancescreen/GlanceClock;->updateTime()V

    return-void
.end method

.method static synthetic access$200(Lcom/nokia/glancescreen/GlanceClock;)Landroid/os/Handler;
    .locals 1
    .param p0, "x0"    # Lcom/nokia/glancescreen/GlanceClock;

    .prologue
    .line 28
    iget-object v0, p0, Lcom/nokia/glancescreen/GlanceClock;->mHandler:Landroid/os/Handler;

    return-object v0
.end method

.method private setDateFormat()V
    .locals 1

    .prologue
    .line 134
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_24h

    invoke-static {v0}, Landroid/text/format/DateFormat;->is24HourFormat(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    :cond_24h
    const-string v0, "HH:mm"

    :goto_0
    iput-object v0, p0, Lcom/nokia/glancescreen/GlanceClock;->mFormat:Ljava/lang/String;

    .line 136
    return-void

    .line 134
    :cond_0
    const-string v0, "h:mm"

    goto :goto_0
.end method

.method private updateTime()V
    .locals 5

    .prologue
    :try_start_0
    iget-object v2, p0, Lcom/nokia/glancescreen/GlanceClock;->mCalendar:Ljava/util/Calendar;

    if-nez v2, :cond_cal_ok

    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v2

    iput-object v2, p0, Lcom/nokia/glancescreen/GlanceClock;->mCalendar:Ljava/util/Calendar;

    :cond_cal_ok
    iget-object v2, p0, Lcom/nokia/glancescreen/GlanceClock;->mTimeDisplayHours:Landroid/widget/TextView;

    if-nez v2, :cond_h_found

    const v2, 0x7f070002

    invoke-virtual {p0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    iput-object v2, p0, Lcom/nokia/glancescreen/GlanceClock;->mTimeDisplayHours:Landroid/widget/TextView;

    :cond_h_found
    iget-object v2, p0, Lcom/nokia/glancescreen/GlanceClock;->mTimeDisplayMinutes:Landroid/widget/TextView;

    if-nez v2, :cond_m_found

    const v2, 0x7f070003

    invoke-virtual {p0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    iput-object v2, p0, Lcom/nokia/glancescreen/GlanceClock;->mTimeDisplayMinutes:Landroid/widget/TextView;

    :cond_m_found
    invoke-direct {p0}, Lcom/nokia/glancescreen/GlanceClock;->setDateFormat()V

    iget-object v2, p0, Lcom/nokia/glancescreen/GlanceClock;->mCalendar:Ljava/util/Calendar;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/util/Calendar;->setTimeInMillis(J)V

    iget-object v2, p0, Lcom/nokia/glancescreen/GlanceClock;->mFormat:Ljava/lang/String;

    if-nez v2, :cond_fmt_ok

    const-string v2, "HH:mm"

    :cond_fmt_ok
    iget-object v3, p0, Lcom/nokia/glancescreen/GlanceClock;->mCalendar:Ljava/util/Calendar;

    invoke-static {v2, v3}, Landroid/text/format/DateFormat;->format(Ljava/lang/CharSequence;Ljava/util/Calendar;)Ljava/lang/CharSequence;

    move-result-object v0

    iget-object v2, p0, Lcom/nokia/glancescreen/GlanceClock;->mTimeDisplayHours:Landroid/widget/TextView;

    if-eqz v2, :cond_min

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setSingleLine(Z)V

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_min
    iget-object v2, p0, Lcom/nokia/glancescreen/GlanceClock;->mTimeDisplayMinutes:Landroid/widget/TextView;

    if-eqz v2, :cond_date

    const/16 v3, 0x8

    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V

    const-string v3, ""

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_date
    const v2, 0x7f07000a

    invoke-virtual {p0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    if-eqz v2, :cond_inv

    instance-of v3, v2, Landroid/widget/TextClock;

    if-eqz v3, :cond_inv

    check-cast v2, Landroid/widget/TextClock;

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setSingleLine(Z)V

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    const-string v3, "dd/MM/yyyy"

    invoke-virtual {v2, v3}, Landroid/widget/TextClock;->setFormat24Hour(Ljava/lang/CharSequence;)V

    invoke-virtual {v2, v3}, Landroid/widget/TextClock;->setFormat12Hour(Ljava/lang/CharSequence;)V

    :cond_inv
    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :goto_done
    return-void

    :catch_0
    move-exception v0

    goto :goto_done
.end method


# virtual methods
.method protected onAttachedToWindow()V
    .locals 3

    .prologue
    .line 107
    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    .line 110
    iget-object v1, p0, Lcom/nokia/glancescreen/GlanceClock;->mIntentReceiver:Landroid/content/BroadcastReceiver;

    if-nez v1, :cond_0

    .line 111
    new-instance v1, Lcom/nokia/glancescreen/GlanceClock$TimeChangedReceiver;

    invoke-direct {v1, p0}, Lcom/nokia/glancescreen/GlanceClock$TimeChangedReceiver;-><init>(Lcom/nokia/glancescreen/GlanceClock;)V

    iput-object v1, p0, Lcom/nokia/glancescreen/GlanceClock;->mIntentReceiver:Landroid/content/BroadcastReceiver;

    .line 112
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 113
    .local v0, "filter":Landroid/content/IntentFilter;
    const-string v1, "android.intent.action.TIME_TICK"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 114
    const-string v1, "android.intent.action.TIME_SET"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 115
    const-string v1, "android.intent.action.TIMEZONE_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 116
    iget-object v1, p0, Lcom/nokia/glancescreen/GlanceClock;->mContext:Landroid/content/Context;

    if-eqz v1, :cond_0

    :try_start_reg
    iget-object v2, p0, Lcom/nokia/glancescreen/GlanceClock;->mIntentReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
    :try_end_reg
    .catch Ljava/lang/Throwable; {:try_start_reg .. :try_end_reg} :catch_reg

    goto :cond_0

    :catch_reg
    move-exception v1

    .line 119
    .end local v0    # "filter":Landroid/content/IntentFilter;
    :cond_0
    invoke-direct {p0}, Lcom/nokia/glancescreen/GlanceClock;->updateTime()V

    .line 120
    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 2

    .prologue
    .line 124
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    .line 126
    iget-object v0, p0, Lcom/nokia/glancescreen/GlanceClock;->mIntentReceiver:Landroid/content/BroadcastReceiver;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/nokia/glancescreen/GlanceClock;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_0

    :try_start_ur
    iget-object v1, p0, Lcom/nokia/glancescreen/GlanceClock;->mIntentReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_ur
    .catch Ljava/lang/Throwable; {:try_start_ur .. :try_end_ur} :catch_ur

    goto :goto_done

    :catch_ur
    move-exception v0

    :goto_done
    .line 130
    :cond_0
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/nokia/glancescreen/GlanceClock;->mIntentReceiver:Landroid/content/BroadcastReceiver;

    .line 131
    return-void
.end method

.method protected onFinishInflate()V
    .locals 2

    .prologue
    .line 95
    invoke-super {p0}, Landroid/view/View;->onFinishInflate()V

    .line 96
    const v0, 0x7f070002

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/nokia/glancescreen/GlanceClock;->mTimeDisplayHours:Landroid/widget/TextView;

    .line 98
    const v0, 0x7f070003

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/nokia/glancescreen/GlanceClock;->mTimeDisplayMinutes:Landroid/widget/TextView;

    .line 101
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    iput-object v0, p0, Lcom/nokia/glancescreen/GlanceClock;->mCalendar:Ljava/util/Calendar;

    .line 102
    invoke-direct {p0}, Lcom/nokia/glancescreen/GlanceClock;->setDateFormat()V

    .line 103
    return-void
.end method
