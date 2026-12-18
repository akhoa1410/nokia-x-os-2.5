.class public Lcom/nokia/homescreen/RemoveApps;
.super Landroid/app/ListActivity;
.source "RemoveApps.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/nokia/homescreen/RemoveApps$AppInfo;,
        Lcom/nokia/homescreen/RemoveApps$PackageDeleteObserver;
    }
.end annotation


# static fields
.field private static sTimeToRemoveApps:Z


# instance fields
.field private mAppList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Lcom/nokia/homescreen/RemoveApps$AppInfo;",
            ">;"
        }
    .end annotation
.end field

.field mContext:Landroid/content/Context;

.field private mHandler:Landroid/os/Handler;

.field private mListAdapter:Lcom/nokia/homescreen/ApplicationAdapter;

.field mObserver:Lcom/nokia/homescreen/RemoveApps$PackageDeleteObserver;

.field private mPM:Landroid/content/pm/PackageManager;

.field mProgressDialog:Landroid/app/ProgressDialog;

.field private mReceiver:Landroid/content/BroadcastReceiver;

.field private mSetOfPositions:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set",
            "<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 75
    const/4 v0, 0x0

    sput-boolean v0, Lcom/nokia/homescreen/RemoveApps;->sTimeToRemoveApps:Z

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .prologue
    .line 49
    invoke-direct {p0}, Landroid/app/ListActivity;-><init>()V

    .line 307
    return-void
.end method

.method static synthetic access$000(Lcom/nokia/homescreen/RemoveApps;)Ljava/util/Set;
    .locals 1
    .param p0, "x0"    # Lcom/nokia/homescreen/RemoveApps;

    .prologue
    .line 49
    iget-object v0, p0, Lcom/nokia/homescreen/RemoveApps;->mSetOfPositions:Ljava/util/Set;

    return-object v0
.end method

.method static synthetic access$100(Lcom/nokia/homescreen/RemoveApps;)Ljava/util/List;
    .locals 1
    .param p0, "x0"    # Lcom/nokia/homescreen/RemoveApps;

    .prologue
    .line 49
    iget-object v0, p0, Lcom/nokia/homescreen/RemoveApps;->mAppList:Ljava/util/List;

    return-object v0
.end method

.method static synthetic access$200(Lcom/nokia/homescreen/RemoveApps;)Landroid/content/pm/PackageManager;
    .locals 1
    .param p0, "x0"    # Lcom/nokia/homescreen/RemoveApps;

    .prologue
    .line 49
    iget-object v0, p0, Lcom/nokia/homescreen/RemoveApps;->mPM:Landroid/content/pm/PackageManager;

    return-object v0
.end method

.method static synthetic access$300(Lcom/nokia/homescreen/RemoveApps;)V
    .locals 0
    .param p0, "x0"    # Lcom/nokia/homescreen/RemoveApps;

    .prologue
    .line 49
    invoke-direct {p0}, Lcom/nokia/homescreen/RemoveApps;->createAppList()V

    return-void
.end method

.method static synthetic access$400(Lcom/nokia/homescreen/RemoveApps;)Lcom/nokia/homescreen/ApplicationAdapter;
    .locals 1
    .param p0, "x0"    # Lcom/nokia/homescreen/RemoveApps;

    .prologue
    .line 49
    iget-object v0, p0, Lcom/nokia/homescreen/RemoveApps;->mListAdapter:Lcom/nokia/homescreen/ApplicationAdapter;

    return-object v0
.end method

.method static synthetic access$500(Lcom/nokia/homescreen/RemoveApps;)Landroid/os/Handler;
    .locals 1
    .param p0, "x0"    # Lcom/nokia/homescreen/RemoveApps;

    .prologue
    .line 49
    iget-object v0, p0, Lcom/nokia/homescreen/RemoveApps;->mHandler:Landroid/os/Handler;

    return-object v0
.end method

