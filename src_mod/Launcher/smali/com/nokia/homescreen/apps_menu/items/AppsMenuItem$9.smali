.class Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem$9;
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
    .line 390
    iput-object p1, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem$9;->this$0:Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3
    .param p1, "view"    # Landroid/view/View;

    .prologue
    const/4 v2, 0x2

    const/4 v1, 0x1

    .line 394
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem$9;->this$0:Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;

    invoke-static {v0}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->access$300(Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 396
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem$9;->this$0:Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->access$502(Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;Z)Z

    .line 410
    :goto_0
    return-void

    .line 399
    :cond_0
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem$9;->this$0:Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;

    invoke-static {v0}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->access$600(Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    iget v0, v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->width:I

    if-ne v0, v1, :cond_1

    .line 400
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem$9;->this$0:Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;

    invoke-static {v0}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->access$700(Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    iput v2, v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->width:I

    .line 401
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem$9;->this$0:Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;

    invoke-static {v0}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->access$800(Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    iput v2, v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->height:I

    .line 402
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem$9;->this$0:Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;

    invoke-virtual {v0}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->expand()V

    .line 409
    :goto_1
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem$9;->this$0:Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;

    const/4 v1, 0x7

    invoke-static {v0, v1}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->access$1100(Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;I)Z

    goto :goto_0

    .line 405
    :cond_1
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem$9;->this$0:Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;

    invoke-static {v0}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->access$900(Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    iput v1, v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->width:I

    .line 406
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem$9;->this$0:Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;

    invoke-static {v0}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->access$1000(Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    iput v1, v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->height:I

    .line 407
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem$9;->this$0:Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;

    invoke-virtual {v0}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->collapse()V

    goto :goto_1
.end method
