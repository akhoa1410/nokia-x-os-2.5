.class Lcom/nokia/glancescreen/GlanceScreen$GlanceTimeoutRunnable;
.super Ljava/lang/Object;
.source "GlanceScreen.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/nokia/glancescreen/GlanceScreen;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "GlanceTimeoutRunnable"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/nokia/glancescreen/GlanceScreen;


# direct methods
.method private constructor <init>(Lcom/nokia/glancescreen/GlanceScreen;)V
    .locals 0

    .prologue
    .line 106
    iput-object p1, p0, Lcom/nokia/glancescreen/GlanceScreen$GlanceTimeoutRunnable;->this$0:Lcom/nokia/glancescreen/GlanceScreen;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/nokia/glancescreen/GlanceScreen;Lcom/nokia/glancescreen/GlanceScreen$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/nokia/glancescreen/GlanceScreen;
    .param p2, "x1"    # Lcom/nokia/glancescreen/GlanceScreen$1;

    .prologue
    .line 106
    invoke-direct {p0, p1}, Lcom/nokia/glancescreen/GlanceScreen$GlanceTimeoutRunnable;-><init>(Lcom/nokia/glancescreen/GlanceScreen;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .prologue
    .line 109
    iget-object v0, p0, Lcom/nokia/glancescreen/GlanceScreen$GlanceTimeoutRunnable;->this$0:Lcom/nokia/glancescreen/GlanceScreen;

    invoke-static {v0}, Lcom/nokia/glancescreen/GlanceScreen;->access$500(Lcom/nokia/glancescreen/GlanceScreen;)Landroid/os/PowerManager;

    move-result-object v0

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Landroid/os/PowerManager;->goToSleep(J)V

    .line 110
    return-void
.end method
