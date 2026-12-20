.class public Lcom/android/keyguard/KeyguardSimPersoLockedView;
.super Lcom/android/keyguard/KeyguardAbsKeyInputView;
.source "KeyguardSimPersoLockedView.java"

# interfaces
.implements Landroid/text/TextWatcher;
.implements Landroid/widget/TextView$OnEditorActionListener;
.implements Lcom/android/keyguard/KeyguardSecurityView;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/keyguard/KeyguardSimPersoLockedView$CheckSimPin;
    }
.end annotation


# static fields
.field private static TAG:Ljava/lang/String;


# instance fields
.field private Timer_Tick:Ljava/lang/Runnable;

.field private mHandler:Landroid/os/Handler;

.field protected mMessageArea:Landroid/widget/TextView;

.field protected mSIMIcon:Landroid/widget/ImageView;

.field protected volatile mSimCheckInProgress:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 51
    const-string v0, "KeyguardSimPersoLockedView"

    sput-object v0, Lcom/android/keyguard/KeyguardSimPersoLockedView;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    .line 54
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/android/keyguard/KeyguardSimPersoLockedView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 55
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;

    .prologue
    const/4 v0, 0x0

    .line 58
    invoke-direct {p0, p1, p2}, Lcom/android/keyguard/KeyguardAbsKeyInputView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 44
    iput-object v0, p0, Lcom/android/keyguard/KeyguardSimPersoLockedView;->mSIMIcon:Landroid/widget/ImageView;

    .line 45
    iput-object v0, p0, Lcom/android/keyguard/KeyguardSimPersoLockedView;->mMessageArea:Landroid/widget/TextView;

    .line 48
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lcom/android/keyguard/KeyguardSimPersoLockedView;->mHandler:Landroid/os/Handler;

    .line 237
    new-instance v0, Lcom/android/keyguard/KeyguardSimPersoLockedView$4;

    invoke-direct {v0, p0}, Lcom/android/keyguard/KeyguardSimPersoLockedView$4;-><init>(Lcom/android/keyguard/KeyguardSimPersoLockedView;)V

    iput-object v0, p0, Lcom/android/keyguard/KeyguardSimPersoLockedView;->Timer_Tick:Ljava/lang/Runnable;

    .line 59
    return-void
.end method

.method static synthetic access$000(Lcom/android/keyguard/KeyguardSimPersoLockedView;)V
    .locals 0
    .param p0, "x0"    # Lcom/android/keyguard/KeyguardSimPersoLockedView;

    .prologue
    .line 40
    invoke-direct {p0}, Lcom/android/keyguard/KeyguardSimPersoLockedView;->setRestrictedMode()V

    return-void
.end method

.method static synthetic access$100(Lcom/android/keyguard/KeyguardSimPersoLockedView;)Landroid/os/Handler;
    .locals 1
    .param p0, "x0"    # Lcom/android/keyguard/KeyguardSimPersoLockedView;

    .prologue
    .line 40
    iget-object v0, p0, Lcom/android/keyguard/KeyguardSimPersoLockedView;->mHandler:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$200(Lcom/android/keyguard/KeyguardSimPersoLockedView;)V
    .locals 0
    .param p0, "x0"    # Lcom/android/keyguard/KeyguardSimPersoLockedView;

    .prologue
    .line 40
    invoke-direct {p0}, Lcom/android/keyguard/KeyguardSimPersoLockedView;->resetWrongCode()V

    return-void
.end method

.method static synthetic access$300(Lcom/android/keyguard/KeyguardSimPersoLockedView;)V
    .locals 0
    .param p0, "x0"    # Lcom/android/keyguard/KeyguardSimPersoLockedView;

    .prologue
    .line 40
    invoke-direct {p0}, Lcom/android/keyguard/KeyguardSimPersoLockedView;->setUnlockedMode()V

    return-void
.end method

.method static synthetic access$400(Lcom/android/keyguard/KeyguardSimPersoLockedView;)V
    .locals 0
    .param p0, "x0"    # Lcom/android/keyguard/KeyguardSimPersoLockedView;

    .prologue
    .line 40
    invoke-direct {p0}, Lcom/android/keyguard/KeyguardSimPersoLockedView;->setWrongCode()V

    return-void
