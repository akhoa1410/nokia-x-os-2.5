.class Lcom/nokia/homescreen/apps_list/AppsListFragment$1;
.super Landroid/content/BroadcastReceiver;
.source "AppsListFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/nokia/homescreen/apps_list/AppsListFragment;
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
    .line 92
    iput-object p1, p0, Lcom/nokia/homescreen/apps_list/AppsListFragment$1;->this$0:Lcom/nokia/homescreen/apps_list/AppsListFragment;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 5
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .prologue
    .line 95
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    .line 96
    .local v0, "action":Ljava/lang/String;
    const-string v1, "com.nokia.homescreen.APPS_MENU_CONTENT_CHANGED"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 97
    iget-object v1, p0, Lcom/nokia/homescreen/apps_list/AppsListFragment$1;->this$0:Lcom/nokia/homescreen/apps_list/AppsListFragment;

    const-string v2, "onReceive, Menu content changed"

    invoke-static {v1, v2}, Lcom/nokia/homescreen/apps_list/AppsListFragment;->access$000(Lcom/nokia/homescreen/apps_list/AppsListFragment;Ljava/lang/String;)V

    .line 98
    iget-object v1, p0, Lcom/nokia/homescreen/apps_list/AppsListFragment$1;->this$0:Lcom/nokia/homescreen/apps_list/AppsListFragment;

    iget-object v2, p0, Lcom/nokia/homescreen/apps_list/AppsListFragment$1;->this$0:Lcom/nokia/homescreen/apps_list/AppsListFragment;

    invoke-static {v2}, Lcom/nokia/homescreen/apps_list/AppsListFragment;->access$200(Lcom/nokia/homescreen/apps_list/AppsListFragment;)Lcom/nokia/homescreen/apps_menu/AppsMenuContent;

    move-result-object v2

    invoke-virtual {v2}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->getAlphabets()Landroid/database/Cursor;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/nokia/homescreen/apps_list/AppsListFragment;->access$102(Lcom/nokia/homescreen/apps_list/AppsListFragment;Landroid/database/Cursor;)Landroid/database/Cursor;

    .line 99
    iget-object v1, p0, Lcom/nokia/homescreen/apps_list/AppsListFragment$1;->this$0:Lcom/nokia/homescreen/apps_list/AppsListFragment;

    new-instance v2, Lcom/nokia/homescreen/apps_list/AppsListCursorWrapper;

    iget-object v3, p0, Lcom/nokia/homescreen/apps_list/AppsListFragment$1;->this$0:Lcom/nokia/homescreen/apps_list/AppsListFragment;

    invoke-static {v3}, Lcom/nokia/homescreen/apps_list/AppsListFragment;->access$100(Lcom/nokia/homescreen/apps_list/AppsListFragment;)Landroid/database/Cursor;

    move-result-object v3

    const/4 v4, 0x0

    invoke-direct {v2, v3, v4}, Lcom/nokia/homescreen/apps_list/AppsListCursorWrapper;-><init>(Landroid/database/Cursor;Z)V

    invoke-static {v1, v2}, Lcom/nokia/homescreen/apps_list/AppsListFragment;->access$302(Lcom/nokia/homescreen/apps_list/AppsListFragment;Lcom/nokia/homescreen/apps_list/AppsListCursorWrapper;)Lcom/nokia/homescreen/apps_list/AppsListCursorWrapper;

    .line 100
    iget-object v1, p0, Lcom/nokia/homescreen/apps_list/AppsListFragment$1;->this$0:Lcom/nokia/homescreen/apps_list/AppsListFragment;

    invoke-static {v1}, Lcom/nokia/homescreen/apps_list/AppsListFragment;->access$400(Lcom/nokia/homescreen/apps_list/AppsListFragment;)Lcom/nokia/homescreen/apps_list/AppsListAdapter;

    move-result-object v1

    iget-object v2, p0, Lcom/nokia/homescreen/apps_list/AppsListFragment$1;->this$0:Lcom/nokia/homescreen/apps_list/AppsListFragment;

    invoke-static {v2}, Lcom/nokia/homescreen/apps_list/AppsListFragment;->access$300(Lcom/nokia/homescreen/apps_list/AppsListFragment;)Lcom/nokia/homescreen/apps_list/AppsListCursorWrapper;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/CursorTreeAdapter;->changeCursor(Landroid/database/Cursor;)V

    .line 102
    :cond_0
    return-void
.end method
