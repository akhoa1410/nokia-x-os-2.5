.class Lcom/nokia/glancescreen/GlanceClock$TimeChangedReceiver;
.super Landroid/content/BroadcastReceiver;
.source "GlanceClock.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/nokia/glancescreen/GlanceClock;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "TimeChangedReceiver"
.end annotation


# instance fields
.field private mClock:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference",
            "<",
            "Lcom/nokia/glancescreen/GlanceClock;",
            ">;"
        }
    .end annotation
.end field

.field private mContext:Landroid/content/Context;


# direct methods
.method public constructor <init>(Lcom/nokia/glancescreen/GlanceClock;)V
    .locals 1
    .param p1, "clock"    # Lcom/nokia/glancescreen/GlanceClock;

    .prologue
    .line 63
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    .line 64
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/nokia/glancescreen/GlanceClock$TimeChangedReceiver;->mClock:Ljava/lang/ref/WeakReference;

    .line 65
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/nokia/glancescreen/GlanceClock$TimeChangedReceiver;->mContext:Landroid/content/Context;

    .line 66
    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 5
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .prologue
    .line 71
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v3

    const-string v4, "android.intent.action.TIMEZONE_CHANGED"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    .line 73
    .local v2, "timezoneChanged":Z
    iget-object v3, p0, Lcom/nokia/glancescreen/GlanceClock$TimeChangedReceiver;->mClock:Ljava/lang/ref/WeakReference;

    invoke-virtual {v3}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/nokia/glancescreen/GlanceClock;

    .line 74
    .local v0, "clock":Lcom/nokia/glancescreen/GlanceClock;
    if-eqz v0, :cond_0

    .line 75
    invoke-static {v0}, Lcom/nokia/glancescreen/GlanceClock;->access$200(Lcom/nokia/glancescreen/GlanceClock;)Landroid/os/Handler;

    move-result-object v3

    new-instance v4, Lcom/nokia/glancescreen/GlanceClock$TimeChangedReceiver$1;

    invoke-direct {v4, p0, v2, v0}, Lcom/nokia/glancescreen/GlanceClock$TimeChangedReceiver$1;-><init>(Lcom/nokia/glancescreen/GlanceClock$TimeChangedReceiver;ZLcom/nokia/glancescreen/GlanceClock;)V

    invoke-virtual {v3, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 90
    :goto_0
    return-void

    .line 85
    :cond_0
    :try_start_0
    iget-object v3, p0, Lcom/nokia/glancescreen/GlanceClock$TimeChangedReceiver;->mContext:Landroid/content/Context;

    invoke-virtual {v3, p0}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 86
    :catch_0
    move-exception v1

    .line 87
    .local v1, "e":Ljava/lang/RuntimeException;
    const-string v3, "GlanceScreen"

    const-string v4, "RuntimeException while unregistering TimeChangedReceiver!"

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0
.end method
