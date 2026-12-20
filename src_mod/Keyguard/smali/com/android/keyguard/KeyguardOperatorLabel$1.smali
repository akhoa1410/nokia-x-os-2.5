.class Lcom/android/keyguard/KeyguardOperatorLabel$1;
.super Landroid/content/BroadcastReceiver;
.source "KeyguardOperatorLabel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/keyguard/KeyguardOperatorLabel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/keyguard/KeyguardOperatorLabel;


# direct methods
.method constructor <init>(Lcom/android/keyguard/KeyguardOperatorLabel;)V
    .locals 0

    .prologue
    .line 74
    iput-object p1, p0, Lcom/android/keyguard/KeyguardOperatorLabel$1;->this$0:Lcom/android/keyguard/KeyguardOperatorLabel;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 6
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .prologue
    .line 76
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    .line 77
    .local v0, "action":Ljava/lang/String;
    const-string v3, "android.provider.Telephony.SPN_STRINGS_UPDATED"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_0

    const-string v3, "android.provider.Telephony.SPN_STRINGS_UPDATED"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_0

    const-string v3, "android.provider.Telephony.SUB1_SPN_STRINGS_UPDATED"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 80
    :cond_0
    const-string v3, "plmn"

    invoke-virtual {p2, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 81
    .local v1, "operatorName":Ljava/lang/String;
    const-string v3, "subscription"

    const/4 v4, 0x0

    invoke-virtual {p2, v3, v4}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    .line 83
    .local v2, "subscription":I
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_3

    .line 84
    if-nez v2, :cond_2

    .line 85
    iget-object v3, p0, Lcom/android/keyguard/KeyguardOperatorLabel$1;->this$0:Lcom/android/keyguard/KeyguardOperatorLabel;

    invoke-static {v3, v1}, Lcom/android/keyguard/KeyguardOperatorLabel;->access$002(Lcom/android/keyguard/KeyguardOperatorLabel;Ljava/lang/String;)Ljava/lang/String;

    .line 97
    :goto_0
    iget-object v3, p0, Lcom/android/keyguard/KeyguardOperatorLabel$1;->this$0:Lcom/android/keyguard/KeyguardOperatorLabel;

    invoke-static {v3}, Lcom/android/keyguard/KeyguardOperatorLabel;->access$200(Lcom/android/keyguard/KeyguardOperatorLabel;)Z

    move-result v3

    if-eqz v3, :cond_5

    .line 98
    iget-object v3, p0, Lcom/android/keyguard/KeyguardOperatorLabel$1;->this$0:Lcom/android/keyguard/KeyguardOperatorLabel;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, p0, Lcom/android/keyguard/KeyguardOperatorLabel$1;->this$0:Lcom/android/keyguard/KeyguardOperatorLabel;

    invoke-static {v5}, Lcom/android/keyguard/KeyguardOperatorLabel;->access$000(Lcom/android/keyguard/KeyguardOperatorLabel;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "\n"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, p0, Lcom/android/keyguard/KeyguardOperatorLabel$1;->this$0:Lcom/android/keyguard/KeyguardOperatorLabel;

    invoke-static {v5}, Lcom/android/keyguard/KeyguardOperatorLabel;->access$100(Lcom/android/keyguard/KeyguardOperatorLabel;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 103
    .end local v1    # "operatorName":Ljava/lang/String;
    .end local v2    # "subscription":I
    :cond_1
    :goto_1
    return-void

    .line 87
    .restart local v1    # "operatorName":Ljava/lang/String;
    .restart local v2    # "subscription":I
    :cond_2
    iget-object v3, p0, Lcom/android/keyguard/KeyguardOperatorLabel$1;->this$0:Lcom/android/keyguard/KeyguardOperatorLabel;

    invoke-static {v3, v1}, Lcom/android/keyguard/KeyguardOperatorLabel;->access$102(Lcom/android/keyguard/KeyguardOperatorLabel;Ljava/lang/String;)Ljava/lang/String;

    goto :goto_0

    .line 90
    :cond_3
    if-nez v2, :cond_4

    .line 91
    iget-object v3, p0, Lcom/android/keyguard/KeyguardOperatorLabel$1;->this$0:Lcom/android/keyguard/KeyguardOperatorLabel;

    const-string v4, ""

    invoke-static {v3, v4}, Lcom/android/keyguard/KeyguardOperatorLabel;->access$002(Lcom/android/keyguard/KeyguardOperatorLabel;Ljava/lang/String;)Ljava/lang/String;

    goto :goto_0

    .line 93
    :cond_4
    iget-object v3, p0, Lcom/android/keyguard/KeyguardOperatorLabel$1;->this$0:Lcom/android/keyguard/KeyguardOperatorLabel;

    const-string v4, ""

    invoke-static {v3, v4}, Lcom/android/keyguard/KeyguardOperatorLabel;->access$102(Lcom/android/keyguard/KeyguardOperatorLabel;Ljava/lang/String;)Ljava/lang/String;

    goto :goto_0

    .line 100
    :cond_5
    iget-object v3, p0, Lcom/android/keyguard/KeyguardOperatorLabel$1;->this$0:Lcom/android/keyguard/KeyguardOperatorLabel;

    iget-object v4, p0, Lcom/android/keyguard/KeyguardOperatorLabel$1;->this$0:Lcom/android/keyguard/KeyguardOperatorLabel;

    invoke-static {v4}, Lcom/android/keyguard/KeyguardOperatorLabel;->access$000(Lcom/android/keyguard/KeyguardOperatorLabel;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1
.end method
