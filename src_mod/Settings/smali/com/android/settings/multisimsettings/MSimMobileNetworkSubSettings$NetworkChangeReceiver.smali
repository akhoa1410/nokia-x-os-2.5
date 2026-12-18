.class Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings$NetworkChangeReceiver;
.super Landroid/content/BroadcastReceiver;
.source "MSimMobileNetworkSubSettings.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "NetworkChangeReceiver"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;


# direct methods
.method private constructor <init>(Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;)V
    .locals 0

    .prologue
    .line 590
    iput-object p1, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings$NetworkChangeReceiver;->this$0:Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;
    .param p2, "x1"    # Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings$1;

    .prologue
    .line 590
    invoke-direct {p0, p1}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings$NetworkChangeReceiver;-><init>(Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;)V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .prologue
    .line 593
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    .line 594
    .local v0, "actionStr":Ljava/lang/String;
    const-string v1, "android.intent.action.AIRPLANE_MODE"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "android.intent.action.SIM_STATE_CHANGED"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 596
    :cond_0
    iget-object v1, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings$NetworkChangeReceiver;->this$0:Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;

    invoke-static {v1}, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->access$500(Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;)V

    .line 598
    :cond_1
    return-void
.end method
