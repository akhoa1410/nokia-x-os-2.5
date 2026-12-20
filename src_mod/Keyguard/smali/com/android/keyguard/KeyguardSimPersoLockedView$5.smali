.class Lcom/android/keyguard/KeyguardSimPersoLockedView$5;
.super Lcom/android/keyguard/KeyguardSimPersoLockedView$CheckSimPin;
.source "KeyguardSimPersoLockedView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/keyguard/KeyguardSimPersoLockedView;->verifyPasswordAndUnlock()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/keyguard/KeyguardSimPersoLockedView;


# direct methods
.method constructor <init>(Lcom/android/keyguard/KeyguardSimPersoLockedView;Ljava/lang/String;)V
    .locals 0
    .param p2, "x0"    # Ljava/lang/String;

    .prologue
    .line 266
    iput-object p1, p0, Lcom/android/keyguard/KeyguardSimPersoLockedView$5;->this$0:Lcom/android/keyguard/KeyguardSimPersoLockedView;

    invoke-direct {p0, p1, p2}, Lcom/android/keyguard/KeyguardSimPersoLockedView$CheckSimPin;-><init>(Lcom/android/keyguard/KeyguardSimPersoLockedView;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method onSimCheckResponse(Z)V
    .locals 5
    .param p1, "result"    # Z

    .prologue
    const/4 v4, 0x1

    const/4 v3, 0x0

    .line 268
    iget-object v0, p0, Lcom/android/keyguard/KeyguardSimPersoLockedView$5;->this$0:Lcom/android/keyguard/KeyguardSimPersoLockedView;

    iget-object v0, v0, Lcom/android/keyguard/KeyguardAbsKeyInputView;->mCallback:Lcom/android/keyguard/KeyguardSecurityCallback;

    const-wide/16 v1, 0x0

    invoke-interface {v0, v1, v2}, Lcom/android/keyguard/KeyguardSecurityCallback;->userActivity(J)V

    .line 269
    iget-object v0, p0, Lcom/android/keyguard/KeyguardSimPersoLockedView$5;->this$0:Lcom/android/keyguard/KeyguardSimPersoLockedView;

    iput-boolean v3, v0, Lcom/android/keyguard/KeyguardSimPersoLockedView;->mSimCheckInProgress:Z

    .line 270
    iget-object v0, p0, Lcom/android/keyguard/KeyguardSimPersoLockedView$5;->this$0:Lcom/android/keyguard/KeyguardSimPersoLockedView;

    invoke-virtual {v0}, Lcom/android/keyguard/KeyguardSimPersoLockedView;->resetState()V

    .line 271
    if-ne p1, v4, :cond_0

    .line 272
    iget-object v0, p0, Lcom/android/keyguard/KeyguardSimPersoLockedView$5;->this$0:Lcom/android/keyguard/KeyguardSimPersoLockedView;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/android/keyguard/KeyguardUpdateMonitor;->getInstance(Landroid/content/Context;)Lcom/android/keyguard/KeyguardUpdateMonitor;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/keyguard/KeyguardUpdateMonitor;->reportSimUnlocked()V

    .line 273
    iget-object v0, p0, Lcom/android/keyguard/KeyguardSimPersoLockedView$5;->this$0:Lcom/android/keyguard/KeyguardSimPersoLockedView;

    iget-object v0, v0, Lcom/android/keyguard/KeyguardAbsKeyInputView;->mCallback:Lcom/android/keyguard/KeyguardSecurityCallback;

    invoke-interface {v0, v4, v3}, Lcom/android/keyguard/KeyguardSecurityCallback;->dismiss(ZZ)V

    .line 274
    iget-object v0, p0, Lcom/android/keyguard/KeyguardSimPersoLockedView$5;->this$0:Lcom/android/keyguard/KeyguardSimPersoLockedView;

    invoke-static {v0}, Lcom/android/keyguard/KeyguardSimPersoLockedView;->access$300(Lcom/android/keyguard/KeyguardSimPersoLockedView;)V

    .line 278
    :goto_0
    return-void

    .line 276
    :cond_0
    iget-object v0, p0, Lcom/android/keyguard/KeyguardSimPersoLockedView$5;->this$0:Lcom/android/keyguard/KeyguardSimPersoLockedView;

    invoke-static {v0}, Lcom/android/keyguard/KeyguardSimPersoLockedView;->access$400(Lcom/android/keyguard/KeyguardSimPersoLockedView;)V

    goto :goto_0
.end method
