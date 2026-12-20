.class Lcom/nokia/glancescreen/GlanceScreenView$NextAlarmObserver;
.super Landroid/database/ContentObserver;
.source "GlanceScreenView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/nokia/glancescreen/GlanceScreenView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "NextAlarmObserver"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/nokia/glancescreen/GlanceScreenView;


# direct methods
.method public constructor <init>(Lcom/nokia/glancescreen/GlanceScreenView;Landroid/os/Handler;)V
    .locals 0
    .param p2, "handler"    # Landroid/os/Handler;

    .prologue
    .line 350
    iput-object p1, p0, Lcom/nokia/glancescreen/GlanceScreenView$NextAlarmObserver;->this$0:Lcom/nokia/glancescreen/GlanceScreenView;

    .line 351
    invoke-direct {p0, p2}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    .line 352
    return-void
.end method


# virtual methods
.method public onChange(Z)V
    .locals 1
    .param p1, "selfChange"    # Z

    .prologue
    .line 355
    iget-object v0, p0, Lcom/nokia/glancescreen/GlanceScreenView$NextAlarmObserver;->this$0:Lcom/nokia/glancescreen/GlanceScreenView;

    invoke-static {v0}, Lcom/nokia/glancescreen/GlanceScreenView;->access$800(Lcom/nokia/glancescreen/GlanceScreenView;)V

    .line 356
    return-void
.end method
