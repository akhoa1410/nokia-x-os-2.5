.class public Lcom/nokia/glancescreen/GlanceScreenView;
.super Landroid/widget/FrameLayout;
.source "GlanceScreenView.java"

# interfaces
.implements Lcom/nokia/glancescreen/CommandQueue$Callbacks;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/nokia/glancescreen/GlanceScreenView$NextAlarmObserver;,
        Lcom/nokia/glancescreen/GlanceScreenView$GlanceIconLoaderTask;,
        Lcom/nokia/glancescreen/GlanceScreenView$GlanceIconEntry;
    }
.end annotation


# instance fields
.field private mAlarmIcon:Landroid/widget/TextView;

.field private mAudioManager:Landroid/media/AudioManager;

.field private mBatteryIcon:Landroid/widget/TextView;

.field private final mBroadcastReceiver:Landroid/content/BroadcastReceiver;

.field private mCommandQueue:Lcom/nokia/glancescreen/CommandQueue;

.field private mContext:Landroid/content/Context;

.field private final mCriticalBatteryWarningLevel:I

.field private mGlanceIconLoaderTask:Lcom/nokia/glancescreen/GlanceScreenView$GlanceIconLoaderTask;

.field private mGlanceIcons:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Landroid/graphics/drawable/Drawable;",
            ">;"
        }
    .end annotation
.end field

.field private final mHandler:Landroid/os/Handler;

.field private final mNextAlarmObserver:Lcom/nokia/glancescreen/GlanceScreenView$NextAlarmObserver;

.field private mNotificationArea:Landroid/widget/GridView;

.field private mNotificationAreaAdapter:Lcom/nokia/glancescreen/GridAdapter;

.field private mNotificationManager:Landroid/app/INotificationManager;

.field private mSilentIcon:Landroid/widget/TextView;

.field private mVibrateIcon:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    .line 82
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/nokia/glancescreen/GlanceScreenView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 83
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;

    .prologue
    .line 86
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Lcom/nokia/glancescreen/GlanceScreenView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 87
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;
    .param p3, "defStyle"    # I

    .prologue
    const/4 v1, 0x0

    .line 90
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 64
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lcom/nokia/glancescreen/GlanceScreenView;->mHandler:Landroid/os/Handler;

    .line 66
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/nokia/glancescreen/GlanceScreenView;->mGlanceIcons:Ljava/util/ArrayList;

    .line 67
    iput-object v1, p0, Lcom/nokia/glancescreen/GlanceScreenView;->mNotificationAreaAdapter:Lcom/nokia/glancescreen/GridAdapter;

    .line 69
    iput-object v1, p0, Lcom/nokia/glancescreen/GlanceScreenView;->mGlanceIconLoaderTask:Lcom/nokia/glancescreen/GlanceScreenView$GlanceIconLoaderTask;

    .line 313
    new-instance v0, Lcom/nokia/glancescreen/GlanceScreenView$1;

    invoke-direct {v0, p0}, Lcom/nokia/glancescreen/GlanceScreenView$1;-><init>(Lcom/nokia/glancescreen/GlanceScreenView;)V

    iput-object v0, p0, Lcom/nokia/glancescreen/GlanceScreenView;->mBroadcastReceiver:Landroid/content/BroadcastReceiver;

    .line 92
    iput-object p1, p0, Lcom/nokia/glancescreen/GlanceScreenView;->mContext:Landroid/content/Context;

    .line 93
    iget-object v0, p0, Lcom/nokia/glancescreen/GlanceScreenView;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x10e0019

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v0

    iput v0, p0, Lcom/nokia/glancescreen/GlanceScreenView;->mCriticalBatteryWarningLevel:I

    .line 96
    new-instance v0, Lcom/nokia/glancescreen/GlanceScreenView$NextAlarmObserver;

    iget-object v1, p0, Lcom/nokia/glancescreen/GlanceScreenView;->mHandler:Landroid/os/Handler;

    invoke-direct {v0, p0, v1}, Lcom/nokia/glancescreen/GlanceScreenView$NextAlarmObserver;-><init>(Lcom/nokia/glancescreen/GlanceScreenView;Landroid/os/Handler;)V

    iput-object v0, p0, Lcom/nokia/glancescreen/GlanceScreenView;->mNextAlarmObserver:Lcom/nokia/glancescreen/GlanceScreenView$NextAlarmObserver;

    .line 97
    iget-object v0, p0, Lcom/nokia/glancescreen/GlanceScreenView;->mContext:Landroid/content/Context;

    const-string v1, "audio"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    iput-object v0, p0, Lcom/nokia/glancescreen/GlanceScreenView;->mAudioManager:Landroid/media/AudioManager;

    .line 98
    return-void
