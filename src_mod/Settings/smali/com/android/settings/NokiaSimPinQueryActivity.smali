.class public Lcom/android/settings/NokiaSimPinQueryActivity;
.super Landroid/app/Activity;
.source "NokiaSimPinQueryActivity.java"

# interfaces
.implements Landroid/text/TextWatcher;
.implements Landroid/view/View$OnClickListener;
.implements Landroid/view/View$OnLongClickListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/settings/NokiaSimPinQueryActivity$TouchInput;,
        Lcom/android/settings/NokiaSimPinQueryActivity$CheckSimPin;
    }
.end annotation


# instance fields
.field private Timer_Tick:Ljava/lang/Runnable;

.field private mEnableHaptics:Z

.field private mErrorView:Z

.field private mHandler:Landroid/os/Handler;

.field private mHeaderLayout:Landroid/widget/LinearLayout;

.field private mHeaderTextView:Landroid/widget/TextView;

.field private mHintText:Ljava/lang/CharSequence;

.field private mOkButton:Landroid/widget/Button;

.field private mPasswordEntry:Landroid/widget/TextView;

.field private mPersoText:Ljava/lang/CharSequence;

.field private mPinDelete:Landroid/view/View;

.field private mWrongCodeText:Ljava/lang/CharSequence;


# direct methods
.method public constructor <init>()V
    .locals 1

    .prologue
    .line 45
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 73
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lcom/android/settings/NokiaSimPinQueryActivity;->mHandler:Landroid/os/Handler;

    .line 171
    new-instance v0, Lcom/android/settings/NokiaSimPinQueryActivity$2;

    invoke-direct {v0, p0}, Lcom/android/settings/NokiaSimPinQueryActivity$2;-><init>(Lcom/android/settings/NokiaSimPinQueryActivity;)V

    iput-object v0, p0, Lcom/android/settings/NokiaSimPinQueryActivity;->Timer_Tick:Ljava/lang/Runnable;

    .line 341
    return-void
.end method

.method static synthetic access$000(Lcom/android/settings/NokiaSimPinQueryActivity;)V
    .locals 0
    .param p0, "x0"    # Lcom/android/settings/NokiaSimPinQueryActivity;

    .prologue
    .line 45
    invoke-direct {p0}, Lcom/android/settings/NokiaSimPinQueryActivity;->timeOutHandle()V

    return-void
.end method

.method static synthetic access$100(Lcom/android/settings/NokiaSimPinQueryActivity;)V
    .locals 0
    .param p0, "x0"    # Lcom/android/settings/NokiaSimPinQueryActivity;

    .prologue
    .line 45
    invoke-direct {p0}, Lcom/android/settings/NokiaSimPinQueryActivity;->resetText()V

    return-void
.end method

.method static synthetic access$200(Lcom/android/settings/NokiaSimPinQueryActivity;)V
    .locals 0
    .param p0, "x0"    # Lcom/android/settings/NokiaSimPinQueryActivity;

    .prologue
    .line 45
    invoke-direct {p0}, Lcom/android/settings/NokiaSimPinQueryActivity;->setWrongCode()V

    return-void
.end method

.method static synthetic access$300(Lcom/android/settings/NokiaSimPinQueryActivity;)Landroid/os/Handler;
    .locals 1
    .param p0, "x0"    # Lcom/android/settings/NokiaSimPinQueryActivity;

    .prologue
    .line 45
    iget-object v0, p0, Lcom/android/settings/NokiaSimPinQueryActivity;->mHandler:Landroid/os/Handler;

    return-object v0
.end method

.method private isTactileFeedbackEnabled()Z
    .locals 3

    .prologue
    const/4 v0, 0x1

    .line 183
    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v2, "haptic_feedback_enabled"

    invoke-static {v1, v2, v0}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v1

    if-eqz v1, :cond_0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private resetText()V
    .locals 2

    .prologue
    .line 178
    iget-object v0, p0, Lcom/android/settings/NokiaSimPinQueryActivity;->mPasswordEntry:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/android/settings/NokiaSimPinQueryActivity;->mHintText:Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setHint(Ljava/lang/CharSequence;)V

    .line 179
    iget-object v0, p0, Lcom/android/settings/NokiaSimPinQueryActivity;->mPasswordEntry:Landroid/widget/TextView;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setHintTextColor(I)V

    .line 180
    return-void
