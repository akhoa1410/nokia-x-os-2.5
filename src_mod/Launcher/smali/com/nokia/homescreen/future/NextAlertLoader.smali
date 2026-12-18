.class public Lcom/nokia/homescreen/future/NextAlertLoader;
.super Lcom/nokia/homescreen/utils/BaseLoaderTemplate;
.source "NextAlertLoader.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/nokia/homescreen/future/NextAlertLoader$ForceLoadContentObserver;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/nokia/homescreen/utils/BaseLoaderTemplate",
        "<",
        "Lcom/nokia/homescreen/future/FutureAlarmData;",
        ">;"
    }
.end annotation


# instance fields
.field private mHandler:Landroid/os/Handler;

.field private mObserver:Lcom/nokia/homescreen/future/NextAlertLoader$ForceLoadContentObserver;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    .line 54
    invoke-direct {p0, p1}, Lcom/nokia/homescreen/utils/BaseLoaderTemplate;-><init>(Landroid/content/Context;)V

    .line 55
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lcom/nokia/homescreen/future/NextAlertLoader;->mHandler:Landroid/os/Handler;

    .line 56
    return-void
.end method

.method static synthetic access$000(Lcom/nokia/homescreen/future/NextAlertLoader;)Landroid/os/Handler;
    .locals 1
    .param p0, "x0"    # Lcom/nokia/homescreen/future/NextAlertLoader;

    .prologue
    .line 26
    iget-object v0, p0, Lcom/nokia/homescreen/future/NextAlertLoader;->mHandler:Landroid/os/Handler;

    return-object v0
.end method


# virtual methods
.method public loadInBackground()Lcom/nokia/homescreen/future/FutureAlarmData;
    .locals 7

    .prologue
    .line 62
    const/4 v0, 0x0

    .line 63
    .local v0, "data":Lcom/nokia/homescreen/future/FutureAlarmData;
    invoke-virtual {p0}, Landroid/support/v4/content/Loader;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v5

    const-string v6, "next_alarm_raw_data"

    invoke-static {v5, v6}, Landroid/provider/Settings$System;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 65
    .local v4, "nextAlarm":Ljava/lang/String;
    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_0

    .line 67
    :try_start_0
    new-instance v3, Lorg/json/JSONArray;

    invoke-direct {v3, v4}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 68
    .local v3, "ja":Lorg/json/JSONArray;
    new-instance v1, Lcom/nokia/homescreen/future/FutureAlarmData;

    invoke-direct {v1}, Lcom/nokia/homescreen/future/FutureAlarmData;-><init>()V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 69
    .end local v0    # "data":Lcom/nokia/homescreen/future/FutureAlarmData;
    .local v1, "data":Lcom/nokia/homescreen/future/FutureAlarmData;
    const/4 v5, 0x0

    :try_start_1
    invoke-virtual {v3, v5}, Lorg/json/JSONArray;->getLong(I)J

    move-result-wide v5

    iput-wide v5, v1, Lcom/nokia/homescreen/future/FutureAlarmData;->start:J

    .line 70
    const/4 v5, 0x1

    invoke-virtual {v3, v5}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v1, Lcom/nokia/homescreen/future/FutureAlarmData;->name:Ljava/lang/String;

    .line 71
    const/4 v5, 0x1

    iput-boolean v5, v1, Lcom/nokia/homescreen/future/FutureAlarmData;->isOn:Z
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_1

    move-object v0, v1

    .line 78
    .end local v1    # "data":Lcom/nokia/homescreen/future/FutureAlarmData;
    .end local v3    # "ja":Lorg/json/JSONArray;
    .restart local v0    # "data":Lcom/nokia/homescreen/future/FutureAlarmData;
    :cond_0
    :goto_0
    return-object v0

    .line 73
    :catch_0
    move-exception v2

    .line 74
    .local v2, "e":Lorg/json/JSONException;
    :goto_1
    const-string v5, "NextAlertLoader"

    const-string v6, "Cannot parce next_alarm_raw_data"

    invoke-static {v5, v6, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 75
    const/4 v0, 0x0

    goto :goto_0

    .line 73
    .end local v0    # "data":Lcom/nokia/homescreen/future/FutureAlarmData;
    .end local v2    # "e":Lorg/json/JSONException;
    .restart local v1    # "data":Lcom/nokia/homescreen/future/FutureAlarmData;
    .restart local v3    # "ja":Lorg/json/JSONArray;
    :catch_1
    move-exception v2

    move-object v0, v1

    .end local v1    # "data":Lcom/nokia/homescreen/future/FutureAlarmData;
    .restart local v0    # "data":Lcom/nokia/homescreen/future/FutureAlarmData;
    goto :goto_1
.end method

.method public bridge synthetic loadInBackground()Ljava/lang/Object;
    .locals 1

    .prologue
    .line 26
    invoke-virtual {p0}, Lcom/nokia/homescreen/future/NextAlertLoader;->loadInBackground()Lcom/nokia/homescreen/future/FutureAlarmData;

    move-result-object v0

    return-object v0
.end method

.method protected registerObservers()V
    .locals 4

    .prologue
    .line 83
    iget-object v0, p0, Lcom/nokia/homescreen/future/NextAlertLoader;->mObserver:Lcom/nokia/homescreen/future/NextAlertLoader$ForceLoadContentObserver;

    if-nez v0, :cond_0

    .line 84
    new-instance v0, Lcom/nokia/homescreen/future/NextAlertLoader$ForceLoadContentObserver;

    invoke-direct {v0, p0}, Lcom/nokia/homescreen/future/NextAlertLoader$ForceLoadContentObserver;-><init>(Lcom/nokia/homescreen/future/NextAlertLoader;)V

    iput-object v0, p0, Lcom/nokia/homescreen/future/NextAlertLoader;->mObserver:Lcom/nokia/homescreen/future/NextAlertLoader$ForceLoadContentObserver;

    .line 85
    invoke-virtual {p0}, Landroid/support/v4/content/Loader;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "next_alarm_raw_data"

    invoke-static {v1}, Landroid/provider/Settings$System;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    const/4 v2, 0x1

    iget-object v3, p0, Lcom/nokia/homescreen/future/NextAlertLoader;->mObserver:Lcom/nokia/homescreen/future/NextAlertLoader$ForceLoadContentObserver;

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 88
    :cond_0
    return-void
.end method

.method protected unregisterObservers()V
    .locals 2

    .prologue
    .line 92
    iget-object v0, p0, Lcom/nokia/homescreen/future/NextAlertLoader;->mObserver:Lcom/nokia/homescreen/future/NextAlertLoader$ForceLoadContentObserver;

    if-eqz v0, :cond_0

    .line 93
    invoke-virtual {p0}, Landroid/support/v4/content/Loader;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object v1, p0, Lcom/nokia/homescreen/future/NextAlertLoader;->mObserver:Lcom/nokia/homescreen/future/NextAlertLoader$ForceLoadContentObserver;

    invoke-virtual {v0, v1}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V

    .line 95
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/nokia/homescreen/future/NextAlertLoader;->mObserver:Lcom/nokia/homescreen/future/NextAlertLoader$ForceLoadContentObserver;

    .line 97
    :cond_0
    return-void
.end method
