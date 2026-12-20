.class public Lcom/nokia/glancescreen/GlanceScreen;
.super Landroid/service/dreams/DreamService;
.source "GlanceScreen.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/nokia/glancescreen/GlanceScreen$LowPowerTimeoutRunnable;,
        Lcom/nokia/glancescreen/GlanceScreen$GlanceTimeoutRunnable;
    }
.end annotation


# instance fields
.field private mGlanceClockView:Landroid/view/View;

.field private mGlanceScreenView:Lcom/nokia/glancescreen/GlanceScreenView;

.field private mGlanceTimeout:I

.field private final mHandler:Landroid/os/Handler;

.field private mLowPowerTimeoutRunnable:Lcom/nokia/glancescreen/GlanceScreen$LowPowerTimeoutRunnable;

.field private mMoverRunnable:Lcom/nokia/glancescreen/GlanceScreenMoverRunnable;

.field private mPowerManager:Landroid/os/PowerManager;

.field private mTimeoutRunnable:Lcom/nokia/glancescreen/GlanceScreen$GlanceTimeoutRunnable;


# direct methods
.method public constructor <init>()V
    .locals 1

    .prologue
    .line 26
    invoke-direct {p0}, Landroid/service/dreams/DreamService;-><init>()V

    .line 39
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lcom/nokia/glancescreen/GlanceScreen;->mHandler:Landroid/os/Handler;

    .line 113
    return-void
.end method

.method static synthetic access$200(Lcom/nokia/glancescreen/GlanceScreen;)Lcom/nokia/glancescreen/GlanceScreenView;
    .locals 1
    .param p0, "x0"    # Lcom/nokia/glancescreen/GlanceScreen;

    .prologue
    .line 26
    iget-object v0, p0, Lcom/nokia/glancescreen/GlanceScreen;->mGlanceScreenView:Lcom/nokia/glancescreen/GlanceScreenView;

    return-object v0
.end method

.method static synthetic access$300(Lcom/nokia/glancescreen/GlanceScreen;)Lcom/nokia/glancescreen/GlanceScreen$LowPowerTimeoutRunnable;
    .locals 1
    .param p0, "x0"    # Lcom/nokia/glancescreen/GlanceScreen;

    .prologue
    .line 26
    iget-object v0, p0, Lcom/nokia/glancescreen/GlanceScreen;->mLowPowerTimeoutRunnable:Lcom/nokia/glancescreen/GlanceScreen$LowPowerTimeoutRunnable;

    return-object v0
.end method

.method static synthetic access$400(Lcom/nokia/glancescreen/GlanceScreen;)Landroid/os/Handler;
    .locals 1
    .param p0, "x0"    # Lcom/nokia/glancescreen/GlanceScreen;

    .prologue
    .line 26
    iget-object v0, p0, Lcom/nokia/glancescreen/GlanceScreen;->mHandler:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$500(Lcom/nokia/glancescreen/GlanceScreen;)Landroid/os/PowerManager;
    .locals 1
    .param p0, "x0"    # Lcom/nokia/glancescreen/GlanceScreen;

    .prologue
    .line 26
    iget-object v0, p0, Lcom/nokia/glancescreen/GlanceScreen;->mPowerManager:Landroid/os/PowerManager;

    return-object v0
.end method

.method static synthetic access$600(Lcom/nokia/glancescreen/GlanceScreen;Z)V
    .locals 0
    .param p0, "x0"    # Lcom/nokia/glancescreen/GlanceScreen;
    .param p1, "x1"    # Z

    .prologue
    .line 26
    invoke-direct {p0, p1}, Lcom/nokia/glancescreen/GlanceScreen;->setLowPowerMode(Z)V

    return-void
.end method

.method private initRequiredModes()V
    .locals 1

    .prologue
    const/4 v0, 0x1

    .line 97
    invoke-virtual {p0, v0}, Landroid/service/dreams/DreamService;->setInteractive(Z)V

    .line 98
    invoke-virtual {p0, v0}, Landroid/service/dreams/DreamService;->setFullscreen(Z)V

    .line 99
    invoke-virtual {p0, v0}, Landroid/service/dreams/DreamService;->setLowProfile(Z)V

    .line 100
    return-void
.end method

.method private setLowPowerMode(Z)V
    .locals 1
    .param p1, "on"    # Z

    .prologue
    .line 103
    iget-object v0, p0, Lcom/nokia/glancescreen/GlanceScreen;->mPowerManager:Landroid/os/PowerManager;

    invoke-virtual {v0, p1}, Landroid/os/PowerManager;->setLowPowerMode(Z)V

    .line 104
    return-void
