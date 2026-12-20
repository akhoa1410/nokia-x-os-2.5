.class final Lcom/nokia/glancescreen/CommandQueue$CommandHandler;
.super Landroid/os/Handler;
.source "CommandQueue.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/nokia/glancescreen/CommandQueue;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "CommandHandler"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/nokia/glancescreen/CommandQueue;


# direct methods
.method private constructor <init>(Lcom/nokia/glancescreen/CommandQueue;)V
    .locals 0

    .prologue
    .line 37
    iput-object p1, p0, Lcom/nokia/glancescreen/CommandQueue$CommandHandler;->this$0:Lcom/nokia/glancescreen/CommandQueue;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/nokia/glancescreen/CommandQueue;Lcom/nokia/glancescreen/CommandQueue$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/nokia/glancescreen/CommandQueue;
    .param p2, "x1"    # Lcom/nokia/glancescreen/CommandQueue$1;

    .prologue
    .line 37
    invoke-direct {p0, p1}, Lcom/nokia/glancescreen/CommandQueue$CommandHandler;-><init>(Lcom/nokia/glancescreen/CommandQueue;)V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 1
    .param p1, "msg"    # Landroid/os/Message;

    .prologue
    .line 40
    iget v0, p1, Landroid/os/Message;->what:I

    packed-switch v0, :pswitch_data_0

    .line 50
    :goto_0
    return-void

    .line 42
    :pswitch_0
    iget-object v0, p0, Lcom/nokia/glancescreen/CommandQueue$CommandHandler;->this$0:Lcom/nokia/glancescreen/CommandQueue;

    invoke-static {v0}, Lcom/nokia/glancescreen/CommandQueue;->access$100(Lcom/nokia/glancescreen/CommandQueue;)Lcom/nokia/glancescreen/CommandQueue$Callbacks;

    move-result-object v0

    invoke-interface {v0}, Lcom/nokia/glancescreen/CommandQueue$Callbacks;->notificationAdded()V

    goto :goto_0

    .line 46
    :pswitch_1
    iget-object v0, p0, Lcom/nokia/glancescreen/CommandQueue$CommandHandler;->this$0:Lcom/nokia/glancescreen/CommandQueue;

    invoke-static {v0}, Lcom/nokia/glancescreen/CommandQueue;->access$100(Lcom/nokia/glancescreen/CommandQueue;)Lcom/nokia/glancescreen/CommandQueue$Callbacks;

    move-result-object v0

    invoke-interface {v0}, Lcom/nokia/glancescreen/CommandQueue$Callbacks;->notificationRemoved()V

    goto :goto_0

    .line 40
    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method
