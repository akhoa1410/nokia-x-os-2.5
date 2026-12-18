.class public Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;
.super Landroid/preference/Preference;
.source "MultiSimSwitchPreference.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# instance fields
.field private mContext:Landroid/content/Context;

.field private mHandler:Landroid/os/Handler;

.field private mIsAttached:Z

.field private mMobileDataMode:Z

.field private mMultiSimHandler:Landroid/os/Handler;

.field private mNotAirplaneMode:Z

.field private mPreferredSubscription:I

.field private mToggleSim1:Lcom/android/settings/multisimsettings/NokiaToggleButton;

.field private mToggleSim2:Lcom/android/settings/multisimsettings/NokiaToggleButton;

.field private mType:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    .line 49
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 50
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;

    .prologue
    .line 44
    invoke-direct {p0, p1, p2}, Landroid/preference/Preference;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 173
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;->mNotAirplaneMode:Z

    .line 275
    new-instance v0, Lcom/android/settings/multisimsettings/MultiSimSwitchPreference$1;

    invoke-direct {v0, p0}, Lcom/android/settings/multisimsettings/MultiSimSwitchPreference$1;-><init>(Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;)V

    iput-object v0, p0, Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;->mHandler:Landroid/os/Handler;

    .line 45
    iput-object p1, p0, Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;->mContext:Landroid/content/Context;

    .line 46
    return-void
.end method

.method static synthetic access$000(Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;)Landroid/os/Handler;
    .locals 1
    .param p0, "x0"    # Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;

    .prologue
    .line 23
    iget-object v0, p0, Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;->mMultiSimHandler:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$100(Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;)V
    .locals 0
    .param p0, "x0"    # Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;

    .prologue
    .line 23
    invoke-direct {p0}, Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;->handlePreferredSubscriptionChanged()V

    return-void
.end method

.method static synthetic access$200(Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;)Landroid/content/Context;
    .locals 1
    .param p0, "x0"    # Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;

    .prologue
    .line 23
    iget-object v0, p0, Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;->mContext:Landroid/content/Context;

    return-object v0
.end method

.method private getPreferredSubscription(I)I
    .locals 1
    .param p1, "type"    # I

    .prologue
    .line 261
    const/4 v0, 0x0

    .line 263
    .local v0, "preferredSubscription":I
    sparse-switch p1, :sswitch_data_0

    .line 272
    :goto_0
    return v0

    .line 265
    :sswitch_0
    invoke-static {}, Lcom/codeaurora/telephony/msim/MSimPhoneFactory;->getVoiceSubscription()I

    move-result v0

    .line 266
    goto :goto_0

    .line 268
    :sswitch_1
    invoke-static {}, Lcom/codeaurora/telephony/msim/MSimPhoneFactory;->getDataSubscription()I

    move-result v0

    goto :goto_0

    .line 263
    nop

    :sswitch_data_0
    .sparse-switch
        0x190 -> :sswitch_0
        0x1f4 -> :sswitch_1
    .end sparse-switch
.end method

.method private handlePreferredSubscriptionChanged()V
    .locals 4

    .prologue
    .line 222
    iget v1, p0, Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;->mType:I

    invoke-direct {p0, v1}, Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;->getPreferredSubscription(I)I

    move-result v0

    .line 224
    .local v0, "preferredSubscription":I
    const-string v1, "MultiSimSwitchPreference"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "handlePreferredSubscriptionChanged: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " change from "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, p0, Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;->mPreferredSubscription:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 225
    iget v1, p0, Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;->mPreferredSubscription:I

    if-ne v0, v1, :cond_0

    .line 227
    const-string v1, "MultiSimSwitchPreference"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "set default subscription fails on "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, p0, Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;->mType:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 235
    :goto_0
    return-void

    .line 229
    :cond_0
    iput v0, p0, Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;->mPreferredSubscription:I

    .line 231
    const-string v1, "MultiSimSwitchPreference"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "now default subscription is : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, p0, Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;->mPreferredSubscription:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " on "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, p0, Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;->mType:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 233
    iget v1, p0, Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;->mPreferredSubscription:I

    invoke-virtual {p0, v1}, Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;->setCheckStatus(I)V

    goto :goto_0
.end method


