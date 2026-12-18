.class public Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;
.super Ljava/lang/Object;
.source "NokiaDataRoamEnabler.java"

# interfaces
.implements Landroid/preference/Preference$OnPreferenceChangeListener;


# instance fields
.field private mContext:Landroid/content/Context;

.field private mIsMultiSimEnabled:Z

.field private mMobileDataRoamEnabled:Z

.field private mMobileDataRoamPreference:Lcom/android/settings/multisimsettings/WrappingMultiSwitchPreference;

.field private mMobileDataRoamingModePreference:Landroid/preference/ListPreference;

.field private mOkClicked:Z

.field private mPhone:Lcom/android/internal/telephony/Phone;

.field private mSelectedMode:I

.field private mSubscription:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/preference/ListPreference;)V
    .locals 4
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "dataRoamingModePreference"    # Landroid/preference/ListPreference;

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 83
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    iput v2, p0, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;->mSelectedMode:I

    .line 40
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 84
    const-string v0, "NokiaDataRoamEnabler"

    const-string v3, " creation"

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 86
    iput-object p1, p0, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;->mContext:Landroid/content/Context;

    .line 88
    iput-object p2, p0, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;->mMobileDataRoamingModePreference:Landroid/preference/ListPreference;

    .line 89
    iput v2, p0, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;->mSubscription:I

    .line 90
    invoke-static {}, Landroid/telephony/MSimTelephonyManager;->getDefault()Landroid/telephony/MSimTelephonyManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/telephony/MSimTelephonyManager;->isMultiSimEnabled()Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;->mIsMultiSimEnabled:Z

    .line 93
    iget-boolean v0, p0, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;->mIsMultiSimEnabled:Z

    if-eqz v0, :cond_1

    .line 94
    iget v0, p0, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;->mSubscription:I

    invoke-static {v0}, Lcom/codeaurora/telephony/msim/MSimPhoneFactory;->getPhone(I)Lcom/android/internal/telephony/Phone;

    move-result-object v0

    iput-object v0, p0, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 99
    :goto_0
    iget-object v0, p0, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-interface {v0}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v3, "data_roaming"

    invoke-static {v0, v3, v2}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    if-eqz v0, :cond_2

    move v0, v1

    :goto_1
    iput-boolean v0, p0, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;->mMobileDataRoamEnabled:Z

    .line 104
    iput v2, p0, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;->mSelectedMode:I

    .line 105
    iget-boolean v0, p0, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;->mMobileDataRoamEnabled:Z

    if-eqz v0, :cond_0

    .line 107
    iget-object v0, p0, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-interface {v0}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v3, "domestic_data_roaming"

    invoke-static {v0, v3, v2}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    if-eqz v0, :cond_3

    :goto_2
    iput v1, p0, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;->mSelectedMode:I

    .line 112
    :cond_0
    iget-object v0, p0, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;->mMobileDataRoamingModePreference:Landroid/preference/ListPreference;

    iget v1, p0, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;->mSelectedMode:I

    invoke-virtual {v0, v1}, Landroid/preference/ListPreference;->setValueIndex(I)V

    .line 114
    iget-boolean v0, p0, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;->mMobileDataRoamEnabled:Z

    invoke-direct {p0, v0}, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;->setDataRoaming(Z)V

    .line 115
    return-void

    .line 96
    :cond_1
    invoke-static {}, Lcom/android/internal/telephony/PhoneFactory;->getDefaultPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v0

    iput-object v0, p0, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;->mPhone:Lcom/android/internal/telephony/Phone;

    goto :goto_0

    :cond_2
    move v0, v2

    .line 99
    goto :goto_1

    .line 107
    :cond_3
    const/4 v1, 0x2

    goto :goto_2
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/android/settings/multisimsettings/WrappingMultiSwitchPreference;)V
    .locals 3
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "dataRoamingSwitchPreference"    # Lcom/android/settings/multisimsettings/WrappingMultiSwitchPreference;

    .prologue
    const/4 v2, 0x0

    .line 55
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    iput v2, p0, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;->mSelectedMode:I

    .line 40
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 56
    const-string v0, "NokiaDataRoamEnabler"

    const-string v1, " creation"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 58
    iput-object p1, p0, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;->mContext:Landroid/content/Context;

    .line 60
    iput-object p2, p0, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;->mMobileDataRoamPreference:Lcom/android/settings/multisimsettings/WrappingMultiSwitchPreference;

    .line 61
    iput v2, p0, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;->mSubscription:I

    .line 62
    invoke-static {}, Landroid/telephony/MSimTelephonyManager;->getDefault()Landroid/telephony/MSimTelephonyManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/telephony/MSimTelephonyManager;->isMultiSimEnabled()Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;->mIsMultiSimEnabled:Z

    .line 65
    iget-boolean v0, p0, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;->mIsMultiSimEnabled:Z

    if-eqz v0, :cond_0

    .line 66
    iget v0, p0, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;->mSubscription:I

    invoke-static {v0}, Lcom/codeaurora/telephony/msim/MSimPhoneFactory;->getPhone(I)Lcom/android/internal/telephony/Phone;

    move-result-object v0

    iput-object v0, p0, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 71
    :goto_0
    iget-object v0, p0, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-interface {v0}, Lcom/android/internal/telephony/Phone;->getDataRoamingEnabled()Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;->mMobileDataRoamEnabled:Z

    .line 72
    iget-boolean v0, p0, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;->mMobileDataRoamEnabled:Z

    invoke-direct {p0, v0}, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;->setDataRoaming(Z)V

    .line 73
    return-void

    .line 68
    :cond_0
    invoke-static {}, Lcom/android/internal/telephony/PhoneFactory;->getDefaultPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v0

    iput-object v0, p0, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;->mPhone:Lcom/android/internal/telephony/Phone;

    goto :goto_0