.end method

.method static synthetic access$000(Lcom/nokia/glancescreen/GlanceScreenView;)Ljava/util/ArrayList;
    .locals 1
    .param p0, "x0"    # Lcom/nokia/glancescreen/GlanceScreenView;

    .prologue
    .line 55
    iget-object v0, p0, Lcom/nokia/glancescreen/GlanceScreenView;->mGlanceIcons:Ljava/util/ArrayList;

    return-object v0
.end method

.method static synthetic access$100(Lcom/nokia/glancescreen/GlanceScreenView;)Landroid/content/Context;
    .locals 1
    .param p0, "x0"    # Lcom/nokia/glancescreen/GlanceScreenView;

    .prologue
    .line 55
    iget-object v0, p0, Lcom/nokia/glancescreen/GlanceScreenView;->mContext:Landroid/content/Context;

    return-object v0
.end method

.method static synthetic access$200(Lcom/nokia/glancescreen/GlanceScreenView;)Landroid/app/INotificationManager;
    .locals 1
    .param p0, "x0"    # Lcom/nokia/glancescreen/GlanceScreenView;

    .prologue
    .line 55
    iget-object v0, p0, Lcom/nokia/glancescreen/GlanceScreenView;->mNotificationManager:Landroid/app/INotificationManager;

    return-object v0
.end method

.method static synthetic access$300(Lcom/nokia/glancescreen/GlanceScreenView;)Lcom/nokia/glancescreen/GridAdapter;
    .locals 1
    .param p0, "x0"    # Lcom/nokia/glancescreen/GlanceScreenView;

    .prologue
    .line 55
    iget-object v0, p0, Lcom/nokia/glancescreen/GlanceScreenView;->mNotificationAreaAdapter:Lcom/nokia/glancescreen/GridAdapter;

    return-object v0
.end method

.method static synthetic access$500(Lcom/nokia/glancescreen/GlanceScreenView;)Landroid/widget/TextView;
    .locals 1
    .param p0, "x0"    # Lcom/nokia/glancescreen/GlanceScreenView;

    .prologue
    .line 55
    iget-object v0, p0, Lcom/nokia/glancescreen/GlanceScreenView;->mBatteryIcon:Landroid/widget/TextView;

    return-object v0
.end method

.method static synthetic access$600(Lcom/nokia/glancescreen/GlanceScreenView;)I
    .locals 1
    .param p0, "x0"    # Lcom/nokia/glancescreen/GlanceScreenView;

    .prologue
    .line 55
    iget v0, p0, Lcom/nokia/glancescreen/GlanceScreenView;->mCriticalBatteryWarningLevel:I

    return v0
.end method

.method static synthetic access$700(Lcom/nokia/glancescreen/GlanceScreenView;)V
    .locals 0
    .param p0, "x0"    # Lcom/nokia/glancescreen/GlanceScreenView;

    .prologue
    .line 55
    invoke-direct {p0}, Lcom/nokia/glancescreen/GlanceScreenView;->refreshSilentAndVibrateIcons()V

    return-void
.end method

.method static synthetic access$800(Lcom/nokia/glancescreen/GlanceScreenView;)V
    .locals 0
    .param p0, "x0"    # Lcom/nokia/glancescreen/GlanceScreenView;

    .prologue
    .line 55
    invoke-direct {p0}, Lcom/nokia/glancescreen/GlanceScreenView;->refreshAlarmIcon()V

    return-void
.end method

