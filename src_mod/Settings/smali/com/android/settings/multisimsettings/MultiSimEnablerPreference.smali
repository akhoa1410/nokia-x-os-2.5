.class public Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;
.super Lcom/android/settings/multisimsettings/WrappingMultiSwitchPreference;
.source "MultiSimEnablerPreference.java"

# interfaces
.implements Landroid/preference/Preference$OnPreferenceChangeListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/settings/multisimsettings/MultiSimEnablerPreference$EnablerBroadcastReceiver;
    }
.end annotation


# instance fields
.field private mActivateSub:Z

.field public mActiveSubId:I

.field private final mContext:Landroid/content/Context;

.field private mCurrentStr:Ljava/lang/String;

.field private mDialogString:Ljava/lang/String;

.field private mHandler:Landroid/os/Handler;

.field private mMSimTelephonyManager:Landroid/telephony/MSimTelephonyManager;

.field private mParentHandler:Landroid/os/Handler;

.field private mReceiver:Lcom/android/settings/multisimsettings/MultiSimEnablerPreference$EnablerBroadcastReceiver;

.field private mRegistered:Z

.field private mRequest:Z

.field private mShowAlertDialog:Z

.field private mState:Z

.field private mSubscription:Lcom/codeaurora/telephony/msim/Subscription;

.field private mSubscriptionId:I

.field private mSubscriptionManager:Lcom/codeaurora/telephony/msim/SubscriptionManager;

.field private mSummary:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    .line 259
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 260
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;

    .prologue
    const/4 v1, 0x0

    .line 252
    invoke-direct {p0, p1, p2}, Lcom/android/settings/multisimsettings/WrappingMultiSwitchPreference;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 92
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mShowAlertDialog:Z

    .line 93
    new-instance v0, Lcom/codeaurora/telephony/msim/Subscription;

    invoke-direct {v0}, Lcom/codeaurora/telephony/msim/Subscription;-><init>()V

    iput-object v0, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mSubscription:Lcom/codeaurora/telephony/msim/Subscription;

    .line 97
    iput-object v1, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mDialogString:Ljava/lang/String;

    .line 98
    iput-object v1, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mParentHandler:Landroid/os/Handler;

    .line 100
    const/4 v0, -0x1

    iput v0, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mActiveSubId:I

    .line 101
    const-string v0, ""

    iput-object v0, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mCurrentStr:Ljava/lang/String;

    .line 105
    new-instance v0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference$1;

    invoke-direct {v0, p0}, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference$1;-><init>(Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;)V

    iput-object v0, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mHandler:Landroid/os/Handler;

    .line 253
    iput-object p1, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mContext:Landroid/content/Context;

    .line 254
    invoke-static {}, Lcom/codeaurora/telephony/msim/SubscriptionManager;->getInstance()Lcom/codeaurora/telephony/msim/SubscriptionManager;

    move-result-object v0

    iput-object v0, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mSubscriptionManager:Lcom/codeaurora/telephony/msim/SubscriptionManager;

    .line 255
    iget-object v0, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mContext:Landroid/content/Context;

    const-string v1, "phone_msim"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/MSimTelephonyManager;

    iput-object v0, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mMSimTelephonyManager:Landroid/telephony/MSimTelephonyManager;

    .line 256
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;
    .param p3, "defStyle"    # I

    .prologue
    const/4 v1, 0x0

    .line 245
    invoke-direct {p0, p1, p2, p3}, Lcom/android/settings/multisimsettings/WrappingMultiSwitchPreference;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 92
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mShowAlertDialog:Z

    .line 93
    new-instance v0, Lcom/codeaurora/telephony/msim/Subscription;

    invoke-direct {v0}, Lcom/codeaurora/telephony/msim/Subscription;-><init>()V

    iput-object v0, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mSubscription:Lcom/codeaurora/telephony/msim/Subscription;

    .line 97
    iput-object v1, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mDialogString:Ljava/lang/String;

    .line 98
    iput-object v1, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mParentHandler:Landroid/os/Handler;

    .line 100
    const/4 v0, -0x1

    iput v0, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mActiveSubId:I

    .line 101
    const-string v0, ""

    iput-object v0, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mCurrentStr:Ljava/lang/String;

    .line 105
    new-instance v0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference$1;

    invoke-direct {v0, p0}, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference$1;-><init>(Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;)V

    iput-object v0, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mHandler:Landroid/os/Handler;

    .line 246
    iput-object p1, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mContext:Landroid/content/Context;

    .line 247
    invoke-static {}, Lcom/codeaurora/telephony/msim/SubscriptionManager;->getInstance()Lcom/codeaurora/telephony/msim/SubscriptionManager;

    move-result-object v0

    iput-object v0, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mSubscriptionManager:Lcom/codeaurora/telephony/msim/SubscriptionManager;

    .line 248
    iget-object v0, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mContext:Landroid/content/Context;

    const-string v1, "phone_msim"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/MSimTelephonyManager;

    iput-object v0, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mMSimTelephonyManager:Landroid/telephony/MSimTelephonyManager;

    .line 249
    return-void
