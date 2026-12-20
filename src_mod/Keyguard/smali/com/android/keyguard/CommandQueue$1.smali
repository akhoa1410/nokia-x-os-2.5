.class Lcom/android/keyguard/CommandQueue$1;
.super Landroid/os/Handler;
.source "CommandQueue.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/keyguard/CommandQueue;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/keyguard/CommandQueue;


# direct methods
.method constructor <init>(Lcom/android/keyguard/CommandQueue;)V
    .locals 0

    .prologue
    .line 52
    iput-object p1, p0, Lcom/android/keyguard/CommandQueue$1;->this$0:Lcom/android/keyguard/CommandQueue;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 1
    .param p1, "msg"    # Landroid/os/Message;

    .prologue
    .line 55
    iget v0, p1, Landroid/os/Message;->what:I

    packed-switch v0, :pswitch_data_0

    .line 69
    :cond_0
    :goto_0
    return-void

    .line 57
    :pswitch_0
    iget-object v0, p0, Lcom/android/keyguard/CommandQueue$1;->this$0:Lcom/android/keyguard/CommandQueue;

    invoke-static {v0}, Lcom/android/keyguard/CommandQueue;->access$000(Lcom/android/keyguard/CommandQueue;)Lcom/android/keyguard/CommandQueue$Callbacks;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 58
    iget-object v0, p0, Lcom/android/keyguard/CommandQueue$1;->this$0:Lcom/android/keyguard/CommandQueue;

    invoke-static {v0}, Lcom/android/keyguard/CommandQueue;->access$000(Lcom/android/keyguard/CommandQueue;)Lcom/android/keyguard/CommandQueue$Callbacks;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/keyguard/CommandQueue$Callbacks;->notificationAdded()V

    goto :goto_0

    .line 63
    :pswitch_1
    iget-object v0, p0, Lcom/android/keyguard/CommandQueue$1;->this$0:Lcom/android/keyguard/CommandQueue;

    invoke-static {v0}, Lcom/android/keyguard/CommandQueue;->access$000(Lcom/android/keyguard/CommandQueue;)Lcom/android/keyguard/CommandQueue$Callbacks;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 64
    iget-object v0, p0, Lcom/android/keyguard/CommandQueue$1;->this$0:Lcom/android/keyguard/CommandQueue;

    invoke-static {v0}, Lcom/android/keyguard/CommandQueue;->access$000(Lcom/android/keyguard/CommandQueue;)Lcom/android/keyguard/CommandQueue$Callbacks;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/keyguard/CommandQueue$Callbacks;->notificationRemoved()V

    goto :goto_0

    .line 55
    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method
