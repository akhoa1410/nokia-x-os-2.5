.class public Lcom/android/settings/multisimsettings/NokiaToggleButton;
.super Landroid/widget/ToggleButton;
.source "NokiaToggleButton.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/settings/multisimsettings/NokiaToggleButton$LocalBroadcastReceiver;
    }
.end annotation


# instance fields
.field private mCarrierTextHigh:Ljava/lang/String;

.field private mCarrierTextLow:Ljava/lang/String;

.field private mIntentReceiver:Lcom/android/settings/multisimsettings/NokiaToggleButton$LocalBroadcastReceiver;

.field private mMSimTelephonyManager:Landroid/telephony/MSimTelephonyManager;

.field private mRegistered:Z

.field private mSIMlooper:Ljava/lang/Runnable;

.field private mSub:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    .line 43
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/android/settings/multisimsettings/NokiaToggleButton;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 44
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;

    .prologue
    .line 47
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Lcom/android/settings/multisimsettings/NokiaToggleButton;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 48
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;
    .param p3, "defStyle"    # I

    .prologue
    .line 51
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/ToggleButton;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 39
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/settings/multisimsettings/NokiaToggleButton;->mRegistered:Z

    .line 128
    new-instance v0, Lcom/android/settings/multisimsettings/NokiaToggleButton$1;

    invoke-direct {v0, p0}, Lcom/android/settings/multisimsettings/NokiaToggleButton$1;-><init>(Lcom/android/settings/multisimsettings/NokiaToggleButton;)V

    iput-object v0, p0, Lcom/android/settings/multisimsettings/NokiaToggleButton;->mSIMlooper:Ljava/lang/Runnable;

    .line 52
    const-string v0, "NokiaToggleButton"

    const-string v1, "Constructor"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 53
    return-void
.end method

.method static synthetic access$100(Lcom/android/settings/multisimsettings/NokiaToggleButton;Landroid/content/Intent;)V
    .locals 0
    .param p0, "x0"    # Lcom/android/settings/multisimsettings/NokiaToggleButton;
    .param p1, "x1"    # Landroid/content/Intent;

    .prologue
    .line 33
    invoke-direct {p0, p1}, Lcom/android/settings/multisimsettings/NokiaToggleButton;->updateNames(Landroid/content/Intent;)V

    return-void
.end method

.method static synthetic access$200(Lcom/android/settings/multisimsettings/NokiaToggleButton;)I
    .locals 1
    .param p0, "x0"    # Lcom/android/settings/multisimsettings/NokiaToggleButton;

    .prologue
    .line 33
    iget v0, p0, Lcom/android/settings/multisimsettings/NokiaToggleButton;->mSub:I

    return v0
.end method

