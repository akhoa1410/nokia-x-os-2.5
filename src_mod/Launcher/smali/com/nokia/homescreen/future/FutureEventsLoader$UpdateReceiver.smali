.class final Lcom/nokia/homescreen/future/FutureEventsLoader$UpdateReceiver;
.super Landroid/content/BroadcastReceiver;
.source "FutureEventsLoader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/nokia/homescreen/future/FutureEventsLoader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "UpdateReceiver"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/nokia/homescreen/future/FutureEventsLoader;


# direct methods
.method private constructor <init>(Lcom/nokia/homescreen/future/FutureEventsLoader;)V
    .locals 0

    .prologue
    .line 48
    iput-object p1, p0, Lcom/nokia/homescreen/future/FutureEventsLoader$UpdateReceiver;->this$0:Lcom/nokia/homescreen/future/FutureEventsLoader;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/nokia/homescreen/future/FutureEventsLoader;Lcom/nokia/homescreen/future/FutureEventsLoader$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/nokia/homescreen/future/FutureEventsLoader;
    .param p2, "x1"    # Lcom/nokia/homescreen/future/FutureEventsLoader$1;

    .prologue
    .line 48
    invoke-direct {p0, p1}, Lcom/nokia/homescreen/future/FutureEventsLoader$UpdateReceiver;-><init>(Lcom/nokia/homescreen/future/FutureEventsLoader;)V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .prologue
    .line 52
    iget-object v0, p0, Lcom/nokia/homescreen/future/FutureEventsLoader$UpdateReceiver;->this$0:Lcom/nokia/homescreen/future/FutureEventsLoader;

    invoke-virtual {v0}, Landroid/support/v4/content/Loader;->onContentChanged()V

    .line 53
    return-void
.end method
