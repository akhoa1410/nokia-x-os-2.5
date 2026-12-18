.class Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings$3;
.super Landroid/telephony/PhoneStateListener;
.source "MSimMobileNetworkSubSettings.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->registerDsPhoneStateListener()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;


# direct methods
.method constructor <init>(Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;I)V
    .locals 0
    .param p2, "x0"    # I

    .prologue
    .line 229
    iput-object p1, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings$3;->this$0:Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;

    invoke-direct {p0, p2}, Landroid/telephony/PhoneStateListener;-><init>(I)V

    return-void
.end method


# virtual methods
.method public onServiceStateChanged(Landroid/telephony/ServiceState;)V
    .locals 3
    .param p1, "state"    # Landroid/telephony/ServiceState;

    .prologue
    .line 232
    const-string v0, "MSimMobileNetworkSubSettings"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onServiceStateChanged received on subscription :"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Landroid/telephony/PhoneStateListener;->mSubscription:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "state="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Landroid/telephony/ServiceState;->getState()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 234
    iget-object v0, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings$3;->this$0:Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;

    invoke-static {v0}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->access$700(Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;)Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;->updatePreferenceState()V

    .line 235
    iget-object v0, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings$3;->this$0:Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;

    iget v1, p0, Landroid/telephony/PhoneStateListener;->mSubscription:I

    invoke-static {v0, v1, p1}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->access$800(Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;ILandroid/telephony/ServiceState;)V

    .line 236
    iget-object v0, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings$3;->this$0:Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;

    invoke-static {v0}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->access$900(Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings$3;->this$0:Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;

    invoke-static {v0}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->access$900(Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "0"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 237
    iget-object v0, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings$3;->this$0:Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;

    invoke-static {v0}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->access$1000(Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;)V

    .line 239
    :cond_0
    return-void
.end method
