.class public Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider;
.super Landroid/content/ContentProvider;
.source "FastlaneProvider.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider$2;,
        Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider$Operation;,
        Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider$QueueItem;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String;

.field private static final mFollowAppSetting:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private mExecutor:Ljava/util/concurrent/ScheduledThreadPoolExecutor;

.field private mOpenHelper:Landroid/database/sqlite/SQLiteOpenHelper;

.field private mQueue:Ljava/util/concurrent/CopyOnWriteArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArrayList",
            "<",
            "Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider$QueueItem;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .prologue
    .line 36
    const-class v0, Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider;->TAG:Ljava/lang/String;

    .line 151
    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "com.android.music"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "com.android.gallery3d"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "com.caf.fmradio"

    aput-object v2, v0, v1

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider;->mFollowAppSetting:Ljava/util/List;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .prologue
    .line 34
    invoke-direct {p0}, Landroid/content/ContentProvider;-><init>()V

    .line 146
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v0, p0, Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider;->mQueue:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 332
    return-void
.end method

.method static synthetic access$000(Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider;)Ljava/util/concurrent/CopyOnWriteArrayList;
    .locals 1
    .param p0, "x0"    # Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider;

    .prologue
    .line 34
    iget-object v0, p0, Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider;->mQueue:Ljava/util/concurrent/CopyOnWriteArrayList;

    return-object v0
.end method

.method static synthetic access$100(Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider;)Ljava/util/concurrent/ScheduledThreadPoolExecutor;
    .locals 1
    .param p0, "x0"    # Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider;

    .prologue
    .line 34
    iget-object v0, p0, Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider;->mExecutor:Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    return-object v0
.end method

.method static synthetic access$102(Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider;Ljava/util/concurrent/ScheduledThreadPoolExecutor;)Ljava/util/concurrent/ScheduledThreadPoolExecutor;
    .locals 0
    .param p0, "x0"    # Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider;
    .param p1, "x1"    # Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    .prologue
    .line 34
    iput-object p1, p0, Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider;->mExecutor:Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    return-object p1
.end method

.method static synthetic access$200(Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider;Ljava/util/Iterator;)V
    .locals 0
    .param p0, "x0"    # Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider;
    .param p1, "x1"    # Ljava/util/Iterator;

    .prologue
    .line 34
    invoke-direct {p0, p1}, Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider;->processQueue(Ljava/util/Iterator;)V

    return-void
.end method

