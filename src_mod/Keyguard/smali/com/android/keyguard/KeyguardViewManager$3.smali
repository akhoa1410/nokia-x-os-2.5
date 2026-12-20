.class Lcom/android/keyguard/KeyguardViewManager$3;
.super Ljava/lang/Object;
.source "KeyguardViewManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/keyguard/KeyguardViewManager;->hide(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/keyguard/KeyguardViewManager;

.field final synthetic val$lastView:Lcom/android/keyguard/KeyguardViewBase;

.field final synthetic val$remove:Z


# direct methods
.method constructor <init>(Lcom/android/keyguard/KeyguardViewManager;Lcom/android/keyguard/KeyguardViewBase;Z)V
    .locals 0

    .prologue
    .line 610
    iput-object p1, p0, Lcom/android/keyguard/KeyguardViewManager$3;->this$0:Lcom/android/keyguard/KeyguardViewManager;

    iput-object p2, p0, Lcom/android/keyguard/KeyguardViewManager$3;->val$lastView:Lcom/android/keyguard/KeyguardViewBase;

    iput-boolean p3, p0, Lcom/android/keyguard/KeyguardViewManager$3;->val$remove:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .prologue
    .line 613
    iget-object v1, p0, Lcom/android/keyguard/KeyguardViewManager$3;->this$0:Lcom/android/keyguard/KeyguardViewManager;

    monitor-enter v1

    .line 614
    :try_start_0
    iget-object v0, p0, Lcom/android/keyguard/KeyguardViewManager$3;->val$lastView:Lcom/android/keyguard/KeyguardViewBase;

    invoke-virtual {v0}, Lcom/android/keyguard/KeyguardViewBase;->cleanUp()V

    .line 615
    iget-object v0, p0, Lcom/android/keyguard/KeyguardViewManager$3;->this$0:Lcom/android/keyguard/KeyguardViewManager;

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Lcom/android/keyguard/KeyguardViewManager;->updateShowWallpaper(Z)V

    .line 616
    iget-object v0, p0, Lcom/android/keyguard/KeyguardViewManager$3;->this$0:Lcom/android/keyguard/KeyguardViewManager;

    invoke-static {v0}, Lcom/android/keyguard/KeyguardViewManager;->access$100(Lcom/android/keyguard/KeyguardViewManager;)Lcom/android/keyguard/KeyguardViewManager$ViewManagerHost;

    move-result-object v0

    iget-object v2, p0, Lcom/android/keyguard/KeyguardViewManager$3;->val$lastView:Lcom/android/keyguard/KeyguardViewBase;

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 617
    iget-boolean v0, p0, Lcom/android/keyguard/KeyguardViewManager$3;->val$remove:Z

    if-eqz v0, :cond_0

    .line 618
    iget-object v0, p0, Lcom/android/keyguard/KeyguardViewManager$3;->this$0:Lcom/android/keyguard/KeyguardViewManager;

    invoke-static {v0}, Lcom/android/keyguard/KeyguardViewManager;->access$100(Lcom/android/keyguard/KeyguardViewManager;)Lcom/android/keyguard/KeyguardViewManager$ViewManagerHost;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewGroup;->removeAllViews()V

    .line 620
    :cond_0
    monitor-exit v1

    .line 621
    return-void

    .line 620
    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method
