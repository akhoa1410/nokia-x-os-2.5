.class Lcom/android/keyguard/CommandQueue$INotificationListenerWeak;
.super Landroid/service/notification/INotificationListener$Stub;
.source "CommandQueue.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/keyguard/CommandQueue;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "INotificationListenerWeak"
.end annotation


# static fields
.field private static final sInstance:Lcom/android/keyguard/CommandQueue$INotificationListenerWeak;


# instance fields
.field private mLocalHandler:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference",
            "<",
            "Landroid/os/Handler;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 74
    new-instance v0, Lcom/android/keyguard/CommandQueue$INotificationListenerWeak;

    invoke-direct {v0}, Lcom/android/keyguard/CommandQueue$INotificationListenerWeak;-><init>()V

    sput-object v0, Lcom/android/keyguard/CommandQueue$INotificationListenerWeak;->sInstance:Lcom/android/keyguard/CommandQueue$INotificationListenerWeak;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .prologue
    .line 75
    invoke-direct {p0}, Landroid/service/notification/INotificationListener$Stub;-><init>()V

    return-void
.end method

.method public static getInstance()Lcom/android/keyguard/CommandQueue$INotificationListenerWeak;
    .locals 1

    .prologue
    .line 78
    sget-object v0, Lcom/android/keyguard/CommandQueue$INotificationListenerWeak;->sInstance:Lcom/android/keyguard/CommandQueue$INotificationListenerWeak;

    return-object v0
.end method


# virtual methods
.method public onNotificationPosted(Landroid/service/notification/StatusBarNotification;)V
    .locals 2
    .param p1, "notification"    # Landroid/service/notification/StatusBarNotification;

    .prologue
    .line 87
    iget-object v1, p0, Lcom/android/keyguard/CommandQueue$INotificationListenerWeak;->mLocalHandler:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    .line 88
    .local v0, "handler":Landroid/os/Handler;
    if-eqz v0, :cond_0

    .line 89
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v1}, Landroid/os/Message;->sendToTarget()V

    .line 91
    :cond_0
    return-void
.end method

.method public onNotificationRemoved(Landroid/service/notification/StatusBarNotification;)V
    .locals 2
    .param p1, "notification"    # Landroid/service/notification/StatusBarNotification;

    .prologue
    .line 95
    iget-object v1, p0, Lcom/android/keyguard/CommandQueue$INotificationListenerWeak;->mLocalHandler:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    .line 96
    .local v0, "handler":Landroid/os/Handler;
    if-eqz v0, :cond_0

    .line 97
    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v1}, Landroid/os/Message;->sendToTarget()V

    .line 99
    :cond_0
    return-void
.end method

.method public setHandler(Landroid/os/Handler;)V
    .locals 1
    .param p1, "handler"    # Landroid/os/Handler;

    .prologue
    .line 82
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/android/keyguard/CommandQueue$INotificationListenerWeak;->mLocalHandler:Ljava/lang/ref/WeakReference;

    .line 83
    return-void
.end method
