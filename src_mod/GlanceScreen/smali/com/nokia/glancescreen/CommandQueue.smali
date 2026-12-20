.class public Lcom/nokia/glancescreen/CommandQueue;
.super Landroid/service/notification/INotificationListener$Stub;
.source "CommandQueue.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/nokia/glancescreen/CommandQueue$1;,
        Lcom/nokia/glancescreen/CommandQueue$CommandHandler;,
        Lcom/nokia/glancescreen/CommandQueue$Callbacks;
    }
.end annotation


# instance fields
.field private final mCallbacks:Lcom/nokia/glancescreen/CommandQueue$Callbacks;

.field private final mHandler:Landroid/os/Handler;


# direct methods
.method public constructor <init>(Lcom/nokia/glancescreen/CommandQueue$Callbacks;)V
    .locals 2
    .param p1, "callbacks"    # Lcom/nokia/glancescreen/CommandQueue$Callbacks;

    .prologue
    .line 33
    invoke-direct {p0}, Landroid/service/notification/INotificationListener$Stub;-><init>()V

    .line 25
    new-instance v0, Lcom/nokia/glancescreen/CommandQueue$CommandHandler;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/nokia/glancescreen/CommandQueue$CommandHandler;-><init>(Lcom/nokia/glancescreen/CommandQueue;Lcom/nokia/glancescreen/CommandQueue$1;)V

    iput-object v0, p0, Lcom/nokia/glancescreen/CommandQueue;->mHandler:Landroid/os/Handler;

    .line 34
    iput-object p1, p0, Lcom/nokia/glancescreen/CommandQueue;->mCallbacks:Lcom/nokia/glancescreen/CommandQueue$Callbacks;

    .line 35
    return-void
.end method

.method static synthetic access$100(Lcom/nokia/glancescreen/CommandQueue;)Lcom/nokia/glancescreen/CommandQueue$Callbacks;
    .locals 1
    .param p0, "x0"    # Lcom/nokia/glancescreen/CommandQueue;

    .prologue
    .line 19
    iget-object v0, p0, Lcom/nokia/glancescreen/CommandQueue;->mCallbacks:Lcom/nokia/glancescreen/CommandQueue$Callbacks;

    return-object v0
.end method


# virtual methods
.method public onNotificationPosted(Landroid/service/notification/StatusBarNotification;)V
    .locals 2
    .param p1, "notification"    # Landroid/service/notification/StatusBarNotification;

    .prologue
    .line 55
    iget-object v0, p0, Lcom/nokia/glancescreen/CommandQueue;->mHandler:Landroid/os/Handler;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    .line 56
    return-void
.end method

.method public onNotificationRemoved(Landroid/service/notification/StatusBarNotification;)V
    .locals 2
    .param p1, "notification"    # Landroid/service/notification/StatusBarNotification;

    .prologue
    .line 60
    iget-object v0, p0, Lcom/nokia/glancescreen/CommandQueue;->mHandler:Landroid/os/Handler;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    .line 61
    return-void
.end method
