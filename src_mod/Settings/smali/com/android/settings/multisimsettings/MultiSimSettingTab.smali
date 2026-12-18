.class public Lcom/android/settings/multisimsettings/MultiSimSettingTab;
.super Landroid/app/TabActivity;
.source "MultiSimSettingTab.java"


# instance fields
.field private mBroadcastReceiver:Landroid/content/BroadcastReceiver;

.field private mIntent:Landroid/content/Intent;

.field private tabIcons:[I

.field private tabSpecTags:[Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 3

    .prologue
    const/4 v1, 0x2

    .line 59
    invoke-direct {p0}, Landroid/app/TabActivity;-><init>()V

    .line 65
    new-array v0, v1, [I

    fill-array-data v0, :array_0

    iput-object v0, p0, Lcom/android/settings/multisimsettings/MultiSimSettingTab;->tabIcons:[I

    .line 69
    new-array v0, v1, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "sub1"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "sub2"

    aput-object v2, v0, v1

    iput-object v0, p0, Lcom/android/settings/multisimsettings/MultiSimSettingTab;->tabSpecTags:[Ljava/lang/String;

    .line 75
    new-instance v0, Lcom/android/settings/multisimsettings/MultiSimSettingTab$1;

    invoke-direct {v0, p0}, Lcom/android/settings/multisimsettings/MultiSimSettingTab$1;-><init>(Lcom/android/settings/multisimsettings/MultiSimSettingTab;)V

    iput-object v0, p0, Lcom/android/settings/multisimsettings/MultiSimSettingTab;->mBroadcastReceiver:Landroid/content/BroadcastReceiver;

    return-void

    .line 65
    nop

    :array_0
    .array-data 4
        0x7f0200b9
        0x7f0200ba
    .end array-data
.end method

.method static synthetic access$000(Lcom/android/settings/multisimsettings/MultiSimSettingTab;I)V
    .locals 0
    .param p0, "x0"    # Lcom/android/settings/multisimsettings/MultiSimSettingTab;
    .param p1, "x1"    # I

    .prologue
    .line 59
    invoke-direct {p0, p1}, Lcom/android/settings/multisimsettings/MultiSimSettingTab;->handleSimNameChanged(I)V

    return-void
.end method

.method private getMultiSimName(I)Ljava/lang/String;
    .locals 2
    .param p1, "subscription"    # I

    .prologue
    .line 157
    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    sget-object v1, Landroid/provider/Settings$System;->MULTI_SIM_NAME:[Ljava/lang/String;

    aget-object v1, v1, p1

    invoke-static {v0, v1}, Landroid/provider/Settings$System;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private handleSimNameChanged(I)V
    .locals 4
    .param p1, "subscription"    # I

    .prologue
    .line 163
    const-string v1, "MultiSimSettingWidget"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "sim name changed on sub"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 164
    invoke-virtual {p0}, Landroid/app/TabActivity;->getTabHost()Landroid/widget/TabHost;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/TabHost;->getTabWidget()Landroid/widget/TabWidget;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    const v2, 0x1020016

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 166
    .local v0, "simName":Landroid/widget/TextView;
    invoke-direct {p0, p1}, Lcom/android/settings/multisimsettings/MultiSimSettingTab;->getMultiSimName(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 167
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setAllCaps(Z)V

    .line 168
    return-void
.end method

.method private static log(Ljava/lang/String;)V
    .locals 1
    .param p0, "msg"    # Ljava/lang/String;

    .prologue
    .line 153
    const-string v0, "MultiSimSettingWidget"

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 154
    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 14
    .param p1, "icicle"    # Landroid/os/Bundle;

    .prologue
    .line 98
    invoke-super {p0, p1}, Landroid/app/ActivityGroup;->onCreate(Landroid/os/Bundle;)V

    .line 100
    const-string v11, "Creating activity"

    invoke-static {v11}, Lcom/android/settings/multisimsettings/MultiSimSettingTab;->log(Ljava/lang/String;)V

    .line 101
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v11

    iput-object v11, p0, Lcom/android/settings/multisimsettings/MultiSimSettingTab;->mIntent:Landroid/content/Intent;

    .line 102
    iget-object v11, p0, Lcom/android/settings/multisimsettings/MultiSimSettingTab;->mIntent:Landroid/content/Intent;

    const-string v12, "Title"

    invoke-virtual {v11, v12}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 103
    .local v10, "title":Ljava/lang/String;
    invoke-static {v10}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v11

    if-eqz v11, :cond_0

    const v11, 0x7f0b0781

    invoke-virtual {p0, v11}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v10

    .end local v10    # "title":Ljava/lang/String;
    :cond_0
    invoke-virtual {p0, v10}, Landroid/app/Activity;->setTitle(Ljava/lang/CharSequence;)V

    .line 105
    const v11, 0x7f04004d

    invoke-virtual {p0, v11}, Landroid/app/Activity;->setContentView(I)V

    .line 107
    invoke-virtual {p0}, Landroid/view/ContextThemeWrapper;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    .line 109
    .local v4, "res":Landroid/content/res/Resources;
    invoke-virtual {p0}, Landroid/app/TabActivity;->getTabHost()Landroid/widget/TabHost;

    move-result-object v7

    .line 115
    .local v7, "tabHost":Landroid/widget/TabHost;
    const-string v11, "phone_msim"

    invoke-virtual {p0, v11}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/telephony/MSimTelephonyManager;

    .line 117
    .local v8, "telephonyManager":Landroid/telephony/MSimTelephonyManager;
    if-nez v8, :cond_1

    .line 150
    :goto_0
    return-void

    .line 119
    :cond_1
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_1
    invoke-virtual {v8}, Landroid/telephony/MSimTelephonyManager;->getPhoneCount()I

    move-result v11

    if-ge v1, v11, :cond_4

    .line 120
    iget-object v11, p0, Lcom/android/settings/multisimsettings/MultiSimSettingTab;->mIntent:Landroid/content/Intent;

    const-string v12, "PACKAGE"

    invoke-virtual {v11, v12}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 121
    .local v3, "packageName":Ljava/lang/String;
    iget-object v11, p0, Lcom/android/settings/multisimsettings/MultiSimSettingTab;->mIntent:Landroid/content/Intent;

    const-string v12, "TARGET_CLASS"

    invoke-virtual {v11, v12}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 124
    .local v0, "className":Ljava/lang/String;
    if-nez v3, :cond_2

    .line 125
    const-string v3, "com.android.settings"

    .line 126
    :cond_2
    if-nez v0, :cond_3

    .line 127
    const-string v0, "com.android.settings.multisimsettings.MultiSimConfiguration"

    .line 129
    :cond_3
    new-instance v11, Landroid/content/Intent;

    invoke-direct {v11}, Landroid/content/Intent;-><init>()V

    invoke-virtual {v11, v3, v0}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v11

    iget-object v12, p0, Lcom/android/settings/multisimsettings/MultiSimSettingTab;->mIntent:Landroid/content/Intent;

    invoke-virtual {v12}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v11

    const-string v12, "subscription"

    invoke-virtual {v11, v12, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object v2

    .line 132
    .local v2, "intent":Landroid/content/Intent;
    iget-object v11, p0, Lcom/android/settings/multisimsettings/MultiSimSettingTab;->tabSpecTags:[Ljava/lang/String;

    aget-object v11, v11, v1

    invoke-virtual {v7, v11}, Landroid/widget/TabHost;->newTabSpec(Ljava/lang/String;)Landroid/widget/TabHost$TabSpec;

    move-result-object v11

    invoke-direct {p0, v1}, Lcom/android/settings/multisimsettings/MultiSimSettingTab;->getMultiSimName(I)Ljava/lang/String;

    move-result-object v12

    iget-object v13, p0, Lcom/android/settings/multisimsettings/MultiSimSettingTab;->tabIcons:[I

    aget v13, v13, v1

    invoke-virtual {v4, v13}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v13

    invoke-virtual {v11, v12, v13}, Landroid/widget/TabHost$TabSpec;->setIndicator(Ljava/lang/CharSequence;Landroid/graphics/drawable/Drawable;)Landroid/widget/TabHost$TabSpec;

    move-result-object v11

    invoke-virtual {v11, v2}, Landroid/widget/TabHost$TabSpec;->setContent(Landroid/content/Intent;)Landroid/widget/TabHost$TabSpec;

    move-result-object v6

    .line 136
    .local v6, "spec":Landroid/widget/TabHost$TabSpec;
    invoke-virtual {v7, v6}, Landroid/widget/TabHost;->addTab(Landroid/widget/TabHost$TabSpec;)V

    .line 137
    invoke-virtual {p0}, Landroid/app/TabActivity;->getTabHost()Landroid/widget/TabHost;

    move-result-object v11

    invoke-virtual {v11}, Landroid/widget/TabHost;->getTabWidget()Landroid/widget/TabWidget;

    move-result-object v11

    invoke-virtual {v11, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v11

    const v12, 0x1020016

    invoke-virtual {v11, v12}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v9

    check-cast v9, Landroid/widget/TextView;

    .line 139
    .local v9, "tempsimName":Landroid/widget/TextView;
    const/4 v11, 0x0

    invoke-virtual {v9, v11}, Landroid/widget/TextView;->setAllCaps(Z)V

    .line 140
    const/4 v11, 0x2

    const/high16 v12, 0x41900000    # 18.0f

    invoke-virtual {v9, v11, v12}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 119
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 142
    .end local v0    # "className":Ljava/lang/String;
    .end local v2    # "intent":Landroid/content/Intent;
    .end local v3    # "packageName":Ljava/lang/String;
    .end local v6    # "spec":Landroid/widget/TabHost$TabSpec;
    .end local v9    # "tempsimName":Landroid/widget/TextView;
    :cond_4
    const/4 v11, 0x0

    invoke-virtual {v8, v11}, Landroid/telephony/MSimTelephonyManager;->hasIccCard(I)Z

    move-result v11

    if-nez v11, :cond_5

    invoke-virtual {v8}, Landroid/telephony/MSimTelephonyManager;->getPhoneCount()I

    move-result v11

    const/4 v12, 0x2

    if-lt v11, v12, :cond_5

    const/4 v11, 0x1

    invoke-virtual {v8, v11}, Landroid/telephony/MSimTelephonyManager;->hasIccCard(I)Z

    move-result v11

    if-nez v11, :cond_6

    :cond_5
    const/4 v5, 0x1

    .line 146
    .local v5, "setSub1TabActive":Z
    :goto_2
    iget-object v12, p0, Lcom/android/settings/multisimsettings/MultiSimSettingTab;->mIntent:Landroid/content/Intent;

    const-string v13, "subscription"

    if-eqz v5, :cond_7

    const/4 v11, 0x0

    :goto_3
    invoke-virtual {v12, v13, v11}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v11

    invoke-virtual {v7, v11}, Landroid/widget/TabHost;->setCurrentTab(I)V

    .line 148
    iget-object v11, p0, Lcom/android/settings/multisimsettings/MultiSimSettingTab;->mBroadcastReceiver:Landroid/content/BroadcastReceiver;

    new-instance v12, Landroid/content/IntentFilter;

    const-string v13, "com.android.settings.SUBNAME_CHANGED"

    invoke-direct {v12, v13}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v11, v12}, Landroid/content/ContextWrapper;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    goto/16 :goto_0

    .line 142
    .end local v5    # "setSub1TabActive":Z
    :cond_6
    const/4 v5, 0x0

    goto :goto_2

    .line 146
    .restart local v5    # "setSub1TabActive":Z
    :cond_7
    const/4 v11, 0x1

    goto :goto_3
.end method

.method protected onDestroy()V
    .locals 1

    .prologue
    .line 179
    invoke-super {p0}, Landroid/app/ActivityGroup;->onDestroy()V

    .line 180
    iget-object v0, p0, Lcom/android/settings/multisimsettings/MultiSimSettingTab;->mBroadcastReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v0}, Landroid/content/ContextWrapper;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 181
    return-void
.end method

.method public onNavigateUp()Z
    .locals 1

    .prologue
    .line 173
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    .line 174
    const/4 v0, 0x1

    return v0
.end method

.method public onPause()V
    .locals 0

    .prologue
    .line 89
    invoke-super {p0}, Landroid/app/ActivityGroup;->onPause()V

    .line 90
    return-void
.end method
