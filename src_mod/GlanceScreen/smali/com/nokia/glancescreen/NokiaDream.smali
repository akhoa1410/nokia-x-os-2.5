.class public Lcom/nokia/glancescreen/NokiaDream;
.super Landroid/service/dreams/DreamService;
.source "NokiaDream.java"


# instance fields
.field private mGlanceClockView:Landroid/view/View;

.field private mGlanceScreenView:Lcom/nokia/glancescreen/GlanceScreenView;

.field private final mHandler:Landroid/os/Handler;

.field private mMoverRunnable:Lcom/nokia/glancescreen/GlanceScreenMoverRunnable;


# direct methods
.method public constructor <init>()V
    .locals 1

    .prologue
    .line 19
    invoke-direct {p0}, Landroid/service/dreams/DreamService;-><init>()V

    .line 26
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lcom/nokia/glancescreen/NokiaDream;->mHandler:Landroid/os/Handler;

    return-void
.end method

.method private initRequiredModes()V
    .locals 1

    .prologue
    const/4 v0, 0x1

    .line 60
    invoke-virtual {p0, v0}, Landroid/service/dreams/DreamService;->setInteractive(Z)V

    .line 61
    invoke-virtual {p0, v0}, Landroid/service/dreams/DreamService;->setFullscreen(Z)V

    .line 62
    invoke-virtual {p0, v0}, Landroid/service/dreams/DreamService;->setLowProfile(Z)V

    .line 63
    return-void
.end method


# virtual methods
.method public onAttachedToWindow()V
    .locals 4

    .prologue
    .line 46
    invoke-super {p0}, Landroid/service/dreams/DreamService;->onAttachedToWindow()V

    .line 48
    iget-object v0, p0, Lcom/nokia/glancescreen/NokiaDream;->mGlanceScreenView:Lcom/nokia/glancescreen/GlanceScreenView;

    invoke-virtual {p0, v0}, Landroid/service/dreams/DreamService;->setContentView(Landroid/view/View;)V

    .line 49
    iget-object v0, p0, Lcom/nokia/glancescreen/NokiaDream;->mGlanceScreenView:Lcom/nokia/glancescreen/GlanceScreenView;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/view/View;->setSystemUiVisibility(I)V

    .line 50
    iget-object v0, p0, Lcom/nokia/glancescreen/NokiaDream;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/nokia/glancescreen/NokiaDream;->mMoverRunnable:Lcom/nokia/glancescreen/GlanceScreenMoverRunnable;

    const-wide/32 v2, 0xea60

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 51
    return-void
.end method

.method public onCreate()V
    .locals 6

    .prologue
    .line 30
    invoke-super {p0}, Landroid/service/dreams/DreamService;->onCreate()V

    .line 31
    invoke-direct {p0}, Lcom/nokia/glancescreen/NokiaDream;->initRequiredModes()V

    .line 32
    const/4 v1, 0x5

    invoke-virtual {p0, v1}, Landroid/service/dreams/DreamService;->setOrientation(I)V

    .line 34
    const-string v1, "layout_inflater"

    invoke-virtual {p0, v1}, Landroid/content/ContextWrapper;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/LayoutInflater;

    .line 35
    .local v0, "mInflater":Landroid/view/LayoutInflater;
    const/high16 v1, 0x7f030000

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/nokia/glancescreen/GlanceScreenView;

    iput-object v1, p0, Lcom/nokia/glancescreen/NokiaDream;->mGlanceScreenView:Lcom/nokia/glancescreen/GlanceScreenView;

    .line 36
    iget-object v1, p0, Lcom/nokia/glancescreen/NokiaDream;->mGlanceScreenView:Lcom/nokia/glancescreen/GlanceScreenView;

    invoke-virtual {v1}, Lcom/nokia/glancescreen/GlanceScreenView;->initViews()V

    .line 38
    new-instance v1, Lcom/nokia/glancescreen/GlanceScreenMoverRunnable;

    iget-object v2, p0, Lcom/nokia/glancescreen/NokiaDream;->mHandler:Landroid/os/Handler;

    invoke-direct {v1, v2}, Lcom/nokia/glancescreen/GlanceScreenMoverRunnable;-><init>(Landroid/os/Handler;)V

    iput-object v1, p0, Lcom/nokia/glancescreen/NokiaDream;->mMoverRunnable:Lcom/nokia/glancescreen/GlanceScreenMoverRunnable;

    .line 40
    iget-object v1, p0, Lcom/nokia/glancescreen/NokiaDream;->mGlanceScreenView:Lcom/nokia/glancescreen/GlanceScreenView;

    const v2, 0x7f070001

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    iput-object v1, p0, Lcom/nokia/glancescreen/NokiaDream;->mGlanceClockView:Landroid/view/View;

    .line 41
    iget-object v1, p0, Lcom/nokia/glancescreen/NokiaDream;->mMoverRunnable:Lcom/nokia/glancescreen/GlanceScreenMoverRunnable;

    iget-object v2, p0, Lcom/nokia/glancescreen/NokiaDream;->mGlanceScreenView:Lcom/nokia/glancescreen/GlanceScreenView;

    iget-object v3, p0, Lcom/nokia/glancescreen/NokiaDream;->mGlanceClockView:Landroid/view/View;

    const/4 v4, 0x0

    const/16 v5, 0x32

    invoke-virtual {v1, v2, v3, v4, v5}, Lcom/nokia/glancescreen/GlanceScreenMoverRunnable;->registerViews(Landroid/view/View;Landroid/view/View;II)V

    .line 42
    return-void
.end method

.method public onDetachedFromWindow()V
    .locals 2

    .prologue
    .line 55
    invoke-super {p0}, Landroid/service/dreams/DreamService;->onDetachedFromWindow()V

    .line 56
    iget-object v0, p0, Lcom/nokia/glancescreen/NokiaDream;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/nokia/glancescreen/NokiaDream;->mMoverRunnable:Lcom/nokia/glancescreen/GlanceScreenMoverRunnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 57
    return-void
.end method
