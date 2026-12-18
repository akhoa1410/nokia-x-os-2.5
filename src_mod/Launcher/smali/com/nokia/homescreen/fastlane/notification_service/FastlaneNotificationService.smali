.class public Lcom/nokia/homescreen/fastlane/notification_service/FastlaneNotificationService;
.super Landroid/app/Service;
.source "FastlaneNotificationService.java"

# interfaces
.implements Lcom/nokia/homescreen/fastlane/notification_service/CommandQueue$Callbacks;


# static fields
.field private static final TAG:Ljava/lang/String;

.field static final mOngoingPackageFilter:Ljava/util/List;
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
.field private mCommandQueue:Lcom/nokia/homescreen/fastlane/notification_service/CommandQueue;

.field private mNotificationManager:Landroid/app/INotificationManager;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 36
    const-class v0, Lcom/nokia/homescreen/fastlane/notification_service/FastlaneNotificationService;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/nokia/homescreen/fastlane/notification_service/FastlaneNotificationService;->TAG:Ljava/lang/String;

    .line 40
    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/String;

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/nokia/homescreen/fastlane/notification_service/FastlaneNotificationService;->mOngoingPackageFilter:Ljava/util/List;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .prologue
    .line 34
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    return-void
.end method

.method private deleteFastlaneItem(Landroid/service/notification/StatusBarNotification;)V
    .locals 5
    .param p1, "sbNotification"    # Landroid/service/notification/StatusBarNotification;

    .prologue
    .line 137
    new-instance v0, Lcom/nokia/fastlane/FastlaneManager;

    invoke-virtual {p0}, Landroid/app/Service;->getApplication()Landroid/app/Application;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/nokia/fastlane/FastlaneManager;-><init>(Landroid/content/Context;)V

    invoke-virtual {p1}, Landroid/service/notification/StatusBarNotification;->getTag()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Landroid/service/notification/StatusBarNotification;->getId()I

    move-result v2

    int-to-long v2, v2

    invoke-virtual {p1}, Landroid/service/notification/StatusBarNotification;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/nokia/fastlane/FastlaneManager;->delete(Ljava/lang/String;JLjava/lang/String;)V

    .line 139
    return-void
.end method

.method private getIntentPackageName(Landroid/app/Notification;)Ljava/lang/String;
    .locals 3
    .param p1, "notification"    # Landroid/app/Notification;

    .prologue
    .line 111
    const/4 v1, 0x0

    .line 112
    .local v1, "intentPackageName":Ljava/lang/String;
    iget-object v2, p1, Landroid/app/Notification;->contentIntent:Landroid/app/PendingIntent;

    if-eqz v2, :cond_0

    .line 113
    iget-object v2, p1, Landroid/app/Notification;->contentIntent:Landroid/app/PendingIntent;

    invoke-virtual {v2}, Landroid/app/PendingIntent;->getIntent()Landroid/content/Intent;

    move-result-object v0

    .line 114
    .local v0, "intent":Landroid/content/Intent;
    if-eqz v0, :cond_0

    .line 115
    invoke-virtual {v0}, Landroid/content/Intent;->getPackage()Ljava/lang/String;

    move-result-object v1

    .line 118
    .end local v0    # "intent":Landroid/content/Intent;
    :cond_0
    return-object v1
.end method