.end method

.method private setWrongCode()V
    .locals 4

    .prologue
    .line 155
    iget-object v1, p0, Lcom/android/settings/NokiaSimPinQueryActivity;->mPasswordEntry:Landroid/widget/TextView;

    const-string v2, ""

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 156
    iget-object v1, p0, Lcom/android/settings/NokiaSimPinQueryActivity;->mPasswordEntry:Landroid/widget/TextView;

    const v2, -0xef00

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setHintTextColor(I)V

    .line 157
    iget-object v1, p0, Lcom/android/settings/NokiaSimPinQueryActivity;->mPasswordEntry:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/android/settings/NokiaSimPinQueryActivity;->mWrongCodeText:Ljava/lang/CharSequence;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setHint(Ljava/lang/CharSequence;)V

    .line 158
    new-instance v0, Ljava/util/Timer;

    invoke-direct {v0}, Ljava/util/Timer;-><init>()V

    .line 159
    .local v0, "timer":Ljava/util/Timer;
    new-instance v1, Lcom/android/settings/NokiaSimPinQueryActivity$1;

    invoke-direct {v1, p0}, Lcom/android/settings/NokiaSimPinQueryActivity$1;-><init>(Lcom/android/settings/NokiaSimPinQueryActivity;)V

    const-wide/16 v2, 0xbb8

    invoke-virtual {v0, v1, v2, v3}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;J)V

    .line 165
    return-void
.end method