.end method


# virtual methods
.method public dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 3
    .param p1, "event"    # Landroid/view/KeyEvent;

    .prologue
    const/4 v1, 0x1

    .line 122
    invoke-virtual {p0}, Landroid/service/dreams/DreamService;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 123
    .local v0, "window":Landroid/view/Window;
    if-eqz v0, :cond_0

    .line 124
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v2

    packed-switch v2, :pswitch_data_0

    .line 129
    invoke-virtual {v0, p1}, Landroid/view/Window;->superDispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result v1

    .line 132
    :cond_0
    :pswitch_0
    return v1

    .line 124
    nop

    :pswitch_data_0
    .packed-switch 0x18
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method public onAttachedToWindow()V
    .locals 4

    .prologue
    .line 72
    invoke-super {p0}, Landroid/service/dreams/DreamService;->onAttachedToWindow()V

    .line 74
    iget-object v0, p0, Lcom/nokia/glancescreen/GlanceScreen;->mGlanceScreenView:Lcom/nokia/glancescreen/GlanceScreenView;

    invoke-virtual {p0, v0}, Landroid/service/dreams/DreamService;->setContentView(Landroid/view/View;)V

    .line 75
    iget-object v0, p0, Lcom/nokia/glancescreen/GlanceScreen;->mGlanceScreenView:Lcom/nokia/glancescreen/GlanceScreenView;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/view/View;->setSystemUiVisibility(I)V

    .line 77
    iget-object v0, p0, Lcom/nokia/glancescreen/GlanceScreen;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/nokia/glancescreen/GlanceScreen;->mMoverRunnable:Lcom/nokia/glancescreen/GlanceScreenMoverRunnable;

    const-wide/32 v2, 0xea60

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 78
    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "glance_screen_timeout"

    const v2, 0xea60

    invoke-static {v0, v1, v2}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/nokia/glancescreen/GlanceScreen;->mGlanceTimeout:I

    .line 79
    iget v0, p0, Lcom/nokia/glancescreen/GlanceScreen;->mGlanceTimeout:I

    if-lez v0, :cond_0

    .line 80
    iget-object v0, p0, Lcom/nokia/glancescreen/GlanceScreen;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/nokia/glancescreen/GlanceScreen;->mTimeoutRunnable:Lcom/nokia/glancescreen/GlanceScreen$GlanceTimeoutRunnable;

    iget v2, p0, Lcom/nokia/glancescreen/GlanceScreen;->mGlanceTimeout:I

    int-to-long v2, v2

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 82
    :cond_0
    return-void
.end method