# virtual methods
.method public handleAlwaysAskChange(Z)V
    .locals 4
    .param p1, "flag"    # Z

    .prologue
    const/4 v3, 0x0

    .line 127
    invoke-static {p1}, Lcom/codeaurora/telephony/msim/MSimPhoneFactory;->setPromptEnabled(Z)V

    .line 128
    invoke-static {p1}, Lcom/codeaurora/telephony/msim/MSimPhoneFactory;->setSMSPromptEnabled(Z)V

    .line 129
    const/4 v0, 0x1

    if-ne p1, v0, :cond_1

    invoke-static {}, Lcom/codeaurora/telephony/msim/MSimPhoneFactory;->getPrioritySubscription()I

    move-result v0

    if-eqz v0, :cond_1

    .line 131
    const-string v0, "MultiSimSwitchPreference"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleAlwaysAskChange enable: priority sub from "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {}, Lcom/codeaurora/telephony/msim/MSimPhoneFactory;->getPrioritySubscription()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " to "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 134
    invoke-static {v3}, Lcom/codeaurora/telephony/msim/MSimPhoneFactory;->setPrioritySubscription(I)V

    .line 135
    invoke-static {}, Lcom/codeaurora/telephony/msim/SubscriptionManager;->getInstance()Lcom/codeaurora/telephony/msim/SubscriptionManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/codeaurora/telephony/msim/SubscriptionManager;->sendDefaultSubsInfo()V

    .line 145
    :cond_0
    :goto_0
    return-void

    .line 136
    :cond_1
    if-nez p1, :cond_0

    invoke-static {}, Lcom/codeaurora/telephony/msim/MSimPhoneFactory;->getPrioritySubscription()I

    move-result v0

    invoke-static {}, Lcom/codeaurora/telephony/msim/MSimPhoneFactory;->getVoiceSubscription()I

    move-result v1

    if-eq v0, v1, :cond_0

    .line 139
    const-string v0, "MultiSimSwitchPreference"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleAlwaysAskChange disable: priority sub from "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {}, Lcom/codeaurora/telephony/msim/MSimPhoneFactory;->getPrioritySubscription()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " to "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {}, Lcom/codeaurora/telephony/msim/MSimPhoneFactory;->getVoiceSubscription()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 142
    invoke-static {}, Lcom/codeaurora/telephony/msim/MSimPhoneFactory;->getVoiceSubscription()I

    move-result v0

    invoke-static {v0}, Lcom/codeaurora/telephony/msim/MSimPhoneFactory;->setPrioritySubscription(I)V

    .line 143
    invoke-static {}, Lcom/codeaurora/telephony/msim/SubscriptionManager;->getInstance()Lcom/codeaurora/telephony/msim/SubscriptionManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/codeaurora/telephony/msim/SubscriptionManager;->sendDefaultSubsInfo()V

    goto :goto_0
.end method

.method protected onAttachedToActivity()V
    .locals 1

    .prologue
    .line 338
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;->mIsAttached:Z

    .line 339
    return-void
.end method

.method protected onBindView(Landroid/view/View;)V
    .locals 1
    .param p1, "view"    # Landroid/view/View;

    .prologue
    .line 54
    invoke-super {p0, p1}, Landroid/preference/Preference;->onBindView(Landroid/view/View;)V

    .line 56
    iget-object v0, p0, Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;->mToggleSim1:Lcom/android/settings/multisimsettings/NokiaToggleButton;

    if-eqz v0, :cond_0

    .line 57
    iget-object v0, p0, Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;->mToggleSim1:Lcom/android/settings/multisimsettings/NokiaToggleButton;

    invoke-virtual {v0}, Lcom/android/settings/multisimsettings/NokiaToggleButton;->dismiss()V

    .line 59
    :cond_0
    iget-object v0, p0, Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;->mToggleSim2:Lcom/android/settings/multisimsettings/NokiaToggleButton;

    if-eqz v0, :cond_1

    .line 60
    iget-object v0, p0, Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;->mToggleSim2:Lcom/android/settings/multisimsettings/NokiaToggleButton;

    invoke-virtual {v0}, Lcom/android/settings/multisimsettings/NokiaToggleButton;->dismiss()V

    .line 62
    :cond_1
    const v0, 0x7f08004c

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/settings/multisimsettings/NokiaToggleButton;

    iput-object v0, p0, Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;->mToggleSim1:Lcom/android/settings/multisimsettings/NokiaToggleButton;

    .line 63
    const v0, 0x7f08004d

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/settings/multisimsettings/NokiaToggleButton;

    iput-object v0, p0, Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;->mToggleSim2:Lcom/android/settings/multisimsettings/NokiaToggleButton;

    .line 65
    iget-object v0, p0, Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;->mToggleSim1:Lcom/android/settings/multisimsettings/NokiaToggleButton;

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 66
    iget-object v0, p0, Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;->mToggleSim2:Lcom/android/settings/multisimsettings/NokiaToggleButton;

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 70
    iget-boolean v0, p0, Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;->mIsAttached:Z

    if-eqz v0, :cond_2

    .line 71
    invoke-virtual {p0}, Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;->resume()V

    .line 73
    :cond_2
    return-void
