.class Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$InflateItemViewTask;
.super Landroid/os/AsyncTask;
.source "FastlaneRecentAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "InflateItemViewTask"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask",
        "<",
        "Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$FastlaneItemCacheInput;",
        "Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$FastlaneItemAndId;",
        "Ljava/lang/Void;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;

.field private final viewReference:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference",
            "<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;Landroid/view/View;)V
    .locals 1
    .param p2, "view"    # Landroid/view/View;

    .prologue
    .line 330
    iput-object p1, p0, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$InflateItemViewTask;->this$0:Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    .line 331
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$InflateItemViewTask;->viewReference:Ljava/lang/ref/WeakReference;

    .line 332
    return-void
.end method


# virtual methods
.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p1, "x0"    # [Ljava/lang/Object;

    .prologue
    .line 325
    check-cast p1, [Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$FastlaneItemCacheInput;

    .end local p1    # "x0":[Ljava/lang/Object;
    invoke-virtual {p0, p1}, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$InflateItemViewTask;->doInBackground([Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$FastlaneItemCacheInput;)Ljava/lang/Void;

    move-result-object v0

    return-object v0
.end method

.method protected varargs doInBackground([Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$FastlaneItemCacheInput;)Ljava/lang/Void;
    .locals 5
    .param p1, "items"    # [Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$FastlaneItemCacheInput;

    .prologue
    const/4 v4, 0x0

    const/4 v3, 0x0

    .line 337
    new-instance v0, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$FastlaneItemAndId;

    invoke-direct {v0, v4}, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$FastlaneItemAndId;-><init>(Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$1;)V

    .line 338
    .local v0, "flItemAndId":Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$FastlaneItemAndId;
    aget-object v1, p1, v3

    iget-wide v1, v1, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$FastlaneItemCacheInput;->id:J

    iput-wide v1, v0, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$FastlaneItemAndId;->id:J

    .line 339
    aget-object v1, p1, v3

    iget-object v1, v1, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$FastlaneItemCacheInput;->blob:[B

    invoke-static {v1}, Lcom/nokia/fastlane/FastlaneItem;->unmarshall([B)Lcom/nokia/fastlane/FastlaneItem;

    move-result-object v1

    iput-object v1, v0, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$FastlaneItemAndId;->flItem:Lcom/nokia/fastlane/FastlaneItem;

    .line 340
    aget-object v1, p1, v3

    iget-object v1, v1, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$FastlaneItemCacheInput;->blob:[B

    array-length v1, v1

    iput v1, v0, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$FastlaneItemAndId;->dataSize:I

    .line 342
    const/4 v1, 0x1

    new-array v1, v1, [Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$FastlaneItemAndId;

    aput-object v0, v1, v3

    invoke-virtual {p0, v1}, Landroid/os/AsyncTask;->publishProgress([Ljava/lang/Object;)V

    .line 343
    return-object v4
.end method

.method protected varargs onProgressUpdate([Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$FastlaneItemAndId;)V
    .locals 7
    .param p1, "flItemAndId"    # [Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$FastlaneItemAndId;

    .prologue
    const/4 v4, 0x0

    const/4 v6, 0x0

    .line 348
    new-instance v0, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$CachedFastlaneItem;

    invoke-direct {v0, v4}, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$CachedFastlaneItem;-><init>(Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$1;)V

    .line 349
    .local v0, "cachedFastlaneItem":Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$CachedFastlaneItem;
    aget-object v4, p1, v6

    iget-object v4, v4, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$FastlaneItemAndId;->flItem:Lcom/nokia/fastlane/FastlaneItem;

    iget-object v2, v4, Lcom/nokia/fastlane/FastlaneItem;->contentView:Landroid/widget/RemoteViews;

    .line 351
    .local v2, "rv":Landroid/widget/RemoteViews;
    :try_start_0
    iget-object v4, p0, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$InflateItemViewTask;->this$0:Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;

    invoke-static {v4}, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;->access$800(Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;)Landroid/content/Context;

    move-result-object v4

    const/4 v5, 0x0

    invoke-virtual {v2, v4, v5}, Landroid/widget/RemoteViews;->apply(Landroid/content/Context;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v4

    iput-object v4, v0, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$CachedFastlaneItem;->itemView:Landroid/view/View;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 358
    aget-object v4, p1, v6

    iget-wide v4, v4, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$FastlaneItemAndId;->id:J

    iput-wide v4, v0, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$CachedFastlaneItem;->id:J

    .line 359
    iget-object v4, v0, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$CachedFastlaneItem;->itemView:Landroid/view/View;

    const-string v5, "ItemView"

    invoke-virtual {v4, v5}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 360
    aget-object v4, p1, v6

    iget-object v4, v4, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$FastlaneItemAndId;->flItem:Lcom/nokia/fastlane/FastlaneItem;

    iget-object v4, v4, Lcom/nokia/fastlane/FastlaneItem;->contentIntent:Landroid/app/PendingIntent;

    iput-object v4, v0, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$CachedFastlaneItem;->contentIntent:Landroid/app/PendingIntent;

    .line 361
    aget-object v4, p1, v6

    iget-object v4, v4, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$FastlaneItemAndId;->flItem:Lcom/nokia/fastlane/FastlaneItem;

    iget v4, v4, Lcom/nokia/fastlane/FastlaneItem;->category:I

    iput v4, v0, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$CachedFastlaneItem;->category:I

    .line 362
    aget-object v4, p1, v6

    iget v4, v4, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$FastlaneItemAndId;->dataSize:I

    iput v4, v0, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$CachedFastlaneItem;->dataSize:I

    .line 363
    iget-object v4, p0, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$InflateItemViewTask;->this$0:Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;

    iget-object v5, v0, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$CachedFastlaneItem;->itemView:Landroid/view/View;

    invoke-static {v4, v5}, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;->access$1000(Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;Landroid/view/View;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 364
    iget-object v4, p0, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$InflateItemViewTask;->this$0:Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;

    iget-object v5, v0, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$CachedFastlaneItem;->itemView:Landroid/view/View;

    invoke-static {v4, v5}, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;->access$1100(Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;Landroid/view/View;)V

    .line 366
    :cond_0
    iget-object v4, p0, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$InflateItemViewTask;->this$0:Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;

    invoke-static {v4}, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;->access$900(Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;)Landroid/util/LruCache;

    move-result-object v4

    aget-object v5, p1, v6

    iget-wide v5, v5, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$FastlaneItemAndId;->id:J

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-virtual {v4, v5, v0}, Landroid/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 367
    iget-object v4, p0, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$InflateItemViewTask;->viewReference:Ljava/lang/ref/WeakReference;

    if-eqz v4, :cond_1

    .line 368
    iget-object v4, p0, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$InflateItemViewTask;->viewReference:Ljava/lang/ref/WeakReference;

    invoke-virtual {v4}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/View;

    .line 369
    .local v3, "view":Landroid/view/View;
    if-eqz v3, :cond_1

    .line 371
    iget-object v4, p0, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$InflateItemViewTask;->this$0:Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;

    invoke-static {v4, v3, v0}, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;->access$1200(Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;Landroid/view/View;Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$CachedFastlaneItem;)V

    .line 374
    .end local v3    # "view":Landroid/view/View;
    :cond_1
    :goto_0
    return-void

    .line 352
    :catch_0
    move-exception v1

    .line 353
    .local v1, "e":Ljava/lang/Exception;
    iput-boolean v6, v0, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$CachedFastlaneItem;->itemCachingSucceeded:Z

    .line 354
    iget-object v4, p0, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$InflateItemViewTask;->this$0:Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;

    invoke-static {v4}, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;->access$900(Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;)Landroid/util/LruCache;

    move-result-object v4

    aget-object v5, p1, v6

    iget-wide v5, v5, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$FastlaneItemAndId;->id:J

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-virtual {v4, v5, v0}, Landroid/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 355
    invoke-virtual {v1}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_0
.end method

.method protected bridge synthetic onProgressUpdate([Ljava/lang/Object;)V
    .locals 0
    .param p1, "x0"    # [Ljava/lang/Object;

    .prologue
    .line 325
    check-cast p1, [Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$FastlaneItemAndId;

    .end local p1    # "x0":[Ljava/lang/Object;
    invoke-virtual {p0, p1}, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$InflateItemViewTask;->onProgressUpdate([Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$FastlaneItemAndId;)V

    return-void
.end method
