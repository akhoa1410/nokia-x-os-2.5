.class Lcom/android/systemui/statusbar/phone/SettingsControlPanel$1;
.super Ljava/lang/Object;
.source "SettingsControlPanel.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/statusbar/phone/SettingsControlPanel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/systemui/statusbar/phone/SettingsControlPanel;


# direct methods
.method constructor <init>(Lcom/android/systemui/statusbar/phone/SettingsControlPanel;)V
    .locals 0

    .prologue
    .line 47
    iput-object p1, p0, Lcom/android/systemui/statusbar/phone/SettingsControlPanel$1;->this$0:Lcom/android/systemui/statusbar/phone/SettingsControlPanel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 5
    .param p1, "v"    # Landroid/view/View;

    .prologue
    .line 52
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/SettingsControlPanel$1;->this$0:Lcom/android/systemui/statusbar/phone/SettingsControlPanel;

    iget-object v0, v0, Lcom/android/systemui/statusbar/phone/ControlPanelItem;->mStatusBar:Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    const-string v3, "com.akhoa1410.wp81settings"

    invoke-virtual {v2, v3}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    if-nez v1, :cond_0

    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.settings.SETTINGS"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    :cond_0
    const/4 v4, 0x1

    invoke-virtual {v0, v1, v4}, Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;->startActivityDismissingKeyguard(Landroid/content/Intent;Z)V

    .line 53
    return-void
.end method
