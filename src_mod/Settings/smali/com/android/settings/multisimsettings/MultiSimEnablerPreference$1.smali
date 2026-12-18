.class Lcom/android/settings/multisimsettings/MultiSimEnablerPreference$1;
.super Landroid/os/Handler;
.source "MultiSimEnablerPreference.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;


# direct methods
.method constructor <init>(Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;)V
    .locals 0

    .prologue
    .line 105
    iput-object p1, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference$1;->this$0:Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 5
    .param p1, "msg"    # Landroid/os/Message;

    .prologue
    const/4 v4, 0x0

    .line 108
    iget v2, p1, Landroid/os/Message;->what:I

    packed-switch v2, :pswitch_data_0

    .line 150
    :cond_0
    :goto_0
    return-void

    .line 110
    :pswitch_0
    iget-object v2, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference$1;->this$0:Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;

    const-string v3, "receive EVENT_SIM_DEACTIVATE_DONE"

    invoke-static {v2, v3}, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->access$000(Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;Ljava/lang/String;)V

    .line 111
    iget-object v2, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference$1;->this$0:Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;

    invoke-static {v2}, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->access$200(Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;)Lcom/codeaurora/telephony/msim/SubscriptionManager;

    move-result-object v2

    iget-object v3, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference$1;->this$0:Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;

    invoke-static {v3}, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->access$100(Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;)I

    move-result v3

    invoke-virtual {v2, v3, p0}, Lcom/codeaurora/telephony/msim/SubscriptionManager;->unregisterForSubscriptionDeactivated(ILandroid/os/Handler;)V

    .line 113
    iget-object v2, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference$1;->this$0:Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;

    invoke-virtual {v2}, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->resume()V

    goto :goto_0

    .line 116
    :pswitch_1
    iget-object v2, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference$1;->this$0:Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;

    const-string v3, "receive EVENT_SIM_ACTIVATE_DONE"

    invoke-static {v2, v3}, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->access$000(Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;Ljava/lang/String;)V

    .line 117
    iget-object v2, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference$1;->this$0:Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;

    invoke-static {v2}, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->access$200(Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;)Lcom/codeaurora/telephony/msim/SubscriptionManager;

    move-result-object v2

    iget-object v3, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference$1;->this$0:Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;

    invoke-static {v3}, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->access$100(Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;)I

    move-result v3

    invoke-virtual {v2, v3, p0}, Lcom/codeaurora/telephony/msim/SubscriptionManager;->unregisterForSubscriptionActivated(ILandroid/os/Handler;)V

    .line 118
    iget-object v2, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference$1;->this$0:Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;

    invoke-virtual {v2}, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->resume()V

    .line 122
    iget-object v2, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference$1;->this$0:Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;

    invoke-static {v2}, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->access$300(Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 123
    iget-object v2, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference$1;->this$0:Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;

    invoke-static {v2, v4}, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->access$402(Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;Z)Z

    .line 124
    :cond_1
    iget-object v2, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference$1;->this$0:Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;

    invoke-static {v2, v4}, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->access$502(Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;Z)Z

    goto :goto_0

    .line 127
    :pswitch_2
    iget-object v2, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference$1;->this$0:Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;

    const-string v3, "receive EVENT_SET_SUBSCRIPTION_DONE"

    invoke-static {v2, v3}, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->access$000(Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;Ljava/lang/String;)V

    .line 128
    iget-object v2, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v2, Landroid/os/AsyncResult;

    iget-object v2, v2, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast v2, [Ljava/lang/String;

    move-object v1, v2

    check-cast v1, [Ljava/lang/String;

    .line 129
    .local v1, "result":[Ljava/lang/String;
    if-eqz v1, :cond_2

    .line 130
    iget-object v2, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference$1;->this$0:Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;

    iget-object v3, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference$1;->this$0:Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;

    invoke-static {v3}, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->access$100(Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;)I

    move-result v3

    aget-object v3, v1, v3

    invoke-static {v2, v3}, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->access$602(Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;Ljava/lang/String;)Ljava/lang/String;

    .line 134
    :cond_2
    iget-object v2, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference$1;->this$0:Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;

    invoke-static {v2}, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->access$600(Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_3

    iget-object v2, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference$1;->this$0:Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;

    invoke-static {v2}, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->access$600(Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "DEACTIVATE NOT SUPPORTED"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 136
    iget-object v2, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference$1;->this$0:Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;

    invoke-static {v2, v4}, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->access$502(Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;Z)Z

    .line 138
    :cond_3
    iget-object v2, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference$1;->this$0:Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;

    invoke-static {v2}, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->access$700(Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;)V

    .line 140
    iget-object v2, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference$1;->this$0:Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;

    invoke-virtual {v2}, Landroid/preference/TwoStatePreference;->isChecked()Z

    move-result v2

    if-nez v2, :cond_0

    iget-object v2, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference$1;->this$0:Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;

    invoke-static {v2}, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->access$800(Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;)Landroid/content/Context;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 141
    iget-object v2, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference$1;->this$0:Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;

    const-string v3, "Broadcast INTENT_SIM_DISABLED"

    invoke-static {v2, v3}, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->access$000(Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;Ljava/lang/String;)V

    .line 142
    new-instance v0, Landroid/content/Intent;

    const-string v2, "com.android.sim.INTENT_SIM_DISABLED"

    invoke-direct {v0, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 143
    .local v0, "intent":Landroid/content/Intent;
    const-string v2, "Subscription"

    iget-object v3, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference$1;->this$0:Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;

    invoke-static {v3}, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->access$100(Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;)I

    move-result v3

    invoke-virtual {v0, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 144
    iget-object v2, p0, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference$1;->this$0:Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;

    invoke-static {v2}, Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;->access$800(Lcom/android/settings/multisimsettings/MultiSimEnablerPreference;)Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    goto/16 :goto_0

    .line 108
    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_2
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method