.method private initNotificationData()V
    .locals 6

    .prologue
    .line 141
    const-string v1, "notification"

    invoke-static {v1}, Landroid/os/ServiceManager;->getService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Landroid/app/INotificationManager$Stub;->asInterface(Landroid/os/IBinder;)Landroid/app/INotificationManager;

    move-result-object v1

    iput-object v1, p0, Lcom/nokia/glancescreen/GlanceScreenView;->mNotificationManager:Landroid/app/INotificationManager;

    .line 143
    new-instance v1, Lcom/nokia/glancescreen/CommandQueue;

    invoke-direct {v1, p0}, Lcom/nokia/glancescreen/CommandQueue;-><init>(Lcom/nokia/glancescreen/CommandQueue$Callbacks;)V

    iput-object v1, p0, Lcom/nokia/glancescreen/GlanceScreenView;->mCommandQueue:Lcom/nokia/glancescreen/CommandQueue;

    .line 145
    :try_start_0
    iget-object v1, p0, Lcom/nokia/glancescreen/GlanceScreenView;->mNotificationManager:Landroid/app/INotificationManager;

    iget-object v2, p0, Lcom/nokia/glancescreen/GlanceScreenView;->mCommandQueue:Lcom/nokia/glancescreen/CommandQueue;

    new-instance v3, Landroid/content/ComponentName;

    iget-object v4, p0, Lcom/nokia/glancescreen/GlanceScreenView;->mContext:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v3, v4, v5}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Landroid/app/ActivityManager;->getCurrentUser()I

    move-result v4

    invoke-interface {v1, v2, v3, v4}, Landroid/app/INotificationManager;->registerListener(Landroid/service/notification/INotificationListener;Landroid/content/ComponentName;I)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 154
    :goto_0
    invoke-direct {p0}, Lcom/nokia/glancescreen/GlanceScreenView;->refreshGlanceIcons()V

    .line 155
    return-void

    .line 149
    :catch_0
    move-exception v0

    .line 150
    .local v0, "e":Landroid/os/RemoteException;
    const-string v1, "GlanceScreenView"

    const-string v2, "Failed to register notification listener in GlanceScreenView!"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 151
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_0
.end method

.method private refreshAlarmIcon()V
    .locals 3

    .prologue
    .line 115
    iget-object v1, p0, Lcom/nokia/glancescreen/GlanceScreenView;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v2, "next_alarm_formatted"

    invoke-static {v1, v2}, Landroid/provider/Settings$System;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 117
    .local v0, "nextAlarm":Ljava/lang/String;
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 118
    iget-object v1, p0, Lcom/nokia/glancescreen/GlanceScreenView;->mAlarmIcon:Landroid/widget/TextView;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 122
    :goto_0
    return-void

    .line 120
    :cond_0
    iget-object v1, p0, Lcom/nokia/glancescreen/GlanceScreenView;->mAlarmIcon:Landroid/widget/TextView;

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0
.end method

.method private refreshGlanceIcons()V
    .locals 2

    .prologue
    .line 304
    const-string v0, "GlanceScreenView"

    const-string v1, "Refreshing glance notification icons"

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 305
    iget-object v0, p0, Lcom/nokia/glancescreen/GlanceScreenView;->mGlanceIconLoaderTask:Lcom/nokia/glancescreen/GlanceScreenView$GlanceIconLoaderTask;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/nokia/glancescreen/GlanceScreenView;->mGlanceIconLoaderTask:Lcom/nokia/glancescreen/GlanceScreenView$GlanceIconLoaderTask;

    invoke-virtual {v0}, Landroid/os/AsyncTask;->getStatus()Landroid/os/AsyncTask$Status;

    move-result-object v0

    sget-object v1, Landroid/os/AsyncTask$Status;->RUNNING:Landroid/os/AsyncTask$Status;

    if-ne v0, v1, :cond_0

    .line 306
    const-string v0, "GlanceScreenView"

    const-string v1, "GlanceIconLoaderTask already running, cancelling and rerunning from start"

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 307
    iget-object v0, p0, Lcom/nokia/glancescreen/GlanceScreenView;->mGlanceIconLoaderTask:Lcom/nokia/glancescreen/GlanceScreenView$GlanceIconLoaderTask;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/os/AsyncTask;->cancel(Z)Z

    .line 309
    :cond_0
    new-instance v0, Lcom/nokia/glancescreen/GlanceScreenView$GlanceIconLoaderTask;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/nokia/glancescreen/GlanceScreenView$GlanceIconLoaderTask;-><init>(Lcom/nokia/glancescreen/GlanceScreenView;Lcom/nokia/glancescreen/GlanceScreenView$1;)V

    iput-object v0, p0, Lcom/nokia/glancescreen/GlanceScreenView;->mGlanceIconLoaderTask:Lcom/nokia/glancescreen/GlanceScreenView$GlanceIconLoaderTask;

    .line 310
    iget-object v0, p0, Lcom/nokia/glancescreen/GlanceScreenView;->mGlanceIconLoaderTask:Lcom/nokia/glancescreen/GlanceScreenView$GlanceIconLoaderTask;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Void;

    invoke-virtual {v0, v1}, Landroid/os/AsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    .line 311
    return-void
