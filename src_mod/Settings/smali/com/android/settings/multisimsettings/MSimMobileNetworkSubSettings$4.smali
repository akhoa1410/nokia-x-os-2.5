.class Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings$4;
.super Landroid/telephony/PhoneStateListener;
.source "MSimMobileNetworkSubSettings.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->registerSsPhoneStateListener()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;


# direct methods
.method constructor <init>(Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;)V
    .locals 0

    .prologue
    .line 247
    iput-object p1, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings$4;->this$0:Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;

    invoke-direct {p0}, Landroid/telephony/PhoneStateListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onServiceStateChanged(Landroid/telephony/ServiceState;)V
    .locals 2
    .param p1, "state"    # Landroid/telephony/ServiceState;

    .prologue
    .line 250
    iget-object v0, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings$4;->this$0:Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;

    const/4 v1, 0x0

    invoke-static {v0, v1, p1}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->access$800(Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;ILandroid/telephony/ServiceState;)V

    .line 251
    return-void
.end method
