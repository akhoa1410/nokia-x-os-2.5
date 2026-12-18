.class public Lcom/android/settings/FastlaneSettings;
.super Lcom/android/settings/SettingsPreferenceFragment;
.source "FastlaneSettings.java"

# interfaces
.implements Landroid/preference/Preference$OnPreferenceChangeListener;


# instance fields
.field private mApplicationPreference:Landroid/preference/Preference;

.field private mInSubActivity:Z

.field private mKillIfHidden:Z

.field private mNotificationPreference:Landroid/preference/Preference;


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 29
    invoke-direct {p0}, Lcom/android/settings/SettingsPreferenceFragment;-><init>()V

    return-void
.end method

.method private createPreferenceHierarchy()Landroid/preference/PreferenceScreen;
    .locals 8

    .prologue
    const/4 v6, 0x0

    const/4 v5, 0x1

    .line 119
    invoke-virtual {p0}, Landroid/preference/PreferenceFragment;->getPreferenceScreen()Landroid/preference/PreferenceScreen;

    move-result-object v2

    .line 120
    .local v2, "root":Landroid/preference/PreferenceScreen;
    if-eqz v2, :cond_0

    .line 121
    invoke-virtual {v2}, Landroid/preference/PreferenceGroup;->removeAll()V

    .line 124
    :cond_0
    const v4, 0x7f050015

    invoke-virtual {p0, v4}, Landroid/preference/PreferenceFragment;->addPreferencesFromResource(I)V

    .line 125
    invoke-virtual {p0}, Landroid/preference/PreferenceFragment;->getPreferenceScreen()Landroid/preference/PreferenceScreen;

    move-result-object v2

    .line 127
    const/4 v1, 0x1

    .line 129
    .local v1, "ischeck":I
    const-string v4, "show_notifications"

    invoke-virtual {p0, v4}, Landroid/preference/PreferenceFragment;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v3

    check-cast v3, Lcom/android/settings/WrappingSwitchPreference;

    .line 130
    .local v3, "sp":Lcom/android/settings/WrappingSwitchPreference;
    invoke-virtual {v3, p0}, Landroid/preference/Preference;->setOnPreferenceChangeListener(Landroid/preference/Preference$OnPreferenceChangeListener;)V

    .line 133
    :try_start_0
    invoke-virtual {p0}, Lcom/android/settings/SettingsPreferenceFragment;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    const-string v7, "show_notifications"

    invoke-direct {p0, v7}, Lcom/android/settings/FastlaneSettings;->getSettingName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v4, v7}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;)I
    :try_end_0
    .catch Landroid/provider/Settings$SettingNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    move-result v1

    .line 139
    :goto_0
    if-ne v1, v5, :cond_1

    move v4, v5

    :goto_1
    invoke-virtual {v3, v4}, Landroid/preference/TwoStatePreference;->setChecked(Z)V

    .line 141
    const-string v4, "notification"

    invoke-virtual {p0, v4}, Landroid/preference/PreferenceFragment;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v4

    iput-object v4, p0, Lcom/android/settings/FastlaneSettings;->mNotificationPreference:Landroid/preference/Preference;

    .line 142
    iget-object v4, p0, Lcom/android/settings/FastlaneSettings;->mNotificationPreference:Landroid/preference/Preference;

    invoke-virtual {v4, p0}, Landroid/preference/Preference;->setOnPreferenceChangeListener(Landroid/preference/Preference$OnPreferenceChangeListener;)V

    .line 143
    iget-object v7, p0, Lcom/android/settings/FastlaneSettings;->mNotificationPreference:Landroid/preference/Preference;

    if-ne v1, v5, :cond_2

    move v4, v5

    :goto_2
    invoke-virtual {v7, v4}, Landroid/preference/Preference;->setEnabled(Z)V

    .line 145
    const-string v4, "show_apps"

    invoke-virtual {p0, v4}, Landroid/preference/PreferenceFragment;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v3

    .end local v3    # "sp":Lcom/android/settings/WrappingSwitchPreference;
    check-cast v3, Lcom/android/settings/WrappingSwitchPreference;

    .line 146
    .restart local v3    # "sp":Lcom/android/settings/WrappingSwitchPreference;
    invoke-virtual {v3, p0}, Landroid/preference/Preference;->setOnPreferenceChangeListener(Landroid/preference/Preference$OnPreferenceChangeListener;)V

    .line 149
    :try_start_1
    invoke-virtual {p0}, Lcom/android/settings/SettingsPreferenceFragment;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    const-string v7, "show_apps"

    invoke-direct {p0, v7}, Lcom/android/settings/FastlaneSettings;->getSettingName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v4, v7}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;)I
    :try_end_1
    .catch Landroid/provider/Settings$SettingNotFoundException; {:try_start_1 .. :try_end_1} :catch_1

    move-result v1

    .line 154
    :goto_3
    if-ne v1, v5, :cond_3

    move v4, v5

    :goto_4
    invoke-virtual {v3, v4}, Landroid/preference/TwoStatePreference;->setChecked(Z)V

    .line 156
    const-string v4, "apps"

    invoke-virtual {p0, v4}, Landroid/preference/PreferenceFragment;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v4

    iput-object v4, p0, Lcom/android/settings/FastlaneSettings;->mApplicationPreference:Landroid/preference/Preference;

    .line 157
    iget-object v4, p0, Lcom/android/settings/FastlaneSettings;->mApplicationPreference:Landroid/preference/Preference;

    invoke-virtual {v4, p0}, Landroid/preference/Preference;->setOnPreferenceChangeListener(Landroid/preference/Preference$OnPreferenceChangeListener;)V

    .line 158
    iget-object v4, p0, Lcom/android/settings/FastlaneSettings;->mApplicationPreference:Landroid/preference/Preference;

    if-ne v1, v5, :cond_4

    :goto_5
    invoke-virtual {v4, v5}, Landroid/preference/Preference;->setEnabled(Z)V

    .line 160
    return-object v2

    .line 135
    :catch_0
    move-exception v0

    .line 136
    .local v0, "e1":Landroid/provider/Settings$SettingNotFoundException;
    invoke-virtual {p0}, Lcom/android/settings/SettingsPreferenceFragment;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    const-string v7, "show_notifications"

    invoke-direct {p0, v7}, Lcom/android/settings/FastlaneSettings;->getSettingName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v4, v7, v1}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    goto :goto_0

    .end local v0    # "e1":Landroid/provider/Settings$SettingNotFoundException;
    :cond_1
    move v4, v6

    .line 139
    goto :goto_1

    :cond_2
    move v4, v6

    .line 143
    goto :goto_2

    .line 150
    :catch_1
    move-exception v0

    .line 151
    .restart local v0    # "e1":Landroid/provider/Settings$SettingNotFoundException;
    const/4 v1, 0x1

    .line 152
    invoke-virtual {p0}, Lcom/android/settings/SettingsPreferenceFragment;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    const-string v7, "show_apps"

    invoke-direct {p0, v7}, Lcom/android/settings/FastlaneSettings;->getSettingName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v4, v7, v1}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    goto :goto_3

    .end local v0    # "e1":Landroid/provider/Settings$SettingNotFoundException;
    :cond_3
    move v4, v6

    .line 154
    goto :goto_4

    :cond_4
    move v5, v6

    .line 158
    goto :goto_5
