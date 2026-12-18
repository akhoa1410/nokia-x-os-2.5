.class Lcom/android/systemui/recent/RecentsPanelView$4;
.super Ljava/lang/Object;
.source "RecentsPanelView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/systemui/recent/RecentsPanelView;->clearAllTasks()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final mAppContext:Landroid/content/Context;

.field private final mBeforeAvailBytes:J


# direct methods
.method constructor <init>(Landroid/content/Context;J)V
    .locals 0
    .param p1, "appContext"    # Landroid/content/Context;
    .param p2, "beforeAvailBytes"    # J

    .prologue
    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lcom/android/systemui/recent/RecentsPanelView$4;->mAppContext:Landroid/content/Context;

    .line 3
    iput-wide p2, p0, Lcom/android/systemui/recent/RecentsPanelView$4;->mBeforeAvailBytes:J

    .line 4
    return-void
.end method


# virtual methods
.method public run()V
    .locals 10

    .prologue
    .line 5
    iget-object v0, p0, Lcom/android/systemui/recent/RecentsPanelView$4;->mAppContext:Landroid/content/Context;

    const-string v1, "activity"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/ActivityManager;

    .line 6
    .local v1, "am":Landroid/app/ActivityManager;
    if-nez v1, :cond_0

    .line 22
    :goto_0
    return-void

    .line 9
    :cond_0
    new-instance v2, Landroid/app/ActivityManager$MemoryInfo;

    invoke-direct {v2}, Landroid/app/ActivityManager$MemoryInfo;-><init>()V

    .line 10
    .local v2, "memInfo":Landroid/app/ActivityManager$MemoryInfo;
    invoke-virtual {v1, v2}, Landroid/app/ActivityManager;->getMemoryInfo(Landroid/app/ActivityManager$MemoryInfo;)V

    .line 11
    iget-wide v3, v2, Landroid/app/ActivityManager$MemoryInfo;->availMem:J

    .line 12
    .local v3, "afterBytes":J
    const/16 v5, 0x14

    shr-long v6, v3, v5

    long-to-int v6, v6

    .line 13
    .local v6, "freeMB":I
    iget-wide v7, p0, Lcom/android/systemui/recent/RecentsPanelView$4;->mBeforeAvailBytes:J

    sub-long/2addr v3, v7

    .line 14
    const-wide/16 v7, 0x0

    cmp-long v9, v3, v7

    if-lez v9, :cond_1

    .line 15
    shr-long/2addr v3, v5

    long-to-int v3, v3

    .line 18
    .local v3, "freedMB":I
    :goto_1
    if-lez v3, :cond_2

    .line 19
    const v4, 0x7f0a00e9

    const/4 v5, 0x2

    new-array v5, v5, [Ljava/lang/Object;

    const/4 v7, 0x0

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    aput-object v8, v5, v7

    const/4 v7, 0x1

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    aput-object v8, v5, v7

    invoke-virtual {v0, v4, v5}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    .line 21
    .local v4, "msg":Ljava/lang/String;
    :goto_2
    const/4 v5, 0x0

    invoke-static {v0, v4, v5}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v5

    invoke-virtual {v5}, Landroid/widget/Toast;->show()V

    goto :goto_0

    .line 17
    .end local v4    # "msg":Ljava/lang/String;
    .local v3, "afterBytes":J
    :cond_1
    const/4 v3, 0x0

    .local v3, "freedMB":I
    goto :goto_1

    .line 20
    :cond_2
    const v4, 0x7f0a00ea

    const/4 v5, 0x1

    new-array v5, v5, [Ljava/lang/Object;

    const/4 v7, 0x0

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    aput-object v8, v5, v7

    invoke-virtual {v0, v4, v5}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    .restart local v4    # "msg":Ljava/lang/String;
    goto :goto_2
.end method
