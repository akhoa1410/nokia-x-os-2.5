.class Lcom/nokia/homescreen/apps_menu/AppsMenuPage$1;
.super Landroid/content/BroadcastReceiver;
.source "AppsMenuPage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/nokia/homescreen/apps_menu/AppsMenuPage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/nokia/homescreen/apps_menu/AppsMenuPage;


# direct methods
.method constructor <init>(Lcom/nokia/homescreen/apps_menu/AppsMenuPage;)V
    .locals 0

    .prologue
    .line 78
    iput-object p1, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuPage$1;->this$0:Lcom/nokia/homescreen/apps_menu/AppsMenuPage;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 9
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .prologue
    const/4 v7, 0x0

    .line 81
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    .line 84
    .local v0, "action":Ljava/lang/String;
    const-string v5, "com.nokia.homescreen.APPS_MENU_CONTENT_CHANGED"

    invoke-virtual {v5, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 85
    iget-object v5, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuPage$1;->this$0:Lcom/nokia/homescreen/apps_menu/AppsMenuPage;

    invoke-static {v5}, Lcom/nokia/homescreen/apps_menu/AppsMenuPage;->access$000(Lcom/nokia/homescreen/apps_menu/AppsMenuPage;)Lcom/nokia/homescreen/apps_menu/FolderView;

    move-result-object v5

    if-eqz v5, :cond_0

    .line 86
    iget-object v5, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuPage$1;->this$0:Lcom/nokia/homescreen/apps_menu/AppsMenuPage;

    invoke-static {v5}, Lcom/nokia/homescreen/apps_menu/AppsMenuPage;->access$000(Lcom/nokia/homescreen/apps_menu/AppsMenuPage;)Lcom/nokia/homescreen/apps_menu/FolderView;

    move-result-object v5

    const-string v6, "reason"

    invoke-virtual {p2, v6, v7}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v6

    const-string v7, "item"

    const/4 v8, -0x1

    invoke-virtual {p2, v7, v8}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v7

    invoke-virtual {v5, v6, v7}, Lcom/nokia/homescreen/apps_menu/FolderView;->menuContentChanged(II)V

    .line 108
    :cond_0
    :goto_0
    return-void

    .line 89
    :cond_1
    const-string v5, "com.nokia.homescreen.UNINSTALLED_WIDGET_CHECK"

    invoke-virtual {v5, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 90
    iget-object v5, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuPage$1;->this$0:Lcom/nokia/homescreen/apps_menu/AppsMenuPage;

    invoke-static {v5}, Lcom/nokia/homescreen/apps_menu/AppsMenuPage;->access$100(Lcom/nokia/homescreen/apps_menu/AppsMenuPage;)Landroid/content/Context;

    move-result-object v5

    invoke-static {v5}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->getInstance(Landroid/content/Context;)Lcom/nokia/homescreen/apps_menu/AppsMenuContent;

    move-result-object v1

    .line 91
    .local v1, "appsMenuContent":Lcom/nokia/homescreen/apps_menu/AppsMenuContent;
    invoke-virtual {v1}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->getUninstalledWidgets()Landroid/database/Cursor;

    move-result-object v2

    .line 92
    .local v2, "cursor":Landroid/database/Cursor;
    if-eqz v2, :cond_0

    .line 94
    :try_start_0
    invoke-interface {v2}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v5

    if-eqz v5, :cond_3

    .line 96
    :cond_2
    const-string v5, "_id"

    invoke-static {v2, v5}, Lcom/nokia/homescreen/utils/CursorHelper;->getInt(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v3

    .line 97
    .local v3, "id":I
    const-string v5, "widget"

    invoke-static {v2, v5}, Lcom/nokia/homescreen/utils/CursorHelper;->getInt(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v4

    .line 98
    .local v4, "widgetId":I
    invoke-static {v4}, Lcom/nokia/homescreen/widgets/WidgetsManager;->removeWidget(I)Z

    .line 99
    const/4 v5, 0x0

    invoke-virtual {v1, v3, v5}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->removeItem(IZ)V

    .line 100
    invoke-interface {v2}, Landroid/database/Cursor;->moveToNext()Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-result v5

    if-nez v5, :cond_2

    .line 103
    .end local v3    # "id":I
    .end local v4    # "widgetId":I
    :cond_3
    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    goto :goto_0

    :catchall_0
    move-exception v5

    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    throw v5
.end method
