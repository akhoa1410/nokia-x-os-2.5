.class Lcom/nokia/homescreen/RemoveApps$2;
.super Landroid/content/BroadcastReceiver;
.source "RemoveApps.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/nokia/homescreen/RemoveApps;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/nokia/homescreen/RemoveApps;


# direct methods
.method constructor <init>(Lcom/nokia/homescreen/RemoveApps;)V
    .locals 0

    .prologue
    .line 138
    iput-object p1, p0, Lcom/nokia/homescreen/RemoveApps$2;->this$0:Lcom/nokia/homescreen/RemoveApps;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .prologue
    .line 142
    iget-object v0, p0, Lcom/nokia/homescreen/RemoveApps$2;->this$0:Lcom/nokia/homescreen/RemoveApps;

    invoke-static {v0}, Lcom/nokia/homescreen/RemoveApps;->access$300(Lcom/nokia/homescreen/RemoveApps;)V

    .line 144
    iget-object v0, p0, Lcom/nokia/homescreen/RemoveApps$2;->this$0:Lcom/nokia/homescreen/RemoveApps;

    invoke-static {v0}, Lcom/nokia/homescreen/RemoveApps;->access$400(Lcom/nokia/homescreen/RemoveApps;)Lcom/nokia/homescreen/ApplicationAdapter;

    move-result-object v0

    iget-object v1, p0, Lcom/nokia/homescreen/RemoveApps$2;->this$0:Lcom/nokia/homescreen/RemoveApps;

    invoke-static {v1}, Lcom/nokia/homescreen/RemoveApps;->access$100(Lcom/nokia/homescreen/RemoveApps;)Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/nokia/homescreen/ApplicationAdapter;->setData(Ljava/util/List;)V

    .line 145
    return-void
.end method
