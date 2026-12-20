.class Lcom/nokia/homescreen/apps_list/AppsListFragment$3;
.super Ljava/lang/Object;
.source "AppsListFragment.java"

# interfaces
.implements Landroid/widget/ExpandableListView$OnChildClickListener;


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
    .line 143
    iput-object p1, p0, Lcom/nokia/homescreen/apps_list/AppsListFragment$3;->this$0:Lcom/nokia/homescreen/apps_list/AppsListFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onChildClick(Landroid/widget/ExpandableListView;Landroid/view/View;IIJ)Z
    .locals 9
    .param p1, "parent"    # Landroid/widget/ExpandableListView;
    .param p2, "v"    # Landroid/view/View;
    .param p3, "groupPosition"    # I
    .param p4, "childPosition"    # I
    .param p5, "id"    # J

    .prologue
    .line 147
    move-object v0, p2

    check-cast v0, Lcom/nokia/homescreen/apps_list/AppsListItem;

    .line 148
    .local v0, "appItem":Lcom/nokia/homescreen/apps_list/AppsListItem;
    if-eqz v0, :cond_0

    .line 149
    invoke-virtual {v0}, Lcom/nokia/homescreen/apps_list/AppsListItem;->getData()Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    move-result-object v1

    .line 150
    .local v1, "data":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    if-eqz v1, :cond_0

    .line 151
    iget v5, v1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->type:I

    sparse-switch v5, :sswitch_data_0

    .line 177
    .end local v1    # "data":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    :cond_0
    :goto_0
    const/4 v5, 0x1

    return v5

    .line 153
    .restart local v1    # "data":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    :sswitch_0
    iget-object v5, v1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->source:Ljava/lang/String;

    if-eqz v5, :cond_0

    .line 154
    const/4 v3, 0x0

    .line 155
    .local v3, "intent":Landroid/content/Intent;
    iget-object v5, p0, Lcom/nokia/homescreen/apps_list/AppsListFragment$3;->this$0:Lcom/nokia/homescreen/apps_list/AppsListFragment;

    invoke-static {v5}, Lcom/nokia/homescreen/apps_list/AppsListFragment;->access$800(Lcom/nokia/homescreen/apps_list/AppsListFragment;)Landroid/content/Context;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v4

    .line 156
    .local v4, "pm":Landroid/content/pm/PackageManager;
    iget-object v5, v1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->source:Ljava/lang/String;

    invoke-virtual {v4, v5}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v3

    .line 157
    if-eqz v3, :cond_0

    iget-object v5, v1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->activity:Ljava/lang/String;

    if-eqz v5, :cond_0

    .line 158
    new-instance v5, Landroid/content/ComponentName;

    iget-object v6, v1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->source:Ljava/lang/String;

    iget-object v7, v1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->activity:Ljava/lang/String;

    invoke-direct {v5, v6, v7}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v3, v5}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 159
    const/high16 v5, 0x10200000

    invoke-virtual {v3, v5}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 162
    :try_start_0
    iget-object v5, p0, Lcom/nokia/homescreen/apps_list/AppsListFragment$3;->this$0:Lcom/nokia/homescreen/apps_list/AppsListFragment;

    invoke-static {v5}, Lcom/nokia/homescreen/apps_list/AppsListFragment;->access$800(Lcom/nokia/homescreen/apps_list/AppsListFragment;)Landroid/content/Context;

    move-result-object v5

    invoke-virtual {v5, v3}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 163
    iget-object v5, p0, Lcom/nokia/homescreen/apps_list/AppsListFragment$3;->this$0:Lcom/nokia/homescreen/apps_list/AppsListFragment;

    invoke-virtual {v5}, Landroid/support/v4/app/Fragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v5

    invoke-static {v5}, Lcom/nokia/homescreen/LauncherActivity;->applyAppOpenTransition(Landroid/content/Context;)V

    check-cast v5, Lcom/nokia/homescreen/LauncherActivity;

    invoke-virtual {v5}, Lcom/nokia/homescreen/LauncherActivity;->onActivityLaunched()V
    :try_end_0
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 164
    :catch_0
    move-exception v2

    .line 166
    .local v2, "error":Landroid/content/ActivityNotFoundException;
    iget-object v5, p0, Lcom/nokia/homescreen/apps_list/AppsListFragment$3;->this$0:Lcom/nokia/homescreen/apps_list/AppsListFragment;

    invoke-virtual {v2}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Lcom/nokia/homescreen/apps_list/AppsListFragment;->access$000(Lcom/nokia/homescreen/apps_list/AppsListFragment;Ljava/lang/String;)V

    goto :goto_0

    .line 172
    .end local v2    # "error":Landroid/content/ActivityNotFoundException;
    .end local v3    # "intent":Landroid/content/Intent;
    .end local v4    # "pm":Landroid/content/pm/PackageManager;
    :sswitch_1
    iget-object v5, p0, Lcom/nokia/homescreen/apps_list/AppsListFragment$3;->this$0:Lcom/nokia/homescreen/apps_list/AppsListFragment;

    iget-object v6, v1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->name:Ljava/lang/String;

    iget v7, v1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->id:I

    const/4 v8, 0x0

    invoke-static {v5, v6, v7, v8}, Lcom/nokia/homescreen/apps_list/AppsListFragment;->access$900(Lcom/nokia/homescreen/apps_list/AppsListFragment;Ljava/lang/String;IZ)V

    goto :goto_0

    .line 151
    nop

    :sswitch_data_0
    .sparse-switch
        0x1 -> :sswitch_0
        0x5 -> :sswitch_1
    .end sparse-switch
.end method