.method private declared-synchronized addItemToQueue(Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider$QueueItem;)V
    .locals 7
    .param p1, "item"    # Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider$QueueItem;

    .prologue
    .line 158
    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider;->mQueue:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    .line 159
    iget-object v0, p0, Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider;->mExecutor:Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    if-nez v0, :cond_0

    .line 160
    invoke-direct {p0, p1}, Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider;->processItem(Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider$QueueItem;)V

    .line 161
    new-instance v0, Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/concurrent/ScheduledThreadPoolExecutor;-><init>(I)V

    iput-object v0, p0, Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider;->mExecutor:Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    .line 163
    iget-object v0, p0, Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider;->mExecutor:Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    new-instance v1, Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider$1;

    invoke-direct {v1, p0}, Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider$1;-><init>(Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider;)V

    const-wide/16 v2, 0x7d0

    const-wide/16 v4, 0x7d0

    sget-object v6, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual/range {v0 .. v6}, Ljava/util/concurrent/ScheduledThreadPoolExecutor;->scheduleWithFixedDelay(Ljava/lang/Runnable;JJLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 183
    :goto_0
    monitor-exit p0

    return-void

    .line 181
    :cond_0
    :try_start_1
    iget-object v0, p0, Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider;->mQueue:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 158
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method private deleteFromDb(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I
    .locals 5
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "whereClause"    # Ljava/lang/String;
    .param p3, "whereArgs"    # [Ljava/lang/String;

    .prologue
    .line 250
    const/4 v0, 0x0

    .line 252
    .local v0, "count":I
    :try_start_0
    iget-object v3, p0, Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider;->mOpenHelper:Landroid/database/sqlite/SQLiteOpenHelper;

    invoke-virtual {v3}, Landroid/database/sqlite/SQLiteOpenHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v1

    .line 253
    .local v1, "db":Landroid/database/sqlite/SQLiteDatabase;
    const-string v3, "fastlane_items"

    invoke-virtual {v1, v3, p2, p3}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v0

    .line 254
    invoke-virtual {p0}, Landroid/content/ContentProvider;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    const/4 v4, 0x0

    invoke-virtual {v3, p1, v4}, Landroid/content/ContentResolver;->notifyChange(Landroid/net/Uri;Landroid/database/ContentObserver;)V
    :try_end_0
    .catch Landroid/database/SQLException; {:try_start_0 .. :try_end_0} :catch_0

    .line 259
    .end local v1    # "db":Landroid/database/sqlite/SQLiteDatabase;
    :goto_0
    return v0

    .line 255
    :catch_0
    move-exception v2

    .line 256
    .local v2, "sqle":Landroid/database/SQLException;
    sget-object v3, Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider;->TAG:Ljava/lang/String;

    const-string v4, "Fastlane database (fastlane.db) delete operation failed"

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 257
    invoke-virtual {v2}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_0
.end method

.method private getIdentification(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    .param p1, "pkg"    # Ljava/lang/String;
    .param p2, "tag"    # Ljava/lang/String;
    .param p3, "id"    # Ljava/lang/String;

    .prologue
    .line 139
    if-nez p3, :cond_0

    .line 140
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "package="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "&tag="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "&id=%"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 142
    :goto_0
    return-object v0

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "package="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "&tag="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "&id="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0
.end method

.method private getShowFastlaneItemSetting(Ljava/lang/String;)Z
    .locals 5
    .param p1, "packageName"    # Ljava/lang/String;

    .prologue
    const/4 v3, 0x1

    .line 194
    invoke-virtual {p0}, Landroid/content/ContentProvider;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 195
    .local v0, "cr":Landroid/content/ContentResolver;
    const-string v1, "fastlane_show_notifications"

    .line 196
    .local v1, "settingAll":Ljava/lang/String;
    const-string v2, "fastlane_notification_"

    .line 200
    .local v2, "settingOne":Ljava/lang/String;
    sget-object v4, Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider;->mFollowAppSetting:Ljava/util/List;

    invoke-interface {v4, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 201
    const-string v1, "fastlane_show_apps"

    .line 202
    const-string v2, "fastlane_application_"

    .line 205
    :cond_0
    const-string v4, "android"

    invoke-virtual {v4, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 216
    :cond_1
    :goto_0
    return v3

    .line 210
    :cond_2
    invoke-static {v0, v1, v3}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v4

    if-ne v4, v3, :cond_3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4, v3}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v4

    if-eq v4, v3, :cond_1

    .line 216
    :cond_3
    const/4 v3, 0x0

    goto :goto_0
.end method

.method private insertToDb(Landroid/content/ContentValues;)V
    .locals 9
    .param p1, "values"    # Landroid/content/ContentValues;

    .prologue
    .line 264
    :try_start_0
    iget-object v6, p0, Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider;->mOpenHelper:Landroid/database/sqlite/SQLiteOpenHelper;

    invoke-virtual {v6}, Landroid/database/sqlite/SQLiteOpenHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    .line 265
    .local v0, "db":Landroid/database/sqlite/SQLiteDatabase;
    const-string v6, "fastlane_items"

    const/4 v7, 0x0

    const/4 v8, 0x5

    invoke-virtual {v0, v6, v7, p1, v8}, Landroid/database/sqlite/SQLiteDatabase;->insertWithOnConflict(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;I)J

    move-result-wide v2

    .line 268
    .local v2, "rowId":J
    const-wide/16 v6, 0x0

    cmp-long v6, v2, v6

    if-lez v6, :cond_0

    .line 269
    sget-object v6, Lcom/nokia/homescreen/fastlane/provider/FastlaneDatabaseHelper;->CONTENT_URI:Landroid/net/Uri;

    invoke-static {v6, v2, v3}, Landroid/content/ContentUris;->withAppendedId(Landroid/net/Uri;J)Landroid/net/Uri;

    move-result-object v1

    .line 270
    .local v1, "itemUri":Landroid/net/Uri;
    invoke-virtual {p0}, Landroid/content/ContentProvider;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v6

    const/4 v7, 0x0

    invoke-virtual {v6, v1, v7}, Landroid/content/ContentResolver;->notifyChange(Landroid/net/Uri;Landroid/database/ContentObserver;)V

    .line 271
    invoke-direct {p0}, Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider;->restrictItemsCount()V
    :try_end_0
    .catch Landroid/database/sqlite/SQLiteFullException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Landroid/database/SQLException; {:try_start_0 .. :try_end_0} :catch_1

    .line 280
    .end local v0    # "db":Landroid/database/sqlite/SQLiteDatabase;
    .end local v1    # "itemUri":Landroid/net/Uri;
    .end local v2    # "rowId":J
    :cond_0
    :goto_0
    return-void

    .line 273
    :catch_0
    move-exception v5

    .line 274
    .local v5, "sqlfe":Landroid/database/sqlite/SQLiteFullException;
    sget-object v6, Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider;->TAG:Ljava/lang/String;

    const-string v7, "Fastlane database (fastlane.db) is full"

    invoke-static {v6, v7}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 275
    invoke-virtual {v5}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_0

    .line 276
    .end local v5    # "sqlfe":Landroid/database/sqlite/SQLiteFullException;
    :catch_1
    move-exception v4

    .line 277
    .local v4, "sqle":Landroid/database/SQLException;
    sget-object v6, Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider;->TAG:Ljava/lang/String;

    const-string v7, "Fastlane database (fastlane.db) insert operation failed"

    invoke-static {v6, v7}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 278
    invoke-virtual {v4}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_0
.end method

.method private processItem(Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider$QueueItem;)V
    .locals 5
    .param p1, "item"    # Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider$QueueItem;

    .prologue
    const/4 v2, 0x1

    const/4 v4, 0x0

    .line 220
    sget-object v0, Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider$2;->$SwitchMap$com$nokia$homescreen$fastlane$provider$FastlaneProvider$Operation:[I

    iget-object v1, p1, Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider$QueueItem;->operation:Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider$Operation;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_0

    .line 246
    :goto_0
    return-void

    .line 223
    :pswitch_0
    iget-object v0, p1, Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider$QueueItem;->uri:Landroid/net/Uri;

    const-string v1, "identification like ?"

    new-array v2, v2, [Ljava/lang/String;

    iget-object v3, p1, Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider$QueueItem;->identification:Ljava/lang/String;

    aput-object v3, v2, v4

    invoke-direct {p0, v0, v1, v2}, Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider;->deleteFromDb(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I

    goto :goto_0

    .line 229
    :pswitch_1
    iget-object v0, p1, Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider$QueueItem;->values:Landroid/content/ContentValues;

    const-string v1, "package"

    invoke-virtual {v0, v1}, Landroid/content/ContentValues;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider;->getShowFastlaneItemSetting(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 231
    iget-object v0, p1, Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider$QueueItem;->values:Landroid/content/ContentValues;

    invoke-direct {p0, v0}, Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider;->insertToDb(Landroid/content/ContentValues;)V

    goto :goto_0

    .line 237
    :cond_0
    iget-object v0, p1, Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider$QueueItem;->uri:Landroid/net/Uri;

    const-string v1, "identification like ?"

    new-array v2, v2, [Ljava/lang/String;

    iget-object v3, p1, Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider$QueueItem;->identification:Ljava/lang/String;

    aput-object v3, v2, v4

    invoke-direct {p0, v0, v1, v2}, Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider;->deleteFromDb(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I

    goto :goto_0

    .line 220
    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method private processQueue(Ljava/util/Iterator;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Iterator",
            "<",
            "Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider$QueueItem;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 187
    .local p1, "iterator":Ljava/util/Iterator;, "Ljava/util/Iterator<Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider$QueueItem;>;"
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 188
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider$QueueItem;

    invoke-direct {p0, v0}, Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider;->processItem(Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider$QueueItem;)V

    goto :goto_0

    .line 191
    :cond_0
    return-void
.end method

.method private restrictItemsCount()V
    .locals 9

    .prologue
    const/4 v4, 0x0

    const/16 v8, 0x3c

    .line 283
    sget-object v1, Lcom/nokia/homescreen/fastlane/provider/FastlaneDatabaseHelper;->CONTENT_URI:Landroid/net/Uri;

    const/4 v0, 0x1

    new-array v2, v0, [Ljava/lang/String;

    const/4 v0, 0x0

    const-string v3, "_id"

    aput-object v3, v2, v0

    const-string v3, "category=4"

    const-string v5, "timestamp ASC"

    move-object v0, p0

    invoke-virtual/range {v0 .. v5}, Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v7

    .line 290
    .local v7, "cursor":Landroid/database/Cursor;
    if-eqz v7, :cond_1

    .line 291
    invoke-interface {v7}, Landroid/database/Cursor;->getCount()I

    move-result v0

    if-le v0, v8, :cond_0

    .line 292
    invoke-interface {v7}, Landroid/database/Cursor;->getCount()I

    move-result v6

    .local v6, "count":I
    :goto_0
    if-le v6, v8, :cond_0

    .line 293
    invoke-interface {v7}, Landroid/database/Cursor;->moveToNext()Z

    move-result v0

    if-nez v0, :cond_2

    .line 302
    .end local v6    # "count":I
    :cond_0
    invoke-interface {v7}, Landroid/database/Cursor;->close()V

    .line 304
    :cond_1
    return-void

    .line 296
    .restart local v6    # "count":I
    :cond_2
    sget-object v0, Lcom/nokia/homescreen/fastlane/provider/FastlaneDatabaseHelper;->CONTENT_URI:Landroid/net/Uri;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "_id="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "_id"

    invoke-interface {v7, v2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v2

    invoke-interface {v7, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1, v4}, Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider;->delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I

    .line 292
    add-int/lit8 v6, v6, -0x1

    goto :goto_0
.end method


# virtual methods
.method public delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I
    .locals 7
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "where"    # Ljava/lang/String;
    .param p3, "whereArgs"    # [Ljava/lang/String;

    .prologue
    .line 108
    const/4 v6, 0x0

    .line 109
    .local v6, "count":I
    invoke-virtual {p1}, Landroid/net/Uri;->getQuery()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 112
    const-string v0, "package"

    invoke-virtual {p1, v0}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "tag"

    invoke-virtual {p1, v1}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "id"

    invoke-virtual {p1, v2}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v0, v1, v2}, Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider;->getIdentification(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 114
    .local v3, "identification":Ljava/lang/String;
    new-instance v0, Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider$QueueItem;

    sget-object v2, Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider$Operation;->DELETE:Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider$Operation;

    const/4 v4, 0x0

    move-object v1, p0

    move-object v5, p1

    invoke-direct/range {v0 .. v5}, Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider$QueueItem;-><init>(Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider;Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider$Operation;Ljava/lang/String;Landroid/content/ContentValues;Landroid/net/Uri;)V

    invoke-direct {p0, v0}, Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider;->addItemToQueue(Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider$QueueItem;)V

    .line 120
    .end local v3    # "identification":Ljava/lang/String;
    :goto_0
    return v6

    .line 118
    :cond_0
    invoke-direct {p0, p1, p2, p3}, Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider;->deleteFromDb(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v6

    goto :goto_0
.end method

.method public getType(Landroid/net/Uri;)Ljava/lang/String;
    .locals 1
    .param p1, "uri"    # Landroid/net/Uri;

    .prologue
    .line 79
    const/4 v0, 0x0

    return-object v0
.end method

.method public insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;
    .locals 6
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "values"    # Landroid/content/ContentValues;

    .prologue
    .line 89
    const-string v0, "package"

    invoke-virtual {p1, v0}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "tag"

    invoke-virtual {p1, v1}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "id"

    invoke-virtual {p1, v2}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v0, v1, v2}, Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider;->getIdentification(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 92
    .local v3, "identification":Ljava/lang/String;
    const-string v0, "identification"

    invoke-virtual {p2, v0, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 93
    const-string v0, "package"

    const-string v1, "package"

    invoke-virtual {p1, v1}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v0, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 95
    const-string v0, "intent_package"

    const-string v1, "intent_package"

    invoke-virtual {p1, v1}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v0, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 98
    new-instance v0, Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider$QueueItem;

    sget-object v2, Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider$Operation;->INSERT:Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider$Operation;

    move-object v1, p0

    move-object v4, p2

    move-object v5, p1

    invoke-direct/range {v0 .. v5}, Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider$QueueItem;-><init>(Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider;Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider$Operation;Ljava/lang/String;Landroid/content/ContentValues;Landroid/net/Uri;)V

    invoke-direct {p0, v0}, Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider;->addItemToQueue(Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider$QueueItem;)V

    .line 99
    const/4 v0, 0x0

    return-object v0
.end method

.method public onCreate()Z
    .locals 2

    .prologue
    .line 49
    new-instance v0, Lcom/nokia/homescreen/fastlane/provider/FastlaneDatabaseHelper;

    invoke-virtual {p0}, Landroid/content/ContentProvider;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/nokia/homescreen/fastlane/provider/FastlaneDatabaseHelper;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider;->mOpenHelper:Landroid/database/sqlite/SQLiteOpenHelper;

    .line 51
    const/4 v0, 0x1

    return v0
.end method

.method public query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    .locals 9
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "projection"    # [Ljava/lang/String;
    .param p3, "selection"    # Ljava/lang/String;
    .param p4, "selectionArgs"    # [Ljava/lang/String;
    .param p5, "sortOrder"    # Ljava/lang/String;

    .prologue
    const/4 v5, 0x0

    .line 62
    new-instance v0, Landroid/database/sqlite/SQLiteQueryBuilder;

    invoke-direct {v0}, Landroid/database/sqlite/SQLiteQueryBuilder;-><init>()V

    .line 63
    .local v0, "qb":Landroid/database/sqlite/SQLiteQueryBuilder;
    const-string v2, "fastlane_items"

    invoke-virtual {v0, v2}, Landroid/database/sqlite/SQLiteQueryBuilder;->setTables(Ljava/lang/String;)V

    .line 65
    iget-object v2, p0, Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider;->mOpenHelper:Landroid/database/sqlite/SQLiteOpenHelper;

    invoke-virtual {v2}, Landroid/database/sqlite/SQLiteOpenHelper;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v1

    .local v1, "db":Landroid/database/sqlite/SQLiteDatabase;
    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v6, v5

    move-object v7, p5

    .line 67
    invoke-virtual/range {v0 .. v7}, Landroid/database/sqlite/SQLiteQueryBuilder;->query(Landroid/database/sqlite/SQLiteDatabase;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v8

    .line 70
    .local v8, "c":Landroid/database/Cursor;
    invoke-virtual {p0}, Landroid/content/ContentProvider;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    invoke-interface {v8, v2, p1}, Landroid/database/Cursor;->setNotificationUri(Landroid/content/ContentResolver;Landroid/net/Uri;)V

    .line 71
    return-object v8
.end method

.method public update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
    .locals 4
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "values"    # Landroid/content/ContentValues;
    .param p3, "where"    # Ljava/lang/String;
    .param p4, "whereArgs"    # [Ljava/lang/String;

    .prologue
    .line 128
    iget-object v2, p0, Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider;->mOpenHelper:Landroid/database/sqlite/SQLiteOpenHelper;

    invoke-virtual {v2}, Landroid/database/sqlite/SQLiteOpenHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v1

    .line 129
    .local v1, "db":Landroid/database/sqlite/SQLiteDatabase;
    const/4 v0, 0x0

    .line 132
    .local v0, "count":I
    const-string v2, "fastlane_items"

    invoke-virtual {v1, v2, p2, p3, p4}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v0

    .line 134
    invoke-virtual {p0}, Landroid/content/ContentProvider;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v2, p1, v3}, Landroid/content/ContentResolver;->notifyChange(Landroid/net/Uri;Landroid/database/ContentObserver;)V

    .line 135
    return v0
.end method
