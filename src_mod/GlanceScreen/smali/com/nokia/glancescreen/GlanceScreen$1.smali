.class Lcom/nokia/glancescreen/GlanceScreen$1;
.super Ljava/lang/Object;
.source "GlanceScreen.java"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/nokia/glancescreen/GlanceScreen;->onCreate()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/nokia/glancescreen/GlanceScreen;


# direct methods
.method constructor <init>(Lcom/nokia/glancescreen/GlanceScreen;)V
    .locals 0

    .prologue
    .line 61
    iput-object p1, p0, Lcom/nokia/glancescreen/GlanceScreen$1;->this$0:Lcom/nokia/glancescreen/GlanceScreen;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onGlobalLayout()V
    .locals 4

    .prologue
    .line 64
    iget-object v0, p0, Lcom/nokia/glancescreen/GlanceScreen$1;->this$0:Lcom/nokia/glancescreen/GlanceScreen;

    invoke-static {v0}, Lcom/nokia/glancescreen/GlanceScreen;->access$200(Lcom/nokia/glancescreen/GlanceScreen;)Lcom/nokia/glancescreen/GlanceScreenView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/ViewTreeObserver;->removeOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    .line 65
    iget-object v0, p0, Lcom/nokia/glancescreen/GlanceScreen$1;->this$0:Lcom/nokia/glancescreen/GlanceScreen;

    invoke-static {v0}, Lcom/nokia/glancescreen/GlanceScreen;->access$400(Lcom/nokia/glancescreen/GlanceScreen;)Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/nokia/glancescreen/GlanceScreen$1;->this$0:Lcom/nokia/glancescreen/GlanceScreen;

    invoke-static {v1}, Lcom/nokia/glancescreen/GlanceScreen;->access$300(Lcom/nokia/glancescreen/GlanceScreen;)Lcom/nokia/glancescreen/GlanceScreen$LowPowerTimeoutRunnable;

    move-result-object v1

    const-wide/16 v2, 0xbb8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 66
    return-void
.end method
