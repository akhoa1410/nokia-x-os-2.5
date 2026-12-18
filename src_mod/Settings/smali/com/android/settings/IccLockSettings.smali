.class public Lcom/android/settings/IccLockSettings;
.super Landroid/preference/PreferenceActivity;
.source "IccLockSettings.java"


# instance fields
.field private mDialogState:I

.field private mError:I

.field private mHandler:Landroid/os/Handler;

.field private mNewPin:Ljava/lang/String;

.field private mOldPin:Ljava/lang/String;

.field private mPhone:Lcom/android/internal/telephony/Phone;

.field private mPin:Ljava/lang/String;

.field private mPinDialog:Landroid/preference/Preference;

.field private mPinQueryOngoing:Z

.field private mPinToggle:Lcom/android/settings/multisimsettings/WrappingMultiSwitchPreference;

.field private mRes:Landroid/content/res/Resources;

.field private mSimInserted:Z

.field private final mSimStateReceiver:Landroid/content/BroadcastReceiver;

.field private mSubscription:I

.field private mToState:Z

.field private mUpin:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    .prologue
    .line 54
    invoke-direct {p0}, Landroid/preference/PreferenceActivity;-><init>()V

    .line 85
    const/4 v0, 0x0

    iput v0, p0, Lcom/android/settings/IccLockSettings;->mDialogState:I

    .line 117
    new-instance v0, Lcom/android/settings/IccLockSettings$1;

    invoke-direct {v0, p0}, Lcom/android/settings/IccLockSettings$1;-><init>(Lcom/android/settings/IccLockSettings;)V

    iput-object v0, p0, Lcom/android/settings/IccLockSettings;->mHandler:Landroid/os/Handler;

    .line 136
    new-instance v0, Lcom/android/settings/IccLockSettings$2;

    invoke-direct {v0, p0}, Lcom/android/settings/IccLockSettings$2;-><init>(Lcom/android/settings/IccLockSettings;)V

    iput-object v0, p0, Lcom/android/settings/IccLockSettings;->mSimStateReceiver:Landroid/content/BroadcastReceiver;

    return-void
.end method

.method static synthetic access$000(Lcom/android/settings/IccLockSettings;Landroid/os/AsyncResult;)V
    .locals 0
    .param p0, "x0"    # Lcom/android/settings/IccLockSettings;
    .param p1, "x1"    # Landroid/os/AsyncResult;

    .prologue
    .line 54
    invoke-direct {p0, p1}, Lcom/android/settings/IccLockSettings;->iccLockChanged(Landroid/os/AsyncResult;)V

    return-void
.end method

.method static synthetic access$100(Lcom/android/settings/IccLockSettings;Landroid/os/AsyncResult;)V
    .locals 0
    .param p0, "x0"    # Lcom/android/settings/IccLockSettings;
    .param p1, "x1"    # Landroid/os/AsyncResult;

    .prologue
    .line 54
    invoke-direct {p0, p1}, Lcom/android/settings/IccLockSettings;->iccPinChanged(Landroid/os/AsyncResult;)V

    return-void
.end method

.method static synthetic access$200(Lcom/android/settings/IccLockSettings;)V
    .locals 0
    .param p0, "x0"    # Lcom/android/settings/IccLockSettings;

    .prologue
    .line 54
    invoke-direct {p0}, Lcom/android/settings/IccLockSettings;->updatePreferences()V

    return-void
.end method

.method static synthetic access$300(Lcom/android/settings/IccLockSettings;)I
    .locals 1
    .param p0, "x0"    # Lcom/android/settings/IccLockSettings;

    .prologue
    .line 54
    iget v0, p0, Lcom/android/settings/IccLockSettings;->mSubscription:I

    return v0
.end method

.method static synthetic access$400(Lcom/android/settings/IccLockSettings;)V
    .locals 0
    .param p0, "x0"    # Lcom/android/settings/IccLockSettings;

    .prologue
    .line 54
    invoke-direct {p0}, Lcom/android/settings/IccLockSettings;->updateSimState()V

    return-void
.end method

.method static synthetic access$500(Lcom/android/settings/IccLockSettings;)Z
    .locals 1
    .param p0, "x0"    # Lcom/android/settings/IccLockSettings;

    .prologue
    .line 54
    iget-boolean v0, p0, Lcom/android/settings/IccLockSettings;->mSimInserted:Z

    return v0
.end method

.method static synthetic access$600(Lcom/android/settings/IccLockSettings;)Lcom/android/internal/telephony/Phone;
    .locals 1
    .param p0, "x0"    # Lcom/android/settings/IccLockSettings;

    .prologue
    .line 54
    iget-object v0, p0, Lcom/android/settings/IccLockSettings;->mPhone:Lcom/android/internal/telephony/Phone;

    return-object v0
.end method

.method static synthetic access$700(Lcom/android/settings/IccLockSettings;)Lcom/android/settings/multisimsettings/WrappingMultiSwitchPreference;
    .locals 1
    .param p0, "x0"    # Lcom/android/settings/IccLockSettings;

    .prologue
    .line 54
    iget-object v0, p0, Lcom/android/settings/IccLockSettings;->mPinToggle:Lcom/android/settings/multisimsettings/WrappingMultiSwitchPreference;

    return-object v0
.end method

.method static synthetic access$800(Lcom/android/settings/IccLockSettings;)Landroid/os/Handler;
    .locals 1
    .param p0, "x0"    # Lcom/android/settings/IccLockSettings;

    .prologue
    .line 54
    iget-object v0, p0, Lcom/android/settings/IccLockSettings;->mHandler:Landroid/os/Handler;

    return-object v0
.end method

