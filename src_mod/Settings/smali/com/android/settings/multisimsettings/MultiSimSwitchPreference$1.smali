.class Lcom/android/settings/multisimsettings/MultiSimSwitchPreference$1;
.super Landroid/os/Handler;
.source "MultiSimSwitchPreference.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;


# direct methods
.method constructor <init>(Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;)V
    .locals 0

    .prologue
    .line 275
    iput-object p1, p0, Lcom/android/settings/multisimsettings/MultiSimSwitchPreference$1;->this$0:Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 9
    .param p1, "msg"    # Landroid/os/Message;

    .prologue
    const v8, 0x7f0b06dc

    const/4 v7, 0x1

    .line 278
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/AsyncResult;

    .line 279
    .local v0, "ar":Landroid/os/AsyncResult;
    iget v4, p1, Landroid/os/Message;->what:I

    packed-switch v4, :pswitch_data_0

    .line 311
    :goto_0
    return-void

    .line 281
    :pswitch_0
    const-string v4, "MultiSimSwitchPreference"

    const-string v5, "EVENT_SET_DATA_SUBSCRIPTION_DONE"

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 282
    iget-object v4, p0, Lcom/android/settings/multisimsettings/MultiSimSwitchPreference$1;->this$0:Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;

    invoke-static {v4}, Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;->access$000(Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;)Landroid/os/Handler;

    move-result-object v4

    const/4 v5, 0x4

    invoke-virtual {v4, v5}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    .line 284
    iget-object v4, p0, Lcom/android/settings/multisimsettings/MultiSimSwitchPreference$1;->this$0:Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;

    invoke-static {v4}, Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;->access$100(Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;)V

    .line 286
    iget-object v4, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-eqz v4, :cond_0

    .line 288
    iget-object v4, p0, Lcom/android/settings/multisimsettings/MultiSimSwitchPreference$1;->this$0:Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;

    invoke-static {v4}, Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;->access$200(Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;)Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4, v8}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 289
    .local v2, "status":Ljava/lang/String;
    iget-object v4, p0, Lcom/android/settings/multisimsettings/MultiSimSwitchPreference$1;->this$0:Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;

    invoke-static {v4}, Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;->access$200(Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;)Landroid/content/Context;

    move-result-object v4

    invoke-static {v4, v2, v7}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v3

    .line 290
    .local v3, "toast":Landroid/widget/Toast;
    invoke-virtual {v3}, Landroid/widget/Toast;->show()V

    goto :goto_0

    .line 295
    .end local v2    # "status":Ljava/lang/String;
    .end local v3    # "toast":Landroid/widget/Toast;
    :cond_0
    iget-object v4, v0, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast v4, Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    .line 297
    .local v1, "result":Z
    const-string v4, "MultiSimSwitchPreference"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "SET_DATA_SUBSCRIPTION_DONE: result = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 299
    if-ne v1, v7, :cond_1

    .line 300
    iget v4, p1, Landroid/os/Message;->arg1:I

    invoke-static {v4}, Lcom/codeaurora/telephony/msim/MSimPhoneFactory;->setDataSubscription(I)V

    .line 301
    iget-object v4, p0, Lcom/android/settings/multisimsettings/MultiSimSwitchPreference$1;->this$0:Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;

    invoke-virtual {v4, v7}, Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;->setEnabled(Z)V

    .line 302
    const-string v4, "MultiSimSwitchPreference"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "handleMessage: result "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 305
    :cond_1
    iget-object v4, p0, Lcom/android/settings/multisimsettings/MultiSimSwitchPreference$1;->this$0:Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;

    invoke-static {v4}, Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;->access$200(Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;)Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4, v8}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 306
    .restart local v2    # "status":Ljava/lang/String;
    iget-object v4, p0, Lcom/android/settings/multisimsettings/MultiSimSwitchPreference$1;->this$0:Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;

    invoke-static {v4}, Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;->access$200(Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;)Landroid/content/Context;

    move-result-object v4

    invoke-static {v4, v2, v7}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v3

    .line 307
    .restart local v3    # "toast":Landroid/widget/Toast;
    invoke-virtual {v3}, Landroid/widget/Toast;->show()V

    goto/16 :goto_0

    .line 279
    :pswitch_data_0
    .packed-switch 0x3
        :pswitch_0
    .end packed-switch
.end method