.end method

.method protected onPrepareForRemoval()V
    .locals 0

    .prologue
    .line 78
    invoke-super {p0}, Landroid/preference/Preference;->onPrepareForRemoval()V

    .line 79
    invoke-virtual {p0}, Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;->pause()V

    .line 80
    return-void
.end method

.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 6
    .param p1, "v"    # Landroid/view/View;
    .param p2, "event"    # Landroid/view/MotionEvent;

    .prologue
    const/4 v2, 0x1

    .line 316
    iget-object v3, p0, Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;->mToggleSim1:Lcom/android/settings/multisimsettings/NokiaToggleButton;

    if-ne p1, v3, :cond_1

    const/4 v0, 0x0

    .line 317
    .local v0, "preferredSubscription":I
    :goto_0
    const/4 v1, 0x1

    .line 318
    .local v1, "rt":Z
    const-string v3, "MultiSimSwitchPreference"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "onTouch: MotionEvent "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 319
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v3

    if-ne v3, v2, :cond_0

    .line 320
    iget v2, p0, Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;->mPreferredSubscription:I

    if-ne v0, v2, :cond_2

    .line 322
    const-string v2, "MultiSimSwitchPreference"

    const-string v3, "onTouch: preferred subscription not changed"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 331
    :goto_1
    const/4 v1, 0x0

    .line 333
    :cond_0
    return v1

    .end local v0    # "preferredSubscription":I
    .end local v1    # "rt":Z
    :cond_1
    move v0, v2

    .line 316
    goto :goto_0

    .line 323
    .restart local v0    # "preferredSubscription":I
    .restart local v1    # "rt":Z
    :cond_2
    iget-object v2, p0, Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;->mContext:Landroid/content/Context;

    invoke-static {v2}, Lcom/android/settings/SwitchAirplaneModeEnabler;->isAirplaneModeOn(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 325
    const-string v2, "MultiSimSwitchPreference"

    const-string v3, "onTouch: error! airplane is on"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 327
    :cond_3
    invoke-virtual {p0}, Landroid/preference/Preference;->isEnabled()Z

    move-result v2

    if-eqz v2, :cond_4

    .line 328
    iget v2, p0, Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;->mType:I

    invoke-virtual {p0, v2, v0}, Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;->setPreferredSubscription(II)V

    .line 329
    :cond_4
    const-string v2, "MultiSimSwitchPreference"

    const-string v3, "onTouch -> setPreferredSubscription"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1
.end method

.method public pause()V
    .locals 1

    .prologue
    .line 95
    iget-object v0, p0, Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;->mToggleSim1:Lcom/android/settings/multisimsettings/NokiaToggleButton;

    if-eqz v0, :cond_0

    .line 96
    iget-object v0, p0, Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;->mToggleSim1:Lcom/android/settings/multisimsettings/NokiaToggleButton;

    invoke-virtual {v0}, Lcom/android/settings/multisimsettings/NokiaToggleButton;->dismiss()V

    .line 98
    :cond_0
    iget-object v0, p0, Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;->mToggleSim2:Lcom/android/settings/multisimsettings/NokiaToggleButton;

    if-eqz v0, :cond_1

    .line 99
    iget-object v0, p0, Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;->mToggleSim2:Lcom/android/settings/multisimsettings/NokiaToggleButton;

    invoke-virtual {v0}, Lcom/android/settings/multisimsettings/NokiaToggleButton;->dismiss()V

    .line 101
    :cond_1
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;->mIsAttached:Z

    .line 102
    return-void
.end method

.method public resume()V
    .locals 3

    .prologue
    const/4 v2, 0x1

    .line 83
    iget-object v0, p0, Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;->mToggleSim1:Lcom/android/settings/multisimsettings/NokiaToggleButton;

    if-eqz v0, :cond_0

    .line 84
    iget-object v0, p0, Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;->mToggleSim1:Lcom/android/settings/multisimsettings/NokiaToggleButton;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/settings/multisimsettings/NokiaToggleButton;->setSub(I)V

    .line 86
    :cond_0
    iget-object v0, p0, Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;->mToggleSim2:Lcom/android/settings/multisimsettings/NokiaToggleButton;

    if-eqz v0, :cond_1

    .line 87
    iget-object v0, p0, Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;->mToggleSim2:Lcom/android/settings/multisimsettings/NokiaToggleButton;

    invoke-virtual {v0, v2}, Lcom/android/settings/multisimsettings/NokiaToggleButton;->setSub(I)V

    .line 89
    :cond_1
    invoke-virtual {p0}, Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;->updatePreferenceState()V

    .line 91
    iput-boolean v2, p0, Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;->mIsAttached:Z

    .line 92
    return-void
.end method

.method public setAirplaneMode(Z)V
    .locals 3
    .param p1, "enable"    # Z

    .prologue
    .line 175
    const-string v0, "MultiSimSwitchPreference"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setAirplaneMode "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 176
    iput-boolean p1, p0, Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;->mNotAirplaneMode:Z

    .line 177
    invoke-virtual {p0}, Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;->updatePreferenceState()V

    .line 178
    return-void
.end method

.method public setCheckStatus(I)V
    .locals 4
    .param p1, "sub"    # I

    .prologue
    const/4 v1, 0x0

    const/4 v3, 0x1

    .line 105
    iget-object v2, p0, Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;->mToggleSim1:Lcom/android/settings/multisimsettings/NokiaToggleButton;

    if-eqz v2, :cond_0

    iget-object v2, p0, Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;->mToggleSim2:Lcom/android/settings/multisimsettings/NokiaToggleButton;

    if-nez v2, :cond_1

    .line 124
    :cond_0
    :goto_0
    return-void

    .line 106
    :cond_1
    invoke-static {}, Lcom/codeaurora/telephony/msim/SubscriptionManager;->getInstance()Lcom/codeaurora/telephony/msim/SubscriptionManager;

    move-result-object v2

    if-eqz v2, :cond_2

    invoke-static {}, Lcom/codeaurora/telephony/msim/SubscriptionManager;->getInstance()Lcom/codeaurora/telephony/msim/SubscriptionManager;

    move-result-object v2

    invoke-virtual {v2}, Lcom/codeaurora/telephony/msim/SubscriptionManager;->getActiveSubscriptionsCount()I

    move-result v0

    .line 107
    .local v0, "count":I
    :goto_1
    if-ne v0, v3, :cond_4

    .line 108
    invoke-static {}, Lcom/codeaurora/telephony/msim/SubscriptionManager;->getInstance()Lcom/codeaurora/telephony/msim/SubscriptionManager;

    move-result-object v2

    invoke-virtual {v2, v3}, Lcom/codeaurora/telephony/msim/SubscriptionManager;->isSubActive(I)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 109
    iget-object v2, p0, Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;->mToggleSim2:Lcom/android/settings/multisimsettings/NokiaToggleButton;

    invoke-virtual {v2, v3}, Landroid/widget/ToggleButton;->setChecked(Z)V

    .line 110
    iget-object v2, p0, Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;->mToggleSim1:Lcom/android/settings/multisimsettings/NokiaToggleButton;

    invoke-virtual {v2, v1}, Landroid/widget/ToggleButton;->setChecked(Z)V

    goto :goto_0

    .end local v0    # "count":I
    :cond_2
    move v0, v1

    .line 106
    goto :goto_1

    .line 112
    .restart local v0    # "count":I
    :cond_3
    iget-object v2, p0, Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;->mToggleSim1:Lcom/android/settings/multisimsettings/NokiaToggleButton;

    invoke-virtual {v2, v3}, Landroid/widget/ToggleButton;->setChecked(Z)V

    .line 113
    iget-object v2, p0, Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;->mToggleSim2:Lcom/android/settings/multisimsettings/NokiaToggleButton;

    invoke-virtual {v2, v1}, Landroid/widget/ToggleButton;->setChecked(Z)V

    goto :goto_0

    .line 116
    :cond_4
    if-ne p1, v3, :cond_5

    .line 117
    iget-object v2, p0, Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;->mToggleSim2:Lcom/android/settings/multisimsettings/NokiaToggleButton;

    invoke-virtual {v2, v3}, Landroid/widget/ToggleButton;->setChecked(Z)V

    .line 118
    iget-object v2, p0, Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;->mToggleSim1:Lcom/android/settings/multisimsettings/NokiaToggleButton;

    invoke-virtual {v2, v1}, Landroid/widget/ToggleButton;->setChecked(Z)V

    goto :goto_0

    .line 120
    :cond_5
    iget-object v2, p0, Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;->mToggleSim1:Lcom/android/settings/multisimsettings/NokiaToggleButton;

    invoke-virtual {v2, v3}, Landroid/widget/ToggleButton;->setChecked(Z)V

    .line 121
    iget-object v2, p0, Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;->mToggleSim2:Lcom/android/settings/multisimsettings/NokiaToggleButton;

    invoke-virtual {v2, v1}, Landroid/widget/ToggleButton;->setChecked(Z)V

    goto :goto_0
.end method

.method public setEnabled(Z)V
    .locals 1
    .param p1, "enabled"    # Z

    .prologue
    .line 166
    iget-object v0, p0, Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;->mToggleSim1:Lcom/android/settings/multisimsettings/NokiaToggleButton;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;->mToggleSim2:Lcom/android/settings/multisimsettings/NokiaToggleButton;

    if-eqz v0, :cond_0

    .line 167
    iget-object v0, p0, Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;->mToggleSim1:Lcom/android/settings/multisimsettings/NokiaToggleButton;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 168
    iget-object v0, p0, Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;->mToggleSim2:Lcom/android/settings/multisimsettings/NokiaToggleButton;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 170
    :cond_0
    invoke-super {p0, p1}, Landroid/preference/Preference;->setEnabled(Z)V

    .line 171
    return-void
.end method

.method public setMobileDataMode(Z)V
    .locals 3
    .param p1, "enable"    # Z

    .prologue
    .line 182
    const-string v0, "MultiSimSwitchPreference"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setMobileDataMode "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 183
    iput-boolean p1, p0, Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;->mMobileDataMode:Z

    .line 184
    invoke-virtual {p0}, Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;->updatePreferenceState()V

    .line 185
    return-void
.end method

.method public setPreferredSubscription(II)V
    .locals 6
    .param p1, "type"    # I
    .param p2, "subscription"    # I

    .prologue
    const/4 v5, 0x3

    const/4 v4, 0x0

    .line 238
    sparse-switch p1, :sswitch_data_0

    .line 258
    :goto_0
    return-void

    .line 240
    :sswitch_0
    const-string v2, "MultiSimSwitchPreference"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "setPreferredSubscription : priority sub from "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {}, Lcom/codeaurora/telephony/msim/MSimPhoneFactory;->getPrioritySubscription()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " to "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 243
    invoke-static {p2}, Lcom/codeaurora/telephony/msim/MSimPhoneFactory;->setPrioritySubscription(I)V

    .line 244
    invoke-static {p2}, Lcom/codeaurora/telephony/msim/MSimPhoneFactory;->setVoiceSubscription(I)V

    .line 245
    invoke-static {p2}, Lcom/codeaurora/telephony/msim/MSimPhoneFactory;->setSMSSubscription(I)V

    .line 246
    invoke-static {}, Lcom/codeaurora/telephony/msim/SubscriptionManager;->getInstance()Lcom/codeaurora/telephony/msim/SubscriptionManager;

    move-result-object v2

    invoke-virtual {v2}, Lcom/codeaurora/telephony/msim/SubscriptionManager;->sendDefaultSubsInfo()V

    .line 247
    invoke-direct {p0}, Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;->handlePreferredSubscriptionChanged()V

    goto :goto_0

    .line 250
    :sswitch_1
    invoke-virtual {p0, v4}, Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;->setEnabled(Z)V

    .line 251
    iget-object v2, p0, Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;->mMultiSimHandler:Landroid/os/Handler;

    invoke-virtual {v2, v5}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    .line 252
    iget-object v2, p0, Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;->mMultiSimHandler:Landroid/os/Handler;

    const/4 v3, 0x2

    invoke-virtual {v2, v3}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    .line 253
    invoke-static {}, Lcom/codeaurora/telephony/msim/SubscriptionManager;->getInstance()Lcom/codeaurora/telephony/msim/SubscriptionManager;

    move-result-object v1

    .line 254
    .local v1, "subManager":Lcom/codeaurora/telephony/msim/SubscriptionManager;
    iget-object v2, p0, Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;->mHandler:Landroid/os/Handler;

    invoke-static {v2, v5, p2, v4}, Landroid/os/Message;->obtain(Landroid/os/Handler;III)Landroid/os/Message;

    move-result-object v0

    .line 255
    .local v0, "setDdsMsg":Landroid/os/Message;
    invoke-virtual {v1, p2, v0}, Lcom/codeaurora/telephony/msim/SubscriptionManager;->setDataSubscription(ILandroid/os/Message;)V

    goto :goto_0

    .line 238
    :sswitch_data_0
    .sparse-switch
        0x190 -> :sswitch_0
        0x1f4 -> :sswitch_1
    .end sparse-switch
.end method

.method public setType(ILandroid/os/Handler;)V
    .locals 0
    .param p1, "type"    # I
    .param p2, "handler"    # Landroid/os/Handler;

    .prologue
    .line 160
    iput p1, p0, Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;->mType:I

    .line 161
    iput-object p2, p0, Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;->mMultiSimHandler:Landroid/os/Handler;

    .line 162
    return-void
.end method

.method public updatePreferenceState()V
    .locals 6

    .prologue
    const/4 v5, 0x2

    .line 189
    const/4 v0, 0x0

    .line 190
    .local v0, "isEnabled":Z
    iget-object v3, p0, Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;->mContext:Landroid/content/Context;

    invoke-static {v3}, Lcom/android/settings/SwitchAirplaneModeEnabler;->isAirplaneModeOn(Landroid/content/Context;)Z

    move-result v1

    .line 191
    .local v1, "isOn":Z
    if-nez v1, :cond_0

    .line 194
    invoke-static {}, Lcom/codeaurora/telephony/msim/SubscriptionManager;->getInstance()Lcom/codeaurora/telephony/msim/SubscriptionManager;

    move-result-object v3

    if-eqz v3, :cond_0

    invoke-static {}, Lcom/codeaurora/telephony/msim/SubscriptionManager;->getInstance()Lcom/codeaurora/telephony/msim/SubscriptionManager;

    move-result-object v3

    invoke-virtual {v3}, Lcom/codeaurora/telephony/msim/SubscriptionManager;->getActiveSubscriptionsCount()I

    move-result v3

    if-ne v3, v5, :cond_0

    .line 196
    const/4 v0, 0x1

    .line 200
    :cond_0
    iget v3, p0, Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;->mType:I

    invoke-direct {p0, v3}, Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;->getPreferredSubscription(I)I

    move-result v2

    iput v2, p0, Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;->mPreferredSubscription:I

    .line 201
    .local v2, "sub":I
    iget v3, p0, Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;->mType:I

    const/16 v4, 0x190

    if-ne v3, v4, :cond_2

    .line 203
    invoke-static {}, Lcom/codeaurora/telephony/msim/MSimPhoneFactory;->isPromptEnabled()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 204
    const/4 v0, 0x0

    .line 215
    :cond_1
    :goto_0
    invoke-virtual {p0, v2}, Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;->setCheckStatus(I)V

    .line 217
    const-string v3, "MultiSimSwitchPreference"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "updatePreferenceStat setEnabled: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 218
    invoke-virtual {p0, v0}, Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;->setEnabled(Z)V

    .line 219
    return-void

    .line 206
    :cond_2
    iget v3, p0, Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;->mType:I

    const/16 v4, 0x1f4

    if-ne v3, v4, :cond_1

    .line 207
    iget-boolean v3, p0, Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;->mMobileDataMode:Z

    if-nez v3, :cond_3

    .line 208
    const/4 v0, 0x0

    goto :goto_0

    .line 209
    :cond_3
    iget-boolean v3, p0, Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;->mNotAirplaneMode:Z

    if-eqz v3, :cond_1

    invoke-static {}, Lcom/codeaurora/telephony/msim/SubscriptionManager;->getInstance()Lcom/codeaurora/telephony/msim/SubscriptionManager;

    move-result-object v3

    if-eqz v3, :cond_1

    invoke-static {}, Lcom/codeaurora/telephony/msim/SubscriptionManager;->getInstance()Lcom/codeaurora/telephony/msim/SubscriptionManager;

    move-result-object v3

    invoke-virtual {v3}, Lcom/codeaurora/telephony/msim/SubscriptionManager;->getActiveSubscriptionsCount()I

    move-result v3

    if-ne v3, v5, :cond_1

    .line 212
    const/4 v0, 0x1

    goto :goto_0
.end method
