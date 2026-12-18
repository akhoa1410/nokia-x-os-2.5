.class Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings$7;
.super Ljava/lang/Object;
.source "MSimMobileNetworkSubSettings.java"

# interfaces
.implements Landroid/preference/Preference$OnPreferenceChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;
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
    .line 572
    iput-object p1, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings$7;->this$0:Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPreferenceChange(Landroid/preference/Preference;Ljava/lang/Object;)Z
    .locals 3
    .param p1, "preference"    # Landroid/preference/Preference;
    .param p2, "isChecked"    # Ljava/lang/Object;

    .prologue
    .line 575
    const-string v1, "MSimMobileNetworkSubSettings"

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "mDataEnabledListener: Object isChecked = "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    move-object v0, p2

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 576
    const-string v0, "MSimMobileNetworkSubSettings"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "mDataEnabledListener: MobileData = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings$7;->this$0:Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;

    invoke-static {v2}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->access$200(Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;)Z

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 577
    iget-object v0, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings$7;->this$0:Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;

    invoke-static {v0}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->access$200(Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;)Z

    move-result v1

    move-object v0, p2

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eq v1, v0, :cond_0

    .line 578
    iget-object v1, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings$7;->this$0:Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;

    move-object v0, p2

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    invoke-static {v1, v0}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->access$1200(Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;Z)V

    .line 579
    iget-object v0, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings$7;->this$0:Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;

    invoke-static {v0}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->access$700(Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;)Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;

    move-result-object v0

    check-cast p2, Ljava/lang/Boolean;

    .end local p2    # "isChecked":Ljava/lang/Object;
    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;->setMobileDataMode(Z)V

    .line 581
    :cond_0
    const/4 v0, 0x1

    return v0
.end method
