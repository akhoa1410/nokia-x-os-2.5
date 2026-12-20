.class Lcom/nokia/glancescreen/GlanceScreen$LowPowerTimeoutRunnable;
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
    name = "LowPowerTimeoutRunnable"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/nokia/glancescreen/GlanceScreen;


# direct methods
.method private constructor <init>(Lcom/nokia/glancescreen/GlanceScreen;)V
    .locals 0

    .prologue
    .line 113
    iput-object p1, p0, Lcom/nokia/glancescreen/GlanceScreen$LowPowerTimeoutRunnable;->this$0:Lcom/nokia/glancescreen/GlanceScreen;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/nokia/glancescreen/GlanceScreen;Lcom/nokia/glancescreen/GlanceScreen$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/nokia/glancescreen/GlanceScreen;
    .param p2, "x1"    # Lcom/nokia/glancescreen/GlanceScreen$1;

    .prologue
    .line 113
    invoke-direct {p0, p1}, Lcom/nokia/glancescreen/GlanceScreen$LowPowerTimeoutRunnable;-><init>(Lcom/nokia/glancescreen/GlanceScreen;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .prologue
    .line 116
    iget-object v0, p0, Lcom/nokia/glancescreen/GlanceScreen$LowPowerTimeoutRunnable;->this$0:Lcom/nokia/glancescreen/GlanceScreen;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/nokia/glancescreen/GlanceScreen;->access$600(Lcom/nokia/glancescreen/GlanceScreen;Z)V

    .line 117
    return-void
.end method
