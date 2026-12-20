.class Lcom/android/keyguard/KeyguardSimPersoLockedView$3;
.super Ljava/lang/Object;
.source "KeyguardSimPersoLockedView.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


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
    .line 119
    iput-object p1, p0, Lcom/android/keyguard/KeyguardSimPersoLockedView$3;->this$0:Lcom/android/keyguard/KeyguardSimPersoLockedView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLongClick(Landroid/view/View;)Z
    .locals 2
    .param p1, "v"    # Landroid/view/View;

    .prologue
    .line 122
    iget-object v0, p0, Lcom/android/keyguard/KeyguardSimPersoLockedView$3;->this$0:Lcom/android/keyguard/KeyguardSimPersoLockedView;

    iget-object v0, v0, Lcom/android/keyguard/KeyguardAbsKeyInputView;->mPasswordEntry:Lcom/android/keyguard/KeyguardTextView;

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 123
    iget-object v0, p0, Lcom/android/keyguard/KeyguardSimPersoLockedView$3;->this$0:Lcom/android/keyguard/KeyguardSimPersoLockedView;

    invoke-virtual {v0}, Lcom/android/keyguard/KeyguardAbsKeyInputView;->doHapticKeyClick()V

    .line 124
    const/4 v0, 0x1

    return v0
.end method
