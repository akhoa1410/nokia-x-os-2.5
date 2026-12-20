.class Lcom/android/keyguard/KeyguardBackgroundView$1;
.super Ljava/lang/Object;
.source "KeyguardBackgroundView.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/keyguard/KeyguardBackgroundView;->onFinishInflate()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/keyguard/KeyguardBackgroundView;


# direct methods
.method constructor <init>(Lcom/android/keyguard/KeyguardBackgroundView;)V
    .locals 0

    .prologue
    .line 250
    iput-object p1, p0, Lcom/android/keyguard/KeyguardBackgroundView$1;->this$0:Lcom/android/keyguard/KeyguardBackgroundView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 6
    .param p1, "v"    # Landroid/view/View;

    .prologue
    .line 253
    iget-object v4, p0, Lcom/android/keyguard/KeyguardBackgroundView$1;->this$0:Lcom/android/keyguard/KeyguardBackgroundView;

    invoke-static {v4}, Lcom/android/keyguard/KeyguardBackgroundView;->access$000(Lcom/android/keyguard/KeyguardBackgroundView;)Lcom/android/keyguard/KeyguardWidgetPager;

    move-result-object v4

    if-eqz v4, :cond_0

    .line 254
    iget-object v4, p0, Lcom/android/keyguard/KeyguardBackgroundView$1;->this$0:Lcom/android/keyguard/KeyguardBackgroundView;

    invoke-static {v4}, Lcom/android/keyguard/KeyguardBackgroundView;->access$000(Lcom/android/keyguard/KeyguardBackgroundView;)Lcom/android/keyguard/KeyguardWidgetPager;

    move-result-object v4

    invoke-virtual {v4}, Lcom/android/keyguard/PagedView;->getCurrentPage()I

    move-result v0

    .line 255
    .local v0, "currentPage":I
    iget-object v4, p0, Lcom/android/keyguard/KeyguardBackgroundView$1;->this$0:Lcom/android/keyguard/KeyguardBackgroundView;

    invoke-static {v4}, Lcom/android/keyguard/KeyguardBackgroundView;->access$000(Lcom/android/keyguard/KeyguardBackgroundView;)Lcom/android/keyguard/KeyguardWidgetPager;

    move-result-object v4

    invoke-virtual {v4, v0}, Lcom/android/keyguard/PagedView;->getPageAt(I)Landroid/view/View;

    move-result-object v3

    .line 256
    .local v3, "viewToDelete":Landroid/view/View;
    iget-object v4, p0, Lcom/android/keyguard/KeyguardBackgroundView$1;->this$0:Lcom/android/keyguard/KeyguardBackgroundView;

    invoke-static {v4}, Lcom/android/keyguard/KeyguardBackgroundView;->access$000(Lcom/android/keyguard/KeyguardBackgroundView;)Lcom/android/keyguard/KeyguardWidgetPager;

    move-result-object v4

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Lcom/android/keyguard/PagedView;->isReordering(Z)Z

    move-result v2

    .line 257
    .local v2, "isReordering":Z
    iget-object v4, p0, Lcom/android/keyguard/KeyguardBackgroundView$1;->this$0:Lcom/android/keyguard/KeyguardBackgroundView;

    invoke-static {v4}, Lcom/android/keyguard/KeyguardBackgroundView;->access$000(Lcom/android/keyguard/KeyguardBackgroundView;)Lcom/android/keyguard/KeyguardWidgetPager;

    move-result-object v4

    invoke-virtual {v4}, Lcom/android/keyguard/PagedView;->isPageMoving()Z

    move-result v1

    .line 259
    .local v1, "isPageMoving":Z
    if-eqz v2, :cond_0

    if-nez v1, :cond_0

    iget-object v4, p0, Lcom/android/keyguard/KeyguardBackgroundView$1;->this$0:Lcom/android/keyguard/KeyguardBackgroundView;

    invoke-static {v4}, Lcom/android/keyguard/KeyguardBackgroundView;->access$000(Lcom/android/keyguard/KeyguardBackgroundView;)Lcom/android/keyguard/KeyguardWidgetPager;

    move-result-object v4

    invoke-virtual {v4, v0}, Lcom/android/keyguard/KeyguardWidgetPager;->isWidgetPage(I)Z

    move-result v4

    if-eqz v4, :cond_0

    iget-object v4, p0, Lcom/android/keyguard/KeyguardBackgroundView$1;->this$0:Lcom/android/keyguard/KeyguardBackgroundView;

    invoke-static {v4}, Lcom/android/keyguard/KeyguardBackgroundView;->access$000(Lcom/android/keyguard/KeyguardBackgroundView;)Lcom/android/keyguard/KeyguardWidgetPager;

    move-result-object v4

    invoke-virtual {v4, v0}, Lcom/android/keyguard/PagedView;->isStatusViewPage(I)Z

    move-result v4

    if-nez v4, :cond_0

    .line 261
    iget-object v4, p0, Lcom/android/keyguard/KeyguardBackgroundView$1;->this$0:Lcom/android/keyguard/KeyguardBackgroundView;

    invoke-static {v4}, Lcom/android/keyguard/KeyguardBackgroundView;->access$000(Lcom/android/keyguard/KeyguardBackgroundView;)Lcom/android/keyguard/KeyguardWidgetPager;

    move-result-object v4

    invoke-virtual {v4, v3}, Lcom/android/keyguard/PagedView;->onClickToDelete(Landroid/view/View;)V

    .line 264
    .end local v0    # "currentPage":I
    .end local v1    # "isPageMoving":Z
    .end local v2    # "isReordering":Z
    .end local v3    # "viewToDelete":Landroid/view/View;
    :cond_0
    return-void
.end method