.method static synthetic access$300(Lcom/android/settings/multisimsettings/NokiaToggleButton;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/android/settings/multisimsettings/NokiaToggleButton;

    .prologue
    .line 33
    iget-object v0, p0, Lcom/android/settings/multisimsettings/NokiaToggleButton;->mCarrierTextHigh:Ljava/lang/String;

    return-object v0
.end method

.method private getSimText(I)Ljava/lang/String;
    .locals 3
    .param p1, "status"    # I

    .prologue
    .line 178
    const/4 v0, 0x0

    .line 179
    .local v0, "txt":Ljava/lang/String;
    packed-switch p1, :pswitch_data_0

    .line 198
    :goto_0
    :pswitch_0
    return-object v0

    .line 181
    :pswitch_1
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    const v2, 0x7f0b0793

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 182
    goto :goto_0

    .line 184
    :pswitch_2
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    const v2, 0x7f0b0792

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 185
    goto :goto_0

    .line 187
    :pswitch_3
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    const v2, 0x7f0b0794

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 188
    goto :goto_0

    .line 190
    :pswitch_4
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    const v2, 0x7f0b0790

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 191
    goto :goto_0

    .line 193
    :pswitch_5
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    const v2, 0x7f0b0791

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 194
    goto :goto_0

    .line 179
    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
        :pswitch_2
        :pswitch_3
        :pswitch_4
        :pswitch_0
        :pswitch_5
    .end packed-switch
.end method

.method private updateNames(Landroid/content/Intent;)V
    .locals 10
    .param p1, "intent"    # Landroid/content/Intent;

    .prologue
    const/4 v5, 0x1

    const/4 v6, 0x0

    .line 99
    const-string v7, "subscription"

    invoke-virtual {p1, v7, v6}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    .line 100
    .local v0, "mIntentSub":I
    iget v7, p0, Lcom/android/settings/multisimsettings/NokiaToggleButton;->mSub:I

    if-ne v0, v7, :cond_0

    .line 101
    const-string v7, "showSpn"

    invoke-virtual {p1, v7, v6}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v3

    .line 102
    .local v3, "showSpn":Z
    const-string v7, "spn"

    invoke-virtual {p1, v7}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 103
    .local v4, "spn":Ljava/lang/String;
    const-string v7, "showPlmn"

    invoke-virtual {p1, v7, v6}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v2

    .line 104
    .local v2, "showPlmn":Z
    const-string v7, "plmn"

    invoke-virtual {p1, v7}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 105
    .local v1, "plmn":Ljava/lang/String;
    const-string v7, "NokiaToggleButton"

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "SPN_STRINGS_UPDATED_ACTION(SUB "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    iget v9, p0, Lcom/android/settings/multisimsettings/NokiaToggleButton;->mSub:I

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, ") showSpn="

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " spn="

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, ", showPlmn="

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " plmn="

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 108
    if-eqz v2, :cond_1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_1

    move v7, v5

    :goto_0
    if-eqz v3, :cond_2

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v8, :cond_2

    :goto_1
    invoke-virtual {p0, v7, v5, v1, v4}, Lcom/android/settings/multisimsettings/NokiaToggleButton;->setOperatorNames(ZZLjava/lang/String;Ljava/lang/String;)V

    .line 113
    .end local v1    # "plmn":Ljava/lang/String;
    .end local v2    # "showPlmn":Z
    .end local v3    # "showSpn":Z
    .end local v4    # "spn":Ljava/lang/String;
    :cond_0
    invoke-direct {p0}, Lcom/android/settings/multisimsettings/NokiaToggleButton;->updateSimName()V

    .line 114
    return-void

    .restart local v1    # "plmn":Ljava/lang/String;
    .restart local v2    # "showPlmn":Z
    .restart local v3    # "showSpn":Z
    .restart local v4    # "spn":Ljava/lang/String;
    :cond_1
    move v7, v6

    .line 108
    goto :goto_0

    :cond_2
    move v5, v6

    goto :goto_1
.end method

.method private updateSimName()V
    .locals 8

    .prologue
    .line 137
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4}, Lcom/android/settings/SwitchAirplaneModeEnabler;->isAirplaneModeOn(Landroid/content/Context;)Z

    move-result v0

    .line 138
    .local v0, "airplaneModeOn":Z
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    const v5, 0x7f0b078d

    invoke-virtual {v4, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 139
    .local v2, "spnOpn":Ljava/lang/String;
    iget-object v4, p0, Lcom/android/settings/multisimsettings/NokiaToggleButton;->mMSimTelephonyManager:Landroid/telephony/MSimTelephonyManager;

    iget v5, p0, Lcom/android/settings/multisimsettings/NokiaToggleButton;->mSub:I

    invoke-virtual {v4, v5}, Landroid/telephony/MSimTelephonyManager;->getSimState(I)I

    move-result v3

    .line 140
    .local v3, "status":I
    const-string v4, "NokiaToggleButton"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "updateSimName(SUB "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget v6, p0, Lcom/android/settings/multisimsettings/NokiaToggleButton;->mSub:I

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ") SIM status: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 143
    invoke-virtual {p0}, Landroid/view/View;->getHandler()Landroid/os/Handler;

    move-result-object v4

    if-eqz v4, :cond_0

    .line 144
    invoke-virtual {p0}, Landroid/view/View;->getHandler()Landroid/os/Handler;

    move-result-object v4

    iget-object v5, p0, Lcom/android/settings/multisimsettings/NokiaToggleButton;->mSIMlooper:Ljava/lang/Runnable;

    invoke-virtual {v4, v5}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 147
    :cond_0
    if-eqz v0, :cond_2

    .line 148
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    const v5, 0x7f0b0765

    invoke-virtual {v4, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 174
    :cond_1
    :goto_0
    invoke-virtual {p0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 175
    return-void

    .line 149
    :cond_2
    iget-object v4, p0, Lcom/android/settings/multisimsettings/NokiaToggleButton;->mMSimTelephonyManager:Landroid/telephony/MSimTelephonyManager;

    iget v5, p0, Lcom/android/settings/multisimsettings/NokiaToggleButton;->mSub:I

    invoke-virtual {v4, v5}, Landroid/telephony/MSimTelephonyManager;->hasIccCard(I)Z

    move-result v4

    if-nez v4, :cond_3

    .line 150
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v5, 0x7f0b078f

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    .line 152
    :cond_3
    const/4 v4, 0x5

    if-ne v3, v4, :cond_6

    .line 153
    iget-object v4, p0, Lcom/android/settings/multisimsettings/NokiaToggleButton;->mCarrierTextLow:Ljava/lang/String;

    if-eqz v4, :cond_5

    iget-object v4, p0, Lcom/android/settings/multisimsettings/NokiaToggleButton;->mCarrierTextLow:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_5

    .line 155
    iget-object v2, p0, Lcom/android/settings/multisimsettings/NokiaToggleButton;->mCarrierTextLow:Ljava/lang/String;

    .line 156
    iget-object v4, p0, Lcom/android/settings/multisimsettings/NokiaToggleButton;->mCarrierTextHigh:Ljava/lang/String;

    if-eqz v4, :cond_4

    iget-object v4, p0, Lcom/android/settings/multisimsettings/NokiaToggleButton;->mCarrierTextHigh:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_4

    invoke-virtual {p0}, Landroid/view/View;->getHandler()Landroid/os/Handler;

    move-result-object v4

    if-eqz v4, :cond_4

    .line 159
    invoke-virtual {p0}, Landroid/view/View;->getHandler()Landroid/os/Handler;

    move-result-object v4

    iget-object v5, p0, Lcom/android/settings/multisimsettings/NokiaToggleButton;->mSIMlooper:Ljava/lang/Runnable;

    const-wide/16 v6, 0x7d0

    invoke-virtual {v4, v5, v6, v7}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 161
    :cond_4
    const-string v4, "NokiaToggleButton"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "updateSimName(SUB "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget v6, p0, Lcom/android/settings/multisimsettings/NokiaToggleButton;->mSub:I

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ") Low: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 162
    :cond_5
    iget-object v4, p0, Lcom/android/settings/multisimsettings/NokiaToggleButton;->mCarrierTextHigh:Ljava/lang/String;

    if-eqz v4, :cond_1

    iget-object v4, p0, Lcom/android/settings/multisimsettings/NokiaToggleButton;->mCarrierTextHigh:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_1

    .line 164
    iget-object v2, p0, Lcom/android/settings/multisimsettings/NokiaToggleButton;->mCarrierTextHigh:Ljava/lang/String;

    .line 165
    const-string v4, "NokiaToggleButton"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "updateSimName(SUB "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget v6, p0, Lcom/android/settings/multisimsettings/NokiaToggleButton;->mSub:I

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ") High: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_0

    .line 168
    :cond_6
    invoke-direct {p0, v3}, Lcom/android/settings/multisimsettings/NokiaToggleButton;->getSimText(I)Ljava/lang/String;

    move-result-object v1

    .line 169
    .local v1, "mSimStatus":Ljava/lang/String;
    if-eqz v1, :cond_1

    .line 170
    move-object v2, v1

    goto/16 :goto_0
.end method


# virtual methods
.method public dismiss()V
    .locals 3

    .prologue
    .line 77
    iget-boolean v0, p0, Lcom/android/settings/multisimsettings/NokiaToggleButton;->mRegistered:Z

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 78
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/android/settings/multisimsettings/NokiaToggleButton;->mIntentReceiver:Lcom/android/settings/multisimsettings/NokiaToggleButton$LocalBroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 79
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/settings/multisimsettings/NokiaToggleButton;->mRegistered:Z

    .line 80
    const-string v0, "NokiaToggleButton"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "dismiss SUB: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/android/settings/multisimsettings/NokiaToggleButton;->mSub:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 84
    :goto_0
    return-void

    .line 82
    :cond_0
    const-string v0, "NokiaToggleButton"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "dismiss SUB: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/android/settings/multisimsettings/NokiaToggleButton;->mSub:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " already unregistered, no effect"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0
.end method

.method protected onAttachedToWindow()V
    .locals 3

    .prologue
    .line 88
    invoke-super {p0}, Landroid/widget/Button;->onAttachedToWindow()V

    .line 89
    const-string v0, "NokiaToggleButton"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onAttachedToWindow (SUB "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/android/settings/multisimsettings/NokiaToggleButton;->mSub:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 90
    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 3

    .prologue
    .line 94
    invoke-super {p0}, Landroid/widget/Button;->onDetachedFromWindow()V

    .line 95
    const-string v0, "NokiaToggleButton"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onDetachedFromWindow (SUB "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/android/settings/multisimsettings/NokiaToggleButton;->mSub:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 96
    return-void
.end method

.method protected setOperatorNames(ZZLjava/lang/String;Ljava/lang/String;)V
    .locals 7
    .param p1, "plmnValid"    # Z
    .param p2, "spnValid"    # Z
    .param p3, "plmn"    # Ljava/lang/String;
    .param p4, "spn"    # Ljava/lang/String;

    .prologue
    .line 205
    new-instance v2, Landroid/util/LocaleNamesParser;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    const-string v4, "NokiaToggleButton"

    const v5, 0x107003c

    const v6, 0x107003b

    invoke-direct {v2, v3, v4, v5, v6}, Landroid/util/LocaleNamesParser;-><init>(Landroid/content/Context;Ljava/lang/String;II)V

    .line 208
    .local v2, "parser":Landroid/util/LocaleNamesParser;
    invoke-virtual {v2, p4}, Landroid/util/LocaleNamesParser;->getLocaleName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 209
    .local v1, "localeSpn":Ljava/lang/String;
    invoke-virtual {v2, p3}, Landroid/util/LocaleNamesParser;->getLocaleName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 210
    .local v0, "localePlmn":Ljava/lang/String;
    if-eqz p1, :cond_0

    if-eqz p2, :cond_0

    .line 211
    iput-object v0, p0, Lcom/android/settings/multisimsettings/NokiaToggleButton;->mCarrierTextHigh:Ljava/lang/String;

    .line 212
    iput-object v1, p0, Lcom/android/settings/multisimsettings/NokiaToggleButton;->mCarrierTextLow:Ljava/lang/String;

    .line 223
    :goto_0
    return-void

    .line 213
    :cond_0
    if-eqz p1, :cond_1

    .line 214
    iput-object v0, p0, Lcom/android/settings/multisimsettings/NokiaToggleButton;->mCarrierTextHigh:Ljava/lang/String;

    .line 215
    const-string v3, ""

    iput-object v3, p0, Lcom/android/settings/multisimsettings/NokiaToggleButton;->mCarrierTextLow:Ljava/lang/String;

    goto :goto_0

    .line 216
    :cond_1
    if-eqz p2, :cond_2

    .line 217
    iput-object v1, p0, Lcom/android/settings/multisimsettings/NokiaToggleButton;->mCarrierTextHigh:Ljava/lang/String;

    .line 218
    const-string v3, ""

    iput-object v3, p0, Lcom/android/settings/multisimsettings/NokiaToggleButton;->mCarrierTextLow:Ljava/lang/String;

    goto :goto_0

    .line 220
    :cond_2
    const-string v3, ""

    iput-object v3, p0, Lcom/android/settings/multisimsettings/NokiaToggleButton;->mCarrierTextHigh:Ljava/lang/String;

    .line 221
    const-string v3, ""

    iput-object v3, p0, Lcom/android/settings/multisimsettings/NokiaToggleButton;->mCarrierTextLow:Ljava/lang/String;

    goto :goto_0
.end method

.method public setSub(I)V
    .locals 4
    .param p1, "sub"    # I

    .prologue
    .line 57
    iget-boolean v1, p0, Lcom/android/settings/multisimsettings/NokiaToggleButton;->mRegistered:Z

    if-nez v1, :cond_0

    .line 58
    iput p1, p0, Lcom/android/settings/multisimsettings/NokiaToggleButton;->mSub:I

    .line 59
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "phone_msim"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/telephony/MSimTelephonyManager;

    iput-object v1, p0, Lcom/android/settings/multisimsettings/NokiaToggleButton;->mMSimTelephonyManager:Landroid/telephony/MSimTelephonyManager;

    .line 61
    new-instance v1, Lcom/android/settings/multisimsettings/NokiaToggleButton$LocalBroadcastReceiver;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lcom/android/settings/multisimsettings/NokiaToggleButton$LocalBroadcastReceiver;-><init>(Lcom/android/settings/multisimsettings/NokiaToggleButton;Lcom/android/settings/multisimsettings/NokiaToggleButton$1;)V

    iput-object v1, p0, Lcom/android/settings/multisimsettings/NokiaToggleButton;->mIntentReceiver:Lcom/android/settings/multisimsettings/NokiaToggleButton$LocalBroadcastReceiver;

    .line 62
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 63
    .local v0, "intentFilter":Landroid/content/IntentFilter;
    const-string v1, "android.provider.Telephony.SPN_STRINGS_UPDATED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 64
    const-string v1, "android.provider.Telephony.SPN_STRINGS_UPDATED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 65
    const-string v1, "android.provider.Telephony.SUB1_SPN_STRINGS_UPDATED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 66
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/android/settings/multisimsettings/NokiaToggleButton;->mIntentReceiver:Lcom/android/settings/multisimsettings/NokiaToggleButton$LocalBroadcastReceiver;

    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 67
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/android/settings/multisimsettings/NokiaToggleButton;->mRegistered:Z

    .line 68
    const-string v1, "NokiaToggleButton"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "setSub: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, p0, Lcom/android/settings/multisimsettings/NokiaToggleButton;->mSub:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 72
    .end local v0    # "intentFilter":Landroid/content/IntentFilter;
    :goto_0
    return-void

    .line 70
    :cond_0
    const-string v1, "NokiaToggleButton"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "setSub: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, p0, Lcom/android/settings/multisimsettings/NokiaToggleButton;->mSub:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " already registered, no effect"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0
.end method
