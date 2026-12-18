.class public Lcom/nokia/homescreen/future/AlertService;
.super Landroid/app/Service;
.source "AlertService.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/nokia/homescreen/future/AlertService$ServiceHandler;
    }
.end annotation


# instance fields
.field private mEventData:Lcom/nokia/homescreen/future/LastEventSequence;

.field private volatile mServiceHandler:Lcom/nokia/homescreen/future/AlertService$ServiceHandler;

.field private volatile mServiceLooper:Landroid/os/Looper;


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 32
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    .line 45
    return-void
.end method

.method private handleUpdate(J)V
    .locals 6
    .param p1, "alarmTime"    # J

    .prologue
    .line 123
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    .line 128
    .local v4, "now":J
    iget-object v0, p0, Lcom/nokia/homescreen/future/AlertService;->mEventData:Lcom/nokia/homescreen/future/LastEventSequence;

    const/16 v1, 0x14

    move-wide v2, p1

    invoke-virtual/range {v0 .. v5}, Lcom/nokia/homescreen/future/LastEventSequence;->sync(IJJ)V

    .line 130
    invoke-direct {p0, v4, v5}, Lcom/nokia/homescreen/future/AlertService;->scheduleNextAlarm(J)V

    .line 131
    return-void
.end method

.method private scheduleNextAlarm(J)V
    .locals 14
    .param p1, "now"    # J

    .prologue
    .line 135
    const-wide/32 v2, 0x5265c00

    add-long v4, p1, v2

    .line 136
    .local v4, "alarmTime":J
    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 137
    .local v0, "cr":Landroid/content/ContentResolver;
    const/4 v2, 0x1

    new-array v1, v2, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, "begin"

    aput-object v3, v1, v2

    .line 138
    .local v1, "projection":[Ljava/lang/String;
    const/4 v8, 0x0

    .local v8, "c":Landroid/database/Cursor;
    move-wide v2, p1

    .line 140
    :try_start_0
    invoke-static/range {v0 .. v5}, Landroid/provider/CalendarContract$Instances;->query(Landroid/content/ContentResolver;[Ljava/lang/String;JJ)Landroid/database/Cursor;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v8

    .line 149
    :goto_0
    if-eqz v8, :cond_2

    .line 151
    :try_start_1
    invoke-interface {v8}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 155
    :cond_0
    const/4 v2, 0x0

    invoke-interface {v8, v2}, Landroid/database/Cursor;->getLong(I)J
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-result-wide v6

    .line 156
    .local v6, "begin":J
    cmp-long v2, v6, p1

    if-ltz v2, :cond_3

    .line 157
    move-wide v4, v6

    .line 165
    .end local v6    # "begin":J
    :cond_1
    :goto_1
    invoke-interface {v8}, Landroid/database/Cursor;->close()V

    .line 172
    :cond_2
    const-string v2, "alarm"

    invoke-virtual {p0, v2}, Landroid/content/ContextWrapper;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v13

    .local v13, "service":Ljava/lang/Object;
    move-object v11, v13

    .line 173
    check-cast v11, Landroid/app/AlarmManager;

    .line 174
    .local v11, "manager":Landroid/app/AlarmManager;
    new-instance v10, Landroid/content/Intent;

    const-string v2, "com.nokia.homescreen.future.ACTION_EVENT_ALERT"

    invoke-direct {v10, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 175
    .local v10, "intent":Landroid/content/Intent;
    const-string v2, "alarmTime"

    invoke-virtual {v10, v2, v4, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 176
    const/4 v2, 0x0

    const/high16 v3, 0x8000000

    invoke-static {p0, v2, v10, v3}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v12

    .line 178
    .local v12, "pi":Landroid/app/PendingIntent;
    const/4 v2, 0x0

    invoke-virtual {v11, v2, v4, v5, v12}, Landroid/app/AlarmManager;->set(IJLandroid/app/PendingIntent;)V

    .line 179
    return-void

    .line 142
    .end local v10    # "intent":Landroid/content/Intent;
    .end local v11    # "manager":Landroid/app/AlarmManager;
    .end local v12    # "pi":Landroid/app/PendingIntent;
    .end local v13    # "service":Ljava/lang/Object;
    :catch_0
    move-exception v9

    .line 145
    .local v9, "e":Ljava/lang/Exception;
    const-string v2, "LastEventService"

    const-string v3, "Next alarm calendar query failed"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 146
    invoke-virtual {v9}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_0

    .line 161
    .end local v9    # "e":Ljava/lang/Exception;
    .restart local v6    # "begin":J
    :cond_3
    :try_start_2
    invoke-interface {v8}, Landroid/database/Cursor;->moveToNext()Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    move-result v2

    if-nez v2, :cond_0

    goto :goto_1

    .line 165
    .end local v6    # "begin":J
    :catchall_0
    move-exception v2

    invoke-interface {v8}, Landroid/database/Cursor;->close()V

    throw v2
.end method


# virtual methods
.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 1
    .param p1, "intent"    # Landroid/content/Intent;

    .prologue
    .line 119
    const/4 v0, 0x0

    return-object v0
.end method

.method public onCreate()V
    .locals 3

    .prologue
    .line 99
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "AlertService"

    const/16 v2, 0xa

    invoke-direct {v0, v1, v2}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;I)V

    .line 101
    .local v0, "thread":Landroid/os/HandlerThread;
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 103
    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    iput-object v1, p0, Lcom/nokia/homescreen/future/AlertService;->mServiceLooper:Landroid/os/Looper;

    .line 104
    new-instance v1, Lcom/nokia/homescreen/future/AlertService$ServiceHandler;

    iget-object v2, p0, Lcom/nokia/homescreen/future/AlertService;->mServiceLooper:Landroid/os/Looper;

    invoke-direct {v1, p0, v2}, Lcom/nokia/homescreen/future/AlertService$ServiceHandler;-><init>(Lcom/nokia/homescreen/future/AlertService;Landroid/os/Looper;)V

    iput-object v1, p0, Lcom/nokia/homescreen/future/AlertService;->mServiceHandler:Lcom/nokia/homescreen/future/AlertService$ServiceHandler;

    .line 105
    new-instance v1, Lcom/nokia/homescreen/future/LastEventSequence;

    invoke-direct {v1, p0}, Lcom/nokia/homescreen/future/LastEventSequence;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/nokia/homescreen/future/AlertService;->mEventData:Lcom/nokia/homescreen/future/LastEventSequence;

    .line 106
    return-void
.end method

.method public onDestroy()V
    .locals 1

    .prologue
    .line 113
    iget-object v0, p0, Lcom/nokia/homescreen/future/AlertService;->mEventData:Lcom/nokia/homescreen/future/LastEventSequence;

    invoke-virtual {v0}, Lcom/nokia/homescreen/future/LastEventSequence;->closeDb()V

    .line 114
    iget-object v0, p0, Lcom/nokia/homescreen/future/AlertService;->mServiceLooper:Landroid/os/Looper;

    invoke-virtual {v0}, Landroid/os/Looper;->quit()V

    .line 115
    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .locals 2
    .param p1, "intent"    # Landroid/content/Intent;
    .param p2, "flags"    # I
    .param p3, "startId"    # I

    .prologue
    .line 85
    if-eqz p1, :cond_0

    .line 86
    iget-object v1, p0, Lcom/nokia/homescreen/future/AlertService;->mServiceHandler:Lcom/nokia/homescreen/future/AlertService$ServiceHandler;

    invoke-virtual {v1}, Landroid/os/Handler;->obtainMessage()Landroid/os/Message;

    move-result-object v0

    .line 87
    .local v0, "msg":Landroid/os/Message;
    iput p3, v0, Landroid/os/Message;->arg1:I

    .line 88
    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v1

    iput-object v1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 89
    iget-object v1, p0, Lcom/nokia/homescreen/future/AlertService;->mServiceHandler:Lcom/nokia/homescreen/future/AlertService$ServiceHandler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 91
    .end local v0    # "msg":Landroid/os/Message;
    :cond_0
    const/4 v1, 0x3

    return v1
.end method

.method processMessage(Landroid/os/Message;)V
    .locals 5
    .param p1, "msg"    # Landroid/os/Message;

    .prologue
    .line 60
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Landroid/os/Bundle;

    .line 62
    .local v1, "bundle":Landroid/os/Bundle;
    const-string v2, "action"

    invoke-virtual {v1, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 69
    .local v0, "action":Ljava/lang/String;
    const-string v2, "com.nokia.homescreen.future.ACTION_EVENT_ALERT"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 70
    const-string v2, "alarmTime"

    invoke-virtual {v1, v2}, Landroid/os/Bundle;->getLong(Ljava/lang/String;)J

    move-result-wide v2

    invoke-direct {p0, v2, v3}, Lcom/nokia/homescreen/future/AlertService;->handleUpdate(J)V

    .line 81
    :goto_0
    return-void

    .line 73
    :cond_0
    const-string v2, "android.intent.action.BOOT_COMPLETED"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    const-string v2, "android.intent.action.TIME_SET"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    const-string v2, "android.intent.action.PROVIDER_CHANGED"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 76
    :cond_1
    const-wide/16 v2, -0x1

    invoke-direct {p0, v2, v3}, Lcom/nokia/homescreen/future/AlertService;->handleUpdate(J)V

    goto :goto_0

    .line 79
    :cond_2
    const-string v2, "LastEventService"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Invalid action: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0
.end method
