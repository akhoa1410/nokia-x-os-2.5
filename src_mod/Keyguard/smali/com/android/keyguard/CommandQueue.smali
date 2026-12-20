.class public Lcom/android/keyguard/CommandQueue;
.super Ljava/lang/Object;
.source "CommandQueue.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/keyguard/CommandQueue$INotificationListenerWeak;,
        Lcom/android/keyguard/CommandQueue$Callbacks;
    }
.end annotation


# instance fields
.field private final mCallbacks:Lcom/android/keyguard/CommandQueue$Callbacks;

.field private mContext:Landroid/content/Context;

.field private mHandler:Landroid/os/Handler;

.field private mINL:Lcom/android/keyguard/CommandQueue$INotificationListenerWeak;


# direct methods
.method public constructor <init>(Lcom/android/keyguard/CommandQueue$Callbacks;Landroid/content/Context;)V
    .locals 2
    .param p1, "callbacks"    # Lcom/android/keyguard/CommandQueue$Callbacks;
    .param p2, "context"    # Landroid/content/Context;

    .prologue
    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 52
    new-instance v0, Lcom/android/keyguard/CommandQueue$1;

    invoke-direct {v0, p0}, Lcom/android/keyguard/CommandQueue$1;-><init>(Lcom/android/keyguard/CommandQueue;)V

    iput-object v0, p0, Lcom/android/keyguard/CommandQueue;->mHandler:Landroid/os/Handler;

    .line 40
    iput-object p1, p0, Lcom/android/keyguard/CommandQueue;->mCallbacks:Lcom/android/keyguard/CommandQueue$Callbacks;

    .line 41
    iput-object p2, p0, Lcom/android/keyguard/CommandQueue;->mContext:Landroid/content/Context;

    .line 42
    invoke-static {}, Lcom/android/keyguard/CommandQueue$INotificationListenerWeak;->getInstance()Lcom/android/keyguard/CommandQueue$INotificationListenerWeak;

    move-result-object v0

    iput-object v0, p0, Lcom/android/keyguard/CommandQueue;->mINL:Lcom/android/keyguard/CommandQueue$INotificationListenerWeak;

    .line 43
    iget-object v0, p0, Lcom/android/keyguard/CommandQueue;->mINL:Lcom/android/keyguard/CommandQueue$INotificationListenerWeak;

    iget-object v1, p0, Lcom/android/keyguard/CommandQueue;->mHandler:Landroid/os/Handler;

    invoke-virtual {v0, v1}, Lcom/android/keyguard/CommandQueue$INotificationListenerWeak;->setHandler(Landroid/os/Handler;)V

    .line 44
    iget-object v0, p0, Lcom/android/keyguard/CommandQueue;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/android/keyguard/KeyguardUpdateMonitor;->getInstance(Landroid/content/Context;)Lcom/android/keyguard/KeyguardUpdateMonitor;

    move-result-object v0

    iget-object v1, p0, Lcom/android/keyguard/CommandQueue;->mINL:Lcom/android/keyguard/CommandQueue$INotificationListenerWeak;

    invoke-virtual {v0, v1}, Lcom/android/keyguard/KeyguardUpdateMonitor;->registerNotificationListener(Landroid/service/notification/INotificationListener;)V

    .line 45
    const-string v0, "KeyguardCommandQueue"

    const-string v1, "CommandQueue()"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 46
    return-void
.end method

.method static synthetic access$000(Lcom/android/keyguard/CommandQueue;)Lcom/android/keyguard/CommandQueue$Callbacks;
    .locals 1
    .param p0, "x0"    # Lcom/android/keyguard/CommandQueue;

    .prologue
    .line 23
    iget-object v0, p0, Lcom/android/keyguard/CommandQueue;->mCallbacks:Lcom/android/keyguard/CommandQueue$Callbacks;

    return-object v0
.end method


# virtual methods
.method unRegister()V
    .locals 2

    .prologue
    .line 49
    iget-object v0, p0, Lcom/android/keyguard/CommandQueue;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/android/keyguard/KeyguardUpdateMonitor;->getInstance(Landroid/content/Context;)Lcom/android/keyguard/KeyguardUpdateMonitor;

    move-result-object v0

    iget-object v1, p0, Lcom/android/keyguard/CommandQueue;->mINL:Lcom/android/keyguard/CommandQueue$INotificationListenerWeak;

    invoke-virtual {v0, v1}, Lcom/android/keyguard/KeyguardUpdateMonitor;->unRegisterNotificationListener(Landroid/service/notification/INotificationListener;)V

    .line 50
    return-void
.end method