.end method

.method private resetWrongCode()V
    .locals 3

    .prologue
    .line 245
    iget-object v0, p0, Lcom/android/keyguard/KeyguardAbsKeyInputView;->mPasswordEntry:Lcom/android/keyguard/KeyguardTextView;

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f060018

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setHintTextColor(I)V

    .line 246
    iget-object v0, p0, Lcom/android/keyguard/KeyguardAbsKeyInputView;->mPasswordEntry:Lcom/android/keyguard/KeyguardTextView;

    const v1, 0x7f0500ab

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setHint(I)V

    .line 247
    return-void
.end method

.method private setRestrictedMode()V
    .locals 2

    .prologue
    .line 287
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.nokia.nokiavariantmanager.intent.SET_RESTRICTED"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 288
    .local v0, "intent":Landroid/content/Intent;
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    .line 289
    return-void
.end method

.method private setUnlockedMode()V
    .locals 3

    .prologue
    .line 296
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.nokia.nokiavariantmanager.intent.SET_UNLOCKED"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 297
    .local v0, "intent":Landroid/content/Intent;
    const-string v1, "reboot"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 298
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    .line 299
    return-void
.end method

.method private setWrongCode()V
    .locals 3

    .prologue
    .line 250
    iget-object v0, p0, Lcom/android/keyguard/KeyguardAbsKeyInputView;->mPasswordEntry:Lcom/android/keyguard/KeyguardTextView;

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 251
    iget-object v0, p0, Lcom/android/keyguard/KeyguardAbsKeyInputView;->mPasswordEntry:Lcom/android/keyguard/KeyguardTextView;

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f060019

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setHintTextColor(I)V

    .line 252
    iget-object v0, p0, Lcom/android/keyguard/KeyguardAbsKeyInputView;->mPasswordEntry:Lcom/android/keyguard/KeyguardTextView;

    const v1, 0x7f0500ad

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setHint(I)V

    .line 253
    invoke-direct {p0}, Lcom/android/keyguard/KeyguardSimPersoLockedView;->timer()V

    .line 254
    return-void
.end method

.method private timer()V
    .locals 3

    .prologue
    .line 234
    iget-object v0, p0, Lcom/android/keyguard/KeyguardSimPersoLockedView;->Timer_Tick:Ljava/lang/Runnable;

    const-wide/16 v1, 0xbb8

    invoke-virtual {p0, v0, v1, v2}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 235
    return-void
.end method


# virtual methods
.method protected getPasswordTextViewId()I
    .locals 1

    .prologue
    .line 74
    const v0, 0x7f080033

    return v0
.end method

.method public isHideable()Z
    .locals 1

    .prologue
    .line 159
    const/4 v0, 0x0

    return v0
.end method

