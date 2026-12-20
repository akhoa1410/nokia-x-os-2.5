.class Lcom/android/keyguard/KeyguardSimPukView$4$1;
.super Ljava/lang/Object;
.source "KeyguardSimPukView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/keyguard/KeyguardSimPukView$4;->onSimLockChangedResponse(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/android/keyguard/KeyguardSimPukView$4;

.field final synthetic val$result:I


# direct methods
.method constructor <init>(Lcom/android/keyguard/KeyguardSimPukView$4;I)V
    .locals 0

    .prologue
    .line 263
    iput-object p1, p0, Lcom/android/keyguard/KeyguardSimPukView$4$1;->this$1:Lcom/android/keyguard/KeyguardSimPukView$4;

    iput p2, p0, Lcom/android/keyguard/KeyguardSimPukView$4$1;->val$result:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 10

    .prologue
    const v2, 0x7f0500aa

    const v3, 0x7f05001a

    const/4 v9, 0x0

    const/4 v8, 0x1

    .line 265
    iget v4, p0, Lcom/android/keyguard/KeyguardSimPukView$4$1;->val$result:I

    if-nez v4, :cond_0

    .line 266
    iget-object v2, p0, Lcom/android/keyguard/KeyguardSimPukView$4$1;->this$1:Lcom/android/keyguard/KeyguardSimPukView$4;

    iget-object v2, v2, Lcom/android/keyguard/KeyguardSimPukView$4;->this$0:Lcom/android/keyguard/KeyguardSimPukView;

    iget-object v2, v2, Lcom/android/keyguard/KeyguardAbsKeyInputView;->mCallback:Lcom/android/keyguard/KeyguardSecurityCallback;

    invoke-interface {v2, v8, v9}, Lcom/android/keyguard/KeyguardSecurityCallback;->dismiss(ZZ)V

    .line 288
    :goto_0
    iget-object v2, p0, Lcom/android/keyguard/KeyguardSimPukView$4$1;->this$1:Lcom/android/keyguard/KeyguardSimPukView$4;

    iget-object v2, v2, Lcom/android/keyguard/KeyguardSimPukView$4;->this$0:Lcom/android/keyguard/KeyguardSimPukView;

    iput-boolean v9, v2, Lcom/android/keyguard/KeyguardSimPukView;->mCheckInProgress:Z

    .line 289
    return-void

    .line 268
    :cond_0
    iget-object v4, p0, Lcom/android/keyguard/KeyguardSimPukView$4$1;->this$1:Lcom/android/keyguard/KeyguardSimPukView$4;

    iget-object v4, v4, Lcom/android/keyguard/KeyguardSimPukView$4;->this$0:Lcom/android/keyguard/KeyguardSimPukView;

    iget-object v4, v4, Lcom/android/keyguard/KeyguardSimPukView;->mStateMachine:Lcom/android/keyguard/KeyguardSimPukView$StateMachine;

    invoke-virtual {v4}, Lcom/android/keyguard/KeyguardSimPukView$StateMachine;->reset()V

    .line 270
    :try_start_0
    const-string v4, "phone"

    invoke-static {v4}, Landroid/os/ServiceManager;->checkService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v4

    invoke-static {v4}, Lcom/android/internal/telephony/ITelephony$Stub;->asInterface(Landroid/os/IBinder;)Lcom/android/internal/telephony/ITelephony;

    move-result-object v4

    invoke-interface {v4}, Lcom/android/internal/telephony/ITelephony;->getIccPin1RetryCount()I

    move-result v0

    .line 272
    .local v0, "attemptsRemaining":I
    iget v4, p0, Lcom/android/keyguard/KeyguardSimPukView$4$1;->val$result:I

    if-ne v4, v8, :cond_3

    .line 273
    if-ltz v0, :cond_1

    .line 274
    iget-object v4, p0, Lcom/android/keyguard/KeyguardSimPukView$4$1;->this$1:Lcom/android/keyguard/KeyguardSimPukView$4;

    iget-object v4, v4, Lcom/android/keyguard/KeyguardSimPukView$4;->this$0:Lcom/android/keyguard/KeyguardSimPukView;

    iget-object v5, v4, Lcom/android/keyguard/KeyguardAbsKeyInputView;->mPasswordEntry:Lcom/android/keyguard/KeyguardTextView;

    iget-object v4, p0, Lcom/android/keyguard/KeyguardSimPukView$4$1;->this$1:Lcom/android/keyguard/KeyguardSimPukView$4;

    iget-object v4, v4, Lcom/android/keyguard/KeyguardSimPukView$4;->this$0:Lcom/android/keyguard/KeyguardSimPukView;

    invoke-virtual {v4}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v6

    iget-object v4, p0, Lcom/android/keyguard/KeyguardSimPukView$4$1;->this$1:Lcom/android/keyguard/KeyguardSimPukView$4;

    iget-object v4, v4, Lcom/android/keyguard/KeyguardSimPukView$4;->this$0:Lcom/android/keyguard/KeyguardSimPukView;

    iget-boolean v4, v4, Lcom/android/keyguard/KeyguardSimPukView;->mIsUPIN:Z

    if-eqz v4, :cond_2

    const v4, 0x7f0500ba

    :goto_1
    invoke-virtual {v6, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Landroid/widget/TextView;->setHint(Ljava/lang/CharSequence;)V

    .line 275
    iget-object v4, p0, Lcom/android/keyguard/KeyguardSimPukView$4$1;->this$1:Lcom/android/keyguard/KeyguardSimPukView$4;

    iget-object v4, v4, Lcom/android/keyguard/KeyguardSimPukView$4;->this$0:Lcom/android/keyguard/KeyguardSimPukView;

    iget-object v4, v4, Lcom/android/keyguard/KeyguardAbsKeyInputView;->mSecurityMessageDisplay:Lcom/android/keyguard/SecurityMessageDisplay;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v6, p0, Lcom/android/keyguard/KeyguardSimPukView$4$1;->this$1:Lcom/android/keyguard/KeyguardSimPukView$4;

    iget-object v6, v6, Lcom/android/keyguard/KeyguardSimPukView$4;->this$0:Lcom/android/keyguard/KeyguardSimPukView;

    invoke-virtual {v6}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v6

    const v7, 0x7f050097

    invoke-virtual {v6, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x1

    invoke-interface {v4, v5, v6}, Lcom/android/keyguard/SecurityMessageDisplay;->setMessage(Ljava/lang/CharSequence;Z)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 286
    .end local v0    # "attemptsRemaining":I
    :cond_1
    :goto_2
    iget-object v2, p0, Lcom/android/keyguard/KeyguardSimPukView$4$1;->this$1:Lcom/android/keyguard/KeyguardSimPukView$4;

    iget-object v2, v2, Lcom/android/keyguard/KeyguardSimPukView$4;->this$0:Lcom/android/keyguard/KeyguardSimPukView;

    iget-object v2, v2, Lcom/android/keyguard/KeyguardAbsKeyInputView;->mPinPukView:Landroid/view/View;

    iget-object v3, p0, Lcom/android/keyguard/KeyguardSimPukView$4$1;->this$1:Lcom/android/keyguard/KeyguardSimPukView$4;

    iget-object v3, v3, Lcom/android/keyguard/KeyguardSimPukView$4;->this$0:Lcom/android/keyguard/KeyguardSimPukView;

    invoke-virtual {v3}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f060019

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getColor(I)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/view/View;->setBackgroundColor(I)V

    goto/16 :goto_0

    .line 274
    .restart local v0    # "attemptsRemaining":I
    :cond_2
    const v4, 0x7f050082

    goto :goto_1

    .line 278
    :cond_3
    :try_start_1
    iget-object v4, p0, Lcom/android/keyguard/KeyguardSimPukView$4$1;->this$1:Lcom/android/keyguard/KeyguardSimPukView$4;

    iget-object v4, v4, Lcom/android/keyguard/KeyguardSimPukView$4;->this$0:Lcom/android/keyguard/KeyguardSimPukView;

    iget-object v5, v4, Lcom/android/keyguard/KeyguardAbsKeyInputView;->mSecurityMessageDisplay:Lcom/android/keyguard/SecurityMessageDisplay;

    iget-object v4, p0, Lcom/android/keyguard/KeyguardSimPukView$4$1;->this$1:Lcom/android/keyguard/KeyguardSimPukView$4;

    iget-object v4, v4, Lcom/android/keyguard/KeyguardSimPukView$4;->this$0:Lcom/android/keyguard/KeyguardSimPukView;

    iget-boolean v4, v4, Lcom/android/keyguard/KeyguardSimPukView;->mIsUPIN:Z

    if-eqz v4, :cond_4

    move v4, v2

    :goto_3
    const/4 v6, 0x1

    invoke-interface {v5, v4, v6}, Lcom/android/keyguard/SecurityMessageDisplay;->setMessage(IZ)V
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_2

    .line 282
    .end local v0    # "attemptsRemaining":I
    :catch_0
    move-exception v1

    .line 283
    .local v1, "e":Landroid/os/RemoteException;
    iget-object v4, p0, Lcom/android/keyguard/KeyguardSimPukView$4$1;->this$1:Lcom/android/keyguard/KeyguardSimPukView$4;

    iget-object v4, v4, Lcom/android/keyguard/KeyguardSimPukView$4;->this$0:Lcom/android/keyguard/KeyguardSimPukView;

    iget-object v4, v4, Lcom/android/keyguard/KeyguardAbsKeyInputView;->mSecurityMessageDisplay:Lcom/android/keyguard/SecurityMessageDisplay;

    iget-object v5, p0, Lcom/android/keyguard/KeyguardSimPukView$4$1;->this$1:Lcom/android/keyguard/KeyguardSimPukView$4;

    iget-object v5, v5, Lcom/android/keyguard/KeyguardSimPukView$4;->this$0:Lcom/android/keyguard/KeyguardSimPukView;

    iget-boolean v5, v5, Lcom/android/keyguard/KeyguardSimPukView;->mIsUPIN:Z

    if-eqz v5, :cond_5

    :goto_4
    invoke-interface {v4, v2, v8}, Lcom/android/keyguard/SecurityMessageDisplay;->setMessage(IZ)V

    goto :goto_2

    .end local v1    # "e":Landroid/os/RemoteException;
    .restart local v0    # "attemptsRemaining":I
    :cond_4
    move v4, v3

    .line 278
    goto :goto_3

    .end local v0    # "attemptsRemaining":I
    .restart local v1    # "e":Landroid/os/RemoteException;
    :cond_5
    move v2, v3

    .line 283
    goto :goto_4
.end method