.end method

.method static synthetic access$000(Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;)Z
    .locals 1
    .param p0, "x0"    # Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;

    .prologue
    .line 29
    iget-boolean v0, p0, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;->mOkClicked:Z

    return v0
.end method

.method static synthetic access$002(Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;Z)Z
    .locals 0
    .param p0, "x0"    # Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;
    .param p1, "x1"    # Z

    .prologue
    .line 29
    iput-boolean p1, p0, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;->mOkClicked:Z

    return p1
.end method

.method static synthetic access$100(Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;)Lcom/android/settings/multisimsettings/WrappingMultiSwitchPreference;
    .locals 1
    .param p0, "x0"    # Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;

    .prologue
    .line 29
    iget-object v0, p0, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;->mMobileDataRoamPreference:Lcom/android/settings/multisimsettings/WrappingMultiSwitchPreference;

    return-object v0
.end method

.method static synthetic access$200(Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;Z)V
    .locals 0
    .param p0, "x0"    # Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;
    .param p1, "x1"    # Z

    .prologue
    .line 29
    invoke-direct {p0, p1}, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;->setRoamingSummary(Z)V

    return-void
.end method

.method static synthetic access$300(Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;Z)V
    .locals 0
    .param p0, "x0"    # Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;
    .param p1, "x1"    # Z

    .prologue
    .line 29
    invoke-direct {p0, p1}, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;->setDataRoaming(Z)V

    return-void
.end method