.end method

.method static synthetic access$000(Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;
    .param p1, "x1"    # Ljava/lang/String;

    .prologue
    .line 68
    invoke-direct {p0, p1}, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->logd(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$100(Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;)I
    .locals 1
    .param p0, "x0"    # Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;

    .prologue
    .line 68
    iget v0, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mSubscriptionId:I

    return v0
.end method

.method static synthetic access$200(Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;)Lcom/codeaurora/telephony/msim/SubscriptionManager;
    .locals 1
    .param p0, "x0"    # Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;

    .prologue
    .line 68
    iget-object v0, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mSubscriptionManager:Lcom/codeaurora/telephony/msim/SubscriptionManager;

    return-object v0
.end method

.method static synthetic access$300(Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;)Z
    .locals 1
    .param p0, "x0"    # Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;

    .prologue
    .line 68
    invoke-direct {p0}, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->displayAlertDialog()Z

    move-result v0

    return v0
.end method

.method static synthetic access$402(Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;Z)Z
    .locals 0
    .param p0, "x0"    # Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;
    .param p1, "x1"    # Z

    .prologue
    .line 68
    iput-boolean p1, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mShowAlertDialog:Z

    return p1
.end method

.method static synthetic access$502(Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;Z)Z
    .locals 0
    .param p0, "x0"    # Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;
    .param p1, "x1"    # Z

    .prologue
    .line 68
    iput-boolean p1, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mActivateSub:Z

    return p1
.end method

.method static synthetic access$600(Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;

    .prologue
    .line 68
    iget-object v0, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mDialogString:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$602(Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;Ljava/lang/String;)Ljava/lang/String;
    .locals 0
    .param p0, "x0"    # Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;
    .param p1, "x1"    # Ljava/lang/String;

    .prologue
    .line 68
    iput-object p1, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mDialogString:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$700(Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;)V
    .locals 0
    .param p0, "x0"    # Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;

    .prologue
    .line 68
    invoke-direct {p0}, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->handleSetSubscriptionDone()V

    return-void
.end method

.method static synthetic access$800(Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;)Landroid/content/Context;
    .locals 1
    .param p0, "x0"    # Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;

    .prologue
    .line 68
    iget-object v0, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mContext:Landroid/content/Context;

    return-object v0
.end method

.method static synthetic access$900(Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;)Landroid/os/Handler;
    .locals 1
    .param p0, "x0"    # Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;

    .prologue
    .line 68
    iget-object v0, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mParentHandler:Landroid/os/Handler;

    return-object v0
.end method

.method private disableOrEnableSIMcard()V
    .locals 5

    .prologue
    const/4 v2, 0x0

    const/4 v1, 0x1

    .line 395
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "onClick: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-boolean v4, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mRequest:Z

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->logd(Ljava/lang/String;)V

    .line 396
    invoke-virtual {p0}, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->isAirplaneModeOn()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 398
    const-string v1, "airplane is on, show error!"

    invoke-direct {p0, v1}, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->logd(Ljava/lang/String;)V

    .line 399
    iget-object v1, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mContext:Landroid/content/Context;

    const v2, 0x7f0b07d0

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->showToastMessage(Ljava/lang/String;)V

    .line 441
    :goto_0
    return-void

    .line 403
    :cond_0
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1
    iget-object v3, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mMSimTelephonyManager:Landroid/telephony/MSimTelephonyManager;

    invoke-virtual {v3}, Landroid/telephony/MSimTelephonyManager;->getPhoneCount()I

    move-result v3

    if-ge v0, v3, :cond_1

    .line 404
    iget-object v3, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mMSimTelephonyManager:Landroid/telephony/MSimTelephonyManager;

    invoke-virtual {v3, v0}, Landroid/telephony/MSimTelephonyManager;->getCallState(I)I

    move-result v3

    if-eqz v3, :cond_3

    .line 408
    iget-object v3, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mMSimTelephonyManager:Landroid/telephony/MSimTelephonyManager;

    invoke-virtual {v3, v2}, Landroid/telephony/MSimTelephonyManager;->getCallState(I)I

    move-result v3

    if-eqz v3, :cond_1

    iget-object v3, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mMSimTelephonyManager:Landroid/telephony/MSimTelephonyManager;

    invoke-virtual {v3, v1}, Landroid/telephony/MSimTelephonyManager;->getCallState(I)I

    move-result v3

    if-nez v3, :cond_2

    .line 420
    :cond_1
    iget-boolean v3, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mRequest:Z

    if-nez v3, :cond_6

    .line 421
    iget-object v3, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mSubscriptionManager:Lcom/codeaurora/telephony/msim/SubscriptionManager;

    invoke-virtual {v3}, Lcom/codeaurora/telephony/msim/SubscriptionManager;->getActiveSubscriptionsCount()I

    move-result v3

    if-le v3, v1, :cond_4

    .line 422
    iput-boolean v1, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mShowAlertDialog:Z

    .line 423
    invoke-virtual {p0, v2}, Landroid/preference/Preference;->setEnabled(Z)V

    .line 424
    iget-boolean v1, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mRequest:Z

    invoke-direct {p0, v1}, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->sendCommand(Z)V

    goto :goto_0

    .line 414
    :cond_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "call state "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " is not idle, show error!"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->logd(Ljava/lang/String;)V

    .line 415
    iget-object v1, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mContext:Landroid/content/Context;

    const v2, 0x7f0b07d4

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->showToastMessage(Ljava/lang/String;)V

    goto :goto_0

    .line 403
    :cond_3
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 427
    :cond_4
    const-string v3, "only one is active,can not do"

    invoke-direct {p0, v3}, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->logd(Ljava/lang/String;)V

    .line 428
    iget-object v3, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mContext:Landroid/content/Context;

    const v4, 0x7f0b07d1

    invoke-virtual {v3, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->showToastMessage(Ljava/lang/String;)V

    .line 429
    iget-boolean v3, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mRequest:Z

    if-nez v3, :cond_5

    :goto_2
    invoke-virtual {p0, v1}, Landroid/preference/TwoStatePreference;->setChecked(Z)V

    goto :goto_0

    :cond_5
    move v1, v2

    goto :goto_2

    .line 434
    :cond_6
    const-string v3, "enable, do it"

    invoke-direct {p0, v3}, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->logd(Ljava/lang/String;)V

    .line 435
    iput-boolean v1, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mShowAlertDialog:Z

    .line 436
    invoke-virtual {p0, v2}, Landroid/preference/Preference;->setEnabled(Z)V

    .line 437
    iput-boolean v1, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mActivateSub:Z

    .line 438
    iget-boolean v1, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mRequest:Z

    invoke-direct {p0, v1}, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->sendCommand(Z)V

    goto/16 :goto_0
.end method

.method private displayAlertDialog()Z
    .locals 6

    .prologue
    const/4 v4, 0x1

    const/4 v3, 0x0

    .line 205
    const-string v5, "displayAlertDialog"

    invoke-direct {p0, v5}, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->logd(Ljava/lang/String;)V

    .line 207
    iget-object v5, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mParentHandler:Landroid/os/Handler;

    if-nez v5, :cond_0

    .line 222
    :goto_0
    return v3

    .line 210
    :cond_0
    iget-object v5, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mParentHandler:Landroid/os/Handler;

    invoke-virtual {v5, v3}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    .line 211
    .local v1, "message":Landroid/os/Message;
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 212
    .local v0, "b":Landroid/os/Bundle;
    const-string v3, "needDismiss"

    invoke-virtual {v0, v3, v4}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 213
    invoke-virtual {v1, v0}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    .line 214
    iget-object v3, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mParentHandler:Landroid/os/Handler;

    invoke-virtual {v3, v1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 216
    iget-object v3, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mDialogString:Ljava/lang/String;

    if-eqz v3, :cond_1

    .line 217
    iget-object v3, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mDialogString:Ljava/lang/String;

    invoke-direct {p0, v3}, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->resultToMsg(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 218
    .local v2, "userMessage":Ljava/lang/String;
    if-eqz v2, :cond_1

    .line 219
    invoke-direct {p0, v2}, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->showToastMessage(Ljava/lang/String;)V

    .end local v2    # "userMessage":Ljava/lang/String;
    :cond_1
    move v3, v4

    .line 222
    goto :goto_0
.end method

.method private handleSetSubscriptionDone()V
    .locals 3

    .prologue
    .line 193
    invoke-direct {p0}, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->updateSummary()V

    .line 195
    iget-object v0, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mSubscription:Lcom/codeaurora/telephony/msim/Subscription;

    iget-object v1, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mSubscriptionManager:Lcom/codeaurora/telephony/msim/SubscriptionManager;

    iget v2, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mSubscriptionId:I

    invoke-virtual {v1, v2}, Lcom/codeaurora/telephony/msim/SubscriptionManager;->getCurrentSubscription(I)Lcom/codeaurora/telephony/msim/Subscription;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/codeaurora/telephony/msim/Subscription;->copyFrom(Lcom/codeaurora/telephony/msim/Subscription;)Lcom/codeaurora/telephony/msim/Subscription;

    .line 196
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "handleSetSubscriptionDone mActivateSub = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mActivateSub:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " ,"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "mShowAlertDialog = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mShowAlertDialog:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->logd(Ljava/lang/String;)V

    .line 198
    iget-boolean v0, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mActivateSub:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mShowAlertDialog:Z

    if-eqz v0, :cond_0

    .line 199
    invoke-direct {p0}, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->displayAlertDialog()Z

    .line 201
    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mShowAlertDialog:Z

    .line 202
    return-void
.end method

.method public static isSimLocked()Z
    .locals 5

    .prologue
    .line 178
    const/4 v2, 0x0

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    .line 179
    .local v1, "retVal":Ljava/lang/Boolean;
    const-string v2, "ro.device.simlock"

    invoke-static {v2}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 181
    .local v0, "persoLockEnabled":Ljava/lang/String;
    if-eqz v0, :cond_1

    const-string v2, "1"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 182
    const-string v2, "0"

    const-string v3, "device.card_valid"

    invoke-static {v3}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    const-string v2, "0"

    const-string v3, "device.card_2_valid"

    invoke-static {v3}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 184
    :cond_0
    const/4 v2, 0x1

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    .line 187
    :cond_1
    const-string v2, "MultiSimEnablerPreference"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "isSimLocked: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 188
    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    return v2
.end method

.method private logd(Ljava/lang/String;)V
    .locals 2
    .param p1, "msg"    # Ljava/lang/String;

    .prologue
    .line 378
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "MultiSimEnablerPreference("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mSubscriptionId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 379
    return-void
.end method

.method private resultToMsg(Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    .param p1, "result"    # Ljava/lang/String;

    .prologue
    .line 226
    const-string v0, "ACTIVATE FAILED"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 227
    iget-object v0, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mContext:Landroid/content/Context;

    const v1, 0x7f0b07fc

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 241
    :goto_0
    return-object v0

    .line 229
    :cond_0
    const-string v0, "DEACTIVATE FAILED"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 230
    iget-object v0, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mContext:Landroid/content/Context;

    const v1, 0x7f0b07ff

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 232
    :cond_1
    const-string v0, "DEACTIVATE NOT SUPPORTED"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 233
    iget-object v0, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mContext:Landroid/content/Context;

    const v1, 0x7f0b0800

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 235
    :cond_2
    const-string v0, "ACTIVATE NOT SUPPORTED"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 236
    iget-object v0, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mContext:Landroid/content/Context;

    const v1, 0x7f0b07fd

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 238
    :cond_3
    const-string v0, "NO CHANGE IN SUBSCRIPTION"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 239
    iget-object v0, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mContext:Landroid/content/Context;

    const v1, 0x7f0b0802

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 241
    :cond_4
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private sendCommand(Z)V
    .locals 12
    .param p1, "enabled"    # Z

    .prologue
    const/4 v11, 0x0

    const/4 v10, 0x3

    const/4 v9, 0x2

    const v7, 0x1869f

    .line 306
    iget-object v5, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mParentHandler:Landroid/os/Handler;

    if-nez v5, :cond_1

    .line 358
    :cond_0
    :goto_0
    return-void

    .line 309
    :cond_1
    iget-object v5, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mMSimTelephonyManager:Landroid/telephony/MSimTelephonyManager;

    invoke-virtual {v5}, Landroid/telephony/MSimTelephonyManager;->getPhoneCount()I

    move-result v1

    .line 310
    .local v1, "count":I
    new-instance v4, Lcom/codeaurora/telephony/msim/SubscriptionData;

    invoke-direct {v4, v1}, Lcom/codeaurora/telephony/msim/SubscriptionData;-><init>(I)V

    .line 311
    .local v4, "subData":Lcom/codeaurora/telephony/msim/SubscriptionData;
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_1
    if-ge v2, v1, :cond_2

    .line 312
    iget-object v5, v4, Lcom/codeaurora/telephony/msim/SubscriptionData;->subscription:[Lcom/codeaurora/telephony/msim/Subscription;

    aget-object v5, v5, v2

    iget-object v6, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mSubscriptionManager:Lcom/codeaurora/telephony/msim/SubscriptionManager;

    invoke-virtual {v6, v2}, Lcom/codeaurora/telephony/msim/SubscriptionManager;->getCurrentSubscription(I)Lcom/codeaurora/telephony/msim/Subscription;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/codeaurora/telephony/msim/Subscription;->copyFrom(Lcom/codeaurora/telephony/msim/Subscription;)Lcom/codeaurora/telephony/msim/Subscription;

    .line 311
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 314
    :cond_2
    if-eqz p1, :cond_5

    .line 315
    iget-object v5, v4, Lcom/codeaurora/telephony/msim/SubscriptionData;->subscription:[Lcom/codeaurora/telephony/msim/Subscription;

    iget v6, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mSubscriptionId:I

    aget-object v5, v5, v6

    iget-object v5, v5, Lcom/codeaurora/telephony/msim/Subscription;->subStatus:Lcom/codeaurora/telephony/msim/Subscription$SubscriptionStatus;

    sget-object v6, Lcom/codeaurora/telephony/msim/Subscription$SubscriptionStatus;->SUB_ACTIVATED:Lcom/codeaurora/telephony/msim/Subscription$SubscriptionStatus;

    if-ne v5, v6, :cond_3

    .line 316
    const-string v5, "sendCommand(): SUB Already activated, resume()"

    invoke-direct {p0, v5}, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->logd(Ljava/lang/String;)V

    .line 317
    invoke-virtual {p0}, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->resume()V

    goto :goto_0

    .line 320
    :cond_3
    iget-object v5, v4, Lcom/codeaurora/telephony/msim/SubscriptionData;->subscription:[Lcom/codeaurora/telephony/msim/Subscription;

    iget v6, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mSubscriptionId:I

    iget-object v7, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mSubscriptionManager:Lcom/codeaurora/telephony/msim/SubscriptionManager;

    iget v8, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mSubscriptionId:I

    invoke-virtual {v7, v8}, Lcom/codeaurora/telephony/msim/SubscriptionManager;->setDefaultApp(I)Lcom/codeaurora/telephony/msim/Subscription;

    move-result-object v7

    aput-object v7, v5, v6

    .line 321
    iget-object v5, v4, Lcom/codeaurora/telephony/msim/SubscriptionData;->subscription:[Lcom/codeaurora/telephony/msim/Subscription;

    iget v6, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mSubscriptionId:I

    aget-object v5, v5, v6

    if-nez v5, :cond_4

    .line 322
    const-string v5, "sendCommand(): SUB activating failed, no sim or some other error, resume()"

    invoke-direct {p0, v5}, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->logd(Ljava/lang/String;)V

    .line 323
    invoke-virtual {p0}, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->resume()V

    goto :goto_0

    .line 326
    :cond_4
    iget-object v5, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mSubscriptionManager:Lcom/codeaurora/telephony/msim/SubscriptionManager;

    iget v6, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mSubscriptionId:I

    iget-object v7, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mHandler:Landroid/os/Handler;

    invoke-virtual {v5, v6, v7, v10, v11}, Lcom/codeaurora/telephony/msim/SubscriptionManager;->registerForSubscriptionActivated(ILandroid/os/Handler;ILjava/lang/Object;)V

    .line 343
    :goto_2
    iget-object v5, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mParentHandler:Landroid/os/Handler;

    const/4 v6, 0x1

    invoke-virtual {v5, v6}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v3

    .line 344
    .local v3, "message":Landroid/os/Message;
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 345
    .local v0, "b":Landroid/os/Bundle;
    const-string v5, "mSubId"

    iget v6, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mSubscriptionId:I

    invoke-virtual {v0, v5, v6}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 346
    const-string v5, "mEnabled"

    invoke-virtual {v0, v5, p1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 347
    invoke-virtual {v3, v0}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    .line 348
    iget-object v5, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mParentHandler:Landroid/os/Handler;

    invoke-virtual {v5, v3}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 350
    iget-object v5, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mSubscriptionManager:Lcom/codeaurora/telephony/msim/SubscriptionManager;

    invoke-virtual {v5, v4}, Lcom/codeaurora/telephony/msim/SubscriptionManager;->setSubscription(Lcom/codeaurora/telephony/msim/SubscriptionData;)Z

    move-result v5

    if-nez v5, :cond_0

    .line 351
    const-string v5, "sendCommand(): SUB Already done, resume()"

    invoke-direct {p0, v5}, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->logd(Ljava/lang/String;)V

    .line 352
    if-eqz p1, :cond_7

    .line 353
    iget-object v5, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mHandler:Landroid/os/Handler;

    iget-object v6, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mHandler:Landroid/os/Handler;

    invoke-virtual {v6, v10}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    goto/16 :goto_0

    .line 329
    .end local v0    # "b":Landroid/os/Bundle;
    .end local v3    # "message":Landroid/os/Message;
    :cond_5
    iget-object v5, v4, Lcom/codeaurora/telephony/msim/SubscriptionData;->subscription:[Lcom/codeaurora/telephony/msim/Subscription;

    iget v6, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mSubscriptionId:I

    aget-object v5, v5, v6

    iget-object v5, v5, Lcom/codeaurora/telephony/msim/Subscription;->subStatus:Lcom/codeaurora/telephony/msim/Subscription$SubscriptionStatus;

    sget-object v6, Lcom/codeaurora/telephony/msim/Subscription$SubscriptionStatus;->SUB_DEACTIVATED:Lcom/codeaurora/telephony/msim/Subscription$SubscriptionStatus;

    if-ne v5, v6, :cond_6

    .line 330
    const-string v5, "sendCommand(): SUB Already deactivated, resume()"

    invoke-direct {p0, v5}, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->logd(Ljava/lang/String;)V

    .line 331
    invoke-virtual {p0}, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->resume()V

    goto/16 :goto_0

    .line 334
    :cond_6
    iget-object v5, v4, Lcom/codeaurora/telephony/msim/SubscriptionData;->subscription:[Lcom/codeaurora/telephony/msim/Subscription;

    iget v6, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mSubscriptionId:I

    aget-object v5, v5, v6

    iput v7, v5, Lcom/codeaurora/telephony/msim/Subscription;->slotId:I

    .line 335
    iget-object v5, v4, Lcom/codeaurora/telephony/msim/SubscriptionData;->subscription:[Lcom/codeaurora/telephony/msim/Subscription;

    iget v6, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mSubscriptionId:I

    aget-object v5, v5, v6

    iput v7, v5, Lcom/codeaurora/telephony/msim/Subscription;->m3gppIndex:I

    .line 336
    iget-object v5, v4, Lcom/codeaurora/telephony/msim/SubscriptionData;->subscription:[Lcom/codeaurora/telephony/msim/Subscription;

    iget v6, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mSubscriptionId:I

    aget-object v5, v5, v6

    iput v7, v5, Lcom/codeaurora/telephony/msim/Subscription;->m3gpp2Index:I

    .line 337
    iget-object v5, v4, Lcom/codeaurora/telephony/msim/SubscriptionData;->subscription:[Lcom/codeaurora/telephony/msim/Subscription;

    iget v6, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mSubscriptionId:I

    aget-object v5, v5, v6

    iget v6, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mSubscriptionId:I

    iput v6, v5, Lcom/codeaurora/telephony/msim/Subscription;->subId:I

    .line 338
    iget-object v5, v4, Lcom/codeaurora/telephony/msim/SubscriptionData;->subscription:[Lcom/codeaurora/telephony/msim/Subscription;

    iget v6, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mSubscriptionId:I

    aget-object v5, v5, v6

    sget-object v6, Lcom/codeaurora/telephony/msim/Subscription$SubscriptionStatus;->SUB_DEACTIVATE:Lcom/codeaurora/telephony/msim/Subscription$SubscriptionStatus;

    iput-object v6, v5, Lcom/codeaurora/telephony/msim/Subscription;->subStatus:Lcom/codeaurora/telephony/msim/Subscription$SubscriptionStatus;

    .line 339
    iget-object v5, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mSubscriptionManager:Lcom/codeaurora/telephony/msim/SubscriptionManager;

    iget v6, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mSubscriptionId:I

    iget-object v7, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mHandler:Landroid/os/Handler;

    invoke-virtual {v5, v6, v7, v9, v11}, Lcom/codeaurora/telephony/msim/SubscriptionManager;->registerForSubscriptionDeactivated(ILandroid/os/Handler;ILjava/lang/Object;)V

    goto/16 :goto_2

    .line 355
    .restart local v0    # "b":Landroid/os/Bundle;
    .restart local v3    # "message":Landroid/os/Message;
    :cond_7
    iget-object v5, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mHandler:Landroid/os/Handler;

    iget-object v6, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mHandler:Landroid/os/Handler;

    invoke-virtual {v6, v9}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    goto/16 :goto_0
.end method

.method private showToastMessage(Ljava/lang/String;)V
    .locals 2
    .param p1, "msg"    # Ljava/lang/String;

    .prologue
    .line 444
    iget-object v0, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mContext:Landroid/content/Context;

    const/4 v1, 0x1

    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 448
    return-void
.end method

.method private updateSummary()V
    .locals 5

    .prologue
    .line 361
    iget-object v3, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mSubscriptionManager:Lcom/codeaurora/telephony/msim/SubscriptionManager;

    iget v4, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mSubscriptionId:I

    invoke-virtual {v3, v4}, Lcom/codeaurora/telephony/msim/SubscriptionManager;->isSubActive(I)Z

    move-result v0

    .line 362
    .local v0, "isActivated":Z
    iget-object v3, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mMSimTelephonyManager:Landroid/telephony/MSimTelephonyManager;

    iget v4, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mSubscriptionId:I

    invoke-virtual {v3, v4}, Landroid/telephony/MSimTelephonyManager;->hasIccCard(I)Z

    move-result v1

    .line 363
    .local v1, "isSim":Z
    invoke-static {}, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->isSimLocked()Z

    move-result v2

    .line 365
    .local v2, "isSimLocked":Z
    if-eqz v0, :cond_0

    if-eqz v1, :cond_0

    invoke-virtual {p0}, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->isAirplaneModeOn()Z

    move-result v3

    if-nez v3, :cond_0

    if-nez v2, :cond_0

    .line 366
    const/4 v3, 0x1

    iput-boolean v3, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mState:Z

    .line 367
    iget-object v3, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mContext:Landroid/content/Context;

    const v4, 0x7f0b07e2

    invoke-virtual {v3, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mSummary:Ljava/lang/String;

    .line 372
    :goto_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "updateSummary() setSummary: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mSummary:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->logd(Ljava/lang/String;)V

    .line 373
    iget-object v3, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mSummary:Ljava/lang/String;

    invoke-virtual {p0, v3}, Landroid/preference/Preference;->setSummary(Ljava/lang/CharSequence;)V

    .line 374
    iget-boolean v3, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mState:Z

    invoke-virtual {p0, v3}, Landroid/preference/TwoStatePreference;->setChecked(Z)V

    .line 375
    return-void

    .line 369
    :cond_0
    const/4 v3, 0x0

    iput-boolean v3, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mState:Z

    .line 370
    iget-object v3, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mContext:Landroid/content/Context;

    const v4, 0x7f0b07e1

    invoke-virtual {v3, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mSummary:Ljava/lang/String;

    goto :goto_0
.end method


# virtual methods
.method public isAirplaneModeOn()Z
    .locals 3

    .prologue
    const/4 v0, 0x0

    .line 173
    iget-object v1, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v2, "airplane_mode_on"

    invoke-static {v1, v2, v0}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v1

    if-eqz v1, :cond_0

    const/4 v0, 0x1

    :cond_0
    return v0
.end method

.method protected onBindView(Landroid/view/View;)V
    .locals 1
    .param p1, "view"    # Landroid/view/View;

    .prologue
    .line 264
    invoke-super {p0, p1}, Lcom/android/settings/multisimsettings/WrappingMultiSwitchPreference;->onBindView(Landroid/view/View;)V

    .line 265
    const-string v0, "onBindView()"

    invoke-direct {p0, v0}, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->logd(Ljava/lang/String;)V

    .line 266
    invoke-virtual {p0, p0}, Landroid/preference/Preference;->setOnPreferenceChangeListener(Landroid/preference/Preference$OnPreferenceChangeListener;)V

    .line 267
    invoke-virtual {p0}, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->resume()V

    .line 268
    return-void
.end method

.method public onPreferenceChange(Landroid/preference/Preference;Ljava/lang/Object;)Z
    .locals 3
    .param p1, "preference"    # Landroid/preference/Preference;
    .param p2, "newValue"    # Ljava/lang/Object;

    .prologue
    .line 383
    check-cast p2, Ljava/lang/Boolean;

    .end local p2    # "newValue":Ljava/lang/Object;
    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    .line 384
    .local v0, "isChecked":Z
    iput-boolean v0, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mRequest:Z

    .line 385
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onPreferenceChange: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-boolean v2, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mRequest:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->logd(Ljava/lang/String;)V

    .line 386
    invoke-direct {p0}, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->disableOrEnableSIMcard()V

    .line 388
    iget v1, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mSubscriptionId:I

    iput v1, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mActiveSubId:I

    .line 389
    invoke-virtual {p0}, Landroid/preference/Preference;->getSummary()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mCurrentStr:Ljava/lang/String;

    .line 390
    iget-object v1, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mCurrentStr:Ljava/lang/String;

    invoke-virtual {p0, v1}, Landroid/preference/Preference;->setSummary(Ljava/lang/CharSequence;)V

    .line 391
    const/4 v1, 0x1

    return v1
.end method

.method protected onPrepareForRemoval()V
    .locals 0

    .prologue
    .line 272
    invoke-super {p0}, Landroid/preference/Preference;->onPrepareForRemoval()V

    .line 273
    invoke-virtual {p0}, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->pause()V

    .line 274
    return-void
.end method

.method public pause()V
    .locals 2

    .prologue
    .line 298
    iget-boolean v0, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mRegistered:Z

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 299
    iget-object v0, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mSubscriptionManager:Lcom/codeaurora/telephony/msim/SubscriptionManager;

    iget-object v1, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mHandler:Landroid/os/Handler;

    invoke-virtual {v0, v1}, Lcom/codeaurora/telephony/msim/SubscriptionManager;->unRegisterForSetSubscriptionCompleted(Landroid/os/Handler;)V

    .line 300
    iget-object v0, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mReceiver:Lcom/android/settings/multisimsettings/MultiSimEnablerPreference$EnablerBroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 301
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mRegistered:Z

    .line 303
    :cond_0
    return-void
.end method

.method public resume()V
    .locals 5

    .prologue
    const/4 v4, 0x0

    const/4 v3, 0x1

    .line 284
    const-string v1, "resume()"

    invoke-direct {p0, v1}, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->logd(Ljava/lang/String;)V

    .line 285
    invoke-direct {p0}, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->updateSummary()V

    .line 286
    iget-boolean v1, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mRegistered:Z

    if-nez v1, :cond_0

    .line 287
    iget-object v1, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mSubscriptionManager:Lcom/codeaurora/telephony/msim/SubscriptionManager;

    iget-object v2, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mHandler:Landroid/os/Handler;

    invoke-virtual {v1, v2, v3, v4}, Lcom/codeaurora/telephony/msim/SubscriptionManager;->registerForSetSubscriptionCompleted(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 289
    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "android.intent.action.SIM_STATE_CHANGED"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 291
    .local v0, "mIntentFilter":Landroid/content/IntentFilter;
    new-instance v1, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference$EnablerBroadcastReceiver;

    invoke-direct {v1, p0, v4}, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference$EnablerBroadcastReceiver;-><init>(Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;Lcom/android/settings/multisimsettings/MultiSimEnablerPreference$1;)V

    iput-object v1, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mReceiver:Lcom/android/settings/multisimsettings/MultiSimEnablerPreference$EnablerBroadcastReceiver;

    .line 292
    iget-object v1, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mReceiver:Lcom/android/settings/multisimsettings/MultiSimEnablerPreference$EnablerBroadcastReceiver;

    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 293
    iput-boolean v3, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mRegistered:Z

    .line 295
    .end local v0    # "mIntentFilter":Landroid/content/IntentFilter;
    :cond_0
    return-void
.end method

.method public setSubscription(ILandroid/os/Handler;)V
    .locals 1
    .param p1, "subscription"    # I
    .param p2, "hanler"    # Landroid/os/Handler;

    .prologue
    .line 277
    iput p1, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mSubscriptionId:I

    .line 278
    iput-object p2, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->mParentHandler:Landroid/os/Handler;

    .line 279
    const-string v0, "setSubscription()"

    invoke-direct {p0, v0}, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->logd(Ljava/lang/String;)V

    .line 280
    invoke-virtual {p0}, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->resume()V

    .line 281
    return-void
.end method
