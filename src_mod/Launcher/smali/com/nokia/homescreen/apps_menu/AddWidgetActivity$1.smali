.class Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$1;
.super Ljava/lang/Object;
.source "AddWidgetActivity.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/nokia/homescreen/apps_menu/AddWidgetActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/nokia/homescreen/apps_menu/AddWidgetActivity;

.field final synthetic val$adapter:Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$GridAdapter;


# direct methods
.method constructor <init>(Lcom/nokia/homescreen/apps_menu/AddWidgetActivity;Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$GridAdapter;)V
    .locals 0

    .prologue
    .line 86
    iput-object p1, p0, Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$1;->this$0:Lcom/nokia/homescreen/apps_menu/AddWidgetActivity;

    iput-object p2, p0, Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$1;->val$adapter:Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$GridAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 9
    .param p2, "view"    # Landroid/view/View;
    .param p3, "index"    # I
    .param p4, "id"    # J
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView",
            "<*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .prologue
    .line 89
    .local p1, "parent":Landroid/widget/AdapterView;, "Landroid/widget/AdapterView<*>;"
    iget-object v7, p0, Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$1;->val$adapter:Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$GridAdapter;

    invoke-virtual {v7, p3}, Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$GridAdapter;->getItem(I)Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$ItemData;

    move-result-object v1

    .line 90
    .local v1, "desc":Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$ItemData;
    if-eqz v1, :cond_1

    .line 91
    iget v7, v1, Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$ItemData;->type:I

    const/4 v8, 0x2

    if-ne v7, v8, :cond_2

    .line 93
    iget-object v7, p0, Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$1;->this$0:Lcom/nokia/homescreen/apps_menu/AddWidgetActivity;

    const v8, 0x7f080005

    invoke-virtual {v7, v8}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v6

    .line 94
    .local v6, "wait":Landroid/view/View;
    if-eqz v6, :cond_0

    .line 95
    const/4 v7, 0x0

    invoke-virtual {v6, v7}, Landroid/view/View;->setVisibility(I)V

    .line 98
    :cond_0
    :try_start_0
    new-instance v5, Lcom/nokia/homescreen/widgets/WidgetsManager;

    invoke-direct {v5}, Lcom/nokia/homescreen/widgets/WidgetsManager;-><init>()V

    .line 99
    .local v5, "mgr":Lcom/nokia/homescreen/widgets/WidgetsManager;
    iget-object v7, v1, Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$ItemData;->provider:Ljava/lang/Object;

    check-cast v7, Landroid/appwidget/AppWidgetProviderInfo;

    const/4 v8, 0x1

    invoke-virtual {v5, v7, v8}, Lcom/nokia/homescreen/widgets/WidgetsManager;->createWidget(Landroid/appwidget/AppWidgetProviderInfo;Z)V

    .line 100
    iget-object v7, p0, Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$1;->this$0:Lcom/nokia/homescreen/apps_menu/AddWidgetActivity;

    const/4 v8, -0x1

    invoke-virtual {v7, v8}, Landroid/app/Activity;->setResult(I)V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 106
    iget-object v7, p0, Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$1;->this$0:Lcom/nokia/homescreen/apps_menu/AddWidgetActivity;

    invoke-virtual {v7}, Landroid/app/Activity;->finish()V

    .line 120
    .end local v5    # "mgr":Lcom/nokia/homescreen/widgets/WidgetsManager;
    .end local v6    # "wait":Landroid/view/View;
    :cond_1
    :goto_0
    return-void

    .line 101
    .restart local v6    # "wait":Landroid/view/View;
    :catch_0
    move-exception v2

    .line 104
    .local v2, "e":Ljava/lang/IllegalArgumentException;
    :try_start_1
    iget-object v7, p0, Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$1;->this$0:Lcom/nokia/homescreen/apps_menu/AddWidgetActivity;

    const/4 v8, 0x0

    invoke-virtual {v7, v8}, Landroid/app/Activity;->setResult(I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 106
    iget-object v7, p0, Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$1;->this$0:Lcom/nokia/homescreen/apps_menu/AddWidgetActivity;

    invoke-virtual {v7}, Landroid/app/Activity;->finish()V

    goto :goto_0

    .end local v2    # "e":Ljava/lang/IllegalArgumentException;
    :catchall_0
    move-exception v7

    iget-object v8, p0, Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$1;->this$0:Lcom/nokia/homescreen/apps_menu/AddWidgetActivity;

    invoke-virtual {v8}, Landroid/app/Activity;->finish()V

    throw v7

    .line 110
    .end local v6    # "wait":Landroid/view/View;
    :cond_2
    iget-object v7, p0, Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$1;->this$0:Lcom/nokia/homescreen/apps_menu/AddWidgetActivity;

    const/4 v8, -0x1

    invoke-virtual {v7, v8}, Landroid/app/Activity;->setResult(I)V

    .line 111
    iget-object v7, v1, Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$ItemData;->provider:Ljava/lang/Object;

    check-cast v7, Landroid/content/pm/ResolveInfo;

    iget-object v3, v7, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    .line 112
    .local v3, "info":Landroid/content/pm/ActivityInfo;
    new-instance v0, Landroid/content/ComponentName;

    iget-object v7, v3, Landroid/content/pm/PackageItemInfo;->packageName:Ljava/lang/String;

    iget-object v8, v3, Landroid/content/pm/PackageItemInfo;->name:Ljava/lang/String;

    invoke-direct {v0, v7, v8}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 115
    .local v0, "componentName":Landroid/content/ComponentName;
    new-instance v4, Landroid/content/Intent;

    const-string v7, "android.intent.action.CREATE_SHORTCUT"

    invoke-direct {v4, v7}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 116
    .local v4, "intent":Landroid/content/Intent;
    invoke-virtual {v4, v0}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 117
    iget-object v7, p0, Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$1;->this$0:Lcom/nokia/homescreen/apps_menu/AddWidgetActivity;

    const/16 v8, 0x64

    invoke-virtual {v7, v4, v8}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V

    goto :goto_0
.end method