.method private displayRetryCounter(Ljava/lang/String;)V
    .locals 6
    .param p1, "s"    # Ljava/lang/String;

    .prologue
    const/4 v5, 0x0

    .line 488
    iget-object v3, p0, Lcom/android/settings/IccLockSettings;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-interface {v3}, Lcom/android/internal/telephony/Phone;->getIccCard()Lcom/android/internal/telephony/IccCard;

    move-result-object v3

    invoke-interface {v3}, Lcom/android/internal/telephony/IccCard;->getIccPin1RetryCount()I

    move-result v0

    .line 489
    .local v0, "attempts":I
    if-ltz v0, :cond_1

    .line 490
    iget-boolean v3, p0, Lcom/android/settings/IccLockSettings;->mUpin:Z

    if-eqz v3, :cond_0

    const v2, 0x7f0b07eb

    .line 491
    .local v2, "id":I
    :goto_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/android/settings/IccLockSettings;->mRes:Landroid/content/res/Resources;

    invoke-virtual {v4, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 492
    .local v1, "displayMsg":Ljava/lang/String;
    invoke-static {p0, v1, v5}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v3

    invoke-virtual {v3}, Landroid/widget/Toast;->show()V

    .line 497
    .end local v1    # "displayMsg":Ljava/lang/String;
    .end local v2    # "id":I
    :goto_1
    return-void

    .line 490
    :cond_0
    const v2, 0x7f0b02f6

    goto :goto_0

    .line 494
    :cond_1
    iget-boolean v3, p0, Lcom/android/settings/IccLockSettings;->mUpin:Z

    if-eqz v3, :cond_2

    const v3, 0x7f0b07f3

    :goto_2
    invoke-static {p0, v3, v5}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v3

    invoke-virtual {v3}, Landroid/widget/Toast;->show()V

    goto :goto_1

    :cond_2
    const v3, 0x7f0b02f1

    goto :goto_2
.end method

.method private enablePreferencesConditionally()V
    .locals 4

    .prologue
    const v3, 0x7f0b02e5

    const v2, 0x7f0b02e2

    const/4 v1, 0x0

    .line 202
    iget-boolean v0, p0, Lcom/android/settings/IccLockSettings;->mSimInserted:Z

    if-eqz v0, :cond_1

    .line 203
    iget-boolean v0, p0, Lcom/android/settings/IccLockSettings;->mUpin:Z

    if-eqz v0, :cond_0

    .line 206
    iget-object v0, p0, Lcom/android/settings/IccLockSettings;->mPinToggle:Lcom/android/settings/multisimsettings/WrappingMultiSwitchPreference;

    invoke-virtual {v0, v1}, Landroid/preference/Preference;->setEnabled(Z)V

    .line 207
    iget-object v0, p0, Lcom/android/settings/IccLockSettings;->mPinToggle:Lcom/android/settings/multisimsettings/WrappingMultiSwitchPreference;

    const v1, 0x7f0b07f5

    invoke-virtual {v0, v1}, Landroid/preference/Preference;->setTitle(I)V

    .line 208
    iget-object v0, p0, Lcom/android/settings/IccLockSettings;->mPinToggle:Lcom/android/settings/multisimsettings/WrappingMultiSwitchPreference;

    const v1, 0x7f0b0748

    invoke-virtual {v0, v1}, Landroid/preference/TwoStatePreference;->setSummaryOn(I)V

    .line 209
    iget-object v0, p0, Lcom/android/settings/IccLockSettings;->mPinToggle:Lcom/android/settings/multisimsettings/WrappingMultiSwitchPreference;

    const v1, 0x7f0b0749

    invoke-virtual {v0, v1}, Landroid/preference/TwoStatePreference;->setSummaryOff(I)V

    .line 210
    iget-object v0, p0, Lcom/android/settings/IccLockSettings;->mPinDialog:Landroid/preference/Preference;

    const v1, 0x7f0b07ec

    invoke-virtual {v0, v1}, Landroid/preference/Preference;->setTitle(I)V

    .line 226
    :goto_0
    return-void

    .line 213
    :cond_0
    iget-object v0, p0, Lcom/android/settings/IccLockSettings;->mPinToggle:Lcom/android/settings/multisimsettings/WrappingMultiSwitchPreference;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/preference/Preference;->setEnabled(Z)V

    .line 214
    iget-object v0, p0, Lcom/android/settings/IccLockSettings;->mPinToggle:Lcom/android/settings/multisimsettings/WrappingMultiSwitchPreference;

    invoke-virtual {v0, v2}, Landroid/preference/Preference;->setTitle(I)V

    .line 215
    iget-object v0, p0, Lcom/android/settings/IccLockSettings;->mPinToggle:Lcom/android/settings/multisimsettings/WrappingMultiSwitchPreference;

    const v1, 0x7f0b02e3

    invoke-virtual {v0, v1}, Landroid/preference/TwoStatePreference;->setSummaryOn(I)V

    .line 216
    iget-object v0, p0, Lcom/android/settings/IccLockSettings;->mPinToggle:Lcom/android/settings/multisimsettings/WrappingMultiSwitchPreference;

    const v1, 0x7f0b02e4

    invoke-virtual {v0, v1}, Landroid/preference/TwoStatePreference;->setSummaryOff(I)V

    .line 217
    iget-object v0, p0, Lcom/android/settings/IccLockSettings;->mPinDialog:Landroid/preference/Preference;

    invoke-virtual {v0, v3}, Landroid/preference/Preference;->setTitle(I)V

    goto :goto_0

    .line 221
    :cond_1
    iget-object v0, p0, Lcom/android/settings/IccLockSettings;->mPinToggle:Lcom/android/settings/multisimsettings/WrappingMultiSwitchPreference;

    invoke-virtual {v0, v1}, Landroid/preference/Preference;->setEnabled(Z)V

    .line 222
    iget-object v0, p0, Lcom/android/settings/IccLockSettings;->mPinToggle:Lcom/android/settings/multisimsettings/WrappingMultiSwitchPreference;

    invoke-virtual {v0, v2}, Landroid/preference/Preference;->setTitle(I)V

    .line 223
    iget-object v0, p0, Lcom/android/settings/IccLockSettings;->mPinToggle:Lcom/android/settings/multisimsettings/WrappingMultiSwitchPreference;

    const v1, 0x7f0b078f

    invoke-virtual {v0, v1}, Landroid/preference/TwoStatePreference;->setSummaryOff(I)V

    .line 224
    iget-object v0, p0, Lcom/android/settings/IccLockSettings;->mPinDialog:Landroid/preference/Preference;

    invoke-virtual {v0, v3}, Landroid/preference/Preference;->setTitle(I)V

    goto :goto_0
.end method

.method private handleException(Ljava/lang/Throwable;I)V
    .locals 6
    .param p1, "exception"    # Ljava/lang/Throwable;
    .param p2, "requestType"    # I

    .prologue
    const v1, 0x7f0b07f1

    const v2, 0x7f0b02f5

    const/16 v5, 0x64

    const/4 v4, 0x0

    .line 402
    instance-of v3, p1, Lcom/android/internal/telephony/CommandException;

    if-eqz v3, :cond_8

    .line 403
    check-cast p1, Lcom/android/internal/telephony/CommandException;

    .end local p1    # "exception":Ljava/lang/Throwable;
    check-cast p1, Lcom/android/internal/telephony/CommandException;

    invoke-virtual {p1}, Lcom/android/internal/telephony/CommandException;->getCommandError()Lcom/android/internal/telephony/CommandException$Error;

    move-result-object v0

    .line 404
    .local v0, "err":Lcom/android/internal/telephony/CommandException$Error;
    sget-object v3, Lcom/android/internal/telephony/CommandException$Error;->REQUEST_NOT_SUPPORTED:Lcom/android/internal/telephony/CommandException$Error;

    if-ne v0, v3, :cond_4

    .line 406
    if-ne p2, v5, :cond_2

    .line 407
    iget-boolean v3, p0, Lcom/android/settings/IccLockSettings;->mUpin:Z

    if-eqz v3, :cond_1

    .line 413
    .local v1, "id":I
    :goto_0
    iget-object v2, p0, Lcom/android/settings/IccLockSettings;->mRes:Landroid/content/res/Resources;

    invoke-virtual {v2, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v2, v4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v2

    invoke-virtual {v2}, Landroid/widget/Toast;->show()V

    .line 428
    .end local v0    # "err":Lcom/android/internal/telephony/CommandException$Error;
    .end local v1    # "id":I
    :cond_0
    :goto_1
    return-void

    .restart local v0    # "err":Lcom/android/internal/telephony/CommandException$Error;
    :cond_1
    move v1, v2

    .line 407
    goto :goto_0

    .line 410
    :cond_2
    iget-boolean v2, p0, Lcom/android/settings/IccLockSettings;->mUpin:Z

    if-eqz v2, :cond_3

    const v1, 0x7f0b07ee

    .restart local v1    # "id":I
    :goto_2
    goto :goto_0

    .end local v1    # "id":I
    :cond_3
    const v1, 0x7f0b02f4

    goto :goto_2

    .line 415
    :cond_4
    if-ne p2, v5, :cond_6

    .line 416
    iget-boolean v3, p0, Lcom/android/settings/IccLockSettings;->mUpin:Z

    if-eqz v3, :cond_5

    .line 418
    .restart local v1    # "id":I
    :goto_3
    iget-object v2, p0, Lcom/android/settings/IccLockSettings;->mRes:Landroid/content/res/Resources;

    invoke-virtual {v2, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/android/settings/IccLockSettings;->displayRetryCounter(Ljava/lang/String;)V

    goto :goto_1

    .end local v1    # "id":I
    :cond_5
    move v1, v2

    .line 416
    goto :goto_3

    .line 420
    :cond_6
    iget-boolean v2, p0, Lcom/android/settings/IccLockSettings;->mUpin:Z

    if-eqz v2, :cond_7

    const v1, 0x7f0b07ed

    .line 422
    .restart local v1    # "id":I
    :goto_4
    iget-object v2, p0, Lcom/android/settings/IccLockSettings;->mRes:Landroid/content/res/Resources;

    invoke-virtual {v2, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/android/settings/IccLockSettings;->displayRetryCounter(Ljava/lang/String;)V

    goto :goto_1

    .line 420
    .end local v1    # "id":I
    :cond_7
    const v1, 0x7f0b02ef

    goto :goto_4

    .line 425
    .end local v0    # "err":Lcom/android/internal/telephony/CommandException$Error;
    .restart local p1    # "exception":Ljava/lang/Throwable;
    :cond_8
    instance-of v2, p1, Ljava/lang/RuntimeException;

    if-eqz v2, :cond_0

    .line 426
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v2, v4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v2

    invoke-virtual {v2}, Landroid/widget/Toast;->show()V

    goto :goto_1
.end method

.method private iccLockChanged(Landroid/os/AsyncResult;)V
    .locals 2
    .param p1, "ar"    # Landroid/os/AsyncResult;

    .prologue
    const/4 v1, 0x0

    .line 433
    iget-object v0, p0, Lcom/android/settings/IccLockSettings;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-interface {v0}, Lcom/android/internal/telephony/Phone;->getIccCard()Lcom/android/internal/telephony/IccCard;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/internal/telephony/IccCard;->getIccPin1Replaced()Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/settings/IccLockSettings;->mUpin:Z

    .line 434
    iget-object v0, p1, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-nez v0, :cond_3

    .line 435
    iget-boolean v0, p0, Lcom/android/settings/IccLockSettings;->mToState:Z

    if-eqz v0, :cond_1

    .line 436
    iget-boolean v0, p0, Lcom/android/settings/IccLockSettings;->mUpin:Z

    if-eqz v0, :cond_0

    const v0, 0x7f0b07f2

    :goto_0
    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 442
    :goto_1
    iget-object v0, p0, Lcom/android/settings/IccLockSettings;->mPinToggle:Lcom/android/settings/multisimsettings/WrappingMultiSwitchPreference;

    iget-boolean v1, p0, Lcom/android/settings/IccLockSettings;->mToState:Z

    invoke-virtual {v0, v1}, Landroid/preference/TwoStatePreference;->setChecked(Z)V

    .line 446
    :goto_2
    invoke-direct {p0}, Lcom/android/settings/IccLockSettings;->enablePreferencesConditionally()V

    .line 447
    invoke-direct {p0}, Lcom/android/settings/IccLockSettings;->updatePreferences()V

    .line 448
    invoke-direct {p0}, Lcom/android/settings/IccLockSettings;->resetDialogState()V

    .line 449
    return-void

    .line 436
    :cond_0
    const v0, 0x7f0b02f7

    goto :goto_0

    .line 439
    :cond_1
    iget-boolean v0, p0, Lcom/android/settings/IccLockSettings;->mUpin:Z

    if-eqz v0, :cond_2

    const v0, 0x7f0b07f0

    :goto_3
    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto :goto_1

    :cond_2
    const v0, 0x7f0b02f8

    goto :goto_3

    .line 444
    :cond_3
    iget-object v0, p1, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    const/16 v1, 0x64

    invoke-direct {p0, v0, v1}, Lcom/android/settings/IccLockSettings;->handleException(Ljava/lang/Throwable;I)V

    goto :goto_2
.end method

.method private iccPinChanged(Landroid/os/AsyncResult;)V
    .locals 2
    .param p1, "ar"    # Landroid/os/AsyncResult;

    .prologue
    .line 454
    iget-object v0, p0, Lcom/android/settings/IccLockSettings;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-interface {v0}, Lcom/android/internal/telephony/Phone;->getIccCard()Lcom/android/internal/telephony/IccCard;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/internal/telephony/IccCard;->getIccPin1Replaced()Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/settings/IccLockSettings;->mUpin:Z

    .line 455
    iget-object v0, p1, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-eqz v0, :cond_0

    .line 456
    iget-object v0, p1, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    const/16 v1, 0x65

    invoke-direct {p0, v0, v1}, Lcom/android/settings/IccLockSettings;->handleException(Ljava/lang/Throwable;I)V

    .line 463
    :goto_0
    invoke-direct {p0}, Lcom/android/settings/IccLockSettings;->resetDialogState()V

    .line 464
    return-void

    .line 458
    :cond_0
    iget-boolean v0, p0, Lcom/android/settings/IccLockSettings;->mUpin:Z

    if-eqz v0, :cond_1

    const v0, 0x7f0b07ef

    :goto_1
    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto :goto_0

    :cond_1
    const v0, 0x7f0b02f0

    goto :goto_1
.end method

.method private reasonablePin(Ljava/lang/String;)Z
    .locals 2
    .param p1, "pin"    # Ljava/lang/String;

    .prologue
    .line 473
    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x4

    if-lt v0, v1, :cond_0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x8

    if-le v0, v1, :cond_1

    .line 474
    :cond_0
    const/4 v0, 0x0

    .line 476
    :goto_0
    return v0

    :cond_1
    const/4 v0, 0x1

    goto :goto_0
.end method

.method private resetDialogState()V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 481
    iput v1, p0, Lcom/android/settings/IccLockSettings;->mError:I

    .line 482
    const/4 v0, 0x2

    iput v0, p0, Lcom/android/settings/IccLockSettings;->mDialogState:I

    .line 483
    const-string v0, ""

    iput-object v0, p0, Lcom/android/settings/IccLockSettings;->mPin:Ljava/lang/String;

    .line 484
    iput v1, p0, Lcom/android/settings/IccLockSettings;->mDialogState:I

    .line 485
    return-void
.end method

.method private setDialogValues(Landroid/content/Intent;)V
    .locals 5
    .param p1, "intent"    # Landroid/content/Intent;

    .prologue
    const/4 v4, 0x1

    .line 272
    const/4 v1, 0x0

    .line 273
    .local v1, "message":I
    const/4 v2, 0x0

    .line 274
    .local v2, "title":I
    const/4 v0, -0x1

    .line 275
    .local v0, "attempts":I
    iget v3, p0, Lcom/android/settings/IccLockSettings;->mDialogState:I

    packed-switch v3, :pswitch_data_0

    .line 291
    :goto_0
    iget v3, p0, Lcom/android/settings/IccLockSettings;->mError:I

    if-eqz v3, :cond_7

    .line 292
    iget v2, p0, Lcom/android/settings/IccLockSettings;->mError:I

    .line 293
    const-string v3, "com.android.settings.NokiaSimPinQueryActivity.ERROR"

    invoke-virtual {p1, v3, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 294
    const/4 v3, 0x0

    iput v3, p0, Lcom/android/settings/IccLockSettings;->mError:I

    .line 309
    :cond_0
    :goto_1
    if-eqz v1, :cond_1

    .line 310
    const-string v3, "com.android.settings.NokiaSimPinQueryActivity.MESSAGE"

    iget-object v4, p0, Lcom/android/settings/IccLockSettings;->mRes:Landroid/content/res/Resources;

    invoke-virtual {v4, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v3, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 312
    :cond_1
    if-eqz v2, :cond_2

    .line 313
    const-string v3, "com.android.settings.NokiaSimPinQueryActivity.TITLE"

    iget-object v4, p0, Lcom/android/settings/IccLockSettings;->mRes:Landroid/content/res/Resources;

    invoke-virtual {v4, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v3, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 315
    :cond_2
    const-string v3, "com.android.settings.NokiaSimPinQueryActivity.SUBS"

    iget v4, p0, Lcom/android/settings/IccLockSettings;->mSubscription:I

    invoke-virtual {p1, v3, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 316
    return-void

    .line 277
    :pswitch_0
    iget-boolean v3, p0, Lcom/android/settings/IccLockSettings;->mUpin:Z

    if-eqz v3, :cond_3

    const v1, 0x7f0b07dd

    .line 278
    :goto_2
    iget-object v3, p0, Lcom/android/settings/IccLockSettings;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-interface {v3}, Lcom/android/internal/telephony/Phone;->getIccCard()Lcom/android/internal/telephony/IccCard;

    move-result-object v3

    invoke-interface {v3}, Lcom/android/internal/telephony/IccCard;->getIccPin1RetryCount()I

    move-result v0

    .line 279
    goto :goto_0

    .line 277
    :cond_3
    const v1, 0x7f0b02e6

    goto :goto_2

    .line 281
    :pswitch_1
    iget-boolean v3, p0, Lcom/android/settings/IccLockSettings;->mUpin:Z

    if-eqz v3, :cond_4

    const v1, 0x7f0b07dc

    .line 282
    :goto_3
    iget-object v3, p0, Lcom/android/settings/IccLockSettings;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-interface {v3}, Lcom/android/internal/telephony/Phone;->getIccCard()Lcom/android/internal/telephony/IccCard;

    move-result-object v3

    invoke-interface {v3}, Lcom/android/internal/telephony/IccCard;->getIccPin1RetryCount()I

    move-result v0

    .line 283
    goto :goto_0

    .line 281
    :cond_4
    const v1, 0x7f0b02e9

    goto :goto_3

    .line 285
    :pswitch_2
    iget-boolean v3, p0, Lcom/android/settings/IccLockSettings;->mUpin:Z

    if-eqz v3, :cond_5

    const v1, 0x7f0b07db

    .line 286
    :goto_4
    goto :goto_0

    .line 285
    :cond_5
    const v1, 0x7f0b02ea

    goto :goto_4

    .line 288
    :pswitch_3
    iget-boolean v3, p0, Lcom/android/settings/IccLockSettings;->mUpin:Z

    if-eqz v3, :cond_6

    const v1, 0x7f0b07e7

    :goto_5
    goto :goto_0

    :cond_6
    const v1, 0x7f0b02eb

    goto :goto_5

    .line 295
    :cond_7
    const/4 v3, -0x1

    if-le v0, v3, :cond_0

    .line 296
    packed-switch v0, :pswitch_data_1

    .line 307
    :goto_6
    const-string v3, "com.android.settings.NokiaSimPinQueryActivity.ERROR"

    invoke-virtual {p1, v3, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    goto :goto_1

    .line 298
    :pswitch_4
    iget-boolean v3, p0, Lcom/android/settings/IccLockSettings;->mUpin:Z

    if-eqz v3, :cond_8

    const v2, 0x7f0b07ea

    .line 299
    :goto_7
    goto :goto_6

    .line 298
    :cond_8
    const v2, 0x7f0b07e4

    goto :goto_7

    .line 301
    :pswitch_5
    iget-boolean v3, p0, Lcom/android/settings/IccLockSettings;->mUpin:Z

    if-eqz v3, :cond_9

    const v2, 0x7f0b07e9

    .line 302
    :goto_8
    goto :goto_6

    .line 301
    :cond_9
    const v2, 0x7f0b07e3

    goto :goto_8

    .line 304
    :pswitch_6
    iget-boolean v3, p0, Lcom/android/settings/IccLockSettings;->mUpin:Z

    if-eqz v3, :cond_a

    const v2, 0x7f0b07f4

    :goto_9
    goto :goto_6

    :cond_a
    const v2, 0x7f0b07e5

    goto :goto_9

    .line 275
    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_3
    .end packed-switch

    .line 296
    :pswitch_data_1
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
    .end packed-switch
.end method

.method private showPinDialog()V
    .locals 2

    .prologue
    .line 262
    iget v0, p0, Lcom/android/settings/IccLockSettings;->mDialogState:I

    if-nez v0, :cond_0

    .line 269
    :goto_0
    return-void

    .line 265
    :cond_0
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/android/settings/NokiaSimPinQueryActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 266
    invoke-direct {p0, v0}, Lcom/android/settings/IccLockSettings;->setDialogValues(Landroid/content/Intent;)V

    .line 267
    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V

    .line 268
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/settings/IccLockSettings;->mPinQueryOngoing:Z

    goto :goto_0
.end method

.method private tryChangeIccLockState()V
    .locals 5

    .prologue
    const/4 v4, 0x0

    .line 390
    iget-object v1, p0, Lcom/android/settings/IccLockSettings;->mHandler:Landroid/os/Handler;

    const/16 v2, 0x64

    invoke-static {v1, v2}, Landroid/os/Message;->obtain(Landroid/os/Handler;I)Landroid/os/Message;

    move-result-object v0

    .line 391
    .local v0, "callback":Landroid/os/Message;
    iget-object v1, p0, Lcom/android/settings/IccLockSettings;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-interface {v1}, Lcom/android/internal/telephony/Phone;->getIccCard()Lcom/android/internal/telephony/IccCard;

    move-result-object v1

    iget-boolean v2, p0, Lcom/android/settings/IccLockSettings;->mToState:Z

    iget-object v3, p0, Lcom/android/settings/IccLockSettings;->mPin:Ljava/lang/String;

    invoke-interface {v1, v2, v3, v0}, Lcom/android/internal/telephony/IccCard;->setIccLockEnabled(ZLjava/lang/String;Landroid/os/Message;)V

    .line 393
    iget-object v1, p0, Lcom/android/settings/IccLockSettings;->mPinToggle:Lcom/android/settings/multisimsettings/WrappingMultiSwitchPreference;

    invoke-virtual {v1, v4}, Landroid/preference/Preference;->setEnabled(Z)V

    .line 394
    iget-object v1, p0, Lcom/android/settings/IccLockSettings;->mPinDialog:Landroid/preference/Preference;

    invoke-virtual {v1, v4}, Landroid/preference/Preference;->setEnabled(Z)V

    .line 395
    return-void
.end method

.method private tryChangePin()V
    .locals 4

    .prologue
    .line 467
    iget-object v1, p0, Lcom/android/settings/IccLockSettings;->mHandler:Landroid/os/Handler;

    const/16 v2, 0x65

    invoke-static {v1, v2}, Landroid/os/Message;->obtain(Landroid/os/Handler;I)Landroid/os/Message;

    move-result-object v0

    .line 468
    .local v0, "callback":Landroid/os/Message;
    iget-object v1, p0, Lcom/android/settings/IccLockSettings;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-interface {v1}, Lcom/android/internal/telephony/Phone;->getIccCard()Lcom/android/internal/telephony/IccCard;

    move-result-object v1

    iget-object v2, p0, Lcom/android/settings/IccLockSettings;->mOldPin:Ljava/lang/String;

    iget-object v3, p0, Lcom/android/settings/IccLockSettings;->mNewPin:Ljava/lang/String;

    invoke-interface {v1, v2, v3, v0}, Lcom/android/internal/telephony/IccCard;->changeIccLockPassword(Ljava/lang/String;Ljava/lang/String;Landroid/os/Message;)V

    .line 470
    return-void
.end method

.method private updatePreferences()V
    .locals 2

    .prologue
    .line 229
    iget-object v1, p0, Lcom/android/settings/IccLockSettings;->mPinToggle:Lcom/android/settings/multisimsettings/WrappingMultiSwitchPreference;

    iget-boolean v0, p0, Lcom/android/settings/IccLockSettings;->mSimInserted:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/settings/IccLockSettings;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-interface {v0}, Lcom/android/internal/telephony/Phone;->getIccCard()Lcom/android/internal/telephony/IccCard;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/internal/telephony/IccCard;->getIccLockEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    invoke-virtual {v1, v0}, Landroid/preference/TwoStatePreference;->setChecked(Z)V

    .line 230
    iget-object v0, p0, Lcom/android/settings/IccLockSettings;->mPinDialog:Landroid/preference/Preference;

    iget-object v1, p0, Lcom/android/settings/IccLockSettings;->mPinToggle:Lcom/android/settings/multisimsettings/WrappingMultiSwitchPreference;

    invoke-virtual {v1}, Landroid/preference/TwoStatePreference;->isChecked()Z

    move-result v1

    invoke-virtual {v0, v1}, Landroid/preference/Preference;->setEnabled(Z)V

    .line 231
    return-void

    .line 229
    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private updateSimState()V
    .locals 1

    .prologue
    .line 196
    iget-object v0, p0, Lcom/android/settings/IccLockSettings;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-interface {v0}, Lcom/android/internal/telephony/Phone;->getIccCard()Lcom/android/internal/telephony/IccCard;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/internal/telephony/IccCard;->getState()Lcom/android/internal/telephony/IccCardConstants$State;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/internal/telephony/IccCardConstants$State;->iccCardExist()Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/settings/IccLockSettings;->mSimInserted:Z

    .line 197
    iget-object v0, p0, Lcom/android/settings/IccLockSettings;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-interface {v0}, Lcom/android/internal/telephony/Phone;->getIccCard()Lcom/android/internal/telephony/IccCard;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/internal/telephony/IccCard;->getIccPin1Replaced()Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/settings/IccLockSettings;->mUpin:Z

    .line 198
    invoke-direct {p0}, Lcom/android/settings/IccLockSettings;->enablePreferencesConditionally()V

    .line 199
    return-void
.end method


# virtual methods
.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 4
    .param p1, "requestCode"    # I
    .param p2, "resultCode"    # I
    .param p3, "data"    # Landroid/content/Intent;

    .prologue
    .line 336
    if-nez p3, :cond_2

    const/4 v0, 0x0

    .line 337
    .local v0, "intentData":Ljava/lang/String;
    :goto_0
    const-string v2, "IccLockSettings"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onActivityResult: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const/4 v1, -0x1

    if-ne p2, v1, :cond_3

    const-string v1, "RESULT_OK"

    :goto_1
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 338
    if-eqz v0, :cond_0

    .line 339
    iput-object v0, p0, Lcom/android/settings/IccLockSettings;->mPin:Ljava/lang/String;

    .line 341
    :cond_0
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/android/settings/IccLockSettings;->mPinQueryOngoing:Z

    .line 342
    if-nez p3, :cond_1

    invoke-direct {p0}, Lcom/android/settings/IccLockSettings;->resetDialogState()V

    .line 343
    :cond_1
    return-void

    .line 336
    .end local v0    # "intentData":Ljava/lang/String;
    :cond_2
    const-string v1, "com.android.settings.NokiaSimPinQueryActivity.PIN"

    invoke-virtual {p3, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 337
    .restart local v0    # "intentData":Ljava/lang/String;
    :cond_3
    const-string v1, "RESULT_CANCELED"

    goto :goto_1
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 3
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    .line 170
    invoke-super {p0, p1}, Landroid/preference/PreferenceActivity;->onCreate(Landroid/os/Bundle;)V

    .line 172
    invoke-static {}, Lcom/android/settings/Utils;->isMonkeyRunning()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 173
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    .line 193
    :goto_0
    return-void

    .line 177
    :cond_0
    const v1, 0x7f05002f

    invoke-virtual {p0, v1}, Landroid/preference/PreferenceActivity;->addPreferencesFromResource(I)V

    .line 179
    const-string v1, "sim_pin"

    invoke-virtual {p0, v1}, Landroid/preference/PreferenceActivity;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v1

    iput-object v1, p0, Lcom/android/settings/IccLockSettings;->mPinDialog:Landroid/preference/Preference;

    .line 180
    const-string v1, "sim_toggle"

    invoke-virtual {p0, v1}, Landroid/preference/PreferenceActivity;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v1

    check-cast v1, Lcom/android/settings/multisimsettings/WrappingMultiSwitchPreference;

    iput-object v1, p0, Lcom/android/settings/IccLockSettings;->mPinToggle:Lcom/android/settings/multisimsettings/WrappingMultiSwitchPreference;

    .line 183
    invoke-virtual {p0}, Landroid/preference/PreferenceActivity;->getPreferenceScreen()Landroid/preference/PreferenceScreen;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/preference/Preference;->setPersistent(Z)V

    .line 185
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    .line 186
    .local v0, "intent":Landroid/content/Intent;
    const-string v1, "subscription"

    invoke-static {}, Lcom/codeaurora/telephony/msim/MSimPhoneFactory;->getDefaultSubscription()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/android/settings/IccLockSettings;->mSubscription:I

    .line 189
    iget v1, p0, Lcom/android/settings/IccLockSettings;->mSubscription:I

    invoke-static {v1}, Lcom/codeaurora/telephony/msim/MSimPhoneFactory;->getPhone(I)Lcom/android/internal/telephony/Phone;

    move-result-object v1

    iput-object v1, p0, Lcom/android/settings/IccLockSettings;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 190
    invoke-virtual {p0}, Landroid/view/ContextThemeWrapper;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    iput-object v1, p0, Lcom/android/settings/IccLockSettings;->mRes:Landroid/content/res/Resources;

    .line 191
    invoke-direct {p0}, Lcom/android/settings/IccLockSettings;->updateSimState()V

    .line 192
    invoke-direct {p0}, Lcom/android/settings/IccLockSettings;->updatePreferences()V

    goto :goto_0
.end method

.method protected onPause()V
    .locals 1

    .prologue
    .line 252
    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    .line 253
    iget-object v0, p0, Lcom/android/settings/IccLockSettings;->mSimStateReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v0}, Landroid/content/ContextWrapper;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 254
    return-void
.end method

.method public onPreferenceTreeClick(Landroid/preference/PreferenceScreen;Landroid/preference/Preference;)Z
    .locals 3
    .param p1, "preferenceScreen"    # Landroid/preference/PreferenceScreen;
    .param p2, "preference"    # Landroid/preference/Preference;

    .prologue
    const/4 v1, 0x1

    .line 319
    iget-object v0, p0, Lcom/android/settings/IccLockSettings;->mPinToggle:Lcom/android/settings/multisimsettings/WrappingMultiSwitchPreference;

    if-ne p2, v0, :cond_2

    .line 321
    iget-object v0, p0, Lcom/android/settings/IccLockSettings;->mPinToggle:Lcom/android/settings/multisimsettings/WrappingMultiSwitchPreference;

    invoke-virtual {v0}, Landroid/preference/TwoStatePreference;->isChecked()Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/settings/IccLockSettings;->mToState:Z

    .line 323
    iget-object v2, p0, Lcom/android/settings/IccLockSettings;->mPinToggle:Lcom/android/settings/multisimsettings/WrappingMultiSwitchPreference;

    iget-boolean v0, p0, Lcom/android/settings/IccLockSettings;->mToState:Z

    if-nez v0, :cond_1

    move v0, v1

    :goto_0
    invoke-virtual {v2, v0}, Landroid/preference/TwoStatePreference;->setChecked(Z)V

    .line 324
    iget-object v0, p0, Lcom/android/settings/IccLockSettings;->mPinDialog:Landroid/preference/Preference;

    iget-object v2, p0, Lcom/android/settings/IccLockSettings;->mPinToggle:Lcom/android/settings/multisimsettings/WrappingMultiSwitchPreference;

    invoke-virtual {v2}, Landroid/preference/TwoStatePreference;->isChecked()Z

    move-result v2

    invoke-virtual {v0, v2}, Landroid/preference/Preference;->setEnabled(Z)V

    .line 325
    iput v1, p0, Lcom/android/settings/IccLockSettings;->mDialogState:I

    .line 326
    invoke-direct {p0}, Lcom/android/settings/IccLockSettings;->showPinDialog()V

    .line 331
    :cond_0
    :goto_1
    return v1

    .line 323
    :cond_1
    const/4 v0, 0x0

    goto :goto_0

    .line 327
    :cond_2
    iget-object v0, p0, Lcom/android/settings/IccLockSettings;->mPinDialog:Landroid/preference/Preference;

    if-ne p2, v0, :cond_0

    .line 328
    const/4 v0, 0x2

    iput v0, p0, Lcom/android/settings/IccLockSettings;->mDialogState:I

    .line 329
    invoke-direct {p0}, Lcom/android/settings/IccLockSettings;->showPinDialog()V

    goto :goto_1
.end method

.method protected onResume()V
    .locals 2

    .prologue
    .line 235
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 239
    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "android.intent.action.SIM_STATE_CHANGED"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 240
    .local v0, "filter":Landroid/content/IntentFilter;
    iget-object v1, p0, Lcom/android/settings/IccLockSettings;->mSimStateReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v1, v0}, Landroid/content/ContextWrapper;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 242
    iget v1, p0, Lcom/android/settings/IccLockSettings;->mDialogState:I

    if-eqz v1, :cond_0

    .line 243
    invoke-virtual {p0}, Lcom/android/settings/IccLockSettings;->pinEntered()V

    .line 248
    :goto_0
    return-void

    .line 246
    :cond_0
    invoke-direct {p0}, Lcom/android/settings/IccLockSettings;->resetDialogState()V

    goto :goto_0
.end method

.method protected onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 0
    .param p1, "out"    # Landroid/os/Bundle;

    .prologue
    .line 258
    invoke-super {p0, p1}, Landroid/preference/PreferenceActivity;->onSaveInstanceState(Landroid/os/Bundle;)V

    .line 259
    return-void
.end method

.method public pinEntered()V
    .locals 5

    .prologue
    const/4 v4, 0x3

    const/4 v3, 0x0

    const/4 v2, 0x0

    .line 346
    iget-boolean v0, p0, Lcom/android/settings/IccLockSettings;->mPinQueryOngoing:Z

    if-eqz v0, :cond_0

    .line 385
    :goto_0
    return-void

    .line 350
    :cond_0
    iget-object v0, p0, Lcom/android/settings/IccLockSettings;->mPin:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/android/settings/IccLockSettings;->reasonablePin(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 352
    iget-boolean v0, p0, Lcom/android/settings/IccLockSettings;->mUpin:Z

    if-eqz v0, :cond_1

    const v0, 0x7f0b07cb

    :goto_1
    iput v0, p0, Lcom/android/settings/IccLockSettings;->mError:I

    .line 353
    invoke-direct {p0}, Lcom/android/settings/IccLockSettings;->showPinDialog()V

    goto :goto_0

    .line 352
    :cond_1
    const v0, 0x7f0b02ed

    goto :goto_1

    .line 356
    :cond_2
    iget v0, p0, Lcom/android/settings/IccLockSettings;->mDialogState:I

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 358
    :pswitch_0
    invoke-direct {p0}, Lcom/android/settings/IccLockSettings;->tryChangeIccLockState()V

    goto :goto_0

    .line 361
    :pswitch_1
    iget-object v0, p0, Lcom/android/settings/IccLockSettings;->mPin:Ljava/lang/String;

    iput-object v0, p0, Lcom/android/settings/IccLockSettings;->mOldPin:Ljava/lang/String;

    .line 362
    iput v4, p0, Lcom/android/settings/IccLockSettings;->mDialogState:I

    .line 363
    iput v3, p0, Lcom/android/settings/IccLockSettings;->mError:I

    .line 364
    iput-object v2, p0, Lcom/android/settings/IccLockSettings;->mPin:Ljava/lang/String;

    .line 365
    invoke-direct {p0}, Lcom/android/settings/IccLockSettings;->showPinDialog()V

    goto :goto_0

    .line 368
    :pswitch_2
    iget-object v0, p0, Lcom/android/settings/IccLockSettings;->mPin:Ljava/lang/String;

    iput-object v0, p0, Lcom/android/settings/IccLockSettings;->mNewPin:Ljava/lang/String;

    .line 369
    const/4 v0, 0x4

    iput v0, p0, Lcom/android/settings/IccLockSettings;->mDialogState:I

    .line 370
    iput-object v2, p0, Lcom/android/settings/IccLockSettings;->mPin:Ljava/lang/String;

    .line 371
    invoke-direct {p0}, Lcom/android/settings/IccLockSettings;->showPinDialog()V

    goto :goto_0

    .line 374
    :pswitch_3
    iget-object v0, p0, Lcom/android/settings/IccLockSettings;->mPin:Ljava/lang/String;

    iget-object v1, p0, Lcom/android/settings/IccLockSettings;->mNewPin:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    .line 375
    iget-boolean v0, p0, Lcom/android/settings/IccLockSettings;->mUpin:Z

    if-eqz v0, :cond_3

    const v0, 0x7f0b07f6

    :goto_2
    iput v0, p0, Lcom/android/settings/IccLockSettings;->mError:I

    .line 376
    iput v4, p0, Lcom/android/settings/IccLockSettings;->mDialogState:I

    .line 377
    iput-object v2, p0, Lcom/android/settings/IccLockSettings;->mPin:Ljava/lang/String;

    .line 378
    invoke-direct {p0}, Lcom/android/settings/IccLockSettings;->showPinDialog()V

    goto :goto_0

    .line 375
    :cond_3
    const v0, 0x7f0b02ee

    goto :goto_2

    .line 380
    :cond_4
    iput v3, p0, Lcom/android/settings/IccLockSettings;->mError:I

    .line 381
    invoke-direct {p0}, Lcom/android/settings/IccLockSettings;->tryChangePin()V

    goto :goto_0

    .line 356
    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_3
    .end packed-switch
.end method
