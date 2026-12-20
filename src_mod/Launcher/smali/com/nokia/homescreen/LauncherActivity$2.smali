.class Lcom/nokia/homescreen/LauncherActivity$2;
.super Landroid/support/v4/view/ViewPager$SimpleOnPageChangeListener;
.source "LauncherActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/nokia/homescreen/LauncherActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/nokia/homescreen/LauncherActivity;


# direct methods
.method constructor <init>(Lcom/nokia/homescreen/LauncherActivity;)V
    .locals 0

    .prologue
    .line 202
    iput-object p1, p0, Lcom/nokia/homescreen/LauncherActivity$2;->this$0:Lcom/nokia/homescreen/LauncherActivity;

    invoke-direct {p0}, Landroid/support/v4/view/ViewPager$SimpleOnPageChangeListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onPageScrollStateChanged(I)V
    .locals 2
    .param p1, "state"    # I

    .prologue
    const/4 v1, 0x1

    .line 222
    iget-object v0, p0, Lcom/nokia/homescreen/LauncherActivity$2;->this$0:Lcom/nokia/homescreen/LauncherActivity;

    invoke-static {v0}, Lcom/nokia/homescreen/LauncherActivity;->access$100(Lcom/nokia/homescreen/LauncherActivity;)I

    move-result v0

    if-ne v1, v0, :cond_0

    if-ne v1, p1, :cond_0

    .line 223
    iget-object v0, p0, Lcom/nokia/homescreen/LauncherActivity$2;->this$0:Lcom/nokia/homescreen/LauncherActivity;

    invoke-static {v0}, Lcom/nokia/homescreen/LauncherActivity;->access$300(Lcom/nokia/homescreen/LauncherActivity;)Lcom/nokia/homescreen/LauncherActivity$PagerAdapter;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/nokia/homescreen/LauncherActivity$PagerAdapter;->getItem(I)Landroid/support/v4/app/Fragment;

    move-result-object v0

    check-cast v0, Lcom/nokia/homescreen/apps_menu/AppsMenuPage;

    invoke-virtual {v0}, Lcom/nokia/homescreen/apps_menu/AppsMenuPage;->draggingPager()V

    .line 226
    :cond_0
    iget-object v0, p0, Lcom/nokia/homescreen/LauncherActivity$2;->this$0:Lcom/nokia/homescreen/LauncherActivity;

    invoke-static {v0}, Lcom/nokia/homescreen/LauncherActivity;->access$400(Lcom/nokia/homescreen/LauncherActivity;)I

    move-result v0

    iget-object v1, p0, Lcom/nokia/homescreen/LauncherActivity$2;->this$0:Lcom/nokia/homescreen/LauncherActivity;

    invoke-static {v1}, Lcom/nokia/homescreen/LauncherActivity;->access$100(Lcom/nokia/homescreen/LauncherActivity;)I

    move-result v1

    if-eq v0, v1, :cond_1

    if-nez p1, :cond_1

    .line 229
    iget-object v0, p0, Lcom/nokia/homescreen/LauncherActivity$2;->this$0:Lcom/nokia/homescreen/LauncherActivity;

    iget-object v1, p0, Lcom/nokia/homescreen/LauncherActivity$2;->this$0:Lcom/nokia/homescreen/LauncherActivity;

    invoke-static {v1}, Lcom/nokia/homescreen/LauncherActivity;->access$400(Lcom/nokia/homescreen/LauncherActivity;)I

    move-result v1

    invoke-static {v0, v1}, Lcom/nokia/homescreen/LauncherActivity;->access$500(Lcom/nokia/homescreen/LauncherActivity;I)V

    .line 230
    iget-object v0, p0, Lcom/nokia/homescreen/LauncherActivity$2;->this$0:Lcom/nokia/homescreen/LauncherActivity;

    iget-object v1, p0, Lcom/nokia/homescreen/LauncherActivity$2;->this$0:Lcom/nokia/homescreen/LauncherActivity;

    invoke-static {v1}, Lcom/nokia/homescreen/LauncherActivity;->access$100(Lcom/nokia/homescreen/LauncherActivity;)I

    move-result v1

    invoke-static {v0, v1}, Lcom/nokia/homescreen/LauncherActivity;->access$402(Lcom/nokia/homescreen/LauncherActivity;I)I

    .line 232
    :cond_1
    return-void
