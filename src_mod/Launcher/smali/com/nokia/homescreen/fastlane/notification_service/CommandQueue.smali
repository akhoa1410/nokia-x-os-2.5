.class public Lcom/nokia/homescreen/fastlane/notification_service/CommandQueue;
.super Landroid/service/notification/INotificationListener$Stub;
.source "CommandQueue.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/nokia/homescreen/fastlane/notification_service/CommandQueue$1;,
        Lcom/nokia/homescreen/fastlane/notification_service/CommandQueue$CommandHandler;,
        Lcom/nokia/homescreen/fastlane/notification_service/CommandQueue$Callbacks;
    }
.end annotation


# instance fields
.field private final mCallbacks:Lcom/nokia/homescreen/fastlane/notification_service/CommandQueue$Callbacks;

.field private final mHandler:Landroid/os/Handler;


# direct methods
.method public constructor <init>(Lcom/nokia/homescreen/fastlane/notification_service/CommandQueue$Callbacks;)V
    .locals 2
    .param p1, "callbacks"    # Lcom/nokia/homescreen/fastlane/notification_service/CommandQueue$Callbacks;

    .prologue
    .line 31
    invoke-direct {p0}, Landroid/service/notification/INotificationListener$Stub;-><init>()V

    .line 23
    new-instance v0, Lcom/nokia/homescreen/fastlane/notification_service/CommandQueue$CommandHandler;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/nokia/homescreen/fastlane/notification_service/CommandQueue$CommandHandler;-><init>(Lcom/nokia/homescreen/fastlane/notification_service/CommandQueue;Lcom/nokia/homescreen/fastlane/notification_service/CommandQueue$1;)V

    iput-object v0, p0, Lcom/nokia/homescreen/fastlane/notification_service/CommandQueue;->mHandler:Landroid/os/Handler;

    .line 32
    iput-object p1, p0, Lcom/nokia/homescreen/fastlane/notification_service/CommandQueue;->mCallbacks:Lcom/nokia/homescreen/fastlane/notification_service/CommandQueue$Callbacks;

    .line 33
    return-void
.end method

.method static synthetic access$100(Lcom/nokia/homescreen/fastlane/notification_service/CommandQueue;)Lcom/nokia/homescreen/fastlane/notification_service/CommandQueue$Callbacks;
    .locals 1
    .param p0, "x0"    # Lcom/nokia/homescreen/fastlane/notification_service/CommandQueue;

    .prologue
    .line 17
    iget-object v0, p0, Lcom/nokia/homescreen/fastlane/notification_service/CommandQueue;->mCallbacks:Lcom/nokia/homescreen/fastlane/notification_service/CommandQueue$Callbacks;

    return-object v0
.end method


# virtual methods
.method public onNotificationPosted(Landroid/service/notification/StatusBarNotification;)V
    .locals 2
    .param p1, "notification"    # Landroid/service/notification/StatusBarNotification;

    .prologue
    .line 53
    iget-object v0, p0, Lcom/nokia/homescreen/fastlane/notification_service/CommandQueue;->mHandler:Landroid/os/Handler;

    const/4 v1, 0x1

    invoke-virtual {v0, v1, p1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    .line 54
    return-void
.end method

.method public onNotificationRemoved(Landroid/service/notification/StatusBarNotification;)V
    .locals 2
    .param p1, "notification"    # Landroid/service/notification/StatusBarNotification;

    .prologue
    .line 58
    iget-object v0, p0, Lcom/nokia/homescreen/fastlane/notification_service/CommandQueue;->mHandler:Landroid/os/Handler;

    const/4 v1, 0x2

    invoke-virtual {v0, v1, p1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    .line 59
    return-void
.end method