.end method

.method private deleteAllOngoingFastlaneItems()V
    .locals 6

    .prologue
    .line 63
    invoke-virtual {p0}, Lcom/android/settings/SettingsPreferenceFragment;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    sget-object v1, Lcom/nokia/fastlane/FastlaneContract;->CONTENT_URI:Landroid/net/Uri;

    const-string v2, "category=?"

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/String;

    const/4 v4, 0x0

    const/4 v5, 0x3

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Integer;->toString()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v3, v4

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/ContentResolver;->delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I

    .line 67
    return-void
.end method

.method private getSettingName(Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    .param p1, "key"    # Ljava/lang/String;

    .prologue
    .line 51
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "fastlane_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public onActivityCreated(Landroid/os/Bundle;)V
    .locals 3
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    .line 56
    invoke-super {p0, p1}, Lcom/android/settings/SettingsPreferenceFragment;->onActivityCreated(Landroid/os/Bundle;)V

    .line 58
    invoke-virtual {p0}, Landroid/app/Fragment;->getActivity()Landroid/app/Activity;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    .line 59
    .local v0, "intent":Landroid/content/Intent;
    const-string v1, "kill_if_hidden"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, p0, Lcom/android/settings/FastlaneSettings;->mKillIfHidden:Z

    .line 60
    return-void
.end method

.method public onActivityResult(IILandroid/content/Intent;)V
    .locals 1
    .param p1, "requestCode"    # I
    .param p2, "resultCode"    # I
    .param p3, "data"    # Landroid/content/Intent;

    .prologue
    .line 111
    invoke-super {p0, p1, p2, p3}, Landroid/preference/PreferenceFragment;->onActivityResult(IILandroid/content/Intent;)V

    .line 112
    const/4 v0, -0x1

    if-ne p2, v0, :cond_0

    .line 114
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/settings/FastlaneSettings;->mInSubActivity:Z

    .line 116
    :cond_0
    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 2
    .param p1, "inflater"    # Landroid/view/LayoutInflater;
    .param p2, "container"    # Landroid/view/ViewGroup;
    .param p3, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    .line 188
    invoke-super {p0, p1, p2, p3}, Landroid/preference/PreferenceFragment;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;

    move-result-object v0

    .line 189
    .local v0, "view":Landroid/view/View;
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/view/View;->setFocusableInTouchMode(Z)V

    .line 190
    new-instance v1, Lcom/android/settings/FastlaneSettings$1;

    invoke-direct {v1, p0}, Lcom/android/settings/FastlaneSettings$1;-><init>(Lcom/android/settings/FastlaneSettings;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    .line 206
    return-object v0
.end method

.method public onPreferenceChange(Landroid/preference/Preference;Ljava/lang/Object;)Z
    .locals 7
    .param p1, "preference"    # Landroid/preference/Preference;
    .param p2, "newValue"    # Ljava/lang/Object;

    .prologue
    const/4 v3, 0x1

    const/4 v4, 0x0

    .line 71
    instance-of v2, p1, Landroid/preference/SwitchPreference;

    if-eqz v2, :cond_2

    move-object v1, p1

    .line 72
    check-cast v1, Landroid/preference/SwitchPreference;

    .line 73
    .local v1, "sp":Landroid/preference/SwitchPreference;
    invoke-virtual {v1}, Landroid/preference/Preference;->getKey()Ljava/lang/String;

    move-result-object v0

    .line 74
    .local v0, "key":Ljava/lang/String;
    invoke-virtual {p0}, Lcom/android/settings/SettingsPreferenceFragment;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v5

    invoke-direct {p0, v0}, Lcom/android/settings/FastlaneSettings;->getSettingName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    move-object v2, p2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-eqz v2, :cond_1

    move v2, v3

    :goto_0
    invoke-static {v5, v6, v2}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 76
    invoke-direct {p0}, Lcom/android/settings/FastlaneSettings;->createPreferenceHierarchy()Landroid/preference/PreferenceScreen;

    .line 77
    const-string v2, "show_notifications"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    check-cast p2, Ljava/lang/Boolean;

    .end local p2    # "newValue":Ljava/lang/Object;
    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-nez v2, :cond_0

    .line 78
    invoke-direct {p0}, Lcom/android/settings/FastlaneSettings;->deleteAllOngoingFastlaneItems()V

    .line 82
    .end local v0    # "key":Ljava/lang/String;
    .end local v1    # "sp":Landroid/preference/SwitchPreference;
    :cond_0
    :goto_1
    return v3

    .restart local v0    # "key":Ljava/lang/String;
    .restart local v1    # "sp":Landroid/preference/SwitchPreference;
    .restart local p2    # "newValue":Ljava/lang/Object;
    :cond_1
    move v2, v4

    .line 74
    goto :goto_0

    .end local v0    # "key":Ljava/lang/String;
    .end local v1    # "sp":Landroid/preference/SwitchPreference;
    :cond_2
    move v3, v4

    .line 82
    goto :goto_1
.end method

.method public onPreferenceTreeClick(Landroid/preference/PreferenceScreen;Landroid/preference/Preference;)Z
    .locals 6

    .prologue
    const/high16 v5, 0x40000000    # 2.0f

    const/4 v4, 0x1

    const/4 v0, 0x0

    .line 87
    iget-object v1, p0, Lcom/android/settings/FastlaneSettings;->mNotificationPreference:Landroid/preference/Preference;

    if-ne p2, v1, :cond_1

    .line 88
    new-instance v1, Landroid/content/Intent;

    invoke-virtual {p0}, Landroid/app/Fragment;->getActivity()Landroid/app/Activity;

    move-result-object v2

    const-class v3, Lcom/android/settings/FastlaneSettingsActivity;

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 89
    const-string v2, "notification"

    invoke-virtual {v1, v2, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 90
    iget-boolean v2, p0, Lcom/android/settings/FastlaneSettings;->mKillIfHidden:Z

    if-eqz v2, :cond_0

    .line 91
    invoke-virtual {v1, v5}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 93
    :cond_0
    iput-boolean v4, p0, Lcom/android/settings/FastlaneSettings;->mInSubActivity:Z

    .line 94
    invoke-virtual {p0, v1, v0}, Landroid/app/Fragment;->startActivityForResult(Landroid/content/Intent;I)V

    .line 106
    :goto_0
    return v0

    .line 96
    :cond_1
    iget-object v1, p0, Lcom/android/settings/FastlaneSettings;->mApplicationPreference:Landroid/preference/Preference;

    if-ne p2, v1, :cond_3

    .line 97
    new-instance v1, Landroid/content/Intent;

    invoke-virtual {p0}, Landroid/app/Fragment;->getActivity()Landroid/app/Activity;

    move-result-object v2

    const-class v3, Lcom/android/settings/FastlaneSettingsActivity;

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 98
    const-string v2, "notification"

    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 99
    iget-boolean v2, p0, Lcom/android/settings/FastlaneSettings;->mKillIfHidden:Z

    if-eqz v2, :cond_2

    .line 100
    invoke-virtual {v1, v5}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 102
    :cond_2
    iput-boolean v4, p0, Lcom/android/settings/FastlaneSettings;->mInSubActivity:Z

    .line 103
    invoke-virtual {p0, v1, v0}, Landroid/app/Fragment;->startActivityForResult(Landroid/content/Intent;I)V

    goto :goto_0

    .line 106
    :cond_3
    invoke-super {p0, p1, p2}, Landroid/preference/PreferenceFragment;->onPreferenceTreeClick(Landroid/preference/PreferenceScreen;Landroid/preference/Preference;)Z

    move-result v0

    goto :goto_0
.end method

.method public onResume()V
    .locals 0

    .prologue
    .line 165
    invoke-super {p0}, Landroid/app/Fragment;->onResume()V

    .line 166
    invoke-direct {p0}, Lcom/android/settings/FastlaneSettings;->createPreferenceHierarchy()Landroid/preference/PreferenceScreen;

    .line 167
    return-void
.end method

.method public onStart()V
    .locals 1

    .prologue
    .line 171
    invoke-super {p0}, Landroid/preference/PreferenceFragment;->onStart()V

    .line 172
    iget-boolean v0, p0, Lcom/android/settings/FastlaneSettings;->mKillIfHidden:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/android/settings/FastlaneSettings;->mInSubActivity:Z

    if-eqz v0, :cond_0

    .line 174
    invoke-virtual {p0}, Landroid/app/Fragment;->getActivity()Landroid/app/Activity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Activity;->finish()V

    .line 176
    :cond_0
    return-void
.end method

.method public onStop()V
    .locals 1

    .prologue
    .line 180
    invoke-super {p0}, Landroid/preference/PreferenceFragment;->onStop()V

    .line 181
    iget-boolean v0, p0, Lcom/android/settings/FastlaneSettings;->mKillIfHidden:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/android/settings/FastlaneSettings;->mInSubActivity:Z

    if-nez v0, :cond_0

    .line 182
    invoke-virtual {p0}, Landroid/app/Fragment;->getActivity()Landroid/app/Activity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Activity;->finish()V

    .line 184
    :cond_0
    return-void
.end method
