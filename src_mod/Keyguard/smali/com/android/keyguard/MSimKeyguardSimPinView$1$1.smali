.class Lcom/android/keyguard/MSimKeyguardSimPinView$1$1;
.super Ljava/lang/Object;
.source "MSimKeyguardSimPinView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/keyguard/MSimKeyguardSimPinView$1;->onSimCheckResponse(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/android/keyguard/MSimKeyguardSimPinView$1;

.field final synthetic val$result:I


# direct methods
.method constructor <init>(Lcom/android/keyguard/MSimKeyguardSimPinView$1;I)V
    .locals 0

    .prologue
    .line 222
    iput-object p1, p0, Lcom/android/keyguard/MSimKeyguardSimPinView$1$1;->this$1:Lcom/android/keyguard/MSimKeyguardSimPinView$1;

    iput p2, p0, Lcom/android/keyguard/MSimKeyguardSimPinView$1$1;->val$result:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .prologue
    const/4 v3, 0x1

    .line 224
    invoke-static {}, Lcom/android/keyguard/MSimKeyguardSimPinView;->access$100()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "MSimCheckSimPin() : result = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/android/keyguard/MSimKeyguardSimPinView$1$1;->val$result:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 225
    iget-object v0, p0, Lcom/android/keyguard/MSimKeyguardSimPinView$1$1;->this$1:Lcom/android/keyguard/MSimKeyguardSimPinView$1;

    iget-object v0, v0, Lcom/android/keyguard/MSimKeyguardSimPinView$1;->this$0:Lcom/android/keyguard/MSimKeyguardSimPinView;

    iget-object v0, v0, Lcom/android/keyguard/KeyguardAbsKeyInputView;->mPasswordEntry:Lcom/android/keyguard/KeyguardTextView;

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 227
    iget v0, p0, Lcom/android/keyguard/MSimKeyguardSimPinView$1$1;->val$result:I

    if-nez v0, :cond_0

    .line 230
    iget-object v0, p0, Lcom/android/keyguard/MSimKeyguardSimPinView$1$1;->this$1:Lcom/android/keyguard/MSimKeyguardSimPinView$1;

    iget-object v0, v0, Lcom/android/keyguard/MSimKeyguardSimPinView$1;->this$0:Lcom/android/keyguard/MSimKeyguardSimPinView;

    invoke-static {v0, v3}, Lcom/android/keyguard/MSimKeyguardSimPinView;->access$200(Lcom/android/keyguard/MSimKeyguardSimPinView;Z)V

    .line 239
    :goto_0
    iget-object v0, p0, Lcom/android/keyguard/MSimKeyguardSimPinView$1$1;->this$1:Lcom/android/keyguard/MSimKeyguardSimPinView$1;

    iget-object v0, v0, Lcom/android/keyguard/MSimKeyguardSimPinView$1;->this$0:Lcom/android/keyguard/MSimKeyguardSimPinView;

    invoke-virtual {v0}, Lcom/android/keyguard/MSimKeyguardSimPinView;->resetState()V

    .line 240
    iget-object v0, p0, Lcom/android/keyguard/MSimKeyguardSimPinView$1$1;->this$1:Lcom/android/keyguard/MSimKeyguardSimPinView$1;

    iget-object v0, v0, Lcom/android/keyguard/MSimKeyguardSimPinView$1;->this$0:Lcom/android/keyguard/MSimKeyguardSimPinView;

    iget-object v0, v0, Lcom/android/keyguard/KeyguardAbsKeyInputView;->mCallback:Lcom/android/keyguard/KeyguardSecurityCallback;

    const-wide/16 v1, 0x0

    invoke-interface {v0, v1, v2}, Lcom/android/keyguard/KeyguardSecurityCallback;->userActivity(J)V

    .line 241
    iget-object v0, p0, Lcom/android/keyguard/MSimKeyguardSimPinView$1$1;->this$1:Lcom/android/keyguard/MSimKeyguardSimPinView$1;

    iget-object v0, v0, Lcom/android/keyguard/MSimKeyguardSimPinView$1;->this$0:Lcom/android/keyguard/MSimKeyguardSimPinView;

    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/android/keyguard/MSimKeyguardSimPinView;->mSimCheckInProgress:Z

    .line 242
    return-void

    .line 232
    :cond_0
    iget v0, p0, Lcom/android/keyguard/MSimKeyguardSimPinView$1$1;->val$result:I

    if-ne v0, v3, :cond_1

    .line 233
    iget-object v0, p0, Lcom/android/keyguard/MSimKeyguardSimPinView$1$1;->this$1:Lcom/android/keyguard/MSimKeyguardSimPinView$1;

    iget-object v0, v0, Lcom/android/keyguard/MSimKeyguardSimPinView$1;->this$0:Lcom/android/keyguard/MSimKeyguardSimPinView;

    iget-object v0, v0, Lcom/android/keyguard/KeyguardAbsKeyInputView;->mPasswordEntry:Lcom/android/keyguard/KeyguardTextView;

    const v1, 0x7f0500b3

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setHint(I)V

    .line 237
    :goto_1
    iget-object v0, p0, Lcom/android/keyguard/MSimKeyguardSimPinView$1$1;->this$1:Lcom/android/keyguard/MSimKeyguardSimPinView$1;

    iget-object v0, v0, Lcom/android/keyguard/MSimKeyguardSimPinView$1;->this$0:Lcom/android/keyguard/MSimKeyguardSimPinView;

    iget-object v0, v0, Lcom/android/keyguard/KeyguardAbsKeyInputView;->mPinPukView:Landroid/view/View;

    iget-object v1, p0, Lcom/android/keyguard/MSimKeyguardSimPinView$1$1;->this$1:Lcom/android/keyguard/MSimKeyguardSimPinView$1;

    iget-object v1, v1, Lcom/android/keyguard/MSimKeyguardSimPinView$1;->this$0:Lcom/android/keyguard/MSimKeyguardSimPinView;

    invoke-virtual {v1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f060019

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    goto :goto_0

    .line 235
    :cond_1
    iget-object v0, p0, Lcom/android/keyguard/MSimKeyguardSimPinView$1$1;->this$1:Lcom/android/keyguard/MSimKeyguardSimPinView$1;

    iget-object v0, v0, Lcom/android/keyguard/MSimKeyguardSimPinView$1;->this$0:Lcom/android/keyguard/MSimKeyguardSimPinView;

    iget-object v0, v0, Lcom/android/keyguard/KeyguardAbsKeyInputView;->mPasswordEntry:Lcom/android/keyguard/KeyguardTextView;

    const v1, 0x7f050019

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setHint(I)V

    goto :goto_1
.end method
