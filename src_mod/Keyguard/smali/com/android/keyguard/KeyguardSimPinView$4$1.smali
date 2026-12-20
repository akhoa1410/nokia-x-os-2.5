.class Lcom/android/keyguard/KeyguardSimPinView$4$1;
.super Ljava/lang/Object;
.source "KeyguardSimPinView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/keyguard/KeyguardSimPinView$4;->onSimCheckResponse(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/android/keyguard/KeyguardSimPinView$4;

.field final synthetic val$result:I


# direct methods
.method constructor <init>(Lcom/android/keyguard/KeyguardSimPinView$4;I)V
    .locals 0

    .prologue
    .line 219
    iput-object p1, p0, Lcom/android/keyguard/KeyguardSimPinView$4$1;->this$1:Lcom/android/keyguard/KeyguardSimPinView$4;

    iput p2, p0, Lcom/android/keyguard/KeyguardSimPinView$4$1;->val$result:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .prologue
    const/4 v3, 0x0

    const/4 v2, 0x1

    .line 221
    iget-object v0, p0, Lcom/android/keyguard/KeyguardSimPinView$4$1;->this$1:Lcom/android/keyguard/KeyguardSimPinView$4;

    iget-object v0, v0, Lcom/android/keyguard/KeyguardSimPinView$4;->this$0:Lcom/android/keyguard/KeyguardSimPinView;

    iget-object v0, v0, Lcom/android/keyguard/KeyguardAbsKeyInputView;->mSecurityMessageDisplay:Lcom/android/keyguard/SecurityMessageDisplay;

    const-string v1, ""

    invoke-interface {v0, v1, v2}, Lcom/android/keyguard/SecurityMessageDisplay;->setMessage(Ljava/lang/CharSequence;Z)V

    .line 222
    iget-object v0, p0, Lcom/android/keyguard/KeyguardSimPinView$4$1;->this$1:Lcom/android/keyguard/KeyguardSimPinView$4;

    iget-object v0, v0, Lcom/android/keyguard/KeyguardSimPinView$4;->this$0:Lcom/android/keyguard/KeyguardSimPinView;

    iget-object v0, v0, Lcom/android/keyguard/KeyguardAbsKeyInputView;->mPasswordEntry:Lcom/android/keyguard/KeyguardTextView;

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 224
    iget-object v0, p0, Lcom/android/keyguard/KeyguardSimPinView$4$1;->this$1:Lcom/android/keyguard/KeyguardSimPinView$4;

    iget-object v0, v0, Lcom/android/keyguard/KeyguardSimPinView$4;->this$0:Lcom/android/keyguard/KeyguardSimPinView;

    invoke-virtual {v0}, Lcom/android/keyguard/KeyguardSimPinView;->resetState()V

    .line 226
    iget v0, p0, Lcom/android/keyguard/KeyguardSimPinView$4$1;->val$result:I

    if-nez v0, :cond_0

    .line 227
    iget-object v0, p0, Lcom/android/keyguard/KeyguardSimPinView$4$1;->this$1:Lcom/android/keyguard/KeyguardSimPinView$4;

    iget-object v0, v0, Lcom/android/keyguard/KeyguardSimPinView$4;->this$0:Lcom/android/keyguard/KeyguardSimPinView;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/android/keyguard/KeyguardUpdateMonitor;->getInstance(Landroid/content/Context;)Lcom/android/keyguard/KeyguardUpdateMonitor;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/keyguard/KeyguardUpdateMonitor;->reportSimUnlocked()V

    .line 228
    iget-object v0, p0, Lcom/android/keyguard/KeyguardSimPinView$4$1;->this$1:Lcom/android/keyguard/KeyguardSimPinView$4;

    iget-object v0, v0, Lcom/android/keyguard/KeyguardSimPinView$4;->this$0:Lcom/android/keyguard/KeyguardSimPinView;

    iget-object v0, v0, Lcom/android/keyguard/KeyguardAbsKeyInputView;->mCallback:Lcom/android/keyguard/KeyguardSecurityCallback;

    invoke-interface {v0, v2, v3}, Lcom/android/keyguard/KeyguardSecurityCallback;->dismiss(ZZ)V

    .line 237
    :goto_0
    iget-object v0, p0, Lcom/android/keyguard/KeyguardSimPinView$4$1;->this$1:Lcom/android/keyguard/KeyguardSimPinView$4;

    iget-object v0, v0, Lcom/android/keyguard/KeyguardSimPinView$4;->this$0:Lcom/android/keyguard/KeyguardSimPinView;

    iget-object v0, v0, Lcom/android/keyguard/KeyguardAbsKeyInputView;->mCallback:Lcom/android/keyguard/KeyguardSecurityCallback;

    const-wide/16 v1, 0x0

    invoke-interface {v0, v1, v2}, Lcom/android/keyguard/KeyguardSecurityCallback;->userActivity(J)V

    .line 238
    iget-object v0, p0, Lcom/android/keyguard/KeyguardSimPinView$4$1;->this$1:Lcom/android/keyguard/KeyguardSimPinView$4;

    iget-object v0, v0, Lcom/android/keyguard/KeyguardSimPinView$4;->this$0:Lcom/android/keyguard/KeyguardSimPinView;

    iput-boolean v3, v0, Lcom/android/keyguard/KeyguardSimPinView;->mSimCheckInProgress:Z

    .line 239
    return-void

    .line 230
    :cond_0
    iget v0, p0, Lcom/android/keyguard/KeyguardSimPinView$4$1;->val$result:I

    if-ne v0, v2, :cond_2

    .line 231
    iget-object v0, p0, Lcom/android/keyguard/KeyguardSimPinView$4$1;->this$1:Lcom/android/keyguard/KeyguardSimPinView$4;

    iget-object v0, v0, Lcom/android/keyguard/KeyguardSimPinView$4;->this$0:Lcom/android/keyguard/KeyguardSimPinView;

    iget-object v1, v0, Lcom/android/keyguard/KeyguardAbsKeyInputView;->mPasswordEntry:Lcom/android/keyguard/KeyguardTextView;

    iget-object v0, p0, Lcom/android/keyguard/KeyguardSimPinView$4$1;->this$1:Lcom/android/keyguard/KeyguardSimPinView$4;

    iget-object v0, v0, Lcom/android/keyguard/KeyguardSimPinView$4;->this$0:Lcom/android/keyguard/KeyguardSimPinView;

    iget-boolean v0, v0, Lcom/android/keyguard/KeyguardSimPinView;->mIsUPIN:Z

    if-eqz v0, :cond_1

    const v0, 0x7f0500b5

    :goto_1
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setHint(I)V

    .line 235
    :goto_2
    iget-object v0, p0, Lcom/android/keyguard/KeyguardSimPinView$4$1;->this$1:Lcom/android/keyguard/KeyguardSimPinView$4;

    iget-object v0, v0, Lcom/android/keyguard/KeyguardSimPinView$4;->this$0:Lcom/android/keyguard/KeyguardSimPinView;

    iget-object v0, v0, Lcom/android/keyguard/KeyguardAbsKeyInputView;->mPinPukView:Landroid/view/View;

    iget-object v1, p0, Lcom/android/keyguard/KeyguardSimPinView$4$1;->this$1:Lcom/android/keyguard/KeyguardSimPinView$4;

    iget-object v1, v1, Lcom/android/keyguard/KeyguardSimPinView$4;->this$0:Lcom/android/keyguard/KeyguardSimPinView;

    invoke-virtual {v1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f060019

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    goto :goto_0

    .line 231
    :cond_1
    const v0, 0x7f0500b3

    goto :goto_1

    .line 233
    :cond_2
    iget-object v0, p0, Lcom/android/keyguard/KeyguardSimPinView$4$1;->this$1:Lcom/android/keyguard/KeyguardSimPinView$4;

    iget-object v0, v0, Lcom/android/keyguard/KeyguardSimPinView$4;->this$0:Lcom/android/keyguard/KeyguardSimPinView;

    iget-object v0, v0, Lcom/android/keyguard/KeyguardAbsKeyInputView;->mPasswordEntry:Lcom/android/keyguard/KeyguardTextView;

    const v1, 0x7f050019

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setHint(I)V

    goto :goto_2
.end method