.method public onCreate()V
    .locals 6

    .prologue
    const/4 v3, 0x0

    .line 44
    invoke-super {p0}, Landroid/service/dreams/DreamService;->onCreate()V

    .line 45
    invoke-direct {p0}, Lcom/nokia/glancescreen/GlanceScreen;->initRequiredModes()V

    .line 46
    const/high16 v1, 0x400000

    invoke-virtual {p0, v1}, Landroid/service/dreams/DreamService;->setIgnoreFlags(I)V

    .line 47
    const/4 v1, 0x5

    invoke-virtual {p0, v1}, Landroid/service/dreams/DreamService;->setOrientation(I)V

    .line 49
    const-string v1, "layout_inflater"

    invoke-virtual {p0, v1}, Landroid/content/ContextWrapper;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/LayoutInflater;

    .line 50
    .local v0, "mInflater":Landroid/view/LayoutInflater;
    const/high16 v1, 0x7f030000

    invoke-virtual {v0, v1, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/nokia/glancescreen/GlanceScreenView;

    iput-object v1, p0, Lcom/nokia/glancescreen/GlanceScreen;->mGlanceScreenView:Lcom/nokia/glancescreen/GlanceScreenView;

    .line 51
    iget-object v1, p0, Lcom/nokia/glancescreen/GlanceScreen;->mGlanceScreenView:Lcom/nokia/glancescreen/GlanceScreenView;

    invoke-virtual {v1}, Lcom/nokia/glancescreen/GlanceScreenView;->initViews()V

    .line 53
    new-instance v1, Lcom/nokia/glancescreen/GlanceScreenMoverRunnable;

    iget-object v2, p0, Lcom/nokia/glancescreen/GlanceScreen;->mHandler:Landroid/os/Handler;

    invoke-direct {v1, v2}, Lcom/nokia/glancescreen/GlanceScreenMoverRunnable;-><init>(Landroid/os/Handler;)V

    iput-object v1, p0, Lcom/nokia/glancescreen/GlanceScreen;->mMoverRunnable:Lcom/nokia/glancescreen/GlanceScreenMoverRunnable;

    .line 54
    new-instance v1, Lcom/nokia/glancescreen/GlanceScreen$GlanceTimeoutRunnable;

    invoke-direct {v1, p0, v3}, Lcom/nokia/glancescreen/GlanceScreen$GlanceTimeoutRunnable;-><init>(Lcom/nokia/glancescreen/GlanceScreen;Lcom/nokia/glancescreen/GlanceScreen$1;)V

    iput-object v1, p0, Lcom/nokia/glancescreen/GlanceScreen;->mTimeoutRunnable:Lcom/nokia/glancescreen/GlanceScreen$GlanceTimeoutRunnable;

    .line 55
    new-instance v1, Lcom/nokia/glancescreen/GlanceScreen$LowPowerTimeoutRunnable;

    invoke-direct {v1, p0, v3}, Lcom/nokia/glancescreen/GlanceScreen$LowPowerTimeoutRunnable;-><init>(Lcom/nokia/glancescreen/GlanceScreen;Lcom/nokia/glancescreen/GlanceScreen$1;)V

    iput-object v1, p0, Lcom/nokia/glancescreen/GlanceScreen;->mLowPowerTimeoutRunnable:Lcom/nokia/glancescreen/GlanceScreen$LowPowerTimeoutRunnable;

    .line 56
    const-string v1, "power"

    invoke-virtual {p0, v1}, Landroid/content/ContextWrapper;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/PowerManager;

    iput-object v1, p0, Lcom/nokia/glancescreen/GlanceScreen;->mPowerManager:Landroid/os/PowerManager;

    .line 58
    iget-object v1, p0, Lcom/nokia/glancescreen/GlanceScreen;->mGlanceScreenView:Lcom/nokia/glancescreen/GlanceScreenView;

    const v2, 0x7f070001

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    iput-object v1, p0, Lcom/nokia/glancescreen/GlanceScreen;->mGlanceClockView:Landroid/view/View;

    .line 59
    iget-object v1, p0, Lcom/nokia/glancescreen/GlanceScreen;->mMoverRunnable:Lcom/nokia/glancescreen/GlanceScreenMoverRunnable;

    iget-object v2, p0, Lcom/nokia/glancescreen/GlanceScreen;->mGlanceScreenView:Lcom/nokia/glancescreen/GlanceScreenView;

    iget-object v3, p0, Lcom/nokia/glancescreen/GlanceScreen;->mGlanceClockView:Landroid/view/View;

    const/4 v4, 0x0

    const/16 v5, 0x32

    invoke-virtual {v1, v2, v3, v4, v5}, Lcom/nokia/glancescreen/GlanceScreenMoverRunnable;->registerViews(Landroid/view/View;Landroid/view/View;II)V

    .line 61
    iget-object v1, p0, Lcom/nokia/glancescreen/GlanceScreen;->mGlanceScreenView:Lcom/nokia/glancescreen/GlanceScreenView;

    invoke-virtual {v1}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v1

    new-instance v2, Lcom/nokia/glancescreen/GlanceScreen$1;

    invoke-direct {v2, p0}, Lcom/nokia/glancescreen/GlanceScreen$1;-><init>(Lcom/nokia/glancescreen/GlanceScreen;)V

    invoke-virtual {v1, v2}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    .line 68
    return-void
.end method

.method public onDetachedFromWindow()V
    .locals 2

    .prologue
    .line 86
    invoke-super {p0}, Landroid/service/dreams/DreamService;->onDetachedFromWindow()V

    .line 88
    iget-object v0, p0, Lcom/nokia/glancescreen/GlanceScreen;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/nokia/glancescreen/GlanceScreen;->mMoverRunnable:Lcom/nokia/glancescreen/GlanceScreenMoverRunnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 89
    iget v0, p0, Lcom/nokia/glancescreen/GlanceScreen;->mGlanceTimeout:I

    if-lez v0, :cond_0

    .line 90
    iget-object v0, p0, Lcom/nokia/glancescreen/GlanceScreen;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/nokia/glancescreen/GlanceScreen;->mTimeoutRunnable:Lcom/nokia/glancescreen/GlanceScreen$GlanceTimeoutRunnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 92
    :cond_0
    iget-object v0, p0, Lcom/nokia/glancescreen/GlanceScreen;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/nokia/glancescreen/GlanceScreen;->mLowPowerTimeoutRunnable:Lcom/nokia/glancescreen/GlanceScreen$LowPowerTimeoutRunnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 93
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/nokia/glancescreen/GlanceScreen;->setLowPowerMode(Z)V

    .line 94
    return-void
.end method
