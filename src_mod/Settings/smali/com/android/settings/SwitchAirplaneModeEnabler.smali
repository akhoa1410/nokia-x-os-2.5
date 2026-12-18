.class public Lcom/android/settings/SwitchAirplaneModeEnabler;
.super Ljava/lang/Object;
.source "SwitchAirplaneModeEnabler.java"

# interfaces
.implements Landroid/preference/Preference$OnPreferenceChangeListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/settings/SwitchAirplaneModeEnabler$RadioInfoPhoneStateListener;
    }
.end annotation


# instance fields
.field private mAirplaneModeObserver:Landroid/database/ContentObserver;

.field private final mCheckBoxPref:Landroid/preference/SwitchPreference;

.field private final mContext:Landroid/content/Context;

.field private mMSimTM:Landroid/telephony/MSimTelephonyManager;

.field private mPhoneStateListener:[Landroid/telephony/PhoneStateListener;

.field private mRadioOff:[Z

.field private mServiceState:[I

.field private mTM:Landroid/telephony/TelephonyManager;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/preference/SwitchPreference;)V
    .locals 6
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "airplaneModeCheckBoxPreference"    # Landroid/preference/SwitchPreference;

    .prologue
    const/4 v3, 0x0

    const/4 v2, 0x2

    const/4 v5, 0x1

    const/4 v4, 0x0

    .line 105
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 53
    invoke-static {}, Landroid/telephony/MSimTelephonyManager;->getDefault()Landroid/telephony/MSimTelephonyManager;

    move-result-object v1

    invoke-virtual {v1}, Landroid/telephony/MSimTelephonyManager;->getPhoneCount()I

    move-result v1

    new-array v1, v1, [Landroid/telephony/PhoneStateListener;

    iput-object v1, p0, Lcom/android/settings/SwitchAirplaneModeEnabler;->mPhoneStateListener:[Landroid/telephony/PhoneStateListener;

    .line 55
    new-array v1, v2, [Z

    fill-array-data v1, :array_0

    iput-object v1, p0, Lcom/android/settings/SwitchAirplaneModeEnabler;->mRadioOff:[Z

    .line 57
    new-array v1, v2, [I

    fill-array-data v1, :array_1

    iput-object v1, p0, Lcom/android/settings/SwitchAirplaneModeEnabler;->mServiceState:[I

    .line 59
    iput-object v3, p0, Lcom/android/settings/SwitchAirplaneModeEnabler;->mMSimTM:Landroid/telephony/MSimTelephonyManager;

    .line 60
    iput-object v3, p0, Lcom/android/settings/SwitchAirplaneModeEnabler;->mTM:Landroid/telephony/TelephonyManager;

    .line 98
    new-instance v1, Lcom/android/settings/SwitchAirplaneModeEnabler$1;

    new-instance v2, Landroid/os/Handler;

    invoke-direct {v2}, Landroid/os/Handler;-><init>()V

    invoke-direct {v1, p0, v2}, Lcom/android/settings/SwitchAirplaneModeEnabler$1;-><init>(Lcom/android/settings/SwitchAirplaneModeEnabler;Landroid/os/Handler;)V

    iput-object v1, p0, Lcom/android/settings/SwitchAirplaneModeEnabler;->mAirplaneModeObserver:Landroid/database/ContentObserver;

    .line 106
    const-string v1, "SwitchAirplaneModeEnabler"

    const-string v2, "SwitchAirplaneModeEnabler creation"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 107
    iput-object p1, p0, Lcom/android/settings/SwitchAirplaneModeEnabler;->mContext:Landroid/content/Context;

    .line 108
    iput-object p2, p0, Lcom/android/settings/SwitchAirplaneModeEnabler;->mCheckBoxPref:Landroid/preference/SwitchPreference;

    .line 109
    invoke-virtual {p2, v4}, Landroid/preference/Preference;->setPersistent(Z)V

    .line 110
    invoke-static {}, Landroid/telephony/MSimTelephonyManager;->getDefault()Landroid/telephony/MSimTelephonyManager;

    move-result-object v1

    invoke-virtual {v1}, Landroid/telephony/MSimTelephonyManager;->isMultiSimEnabled()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 111
    const-string v1, "SwitchAirplaneModeEnabler"

    const-string v2, "SwitchAirplaneModeEnabler->isMultiSimEnabled: true"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 112
    const-string v1, "phone_msim"

    invoke-virtual {p1, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/telephony/MSimTelephonyManager;

    iput-object v1, p0, Lcom/android/settings/SwitchAirplaneModeEnabler;->mMSimTM:Landroid/telephony/MSimTelephonyManager;

    .line 117
    :goto_0
    const-string v1, "SwitchAirplaneModeEnabler"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "SwitchAirplaneModeEnabler->getPhoneCount: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Landroid/telephony/MSimTelephonyManager;->getDefault()Landroid/telephony/MSimTelephonyManager;

    move-result-object v3

    invoke-virtual {v3}, Landroid/telephony/MSimTelephonyManager;->getPhoneCount()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 118
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1
    invoke-static {}, Landroid/telephony/MSimTelephonyManager;->getDefault()Landroid/telephony/MSimTelephonyManager;

    move-result-object v1

    invoke-virtual {v1}, Landroid/telephony/MSimTelephonyManager;->getPhoneCount()I

    move-result v1

    if-ge v0, v1, :cond_2

    .line 119
    iget-object v1, p0, Lcom/android/settings/SwitchAirplaneModeEnabler;->mRadioOff:[Z

    aput-boolean v4, v1, v0

    .line 120
    iget-object v1, p0, Lcom/android/settings/SwitchAirplaneModeEnabler;->mPhoneStateListener:[Landroid/telephony/PhoneStateListener;

    new-instance v2, Lcom/android/settings/SwitchAirplaneModeEnabler$RadioInfoPhoneStateListener;

    invoke-direct {v2, p0, v0}, Lcom/android/settings/SwitchAirplaneModeEnabler$RadioInfoPhoneStateListener;-><init>(Lcom/android/settings/SwitchAirplaneModeEnabler;I)V

    aput-object v2, v1, v0

    .line 121
    invoke-static {}, Landroid/telephony/MSimTelephonyManager;->getDefault()Landroid/telephony/MSimTelephonyManager;

    move-result-object v1

    invoke-virtual {v1}, Landroid/telephony/MSimTelephonyManager;->isMultiSimEnabled()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 122
    iget-object v1, p0, Lcom/android/settings/SwitchAirplaneModeEnabler;->mMSimTM:Landroid/telephony/MSimTelephonyManager;

    iget-object v2, p0, Lcom/android/settings/SwitchAirplaneModeEnabler;->mPhoneStateListener:[Landroid/telephony/PhoneStateListener;

    aget-object v2, v2, v0

    invoke-virtual {v1, v2, v5}, Landroid/telephony/MSimTelephonyManager;->listen(Landroid/telephony/PhoneStateListener;I)V

    .line 118
    :goto_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 114
    .end local v0    # "i":I
    :cond_0
    const-string v1, "SwitchAirplaneModeEnabler"

    const-string v2, "SwitchAirplaneModeEnabler->isMultiSimEnabled: false"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 115
    const-string v1, "phone"

    invoke-virtual {p1, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/telephony/TelephonyManager;

    iput-object v1, p0, Lcom/android/settings/SwitchAirplaneModeEnabler;->mTM:Landroid/telephony/TelephonyManager;

    goto :goto_0

    .line 124
    .restart local v0    # "i":I
    :cond_1
    iget-object v1, p0, Lcom/android/settings/SwitchAirplaneModeEnabler;->mTM:Landroid/telephony/TelephonyManager;

    iget-object v2, p0, Lcom/android/settings/SwitchAirplaneModeEnabler;->mPhoneStateListener:[Landroid/telephony/PhoneStateListener;

    aget-object v2, v2, v0

    invoke-virtual {v1, v2, v5}, Landroid/telephony/TelephonyManager;->listen(Landroid/telephony/PhoneStateListener;I)V

    goto :goto_2

    .line 129
    :cond_2
    return-void

    .line 55
    nop

    :array_0
    .array-data 1
        0x0t
        0x0t
    .end array-data

    .line 57
    nop

    :array_1
    .array-data 4
        0x3
        0x3
    .end array-data
.end method

.method static synthetic access$000(Lcom/android/settings/SwitchAirplaneModeEnabler;)[I
    .locals 1
    .param p0, "x0"    # Lcom/android/settings/SwitchAirplaneModeEnabler;

    .prologue
    .line 43
    iget-object v0, p0, Lcom/android/settings/SwitchAirplaneModeEnabler;->mServiceState:[I

    return-object v0
.end method

.method static synthetic access$100(Lcom/android/settings/SwitchAirplaneModeEnabler;)[Z
    .locals 1
    .param p0, "x0"    # Lcom/android/settings/SwitchAirplaneModeEnabler;

    .prologue
    .line 43
    iget-object v0, p0, Lcom/android/settings/SwitchAirplaneModeEnabler;->mRadioOff:[Z

    return-object v0
.end method

.method static synthetic access$200(Lcom/android/settings/SwitchAirplaneModeEnabler;)Landroid/content/Context;
    .locals 1
    .param p0, "x0"    # Lcom/android/settings/SwitchAirplaneModeEnabler;

    .prologue
    .line 43
    iget-object v0, p0, Lcom/android/settings/SwitchAirplaneModeEnabler;->mContext:Landroid/content/Context;

    return-object v0
.end method

.method static synthetic access$300(Lcom/android/settings/SwitchAirplaneModeEnabler;)Z
    .locals 1
    .param p0, "x0"    # Lcom/android/settings/SwitchAirplaneModeEnabler;

    .prologue
    .line 43
    invoke-direct {p0}, Lcom/android/settings/SwitchAirplaneModeEnabler;->isAllRadioOff()Z

    move-result v0

    return v0
.end method

.method static synthetic access$400(Lcom/android/settings/SwitchAirplaneModeEnabler;)Landroid/preference/SwitchPreference;
    .locals 1
    .param p0, "x0"    # Lcom/android/settings/SwitchAirplaneModeEnabler;

    .prologue
    .line 43
    iget-object v0, p0, Lcom/android/settings/SwitchAirplaneModeEnabler;->mCheckBoxPref:Landroid/preference/SwitchPreference;

    return-object v0
.end method

.method static synthetic access$500(Lcom/android/settings/SwitchAirplaneModeEnabler;)V
    .locals 0
    .param p0, "x0"    # Lcom/android/settings/SwitchAirplaneModeEnabler;

    .prologue
    .line 43
    invoke-direct {p0}, Lcom/android/settings/SwitchAirplaneModeEnabler;->resetRadioOff()V

    return-void
.end method

.method static synthetic access$600(Lcom/android/settings/SwitchAirplaneModeEnabler;)V
    .locals 0
    .param p0, "x0"    # Lcom/android/settings/SwitchAirplaneModeEnabler;

    .prologue
    .line 43
    invoke-direct {p0}, Lcom/android/settings/SwitchAirplaneModeEnabler;->onAirplaneModeChanged()V

    return-void
.end method

.method public static isAirplaneModeOn(Landroid/content/Context;)Z
    .locals 4
    .param p0, "context"    # Landroid/content/Context;

    .prologue
    .line 167
    invoke-static {}, Lcom/codeaurora/telephony/msim/MSimPhoneFactory;->getAirplaneMode()Z

    move-result v0

    .line 168
    .local v0, "airplaneModeOn":Z
    const-string v1, "SwitchAirplaneModeEnabler"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "isAirplaneModeOn == "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 169
    return v0
.end method

.method private isAllRadioOff()Z
    .locals 2

    .prologue
    .line 224
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    invoke-static {}, Landroid/telephony/MSimTelephonyManager;->getDefault()Landroid/telephony/MSimTelephonyManager;

    move-result-object v1

    invoke-virtual {v1}, Landroid/telephony/MSimTelephonyManager;->getPhoneCount()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 225
    iget-object v1, p0, Lcom/android/settings/SwitchAirplaneModeEnabler;->mRadioOff:[Z

    aget-boolean v1, v1, v0

    if-nez v1, :cond_0

    .line 226
    const/4 v1, 0x0

    .line 228
    :goto_1
    return v1

    .line 224
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 228
    :cond_1
    const/4 v1, 0x1

    goto :goto_1
.end method

.method private onAirplaneModeChanged()V
    .locals 2

    .prologue
    .line 196
    const-string v0, "SwitchAirplaneModeEnabler"

    const-string v1, "onAirplaneModeChanged()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 197
    iget-object v0, p0, Lcom/android/settings/SwitchAirplaneModeEnabler;->mCheckBoxPref:Landroid/preference/SwitchPreference;

    iget-object v1, p0, Lcom/android/settings/SwitchAirplaneModeEnabler;->mContext:Landroid/content/Context;

    invoke-static {v1}, Lcom/android/settings/SwitchAirplaneModeEnabler;->isAirplaneModeOn(Landroid/content/Context;)Z

    move-result v1

    invoke-virtual {v0, v1}, Landroid/preference/TwoStatePreference;->setChecked(Z)V

    .line 198
    return-void
.end method

.method private resetRadioOff()V
    .locals 3

    .prologue
    .line 232
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    invoke-static {}, Landroid/telephony/MSimTelephonyManager;->getDefault()Landroid/telephony/MSimTelephonyManager;

    move-result-object v1

    invoke-virtual {v1}, Landroid/telephony/MSimTelephonyManager;->getPhoneCount()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 233
    iget-object v1, p0, Lcom/android/settings/SwitchAirplaneModeEnabler;->mRadioOff:[Z

    const/4 v2, 0x0

    aput-boolean v2, v1, v0

    .line 232
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 235
    :cond_0
    return-void
.end method

.method private setAirplaneModeOn(Z)V
    .locals 4
    .param p1, "enabling"    # Z

    .prologue
    .line 173
    const-string v1, "SwitchAirplaneModeEnabler"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "setAirplaneModeOn("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ")"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 175
    invoke-static {p1}, Lcom/codeaurora/telephony/msim/MSimPhoneFactory;->setAirplaneMode(Z)V

    .line 177
    iget-object v1, p0, Lcom/android/settings/SwitchAirplaneModeEnabler;->mCheckBoxPref:Landroid/preference/SwitchPreference;

    invoke-virtual {v1, p1}, Landroid/preference/TwoStatePreference;->setChecked(Z)V

    .line 178
    iget-object v1, p0, Lcom/android/settings/SwitchAirplaneModeEnabler;->mCheckBoxPref:Landroid/preference/SwitchPreference;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/preference/Preference;->setEnabled(Z)V

    .line 181
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.AIRPLANE_MODE"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 182
    .local v0, "intent":Landroid/content/Intent;
    const-string v1, "state"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 183
    iget-object v1, p0, Lcom/android/settings/SwitchAirplaneModeEnabler;->mContext:Landroid/content/Context;

    sget-object v2, Landroid/os/UserHandle;->ALL:Landroid/os/UserHandle;

    invoke-virtual {v1, v0, v2}, Landroid/content/Context;->sendBroadcastAsUser(Landroid/content/Intent;Landroid/os/UserHandle;)V

    .line 185
    return-void
.end method


# virtual methods
.method public onPreferenceChange(Landroid/preference/Preference;Ljava/lang/Object;)Z
    .locals 1
    .param p1, "preference"    # Landroid/preference/Preference;
    .param p2, "newValue"    # Ljava/lang/Object;

    .prologue
    .line 204
    const-string v0, "ril.cdma.inecmmode"

    invoke-static {v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 210
    .end local p2    # "newValue":Ljava/lang/Object;
    :goto_0
    const/4 v0, 0x1

    return v0

    .line 208
    .restart local p2    # "newValue":Ljava/lang/Object;
    :cond_0
    check-cast p2, Ljava/lang/Boolean;

    .end local p2    # "newValue":Ljava/lang/Object;
    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    invoke-direct {p0, v0}, Lcom/android/settings/SwitchAirplaneModeEnabler;->setAirplaneModeOn(Z)V

    goto :goto_0
.end method

.method public pause()V
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 155
    iget-object v1, p0, Lcom/android/settings/SwitchAirplaneModeEnabler;->mCheckBoxPref:Landroid/preference/SwitchPreference;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/preference/Preference;->setOnPreferenceChangeListener(Landroid/preference/Preference$OnPreferenceChangeListener;)V

    .line 156
    iget-object v1, p0, Lcom/android/settings/SwitchAirplaneModeEnabler;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    iget-object v2, p0, Lcom/android/settings/SwitchAirplaneModeEnabler;->mAirplaneModeObserver:Landroid/database/ContentObserver;

    invoke-virtual {v1, v2}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V

    .line 157
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    invoke-static {}, Landroid/telephony/MSimTelephonyManager;->getDefault()Landroid/telephony/MSimTelephonyManager;

    move-result-object v1

    invoke-virtual {v1}, Landroid/telephony/MSimTelephonyManager;->getPhoneCount()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 158
    invoke-static {}, Landroid/telephony/MSimTelephonyManager;->getDefault()Landroid/telephony/MSimTelephonyManager;

    move-result-object v1

    invoke-virtual {v1}, Landroid/telephony/MSimTelephonyManager;->isMultiSimEnabled()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 159
    iget-object v1, p0, Lcom/android/settings/SwitchAirplaneModeEnabler;->mMSimTM:Landroid/telephony/MSimTelephonyManager;

    iget-object v2, p0, Lcom/android/settings/SwitchAirplaneModeEnabler;->mPhoneStateListener:[Landroid/telephony/PhoneStateListener;

    aget-object v2, v2, v0

    invoke-virtual {v1, v2, v3}, Landroid/telephony/MSimTelephonyManager;->listen(Landroid/telephony/PhoneStateListener;I)V

    .line 157
    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 161
    :cond_0
    iget-object v1, p0, Lcom/android/settings/SwitchAirplaneModeEnabler;->mTM:Landroid/telephony/TelephonyManager;

    iget-object v2, p0, Lcom/android/settings/SwitchAirplaneModeEnabler;->mPhoneStateListener:[Landroid/telephony/PhoneStateListener;

    aget-object v2, v2, v0

    invoke-virtual {v1, v2, v3}, Landroid/telephony/TelephonyManager;->listen(Landroid/telephony/PhoneStateListener;I)V

    goto :goto_1

    .line 164
    :cond_1
    return-void
.end method

.method public resume()V
    .locals 5

    .prologue
    const/4 v4, 0x1

    .line 132
    iget-object v1, p0, Lcom/android/settings/SwitchAirplaneModeEnabler;->mCheckBoxPref:Landroid/preference/SwitchPreference;

    iget-object v2, p0, Lcom/android/settings/SwitchAirplaneModeEnabler;->mContext:Landroid/content/Context;

    invoke-static {v2}, Lcom/android/settings/SwitchAirplaneModeEnabler;->isAirplaneModeOn(Landroid/content/Context;)Z

    move-result v2

    invoke-virtual {v1, v2}, Landroid/preference/TwoStatePreference;->setChecked(Z)V

    .line 133
    iget-object v1, p0, Lcom/android/settings/SwitchAirplaneModeEnabler;->mContext:Landroid/content/Context;

    invoke-static {v1}, Lcom/android/settings/SwitchAirplaneModeEnabler;->isAirplaneModeOn(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 134
    invoke-direct {p0}, Lcom/android/settings/SwitchAirplaneModeEnabler;->isAllRadioOff()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 135
    iget-object v1, p0, Lcom/android/settings/SwitchAirplaneModeEnabler;->mCheckBoxPref:Landroid/preference/SwitchPreference;

    invoke-virtual {v1, v4}, Landroid/preference/Preference;->setEnabled(Z)V

    .line 136
    invoke-direct {p0}, Lcom/android/settings/SwitchAirplaneModeEnabler;->resetRadioOff()V

    .line 141
    :cond_0
    :goto_0
    iget-object v1, p0, Lcom/android/settings/SwitchAirplaneModeEnabler;->mCheckBoxPref:Landroid/preference/SwitchPreference;

    invoke-virtual {v1, p0}, Landroid/preference/Preference;->setOnPreferenceChangeListener(Landroid/preference/Preference$OnPreferenceChangeListener;)V

    .line 142
    iget-object v1, p0, Lcom/android/settings/SwitchAirplaneModeEnabler;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v2, "airplane_mode_on"

    invoke-static {v2}, Landroid/provider/Settings$Global;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    iget-object v3, p0, Lcom/android/settings/SwitchAirplaneModeEnabler;->mAirplaneModeObserver:Landroid/database/ContentObserver;

    invoke-virtual {v1, v2, v4, v3}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 145
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1
    invoke-static {}, Landroid/telephony/MSimTelephonyManager;->getDefault()Landroid/telephony/MSimTelephonyManager;

    move-result-object v1

    invoke-virtual {v1}, Landroid/telephony/MSimTelephonyManager;->getPhoneCount()I

    move-result v1

    if-ge v0, v1, :cond_3

    .line 146
    invoke-static {}, Landroid/telephony/MSimTelephonyManager;->getDefault()Landroid/telephony/MSimTelephonyManager;

    move-result-object v1

    invoke-virtual {v1}, Landroid/telephony/MSimTelephonyManager;->isMultiSimEnabled()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 147
    iget-object v1, p0, Lcom/android/settings/SwitchAirplaneModeEnabler;->mMSimTM:Landroid/telephony/MSimTelephonyManager;

    iget-object v2, p0, Lcom/android/settings/SwitchAirplaneModeEnabler;->mPhoneStateListener:[Landroid/telephony/PhoneStateListener;

    aget-object v2, v2, v0

    invoke-virtual {v1, v2, v4}, Landroid/telephony/MSimTelephonyManager;->listen(Landroid/telephony/PhoneStateListener;I)V

    .line 145
    :goto_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 139
    .end local v0    # "i":I
    :cond_1
    iget-object v1, p0, Lcom/android/settings/SwitchAirplaneModeEnabler;->mCheckBoxPref:Landroid/preference/SwitchPreference;

    invoke-virtual {v1, v4}, Landroid/preference/Preference;->setEnabled(Z)V

    goto :goto_0

    .line 149
    .restart local v0    # "i":I
    :cond_2
    iget-object v1, p0, Lcom/android/settings/SwitchAirplaneModeEnabler;->mTM:Landroid/telephony/TelephonyManager;

    iget-object v2, p0, Lcom/android/settings/SwitchAirplaneModeEnabler;->mPhoneStateListener:[Landroid/telephony/PhoneStateListener;

    aget-object v2, v2, v0

    invoke-virtual {v1, v2, v4}, Landroid/telephony/TelephonyManager;->listen(Landroid/telephony/PhoneStateListener;I)V

    goto :goto_2

    .line 152
    :cond_3
    return-void
.end method

.method public setAirplaneModeInECM(ZZ)V
    .locals 0
    .param p1, "isECMExit"    # Z
    .param p2, "isAirplaneModeOn"    # Z

    .prologue
    .line 214
    if-eqz p1, :cond_0

    .line 216
    invoke-direct {p0, p2}, Lcom/android/settings/SwitchAirplaneModeEnabler;->setAirplaneModeOn(Z)V

    .line 221
    :goto_0
    return-void

    .line 219
    :cond_0
    invoke-direct {p0}, Lcom/android/settings/SwitchAirplaneModeEnabler;->onAirplaneModeChanged()V

    goto :goto_0
.end method
