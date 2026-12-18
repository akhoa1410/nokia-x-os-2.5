.class public Lcom/nokia/homescreen/providers/HomeProvider;
.super Landroid/content/ContentProvider;
.source "HomeProvider.java"


# instance fields
.field private mAppsMenuContent:Lcom/nokia/homescreen/apps_menu/AppsMenuContent;

.field private mContext:Landroid/content/Context;

.field private mHomeUid:I

.field private mUriMatcher:Landroid/content/UriMatcher;


# direct methods
.method public constructor <init>()V
    .locals 4

    .prologue
    .line 51
    invoke-direct {p0}, Landroid/content/ContentProvider;-><init>()V

    .line 54
    new-instance v0, Landroid/content/UriMatcher;

    const/4 v1, -0x1

    invoke-direct {v0, v1}, Landroid/content/UriMatcher;-><init>(I)V

    iput-object v0, p0, Lcom/nokia/homescreen/providers/HomeProvider;->mUriMatcher:Landroid/content/UriMatcher;

    .line 55
    iget-object v0, p0, Lcom/nokia/homescreen/providers/HomeProvider;->mUriMatcher:Landroid/content/UriMatcher;

    const-string v1, "com.nokia.homescreen.providers"

    const-string v2, "badge"

    const/4 v3, 0x1

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 56
    iget-object v0, p0, Lcom/nokia/homescreen/providers/HomeProvider;->mUriMatcher:Landroid/content/UriMatcher;

    const-string v1, "com.nokia.homescreen.providers"

    const-string v2, "app_shortcut"

    const/4 v3, 0x2

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 57
    iget-object v0, p0, Lcom/nokia/homescreen/providers/HomeProvider;->mUriMatcher:Landroid/content/UriMatcher;

    const-string v1, "com.nokia.homescreen.providers"

    const-string v2, "app_info"

    const/4 v3, 0x3

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 58
    return-void
.end method

.method private isExternalCaller()Z
    .locals 2

    .prologue
    .line 146
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    .line 148
    .local v0, "uid":I
    iget v1, p0, Lcom/nokia/homescreen/providers/HomeProvider;->mHomeUid:I

    if-eq v0, v1, :cond_0

    const/4 v1, 0x1

    :goto_0
    return v1

    :cond_0
    const/4 v1, 0x0

    goto :goto_0
.end method

