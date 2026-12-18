.class public Lcom/android/settings/NokiaNetworkModePreferenceSS;
.super Ljava/lang/Object;
.source "NokiaNetworkModePreferenceSS.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/settings/NokiaNetworkModePreferenceSS$MyHandler;
    }
.end annotation


# instance fields
.field private mDisable2gSelection:Z

.field private mHandler:Lcom/android/settings/NokiaNetworkModePreferenceSS$MyHandler;

.field private mNetworkModeEntries:[Ljava/lang/CharSequence;

.field private mNetworkModeEntryValues:[Ljava/lang/CharSequence;

.field private mNetworkModePreference:Landroid/preference/ListPreference;

.field private mPhone:Lcom/android/internal/telephony/Phone;

.field private mSim1NetworkModeListener:Landroid/preference/Preference$OnPreferenceChangeListener;

.field private mUserNwType:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/preference/ListPreference;)V
    .locals 4
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "listPreference"    # Landroid/preference/ListPreference;

    .prologue
    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 179
    new-instance v1, Lcom/android/settings/NokiaNetworkModePreferenceSS$1;

    invoke-direct {v1, p0}, Lcom/android/settings/NokiaNetworkModePreferenceSS$1;-><init>(Lcom/android/settings/NokiaNetworkModePreferenceSS;)V

    iput-object v1, p0, Lcom/android/settings/NokiaNetworkModePreferenceSS;->mSim1NetworkModeListener:Landroid/preference/Preference$OnPreferenceChangeListener;

    .line 44
    iput-object p2, p0, Lcom/android/settings/NokiaNetworkModePreferenceSS;->mNetworkModePreference:Landroid/preference/ListPreference;

    .line 45
    invoke-virtual {p2}, Landroid/preference/ListPreference;->getEntries()[Ljava/lang/CharSequence;

    move-result-object v1

    iput-object v1, p0, Lcom/android/settings/NokiaNetworkModePreferenceSS;->mNetworkModeEntries:[Ljava/lang/CharSequence;

    .line 46
    invoke-virtual {p2}, Landroid/preference/ListPreference;->getEntryValues()[Ljava/lang/CharSequence;

    move-result-object v1

    iput-object v1, p0, Lcom/android/settings/NokiaNetworkModePreferenceSS;->mNetworkModeEntryValues:[Ljava/lang/CharSequence;

    .line 47
    new-instance v1, Lcom/android/settings/NokiaNetworkModePreferenceSS$MyHandler;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lcom/android/settings/NokiaNetworkModePreferenceSS$MyHandler;-><init>(Lcom/android/settings/NokiaNetworkModePreferenceSS;Lcom/android/settings/NokiaNetworkModePreferenceSS$1;)V

    iput-object v1, p0, Lcom/android/settings/NokiaNetworkModePreferenceSS;->mHandler:Lcom/android/settings/NokiaNetworkModePreferenceSS$MyHandler;

    .line 48
    invoke-static {}, Lcom/android/internal/telephony/PhoneFactory;->getDefaultPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v1

    iput-object v1, p0, Lcom/android/settings/NokiaNetworkModePreferenceSS;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 50
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v2, "com.android.settings"

    const-string v3, "disable-2g-selection"

    invoke-static {v1, v2, v3}, Lcom/nokia/variantsettings/VariantSettings;->getString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 55
    .local v0, "setting":Ljava/lang/String;
    if-eqz v0, :cond_0

    const-string v1, "true"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    :goto_0
    iput-boolean v1, p0, Lcom/android/settings/NokiaNetworkModePreferenceSS;->mDisable2gSelection:Z

    .line 56
    const-string v1, "NokiaNetworkModePreferenceSS"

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

    .line 57
    return-void

    .line 55
    :cond_0
    const/4 v1, 0x0

    goto :goto_0
.end method

.method static synthetic access$100(Lcom/android/settings/NokiaNetworkModePreferenceSS;)Landroid/preference/ListPreference;
    .locals 1
    .param p0, "x0"    # Lcom/android/settings/NokiaNetworkModePreferenceSS;

    .prologue
    .line 27
    iget-object v0, p0, Lcom/android/settings/NokiaNetworkModePreferenceSS;->mNetworkModePreference:Landroid/preference/ListPreference;

    return-object v0
.end method

.method static synthetic access$200(Lcom/android/settings/NokiaNetworkModePreferenceSS;)Lcom/android/internal/telephony/Phone;
    .locals 1
    .param p0, "x0"    # Lcom/android/settings/NokiaNetworkModePreferenceSS;

    .prologue
    .line 27
    iget-object v0, p0, Lcom/android/settings/NokiaNetworkModePreferenceSS;->mPhone:Lcom/android/internal/telephony/Phone;

    return-object v0
.end method

.method static synthetic access$300(Lcom/android/settings/NokiaNetworkModePreferenceSS;)V
    .locals 0
    .param p0, "x0"    # Lcom/android/settings/NokiaNetworkModePreferenceSS;

    .prologue
    .line 27
    invoke-direct {p0}, Lcom/android/settings/NokiaNetworkModePreferenceSS;->updateSelectedListItem()V

    return-void
.end method

.method static synthetic access$400(Lcom/android/settings/NokiaNetworkModePreferenceSS;)I
    .locals 1
    .param p0, "x0"    # Lcom/android/settings/NokiaNetworkModePreferenceSS;

    .prologue
    .line 27
    iget v0, p0, Lcom/android/settings/NokiaNetworkModePreferenceSS;->mUserNwType:I

    return v0
.end method

.method static synthetic access$402(Lcom/android/settings/NokiaNetworkModePreferenceSS;I)I
    .locals 0
    .param p0, "x0"    # Lcom/android/settings/NokiaNetworkModePreferenceSS;
    .param p1, "x1"    # I

    .prologue
    .line 27
    iput p1, p0, Lcom/android/settings/NokiaNetworkModePreferenceSS;->mUserNwType:I

    return p1
.end method

.method static synthetic access$500(Lcom/android/settings/NokiaNetworkModePreferenceSS;I)V
    .locals 0
    .param p0, "x0"    # Lcom/android/settings/NokiaNetworkModePreferenceSS;
    .param p1, "x1"    # I

    .prologue
    .line 27
    invoke-direct {p0, p1}, Lcom/android/settings/NokiaNetworkModePreferenceSS;->updateNetworkModePreferenceSummary(I)V

    return-void
.end method

.method static synthetic access$600(Lcom/android/settings/NokiaNetworkModePreferenceSS;I)V
    .locals 0
    .param p0, "x0"    # Lcom/android/settings/NokiaNetworkModePreferenceSS;
    .param p1, "x1"    # I

    .prologue
    .line 27
    invoke-direct {p0, p1}, Lcom/android/settings/NokiaNetworkModePreferenceSS;->setNetworkMode(I)V

    return-void
.end method

.method private hide2gSelection()V
    .locals 15

    .prologue
    .line 64
    iget-object v12, p0, Lcom/android/settings/NokiaNetworkModePreferenceSS;->mNetworkModePreference:Landroid/preference/ListPreference;

    invoke-virtual {v12}, Landroid/preference/ListPreference;->getEntries()[Ljava/lang/CharSequence;

    move-result-object v1

    .line 65
    .local v1, "currentEntries":[Ljava/lang/CharSequence;
    iget-object v12, p0, Lcom/android/settings/NokiaNetworkModePreferenceSS;->mNetworkModePreference:Landroid/preference/ListPreference;

    invoke-virtual {v12}, Landroid/preference/ListPreference;->getEntryValues()[Ljava/lang/CharSequence;

    move-result-object v2

    .line 66
    .local v2, "currentEntryValues":[Ljava/lang/CharSequence;
    const/4 v10, 0x0

    .local v10, "skipIndex":I
    const/4 v6, 0x0

    .line 67
    .local v6, "index":I
    const/4 v11, 0x0

    .line 68
    .local v11, "skipIndexFound":Z
    move-object v0, v2

    .local v0, "arr$":[Ljava/lang/CharSequence;
    array-length v7, v0

    .local v7, "len$":I
    const/4 v5, 0x0

    .local v5, "i$":I
    :goto_0
    if-ge v5, v7, :cond_0

    aget-object v3, v0, v5

    .line 69
    .local v3, "entryVal":Ljava/lang/CharSequence;
    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v12

    const/4 v13, 0x1

    invoke-static {v13}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_1

    .line 70
    const/4 v11, 0x1

    .line 76
    .end local v3    # "entryVal":Ljava/lang/CharSequence;
    :cond_0
    if-eqz v11, :cond_4

    .line 78
    array-length v12, v1

    add-int/lit8 v12, v12, -0x1

    new-array v8, v12, [Ljava/lang/CharSequence;

    .line 79
    .local v8, "newEntries":[Ljava/lang/CharSequence;
    array-length v12, v1

    add-int/lit8 v12, v12, -0x1

    new-array v9, v12, [Ljava/lang/CharSequence;

    .line 81
    .local v9, "newEntryValues":[Ljava/lang/CharSequence;
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_1
    array-length v12, v1

    if-ge v4, v12, :cond_3

    .line 82
    if-ne v4, v10, :cond_2

    .line 81
    :goto_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 73
    .end local v4    # "i":I
    .end local v8    # "newEntries":[Ljava/lang/CharSequence;
    .end local v9    # "newEntryValues":[Ljava/lang/CharSequence;
    .restart local v3    # "entryVal":Ljava/lang/CharSequence;
    :cond_1
    add-int/lit8 v10, v10, 0x1

    .line 68
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 84
    .end local v3    # "entryVal":Ljava/lang/CharSequence;
    .restart local v4    # "i":I
    .restart local v8    # "newEntries":[Ljava/lang/CharSequence;
    .restart local v9    # "newEntryValues":[Ljava/lang/CharSequence;
    :cond_2
    aget-object v12, v1, v4

    aput-object v12, v8, v6

    .line 85
    aget-object v12, v2, v4

    aput-object v12, v9, v6

    .line 86
    const-string v12, "NokiaNetworkModePreferenceSS"

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "put vals "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    aget-object v14, v1, v4

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v13

    const-string v14, " & "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    aget-object v14, v2, v4

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-static {v12, v13}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 88
    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    .line 91
    :cond_3
    iget-object v12, p0, Lcom/android/settings/NokiaNetworkModePreferenceSS;->mNetworkModePreference:Landroid/preference/ListPreference;

    invoke-virtual {v12, v8}, Landroid/preference/ListPreference;->setEntries([Ljava/lang/CharSequence;)V

    .line 92
    iget-object v12, p0, Lcom/android/settings/NokiaNetworkModePreferenceSS;->mNetworkModePreference:Landroid/preference/ListPreference;

    invoke-virtual {v12, v9}, Landroid/preference/ListPreference;->setEntryValues([Ljava/lang/CharSequence;)V

    .line 94
    .end local v4    # "i":I
    .end local v8    # "newEntries":[Ljava/lang/CharSequence;
    .end local v9    # "newEntryValues":[Ljava/lang/CharSequence;
    :cond_4
    return-void
.end method

.method private refreshPreferredNetworkMode()V
    .locals 3

    .prologue
    .line 107
    const-string v0, "NokiaNetworkModePreferenceSS"

    const-string v1, "refreshPreferredNetworkMode: Enter "

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 108
    iget-object v0, p0, Lcom/android/settings/NokiaNetworkModePreferenceSS;->mPhone:Lcom/android/internal/telephony/Phone;

    iget-object v1, p0, Lcom/android/settings/NokiaNetworkModePreferenceSS;->mHandler:Lcom/android/settings/NokiaNetworkModePreferenceSS$MyHandler;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcom/android/settings/NokiaNetworkModePreferenceSS$MyHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/android/internal/telephony/Phone;->getPreferredNetworkType(Landroid/os/Message;)V

    .line 110
    return-void
.end method

.method private setNetworkMode(I)V
    .locals 3
    .param p1, "newNetworkMode"    # I

    .prologue
    .line 97
    const-string v0, "NokiaNetworkModePreferenceSS"

    const-string v1, "setNetworkMode. Enter "

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 98
    iget-object v0, p0, Lcom/android/settings/NokiaNetworkModePreferenceSS;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-interface {v0}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "preferred_network_mode"

    invoke-static {v0, v1, p1}, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 102
    iget-object v0, p0, Lcom/android/settings/NokiaNetworkModePreferenceSS;->mPhone:Lcom/android/internal/telephony/Phone;

    iget-object v1, p0, Lcom/android/settings/NokiaNetworkModePreferenceSS;->mHandler:Lcom/android/settings/NokiaNetworkModePreferenceSS$MyHandler;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lcom/android/settings/NokiaNetworkModePreferenceSS$MyHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    invoke-interface {v0, p1, v1}, Lcom/android/internal/telephony/Phone;->setPreferredNetworkType(ILandroid/os/Message;)V

    .line 104
    return-void
.end method

.method private updateNetworkModePreferenceSummary(I)V
    .locals 6
    .param p1, "currentMode"    # I

    .prologue
    .line 203
    const/4 v0, 0x0

    .line 204
    .local v0, "best":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    iget-object v3, p0, Lcom/android/settings/NokiaNetworkModePreferenceSS;->mNetworkModeEntryValues:[Ljava/lang/CharSequence;

    array-length v3, v3

    if-ge v2, v3, :cond_1

    .line 205
    iget-object v3, p0, Lcom/android/settings/NokiaNetworkModePreferenceSS;->mNetworkModeEntryValues:[Ljava/lang/CharSequence;

    aget-object v3, v3, v2

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    .line 207
    .local v1, "displayNetworkMode":I
    if-ne p1, v1, :cond_0

    .line 208
    move v0, v2

    .line 204
    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 211
    .end local v1    # "displayNetworkMode":I
    :cond_1
    const-string v3, "NokiaNetworkModePreferenceSS"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "updateNetworkModePreferenceSummary: Entry value = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 212
    iget-object v3, p0, Lcom/android/settings/NokiaNetworkModePreferenceSS;->mNetworkModePreference:Landroid/preference/ListPreference;

    iget-object v4, p0, Lcom/android/settings/NokiaNetworkModePreferenceSS;->mNetworkModeEntries:[Ljava/lang/CharSequence;

    aget-object v4, v4, v0

    invoke-virtual {v3, v4}, Landroid/preference/ListPreference;->setSummary(Ljava/lang/CharSequence;)V

    .line 213
    const-string v3, "NokiaNetworkModePreferenceSS"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "updateNetworkModePreferenceSummary: mode = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 214
    return-void
.end method

.method private updateSelectedListItem()V
    .locals 4

    .prologue
    .line 113
    iget-object v1, p0, Lcom/android/settings/NokiaNetworkModePreferenceSS;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-interface {v1}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v2, "preferred_network_mode"

    const/4 v3, 0x0

    invoke-static {v1, v2, v3}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    .line 118
    .local v0, "nwMode":I
    iget-boolean v1, p0, Lcom/android/settings/NokiaNetworkModePreferenceSS;->mDisable2gSelection:Z

    if-eqz v1, :cond_0

    .line 119
    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    .line 120
    invoke-direct {p0}, Lcom/android/settings/NokiaNetworkModePreferenceSS;->hide2gSelection()V

    .line 128
    :cond_0
    :goto_0
    const-string v1, "NokiaNetworkModePreferenceSS"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "updateSelectedListItem: Network type = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 129
    iget-object v1, p0, Lcom/android/settings/NokiaNetworkModePreferenceSS;->mNetworkModePreference:Landroid/preference/ListPreference;

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/preference/ListPreference;->setValue(Ljava/lang/String;)V

    .line 130
    invoke-direct {p0, v0}, Lcom/android/settings/NokiaNetworkModePreferenceSS;->updateNetworkModePreferenceSummary(I)V

    .line 131
    return-void

    .line 123
    :cond_1
    iget-object v1, p0, Lcom/android/settings/NokiaNetworkModePreferenceSS;->mNetworkModePreference:Landroid/preference/ListPreference;

    iget-object v2, p0, Lcom/android/settings/NokiaNetworkModePreferenceSS;->mNetworkModeEntries:[Ljava/lang/CharSequence;

    invoke-virtual {v1, v2}, Landroid/preference/ListPreference;->setEntries([Ljava/lang/CharSequence;)V

    .line 124
    iget-object v1, p0, Lcom/android/settings/NokiaNetworkModePreferenceSS;->mNetworkModePreference:Landroid/preference/ListPreference;

    iget-object v2, p0, Lcom/android/settings/NokiaNetworkModePreferenceSS;->mNetworkModeEntryValues:[Ljava/lang/CharSequence;

    invoke-virtual {v1, v2}, Landroid/preference/ListPreference;->setEntryValues([Ljava/lang/CharSequence;)V

    goto :goto_0
.end method


# virtual methods
.method public pause()V
    .locals 2

    .prologue
    .line 198
    iget-object v0, p0, Lcom/android/settings/NokiaNetworkModePreferenceSS;->mNetworkModePreference:Landroid/preference/ListPreference;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/preference/ListPreference;->setOnPreferenceChangeListener(Landroid/preference/Preference$OnPreferenceChangeListener;)V

    .line 199
    return-void
.end method

.method public resume()V
    .locals 2

    .prologue
    .line 192
    invoke-direct {p0}, Lcom/android/settings/NokiaNetworkModePreferenceSS;->refreshPreferredNetworkMode()V

    .line 193
    invoke-direct {p0}, Lcom/android/settings/NokiaNetworkModePreferenceSS;->updateSelectedListItem()V

    .line 194
    iget-object v0, p0, Lcom/android/settings/NokiaNetworkModePreferenceSS;->mNetworkModePreference:Landroid/preference/ListPreference;

    iget-object v1, p0, Lcom/android/settings/NokiaNetworkModePreferenceSS;->mSim1NetworkModeListener:Landroid/preference/Preference$OnPreferenceChangeListener;

    invoke-virtual {v0, v1}, Landroid/preference/ListPreference;->setOnPreferenceChangeListener(Landroid/preference/Preference$OnPreferenceChangeListener;)V

    .line 195
    return-void
.end method
