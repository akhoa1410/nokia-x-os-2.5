.class Lcom/android/settings/PersoLockSettings$1;
.super Landroid/content/BroadcastReceiver;
.source "PersoLockSettings.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/settings/PersoLockSettings;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/settings/PersoLockSettings;


# direct methods
.method constructor <init>(Lcom/android/settings/PersoLockSettings;)V
    .locals 0

    .prologue
    .line 55
    iput-object p1, p0, Lcom/android/settings/PersoLockSettings$1;->this$0:Lcom/android/settings/PersoLockSettings;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .prologue
    .line 58
    invoke-virtual {p0}, Landroid/content/BroadcastReceiver;->isInitialStickyBroadcast()Z

    move-result v0

    if-nez v0, :cond_0

    .line 59
    const-string v0, "PersoLockSettings"

    const-string v1, "onReceive"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 60
    const-string v0, "LOCKED"

    const-string v1, "ss"

    invoke-virtual {p2, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 62
    const-string v0, "PERSO"

    const-string v1, "reason"

    invoke-virtual {p2, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 64
    iget-object v0, p0, Lcom/android/settings/PersoLockSettings$1;->this$0:Lcom/android/settings/PersoLockSettings;

    invoke-static {v0}, Lcom/android/settings/PersoLockSettings;->access$000(Lcom/android/settings/PersoLockSettings;)V

    .line 73
    :cond_0
    :goto_0
    return-void

    .line 66
    :cond_1
    const-string v0, "LOADED"

    const-string v1, "ss"

    invoke-virtual {p2, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 70
    iget-object v0, p0, Lcom/android/settings/PersoLockSettings$1;->this$0:Lcom/android/settings/PersoLockSettings;

    invoke-static {v0}, Lcom/android/settings/PersoLockSettings;->access$000(Lcom/android/settings/PersoLockSettings;)V

    goto :goto_0
.end method
