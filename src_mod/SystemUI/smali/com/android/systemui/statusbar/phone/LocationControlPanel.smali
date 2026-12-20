.class public Lcom/android/systemui/statusbar/phone/LocationControlPanel;
.super Lcom/android/systemui/statusbar/phone/ControlPanelItem;
.source "LocationControlPanel.java"


# instance fields
.field private final mLocationButtonClickListener:Landroid/view/View$OnClickListener;

.field private mLocationToggleControlItem:Landroid/widget/ToggleButton;

.field private final mTextButtonClickListener:Landroid/view/View$OnClickListener;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "statusBar"    # Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;

    .prologue
    .line 33
    invoke-direct {p0, p1, p2}, Lcom/android/systemui/statusbar/phone/ControlPanelItem;-><init>(Landroid/content/Context;Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;)V

    .line 63
    new-instance v0, Lcom/android/systemui/statusbar/phone/LocationControlPanel$1;

    invoke-direct {v0, p0}, Lcom/android/systemui/statusbar/phone/LocationControlPanel$1;-><init>(Lcom/android/systemui/statusbar/phone/LocationControlPanel;)V

    iput-object v0, p0, Lcom/android/systemui/statusbar/phone/LocationControlPanel;->mLocationButtonClickListener:Landroid/view/View$OnClickListener;

    .line 82
    new-instance v0, Lcom/android/systemui/statusbar/phone/LocationControlPanel$2;

    invoke-direct {v0, p0}, Lcom/android/systemui/statusbar/phone/LocationControlPanel$2;-><init>(Lcom/android/systemui/statusbar/phone/LocationControlPanel;)V

    iput-object v0, p0, Lcom/android/systemui/statusbar/phone/LocationControlPanel;->mTextButtonClickListener:Landroid/view/View$OnClickListener;

    .line 34
    return-void
.end method

.method static synthetic access$000(Lcom/android/systemui/statusbar/phone/LocationControlPanel;)Landroid/widget/ToggleButton;
    .locals 1
    .param p0, "x0"    # Lcom/android/systemui/statusbar/phone/LocationControlPanel;

    .prologue
    .line 27
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/LocationControlPanel;->mLocationToggleControlItem:Landroid/widget/ToggleButton;

    return-object v0
.end method

.method static synthetic access$100(Lcom/android/systemui/statusbar/phone/LocationControlPanel;)V
    .locals 0
    .param p0, "x0"    # Lcom/android/systemui/statusbar/phone/LocationControlPanel;

    .prologue
    .line 27
    invoke-direct {p0}, Lcom/android/systemui/statusbar/phone/LocationControlPanel;->openSettings()V

    return-void
.end method

.method static synthetic access$200(Lcom/android/systemui/statusbar/phone/LocationControlPanel;)V
    .locals 0
    .param p0, "x0"    # Lcom/android/systemui/statusbar/phone/LocationControlPanel;

    .prologue
    .line 27
    invoke-direct {p0}, Lcom/android/systemui/statusbar/phone/LocationControlPanel;->updateLocationSetting()V

    return-void
.end method

.method private openSettings()V
    .locals 3

    .prologue
    .line 99
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/ControlPanelItem;->mStatusBar:Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;

    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.settings.DISPLAY_SETTINGS"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->startActivityDismissingKeyguard(Landroid/content/Intent;Z)V

    .line 101
    return-void
.end method

.method private final updateLocationSetting()V
    .locals 3

    .prologue
    .line 91
    iget-object v1, p0, Lcom/android/systemui/statusbar/phone/ControlPanelItem;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 92
    .local v0, "cr":Landroid/content/ContentResolver;
    const-string v1, "gps"

    iget-boolean v2, p0, Lcom/android/systemui/statusbar/phone/ControlPanelItem;->mSelected:Z

    invoke-static {v0, v1, v2}, Landroid/provider/Settings$Secure;->setLocationProviderEnabled(Landroid/content/ContentResolver;Ljava/lang/String;Z)V

    .line 94
    const-string v1, "network"

    iget-boolean v2, p0, Lcom/android/systemui/statusbar/phone/ControlPanelItem;->mSelected:Z

    invoke-static {v0, v1, v2}, Landroid/provider/Settings$Secure;->setLocationProviderEnabled(Landroid/content/ContentResolver;Ljava/lang/String;Z)V

    .line 96
    return-void
.end method


# virtual methods
.method public initialize()V
    .locals 2

    .prologue
    .line 38
    invoke-super {p0}, Lcom/android/systemui/statusbar/phone/ControlPanelItem;->initialize()V

    .line 40
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/ControlPanelItem;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    const v1, 0x7f070075

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ToggleButton;

    iput-object v0, p0, Lcom/android/systemui/statusbar/phone/LocationControlPanel;->mLocationToggleControlItem:Landroid/widget/ToggleButton;

    .line 41
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/LocationControlPanel;->mLocationToggleControlItem:Landroid/widget/ToggleButton;

    iget-object v1, p0, Lcom/android/systemui/statusbar/phone/LocationControlPanel;->mLocationButtonClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 43
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/ControlPanelItem;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    const v1, 0x7f070079

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/systemui/statusbar/phone/ControlPanelItem;->mTextView:Landroid/widget/TextView;

    .line 44
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/ControlPanelItem;->mTextView:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/android/systemui/statusbar/phone/LocationControlPanel;->mTextButtonClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 46
    const v0, 0x7f0a00a7

    iput v0, p0, Lcom/android/systemui/statusbar/phone/ControlPanelItem;->mTextId:I

    .line 47
    return-void
.end method

.method public refresh()V
    .locals 2

    .prologue
    .line 51
    invoke-super {p0}, Lcom/android/systemui/statusbar/phone/ControlPanelItem;->refresh()V

    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/ControlPanelItem;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/android/internal/view/RotationPolicy;->isRotationLocked(Landroid/content/Context;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    invoke-virtual {p0, v0}, Lcom/android/systemui/statusbar/phone/ControlPanelItem;->setSelected(Z)V

    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/LocationControlPanel;->mLocationToggleControlItem:Landroid/widget/ToggleButton;

    iget-boolean v1, p0, Lcom/android/systemui/statusbar/phone/ControlPanelItem;->mSelected:Z

    invoke-virtual {v0, v1}, Landroid/widget/ToggleButton;->setChecked(Z)V

    return-void
.end method