.method private isValidActivityName(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 10
    .param p1, "pckg"    # Ljava/lang/String;
    .param p2, "activity"    # Ljava/lang/String;

    .prologue
    .line 259
    iget-object v7, p0, Lcom/nokia/homescreen/providers/HomeProvider;->mContext:Landroid/content/Context;

    invoke-virtual {v7}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v6

    .line 261
    .local v6, "pm":Landroid/content/pm/PackageManager;
    const/16 v7, 0x201

    :try_start_0
    invoke-virtual {v6, p1, v7}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v5

    .line 262
    .local v5, "packageInfo":Landroid/content/pm/PackageInfo;
    iget-object v1, v5, Landroid/content/pm/PackageInfo;->activities:[Landroid/content/pm/ActivityInfo;

    .local v1, "arr$":[Landroid/content/pm/ActivityInfo;
    array-length v4, v1

    .local v4, "len$":I
    const/4 v3, 0x0

    .local v3, "i$":I
    :goto_0
    if-ge v3, v4, :cond_1

    aget-object v0, v1, v3

    .line 264
    .local v0, "aInfo":Landroid/content/pm/ActivityInfo;
    iget-object v7, v0, Landroid/content/pm/PackageItemInfo;->name:Ljava/lang/String;

    if-eqz v7, :cond_0

    iget-object v7, v0, Landroid/content/pm/PackageItemInfo;->name:Ljava/lang/String;

    invoke-virtual {v7, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    move-result v7

    if-eqz v7, :cond_0

    .line 265
    const/4 v7, 0x1

    .line 271
    .end local v0    # "aInfo":Landroid/content/pm/ActivityInfo;
    .end local v1    # "arr$":[Landroid/content/pm/ActivityInfo;
    .end local v3    # "i$":I
    .end local v4    # "len$":I
    .end local v5    # "packageInfo":Landroid/content/pm/PackageInfo;
    :goto_1
    return v7

    .line 262
    .restart local v0    # "aInfo":Landroid/content/pm/ActivityInfo;
    .restart local v1    # "arr$":[Landroid/content/pm/ActivityInfo;
    .restart local v3    # "i$":I
    .restart local v4    # "len$":I
    .restart local v5    # "packageInfo":Landroid/content/pm/PackageInfo;
    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 268
    .end local v0    # "aInfo":Landroid/content/pm/ActivityInfo;
    .end local v1    # "arr$":[Landroid/content/pm/ActivityInfo;
    .end local v3    # "i$":I
    .end local v4    # "len$":I
    .end local v5    # "packageInfo":Landroid/content/pm/PackageInfo;
    :catch_0
    move-exception v2

    .line 269
    .local v2, "e":Landroid/content/pm/PackageManager$NameNotFoundException;
    const-string v7, "HomeProvider"

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Activity not found: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 271
    .end local v2    # "e":Landroid/content/pm/PackageManager$NameNotFoundException;
    :cond_1
    const/4 v7, 0x0

    goto :goto_1
.end method

.method private isValidPackageName(Ljava/lang/String;)Z
    .locals 8
    .param p1, "pckg"    # Ljava/lang/String;

    .prologue
    .line 246
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v6

    .line 247
    .local v6, "uid":I
    iget-object v7, p0, Lcom/nokia/homescreen/providers/HomeProvider;->mContext:Landroid/content/Context;

    invoke-virtual {v7}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v5

    .line 248
    .local v5, "pm":Landroid/content/pm/PackageManager;
    invoke-virtual {v5, v6}, Landroid/content/pm/PackageManager;->getPackagesForUid(I)[Ljava/lang/String;

    move-result-object v3

    .line 249
    .local v3, "packages":[Ljava/lang/String;
    move-object v0, v3

    .local v0, "arr$":[Ljava/lang/String;
    array-length v2, v0

    .local v2, "len$":I
    const/4 v1, 0x0

    .local v1, "i$":I
    :goto_0
    if-ge v1, v2, :cond_1

    aget-object v4, v0, v1

    .line 251
    .local v4, "pck":Ljava/lang/String;
    invoke-virtual {v4, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_0

    .line 252
    const/4 v7, 0x1

    .line 255
    .end local v4    # "pck":Ljava/lang/String;
    :goto_1
    return v7

    .line 249
    .restart local v4    # "pck":Ljava/lang/String;
    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 255
    .end local v4    # "pck":Ljava/lang/String;
    :cond_1
    const/4 v7, 0x0

    goto :goto_1
.end method

.method private updateAppInfo(Landroid/net/Uri;Landroid/content/ContentValues;)I
    .locals 6
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "inputValues"    # Landroid/content/ContentValues;

    .prologue
    .line 214
    const-string v4, "package"

    invoke-virtual {p2, v4}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 215
    .local v3, "pckg":Ljava/lang/String;
    const-string v4, "activity"

    invoke-virtual {p2, v4}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 216
    .local v0, "activity":Ljava/lang/String;
    const-string v4, "available"

    invoke-virtual {p2, v4}, Landroid/content/ContentValues;->getAsBoolean(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v2

    .line 217
    .local v2, "available":Ljava/lang/Boolean;
    const-string v4, "application_name"

    invoke-virtual {p2, v4}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 218
    .local v1, "appName":Ljava/lang/String;
    invoke-direct {p0, v3}, Lcom/nokia/homescreen/providers/HomeProvider;->isValidPackageName(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_0

    .line 219
    new-instance v4, Ljava/lang/IllegalArgumentException;

    const-string v5, "Illegal package name"

    invoke-direct {v4, v5}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v4

    .line 222
    :cond_0
    invoke-direct {p0, v3, v0}, Lcom/nokia/homescreen/providers/HomeProvider;->isValidActivityName(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_1

    .line 223
    new-instance v4, Ljava/lang/IllegalArgumentException;

    const-string v5, "Illegal activity name"

    invoke-direct {v4, v5}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v4

    .line 226
    :cond_1
    iget-object v4, p0, Lcom/nokia/homescreen/providers/HomeProvider;->mAppsMenuContent:Lcom/nokia/homescreen/apps_menu/AppsMenuContent;

    invoke-virtual {v4, v3, v0, v1, v2}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->updateAppInfo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Boolean;)I

    move-result v4

    return v4
.end method

.method private updateAppShortcut(Landroid/net/Uri;Landroid/content/ContentValues;)I
    .locals 7
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "inputValues"    # Landroid/content/ContentValues;

    .prologue
    .line 197
    const-string v4, "package"

    invoke-virtual {p2, v4}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 198
    .local v3, "pckg":Ljava/lang/String;
    const-string v4, "activity"

    invoke-virtual {p2, v4}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 199
    .local v0, "activity":Ljava/lang/String;
    const-string v4, "label"

    invoke-virtual {p2, v4}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 200
    .local v2, "label":Ljava/lang/String;
    const-string v4, "alternate-label"

    invoke-virtual {p2, v4}, Landroid/content/ContentValues;->getAsBoolean(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    .line 203
    .local v1, "alternate":Z
    invoke-direct {p0, v3, v0, v2}, Lcom/nokia/homescreen/providers/HomeProvider;->validateAppShortcutParams(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 205
    iget-object v4, p0, Lcom/nokia/homescreen/providers/HomeProvider;->mContext:Landroid/content/Context;

    invoke-static {v4, v3, v2}, Lcom/nokia/homescreen/utils/HomescreenSettings;->SetAppShortcutLabel(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 206
    iget-object v4, p0, Lcom/nokia/homescreen/providers/HomeProvider;->mContext:Landroid/content/Context;

    invoke-static {v4, v3, v1}, Lcom/nokia/homescreen/utils/HomescreenSettings;->SetAppShortcutLabelAlternateFlag(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 207
    iget-object v4, p0, Lcom/nokia/homescreen/providers/HomeProvider;->mAppsMenuContent:Lcom/nokia/homescreen/apps_menu/AppsMenuContent;

    const/4 v5, 0x3

    const/4 v6, -0x1

    invoke-virtual {v4, v5, v6}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->notifyChanged(II)V

    .line 209
    const/4 v4, 0x1

    return v4
.end method

.method private updateBadge(Landroid/net/Uri;Landroid/content/ContentValues;)I
    .locals 9
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "inputValues"    # Landroid/content/ContentValues;

    .prologue
    .line 156
    const-string v7, "badge_package"

    invoke-virtual {p2, v7}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 157
    .local v2, "pckg":Ljava/lang/String;
    const-string v7, "badge_activity"

    invoke-virtual {p2, v7}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 158
    .local v0, "activity":Ljava/lang/String;
    const-string v7, "badge_value"

    invoke-virtual {p2, v7}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 160
    .local v1, "badgeValue":Ljava/lang/String;
    invoke-direct {p0, v2, v0, v1}, Lcom/nokia/homescreen/providers/HomeProvider;->validateBadgeParams(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 162
    new-instance v4, Landroid/content/ContentValues;

    invoke-direct {v4}, Landroid/content/ContentValues;-><init>()V

    .line 163
    .local v4, "values":Landroid/content/ContentValues;
    const-string v7, "badge"

    invoke-virtual {v4, v7, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 165
    const-string v5, "source=? AND activity=? AND type = 1"

    .line 168
    .local v5, "where":Ljava/lang/String;
    const/4 v7, 0x2

    new-array v6, v7, [Ljava/lang/String;

    const/4 v7, 0x0

    aput-object v2, v6, v7

    const/4 v7, 0x1

    aput-object v0, v6, v7

    .line 170
    .local v6, "whereArgs":[Ljava/lang/String;
    iget-object v7, p0, Lcom/nokia/homescreen/providers/HomeProvider;->mAppsMenuContent:Lcom/nokia/homescreen/apps_menu/AppsMenuContent;

    invoke-virtual {v7, v4, v5, v6}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->dbUpdate(Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v3

    .line 171
    .local v3, "updateCount":I
    iget-object v7, p0, Lcom/nokia/homescreen/providers/HomeProvider;->mContext:Landroid/content/Context;

    invoke-virtual {v7}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v7

    const/4 v8, 0x0

    invoke-virtual {v7, p1, v8}, Landroid/content/ContentResolver;->notifyChange(Landroid/net/Uri;Landroid/database/ContentObserver;)V

    .line 174
    return v3
.end method

.method private validateAppShortcutParams(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2
    .param p1, "pckg"    # Ljava/lang/String;
    .param p2, "activity"    # Ljava/lang/String;
    .param p3, "label"    # Ljava/lang/String;

    .prologue
    .line 231
    invoke-direct {p0, p1}, Lcom/nokia/homescreen/providers/HomeProvider;->isValidPackageName(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 232
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Illegal package name"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 235
    :cond_0
    invoke-direct {p0, p1, p2}, Lcom/nokia/homescreen/providers/HomeProvider;->isValidActivityName(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 236
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Illegal activity name"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 240
    :cond_1
    if-nez p3, :cond_2

    .line 241
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Illegal label for app shortcut"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 243
    :cond_2
    return-void
.end method

.method private validateBadgeParams(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2
    .param p1, "pckg"    # Ljava/lang/String;
    .param p2, "activity"    # Ljava/lang/String;
    .param p3, "badgeValue"    # Ljava/lang/String;

    .prologue
    .line 179
    invoke-direct {p0, p1}, Lcom/nokia/homescreen/providers/HomeProvider;->isValidPackageName(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 180
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Illegal package name"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 183
    :cond_0
    invoke-direct {p0, p1, p2}, Lcom/nokia/homescreen/providers/HomeProvider;->isValidActivityName(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 184
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Illegal activity name"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 189
    :cond_1
    if-eqz p3, :cond_2

    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x2

    if-le v0, v1, :cond_3

    .line 190
    :cond_2
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "value is too long, max 2 chars"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 192
    :cond_3
    return-void
.end method


# virtual methods
.method public delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I
    .locals 2
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "where"    # Ljava/lang/String;
    .param p3, "whereArgs"    # [Ljava/lang/String;

    .prologue
    .line 111
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "Not supported by this provider"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getType(Landroid/net/Uri;)Ljava/lang/String;
    .locals 2
    .param p1, "uri"    # Landroid/net/Uri;

    .prologue
    .line 95
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "Not supported by this provider"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;
    .locals 2
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "values"    # Landroid/content/ContentValues;

    .prologue
    .line 103
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "Not supported by this provider"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public onCreate()Z
    .locals 1

    .prologue
    .line 66
    invoke-virtual {p0}, Landroid/content/ContentProvider;->getContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/nokia/homescreen/providers/HomeProvider;->mContext:Landroid/content/Context;

    .line 67
    iget-object v0, p0, Lcom/nokia/homescreen/providers/HomeProvider;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->getInstance(Landroid/content/Context;)Lcom/nokia/homescreen/apps_menu/AppsMenuContent;

    move-result-object v0

    iput-object v0, p0, Lcom/nokia/homescreen/providers/HomeProvider;->mAppsMenuContent:Lcom/nokia/homescreen/apps_menu/AppsMenuContent;

    .line 69
    iget-object v0, p0, Lcom/nokia/homescreen/providers/HomeProvider;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    iget v0, v0, Landroid/content/pm/ApplicationInfo;->uid:I

    iput v0, p0, Lcom/nokia/homescreen/providers/HomeProvider;->mHomeUid:I

    .line 70
    const/4 v0, 0x1

    return v0
.end method

.method public query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    .locals 3
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "projection"    # [Ljava/lang/String;
    .param p3, "selection"    # Ljava/lang/String;
    .param p4, "selectionArgs"    # [Ljava/lang/String;
    .param p5, "sortOrder"    # Ljava/lang/String;

    .prologue
    .line 81
    invoke-direct {p0}, Lcom/nokia/homescreen/providers/HomeProvider;->isExternalCaller()Z

    move-result v1

    if-nez v1, :cond_0

    .line 82
    iget-object v1, p0, Lcom/nokia/homescreen/providers/HomeProvider;->mAppsMenuContent:Lcom/nokia/homescreen/apps_menu/AppsMenuContent;

    invoke-virtual {v1, p2, p3, p4, p5}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->dbQuery([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    .line 83
    .local v0, "c":Landroid/database/Cursor;
    invoke-virtual {p0}, Landroid/content/ContentProvider;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    invoke-interface {v0, v1, p1}, Landroid/database/Cursor;->setNotificationUri(Landroid/content/ContentResolver;Landroid/net/Uri;)V

    .line 84
    return-object v0

    .line 87
    .end local v0    # "c":Landroid/database/Cursor;
    :cond_0
    new-instance v1, Ljava/lang/UnsupportedOperationException;

    const-string v2, "Not supported by this provider"

    invoke-direct {v1, v2}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
    .locals 5
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "values"    # Landroid/content/ContentValues;
    .param p3, "where"    # Ljava/lang/String;
    .param p4, "whereArgs"    # [Ljava/lang/String;

    .prologue
    .line 120
    const/4 v0, 0x0

    .line 121
    .local v0, "updateCount":I
    iget-object v2, p0, Lcom/nokia/homescreen/providers/HomeProvider;->mUriMatcher:Landroid/content/UriMatcher;

    invoke-virtual {v2, p1}, Landroid/content/UriMatcher;->match(Landroid/net/Uri;)I

    move-result v1

    .line 123
    .local v1, "uriAction":I
    const/4 v2, 0x1

    invoke-direct {p0}, Lcom/nokia/homescreen/providers/HomeProvider;->isExternalCaller()Z

    move-result v3

    if-ne v2, v3, :cond_0

    .line 124
    packed-switch v1, :pswitch_data_0

    .line 135
    new-instance v2, Ljava/lang/IllegalArgumentException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Unknown URI "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 126
    :pswitch_0
    invoke-direct {p0, p1, p2}, Lcom/nokia/homescreen/providers/HomeProvider;->updateBadge(Landroid/net/Uri;Landroid/content/ContentValues;)I

    move-result v0

    .line 142
    :goto_0
    return v0

    .line 129
    :pswitch_1
    invoke-direct {p0, p1, p2}, Lcom/nokia/homescreen/providers/HomeProvider;->updateAppShortcut(Landroid/net/Uri;Landroid/content/ContentValues;)I

    move-result v0

    .line 130
    goto :goto_0

    .line 132
    :pswitch_2
    invoke-direct {p0, p1, p2}, Lcom/nokia/homescreen/providers/HomeProvider;->updateAppInfo(Landroid/net/Uri;Landroid/content/ContentValues;)I

    move-result v0

    .line 133
    goto :goto_0

    .line 139
    :cond_0
    new-instance v2, Ljava/lang/IllegalArgumentException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Unknown URI "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 124
    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_1
        :pswitch_2
    .end packed-switch
.end method
