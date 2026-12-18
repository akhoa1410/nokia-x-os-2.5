.class Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$2;
.super Ljava/lang/Object;
.source "AddWidgetActivity.java"

# interfaces
.implements Landroid/widget/AbsListView$RecyclerListener;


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


# direct methods
.method constructor <init>(Lcom/nokia/homescreen/apps_menu/AddWidgetActivity;)V
    .locals 0

    .prologue
    .line 123
    iput-object p1, p0, Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$2;->this$0:Lcom/nokia/homescreen/apps_menu/AddWidgetActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onMovedToScrapHeap(Landroid/view/View;)V
    .locals 2
    .param p1, "view"    # Landroid/view/View;

    .prologue
    .line 126
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$ViewHolder;

    .line 127
    .local v0, "scrapped":Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$ViewHolder;
    if-eqz v0, :cond_0

    .line 128
    const/4 v1, -0x1

    iput v1, v0, Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$ViewHolder;->item:I

    .line 130
    :cond_0
    return-void
.end method
