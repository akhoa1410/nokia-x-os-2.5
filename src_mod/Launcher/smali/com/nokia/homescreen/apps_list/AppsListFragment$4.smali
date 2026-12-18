.class Lcom/nokia/homescreen/apps_list/AppsListFragment$4;
.super Ljava/lang/Object;
.source "AppsListFragment.java"

# interfaces
.implements Landroid/widget/ExpandableListView$OnGroupClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/nokia/homescreen/apps_list/AppsListFragment;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/nokia/homescreen/apps_list/AppsListFragment;


# direct methods
.method constructor <init>(Lcom/nokia/homescreen/apps_list/AppsListFragment;)V
    .locals 0

    .prologue
    .line 184
    iput-object p1, p0, Lcom/nokia/homescreen/apps_list/AppsListFragment$4;->this$0:Lcom/nokia/homescreen/apps_list/AppsListFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onGroupClick(Landroid/widget/ExpandableListView;Landroid/view/View;IJ)Z
    .locals 5

    .prologue
    const/4 v4, 0x1

    .line 187
    iget-object v0, p0, Lcom/nokia/homescreen/apps_list/AppsListFragment$4;->this$0:Lcom/nokia/homescreen/apps_list/AppsListFragment;

    invoke-virtual {v0}, Landroid/support/v4/app/Fragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    check-cast v0, Lcom/nokia/homescreen/LauncherActivity;

    .line 188
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/nokia/homescreen/LauncherActivity;->setPageChangeAllowed(Z)V

    .line 189
    new-instance v1, Landroid/content/Intent;

    iget-object v2, p0, Lcom/nokia/homescreen/apps_list/AppsListFragment$4;->this$0:Lcom/nokia/homescreen/apps_list/AppsListFragment;

    invoke-static {v2}, Lcom/nokia/homescreen/apps_list/AppsListFragment;->access$800(Lcom/nokia/homescreen/apps_list/AppsListFragment;)Landroid/content/Context;

    move-result-object v2

    const-class v3, Lcom/nokia/homescreen/apps_list/AlphabetGrid;

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 190
    const-string v2, "visible_only"

    invoke-virtual {v1, v2, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 191
    const/high16 v2, 0x40000000    # 2.0f

    invoke-virtual {v1, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 192
    iget-object v2, p0, Lcom/nokia/homescreen/apps_list/AppsListFragment$4;->this$0:Lcom/nokia/homescreen/apps_list/AppsListFragment;

    invoke-virtual {v2, v1, v4}, Landroid/support/v4/app/Fragment;->startActivityForResult(Landroid/content/Intent;I)V

    .line 193
    invoke-virtual {v0}, Lcom/nokia/homescreen/LauncherActivity;->onActivityLaunched()V

    .line 194
    return v4
.end method
