.class Lcom/android/settings/multisimsettings/NokiaToggleButton$LocalBroadcastReceiver;
.super Landroid/content/BroadcastReceiver;
.source "NokiaToggleButton.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/settings/multisimsettings/NokiaToggleButton;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "LocalBroadcastReceiver"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/settings/multisimsettings/NokiaToggleButton;


# direct methods
.method private constructor <init>(Lcom/android/settings/multisimsettings/NokiaToggleButton;)V
    .locals 0

    .prologue
    .line 116
    iput-object p1, p0, Lcom/android/settings/multisimsettings/NokiaToggleButton$LocalBroadcastReceiver;->this$0:Lcom/android/settings/multisimsettings/NokiaToggleButton;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/settings/multisimsettings/NokiaToggleButton;Lcom/android/settings/multisimsettings/NokiaToggleButton$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/android/settings/multisimsettings/NokiaToggleButton;
    .param p2, "x1"    # Lcom/android/settings/multisimsettings/NokiaToggleButton$1;

    .prologue
    .line 116
    invoke-direct {p0, p1}, Lcom/android/settings/multisimsettings/NokiaToggleButton$LocalBroadcastReceiver;-><init>(Lcom/android/settings/multisimsettings/NokiaToggleButton;)V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .prologue
    .line 119
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    .line 120
    .local v0, "action":Ljava/lang/String;
    const-string v1, "android.provider.Telephony.SPN_STRINGS_UPDATED"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "android.provider.Telephony.SPN_STRINGS_UPDATED"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "android.provider.Telephony.SUB1_SPN_STRINGS_UPDATED"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 123
    :cond_0
    iget-object v1, p0, Lcom/android/settings/multisimsettings/NokiaToggleButton$LocalBroadcastReceiver;->this$0:Lcom/android/settings/multisimsettings/NokiaToggleButton;

    invoke-static {v1, p2}, Lcom/android/settings/multisimsettings/NokiaToggleButton;->access$100(Lcom/android/settings/multisimsettings/NokiaToggleButton;Landroid/content/Intent;)V

    .line 125
    :cond_1
    return-void
.end method
