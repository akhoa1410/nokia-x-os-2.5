.class public Lcom/nokia/homescreen/receivers/ReceiverService;
.super Landroid/app/IntentService;
.source "ReceiverService.java"


# direct methods
.method public constructor <init>()V
    .locals 1

    .prologue
    .line 50
    const-string v0, "HomescreenReceiverService"

    invoke-direct {p0, v0}, Landroid/app/IntentService;-><init>(Ljava/lang/String;)V

    .line 51
    return-void
.end method

.method private addPackage(Landroid/content/Context;Lcom/nokia/homescreen/apps_menu/AppsMenuContent;Ljava/lang/String;Z)V
    .locals 11
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "storage"    # Lcom/nokia/homescreen/apps_menu/AppsMenuContent;
    .param p3, "pkg"    # Ljava/lang/String;
    .param p4, "replacing"    # Z

    .prologue
    .line 256
    invoke-virtual {p2, p3}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->isHiddenPackage(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_1

    .line 257
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v7

    .line 259
    .local v7, "pm":Landroid/content/pm/PackageManager;
    const/16 v8, 0x80

    :try_start_0
    invoke-virtual {v7, p3, v8}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    .line 260
    .local v0, "appInfo":Landroid/content/pm/ApplicationInfo;
    iget-object v8, v0, Landroid/content/pm/PackageItemInfo;->packageName:Ljava/lang/String;

    invoke-static {p1, v8}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->findActivitiesForPackage(Landroid/content/Context;Ljava/lang/String;)Ljava/util/List;

    move-result-object v6

    .line 261
    .local v6, "matches":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ResolveInfo;>;"
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v8

    if-lez v8, :cond_5

    .line 262
    new-instance v5, Ljava/util/ArrayList;

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v8

    invoke-direct {v5, v8}, Ljava/util/ArrayList;-><init>(I)V

    .line 263
    .local v5, "items":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/nokia/homescreen/apps_menu/items/ItemStructure;>;"
    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    .local v2, "i$":Ljava/util/Iterator;
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_4

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/content/pm/ResolveInfo;

    .line 264
    .local v3, "info":Landroid/content/pm/ResolveInfo;
    new-instance v4, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    iget-object v8, v0, Landroid/content/pm/PackageItemInfo;->packageName:Ljava/lang/String;

    iget-object v9, v3, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    invoke-virtual {v9, v7}, Landroid/content/pm/ComponentInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v9

    iget-object v10, v3, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v10, v10, Landroid/content/pm/PackageItemInfo;->name:Ljava/lang/String;

    invoke-direct {v4, v8, v9, v10}, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 265
    .local v4, "item":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    const/4 v8, 0x1

    if-ne v8, p4, :cond_2

    .line 266
    invoke-static {v0}, Landroid/app/IconMetaData;->getBackgroundColor(Landroid/content/pm/ApplicationInfo;)I

    move-result v1

    .line 267
    .local v1, "color":I
    if-eqz v1, :cond_0

    .line 268
    iget v8, v4, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->system:I

    or-int/lit8 v8, v8, 0x4

    iput v8, v4, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->system:I

    .line 269
    iput v1, v4, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->color:I

    .line 271
    :cond_0
    invoke-direct {p0, p1, p2, v4}, Lcom/nokia/homescreen/receivers/ReceiverService;->addReplaceItem(Landroid/content/Context;Lcom/nokia/homescreen/apps_menu/AppsMenuContent;Lcom/nokia/homescreen/apps_menu/items/ItemStructure;)V

    goto :goto_0

    .line 293
    .end local v0    # "appInfo":Landroid/content/pm/ApplicationInfo;
    .end local v1    # "color":I
    .end local v2    # "i$":Ljava/util/Iterator;
    .end local v3    # "info":Landroid/content/pm/ResolveInfo;
    .end local v4    # "item":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    .end local v5    # "items":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/nokia/homescreen/apps_menu/items/ItemStructure;>;"
    .end local v6    # "matches":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ResolveInfo;>;"
    :catch_0
    move-exception v8

    .line 296
    .end local v7    # "pm":Landroid/content/pm/PackageManager;
    :cond_1
    :goto_1
    return-void

    .line 273
    .restart local v0    # "appInfo":Landroid/content/pm/ApplicationInfo;
    .restart local v2    # "i$":Ljava/util/Iterator;
    .restart local v3    # "info":Landroid/content/pm/ResolveInfo;
    .restart local v4    # "item":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    .restart local v5    # "items":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/nokia/homescreen/apps_menu/items/ItemStructure;>;"
    .restart local v6    # "matches":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ResolveInfo;>;"
    .restart local v7    # "pm":Landroid/content/pm/PackageManager;
    :cond_2
    invoke-direct {p0, p2, v4}, Lcom/nokia/homescreen/receivers/ReceiverService;->deleteDuplicate(Lcom/nokia/homescreen/apps_menu/AppsMenuContent;Lcom/nokia/homescreen/apps_menu/items/ItemStructure;)I

    .line 274
    invoke-static {v0}, Landroid/app/IconMetaData;->getBackgroundColor(Landroid/content/pm/ApplicationInfo;)I

    move-result v1

    .line 275
    .restart local v1    # "color":I
    if-eqz v1, :cond_3

    .line 276
    iget v8, v4, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->system:I

    or-int/lit8 v8, v8, 0x4

    iput v8, v4, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->system:I

    .line 280
    :goto_2
    iput v1, v4, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->color:I

    .line 281
    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 278
    :cond_3
    invoke-static {p1}, Lcom/nokia/homescreen/utils/Utils;->getDefaultBackgroundColor(Landroid/content/Context;)I

    move-result v1

    goto :goto_2

    .line 284
    .end local v1    # "color":I
    .end local v3    # "info":Landroid/content/pm/ResolveInfo;
    .end local v4    # "item":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    :cond_4
    if-nez p4, :cond_1

    .line 285
    const/4 v8, 0x1

    invoke-virtual {p2, v5, v8}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->addItems(Ljava/util/ArrayList;Z)V

    goto :goto_1

    .line 288
    .end local v2    # "i$":Ljava/util/Iterator;
    .end local v5    # "items":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/nokia/homescreen/apps_menu/items/ItemStructure;>;"
    :cond_5
    const/4 v8, 0x1

    if-ne v8, p4, :cond_1

    .line 290
    const/4 v8, 0x3

    const/4 v9, -0x1

    invoke-virtual {p2, v8, v9}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->notifyChanged(II)V
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1
.end method

.method private addReplaceItem(Landroid/content/Context;Lcom/nokia/homescreen/apps_menu/AppsMenuContent;Lcom/nokia/homescreen/apps_menu/items/ItemStructure;)V
    .locals 8
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "storage"    # Lcom/nokia/homescreen/apps_menu/AppsMenuContent;
    .param p3, "item"    # Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    .prologue
    const/4 v7, 0x1

    .line 299
    iget-object v5, p3, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->source:Ljava/lang/String;

    invoke-virtual {p2, v5}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->getDeletedItem(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    .line 300
    .local v0, "deletedItems":Landroid/database/Cursor;
    const/4 v3, 0x0

    .line 301
    .local v3, "oldItem":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    const/4 v2, -0x1

    .line 302
    .local v2, "oldId":I
    const/4 v4, 0x1

    .line 304
    .local v4, "searching":Z
    if-eqz v0, :cond_4

    .line 305
    invoke-interface {v0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v5

    if-eqz v5, :cond_3

    .line 307
    :cond_0
    new-instance v3, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    .end local v3    # "oldItem":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    invoke-direct {v3, v0}, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;-><init>(Landroid/database/Cursor;)V

    .line 308
    .restart local v3    # "oldItem":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    if-eqz v3, :cond_7

    iget v5, v3, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->type:I

    if-ne v5, v7, :cond_7

    if-eqz v4, :cond_7

    .line 309
    iget v2, v3, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->id:I

    .line 310
    iget v5, v3, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->height:I

    iput v5, p3, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->height:I

    .line 311
    iget v5, v3, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->width:I

    iput v5, p3, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->width:I

    .line 312
    iget v5, v3, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->row:I

    iput v5, p3, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->row:I

    .line 313
    iget v5, v3, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posX:I

    iput v5, p3, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posX:I

    .line 314
    iget v5, v3, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posY:I

    iput v5, p3, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posY:I

    .line 315
    invoke-virtual {p3}, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->hasCustomBackground()Z

    move-result v5

    if-nez v5, :cond_1

    .line 317
    invoke-virtual {v3}, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->hasCustomBackground()Z

    move-result v5

    if-eqz v5, :cond_6

    .line 319
    invoke-static {p1}, Lcom/nokia/homescreen/utils/Utils;->getDefaultBackgroundColor(Landroid/content/Context;)I

    move-result v5

    iput v5, p3, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->color:I

    .line 325
    :cond_1
    :goto_0
    const/4 v4, 0x0

    .line 331
    :cond_2
    :goto_1
    invoke-interface {v0}, Landroid/database/Cursor;->moveToNext()Z

    move-result v5

    if-nez v5, :cond_0

    .line 333
    :cond_3
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    .line 336
    :cond_4
    invoke-direct {p0, p2, p3}, Lcom/nokia/homescreen/receivers/ReceiverService;->deleteDuplicate(Lcom/nokia/homescreen/apps_menu/AppsMenuContent;Lcom/nokia/homescreen/apps_menu/items/ItemStructure;)I

    .line 337
    invoke-virtual {p2, p3, v7}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->addItem(Lcom/nokia/homescreen/apps_menu/items/ItemStructure;Z)J

    move-result-wide v5

    long-to-int v1, v5

    .line 339
    .local v1, "newId":I
    const/4 v5, -0x1

    if-eq v5, v2, :cond_5

    .line 340
    invoke-virtual {p2, v2, v1}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->refreshFolderAppId(II)V

    .line 342
    :cond_5
    return-void

    .line 322
    .end local v1    # "newId":I
    :cond_6
    iget v5, v3, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->color:I

    iput v5, p3, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->color:I

    goto :goto_0

    .line 326
    :cond_7
    if-eqz v3, :cond_2

    iget v5, v3, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->type:I

    const/4 v6, 0x2

    if-eq v5, v6, :cond_8

    iget v5, v3, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->type:I

    const/4 v6, 0x3

    if-ne v5, v6, :cond_2

    .line 329
    :cond_8
    iget v5, v3, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->id:I

    invoke-virtual {p2, v5}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->restoreFromDeleted(I)V

    goto :goto_1
.end method

.method private clearOngoingFastlaneItems()V
    .locals 4

    .prologue
    .line 229
    invoke-virtual {p0}, Landroid/app/Service;->getApplication()Landroid/app/Application;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/ContextWrapper;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 230
    .local v0, "resolver":Landroid/content/ContentResolver;
    sget-object v1, Lcom/nokia/homescreen/fastlane/provider/FastlaneDatabaseHelper;->CONTENT_URI:Landroid/net/Uri;

    const-string v2, "category=3"

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/ContentResolver;->delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I

    .line 234
    return-void
.end method

.method private createFastlaneWelcomeItem(Landroid/content/Context;)V
    .locals 8
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    const/4 v6, 0x0

    .line 363
    new-instance v4, Landroid/content/Intent;

    const-string v5, "android.settings.FASTLANE_SETTINGS"

    invoke-direct {v4, v5}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 364
    .local v4, "intent":Landroid/content/Intent;
    const/high16 v5, 0x4000000

    invoke-virtual {v4, v5}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 365
    invoke-static {p1, v6, v4, v6}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v1

    .line 367
    .local v1, "contentIntent":Landroid/app/PendingIntent;
    new-instance v0, Landroid/widget/RemoteViews;

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v5

    const v6, 0x7f030006

    invoke-direct {v0, v5, v6}, Landroid/widget/RemoteViews;-><init>(Ljava/lang/String;I)V

    .line 369
    .local v0, "bigContentView":Landroid/widget/RemoteViews;
    new-instance v3, Lcom/nokia/fastlane/FastlaneItem;

    invoke-direct {v3}, Lcom/nokia/fastlane/FastlaneItem;-><init>()V

    .line 370
    .local v3, "flItem":Lcom/nokia/fastlane/FastlaneItem;
    iput-object v0, v3, Lcom/nokia/fastlane/FastlaneItem;->contentView:Landroid/widget/RemoteViews;

    .line 371
    iput-object v1, v3, Lcom/nokia/fastlane/FastlaneItem;->contentIntent:Landroid/app/PendingIntent;

    .line 372
    const-wide/16 v5, 0x1

    iput-wide v5, v3, Lcom/nokia/fastlane/FastlaneItem;->when:J

    .line 374
    new-instance v2, Lcom/nokia/fastlane/FastlaneManager;

    invoke-direct {v2, p1}, Lcom/nokia/fastlane/FastlaneManager;-><init>(Landroid/content/Context;)V

    .line 375
    .local v2, "fl":Lcom/nokia/fastlane/FastlaneManager;
    const-string v5, "welcome"

    const-wide/16 v6, 0x0

    invoke-virtual {v2, v5, v6, v7, v3}, Lcom/nokia/fastlane/FastlaneManager;->add(Ljava/lang/String;JLcom/nokia/fastlane/FastlaneItem;)V

    .line 376
    return-void
.end method

.method private deleteDuplicate(Lcom/nokia/homescreen/apps_menu/AppsMenuContent;Lcom/nokia/homescreen/apps_menu/items/ItemStructure;)I
    .locals 4
    .param p1, "storage"    # Lcom/nokia/homescreen/apps_menu/AppsMenuContent;
    .param p2, "item"    # Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    .prologue
    .line 346
    iget-object v1, p2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->source:Ljava/lang/String;

    iget-object v2, p2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->activity:Ljava/lang/String;

    invoke-virtual {p1, v1, v2}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->getItemId(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 347
    .local v0, "oldItemId":I
    const/4 v1, -0x1

    if-eq v1, v0, :cond_0

    .line 355
    const-string v1, "ReceiverService"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Existing item removed:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->source:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->activity:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 356
    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->removeItem(IZ)V

    .line 359
    :cond_0
    return v0
.end method

.method private deleteFastlaneItems(Ljava/lang/String;)V
    .locals 5
    .param p1, "pkg"    # Ljava/lang/String;

    .prologue
    const/4 v2, 0x0

    .line 243
    if-eqz p1, :cond_0

    .line 244
    invoke-virtual {p0}, Landroid/app/Service;->getApplication()Landroid/app/Application;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/ContextWrapper;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    sget-object v1, Lcom/nokia/homescreen/fastlane/provider/FastlaneDatabaseHelper;->CONTENT_URI:Landroid/net/Uri;

    const-string v2, "package=? OR intent_package=?"

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/String;

    const/4 v4, 0x0

    aput-object p1, v3, v4

    const/4 v4, 0x1

    aput-object p1, v3, v4

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/ContentResolver;->delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I

    .line 253
    :goto_0
    return-void

    .line 250
    :cond_0
    invoke-virtual {p0}, Landroid/app/Service;->getApplication()Landroid/app/Application;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/ContextWrapper;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    sget-object v1, Lcom/nokia/homescreen/fastlane/provider/FastlaneDatabaseHelper;->CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {v0, v1, v2, v2}, Landroid/content/ContentResolver;->delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I

    goto :goto_0
.end method

.method private sendBootValidationCompleted()V
    .locals 2

    .prologue
    .line 165
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.nokia.homescreen.BOOT_VALIDATION_COMPLETED"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 166
    .local v0, "intent":Landroid/content/Intent;
    invoke-virtual {p0, v0}, Landroid/content/ContextWrapper;->sendBroadcast(Landroid/content/Intent;)V

    .line 167
    return-void
.end method

.method private updateFastlaneItemsAvailibility(Ljava/util/ArrayList;Ljava/util/ArrayList;)V
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList",
            "<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/ArrayList",
            "<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .prologue
    .local p1, "availablePkgs":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .local p2, "unavailablePkgs":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    const/4 v11, 0x1

    const/4 v10, 0x0

    .line 176
    invoke-virtual {p0}, Landroid/app/Service;->getApplication()Landroid/app/Application;

    move-result-object v7

    invoke-virtual {v7}, Landroid/content/ContextWrapper;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    .line 177
    .local v2, "resolver":Landroid/content/ContentResolver;
    new-instance v5, Landroid/content/ContentValues;

    invoke-direct {v5}, Landroid/content/ContentValues;-><init>()V

    .line 178
    .local v5, "values":Landroid/content/ContentValues;
    const-string v3, ""

    .line 179
    .local v3, "selectionAvailable":Ljava/lang/String;
    const-string v4, ""

    .line 181
    .local v4, "selectionUnavailable":Ljava/lang/String;
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v7

    if-lez v7, :cond_1

    .line 182
    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .local v0, "i$":Ljava/util/Iterator;
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 183
    .local v1, "itm":Ljava/lang/String;
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "\""

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "\","

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_0

    .line 186
    .end local v1    # "itm":Ljava/lang/String;
    :cond_0
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v7

    add-int/lit8 v7, v7, -0x1

    invoke-virtual {v3, v10, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    .line 190
    .end local v0    # "i$":Ljava/util/Iterator;
    :cond_1
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v7

    if-lez v7, :cond_3

    .line 191
    invoke-virtual {p2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .restart local v0    # "i$":Ljava/util/Iterator;
    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 192
    .restart local v1    # "itm":Ljava/lang/String;
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "\""

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "\","

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    goto :goto_1

    .line 195
    .end local v1    # "itm":Ljava/lang/String;
    :cond_2
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v7

    add-int/lit8 v7, v7, -0x1

    invoke-virtual {v4, v10, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    .line 200
    .end local v0    # "i$":Ljava/util/Iterator;
    :cond_3
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v7

    if-lez v7, :cond_4

    .line 201
    const-string v6, "intent_package !=?  OR package !=? "

    .line 206
    .local v6, "where":Ljava/lang/String;
    const-string v7, "app_available"

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v5, v7, v8}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 207
    sget-object v7, Lcom/nokia/homescreen/fastlane/provider/FastlaneDatabaseHelper;->CONTENT_URI:Landroid/net/Uri;

    const/4 v8, 0x2

    new-array v8, v8, [Ljava/lang/String;

    const-string v9, "android"

    aput-object v9, v8, v10

    const-string v9, "android"

    aput-object v9, v8, v11

    invoke-virtual {v2, v7, v5, v6, v8}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 208
    invoke-virtual {v5}, Landroid/content/ContentValues;->clear()V

    .line 210
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "(intent_package IN("

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, ") OR "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "package"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " IN("

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "))"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v7

    if-lez v7, :cond_5

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, " AND (intent_package NOT IN("

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v9, ") AND "

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v9, "package"

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v9, " NOT IN("

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v9, ")"

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    :goto_2
    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 220
    const-string v7, "app_available"

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v5, v7, v8}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 221
    sget-object v7, Lcom/nokia/homescreen/fastlane/provider/FastlaneDatabaseHelper;->CONTENT_URI:Landroid/net/Uri;

    const/4 v8, 0x0

    invoke-virtual {v2, v7, v5, v6, v8}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 223
    .end local v6    # "where":Ljava/lang/String;
    :cond_4
    return-void

    .line 210
    .restart local v6    # "where":Ljava/lang/String;
    :cond_5
    const-string v7, ""

    goto :goto_2
.end method

.method private validateFastlaneItems(Landroid/content/Context;)V
    .locals 8
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    .line 136
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v4

    .line 137
    .local v4, "pm":Landroid/content/pm/PackageManager;
    const/16 v6, 0x2000

    invoke-virtual {v4, v6}, Landroid/content/pm/PackageManager;->getInstalledPackages(I)Ljava/util/List;

    move-result-object v3

    .line 138
    .local v3, "pkgs":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/PackageInfo;>;"
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 139
    .local v0, "available":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 141
    .local v5, "unavailable":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .local v1, "i$":Ljava/util/Iterator;
    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/pm/PackageInfo;

    .line 143
    .local v2, "pkg":Landroid/content/pm/PackageInfo;
    iget-object v6, v2, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    const-string v7, "android"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_0

    .line 146
    iget-object v6, v2, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget v6, v6, Landroid/content/pm/ApplicationInfo;->flags:I

    const/high16 v7, 0x1000000

    and-int/2addr v6, v7

    if-eqz v6, :cond_1

    .line 147
    iget-object v6, v2, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 149
    :cond_1
    iget-object v6, v2, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 156
    .end local v2    # "pkg":Landroid/content/pm/PackageInfo;
    :cond_2
    invoke-direct {p0, v0, v5}, Lcom/nokia/homescreen/receivers/ReceiverService;->updateFastlaneItemsAvailibility(Ljava/util/ArrayList;Ljava/util/ArrayList;)V

    .line 158
    invoke-direct {p0}, Lcom/nokia/homescreen/receivers/ReceiverService;->clearOngoingFastlaneItems()V

    .line 159
    return-void
.end method


# virtual methods
.method protected onHandleIntent(Landroid/content/Intent;)V
    .locals 11
    .param p1, "intent"    # Landroid/content/Intent;

    .prologue
    const/4 v10, 0x0

    const/4 v9, 0x1

    .line 55
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    .line 56
    .local v0, "action":Ljava/lang/String;
    const-string v8, "package_name"

    invoke-virtual {p1, v8}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 57
    .local v4, "pkg":Ljava/lang/String;
    const-string v8, "android.intent.extra.REPLACING"

    invoke-virtual {p1, v8, v10}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v5

    .line 59
    .local v5, "replacing":Z
    invoke-virtual {p0}, Landroid/app/Service;->getApplication()Landroid/app/Application;

    move-result-object v2

    .line 60
    .local v2, "context":Landroid/content/Context;
    invoke-static {v2}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->getInstance(Landroid/content/Context;)Lcom/nokia/homescreen/apps_menu/AppsMenuContent;

    move-result-object v6

    .line 62
    .local v6, "storage":Lcom/nokia/homescreen/apps_menu/AppsMenuContent;
    const-string v8, "android.intent.action.PACKAGE_CHANGED"

    invoke-virtual {v8, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_2

    .line 63
    new-array v8, v9, [Ljava/lang/String;

    aput-object v4, v8, v10

    invoke-virtual {v6, v8}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->validatePackages([Ljava/lang/String;)Z

    move-result v1

    .line 64
    .local v1, "changed":Z
    invoke-virtual {v6}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->validateWidgetDBEntries()Z

    move-result v7

    .line 65
    .local v7, "widgetChanged":Z
    if-nez v1, :cond_0

    if-eqz v7, :cond_1

    .line 66
    :cond_0
    invoke-direct {p0, v4}, Lcom/nokia/homescreen/receivers/ReceiverService;->deleteFastlaneItems(Ljava/lang/String;)V

    .line 133
    .end local v1    # "changed":Z
    .end local v7    # "widgetChanged":Z
    :cond_1
    :goto_0
    return-void

    .line 69
    :cond_2
    const-string v8, "android.intent.action.PACKAGE_ADDED"

    invoke-virtual {v8, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_3

    .line 70
    invoke-direct {p0, v2, v6, v4, v5}, Lcom/nokia/homescreen/receivers/ReceiverService;->addPackage(Landroid/content/Context;Lcom/nokia/homescreen/apps_menu/AppsMenuContent;Ljava/lang/String;Z)V

    .line 71
    if-ne v5, v9, :cond_1

    .line 72
    invoke-virtual {v6}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->validateWidgetDBEntries()Z

    goto :goto_0

    .line 75
    :cond_3
    const-string v8, "android.intent.action.PACKAGE_REPLACED"

    invoke-virtual {v8, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_4

    .line 76
    invoke-virtual {v6, v4}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->removeFromDeleted(Ljava/lang/String;)V

    goto :goto_0

    .line 78
    :cond_4
    const-string v8, "android.intent.action.PACKAGE_REMOVED"

    invoke-virtual {v8, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_6

    .line 79
    if-ne v9, v5, :cond_5

    .line 81
    invoke-virtual {v6, v4}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->moveToDeleted(Ljava/lang/String;)V

    .line 82
    invoke-virtual {v6, v4, v10}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->removeItem(Ljava/lang/String;Z)V

    goto :goto_0

    .line 84
    :cond_5
    invoke-direct {p0, v4}, Lcom/nokia/homescreen/receivers/ReceiverService;->deleteFastlaneItems(Ljava/lang/String;)V

    .line 85
    invoke-virtual {v6, v4, v9}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->removeItem(Ljava/lang/String;Z)V

    goto :goto_0

    .line 87
    :cond_6
    const-string v8, "android.intent.action.EXTERNAL_APPLICATIONS_AVAILABLE"

    invoke-virtual {v8, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_7

    .line 88
    const-string v8, "android.intent.extra.changed_package_list"

    invoke-virtual {p1, v8}, Landroid/content/Intent;->getStringArrayExtra(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    .line 89
    .local v3, "packages":[Ljava/lang/String;
    if-eqz v3, :cond_1

    array-length v8, v3

    if-lez v8, :cond_1

    .line 90
    invoke-virtual {v6, v3}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->validatePackages([Ljava/lang/String;)Z

    goto :goto_0

    .line 92
    .end local v3    # "packages":[Ljava/lang/String;
    :cond_7
    const-string v8, "android.intent.action.EXTERNAL_APPLICATIONS_UNAVAILABLE"

    invoke-virtual {v8, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_8

    .line 93
    const-string v8, "android.intent.extra.changed_package_list"

    invoke-virtual {p1, v8}, Landroid/content/Intent;->getStringArrayExtra(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    .line 94
    .restart local v3    # "packages":[Ljava/lang/String;
    if-eqz v3, :cond_1

    array-length v8, v3

    if-lez v8, :cond_1

    .line 95
    invoke-virtual {v6, v3}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->removeWidgets([Ljava/lang/String;)Z

    move-result v8

    if-ne v9, v8, :cond_1

    .line 96
    const/4 v8, 0x5

    const/4 v9, -0x1

    invoke-virtual {v6, v8, v9}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->notifyChanged(II)V

    goto :goto_0

    .line 99
    .end local v3    # "packages":[Ljava/lang/String;
    :cond_8
    const-string v8, "android.intent.action.MEDIA_MOUNTED"

    invoke-virtual {v8, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_9

    .line 100
    invoke-virtual {v6}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->validateFull()V

    goto :goto_0

    .line 101
    :cond_9
    const-string v8, "android.intent.action.LOCALE_CHANGED"

    invoke-virtual {v8, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_a

    .line 103
    invoke-virtual {v6, v9}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->updatePackages(Z)V

    goto/16 :goto_0

    .line 104
    :cond_a
    const-string v8, "com.nokia.nokiavariantmanager.intent.VARIANT_SET"

    invoke-virtual {v8, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_b

    const-string v8, "com.nokia.homescreen.intent.REINIT"

    invoke-virtual {v8, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_c

    .line 106
    :cond_b
    invoke-static {v2, v9}, Lcom/nokia/homescreen/utils/HomescreenSettings;->SetHomeCustomizationState(Landroid/content/Context;I)V

    .line 108
    invoke-virtual {v6}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->updateHomeContent()I

    .line 109
    invoke-virtual {v6}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->handleVariantBackground()V

    goto/16 :goto_0

    .line 110
    :cond_c
    const-string v8, "com.nokia.homescreen.intent.PENDING_WIDGET_INSTALL"

    invoke-virtual {v8, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_d

    .line 111
    invoke-virtual {v6}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->addVariantWidget()I

    goto/16 :goto_0

    .line 112
    :cond_d
    const-string v8, "android.intent.action.BOOT_COMPLETED"

    invoke-virtual {v8, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_f

    .line 113
    invoke-virtual {v6}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->validateFull()V

    .line 115
    invoke-direct {p0, v2}, Lcom/nokia/homescreen/receivers/ReceiverService;->validateFastlaneItems(Landroid/content/Context;)V

    .line 116
    invoke-static {v2}, Lcom/nokia/homescreen/utils/HomescreenSettings;->needToShowFastlaneWelcomeItem(Landroid/content/Context;)Z

    move-result v8

    if-eqz v8, :cond_e

    .line 117
    invoke-direct {p0, v2}, Lcom/nokia/homescreen/receivers/ReceiverService;->createFastlaneWelcomeItem(Landroid/content/Context;)V

    .line 120
    :cond_e
    invoke-direct {p0}, Lcom/nokia/homescreen/receivers/ReceiverService;->sendBootValidationCompleted()V

    goto/16 :goto_0

    .line 121
    :cond_f
    const-string v8, "com.nokia.homescreen.FULL_VALIDATION"

    invoke-virtual {v8, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_10

    .line 122
    invoke-virtual {v6}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->validateFull()V

    goto/16 :goto_0

    .line 123
    :cond_10
    const-string v8, "com.android.launcher.action.INSTALL_SHORTCUT"

    invoke-virtual {v8, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_11

    .line 124
    invoke-virtual {v6, v2, p1}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->installDeeplink(Landroid/content/Context;Landroid/content/Intent;)V

    goto/16 :goto_0

    .line 125
    :cond_11
    const-string v8, "com.android.launcher.action.UNINSTALL_SHORTCUT"

    invoke-virtual {v8, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_12

    .line 126
    invoke-virtual {v6, v2, p1}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->uninstallDeeplink(Landroid/content/Context;Landroid/content/Intent;)V

    goto/16 :goto_0

    .line 127
    :cond_12
    const-string v8, "com.android.launcher.action.UPDATE_SHORTCUT"

    invoke-virtual {v8, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_13

    .line 128
    invoke-virtual {v6, v2, p1}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->updateDeeplink(Landroid/content/Context;Landroid/content/Intent;)V

    goto/16 :goto_0

    .line 129
    :cond_13
    const-string v8, "com.symphonyteleca.update.INSTALLED"

    invoke-virtual {v8, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_1

    .line 130
    const/4 v8, 0x0

    invoke-direct {p0, v8}, Lcom/nokia/homescreen/receivers/ReceiverService;->deleteFastlaneItems(Ljava/lang/String;)V

    .line 131
    invoke-direct {p0, v2}, Lcom/nokia/homescreen/receivers/ReceiverService;->createFastlaneWelcomeItem(Landroid/content/Context;)V

    goto/16 :goto_0
.end method
