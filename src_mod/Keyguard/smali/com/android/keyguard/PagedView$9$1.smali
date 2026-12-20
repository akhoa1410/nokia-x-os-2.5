.class Lcom/android/keyguard/PagedView$9$1;
.super Landroid/animation/AnimatorListenerAdapter;
.source "PagedView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/keyguard/PagedView$9;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/android/keyguard/PagedView$9;


# direct methods
.method constructor <init>(Lcom/android/keyguard/PagedView$9;)V
    .locals 0

    .prologue
    .line 2584
    iput-object p1, p0, Lcom/android/keyguard/PagedView$9$1;->this$1:Lcom/android/keyguard/PagedView$9;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 4
    .param p1, "animation"    # Landroid/animation/Animator;

    .prologue
    const/4 v3, 0x0

    .line 2587
    iget-object v0, p0, Lcom/android/keyguard/PagedView$9$1;->this$1:Lcom/android/keyguard/PagedView$9;

    iget-object v0, v0, Lcom/android/keyguard/PagedView$9;->this$0:Lcom/android/keyguard/PagedView;

    invoke-static {v0, v3}, Lcom/android/keyguard/PagedView;->access$802(Lcom/android/keyguard/PagedView;Z)Z

    .line 2588
    iget-object v0, p0, Lcom/android/keyguard/PagedView$9$1;->this$1:Lcom/android/keyguard/PagedView$9;

    iget-object v0, v0, Lcom/android/keyguard/PagedView$9;->this$0:Lcom/android/keyguard/PagedView;

    invoke-virtual {v0}, Lcom/android/keyguard/PagedView;->onRemoveViewAnimationCompleted()V

    .line 2589
    iget-object v0, p0, Lcom/android/keyguard/PagedView$9$1;->this$1:Lcom/android/keyguard/PagedView$9;

    iget-object v0, v0, Lcom/android/keyguard/PagedView$9;->this$0:Lcom/android/keyguard/PagedView;

    iget-object v1, p0, Lcom/android/keyguard/PagedView$9$1;->this$1:Lcom/android/keyguard/PagedView$9;

    iget-object v1, v1, Lcom/android/keyguard/PagedView$9;->this$0:Lcom/android/keyguard/PagedView;

    iget v1, v1, Lcom/android/keyguard/PagedView;->mCurrentPage:I

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v3, v2}, Lcom/android/keyguard/PagedView;->snapToPage(IIZ)V

    .line 2590
    return-void
.end method
