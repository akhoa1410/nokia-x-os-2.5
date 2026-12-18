.class public Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;
.super Landroid/preference/PreferenceActivity;
.source "MSimMobileNetworkSubSettings.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings$NetworkChangeReceiver;
    }
.end annotation


# instance fields
.field private mAirplaneModePreference:Lcom/android/settings/multisimsettings/WrappingMultiSwitchPreference;

.field private mAutoApnVariant:Ljava/lang/String;

.field private mConnService:Landroid/net/ConnectivityManager;

.field private mDataEnabledListener:Landroid/preference/Preference$OnPreferenceChangeListener;

.field private mDataSimSettObserver:Landroid/database/ContentObserver;

.field private mDataSlot:I

.field private mDataUsageReminderSwitch:Lcom/android/settings/multisimsettings/WrappingMultiSwitchPreference;

.field private mDataUsageReminderSwitchEnabledListener:Landroid/preference/Preference$OnPreferenceChangeListener;

.field private mDdsProgressDialog:Landroid/app/ProgressDialog;

.field private mHandler:Landroid/os/Handler;

.field private mIntentFilter:Landroid/content/IntentFilter;

.field private mIsMultiSimEnabled:Z

.field private mMSimPhoneStateListener:[Landroid/telephony/PhoneStateListener;

.field private mMSimTelephonyManager:Landroid/telephony/MSimTelephonyManager;

.field private mMobileDataEnabled:Z

.field private mMobileDataRoamPreference:Lcom/android/settings/multisimsettings/WrappingMultiSwitchPreference;

.field private mMobileDataRoamingModePreference:Landroid/preference/ListPreference;

.field private mMobileDataSwitch:Lcom/android/settings/multisimsettings/WrappingMultiSwitchPreference;

.field private mMultiSimSwitchPreference:Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;

.field private mNokiaDataRoamEnabler:Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;

.field private mNokiaNetworkModePreference:Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;

.field private mNokiaNetworkModePreferenceSS:Lcom/android/settings/NokiaNetworkModePreferenceSS;

.field private mPhoneStateListener:Landroid/telephony/PhoneStateListener;

.field private mReceiver:Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings$NetworkChangeReceiver;

.field private mSetupWizardMode:Z

.field private mSim1ApnSettingsPreference:Landroid/preference/Preference;

.field private mSim1NetworkModePreference:Landroid/preference/ListPreference;

.field private mSim1NetworkSelectionPreference:Landroid/preference/Preference;

.field private mSim1PlanPreference:Landroid/preference/Preference;

.field private mSim2ApnSettingsPreference:Landroid/preference/Preference;

.field private mSim2NetworkModePreference:Landroid/preference/ListPreference;

.field private mSim2NetworkSelectionPreference:Landroid/preference/Preference;

.field private mSim2PlanPreference:Landroid/preference/Preference;

.field private mSimPlanPreference:Landroid/preference/Preference;

.field private mSwitchAirplaneModeEnabler:Lcom/android/settings/SwitchAirplaneModeEnabler;

.field private mTelephonyManager:Landroid/telephony/TelephonyManager;


# direct methods
.method public constructor <init>()V
    .locals 1

    .prologue
    .line 50
    invoke-direct {p0}, Landroid/preference/PreferenceActivity;-><init>()V

    .line 102
    const/4 v0, 0x0

    iput v0, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mDataSlot:I

    .line 126
    new-instance v0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings$1;

    invoke-direct {v0, p0}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings$1;-><init>(Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;)V

    iput-object v0, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mHandler:Landroid/os/Handler;

    .line 562
    new-instance v0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings$6;

    invoke-direct {v0, p0}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings$6;-><init>(Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;)V

    iput-object v0, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mDataUsageReminderSwitchEnabledListener:Landroid/preference/Preference$OnPreferenceChangeListener;

    .line 572
    new-instance v0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings$7;

    invoke-direct {v0, p0}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings$7;-><init>(Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;)V

    iput-object v0, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mDataEnabledListener:Landroid/preference/Preference$OnPreferenceChangeListener;

    .line 590
    return-void
.end method

.method static synthetic access$000(Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;)V
    .locals 0
    .param p0, "x0"    # Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;

    .prologue
    .line 50
    invoke-direct {p0}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->showProgressDialog()V

    return-void
.end method

.method static synthetic access$100(Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;)V
    .locals 0
    .param p0, "x0"    # Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;

    .prologue
    .line 50
    invoke-direct {p0}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->dismissProgressDialog()V

    return-void
.end method

.method static synthetic access$1000(Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;)V
    .locals 0
    .param p0, "x0"    # Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;

    .prologue
    .line 50
    invoke-direct {p0}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->setSimPlanSummary()V

    return-void
.end method

.method static synthetic access$1100(Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;Z)V
    .locals 0
    .param p0, "x0"    # Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;
    .param p1, "x1"    # Z

    .prologue
    .line 50
    invoke-direct {p0, p1}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->setDataReminderEnabled(Z)V

    return-void
.end method

.method static synthetic access$1200(Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;Z)V
    .locals 0
    .param p0, "x0"    # Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;
    .param p1, "x1"    # Z

    .prologue
    .line 50
    invoke-direct {p0, p1}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->multiSimSetMobileData(Z)V

    return-void
.end method

.method static synthetic access$200(Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;)Z
    .locals 1
    .param p0, "x0"    # Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;

    .prologue
    .line 50
    iget-boolean v0, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mMobileDataEnabled:Z

    return v0
.end method

.method static synthetic access$202(Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;Z)Z
    .locals 0
    .param p0, "x0"    # Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;
    .param p1, "x1"    # Z

    .prologue
    .line 50
    iput-boolean p1, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mMobileDataEnabled:Z

    return p1
.end method

.method static synthetic access$300(Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;)Landroid/net/ConnectivityManager;
    .locals 1
    .param p0, "x0"    # Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;

    .prologue
    .line 50
    iget-object v0, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mConnService:Landroid/net/ConnectivityManager;

    return-object v0
.end method

.method static synthetic access$400(Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;)Lcom/android/settings/multisimsettings/WrappingMultiSwitchPreference;
    .locals 1
    .param p0, "x0"    # Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;

    .prologue
    .line 50
    iget-object v0, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mMobileDataSwitch:Lcom/android/settings/multisimsettings/WrappingMultiSwitchPreference;

    return-object v0
.end method

.method static synthetic access$500(Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;)V
    .locals 0
    .param p0, "x0"    # Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;

    .prologue
    .line 50
    invoke-direct {p0}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->updateSelection()V

    return-void
.end method

.method static synthetic access$700(Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;)Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;
    .locals 1
    .param p0, "x0"    # Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;

    .prologue
    .line 50
    iget-object v0, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mMultiSimSwitchPreference:Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;

    return-object v0
.end method

.method static synthetic access$800(Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;ILandroid/telephony/ServiceState;)V
    .locals 0
    .param p0, "x0"    # Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;
    .param p1, "x1"    # I
    .param p2, "x2"    # Landroid/telephony/ServiceState;

    .prologue
    .line 50
    invoke-direct {p0, p1, p2}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->handleServiceStateChange(ILandroid/telephony/ServiceState;)V

    return-void
.end method

.method static synthetic access$900(Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;

    .prologue
    .line 50
    iget-object v0, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mAutoApnVariant:Ljava/lang/String;

    return-object v0
.end method

.method private dismissProgressDialog()V
    .locals 1

    .prologue
    .line 729
    iget-object v0, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mDdsProgressDialog:Landroid/app/ProgressDialog;

    if-eqz v0, :cond_0

    .line 730
    iget-object v0, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mDdsProgressDialog:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->dismiss()V

    .line 732
    :cond_0
    return-void
.end method

.method private getCurrentApn()Ljava/lang/String;
    .locals 7

    .prologue
    const/4 v3, 0x0

    const/4 v5, 0x0

    .line 735
    const v0, 0x7f0b0789

    invoke-virtual {p0, v0}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->getString(I)Ljava/lang/String;

    move-result-object v6

    .line 737
    iget-boolean v0, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mIsMultiSimEnabled:Z

    if-eqz v0, :cond_0

    .line 738
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "content://telephony/carriers/preferapn/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mDataSlot:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    .line 743
    :goto_0
    invoke-virtual {p0}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/String;

    const-string v4, "name"

    aput-object v4, v2, v5

    const-string v5, "name ASC"

    move-object v4, v3

    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    .line 746
    if-eqz v1, :cond_2

    .line 748
    :try_start_0
    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 749
    const/4 v0, 0x0

    invoke-interface {v1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-result-object v0

    .line 752
    :goto_1
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 755
    :goto_2
    return-object v0

    .line 741
    :cond_0
    const-string v0, "content://telephony/carriers/preferapn"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    goto :goto_0

    .line 752
    :catchall_0
    move-exception v0

    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    throw v0

    :cond_1
    move-object v0, v6

    goto :goto_1

    :cond_2
    move-object v0, v6

    goto :goto_2
.end method

.method private handleServiceStateChange(ILandroid/telephony/ServiceState;)V
    .locals 8
    .param p1, "subscription"    # I
    .param p2, "serviceState"    # Landroid/telephony/ServiceState;

    .prologue
    const/4 v0, 0x1

    const/4 v4, 0x0

    .line 638
    const-string v5, "MSimMobileNetworkSubSettings"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "handleServiceStateChange: subscription = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 639
    invoke-virtual {p0}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v5

    const-string v6, "airplane_mode_on"

    invoke-static {v5, v6, v4}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v5

    if-ne v5, v0, :cond_1

    .line 642
    .local v0, "isFlightMode":Z
    :goto_0
    const-string v4, "MSimMobileNetworkSubSettings"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "handleServiceStateChange: flightMode = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 644
    const/4 v2, 0x0

    .line 646
    .local v2, "networkStr":Ljava/lang/String;
    if-eqz v0, :cond_2

    .line 647
    const-string v4, "MSimMobileNetworkSubSettings"

    const-string v5, "handleServiceStateChange: Fligth mode."

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 648
    invoke-virtual {p0}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v5, 0x7f0b078d

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 672
    :cond_0
    :goto_1
    if-nez p1, :cond_5

    .line 673
    iget-object v4, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mSim1NetworkSelectionPreference:Landroid/preference/Preference;

    invoke-virtual {v4, v2}, Landroid/preference/Preference;->setSummary(Ljava/lang/CharSequence;)V

    .line 674
    const-string v4, "MSimMobileNetworkSubSettings"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "handleServiceStateChange: SIM1 Summary = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 679
    :goto_2
    return-void

    .end local v0    # "isFlightMode":Z
    .end local v2    # "networkStr":Ljava/lang/String;
    :cond_1
    move v0, v4

    .line 639
    goto :goto_0

    .line 651
    .restart local v0    # "isFlightMode":Z
    .restart local v2    # "networkStr":Ljava/lang/String;
    :cond_2
    invoke-virtual {p2}, Landroid/telephony/ServiceState;->getIsManualSelection()Z

    move-result v1

    .line 652
    .local v1, "manualSelection":Z
    if-eqz v1, :cond_4

    .line 653
    new-instance v3, Landroid/util/LocaleNamesParser;

    const-string v4, "MSimMobileNetworkSubSettings"

    const v5, 0x107003c

    const v6, 0x107003b

    invoke-direct {v3, p0, v4, v5, v6}, Landroid/util/LocaleNamesParser;-><init>(Landroid/content/Context;Ljava/lang/String;II)V

    .line 656
    .local v3, "parser":Landroid/util/LocaleNamesParser;
    const-string v4, "MSimMobileNetworkSubSettings"

    const-string v5, "handleServiceStateChange: Manual selected."

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 657
    invoke-virtual {p2}, Landroid/telephony/ServiceState;->getOperatorAlphaLong()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/util/LocaleNamesParser;->getLocaleName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 658
    if-nez v2, :cond_3

    .line 659
    invoke-virtual {p2}, Landroid/telephony/ServiceState;->getOperatorAlphaShort()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/util/LocaleNamesParser;->getLocaleName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 661
    :cond_3
    if-nez v2, :cond_0

    .line 662
    invoke-virtual {p0}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v5, 0x7f0b0784

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    goto :goto_1

    .line 666
    .end local v3    # "parser":Landroid/util/LocaleNamesParser;
    :cond_4
    const-string v4, "MSimMobileNetworkSubSettings"

    const-string v5, "handleServiceStateChange: Automatic selected."

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 667
    invoke-virtual {p0}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v5, 0x7f0b0785

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    goto :goto_1

    .line 676
    .end local v1    # "manualSelection":Z
    :cond_5
    iget-object v4, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mSim2NetworkSelectionPreference:Landroid/preference/Preference;

    invoke-virtual {v4, v2}, Landroid/preference/Preference;->setSummary(Ljava/lang/CharSequence;)V

    .line 677
    const-string v4, "MSimMobileNetworkSubSettings"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "handleServiceStateChange: SIM2 Summary = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2
.end method

.method private initFtuPreferences()V
    .locals 7

    .prologue
    .line 427
    const v5, 0x7f04004c

    invoke-virtual {p0, v5}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->setContentView(I)V

    .line 429
    invoke-virtual {p0}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->getWindow()Landroid/view/Window;

    move-result-object v5

    const v6, 0x480400

    invoke-virtual {v5, v6}, Landroid/view/Window;->addFlags(I)V

    .line 434
    invoke-virtual {p0}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->getActionBar()Landroid/app/ActionBar;

    move-result-object v0

    .line 435
    .local v0, "actionBar":Landroid/app/ActionBar;
    if-eqz v0, :cond_0

    .line 436
    const/4 v5, 0x1

    invoke-virtual {v0, v5}, Landroid/app/ActionBar;->setDisplayShowTitleEnabled(Z)V

    .line 437
    invoke-virtual {p0}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    const v6, 0x7f0b067f

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Landroid/app/ActionBar;->setTitle(Ljava/lang/CharSequence;)V

    .line 439
    const/4 v5, 0x0

    invoke-virtual {v0, v5}, Landroid/app/ActionBar;->setDisplayHomeAsUpEnabled(Z)V

    .line 442
    :cond_0
    const v5, 0x7f0800cc

    invoke-virtual {p0, v5}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 443
    .local v1, "continueButton":Landroid/view/View;
    if-eqz v1, :cond_1

    .line 444
    new-instance v5, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings$5;

    invoke-direct {v5, p0}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings$5;-><init>(Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;)V

    invoke-virtual {v1, v5}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 453
    :cond_1
    invoke-virtual {p0}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->getPreferenceScreen()Landroid/preference/PreferenceScreen;

    move-result-object v5

    iget-object v6, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mAirplaneModePreference:Lcom/android/settings/multisimsettings/WrappingMultiSwitchPreference;

    invoke-virtual {v5, v6}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 454
    invoke-virtual {p0}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->getPreferenceScreen()Landroid/preference/PreferenceScreen;

    move-result-object v5

    iget-object v6, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mMobileDataRoamPreference:Lcom/android/settings/multisimsettings/WrappingMultiSwitchPreference;

    invoke-virtual {v5, v6}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 455
    invoke-virtual {p0}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->getPreferenceScreen()Landroid/preference/PreferenceScreen;

    move-result-object v5

    iget-object v6, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mMobileDataRoamingModePreference:Landroid/preference/ListPreference;

    invoke-virtual {v5, v6}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 456
    const-string v5, "sim_specifics_key"

    invoke-virtual {p0, v5}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v3

    check-cast v3, Landroid/preference/PreferenceCategory;

    .line 458
    .local v3, "simSpecifics":Landroid/preference/PreferenceCategory;
    if-eqz v3, :cond_9

    .line 459
    iget-object v5, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mSim1NetworkModePreference:Landroid/preference/ListPreference;

    if-eqz v5, :cond_2

    .line 460
    iget-object v5, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mSim1NetworkModePreference:Landroid/preference/ListPreference;

    invoke-virtual {v3, v5}, Landroid/preference/PreferenceCategory;->removePreference(Landroid/preference/Preference;)Z

    .line 462
    :cond_2
    iget-object v5, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mSim2NetworkModePreference:Landroid/preference/ListPreference;

    if-eqz v5, :cond_3

    .line 463
    iget-object v5, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mSim2NetworkModePreference:Landroid/preference/ListPreference;

    invoke-virtual {v3, v5}, Landroid/preference/PreferenceCategory;->removePreference(Landroid/preference/Preference;)Z

    .line 465
    :cond_3
    iget-object v5, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mSim1NetworkSelectionPreference:Landroid/preference/Preference;

    if-eqz v5, :cond_4

    .line 466
    iget-object v5, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mSim1NetworkSelectionPreference:Landroid/preference/Preference;

    invoke-virtual {v3, v5}, Landroid/preference/PreferenceCategory;->removePreference(Landroid/preference/Preference;)Z

    .line 468
    :cond_4
    iget-object v5, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mSim2NetworkSelectionPreference:Landroid/preference/Preference;

    if-eqz v5, :cond_5

    .line 469
    iget-object v5, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mSim2NetworkSelectionPreference:Landroid/preference/Preference;

    invoke-virtual {v3, v5}, Landroid/preference/PreferenceCategory;->removePreference(Landroid/preference/Preference;)Z

    .line 471
    :cond_5
    iget-object v5, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mSim1ApnSettingsPreference:Landroid/preference/Preference;

    if-eqz v5, :cond_6

    .line 472
    iget-object v5, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mSim1ApnSettingsPreference:Landroid/preference/Preference;

    invoke-virtual {v3, v5}, Landroid/preference/PreferenceCategory;->removePreference(Landroid/preference/Preference;)Z

    .line 474
    :cond_6
    iget-object v5, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mSim2ApnSettingsPreference:Landroid/preference/Preference;

    if-eqz v5, :cond_7

    .line 475
    iget-object v5, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mSim2ApnSettingsPreference:Landroid/preference/Preference;

    invoke-virtual {v3, v5}, Landroid/preference/PreferenceCategory;->removePreference(Landroid/preference/Preference;)Z

    .line 477
    :cond_7
    const-string v5, "sim1_sim_plan_key"

    invoke-virtual {p0, v5}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v5

    iput-object v5, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mSim1PlanPreference:Landroid/preference/Preference;

    .line 478
    const-string v5, "sim2_sim_plan_key"

    invoke-virtual {p0, v5}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v5

    iput-object v5, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mSim2PlanPreference:Landroid/preference/Preference;

    .line 479
    iget-object v5, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mSim1PlanPreference:Landroid/preference/Preference;

    if-eqz v5, :cond_8

    .line 480
    iget-object v5, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mSim1PlanPreference:Landroid/preference/Preference;

    invoke-virtual {v3, v5}, Landroid/preference/PreferenceCategory;->removePreference(Landroid/preference/Preference;)Z

    .line 482
    :cond_8
    iget-object v5, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mSim2PlanPreference:Landroid/preference/Preference;

    if-eqz v5, :cond_9

    .line 483
    iget-object v5, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mSim2PlanPreference:Landroid/preference/Preference;

    invoke-virtual {v3, v5}, Landroid/preference/PreferenceCategory;->removePreference(Landroid/preference/Preference;)Z

    .line 487
    :cond_9
    const-string v5, "advanced_ss_category_key"

    invoke-virtual {p0, v5}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v4

    check-cast v4, Landroid/preference/PreferenceCategory;

    .line 489
    .local v4, "ssAdvanced":Landroid/preference/PreferenceCategory;
    if-eqz v4, :cond_a

    .line 490
    invoke-virtual {p0}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->getPreferenceScreen()Landroid/preference/PreferenceScreen;

    move-result-object v5

    invoke-virtual {v5, v4}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 492
    :cond_a
    const-string v5, "advanced_ds_category_key"

    invoke-virtual {p0, v5}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v2

    check-cast v2, Landroid/preference/PreferenceCategory;

    .line 494
    .local v2, "dsAdvanced":Landroid/preference/PreferenceCategory;
    if-eqz v2, :cond_b

    .line 495
    invoke-virtual {p0}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->getPreferenceScreen()Landroid/preference/PreferenceScreen;

    move-result-object v5

    invoke-virtual {v5, v2}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 497
    :cond_b
    return-void
.end method

.method private initPreference()V
    .locals 14

    .prologue
    const/4 v10, 0x0

    const/4 v9, 0x1

    .line 269
    :try_start_0
    invoke-virtual {p0}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->getBaseContext()Landroid/content/Context;

    move-result-object v8

    invoke-virtual {v8}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v8

    const-string v11, "multi_sim_data_call"

    invoke-static {v8, v11}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;)I

    move-result v8

    iput v8, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mDataSlot:I
    :try_end_0
    .catch Landroid/provider/Settings$SettingNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    .line 274
    :goto_0
    invoke-virtual {p0}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->getApplicationContext()Landroid/content/Context;

    move-result-object v8

    invoke-virtual {v8}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v8

    const-string v11, "com.nokia.autoapnselector"

    const-string v12, "perform-autoapnselection"

    invoke-static {v8, v11, v12}, Lcom/nokia/variantsettings/VariantSettings;->getString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    iput-object v8, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mAutoApnVariant:Ljava/lang/String;

    .line 277
    const-string v8, "ro.radio.rat.types"

    const-string v11, "gsm,umts"

    invoke-static {v8, v11}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 280
    .local v4, "ratTypes":Ljava/lang/String;
    iget-boolean v8, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mIsMultiSimEnabled:Z

    if-eqz v8, :cond_a

    .line 282
    const-string v8, "advanced_ss_category_key"

    invoke-virtual {p0, v8}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v7

    check-cast v7, Landroid/preference/PreferenceCategory;

    .line 284
    .local v7, "ssAdvanced":Landroid/preference/PreferenceCategory;
    invoke-virtual {p0}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->getPreferenceScreen()Landroid/preference/PreferenceScreen;

    move-result-object v8

    invoke-virtual {v8, v7}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 286
    const-string v8, "sim_specifics_key"

    invoke-virtual {p0, v8}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v5

    check-cast v5, Landroid/preference/PreferenceCategory;

    .line 289
    .local v5, "simSpecifics":Landroid/preference/PreferenceCategory;
    iget-object v8, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mAutoApnVariant:Ljava/lang/String;

    if-eqz v8, :cond_0

    iget-object v8, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mAutoApnVariant:Ljava/lang/String;

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v8

    if-eqz v8, :cond_0

    iget-object v8, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mAutoApnVariant:Ljava/lang/String;

    const-string v11, "0"

    invoke-virtual {v8, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_8

    .line 292
    :cond_0
    if-eqz v5, :cond_2

    .line 293
    const-string v8, "sim1_sim_plan_key"

    invoke-virtual {p0, v8}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v8

    iput-object v8, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mSim1PlanPreference:Landroid/preference/Preference;

    .line 294
    iget-object v8, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mSim1PlanPreference:Landroid/preference/Preference;

    if-eqz v8, :cond_1

    .line 295
    const-string v8, "sim1_sim_plan_key"

    invoke-virtual {p0, v8}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v8

    invoke-virtual {v5, v8}, Landroid/preference/PreferenceCategory;->removePreference(Landroid/preference/Preference;)Z

    .line 297
    :cond_1
    const-string v8, "sim2_sim_plan_key"

    invoke-virtual {p0, v8}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v8

    iput-object v8, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mSim2PlanPreference:Landroid/preference/Preference;

    .line 298
    iget-object v8, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mSim2PlanPreference:Landroid/preference/Preference;

    if-eqz v8, :cond_2

    .line 299
    const-string v8, "sim2_sim_plan_key"

    invoke-virtual {p0, v8}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v8

    invoke-virtual {v5, v8}, Landroid/preference/PreferenceCategory;->removePreference(Landroid/preference/Preference;)Z

    .line 306
    :cond_2
    :goto_1
    const-string v8, "sim1_button_network_mode_key"

    invoke-virtual {p0, v8}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v8

    check-cast v8, Landroid/preference/ListPreference;

    iput-object v8, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mSim1NetworkModePreference:Landroid/preference/ListPreference;

    .line 307
    const-string v8, "sim2_button_network_mode_key"

    invoke-virtual {p0, v8}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v8

    check-cast v8, Landroid/preference/ListPreference;

    iput-object v8, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mSim2NetworkModePreference:Landroid/preference/ListPreference;

    .line 310
    const-string v8, "gsm"

    invoke-virtual {v8, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_9

    .line 311
    iget-object v8, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mSim1NetworkModePreference:Landroid/preference/ListPreference;

    if-eqz v8, :cond_3

    .line 312
    iget-object v8, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mSim1NetworkModePreference:Landroid/preference/ListPreference;

    invoke-virtual {v5, v8}, Landroid/preference/PreferenceCategory;->removePreference(Landroid/preference/Preference;)Z

    .line 314
    :cond_3
    iget-object v8, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mSim2NetworkModePreference:Landroid/preference/ListPreference;

    if-eqz v8, :cond_4

    .line 315
    iget-object v8, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mSim2NetworkModePreference:Landroid/preference/ListPreference;

    invoke-virtual {v5, v8}, Landroid/preference/PreferenceCategory;->removePreference(Landroid/preference/Preference;)Z

    .line 322
    :cond_4
    :goto_2
    const-string v8, "sim1_button_carrier_sel_key"

    invoke-virtual {p0, v8}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v8

    iput-object v8, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mSim1NetworkSelectionPreference:Landroid/preference/Preference;

    .line 323
    const-string v8, "sim2_button_carrier_sel_key"

    invoke-virtual {p0, v8}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v8

    iput-object v8, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mSim2NetworkSelectionPreference:Landroid/preference/Preference;

    .line 325
    const-string v8, "sim1_button_apn_key"

    invoke-virtual {p0, v8}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v8

    iput-object v8, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mSim1ApnSettingsPreference:Landroid/preference/Preference;

    .line 326
    const-string v8, "sim2_button_apn_key"

    invoke-virtual {p0, v8}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v8

    iput-object v8, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mSim2ApnSettingsPreference:Landroid/preference/Preference;

    .line 359
    .end local v5    # "simSpecifics":Landroid/preference/PreferenceCategory;
    :goto_3
    const-string v8, "mobile_data_key"

    invoke-virtual {p0, v8}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v8

    check-cast v8, Lcom/android/settings/multisimsettings/WrappingMultiSwitchPreference;

    iput-object v8, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mMobileDataSwitch:Lcom/android/settings/multisimsettings/WrappingMultiSwitchPreference;

    .line 360
    const-string v8, "choose_sim_key"

    invoke-virtual {p0, v8}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v8

    check-cast v8, Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;

    iput-object v8, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mMultiSimSwitchPreference:Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;

    .line 361
    iget-object v8, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mMultiSimSwitchPreference:Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;

    const/16 v11, 0x1f4

    iget-object v12, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mHandler:Landroid/os/Handler;

    invoke-virtual {v8, v11, v12}, Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;->setType(ILandroid/os/Handler;)V

    .line 362
    const-string v8, "toggle_airplane"

    invoke-virtual {p0, v8}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v8

    check-cast v8, Lcom/android/settings/multisimsettings/WrappingMultiSwitchPreference;

    iput-object v8, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mAirplaneModePreference:Lcom/android/settings/multisimsettings/WrappingMultiSwitchPreference;

    .line 363
    const-string v8, "button_roaming_key"

    invoke-virtual {p0, v8}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v8

    check-cast v8, Lcom/android/settings/multisimsettings/WrappingMultiSwitchPreference;

    iput-object v8, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mMobileDataRoamPreference:Lcom/android/settings/multisimsettings/WrappingMultiSwitchPreference;

    .line 364
    const-string v8, "button_roaming_mode_key"

    invoke-virtual {p0, v8}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v8

    check-cast v8, Landroid/preference/ListPreference;

    iput-object v8, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mMobileDataRoamingModePreference:Landroid/preference/ListPreference;

    .line 367
    const-string v8, "data_usage_reminder"

    invoke-virtual {p0, v8}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v8

    check-cast v8, Lcom/android/settings/multisimsettings/WrappingMultiSwitchPreference;

    iput-object v8, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mDataUsageReminderSwitch:Lcom/android/settings/multisimsettings/WrappingMultiSwitchPreference;

    .line 368
    const-string v8, "ro.cta.enable"

    invoke-static {v8}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-string v11, "true"

    invoke-virtual {v8, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_10

    .line 369
    iget-object v8, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mDataUsageReminderSwitch:Lcom/android/settings/multisimsettings/WrappingMultiSwitchPreference;

    iget-object v11, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mDataUsageReminderSwitchEnabledListener:Landroid/preference/Preference$OnPreferenceChangeListener;

    invoke-virtual {v8, v11}, Lcom/android/settings/multisimsettings/WrappingMultiSwitchPreference;->setOnPreferenceChangeListener(Landroid/preference/Preference$OnPreferenceChangeListener;)V

    .line 370
    iget-object v11, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mDataUsageReminderSwitch:Lcom/android/settings/multisimsettings/WrappingMultiSwitchPreference;

    invoke-virtual {p0}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v8

    const-string v12, "data_usage_reminder"

    const/4 v13, -0x1

    invoke-static {v8, v12, v13}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v8

    if-ne v8, v9, :cond_f

    move v8, v9

    :goto_4
    invoke-virtual {v11, v8}, Lcom/android/settings/multisimsettings/WrappingMultiSwitchPreference;->setChecked(Z)V

    .line 379
    :cond_5
    :goto_5
    new-instance v8, Lcom/android/settings/SwitchAirplaneModeEnabler;

    iget-object v11, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mAirplaneModePreference:Lcom/android/settings/multisimsettings/WrappingMultiSwitchPreference;

    invoke-direct {v8, p0, v11}, Lcom/android/settings/SwitchAirplaneModeEnabler;-><init>(Landroid/content/Context;Landroid/preference/SwitchPreference;)V

    iput-object v8, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mSwitchAirplaneModeEnabler:Lcom/android/settings/SwitchAirplaneModeEnabler;

    .line 381
    iget-boolean v8, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mIsMultiSimEnabled:Z

    if-eqz v8, :cond_11

    const-string v8, "advanced_ds_category_key"

    :goto_6
    invoke-virtual {p0, v8}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    check-cast v0, Landroid/preference/PreferenceCategory;

    .line 385
    .local v0, "advanced":Landroid/preference/PreferenceCategory;
    invoke-virtual {p0}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->getApplicationContext()Landroid/content/Context;

    move-result-object v8

    invoke-virtual {v8}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v8

    const-string v11, "com.android.settings"

    const-string v12, "data-roaming-mode-selection"

    invoke-static {v8, v11, v12}, Lcom/nokia/variantsettings/VariantSettings;->getString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 389
    .local v2, "dataRoamingModeMenuVariant":Ljava/lang/String;
    if-eqz v2, :cond_12

    const-string v8, "true"

    invoke-virtual {v2, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    .line 393
    .local v1, "dataRoamingModeMenu":Z
    :goto_7
    if-ne v1, v9, :cond_13

    .line 394
    if-eqz v0, :cond_6

    .line 395
    iget-object v8, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mMobileDataRoamPreference:Lcom/android/settings/multisimsettings/WrappingMultiSwitchPreference;

    invoke-virtual {v0, v8}, Landroid/preference/PreferenceCategory;->removePreference(Landroid/preference/Preference;)Z

    .line 396
    :cond_6
    new-instance v8, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;

    iget-object v10, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mMobileDataRoamingModePreference:Landroid/preference/ListPreference;

    invoke-direct {v8, p0, v10}, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;-><init>(Landroid/content/Context;Landroid/preference/ListPreference;)V

    iput-object v8, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mNokiaDataRoamEnabler:Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;

    .line 405
    :goto_8
    invoke-direct {p0}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->updateSelection()V

    .line 407
    iget-boolean v8, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mIsMultiSimEnabled:Z

    if-nez v8, :cond_7

    .line 409
    const-string v8, "sim_specifics_key"

    invoke-virtual {p0, v8}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v5

    check-cast v5, Landroid/preference/PreferenceCategory;

    .line 410
    .restart local v5    # "simSpecifics":Landroid/preference/PreferenceCategory;
    invoke-virtual {p0}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->getPreferenceScreen()Landroid/preference/PreferenceScreen;

    move-result-object v8

    invoke-virtual {v8, v5}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 413
    .end local v5    # "simSpecifics":Landroid/preference/PreferenceCategory;
    :cond_7
    iget-boolean v8, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mSetupWizardMode:Z

    if-ne v8, v9, :cond_15

    .line 415
    invoke-direct {p0}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->initFtuPreferences()V

    .line 421
    :goto_9
    return-void

    .line 271
    .end local v0    # "advanced":Landroid/preference/PreferenceCategory;
    .end local v1    # "dataRoamingModeMenu":Z
    .end local v2    # "dataRoamingModeMenuVariant":Ljava/lang/String;
    .end local v4    # "ratTypes":Ljava/lang/String;
    .end local v7    # "ssAdvanced":Landroid/preference/PreferenceCategory;
    :catch_0
    move-exception v6

    .line 272
    .local v6, "snfe":Landroid/provider/Settings$SettingNotFoundException;
    const-string v8, "MSimMobileNetworkSubSettings"

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "SettingNotFoundException + "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v8, v11}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_0

    .line 303
    .end local v6    # "snfe":Landroid/provider/Settings$SettingNotFoundException;
    .restart local v4    # "ratTypes":Ljava/lang/String;
    .restart local v5    # "simSpecifics":Landroid/preference/PreferenceCategory;
    .restart local v7    # "ssAdvanced":Landroid/preference/PreferenceCategory;
    :cond_8
    invoke-direct {p0}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->setSimPlanSummary()V

    goto/16 :goto_1

    .line 318
    :cond_9
    new-instance v8, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;

    iget-object v11, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mSim1NetworkModePreference:Landroid/preference/ListPreference;

    iget-object v12, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mSim2NetworkModePreference:Landroid/preference/ListPreference;

    invoke-direct {v8, p0, v11, v12}, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;-><init>(Landroid/content/Context;Landroid/preference/ListPreference;Landroid/preference/ListPreference;)V

    iput-object v8, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mNokiaNetworkModePreference:Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;

    goto/16 :goto_2

    .line 329
    .end local v5    # "simSpecifics":Landroid/preference/PreferenceCategory;
    .end local v7    # "ssAdvanced":Landroid/preference/PreferenceCategory;
    :cond_a
    const-string v8, "advanced_ds_category_key"

    invoke-virtual {p0, v8}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v3

    check-cast v3, Landroid/preference/PreferenceCategory;

    .line 332
    .local v3, "dsAdvanced":Landroid/preference/PreferenceCategory;
    const-string v8, "advanced_ss_category_key"

    invoke-virtual {p0, v8}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v7

    check-cast v7, Landroid/preference/PreferenceCategory;

    .line 336
    .restart local v7    # "ssAdvanced":Landroid/preference/PreferenceCategory;
    invoke-virtual {p0}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->getPreferenceScreen()Landroid/preference/PreferenceScreen;

    move-result-object v8

    invoke-virtual {v8, v3}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    .line 337
    const-string v8, "button_network_mode_key"

    invoke-virtual {p0, v8}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v8

    check-cast v8, Landroid/preference/ListPreference;

    iput-object v8, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mSim1NetworkModePreference:Landroid/preference/ListPreference;

    .line 340
    const-string v8, "gsm"

    invoke-virtual {v8, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_d

    .line 341
    iget-object v8, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mSim1NetworkModePreference:Landroid/preference/ListPreference;

    if-eqz v8, :cond_b

    .line 342
    iget-object v8, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mSim1NetworkModePreference:Landroid/preference/ListPreference;

    invoke-virtual {v7, v8}, Landroid/preference/PreferenceCategory;->removePreference(Landroid/preference/Preference;)Z

    .line 348
    :cond_b
    :goto_a
    const-string v8, "button_carrier_sel_key"

    invoke-virtual {p0, v8}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v8

    iput-object v8, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mSim1NetworkSelectionPreference:Landroid/preference/Preference;

    .line 349
    const-string v8, "button_apn_key"

    invoke-virtual {p0, v8}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v8

    iput-object v8, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mSim1ApnSettingsPreference:Landroid/preference/Preference;

    .line 351
    iget-object v8, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mAutoApnVariant:Ljava/lang/String;

    if-eqz v8, :cond_c

    iget-object v8, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mAutoApnVariant:Ljava/lang/String;

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v8

    if-eqz v8, :cond_c

    iget-object v8, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mAutoApnVariant:Ljava/lang/String;

    const-string v11, "0"

    invoke-virtual {v8, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_e

    .line 353
    :cond_c
    const-string v8, "sim_plan_key"

    invoke-virtual {p0, v8}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v8

    invoke-virtual {v7, v8}, Landroid/preference/PreferenceCategory;->removePreference(Landroid/preference/Preference;)Z

    goto/16 :goto_3

    .line 345
    :cond_d
    new-instance v8, Lcom/android/settings/NokiaNetworkModePreferenceSS;

    iget-object v11, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mSim1NetworkModePreference:Landroid/preference/ListPreference;

    invoke-direct {v8, p0, v11}, Lcom/android/settings/NokiaNetworkModePreferenceSS;-><init>(Landroid/content/Context;Landroid/preference/ListPreference;)V

    iput-object v8, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mNokiaNetworkModePreferenceSS:Lcom/android/settings/NokiaNetworkModePreferenceSS;

    goto :goto_a

    .line 355
    :cond_e
    invoke-direct {p0}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->setSimPlanSummary()V

    goto/16 :goto_3

    .end local v3    # "dsAdvanced":Landroid/preference/PreferenceCategory;
    :cond_f
    move v8, v10

    .line 370
    goto/16 :goto_4

    .line 373
    :cond_10
    iget-object v8, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mDataUsageReminderSwitch:Lcom/android/settings/multisimsettings/WrappingMultiSwitchPreference;

    if-eqz v8, :cond_5

    .line 374
    invoke-virtual {p0}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->getPreferenceScreen()Landroid/preference/PreferenceScreen;

    move-result-object v8

    iget-object v11, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mDataUsageReminderSwitch:Lcom/android/settings/multisimsettings/WrappingMultiSwitchPreference;

    invoke-virtual {v8, v11}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    goto/16 :goto_5

    .line 381
    :cond_11
    const-string v8, "advanced_ss_category_key"

    goto/16 :goto_6

    .restart local v0    # "advanced":Landroid/preference/PreferenceCategory;
    .restart local v2    # "dataRoamingModeMenuVariant":Ljava/lang/String;
    :cond_12
    move v1, v10

    .line 389
    goto/16 :goto_7

    .line 399
    .restart local v1    # "dataRoamingModeMenu":Z
    :cond_13
    if-eqz v0, :cond_14

    .line 400
    iget-object v8, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mMobileDataRoamingModePreference:Landroid/preference/ListPreference;

    invoke-virtual {v0, v8}, Landroid/preference/PreferenceCategory;->removePreference(Landroid/preference/Preference;)Z

    .line 401
    :cond_14
    new-instance v8, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;

    iget-object v10, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mMobileDataRoamPreference:Lcom/android/settings/multisimsettings/WrappingMultiSwitchPreference;

    invoke-direct {v8, p0, v10}, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;-><init>(Landroid/content/Context;Lcom/android/settings/multisimsettings/WrappingMultiSwitchPreference;)V

    iput-object v8, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mNokiaDataRoamEnabler:Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;

    goto/16 :goto_8

    .line 418
    :cond_15
    const-string v8, "skip_mobile_preference"

    invoke-virtual {p0, v8}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v5

    check-cast v5, Landroid/preference/PreferenceCategory;

    .line 419
    .restart local v5    # "simSpecifics":Landroid/preference/PreferenceCategory;
    invoke-virtual {p0}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->getPreferenceScreen()Landroid/preference/PreferenceScreen;

    move-result-object v8

    invoke-virtual {v8, v5}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    goto/16 :goto_9
.end method

.method private multiSimSetMobileData(Z)V
    .locals 7
    .param p1, "enabled"    # Z

    .prologue
    const/4 v3, 0x1

    const/4 v4, 0x0

    .line 604
    iget-boolean v2, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mIsMultiSimEnabled:Z

    if-eqz v2, :cond_1

    .line 605
    invoke-static {v4}, Lcom/codeaurora/telephony/msim/MSimPhoneFactory;->getPhone(I)Lcom/android/internal/telephony/Phone;

    move-result-object v1

    .line 606
    .local v1, "phone":Lcom/android/internal/telephony/Phone;
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v2, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mMSimTelephonyManager:Landroid/telephony/MSimTelephonyManager;

    invoke-virtual {v2}, Landroid/telephony/MSimTelephonyManager;->getPhoneCount()I

    move-result v2

    if-ge v0, v2, :cond_2

    .line 609
    invoke-interface {v1}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v5

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "mobile_data"

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    if-eqz p1, :cond_0

    move v2, v3

    :goto_1
    invoke-static {v5, v6, v2}, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 611
    const-string v2, "MSimMobileNetworkSubSettings"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Set Mobile Data for SUB-"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " is "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 608
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    move v2, v4

    .line 609
    goto :goto_1

    .line 614
    .end local v0    # "i":I
    .end local v1    # "phone":Lcom/android/internal/telephony/Phone;
    :cond_1
    invoke-static {}, Lcom/codeaurora/telephony/msim/MSimPhoneFactory;->getDefaultPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v1

    .line 615
    .restart local v1    # "phone":Lcom/android/internal/telephony/Phone;
    invoke-interface {v1}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v5

    const-string v6, "mobile_data0"

    if-eqz p1, :cond_3

    move v2, v3

    :goto_2
    invoke-static {v5, v6, v2}, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 617
    const-string v2, "MSimMobileNetworkSubSettings"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Set Mobile Data for SUB-0 is "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 618
    invoke-interface {v1}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const-string v5, "mobile_data"

    if-eqz p1, :cond_4

    :goto_3
    invoke-static {v2, v5, v3}, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 620
    const-string v2, "MSimMobileNetworkSubSettings"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Set Mobile Data for SUB-default is "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 623
    :cond_2
    iget-object v2, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mConnService:Landroid/net/ConnectivityManager;

    invoke-virtual {v2, p1}, Landroid/net/ConnectivityManager;->setMobileDataEnabled(Z)V

    .line 624
    return-void

    :cond_3
    move v2, v4

    .line 615
    goto :goto_2

    :cond_4
    move v3, v4

    .line 618
    goto :goto_3
.end method

.method private registerDsPhoneStateListener()V
    .locals 5

    .prologue
    .line 226
    iget-object v2, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mMSimTelephonyManager:Landroid/telephony/MSimTelephonyManager;

    invoke-virtual {v2}, Landroid/telephony/MSimTelephonyManager;->getPhoneCount()I

    move-result v1

    .line 227
    .local v1, "numPhones":I
    new-array v2, v1, [Landroid/telephony/PhoneStateListener;

    iput-object v2, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mMSimPhoneStateListener:[Landroid/telephony/PhoneStateListener;

    .line 228
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    if-ge v0, v1, :cond_0

    .line 229
    iget-object v2, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mMSimPhoneStateListener:[Landroid/telephony/PhoneStateListener;

    new-instance v3, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings$3;

    invoke-direct {v3, p0, v0}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings$3;-><init>(Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;I)V

    aput-object v3, v2, v0

    .line 241
    iget-object v2, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mMSimTelephonyManager:Landroid/telephony/MSimTelephonyManager;

    iget-object v3, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mMSimPhoneStateListener:[Landroid/telephony/PhoneStateListener;

    aget-object v3, v3, v0

    const/4 v4, 0x1

    invoke-virtual {v2, v3, v4}, Landroid/telephony/MSimTelephonyManager;->listen(Landroid/telephony/PhoneStateListener;I)V

    .line 228
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 244
    :cond_0
    return-void
.end method

.method private registerSsPhoneStateListener()V
    .locals 3

    .prologue
    .line 247
    new-instance v0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings$4;

    invoke-direct {v0, p0}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings$4;-><init>(Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;)V

    iput-object v0, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mPhoneStateListener:Landroid/telephony/PhoneStateListener;

    .line 253
    iget-object v0, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    iget-object v1, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mPhoneStateListener:Landroid/telephony/PhoneStateListener;

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/telephony/TelephonyManager;->listen(Landroid/telephony/PhoneStateListener;I)V

    .line 255
    return-void
.end method

.method private setDataReminderEnabled(Z)V
    .locals 4
    .param p1, "enabled"    # Z

    .prologue
    const/4 v1, 0x0

    .line 628
    iget-boolean v2, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mIsMultiSimEnabled:Z

    if-eqz v2, :cond_1

    .line 629
    invoke-static {v1}, Lcom/codeaurora/telephony/msim/MSimPhoneFactory;->getPhone(I)Lcom/android/internal/telephony/Phone;

    move-result-object v0

    .line 633
    .local v0, "phone":Lcom/android/internal/telephony/Phone;
    :goto_0
    invoke-interface {v0}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const-string v3, "data_usage_reminder"

    if-eqz p1, :cond_0

    const/4 v1, 0x1

    :cond_0
    invoke-static {v2, v3, v1}, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 635
    return-void

    .line 631
    .end local v0    # "phone":Lcom/android/internal/telephony/Phone;
    :cond_1
    invoke-static {}, Lcom/codeaurora/telephony/msim/MSimPhoneFactory;->getDefaultPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v0

    .restart local v0    # "phone":Lcom/android/internal/telephony/Phone;
    goto :goto_0
.end method

.method private setSimPlanSummary()V
    .locals 8

    .prologue
    const/4 v7, 0x1

    const v6, 0x7f0b0789

    const/4 v5, 0x0

    .line 760
    :try_start_0
    invoke-virtual {p0}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->getBaseContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "multi_sim_data_call"

    invoke-static {v0, v1}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mDataSlot:I
    :try_end_0
    .catch Landroid/provider/Settings$SettingNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    .line 765
    :goto_0
    const-string v0, ""

    .line 766
    invoke-direct {p0}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->getCurrentApn()Ljava/lang/String;

    move-result-object v0

    .line 767
    const-string v1, ""

    .line 768
    const-string v1, "gsm.apn.sim.operator.numeric"

    iget v2, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mDataSlot:I

    const-string v3, "0"

    invoke-static {v1, v2, v3}, Landroid/telephony/MSimTelephonyManager;->getTelephonyProperty(Ljava/lang/String;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 770
    const-string v2, "MSimMobileNetworkSubSettings"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "setSimPlanSummary() - mDataSlot: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v4, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mDataSlot:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", apn: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", mccMncFromSim: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 771
    const-string v2, "51502"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    const-string v2, "23415"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_7

    .line 772
    :cond_0
    invoke-virtual {p0}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    iget v2, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mDataSlot:I

    invoke-static {v1, v2}, Lcom/nokia/autoapnselector/ApnSetReader;->getApnCount(Landroid/content/Context;I)I

    move-result v1

    .line 773
    iget-boolean v2, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mIsMultiSimEnabled:Z

    if-eqz v2, :cond_5

    .line 774
    iget v2, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mDataSlot:I

    if-nez v2, :cond_3

    .line 775
    const-string v2, "sim1_sim_plan_key"

    invoke-virtual {p0, v2}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v2

    iput-object v2, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mSim1PlanPreference:Landroid/preference/Preference;

    .line 776
    const-string v2, "sim2_sim_plan_key"

    invoke-virtual {p0, v2}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v2

    iput-object v2, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mSim2PlanPreference:Landroid/preference/Preference;

    .line 777
    iget-object v2, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mSim1PlanPreference:Landroid/preference/Preference;

    if-eqz v2, :cond_1

    iget-object v2, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mSim2PlanPreference:Landroid/preference/Preference;

    if-eqz v2, :cond_1

    .line 778
    if-le v1, v7, :cond_2

    .line 779
    iget-object v1, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mSim1PlanPreference:Landroid/preference/Preference;

    invoke-virtual {v1, v7}, Landroid/preference/Preference;->setEnabled(Z)V

    .line 780
    iget-object v1, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mSim1PlanPreference:Landroid/preference/Preference;

    invoke-virtual {v1, v0}, Landroid/preference/Preference;->setSummary(Ljava/lang/CharSequence;)V

    .line 785
    :goto_1
    iget-object v0, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mSim2PlanPreference:Landroid/preference/Preference;

    invoke-virtual {v0, v5}, Landroid/preference/Preference;->setEnabled(Z)V

    .line 786
    iget-object v0, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mSim2PlanPreference:Landroid/preference/Preference;

    invoke-virtual {p0, v6}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/preference/Preference;->setSummary(Ljava/lang/CharSequence;)V

    .line 833
    :cond_1
    :goto_2
    return-void

    .line 762
    :catch_0
    move-exception v0

    .line 763
    const-string v1, "MSimMobileNetworkSubSettings"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "SettingNotFoundException + "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_0

    .line 782
    :cond_2
    iget-object v0, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mSim1PlanPreference:Landroid/preference/Preference;

    invoke-virtual {v0, v5}, Landroid/preference/Preference;->setEnabled(Z)V

    .line 783
    iget-object v0, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mSim1PlanPreference:Landroid/preference/Preference;

    invoke-virtual {p0, v6}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/preference/Preference;->setSummary(Ljava/lang/CharSequence;)V

    goto :goto_1

    .line 789
    :cond_3
    const-string v2, "sim2_sim_plan_key"

    invoke-virtual {p0, v2}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v2

    iput-object v2, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mSim2PlanPreference:Landroid/preference/Preference;

    .line 790
    const-string v2, "sim1_sim_plan_key"

    invoke-virtual {p0, v2}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v2

    iput-object v2, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mSim1PlanPreference:Landroid/preference/Preference;

    .line 791
    iget-object v2, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mSim1PlanPreference:Landroid/preference/Preference;

    if-eqz v2, :cond_1

    iget-object v2, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mSim2PlanPreference:Landroid/preference/Preference;

    if-eqz v2, :cond_1

    .line 792
    if-le v1, v7, :cond_4

    .line 793
    iget-object v1, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mSim2PlanPreference:Landroid/preference/Preference;

    invoke-virtual {v1, v7}, Landroid/preference/Preference;->setEnabled(Z)V

    .line 794
    iget-object v1, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mSim2PlanPreference:Landroid/preference/Preference;

    invoke-virtual {v1, v0}, Landroid/preference/Preference;->setSummary(Ljava/lang/CharSequence;)V

    .line 799
    :goto_3
    iget-object v0, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mSim1PlanPreference:Landroid/preference/Preference;

    invoke-virtual {v0, v5}, Landroid/preference/Preference;->setEnabled(Z)V

    .line 800
    iget-object v0, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mSim1PlanPreference:Landroid/preference/Preference;

    invoke-virtual {p0, v6}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/preference/Preference;->setSummary(Ljava/lang/CharSequence;)V

    goto :goto_2

    .line 796
    :cond_4
    iget-object v0, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mSim2PlanPreference:Landroid/preference/Preference;

    invoke-virtual {v0, v5}, Landroid/preference/Preference;->setEnabled(Z)V

    .line 797
    iget-object v0, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mSim2PlanPreference:Landroid/preference/Preference;

    invoke-virtual {p0, v6}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/preference/Preference;->setSummary(Ljava/lang/CharSequence;)V

    goto :goto_3

    .line 804
    :cond_5
    const-string v2, "sim_plan_key"

    invoke-virtual {p0, v2}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v2

    iput-object v2, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mSimPlanPreference:Landroid/preference/Preference;

    .line 805
    iget-object v2, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mSimPlanPreference:Landroid/preference/Preference;

    if-eqz v2, :cond_1

    .line 806
    if-le v1, v7, :cond_6

    .line 807
    iget-object v1, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mSimPlanPreference:Landroid/preference/Preference;

    invoke-virtual {v1, v7}, Landroid/preference/Preference;->setEnabled(Z)V

    .line 808
    iget-object v1, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mSimPlanPreference:Landroid/preference/Preference;

    invoke-virtual {v1, v0}, Landroid/preference/Preference;->setSummary(Ljava/lang/CharSequence;)V

    goto/16 :goto_2

    .line 810
    :cond_6
    iget-object v0, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mSimPlanPreference:Landroid/preference/Preference;

    invoke-virtual {v0, v5}, Landroid/preference/Preference;->setEnabled(Z)V

    .line 811
    iget-object v0, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mSimPlanPreference:Landroid/preference/Preference;

    invoke-virtual {p0, v6}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/preference/Preference;->setSummary(Ljava/lang/CharSequence;)V

    goto/16 :goto_2

    .line 816
    :cond_7
    iget-boolean v0, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mIsMultiSimEnabled:Z

    if-eqz v0, :cond_8

    .line 817
    const-string v0, "sim1_sim_plan_key"

    invoke-virtual {p0, v0}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    iput-object v0, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mSim1PlanPreference:Landroid/preference/Preference;

    .line 818
    const-string v0, "sim2_sim_plan_key"

    invoke-virtual {p0, v0}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    iput-object v0, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mSim2PlanPreference:Landroid/preference/Preference;

    .line 819
    iget-object v0, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mSim1PlanPreference:Landroid/preference/Preference;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mSim2PlanPreference:Landroid/preference/Preference;

    if-eqz v0, :cond_1

    .line 820
    iget-object v0, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mSim1PlanPreference:Landroid/preference/Preference;

    invoke-virtual {v0, v5}, Landroid/preference/Preference;->setEnabled(Z)V

    .line 821
    iget-object v0, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mSim2PlanPreference:Landroid/preference/Preference;

    invoke-virtual {v0, v5}, Landroid/preference/Preference;->setEnabled(Z)V

    .line 822
    iget-object v0, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mSim1PlanPreference:Landroid/preference/Preference;

    invoke-virtual {p0, v6}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/preference/Preference;->setSummary(Ljava/lang/CharSequence;)V

    .line 823
    iget-object v0, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mSim2PlanPreference:Landroid/preference/Preference;

    invoke-virtual {p0, v6}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/preference/Preference;->setSummary(Ljava/lang/CharSequence;)V

    goto/16 :goto_2

    .line 826
    :cond_8
    const-string v0, "sim_plan_key"

    invoke-virtual {p0, v0}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    iput-object v0, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mSimPlanPreference:Landroid/preference/Preference;

    .line 827
    iget-object v0, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mSimPlanPreference:Landroid/preference/Preference;

    if-eqz v0, :cond_1

    .line 828
    iget-object v0, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mSimPlanPreference:Landroid/preference/Preference;

    invoke-virtual {v0, v5}, Landroid/preference/Preference;->setEnabled(Z)V

    .line 829
    iget-object v0, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mSimPlanPreference:Landroid/preference/Preference;

    invoke-virtual {p0, v6}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/preference/Preference;->setSummary(Ljava/lang/CharSequence;)V

    goto/16 :goto_2
.end method

.method private showProgressDialog()V
    .locals 2

    .prologue
    .line 721
    new-instance v0, Landroid/app/ProgressDialog;

    invoke-direct {v0, p0}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mDdsProgressDialog:Landroid/app/ProgressDialog;

    .line 722
    iget-object v0, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mDdsProgressDialog:Landroid/app/ProgressDialog;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setCancelable(Z)V

    .line 723
    iget-object v0, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mDdsProgressDialog:Landroid/app/ProgressDialog;

    const v1, 0x7f0b06da

    invoke-virtual {p0, v1}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    .line 724
    iget-object v0, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mDdsProgressDialog:Landroid/app/ProgressDialog;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setIndeterminate(Z)V

    .line 725
    iget-object v0, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mDdsProgressDialog:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->show()V

    .line 726
    return-void
.end method

.method private unregisterDsPhoneStateListener()V
    .locals 4

    .prologue
    .line 258
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v1, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mMSimPhoneStateListener:[Landroid/telephony/PhoneStateListener;

    array-length v1, v1

    if-ge v0, v1, :cond_0

    .line 259
    iget-object v1, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mMSimTelephonyManager:Landroid/telephony/MSimTelephonyManager;

    iget-object v2, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mMSimPhoneStateListener:[Landroid/telephony/PhoneStateListener;

    aget-object v2, v2, v0

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/telephony/MSimTelephonyManager;->listen(Landroid/telephony/PhoneStateListener;I)V

    .line 258
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 261
    :cond_0
    return-void
.end method

.method private unregisterSsPhoneStateListener()V
    .locals 3

    .prologue
    .line 264
    iget-object v0, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    iget-object v1, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mPhoneStateListener:Landroid/telephony/PhoneStateListener;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/telephony/TelephonyManager;->listen(Landroid/telephony/PhoneStateListener;I)V

    .line 265
    return-void
.end method

.method private updateSelection()V
    .locals 10

    .prologue
    const/4 v5, 0x1

    const/4 v6, 0x0

    .line 682
    invoke-virtual {p0}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v7

    const-string v8, "airplane_mode_on"

    invoke-static {v7, v8, v6}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v7

    if-ne v7, v5, :cond_0

    move v0, v5

    .line 685
    .local v0, "isFlightMode":Z
    :goto_0
    const-string v7, "MSimMobileNetworkSubSettings"

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "updateSelection: flightMode = "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 687
    iget-boolean v7, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mIsMultiSimEnabled:Z

    if-eqz v7, :cond_8

    .line 688
    iget-object v7, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mMSimTelephonyManager:Landroid/telephony/MSimTelephonyManager;

    invoke-virtual {v7, v6}, Landroid/telephony/MSimTelephonyManager;->hasIccCard(I)Z

    move-result v1

    .line 689
    .local v1, "sim1Inserted":Z
    iget-object v7, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mMSimTelephonyManager:Landroid/telephony/MSimTelephonyManager;

    invoke-virtual {v7, v5}, Landroid/telephony/MSimTelephonyManager;->hasIccCard(I)Z

    move-result v2

    .line 690
    .local v2, "sim2Inserted":Z
    invoke-static {}, Lcom/codeaurora/telephony/msim/SubscriptionManager;->getInstance()Lcom/codeaurora/telephony/msim/SubscriptionManager;

    move-result-object v4

    .line 692
    .local v4, "subManager":Lcom/codeaurora/telephony/msim/SubscriptionManager;
    if-eqz v1, :cond_1

    invoke-virtual {v4, v6}, Lcom/codeaurora/telephony/msim/SubscriptionManager;->isSubActive(I)Z

    move-result v7

    if-eqz v7, :cond_1

    move v1, v5

    .line 693
    :goto_1
    if-eqz v2, :cond_2

    invoke-virtual {v4, v5}, Lcom/codeaurora/telephony/msim/SubscriptionManager;->isSubActive(I)Z

    move-result v7

    if-eqz v7, :cond_2

    move v2, v5

    .line 695
    :goto_2
    iget-object v8, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mSim1NetworkSelectionPreference:Landroid/preference/Preference;

    if-eqz v1, :cond_3

    if-nez v0, :cond_3

    move v7, v5

    :goto_3
    invoke-virtual {v8, v7}, Landroid/preference/Preference;->setEnabled(Z)V

    .line 696
    iget-object v8, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mSim2NetworkSelectionPreference:Landroid/preference/Preference;

    if-eqz v2, :cond_4

    if-nez v0, :cond_4

    move v7, v5

    :goto_4
    invoke-virtual {v8, v7}, Landroid/preference/Preference;->setEnabled(Z)V

    .line 697
    iget-object v8, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mSim1NetworkModePreference:Landroid/preference/ListPreference;

    if-eqz v1, :cond_5

    if-nez v0, :cond_5

    move v7, v5

    :goto_5
    invoke-virtual {v8, v7}, Landroid/preference/ListPreference;->setEnabled(Z)V

    .line 698
    iget-object v8, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mSim2NetworkModePreference:Landroid/preference/ListPreference;

    if-eqz v2, :cond_6

    if-nez v0, :cond_6

    move v7, v5

    :goto_6
    invoke-virtual {v8, v7}, Landroid/preference/ListPreference;->setEnabled(Z)V

    .line 699
    iget-object v7, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mSim1ApnSettingsPreference:Landroid/preference/Preference;

    invoke-virtual {v7, v1}, Landroid/preference/Preference;->setEnabled(Z)V

    .line 700
    iget-object v7, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mSim2ApnSettingsPreference:Landroid/preference/Preference;

    invoke-virtual {v7, v2}, Landroid/preference/Preference;->setEnabled(Z)V

    .line 701
    iget-object v8, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mMultiSimSwitchPreference:Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;

    if-nez v0, :cond_7

    move v7, v5

    :goto_7
    invoke-virtual {v8, v7}, Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;->setAirplaneMode(Z)V

    .line 702
    iget-object v7, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mMultiSimSwitchPreference:Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;

    iget-boolean v8, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mMobileDataEnabled:Z

    invoke-virtual {v7, v8}, Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;->setMobileDataMode(Z)V

    .line 710
    .end local v1    # "sim1Inserted":Z
    .end local v2    # "sim2Inserted":Z
    .end local v4    # "subManager":Lcom/codeaurora/telephony/msim/SubscriptionManager;
    :goto_8
    iget-object v7, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mMobileDataSwitch:Lcom/android/settings/multisimsettings/WrappingMultiSwitchPreference;

    if-nez v0, :cond_b

    :goto_9
    invoke-virtual {v7, v5}, Lcom/android/settings/multisimsettings/WrappingMultiSwitchPreference;->setEnabled(Z)V

    .line 711
    if-eqz v0, :cond_c

    .line 712
    iget-object v5, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mMobileDataRoamPreference:Lcom/android/settings/multisimsettings/WrappingMultiSwitchPreference;

    invoke-virtual {v5, v6}, Lcom/android/settings/multisimsettings/WrappingMultiSwitchPreference;->setEnabled(Z)V

    .line 713
    iget-object v5, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mMobileDataRoamingModePreference:Landroid/preference/ListPreference;

    invoke-virtual {v5, v6}, Landroid/preference/ListPreference;->setEnabled(Z)V

    .line 718
    :goto_a
    return-void

    .end local v0    # "isFlightMode":Z
    :cond_0
    move v0, v6

    .line 682
    goto/16 :goto_0

    .restart local v0    # "isFlightMode":Z
    .restart local v1    # "sim1Inserted":Z
    .restart local v2    # "sim2Inserted":Z
    .restart local v4    # "subManager":Lcom/codeaurora/telephony/msim/SubscriptionManager;
    :cond_1
    move v1, v6

    .line 692
    goto :goto_1

    :cond_2
    move v2, v6

    .line 693
    goto :goto_2

    :cond_3
    move v7, v6

    .line 695
    goto :goto_3

    :cond_4
    move v7, v6

    .line 696
    goto :goto_4

    :cond_5
    move v7, v6

    .line 697
    goto :goto_5

    :cond_6
    move v7, v6

    .line 698
    goto :goto_6

    :cond_7
    move v7, v6

    .line 701
    goto :goto_7

    .line 705
    .end local v1    # "sim1Inserted":Z
    .end local v2    # "sim2Inserted":Z
    .end local v4    # "subManager":Lcom/codeaurora/telephony/msim/SubscriptionManager;
    :cond_8
    iget-object v7, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    invoke-virtual {v7}, Landroid/telephony/TelephonyManager;->hasIccCard()Z

    move-result v3

    .line 706
    .local v3, "simInserted":Z
    iget-object v8, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mSim1NetworkSelectionPreference:Landroid/preference/Preference;

    if-eqz v3, :cond_9

    if-nez v0, :cond_9

    move v7, v5

    :goto_b
    invoke-virtual {v8, v7}, Landroid/preference/Preference;->setEnabled(Z)V

    .line 707
    iget-object v8, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mSim1NetworkModePreference:Landroid/preference/ListPreference;

    if-eqz v3, :cond_a

    if-nez v0, :cond_a

    move v7, v5

    :goto_c
    invoke-virtual {v8, v7}, Landroid/preference/ListPreference;->setEnabled(Z)V

    .line 708
    iget-object v7, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mSim1ApnSettingsPreference:Landroid/preference/Preference;

    invoke-virtual {v7, v3}, Landroid/preference/Preference;->setEnabled(Z)V

    goto :goto_8

    :cond_9
    move v7, v6

    .line 706
    goto :goto_b

    :cond_a
    move v7, v6

    .line 707
    goto :goto_c

    .end local v3    # "simInserted":Z
    :cond_b
    move v5, v6

    .line 710
    goto :goto_9

    .line 715
    :cond_c
    iget-object v5, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mMobileDataRoamPreference:Lcom/android/settings/multisimsettings/WrappingMultiSwitchPreference;

    iget-boolean v6, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mMobileDataEnabled:Z

    invoke-virtual {v5, v6}, Lcom/android/settings/multisimsettings/WrappingMultiSwitchPreference;->setEnabled(Z)V

    .line 716
    iget-object v5, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mMobileDataRoamingModePreference:Landroid/preference/ListPreference;

    iget-boolean v6, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mMobileDataEnabled:Z

    invoke-virtual {v5, v6}, Landroid/preference/ListPreference;->setEnabled(Z)V

    goto :goto_a
.end method


# virtual methods
.method public onActivityResult(IILandroid/content/Intent;)V
    .locals 3

    .prologue
    .line 837
    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    .line 838
    const-string v0, "exit_ecm_result"

    const/4 v1, 0x0

    invoke-virtual {p3, v0, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    .line 840
    iget-object v1, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mSwitchAirplaneModeEnabler:Lcom/android/settings/SwitchAirplaneModeEnabler;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    iget-object v2, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mAirplaneModePreference:Lcom/android/settings/multisimsettings/WrappingMultiSwitchPreference;

    invoke-virtual {v2}, Lcom/android/settings/multisimsettings/WrappingMultiSwitchPreference;->isChecked()Z

    move-result v2

    invoke-virtual {v1, v0, v2}, Lcom/android/settings/SwitchAirplaneModeEnabler;->setAirplaneModeInECM(ZZ)V

    .line 843
    :cond_0
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 4
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    const/4 v3, 0x0

    .line 192
    invoke-super {p0, p1}, Landroid/preference/PreferenceActivity;->onCreate(Landroid/os/Bundle;)V

    .line 194
    invoke-virtual {p0}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v2, "firstRun"

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mSetupWizardMode:Z

    .line 195
    invoke-virtual {p0}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->getActionBar()Landroid/app/ActionBar;

    move-result-object v0

    .line 196
    .local v0, "actionBar":Landroid/app/ActionBar;
    if-eqz v0, :cond_0

    .line 197
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/app/ActionBar;->setDisplayHomeAsUpEnabled(Z)V

    .line 198
    invoke-virtual {v0, v3}, Landroid/app/ActionBar;->setDisplayShowHomeEnabled(Z)V

    .line 200
    :cond_0
    const v1, 0x7f05001b

    invoke-virtual {p0, v1}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->addPreferencesFromResource(I)V

    .line 202
    const-string v1, "connectivity"

    invoke-virtual {p0, v1}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/ConnectivityManager;

    iput-object v1, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mConnService:Landroid/net/ConnectivityManager;

    .line 204
    invoke-static {}, Landroid/telephony/MSimTelephonyManager;->getDefault()Landroid/telephony/MSimTelephonyManager;

    move-result-object v1

    invoke-virtual {v1}, Landroid/telephony/MSimTelephonyManager;->isMultiSimEnabled()Z

    move-result v1

    iput-boolean v1, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mIsMultiSimEnabled:Z

    .line 206
    iget-boolean v1, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mIsMultiSimEnabled:Z

    if-eqz v1, :cond_2

    .line 207
    const-string v1, "phone_msim"

    invoke-virtual {p0, v1}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/telephony/MSimTelephonyManager;

    iput-object v1, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mMSimTelephonyManager:Landroid/telephony/MSimTelephonyManager;

    .line 212
    :goto_0
    invoke-direct {p0}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->initPreference()V

    .line 216
    new-instance v1, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings$NetworkChangeReceiver;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings$NetworkChangeReceiver;-><init>(Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings$1;)V

    iput-object v1, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mReceiver:Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings$NetworkChangeReceiver;

    .line 217
    new-instance v1, Landroid/content/IntentFilter;

    invoke-direct {v1}, Landroid/content/IntentFilter;-><init>()V

    iput-object v1, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mIntentFilter:Landroid/content/IntentFilter;

    .line 218
    iget-object v1, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mIntentFilter:Landroid/content/IntentFilter;

    const-string v2, "android.intent.action.AIRPLANE_MODE"

    invoke-virtual {v1, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 220
    iget-object v1, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mMSimTelephonyManager:Landroid/telephony/MSimTelephonyManager;

    if-eqz v1, :cond_1

    .line 221
    iget-object v1, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mIntentFilter:Landroid/content/IntentFilter;

    const-string v2, "android.intent.action.SIM_STATE_CHANGED"

    invoke-virtual {v1, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 223
    :cond_1
    return-void

    .line 209
    :cond_2
    const-string v1, "phone"

    invoke-virtual {p0, v1}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/telephony/TelephonyManager;

    iput-object v1, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    goto :goto_0
.end method

.method protected onDestroy()V
    .locals 1

    .prologue
    .line 847
    invoke-super {p0}, Landroid/preference/PreferenceActivity;->onDestroy()V

    .line 848
    iget-object v0, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mDdsProgressDialog:Landroid/app/ProgressDialog;

    if-eqz v0, :cond_0

    .line 849
    iget-object v0, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mDdsProgressDialog:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->dismiss()V

    .line 851
    :cond_0
    return-void
.end method

.method protected onPause()V
    .locals 2

    .prologue
    .line 501
    invoke-super {p0}, Landroid/preference/PreferenceActivity;->onPause()V

    .line 502
    iget-object v0, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mReceiver:Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings$NetworkChangeReceiver;

    invoke-virtual {p0, v0}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 503
    invoke-virtual {p0}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->unregisterDataSimListener()V

    .line 504
    iget-boolean v0, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mIsMultiSimEnabled:Z

    if-eqz v0, :cond_1

    .line 505
    invoke-direct {p0}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->unregisterDsPhoneStateListener()V

    .line 506
    iget-object v0, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mNokiaNetworkModePreference:Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;

    if-eqz v0, :cond_0

    .line 507
    iget-object v0, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mNokiaNetworkModePreference:Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;

    invoke-virtual {v0}, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;->pause()V

    .line 515
    :cond_0
    :goto_0
    iget-object v0, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mMobileDataSwitch:Lcom/android/settings/multisimsettings/WrappingMultiSwitchPreference;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/settings/multisimsettings/WrappingMultiSwitchPreference;->setOnPreferenceChangeListener(Landroid/preference/Preference$OnPreferenceChangeListener;)V

    .line 516
    iget-object v0, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mNokiaDataRoamEnabler:Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;

    invoke-virtual {v0}, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;->pause()V

    .line 517
    iget-object v0, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mSwitchAirplaneModeEnabler:Lcom/android/settings/SwitchAirplaneModeEnabler;

    invoke-virtual {v0}, Lcom/android/settings/SwitchAirplaneModeEnabler;->pause()V

    .line 518
    iget-object v0, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mMultiSimSwitchPreference:Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;

    invoke-virtual {v0}, Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;->pause()V

    .line 519
    return-void

    .line 510
    :cond_1
    invoke-direct {p0}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->unregisterSsPhoneStateListener()V

    .line 511
    iget-object v0, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mNokiaNetworkModePreferenceSS:Lcom/android/settings/NokiaNetworkModePreferenceSS;

    if-eqz v0, :cond_0

    .line 512
    iget-object v0, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mNokiaNetworkModePreferenceSS:Lcom/android/settings/NokiaNetworkModePreferenceSS;

    invoke-virtual {v0}, Lcom/android/settings/NokiaNetworkModePreferenceSS;->pause()V

    goto :goto_0
.end method

.method protected onResume()V
    .locals 4

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 523
    invoke-super {p0}, Landroid/preference/PreferenceActivity;->onResume()V

    .line 525
    invoke-virtual {p0}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const-string v3, "airplane_mode_on"

    invoke-static {v2, v3, v1}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v2

    if-ne v2, v0, :cond_2

    .line 528
    .local v0, "isFlightMode":Z
    :goto_0
    const-string v1, "MSimMobileNetworkSubSettings"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onResume: flightMode = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 530
    iget-object v1, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mConnService:Landroid/net/ConnectivityManager;

    invoke-virtual {v1}, Landroid/net/ConnectivityManager;->getMobileDataEnabled()Z

    move-result v1

    iput-boolean v1, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mMobileDataEnabled:Z

    .line 532
    const-string v1, "MSimMobileNetworkSubSettings"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onResume: mMobileDataEnabled = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-boolean v3, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mMobileDataEnabled:Z

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 534
    iget-object v1, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mMobileDataSwitch:Lcom/android/settings/multisimsettings/WrappingMultiSwitchPreference;

    iget-boolean v2, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mMobileDataEnabled:Z

    invoke-virtual {v1, v2}, Lcom/android/settings/multisimsettings/WrappingMultiSwitchPreference;->setChecked(Z)V

    .line 536
    iget-boolean v1, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mIsMultiSimEnabled:Z

    if-eqz v1, :cond_3

    .line 537
    invoke-direct {p0}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->registerDsPhoneStateListener()V

    .line 538
    iget-object v1, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mNokiaNetworkModePreference:Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;

    if-eqz v1, :cond_0

    .line 539
    iget-object v1, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mNokiaNetworkModePreference:Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;

    invoke-virtual {v1}, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;->resume()V

    .line 548
    :cond_0
    :goto_1
    iget-object v1, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mMobileDataSwitch:Lcom/android/settings/multisimsettings/WrappingMultiSwitchPreference;

    iget-object v2, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mDataEnabledListener:Landroid/preference/Preference$OnPreferenceChangeListener;

    invoke-virtual {v1, v2}, Lcom/android/settings/multisimsettings/WrappingMultiSwitchPreference;->setOnPreferenceChangeListener(Landroid/preference/Preference$OnPreferenceChangeListener;)V

    .line 549
    iget-object v1, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mNokiaDataRoamEnabler:Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;

    invoke-virtual {v1}, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;->resume()V

    .line 550
    iget-object v1, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mMultiSimSwitchPreference:Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;

    invoke-virtual {v1}, Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;->resume()V

    .line 551
    iget-object v1, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mSwitchAirplaneModeEnabler:Lcom/android/settings/SwitchAirplaneModeEnabler;

    invoke-virtual {v1}, Lcom/android/settings/SwitchAirplaneModeEnabler;->resume()V

    .line 553
    invoke-direct {p0}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->updateSelection()V

    .line 554
    iget-object v1, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mAutoApnVariant:Ljava/lang/String;

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mAutoApnVariant:Ljava/lang/String;

    const-string v2, "0"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 555
    invoke-direct {p0}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->setSimPlanSummary()V

    .line 557
    :cond_1
    iget-object v1, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mReceiver:Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings$NetworkChangeReceiver;

    iget-object v2, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mIntentFilter:Landroid/content/IntentFilter;

    invoke-virtual {p0, v1, v2}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 558
    invoke-virtual {p0}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->registerDataSimListener()V

    .line 559
    return-void

    .end local v0    # "isFlightMode":Z
    :cond_2
    move v0, v1

    .line 525
    goto/16 :goto_0

    .line 543
    .restart local v0    # "isFlightMode":Z
    :cond_3
    invoke-direct {p0}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->registerSsPhoneStateListener()V

    .line 544
    iget-object v1, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mNokiaNetworkModePreferenceSS:Lcom/android/settings/NokiaNetworkModePreferenceSS;

    if-eqz v1, :cond_0

    .line 545
    iget-object v1, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mNokiaNetworkModePreferenceSS:Lcom/android/settings/NokiaNetworkModePreferenceSS;

    invoke-virtual {v1}, Lcom/android/settings/NokiaNetworkModePreferenceSS;->resume()V

    goto :goto_1
.end method

.method protected registerDataSimListener()V
    .locals 4

    .prologue
    .line 148
    const-string v0, "MSimMobileNetworkSubSettings"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "registerDataSimListener, observer = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mDataSimSettObserver:Landroid/database/ContentObserver;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 149
    iget-object v0, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mDataSimSettObserver:Landroid/database/ContentObserver;

    if-nez v0, :cond_0

    .line 150
    new-instance v0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings$2;

    iget-object v1, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mHandler:Landroid/os/Handler;

    invoke-direct {v0, p0, v1}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings$2;-><init>(Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;Landroid/os/Handler;)V

    iput-object v0, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mDataSimSettObserver:Landroid/database/ContentObserver;

    .line 168
    invoke-virtual {p0}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "mobile_data"

    invoke-static {v1}, Landroid/provider/Settings$Global;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    const/4 v2, 0x0

    iget-object v3, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mDataSimSettObserver:Landroid/database/ContentObserver;

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 173
    :cond_0
    return-void
.end method

.method public skipMobileClick(Landroid/view/View;)V
    .locals 2
    .param p1, "view"    # Landroid/view/View;

    .prologue
    .line 185
    const-string v0, "MSimMobileNetworkSubSettings"

    const-string v1, "Skip account setup selected"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 186
    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->setResult(I)V

    .line 187
    invoke-virtual {p0}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->finish()V

    .line 188
    return-void
.end method

.method protected unregisterDataSimListener()V
    .locals 3

    .prologue
    .line 176
    const-string v0, "MSimMobileNetworkSubSettings"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "unregisterDataSimListener, observer = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mDataSimSettObserver:Landroid/database/ContentObserver;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 177
    iget-object v0, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mDataSimSettObserver:Landroid/database/ContentObserver;

    if-eqz v0, :cond_0

    .line 178
    invoke-virtual {p0}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object v1, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mDataSimSettObserver:Landroid/database/ContentObserver;

    invoke-virtual {v0, v1}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V

    .line 179
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->mDataSimSettObserver:Landroid/database/ContentObserver;

    .line 181
    :cond_0
    return-void
.end method