.end method

.method private refreshSilentAndVibrateIcons()V
    .locals 3

    .prologue
    const/4 v2, 0x0

    const/16 v1, 0x8

    .line 125
    iget-object v0, p0, Lcom/nokia/glancescreen/GlanceScreenView;->mAudioManager:Landroid/media/AudioManager;

    invoke-virtual {v0}, Landroid/media/AudioManager;->getRingerMode()I

    move-result v0

    packed-switch v0, :pswitch_data_0

    .line 135
    iget-object v0, p0, Lcom/nokia/glancescreen/GlanceScreenView;->mSilentIcon:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 136
    iget-object v0, p0, Lcom/nokia/glancescreen/GlanceScreenView;->mVibrateIcon:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 138
    :goto_0
    return-void

    .line 127
    :pswitch_0
    iget-object v0, p0, Lcom/nokia/glancescreen/GlanceScreenView;->mSilentIcon:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 128
    iget-object v0, p0, Lcom/nokia/glancescreen/GlanceScreenView;->mVibrateIcon:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    .line 131
    :pswitch_1
    iget-object v0, p0, Lcom/nokia/glancescreen/GlanceScreenView;->mSilentIcon:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 132
    iget-object v0, p0, Lcom/nokia/glancescreen/GlanceScreenView;->mVibrateIcon:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    .line 125
    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method


# virtual methods
.method public initViews()V
    .locals 3

    .prologue
    .line 101
    const/high16 v0, 0x7f070000

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/GridView;

    iput-object v0, p0, Lcom/nokia/glancescreen/GlanceScreenView;->mNotificationArea:Landroid/widget/GridView;

    .line 102
    new-instance v0, Lcom/nokia/glancescreen/GridAdapter;

    iget-object v1, p0, Lcom/nokia/glancescreen/GlanceScreenView;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/nokia/glancescreen/GlanceScreenView;->mGlanceIcons:Ljava/util/ArrayList;

    invoke-direct {v0, v1, v2}, Lcom/nokia/glancescreen/GridAdapter;-><init>(Landroid/content/Context;Ljava/util/ArrayList;)V

    iput-object v0, p0, Lcom/nokia/glancescreen/GlanceScreenView;->mNotificationAreaAdapter:Lcom/nokia/glancescreen/GridAdapter;

    .line 103
    iget-object v0, p0, Lcom/nokia/glancescreen/GlanceScreenView;->mNotificationArea:Landroid/widget/GridView;

    iget-object v1, p0, Lcom/nokia/glancescreen/GlanceScreenView;->mNotificationAreaAdapter:Lcom/nokia/glancescreen/GridAdapter;

    invoke-virtual {v0, v1}, Landroid/widget/GridView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 106
    iget-object v0, p0, Lcom/nokia/glancescreen/GlanceScreenView;->mNotificationArea:Landroid/widget/GridView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/AdapterView;->setFocusable(Z)V

    .line 108
    const v0, 0x7f070005

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/nokia/glancescreen/GlanceScreenView;->mBatteryIcon:Landroid/widget/TextView;

    .line 109
    const v0, 0x7f070006

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/nokia/glancescreen/GlanceScreenView;->mSilentIcon:Landroid/widget/TextView;

    .line 110
    const v0, 0x7f070007

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/nokia/glancescreen/GlanceScreenView;->mVibrateIcon:Landroid/widget/TextView;

    .line 111
    const v0, 0x7f070008

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/nokia/glancescreen/GlanceScreenView;->mAlarmIcon:Landroid/widget/TextView;

    .line 112
    return-void
.end method

.method public notificationAdded()V
    .locals 0

    .prologue
    .line 361
    invoke-direct {p0}, Lcom/nokia/glancescreen/GlanceScreenView;->refreshGlanceIcons()V

    .line 362
    return-void
.end method

