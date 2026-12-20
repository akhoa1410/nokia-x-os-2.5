.class Lcom/android/keyguard/KeyguardUpdateMonitorCallback;
.super Ljava/lang/Object;
.source "KeyguardUpdateMonitorCallback.java"


# direct methods
.method constructor <init>()V
    .locals 0

    .prologue
    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method onBootCompleted()V
    .locals 0

    .prologue
    .line 131
    return-void
.end method

.method onClockVisibilityChanged()V
    .locals 0

    .prologue
    .line 80
    return-void
.end method

.method onDevicePolicyManagerStateChanged()V
    .locals 0

    .prologue
    .line 91
    return-void
.end method

.method onDeviceProvisioned()V
    .locals 0

    .prologue
    .line 85
    return-void
.end method

.method onEmergencyCallAction()V
    .locals 0

    .prologue
    .line 148
    return-void
.end method

.method onKeyguardVisibilityChanged(Z)V
    .locals 0
    .param p1, "showing"    # Z

    .prologue
    .line 74
    return-void
.end method

.method onMusicClientIdChanged(IZLandroid/app/PendingIntent;)V
    .locals 0
    .param p1, "clientGeneration"    # I
    .param p2, "clearing"    # Z
    .param p3, "intent"    # Landroid/app/PendingIntent;

    .prologue
    .line 136
    return-void
.end method

.method public onMusicPlaybackStateChanged(IJ)V
    .locals 0
    .param p1, "playbackState"    # I
    .param p2, "eventTime"    # J

    .prologue
    .line 143
    return-void
.end method

.method onPhoneStateChanged(I)V
    .locals 0
    .param p1, "phoneState"    # I

    .prologue
    .line 68
    return-void
.end method

.method onRefreshBatteryInfo(Lcom/android/keyguard/KeyguardUpdateMonitor$BatteryStatus;)V
    .locals 0
    .param p1, "status"    # Lcom/android/keyguard/KeyguardUpdateMonitor$BatteryStatus;

    .prologue
    .line 39
    return-void
.end method

.method onRefreshCarrierInfo(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)V
    .locals 0
    .param p1, "plmn"    # Ljava/lang/CharSequence;
    .param p2, "spn"    # Ljava/lang/CharSequence;

    .prologue
    .line 53
    return-void
.end method

.method onRefreshCarrierInfo(Ljava/lang/CharSequence;Ljava/lang/CharSequence;I)V
    .locals 0
    .param p1, "plmn"    # Ljava/lang/CharSequence;
    .param p2, "spn"    # Ljava/lang/CharSequence;
    .param p3, "subscription"    # I

    .prologue
    .line 191
    return-void
.end method

.method onRingerModeChanged(I)V
    .locals 0
    .param p1, "state"    # I

    .prologue
    .line 60
    return-void
.end method

.method public onScreenTurnedOff(I)V
    .locals 0
    .param p1, "why"    # I

    .prologue
    .line 168
    return-void
.end method

.method public onScreenTurnedOn()V
    .locals 0

    .prologue
    .line 160
    return-void
.end method

.method onServiceStateChanged(Landroid/telephony/ServiceState;)V
    .locals 0
    .param p1, "serviceState"    # Landroid/telephony/ServiceState;

    .prologue
    .line 113
    return-void
.end method

.method onServiceStateChanged(Landroid/telephony/ServiceState;I)V
    .locals 0
    .param p1, "serviceState"    # Landroid/telephony/ServiceState;
    .param p2, "subscription"    # I

    .prologue
    .line 181
    return-void
.end method

.method public onSetBackground(Landroid/graphics/Bitmap;)V
    .locals 0
    .param p1, "bitmap"    # Landroid/graphics/Bitmap;

    .prologue
    .line 155
    return-void
.end method

.method onSimStateChanged(Lcom/android/internal/telephony/IccCardConstants$State;)V
    .locals 0
    .param p1, "simState"    # Lcom/android/internal/telephony/IccCardConstants$State;

    .prologue
    .line 107
    return-void
.end method

.method onSimStateChanged(Lcom/android/internal/telephony/IccCardConstants$State;I)V
    .locals 0
    .param p1, "simState"    # Lcom/android/internal/telephony/IccCardConstants$State;
    .param p2, "subscription"    # I

    .prologue
    .line 174
    return-void
.end method

.method onTimeChanged()V
    .locals 0

    .prologue
    .line 44
    return-void
.end method

.method onUserInfoChanged(I)V
    .locals 0
    .param p1, "userId"    # I

    .prologue
    .line 123
    return-void
.end method

.method onUserRemoved(I)V
    .locals 0
    .param p1, "userId"    # I

    .prologue
    .line 118
    return-void
.end method

.method onUserSwitchComplete(I)V
    .locals 0
    .param p1, "userId"    # I

    .prologue
    .line 101
    return-void
.end method

.method onUserSwitching(I)V
    .locals 0
    .param p1, "userId"    # I

    .prologue
    .line 96
    return-void
.end method
