.class Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem$6;
.super Ljava/lang/Object;
.source "AppsMenuItem.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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
    .line 355
    iput-object p1, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem$6;->this$0:Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2
    .param p1, "view"    # Landroid/view/View;

    .prologue
    .line 359
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem$6;->this$0:Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;

    invoke-static {v0}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->access$300(Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 361
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem$6;->this$0:Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->access$202(Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;Z)Z

    .line 365
    :goto_0
    return-void

    .line 364
    :cond_0
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem$6;->this$0:Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;

    const/4 v1, 0x6

    invoke-static {v0, v1}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->access$400(Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;I)Z

    goto :goto_0
.end method
