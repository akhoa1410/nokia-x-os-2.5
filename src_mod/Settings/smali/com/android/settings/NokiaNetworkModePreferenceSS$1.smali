.class Lcom/android/settings/NokiaNetworkModePreferenceSS$1;
.super Ljava/lang/Object;
.source "NokiaNetworkModePreferenceSS.java"

# interfaces
.implements Landroid/preference/Preference$OnPreferenceChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/settings/NokiaNetworkModePreferenceSS;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/settings/NokiaNetworkModePreferenceSS;


# direct methods
.method constructor <init>(Lcom/android/settings/NokiaNetworkModePreferenceSS;)V
    .locals 0

    .prologue
    .line 179
    iput-object p1, p0, Lcom/android/settings/NokiaNetworkModePreferenceSS$1;->this$0:Lcom/android/settings/NokiaNetworkModePreferenceSS;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPreferenceChange(Landroid/preference/Preference;Ljava/lang/Object;)Z
    .locals 3
    .param p1, "preference"    # Landroid/preference/Preference;
    .param p2, "objValue"    # Ljava/lang/Object;

    .prologue
    .line 182
    const-string v1, "NokiaNetworkModePreferenceSS"

    const-string v2, "mSim1NetworkModeListener: enter "

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 183
    check-cast p2, Ljava/lang/String;

    .end local p2    # "objValue":Ljava/lang/Object;
    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    .line 184
    .local v0, "mode":I
    iget-object v1, p0, Lcom/android/settings/NokiaNetworkModePreferenceSS$1;->this$0:Lcom/android/settings/NokiaNetworkModePreferenceSS;

    invoke-static {v1, v0}, Lcom/android/settings/NokiaNetworkModePreferenceSS;->access$402(Lcom/android/settings/NokiaNetworkModePreferenceSS;I)I

    .line 185
    iget-object v1, p0, Lcom/android/settings/NokiaNetworkModePreferenceSS$1;->this$0:Lcom/android/settings/NokiaNetworkModePreferenceSS;

    invoke-static {v1, v0}, Lcom/android/settings/NokiaNetworkModePreferenceSS;->access$600(Lcom/android/settings/NokiaNetworkModePreferenceSS;I)V

    .line 187
    const/4 v1, 0x1

    return v1
.end method