.method public notificationRemoved()V
    .locals 0

    .prologue
    .line 366
    invoke-direct {p0}, Lcom/nokia/glancescreen/GlanceScreenView;->refreshGlanceIcons()V

    .line 367
    return-void
.end method

.method protected onAttachedToWindow()V
    .locals 6

    .prologue
    .line 159
    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    .line 161
    iget-object v1, p0, Lcom/nokia/glancescreen/GlanceScreenView;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v2, "next_alarm_formatted"

    invoke-static {v2}, Landroid/provider/Settings$System;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    const/4 v3, 0x0

    iget-object v4, p0, Lcom/nokia/glancescreen/GlanceScreenView;->mNextAlarmObserver:Lcom/nokia/glancescreen/GlanceScreenView$NextAlarmObserver;

    const/4 v5, -0x1

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;I)V

    .line 165
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 166
    .local v0, "filter":Landroid/content/IntentFilter;
    const-string v1, "android.intent.action.BATTERY_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 167
    const-string v1, "android.media.RINGER_MODE_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 169
    iget-object v1, p0, Lcom/nokia/glancescreen/GlanceScreenView;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/nokia/glancescreen/GlanceScreenView;->mBroadcastReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 171
    invoke-direct {p0}, Lcom/nokia/glancescreen/GlanceScreenView;->initNotificationData()V

    .line 172
    invoke-direct {p0}, Lcom/nokia/glancescreen/GlanceScreenView;->refreshAlarmIcon()V

    .line 173
    invoke-direct {p0}, Lcom/nokia/glancescreen/GlanceScreenView;->refreshSilentAndVibrateIcons()V

    .line 174
    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 4

    .prologue
    .line 178
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    .line 180
    iget-object v1, p0, Lcom/nokia/glancescreen/GlanceScreenView;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    iget-object v2, p0, Lcom/nokia/glancescreen/GlanceScreenView;->mNextAlarmObserver:Lcom/nokia/glancescreen/GlanceScreenView$NextAlarmObserver;

    invoke-virtual {v1, v2}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V

    .line 181
    iget-object v1, p0, Lcom/nokia/glancescreen/GlanceScreenView;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/nokia/glancescreen/GlanceScreenView;->mBroadcastReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v1, v2}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 183
    :try_start_0
    iget-object v1, p0, Lcom/nokia/glancescreen/GlanceScreenView;->mNotificationManager:Landroid/app/INotificationManager;

    iget-object v2, p0, Lcom/nokia/glancescreen/GlanceScreenView;->mCommandQueue:Lcom/nokia/glancescreen/CommandQueue;

    invoke-static {}, Landroid/app/ActivityManager;->getCurrentUser()I

    move-result v3

    invoke-interface {v1, v2, v3}, Landroid/app/INotificationManager;->unregisterListener(Landroid/service/notification/INotificationListener;I)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 188
    :goto_0
    iget-object v1, p0, Lcom/nokia/glancescreen/GlanceScreenView;->mGlanceIconLoaderTask:Lcom/nokia/glancescreen/GlanceScreenView$GlanceIconLoaderTask;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/nokia/glancescreen/GlanceScreenView;->mGlanceIconLoaderTask:Lcom/nokia/glancescreen/GlanceScreenView$GlanceIconLoaderTask;

    invoke-virtual {v1}, Landroid/os/AsyncTask;->getStatus()Landroid/os/AsyncTask$Status;

    move-result-object v1

    sget-object v2, Landroid/os/AsyncTask$Status;->RUNNING:Landroid/os/AsyncTask$Status;

    if-ne v1, v2, :cond_0

    .line 189
    const-string v1, "GlanceScreenView"

    const-string v2, "GlanceIconLoaderTask running when detaching window, cancelling it"

    invoke-static {v1, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 190
    iget-object v1, p0, Lcom/nokia/glancescreen/GlanceScreenView;->mGlanceIconLoaderTask:Lcom/nokia/glancescreen/GlanceScreenView$GlanceIconLoaderTask;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/os/AsyncTask;->cancel(Z)Z

    .line 192
    :cond_0
    return-void

    .line 184
    :catch_0
    move-exception v0

    .line 185
    .local v0, "e":Landroid/os/RemoteException;
    const-string v1, "GlanceScreenView"

    const-string v2, "Failed to unregister notification listener in GlanceScreenView!"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 186
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_0
.end method
