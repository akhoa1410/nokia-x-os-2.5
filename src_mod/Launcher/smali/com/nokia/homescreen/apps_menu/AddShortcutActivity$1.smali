.class Lcom/nokia/homescreen/apps_menu/AddShortcutActivity$1;
.super Ljava/lang/Object;
.source "AddShortcutActivity.java"

# interfaces
.implements Landroid/widget/ExpandableListView$OnChildClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/nokia/homescreen/apps_menu/AddShortcutActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/nokia/homescreen/apps_menu/AddShortcutActivity;


# direct methods
.method constructor <init>(Lcom/nokia/homescreen/apps_menu/AddShortcutActivity;)V
    .locals 0

    .prologue
    .line 68
    iput-object p1, p0, Lcom/nokia/homescreen/apps_menu/AddShortcutActivity$1;->this$0:Lcom/nokia/homescreen/apps_menu/AddShortcutActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onChildClick(Landroid/widget/ExpandableListView;Landroid/view/View;IIJ)Z
    .locals 4

    .prologue
    .line 72
    check-cast p2, Lcom/nokia/homescreen/apps_list/AppsListItem;

    .line 73
    if-eqz p2, :cond_0

    invoke-virtual {p2}, Lcom/nokia/homescreen/apps_list/AppsListItem;->getData()Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    move-result-object v0

    .line 74
    :goto_0
    new-instance v1, Landroid/content/Intent;

    iget-object v2, p0, Lcom/nokia/homescreen/apps_menu/AddShortcutActivity$1;->this$0:Lcom/nokia/homescreen/apps_menu/AddShortcutActivity;

    invoke-static {v2}, Lcom/nokia/homescreen/apps_menu/AddShortcutActivity;->access$000(Lcom/nokia/homescreen/apps_menu/AddShortcutActivity;)Landroid/content/Context;

    move-result-object v2

    const-class v3, Lcom/nokia/homescreen/LauncherActivity;

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 78
    if-eqz v0, :cond_1

    .line 79
    const-string v2, "_id"

    iget v3, v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->id:I

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 80
    const-string v2, "type"

    iget v3, v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->type:I

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 81
    const-string v2, "source"

    iget-object v3, v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->source:Ljava/lang/String;

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 82
    const-string v2, "name"

    iget-object v3, v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->name:Ljava/lang/String;

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 83
    const-string v2, "tlit_name"

    iget-object v3, v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->tlit_name:Ljava/lang/String;

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 84
    const-string v2, "activity"

    iget-object v0, v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->activity:Ljava/lang/String;

    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 85
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/AddShortcutActivity$1;->this$0:Lcom/nokia/homescreen/apps_menu/AddShortcutActivity;

    const/4 v2, -0x1

    invoke-virtual {v0, v2, v1}, Landroid/app/Activity;->setResult(ILandroid/content/Intent;)V

    .line 91
    :goto_1
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/AddShortcutActivity$1;->this$0:Lcom/nokia/homescreen/apps_menu/AddShortcutActivity;

    invoke-virtual {v0}, Landroid/app/Activity;->finish()V

    .line 92
    const/4 v0, 0x1

    return v0

    .line 73
    :cond_0
    const/4 v0, 0x0

    goto :goto_0

    .line 87
    :cond_1
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/AddShortcutActivity$1;->this$0:Lcom/nokia/homescreen/apps_menu/AddShortcutActivity;

    const/4 v2, 0x2

    invoke-virtual {v0, v2, v1}, Landroid/app/Activity;->setResult(ILandroid/content/Intent;)V

    goto :goto_1
.end method
