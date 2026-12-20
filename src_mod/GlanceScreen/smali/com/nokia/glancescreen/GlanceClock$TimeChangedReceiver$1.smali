.class Lcom/nokia/glancescreen/GlanceClock$TimeChangedReceiver$1;
.super Ljava/lang/Object;
.source "GlanceClock.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/nokia/glancescreen/GlanceClock$TimeChangedReceiver;->onReceive(Landroid/content/Context;Landroid/content/Intent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/nokia/glancescreen/GlanceClock$TimeChangedReceiver;

.field final synthetic val$clock:Lcom/nokia/glancescreen/GlanceClock;

.field final synthetic val$timezoneChanged:Z


# direct methods
.method constructor <init>(Lcom/nokia/glancescreen/GlanceClock$TimeChangedReceiver;ZLcom/nokia/glancescreen/GlanceClock;)V
    .locals 0

    .prologue
    .line 75
    iput-object p1, p0, Lcom/nokia/glancescreen/GlanceClock$TimeChangedReceiver$1;->this$0:Lcom/nokia/glancescreen/GlanceClock$TimeChangedReceiver;

    iput-boolean p2, p0, Lcom/nokia/glancescreen/GlanceClock$TimeChangedReceiver$1;->val$timezoneChanged:Z

    iput-object p3, p0, Lcom/nokia/glancescreen/GlanceClock$TimeChangedReceiver$1;->val$clock:Lcom/nokia/glancescreen/GlanceClock;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .prologue
    .line 77
    iget-boolean v0, p0, Lcom/nokia/glancescreen/GlanceClock$TimeChangedReceiver$1;->val$timezoneChanged:Z

    if-eqz v0, :cond_0

    .line 78
    iget-object v0, p0, Lcom/nokia/glancescreen/GlanceClock$TimeChangedReceiver$1;->val$clock:Lcom/nokia/glancescreen/GlanceClock;

    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/nokia/glancescreen/GlanceClock;->access$002(Lcom/nokia/glancescreen/GlanceClock;Ljava/util/Calendar;)Ljava/util/Calendar;

    .line 80
    :cond_0
    iget-object v0, p0, Lcom/nokia/glancescreen/GlanceClock$TimeChangedReceiver$1;->val$clock:Lcom/nokia/glancescreen/GlanceClock;

    invoke-static {v0}, Lcom/nokia/glancescreen/GlanceClock;->access$100(Lcom/nokia/glancescreen/GlanceClock;)V

    .line 81
    return-void
.end method
