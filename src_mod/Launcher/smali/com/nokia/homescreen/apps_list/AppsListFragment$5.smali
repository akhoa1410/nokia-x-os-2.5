.class Lcom/nokia/homescreen/apps_list/AppsListFragment$5;
.super Ljava/lang/Object;
.source "AppsListFragment.java"

# interfaces
.implements Landroid/widget/AbsListView$RecyclerListener;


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
    .line 198
    iput-object p1, p0, Lcom/nokia/homescreen/apps_list/AppsListFragment$5;->this$0:Lcom/nokia/homescreen/apps_list/AppsListFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onMovedToScrapHeap(Landroid/view/View;)V
    .locals 5
    .param p1, "view"    # Landroid/view/View;

    .prologue
    .line 201
    const/4 v3, 0x0

    .line 203
    .local v3, "recycled":Lcom/nokia/homescreen/apps_list/AppsListItem;
    :try_start_0
    move-object v0, p1

    check-cast v0, Lcom/nokia/homescreen/apps_list/AppsListItem;

    move-object v3, v0
    :try_end_0
    .catch Ljava/lang/ClassCastException; {:try_start_0 .. :try_end_0} :catch_0

    .line 208
    :goto_0
    if-eqz v3, :cond_0

    .line 209
    invoke-virtual {v3}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/nokia/homescreen/apps_list/AppsListAdapter$IconViewHolder;

    .line 210
    .local v2, "loader":Lcom/nokia/homescreen/apps_list/AppsListAdapter$IconViewHolder;
    if-eqz v2, :cond_0

    .line 211
    const/4 v4, 0x0

    iput-boolean v4, v2, Lcom/nokia/homescreen/apps_list/AppsListAdapter$IconViewHolder;->valid:Z

    .line 214
    .end local v2    # "loader":Lcom/nokia/homescreen/apps_list/AppsListAdapter$IconViewHolder;
    :cond_0
    return-void

    .line 205
    :catch_0
    move-exception v1

    .line 206
    .local v1, "e":Ljava/lang/ClassCastException;
    const/4 v3, 0x0

    goto :goto_0
.end method