.method protected onFinishInflate()V
    .locals 6

    .prologue
    const/16 v5, 0x15

    const/4 v4, 0x0

    .line 80
    iput v5, p0, Lcom/android/keyguard/KeyguardAbsKeyInputView;->mMinInputLen:I

    .line 81
    invoke-super {p0}, Lcom/android/keyguard/KeyguardAbsKeyInputView;->onFinishInflate()V

    .line 83
    iget-object v2, p0, Lcom/android/keyguard/KeyguardAbsKeyInputView;->mOkButton:Landroid/widget/Button;

    if-eqz v2, :cond_0

    .line 84
    iget-object v2, p0, Lcom/android/keyguard/KeyguardAbsKeyInputView;->mOkButton:Landroid/widget/Button;

    const v3, 0x7f0500a8

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(I)V

    .line 85
    iget-object v2, p0, Lcom/android/keyguard/KeyguardAbsKeyInputView;->mOkButton:Landroid/widget/Button;

    new-instance v3, Lcom/android/keyguard/KeyguardSimPersoLockedView$1;

    invoke-direct {v3, p0}, Lcom/android/keyguard/KeyguardSimPersoLockedView$1;-><init>(Lcom/android/keyguard/KeyguardSimPersoLockedView;)V

    invoke-virtual {v2, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 108
    :cond_0
    iget-object v2, p0, Lcom/android/keyguard/KeyguardAbsKeyInputView;->mDeleteButton:Landroid/view/View;

    if-eqz v2, :cond_1

    .line 109
    iget-object v2, p0, Lcom/android/keyguard/KeyguardAbsKeyInputView;->mDeleteButton:Landroid/view/View;

    new-instance v3, Lcom/android/keyguard/KeyguardSimPersoLockedView$2;

    invoke-direct {v3, p0}, Lcom/android/keyguard/KeyguardSimPersoLockedView$2;-><init>(Lcom/android/keyguard/KeyguardSimPersoLockedView;)V

    invoke-virtual {v2, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 119
    iget-object v2, p0, Lcom/android/keyguard/KeyguardAbsKeyInputView;->mDeleteButton:Landroid/view/View;

    new-instance v3, Lcom/android/keyguard/KeyguardSimPersoLockedView$3;

    invoke-direct {v3, p0}, Lcom/android/keyguard/KeyguardSimPersoLockedView$3;-><init>(Lcom/android/keyguard/KeyguardSimPersoLockedView;)V

    invoke-virtual {v2, v3}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 129
    :cond_1
    const v2, 0x7f080046

    invoke-virtual {p0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ImageView;

    iput-object v2, p0, Lcom/android/keyguard/KeyguardSimPersoLockedView;->mSIMIcon:Landroid/widget/ImageView;

    .line 130
    iget-object v2, p0, Lcom/android/keyguard/KeyguardSimPersoLockedView;->mSIMIcon:Landroid/widget/ImageView;

    const/4 v3, 0x4

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 132
    new-instance v1, Landroid/text/InputFilter$LengthFilter;

    invoke-direct {v1, v5}, Landroid/text/InputFilter$LengthFilter;-><init>(I)V

    .line 133
    .local v1, "maxLen":Landroid/text/InputFilter$LengthFilter;
    const/4 v2, 0x1

    new-array v0, v2, [Landroid/text/InputFilter;

    aput-object v1, v0, v4

    .line 136
    .local v0, "filters":[Landroid/text/InputFilter;
    iget-object v2, p0, Lcom/android/keyguard/KeyguardAbsKeyInputView;->mPasswordEntry:Lcom/android/keyguard/KeyguardTextView;

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setFilters([Landroid/text/InputFilter;)V

    .line 137
    iget-object v2, p0, Lcom/android/keyguard/KeyguardAbsKeyInputView;->mPasswordEntry:Lcom/android/keyguard/KeyguardTextView;

    const v3, 0x7f0500ab

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setHint(I)V

    .line 138
    iget-object v2, p0, Lcom/android/keyguard/KeyguardAbsKeyInputView;->mPasswordEntry:Lcom/android/keyguard/KeyguardTextView;

    invoke-static {}, Landroid/text/method/DigitsKeyListener;->getInstance()Landroid/text/method/DigitsKeyListener;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setKeyListener(Landroid/text/method/KeyListener;)V

    .line 139
    iget-object v2, p0, Lcom/android/keyguard/KeyguardAbsKeyInputView;->mPasswordEntry:Lcom/android/keyguard/KeyguardTextView;

    const/16 v3, 0x12

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setInputType(I)V

    .line 141
    iget-object v2, p0, Lcom/android/keyguard/KeyguardAbsKeyInputView;->mPasswordEntry:Lcom/android/keyguard/KeyguardTextView;

    invoke-static {}, Landroid/text/method/PasswordTransformationMethodNokia;->getInstance()Landroid/text/method/PasswordTransformationMethodNokia;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTransformationMethod(Landroid/text/method/TransformationMethod;)V

    .line 142
    iget-object v2, p0, Lcom/android/keyguard/KeyguardAbsKeyInputView;->mPasswordEntry:Lcom/android/keyguard/KeyguardTextView;

    invoke-virtual {v2}, Landroid/view/View;->requestFocus()Z

    .line 143
    iget-object v2, p0, Lcom/android/keyguard/KeyguardAbsKeyInputView;->mPasswordEntry:Lcom/android/keyguard/KeyguardTextView;

    const/16 v3, 0x51

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setGravity(I)V

    .line 144
    iget-object v2, p0, Lcom/android/keyguard/KeyguardAbsKeyInputView;->mSecurityMessageDisplay:Lcom/android/keyguard/SecurityMessageDisplay;

    invoke-interface {v2, v4}, Lcom/android/keyguard/SecurityMessageDisplay;->setTimeout(I)V

    .line 145
    return-void
.end method

.method public onPause()V
    .locals 3

    .prologue
    .line 153
    iget-object v0, p0, Lcom/android/keyguard/KeyguardAbsKeyInputView;->mSecurityMessageDisplay:Lcom/android/keyguard/SecurityMessageDisplay;

    const-string v1, ""

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Lcom/android/keyguard/SecurityMessageDisplay;->setMessage(Ljava/lang/CharSequence;Z)V

    .line 154
    iget-object v0, p0, Lcom/android/keyguard/KeyguardSimPersoLockedView;->mHandler:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 155
    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 5
    .param p1, "s"    # Ljava/lang/CharSequence;
    .param p2, "start"    # I
    .param p3, "before"    # I
    .param p4, "count"    # I

    .prologue
    const v4, 0x7f0500c1

    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 165
    iget-object v0, p0, Lcom/android/keyguard/KeyguardSimPersoLockedView;->mHandler:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 166
    invoke-direct {p0}, Lcom/android/keyguard/KeyguardSimPersoLockedView;->resetWrongCode()V

    .line 167
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-nez v0, :cond_2

    .line 168
    iget-object v0, p0, Lcom/android/keyguard/KeyguardAbsKeyInputView;->mPasswordEntry:Lcom/android/keyguard/KeyguardTextView;

    iget v1, p0, Lcom/android/keyguard/KeyguardAbsKeyInputView;->mHintTextSize:I

    int-to-float v1, v1

    invoke-virtual {v0, v2, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 169
    iget-object v0, p0, Lcom/android/keyguard/KeyguardAbsKeyInputView;->mPasswordEntry:Lcom/android/keyguard/KeyguardTextView;

    iget v1, p0, Lcom/android/keyguard/KeyguardAbsKeyInputView;->mHintTextBtPadding:I

    invoke-virtual {v0, v2, v2, v2, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 175
    :goto_0
    iget-object v0, p0, Lcom/android/keyguard/KeyguardAbsKeyInputView;->mOkButton:Landroid/widget/Button;

    if-eqz v0, :cond_0

    .line 176
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v0

    iget v1, p0, Lcom/android/keyguard/KeyguardAbsKeyInputView;->mMinInputLen:I

    if-lt v0, v1, :cond_3

    .line 177
    iget-object v0, p0, Lcom/android/keyguard/KeyguardAbsKeyInputView;->mOkButton:Landroid/widget/Button;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 178
    iget-object v0, p0, Lcom/android/keyguard/KeyguardAbsKeyInputView;->mOkButton:Landroid/widget/Button;

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(I)V

    .line 187
    :cond_0
    :goto_1
    iget-object v0, p0, Lcom/android/keyguard/KeyguardAbsKeyInputView;->mDeleteButton:Landroid/view/View;

    if-eqz v0, :cond_1

    .line 188
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-nez v0, :cond_5

    .line 189
    iget-object v0, p0, Lcom/android/keyguard/KeyguardAbsKeyInputView;->mDeleteButton:Landroid/view/View;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 190
    iget-object v0, p0, Lcom/android/keyguard/KeyguardAbsKeyInputView;->mPasswordEntry:Lcom/android/keyguard/KeyguardTextView;

    const/16 v1, 0x51

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 197
    :cond_1
    :goto_2
    return-void

    .line 172
    :cond_2
    iget-object v0, p0, Lcom/android/keyguard/KeyguardAbsKeyInputView;->mPasswordEntry:Lcom/android/keyguard/KeyguardTextView;

    iget v1, p0, Lcom/android/keyguard/KeyguardAbsKeyInputView;->mNormalTextSize:I

    int-to-float v1, v1

    invoke-virtual {v0, v2, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 173
    iget-object v0, p0, Lcom/android/keyguard/KeyguardAbsKeyInputView;->mPasswordEntry:Lcom/android/keyguard/KeyguardTextView;

    iget v1, p0, Lcom/android/keyguard/KeyguardAbsKeyInputView;->mNormalTextBtPadding:I

    invoke-virtual {v0, v2, v2, v2, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    goto :goto_0

    .line 179
    :cond_3
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-lt v0, v3, :cond_4

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v0

    iget v1, p0, Lcom/android/keyguard/KeyguardAbsKeyInputView;->mMinInputLen:I

    if-ge v0, v1, :cond_4

    .line 180
    iget-object v0, p0, Lcom/android/keyguard/KeyguardAbsKeyInputView;->mOkButton:Landroid/widget/Button;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 181
    iget-object v0, p0, Lcom/android/keyguard/KeyguardAbsKeyInputView;->mOkButton:Landroid/widget/Button;

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(I)V

    goto :goto_1

    .line 183
    :cond_4
    iget-object v0, p0, Lcom/android/keyguard/KeyguardAbsKeyInputView;->mOkButton:Landroid/widget/Button;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 184
    iget-object v0, p0, Lcom/android/keyguard/KeyguardAbsKeyInputView;->mOkButton:Landroid/widget/Button;

    const v1, 0x7f0500a8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(I)V

    goto :goto_1

    .line 193
    :cond_5
    iget-object v0, p0, Lcom/android/keyguard/KeyguardAbsKeyInputView;->mDeleteButton:Landroid/view/View;

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 194
    iget-object v0, p0, Lcom/android/keyguard/KeyguardAbsKeyInputView;->mPasswordEntry:Lcom/android/keyguard/KeyguardTextView;

    const/16 v1, 0x55

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    goto :goto_2
.end method

.method public resetState()V
    .locals 3

    .prologue
    const/4 v2, 0x1

    .line 63
    iput-boolean v2, p0, Lcom/android/keyguard/KeyguardAbsKeyInputView;->mChallengeShown:Z

    .line 64
    iget-object v0, p0, Lcom/android/keyguard/KeyguardAbsKeyInputView;->mOkButton:Landroid/widget/Button;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 65
    const v0, 0x7f080047

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/keyguard/KeyguardSimPersoLockedView;->mMessageArea:Landroid/widget/TextView;

    .line 66
    iget-object v0, p0, Lcom/android/keyguard/KeyguardSimPersoLockedView;->mMessageArea:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    .line 67
    iget-object v0, p0, Lcom/android/keyguard/KeyguardSimPersoLockedView;->mMessageArea:Landroid/widget/TextView;

    const v1, 0x7f0500ac

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(I)V

    .line 69
    :cond_0
    iget-object v0, p0, Lcom/android/keyguard/KeyguardAbsKeyInputView;->mPasswordEntry:Lcom/android/keyguard/KeyguardTextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 70
    return-void
.end method

.method public showUsabilityHint()V
    .locals 0

    .prologue
    .line 149
    return-void
.end method

.method protected verifyPasswordAndUnlock()V
    .locals 3

    .prologue
    .line 258
    iget-object v1, p0, Lcom/android/keyguard/KeyguardAbsKeyInputView;->mPasswordEntry:Lcom/android/keyguard/KeyguardTextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 260
    .local v0, "entry":Ljava/lang/String;
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    iget v2, p0, Lcom/android/keyguard/KeyguardAbsKeyInputView;->mMinInputLen:I

    if-ge v1, v2, :cond_1

    .line 281
    :cond_0
    :goto_0
    return-void

    .line 264
    :cond_1
    iget-boolean v1, p0, Lcom/android/keyguard/KeyguardSimPersoLockedView;->mSimCheckInProgress:Z

    if-nez v1, :cond_0

    .line 265
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/android/keyguard/KeyguardSimPersoLockedView;->mSimCheckInProgress:Z

    .line 266
    new-instance v1, Lcom/android/keyguard/KeyguardSimPersoLockedView$5;

    iget-object v2, p0, Lcom/android/keyguard/KeyguardAbsKeyInputView;->mPasswordEntry:Lcom/android/keyguard/KeyguardTextView;

    invoke-virtual {v2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, p0, v2}, Lcom/android/keyguard/KeyguardSimPersoLockedView$5;-><init>(Lcom/android/keyguard/KeyguardSimPersoLockedView;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    goto :goto_0
.end method
