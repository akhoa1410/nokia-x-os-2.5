.class Lcom/android/settings/SwitchAirplaneModeEnabler$1;
.super Landroid/database/ContentObserver;
.source "SwitchAirplaneModeEnabler.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/settings/SwitchAirplaneModeEnabler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/settings/SwitchAirplaneModeEnabler;


# direct methods
.method constructor <init>(Lcom/android/settings/SwitchAirplaneModeEnabler;Landroid/os/Handler;)V
    .locals 0
    .param p2, "x0"    # Landroid/os/Handler;

    .prologue
    .line 98
    iput-object p1, p0, Lcom/android/settings/SwitchAirplaneModeEnabler$1;->this$0:Lcom/android/settings/SwitchAirplaneModeEnabler;

    invoke-direct {p0, p2}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method public onChange(Z)V
    .locals 1
    .param p1, "selfChange"    # Z

    .prologue
    .line 101
    iget-object v0, p0, Lcom/android/settings/SwitchAirplaneModeEnabler$1;->this$0:Lcom/android/settings/SwitchAirplaneModeEnabler;

    invoke-static {v0}, Lcom/android/settings/SwitchAirplaneModeEnabler;->access$600(Lcom/android/settings/SwitchAirplaneModeEnabler;)V

    .line 102
    return-void
.end method
