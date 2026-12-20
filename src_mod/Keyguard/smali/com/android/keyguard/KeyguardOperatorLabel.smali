.class public Lcom/android/keyguard/KeyguardOperatorLabel;
.super Landroid/widget/TextView;
.source "KeyguardOperatorLabel.java"


# instance fields
.field private mBroadcastReceiver:Landroid/content/BroadcastReceiver;

.field private final mContext:Landroid/content/Context;

.field private mDualSim:Z

.field private mOperatorStringSim1:Ljava/lang/String;

.field private mOperatorStringSim2:Ljava/lang/String;

.field private mVariantSet:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;

    .prologue
    .line 39
    invoke-direct {p0, p1, p2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 33
    const-string v0, ""

    iput-object v0, p0, Lcom/android/keyguard/KeyguardOperatorLabel;->mOperatorStringSim1:Ljava/lang/String;

    .line 34
    const-string v0, ""

    iput-object v0, p0, Lcom/android/keyguard/KeyguardOperatorLabel;->mOperatorStringSim2:Ljava/lang/String;

    .line 74
    new-instance v0, Lcom/android/keyguard/KeyguardOperatorLabel$1;

    invoke-direct {v0, p0}, Lcom/android/keyguard/KeyguardOperatorLabel$1;-><init>(Lcom/android/keyguard/KeyguardOperatorLabel;)V

    iput-object v0, p0, Lcom/android/keyguard/KeyguardOperatorLabel;->mBroadcastReceiver:Landroid/content/BroadcastReceiver;

    .line 40
    iput-object p1, p0, Lcom/android/keyguard/KeyguardOperatorLabel;->mContext:Landroid/content/Context;

    .line 41
    invoke-static {}, Landroid/telephony/MSimTelephonyManager;->getDefault()Landroid/telephony/MSimTelephonyManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/telephony/MSimTelephonyManager;->isMultiSimEnabled()Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/keyguard/KeyguardOperatorLabel;->mDualSim:Z

    .line 42
    iget-boolean v0, p0, Lcom/android/keyguard/KeyguardOperatorLabel;->mDualSim:Z

    if-eqz v0, :cond_0

    .line 43
    const/4 v0, 0x2

    invoke-super {p0, v0}, Landroid/widget/TextView;->setLines(I)V

    .line 45
    :cond_0
    invoke-direct {p0}, Lcom/android/keyguard/KeyguardOperatorLabel;->checkVisibility()V

    .line 46
    return-void
.end method

.method static synthetic access$000(Lcom/android/keyguard/KeyguardOperatorLabel;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/android/keyguard/KeyguardOperatorLabel;

    .prologue
    .line 29
    iget-object v0, p0, Lcom/android/keyguard/KeyguardOperatorLabel;->mOperatorStringSim1:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$002(Lcom/android/keyguard/KeyguardOperatorLabel;Ljava/lang/String;)Ljava/lang/String;
    .locals 0
    .param p0, "x0"    # Lcom/android/keyguard/KeyguardOperatorLabel;
    .param p1, "x1"    # Ljava/lang/String;

    .prologue
    .line 29
    iput-object p1, p0, Lcom/android/keyguard/KeyguardOperatorLabel;->mOperatorStringSim1:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$100(Lcom/android/keyguard/KeyguardOperatorLabel;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/android/keyguard/KeyguardOperatorLabel;

    .prologue
    .line 29
    iget-object v0, p0, Lcom/android/keyguard/KeyguardOperatorLabel;->mOperatorStringSim2:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$102(Lcom/android/keyguard/KeyguardOperatorLabel;Ljava/lang/String;)Ljava/lang/String;
    .locals 0
    .param p0, "x0"    # Lcom/android/keyguard/KeyguardOperatorLabel;
    .param p1, "x1"    # Ljava/lang/String;

    .prologue
    .line 29
    iput-object p1, p0, Lcom/android/keyguard/KeyguardOperatorLabel;->mOperatorStringSim2:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$200(Lcom/android/keyguard/KeyguardOperatorLabel;)Z
    .locals 1
    .param p0, "x0"    # Lcom/android/keyguard/KeyguardOperatorLabel;

    .prologue
    .line 29
    iget-boolean v0, p0, Lcom/android/keyguard/KeyguardOperatorLabel;->mDualSim:Z

    return v0
.end method

.method private checkVisibility()V
    .locals 4

    .prologue
    .line 54
    :try_start_0
    iget-object v1, p0, Lcom/android/keyguard/KeyguardOperatorLabel;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v2, "com.android.keyguard"

    const-string v3, "lockscreen-operator-label"

    invoke-static {v1, v2, v3}, Lcom/nokia/variantsettings/VariantSettings;->getBoolean(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    iput-boolean v1, p0, Lcom/android/keyguard/KeyguardOperatorLabel;->mVariantSet:Z
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    .line 59
    :goto_0
    const/4 v1, 0x1

    iget-boolean v2, p0, Lcom/android/keyguard/KeyguardOperatorLabel;->mVariantSet:Z

    if-ne v1, v2, :cond_0

    .line 60
    invoke-direct {p0}, Lcom/android/keyguard/KeyguardOperatorLabel;->subscribeBroadcasts()V

    .line 62
    :cond_0
    return-void

    .line 56
    :catch_0
    move-exception v0

    .line 57
    .local v0, "e":Landroid/content/pm/PackageManager$NameNotFoundException;
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/android/keyguard/KeyguardOperatorLabel;->mVariantSet:Z

    goto :goto_0
.end method

.method private subscribeBroadcasts()V
    .locals 3

    .prologue
    .line 65
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 66
    .local v0, "filter":Landroid/content/IntentFilter;
    const-string v1, "android.provider.Telephony.SPN_STRINGS_UPDATED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 67
    const-string v1, "android.provider.Telephony.SPN_STRINGS_UPDATED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 68
    iget-boolean v1, p0, Lcom/android/keyguard/KeyguardOperatorLabel;->mDualSim:Z

    if-eqz v1, :cond_0

    .line 69
    const-string v1, "android.provider.Telephony.SUB1_SPN_STRINGS_UPDATED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 71
    :cond_0
    iget-object v1, p0, Lcom/android/keyguard/KeyguardOperatorLabel;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/android/keyguard/KeyguardOperatorLabel;->mBroadcastReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 72
    return-void
.end method


# virtual methods
.method public isKeyguardOperatorLabelEnabled()Z
    .locals 1

    .prologue
    .line 49
    iget-boolean v0, p0, Lcom/android/keyguard/KeyguardOperatorLabel;->mVariantSet:Z

    return v0
.end method
