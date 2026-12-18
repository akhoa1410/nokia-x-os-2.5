.class Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings$2;
.super Landroid/database/ContentObserver;
.source "MSimMobileNetworkSubSettings.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->registerDataSimListener()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;


# direct methods
.method constructor <init>(Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;Landroid/os/Handler;)V
    .locals 0
    .param p2, "x0"    # Landroid/os/Handler;

    .prologue
    .line 150
    iput-object p1, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings$2;->this$0:Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;

    invoke-direct {p0, p2}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method public onChange(Z)V
    .locals 1
    .param p1, "selfChange"    # Z

    .prologue
    .line 154
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings$2;->onChange(ZLandroid/net/Uri;)V

    .line 155
    return-void
.end method

.method public onChange(ZLandroid/net/Uri;)V
    .locals 3
    .param p1, "selfChange"    # Z
    .param p2, "uri"    # Landroid/net/Uri;

    .prologue
    .line 159
    if-nez p1, :cond_0

    .line 160
    const-string v0, "MSimMobileNetworkSubSettings"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "registerDataSimListener, data sim changed, uri="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " - update views"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 161
    iget-object v0, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings$2;->this$0:Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;

    iget-object v1, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings$2;->this$0:Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;

    invoke-static {v1}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->access$300(Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;)Landroid/net/ConnectivityManager;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/ConnectivityManager;->getMobileDataEnabled()Z

    move-result v1

    invoke-static {v0, v1}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->access$202(Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;Z)Z

    .line 162
    iget-object v0, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings$2;->this$0:Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;

    invoke-static {v0}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->access$400(Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;)Lcom/android/settings/multisimsettings/WrappingMultiSwitchPreference;

    move-result-object v0

    iget-object v1, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings$2;->this$0:Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;

    invoke-static {v1}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->access$200(Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;)Z

    move-result v1

    invoke-virtual {v0, v1}, Landroid/preference/TwoStatePreference;->setChecked(Z)V

    .line 163
    iget-object v0, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings$2;->this$0:Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;

    invoke-static {v0}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->access$500(Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;)V

    .line 165
    :cond_0
    return-void
.end method
