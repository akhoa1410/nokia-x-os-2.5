.class public Lcom/android/settings/multisimsettings/MultiSimSettings;
.super Landroid/preference/PreferenceActivity;
.source "MultiSimSettings.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/settings/multisimsettings/MultiSimSettings$AlwaysAskPreferenceChangeListener;
    }
.end annotation


# static fields
.field private static mSimOneEnabler:Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;

.field private static mSimTwoEnabler:Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;


# instance fields
.field private mAlwaysAsk:Lcom/android/settings/multisimsettings/WrappingMultiSwitchPreference;

.field private mAlwaysAskPreferenceChangeListener:Lcom/android/settings/multisimsettings/MultiSimSettings$AlwaysAskPreferenceChangeListener;

.field private mAlwaysSummary:Landroid/preference/Preference;

.field private mCallState:[I

.field private mHandler:Landroid/os/Handler;

.field private mIntentFilter:Landroid/content/IntentFilter;

.field private final mIntentReceiver:Landroid/content/BroadcastReceiver;

.field private mMSimPhoneStateListener:[Landroid/telephony/PhoneStateListener;

.field private mMSimTelephonyManager:Landroid/telephony/MSimTelephonyManager;

.field private mPreferredSimSettObserver:Landroid/database/ContentObserver;

.field private mSimEnablerProgressDialog:Landroid/app/ProgressDialog;

.field private mSimSwitch:Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;

.field private mSubscriptionManager:Lcom/codeaurora/telephony/msim/SubscriptionManager;


# direct methods
.method public constructor <init>()V
    .locals 1

    .prologue
    .line 55
    invoke-direct {p0}, Landroid/preference/PreferenceActivity;-><init>()V

    .line 109
    new-instance v0, Lcom/android/settings/multisimsettings/MultiSimSettings$1;

    invoke-direct {v0, p0}, Lcom/android/settings/multisimsettings/MultiSimSettings$1;-><init>(Lcom/android/settings/multisimsettings/MultiSimSettings;)V

    iput-object v0, p0, Lcom/android/settings/multisimsettings/MultiSimSettings;->mHandler:Landroid/os/Handler;

    .line 251
    new-instance v0, Lcom/android/settings/multisimsettings/MultiSimSettings$2;

    invoke-direct {v0, p0}, Lcom/android/settings/multisimsettings/MultiSimSettings$2;-><init>(Lcom/android/settings/multisimsettings/MultiSimSettings;)V

    iput-object v0, p0, Lcom/android/settings/multisimsettings/MultiSimSettings;->mIntentReceiver:Landroid/content/BroadcastReceiver;

    return-void
.end method

.method static synthetic access$000(Lcom/android/settings/multisimsettings/MultiSimSettings;)Landroid/preference/Preference;
    .locals 1
    .param p0, "x0"    # Lcom/android/settings/multisimsettings/MultiSimSettings;

    .prologue
    .line 55
    iget-object v0, p0, Lcom/android/settings/multisimsettings/MultiSimSettings;->mAlwaysSummary:Landroid/preference/Preference;

    return-object v0
.end method

.method static synthetic access$100(Lcom/android/settings/multisimsettings/MultiSimSettings;)Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;
    .locals 1
    .param p0, "x0"    # Lcom/android/settings/multisimsettings/MultiSimSettings;

    .prologue
    .line 55
    iget-object v0, p0, Lcom/android/settings/multisimsettings/MultiSimSettings;->mSimSwitch:Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;

    return-object v0
.end method

.method static synthetic access$200(Lcom/android/settings/multisimsettings/MultiSimSettings;)Landroid/os/Handler;
    .locals 1
    .param p0, "x0"    # Lcom/android/settings/multisimsettings/MultiSimSettings;

    .prologue
    .line 55
    iget-object v0, p0, Lcom/android/settings/multisimsettings/MultiSimSettings;->mHandler:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$300(Lcom/android/settings/multisimsettings/MultiSimSettings;Landroid/os/Message;)V
    .locals 0
    .param p0, "x0"    # Lcom/android/settings/multisimsettings/MultiSimSettings;
    .param p1, "x1"    # Landroid/os/Message;

    .prologue
    .line 55
    invoke-direct {p0, p1}, Lcom/android/settings/multisimsettings/MultiSimSettings;->showProgressDialog(Landroid/os/Message;)V

    return-void
.end method

.method static synthetic access$400(Lcom/android/settings/multisimsettings/MultiSimSettings;)V
    .locals 0
    .param p0, "x0"    # Lcom/android/settings/multisimsettings/MultiSimSettings;

    .prologue
    .line 55
    invoke-direct {p0}, Lcom/android/settings/multisimsettings/MultiSimSettings;->dismissProgressDialog()V

    return-void
.end method

.method static synthetic access$600(Lcom/android/settings/multisimsettings/MultiSimSettings;)V
    .locals 0
    .param p0, "x0"    # Lcom/android/settings/multisimsettings/MultiSimSettings;

    .prologue
    .line 55
    invoke-direct {p0}, Lcom/android/settings/multisimsettings/MultiSimSettings;->updateSubstatus()V

    return-void
.end method

.method static synthetic access$700(Lcom/android/settings/multisimsettings/MultiSimSettings;)[I
    .locals 1
    .param p0, "x0"    # Lcom/android/settings/multisimsettings/MultiSimSettings;

    .prologue
    .line 55
    iget-object v0, p0, Lcom/android/settings/multisimsettings/MultiSimSettings;->mCallState:[I

    return-object v0
.end method

.method private dismissProgressDialog()V
    .locals 1

    .prologue
    .line 397
    iget-object v0, p0, Lcom/android/settings/multisimsettings/MultiSimSettings;->mSimEnablerProgressDialog:Landroid/app/ProgressDialog;

    if-eqz v0, :cond_0

    .line 398
    iget-object v0, p0, Lcom/android/settings/multisimsettings/MultiSimSettings;->mSimEnablerProgressDialog:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    .line 400
    :cond_0
    return-void
.end method

.method private getPhoneStateListener(I)Landroid/telephony/PhoneStateListener;
    .locals 3
    .param p1, "subscription"    # I

    .prologue
    .line 295
    const-string v0, "MultiSimSettings"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getPhoneStateListener(SUB"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 296
    new-instance v0, Lcom/android/settings/multisimsettings/MultiSimSettings$3;

    invoke-direct {v0, p0, p1}, Lcom/android/settings/multisimsettings/MultiSimSettings$3;-><init>(Lcom/android/settings/multisimsettings/MultiSimSettings;I)V

    return-object v0
.end method

.method private initPreferences()V
    .locals 4

    .prologue
    .line 215
    new-instance v1, Lcom/android/settings/multisimsettings/MultiSimSettings$AlwaysAskPreferenceChangeListener;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lcom/android/settings/multisimsettings/MultiSimSettings$AlwaysAskPreferenceChangeListener;-><init>(Lcom/android/settings/multisimsettings/MultiSimSettings;Lcom/android/settings/multisimsettings/MultiSimSettings$1;)V

    iput-object v1, p0, Lcom/android/settings/multisimsettings/MultiSimSettings;->mAlwaysAskPreferenceChangeListener:Lcom/android/settings/multisimsettings/MultiSimSettings$AlwaysAskPreferenceChangeListener;

    .line 216
    const-string v1, "always_ask_key"

    invoke-virtual {p0, v1}, Landroid/preference/PreferenceActivity;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v1

    check-cast v1, Lcom/android/settings/multisimsettings/WrappingMultiSwitchPreference;

    iput-object v1, p0, Lcom/android/settings/multisimsettings/MultiSimSettings;->mAlwaysAsk:Lcom/android/settings/multisimsettings/WrappingMultiSwitchPreference;

    .line 217
    const-string v1, "always_ask_summary"

    invoke-virtual {p0, v1}, Landroid/preference/PreferenceActivity;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v1

    iput-object v1, p0, Lcom/android/settings/multisimsettings/MultiSimSettings;->mAlwaysSummary:Landroid/preference/Preference;

    .line 219
    const-string v1, "switch_sim_key"

    invoke-virtual {p0, v1}, Landroid/preference/PreferenceActivity;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v1

    check-cast v1, Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;

    iput-object v1, p0, Lcom/android/settings/multisimsettings/MultiSimSettings;->mSimSwitch:Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;

    .line 220
    iget-object v1, p0, Lcom/android/settings/multisimsettings/MultiSimSettings;->mSimSwitch:Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;

    const/16 v2, 0x190

    iget-object v3, p0, Lcom/android/settings/multisimsettings/MultiSimSettings;->mHandler:Landroid/os/Handler;

    invoke-virtual {v1, v2, v3}, Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;->setType(ILandroid/os/Handler;)V

    .line 222
    invoke-static {}, Lcom/codeaurora/telephony/msim/MSimPhoneFactory;->getVoiceSubscription()I

    .line 223
    invoke-static {}, Lcom/codeaurora/telephony/msim/MSimPhoneFactory;->isPromptEnabled()Z

    move-result v0

    .line 224
    .local v0, "alwaysAsk":Z
    const-string v1, "MultiSimSettings"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "ALWAYS_ASK_ON: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 225
    iget-object v1, p0, Lcom/android/settings/multisimsettings/MultiSimSettings;->mAlwaysAsk:Lcom/android/settings/multisimsettings/WrappingMultiSwitchPreference;

    invoke-virtual {v1, v0}, Landroid/preference/TwoStatePreference;->setChecked(Z)V

    .line 226
    iget-object v1, p0, Lcom/android/settings/multisimsettings/MultiSimSettings;->mAlwaysAsk:Lcom/android/settings/multisimsettings/WrappingMultiSwitchPreference;

    iget-object v2, p0, Lcom/android/settings/multisimsettings/MultiSimSettings;->mAlwaysAskPreferenceChangeListener:Lcom/android/settings/multisimsettings/MultiSimSettings$AlwaysAskPreferenceChangeListener;

    invoke-virtual {v1, v2}, Landroid/preference/Preference;->setOnPreferenceChangeListener(Landroid/preference/Preference$OnPreferenceChangeListener;)V

    .line 227
    const-string v1, "phone_msim"

    invoke-virtual {p0, v1}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/telephony/MSimTelephonyManager;

    iput-object v1, p0, Lcom/android/settings/multisimsettings/MultiSimSettings;->mMSimTelephonyManager:Landroid/telephony/MSimTelephonyManager;

    .line 228
    invoke-static {}, Lcom/codeaurora/telephony/msim/SubscriptionManager;->getInstance()Lcom/codeaurora/telephony/msim/SubscriptionManager;

    move-result-object v1

    iput-object v1, p0, Lcom/android/settings/multisimsettings/MultiSimSettings;->mSubscriptionManager:Lcom/codeaurora/telephony/msim/SubscriptionManager;

    .line 229
    return-void
.end method

.method private initSIMEnalber()V
    .locals 3

    .prologue
    .line 232
    const-string v0, "sim_one_enabler_key"

    invoke-virtual {p0, v0}, Landroid/preference/PreferenceActivity;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    check-cast v0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;

    sput-object v0, Lcom/android/settings/multisimsettings/MultiSimSettings;->mSimOneEnabler:Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;

    .line 233
    const-string v0, "sim_two_enabler_key"

    invoke-virtual {p0, v0}, Landroid/preference/PreferenceActivity;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    check-cast v0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;

    sput-object v0, Lcom/android/settings/multisimsettings/MultiSimSettings;->mSimTwoEnabler:Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;

    .line 235
    sget-object v0, Lcom/android/settings/multisimsettings/MultiSimSettings;->mSimOneEnabler:Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;

    const/4 v1, 0x0

    iget-object v2, p0, Lcom/android/settings/multisimsettings/MultiSimSettings;->mHandler:Landroid/os/Handler;

    invoke-virtual {v0, v1, v2}, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->setSubscription(ILandroid/os/Handler;)V

    .line 236
    sget-object v0, Lcom/android/settings/multisimsettings/MultiSimSettings;->mSimTwoEnabler:Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;

    const/4 v1, 0x1

    iget-object v2, p0, Lcom/android/settings/multisimsettings/MultiSimSettings;->mHandler:Landroid/os/Handler;

    invoke-virtual {v0, v1, v2}, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->setSubscription(ILandroid/os/Handler;)V

    .line 237
    return-void
.end method

.method private showProgressDialog(Landroid/os/Message;)V
    .locals 8
    .param p1, "msg"    # Landroid/os/Message;

    .prologue
    const/4 v7, 0x0

    .line 375
    if-eqz p1, :cond_0

    .line 376
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v0

    .line 377
    .local v0, "b":Landroid/os/Bundle;
    const-string v5, "mSubId"

    invoke-virtual {v0, v5}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v2

    .line 378
    .local v2, "mSubId":I
    const-string v5, "mEnabled"

    invoke-virtual {v0, v5}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v5

    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    .line 380
    .local v1, "mEnabled":Ljava/lang/Boolean;
    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v5

    sget-object v6, Landroid/provider/Settings$System;->MULTI_SIM_NAME:[Ljava/lang/String;

    aget-object v6, v6, v2

    invoke-static {v5, v6}, Landroid/provider/Settings$System;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 383
    .local v4, "mTitle":Ljava/lang/String;
    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    if-eqz v5, :cond_1

    const v5, 0x7f0b07d3

    :goto_0
    invoke-virtual {p0, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 386
    .local v3, "mText":Ljava/lang/String;
    new-instance v5, Landroid/app/ProgressDialog;

    invoke-direct {v5, p0}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V

    iput-object v5, p0, Lcom/android/settings/multisimsettings/MultiSimSettings;->mSimEnablerProgressDialog:Landroid/app/ProgressDialog;

    .line 387
    iget-object v5, p0, Lcom/android/settings/multisimsettings/MultiSimSettings;->mSimEnablerProgressDialog:Landroid/app/ProgressDialog;

    invoke-virtual {v5, v7}, Landroid/app/Dialog;->setCancelable(Z)V

    .line 388
    iget-object v5, p0, Lcom/android/settings/multisimsettings/MultiSimSettings;->mSimEnablerProgressDialog:Landroid/app/ProgressDialog;

    invoke-virtual {v5, v7}, Landroid/app/Dialog;->setCanceledOnTouchOutside(Z)V

    .line 389
    iget-object v5, p0, Lcom/android/settings/multisimsettings/MultiSimSettings;->mSimEnablerProgressDialog:Landroid/app/ProgressDialog;

    invoke-virtual {v5, v4}, Landroid/app/AlertDialog;->setTitle(Ljava/lang/CharSequence;)V

    .line 390
    iget-object v5, p0, Lcom/android/settings/multisimsettings/MultiSimSettings;->mSimEnablerProgressDialog:Landroid/app/ProgressDialog;

    invoke-virtual {v5, v3}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    .line 391
    iget-object v5, p0, Lcom/android/settings/multisimsettings/MultiSimSettings;->mSimEnablerProgressDialog:Landroid/app/ProgressDialog;

    const/4 v6, 0x1

    invoke-virtual {v5, v6}, Landroid/app/ProgressDialog;->setIndeterminate(Z)V

    .line 392
    iget-object v5, p0, Lcom/android/settings/multisimsettings/MultiSimSettings;->mSimEnablerProgressDialog:Landroid/app/ProgressDialog;

    invoke-virtual {v5}, Landroid/app/Dialog;->show()V

    .line 394
    .end local v0    # "b":Landroid/os/Bundle;
    .end local v1    # "mEnabled":Ljava/lang/Boolean;
    .end local v2    # "mSubId":I
    .end local v3    # "mText":Ljava/lang/String;
    .end local v4    # "mTitle":Ljava/lang/String;
    :cond_0
    return-void

    .line 383
    .restart local v0    # "b":Landroid/os/Bundle;
    .restart local v1    # "mEnabled":Ljava/lang/Boolean;
    .restart local v2    # "mSubId":I
    .restart local v4    # "mTitle":Ljava/lang/String;
    :cond_1
    const v5, 0x7f0b07d2

    goto :goto_0
.end method

.method private unregisterPhoneStateListener()V
    .locals 6

    .prologue
    const/4 v5, 0x0

    .line 279
    const-string v2, "MultiSimSettings"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "unregisterPhoneStateListener(), mMSimTelephonyManager="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/android/settings/multisimsettings/MultiSimSettings;->mMSimTelephonyManager:Landroid/telephony/MSimTelephonyManager;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", mMSimPhoneStateListener="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/android/settings/multisimsettings/MultiSimSettings;->mMSimPhoneStateListener:[Landroid/telephony/PhoneStateListener;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", mCallState="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/android/settings/multisimsettings/MultiSimSettings;->mCallState:[I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 282
    iget-object v2, p0, Lcom/android/settings/multisimsettings/MultiSimSettings;->mMSimTelephonyManager:Landroid/telephony/MSimTelephonyManager;

    if-eqz v2, :cond_1

    iget-object v2, p0, Lcom/android/settings/multisimsettings/MultiSimSettings;->mMSimPhoneStateListener:[Landroid/telephony/PhoneStateListener;

    if-eqz v2, :cond_1

    .line 284
    iget-object v2, p0, Lcom/android/settings/multisimsettings/MultiSimSettings;->mMSimTelephonyManager:Landroid/telephony/MSimTelephonyManager;

    invoke-virtual {v2}, Landroid/telephony/MSimTelephonyManager;->getPhoneCount()I

    move-result v1

    .line 285
    .local v1, "numPhones":I
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    if-ge v0, v1, :cond_0

    .line 286
    iget-object v2, p0, Lcom/android/settings/multisimsettings/MultiSimSettings;->mMSimTelephonyManager:Landroid/telephony/MSimTelephonyManager;

    iget-object v3, p0, Lcom/android/settings/multisimsettings/MultiSimSettings;->mMSimPhoneStateListener:[Landroid/telephony/PhoneStateListener;

    aget-object v3, v3, v0

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Landroid/telephony/MSimTelephonyManager;->listen(Landroid/telephony/PhoneStateListener;I)V

    .line 285
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 289
    :cond_0
    iput-object v5, p0, Lcom/android/settings/multisimsettings/MultiSimSettings;->mMSimPhoneStateListener:[Landroid/telephony/PhoneStateListener;

    .line 290
    iput-object v5, p0, Lcom/android/settings/multisimsettings/MultiSimSettings;->mCallState:[I

    .line 292
    .end local v0    # "i":I
    .end local v1    # "numPhones":I
    :cond_1
    return-void
.end method

.method private updateSubstatus()V
    .locals 7

    .prologue
    const/4 v6, 0x2

    const/4 v3, 0x1

    const/4 v4, 0x0

    .line 141
    iget-object v2, p0, Lcom/android/settings/multisimsettings/MultiSimSettings;->mSubscriptionManager:Lcom/codeaurora/telephony/msim/SubscriptionManager;

    invoke-virtual {v2}, Lcom/codeaurora/telephony/msim/SubscriptionManager;->getActiveSubscriptionsCount()I

    move-result v1

    .line 143
    .local v1, "subCount":I
    iget-object v2, p0, Lcom/android/settings/multisimsettings/MultiSimSettings;->mAlwaysAsk:Lcom/android/settings/multisimsettings/WrappingMultiSwitchPreference;

    invoke-static {}, Lcom/codeaurora/telephony/msim/MSimPhoneFactory;->isPromptEnabled()Z

    move-result v5

    invoke-virtual {v2, v5}, Landroid/preference/TwoStatePreference;->setChecked(Z)V

    .line 144
    if-ne v1, v6, :cond_4

    .line 145
    iget-object v5, p0, Lcom/android/settings/multisimsettings/MultiSimSettings;->mAlwaysAsk:Lcom/android/settings/multisimsettings/WrappingMultiSwitchPreference;

    sget-object v2, Lcom/android/settings/multisimsettings/MultiSimSettings;->mSimOneEnabler:Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;

    invoke-virtual {v2}, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->isAirplaneModeOn()Z

    move-result v2

    if-nez v2, :cond_3

    move v2, v3

    :goto_0
    invoke-virtual {v5, v2}, Landroid/preference/Preference;->setEnabled(Z)V

    .line 149
    :goto_1
    iget-object v2, p0, Lcom/android/settings/multisimsettings/MultiSimSettings;->mSimSwitch:Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;

    invoke-virtual {v2}, Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;->updatePreferenceState()V

    .line 150
    iget-object v2, p0, Lcom/android/settings/multisimsettings/MultiSimSettings;->mAlwaysAsk:Lcom/android/settings/multisimsettings/WrappingMultiSwitchPreference;

    invoke-virtual {v2}, Landroid/preference/TwoStatePreference;->isChecked()Z

    move-result v2

    if-eqz v2, :cond_5

    .line 151
    iget-object v2, p0, Lcom/android/settings/multisimsettings/MultiSimSettings;->mSimSwitch:Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;

    invoke-virtual {v2, v4}, Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;->setEnabled(Z)V

    .line 152
    iget-object v2, p0, Lcom/android/settings/multisimsettings/MultiSimSettings;->mAlwaysSummary:Landroid/preference/Preference;

    const v5, 0x7f0b073f

    invoke-virtual {v2, v5}, Landroid/preference/Preference;->setSummary(I)V

    .line 157
    :goto_2
    const/4 v0, 0x0

    .line 158
    .local v0, "simCount":I
    sget-object v2, Lcom/android/settings/multisimsettings/MultiSimSettings;->mSimOneEnabler:Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;

    invoke-virtual {v2}, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->isAirplaneModeOn()Z

    move-result v2

    if-nez v2, :cond_0

    .line 159
    iget-object v2, p0, Lcom/android/settings/multisimsettings/MultiSimSettings;->mMSimTelephonyManager:Landroid/telephony/MSimTelephonyManager;

    invoke-virtual {v2, v4}, Landroid/telephony/MSimTelephonyManager;->hasIccCard(I)Z

    move-result v2

    if-eqz v2, :cond_6

    move v2, v3

    :goto_3
    add-int/2addr v0, v2

    .line 160
    iget-object v2, p0, Lcom/android/settings/multisimsettings/MultiSimSettings;->mMSimTelephonyManager:Landroid/telephony/MSimTelephonyManager;

    invoke-virtual {v2, v3}, Landroid/telephony/MSimTelephonyManager;->hasIccCard(I)Z

    move-result v2

    if-eqz v2, :cond_7

    move v2, v3

    :goto_4
    add-int/2addr v0, v2

    .line 163
    :cond_0
    invoke-static {}, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->isSimLocked()Z

    move-result v2

    if-eqz v2, :cond_8

    .line 164
    sget-object v2, Lcom/android/settings/multisimsettings/MultiSimSettings;->mSimOneEnabler:Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;

    invoke-virtual {v2, v4}, Landroid/preference/Preference;->setEnabled(Z)V

    .line 165
    sget-object v2, Lcom/android/settings/multisimsettings/MultiSimSettings;->mSimTwoEnabler:Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;

    invoke-virtual {v2, v4}, Landroid/preference/Preference;->setEnabled(Z)V

    .line 203
    :goto_5
    iget-object v2, p0, Lcom/android/settings/multisimsettings/MultiSimSettings;->mCallState:[I

    if-eqz v2, :cond_2

    iget-object v2, p0, Lcom/android/settings/multisimsettings/MultiSimSettings;->mCallState:[I

    array-length v2, v2

    if-ne v2, v6, :cond_2

    iget-object v2, p0, Lcom/android/settings/multisimsettings/MultiSimSettings;->mCallState:[I

    aget v2, v2, v4

    if-nez v2, :cond_1

    iget-object v2, p0, Lcom/android/settings/multisimsettings/MultiSimSettings;->mCallState:[I

    aget v2, v2, v3

    if-eqz v2, :cond_2

    .line 206
    :cond_1
    const-string v2, "MultiSimSettings"

    const-string v3, "updateSubstatus(), on CALL -> disable all"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 207
    iget-object v2, p0, Lcom/android/settings/multisimsettings/MultiSimSettings;->mAlwaysAsk:Lcom/android/settings/multisimsettings/WrappingMultiSwitchPreference;

    invoke-virtual {v2, v4}, Landroid/preference/Preference;->setEnabled(Z)V

    .line 208
    iget-object v2, p0, Lcom/android/settings/multisimsettings/MultiSimSettings;->mSimSwitch:Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;

    invoke-virtual {v2, v4}, Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;->setEnabled(Z)V

    .line 209
    sget-object v2, Lcom/android/settings/multisimsettings/MultiSimSettings;->mSimOneEnabler:Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;

    invoke-virtual {v2, v4}, Landroid/preference/Preference;->setEnabled(Z)V

    .line 210
    sget-object v2, Lcom/android/settings/multisimsettings/MultiSimSettings;->mSimTwoEnabler:Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;

    invoke-virtual {v2, v4}, Landroid/preference/Preference;->setEnabled(Z)V

    .line 212
    :cond_2
    return-void

    .end local v0    # "simCount":I
    :cond_3
    move v2, v4

    .line 145
    goto :goto_0

    .line 147
    :cond_4
    iget-object v2, p0, Lcom/android/settings/multisimsettings/MultiSimSettings;->mAlwaysAsk:Lcom/android/settings/multisimsettings/WrappingMultiSwitchPreference;

    invoke-virtual {v2, v4}, Landroid/preference/Preference;->setEnabled(Z)V

    goto :goto_1

    .line 154
    :cond_5
    iget-object v2, p0, Lcom/android/settings/multisimsettings/MultiSimSettings;->mAlwaysSummary:Landroid/preference/Preference;

    const v5, 0x7f0b073e

    invoke-virtual {v2, v5}, Landroid/preference/Preference;->setSummary(I)V

    goto :goto_2

    .restart local v0    # "simCount":I
    :cond_6
    move v2, v4

    .line 159
    goto :goto_3

    :cond_7
    move v2, v4

    .line 160
    goto :goto_4

    .line 167
    :cond_8
    packed-switch v0, :pswitch_data_0

    .line 196
    const-string v2, "MultiSimSettings"

    const-string v5, "updateSubstatus(), no sims -> disable both"

    invoke-static {v2, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 197
    sget-object v2, Lcom/android/settings/multisimsettings/MultiSimSettings;->mSimOneEnabler:Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;

    invoke-virtual {v2, v4}, Landroid/preference/Preference;->setEnabled(Z)V

    .line 198
    sget-object v2, Lcom/android/settings/multisimsettings/MultiSimSettings;->mSimTwoEnabler:Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;

    invoke-virtual {v2, v4}, Landroid/preference/Preference;->setEnabled(Z)V

    goto :goto_5

    .line 169
    :pswitch_0
    if-ne v1, v3, :cond_b

    .line 170
    const-string v2, "MultiSimSettings"

    const-string v5, "updateSubstatus(), subs count 1, only deactivated can be change to active"

    invoke-static {v2, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 172
    sget-object v5, Lcom/android/settings/multisimsettings/MultiSimSettings;->mSimOneEnabler:Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;

    iget-object v2, p0, Lcom/android/settings/multisimsettings/MultiSimSettings;->mSubscriptionManager:Lcom/codeaurora/telephony/msim/SubscriptionManager;

    invoke-virtual {v2, v4}, Lcom/codeaurora/telephony/msim/SubscriptionManager;->isSubActive(I)Z

    move-result v2

    if-nez v2, :cond_9

    move v2, v3

    :goto_6
    invoke-virtual {v5, v2}, Landroid/preference/Preference;->setEnabled(Z)V

    .line 173
    sget-object v5, Lcom/android/settings/multisimsettings/MultiSimSettings;->mSimTwoEnabler:Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;

    iget-object v2, p0, Lcom/android/settings/multisimsettings/MultiSimSettings;->mSubscriptionManager:Lcom/codeaurora/telephony/msim/SubscriptionManager;

    invoke-virtual {v2, v3}, Lcom/codeaurora/telephony/msim/SubscriptionManager;->isSubActive(I)Z

    move-result v2

    if-nez v2, :cond_a

    move v2, v3

    :goto_7
    invoke-virtual {v5, v2}, Landroid/preference/Preference;->setEnabled(Z)V

    goto :goto_5

    :cond_9
    move v2, v4

    .line 172
    goto :goto_6

    :cond_a
    move v2, v4

    .line 173
    goto :goto_7

    .line 175
    :cond_b
    const-string v2, "MultiSimSettings"

    const-string v5, "updateSubstatus(), two sims, both activated -> enable both"

    invoke-static {v2, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 176
    sget-object v2, Lcom/android/settings/multisimsettings/MultiSimSettings;->mSimOneEnabler:Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;

    invoke-virtual {v2, v3}, Landroid/preference/Preference;->setEnabled(Z)V

    .line 177
    sget-object v2, Lcom/android/settings/multisimsettings/MultiSimSettings;->mSimTwoEnabler:Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;

    invoke-virtual {v2, v3}, Landroid/preference/Preference;->setEnabled(Z)V

    goto/16 :goto_5

    .line 181
    :pswitch_1
    iget-object v2, p0, Lcom/android/settings/multisimsettings/MultiSimSettings;->mMSimTelephonyManager:Landroid/telephony/MSimTelephonyManager;

    invoke-virtual {v2, v4}, Landroid/telephony/MSimTelephonyManager;->hasIccCard(I)Z

    move-result v2

    if-eqz v2, :cond_c

    iget-object v2, p0, Lcom/android/settings/multisimsettings/MultiSimSettings;->mSubscriptionManager:Lcom/codeaurora/telephony/msim/SubscriptionManager;

    invoke-virtual {v2, v4}, Lcom/codeaurora/telephony/msim/SubscriptionManager;->isSubActive(I)Z

    move-result v2

    if-nez v2, :cond_d

    :cond_c
    iget-object v2, p0, Lcom/android/settings/multisimsettings/MultiSimSettings;->mMSimTelephonyManager:Landroid/telephony/MSimTelephonyManager;

    invoke-virtual {v2, v3}, Landroid/telephony/MSimTelephonyManager;->hasIccCard(I)Z

    move-result v2

    if-eqz v2, :cond_e

    iget-object v2, p0, Lcom/android/settings/multisimsettings/MultiSimSettings;->mSubscriptionManager:Lcom/codeaurora/telephony/msim/SubscriptionManager;

    invoke-virtual {v2, v3}, Lcom/codeaurora/telephony/msim/SubscriptionManager;->isSubActive(I)Z

    move-result v2

    if-eqz v2, :cond_e

    .line 185
    :cond_d
    const-string v2, "MultiSimSettings"

    const-string v5, "updateSubstatus(), one sim which is active -> disable both"

    invoke-static {v2, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 187
    sget-object v2, Lcom/android/settings/multisimsettings/MultiSimSettings;->mSimOneEnabler:Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;

    invoke-virtual {v2, v4}, Landroid/preference/Preference;->setEnabled(Z)V

    .line 188
    sget-object v2, Lcom/android/settings/multisimsettings/MultiSimSettings;->mSimTwoEnabler:Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;

    invoke-virtual {v2, v4}, Landroid/preference/Preference;->setEnabled(Z)V

    goto/16 :goto_5

    .line 190
    :cond_e
    const-string v2, "MultiSimSettings"

    const-string v5, "updateSubstatus(), one sim which is not active -> disable other sim"

    invoke-static {v2, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 191
    sget-object v2, Lcom/android/settings/multisimsettings/MultiSimSettings;->mSimOneEnabler:Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;

    iget-object v5, p0, Lcom/android/settings/multisimsettings/MultiSimSettings;->mMSimTelephonyManager:Landroid/telephony/MSimTelephonyManager;

    invoke-virtual {v5, v4}, Landroid/telephony/MSimTelephonyManager;->hasIccCard(I)Z

    move-result v5

    invoke-virtual {v2, v5}, Landroid/preference/Preference;->setEnabled(Z)V

    .line 192
    sget-object v2, Lcom/android/settings/multisimsettings/MultiSimSettings;->mSimTwoEnabler:Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;

    iget-object v5, p0, Lcom/android/settings/multisimsettings/MultiSimSettings;->mMSimTelephonyManager:Landroid/telephony/MSimTelephonyManager;

    invoke-virtual {v5, v3}, Landroid/telephony/MSimTelephonyManager;->hasIccCard(I)Z

    move-result v5

    invoke-virtual {v2, v5}, Landroid/preference/Preference;->setEnabled(Z)V

    goto/16 :goto_5

    .line 167
    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    .line 241
    invoke-super {p0, p1}, Landroid/preference/PreferenceActivity;->onCreate(Landroid/os/Bundle;)V

    .line 243
    const v0, 0x7f05001d

    invoke-virtual {p0, v0}, Landroid/preference/PreferenceActivity;->addPreferencesFromResource(I)V

    .line 244
    invoke-direct {p0}, Lcom/android/settings/multisimsettings/MultiSimSettings;->initPreferences()V

    .line 245
    invoke-direct {p0}, Lcom/android/settings/multisimsettings/MultiSimSettings;->initSIMEnalber()V

    .line 246
    invoke-direct {p0}, Lcom/android/settings/multisimsettings/MultiSimSettings;->updateSubstatus()V

    .line 247
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    iput-object v0, p0, Lcom/android/settings/multisimsettings/MultiSimSettings;->mIntentFilter:Landroid/content/IntentFilter;

    .line 248
    iget-object v0, p0, Lcom/android/settings/multisimsettings/MultiSimSettings;->mIntentFilter:Landroid/content/IntentFilter;

    const-string v1, "android.intent.action.SIM_STATE_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 249
    return-void
.end method

.method protected onDestroy()V
    .locals 2

    .prologue
    const/4 v1, 0x2

    .line 404
    iget-object v0, p0, Lcom/android/settings/multisimsettings/MultiSimSettings;->mHandler:Landroid/os/Handler;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 405
    iget-object v0, p0, Lcom/android/settings/multisimsettings/MultiSimSettings;->mHandler:Landroid/os/Handler;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 407
    :cond_0
    invoke-super {p0}, Landroid/preference/PreferenceActivity;->onDestroy()V

    .line 408
    iget-object v0, p0, Lcom/android/settings/multisimsettings/MultiSimSettings;->mSimEnablerProgressDialog:Landroid/app/ProgressDialog;

    if-eqz v0, :cond_1

    .line 409
    iget-object v0, p0, Lcom/android/settings/multisimsettings/MultiSimSettings;->mSimEnablerProgressDialog:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    .line 411
    :cond_1
    return-void
.end method

.method public onNavigateUp()Z
    .locals 1

    .prologue
    .line 370
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    .line 371
    const/4 v0, 0x1

    return v0
.end method

.method protected onPause()V
    .locals 1

    .prologue
    .line 349
    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    .line 350
    iget-object v0, p0, Lcom/android/settings/multisimsettings/MultiSimSettings;->mIntentReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v0}, Landroid/content/ContextWrapper;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 351
    invoke-virtual {p0}, Lcom/android/settings/multisimsettings/MultiSimSettings;->unregisterPreferredSimListener()V

    .line 352
    invoke-direct {p0}, Lcom/android/settings/multisimsettings/MultiSimSettings;->unregisterPhoneStateListener()V

    .line 353
    sget-object v0, Lcom/android/settings/multisimsettings/MultiSimSettings;->mSimOneEnabler:Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;

    invoke-virtual {v0}, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->pause()V

    .line 354
    sget-object v0, Lcom/android/settings/multisimsettings/MultiSimSettings;->mSimTwoEnabler:Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;

    invoke-virtual {v0}, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->pause()V

    .line 355
    iget-object v0, p0, Lcom/android/settings/multisimsettings/MultiSimSettings;->mSimSwitch:Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;

    invoke-virtual {v0}, Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;->pause()V

    .line 356
    return-void
.end method

.method protected onResume()V
    .locals 2

    .prologue
    .line 337
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 339
    iget-object v0, p0, Lcom/android/settings/multisimsettings/MultiSimSettings;->mIntentReceiver:Landroid/content/BroadcastReceiver;

    iget-object v1, p0, Lcom/android/settings/multisimsettings/MultiSimSettings;->mIntentFilter:Landroid/content/IntentFilter;

    invoke-virtual {p0, v0, v1}, Landroid/content/ContextWrapper;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 340
    invoke-virtual {p0}, Lcom/android/settings/multisimsettings/MultiSimSettings;->registerPreferredSimListener()V

    .line 341
    invoke-virtual {p0}, Lcom/android/settings/multisimsettings/MultiSimSettings;->registerPhoneStateListener()V

    .line 342
    sget-object v0, Lcom/android/settings/multisimsettings/MultiSimSettings;->mSimOneEnabler:Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;

    invoke-virtual {v0}, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->resume()V

    .line 343
    sget-object v0, Lcom/android/settings/multisimsettings/MultiSimSettings;->mSimTwoEnabler:Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;

    invoke-virtual {v0}, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->resume()V

    .line 344
    iget-object v0, p0, Lcom/android/settings/multisimsettings/MultiSimSettings;->mSimSwitch:Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;

    invoke-virtual {v0}, Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;->resume()V

    .line 345
    return-void
.end method

.method protected onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 0
    .param p1, "outState"    # Landroid/os/Bundle;

    .prologue
    .line 361
    invoke-direct {p0}, Lcom/android/settings/multisimsettings/MultiSimSettings;->dismissProgressDialog()V

    .line 364
    invoke-super {p0, p1}, Landroid/preference/PreferenceActivity;->onSaveInstanceState(Landroid/os/Bundle;)V

    .line 365
    return-void
.end method

.method protected registerPhoneStateListener()V
    .locals 5

    .prologue
    .line 262
    const-string v2, "MultiSimSettings"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "registerPhoneStateListener(), mMSimTelephonyManager="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/android/settings/multisimsettings/MultiSimSettings;->mMSimTelephonyManager:Landroid/telephony/MSimTelephonyManager;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", mMSimPhoneStateListener="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/android/settings/multisimsettings/MultiSimSettings;->mMSimPhoneStateListener:[Landroid/telephony/PhoneStateListener;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", mCallState="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/android/settings/multisimsettings/MultiSimSettings;->mCallState:[I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 265
    iget-object v2, p0, Lcom/android/settings/multisimsettings/MultiSimSettings;->mMSimTelephonyManager:Landroid/telephony/MSimTelephonyManager;

    if-eqz v2, :cond_0

    iget-object v2, p0, Lcom/android/settings/multisimsettings/MultiSimSettings;->mMSimPhoneStateListener:[Landroid/telephony/PhoneStateListener;

    if-nez v2, :cond_0

    .line 267
    iget-object v2, p0, Lcom/android/settings/multisimsettings/MultiSimSettings;->mMSimTelephonyManager:Landroid/telephony/MSimTelephonyManager;

    invoke-virtual {v2}, Landroid/telephony/MSimTelephonyManager;->getPhoneCount()I

    move-result v1

    .line 268
    .local v1, "numPhones":I
    new-array v2, v1, [Landroid/telephony/PhoneStateListener;

    iput-object v2, p0, Lcom/android/settings/multisimsettings/MultiSimSettings;->mMSimPhoneStateListener:[Landroid/telephony/PhoneStateListener;

    .line 269
    new-array v2, v1, [I

    iput-object v2, p0, Lcom/android/settings/multisimsettings/MultiSimSettings;->mCallState:[I

    .line 270
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    if-ge v0, v1, :cond_0

    .line 271
    iget-object v2, p0, Lcom/android/settings/multisimsettings/MultiSimSettings;->mMSimPhoneStateListener:[Landroid/telephony/PhoneStateListener;

    invoke-direct {p0, v0}, Lcom/android/settings/multisimsettings/MultiSimSettings;->getPhoneStateListener(I)Landroid/telephony/PhoneStateListener;

    move-result-object v3

    aput-object v3, v2, v0

    .line 272
    iget-object v2, p0, Lcom/android/settings/multisimsettings/MultiSimSettings;->mMSimTelephonyManager:Landroid/telephony/MSimTelephonyManager;

    iget-object v3, p0, Lcom/android/settings/multisimsettings/MultiSimSettings;->mMSimPhoneStateListener:[Landroid/telephony/PhoneStateListener;

    aget-object v3, v3, v0

    const/16 v4, 0x20

    invoke-virtual {v2, v3, v4}, Landroid/telephony/MSimTelephonyManager;->listen(Landroid/telephony/PhoneStateListener;I)V

    .line 270
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 276
    .end local v0    # "i":I
    .end local v1    # "numPhones":I
    :cond_0
    return-void
.end method

.method protected registerPreferredSimListener()V
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 311
    const-string v0, "MultiSimSettings"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "registerPreferredSimListener, observer = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/android/settings/multisimsettings/MultiSimSettings;->mPreferredSimSettObserver:Landroid/database/ContentObserver;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 312
    iget-object v0, p0, Lcom/android/settings/multisimsettings/MultiSimSettings;->mPreferredSimSettObserver:Landroid/database/ContentObserver;

    if-nez v0, :cond_0

    .line 313
    new-instance v0, Lcom/android/settings/multisimsettings/MultiSimSettings$4;

    new-instance v1, Landroid/os/Handler;

    invoke-direct {v1}, Landroid/os/Handler;-><init>()V

    invoke-direct {v0, p0, v1}, Lcom/android/settings/multisimsettings/MultiSimSettings$4;-><init>(Lcom/android/settings/multisimsettings/MultiSimSettings;Landroid/os/Handler;)V

    iput-object v0, p0, Lcom/android/settings/multisimsettings/MultiSimSettings;->mPreferredSimSettObserver:Landroid/database/ContentObserver;

    .line 320
    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "multi_sim_voice_prompt"

    invoke-static {v1}, Landroid/provider/Settings$Global;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    iget-object v2, p0, Lcom/android/settings/multisimsettings/MultiSimSettings;->mPreferredSimSettObserver:Landroid/database/ContentObserver;

    invoke-virtual {v0, v1, v3, v2}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 322
    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "multi_sim_voice_call"

    invoke-static {v1}, Landroid/provider/Settings$Global;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    iget-object v2, p0, Lcom/android/settings/multisimsettings/MultiSimSettings;->mPreferredSimSettObserver:Landroid/database/ContentObserver;

    invoke-virtual {v0, v1, v3, v2}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 325
    :cond_0
    return-void
.end method

.method protected unregisterPreferredSimListener()V
    .locals 3

    .prologue
    .line 328
    const-string v0, "MultiSimSettings"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "unregisterPreferredSimListener, observer = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/android/settings/multisimsettings/MultiSimSettings;->mPreferredSimSettObserver:Landroid/database/ContentObserver;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 329
    iget-object v0, p0, Lcom/android/settings/multisimsettings/MultiSimSettings;->mPreferredSimSettObserver:Landroid/database/ContentObserver;

    if-eqz v0, :cond_0

    .line 330
    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object v1, p0, Lcom/android/settings/multisimsettings/MultiSimSettings;->mPreferredSimSettObserver:Landroid/database/ContentObserver;

    invoke-virtual {v0, v1}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V

    .line 331
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/settings/multisimsettings/MultiSimSettings;->mPreferredSimSettObserver:Landroid/database/ContentObserver;

    .line 333
    :cond_0
    return-void
.end method
