.class Lcom/android/keyguard/MSimKeyguardSimPukView$1$1;
.super Ljava/lang/Object;
.source "MSimKeyguardSimPukView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/keyguard/MSimKeyguardSimPukView$1;->onSimLockChangedResponse(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/android/keyguard/MSimKeyguardSimPukView$1;

.field final synthetic val$result:I


# direct methods
.method constructor <init>(Lcom/android/keyguard/MSimKeyguardSimPukView$1;I)V
    .locals 0

    .prologue
    .line 163
    iput-object p1, p0, Lcom/android/keyguard/MSimKeyguardSimPukView$1$1;->this$1:Lcom/android/keyguard/MSimKeyguardSimPukView$1;

    iput p2, p0, Lcom/android/keyguard/MSimKeyguardSimPukView$1$1;->val$result:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 9

    .prologue
    const v3, 0x7f050082

    const v2, 0x7f05001a

    const/4 v8, 0x0

    const/4 v7, 0x1

    .line 165
    iget v4, p0, Lcom/android/keyguard/MSimKeyguardSimPukView$1$1;->val$result:I

    if-nez v4, :cond_0

    .line 166
    iget-object v2, p0, Lcom/android/keyguard/MSimKeyguardSimPukView$1$1;->this$1:Lcom/android/keyguard/MSimKeyguardSimPukView$1;

    iget-object v2, v2, Lcom/android/keyguard/MSimKeyguardSimPukView$1;->this$0:Lcom/android/keyguard/MSimKeyguardSimPukView;

    iget-object v2, v2, Lcom/android/keyguard/KeyguardAbsKeyInputView;->mCallback:Lcom/android/keyguard/KeyguardSecurityCallback;

    invoke-interface {v2, v7, v8}, Lcom/android/keyguard/KeyguardSecurityCallback;->dismiss(ZZ)V

    .line 188
    :goto_0
    iget-object v2, p0, Lcom/android/keyguard/MSimKeyguardSimPukView$1$1;->this$1:Lcom/android/keyguard/MSimKeyguardSimPukView$1;

    iget-object v2, v2, Lcom/android/keyguard/MSimKeyguardSimPukView$1;->this$0:Lcom/android/keyguard/MSimKeyguardSimPukView;

    iput-boolean v8, v2, Lcom/android/keyguard/MSimKeyguardSimPukView;->mCheckInProgress:Z

    .line 189
    return-void

    .line 168
    :cond_0
    iget v4, p0, Lcom/android/keyguard/MSimKeyguardSimPukView$1$1;->val$result:I

    if-ne v4, v7, :cond_3

    .line 169
    iget-object v4, p0, Lcom/android/keyguard/MSimKeyguardSimPukView$1$1;->this$1:Lcom/android/keyguard/MSimKeyguardSimPukView$1;

    iget-object v4, v4, Lcom/android/keyguard/MSimKeyguardSimPukView$1;->this$0:Lcom/android/keyguard/MSimKeyguardSimPukView;

    iget-object v4, v4, Lcom/android/keyguard/KeyguardAbsKeyInputView;->mPasswordEntry:Lcom/android/keyguard/KeyguardTextView;

    invoke-virtual {v4, v3}, Landroid/widget/TextView;->setHint(I)V

    .line 173
    :goto_1
    iget-object v4, p0, Lcom/android/keyguard/MSimKeyguardSimPukView$1$1;->this$1:Lcom/android/keyguard/MSimKeyguardSimPukView$1;

    iget-object v4, v4, Lcom/android/keyguard/MSimKeyguardSimPukView$1;->this$0:Lcom/android/keyguard/MSimKeyguardSimPukView;

    iget-object v4, v4, Lcom/android/keyguard/KeyguardSimPukView;->mStateMachine:Lcom/android/keyguard/KeyguardSimPukView$StateMachine;

    invoke-virtual {v4}, Lcom/android/keyguard/KeyguardSimPukView$StateMachine;->reset()V

    .line 175
    :try_start_0
    const-string v4, "phone_msim"

    invoke-static {v4}, Landroid/os/ServiceManager;->checkService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v4

    invoke-static {v4}, Lcom/android/internal/telephony/msim/ITelephonyMSim$Stub;->asInterface(Landroid/os/IBinder;)Lcom/android/internal/telephony/msim/ITelephonyMSim;

    move-result-object v4

    iget-object v5, p0, Lcom/android/keyguard/MSimKeyguardSimPukView$1$1;->this$1:Lcom/android/keyguard/MSimKeyguardSimPukView$1;

    iget-object v5, v5, Lcom/android/keyguard/MSimKeyguardSimPukView$1;->this$0:Lcom/android/keyguard/MSimKeyguardSimPukView;

    invoke-static {v5}, Lcom/android/keyguard/MSimKeyguardSimPukView;->access$200(Lcom/android/keyguard/MSimKeyguardSimPukView;)Landroid/content/Context;

    move-result-object v5

    invoke-static {v5}, Lcom/android/keyguard/KeyguardUpdateMonitor;->getInstance(Landroid/content/Context;)Lcom/android/keyguard/KeyguardUpdateMonitor;

    move-result-object v5

    invoke-virtual {v5}, Lcom/android/keyguard/KeyguardUpdateMonitor;->getPukLockedSubscription()I

    move-result v5

    invoke-interface {v4, v5}, Lcom/android/internal/telephony/msim/ITelephonyMSim;->getIccPin1RetryCount(I)I

    move-result v0

    .line 177
    .local v0, "attemptsRemaining":I
    if-ltz v0, :cond_2

    .line 178
    iget-object v4, p0, Lcom/android/keyguard/MSimKeyguardSimPukView$1$1;->this$1:Lcom/android/keyguard/MSimKeyguardSimPukView$1;

    iget-object v4, v4, Lcom/android/keyguard/MSimKeyguardSimPukView$1;->this$0:Lcom/android/keyguard/MSimKeyguardSimPukView;

    iget-object v4, v4, Lcom/android/keyguard/KeyguardAbsKeyInputView;->mPasswordEntry:Lcom/android/keyguard/KeyguardTextView;

    iget-object v5, p0, Lcom/android/keyguard/MSimKeyguardSimPukView$1$1;->this$1:Lcom/android/keyguard/MSimKeyguardSimPukView$1;

    iget-object v5, v5, Lcom/android/keyguard/MSimKeyguardSimPukView$1;->this$0:Lcom/android/keyguard/MSimKeyguardSimPukView;

    invoke-virtual {v5}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v5

    iget-object v6, p0, Lcom/android/keyguard/MSimKeyguardSimPukView$1$1;->this$1:Lcom/android/keyguard/MSimKeyguardSimPukView$1;

    iget-object v6, v6, Lcom/android/keyguard/MSimKeyguardSimPukView$1;->this$0:Lcom/android/keyguard/MSimKeyguardSimPukView;

    iget-boolean v6, v6, Lcom/android/keyguard/KeyguardSimPukView;->mIsUPIN:Z

    if-eqz v6, :cond_1

    const v3, 0x7f0500ba

    :cond_1
    invoke-virtual {v5, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Landroid/widget/TextView;->setHint(Ljava/lang/CharSequence;)V

    .line 179
    iget-object v3, p0, Lcom/android/keyguard/MSimKeyguardSimPukView$1$1;->this$1:Lcom/android/keyguard/MSimKeyguardSimPukView$1;

    iget-object v3, v3, Lcom/android/keyguard/MSimKeyguardSimPukView$1;->this$0:Lcom/android/keyguard/MSimKeyguardSimPukView;

    iget-object v3, v3, Lcom/android/keyguard/KeyguardAbsKeyInputView;->mSecurityMessageDisplay:Lcom/android/keyguard/SecurityMessageDisplay;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, p0, Lcom/android/keyguard/MSimKeyguardSimPukView$1$1;->this$1:Lcom/android/keyguard/MSimKeyguardSimPukView$1;

    iget-object v5, v5, Lcom/android/keyguard/MSimKeyguardSimPukView$1;->this$0:Lcom/android/keyguard/MSimKeyguardSimPukView;

    invoke-virtual {v5}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v5

    const v6, 0x7f050097

    invoke-virtual {v5, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x1

    invoke-interface {v3, v4, v5}, Lcom/android/keyguard/SecurityMessageDisplay;->setMessage(Ljava/lang/CharSequence;Z)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 186
    .end local v0    # "attemptsRemaining":I
    :cond_2
    :goto_2
    iget-object v2, p0, Lcom/android/keyguard/MSimKeyguardSimPukView$1$1;->this$1:Lcom/android/keyguard/MSimKeyguardSimPukView$1;

    iget-object v2, v2, Lcom/android/keyguard/MSimKeyguardSimPukView$1;->this$0:Lcom/android/keyguard/MSimKeyguardSimPukView;

    iget-object v2, v2, Lcom/android/keyguard/KeyguardAbsKeyInputView;->mPinPukView:Landroid/view/View;

    iget-object v3, p0, Lcom/android/keyguard/MSimKeyguardSimPukView$1$1;->this$1:Lcom/android/keyguard/MSimKeyguardSimPukView$1;

    iget-object v3, v3, Lcom/android/keyguard/MSimKeyguardSimPukView$1;->this$0:Lcom/android/keyguard/MSimKeyguardSimPukView;

    invoke-virtual {v3}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f060019

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getColor(I)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/view/View;->setBackgroundColor(I)V

    goto/16 :goto_0

    .line 171
    :cond_3
    iget-object v4, p0, Lcom/android/keyguard/MSimKeyguardSimPukView$1$1;->this$1:Lcom/android/keyguard/MSimKeyguardSimPukView$1;

    iget-object v4, v4, Lcom/android/keyguard/MSimKeyguardSimPukView$1;->this$0:Lcom/android/keyguard/MSimKeyguardSimPukView;

    iget-object v4, v4, Lcom/android/keyguard/KeyguardAbsKeyInputView;->mPasswordEntry:Lcom/android/keyguard/KeyguardTextView;

    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setHint(I)V

    goto/16 :goto_1

    .line 182
    :catch_0
    move-exception v1

    .line 183
    .local v1, "e":Landroid/os/RemoteException;
    iget-object v3, p0, Lcom/android/keyguard/MSimKeyguardSimPukView$1$1;->this$1:Lcom/android/keyguard/MSimKeyguardSimPukView$1;

    iget-object v3, v3, Lcom/android/keyguard/MSimKeyguardSimPukView$1;->this$0:Lcom/android/keyguard/MSimKeyguardSimPukView;

    iget-object v3, v3, Lcom/android/keyguard/KeyguardAbsKeyInputView;->mSecurityMessageDisplay:Lcom/android/keyguard/SecurityMessageDisplay;

    iget-object v4, p0, Lcom/android/keyguard/MSimKeyguardSimPukView$1$1;->this$1:Lcom/android/keyguard/MSimKeyguardSimPukView$1;

    iget-object v4, v4, Lcom/android/keyguard/MSimKeyguardSimPukView$1;->this$0:Lcom/android/keyguard/MSimKeyguardSimPukView;

    iget-boolean v4, v4, Lcom/android/keyguard/KeyguardSimPukView;->mIsUPIN:Z

    if-eqz v4, :cond_4

    const v2, 0x7f0500aa

    :cond_4
    invoke-interface {v3, v2, v7}, Lcom/android/keyguard/SecurityMessageDisplay;->setMessage(IZ)V

    goto :goto_2
.end method
