.class Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem$13;
.super Ljava/lang/Object;
.source "AppsMenuItem.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->setButtonClickHandlers()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;


# direct methods
.method constructor <init>(Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;)V
    .locals 0

    .prologue
    .line 446
    iput-object p1, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem$13;->this$0:Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLongClick(Landroid/view/View;)Z
    .locals 2
    .param p1, "view"    # Landroid/view/View;

    .prologue
    .line 450
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem$13;->this$0:Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->access$1202(Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;Z)Z

    .line 452
    const/4 v0, 0x0

    return v0
.end method
