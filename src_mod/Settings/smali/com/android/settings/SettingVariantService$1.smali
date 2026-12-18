.class Lcom/android/settings/SettingVariantService$1;
.super Landroid/content/BroadcastReceiver;
.source "SettingVariantService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/settings/SettingVariantService;->createBluetoothBroadcastReceiver()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/settings/SettingVariantService;


# direct methods
.method constructor <init>(Lcom/android/settings/SettingVariantService;)V
    .locals 0

    .prologue
    .line 360
    iput-object p1, p0, Lcom/android/settings/SettingVariantService$1;->this$0:Lcom/android/settings/SettingVariantService;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 7
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .prologue
    const/4 v6, 0x0

    .line 363
    const-string v3, "android.bluetooth.adapter.action.STATE_CHANGED"

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    const-string v3, "android.bluetooth.adapter.extra.STATE"

    invoke-virtual {p2, v3, v6}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v3

    const/16 v4, 0xc

    if-ne v3, v4, :cond_1

    .line 366
    iget-object v3, p0, Lcom/android/settings/SettingVariantService$1;->this$0:Lcom/android/settings/SettingVariantService;

    invoke-virtual {v3}, Lcom/android/settings/SettingVariantService;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    const-string v4, "Settings.System.BLUETOOTH_DISCOVERABILITY"

    const-string v5, "bluetooth-discoverability"

    invoke-static {v3, v4, v5}, Lcom/nokia/variantsettings/VariantSettings;->getString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 369
    .local v1, "defaultSetting":Ljava/lang/String;
    const-string v3, "SettingVariantService"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Bluetooth discoverability = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 370
    if-eqz v1, :cond_0

    .line 371
    iget-object v4, p0, Lcom/android/settings/SettingVariantService$1;->this$0:Lcom/android/settings/SettingVariantService;

    iget-object v3, p0, Lcom/android/settings/SettingVariantService$1;->this$0:Lcom/android/settings/SettingVariantService;

    const-string v5, "bluetooth"

    invoke-virtual {v3, v5}, Lcom/android/settings/SettingVariantService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/bluetooth/BluetoothManager;

    invoke-static {v4, v3}, Lcom/android/settings/SettingVariantService;->access$002(Lcom/android/settings/SettingVariantService;Landroid/bluetooth/BluetoothManager;)Landroid/bluetooth/BluetoothManager;

    .line 372
    iget-object v3, p0, Lcom/android/settings/SettingVariantService$1;->this$0:Lcom/android/settings/SettingVariantService;

    invoke-static {v3}, Lcom/android/settings/SettingVariantService;->access$000(Lcom/android/settings/SettingVariantService;)Landroid/bluetooth/BluetoothManager;

    move-result-object v3

    if-eqz v3, :cond_0

    .line 373
    iget-object v3, p0, Lcom/android/settings/SettingVariantService$1;->this$0:Lcom/android/settings/SettingVariantService;

    iget-object v4, p0, Lcom/android/settings/SettingVariantService$1;->this$0:Lcom/android/settings/SettingVariantService;

    invoke-static {v4}, Lcom/android/settings/SettingVariantService;->access$000(Lcom/android/settings/SettingVariantService;)Landroid/bluetooth/BluetoothManager;

    move-result-object v4

    invoke-virtual {v4}, Landroid/bluetooth/BluetoothManager;->getAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/android/settings/SettingVariantService;->access$102(Lcom/android/settings/SettingVariantService;Landroid/bluetooth/BluetoothAdapter;)Landroid/bluetooth/BluetoothAdapter;

    .line 374
    iget-object v3, p0, Lcom/android/settings/SettingVariantService$1;->this$0:Lcom/android/settings/SettingVariantService;

    invoke-static {v3}, Lcom/android/settings/SettingVariantService;->access$100(Lcom/android/settings/SettingVariantService;)Landroid/bluetooth/BluetoothAdapter;

    move-result-object v3

    if-eqz v3, :cond_0

    .line 375
    const-string v3, "2"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    .line 376
    .local v0, "connectableDiscoverable":Z
    iget-object v3, p0, Lcom/android/settings/SettingVariantService$1;->this$0:Lcom/android/settings/SettingVariantService;

    invoke-static {v3}, Lcom/android/settings/SettingVariantService;->access$100(Lcom/android/settings/SettingVariantService;)Landroid/bluetooth/BluetoothAdapter;

    move-result-object v4

    if-eqz v0, :cond_2

    const/16 v3, 0x17

    :goto_0
    invoke-virtual {v4, v3}, Landroid/bluetooth/BluetoothAdapter;->setScanMode(I)Z

    .line 379
    if-eqz v0, :cond_0

    .line 383
    iget-object v3, p0, Lcom/android/settings/SettingVariantService$1;->this$0:Lcom/android/settings/SettingVariantService;

    invoke-static {v3}, Lcom/android/settings/SettingVariantService;->access$100(Lcom/android/settings/SettingVariantService;)Landroid/bluetooth/BluetoothAdapter;

    move-result-object v3

    invoke-virtual {v3, v6}, Landroid/bluetooth/BluetoothAdapter;->setDiscoverableTimeout(I)V

    .line 385
    iget-object v3, p0, Lcom/android/settings/SettingVariantService$1;->this$0:Lcom/android/settings/SettingVariantService;

    invoke-virtual {v3}, Lcom/android/settings/SettingVariantService;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v2

    .line 386
    .local v2, "prefs":Landroid/content/SharedPreferences;
    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    const-string v4, "bt_discoverable_timeout"

    const-string v5, "never"

    invoke-interface {v3, v4, v5}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 391
    .end local v0    # "connectableDiscoverable":Z
    .end local v2    # "prefs":Landroid/content/SharedPreferences;
    :cond_0
    iget-object v3, p0, Lcom/android/settings/SettingVariantService$1;->this$0:Lcom/android/settings/SettingVariantService;

    iget-object v4, p0, Lcom/android/settings/SettingVariantService$1;->this$0:Lcom/android/settings/SettingVariantService;

    invoke-static {v4}, Lcom/android/settings/SettingVariantService;->access$200(Lcom/android/settings/SettingVariantService;)Landroid/content/BroadcastReceiver;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/android/settings/SettingVariantService;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 392
    iget-object v3, p0, Lcom/android/settings/SettingVariantService$1;->this$0:Lcom/android/settings/SettingVariantService;

    invoke-virtual {v3}, Lcom/android/settings/SettingVariantService;->stopSelf()V

    .line 394
    .end local v1    # "defaultSetting":Ljava/lang/String;
    :cond_1
    return-void

    .line 376
    .restart local v0    # "connectableDiscoverable":Z
    .restart local v1    # "defaultSetting":Ljava/lang/String;
    :cond_2
    const/16 v3, 0x15

    goto :goto_0
.end method
