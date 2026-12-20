.class public Lcom/android/keyguard/MSimKeyguardSimPukView$MSimStateMachine;
.super Lcom/android/keyguard/KeyguardSimPukView$StateMachine;
.source "MSimKeyguardSimPukView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/keyguard/MSimKeyguardSimPukView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4
    name = "MSimStateMachine"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/keyguard/MSimKeyguardSimPukView;


# direct methods
.method protected constructor <init>(Lcom/android/keyguard/MSimKeyguardSimPukView;)V
    .locals 0

    .prologue
    .line 37
    iput-object p1, p0, Lcom/android/keyguard/MSimKeyguardSimPukView$MSimStateMachine;->this$0:Lcom/android/keyguard/MSimKeyguardSimPukView;

    invoke-direct {p0, p1}, Lcom/android/keyguard/KeyguardSimPukView$StateMachine;-><init>(Lcom/android/keyguard/KeyguardSimPukView;)V

    return-void
.end method


# virtual methods
.method public next()V
    .locals 6

    .prologue
    const/4 v5, 0x0

    const/4 v4, 0x2

    const/4 v3, 0x4

    const/4 v2, 0x1

    .line 39
    const/4 v0, 0x0

    .line 40
    .local v0, "msg":I
    iget v1, p0, Lcom/android/keyguard/KeyguardSimPukView$StateMachine;->state:I

    if-nez v1, :cond_5

    .line 41
    iget-object v1, p0, Lcom/android/keyguard/MSimKeyguardSimPukView$MSimStateMachine;->this$0:Lcom/android/keyguard/MSimKeyguardSimPukView;

    iput v3, v1, Lcom/android/keyguard/KeyguardAbsKeyInputView;->mMinInputLen:I

    .line 42
    iget-object v1, p0, Lcom/android/keyguard/MSimKeyguardSimPukView$MSimStateMachine;->this$0:Lcom/android/keyguard/MSimKeyguardSimPukView;

    invoke-virtual {v1}, Lcom/android/keyguard/KeyguardSimPukView;->checkPuk()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 43
    iput v2, p0, Lcom/android/keyguard/KeyguardSimPukView$StateMachine;->state:I

    .line 44
    iget-object v1, p0, Lcom/android/keyguard/MSimKeyguardSimPukView$MSimStateMachine;->this$0:Lcom/android/keyguard/MSimKeyguardSimPukView;

    iget-boolean v1, v1, Lcom/android/keyguard/KeyguardSimPukView;->mIsUPIN:Z

    if-eqz v1, :cond_2

    const v0, 0x7f0500bb

    .line 68
    :cond_0
    :goto_0
    iget-object v1, p0, Lcom/android/keyguard/MSimKeyguardSimPukView$MSimStateMachine;->this$0:Lcom/android/keyguard/MSimKeyguardSimPukView;

    iget-object v1, v1, Lcom/android/keyguard/KeyguardAbsKeyInputView;->mPasswordEntry:Lcom/android/keyguard/KeyguardTextView;

    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 69
    iget-object v1, p0, Lcom/android/keyguard/MSimKeyguardSimPukView$MSimStateMachine;->this$0:Lcom/android/keyguard/MSimKeyguardSimPukView;

    iget-object v1, v1, Lcom/android/keyguard/KeyguardAbsKeyInputView;->mPasswordEntry:Lcom/android/keyguard/KeyguardTextView;

    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setHint(Ljava/lang/CharSequence;)V

    .line 70
    if-eqz v0, :cond_1

    .line 71
    iget-object v1, p0, Lcom/android/keyguard/MSimKeyguardSimPukView$MSimStateMachine;->this$0:Lcom/android/keyguard/MSimKeyguardSimPukView;

    iget-object v1, v1, Lcom/android/keyguard/KeyguardAbsKeyInputView;->mSecurityMessageDisplay:Lcom/android/keyguard/SecurityMessageDisplay;

    invoke-interface {v1, v0, v2}, Lcom/android/keyguard/SecurityMessageDisplay;->setMessage(IZ)V

    .line 73
    :cond_1
    return-void

    .line 44
    :cond_2
    const v0, 0x7f05007c

    goto :goto_0

    .line 46
    :cond_3
    iget-object v1, p0, Lcom/android/keyguard/MSimKeyguardSimPukView$MSimStateMachine;->this$0:Lcom/android/keyguard/MSimKeyguardSimPukView;

    iget-boolean v1, v1, Lcom/android/keyguard/KeyguardSimPukView;->mIsUPIN:Z

    if-eqz v1, :cond_4

    const v0, 0x7f0500b9

    :goto_1
    goto :goto_0

    :cond_4
    const v0, 0x7f050081

    goto :goto_1

    .line 48
    :cond_5
    iget v1, p0, Lcom/android/keyguard/KeyguardSimPukView$StateMachine;->state:I

    if-ne v1, v2, :cond_9

    .line 49
    iget-object v1, p0, Lcom/android/keyguard/MSimKeyguardSimPukView$MSimStateMachine;->this$0:Lcom/android/keyguard/MSimKeyguardSimPukView;

    iput v3, v1, Lcom/android/keyguard/KeyguardAbsKeyInputView;->mMinInputLen:I

    .line 50
    iget-object v1, p0, Lcom/android/keyguard/MSimKeyguardSimPukView$MSimStateMachine;->this$0:Lcom/android/keyguard/MSimKeyguardSimPukView;

    invoke-virtual {v1}, Lcom/android/keyguard/KeyguardSimPukView;->checkPin()Z

    move-result v1

    if-eqz v1, :cond_7

    .line 51
    iput v4, p0, Lcom/android/keyguard/KeyguardSimPukView$StateMachine;->state:I

    .line 52
    iget-object v1, p0, Lcom/android/keyguard/MSimKeyguardSimPukView$MSimStateMachine;->this$0:Lcom/android/keyguard/MSimKeyguardSimPukView;

    iget-boolean v1, v1, Lcom/android/keyguard/KeyguardSimPukView;->mIsUPIN:Z

    if-eqz v1, :cond_6

    const v0, 0x7f0500b6

    :goto_2
    goto :goto_0

    :cond_6
    const v0, 0x7f05007d

    goto :goto_2

    .line 54
    :cond_7
    iget-object v1, p0, Lcom/android/keyguard/MSimKeyguardSimPukView$MSimStateMachine;->this$0:Lcom/android/keyguard/MSimKeyguardSimPukView;

    iget-boolean v1, v1, Lcom/android/keyguard/KeyguardSimPukView;->mIsUPIN:Z

    if-eqz v1, :cond_8

    const v0, 0x7f0500b8

    :goto_3
    goto :goto_0

    :cond_8
    const v0, 0x7f050080

    goto :goto_3

    .line 56
    :cond_9
    iget v1, p0, Lcom/android/keyguard/KeyguardSimPukView$StateMachine;->state:I

    if-ne v1, v4, :cond_0

    .line 57
    iget-object v1, p0, Lcom/android/keyguard/MSimKeyguardSimPukView$MSimStateMachine;->this$0:Lcom/android/keyguard/MSimKeyguardSimPukView;

    iput v3, v1, Lcom/android/keyguard/KeyguardAbsKeyInputView;->mMinInputLen:I

    .line 58
    iget-object v1, p0, Lcom/android/keyguard/MSimKeyguardSimPukView$MSimStateMachine;->this$0:Lcom/android/keyguard/MSimKeyguardSimPukView;

    invoke-virtual {v1}, Lcom/android/keyguard/KeyguardSimPukView;->confirmPin()Z

    move-result v1

    if-eqz v1, :cond_a

    .line 59
    const/4 v1, 0x3

    iput v1, p0, Lcom/android/keyguard/KeyguardSimPukView$StateMachine;->state:I

    .line 60
    const v0, 0x7f05003f

    .line 62
    iget-object v1, p0, Lcom/android/keyguard/MSimKeyguardSimPukView$MSimStateMachine;->this$0:Lcom/android/keyguard/MSimKeyguardSimPukView;

    invoke-virtual {v1}, Lcom/android/keyguard/MSimKeyguardSimPukView;->updateSim()V

    goto :goto_0

    .line 64
    :cond_a
    iput v2, p0, Lcom/android/keyguard/KeyguardSimPukView$StateMachine;->state:I

    .line 65
    iget-object v1, p0, Lcom/android/keyguard/MSimKeyguardSimPukView$MSimStateMachine;->this$0:Lcom/android/keyguard/MSimKeyguardSimPukView;

    iget-boolean v1, v1, Lcom/android/keyguard/KeyguardSimPukView;->mIsUPIN:Z

    if-eqz v1, :cond_b

    const v0, 0x7f0500b7

    :goto_4
    goto :goto_0

    :cond_b
    const v0, 0x7f050083

    goto :goto_4
