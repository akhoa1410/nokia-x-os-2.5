.class public Lcom/android/settings/SubSettings;
.super Lcom/android/settings/Settings;
.source "SubSettings.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 23
    invoke-direct {p0}, Lcom/android/settings/Settings;-><init>()V

    return-void
.end method


# virtual methods
.method public getScreenOFFDialgDismiss()Z
    .locals 1

    .prologue
    .line 40
    invoke-super {p0}, Lcom/android/settings/Settings;->getScreenOFFDialgDismiss()Z

    move-result v0

    return v0
.end method

.method public onNavigateUp()Z
    .locals 1

    .prologue
    .line 27
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    .line 28
    const/4 v0, 0x1

    return v0
.end method

.method public resetScreenOFFDialgDismiss()V
    .locals 0

    .prologue
    .line 36
    invoke-super {p0}, Lcom/android/settings/Settings;->resetScreenOFFDialgDismiss()V

    .line 37
    return-void
.end method

.method public setScreenExitDialogStateON(Z)V
    .locals 0
    .param p1, "state"    # Z

    .prologue
    .line 32
    invoke-super {p0, p1}, Lcom/android/settings/Settings;->setScreenExitDialogStateON(Z)V

    .line 33
    return-void
.end method
