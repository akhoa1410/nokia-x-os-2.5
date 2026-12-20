.class public Lcom/android/keyguard/KeyguardTextView;
.super Landroid/widget/TextView;
.source "KeyguardTextView.java"


# instance fields
.field private mBuffer:Ljava/lang/String;

.field private mDisabled:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    .line 25
    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-direct {p0, p1, v0, v1}, Lcom/android/keyguard/KeyguardTextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 26
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;

    .prologue
    .line 28
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Lcom/android/keyguard/KeyguardTextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 29
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;
    .param p3, "defStyle"    # I

    .prologue
    .line 31
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 21
    const-string v0, ""

    iput-object v0, p0, Lcom/android/keyguard/KeyguardTextView;->mBuffer:Ljava/lang/String;

    .line 22
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/keyguard/KeyguardTextView;->mDisabled:Z

    .line 32
    return-void
.end method


# virtual methods
.method public appendSpecial(Ljava/lang/String;)V
    .locals 2
    .param p1, "text"    # Ljava/lang/String;

    .prologue
    .line 35
    invoke-virtual {p0}, Landroid/view/View;->isEnabled()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 36
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->append(Ljava/lang/CharSequence;)V

    .line 41
    :cond_0
    :goto_0
    return-void

    .line 38
    :cond_1
    iget-boolean v0, p0, Lcom/android/keyguard/KeyguardTextView;->mDisabled:Z

    if-nez v0, :cond_0

    .line 39
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/android/keyguard/KeyguardTextView;->mBuffer:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/keyguard/KeyguardTextView;->mBuffer:Ljava/lang/String;

    goto :goto_0
.end method

.method public dumpBuffer()V
    .locals 2

    .prologue
    .line 52
    iget-object v0, p0, Lcom/android/keyguard/KeyguardTextView;->mBuffer:Ljava/lang/String;

    const-string v1, ""

    if-eq v0, v1, :cond_0

    .line 53
    iget-object v0, p0, Lcom/android/keyguard/KeyguardTextView;->mBuffer:Ljava/lang/String;

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->append(Ljava/lang/CharSequence;)V

    .line 54
    const-string v0, ""

    iput-object v0, p0, Lcom/android/keyguard/KeyguardTextView;->mBuffer:Ljava/lang/String;

    .line 56
    :cond_0
    return-void
.end method

.method public isSpecialDisable()Z
    .locals 1

    .prologue
    .line 48
    iget-boolean v0, p0, Lcom/android/keyguard/KeyguardTextView;->mDisabled:Z

    return v0
.end method

.method public setSpecialDisable(Z)V
    .locals 0
    .param p1, "disable"    # Z

    .prologue
    .line 44
    iput-boolean p1, p0, Lcom/android/keyguard/KeyguardTextView;->mDisabled:Z

    .line 45
    return-void
.end method