.method private timeOutHandle()V
    .locals 1

    .prologue
    .line 168
    iget-object v0, p0, Lcom/android/settings/NokiaSimPinQueryActivity;->Timer_Tick:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 169
    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 3
    .param p1, "s"    # Landroid/text/Editable;

    .prologue
    .line 188
    iget-object v1, p0, Lcom/android/settings/NokiaSimPinQueryActivity;->mPasswordEntry:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v0

    .line 189
    .local v0, "passwordLength":I
    if-nez v0, :cond_0

    .line 190
    iget-object v1, p0, Lcom/android/settings/NokiaSimPinQueryActivity;->mPinDelete:Landroid/view/View;

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 193
    :cond_0
    const/4 v1, 0x4

    if-lt v0, v1, :cond_1

    iget-object v1, p0, Lcom/android/settings/NokiaSimPinQueryActivity;->mPersoText:Ljava/lang/CharSequence;

    if-eqz v1, :cond_2

    :cond_1
    const/16 v1, 0x15

    if-ne v0, v1, :cond_3

    iget-object v1, p0, Lcom/android/settings/NokiaSimPinQueryActivity;->mPersoText:Ljava/lang/CharSequence;

    if-eqz v1, :cond_3

    .line 198
    :cond_2
    iget-object v1, p0, Lcom/android/settings/NokiaSimPinQueryActivity;->mOkButton:Landroid/widget/Button;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 200
    :goto_0
    return-void

    .line 199
    :cond_3
    iget-object v1, p0, Lcom/android/settings/NokiaSimPinQueryActivity;->mOkButton:Landroid/widget/Button;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setEnabled(Z)V

    goto :goto_0
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 7
    .param p1, "s"    # Ljava/lang/CharSequence;
    .param p2, "start"    # I
    .param p3, "count"    # I
    .param p4, "after"    # I

    .prologue
    const/4 v6, 0x1

    const/4 v5, 0x0

    .line 203
    iget-object v2, p0, Lcom/android/settings/NokiaSimPinQueryActivity;->mPersoText:Ljava/lang/CharSequence;

    if-eqz v2, :cond_0

    .line 205
    if-nez p4, :cond_1

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v2

    if-ne v2, p3, :cond_1

    .line 207
    const-string v2, "NokiaSimPinQueryActivity"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, " beforeTextChanged: from "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "to empty"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 208
    iget-object v2, p0, Lcom/android/settings/NokiaSimPinQueryActivity;->mPasswordEntry:Landroid/widget/TextView;

    const/16 v3, 0x11

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setGravity(I)V

    .line 209
    iget-object v2, p0, Lcom/android/settings/NokiaSimPinQueryActivity;->mPasswordEntry:Landroid/widget/TextView;

    invoke-virtual {v2, v5, v5, v5, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 226
    :cond_0
    :goto_0
    return-void

    .line 210
    :cond_1
    if-lez p4, :cond_0

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v2

    if-nez v2, :cond_0

    .line 212
    const-string v2, "NokiaSimPinQueryActivity"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, " beforeTextChanged: from empty to lenght "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 213
    iget-object v2, p0, Lcom/android/settings/NokiaSimPinQueryActivity;->mPasswordEntry:Landroid/widget/TextView;

    const/16 v3, 0x15

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setGravity(I)V

    .line 214
    const/high16 v2, 0x41000000    # 8.0f

    invoke-virtual {p0}, Landroid/view/ContextThemeWrapper;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    invoke-static {v6, v2, v3}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v2

    float-to-int v1, v2

    .line 217
    .local v1, "padding_8dp":I
    const/high16 v2, 0x42700000    # 60.0f

    invoke-virtual {p0}, Landroid/view/ContextThemeWrapper;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    invoke-static {v6, v2, v3}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v2

    float-to-int v0, v2

    .line 220
    .local v0, "padding_60dp":I
    iget-object v2, p0, Lcom/android/settings/NokiaSimPinQueryActivity;->mPasswordEntry:Landroid/widget/TextView;

    invoke-virtual {v2, v1, v5, v0, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    goto :goto_0
.end method

.method protected doHapticKeyClick(Landroid/view/View;)V
    .locals 2
    .param p1, "view"    # Landroid/view/View;

    .prologue
    const/4 v1, 0x1

    .line 335
    iget-boolean v0, p0, Lcom/android/settings/NokiaSimPinQueryActivity;->mEnableHaptics:Z

    if-eqz v0, :cond_0

    .line 336
    invoke-virtual {p1, v1, v1}, Landroid/view/View;->performHapticFeedback(II)Z

    .line 339
    :cond_0
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 6
    .param p1, "v"    # Landroid/view/View;

    .prologue
    .line 254
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v4

    sparse-switch v4, :sswitch_data_0

    .line 287
    :cond_0
    :goto_0
    return-void

    .line 256
    :sswitch_0
    invoke-virtual {p0, p1}, Lcom/android/settings/NokiaSimPinQueryActivity;->doHapticKeyClick(Landroid/view/View;)V

    .line 257
    iget-object v4, p0, Lcom/android/settings/NokiaSimPinQueryActivity;->mPersoText:Ljava/lang/CharSequence;

    if-eqz v4, :cond_1

    .line 258
    iget-object v4, p0, Lcom/android/settings/NokiaSimPinQueryActivity;->mPasswordEntry:Landroid/widget/TextView;

    invoke-virtual {v4}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    .line 259
    .local v2, "pin":Ljava/lang/String;
    new-instance v4, Lcom/android/settings/NokiaSimPinQueryActivity$3;

    invoke-direct {v4, p0, v2}, Lcom/android/settings/NokiaSimPinQueryActivity$3;-><init>(Lcom/android/settings/NokiaSimPinQueryActivity;Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/lang/Thread;->start()V

    goto :goto_0

    .line 272
    .end local v2    # "pin":Ljava/lang/String;
    :cond_1
    new-instance v3, Landroid/content/Intent;

    invoke-direct {v3}, Landroid/content/Intent;-><init>()V

    .line 273
    .local v3, "returnIntent":Landroid/content/Intent;
    const-string v4, "com.android.settings.NokiaSimPinQueryActivity.PIN"

    iget-object v5, p0, Lcom/android/settings/NokiaSimPinQueryActivity;->mPasswordEntry:Landroid/widget/TextView;

    invoke-virtual {v5}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 274
    const/4 v4, -0x1

    invoke-virtual {p0, v4, v3}, Landroid/app/Activity;->setResult(ILandroid/content/Intent;)V

    .line 275
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    goto :goto_0

    .line 279
    .end local v3    # "returnIntent":Landroid/content/Intent;
    :sswitch_1
    iget-object v4, p0, Lcom/android/settings/NokiaSimPinQueryActivity;->mPasswordEntry:Landroid/widget/TextView;

    invoke-virtual {v4}, Landroid/widget/TextView;->getEditableText()Landroid/text/Editable;

    move-result-object v0

    .line 280
    .local v0, "digits":Landroid/text/Editable;
    invoke-virtual {p0, p1}, Lcom/android/settings/NokiaSimPinQueryActivity;->doHapticKeyClick(Landroid/view/View;)V

    .line 281
    if-eqz v0, :cond_0

    .line 282
    invoke-interface {v0}, Landroid/text/Editable;->length()I

    move-result v1

    .line 283
    .local v1, "len":I
    if-lez v1, :cond_0

    .line 284
    add-int/lit8 v4, v1, -0x1

    invoke-interface {v0, v4, v1}, Landroid/text/Editable;->delete(II)Landroid/text/Editable;

    goto :goto_0

    .line 254
    nop

    :sswitch_data_0
    .sparse-switch
        0x7f08002a -> :sswitch_1
        0x7f080164 -> :sswitch_0
    .end sparse-switch
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 14
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    const/16 v12, 0x8

    const/4 v9, 0x1

    const/4 v11, 0x0

    .line 77
    invoke-virtual {p0, v9}, Landroid/app/Activity;->requestWindowFeature(I)Z

    .line 78
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 79
    const v9, 0x7f04007f

    invoke-virtual {p0, v9}, Landroid/app/Activity;->setContentView(I)V

    .line 82
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v3

    .line 83
    .local v3, "intent":Landroid/content/Intent;
    const-string v9, "is_simlock"

    invoke-virtual {v3, v9, v11}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v4

    .line 85
    .local v4, "mIsSimLock":Z
    if-eqz v4, :cond_3

    .line 88
    const v9, 0x7f0b0798

    invoke-virtual {p0, v9}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v9

    iput-object v9, p0, Lcom/android/settings/NokiaSimPinQueryActivity;->mPersoText:Ljava/lang/CharSequence;

    .line 89
    const v9, 0x7f0b07f7

    invoke-virtual {p0, v9}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v9

    iput-object v9, p0, Lcom/android/settings/NokiaSimPinQueryActivity;->mHintText:Ljava/lang/CharSequence;

    .line 90
    const v9, 0x7f0b079a

    invoke-virtual {p0, v9}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v9

    iput-object v9, p0, Lcom/android/settings/NokiaSimPinQueryActivity;->mWrongCodeText:Ljava/lang/CharSequence;

    .line 97
    :goto_0
    const-string v9, "com.android.settings.NokiaSimPinQueryActivity.TITLE"

    invoke-virtual {v3, v9}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 98
    .local v2, "headerText":Ljava/lang/CharSequence;
    const-string v9, "com.android.settings.NokiaSimPinQueryActivity.SUBS"

    invoke-virtual {v3, v9, v11}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v8

    .line 99
    .local v8, "subs":I
    const-string v9, "com.android.settings.NokiaSimPinQueryActivity.ERROR"

    invoke-virtual {v3, v9, v11}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v9

    iput-boolean v9, p0, Lcom/android/settings/NokiaSimPinQueryActivity;->mErrorView:Z

    .line 101
    new-instance v9, Lcom/android/settings/NokiaSimPinQueryActivity$TouchInput;

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v10

    invoke-virtual {v10}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v10

    invoke-virtual {v10}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v10

    invoke-direct {v9, p0, v10}, Lcom/android/settings/NokiaSimPinQueryActivity$TouchInput;-><init>(Lcom/android/settings/NokiaSimPinQueryActivity;Landroid/view/View;)V

    .line 103
    invoke-direct {p0}, Lcom/android/settings/NokiaSimPinQueryActivity;->isTactileFeedbackEnabled()Z

    move-result v9

    iput-boolean v9, p0, Lcom/android/settings/NokiaSimPinQueryActivity;->mEnableHaptics:Z

    .line 105
    const v9, 0x7f080164

    invoke-virtual {p0, v9}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v9

    check-cast v9, Landroid/widget/Button;

    iput-object v9, p0, Lcom/android/settings/NokiaSimPinQueryActivity;->mOkButton:Landroid/widget/Button;

    .line 106
    iget-object v9, p0, Lcom/android/settings/NokiaSimPinQueryActivity;->mOkButton:Landroid/widget/Button;

    invoke-virtual {v9, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 107
    iget-object v9, p0, Lcom/android/settings/NokiaSimPinQueryActivity;->mOkButton:Landroid/widget/Button;

    invoke-virtual {v9, v11}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 108
    const v9, 0x7f08002a

    invoke-virtual {p0, v9}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v9

    iput-object v9, p0, Lcom/android/settings/NokiaSimPinQueryActivity;->mPinDelete:Landroid/view/View;

    .line 109
    iget-object v9, p0, Lcom/android/settings/NokiaSimPinQueryActivity;->mPinDelete:Landroid/view/View;

    invoke-virtual {v9, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 110
    iget-object v9, p0, Lcom/android/settings/NokiaSimPinQueryActivity;->mPinDelete:Landroid/view/View;

    invoke-virtual {v9, p0}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 111
    const v9, 0x7f080029

    invoke-virtual {p0, v9}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v9

    check-cast v9, Landroid/widget/TextView;

    iput-object v9, p0, Lcom/android/settings/NokiaSimPinQueryActivity;->mPasswordEntry:Landroid/widget/TextView;

    .line 112
    const v9, 0x7f080027

    invoke-virtual {p0, v9}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v9

    check-cast v9, Landroid/widget/TextView;

    iput-object v9, p0, Lcom/android/settings/NokiaSimPinQueryActivity;->mHeaderTextView:Landroid/widget/TextView;

    .line 113
    const v9, 0x7f080036

    invoke-virtual {p0, v9}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    .line 114
    .local v1, "headerIcon":Landroid/widget/ImageView;
    const v9, 0x7f080026

    invoke-virtual {p0, v9}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v9

    check-cast v9, Landroid/widget/LinearLayout;

    iput-object v9, p0, Lcom/android/settings/NokiaSimPinQueryActivity;->mHeaderLayout:Landroid/widget/LinearLayout;

    .line 115
    iget-boolean v9, p0, Lcom/android/settings/NokiaSimPinQueryActivity;->mErrorView:Z

    if-eqz v9, :cond_0

    iget-object v9, p0, Lcom/android/settings/NokiaSimPinQueryActivity;->mHeaderLayout:Landroid/widget/LinearLayout;

    const v10, -0xef00

    invoke-virtual {v9, v10}, Landroid/view/View;->setBackgroundColor(I)V

    .line 116
    :cond_0
    if-eqz v2, :cond_1

    iget-object v9, p0, Lcom/android/settings/NokiaSimPinQueryActivity;->mHeaderTextView:Landroid/widget/TextView;

    invoke-virtual {v9, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 117
    :cond_1
    const v9, 0x7f080037

    invoke-virtual {p0, v9}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/TextView;

    .line 119
    .local v5, "messageAreaView":Landroid/widget/TextView;
    iget-object v9, p0, Lcom/android/settings/NokiaSimPinQueryActivity;->mPersoText:Ljava/lang/CharSequence;

    if-eqz v9, :cond_4

    .line 121
    invoke-virtual {v1, v12}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 122
    iget-object v9, p0, Lcom/android/settings/NokiaSimPinQueryActivity;->mHeaderTextView:Landroid/widget/TextView;

    invoke-virtual {v9, v12}, Landroid/view/View;->setVisibility(I)V

    .line 123
    iget-object v9, p0, Lcom/android/settings/NokiaSimPinQueryActivity;->mPersoText:Ljava/lang/CharSequence;

    invoke-virtual {v5, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 124
    iget-object v9, p0, Lcom/android/settings/NokiaSimPinQueryActivity;->mHintText:Ljava/lang/CharSequence;

    if-eqz v9, :cond_2

    iget-object v9, p0, Lcom/android/settings/NokiaSimPinQueryActivity;->mPasswordEntry:Landroid/widget/TextView;

    iget-object v10, p0, Lcom/android/settings/NokiaSimPinQueryActivity;->mHintText:Ljava/lang/CharSequence;

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setHint(Ljava/lang/CharSequence;)V

    .line 141
    :cond_2
    :goto_1
    iget-object v9, p0, Lcom/android/settings/NokiaSimPinQueryActivity;->mPasswordEntry:Landroid/widget/TextView;

    invoke-static {}, Landroid/text/method/PasswordTransformationMethodNokia;->getInstance()Landroid/text/method/PasswordTransformationMethodNokia;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setTransformationMethod(Landroid/text/method/TransformationMethod;)V

    .line 142
    iget-object v9, p0, Lcom/android/settings/NokiaSimPinQueryActivity;->mPasswordEntry:Landroid/widget/TextView;

    invoke-virtual {v9, p0}, Landroid/widget/TextView;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 145
    :try_start_0
    iget-object v9, p0, Lcom/android/settings/NokiaSimPinQueryActivity;->mPasswordEntry:Landroid/widget/TextView;

    const/4 v10, 0x0

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setSelected(Z)V

    .line 146
    iget-object v9, p0, Lcom/android/settings/NokiaSimPinQueryActivity;->mPasswordEntry:Landroid/widget/TextView;

    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v9

    const-string v10, "setShowSoftInputOnFocus"

    const/4 v11, 0x1

    new-array v11, v11, [Ljava/lang/Class;

    const/4 v12, 0x0

    sget-object v13, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v13, v11, v12

    invoke-virtual {v9, v10, v11}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v7

    .line 147
    .local v7, "setShowSoftInputOnFocus":Ljava/lang/reflect/Method;
    const/4 v9, 0x1

    invoke-virtual {v7, v9}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V

    .line 148
    iget-object v9, p0, Lcom/android/settings/NokiaSimPinQueryActivity;->mPasswordEntry:Landroid/widget/TextView;

    const/4 v10, 0x1

    new-array v10, v10, [Ljava/lang/Object;

    const/4 v11, 0x0

    const/4 v12, 0x0

    invoke-static {v12}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v12

    aput-object v12, v10, v11

    invoke-virtual {v7, v9, v10}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 152
    .end local v7    # "setShowSoftInputOnFocus":Ljava/lang/reflect/Method;
    :goto_2
    return-void

    .line 92
    .end local v1    # "headerIcon":Landroid/widget/ImageView;
    .end local v2    # "headerText":Ljava/lang/CharSequence;
    .end local v5    # "messageAreaView":Landroid/widget/TextView;
    .end local v8    # "subs":I
    :cond_3
    const/4 v9, 0x0

    iput-object v9, p0, Lcom/android/settings/NokiaSimPinQueryActivity;->mPersoText:Ljava/lang/CharSequence;

    .line 93
    const-string v9, "com.android.settings.NokiaSimPinQueryActivity.MESSAGE"

    invoke-virtual {v3, v9}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    iput-object v9, p0, Lcom/android/settings/NokiaSimPinQueryActivity;->mHintText:Ljava/lang/CharSequence;

    .line 94
    const-string v9, "com.android.settings.NokiaSimPinQueryActivity.WRONG_CODE_MESSAGE"

    invoke-virtual {v3, v9}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    iput-object v9, p0, Lcom/android/settings/NokiaSimPinQueryActivity;->mWrongCodeText:Ljava/lang/CharSequence;

    goto/16 :goto_0

    .line 126
    .restart local v1    # "headerIcon":Landroid/widget/ImageView;
    .restart local v2    # "headerText":Ljava/lang/CharSequence;
    .restart local v5    # "messageAreaView":Landroid/widget/TextView;
    .restart local v8    # "subs":I
    :cond_4
    iget-object v9, p0, Lcom/android/settings/NokiaSimPinQueryActivity;->mHintText:Ljava/lang/CharSequence;

    if-eqz v9, :cond_5

    iget-object v9, p0, Lcom/android/settings/NokiaSimPinQueryActivity;->mPasswordEntry:Landroid/widget/TextView;

    iget-object v10, p0, Lcom/android/settings/NokiaSimPinQueryActivity;->mHintText:Ljava/lang/CharSequence;

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setHint(Ljava/lang/CharSequence;)V

    .line 127
    :cond_5
    invoke-virtual {v5, v12}, Landroid/view/View;->setVisibility(I)V

    .line 128
    const-string v9, "phone_msim"

    invoke-virtual {p0, v9}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/telephony/MSimTelephonyManager;

    .line 129
    .local v6, "msimManager":Landroid/telephony/MSimTelephonyManager;
    if-eqz v6, :cond_7

    invoke-virtual {v6}, Landroid/telephony/MSimTelephonyManager;->isMultiSimEnabled()Z

    move-result v9

    if-eqz v9, :cond_7

    .line 130
    if-nez v8, :cond_6

    .line 131
    const v9, 0x7f0200e6

    invoke-virtual {v1, v9}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_1

    .line 133
    :cond_6
    const v9, 0x7f0200e7

    invoke-virtual {v1, v9}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_1

    .line 137
    :cond_7
    const v9, 0x7f0200e5

    invoke-virtual {v1, v9}, Landroid/widget/ImageView;->setImageResource(I)V

    goto/16 :goto_1

    .line 149
    .end local v6    # "msimManager":Landroid/telephony/MSimTelephonyManager;
    :catch_0
    move-exception v0

    .line 150
    .local v0, "e":Ljava/lang/Exception;
    const-string v9, "NokiaSimPinQueryActivity"

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, " onCreate: "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2
.end method

.method public onLongClick(Landroid/view/View;)Z
    .locals 2
    .param p1, "v"    # Landroid/view/View;

    .prologue
    .line 290
    iget-object v0, p0, Lcom/android/settings/NokiaSimPinQueryActivity;->mPasswordEntry:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 291
    const/4 v0, 0x1

    return v0
.end method

.method protected onResume()V
    .locals 2

    .prologue
    .line 249
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Landroid/view/Window;->setSoftInputMode(I)V

    .line 250
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 251
    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 4
    .param p1, "s"    # Ljava/lang/CharSequence;
    .param p2, "start"    # I
    .param p3, "before"    # I
    .param p4, "count"    # I

    .prologue
    const/4 v3, 0x0

    .line 229
    invoke-direct {p0}, Lcom/android/settings/NokiaSimPinQueryActivity;->resetText()V

    .line 230
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-nez v0, :cond_1

    .line 231
    iget-object v0, p0, Lcom/android/settings/NokiaSimPinQueryActivity;->mPinDelete:Landroid/view/View;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 232
    iget-object v0, p0, Lcom/android/settings/NokiaSimPinQueryActivity;->mPasswordEntry:Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/view/ContextThemeWrapper;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0d0033

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v3, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 245
    :cond_0
    :goto_0
    return-void

    .line 235
    :cond_1
    iget-object v0, p0, Lcom/android/settings/NokiaSimPinQueryActivity;->mPinDelete:Landroid/view/View;

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    .line 236
    iget-object v0, p0, Lcom/android/settings/NokiaSimPinQueryActivity;->mPasswordEntry:Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/view/ContextThemeWrapper;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0d0034

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v3, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 239
    iget-boolean v0, p0, Lcom/android/settings/NokiaSimPinQueryActivity;->mErrorView:Z

    if-eqz v0, :cond_0

    .line 240
    iget-object v0, p0, Lcom/android/settings/NokiaSimPinQueryActivity;->mHeaderLayout:Landroid/widget/LinearLayout;

    const v1, -0xff431c

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 241
    iget-object v0, p0, Lcom/android/settings/NokiaSimPinQueryActivity;->mHeaderTextView:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 242
    iput-boolean v3, p0, Lcom/android/settings/NokiaSimPinQueryActivity;->mErrorView:Z

    goto :goto_0
.end method

.method protected reportDigit(I)V
    .locals 3
    .param p1, "digit"    # I

    .prologue
    .line 327
    iget-object v1, p0, Lcom/android/settings/NokiaSimPinQueryActivity;->mPasswordEntry:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v0

    .line 328
    .local v0, "currentLenght":I
    const/16 v1, 0x8

    if-lt v0, v1, :cond_0

    iget-object v1, p0, Lcom/android/settings/NokiaSimPinQueryActivity;->mPersoText:Ljava/lang/CharSequence;

    if-eqz v1, :cond_1

    const/16 v1, 0x15

    if-ge v0, v1, :cond_1

    .line 330
    :cond_0
    iget-object v1, p0, Lcom/android/settings/NokiaSimPinQueryActivity;->mPasswordEntry:Landroid/widget/TextView;

    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->append(Ljava/lang/CharSequence;)V

    .line 332
    :cond_1
    return-void
.end method