.end method

.method reset()V
    .locals 7

    .prologue
    const/4 v5, 0x0

    const/4 v4, 0x1

    .line 76
    iget-object v3, p0, Lcom/android/keyguard/MSimKeyguardSimPukView$MSimStateMachine;->this$0:Lcom/android/keyguard/MSimKeyguardSimPukView;

    const/16 v6, 0x8

    iput v6, v3, Lcom/android/keyguard/KeyguardAbsKeyInputView;->mMinInputLen:I

    .line 77
    iget-object v3, p0, Lcom/android/keyguard/MSimKeyguardSimPukView$MSimStateMachine;->this$0:Lcom/android/keyguard/MSimKeyguardSimPukView;

    iput-boolean v4, v3, Lcom/android/keyguard/KeyguardAbsKeyInputView;->mChallengeShown:Z

    .line 78
    const-string v2, ""

    .line 79
    .local v2, "msgAreaMsg":Ljava/lang/String;
    iget-object v3, p0, Lcom/android/keyguard/MSimKeyguardSimPukView$MSimStateMachine;->this$0:Lcom/android/keyguard/MSimKeyguardSimPukView;

    iget-object v3, v3, Lcom/android/keyguard/KeyguardAbsKeyInputView;->mPasswordEntry:Lcom/android/keyguard/KeyguardTextView;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 80
    iget-object v3, p0, Lcom/android/keyguard/MSimKeyguardSimPukView$MSimStateMachine;->this$0:Lcom/android/keyguard/MSimKeyguardSimPukView;

    invoke-static {v3}, Lcom/android/keyguard/MSimKeyguardSimPukView;->access$000(Lcom/android/keyguard/MSimKeyguardSimPukView;)Landroid/content/Context;

    move-result-object v3

    invoke-static {v3}, Lcom/android/keyguard/KeyguardUpdateMonitor;->getInstance(Landroid/content/Context;)Lcom/android/keyguard/KeyguardUpdateMonitor;

    move-result-object v3

    invoke-virtual {v3}, Lcom/android/keyguard/KeyguardUpdateMonitor;->getPukLockedSubscription()I

    move-result v1

    .line 81
    .local v1, "lockedSubscription":I
    iget-object v3, p0, Lcom/android/keyguard/MSimKeyguardSimPukView$MSimStateMachine;->this$0:Lcom/android/keyguard/MSimKeyguardSimPukView;

    invoke-static {v3}, Lcom/android/keyguard/MSimKeyguardSimPukView;->access$100(Lcom/android/keyguard/MSimKeyguardSimPukView;)Landroid/content/Context;

    move-result-object v3

    const-string v6, "phone_msim"

    invoke-virtual {v3, v6}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/MSimTelephonyManager;

    .line 82
    .local v0, "MSimManager":Landroid/telephony/MSimTelephonyManager;
    iget-object v6, p0, Lcom/android/keyguard/MSimKeyguardSimPukView$MSimStateMachine;->this$0:Lcom/android/keyguard/MSimKeyguardSimPukView;

    if-eqz v0, :cond_1

    invoke-virtual {v0, v1}, Landroid/telephony/MSimTelephonyManager;->getIccPin1Replaced(I)Z

    move-result v3

    if-eqz v3, :cond_1

    move v3, v4

    :goto_0
    iput-boolean v3, v6, Lcom/android/keyguard/KeyguardSimPukView;->mIsUPIN:Z

    .line 84
    iget v3, p0, Lcom/android/keyguard/KeyguardSimPukView$StateMachine;->state:I

    const/4 v6, 0x3

    if-eq v3, v6, :cond_0

    .line 85
    iget-object v3, p0, Lcom/android/keyguard/MSimKeyguardSimPukView$MSimStateMachine;->this$0:Lcom/android/keyguard/MSimKeyguardSimPukView;

    invoke-virtual {v3}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    const v6, 0x7f0500b0

    invoke-virtual {v3, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 86
    iget-object v3, p0, Lcom/android/keyguard/MSimKeyguardSimPukView$MSimStateMachine;->this$0:Lcom/android/keyguard/MSimKeyguardSimPukView;

    iget-object v6, v3, Lcom/android/keyguard/KeyguardAbsKeyInputView;->mPasswordEntry:Lcom/android/keyguard/KeyguardTextView;

    iget-object v3, p0, Lcom/android/keyguard/MSimKeyguardSimPukView$MSimStateMachine;->this$0:Lcom/android/keyguard/MSimKeyguardSimPukView;

    iget-boolean v3, v3, Lcom/android/keyguard/KeyguardSimPukView;->mIsUPIN:Z

    if-eqz v3, :cond_2

    const v3, 0x7f0500b2

    :goto_1
    invoke-virtual {v6, v3}, Landroid/widget/TextView;->setHint(I)V

    .line 89
    :cond_0
    if-nez v1, :cond_3

    .line 90
    iget-object v3, p0, Lcom/android/keyguard/MSimKeyguardSimPukView$MSimStateMachine;->this$0:Lcom/android/keyguard/MSimKeyguardSimPukView;

    iget-object v3, v3, Lcom/android/keyguard/KeyguardSimPukView;->mSIMIcon:Landroid/widget/ImageView;

    const v6, 0x7f020022

    invoke-virtual {v3, v6}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 96
    :goto_2
    iget-object v3, p0, Lcom/android/keyguard/MSimKeyguardSimPukView$MSimStateMachine;->this$0:Lcom/android/keyguard/MSimKeyguardSimPukView;

    const-string v6, ""

    iput-object v6, v3, Lcom/android/keyguard/KeyguardSimPukView;->mPinText:Ljava/lang/String;

    .line 97
    iget-object v3, p0, Lcom/android/keyguard/MSimKeyguardSimPukView$MSimStateMachine;->this$0:Lcom/android/keyguard/MSimKeyguardSimPukView;

    const-string v6, ""

    iput-object v6, v3, Lcom/android/keyguard/KeyguardSimPukView;->mPukText:Ljava/lang/String;

    .line 98
    iput v5, p0, Lcom/android/keyguard/KeyguardSimPukView$StateMachine;->state:I

    .line 99
    iget-object v3, p0, Lcom/android/keyguard/MSimKeyguardSimPukView$MSimStateMachine;->this$0:Lcom/android/keyguard/MSimKeyguardSimPukView;

    iget-object v3, v3, Lcom/android/keyguard/KeyguardAbsKeyInputView;->mSecurityMessageDisplay:Lcom/android/keyguard/SecurityMessageDisplay;

    invoke-interface {v3, v2, v4}, Lcom/android/keyguard/SecurityMessageDisplay;->setMessage(Ljava/lang/CharSequence;Z)V

    .line 100
    iget-object v3, p0, Lcom/android/keyguard/MSimKeyguardSimPukView$MSimStateMachine;->this$0:Lcom/android/keyguard/MSimKeyguardSimPukView;

    iget-object v3, v3, Lcom/android/keyguard/KeyguardAbsKeyInputView;->mPasswordEntry:Lcom/android/keyguard/KeyguardTextView;

    invoke-virtual {v3}, Landroid/view/View;->requestFocus()Z

    .line 101
    return-void

    :cond_1
    move v3, v5

    .line 82
    goto :goto_0

    .line 86
    :cond_2
    const v3, 0x7f0500af

    goto :goto_1

    .line 93
    :cond_3
    iget-object v3, p0, Lcom/android/keyguard/MSimKeyguardSimPukView$MSimStateMachine;->this$0:Lcom/android/keyguard/MSimKeyguardSimPukView;

    iget-object v3, v3, Lcom/android/keyguard/KeyguardSimPukView;->mSIMIcon:Landroid/widget/ImageView;

    const v6, 0x7f020023

    invoke-virtual {v3, v6}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_2
.end method
