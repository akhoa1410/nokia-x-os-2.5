.class final enum Lcom/android/keyguard/KeyguardUpdateMonitor$ServiceStateSummary;
.super Ljava/lang/Enum;
.source "KeyguardUpdateMonitor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/keyguard/KeyguardUpdateMonitor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4018
    name = "ServiceStateSummary"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum",
        "<",
        "Lcom/android/keyguard/KeyguardUpdateMonitor$ServiceStateSummary;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/android/keyguard/KeyguardUpdateMonitor$ServiceStateSummary;

.field public static final enum EMERGENCY_ONLY:Lcom/android/keyguard/KeyguardUpdateMonitor$ServiceStateSummary;

.field public static final enum IN_SERVICE:Lcom/android/keyguard/KeyguardUpdateMonitor$ServiceStateSummary;

.field public static final enum OUT_OF_SERVICE:Lcom/android/keyguard/KeyguardUpdateMonitor$ServiceStateSummary;

.field public static final enum POWER_OFF:Lcom/android/keyguard/KeyguardUpdateMonitor$ServiceStateSummary;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .prologue
    const/4 v5, 0x3

    const/4 v4, 0x2

    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 150
    new-instance v0, Lcom/android/keyguard/KeyguardUpdateMonitor$ServiceStateSummary;

    const-string v1, "IN_SERVICE"

    invoke-direct {v0, v1, v2}, Lcom/android/keyguard/KeyguardUpdateMonitor$ServiceStateSummary;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/keyguard/KeyguardUpdateMonitor$ServiceStateSummary;->IN_SERVICE:Lcom/android/keyguard/KeyguardUpdateMonitor$ServiceStateSummary;

    .line 151
    new-instance v0, Lcom/android/keyguard/KeyguardUpdateMonitor$ServiceStateSummary;

    const-string v1, "EMERGENCY_ONLY"

    invoke-direct {v0, v1, v3}, Lcom/android/keyguard/KeyguardUpdateMonitor$ServiceStateSummary;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/keyguard/KeyguardUpdateMonitor$ServiceStateSummary;->EMERGENCY_ONLY:Lcom/android/keyguard/KeyguardUpdateMonitor$ServiceStateSummary;

    .line 152
    new-instance v0, Lcom/android/keyguard/KeyguardUpdateMonitor$ServiceStateSummary;

    const-string v1, "OUT_OF_SERVICE"

    invoke-direct {v0, v1, v4}, Lcom/android/keyguard/KeyguardUpdateMonitor$ServiceStateSummary;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/keyguard/KeyguardUpdateMonitor$ServiceStateSummary;->OUT_OF_SERVICE:Lcom/android/keyguard/KeyguardUpdateMonitor$ServiceStateSummary;

    .line 153
    new-instance v0, Lcom/android/keyguard/KeyguardUpdateMonitor$ServiceStateSummary;

    const-string v1, "POWER_OFF"

    invoke-direct {v0, v1, v5}, Lcom/android/keyguard/KeyguardUpdateMonitor$ServiceStateSummary;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/keyguard/KeyguardUpdateMonitor$ServiceStateSummary;->POWER_OFF:Lcom/android/keyguard/KeyguardUpdateMonitor$ServiceStateSummary;

    .line 149
    const/4 v0, 0x4

    new-array v0, v0, [Lcom/android/keyguard/KeyguardUpdateMonitor$ServiceStateSummary;

    sget-object v1, Lcom/android/keyguard/KeyguardUpdateMonitor$ServiceStateSummary;->IN_SERVICE:Lcom/android/keyguard/KeyguardUpdateMonitor$ServiceStateSummary;

    aput-object v1, v0, v2

    sget-object v1, Lcom/android/keyguard/KeyguardUpdateMonitor$ServiceStateSummary;->EMERGENCY_ONLY:Lcom/android/keyguard/KeyguardUpdateMonitor$ServiceStateSummary;

    aput-object v1, v0, v3

    sget-object v1, Lcom/android/keyguard/KeyguardUpdateMonitor$ServiceStateSummary;->OUT_OF_SERVICE:Lcom/android/keyguard/KeyguardUpdateMonitor$ServiceStateSummary;

    aput-object v1, v0, v4

    sget-object v1, Lcom/android/keyguard/KeyguardUpdateMonitor$ServiceStateSummary;->POWER_OFF:Lcom/android/keyguard/KeyguardUpdateMonitor$ServiceStateSummary;

    aput-object v1, v0, v5

    sput-object v0, Lcom/android/keyguard/KeyguardUpdateMonitor$ServiceStateSummary;->$VALUES:[Lcom/android/keyguard/KeyguardUpdateMonitor$ServiceStateSummary;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 149
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/android/keyguard/KeyguardUpdateMonitor$ServiceStateSummary;
    .locals 1

    .prologue
    .line 149
    const-class v0, Lcom/android/keyguard/KeyguardUpdateMonitor$ServiceStateSummary;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/android/keyguard/KeyguardUpdateMonitor$ServiceStateSummary;

    return-object v0
.end method

.method public static values()[Lcom/android/keyguard/KeyguardUpdateMonitor$ServiceStateSummary;
    .locals 1

    .prologue
    .line 149
    sget-object v0, Lcom/android/keyguard/KeyguardUpdateMonitor$ServiceStateSummary;->$VALUES:[Lcom/android/keyguard/KeyguardUpdateMonitor$ServiceStateSummary;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/android/keyguard/KeyguardUpdateMonitor$ServiceStateSummary;

    return-object v0
.end method
