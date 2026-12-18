.class Lcom/nokia/homescreen/apps_menu/AddShortcutActivity$2;
.super Ljava/lang/Object;
.source "AddShortcutActivity.java"

# interfaces
.implements Landroid/widget/ExpandableListView$OnGroupClickListener;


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
    .line 96
    iput-object p1, p0, Lcom/nokia/homescreen/apps_menu/AddShortcutActivity$2;->this$0:Lcom/nokia/homescreen/apps_menu/AddShortcutActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onGroupClick(Landroid/widget/ExpandableListView;Landroid/view/View;IJ)Z
    .locals 4

    .prologue
    const/4 v3, 0x1

    .line 99
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/nokia/homescreen/apps_menu/AddShortcutActivity$2;->this$0:Lcom/nokia/homescreen/apps_menu/AddShortcutActivity;

    invoke-static {v1}, Lcom/nokia/homescreen/apps_menu/AddShortcutActivity;->access$000(Lcom/nokia/homescreen/apps_menu/AddShortcutActivity;)Landroid/content/Context;

    move-result-object v1

    const-class v2, Lcom/nokia/homescreen/apps_list/AlphabetGrid;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 100
    const-string v1, "visible_only"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 101
    const/high16 v1, 0x40000000    # 2.0f

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 102
    iget-object v1, p0, Lcom/nokia/homescreen/apps_menu/AddShortcutActivity$2;->this$0:Lcom/nokia/homescreen/apps_menu/AddShortcutActivity;

    invoke-virtual {v1, v0, v3}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V

    .line 103
    return v3
.end method
