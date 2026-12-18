.class Lcom/nokia/homescreen/RemoveApps$PackageDeleteObserver;
.super Landroid/content/pm/IPackageDeleteObserver$Stub;
.source "RemoveApps.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/nokia/homescreen/RemoveApps;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "PackageDeleteObserver"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/nokia/homescreen/RemoveApps;


# direct methods
.method constructor <init>(Lcom/nokia/homescreen/RemoveApps;)V
    .locals 0

    .prologue
    .line 294
    iput-object p1, p0, Lcom/nokia/homescreen/RemoveApps$PackageDeleteObserver;->this$0:Lcom/nokia/homescreen/RemoveApps;

    invoke-direct {p0}, Landroid/content/pm/IPackageDeleteObserver$Stub;-><init>()V

    return-void
.end method


# virtual methods
.method public packageDeleted(Ljava/lang/String;I)V
    .locals 4
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "returnCode"    # I

    .prologue
    .line 297
    iget-object v0, p0, Lcom/nokia/homescreen/RemoveApps$PackageDeleteObserver;->this$0:Lcom/nokia/homescreen/RemoveApps;

    invoke-static {v0}, Lcom/nokia/homescreen/RemoveApps;->access$000(Lcom/nokia/homescreen/RemoveApps;)Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v0

    if-nez v0, :cond_0

    .line 299
    iget-object v0, p0, Lcom/nokia/homescreen/RemoveApps$PackageDeleteObserver;->this$0:Lcom/nokia/homescreen/RemoveApps;

    invoke-static {v0}, Lcom/nokia/homescreen/RemoveApps;->access$500(Lcom/nokia/homescreen/RemoveApps;)Landroid/os/Handler;

    move-result-object v0

    const/16 v1, 0x3e9

    const-wide/16 v2, 0x7d0

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    .line 304
    :goto_0
    return-void

    .line 302
    :cond_0
    iget-object v0, p0, Lcom/nokia/homescreen/RemoveApps$PackageDeleteObserver;->this$0:Lcom/nokia/homescreen/RemoveApps;

    invoke-static {v0}, Lcom/nokia/homescreen/RemoveApps;->access$500(Lcom/nokia/homescreen/RemoveApps;)Landroid/os/Handler;

    move-result-object v0

    const/16 v1, 0x3e8

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    goto :goto_0
.end method
