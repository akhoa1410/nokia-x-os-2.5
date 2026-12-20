.class Lcom/android/keyguard/EmergencyText$1;
.super Lcom/android/keyguard/KeyguardUpdateMonitorCallback;
.source "EmergencyText.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/keyguard/EmergencyText;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/keyguard/EmergencyText;


# direct methods
.method constructor <init>(Lcom/android/keyguard/EmergencyText;)V
    .locals 0

    .prologue
    .line 40
    iput-object p1, p0, Lcom/android/keyguard/EmergencyText$1;->this$0:Lcom/android/keyguard/EmergencyText;

    invoke-direct {p0}, Lcom/android/keyguard/KeyguardUpdateMonitorCallback;-><init>()V

    return-void
.end method


# virtual methods
.method onServiceStateChanged(Landroid/telephony/ServiceState;)V
    .locals 1
    .param p1, "serviceState"    # Landroid/telephony/ServiceState;

    .prologue
    .line 45
    iget-object v0, p0, Lcom/android/keyguard/EmergencyText$1;->this$0:Lcom/android/keyguard/EmergencyText;

    invoke-static {v0}, Lcom/android/keyguard/EmergencyText;->access$000(Lcom/android/keyguard/EmergencyText;)V

    .line 46
    return-void
.end method

.method onServiceStateChanged(Landroid/telephony/ServiceState;I)V
    .locals 1
    .param p1, "serviceState"    # Landroid/telephony/ServiceState;
    .param p2, "subscription"    # I

    .prologue
    .line 52
    iget-object v0, p0, Lcom/android/keyguard/EmergencyText$1;->this$0:Lcom/android/keyguard/EmergencyText;

    invoke-static {v0}, Lcom/android/keyguard/EmergencyText;->access$000(Lcom/android/keyguard/EmergencyText;)V

    .line 53
    return-void
.end method
