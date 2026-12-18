.class public Lcom/android/settings/RestrictionsSettings;
.super Lcom/android/settings/SettingsPreferenceFragment;
.source "RestrictionsSettings.java"

# interfaces
.implements Landroid/preference/Preference$OnPreferenceChangeListener;
.implements Landroid/preference/Preference$OnPreferenceClickListener;


# instance fields
.field private mRestrictionsEnabled:Z

.field private preferences:[Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 29
    invoke-direct {p0}, Lcom/android/settings/SettingsPreferenceFragment;-><init>()V

    .line 47
    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "launchstore_code_required"

    aput-object v1, v0, v3

    const/4 v1, 0x1

    const-string v2, "niap_code_required"

    aput-object v2, v0, v1

    iput-object v0, p0, Lcom/android/settings/RestrictionsSettings;->preferences:[Ljava/lang/String;

    .line 48
    iput-boolean v3, p0, Lcom/android/settings/RestrictionsSettings;->mRestrictionsEnabled:Z

    return-void
.end method

.method private changeRestrictions()V
    .locals 6

    .prologue
    .line 184
    const-string v4, "changePasscode"

    invoke-virtual {p0, v4}, Landroid/preference/PreferenceFragment;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    .line 185
    .local v0, "changePasscodePreference":Landroid/preference/Preference;
    iget-object v4, p0, Lcom/android/settings/RestrictionsSettings;->preferences:[Ljava/lang/String;

    array-length v3, v4

    .line 186
    .local v3, "preferencesSize":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    if-ge v1, v3, :cond_0

    .line 187
    iget-object v4, p0, Lcom/android/settings/RestrictionsSettings;->preferences:[Ljava/lang/String;

    aget-object v4, v4, v1

    invoke-virtual {p0, v4}, Landroid/preference/PreferenceFragment;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v2

    check-cast v2, Lcom/android/settings/WrappingSwitchPreference;

    .line 188
    .local v2, "pref":Lcom/android/settings/WrappingSwitchPreference;
    iget-object v4, p0, Lcom/android/settings/RestrictionsSettings;->preferences:[Ljava/lang/String;

    aget-object v4, v4, v1

    invoke-direct {p0, v4}, Lcom/android/settings/RestrictionsSettings;->getSystemSettingValue(Ljava/lang/String;)Z

    move-result v4

    invoke-virtual {v2, v4}, Landroid/preference/TwoStatePreference;->setChecked(Z)V

    .line 189
    iget-boolean v4, p0, Lcom/android/settings/RestrictionsSettings;->mRestrictionsEnabled:Z

    invoke-virtual {v2, v4}, Landroid/preference/Preference;->setEnabled(Z)V

    .line 190
    invoke-virtual {v2, p0}, Landroid/preference/Preference;->setOnPreferenceChangeListener(Landroid/preference/Preference$OnPreferenceChangeListener;)V

    .line 186
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 194
    .end local v2    # "pref":Lcom/android/settings/WrappingSwitchPreference;
    :cond_0
    iget-boolean v4, p0, Lcom/android/settings/RestrictionsSettings;->mRestrictionsEnabled:Z

    if-eqz v4, :cond_1

    .line 195
    invoke-virtual {v0, p0}, Landroid/preference/Preference;->setOnPreferenceClickListener(Landroid/preference/Preference$OnPreferenceClickListener;)V

    .line 196
    iget-boolean v4, p0, Lcom/android/settings/RestrictionsSettings;->mRestrictionsEnabled:Z

    invoke-virtual {v0, v4}, Landroid/preference/Preference;->setEnabled(Z)V

    .line 202
    :goto_1
    return-void

    .line 198
    :cond_1
    const-string v4, "RestrictionsSettings"

    const-string v5, "Restriction is not enabled"

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 199
    invoke-virtual {p0}, Landroid/preference/PreferenceFragment;->getPreferenceScreen()Landroid/preference/PreferenceScreen;

    move-result-object v4

    invoke-virtual {v4, v0}, Landroid/preference/PreferenceGroup;->removePreference(Landroid/preference/Preference;)Z

    goto :goto_1
.end method

.method private changeSetting(Ljava/lang/String;I)V
    .locals 4
    .param p1, "setting"    # Ljava/lang/String;
    .param p2, "value"    # I

    .prologue
    .line 219
    const-string v1, "RestrictionsSettings"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "changeSetting setting: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " value: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 221
    invoke-virtual {p0}, Lcom/android/settings/SettingsPreferenceFragment;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    invoke-static {v1, p1, p2}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 222
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.RESTRICTIONS_CHANGE"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 223
    .local v0, "intent":Landroid/content/Intent;
    invoke-virtual {v0, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 224
    invoke-virtual {p0}, Landroid/app/Fragment;->getActivity()Landroid/app/Activity;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/ContextWrapper;->sendBroadcast(Landroid/content/Intent;)V

    .line 225
    return-void
.end method

.method private createPreferenceHierarchy()Landroid/preference/PreferenceScreen;
    .locals 4

    .prologue
    .line 96
    invoke-virtual {p0}, Landroid/preference/PreferenceFragment;->getPreferenceScreen()Landroid/preference/PreferenceScreen;

    move-result-object v0

    .line 97
    .local v0, "root":Landroid/preference/PreferenceScreen;
    if-eqz v0, :cond_0

    .line 98
    invoke-virtual {v0}, Landroid/preference/PreferenceGroup;->removeAll()V

    .line 100
    :cond_0
    const v2, 0x7f050021

    invoke-virtual {p0, v2}, Landroid/preference/PreferenceFragment;->addPreferencesFromResource(I)V

    .line 101
    invoke-virtual {p0}, Landroid/preference/PreferenceFragment;->getPreferenceScreen()Landroid/preference/PreferenceScreen;

    move-result-object v0

    .line 104
    const-string v2, "enableRestrictions"

    invoke-virtual {p0, v2}, Landroid/preference/PreferenceFragment;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v1

    check-cast v1, Lcom/android/settings/WrappingSwitchPreference;

    .line 105
    .local v1, "sp":Lcom/android/settings/WrappingSwitchPreference;
    invoke-virtual {v1, p0}, Landroid/preference/Preference;->setOnPreferenceChangeListener(Landroid/preference/Preference$OnPreferenceChangeListener;)V

    .line 106
    iget-boolean v2, p0, Lcom/android/settings/RestrictionsSettings;->mRestrictionsEnabled:Z

    invoke-virtual {v1, v2}, Landroid/preference/TwoStatePreference;->setChecked(Z)V

    .line 110
    invoke-direct {p0}, Lcom/android/settings/RestrictionsSettings;->changeRestrictions()V

    .line 115
    invoke-virtual {p0}, Landroid/app/Fragment;->getActivity()Landroid/app/Activity;

    move-result-object v2

    const v3, 0x7f0b07b1

    invoke-virtual {v2, v3}, Landroid/app/Activity;->setTitle(I)V

    .line 117
    return-object v0
.end method

.method public static getSettingName(Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    .param p0, "key"    # Ljava/lang/String;

    .prologue
    .line 51
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "restrictions_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private getSystemSettingValue(Ljava/lang/String;)Z
    .locals 5
    .param p1, "name"    # Ljava/lang/String;

    .prologue
    const/4 v2, 0x1

    .line 205
    const/4 v1, 0x0

    .line 206
    .local v1, "result":Z
    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_0

    .line 208
    :try_start_0
    invoke-virtual {p0}, Lcom/android/settings/SettingsPreferenceFragment;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    invoke-static {v3, p1}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;)I
    :try_end_0
    .catch Landroid/provider/Settings$SettingNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    move-result v3

    if-ne v3, v2, :cond_1

    move v1, v2

    .line 214
    :cond_0
    :goto_0
    const-string v2, "RestrictionsSettings"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getSystemSettingValue name: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " result: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 215
    return v1

    .line 208
    :cond_1
    const/4 v1, 0x0

    goto :goto_0

    .line 210
    :catch_0
    move-exception v0

    .line 211
    .local v0, "e":Landroid/provider/Settings$SettingNotFoundException;
    const-string v2, "RestrictionsSettings"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getSystemSettingValue: name: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " Exception: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0
.end method


# virtual methods
.method public onActivityResult(IILandroid/content/Intent;)V
    .locals 11
    .param p1, "requestCode"    # I
    .param p2, "resultCode"    # I
    .param p3, "data"    # Landroid/content/Intent;

    .prologue
    const/4 v10, 0x2

    const/4 v6, 0x0

    const/4 v5, 0x1

    .line 140
    iget-boolean v7, p0, Lcom/android/settings/RestrictionsSettings;->mRestrictionsEnabled:Z

    const-string v8, "enableRestrictions"

    invoke-static {v8}, Lcom/android/settings/RestrictionsSettings;->getSettingName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-direct {p0, v8}, Lcom/android/settings/RestrictionsSettings;->getSystemSettingValue(Ljava/lang/String;)Z

    move-result v8

    if-eq v7, v8, :cond_2

    move v2, v5

    .line 141
    .local v2, "restrictionsChanged":Z
    :goto_0
    const-string v7, "reason"

    invoke-virtual {p3, v7}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 143
    .local v1, "reason":Ljava/lang/String;
    const-string v7, "RestrictionsSettings"

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "onActivityResult requestCode = "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " resultCode = "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " reason: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 145
    if-eq p1, v5, :cond_0

    if-ne p1, v10, :cond_8

    .line 147
    :cond_0
    const/4 v7, -0x1

    if-ne p2, v7, :cond_4

    .line 155
    if-eqz v2, :cond_1

    .line 156
    iget-boolean v7, p0, Lcom/android/settings/RestrictionsSettings;->mRestrictionsEnabled:Z

    if-eqz v7, :cond_3

    move v4, v5

    .line 157
    .local v4, "value":I
    :goto_1
    const-string v5, "enableRestrictions"

    invoke-virtual {p0, v5}, Landroid/preference/PreferenceFragment;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v3

    check-cast v3, Lcom/android/settings/WrappingSwitchPreference;

    .line 158
    .local v3, "sp":Lcom/android/settings/WrappingSwitchPreference;
    invoke-virtual {p0}, Lcom/android/settings/SettingsPreferenceFragment;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v5

    invoke-virtual {v3}, Landroid/preference/Preference;->getKey()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/android/settings/RestrictionsSettings;->getSettingName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6, v4}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 159
    const-string v5, "launchstore_code_required"

    invoke-direct {p0, v5, v4}, Lcom/android/settings/RestrictionsSettings;->changeSetting(Ljava/lang/String;I)V

    .line 160
    const-string v5, "niap_code_required"

    invoke-direct {p0, v5, v4}, Lcom/android/settings/RestrictionsSettings;->changeSetting(Ljava/lang/String;I)V

    .line 177
    .end local v3    # "sp":Lcom/android/settings/WrappingSwitchPreference;
    .end local v4    # "value":I
    :cond_1
    :goto_2
    invoke-direct {p0}, Lcom/android/settings/RestrictionsSettings;->createPreferenceHierarchy()Landroid/preference/PreferenceScreen;

    .line 181
    :goto_3
    return-void

    .end local v1    # "reason":Ljava/lang/String;
    .end local v2    # "restrictionsChanged":Z
    :cond_2
    move v2, v6

    .line 140
    goto :goto_0

    .restart local v1    # "reason":Ljava/lang/String;
    .restart local v2    # "restrictionsChanged":Z
    :cond_3
    move v4, v6

    .line 156
    goto :goto_1

    .line 166
    :cond_4
    if-eqz v1, :cond_5

    const-string v7, "nopin"

    invoke-virtual {v1, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_5

    move v0, v5

    .line 167
    .local v0, "nopin":Z
    :goto_4
    const-string v7, "RestrictionsSettings"

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Restrictions changed: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " nopin: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 168
    if-ne p1, v5, :cond_6

    if-nez v0, :cond_6

    .line 169
    const-string v5, "RestrictionsSettings"

    const-string v6, "Invalid PIN. So exit"

    invoke-static {v5, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 170
    invoke-virtual {p0}, Lcom/android/settings/SettingsPreferenceFragment;->finish()V

    goto :goto_3

    .end local v0    # "nopin":Z
    :cond_5
    move v0, v6

    .line 166
    goto :goto_4

    .line 173
    .restart local v0    # "nopin":Z
    :cond_6
    if-ne p1, v10, :cond_1

    if-eqz v2, :cond_1

    .line 174
    iget-boolean v7, p0, Lcom/android/settings/RestrictionsSettings;->mRestrictionsEnabled:Z

    if-nez v7, :cond_7

    :goto_5
    iput-boolean v5, p0, Lcom/android/settings/RestrictionsSettings;->mRestrictionsEnabled:Z

    goto :goto_2

    :cond_7
    move v5, v6

    goto :goto_5

    .line 180
    .end local v0    # "nopin":Z
    :cond_8
    const-string v5, "RestrictionsSettings"

    const-string v6, "onActivityResult: received invalid request code"

    invoke-static {v5, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_3
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 3
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    .line 123
    const-string v1, "enableRestrictions"

    invoke-static {v1}, Lcom/android/settings/RestrictionsSettings;->getSettingName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/settings/RestrictionsSettings;->getSystemSettingValue(Ljava/lang/String;)Z

    move-result v1

    iput-boolean v1, p0, Lcom/android/settings/RestrictionsSettings;->mRestrictionsEnabled:Z

    .line 124
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.nokia.parentalcontrolpincode.PINCHECK"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 125
    .local v0, "intent":Landroid/content/Intent;
    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/android/settings/SettingsPreferenceFragment;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->resolveActivity(Landroid/content/pm/PackageManager;)Landroid/content/ComponentName;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 126
    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Landroid/app/Fragment;->startActivityForResult(Landroid/content/Intent;I)V

    .line 131
    :goto_0
    invoke-super {p0, p1}, Lcom/android/settings/SettingsPreferenceFragment;->onCreate(Landroid/os/Bundle;)V

    .line 132
    return-void

    .line 128
    :cond_0
    const-string v1, "RestrictionsSettings"

    const-string v2, "No package to handle intent"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 129
    invoke-virtual {p0}, Lcom/android/settings/SettingsPreferenceFragment;->finish()V

    goto :goto_0
.end method

.method public onPreferenceChange(Landroid/preference/Preference;Ljava/lang/Object;)Z
    .locals 8
    .param p1, "pref"    # Landroid/preference/Preference;
    .param p2, "prefValue"    # Ljava/lang/Object;

    .prologue
    const/4 v5, 0x0

    const/4 v4, 0x1

    .line 56
    const/4 v2, 0x1

    .line 57
    .local v2, "result":Z
    instance-of v6, p1, Landroid/preference/SwitchPreference;

    if-eqz v6, :cond_6

    move-object v3, p1

    .line 58
    check-cast v3, Landroid/preference/SwitchPreference;

    .line 60
    .local v3, "sp":Landroid/preference/SwitchPreference;
    invoke-virtual {v3}, Landroid/preference/Preference;->getKey()Ljava/lang/String;

    move-result-object v6

    const-string v7, "enableRestrictions"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    .line 61
    check-cast p2, Ljava/lang/Boolean;

    .end local p2    # "prefValue":Ljava/lang/Object;
    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    iput-boolean v5, p0, Lcom/android/settings/RestrictionsSettings;->mRestrictionsEnabled:Z

    .line 63
    const-string v0, "com.nokia.parentalcontrolpincode.PINCHECK"

    .line 65
    .local v0, "action":Ljava/lang/String;
    iget-boolean v5, p0, Lcom/android/settings/RestrictionsSettings;->mRestrictionsEnabled:Z

    if-eqz v5, :cond_0

    .line 66
    new-instance v1, Landroid/content/Intent;

    const-string v4, "com.nokia.parentalcontrolpincode.PINSET"

    invoke-direct {v1, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 71
    .local v1, "intent":Landroid/content/Intent;
    :goto_0
    const/4 v4, 0x2

    invoke-virtual {p0, v1, v4}, Landroid/app/Fragment;->startActivityForResult(Landroid/content/Intent;I)V

    .line 72
    const/4 v2, 0x0

    .line 81
    .end local v0    # "action":Ljava/lang/String;
    .end local v1    # "intent":Landroid/content/Intent;
    .end local v3    # "sp":Landroid/preference/SwitchPreference;
    :goto_1
    return v2

    .line 68
    .restart local v0    # "action":Ljava/lang/String;
    .restart local v3    # "sp":Landroid/preference/SwitchPreference;
    :cond_0
    new-instance v1, Landroid/content/Intent;

    const-string v5, "com.nokia.parentalcontrolpincode.PINCHECK"

    invoke-direct {v1, v5}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 69
    .restart local v1    # "intent":Landroid/content/Intent;
    const-string v5, "restrictionDisabled"

    invoke-virtual {v1, v5, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    goto :goto_0

    .line 73
    .end local v0    # "action":Ljava/lang/String;
    .end local v1    # "intent":Landroid/content/Intent;
    .restart local p2    # "prefValue":Ljava/lang/Object;
    :cond_1
    invoke-virtual {v3}, Landroid/preference/Preference;->getKey()Ljava/lang/String;

    move-result-object v6

    const-string v7, "launchstore_code_required"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_3

    .line 74
    const-string v6, "launchstore_code_required"

    check-cast p2, Ljava/lang/Boolean;

    .end local p2    # "prefValue":Ljava/lang/Object;
    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v7

    if-eqz v7, :cond_2

    :goto_2
    invoke-direct {p0, v6, v4}, Lcom/android/settings/RestrictionsSettings;->changeSetting(Ljava/lang/String;I)V

    goto :goto_1

    :cond_2
    move v4, v5

    goto :goto_2

    .line 75
    .restart local p2    # "prefValue":Ljava/lang/Object;
    :cond_3
    invoke-virtual {v3}, Landroid/preference/Preference;->getKey()Ljava/lang/String;

    move-result-object v6

    const-string v7, "niap_code_required"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_5

    .line 76
    const-string v6, "niap_code_required"

    check-cast p2, Ljava/lang/Boolean;

    .end local p2    # "prefValue":Ljava/lang/Object;
    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v7

    if-eqz v7, :cond_4

    :goto_3
    invoke-direct {p0, v6, v4}, Lcom/android/settings/RestrictionsSettings;->changeSetting(Ljava/lang/String;I)V

    goto :goto_1

    :cond_4
    move v4, v5

    goto :goto_3

    .line 78
    .restart local p2    # "prefValue":Ljava/lang/Object;
    :cond_5
    const/4 v2, 0x0

    goto :goto_1

    .line 80
    .end local v3    # "sp":Landroid/preference/SwitchPreference;
    :cond_6
    const/4 v2, 0x0

    goto :goto_1
.end method

.method public onPreferenceClick(Landroid/preference/Preference;)Z
    .locals 3
    .param p1, "preference"    # Landroid/preference/Preference;

    .prologue
    .line 86
    const/4 v1, 0x0

    .line 87
    .local v1, "result":Z
    const-string v2, "changePasscode"

    invoke-virtual {p0, v2}, Landroid/preference/PreferenceFragment;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v2

    if-ne p1, v2, :cond_0

    .line 88
    new-instance v0, Landroid/content/Intent;

    const-string v2, "com.nokia.parentalcontrolpincode.PINRESET"

    invoke-direct {v0, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 89
    .local v0, "intent":Landroid/content/Intent;
    const/4 v2, 0x2

    invoke-virtual {p0, v0, v2}, Landroid/app/Fragment;->startActivityForResult(Landroid/content/Intent;I)V

    .line 90
    const/4 v1, 0x1

    .line 92
    .end local v0    # "intent":Landroid/content/Intent;
    :cond_0
    return v1
.end method
