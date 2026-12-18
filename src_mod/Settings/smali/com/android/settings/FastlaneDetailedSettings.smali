.class public Lcom/android/settings/FastlaneDetailedSettings;
.super Lcom/android/settings/SettingsPreferenceFragment;
.source "FastlaneDetailedSettings.java"

# interfaces
.implements Landroid/preference/Preference$OnPreferenceChangeListener;


# static fields
.field private static final TAG:Ljava/lang/String;

.field private static final mSettingsPackageMap:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private HIDDEN_ACTIVITIES:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private HIDDEN_PACKAGES:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private content:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mIsNotification:Z


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .prologue
    .line 38
    const-class v0, Lcom/android/settings/FastlaneDetailedSettings;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/settings/FastlaneDetailedSettings;->TAG:Ljava/lang/String;

    .line 54
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/android/settings/FastlaneDetailedSettings;->mSettingsPackageMap:Ljava/util/HashMap;

    .line 55
    sget-object v0, Lcom/android/settings/FastlaneDetailedSettings;->mSettingsPackageMap:Ljava/util/HashMap;

    const-string v1, "com.android.dialer"

    const-string v2, "com.android.phone"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 56
    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .prologue
    .line 58
    invoke-direct {p0}, Lcom/android/settings/SettingsPreferenceFragment;-><init>()V

    .line 44
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/settings/FastlaneDetailedSettings;->mIsNotification:Z

    .line 59
    return-void
.end method

