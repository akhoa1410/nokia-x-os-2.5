.class Lcom/android/settings/multisimsettings/MultiSimSettings$1;
.super Landroid/os/Handler;
.source "MultiSimSettings.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/settings/multisimsettings/MultiSimSettings;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/settings/multisimsettings/MultiSimSettings;


# direct methods
.method constructor <init>(Lcom/android/settings/multisimsettings/MultiSimSettings;)V
    .locals 0

    .prologue
    .line 109
    iput-object p1, p0, Lcom/android/settings/multisimsettings/MultiSimSettings$1;->this$0:Lcom/android/settings/multisimsettings/MultiSimSettings;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 9
    .param p1, "msg"    # Landroid/os/Message;

    .prologue
    const-wide/16 v7, 0x3e8

    const/4 v6, 0x3

    const/4 v5, 0x2

    .line 112
    const-string v2, "MultiSimSettings"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "msg.what = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v4, p1, Landroid/os/Message;->what:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 113
    iget v2, p1, Landroid/os/Message;->what:I

    packed-switch v2, :pswitch_data_0

    .line 137
    :cond_0
    :goto_0
    return-void

    .line 115
    :pswitch_0
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v0

    .line 116
    .local v0, "bundle":Landroid/os/Bundle;
    const-string v2, "needDismiss"

    invoke-virtual {v0, v2}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v2

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    .line 117
    .local v1, "needDismiss":Ljava/lang/Boolean;
    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 118
    iget-object v2, p0, Lcom/android/settings/multisimsettings/MultiSimSettings$1;->this$0:Lcom/android/settings/multisimsettings/MultiSimSettings;

    invoke-static {v2}, Lcom/android/settings/multisimsettings/MultiSimSettings;->access$200(Lcom/android/settings/multisimsettings/MultiSimSettings;)Landroid/os/Handler;

    move-result-object v2

    invoke-virtual {v2, v5}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 119
    iget-object v2, p0, Lcom/android/settings/multisimsettings/MultiSimSettings$1;->this$0:Lcom/android/settings/multisimsettings/MultiSimSettings;

    invoke-static {v2}, Lcom/android/settings/multisimsettings/MultiSimSettings;->access$200(Lcom/android/settings/multisimsettings/MultiSimSettings;)Landroid/os/Handler;

    move-result-object v2

    invoke-virtual {v2, v5}, Landroid/os/Handler;->removeMessages(I)V

    .line 120
    :cond_1
    iget-object v2, p0, Lcom/android/settings/multisimsettings/MultiSimSettings$1;->this$0:Lcom/android/settings/multisimsettings/MultiSimSettings;

    invoke-static {v2}, Lcom/android/settings/multisimsettings/MultiSimSettings;->access$200(Lcom/android/settings/multisimsettings/MultiSimSettings;)Landroid/os/Handler;

    move-result-object v2

    invoke-virtual {v2, v6, v7, v8}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    goto :goto_0

    .line 125
    .end local v0    # "bundle":Landroid/os/Bundle;
    .end local v1    # "needDismiss":Ljava/lang/Boolean;
    :pswitch_1
    iget-object v2, p0, Lcom/android/settings/multisimsettings/MultiSimSettings$1;->this$0:Lcom/android/settings/multisimsettings/MultiSimSettings;

    invoke-static {v2, p1}, Lcom/android/settings/multisimsettings/MultiSimSettings;->access$300(Lcom/android/settings/multisimsettings/MultiSimSettings;Landroid/os/Message;)V

    goto :goto_0

    .line 128
    :pswitch_2
    iget-object v2, p0, Lcom/android/settings/multisimsettings/MultiSimSettings$1;->this$0:Lcom/android/settings/multisimsettings/MultiSimSettings;

    invoke-static {v2}, Lcom/android/settings/multisimsettings/MultiSimSettings;->access$200(Lcom/android/settings/multisimsettings/MultiSimSettings;)Landroid/os/Handler;

    move-result-object v2

    invoke-virtual {v2, v6, v7, v8}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    goto :goto_0

    .line 132
    :pswitch_3
    iget-object v2, p0, Lcom/android/settings/multisimsettings/MultiSimSettings$1;->this$0:Lcom/android/settings/multisimsettings/MultiSimSettings;

    invoke-static {v2}, Lcom/android/settings/multisimsettings/MultiSimSettings;->access$400(Lcom/android/settings/multisimsettings/MultiSimSettings;)V

    goto :goto_0

    .line 113
    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_3
    .end packed-switch
.end method
