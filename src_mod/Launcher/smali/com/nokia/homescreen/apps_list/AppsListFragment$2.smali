.class Lcom/nokia/homescreen/apps_list/AppsListFragment$2;
.super Landroid/database/DataSetObserver;
.source "AppsListFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/nokia/homescreen/apps_list/AppsListFragment;->onActivityCreated(Landroid/os/Bundle;)V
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
    .line 119
    iput-object p1, p0, Lcom/nokia/homescreen/apps_list/AppsListFragment$2;->this$0:Lcom/nokia/homescreen/apps_list/AppsListFragment;

    invoke-direct {p0}, Landroid/database/DataSetObserver;-><init>()V

    return-void
.end method


# virtual methods
.method public onChanged()V
    .locals 3

    .prologue
    const/4 v2, 0x1

    .line 122
    iget-object v0, p0, Lcom/nokia/homescreen/apps_list/AppsListFragment$2;->this$0:Lcom/nokia/homescreen/apps_list/AppsListFragment;

    invoke-static {v0}, Lcom/nokia/homescreen/apps_list/AppsListFragment;->access$500(Lcom/nokia/homescreen/apps_list/AppsListFragment;)Landroid/widget/ExpandableListView;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/nokia/homescreen/apps_list/AppsListFragment$2;->this$0:Lcom/nokia/homescreen/apps_list/AppsListFragment;

    invoke-static {v0}, Lcom/nokia/homescreen/apps_list/AppsListFragment;->access$600(Lcom/nokia/homescreen/apps_list/AppsListFragment;)Z

    move-result v0

    if-ne v2, v0, :cond_0

    .line 123
    iget-object v0, p0, Lcom/nokia/homescreen/apps_list/AppsListFragment$2;->this$0:Lcom/nokia/homescreen/apps_list/AppsListFragment;

    const/4 v1, -0x2

    invoke-static {v0, v2, v1}, Lcom/nokia/homescreen/apps_list/AppsListFragment;->access$700(Lcom/nokia/homescreen/apps_list/AppsListFragment;ZI)V

    .line 124
    :cond_0
    return-void
.end method

.method public onInvalidated()V
    .locals 0

    .prologue
    .line 128
    return-void
.end method