.method private createPreferenceHierarchy()Landroid/preference/PreferenceScreen;
    .locals 13

    .prologue
    const/4 v10, 0x1

    const/4 v11, 0x0

    .line 114
    invoke-virtual {p0}, Landroid/preference/PreferenceFragment;->getPreferenceScreen()Landroid/preference/PreferenceScreen;

    move-result-object v8

    .line 115
    .local v8, "root":Landroid/preference/PreferenceScreen;
    if-eqz v8, :cond_0

    .line 116
    invoke-virtual {v8}, Landroid/preference/PreferenceGroup;->removeAll()V

    .line 119
    :cond_0
    const v9, 0x7f050014

    invoke-virtual {p0, v9}, Landroid/preference/PreferenceFragment;->addPreferencesFromResource(I)V

    .line 120
    invoke-virtual {p0}, Landroid/preference/PreferenceFragment;->getPreferenceScreen()Landroid/preference/PreferenceScreen;

    move-result-object v8

    .line 122
    iget-object v9, p0, Lcom/android/settings/FastlaneDetailedSettings;->content:Ljava/util/Map;

    invoke-direct {p0, v9}, Lcom/android/settings/FastlaneDetailedSettings;->sortByValues(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v7

    .line 124
    .local v7, "order":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    invoke-interface {v7}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v5

    .line 125
    .local v5, "keyset":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    .line 127
    .local v3, "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/lang/String;>;"
    const/4 v2, 0x1

    .line 129
    .local v2, "ischeck":I
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_2

    .line 130
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 131
    .local v4, "key":Ljava/lang/String;
    new-instance v0, Lcom/android/settings/WrappingCheckBoxPreference;

    invoke-virtual {p0}, Landroid/app/Fragment;->getActivity()Landroid/app/Activity;

    move-result-object v9

    const/4 v12, 0x0

    invoke-direct {v0, v9, v12}, Lcom/android/settings/WrappingCheckBoxPreference;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 132
    .local v0, "app":Lcom/android/settings/WrappingCheckBoxPreference;
    invoke-virtual {v0, v4}, Landroid/preference/Preference;->setKey(Ljava/lang/String;)V

    .line 133
    iget-object v9, p0, Lcom/android/settings/FastlaneDetailedSettings;->content:Ljava/util/Map;

    invoke-interface {v9, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .line 135
    .local v6, "name":Ljava/lang/String;
    invoke-virtual {v0, v6}, Landroid/preference/Preference;->setTitle(Ljava/lang/CharSequence;)V

    .line 138
    :try_start_0
    invoke-virtual {p0}, Lcom/android/settings/SettingsPreferenceFragment;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v9

    invoke-direct {p0, v4}, Lcom/android/settings/FastlaneDetailedSettings;->getSettingName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-static {v9, v12}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;)I
    :try_end_0
    .catch Landroid/provider/Settings$SettingNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    move-result v2

    .line 144
    :goto_1
    if-ne v2, v10, :cond_1

    move v9, v10

    :goto_2
    invoke-virtual {v0, v9}, Landroid/preference/TwoStatePreference;->setChecked(Z)V

    .line 145
    invoke-virtual {v0, v11}, Landroid/preference/Preference;->setPersistent(Z)V

    .line 146
    invoke-virtual {v0, p0}, Landroid/preference/Preference;->setOnPreferenceChangeListener(Landroid/preference/Preference$OnPreferenceChangeListener;)V

    .line 148
    invoke-virtual {p0}, Landroid/preference/PreferenceFragment;->getPreferenceScreen()Landroid/preference/PreferenceScreen;

    move-result-object v9

    invoke-virtual {v9, v0}, Landroid/preference/PreferenceGroup;->addPreference(Landroid/preference/Preference;)Z

    goto :goto_0

    .line 139
    :catch_0
    move-exception v1

    .line 140
    .local v1, "e1":Landroid/provider/Settings$SettingNotFoundException;
    const/4 v2, 0x1

    .line 141
    invoke-virtual {p0}, Lcom/android/settings/SettingsPreferenceFragment;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v9

    invoke-direct {p0, v4}, Lcom/android/settings/FastlaneDetailedSettings;->getSettingName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-static {v9, v12, v2}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    goto :goto_1

    .end local v1    # "e1":Landroid/provider/Settings$SettingNotFoundException;
    :cond_1
    move v9, v11

    .line 144
    goto :goto_2

    .line 151
    .end local v0    # "app":Lcom/android/settings/WrappingCheckBoxPreference;
    .end local v4    # "key":Ljava/lang/String;
    .end local v6    # "name":Ljava/lang/String;
    :cond_2
    return-object v8
.end method

.method private fillHiddenList()V
    .locals 8

    .prologue
    const/4 v7, 0x4

    const/4 v6, 0x3

    const/4 v3, 0x2

    const/4 v5, 0x1

    const/4 v4, 0x0

    .line 175
    iget-boolean v0, p0, Lcom/android/settings/FastlaneDetailedSettings;->mIsNotification:Z

    if-eqz v0, :cond_0

    .line 177
    new-instance v0, Ljava/util/ArrayList;

    const/16 v1, 0xa

    new-array v1, v1, [Ljava/lang/String;

    const-string v2, "com.android.calculator2"

    aput-object v2, v1, v4

    const-string v2, "com.android.cellbroadcastreceiver"

    aput-object v2, v1, v5

    const-string v2, "com.android.contacts"

    aput-object v2, v1, v3

    const-string v2, "com.android.gallery3d"

    aput-object v2, v1, v6

    const-string v2, "com.android.music"

    aput-object v2, v1, v7

    const/4 v2, 0x5

    const-string v3, "com.android.quicksearchbox"

    aput-object v3, v1, v2

    const/4 v2, 0x6

    const-string v3, "com.android.settings"

    aput-object v3, v1, v2

    const/4 v2, 0x7

    const-string v3, "com.caf.fmradio"

    aput-object v3, v1, v2

    const/16 v2, 0x8

    const-string v3, "com.nokia.configurationclient"

    aput-object v3, v1, v2

    const/16 v2, 0x9

    const-string v3, "com.nokia.homescreen"

    aput-object v3, v1, v2

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object v0, p0, Lcom/android/settings/FastlaneDetailedSettings;->HIDDEN_PACKAGES:Ljava/util/ArrayList;

    .line 189
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/settings/FastlaneDetailedSettings;->HIDDEN_ACTIVITIES:Ljava/util/ArrayList;

    .line 214
    :goto_0
    return-void

    .line 192
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    const/16 v1, 0xe

    new-array v1, v1, [Ljava/lang/String;

    const-string v2, "com.android.calendar"

    aput-object v2, v1, v4

    const-string v2, "com.android.cellbroadcastreceiver"

    aput-object v2, v1, v5

    const-string v2, "com.android.contacts"

    aput-object v2, v1, v3

    const-string v2, "com.android.dialer"

    aput-object v2, v1, v6

    const-string v2, "com.android.launcher"

    aput-object v2, v1, v7

    const/4 v2, 0x5

    const-string v3, "com.android.mms"

    aput-object v3, v1, v2

    const/4 v2, 0x6

    const-string v3, "com.android.quicksearchbox"

    aput-object v3, v1, v2

    const/4 v2, 0x7

    const-string v3, "com.android.settings"

    aput-object v3, v1, v2

    const/16 v2, 0x8

    const-string v3, "com.nokia.alarmclock"

    aput-object v3, v1, v2

    const/16 v2, 0x9

    const-string v3, "com.nokia.configurationclient"

    aput-object v3, v1, v2

    const/16 v2, 0xa

    const-string v3, "com.nokia.filtershow"

    aput-object v3, v1, v2

    const/16 v2, 0xb

    const-string v3, "com.nokia.homescreen"

    aput-object v3, v1, v2

    const/16 v2, 0xc

    const-string v3, "com.nokia.pushnotifications.service"

    aput-object v3, v1, v2

    const/16 v2, 0xd

    const-string v3, "com.nokia.smartmodeeditor"

    aput-object v3, v1, v2

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object v0, p0, Lcom/android/settings/FastlaneDetailedSettings;->HIDDEN_PACKAGES:Ljava/util/ArrayList;

    .line 208
    new-instance v0, Ljava/util/ArrayList;

    new-array v1, v5, [Ljava/lang/String;

    const-string v2, "com.android.gallery3d.app.Gallery"

    aput-object v2, v1, v4

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object v0, p0, Lcom/android/settings/FastlaneDetailedSettings;->HIDDEN_ACTIVITIES:Ljava/util/ArrayList;

    goto :goto_0
.end method

.method private fillList()V
    .locals 8

    .prologue
    .line 217
    new-instance v6, Ljava/util/HashMap;

    invoke-direct {v6}, Ljava/util/HashMap;-><init>()V

    iput-object v6, p0, Lcom/android/settings/FastlaneDetailedSettings;->content:Ljava/util/Map;

    .line 218
    invoke-virtual {p0}, Lcom/android/settings/SettingsPreferenceFragment;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v4

    .line 219
    .local v4, "pm":Landroid/content/pm/PackageManager;
    new-instance v2, Landroid/content/Intent;

    const-string v6, "android.intent.action.MAIN"

    const/4 v7, 0x0

    invoke-direct {v2, v6, v7}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 220
    .local v2, "intent":Landroid/content/Intent;
    const-string v6, "android.intent.category.LAUNCHER"

    invoke-virtual {v2, v6}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 221
    const/4 v6, 0x0

    invoke-virtual {v4, v2, v6}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v3

    check-cast v3, Ljava/util/ArrayList;

    .line 224
    .local v3, "list":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/ResolveInfo;>;"
    invoke-virtual {v3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .local v1, "i$":Ljava/util/Iterator;
    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/content/pm/ResolveInfo;

    .line 225
    .local v5, "rInfo":Landroid/content/pm/ResolveInfo;
    iget-object v6, v5, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    invoke-virtual {v6, v4}, Landroid/content/pm/ComponentInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 231
    .local v0, "appName":Ljava/lang/String;
    iget-object v6, p0, Lcom/android/settings/FastlaneDetailedSettings;->HIDDEN_PACKAGES:Ljava/util/ArrayList;

    iget-object v7, v5, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v7, v7, Landroid/content/pm/ComponentInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget-object v7, v7, Landroid/content/pm/PackageItemInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_0

    iget-object v6, p0, Lcom/android/settings/FastlaneDetailedSettings;->HIDDEN_ACTIVITIES:Ljava/util/ArrayList;

    iget-object v7, v5, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v7, v7, Landroid/content/pm/PackageItemInfo;->name:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_0

    .line 235
    iget-object v6, p0, Lcom/android/settings/FastlaneDetailedSettings;->content:Ljava/util/Map;

    iget-object v7, v5, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v7, v7, Landroid/content/pm/ComponentInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget-object v7, v7, Landroid/content/pm/PackageItemInfo;->packageName:Ljava/lang/String;

    invoke-interface {v6, v7, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 239
    .end local v0    # "appName":Ljava/lang/String;
    .end local v5    # "rInfo":Landroid/content/pm/ResolveInfo;
    :cond_1
    return-void
.end method

.method private getSettingName(Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    .param p1, "key"    # Ljava/lang/String;

    .prologue
    .line 242
    iget-boolean v0, p0, Lcom/android/settings/FastlaneDetailedSettings;->mIsNotification:Z

    if-eqz v0, :cond_0

    .line 243
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "fastlane_notification_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 245
    :goto_0
    return-object v0

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "fastlane_application_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0
.end method

.method private sortByValues(Ljava/util/Map;)Ljava/util/Map;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .prologue
    .line 155
    .local p1, "map":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    new-instance v1, Lcom/android/settings/FastlaneDetailedSettings$1;

    invoke-direct {v1, p0, p1}, Lcom/android/settings/FastlaneDetailedSettings$1;-><init>(Lcom/android/settings/FastlaneDetailedSettings;Ljava/util/Map;)V

    .line 168
    .local v1, "valueComparator":Ljava/util/Comparator;, "Ljava/util/Comparator<Ljava/lang/String;>;"
    new-instance v0, Ljava/util/TreeMap;

    invoke-direct {v0, v1}, Ljava/util/TreeMap;-><init>(Ljava/util/Comparator;)V

    .line 169
    .local v0, "sortedByValues":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    invoke-interface {v0, p1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 171
    return-object v0
.end method


# virtual methods
.method public onPreferenceChange(Landroid/preference/Preference;Ljava/lang/Object;)Z
    .locals 12
    .param p1, "preference"    # Landroid/preference/Preference;
    .param p2, "newValue"    # Ljava/lang/Object;

    .prologue
    const/4 v11, 0x2

    const/4 v10, 0x3

    const/4 v6, 0x1

    const/4 v7, 0x0

    .line 79
    instance-of v5, p1, Landroid/preference/CheckBoxPreference;

    if-eqz v5, :cond_5

    move-object v2, p1

    .line 80
    check-cast v2, Landroid/preference/CheckBoxPreference;

    .line 81
    .local v2, "cp":Landroid/preference/CheckBoxPreference;
    invoke-virtual {v2}, Landroid/preference/Preference;->getKey()Ljava/lang/String;

    move-result-object v4

    .line 82
    .local v4, "pckg":Ljava/lang/String;
    const/4 v3, 0x0

    .line 83
    .local v3, "mappedPckg":Ljava/lang/String;
    invoke-virtual {p0}, Lcom/android/settings/SettingsPreferenceFragment;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v8

    invoke-direct {p0, v4}, Lcom/android/settings/FastlaneDetailedSettings;->getSettingName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    move-object v5, p2

    check-cast v5, Ljava/lang/Boolean;

    invoke-virtual {v5}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    if-eqz v5, :cond_2

    move v5, v6

    :goto_0
    invoke-static {v8, v9, v5}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 85
    sget-object v5, Lcom/android/settings/FastlaneDetailedSettings;->mSettingsPackageMap:Ljava/util/HashMap;

    invoke-virtual {v5, v4}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 87
    sget-object v5, Lcom/android/settings/FastlaneDetailedSettings;->mSettingsPackageMap:Ljava/util/HashMap;

    invoke-virtual {v5, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .end local v3    # "mappedPckg":Ljava/lang/String;
    check-cast v3, Ljava/lang/String;

    .line 88
    .restart local v3    # "mappedPckg":Ljava/lang/String;
    invoke-virtual {p0}, Lcom/android/settings/SettingsPreferenceFragment;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v8

    invoke-direct {p0, v3}, Lcom/android/settings/FastlaneDetailedSettings;->getSettingName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    move-object v5, p2

    check-cast v5, Ljava/lang/Boolean;

    invoke-virtual {v5}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    if-eqz v5, :cond_3

    move v5, v6

    :goto_1
    invoke-static {v8, v9, v5}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 91
    :cond_0
    iget-boolean v5, p0, Lcom/android/settings/FastlaneDetailedSettings;->mIsNotification:Z

    if-eqz v5, :cond_1

    check-cast p2, Ljava/lang/Boolean;

    .end local p2    # "newValue":Ljava/lang/Object;
    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    if-nez v5, :cond_1

    .line 93
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 95
    .local v1, "builder":Ljava/lang/StringBuilder;
    const-string v5, "category=? AND (package=?"

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 96
    if-eqz v3, :cond_4

    .line 97
    const-string v5, " OR package=?"

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 98
    new-array v0, v10, [Ljava/lang/String;

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Integer;->toString()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v0, v7

    aput-object v4, v0, v6

    aput-object v3, v0, v11

    .line 102
    .local v0, "args":[Ljava/lang/String;
    :goto_2
    const-string v5, ")"

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 103
    invoke-virtual {p0}, Lcom/android/settings/SettingsPreferenceFragment;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v5

    sget-object v7, Lcom/nokia/fastlane/FastlaneContract;->CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5, v7, v8, v0}, Landroid/content/ContentResolver;->delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I

    .line 110
    .end local v0    # "args":[Ljava/lang/String;
    .end local v1    # "builder":Ljava/lang/StringBuilder;
    .end local v2    # "cp":Landroid/preference/CheckBoxPreference;
    .end local v3    # "mappedPckg":Ljava/lang/String;
    .end local v4    # "pckg":Ljava/lang/String;
    :cond_1
    :goto_3
    return v6

    .restart local v2    # "cp":Landroid/preference/CheckBoxPreference;
    .restart local v3    # "mappedPckg":Ljava/lang/String;
    .restart local v4    # "pckg":Ljava/lang/String;
    .restart local p2    # "newValue":Ljava/lang/Object;
    :cond_2
    move v5, v7

    .line 83
    goto :goto_0

    :cond_3
    move v5, v7

    .line 88
    goto :goto_1

    .line 100
    .end local p2    # "newValue":Ljava/lang/Object;
    .restart local v1    # "builder":Ljava/lang/StringBuilder;
    :cond_4
    new-array v0, v11, [Ljava/lang/String;

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Integer;->toString()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v0, v7

    aput-object v4, v0, v6

    .restart local v0    # "args":[Ljava/lang/String;
    goto :goto_2

    .end local v0    # "args":[Ljava/lang/String;
    .end local v1    # "builder":Ljava/lang/StringBuilder;
    .end local v2    # "cp":Landroid/preference/CheckBoxPreference;
    .end local v3    # "mappedPckg":Ljava/lang/String;
    .end local v4    # "pckg":Ljava/lang/String;
    .restart local p2    # "newValue":Ljava/lang/Object;
    :cond_5
    move v6, v7

    .line 110
    goto :goto_3
.end method

.method public onResume()V
    .locals 3

    .prologue
    .line 63
    invoke-super {p0}, Landroid/app/Fragment;->onResume()V

    .line 65
    invoke-virtual {p0}, Landroid/app/Fragment;->getActivity()Landroid/app/Activity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "notification"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/settings/FastlaneDetailedSettings;->mIsNotification:Z

    .line 68
    invoke-virtual {p0}, Landroid/app/Fragment;->getActivity()Landroid/app/Activity;

    move-result-object v1

    iget-boolean v0, p0, Lcom/android/settings/FastlaneDetailedSettings;->mIsNotification:Z

    if-eqz v0, :cond_0

    const v0, 0x7f0b0762

    :goto_0
    invoke-virtual {v1, v0}, Landroid/app/Activity;->setTitle(I)V

    .line 72
    invoke-direct {p0}, Lcom/android/settings/FastlaneDetailedSettings;->fillHiddenList()V

    .line 73
    invoke-direct {p0}, Lcom/android/settings/FastlaneDetailedSettings;->fillList()V

    .line 74
    invoke-direct {p0}, Lcom/android/settings/FastlaneDetailedSettings;->createPreferenceHierarchy()Landroid/preference/PreferenceScreen;

    .line 75
    return-void

    .line 68
    :cond_0
    const v0, 0x7f0b0761

    goto :goto_0
.end method
