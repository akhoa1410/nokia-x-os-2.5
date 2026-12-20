.class Lcom/android/keyguard/KeyguardSimPersoLockedView$1;
.super Ljava/lang/Object;
.source "KeyguardSimPersoLockedView.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/keyguard/KeyguardSimPersoLockedView;->onFinishInflate()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/keyguard/KeyguardSimPersoLockedView;


# direct methods
.method constructor <init>(Lcom/android/keyguard/KeyguardSimPersoLockedView;)V
    .locals 0

    .prologue
    .line 85
    iput-object p1, p0, Lcom/android/keyguard/KeyguardSimPersoLockedView$1;->this$0:Lcom/android/keyguard/KeyguardSimPersoLockedView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 5
    .param p1, "v"    # Landroid/view/View;

    .prologue
    const/4 v4, 0x1

    .line 88
    iget-object v2, p0, Lcom/android/keyguard/KeyguardSimPersoLockedView$1;->this$0:Lcom/android/keyguard/KeyguardSimPersoLockedView;

    iget-object v2, v2, Lcom/android/keyguard/KeyguardAbsKeyInputView;->mPasswordEntry:Lcom/android/keyguard/KeyguardTextView;

    invoke-virtual {v2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    .line 89
    .local v0, "str":Ljava/lang/CharSequence;
    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v2

    if-lt v2, v4, :cond_0

    .line 90
    iget-object v2, p0, Lcom/android/keyguard/KeyguardSimPersoLockedView$1;->this$0:Lcom/android/keyguard/KeyguardSimPersoLockedView;

    invoke-virtual {v2}, Lcom/android/keyguard/KeyguardAbsKeyInputView;->doHapticKeyClick()V

    .line 91
    iget-object v2, p0, Lcom/android/keyguard/KeyguardSimPersoLockedView$1;->this$0:Lcom/android/keyguard/KeyguardSimPersoLockedView;

    invoke-virtual {v2}, Lcom/android/keyguard/KeyguardSimPersoLockedView;->verifyPasswordAndUnlock()V

    .line 100
    :goto_0
    return-void

    .line 94
    :cond_0
    iget-object v2, p0, Lcom/android/keyguard/KeyguardSimPersoLockedView$1;->this$0:Lcom/android/keyguard/KeyguardSimPersoLockedView;

    invoke-virtual {v2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/android/keyguard/KeyguardUpdateMonitor;->getInstance(Landroid/content/Context;)Lcom/android/keyguard/KeyguardUpdateMonitor;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/keyguard/KeyguardUpdateMonitor;->getPersoLockedSubscription()I

    move-result v1

    .line 95
    .local v1, "sub":I
    iget-object v2, p0, Lcom/android/keyguard/KeyguardSimPersoLockedView$1;->this$0:Lcom/android/keyguard/KeyguardSimPersoLockedView;

    invoke-virtual {v2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/android/keyguard/KeyguardUpdateMonitor;->getInstance(Landroid/content/Context;)Lcom/android/keyguard/KeyguardUpdateMonitor;

    move-result-object v2

    invoke-virtual {v2, v1}, Lcom/android/keyguard/KeyguardUpdateMonitor;->reportSimUnlocked(I)V

    .line 96
    iget-object v2, p0, Lcom/android/keyguard/KeyguardSimPersoLockedView$1;->this$0:Lcom/android/keyguard/KeyguardSimPersoLockedView;

    invoke-static {v2}, Lcom/android/keyguard/KeyguardSimPersoLockedView;->access$000(Lcom/android/keyguard/KeyguardSimPersoLockedView;)V

    .line 97
    iget-object v2, p0, Lcom/android/keyguard/KeyguardSimPersoLockedView$1;->this$0:Lcom/android/keyguard/KeyguardSimPersoLockedView;

    invoke-static {v2}, Lcom/android/keyguard/KeyguardSimPersoLockedView;->access$100(Lcom/android/keyguard/KeyguardSimPersoLockedView;)Landroid/os/Handler;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 98
    iget-object v2, p0, Lcom/android/keyguard/KeyguardSimPersoLockedView$1;->this$0:Lcom/android/keyguard/KeyguardSimPersoLockedView;

    iget-object v2, v2, Lcom/android/keyguard/KeyguardAbsKeyInputView;->mCallback:Lcom/android/keyguard/KeyguardSecurityCallback;

    const/4 v3, 0x0

    invoke-interface {v2, v4, v3}, Lcom/android/keyguard/KeyguardSecurityCallback;->dismiss(ZZ)V

    goto :goto_0
.end method
