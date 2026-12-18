.class Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler$2;
.super Ljava/lang/Object;
.source "NokiaDataRoamEnabler.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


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
    .line 211
    iput-object p1, p0, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler$2;->this$0:Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 3
    .param p1, "dialog"    # Landroid/content/DialogInterface;
    .param p2, "which"    # I

    .prologue
    const/4 v2, 0x0

    .line 216
    const-string v0, "NokiaDataRoamEnabler"

    const-string v1, "NegativeButton: Reset the toggle "

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 218
    iget-object v0, p0, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler$2;->this$0:Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;

    invoke-static {v0}, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;->access$100(Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;)Lcom/android/settings/multisimsettings/WrappingMultiSwitchPreference;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 219
    iget-object v0, p0, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler$2;->this$0:Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;

    invoke-static {v0}, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;->access$100(Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;)Lcom/android/settings/multisimsettings/WrappingMultiSwitchPreference;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/preference/TwoStatePreference;->setChecked(Z)V

    .line 221
    :cond_0
    iget-object v0, p0, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler$2;->this$0:Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;

    invoke-static {v0, v2}, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;->access$200(Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;Z)V

    .line 222
    return-void
.end method