.method private createAppList()V
    .locals 15

    .prologue
    const/16 v13, 0x8

    const/4 v11, 0x0

    .line 249
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 250
    .local v6, "newAppList":Ljava/util/List;, "Ljava/util/List<Lcom/nokia/homescreen/RemoveApps$AppInfo;>;"
    iget-object v12, p0, Lcom/nokia/homescreen/RemoveApps;->mAppList:Ljava/util/List;

    if-nez v12, :cond_0

    .line 251
    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    iput-object v12, p0, Lcom/nokia/homescreen/RemoveApps;->mAppList:Ljava/util/List;

    .line 253
    :cond_0
    iget-object v12, p0, Lcom/nokia/homescreen/RemoveApps;->mPM:Landroid/content/pm/PackageManager;

    const/16 v14, 0x80

    invoke-virtual {v12, v14}, Landroid/content/pm/PackageManager;->getInstalledApplications(I)Ljava/util/List;

    move-result-object v0

    .line 254
    .local v0, "allAppList":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ApplicationInfo;>;"
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    .local v3, "i$":Ljava/util/Iterator;
    :cond_1
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_2

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/pm/ApplicationInfo;

    .line 257
    .local v1, "appInfo":Landroid/content/pm/ApplicationInfo;
    iget v12, v1, Landroid/content/pm/ApplicationInfo;->flags:I

    and-int/lit8 v12, v12, 0x1

    if-nez v12, :cond_1

    iget v12, v1, Landroid/content/pm/ApplicationInfo;->flags:I

    const/high16 v14, 0x40000000    # 2.0f

    and-int/2addr v12, v14

    if-nez v12, :cond_1

    .line 258
    new-instance v10, Lcom/nokia/homescreen/RemoveApps$AppInfo;

    invoke-direct {v10, p0}, Lcom/nokia/homescreen/RemoveApps$AppInfo;-><init>(Lcom/nokia/homescreen/RemoveApps;)V

    .line 259
    .local v10, "record":Lcom/nokia/homescreen/RemoveApps$AppInfo;
    iput-object v1, v10, Lcom/nokia/homescreen/RemoveApps$AppInfo;->appInfo:Landroid/content/pm/ApplicationInfo;

    .line 260
    iput-boolean v11, v10, Lcom/nokia/homescreen/RemoveApps$AppInfo;->isChecked:Z

    .line 261
    invoke-interface {v6, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 265
    .end local v1    # "appInfo":Landroid/content/pm/ApplicationInfo;
    .end local v10    # "record":Lcom/nokia/homescreen/RemoveApps$AppInfo;
    :cond_2
    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_3
    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_5

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/nokia/homescreen/RemoveApps$AppInfo;

    .line 266
    .local v7, "newAppRecord":Lcom/nokia/homescreen/RemoveApps$AppInfo;
    const/4 v9, 0x0

    .local v9, "pos":I
    :goto_2
    iget-object v12, p0, Lcom/nokia/homescreen/RemoveApps;->mAppList:Ljava/util/List;

    invoke-interface {v12}, Ljava/util/List;->size()I

    move-result v12

    if-ge v9, v12, :cond_3

    .line 267
    iget-object v12, p0, Lcom/nokia/homescreen/RemoveApps;->mAppList:Ljava/util/List;

    invoke-interface {v12, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/nokia/homescreen/RemoveApps$AppInfo;

    .line 268
    .local v8, "oldAppRecord":Lcom/nokia/homescreen/RemoveApps$AppInfo;
    iget-object v12, v7, Lcom/nokia/homescreen/RemoveApps$AppInfo;->appInfo:Landroid/content/pm/ApplicationInfo;

    iget-object v12, v12, Landroid/content/pm/PackageItemInfo;->packageName:Ljava/lang/String;

    iget-object v14, v8, Lcom/nokia/homescreen/RemoveApps$AppInfo;->appInfo:Landroid/content/pm/ApplicationInfo;

    iget-object v14, v14, Landroid/content/pm/PackageItemInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v12, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_4

    .line 270
    iget-boolean v12, v8, Lcom/nokia/homescreen/RemoveApps$AppInfo;->isChecked:Z

    iput-boolean v12, v7, Lcom/nokia/homescreen/RemoveApps$AppInfo;->isChecked:Z

    .line 271
    iget-object v12, p0, Lcom/nokia/homescreen/RemoveApps;->mAppList:Ljava/util/List;

    invoke-interface {v12, v9}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    goto :goto_1

    .line 266
    :cond_4
    add-int/lit8 v9, v9, 0x1

    goto :goto_2

    .line 277
    .end local v7    # "newAppRecord":Lcom/nokia/homescreen/RemoveApps$AppInfo;
    .end local v8    # "oldAppRecord":Lcom/nokia/homescreen/RemoveApps$AppInfo;
    .end local v9    # "pos":I
    :cond_5
    iput-object v6, p0, Lcom/nokia/homescreen/RemoveApps;->mAppList:Ljava/util/List;

    .line 280
    iget-object v12, p0, Lcom/nokia/homescreen/RemoveApps;->mAppList:Ljava/util/List;

    invoke-interface {v12}, Ljava/util/List;->size()I

    move-result v12

    if-eqz v12, :cond_8

    const/4 v5, 0x1

    .line 281
    .local v5, "listVisible":Z
    :goto_3
    invoke-virtual {p0}, Landroid/app/ListActivity;->getListView()Landroid/widget/ListView;

    move-result-object v4

    .line 282
    .local v4, "listView":Landroid/widget/ListView;
    if-eqz v4, :cond_6

    .line 283
    if-eqz v5, :cond_9

    move v12, v11

    :goto_4
    invoke-virtual {v4, v12}, Landroid/view/View;->setVisibility(I)V

    .line 285
    :cond_6
    const v12, 0x7f08001f

    invoke-virtual {p0, v12}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 286
    .local v2, "emptyText":Landroid/widget/TextView;
    if-eqz v2, :cond_7

    .line 287
    if-nez v5, :cond_a

    :goto_5
    invoke-virtual {v2, v11}, Landroid/view/View;->setVisibility(I)V

    .line 291
    :cond_7
    invoke-direct {p0}, Lcom/nokia/homescreen/RemoveApps;->setButtons()V

    .line 292
    return-void

    .end local v2    # "emptyText":Landroid/widget/TextView;
    .end local v4    # "listView":Landroid/widget/ListView;
    .end local v5    # "listVisible":Z
    :cond_8
    move v5, v11

    .line 280
    goto :goto_3

    .restart local v4    # "listView":Landroid/widget/ListView;
    .restart local v5    # "listVisible":Z
    :cond_9
    move v12, v13

    .line 283
    goto :goto_4

    .restart local v2    # "emptyText":Landroid/widget/TextView;
    :cond_a
    move v11, v13

    .line 287
    goto :goto_5
.end method

.method public static invalidatePreferences(Landroid/content/Context;)V
    .locals 15
    .param p0, "context"    # Landroid/content/Context;

    .prologue
    const-wide/16 v13, 0x0

    const/4 v11, 0x1

    const/4 v12, 0x0

    .line 313
    const-string v10, "removeAppsModePrefs"

    invoke-virtual {p0, v10, v12}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v8

    .line 315
    .local v8, "prefs":Landroid/content/SharedPreferences;
    const-string v10, "LastCreatedTime"

    invoke-interface {v8, v10, v13, v14}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v6

    .line 316
    .local v6, "lastCreatedTime":J
    const-string v10, "CrashCount"

    invoke-interface {v8, v10, v12}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    .line 317
    .local v0, "crashCount":I
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    .line 318
    .local v1, "currentTime":J
    sub-long v4, v1, v6

    .line 319
    .local v4, "interval":J
    const-string v10, "LastWasLowMemory"

    invoke-interface {v8, v10, v12}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v9

    .line 321
    .local v9, "wasLowMemoryCondition":Z
    const-string v10, "RemoveAppsStarted"

    invoke-interface {v8, v10, v12}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v10

    if-eqz v10, :cond_1

    move v10, v11

    :goto_0
    sput-boolean v10, Lcom/nokia/homescreen/RemoveApps;->sTimeToRemoveApps:Z

    .line 328
    if-nez v9, :cond_4

    .line 330
    sget-boolean v10, Lcom/nokia/homescreen/RemoveApps;->sTimeToRemoveApps:Z

    if-nez v10, :cond_2

    cmp-long v10, v4, v13

    if-lez v10, :cond_2

    const-wide/32 v13, 0xea60

    cmp-long v10, v4, v13

    if-gez v10, :cond_2

    .line 332
    add-int/lit8 v0, v0, 0x1

    .line 333
    const/4 v10, 0x5

    if-lt v0, v10, :cond_0

    .line 335
    sput-boolean v11, Lcom/nokia/homescreen/RemoveApps;->sTimeToRemoveApps:Z

    .line 337
    const/4 v0, 0x0

    .line 339
    const-wide/16 v1, 0x0

    .line 360
    :cond_0
    :goto_1
    const/4 v9, 0x0

    .line 363
    const-string v10, "removeAppsModePrefs"

    invoke-virtual {p0, v10, v12}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v10

    invoke-interface {v10}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    .line 365
    .local v3, "editor":Landroid/content/SharedPreferences$Editor;
    const-string v10, "LastCreatedTime"

    invoke-interface {v3, v10, v1, v2}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    .line 366
    const-string v10, "CrashCount"

    invoke-interface {v3, v10, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 367
    const-string v10, "LastWasLowMemory"

    invoke-interface {v3, v10, v9}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 368
    const-string v10, "RemoveAppsStarted"

    sget-boolean v13, Lcom/nokia/homescreen/RemoveApps;->sTimeToRemoveApps:Z

    if-eqz v13, :cond_5

    :goto_2
    invoke-interface {v3, v10, v11}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 369
    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 370
    return-void

    .end local v3    # "editor":Landroid/content/SharedPreferences$Editor;
    :cond_1
    move v10, v12

    .line 321
    goto :goto_0

    .line 341
    :cond_2
    sget-boolean v10, Lcom/nokia/homescreen/RemoveApps;->sTimeToRemoveApps:Z

    if-eqz v10, :cond_3

    .line 345
    const/4 v0, 0x0

    .line 347
    const-wide/16 v1, 0x0

    goto :goto_1

    .line 351
    :cond_3
    const/4 v0, 0x0

    goto :goto_1

    .line 356
    :cond_4
    move-wide v1, v6

    goto :goto_1

    .restart local v3    # "editor":Landroid/content/SharedPreferences$Editor;
    :cond_5
    move v11, v12

    .line 368
    goto :goto_2
.end method

.method public static isTimeToRemoveApps()Z
    .locals 1

    .prologue
    .line 382
    sget-boolean v0, Lcom/nokia/homescreen/RemoveApps;->sTimeToRemoveApps:Z

    return v0
.end method

.method private setButtons()V
    .locals 5

    .prologue
    .line 201
    const v4, 0x7f080021

    invoke-virtual {p0, v4}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/Button;

    .line 203
    .local v3, "uninstallButton":Landroid/widget/Button;
    const/4 v2, 0x0

    .line 204
    .local v2, "uninstall":Z
    iget-object v4, p0, Lcom/nokia/homescreen/RemoveApps;->mAppList:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .local v1, "i$":Ljava/util/Iterator;
    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/nokia/homescreen/RemoveApps$AppInfo;

    .line 205
    .local v0, "appInfo":Lcom/nokia/homescreen/RemoveApps$AppInfo;
    iget-boolean v4, v0, Lcom/nokia/homescreen/RemoveApps$AppInfo;->isChecked:Z

    if-eqz v4, :cond_0

    .line 206
    const/4 v2, 0x1

    .line 211
    .end local v0    # "appInfo":Lcom/nokia/homescreen/RemoveApps$AppInfo;
    :cond_1
    if-eqz v3, :cond_2

    .line 212
    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 214
    :cond_2
    return-void
.end method

.method public static setLowMemoryReason(Landroid/content/Context;Z)V
    .locals 3
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "lowMemory"    # Z

    .prologue
    .line 375
    const-string v1, "removeAppsModePrefs"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 377
    .local v0, "editor":Landroid/content/SharedPreferences$Editor;
    const-string v1, "LastWasLowMemory"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 378
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 379
    return-void
.end method


# virtual methods
.method public cancelButtonClick(Landroid/view/View;)V
    .locals 2
    .param p1, "v"    # Landroid/view/View;

    .prologue
    .line 238
    iget-object v0, p0, Lcom/nokia/homescreen/RemoveApps;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/nokia/homescreen/RemoveApps;->mReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 239
    invoke-virtual {p0}, Lcom/nokia/homescreen/RemoveApps;->gotoHome()V

    .line 240
    return-void
.end method

.method public doneButtonClick(Landroid/view/View;)V
    .locals 5
    .param p1, "v"    # Landroid/view/View;

    .prologue
    .line 218
    const/4 v0, 0x0

    .local v0, "pos":I
    :goto_0
    iget-object v1, p0, Lcom/nokia/homescreen/RemoveApps;->mAppList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 219
    iget-object v1, p0, Lcom/nokia/homescreen/RemoveApps;->mAppList:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/nokia/homescreen/RemoveApps$AppInfo;

    iget-boolean v1, v1, Lcom/nokia/homescreen/RemoveApps$AppInfo;->isChecked:Z

    if-eqz v1, :cond_0

    .line 220
    iget-object v1, p0, Lcom/nokia/homescreen/RemoveApps;->mSetOfPositions:Ljava/util/Set;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 218
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 223
    :cond_1
    iget-object v1, p0, Lcom/nokia/homescreen/RemoveApps;->mSetOfPositions:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->size()I

    move-result v1

    if-eqz v1, :cond_2

    .line 226
    iget-object v1, p0, Lcom/nokia/homescreen/RemoveApps;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/nokia/homescreen/RemoveApps;->mReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v1, v2}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 228
    invoke-virtual {p0}, Landroid/view/ContextThemeWrapper;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0a003b

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Landroid/view/ContextThemeWrapper;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f0a0005

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    const/4 v4, 0x0

    invoke-static {p0, v1, v2, v3, v4}, Landroid/app/ProgressDialog;->show(Landroid/content/Context;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZZ)Landroid/app/ProgressDialog;

    move-result-object v1

    iput-object v1, p0, Lcom/nokia/homescreen/RemoveApps;->mProgressDialog:Landroid/app/ProgressDialog;

    .line 233
    iget-object v1, p0, Lcom/nokia/homescreen/RemoveApps;->mHandler:Landroid/os/Handler;

    const/16 v2, 0x3e8

    invoke-virtual {v1, v2}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    .line 235
    :cond_2
    return-void
.end method

.method public gotoHome()V
    .locals 5

    .prologue
    .line 179
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.MAIN"

    const/4 v3, 0x0

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 180
    .local v1, "homeIntent":Landroid/content/Intent;
    const-string v2, "android.intent.category.HOME"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 181
    const/high16 v2, 0x10200000

    invoke-virtual {v1, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 183
    :try_start_0
    invoke-virtual {p0, v1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    .line 188
    :goto_0
    invoke-virtual {p0}, Lcom/nokia/homescreen/RemoveApps;->resetPrefs()V

    .line 189
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    .line 190
    return-void

    .line 184
    :catch_0
    move-exception v0

    .line 185
    .local v0, "e":Landroid/content/ActivityNotFoundException;
    const-string v2, "RemoveApps"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Home Activity not found: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0
.end method

.method public gotoSettings(Landroid/view/View;)V
    .locals 5
    .param p1, "v"    # Landroid/view/View;

    .prologue
    .line 164
    iget-object v2, p0, Lcom/nokia/homescreen/RemoveApps;->mContext:Landroid/content/Context;

    iget-object v3, p0, Lcom/nokia/homescreen/RemoveApps;->mReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v2, v3}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 166
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.settings.BACKUP_AND_RESET_SETTINGS"

    const/4 v3, 0x0

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 168
    .local v1, "settingsIntent":Landroid/content/Intent;
    :try_start_0
    invoke-virtual {p0, v1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    .line 173
    :goto_0
    invoke-virtual {p0}, Lcom/nokia/homescreen/RemoveApps;->resetPrefs()V

    .line 174
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    .line 175
    return-void

    .line 169
    :catch_0
    move-exception v0

    .line 170
    .local v0, "e":Landroid/content/ActivityNotFoundException;
    const-string v2, "RemoveApps"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Backup and Reset activity not found: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0
.end method

.method public onBackPressed()V
    .locals 0

    .prologue
    .line 246
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 4
    .param p1, "state"    # Landroid/os/Bundle;

    .prologue
    .line 79
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 80
    iput-object p0, p0, Lcom/nokia/homescreen/RemoveApps;->mContext:Landroid/content/Context;

    .line 81
    const v1, 0x7f03000d

    invoke-virtual {p0, v1}, Landroid/app/Activity;->setContentView(I)V

    .line 82
    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    iput-object v1, p0, Lcom/nokia/homescreen/RemoveApps;->mPM:Landroid/content/pm/PackageManager;

    .line 83
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    iput-object v1, p0, Lcom/nokia/homescreen/RemoveApps;->mSetOfPositions:Ljava/util/Set;

    .line 86
    new-instance v1, Lcom/nokia/homescreen/RemoveApps$PackageDeleteObserver;

    invoke-direct {v1, p0}, Lcom/nokia/homescreen/RemoveApps$PackageDeleteObserver;-><init>(Lcom/nokia/homescreen/RemoveApps;)V

    iput-object v1, p0, Lcom/nokia/homescreen/RemoveApps;->mObserver:Lcom/nokia/homescreen/RemoveApps$PackageDeleteObserver;

    .line 89
    new-instance v1, Lcom/nokia/homescreen/RemoveApps$1;

    invoke-direct {v1, p0}, Lcom/nokia/homescreen/RemoveApps$1;-><init>(Lcom/nokia/homescreen/RemoveApps;)V

    iput-object v1, p0, Lcom/nokia/homescreen/RemoveApps;->mHandler:Landroid/os/Handler;

    .line 126
    invoke-direct {p0}, Lcom/nokia/homescreen/RemoveApps;->createAppList()V

    .line 128
    new-instance v1, Lcom/nokia/homescreen/ApplicationAdapter;

    const v2, 0x7f03000e

    iget-object v3, p0, Lcom/nokia/homescreen/RemoveApps;->mAppList:Ljava/util/List;

    invoke-direct {v1, p0, v2, v3}, Lcom/nokia/homescreen/ApplicationAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V

    iput-object v1, p0, Lcom/nokia/homescreen/RemoveApps;->mListAdapter:Lcom/nokia/homescreen/ApplicationAdapter;

    .line 129
    iget-object v1, p0, Lcom/nokia/homescreen/RemoveApps;->mListAdapter:Lcom/nokia/homescreen/ApplicationAdapter;

    invoke-virtual {p0, v1}, Landroid/app/ListActivity;->setListAdapter(Landroid/widget/ListAdapter;)V

    .line 132
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 133
    .local v0, "filter":Landroid/content/IntentFilter;
    const-string v1, "android.intent.action.PACKAGE_ADDED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 134
    const-string v1, "android.intent.action.PACKAGE_REMOVED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 135
    const-string v1, "android.intent.action.PACKAGE_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 136
    const-string v1, "android.intent.action.PACKAGE_REPLACED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 137
    const-string v1, "package"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addDataScheme(Ljava/lang/String;)V

    .line 138
    new-instance v1, Lcom/nokia/homescreen/RemoveApps$2;

    invoke-direct {v1, p0}, Lcom/nokia/homescreen/RemoveApps$2;-><init>(Lcom/nokia/homescreen/RemoveApps;)V

    iput-object v1, p0, Lcom/nokia/homescreen/RemoveApps;->mReceiver:Landroid/content/BroadcastReceiver;

    .line 147
    iget-object v1, p0, Lcom/nokia/homescreen/RemoveApps;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/nokia/homescreen/RemoveApps;->mReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 148
    return-void
.end method

.method protected onListItemClick(Landroid/widget/ListView;Landroid/view/View;IJ)V
    .locals 3
    .param p1, "l"    # Landroid/widget/ListView;
    .param p2, "v"    # Landroid/view/View;
    .param p3, "position"    # I
    .param p4, "id"    # J

    .prologue
    .line 152
    invoke-super/range {p0 .. p5}, Landroid/app/ListActivity;->onListItemClick(Landroid/widget/ListView;Landroid/view/View;IJ)V

    .line 154
    const v1, 0x7f080024

    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/CheckBox;

    .line 155
    .local v0, "chkbox":Landroid/widget/CheckBox;
    if-eqz v0, :cond_0

    .line 156
    invoke-virtual {v0}, Landroid/widget/CompoundButton;->toggle()V

    .line 157
    iget-object v1, p0, Lcom/nokia/homescreen/RemoveApps;->mAppList:Ljava/util/List;

    invoke-interface {v1, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/nokia/homescreen/RemoveApps$AppInfo;

    invoke-virtual {v0}, Landroid/widget/CompoundButton;->isChecked()Z

    move-result v2

    iput-boolean v2, v1, Lcom/nokia/homescreen/RemoveApps$AppInfo;->isChecked:Z

    .line 159
    :cond_0
    invoke-direct {p0}, Lcom/nokia/homescreen/RemoveApps;->setButtons()V

    .line 160
    return-void
.end method

.method public resetPrefs()V
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 194
    const-string v1, "removeAppsModePrefs"

    invoke-virtual {p0, v1, v2}, Landroid/content/ContextWrapper;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 196
    .local v0, "editor":Landroid/content/SharedPreferences$Editor;
    const-string v1, "RemoveAppsStarted"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 197
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 198
    return-void
.end method
