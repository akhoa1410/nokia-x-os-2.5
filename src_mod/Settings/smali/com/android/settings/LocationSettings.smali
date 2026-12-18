.class public Lcom/android/settings/LocationSettings;
.super Lcom/android/settings/SettingsPreferenceFragment;
.source "LocationSettings.java"

# interfaces
.implements Landroid/preference/Preference$OnPreferenceChangeListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/settings/LocationSettings$XTServiceConnection;
    }
.end annotation


# instance fields
.field private izatConnResult:Z

.field private mAssistedGps:Landroid/preference/CheckBoxPreference;

.field private mCallback:Lcom/android/location/XT/IXTSrvCb;

.field private mContentQueryMap:Landroid/content/ContentQueryMap;

.field private mGps:Landroid/preference/CheckBoxPreference;

.field private mHandler:Landroid/os/Handler;

.field private mIZat:Landroid/preference/CheckBoxPreference;

.field private mLocationAccess:Landroid/preference/SwitchPreference;

.field private mNetwork:Landroid/preference/CheckBoxPreference;

.field private mServiceConn:Lcom/android/settings/LocationSettings$XTServiceConnection;

.field private mSettingsObserver:Ljava/util/Observer;

.field private mXTService:Lcom/android/location/XT/IXTSrv;


# direct methods
.method public constructor <init>()V
    .locals 1

    .prologue
    const/4 v0, 0x0

    .line 66
    invoke-direct {p0}, Lcom/android/settings/SettingsPreferenceFragment;-><init>()V

    .line 95
    iput-object v0, p0, Lcom/android/settings/LocationSettings;->mXTService:Lcom/android/location/XT/IXTSrv;

    .line 96
    iput-object v0, p0, Lcom/android/settings/LocationSettings;->mServiceConn:Lcom/android/settings/LocationSettings$XTServiceConnection;

    .line 98
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/settings/LocationSettings;->izatConnResult:Z

    .line 108
    new-instance v0, Lcom/android/settings/LocationSettings$1;

    invoke-direct {v0, p0}, Lcom/android/settings/LocationSettings$1;-><init>(Lcom/android/settings/LocationSettings;)V

    iput-object v0, p0, Lcom/android/settings/LocationSettings;->mHandler:Landroid/os/Handler;

    .line 126
    new-instance v0, Lcom/android/settings/LocationSettings$2;

    invoke-direct {v0, p0}, Lcom/android/settings/LocationSettings$2;-><init>(Lcom/android/settings/LocationSettings;)V

    iput-object v0, p0, Lcom/android/settings/LocationSettings;->mCallback:Lcom/android/location/XT/IXTSrvCb;

    .line 150
    return-void
.end method

.method static synthetic access$000(Lcom/android/settings/LocationSettings;)Landroid/preference/CheckBoxPreference;
    .locals 1
    .param p0, "x0"    # Lcom/android/settings/LocationSettings;

    .prologue
    .line 66
    iget-object v0, p0, Lcom/android/settings/LocationSettings;->mIZat:Landroid/preference/CheckBoxPreference;

    return-object v0
.end method

.method static synthetic access$100(Lcom/android/settings/LocationSettings;)Landroid/os/Handler;
    .locals 1
    .param p0, "x0"    # Lcom/android/settings/LocationSettings;

    .prologue
    .line 66
    iget-object v0, p0, Lcom/android/settings/LocationSettings;->mHandler:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$300(Lcom/android/settings/LocationSettings;)Lcom/android/location/XT/IXTSrv;
    .locals 1
    .param p0, "x0"    # Lcom/android/settings/LocationSettings;

    .prologue
    .line 66
    iget-object v0, p0, Lcom/android/settings/LocationSettings;->mXTService:Lcom/android/location/XT/IXTSrv;

    return-object v0
.end method

.method static synthetic access$302(Lcom/android/settings/LocationSettings;Lcom/android/location/XT/IXTSrv;)Lcom/android/location/XT/IXTSrv;
    .locals 0
    .param p0, "x0"    # Lcom/android/settings/LocationSettings;
    .param p1, "x1"    # Lcom/android/location/XT/IXTSrv;

    .prologue
    .line 66
    iput-object p1, p0, Lcom/android/settings/LocationSettings;->mXTService:Lcom/android/location/XT/IXTSrv;

    return-object p1
.end method

.method static synthetic access$400(Lcom/android/settings/LocationSettings;)V
    .locals 0
    .param p0, "x0"    # Lcom/android/settings/LocationSettings;

    .prologue
    .line 66
    invoke-direct {p0}, Lcom/android/settings/LocationSettings;->updateLocationToggles()V

    return-void
.end method

.method static synthetic access$500(Lcom/android/settings/LocationSettings;)Lcom/android/location/XT/IXTSrvCb;
    .locals 1
    .param p0, "x0"    # Lcom/android/settings/LocationSettings;

    .prologue
    .line 66
    iget-object v0, p0, Lcom/android/settings/LocationSettings;->mCallback:Lcom/android/location/XT/IXTSrvCb;

    return-object v0
.end method

.method static synthetic access$600(Lcom/android/settings/LocationSettings;Z)V
    .locals 0
    .param p0, "x0"    # Lcom/android/settings/LocationSettings;
    .param p1, "x1"    # Z

    .prologue
    .line 66
    invoke-direct {p0, p1}, Lcom/android/settings/LocationSettings;->updateNokiaServiceAccess(Z)V

    return-void
.end method

