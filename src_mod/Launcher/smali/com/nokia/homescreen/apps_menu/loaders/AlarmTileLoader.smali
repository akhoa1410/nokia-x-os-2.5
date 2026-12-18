.class public Lcom/nokia/homescreen/apps_menu/loaders/AlarmTileLoader;
.super Lcom/nokia/homescreen/utils/BaseLoaderTemplate;
.source "AlarmTileLoader.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/nokia/homescreen/utils/BaseLoaderTemplate",
        "<",
        "Ljava/lang/Long;",
        ">;"
    }
.end annotation


# instance fields
.field private mObserver:Landroid/support/v4/content/Loader$ForceLoadContentObserver;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/support/v4/content/Loader",
            "<",
            "Ljava/lang/Long;",
            ">.Force",
            "LoadContentObserver;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    .line 31
    invoke-direct {p0, p1}, Lcom/nokia/homescreen/utils/BaseLoaderTemplate;-><init>(Landroid/content/Context;)V

    .line 32
    return-void
.end method


# virtual methods
.method public loadInBackground()Ljava/lang/Long;
    .locals 6

    .prologue
    .line 38
    const/4 v0, 0x0

    .line 39
    .local v0, "data":Ljava/lang/Long;
    invoke-virtual {p0}, Landroid/support/v4/content/Loader;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    const-string v5, "next_alarm_raw_data"

    invoke-static {v4, v5}, Landroid/provider/Settings$System;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 41
    .local v3, "nextAlarm":Ljava/lang/String;
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_0

    .line 43
    :try_start_0
    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2, v3}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 44
    .local v2, "ja":Lorg/json/JSONArray;
    const/4 v4, 0x0

    invoke-virtual {v2, v4}, Lorg/json/JSONArray;->getLong(I)J

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v0

    .line 50
    .end local v2    # "ja":Lorg/json/JSONArray;
    :cond_0
    :goto_0
    return-object v0

    .line 45
    :catch_0
    move-exception v1

    .line 46
    .local v1, "e":Lorg/json/JSONException;
    const-string v4, "AlarmTileLoader"

    const-string v5, "Cannot parce next_alarm_raw_data"

    invoke-static {v4, v5, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 47
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public bridge synthetic loadInBackground()Ljava/lang/Object;
    .locals 1

    .prologue
    .line 24
    invoke-virtual {p0}, Lcom/nokia/homescreen/apps_menu/loaders/AlarmTileLoader;->loadInBackground()Ljava/lang/Long;

    move-result-object v0

    return-object v0
.end method

.method protected registerObservers()V
    .locals 4

    .prologue
    .line 55
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/loaders/AlarmTileLoader;->mObserver:Landroid/support/v4/content/Loader$ForceLoadContentObserver;

    if-nez v0, :cond_0

    .line 56
    new-instance v0, Landroid/support/v4/content/Loader$ForceLoadContentObserver;

    invoke-direct {v0, p0}, Landroid/support/v4/content/Loader$ForceLoadContentObserver;-><init>(Landroid/support/v4/content/Loader;)V

    iput-object v0, p0, Lcom/nokia/homescreen/apps_menu/loaders/AlarmTileLoader;->mObserver:Landroid/support/v4/content/Loader$ForceLoadContentObserver;

    .line 57
    invoke-virtual {p0}, Landroid/support/v4/content/Loader;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "next_alarm_raw_data"

    invoke-static {v1}, Landroid/provider/Settings$System;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    const/4 v2, 0x1

    iget-object v3, p0, Lcom/nokia/homescreen/apps_menu/loaders/AlarmTileLoader;->mObserver:Landroid/support/v4/content/Loader$ForceLoadContentObserver;

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 61
    :cond_0
    return-void
.end method

.method protected unregisterObservers()V
    .locals 2

    .prologue
    .line 65
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/loaders/AlarmTileLoader;->mObserver:Landroid/support/v4/content/Loader$ForceLoadContentObserver;

    if-eqz v0, :cond_0

    .line 66
    invoke-virtual {p0}, Landroid/support/v4/content/Loader;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object v1, p0, Lcom/nokia/homescreen/apps_menu/loaders/AlarmTileLoader;->mObserver:Landroid/support/v4/content/Loader$ForceLoadContentObserver;

    invoke-virtual {v0, v1}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V

    .line 68
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/nokia/homescreen/apps_menu/loaders/AlarmTileLoader;->mObserver:Landroid/support/v4/content/Loader$ForceLoadContentObserver;

    .line 70
    :cond_0
    return-void
.end method
