.class Lcom/android/settings/SwitchAirplaneModeEnabler$RadioInfoPhoneStateListener;
.super Landroid/telephony/PhoneStateListener;
.source "SwitchAirplaneModeEnabler.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/settings/SwitchAirplaneModeEnabler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "RadioInfoPhoneStateListener"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/settings/SwitchAirplaneModeEnabler;


# direct methods
.method public constructor <init>(Lcom/android/settings/SwitchAirplaneModeEnabler;I)V
    .locals 3
    .param p2, "subscription"    # I

    .prologue
    .line 63
    iput-object p1, p0, Lcom/android/settings/SwitchAirplaneModeEnabler$RadioInfoPhoneStateListener;->this$0:Lcom/android/settings/SwitchAirplaneModeEnabler;

    .line 64
    invoke-direct {p0, p2}, Landroid/telephony/PhoneStateListener;-><init>(I)V

    .line 65
    const-string v0, "SwitchAirplaneModeEnabler"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "RadioInfoPhoneStateListener - sub id: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 66
    return-void
.end method


# virtual methods
.method public onServiceStateChanged(Landroid/telephony/ServiceState;)V
    .locals 4
    .param p1, "serviceState"    # Landroid/telephony/ServiceState;

    .prologue
    const/4 v3, 0x1

    .line 70
    const-string v0, "SwitchAirplaneModeEnabler"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onServiceStateChanged() - sub id: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Landroid/telephony/PhoneStateListener;->mSubscription:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 71
    const-string v0, "SwitchAirplaneModeEnabler"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onServiceStateChanged() - service state: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Landroid/telephony/ServiceState;->getState()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 72
    iget-object v0, p0, Lcom/android/settings/SwitchAirplaneModeEnabler$RadioInfoPhoneStateListener;->this$0:Lcom/android/settings/SwitchAirplaneModeEnabler;

    invoke-static {v0}, Lcom/android/settings/SwitchAirplaneModeEnabler;->access$000(Lcom/android/settings/SwitchAirplaneModeEnabler;)[I

    move-result-object v0

    iget v1, p0, Landroid/telephony/PhoneStateListener;->mSubscription:I

    invoke-virtual {p1}, Landroid/telephony/ServiceState;->getState()I

    move-result v2

    aput v2, v0, v1

    .line 81
    invoke-virtual {p1}, Landroid/telephony/ServiceState;->getState()I

    move-result v0

    const/4 v1, 0x3

    if-ne v0, v1, :cond_0

    .line 82
    const-string v0, "SwitchAirplaneModeEnabler"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ServiceState.STATE_POWER_OFF - sub id: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Landroid/telephony/PhoneStateListener;->mSubscription:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 83
    iget-object v0, p0, Lcom/android/settings/SwitchAirplaneModeEnabler$RadioInfoPhoneStateListener;->this$0:Lcom/android/settings/SwitchAirplaneModeEnabler;

    invoke-static {v0}, Lcom/android/settings/SwitchAirplaneModeEnabler;->access$100(Lcom/android/settings/SwitchAirplaneModeEnabler;)[Z

    move-result-object v0

    iget v1, p0, Landroid/telephony/PhoneStateListener;->mSubscription:I

    aput-boolean v3, v0, v1

    .line 86
    :cond_0
    iget-object v0, p0, Lcom/android/settings/SwitchAirplaneModeEnabler$RadioInfoPhoneStateListener;->this$0:Lcom/android/settings/SwitchAirplaneModeEnabler;

    invoke-static {v0}, Lcom/android/settings/SwitchAirplaneModeEnabler;->access$200(Lcom/android/settings/SwitchAirplaneModeEnabler;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/android/settings/SwitchAirplaneModeEnabler;->isAirplaneModeOn(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 87
    iget-object v0, p0, Lcom/android/settings/SwitchAirplaneModeEnabler$RadioInfoPhoneStateListener;->this$0:Lcom/android/settings/SwitchAirplaneModeEnabler;

    invoke-static {v0}, Lcom/android/settings/SwitchAirplaneModeEnabler;->access$300(Lcom/android/settings/SwitchAirplaneModeEnabler;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 88
    iget-object v0, p0, Lcom/android/settings/SwitchAirplaneModeEnabler$RadioInfoPhoneStateListener;->this$0:Lcom/android/settings/SwitchAirplaneModeEnabler;

    invoke-static {v0}, Lcom/android/settings/SwitchAirplaneModeEnabler;->access$400(Lcom/android/settings/SwitchAirplaneModeEnabler;)Landroid/preference/SwitchPreference;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/preference/Preference;->setEnabled(Z)V

    .line 89
    iget-object v0, p0, Lcom/android/settings/SwitchAirplaneModeEnabler$RadioInfoPhoneStateListener;->this$0:Lcom/android/settings/SwitchAirplaneModeEnabler;

    invoke-static {v0}, Lcom/android/settings/SwitchAirplaneModeEnabler;->access$500(Lcom/android/settings/SwitchAirplaneModeEnabler;)V

    .line 94
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/android/settings/SwitchAirplaneModeEnabler$RadioInfoPhoneStateListener;->this$0:Lcom/android/settings/SwitchAirplaneModeEnabler;

    invoke-static {v0}, Lcom/android/settings/SwitchAirplaneModeEnabler;->access$600(Lcom/android/settings/SwitchAirplaneModeEnabler;)V

    .line 95
    return-void

    .line 92
    :cond_2
    iget-object v0, p0, Lcom/android/settings/SwitchAirplaneModeEnabler$RadioInfoPhoneStateListener;->this$0:Lcom/android/settings/SwitchAirplaneModeEnabler;

    invoke-static {v0}, Lcom/android/settings/SwitchAirplaneModeEnabler;->access$400(Lcom/android/settings/SwitchAirplaneModeEnabler;)Landroid/preference/SwitchPreference;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/preference/Preference;->setEnabled(Z)V

    goto :goto_0
.end method