.method static synthetic access$700(Lcom/android/settings/LocationSettings;)Landroid/preference/SwitchPreference;
    .locals 1
    .param p0, "x0"    # Lcom/android/settings/LocationSettings;

    .prologue
    .line 66
    iget-object v0, p0, Lcom/android/settings/LocationSettings;->mLocationAccess:Landroid/preference/SwitchPreference;

    return-object v0
.end method

.method static synthetic access$800(Lcom/android/settings/LocationSettings;Z)V
    .locals 0
    .param p0, "x0"    # Lcom/android/settings/LocationSettings;
    .param p1, "x1"    # Z

    .prologue
    .line 66
    invoke-direct {p0, p1}, Lcom/android/settings/LocationSettings;->onToggleLocationAccess(Z)V

    return-void
.end method

.method private createPreferenceHierarchy()Landroid/preference/PreferenceScreen;
    .locals 8

    .prologue
    .line 211
    invoke-virtual {p0}, Landroid/preference/PreferenceFragment;->getPreferenceScreen()Landroid/preference/PreferenceScreen;

    move-result-object v4

    .line 212
    .local v4, "root":Landroid/preference/PreferenceScreen;
    if-eqz v4, :cond_0

    .line 213
    invoke-virtual {v4}, Landroid/preference/PreferenceGroup;->removeAll()V

    .line 215
    :cond_0
    const v6, 0x7f050018

    invoke-virtual {p0, v6}, Landroid/preference/PreferenceFragment;->addPreferencesFromResource(I)V

    .line 216
    invoke-virtual {p0}, Landroid/preference/PreferenceFragment;->getPreferenceScreen()Landroid/preference/PreferenceScreen;

    move-result-object v4

    .line 218
    const-string v6, "location_toggle"

    invoke-virtual {v4, v6}, Landroid/preference/PreferenceGroup;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v6

    check-cast v6, Landroid/preference/SwitchPreference;

    iput-object v6, p0, Lcom/android/settings/LocationSettings;->mLocationAccess:Landroid/preference/SwitchPreference;

    .line 219
    const-string v6, "location_network"

    invoke-virtual {v4, v6}, Landroid/preference/PreferenceGroup;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v6

    check-cast v6, Landroid/preference/CheckBoxPreference;

    iput-object v6, p0, Lcom/android/settings/LocationSettings;->mNetwork:Landroid/preference/CheckBoxPreference;

    .line 220
    const-string v6, "location_izat"

    invoke-virtual {v4, v6}, Landroid/preference/PreferenceGroup;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v6

    check-cast v6, Landroid/preference/CheckBoxPreference;

    iput-object v6, p0, Lcom/android/settings/LocationSettings;->mIZat:Landroid/preference/CheckBoxPreference;

    .line 221
    const-string v6, "location_gps"

    invoke-virtual {v4, v6}, Landroid/preference/PreferenceGroup;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v6

    check-cast v6, Landroid/preference/CheckBoxPreference;

    iput-object v6, p0, Lcom/android/settings/LocationSettings;->mGps:Landroid/preference/CheckBoxPreference;

    .line 222
    const-string v6, "assisted_gps"

    invoke-virtual {v4, v6}, Landroid/preference/PreferenceGroup;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v6

    check-cast v6, Landroid/preference/CheckBoxPreference;

    iput-object v6, p0, Lcom/android/settings/LocationSettings;->mAssistedGps:Landroid/preference/CheckBoxPreference;

    .line 224
    iget-boolean v6, p0, Lcom/android/settings/LocationSettings;->izatConnResult:Z

    if-nez v6, :cond_1

    .line 225
    iget-object v6, p0, Lcom/android/settings/LocationSettings;->mIZat:Landroid/preference/CheckBoxPreference;

    if-eqz v6, :cond_1

    iget-object v6, p0, Lcom/android/settings/LocationSettings;->mIZat:Landroid/preference/CheckBoxPreference;

    invoke-virtual {v4, v6}, Landroid/preference/PreferenceGroup;->removePreference(Landroid/preference/Preference;)Z

    .line 230
    :cond_1
    invoke-virtual {p0}, Landroid/app/Fragment;->getActivity()Landroid/app/Activity;

    move-result-object v6

    const-string v7, "user"

    invoke-virtual {v6, v7}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/os/UserManager;

    .line 231
    .local v5, "um":Landroid/os/UserManager;
    const-string v6, "no_share_location"

    invoke-virtual {v5, v6}, Landroid/os/UserManager;->hasUserRestriction(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_8

    const/4 v1, 0x1

    .line 232
    .local v1, "isToggleAllowed":Z
    :goto_0
    iget-object v6, p0, Lcom/android/settings/LocationSettings;->mLocationAccess:Landroid/preference/SwitchPreference;

    if-eqz v6, :cond_2

    iget-object v6, p0, Lcom/android/settings/LocationSettings;->mLocationAccess:Landroid/preference/SwitchPreference;

    invoke-virtual {v6, v1}, Landroid/preference/Preference;->setEnabled(Z)V

    .line 233
    :cond_2
    iget-object v6, p0, Lcom/android/settings/LocationSettings;->mNetwork:Landroid/preference/CheckBoxPreference;

    if-eqz v6, :cond_3

    iget-object v6, p0, Lcom/android/settings/LocationSettings;->mNetwork:Landroid/preference/CheckBoxPreference;

    invoke-virtual {v6, v1}, Landroid/preference/Preference;->setEnabled(Z)V

    .line 234
    :cond_3
    iget-object v6, p0, Lcom/android/settings/LocationSettings;->mIZat:Landroid/preference/CheckBoxPreference;

    if-eqz v6, :cond_4

    iget-object v6, p0, Lcom/android/settings/LocationSettings;->mIZat:Landroid/preference/CheckBoxPreference;

    invoke-virtual {v6, v1}, Landroid/preference/Preference;->setEnabled(Z)V

    .line 235
    :cond_4
    iget-object v6, p0, Lcom/android/settings/LocationSettings;->mGps:Landroid/preference/CheckBoxPreference;

    if-eqz v6, :cond_5

    iget-object v6, p0, Lcom/android/settings/LocationSettings;->mGps:Landroid/preference/CheckBoxPreference;

    invoke-virtual {v6, v1}, Landroid/preference/Preference;->setEnabled(Z)V

    .line 236
    :cond_5
    iget-object v6, p0, Lcom/android/settings/LocationSettings;->mAssistedGps:Landroid/preference/CheckBoxPreference;

    if-eqz v6, :cond_6

    iget-object v6, p0, Lcom/android/settings/LocationSettings;->mAssistedGps:Landroid/preference/CheckBoxPreference;

    invoke-virtual {v6, v1}, Landroid/preference/Preference;->setEnabled(Z)V

    .line 238
    :cond_6
    iget-object v6, p0, Lcom/android/settings/LocationSettings;->mLocationAccess:Landroid/preference/SwitchPreference;

    invoke-virtual {v6, p0}, Landroid/preference/Preference;->setOnPreferenceChangeListener(Landroid/preference/Preference$OnPreferenceChangeListener;)V

    .line 240
    new-instance v0, Landroid/content/Intent;

    const-string v6, "com.here.maps.ODML"

    invoke-direct {v0, v6}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 241
    .local v0, "intent":Landroid/content/Intent;
    invoke-virtual {p0}, Lcom/android/settings/SettingsPreferenceFragment;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    .line 242
    .local v2, "pm":Landroid/content/pm/PackageManager;
    const/high16 v6, 0x10000

    invoke-virtual {v2, v0, v6}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v3

    .line 244
    .local v3, "rList":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ResolveInfo;>;"
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v6

    if-nez v6, :cond_7

    .line 245
    const-string v6, "location_apps"

    invoke-virtual {v4, v6}, Landroid/preference/PreferenceGroup;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v6

    invoke-virtual {v4, v6}, Landroid/preference/PreferenceGroup;->removePreference(Landroid/preference/Preference;)Z

    .line 246
    const-string v6, "location_here"

    invoke-virtual {v4, v6}, Landroid/preference/PreferenceGroup;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v6

    invoke-virtual {v4, v6}, Landroid/preference/PreferenceGroup;->removePreference(Landroid/preference/Preference;)Z

    .line 248
    :cond_7
    return-object v4

    .line 231
    .end local v0    # "intent":Landroid/content/Intent;
    .end local v1    # "isToggleAllowed":Z
    .end local v2    # "pm":Landroid/content/pm/PackageManager;
    .end local v3    # "rList":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ResolveInfo;>;"
    :cond_8
    const/4 v1, 0x0

    goto :goto_0
.end method

.method private initUserPrefService()V
    .locals 4

    .prologue
    .line 142
    new-instance v0, Lcom/android/settings/LocationSettings$XTServiceConnection;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/android/settings/LocationSettings$XTServiceConnection;-><init>(Lcom/android/settings/LocationSettings;Lcom/android/settings/LocationSettings$1;)V

    iput-object v0, p0, Lcom/android/settings/LocationSettings;->mServiceConn:Lcom/android/settings/LocationSettings$XTServiceConnection;

    .line 143
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/android/location/XT/IXTSrv;

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 144
    invoke-virtual {p0}, Landroid/app/Fragment;->getActivity()Landroid/app/Activity;

    move-result-object v1

    iget-object v2, p0, Lcom/android/settings/LocationSettings;->mServiceConn:Lcom/android/settings/LocationSettings$XTServiceConnection;

    const/4 v3, 0x1

    invoke-virtual {v1, v0, v2, v3}, Landroid/content/ContextWrapper;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/settings/LocationSettings;->izatConnResult:Z

    .line 145
    return-void
.end method

.method private onToggleLocationAccess(Z)V
    .locals 6
    .param p1, "checked"    # Z

    .prologue
    .line 383
    invoke-virtual {p0}, Landroid/app/Fragment;->getActivity()Landroid/app/Activity;

    move-result-object v4

    const-string v5, "user"

    invoke-virtual {v4, v5}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/UserManager;

    .line 384
    .local v3, "um":Landroid/os/UserManager;
    const-string v4, "no_share_location"

    invoke-virtual {v3, v4}, Landroid/os/UserManager;->hasUserRestriction(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 413
    :goto_0
    return-void

    .line 387
    :cond_0
    invoke-virtual {p0}, Lcom/android/settings/SettingsPreferenceFragment;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 388
    .local v0, "cr":Landroid/content/ContentResolver;
    const-string v4, "gps"

    invoke-static {v0, v4, p1}, Landroid/provider/Settings$Secure;->setLocationProviderEnabled(Landroid/content/ContentResolver;Ljava/lang/String;Z)V

    .line 390
    const-string v4, "network"

    invoke-static {v0, v4, p1}, Landroid/provider/Settings$Secure;->setLocationProviderEnabled(Landroid/content/ContentResolver;Ljava/lang/String;Z)V

    .line 392
    if-nez p1, :cond_2

    .line 394
    :try_start_0
    iget-object v4, p0, Lcom/android/settings/LocationSettings;->mXTService:Lcom/android/location/XT/IXTSrv;

    if-eqz v4, :cond_1

    .line 395
    iget-object v4, p0, Lcom/android/settings/LocationSettings;->mXTService:Lcom/android/location/XT/IXTSrv;

    invoke-interface {v4}, Lcom/android/location/XT/IXTSrv;->disable()Z

    move-result v2

    .line 396
    .local v2, "status":Z
    iget-object v4, p0, Lcom/android/settings/LocationSettings;->mIZat:Landroid/preference/CheckBoxPreference;

    if-eqz v4, :cond_1

    .line 397
    iget-object v4, p0, Lcom/android/settings/LocationSettings;->mIZat:Landroid/preference/CheckBoxPreference;

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Landroid/preference/TwoStatePreference;->setChecked(Z)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 412
    .end local v2    # "status":Z
    :cond_1
    :goto_1
    invoke-direct {p0}, Lcom/android/settings/LocationSettings;->updateLocationToggles()V

    goto :goto_0

    .line 400
    :catch_0
    move-exception v1

    .line 401
    .local v1, "e":Landroid/os/RemoteException;
    invoke-virtual {v1}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_1

    .line 405
    .end local v1    # "e":Landroid/os/RemoteException;
    :cond_2
    :try_start_1
    iget-object v4, p0, Lcom/android/settings/LocationSettings;->mXTService:Lcom/android/location/XT/IXTSrv;

    if-eqz v4, :cond_1

    .line 406
    iget-object v4, p0, Lcom/android/settings/LocationSettings;->mXTService:Lcom/android/location/XT/IXTSrv;

    invoke-interface {v4}, Lcom/android/location/XT/IXTSrv;->showDialog()V
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    .line 408
    :catch_1
    move-exception v1

    .line 409
    .restart local v1    # "e":Landroid/os/RemoteException;
    invoke-virtual {v1}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_1
.end method

.method private updateLocationToggles()V
    .locals 9

    .prologue
    const/4 v5, 0x0

    const/4 v6, 0x1

    .line 345
    invoke-virtual {p0}, Lcom/android/settings/SettingsPreferenceFragment;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    .line 346
    .local v3, "res":Landroid/content/ContentResolver;
    const-string v4, "gps"

    invoke-static {v3, v4}, Landroid/provider/Settings$Secure;->isLocationProviderEnabled(Landroid/content/ContentResolver;Ljava/lang/String;)Z

    move-result v0

    .line 348
    .local v0, "gpsEnabled":Z
    const-string v4, "network"

    invoke-static {v3, v4}, Landroid/provider/Settings$Secure;->isLocationProviderEnabled(Landroid/content/ContentResolver;Ljava/lang/String;)Z

    move-result v2

    .line 350
    .local v2, "networkEnabled":Z
    iget-object v4, p0, Lcom/android/settings/LocationSettings;->mGps:Landroid/preference/CheckBoxPreference;

    invoke-virtual {v4, v0}, Landroid/preference/TwoStatePreference;->setChecked(Z)V

    .line 351
    iget-object v4, p0, Lcom/android/settings/LocationSettings;->mNetwork:Landroid/preference/CheckBoxPreference;

    invoke-virtual {v4, v2}, Landroid/preference/TwoStatePreference;->setChecked(Z)V

    .line 353
    :try_start_0
    iget-object v4, p0, Lcom/android/settings/LocationSettings;->mXTService:Lcom/android/location/XT/IXTSrv;

    if-eqz v4, :cond_4

    iget-object v4, p0, Lcom/android/settings/LocationSettings;->mIZat:Landroid/preference/CheckBoxPreference;

    if-eqz v4, :cond_4

    .line 354
    iget-object v4, p0, Lcom/android/settings/LocationSettings;->mXTService:Lcom/android/location/XT/IXTSrv;

    invoke-interface {v4}, Lcom/android/location/XT/IXTSrv;->getStatus()Z

    move-result v1

    .line 355
    .local v1, "izatEnabled":Z
    iget-object v4, p0, Lcom/android/settings/LocationSettings;->mIZat:Landroid/preference/CheckBoxPreference;

    invoke-virtual {v4, v1}, Landroid/preference/TwoStatePreference;->setChecked(Z)V

    .line 356
    iget-object v7, p0, Lcom/android/settings/LocationSettings;->mLocationAccess:Landroid/preference/SwitchPreference;

    if-nez v0, :cond_0

    if-nez v2, :cond_0

    if-eqz v1, :cond_3

    :cond_0
    move v4, v6

    :goto_0
    invoke-virtual {v7, v4}, Landroid/preference/TwoStatePreference;->setChecked(Z)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 364
    .end local v1    # "izatEnabled":Z
    :goto_1
    iget-object v7, p0, Lcom/android/settings/LocationSettings;->mLocationAccess:Landroid/preference/SwitchPreference;

    if-nez v0, :cond_1

    if-eqz v2, :cond_7

    :cond_1
    move v4, v6

    :goto_2
    invoke-virtual {v7, v4}, Landroid/preference/TwoStatePreference;->setChecked(Z)V

    .line 365
    iget-object v4, p0, Lcom/android/settings/LocationSettings;->mAssistedGps:Landroid/preference/CheckBoxPreference;

    if-eqz v4, :cond_2

    .line 366
    iget-object v4, p0, Lcom/android/settings/LocationSettings;->mAssistedGps:Landroid/preference/CheckBoxPreference;

    const-string v7, "assisted_gps_enabled"

    const/4 v8, 0x2

    invoke-static {v3, v7, v8}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v7

    if-ne v7, v6, :cond_8

    :goto_3
    invoke-virtual {v4, v6}, Landroid/preference/TwoStatePreference;->setChecked(Z)V

    .line 368
    iget-object v4, p0, Lcom/android/settings/LocationSettings;->mAssistedGps:Landroid/preference/CheckBoxPreference;

    invoke-virtual {v4, v0}, Landroid/preference/Preference;->setEnabled(Z)V

    .line 370
    :cond_2
    return-void

    .restart local v1    # "izatEnabled":Z
    :cond_3
    move v4, v5

    .line 356
    goto :goto_0

    .line 358
    .end local v1    # "izatEnabled":Z
    :cond_4
    :try_start_1
    iget-object v7, p0, Lcom/android/settings/LocationSettings;->mLocationAccess:Landroid/preference/SwitchPreference;

    if-nez v0, :cond_5

    if-eqz v2, :cond_6

    :cond_5
    move v4, v6

    :goto_4
    invoke-virtual {v7, v4}, Landroid/preference/TwoStatePreference;->setChecked(Z)V
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1

    .line 361
    :catch_0
    move-exception v4

    goto :goto_1

    :cond_6
    move v4, v5

    .line 358
    goto :goto_4

    :cond_7
    move v4, v5

    .line 364
    goto :goto_2

    :cond_8
    move v6, v5

    .line 366
    goto :goto_3
.end method

.method private updateNokiaServiceAccess(Z)V
    .locals 2
    .param p1, "newValue"    # Z

    .prologue
    .line 487
    invoke-virtual {p0}, Lcom/android/settings/SettingsPreferenceFragment;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 488
    .local v0, "cr":Landroid/content/ContentResolver;
    const-string v1, "network"

    invoke-static {v0, v1, p1}, Landroid/provider/Settings$Secure;->setLocationProviderEnabled(Landroid/content/ContentResolver;Ljava/lang/String;Z)V

    .line 490
    iget-object v1, p0, Lcom/android/settings/LocationSettings;->mNetwork:Landroid/preference/CheckBoxPreference;

    invoke-virtual {v1, p1}, Landroid/preference/TwoStatePreference;->setChecked(Z)V

    .line 491
    return-void
.end method


# virtual methods
.method public getHelpResource()I
    .locals 1

    .prologue
    .line 481
    const v0, 0x7f0b071e

    return v0
.end method

.method public onActivityResult(IILandroid/content/Intent;)V
    .locals 0
    .param p1, "requestCode"    # I
    .param p2, "resultCode"    # I
    .param p3, "data"    # Landroid/content/Intent;

    .prologue
    .line 377
    invoke-super {p0, p1, p2, p3}, Landroid/preference/PreferenceFragment;->onActivityResult(IILandroid/content/Intent;)V

    .line 378
    invoke-direct {p0}, Lcom/android/settings/LocationSettings;->createPreferenceHierarchy()Landroid/preference/PreferenceScreen;

    .line 379
    return-void
.end method

.method public onPreferenceChange(Landroid/preference/Preference;Ljava/lang/Object;)Z
    .locals 12
    .param p1, "pref"    # Landroid/preference/Preference;
    .param p2, "newValue"    # Ljava/lang/Object;

    .prologue
    const/4 v1, 0x0

    const/4 v3, 0x1

    .line 417
    invoke-virtual {p1}, Landroid/preference/Preference;->getKey()Ljava/lang/String;

    move-result-object v4

    const-string v5, "location_toggle"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_4

    .line 418
    check-cast p2, Ljava/lang/Boolean;

    .end local p2    # "newValue":Ljava/lang/Object;
    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v7

    .line 419
    .local v7, "chooseValue":Z
    if-eqz v7, :cond_3

    invoke-virtual {p0}, Landroid/app/Fragment;->getActivity()Landroid/app/Activity;

    move-result-object v4

    if-eqz v4, :cond_3

    .line 420
    new-instance v0, Landroid/webkit/WebView;

    invoke-virtual {p0}, Landroid/app/Fragment;->getActivity()Landroid/app/Activity;

    move-result-object v4

    invoke-direct {v0, v4}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    .line 421
    .local v0, "wb":Landroid/webkit/WebView;
    invoke-virtual {p0}, Landroid/app/Fragment;->getActivity()Landroid/app/Activity;

    move-result-object v4

    invoke-virtual {v4}, Landroid/view/ContextThemeWrapper;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const/high16 v5, 0x7f060000

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->openRawResource(I)Ljava/io/InputStream;

    move-result-object v10

    .line 422
    .local v10, "ins":Ljava/io/InputStream;
    const/4 v6, 0x0

    .line 424
    .local v6, "buf":[B
    const/4 v2, 0x0

    .line 426
    .local v2, "location_consent":Ljava/lang/String;
    :try_start_0
    invoke-virtual {v10}, Ljava/io/InputStream;->available()I

    move-result v4

    new-array v6, v4, [B

    .line 427
    invoke-virtual {v10, v6}, Ljava/io/InputStream;->read([B)I

    move-result v11

    .line 428
    .local v11, "length":I
    if-ge v11, v3, :cond_1

    .line 430
    const-string v2, "<html><body>Error</body></html>"
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 437
    :goto_0
    if-eqz v10, :cond_0

    .line 439
    :try_start_1
    invoke-virtual {v10}, Ljava/io/InputStream;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    .line 446
    .end local v11    # "length":I
    :cond_0
    :goto_1
    const-string v3, "text/html"

    const-string v4, "utf-8"

    move-object v5, v1

    invoke-virtual/range {v0 .. v5}, Landroid/webkit/WebView;->loadDataWithBaseURL(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 448
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Landroid/app/Fragment;->getActivity()Landroid/app/Activity;

    move-result-object v3

    invoke-direct {v1, v3}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const v3, 0x7f0b0771

    invoke-virtual {v1, v3}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const v3, 0x1080027

    invoke-virtual {v1, v3}, Landroid/app/AlertDialog$Builder;->setIcon(I)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const v3, 0x7f0b076f

    new-instance v4, Lcom/android/settings/LocationSettings$5;

    invoke-direct {v4, p0, v7}, Lcom/android/settings/LocationSettings$5;-><init>(Lcom/android/settings/LocationSettings;Z)V

    invoke-virtual {v1, v3, v4}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const v3, 0x7f0b0770

    new-instance v4, Lcom/android/settings/LocationSettings$4;

    invoke-direct {v4, p0}, Lcom/android/settings/LocationSettings$4;-><init>(Lcom/android/settings/LocationSettings;)V

    invoke-virtual {v1, v3, v4}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v8

    .line 470
    .local v8, "dialog":Landroid/app/AlertDialog;
    invoke-virtual {v8, v0}, Landroid/app/AlertDialog;->setView(Landroid/view/View;)V

    .line 471
    invoke-virtual {v8}, Landroid/app/Dialog;->show()V

    .line 472
    const/4 v1, 0x0

    .line 476
    .end local v0    # "wb":Landroid/webkit/WebView;
    .end local v2    # "location_consent":Ljava/lang/String;
    .end local v6    # "buf":[B
    .end local v7    # "chooseValue":Z
    .end local v8    # "dialog":Landroid/app/AlertDialog;
    .end local v10    # "ins":Ljava/io/InputStream;
    :goto_2
    return v1

    .line 432
    .restart local v0    # "wb":Landroid/webkit/WebView;
    .restart local v2    # "location_consent":Ljava/lang/String;
    .restart local v6    # "buf":[B
    .restart local v7    # "chooseValue":Z
    .restart local v10    # "ins":Ljava/io/InputStream;
    .restart local v11    # "length":I
    :cond_1
    :try_start_2
    new-instance v2, Ljava/lang/String;

    .end local v2    # "location_consent":Ljava/lang/String;
    invoke-direct {v2, v6}, Ljava/lang/String;-><init>([B)V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .restart local v2    # "location_consent":Ljava/lang/String;
    goto :goto_0

    .line 440
    :catch_0
    move-exception v9

    .line 441
    .local v9, "ex":Ljava/io/IOException;
    const-string v3, "LocationSettings"

    const-string v4, "Closing location_consent handle failed"

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 434
    .end local v2    # "location_consent":Ljava/lang/String;
    .end local v9    # "ex":Ljava/io/IOException;
    .end local v11    # "length":I
    :catch_1
    move-exception v9

    .line 435
    .restart local v9    # "ex":Ljava/io/IOException;
    :try_start_3
    const-string v2, "<html><body>Error</body></html>"
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 437
    .restart local v2    # "location_consent":Ljava/lang/String;
    if-eqz v10, :cond_0

    .line 439
    :try_start_4
    invoke-virtual {v10}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_2

    goto :goto_1

    .line 440
    :catch_2
    move-exception v9

    .line 441
    const-string v3, "LocationSettings"

    const-string v4, "Closing location_consent handle failed"

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 437
    .end local v2    # "location_consent":Ljava/lang/String;
    .end local v9    # "ex":Ljava/io/IOException;
    :catchall_0
    move-exception v1

    if-eqz v10, :cond_2

    .line 439
    :try_start_5
    invoke-virtual {v10}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_3

    .line 442
    :cond_2
    :goto_3
    throw v1

    .line 440
    :catch_3
    move-exception v9

    .line 441
    .restart local v9    # "ex":Ljava/io/IOException;
    const-string v3, "LocationSettings"

    const-string v4, "Closing location_consent handle failed"

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_3

    .line 474
    .end local v0    # "wb":Landroid/webkit/WebView;
    .end local v6    # "buf":[B
    .end local v9    # "ex":Ljava/io/IOException;
    .end local v10    # "ins":Ljava/io/InputStream;
    :cond_3
    invoke-direct {p0, v7}, Lcom/android/settings/LocationSettings;->onToggleLocationAccess(Z)V

    .end local v7    # "chooseValue":Z
    :cond_4
    move v1, v3

    .line 476
    goto :goto_2
.end method

.method public onPreferenceTreeClick(Landroid/preference/PreferenceScreen;Landroid/preference/Preference;)Z
    .locals 7
    .param p1, "preferenceScreen"    # Landroid/preference/PreferenceScreen;
    .param p2, "preference"    # Landroid/preference/Preference;

    .prologue
    const/4 v4, 0x1

    const/4 v3, 0x0

    .line 289
    invoke-virtual {p0}, Lcom/android/settings/SettingsPreferenceFragment;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 290
    .local v0, "cr":Landroid/content/ContentResolver;
    invoke-virtual {p0}, Landroid/app/Fragment;->getActivity()Landroid/app/Activity;

    move-result-object v5

    const-string v6, "user"

    invoke-virtual {v5, v6}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/UserManager;

    .line 291
    .local v2, "um":Landroid/os/UserManager;
    iget-object v5, p0, Lcom/android/settings/LocationSettings;->mNetwork:Landroid/preference/CheckBoxPreference;

    if-ne p2, v5, :cond_1

    .line 292
    const-string v3, "no_share_location"

    invoke-virtual {v2, v3}, Landroid/os/UserManager;->hasUserRestriction(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_0

    .line 293
    const-string v3, "network"

    iget-object v5, p0, Lcom/android/settings/LocationSettings;->mNetwork:Landroid/preference/CheckBoxPreference;

    invoke-virtual {v5}, Landroid/preference/TwoStatePreference;->isChecked()Z

    move-result v5

    invoke-static {v0, v3, v5}, Landroid/provider/Settings$Secure;->setLocationProviderEnabled(Landroid/content/ContentResolver;Ljava/lang/String;Z)V

    .line 338
    :cond_0
    :goto_0
    return v4

    .line 296
    :cond_1
    iget-object v5, p0, Lcom/android/settings/LocationSettings;->mIZat:Landroid/preference/CheckBoxPreference;

    if-ne p2, v5, :cond_3

    .line 297
    const-string v3, "no_share_location"

    invoke-virtual {v2, v3}, Landroid/os/UserManager;->hasUserRestriction(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_0

    .line 298
    iget-object v3, p0, Lcom/android/settings/LocationSettings;->mIZat:Landroid/preference/CheckBoxPreference;

    invoke-virtual {v3}, Landroid/preference/TwoStatePreference;->isChecked()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 300
    :try_start_0
    iget-object v3, p0, Lcom/android/settings/LocationSettings;->mXTService:Lcom/android/location/XT/IXTSrv;

    if-eqz v3, :cond_0

    .line 301
    iget-object v3, p0, Lcom/android/settings/LocationSettings;->mXTService:Lcom/android/location/XT/IXTSrv;

    invoke-interface {v3}, Lcom/android/location/XT/IXTSrv;->showDialog()V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 303
    :catch_0
    move-exception v3

    goto :goto_0

    .line 310
    :cond_2
    :try_start_1
    iget-object v3, p0, Lcom/android/settings/LocationSettings;->mXTService:Lcom/android/location/XT/IXTSrv;

    invoke-interface {v3}, Lcom/android/location/XT/IXTSrv;->disable()Z

    .line 311
    iget-object v3, p0, Lcom/android/settings/LocationSettings;->mIZat:Landroid/preference/CheckBoxPreference;

    const/4 v5, 0x0

    invoke-virtual {v3, v5}, Landroid/preference/TwoStatePreference;->setChecked(Z)V

    .line 312
    invoke-direct {p0}, Lcom/android/settings/LocationSettings;->updateLocationToggles()V
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    .line 314
    :catch_1
    move-exception v3

    goto :goto_0

    .line 321
    :cond_3
    iget-object v5, p0, Lcom/android/settings/LocationSettings;->mGps:Landroid/preference/CheckBoxPreference;

    if-ne p2, v5, :cond_4

    .line 322
    iget-object v3, p0, Lcom/android/settings/LocationSettings;->mGps:Landroid/preference/CheckBoxPreference;

    invoke-virtual {v3}, Landroid/preference/TwoStatePreference;->isChecked()Z

    move-result v1

    .line 323
    .local v1, "enabled":Z
    const-string v3, "no_share_location"

    invoke-virtual {v2, v3}, Landroid/os/UserManager;->hasUserRestriction(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_0

    .line 324
    const-string v3, "gps"

    invoke-static {v0, v3, v1}, Landroid/provider/Settings$Secure;->setLocationProviderEnabled(Landroid/content/ContentResolver;Ljava/lang/String;Z)V

    .line 326
    iget-object v3, p0, Lcom/android/settings/LocationSettings;->mAssistedGps:Landroid/preference/CheckBoxPreference;

    if-eqz v3, :cond_0

    .line 327
    iget-object v3, p0, Lcom/android/settings/LocationSettings;->mAssistedGps:Landroid/preference/CheckBoxPreference;

    invoke-virtual {v3, v1}, Landroid/preference/Preference;->setEnabled(Z)V

    goto :goto_0

    .line 330
    .end local v1    # "enabled":Z
    :cond_4
    iget-object v5, p0, Lcom/android/settings/LocationSettings;->mAssistedGps:Landroid/preference/CheckBoxPreference;

    if-ne p2, v5, :cond_6

    .line 331
    const-string v5, "assisted_gps_enabled"

    iget-object v6, p0, Lcom/android/settings/LocationSettings;->mAssistedGps:Landroid/preference/CheckBoxPreference;

    invoke-virtual {v6}, Landroid/preference/TwoStatePreference;->isChecked()Z

    move-result v6

    if-eqz v6, :cond_5

    move v3, v4

    :cond_5
    invoke-static {v0, v5, v3}, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    goto :goto_0

    .line 335
    :cond_6
    invoke-super {p0, p1, p2}, Landroid/preference/PreferenceFragment;->onPreferenceTreeClick(Landroid/preference/PreferenceScreen;Landroid/preference/Preference;)Z

    move-result v4

    goto :goto_0
.end method

.method public onResume()V
    .locals 4

    .prologue
    .line 253
    invoke-super {p0}, Landroid/app/Fragment;->onResume()V

    .line 257
    invoke-direct {p0}, Lcom/android/settings/LocationSettings;->createPreferenceHierarchy()Landroid/preference/PreferenceScreen;

    .line 259
    :try_start_0
    iget-object v2, p0, Lcom/android/settings/LocationSettings;->mXTService:Lcom/android/location/XT/IXTSrv;

    if-eqz v2, :cond_2

    .line 260
    iget-object v2, p0, Lcom/android/settings/LocationSettings;->mXTService:Lcom/android/location/XT/IXTSrv;

    const/4 v3, 0x0

    invoke-interface {v2, v3}, Lcom/android/location/XT/IXTSrv;->getText(I)Ljava/lang/String;

    move-result-object v0

    .line 261
    .local v0, "izatMenuTitle":Ljava/lang/String;
    iget-object v2, p0, Lcom/android/settings/LocationSettings;->mXTService:Lcom/android/location/XT/IXTSrv;

    const/4 v3, 0x1

    invoke-interface {v2, v3}, Lcom/android/location/XT/IXTSrv;->getText(I)Ljava/lang/String;

    move-result-object v1

    .line 262
    .local v1, "izatSubtitle":Ljava/lang/String;
    iget-object v2, p0, Lcom/android/settings/LocationSettings;->mIZat:Landroid/preference/CheckBoxPreference;

    if-eqz v2, :cond_0

    .line 263
    iget-object v2, p0, Lcom/android/settings/LocationSettings;->mIZat:Landroid/preference/CheckBoxPreference;

    invoke-static {v0}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/preference/Preference;->setTitle(Ljava/lang/CharSequence;)V

    .line 264
    iget-object v2, p0, Lcom/android/settings/LocationSettings;->mIZat:Landroid/preference/CheckBoxPreference;

    invoke-virtual {v2, v1}, Landroid/preference/Preference;->setSummary(Ljava/lang/CharSequence;)V

    .line 266
    :cond_0
    invoke-direct {p0}, Lcom/android/settings/LocationSettings;->updateLocationToggles()V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 275
    .end local v0    # "izatMenuTitle":Ljava/lang/String;
    .end local v1    # "izatSubtitle":Ljava/lang/String;
    :goto_0
    iget-object v2, p0, Lcom/android/settings/LocationSettings;->mSettingsObserver:Ljava/util/Observer;

    if-nez v2, :cond_1

    .line 276
    new-instance v2, Lcom/android/settings/LocationSettings$3;

    invoke-direct {v2, p0}, Lcom/android/settings/LocationSettings$3;-><init>(Lcom/android/settings/LocationSettings;)V

    iput-object v2, p0, Lcom/android/settings/LocationSettings;->mSettingsObserver:Ljava/util/Observer;

    .line 284
    :cond_1
    iget-object v2, p0, Lcom/android/settings/LocationSettings;->mContentQueryMap:Landroid/content/ContentQueryMap;

    iget-object v3, p0, Lcom/android/settings/LocationSettings;->mSettingsObserver:Ljava/util/Observer;

    invoke-virtual {v2, v3}, Ljava/util/Observable;->addObserver(Ljava/util/Observer;)V

    .line 285
    return-void

    .line 268
    :cond_2
    :try_start_1
    invoke-direct {p0}, Lcom/android/settings/LocationSettings;->updateLocationToggles()V
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    .line 271
    :catch_0
    move-exception v2

    goto :goto_0
.end method

.method public onStart()V
    .locals 9

    .prologue
    const/4 v8, 0x1

    const/4 v2, 0x0

    .line 190
    invoke-super {p0}, Landroid/preference/PreferenceFragment;->onStart()V

    .line 191
    invoke-direct {p0}, Lcom/android/settings/LocationSettings;->initUserPrefService()V

    .line 193
    invoke-virtual {p0}, Lcom/android/settings/SettingsPreferenceFragment;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    sget-object v1, Landroid/provider/Settings$Secure;->CONTENT_URI:Landroid/net/Uri;

    const-string v3, "(name=?)"

    new-array v4, v8, [Ljava/lang/String;

    const/4 v5, 0x0

    const-string v7, "location_providers_allowed"

    aput-object v7, v4, v5

    move-object v5, v2

    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v6

    .line 197
    .local v6, "settingsCursor":Landroid/database/Cursor;
    new-instance v0, Landroid/content/ContentQueryMap;

    const-string v1, "name"

    invoke-direct {v0, v6, v1, v8, v2}, Landroid/content/ContentQueryMap;-><init>(Landroid/database/Cursor;Ljava/lang/String;ZLandroid/os/Handler;)V

    iput-object v0, p0, Lcom/android/settings/LocationSettings;->mContentQueryMap:Landroid/content/ContentQueryMap;

    .line 198
    return-void
.end method

.method public onStop()V
    .locals 2

    .prologue
    .line 202
    invoke-super {p0}, Landroid/preference/PreferenceFragment;->onStop()V

    .line 203
    iget-object v0, p0, Lcom/android/settings/LocationSettings;->mSettingsObserver:Ljava/util/Observer;

    if-eqz v0, :cond_0

    .line 204
    iget-object v0, p0, Lcom/android/settings/LocationSettings;->mContentQueryMap:Landroid/content/ContentQueryMap;

    iget-object v1, p0, Lcom/android/settings/LocationSettings;->mSettingsObserver:Ljava/util/Observer;

    invoke-virtual {v0, v1}, Ljava/util/Observable;->deleteObserver(Ljava/util/Observer;)V

    .line 206
    :cond_0
    iget-object v0, p0, Lcom/android/settings/LocationSettings;->mContentQueryMap:Landroid/content/ContentQueryMap;

    invoke-virtual {v0}, Landroid/content/ContentQueryMap;->close()V

    .line 207
    invoke-virtual {p0}, Landroid/app/Fragment;->getActivity()Landroid/app/Activity;

    move-result-object v0

    iget-object v1, p0, Lcom/android/settings/LocationSettings;->mServiceConn:Lcom/android/settings/LocationSettings$XTServiceConnection;

    invoke-virtual {v0, v1}, Landroid/content/ContextWrapper;->unbindService(Landroid/content/ServiceConnection;)V

    .line 208
    return-void
.end method
