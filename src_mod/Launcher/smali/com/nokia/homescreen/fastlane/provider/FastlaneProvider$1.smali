.class Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider$1;
.super Ljava/lang/Object;
.source "FastlaneProvider.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider;->addItemToQueue(Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider$QueueItem;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider;


# direct methods
.method constructor <init>(Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider;)V
    .locals 0

    .prologue
    .line 163
    iput-object p1, p0, Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider$1;->this$0:Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .prologue
    .line 168
    iget-object v1, p0, Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider$1;->this$0:Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider;

    invoke-static {v1}, Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider;->access$000(Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider;)Ljava/util/concurrent/CopyOnWriteArrayList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/concurrent/CopyOnWriteArrayList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 169
    iget-object v1, p0, Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider$1;->this$0:Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider;

    invoke-static {v1}, Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider;->access$100(Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider;)Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/concurrent/ScheduledThreadPoolExecutor;->shutdown()V

    .line 170
    iget-object v1, p0, Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider$1;->this$0:Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider;

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider;->access$102(Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider;Ljava/util/concurrent/ScheduledThreadPoolExecutor;)Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    .line 177
    :goto_0
    return-void

    .line 173
    :cond_0
    iget-object v1, p0, Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider$1;->this$0:Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider;

    invoke-static {v1}, Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider;->access$000(Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider;)Ljava/util/concurrent/CopyOnWriteArrayList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 174
    .local v0, "iterator":Ljava/util/Iterator;, "Ljava/util/Iterator<Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider$QueueItem;>;"
    iget-object v1, p0, Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider$1;->this$0:Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider;

    invoke-static {v1}, Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider;->access$000(Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider;)Ljava/util/concurrent/CopyOnWriteArrayList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/concurrent/CopyOnWriteArrayList;->clear()V

    .line 175
    iget-object v1, p0, Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider$1;->this$0:Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider;

    invoke-static {v1, v0}, Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider;->access$200(Lcom/nokia/homescreen/fastlane/provider/FastlaneProvider;Ljava/util/Iterator;)V

    goto :goto_0
.end method
