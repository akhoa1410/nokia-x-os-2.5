.class Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem$11;
.super Ljava/lang/Object;
.source "AppsMenuItem.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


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
    .line 424
    iput-object p1, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem$11;->this$0:Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 3
    .param p1, "v"    # Landroid/view/View;
    .param p2, "event"    # Landroid/view/MotionEvent;

    .prologue
    const/4 v2, 0x0

    .line 427
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v1, 0x3

    if-ne v0, v1, :cond_0

    .line 429
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem$11;->this$0:Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;

    invoke-static {v0, v2}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->access$1202(Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;Z)Z

    .line 431
    :cond_0
    return v2
.end method
