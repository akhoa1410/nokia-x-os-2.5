.class Lcom/android/settings/multisimsettings/NokiaNetworkModePreference$1;
.super Ljava/lang/Object;
.source "NokiaNetworkModePreference.java"

# interfaces
.implements Landroid/preference/Preference$OnPreferenceChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;


# direct methods
.method constructor <init>(Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;)V
    .locals 0

    .prologue
    .line 332
    iput-object p1, p0, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference$1;->this$0:Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPreferenceChange(Landroid/preference/Preference;Ljava/lang/Object;)Z
    .locals 3
    .param p1, "preference"    # Landroid/preference/Preference;
    .param p2, "objValue"    # Ljava/lang/Object;

    .prologue
    .line 335
    const-string v1, "NokiaNetworkModePreference"

    const-string v2, "mSim1NetworkModeListener: enter "

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 336
    check-cast p2, Ljava/lang/String;

    .end local p2    # "objValue":Ljava/lang/Object;
    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    .line 337
    .local v0, "mode":I
    iget-object v1, p0, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference$1;->this$0:Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;

    invoke-static {v1, v0}, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;->access$702(Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;I)I

    .line 338
    iget-object v1, p0, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference$1;->this$0:Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;

    const/4 v2, 0x0

    invoke-static {v1, v2, v0}, Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;->access$900(Lcom/android/settings/multisimsettings/NokiaNetworkModePreference;II)V

    .line 340
    const/4 v1, 0x1

    return v1
.end method
