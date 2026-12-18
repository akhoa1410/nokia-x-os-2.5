.class Lcom/android/settings/applications/ScrollableTabView$1;
.super Ljava/lang/Object;
.source "ScrollableTabView.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/settings/applications/ScrollableTabView;->initTabs()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/settings/applications/ScrollableTabView;

.field final synthetic val$index:I


# direct methods
.method constructor <init>(Lcom/android/settings/applications/ScrollableTabView;I)V
    .locals 0

    .prologue
    .line 110
    iput-object p1, p0, Lcom/android/settings/applications/ScrollableTabView$1;->this$0:Lcom/android/settings/applications/ScrollableTabView;

    iput p2, p0, Lcom/android/settings/applications/ScrollableTabView$1;->val$index:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3
    .param p1, "v"    # Landroid/view/View;

    .prologue
    .line 113
    iget-object v0, p0, Lcom/android/settings/applications/ScrollableTabView$1;->this$0:Lcom/android/settings/applications/ScrollableTabView;

    invoke-static {v0}, Lcom/android/settings/applications/ScrollableTabView;->access$000(Lcom/android/settings/applications/ScrollableTabView;)Lcom/android/settings/widget/BounceViewPager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/support/v4/view/ViewPager;->getCurrentItem()I

    move-result v0

    iget v1, p0, Lcom/android/settings/applications/ScrollableTabView$1;->val$index:I

    if-ne v0, v1, :cond_0

    .line 114
    iget-object v0, p0, Lcom/android/settings/applications/ScrollableTabView$1;->this$0:Lcom/android/settings/applications/ScrollableTabView;

    iget v1, p0, Lcom/android/settings/applications/ScrollableTabView$1;->val$index:I

    invoke-virtual {v0, v1}, Lcom/android/settings/applications/ScrollableTabView;->selectTab(I)V

    .line 118
    :goto_0
    return-void

    .line 116
    :cond_0
    iget-object v0, p0, Lcom/android/settings/applications/ScrollableTabView$1;->this$0:Lcom/android/settings/applications/ScrollableTabView;

    invoke-static {v0}, Lcom/android/settings/applications/ScrollableTabView;->access$000(Lcom/android/settings/applications/ScrollableTabView;)Lcom/android/settings/widget/BounceViewPager;

    move-result-object v0

    iget v1, p0, Lcom/android/settings/applications/ScrollableTabView$1;->val$index:I

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/support/v4/view/ViewPager;->setCurrentItem(IZ)V

    goto :goto_0
.end method