# virtual methods
.method public notificationAdded(Landroid/service/notification/StatusBarNotification;)V
    .locals 8
    .param p1, "sbNotification"    # Landroid/service/notification/StatusBarNotification;

    .prologue
    .line 77
    invoke-virtual {p1}, Landroid/service/notification/StatusBarNotification;->isOngoing()Z

    move-result v0

    if-eqz v0, :cond_1

    sget-object v0, Lcom/nokia/homescreen/fastlane/notification_service/FastlaneNotificationService;->mOngoingPackageFilter:Ljava/util/List;

    invoke-virtual {p1}, Landroid/service/notification/StatusBarNotification;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 81
    invoke-direct {p0, p1}, Lcom/nokia/homescreen/fastlane/notification_service/FastlaneNotificationService;->deleteFastlaneItem(Landroid/service/notification/StatusBarNotification;)V

    .line 108
    :cond_0
    :goto_0
    return-void

    .line 83
    :cond_1
    const/4 v0, -0x1

    invoke-virtual {p0}, Landroid/app/Service;->getApplication()Landroid/app/Application;

    move-result-object v1

    const-string v2, "com.nokia.homescreen.permission.FASTLANE"

    invoke-virtual {p1}, Landroid/service/notification/StatusBarNotification;->getInitialPid()I

    move-result v3

    invoke-virtual {p1}, Landroid/service/notification/StatusBarNotification;->getUid()I

    move-result v4

    invoke-virtual {v1, v2, v3, v4}, Landroid/content/ContextWrapper;->checkPermission(Ljava/lang/String;II)I

    move-result v1

    if-ne v0, v1, :cond_0

    .line 89
    new-instance v6, Lcom/nokia/fastlane/FastlaneItem;

    invoke-direct {v6}, Lcom/nokia/fastlane/FastlaneItem;-><init>()V

    .line 90
    .local v6, "item":Lcom/nokia/fastlane/FastlaneItem;
    invoke-virtual {p1}, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;

    move-result-object v7

    .line 92
    .local v7, "notification":Landroid/app/Notification;
    iget-wide v0, v7, Landroid/app/Notification;->when:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-eqz v0, :cond_3

    iget-wide v0, v7, Landroid/app/Notification;->when:J

    :goto_1
    iput-wide v0, v6, Lcom/nokia/fastlane/FastlaneItem;->when:J

    .line 93
    iget-object v0, v7, Landroid/app/Notification;->contentIntent:Landroid/app/PendingIntent;

    iput-object v0, v6, Lcom/nokia/fastlane/FastlaneItem;->contentIntent:Landroid/app/PendingIntent;

    .line 95
    iget-object v0, v7, Landroid/app/Notification;->bigContentView:Landroid/widget/RemoteViews;

    if-nez v0, :cond_4

    .line 96
    iget-object v0, v7, Landroid/app/Notification;->contentView:Landroid/widget/RemoteViews;

    iput-object v0, v6, Lcom/nokia/fastlane/FastlaneItem;->contentView:Landroid/widget/RemoteViews;

    .line 100
    :goto_2
    invoke-virtual {p1}, Landroid/service/notification/StatusBarNotification;->isOngoing()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 101
    const/4 v0, 0x3

    iput v0, v6, Lcom/nokia/fastlane/FastlaneItem;->category:I

    .line 104
    :cond_2
    new-instance v0, Lcom/nokia/fastlane/FastlaneManager;

    invoke-virtual {p0}, Landroid/app/Service;->getApplication()Landroid/app/Application;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/nokia/fastlane/FastlaneManager;-><init>(Landroid/content/Context;)V

    invoke-virtual {p1}, Landroid/service/notification/StatusBarNotification;->getTag()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Landroid/service/notification/StatusBarNotification;->getId()I

    move-result v2

    int-to-long v2, v2

    invoke-virtual {p1}, Landroid/service/notification/StatusBarNotification;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v7}, Lcom/nokia/homescreen/fastlane/notification_service/FastlaneNotificationService;->getIntentPackageName(Landroid/app/Notification;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual/range {v0 .. v6}, Lcom/nokia/fastlane/FastlaneManager;->add(Ljava/lang/String;JLjava/lang/String;Ljava/lang/String;Lcom/nokia/fastlane/FastlaneItem;)V

    goto :goto_0

    .line 92
    :cond_3
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    goto :goto_1

    .line 98
    :cond_4
    iget-object v0, v7, Landroid/app/Notification;->bigContentView:Landroid/widget/RemoteViews;

    iput-object v0, v6, Lcom/nokia/fastlane/FastlaneItem;->contentView:Landroid/widget/RemoteViews;

    goto :goto_2
.end method

.method public notificationRemoved(Landroid/service/notification/StatusBarNotification;)V
    .locals 5
    .param p1, "sbNotification"    # Landroid/service/notification/StatusBarNotification;

    .prologue
    .line 123
    invoke-virtual {p1}, Landroid/service/notification/StatusBarNotification;->isOngoing()Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/nokia/homescreen/fastlane/notification_service/FastlaneNotificationService;->mOngoingPackageFilter:Ljava/util/List;

    invoke-virtual {p1}, Landroid/service/notification/StatusBarNotification;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, -0x1

    invoke-virtual {p0}, Landroid/app/Service;->getApplication()Landroid/app/Application;

    move-result-object v1

    const-string v2, "com.nokia.homescreen.permission.FASTLANE"

    invoke-virtual {p1}, Landroid/service/notification/StatusBarNotification;->getInitialPid()I

    move-result v3

    invoke-virtual {p1}, Landroid/service/notification/StatusBarNotification;->getUid()I

    move-result v4

    invoke-virtual {v1, v2, v3, v4}, Landroid/content/ContextWrapper;->checkPermission(Ljava/lang/String;II)I

    move-result v1

    if-ne v0, v1, :cond_0

    .line 129
    invoke-direct {p0, p1}, Lcom/nokia/homescreen/fastlane/notification_service/FastlaneNotificationService;->deleteFastlaneItem(Landroid/service/notification/StatusBarNotification;)V

    .line 132
    :cond_0
    return-void
.end method

.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 1
    .param p1, "intent"    # Landroid/content/Intent;

    .prologue
    .line 70
    const/4 v0, 0x0

    return-object v0
.end method

.method public onCreate()V
    .locals 6

    .prologue
    .line 49
    const-string v3, "notification"

    invoke-static {v3}, Landroid/os/ServiceManager;->getService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v3

    invoke-static {v3}, Landroid/app/INotificationManager$Stub;->asInterface(Landroid/os/IBinder;)Landroid/app/INotificationManager;

    move-result-object v3

    iput-object v3, p0, Lcom/nokia/homescreen/fastlane/notification_service/FastlaneNotificationService;->mNotificationManager:Landroid/app/INotificationManager;

    .line 51
    new-instance v3, Lcom/nokia/homescreen/fastlane/notification_service/CommandQueue;

    invoke-direct {v3, p0}, Lcom/nokia/homescreen/fastlane/notification_service/CommandQueue;-><init>(Lcom/nokia/homescreen/fastlane/notification_service/CommandQueue$Callbacks;)V

    iput-object v3, p0, Lcom/nokia/homescreen/fastlane/notification_service/FastlaneNotificationService;->mCommandQueue:Lcom/nokia/homescreen/fastlane/notification_service/CommandQueue;

    .line 52
    invoke-virtual {p0}, Landroid/app/Service;->getApplication()Landroid/app/Application;

    move-result-object v2

    .line 53
    .local v2, "mApplication":Landroid/app/Application;
    new-instance v0, Landroid/content/ComponentName;

    invoke-virtual {v2}, Landroid/content/ContextWrapper;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v3, v4}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 57
    .local v0, "componentName":Landroid/content/ComponentName;
    :try_start_0
    iget-object v3, p0, Lcom/nokia/homescreen/fastlane/notification_service/FastlaneNotificationService;->mNotificationManager:Landroid/app/INotificationManager;

    iget-object v4, p0, Lcom/nokia/homescreen/fastlane/notification_service/FastlaneNotificationService;->mCommandQueue:Lcom/nokia/homescreen/fastlane/notification_service/CommandQueue;

    invoke-static {}, Landroid/app/ActivityManager;->getCurrentUser()I

    move-result v5

    invoke-interface {v3, v4, v0, v5}, Landroid/app/INotificationManager;->registerListener(Landroid/service/notification/INotificationListener;Landroid/content/ComponentName;I)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 64
    :goto_0
    invoke-super {p0}, Landroid/app/Service;->onCreate()V

    .line 65
    return-void

    .line 60
    :catch_0
    move-exception v1

    .line 61
    .local v1, "e":Landroid/os/RemoteException;
    sget-object v3, Lcom/nokia/homescreen/fastlane/notification_service/FastlaneNotificationService;->TAG:Ljava/lang/String;

    const-string v4, "Failed to register notification listener in FastlaneNotificationService!"

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 62
    invoke-virtual {v1}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_0
.end method
