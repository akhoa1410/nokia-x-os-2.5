.class Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler$1;
.super Ljava/lang/Object;
.source "NokiaDataRoamEnabler.java"

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;->changeRoamStatus(Landroid/content/Context;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;


# direct methods
.method constructor <init>(Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;)V
    .locals 0

    .prologue
    .line 226
    iput-object p1, p0, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler$1;->this$0:Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDismiss(Landroid/content/DialogInterface;)V
    .locals 3
    .param p1, "dialog"    # Landroid/content/DialogInterface;

    .prologue
    const/4 v2, 0x0

    .line 231
    iget-object v0, p0, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler$1;->this$0:Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;

    invoke-static {v0}, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;->access$000(Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 232
    const-string v0, "NokiaDataRoamEnabler"

    const-string v1, "OnDismissListener: Reset the toggle "

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 234
    iget-object v0, p0, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler$1;->this$0:Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;

    invoke-static {v0}, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;->access$100(Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;)Lcom/android/settings/multisimsettings/WrappingMultiSwitchPreference;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 235
    iget-object v0, p0, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler$1;->this$0:Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;

    invoke-static {v0}, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;->access$100(Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;)Lcom/android/settings/multisimsettings/WrappingMultiSwitchPreference;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/preference/TwoStatePreference;->setChecked(Z)V

    .line 237
    :cond_0
    iget-object v0, p0, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler$1;->this$0:Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;

    invoke-static {v0, v2}, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;->access$200(Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;Z)V

    .line 239
    :cond_1
    return-void
.end method
