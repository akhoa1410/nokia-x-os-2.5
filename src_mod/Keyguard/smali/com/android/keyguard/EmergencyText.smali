.class Lcom/android/keyguard/EmergencyText;
.super Landroid/widget/TextView;
.source "EmergencyText.java"


# static fields
.field private static final TAG:Ljava/lang/String;


# instance fields
.field private final mEnabled:Z

.field private mInfoCallback:Lcom/android/keyguard/KeyguardUpdateMonitorCallback;

.field private mServiceStateSummary:Lcom/android/keyguard/KeyguardUpdateMonitor$ServiceStateSummary;

.field private mVisibilityAllowed:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 26
    const-class v0, Lcom/android/keyguard/EmergencyText;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/keyguard/EmergencyText;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    .line 57
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/android/keyguard/EmergencyText;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 58
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;

    .prologue
    .line 61
    invoke-direct {p0, p1, p2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 40
    new-instance v0, Lcom/android/keyguard/EmergencyText$1;

    invoke-direct {v0, p0}, Lcom/android/keyguard/EmergencyText$1;-><init>(Lcom/android/keyguard/EmergencyText;)V

    iput-object v0, p0, Lcom/android/keyguard/EmergencyText;->mInfoCallback:Lcom/android/keyguard/KeyguardUpdateMonitorCallback;

    .line 62
    invoke-direct {p0}, Lcom/android/keyguard/EmergencyText;->isSosIndicationsEnabled()Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/keyguard/EmergencyText;->mEnabled:Z

    .line 63
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/keyguard/EmergencyText;->mVisibilityAllowed:Z

    .line 64
    sget-object v0, Lcom/android/keyguard/KeyguardUpdateMonitor$ServiceStateSummary;->OUT_OF_SERVICE:Lcom/android/keyguard/KeyguardUpdateMonitor$ServiceStateSummary;

    iput-object v0, p0, Lcom/android/keyguard/EmergencyText;->mServiceStateSummary:Lcom/android/keyguard/KeyguardUpdateMonitor$ServiceStateSummary;

    .line 65
    return-void
.end method

.method static synthetic access$000(Lcom/android/keyguard/EmergencyText;)V
    .locals 0
    .param p0, "x0"    # Lcom/android/keyguard/EmergencyText;

    .prologue
    .line 24
    invoke-direct {p0}, Lcom/android/keyguard/EmergencyText;->handleServiceStateChanged()V

    return-void
.end method

.method private getEmergencyTextId()I
    .locals 2

    .prologue
    .line 124
    iget-boolean v0, p0, Lcom/android/keyguard/EmergencyText;->mEnabled:Z

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/android/keyguard/EmergencyText;->mVisibilityAllowed:Z

    if-eqz v0, :cond_1

    invoke-direct {p0}, Lcom/android/keyguard/EmergencyText;->isEmergencyButtonVisible()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 125
    iget-object v0, p0, Lcom/android/keyguard/EmergencyText;->mServiceStateSummary:Lcom/android/keyguard/KeyguardUpdateMonitor$ServiceStateSummary;

    sget-object v1, Lcom/android/keyguard/KeyguardUpdateMonitor$ServiceStateSummary;->OUT_OF_SERVICE:Lcom/android/keyguard/KeyguardUpdateMonitor$ServiceStateSummary;

    if-ne v0, v1, :cond_0

    .line 126
    const v0, 0x7f0500c0

    .line 131
    :goto_0
    return v0

    .line 127
    :cond_0
    iget-object v0, p0, Lcom/android/keyguard/EmergencyText;->mServiceStateSummary:Lcom/android/keyguard/KeyguardUpdateMonitor$ServiceStateSummary;

    sget-object v1, Lcom/android/keyguard/KeyguardUpdateMonitor$ServiceStateSummary;->EMERGENCY_ONLY:Lcom/android/keyguard/KeyguardUpdateMonitor$ServiceStateSummary;

    if-ne v0, v1, :cond_1

    .line 128
    const v0, 0x7f050037

    goto :goto_0

    .line 131
    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private handleServiceStateChanged()V
    .locals 2

    .prologue
    .line 102
    iget-object v0, p0, Lcom/android/keyguard/EmergencyText;->mServiceStateSummary:Lcom/android/keyguard/KeyguardUpdateMonitor$ServiceStateSummary;

    .line 103
    .local v0, "previousSummary":Lcom/android/keyguard/KeyguardUpdateMonitor$ServiceStateSummary;
    iget-object v1, p0, Lcom/android/keyguard/EmergencyText;->mContext:Landroid/content/Context;

    invoke-static {v1}, Lcom/android/keyguard/KeyguardUpdateMonitor;->getInstance(Landroid/content/Context;)Lcom/android/keyguard/KeyguardUpdateMonitor;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/keyguard/KeyguardUpdateMonitor;->getServiceStateSummary()Lcom/android/keyguard/KeyguardUpdateMonitor$ServiceStateSummary;

    move-result-object v1

    iput-object v1, p0, Lcom/android/keyguard/EmergencyText;->mServiceStateSummary:Lcom/android/keyguard/KeyguardUpdateMonitor$ServiceStateSummary;

    .line 104
    iget-object v1, p0, Lcom/android/keyguard/EmergencyText;->mServiceStateSummary:Lcom/android/keyguard/KeyguardUpdateMonitor$ServiceStateSummary;

    if-eq v0, v1, :cond_0

    .line 106
    invoke-direct {p0}, Lcom/android/keyguard/EmergencyText;->updateTextAndVisibility()V

    .line 108
    :cond_0
    return-void
.end method

.method private isEmergencyButtonVisible()Z
    .locals 3

    .prologue
    .line 144
    invoke-virtual {p0}, Lcom/android/keyguard/EmergencyText;->getRootView()Landroid/view/View;

    move-result-object v1

    const v2, 0x7f080040

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 145
    .local v0, "emergencyButton":Landroid/view/View;
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v1

    if-nez v1, :cond_0

    const/4 v1, 0x1

    :goto_0
    return v1

    :cond_0
    const/4 v1, 0x0

    goto :goto_0
.end method

.method private isSosIndicationsEnabled()Z
    .locals 4

    .prologue
    .line 135
    iget-object v1, p0, Lcom/android/keyguard/EmergencyText;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v2, "com.android.dialer"

    const-string v3, "emergency-call-indications"

    invoke-static {v1, v2, v3}, Lcom/nokia/variantsettings/VariantSettings;->getString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 137
    .local v0, "enabled":Ljava/lang/String;
    if-eqz v0, :cond_0

    const-string v1, "true"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 138
    const/4 v1, 0x1

    .line 140
    :goto_0
    return v1

    :cond_0
    const/4 v1, 0x0

    goto :goto_0
.end method

.method private updateTextAndVisibility()V
    .locals 2

    .prologue
    .line 111
    invoke-direct {p0}, Lcom/android/keyguard/EmergencyText;->getEmergencyTextId()I

    move-result v0

    .line 112
    .local v0, "text":I
    if-eqz v0, :cond_0

    .line 114
    invoke-virtual {p0, v0}, Lcom/android/keyguard/EmergencyText;->setText(I)V

    .line 115
    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Lcom/android/keyguard/EmergencyText;->setVisibility(I)V

    .line 121
    :goto_0
    return-void

    .line 118
    :cond_0
    const-string v1, ""

    invoke-virtual {p0, v1}, Lcom/android/keyguard/EmergencyText;->setText(Ljava/lang/CharSequence;)V

    .line 119
    const/16 v1, 0x8

    invoke-virtual {p0, v1}, Lcom/android/keyguard/EmergencyText;->setVisibility(I)V

    goto :goto_0
.end method


# virtual methods
.method protected onAttachedToWindow()V
    .locals 2

    .prologue
    .line 69
    invoke-super {p0}, Landroid/widget/TextView;->onAttachedToWindow()V

    .line 70
    iget-boolean v0, p0, Lcom/android/keyguard/EmergencyText;->mEnabled:Z

    if-eqz v0, :cond_0

    .line 71
    iget-object v0, p0, Lcom/android/keyguard/EmergencyText;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/android/keyguard/KeyguardUpdateMonitor;->getInstance(Landroid/content/Context;)Lcom/android/keyguard/KeyguardUpdateMonitor;

    move-result-object v0

    iget-object v1, p0, Lcom/android/keyguard/EmergencyText;->mInfoCallback:Lcom/android/keyguard/KeyguardUpdateMonitorCallback;

    invoke-virtual {v0, v1}, Lcom/android/keyguard/KeyguardUpdateMonitor;->registerCallback(Lcom/android/keyguard/KeyguardUpdateMonitorCallback;)V

    .line 72
    invoke-direct {p0}, Lcom/android/keyguard/EmergencyText;->updateTextAndVisibility()V

    .line 74
    :cond_0
    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 2

    .prologue
    .line 78
    invoke-super {p0}, Landroid/widget/TextView;->onDetachedFromWindow()V

    .line 79
    iget-boolean v0, p0, Lcom/android/keyguard/EmergencyText;->mEnabled:Z

    if-eqz v0, :cond_0

    .line 80
    iget-object v0, p0, Lcom/android/keyguard/EmergencyText;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/android/keyguard/KeyguardUpdateMonitor;->getInstance(Landroid/content/Context;)Lcom/android/keyguard/KeyguardUpdateMonitor;

    move-result-object v0

    iget-object v1, p0, Lcom/android/keyguard/EmergencyText;->mInfoCallback:Lcom/android/keyguard/KeyguardUpdateMonitorCallback;

    invoke-virtual {v0, v1}, Lcom/android/keyguard/KeyguardUpdateMonitor;->removeCallback(Lcom/android/keyguard/KeyguardUpdateMonitorCallback;)V

    .line 82
    :cond_0
    return-void
.end method

.method protected setVisibilityAllowed(Z)V
    .locals 1
    .param p1, "visibilityAllowed"    # Z

    .prologue
    .line 92
    iget-boolean v0, p0, Lcom/android/keyguard/EmergencyText;->mEnabled:Z

    if-eqz v0, :cond_0

    .line 93
    iget-boolean v0, p0, Lcom/android/keyguard/EmergencyText;->mVisibilityAllowed:Z

    if-eq p1, v0, :cond_0

    .line 94
    iput-boolean p1, p0, Lcom/android/keyguard/EmergencyText;->mVisibilityAllowed:Z

    .line 95
    invoke-direct {p0}, Lcom/android/keyguard/EmergencyText;->updateTextAndVisibility()V

    .line 98
    :cond_0
    return-void
.end method