.method private changeRoamStatus(Landroid/content/Context;Z)V
    .locals 4
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "isChecked"    # Z

    .prologue
    const/4 v3, 0x0

    .line 190
    const-string v0, "NokiaDataRoamEnabler"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "changeRoamStatus: MobileDataRoam = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 191
    if-eqz p2, :cond_0

    .line 193
    iput-boolean v3, p0, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;->mOkClicked:Z

    .line 194
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0b00f7

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const v1, 0x1040014

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const v1, 0x1010355

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setIconAttribute(I)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const v1, 0x1040013

    new-instance v2, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler$3;

    invoke-direct {v2, p0}, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler$3;-><init>(Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const v1, 0x1040009

    new-instance v2, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler$2;

    invoke-direct {v2, p0}, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler$2;-><init>(Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object v0

    new-instance v1, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler$1;

    invoke-direct {v1, p0}, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler$1;-><init>(Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;)V

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 245
    :goto_0
    return-void

    .line 242
    :cond_0
    invoke-direct {p0, v3}, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;->setDataRoaming(Z)V

    .line 243
    invoke-direct {p0, v3}, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;->setRoamingSummary(Z)V

    goto :goto_0
.end method

.method private setDataRoaming(Z)V
    .locals 10
    .param p1, "enabled"    # Z

    .prologue
    const/4 v6, 0x1

    const/4 v7, 0x0

    .line 277
    iget-object v5, p0, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;->mMobileDataRoamingModePreference:Landroid/preference/ListPreference;

    if-eqz v5, :cond_3

    .line 278
    const/4 v1, 0x0

    .line 279
    .local v1, "mode":I
    if-eqz p1, :cond_1

    .line 280
    iget-object v5, p0, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;->mMobileDataRoamingModePreference:Landroid/preference/ListPreference;

    invoke-virtual {v5}, Landroid/preference/ListPreference;->getValue()Ljava/lang/String;

    move-result-object v4

    .line 281
    .local v4, "value":Ljava/lang/String;
    if-eqz v4, :cond_0

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    .end local v1    # "mode":I
    :goto_0
    iput v1, p0, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;->mSelectedMode:I

    .line 286
    .end local v4    # "value":Ljava/lang/String;
    .restart local v1    # "mode":I
    :goto_1
    packed-switch v1, :pswitch_data_0

    .line 288
    const-string v5, "NokiaDataRoamEnabler"

    const-string v8, "mode DISABLED"

    invoke-static {v5, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 293
    :goto_2
    iget-object v5, p0, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-interface {v5}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v8

    const-string v9, "domestic_data_roaming"

    if-ne v1, v6, :cond_2

    move v5, v6

    :goto_3
    invoke-static {v8, v9, v5}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 297
    iget-object v5, p0, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;->mMobileDataRoamingModePreference:Landroid/preference/ListPreference;

    invoke-virtual {v5, v1}, Landroid/preference/ListPreference;->setValueIndex(I)V

    .line 304
    .end local v1    # "mode":I
    :goto_4
    iget-boolean v5, p0, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;->mIsMultiSimEnabled:Z

    if-eqz v5, :cond_5

    .line 305
    invoke-static {}, Landroid/telephony/MSimTelephonyManager;->getDefault()Landroid/telephony/MSimTelephonyManager;

    move-result-object v5

    invoke-virtual {v5}, Landroid/telephony/MSimTelephonyManager;->getPhoneCount()I

    move-result v2

    .line 307
    .local v2, "numPhones":I
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_5
    if-ge v0, v2, :cond_6

    .line 308
    iget-object v5, p0, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-interface {v5}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v8

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "data_roaming"

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    if-eqz p1, :cond_4

    move v5, v6

    :goto_6
    invoke-static {v8, v9, v5}, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 312
    const-string v5, "NokiaDataRoamEnabler"

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Set Data Roaming for SUB-sub"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " is "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v5, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 307
    add-int/lit8 v0, v0, 0x1

    goto :goto_5

    .line 281
    .end local v0    # "i":I
    .end local v2    # "numPhones":I
    .restart local v1    # "mode":I
    .restart local v4    # "value":Ljava/lang/String;
    :cond_0
    const/4 v1, 0x2

    goto :goto_0

    .line 284
    .end local v4    # "value":Ljava/lang/String;
    :cond_1
    const/4 v1, 0x0

    iput v1, p0, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;->mSelectedMode:I

    goto :goto_1

    .line 289
    :pswitch_0
    const-string v5, "NokiaDataRoamEnabler"

    const-string v8, "mode DOMESTIC"

    invoke-static {v5, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2

    .line 290
    :pswitch_1
    const-string v5, "NokiaDataRoamEnabler"

    const-string v8, "mode ALL_NETW"

    invoke-static {v5, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_2

    :cond_2
    move v5, v7

    .line 293
    goto :goto_3

    .line 301
    .end local v1    # "mode":I
    :cond_3
    iget-object v5, p0, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-interface {v5}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v5

    const-string v8, "domestic_data_roaming"

    invoke-static {v5, v8, v7}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    goto :goto_4

    .restart local v0    # "i":I
    .restart local v2    # "numPhones":I
    :cond_4
    move v5, v7

    .line 308
    goto :goto_6

    .line 316
    .end local v0    # "i":I
    .end local v2    # "numPhones":I
    :cond_5
    iget-object v5, p0, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-interface {v5}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v8

    const-string v9, "data_roaming"

    if-eqz p1, :cond_8

    move v5, v6

    :goto_7
    invoke-static {v8, v9, v5}, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 319
    const-string v5, "NokiaDataRoamEnabler"

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Set Data Roaming for SUB-sub 0 is "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v5, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 324
    :cond_6
    invoke-static {}, Landroid/telephony/MSimTelephonyManager;->getDefault()Landroid/telephony/MSimTelephonyManager;

    move-result-object v5

    invoke-virtual {v5}, Landroid/telephony/MSimTelephonyManager;->getPreferredDataSubscription()I

    move-result v3

    .line 326
    .local v3, "sub":I
    iget-object v5, p0, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-interface {v5, p1}, Lcom/android/internal/telephony/Phone;->setDataRoamingEnabled(Z)V

    .line 327
    const-string v5, "NokiaDataRoamEnabler"

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Set Data Roaming for DDS-"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " is "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v5, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 329
    iget-object v5, p0, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-interface {v5}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v5

    const-string v8, "data_roaming"

    invoke-static {v5, v8, v7}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v5

    if-eqz v5, :cond_9

    :goto_8
    iput-boolean v6, p0, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;->mMobileDataRoamEnabled:Z

    .line 333
    iget-object v5, p0, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;->mMobileDataRoamPreference:Lcom/android/settings/multisimsettings/WrappingMultiSwitchPreference;

    if-eqz v5, :cond_7

    .line 334
    iget-object v5, p0, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;->mMobileDataRoamPreference:Lcom/android/settings/multisimsettings/WrappingMultiSwitchPreference;

    iget-boolean v6, p0, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;->mMobileDataRoamEnabled:Z

    invoke-virtual {v5, v6}, Landroid/preference/TwoStatePreference;->setChecked(Z)V

    .line 336
    :cond_7
    iget-boolean v5, p0, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;->mMobileDataRoamEnabled:Z

    invoke-direct {p0, v5}, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;->setRoamingSummary(Z)V

    .line 337
    const-string v5, "NokiaDataRoamEnabler"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "setDataRoaming: MobileDataRoam = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-boolean v7, p0, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;->mMobileDataRoamEnabled:Z

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 340
    return-void

    .end local v3    # "sub":I
    :cond_8
    move v5, v7

    .line 316
    goto/16 :goto_7

    .restart local v3    # "sub":I
    :cond_9
    move v6, v7

    .line 329
    goto :goto_8

    .line 286
    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method private setRoamingSummary(Z)V
    .locals 4
    .param p1, "roaming"    # Z

    .prologue
    .line 248
    iget-object v2, p0, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;->mMobileDataRoamPreference:Lcom/android/settings/multisimsettings/WrappingMultiSwitchPreference;

    if-eqz v2, :cond_2

    .line 249
    if-eqz p1, :cond_1

    .line 250
    iget-object v2, p0, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;->mMobileDataRoamPreference:Lcom/android/settings/multisimsettings/WrappingMultiSwitchPreference;

    const v3, 0x7f0b00f3

    invoke-virtual {v2, v3}, Landroid/preference/Preference;->setSummary(I)V

    .line 271
    :cond_0
    :goto_0
    return-void

    .line 252
    :cond_1
    iget-object v2, p0, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;->mMobileDataRoamPreference:Lcom/android/settings/multisimsettings/WrappingMultiSwitchPreference;

    const v3, 0x7f0b00f4

    invoke-virtual {v2, v3}, Landroid/preference/Preference;->setSummary(I)V

    goto :goto_0

    .line 254
    :cond_2
    iget-object v2, p0, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;->mMobileDataRoamingModePreference:Landroid/preference/ListPreference;

    if-eqz v2, :cond_0

    .line 255
    const/4 v0, 0x0

    .line 256
    .local v0, "mode":I
    if-eqz p1, :cond_4

    .line 257
    iget-object v2, p0, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;->mMobileDataRoamingModePreference:Landroid/preference/ListPreference;

    invoke-virtual {v2}, Landroid/preference/ListPreference;->getValue()Ljava/lang/String;

    move-result-object v1

    .line 258
    .local v1, "value":Ljava/lang/String;
    if-eqz v1, :cond_3

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    .end local v0    # "mode":I
    :goto_1
    iput v0, p0, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;->mSelectedMode:I

    .line 267
    .end local v1    # "value":Ljava/lang/String;
    .restart local v0    # "mode":I
    :goto_2
    iget-object v2, p0, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;->mMobileDataRoamingModePreference:Landroid/preference/ListPreference;

    iget-object v3, p0, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;->mMobileDataRoamingModePreference:Landroid/preference/ListPreference;

    invoke-virtual {v3}, Landroid/preference/ListPreference;->getEntries()[Ljava/lang/CharSequence;

    move-result-object v3

    aget-object v3, v3, v0

    invoke-virtual {v2, v3}, Landroid/preference/ListPreference;->setSummary(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 258
    .restart local v1    # "value":Ljava/lang/String;
    :cond_3
    const/4 v0, 0x2

    goto :goto_1

    .line 262
    .end local v1    # "value":Ljava/lang/String;
    :cond_4
    iget v0, p0, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;->mSelectedMode:I

    .line 263
    iget-object v2, p0, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;->mMobileDataRoamingModePreference:Landroid/preference/ListPreference;

    invoke-virtual {v2, v0}, Landroid/preference/ListPreference;->setValueIndex(I)V

    goto :goto_2
.end method


# virtual methods
.method public onPreferenceChange(Landroid/preference/Preference;Ljava/lang/Object;)Z
    .locals 5
    .param p1, "preference"    # Landroid/preference/Preference;
    .param p2, "objValue"    # Ljava/lang/Object;

    .prologue
    const/4 v4, 0x1

    .line 120
    iget-object v1, p0, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;->mMobileDataRoamPreference:Lcom/android/settings/multisimsettings/WrappingMultiSwitchPreference;

    if-eqz v1, :cond_1

    .line 121
    const-string v2, "NokiaDataRoamEnabler"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Object isChecked = "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    move-object v1, p2

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 122
    const-string v1, "NokiaDataRoamEnabler"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "MobileDataRoam = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-boolean v3, p0, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;->mMobileDataRoamEnabled:Z

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 123
    iget-boolean v2, p0, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;->mMobileDataRoamEnabled:Z

    move-object v1, p2

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eq v2, v1, :cond_0

    .line 124
    iget-object v1, p0, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;->mContext:Landroid/content/Context;

    check-cast p2, Ljava/lang/Boolean;

    .end local p2    # "objValue":Ljava/lang/Object;
    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    invoke-direct {p0, v1, v2}, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;->changeRoamStatus(Landroid/content/Context;Z)V

    .line 150
    :cond_0
    :goto_0
    return v4

    .line 126
    .restart local p2    # "objValue":Ljava/lang/Object;
    :cond_1
    iget-object v1, p0, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;->mMobileDataRoamingModePreference:Landroid/preference/ListPreference;

    if-eqz v1, :cond_0

    .line 127
    const-string v1, "NokiaDataRoamEnabler"

    const-string v2, "onPreferenceChange: mode "

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 128
    check-cast p2, Ljava/lang/String;

    .end local p2    # "objValue":Ljava/lang/Object;
    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    .line 129
    .local v0, "mode":I
    iget v1, p0, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;->mSelectedMode:I

    if-eq v0, v1, :cond_2

    .line 130
    packed-switch v0, :pswitch_data_0

    .line 133
    const-string v1, "NokiaDataRoamEnabler"

    const-string v2, "DISABLED"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 134
    iget-object v1, p0, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;->mContext:Landroid/content/Context;

    const/4 v2, 0x0

    invoke-direct {p0, v1, v2}, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;->changeRoamStatus(Landroid/content/Context;Z)V

    goto :goto_0

    .line 137
    :pswitch_0
    const-string v1, "NokiaDataRoamEnabler"

    const-string v2, "DOMESTIC"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 138
    iget-object v1, p0, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;->mContext:Landroid/content/Context;

    invoke-direct {p0, v1, v4}, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;->changeRoamStatus(Landroid/content/Context;Z)V

    goto :goto_0

    .line 141
    :pswitch_1
    const-string v1, "NokiaDataRoamEnabler"

    const-string v2, "ALL_NETW"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 142
    iget-object v1, p0, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;->mContext:Landroid/content/Context;

    invoke-direct {p0, v1, v4}, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;->changeRoamStatus(Landroid/content/Context;Z)V

    goto :goto_0

    .line 146
    :cond_2
    const-string v1, "NokiaDataRoamEnabler"

    const-string v2, "same as current selected"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 130
    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method public pause()V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 182
    iget-object v0, p0, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;->mMobileDataRoamPreference:Lcom/android/settings/multisimsettings/WrappingMultiSwitchPreference;

    if-eqz v0, :cond_1

    .line 183
    iget-object v0, p0, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;->mMobileDataRoamPreference:Lcom/android/settings/multisimsettings/WrappingMultiSwitchPreference;

    invoke-virtual {v0, v1}, Landroid/preference/Preference;->setOnPreferenceChangeListener(Landroid/preference/Preference$OnPreferenceChangeListener;)V

    .line 187
    :cond_0
    :goto_0
    return-void

    .line 184
    :cond_1
    iget-object v0, p0, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;->mMobileDataRoamingModePreference:Landroid/preference/ListPreference;

    if-eqz v0, :cond_0

    .line 185
    iget-object v0, p0, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;->mMobileDataRoamingModePreference:Landroid/preference/ListPreference;

    invoke-virtual {v0, v1}, Landroid/preference/Preference;->setOnPreferenceChangeListener(Landroid/preference/Preference$OnPreferenceChangeListener;)V

    goto :goto_0
.end method

.method public resume()V
    .locals 4

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 155
    const-string v0, "NokiaDataRoamEnabler"

    const-string v3, "resume, read state of the DataRoam"

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 157
    iget-object v0, p0, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-interface {v0}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v3, "data_roaming"

    invoke-static {v0, v3, v2}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    if-eqz v0, :cond_1

    move v0, v1

    :goto_0
    iput-boolean v0, p0, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;->mMobileDataRoamEnabled:Z

    .line 161
    iget-object v0, p0, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;->mMobileDataRoamPreference:Lcom/android/settings/multisimsettings/WrappingMultiSwitchPreference;

    if-eqz v0, :cond_2

    .line 162
    iget-object v0, p0, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;->mMobileDataRoamPreference:Lcom/android/settings/multisimsettings/WrappingMultiSwitchPreference;

    invoke-virtual {v0, p0}, Landroid/preference/Preference;->setOnPreferenceChangeListener(Landroid/preference/Preference$OnPreferenceChangeListener;)V

    .line 177
    :cond_0
    :goto_1
    iget-boolean v0, p0, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;->mMobileDataRoamEnabled:Z

    invoke-direct {p0, v0}, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;->setDataRoaming(Z)V

    .line 179
    return-void

    :cond_1
    move v0, v2

    .line 157
    goto :goto_0

    .line 163
    :cond_2
    iget-object v0, p0, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;->mMobileDataRoamingModePreference:Landroid/preference/ListPreference;

    if-eqz v0, :cond_0

    .line 164
    iget-object v0, p0, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;->mMobileDataRoamingModePreference:Landroid/preference/ListPreference;

    invoke-virtual {v0, p0}, Landroid/preference/Preference;->setOnPreferenceChangeListener(Landroid/preference/Preference$OnPreferenceChangeListener;)V

    .line 166
    iput v2, p0, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;->mSelectedMode:I

    .line 167
    iget-boolean v0, p0, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;->mMobileDataRoamEnabled:Z

    if-eqz v0, :cond_3

    .line 169
    iget-object v0, p0, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-interface {v0}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v3, "domestic_data_roaming"

    invoke-static {v0, v3, v2}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    if-eqz v0, :cond_4

    :goto_2
    iput v1, p0, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;->mSelectedMode:I

    .line 174
    :cond_3
    iget-object v0, p0, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;->mMobileDataRoamingModePreference:Landroid/preference/ListPreference;

    iget v1, p0, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;->mSelectedMode:I

    invoke-virtual {v0, v1}, Landroid/preference/ListPreference;->setValueIndex(I)V

    goto :goto_1

    .line 169
    :cond_4
    const/4 v1, 0x2

    goto :goto_2
.end method