.end method

.method public onPageSelected(I)V
    .locals 2
    .param p1, "position"    # I

    .prologue
    const/4 v1, 0x2

    if-nez p1, :cond_allow_sel

    iget-object v0, p0, Lcom/nokia/homescreen/LauncherActivity$2;->this$0:Lcom/nokia/homescreen/LauncherActivity;

    invoke-static {v0}, Lcom/nokia/homescreen/LauncherActivity;->access$200(Lcom/nokia/homescreen/LauncherActivity;)Lcom/nokia/homescreen/HomescreenViewPager;

    move-result-object v0

    if-eqz v0, :cond_allow_sel

    invoke-virtual {v0}, Lcom/nokia/homescreen/HomescreenViewPager;->isFastlaneDisabled()Z

    move-result v0

    if-eqz v0, :cond_allow_sel

    iget-object v0, p0, Lcom/nokia/homescreen/LauncherActivity$2;->this$0:Lcom/nokia/homescreen/LauncherActivity;

    invoke-static {v0}, Lcom/nokia/homescreen/LauncherActivity;->access$200(Lcom/nokia/homescreen/LauncherActivity;)Lcom/nokia/homescreen/HomescreenViewPager;

    move-result-object v0

    const/4 p1, 0x1

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/support/v4/view/ViewPager;->setCurrentItem(IZ)V

    iget-object v0, p0, Lcom/nokia/homescreen/LauncherActivity$2;->this$0:Lcom/nokia/homescreen/LauncherActivity;

    invoke-static {v0, p1}, Lcom/nokia/homescreen/LauncherActivity;->access$102(Lcom/nokia/homescreen/LauncherActivity;I)I

    return-void

    :cond_allow_sel
    .line 206
    iget-object v0, p0, Lcom/nokia/homescreen/LauncherActivity$2;->this$0:Lcom/nokia/homescreen/LauncherActivity;

    invoke-virtual {v0}, Landroid/app/Activity;->invalidateOptionsMenu()V

    .line 207
    iget-object v0, p0, Lcom/nokia/homescreen/LauncherActivity$2;->this$0:Lcom/nokia/homescreen/LauncherActivity;

    invoke-static {v0, p1}, Lcom/nokia/homescreen/LauncherActivity;->access$102(Lcom/nokia/homescreen/LauncherActivity;I)I

    .line 209
    if-ne v1, p1, :cond_0

    .line 212
    iget-object v0, p0, Lcom/nokia/homescreen/LauncherActivity$2;->this$0:Lcom/nokia/homescreen/LauncherActivity;

    invoke-static {v0}, Lcom/nokia/homescreen/LauncherActivity;->access$300(Lcom/nokia/homescreen/LauncherActivity;)Lcom/nokia/homescreen/LauncherActivity$PagerAdapter;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/nokia/homescreen/LauncherActivity$PagerAdapter;->getItem(I)Landroid/support/v4/app/Fragment;

    move-result-object v0

    check-cast v0, Lcom/nokia/homescreen/apps_list/AppsListFragment;

    new-instance v1, Lcom/nokia/homescreen/LauncherActivity$2$1;

    invoke-direct {v1, p0}, Lcom/nokia/homescreen/LauncherActivity$2$1;-><init>(Lcom/nokia/homescreen/LauncherActivity$2;)V

    invoke-virtual {v0, v1}, Lcom/nokia/homescreen/apps_list/AppsListFragment;->setCallback(Lcom/nokia/homescreen/apps_list/AppsListFragment$AppListCallback;)V

    .line 219
    :cond_0
    return-void
.end method
