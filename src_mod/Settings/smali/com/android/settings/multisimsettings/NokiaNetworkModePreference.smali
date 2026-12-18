.class public Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;
.super Ljava/lang/Object;
.source "NokiaNetworkModePreference.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/settings/multisimsettings/NokiaNetworkModePreference$MyHandler;
    }
.end annotation


# instance fields
.field private mDisable2gSelection:Z

.field private mHandler:Lcom/android/settings/multisimsettings/NokiaNetworkModePreference$MyHandler;

.field private mPhoneSim1:Lcom/android/internal/telephony/Phone;

.field private mPhoneSim2:Lcom/android/internal/telephony/Phone;

.field private mSim1NetworkModeEntries:[Ljava/lang/CharSequence;

.field private mSim1NetworkModeEntryValues:[Ljava/lang/CharSequence;

.field private mSim1NetworkModeListener:Landroid/preference/Preference$OnPreferenceChangeListener;

.field private mSim1NetworkModePreference:Landroid/preference/ListPreference;

.field private mSim2NetworkModeEntries:[Ljava/lang/CharSequence;

.field private mSim2NetworkModeEntryValues:[Ljava/lang/CharSequence;

.field private mSim2NetworkModeListener:Landroid/preference/Preference$OnPreferenceChangeListener;

.field private mSim2NetworkModePreference:Landroid/preference/ListPreference;

.field private mUserNwTypeSim1:I

.field private mUserNwTypeSim2:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/preference/ListPreference;Landroid/preference/ListPreference;)V
    .locals 6
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "listPreference1"    # Landroid/preference/ListPreference;
    .param p3, "listPreference2"    # Landroid/preference/ListPreference;

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 58
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 43
    iput-boolean v2, p0, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;->mDisable2gSelection:Z

    .line 332
    new-instance v3, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference$1;

    invoke-direct {v3, p0}, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference$1;-><init>(Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;)V

    iput-object v3, p0, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;->mSim1NetworkModeListener:Landroid/preference/Preference$OnPreferenceChangeListener;

    .line 344
    new-instance v3, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference$2;

    invoke-direct {v3, p0}, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference$2;-><init>(Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;)V

    iput-object v3, p0, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;->mSim2NetworkModeListener:Landroid/preference/Preference$OnPreferenceChangeListener;

    .line 60
    iput-object p2, p0, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;->mSim1NetworkModePreference:Landroid/preference/ListPreference;

    .line 61
    invoke-virtual {p2}, Landroid/preference/ListPreference;->getEntries()[Ljava/lang/CharSequence;

    move-result-object v3

    iput-object v3, p0, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;->mSim1NetworkModeEntries:[Ljava/lang/CharSequence;

    .line 62
    invoke-virtual {p2}, Landroid/preference/ListPreference;->getEntryValues()[Ljava/lang/CharSequence;

    move-result-object v3

    iput-object v3, p0, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;->mSim1NetworkModeEntryValues:[Ljava/lang/CharSequence;

    .line 64
    iput-object p3, p0, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;->mSim2NetworkModePreference:Landroid/preference/ListPreference;

    .line 65
    invoke-virtual {p3}, Landroid/preference/ListPreference;->getEntries()[Ljava/lang/CharSequence;

    move-result-object v3

    iput-object v3, p0, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;->mSim2NetworkModeEntries:[Ljava/lang/CharSequence;

    .line 66
    invoke-virtual {p3}, Landroid/preference/ListPreference;->getEntryValues()[Ljava/lang/CharSequence;

    move-result-object v3

    iput-object v3, p0, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;->mSim2NetworkModeEntryValues:[Ljava/lang/CharSequence;

    .line 68
    new-instance v3, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference$MyHandler;

    const/4 v4, 0x0

    invoke-direct {v3, p0, v4}, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference$MyHandler;-><init>(Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;Lcom/android/settings/multisimsettings/NokiaNetworkModePreference$1;)V

    iput-object v3, p0, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;->mHandler:Lcom/android/settings/multisimsettings/NokiaNetworkModePreference$MyHandler;

    .line 70
    invoke-static {v2}, Lcom/codeaurora/telephony/msim/MSimPhoneFactory;->getPhone(I)Lcom/android/internal/telephony/Phone;

    move-result-object v3

    iput-object v3, p0, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;->mPhoneSim1:Lcom/android/internal/telephony/Phone;

    .line 71
    invoke-static {v1}, Lcom/codeaurora/telephony/msim/MSimPhoneFactory;->getPhone(I)Lcom/android/internal/telephony/Phone;

    move-result-object v3

    iput-object v3, p0, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;->mPhoneSim2:Lcom/android/internal/telephony/Phone;

    .line 73
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    const-string v4, "com.android.settings"

    const-string v5, "disable-2g-selection"

    invoke-static {v3, v4, v5}, Lcom/nokia/variantsettings/VariantSettings;->getString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 78
    .local v0, "setting":Ljava/lang/String;
    if-eqz v0, :cond_0

    const-string v3, "true"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    :goto_0
    iput-boolean v1, p0, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;->mDisable2gSelection:Z

    .line 79
    const-string v1, "NokiaNetworkModePreference"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Disable2gSelection = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 80
    return-void

    :cond_0
    move v1, v2

    .line 78
    goto :goto_0
.end method

.method static synthetic access$100(Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;II)V
    .locals 0
    .param p0, "x0"    # Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;
    .param p1, "x1"    # I
    .param p2, "x2"    # I

    .prologue
    .line 29
    invoke-direct {p0, p1, p2}, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;->updateNetworkModePreferenceSummary(II)V

    return-void
.end method

.method static synthetic access$200(Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;)Landroid/preference/ListPreference;
    .locals 1
    .param p0, "x0"    # Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;

    .prologue
    .line 29
    iget-object v0, p0, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;->mSim1NetworkModePreference:Landroid/preference/ListPreference;

    return-object v0
.end method

.method static synthetic access$300(Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;)Lcom/android/internal/telephony/Phone;
    .locals 1
    .param p0, "x0"    # Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;

    .prologue
    .line 29
    iget-object v0, p0, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;->mPhoneSim1:Lcom/android/internal/telephony/Phone;

    return-object v0
.end method

.method static synthetic access$400(Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;)Landroid/preference/ListPreference;
    .locals 1
    .param p0, "x0"    # Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;

    .prologue
    .line 29
    iget-object v0, p0, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;->mSim2NetworkModePreference:Landroid/preference/ListPreference;

    return-object v0
.end method

.method static synthetic access$500(Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;)Lcom/android/internal/telephony/Phone;
    .locals 1
    .param p0, "x0"    # Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;

    .prologue
    .line 29
    iget-object v0, p0, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;->mPhoneSim2:Lcom/android/internal/telephony/Phone;

    return-object v0
.end method

.method static synthetic access$600(Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;I)V
    .locals 0
    .param p0, "x0"    # Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;
    .param p1, "x1"    # I

    .prologue
    .line 29
    invoke-direct {p0, p1}, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;->updateSelectedListItem(I)V

    return-void
.end method

.method static synthetic access$700(Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;)I
    .locals 1
    .param p0, "x0"    # Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;

    .prologue
    .line 29
    iget v0, p0, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;->mUserNwTypeSim1:I

    return v0
.end method

.method static synthetic access$702(Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;I)I
    .locals 0
    .param p0, "x0"    # Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;
    .param p1, "x1"    # I

    .prologue
    .line 29
    iput p1, p0, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;->mUserNwTypeSim1:I

    return p1
.end method

.method static synthetic access$800(Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;)I
    .locals 1
    .param p0, "x0"    # Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;

    .prologue
    .line 29
    iget v0, p0, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;->mUserNwTypeSim2:I

    return v0
.end method

.method static synthetic access$802(Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;I)I
    .locals 0
    .param p0, "x0"    # Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;
    .param p1, "x1"    # I

    .prologue
    .line 29
    iput p1, p0, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;->mUserNwTypeSim2:I

    return p1
.end method

.method static synthetic access$900(Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;II)V
    .locals 0
    .param p0, "x0"    # Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;
    .param p1, "x1"    # I
    .param p2, "x2"    # I

    .prologue
    .line 29
    invoke-direct {p0, p1, p2}, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;->setNetworkMode(II)V

    return-void
.end method

.method private getPreferredNetworkMode(I)I
    .locals 5
    .param p1, "mSubscription"    # I

    .prologue
    .line 422
    const/4 v0, 0x0

    .line 424
    .local v0, "nwMode":I
    if-nez p1, :cond_0

    .line 425
    :try_start_0
    iget-object v2, p0, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;->mPhoneSim1:Lcom/android/internal/telephony/Phone;

    invoke-interface {v2}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const-string v3, "preferred_network_mode"

    invoke-static {v2, v3, p1}, Landroid/telephony/MSimTelephonyManager;->getIntAtIndex(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    .line 439
    :goto_0
    return v0

    .line 430
    :cond_0
    iget-object v2, p0, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;->mPhoneSim2:Lcom/android/internal/telephony/Phone;

    invoke-interface {v2}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const-string v3, "preferred_network_mode"

    invoke-static {v2, v3, p1}, Landroid/telephony/MSimTelephonyManager;->getIntAtIndex(Landroid/content/ContentResolver;Ljava/lang/String;I)I
    :try_end_0
    .catch Landroid/provider/Settings$SettingNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    move-result v0

    goto :goto_0

    .line 435
    :catch_0
    move-exception v1

    .line 436
    .local v1, "snfe":Landroid/provider/Settings$SettingNotFoundException;
    const-string v2, "NokiaNetworkModePreference"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getPreferredNetworkMode: subscription = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 437
    const-string v2, "NokiaNetworkModePreference"

    const-string v3, "getPreferredNetworkMode: PREFERRED_NETWORK_MODE is not found!!!"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0
.end method

.method private hide2gSelection(Landroid/preference/ListPreference;)V
    .locals 16
    .param p1, "list"    # Landroid/preference/ListPreference;

    .prologue
    .line 87
    invoke-virtual/range {p1 .. p1}, Landroid/preference/ListPreference;->getEntries()[Ljava/lang/CharSequence;

    move-result-object v2

    .line 88
    .local v2, "currentEntries":[Ljava/lang/CharSequence;
    invoke-virtual/range {p1 .. p1}, Landroid/preference/ListPreference;->getEntryValues()[Ljava/lang/CharSequence;

    move-result-object v3

    .line 89
    .local v3, "currentEntryValues":[Ljava/lang/CharSequence;
    const/4 v11, 0x0

    .local v11, "skipIndex":I
    const/4 v7, 0x0

    .line 90
    .local v7, "index":I
    const/4 v12, 0x0

    .line 91
    .local v12, "skipIndexFound":Z
    move-object v1, v3

    .local v1, "arr$":[Ljava/lang/CharSequence;
    array-length v8, v1

    .local v8, "len$":I
    const/4 v6, 0x0

    .local v6, "i$":I
    :goto_0
    if-ge v6, v8, :cond_0

    aget-object v4, v1, v6

    .line 92
    .local v4, "entryVal":Ljava/lang/CharSequence;
    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v13

    const/4 v14, 0x1

    invoke-static {v14}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_1

    .line 93
    const/4 v12, 0x1

    .line 99
    .end local v4    # "entryVal":Ljava/lang/CharSequence;
    :cond_0
    if-eqz v12, :cond_4

    .line 101
    array-length v13, v2

    add-int/lit8 v13, v13, -0x1

    new-array v9, v13, [Ljava/lang/CharSequence;

    .line 102
    .local v9, "newEntries":[Ljava/lang/CharSequence;
    array-length v13, v2

    add-int/lit8 v13, v13, -0x1

    new-array v10, v13, [Ljava/lang/CharSequence;

    .line 104
    .local v10, "newEntryValues":[Ljava/lang/CharSequence;
    const/4 v5, 0x0

    .local v5, "i":I
    :goto_1
    array-length v13, v2

    if-ge v5, v13, :cond_3

    .line 105
    if-ne v5, v11, :cond_2

    .line 104
    :goto_2
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 96
    .end local v5    # "i":I
    .end local v9    # "newEntries":[Ljava/lang/CharSequence;
    .end local v10    # "newEntryValues":[Ljava/lang/CharSequence;
    .restart local v4    # "entryVal":Ljava/lang/CharSequence;
    :cond_1
    add-int/lit8 v11, v11, 0x1

    .line 91
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 107
    .end local v4    # "entryVal":Ljava/lang/CharSequence;
    .restart local v5    # "i":I
    .restart local v9    # "newEntries":[Ljava/lang/CharSequence;
    .restart local v10    # "newEntryValues":[Ljava/lang/CharSequence;
    :cond_2
    aget-object v13, v2, v5

    aput-object v13, v9, v7

    .line 108
    aget-object v13, v3, v5

    aput-object v13, v10, v7

    .line 109
    const-string v13, "NokiaNetworkModePreference"

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "put vals "

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    aget-object v15, v2, v5

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v14

    const-string v15, " & "

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    aget-object v15, v3, v5

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-static {v13, v14}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 111
    add-int/lit8 v7, v7, 0x1

    goto :goto_2

    .line 114
    :cond_3
    move-object/from16 v0, p1

    invoke-virtual {v0, v9}, Landroid/preference/ListPreference;->setEntries([Ljava/lang/CharSequence;)V

    .line 115
    move-object/from16 v0, p1

    invoke-virtual {v0, v10}, Landroid/preference/ListPreference;->setEntryValues([Ljava/lang/CharSequence;)V

    .line 117
    .end local v5    # "i":I
    .end local v9    # "newEntries":[Ljava/lang/CharSequence;
    .end local v10    # "newEntryValues":[Ljava/lang/CharSequence;
    :cond_4
    return-void
.end method

.method private refreshPreferredNetworkMode(I)V
    .locals 3
    .param p1, "subscription"    # I

    .prologue
    .line 166
    const-string v0, "NokiaNetworkModePreference"

    const-string v1, "updatePhone: Enter "

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 167
    if-nez p1, :cond_0

    .line 168
    iget-object v0, p0, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;->mPhoneSim1:Lcom/android/internal/telephony/Phone;

    iget-object v1, p0, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;->mHandler:Lcom/android/settings/multisimsettings/NokiaNetworkModePreference$MyHandler;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference$MyHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/android/internal/telephony/Phone;->getPreferredNetworkType(Landroid/os/Message;)V

    .line 174
    :goto_0
    return-void

    .line 171
    :cond_0
    iget-object v0, p0, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;->mPhoneSim2:Lcom/android/internal/telephony/Phone;

    iget-object v1, p0, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;->mHandler:Lcom/android/settings/multisimsettings/NokiaNetworkModePreference$MyHandler;

    const/4 v2, 0x3

    invoke-virtual {v1, v2}, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference$MyHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/android/internal/telephony/Phone;->getPreferredNetworkType(Landroid/os/Message;)V

    goto :goto_0
.end method

.method private restore2gSelection(Landroid/preference/ListPreference;)V
    .locals 1
    .param p1, "list"    # Landroid/preference/ListPreference;

    .prologue
    .line 124
    iget-object v0, p0, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;->mSim1NetworkModePreference:Landroid/preference/ListPreference;

    if-ne p1, v0, :cond_1

    .line 125
    iget-object v0, p0, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;->mSim1NetworkModeEntries:[Ljava/lang/CharSequence;

    invoke-virtual {p1, v0}, Landroid/preference/ListPreference;->setEntries([Ljava/lang/CharSequence;)V

    .line 126
    iget-object v0, p0, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;->mSim1NetworkModeEntryValues:[Ljava/lang/CharSequence;

    invoke-virtual {p1, v0}, Landroid/preference/ListPreference;->setEntryValues([Ljava/lang/CharSequence;)V

    .line 131
    :cond_0
    :goto_0
    return-void

    .line 127
    :cond_1
    iget-object v0, p0, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;->mSim2NetworkModePreference:Landroid/preference/ListPreference;

    if-ne p1, v0, :cond_0

    .line 128
    iget-object v0, p0, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;->mSim2NetworkModeEntries:[Ljava/lang/CharSequence;

    invoke-virtual {p1, v0}, Landroid/preference/ListPreference;->setEntries([Ljava/lang/CharSequence;)V

    .line 129
    iget-object v0, p0, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;->mSim2NetworkModeEntryValues:[Ljava/lang/CharSequence;

    invoke-virtual {p1, v0}, Landroid/preference/ListPreference;->setEntryValues([Ljava/lang/CharSequence;)V

    goto :goto_0
.end method

.method private setNetworkMode(II)V
    .locals 6
    .param p1, "subscription"    # I
    .param p2, "newNetworkMode"    # I

    .prologue
    const/4 v5, 0x0

    const/4 v4, 0x2

    const/4 v3, 0x1

    .line 134
    const-string v1, "NokiaNetworkModePreference"

    const-string v2, "setPhone. Enter "

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 136
    if-nez p1, :cond_3

    .line 137
    invoke-direct {p0, v3}, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;->getPreferredNetworkMode(I)I

    move-result v0

    .line 138
    .local v0, "currentNwMode":I
    if-eqz v0, :cond_0

    if-ne v0, v4, :cond_2

    :cond_0
    if-eqz p2, :cond_1

    if-ne p2, v4, :cond_2

    .line 140
    :cond_1
    invoke-direct {p0, v3, v3}, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;->updatePreferredNetworkMode(II)V

    .line 163
    :goto_0
    return-void

    .line 142
    :cond_2
    iget-object v1, p0, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;->mPhoneSim1:Lcom/android/internal/telephony/Phone;

    invoke-interface {v1}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v2, "preferred_network_mode"

    invoke-static {v1, v2, p1, p2}, Landroid/telephony/MSimTelephonyManager;->putIntAtIndex(Landroid/content/ContentResolver;Ljava/lang/String;II)Z

    .line 146
    iget-object v1, p0, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;->mPhoneSim1:Lcom/android/internal/telephony/Phone;

    iget-object v2, p0, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;->mHandler:Lcom/android/settings/multisimsettings/NokiaNetworkModePreference$MyHandler;

    invoke-virtual {v2, v3}, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference$MyHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v2

    invoke-interface {v1, p2, v2}, Lcom/android/internal/telephony/Phone;->setPreferredNetworkType(ILandroid/os/Message;)V

    goto :goto_0

    .line 150
    .end local v0    # "currentNwMode":I
    :cond_3
    invoke-direct {p0, v5}, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;->getPreferredNetworkMode(I)I

    move-result v0

    .line 151
    .restart local v0    # "currentNwMode":I
    if-eqz v0, :cond_4

    if-ne v0, v4, :cond_6

    :cond_4
    if-eqz p2, :cond_5

    if-ne p2, v4, :cond_6

    .line 153
    :cond_5
    invoke-direct {p0, v3, v5}, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;->updatePreferredNetworkMode(II)V

    goto :goto_0

    .line 155
    :cond_6
    iget-object v1, p0, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;->mPhoneSim2:Lcom/android/internal/telephony/Phone;

    invoke-interface {v1}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v2, "preferred_network_mode"

    invoke-static {v1, v2, p1, p2}, Landroid/telephony/MSimTelephonyManager;->putIntAtIndex(Landroid/content/ContentResolver;Ljava/lang/String;II)Z

    .line 159
    iget-object v1, p0, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;->mPhoneSim2:Lcom/android/internal/telephony/Phone;

    iget-object v2, p0, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;->mHandler:Lcom/android/settings/multisimsettings/NokiaNetworkModePreference$MyHandler;

    const/4 v3, 0x4

    invoke-virtual {v2, v3}, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference$MyHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v2

    invoke-interface {v1, p2, v2}, Lcom/android/internal/telephony/Phone;->setPreferredNetworkType(ILandroid/os/Message;)V

    goto :goto_0
.end method

.method private updateNetworkModePreferenceSummary(II)V
    .locals 9
    .param p1, "subscription"    # I
    .param p2, "currentMode"    # I

    .prologue
    .line 397
    if-nez p1, :cond_1

    .line 398
    iget-object v5, p0, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;->mSim1NetworkModePreference:Landroid/preference/ListPreference;

    .line 399
    .local v5, "preference":Landroid/preference/ListPreference;
    iget-object v3, p0, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;->mSim1NetworkModeEntryValues:[Ljava/lang/CharSequence;

    .line 400
    .local v3, "entryValues":[Ljava/lang/CharSequence;
    iget-object v2, p0, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;->mSim1NetworkModeEntries:[Ljava/lang/CharSequence;

    .line 407
    .local v2, "entries":[Ljava/lang/CharSequence;
    :goto_0
    const/4 v0, 0x0

    .line 408
    .local v0, "best":I
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_1
    array-length v6, v3

    if-ge v4, v6, :cond_2

    .line 409
    aget-object v6, v3, v4

    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    .line 411
    .local v1, "displayNetworkMode":I
    if-ne p2, v1, :cond_0

    .line 412
    move v0, v4

    .line 408
    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 402
    .end local v0    # "best":I
    .end local v1    # "displayNetworkMode":I
    .end local v2    # "entries":[Ljava/lang/CharSequence;
    .end local v3    # "entryValues":[Ljava/lang/CharSequence;
    .end local v4    # "i":I
    .end local v5    # "preference":Landroid/preference/ListPreference;
    :cond_1
    iget-object v5, p0, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;->mSim2NetworkModePreference:Landroid/preference/ListPreference;

    .line 403
    .restart local v5    # "preference":Landroid/preference/ListPreference;
    iget-object v3, p0, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;->mSim2NetworkModeEntryValues:[Ljava/lang/CharSequence;

    .line 404
    .restart local v3    # "entryValues":[Ljava/lang/CharSequence;
    iget-object v2, p0, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;->mSim2NetworkModeEntries:[Ljava/lang/CharSequence;

    .restart local v2    # "entries":[Ljava/lang/CharSequence;
    goto :goto_0

    .line 415
    .restart local v0    # "best":I
    .restart local v4    # "i":I
    :cond_2
    const-string v6, "NokiaNetworkModePreference"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "updateNetworkModePreferenceSummary: Entry value = "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 416
    aget-object v6, v2, v0

    invoke-virtual {v5, v6}, Landroid/preference/ListPreference;->setSummary(Ljava/lang/CharSequence;)V

    .line 417
    const-string v6, "NokiaNetworkModePreference"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "updateNetworkModePreferenceSummary: subscription = "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 418
    const-string v6, "NokiaNetworkModePreference"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "updateNetworkModePreferenceSummary: mode = "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 419
    return-void
.end method

.method private updatePreferredNetworkMode(II)V
    .locals 3
    .param p1, "nwMode"    # I
    .param p2, "mSubscription"    # I

    .prologue
    .line 375
    if-nez p2, :cond_0

    .line 376
    iget-object v0, p0, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;->mPhoneSim1:Lcom/android/internal/telephony/Phone;

    invoke-interface {v0}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "preferred_network_mode"

    invoke-static {v0, v1, p2, p1}, Landroid/telephony/MSimTelephonyManager;->putIntAtIndex(Landroid/content/ContentResolver;Ljava/lang/String;II)Z

    .line 380
    iget-object v0, p0, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;->mPhoneSim1:Lcom/android/internal/telephony/Phone;

    iget-object v1, p0, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;->mHandler:Lcom/android/settings/multisimsettings/NokiaNetworkModePreference$MyHandler;

    const/4 v2, 0x2

    invoke-virtual {v1, v2}, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference$MyHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    invoke-interface {v0, p1, v1}, Lcom/android/internal/telephony/Phone;->setPreferredNetworkType(ILandroid/os/Message;)V

    .line 390
    :goto_0
    return-void

    .line 383
    :cond_0
    iget-object v0, p0, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;->mPhoneSim2:Lcom/android/internal/telephony/Phone;

    invoke-interface {v0}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "preferred_network_mode"

    invoke-static {v0, v1, p2, p1}, Landroid/telephony/MSimTelephonyManager;->putIntAtIndex(Landroid/content/ContentResolver;Ljava/lang/String;II)Z

    .line 387
    iget-object v0, p0, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;->mPhoneSim2:Lcom/android/internal/telephony/Phone;

    iget-object v1, p0, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;->mHandler:Lcom/android/settings/multisimsettings/NokiaNetworkModePreference$MyHandler;

    const/4 v2, 0x5

    invoke-virtual {v1, v2}, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference$MyHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    invoke-interface {v0, p1, v1}, Lcom/android/internal/telephony/Phone;->setPreferredNetworkType(ILandroid/os/Message;)V

    goto :goto_0
.end method

.method private updateSelectedListItem(I)V
    .locals 6
    .param p1, "subscription"    # I

    .prologue
    const/4 v5, 0x1

    .line 177
    const-string v2, "NokiaNetworkModePreference"

    const-string v3, "updateSelectedListItem: Enter "

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 180
    if-nez p1, :cond_2

    .line 181
    :try_start_0
    iget-object v2, p0, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;->mPhoneSim1:Lcom/android/internal/telephony/Phone;

    invoke-interface {v2}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const-string v3, "preferred_network_mode"

    const/4 v4, 0x0

    invoke-static {v2, v3, v4}, Landroid/telephony/MSimTelephonyManager;->getIntAtIndex(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v1

    .line 185
    .local v1, "nwMode":I
    const-string v2, "NokiaNetworkModePreference"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "updateSelectedListItem: SIM1 network type = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 188
    iget-boolean v2, p0, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;->mDisable2gSelection:Z

    if-eqz v2, :cond_0

    .line 189
    if-eq v1, v5, :cond_1

    .line 190
    iget-object v2, p0, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;->mSim1NetworkModePreference:Landroid/preference/ListPreference;

    invoke-direct {p0, v2}, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;->hide2gSelection(Landroid/preference/ListPreference;)V

    .line 196
    :cond_0
    :goto_0
    iget-object v2, p0, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;->mSim1NetworkModePreference:Landroid/preference/ListPreference;

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/preference/ListPreference;->setValue(Ljava/lang/String;)V

    .line 197
    const/4 v2, 0x0

    invoke-direct {p0, v2, v1}, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;->updateNetworkModePreferenceSummary(II)V

    .line 221
    .end local v1    # "nwMode":I
    :goto_1
    return-void

    .line 192
    .restart local v1    # "nwMode":I
    :cond_1
    iget-object v2, p0, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;->mSim1NetworkModePreference:Landroid/preference/ListPreference;

    invoke-direct {p0, v2}, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;->restore2gSelection(Landroid/preference/ListPreference;)V
    :try_end_0
    .catch Landroid/provider/Settings$SettingNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 218
    .end local v1    # "nwMode":I
    :catch_0
    move-exception v0

    .line 219
    .local v0, "ex":Landroid/provider/Settings$SettingNotFoundException;
    const-string v2, "NokiaNetworkModePreference"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "SettingNotFoundException = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 200
    .end local v0    # "ex":Landroid/provider/Settings$SettingNotFoundException;
    :cond_2
    :try_start_1
    iget-object v2, p0, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;->mPhoneSim2:Lcom/android/internal/telephony/Phone;

    invoke-interface {v2}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const-string v3, "preferred_network_mode"

    const/4 v4, 0x1

    invoke-static {v2, v3, v4}, Landroid/telephony/MSimTelephonyManager;->getIntAtIndex(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v1

    .line 204
    .restart local v1    # "nwMode":I
    const-string v2, "NokiaNetworkModePreference"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "updateSelectedListItem: SIM2 network type = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 207
    iget-boolean v2, p0, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;->mDisable2gSelection:Z

    if-eqz v2, :cond_3

    .line 208
    if-eq v1, v5, :cond_4

    .line 209
    iget-object v2, p0, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;->mSim2NetworkModePreference:Landroid/preference/ListPreference;

    invoke-direct {p0, v2}, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;->hide2gSelection(Landroid/preference/ListPreference;)V

    .line 215
    :cond_3
    :goto_2
    iget-object v2, p0, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;->mSim2NetworkModePreference:Landroid/preference/ListPreference;

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/preference/ListPreference;->setValue(Ljava/lang/String;)V

    .line 216
    const/4 v2, 0x1

    invoke-direct {p0, v2, v1}, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;->updateNetworkModePreferenceSummary(II)V

    goto :goto_1

    .line 211
    :cond_4
    iget-object v2, p0, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;->mSim2NetworkModePreference:Landroid/preference/ListPreference;

    invoke-direct {p0, v2}, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;->restore2gSelection(Landroid/preference/ListPreference;)V
    :try_end_1
    .catch Landroid/provider/Settings$SettingNotFoundException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_2
.end method


# virtual methods
.method public pause()V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 370
    iget-object v0, p0, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;->mSim1NetworkModePreference:Landroid/preference/ListPreference;

    invoke-virtual {v0, v1}, Landroid/preference/ListPreference;->setOnPreferenceChangeListener(Landroid/preference/Preference$OnPreferenceChangeListener;)V

    .line 371
    iget-object v0, p0, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;->mSim2NetworkModePreference:Landroid/preference/ListPreference;

    invoke-virtual {v0, v1}, Landroid/preference/ListPreference;->setOnPreferenceChangeListener(Landroid/preference/Preference$OnPreferenceChangeListener;)V

    .line 372
    return-void
.end method

.method public resume()V
    .locals 3

    .prologue
    const/4 v2, 0x1

    const/4 v0, 0x0

    .line 357
    invoke-direct {p0, v0}, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;->refreshPreferredNetworkMode(I)V

    .line 358
    invoke-direct {p0, v0}, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;->updateSelectedListItem(I)V

    .line 359
    const-string v0, "NokiaNetworkModePreference"

    const-string v1, "initPreference: SIM1 "

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 361
    invoke-direct {p0, v2}, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;->refreshPreferredNetworkMode(I)V

    .line 362
    invoke-direct {p0, v2}, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;->updateSelectedListItem(I)V

    .line 363
    const-string v0, "NokiaNetworkModePreference"

    const-string v1, "initPreference: SIM2 "

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 365
    iget-object v0, p0, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;->mSim1NetworkModePreference:Landroid/preference/ListPreference;

    iget-object v1, p0, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;->mSim1NetworkModeListener:Landroid/preference/Preference$OnPreferenceChangeListener;

    invoke-virtual {v0, v1}, Landroid/preference/ListPreference;->setOnPreferenceChangeListener(Landroid/preference/Preference$OnPreferenceChangeListener;)V

    .line 366
    iget-object v0, p0, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;->mSim2NetworkModePreference:Landroid/preference/ListPreference;

    iget-object v1, p0, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;->mSim2NetworkModeListener:Landroid/preference/Preference$OnPreferenceChangeListener;

    invoke-virtual {v0, v1}, Landroid/preference/ListPreference;->setOnPreferenceChangeListener(Landroid/preference/Preference$OnPreferenceChangeListener;)V

    .line 367
    return-void
.end method
