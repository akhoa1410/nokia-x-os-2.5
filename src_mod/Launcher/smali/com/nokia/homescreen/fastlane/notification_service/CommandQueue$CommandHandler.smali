.class final Lcom/nokia/homescreen/fastlane/notification_service/CommandQueue$CommandHandler;
.super Landroid/os/Handler;
.source "CommandQueue.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/nokia/homescreen/fastlane/notification_service/CommandQueue;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "CommandHandler"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/nokia/homescreen/fastlane/notification_service/CommandQueue;


# direct methods
.method private constructor <init>(Lcom/nokia/homescreen/fastlane/notification_service/CommandQueue;)V
    .locals 0

    .prologue
    .line 35
    iput-object p1, p0, Lcom/nokia/homescreen/fastlane/notification_service/CommandQueue$CommandHandler;->this$0:Lcom/nokia/homescreen/fastlane/notification_service/CommandQueue;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/nokia/homescreen/fastlane/notification_service/CommandQueue;Lcom/nokia/homescreen/fastlane/notification_service/CommandQueue$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/nokia/homescreen/fastlane/notification_service/CommandQueue;
    .param p2, "x1"    # Lcom/nokia/homescreen/fastlane/notification_service/CommandQueue$1;

    .prologue
    .line 35
    invoke-direct {p0, p1}, Lcom/nokia/homescreen/fastlane/notification_service/CommandQueue$CommandHandler;-><init>(Lcom/nokia/homescreen/fastlane/notification_service/CommandQueue;)V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 2
    .param p1, "msg"    # Landroid/os/Message;

    .prologue
    .line 38
    iget v0, p1, Landroid/os/Message;->what:I

    packed-switch v0, :pswitch_data_0

    .line 48
    :goto_0
    return-void

    .line 40
    :pswitch_0
    iget-object v0, p0, Lcom/nokia/homescreen/fastlane/notification_service/CommandQueue$CommandHandler;->this$0:Lcom/nokia/homescreen/fastlane/notification_service/CommandQueue;

    invoke-static {v0}, Lcom/nokia/homescreen/fastlane/notification_service/CommandQueue;->access$100(Lcom/nokia/homescreen/fastlane/notification_service/CommandQueue;)Lcom/nokia/homescreen/fastlane/notification_service/CommandQueue$Callbacks;

    move-result-object v1

    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/service/notification/StatusBarNotification;

    invoke-interface {v1, v0}, Lcom/nokia/homescreen/fastlane/notification_service/CommandQueue$Callbacks;->notificationAdded(Landroid/service/notification/StatusBarNotification;)V

    goto :goto_0

    .line 44
    :pswitch_1
    iget-object v0, p0, Lcom/nokia/homescreen/fastlane/notification_service/CommandQueue$CommandHandler;->this$0:Lcom/nokia/homescreen/fastlane/notification_service/CommandQueue;

    invoke-static {v0}, Lcom/nokia/homescreen/fastlane/notification_service/CommandQueue;->access$100(Lcom/nokia/homescreen/fastlane/notification_service/CommandQueue;)Lcom/nokia/homescreen/fastlane/notification_service/CommandQueue$Callbacks;

    move-result-object v1

    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/service/notification/StatusBarNotification;

    invoke-interface {v1, v0}, Lcom/nokia/homescreen/fastlane/notification_service/CommandQueue$Callbacks;->notificationRemoved(Landroid/service/notification/StatusBarNotification;)V

    goto :goto_0

    .line 38
    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method
