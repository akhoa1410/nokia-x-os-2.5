.class Lcom/android/settings/NokiaNetworkModePreferenceSS$MyHandler;
.super Landroid/os/Handler;
.source "NokiaNetworkModePreferenceSS.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/settings/NokiaNetworkModePreferenceSS;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "MyHandler"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/settings/NokiaNetworkModePreferenceSS;


# direct methods
.method private constructor <init>(Lcom/android/settings/NokiaNetworkModePreferenceSS;)V
    .locals 0

    .prologue
    .line 133
    iput-object p1, p0, Lcom/android/settings/NokiaNetworkModePreferenceSS$MyHandler;->this$0:Lcom/android/settings/NokiaNetworkModePreferenceSS;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/settings/NokiaNetworkModePreferenceSS;Lcom/android/settings/NokiaNetworkModePreferenceSS$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/android/settings/NokiaNetworkModePreferenceSS;
    .param p2, "x1"    # Lcom/android/settings/NokiaNetworkModePreferenceSS$1;

    .prologue
    .line 133
    invoke-direct {p0, p1}, Lcom/android/settings/NokiaNetworkModePreferenceSS$MyHandler;-><init>(Lcom/android/settings/NokiaNetworkModePreferenceSS;)V

    return-void
.end method

.method private handleGetPreferredNetworkModeResponse(Landroid/os/Message;)V
    .locals 5
    .param p1, "msg"    # Landroid/os/Message;

    .prologue
    .line 149
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/AsyncResult;

    .line 151
    .local v0, "ar":Landroid/os/AsyncResult;
    iget-object v2, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-nez v2, :cond_0

    .line 152
    iget-object v2, v0, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast v2, [I

    check-cast v2, [I

    const/4 v3, 0x0

    aget v1, v2, v3

    .line 153
    .local v1, "nwMode":I
    const-string v2, "NokiaNetworkModePreferenceSS"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "get preferred network type for SIM1 = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 154
    iget-object v2, p0, Lcom/android/settings/NokiaNetworkModePreferenceSS$MyHandler;->this$0:Lcom/android/settings/NokiaNetworkModePreferenceSS;

    invoke-static {v2}, Lcom/android/settings/NokiaNetworkModePreferenceSS;->access$100(Lcom/android/settings/NokiaNetworkModePreferenceSS;)Landroid/preference/ListPreference;

    move-result-object v2

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/preference/ListPreference;->setValue(Ljava/lang/String;)V

    .line 156
    iget-object v2, p0, Lcom/android/settings/NokiaNetworkModePreferenceSS$MyHandler;->this$0:Lcom/android/settings/NokiaNetworkModePreferenceSS;

    invoke-static {v2}, Lcom/android/settings/NokiaNetworkModePreferenceSS;->access$200(Lcom/android/settings/NokiaNetworkModePreferenceSS;)Lcom/android/internal/telephony/Phone;

    move-result-object v2

    invoke-interface {v2}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const-string v3, "preferred_network_mode"

    invoke-static {v2, v3, v1}, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 162
    .end local v1    # "nwMode":I
    :goto_0
    return-void

    .line 160
    :cond_0
    const-string v2, "NokiaNetworkModePreferenceSS"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "get preferred network mode, exception="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0
.end method

.method private handleSetPreferredNetworkModeResponse(Landroid/os/Message;)V
    .locals 4
    .param p1, "msg"    # Landroid/os/Message;

    .prologue
    .line 165
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/AsyncResult;

    .line 167
    .local v0, "ar":Landroid/os/AsyncResult;
    iget-object v1, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-eqz v1, :cond_0

    .line 169
    const-string v1, "NokiaNetworkModePreferenceSS"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "set preferred network mode, exception="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 170
    iget-object v1, p0, Lcom/android/settings/NokiaNetworkModePreferenceSS$MyHandler;->this$0:Lcom/android/settings/NokiaNetworkModePreferenceSS;

    invoke-static {v1}, Lcom/android/settings/NokiaNetworkModePreferenceSS;->access$200(Lcom/android/settings/NokiaNetworkModePreferenceSS;)Lcom/android/internal/telephony/Phone;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {p0, v2}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v2

    invoke-interface {v1, v2}, Lcom/android/internal/telephony/Phone;->getPreferredNetworkType(Landroid/os/Message;)V

    .line 176
    :goto_0
    return-void

    .line 172
    :cond_0
    iget-object v1, p0, Lcom/android/settings/NokiaNetworkModePreferenceSS$MyHandler;->this$0:Lcom/android/settings/NokiaNetworkModePreferenceSS;

    invoke-static {v1}, Lcom/android/settings/NokiaNetworkModePreferenceSS;->access$300(Lcom/android/settings/NokiaNetworkModePreferenceSS;)V

    .line 173
    iget-object v1, p0, Lcom/android/settings/NokiaNetworkModePreferenceSS$MyHandler;->this$0:Lcom/android/settings/NokiaNetworkModePreferenceSS;

    iget-object v2, p0, Lcom/android/settings/NokiaNetworkModePreferenceSS$MyHandler;->this$0:Lcom/android/settings/NokiaNetworkModePreferenceSS;

    invoke-static {v2}, Lcom/android/settings/NokiaNetworkModePreferenceSS;->access$400(Lcom/android/settings/NokiaNetworkModePreferenceSS;)I

    move-result v2

    invoke-static {v1, v2}, Lcom/android/settings/NokiaNetworkModePreferenceSS;->access$500(Lcom/android/settings/NokiaNetworkModePreferenceSS;I)V

    .line 174
    const-string v1, "NokiaNetworkModePreferenceSS"

    const-string v2, "preferred network mode set for SIM1 done"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 1
    .param p1, "msg"    # Landroid/os/Message;

    .prologue
    .line 137
    iget v0, p1, Landroid/os/Message;->what:I

    packed-switch v0, :pswitch_data_0

    .line 146
    :goto_0
    return-void

    .line 139
    :pswitch_0
    invoke-direct {p0, p1}, Lcom/android/settings/NokiaNetworkModePreferenceSS$MyHandler;->handleGetPreferredNetworkModeResponse(Landroid/os/Message;)V

    goto :goto_0

    .line 143
    :pswitch_1
    invoke-direct {p0, p1}, Lcom/android/settings/NokiaNetworkModePreferenceSS$MyHandler;->handleSetPreferredNetworkModeResponse(Landroid/os/Message;)V

    goto :goto_0

    .line 137
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method
