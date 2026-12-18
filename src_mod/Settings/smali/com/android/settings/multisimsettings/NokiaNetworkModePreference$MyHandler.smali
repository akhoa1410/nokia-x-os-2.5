.class Lcom/android/settings/multisimsettings/NokiaNetworkModePreference$MyHandler;
.super Landroid/os/Handler;
.source "NokiaNetworkModePreference.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "MyHandler"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;


# direct methods
.method private constructor <init>(Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;)V
    .locals 0

    .prologue
    .line 223
    iput-object p1, p0, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference$MyHandler;->this$0:Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;Lcom/android/settings/multisimsettings/NokiaNetworkModePreference$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;
    .param p2, "x1"    # Lcom/android/settings/multisimsettings/NokiaNetworkModePreference$1;

    .prologue
    .line 223
    invoke-direct {p0, p1}, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference$MyHandler;-><init>(Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;)V

    return-void
.end method

.method private handleGetPreferredNetworkModeResponse(Landroid/os/Message;I)V
    .locals 5
    .param p1, "msg"    # Landroid/os/Message;
    .param p2, "subscription"    # I

    .prologue
    .line 255
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/AsyncResult;

    .line 257
    .local v0, "ar":Landroid/os/AsyncResult;
    iget-object v2, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-nez v2, :cond_1

    .line 258
    iget-object v2, v0, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast v2, [I

    check-cast v2, [I

    const/4 v3, 0x0

    aget v1, v2, v3

    .line 259
    .local v1, "nwMode":I
    if-nez p2, :cond_0

    .line 260
    const-string v2, "NokiaNetworkModePreference"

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

    .line 261
    iget-object v2, p0, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference$MyHandler;->this$0:Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;

    invoke-static {v2, p2, v1}, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;->access$100(Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;II)V

    .line 262
    iget-object v2, p0, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference$MyHandler;->this$0:Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;

    invoke-static {v2}, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;->access$200(Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;)Landroid/preference/ListPreference;

    move-result-object v2

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/preference/ListPreference;->setValue(Ljava/lang/String;)V

    .line 263
    iget-object v2, p0, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference$MyHandler;->this$0:Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;

    invoke-static {v2}, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;->access$300(Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;)Lcom/android/internal/telephony/Phone;

    move-result-object v2

    invoke-interface {v2}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const-string v3, "preferred_network_mode"

    invoke-static {v2, v3, p2, v1}, Landroid/telephony/MSimTelephonyManager;->putIntAtIndex(Landroid/content/ContentResolver;Ljava/lang/String;II)Z

    .line 279
    .end local v1    # "nwMode":I
    :goto_0
    return-void

    .line 268
    .restart local v1    # "nwMode":I
    :cond_0
    const-string v2, "NokiaNetworkModePreference"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "get preferred network type for SIM2 = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 269
    iget-object v2, p0, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference$MyHandler;->this$0:Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;

    invoke-static {v2, p2, v1}, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;->access$100(Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;II)V

    .line 270
    iget-object v2, p0, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference$MyHandler;->this$0:Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;

    invoke-static {v2}, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;->access$400(Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;)Landroid/preference/ListPreference;

    move-result-object v2

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/preference/ListPreference;->setValue(Ljava/lang/String;)V

    .line 271
    iget-object v2, p0, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference$MyHandler;->this$0:Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;

    invoke-static {v2}, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;->access$500(Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;)Lcom/android/internal/telephony/Phone;

    move-result-object v2

    invoke-interface {v2}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const-string v3, "preferred_network_mode"

    invoke-static {v2, v3, p2, v1}, Landroid/telephony/MSimTelephonyManager;->putIntAtIndex(Landroid/content/ContentResolver;Ljava/lang/String;II)Z

    goto :goto_0

    .line 277
    .end local v1    # "nwMode":I
    :cond_1
    const-string v2, "NokiaNetworkModePreference"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "get preferred network type, exception="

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

.method private handleSetPreferredNetworkModeResponse(Landroid/os/Message;I)V
    .locals 5
    .param p1, "msg"    # Landroid/os/Message;
    .param p2, "subscription"    # I

    .prologue
    const/4 v3, 0x1

    const/4 v4, 0x0

    .line 282
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/AsyncResult;

    .line 284
    .local v0, "ar":Landroid/os/AsyncResult;
    iget-object v1, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-eqz v1, :cond_1

    .line 286
    const-string v1, "NokiaNetworkModePreference"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "set preferred network type, exception="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 287
    if-nez p2, :cond_0

    .line 288
    iget-object v1, p0, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference$MyHandler;->this$0:Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;

    invoke-static {v1}, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;->access$300(Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;)Lcom/android/internal/telephony/Phone;

    move-result-object v1

    invoke-virtual {p0, v4}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v2

    invoke-interface {v1, v2}, Lcom/android/internal/telephony/Phone;->getPreferredNetworkType(Landroid/os/Message;)V

    .line 303
    :goto_0
    return-void

    .line 290
    :cond_0
    iget-object v1, p0, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference$MyHandler;->this$0:Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;

    invoke-static {v1}, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;->access$500(Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;)Lcom/android/internal/telephony/Phone;

    move-result-object v1

    const/4 v2, 0x3

    invoke-virtual {p0, v2}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v2

    invoke-interface {v1, v2}, Lcom/android/internal/telephony/Phone;->getPreferredNetworkType(Landroid/os/Message;)V

    goto :goto_0

    .line 293
    :cond_1
    if-nez p2, :cond_2

    .line 294
    iget-object v1, p0, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference$MyHandler;->this$0:Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;

    invoke-static {v1, v4}, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;->access$600(Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;I)V

    .line 295
    iget-object v1, p0, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference$MyHandler;->this$0:Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;

    iget-object v2, p0, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference$MyHandler;->this$0:Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;

    invoke-static {v2}, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;->access$700(Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;)I

    move-result v2

    invoke-static {v1, v4, v2}, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;->access$100(Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;II)V

    .line 296
    const-string v1, "NokiaNetworkModePreference"

    const-string v2, "preferred network type set for SIM1 done"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 298
    :cond_2
    iget-object v1, p0, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference$MyHandler;->this$0:Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;

    invoke-static {v1, v3}, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;->access$600(Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;I)V

    .line 299
    iget-object v1, p0, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference$MyHandler;->this$0:Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;

    iget-object v2, p0, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference$MyHandler;->this$0:Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;

    invoke-static {v2}, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;->access$800(Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;)I

    move-result v2

    invoke-static {v1, v3, v2}, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;->access$100(Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;II)V

    .line 300
    const-string v1, "NokiaNetworkModePreference"

    const-string v2, "preferred network type set for SIM2 done"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0
.end method

.method private handleUpdatePreferredNetworkMode(Landroid/os/Message;I)V
    .locals 5
    .param p1, "msg"    # Landroid/os/Message;
    .param p2, "subscription"    # I

    .prologue
    const/4 v3, 0x1

    const/4 v4, 0x0

    .line 306
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/AsyncResult;

    .line 308
    .local v0, "ar":Landroid/os/AsyncResult;
    iget-object v1, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-eqz v1, :cond_1

    .line 310
    const-string v1, "NokiaNetworkModePreference"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "set preferred network type, exception="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 311
    if-nez p2, :cond_0

    .line 312
    iget-object v1, p0, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference$MyHandler;->this$0:Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;

    invoke-static {v1}, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;->access$300(Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;)Lcom/android/internal/telephony/Phone;

    move-result-object v1

    invoke-virtual {p0, v4}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v2

    invoke-interface {v1, v2}, Lcom/android/internal/telephony/Phone;->getPreferredNetworkType(Landroid/os/Message;)V

    .line 329
    :goto_0
    return-void

    .line 314
    :cond_0
    iget-object v1, p0, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference$MyHandler;->this$0:Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;

    invoke-static {v1}, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;->access$500(Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;)Lcom/android/internal/telephony/Phone;

    move-result-object v1

    const/4 v2, 0x3

    invoke-virtual {p0, v2}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v2

    invoke-interface {v1, v2}, Lcom/android/internal/telephony/Phone;->getPreferredNetworkType(Landroid/os/Message;)V

    goto :goto_0

    .line 317
    :cond_1
    if-nez p2, :cond_2

    .line 318
    iget-object v1, p0, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference$MyHandler;->this$0:Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;

    invoke-static {v1}, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;->access$200(Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;)Landroid/preference/ListPreference;

    move-result-object v1

    iget-object v2, p0, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference$MyHandler;->this$0:Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;

    invoke-static {v2}, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;->access$700(Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;)I

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/preference/ListPreference;->setValue(Ljava/lang/String;)V

    .line 319
    iget-object v1, p0, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference$MyHandler;->this$0:Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;

    invoke-static {v1, v4}, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;->access$600(Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;I)V

    .line 320
    const-string v1, "NokiaNetworkModePreference"

    const-string v2, "preferred network type update done for SIM1 "

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 321
    iget-object v1, p0, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference$MyHandler;->this$0:Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;

    iget-object v2, p0, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference$MyHandler;->this$0:Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;

    invoke-static {v2}, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;->access$800(Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;)I

    move-result v2

    invoke-static {v1, v3, v2}, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;->access$900(Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;II)V

    goto :goto_0

    .line 323
    :cond_2
    iget-object v1, p0, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference$MyHandler;->this$0:Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;

    invoke-static {v1}, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;->access$400(Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;)Landroid/preference/ListPreference;

    move-result-object v1

    iget-object v2, p0, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference$MyHandler;->this$0:Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;

    invoke-static {v2}, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;->access$800(Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;)I

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/preference/ListPreference;->setValue(Ljava/lang/String;)V

    .line 324
    iget-object v1, p0, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference$MyHandler;->this$0:Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;

    invoke-static {v1, v3}, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;->access$600(Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;I)V

    .line 325
    const-string v1, "NokiaNetworkModePreference"

    const-string v2, "preferred network type update done for SIM2 "

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 326
    iget-object v1, p0, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference$MyHandler;->this$0:Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;

    iget-object v2, p0, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference$MyHandler;->this$0:Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;

    invoke-static {v2}, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;->access$700(Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;)I

    move-result v2

    invoke-static {v1, v4, v2}, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;->access$900(Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;II)V

    goto :goto_0
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 3
    .param p1, "msg"    # Landroid/os/Message;

    .prologue
    const/4 v2, 0x1

    const/4 v1, 0x0

    .line 227
    iget v0, p1, Landroid/os/Message;->what:I

    packed-switch v0, :pswitch_data_0

    .line 252
    :goto_0
    return-void

    .line 229
    :pswitch_0
    invoke-direct {p0, p1, v1}, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference$MyHandler;->handleGetPreferredNetworkModeResponse(Landroid/os/Message;I)V

    goto :goto_0

    .line 233
    :pswitch_1
    invoke-direct {p0, p1, v1}, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference$MyHandler;->handleSetPreferredNetworkModeResponse(Landroid/os/Message;I)V

    goto :goto_0

    .line 237
    :pswitch_2
    invoke-direct {p0, p1, v1}, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference$MyHandler;->handleUpdatePreferredNetworkMode(Landroid/os/Message;I)V

    goto :goto_0

    .line 241
    :pswitch_3
    invoke-direct {p0, p1, v2}, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference$MyHandler;->handleGetPreferredNetworkModeResponse(Landroid/os/Message;I)V

    goto :goto_0

    .line 245
    :pswitch_4
    invoke-direct {p0, p1, v2}, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference$MyHandler;->handleSetPreferredNetworkModeResponse(Landroid/os/Message;I)V

    goto :goto_0

    .line 249
    :pswitch_5
    invoke-direct {p0, p1, v2}, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference$MyHandler;->handleUpdatePreferredNetworkMode(Landroid/os/Message;I)V

    goto :goto_0

    .line 227
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_3
        :pswitch_4
        :pswitch_5
    .end packed-switch
.end method
