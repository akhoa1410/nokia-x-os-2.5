.class Lcom/nokia/homescreen/apps_menu/MenuGridView$4;
.super Landroid/os/Handler;
.source "MenuGridView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/nokia/homescreen/apps_menu/MenuGridView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/nokia/homescreen/apps_menu/MenuGridView;


# direct methods
.method constructor <init>(Lcom/nokia/homescreen/apps_menu/MenuGridView;)V
    .locals 0

    .prologue
    .line 666
    iput-object p1, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$4;->this$0:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 7
    .param p1, "msg"    # Landroid/os/Message;

    .prologue
    const/4 v5, 0x0

    .line 669
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$4;->this$0:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    new-instance v1, Landroid/graphics/Point;

    iget-object v2, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$4;->this$0:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    invoke-static {v2}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->access$1600(Lcom/nokia/homescreen/apps_menu/MenuGridView;)I

    move-result v2

    iget-object v3, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$4;->this$0:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    invoke-static {v3}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->access$1700(Lcom/nokia/homescreen/apps_menu/MenuGridView;)I

    move-result v3

    invoke-direct {v1, v2, v3}, Landroid/graphics/Point;-><init>(II)V

    invoke-static {v0, v1}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->access$1502(Lcom/nokia/homescreen/apps_menu/MenuGridView;Landroid/graphics/Point;)Landroid/graphics/Point;

    .line 670
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$4;->this$0:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    invoke-static {v0}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->access$1800(Lcom/nokia/homescreen/apps_menu/MenuGridView;)Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 671
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$4;->this$0:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    invoke-static {v0}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->access$1900(Lcom/nokia/homescreen/apps_menu/MenuGridView;)V

    .line 673
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$4;->this$0:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    invoke-static {v0}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->access$2000(Lcom/nokia/homescreen/apps_menu/MenuGridView;)Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 674
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$4;->this$0:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    invoke-static {v0}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->access$2000(Lcom/nokia/homescreen/apps_menu/MenuGridView;)Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;

    move-result-object v0

    iget-object v1, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$4;->this$0:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    invoke-static {v1}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->access$1800(Lcom/nokia/homescreen/apps_menu/MenuGridView;)Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    move-result-object v1

    iget-object v2, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$4;->this$0:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    invoke-static {v2}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->access$1600(Lcom/nokia/homescreen/apps_menu/MenuGridView;)I

    move-result v2

    iget-object v3, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$4;->this$0:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    invoke-static {v3}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->access$1700(Lcom/nokia/homescreen/apps_menu/MenuGridView;)I

    move-result v3

    const/4 v4, 0x0

    invoke-virtual/range {v0 .. v5}, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->checkFreeSpace(Lcom/nokia/homescreen/apps_menu/items/ItemStructure;IILandroid/graphics/Point;Z)I

    move-result v6

    .line 675
    .local v6, "retVal":I
    const/4 v0, 0x3

    if-ne v6, v0, :cond_2

    .line 676
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$4;->this$0:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    iget-object v1, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$4;->this$0:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    iget-object v2, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$4;->this$0:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    invoke-static {v2}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->access$2000(Lcom/nokia/homescreen/apps_menu/MenuGridView;)Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;

    move-result-object v2

    const/4 v3, 0x1

    iget-object v4, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$4;->this$0:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    invoke-static {v4}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->access$1800(Lcom/nokia/homescreen/apps_menu/MenuGridView;)Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    move-result-object v4

    iget v4, v4, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->height:I

    invoke-static {v1, v2, v3, v4}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->access$2100(Lcom/nokia/homescreen/apps_menu/MenuGridView;Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;ZI)Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->access$2200(Lcom/nokia/homescreen/apps_menu/MenuGridView;Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;)V

    .line 688
    :cond_0
    :goto_0
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$4;->this$0:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    invoke-static {v0, v5}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->access$2600(Lcom/nokia/homescreen/apps_menu/MenuGridView;Z)V

    .line 691
    .end local v6    # "retVal":I
    :cond_1
    return-void

    .line 677
    .restart local v6    # "retVal":I
    :cond_2
    const/4 v0, 0x2

    if-ne v6, v0, :cond_3

    .line 678
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$4;->this$0:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    iget-object v1, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$4;->this$0:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    iget-object v2, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$4;->this$0:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    invoke-static {v2}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->access$2000(Lcom/nokia/homescreen/apps_menu/MenuGridView;)Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;

    move-result-object v2

    iget-object v3, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$4;->this$0:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    invoke-static {v3}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->access$1800(Lcom/nokia/homescreen/apps_menu/MenuGridView;)Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    move-result-object v3

    iget v3, v3, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->height:I

    invoke-static {v1, v2, v5, v3}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->access$2100(Lcom/nokia/homescreen/apps_menu/MenuGridView;Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;ZI)Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->access$2200(Lcom/nokia/homescreen/apps_menu/MenuGridView;Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;)V

    goto :goto_0

    .line 679
    :cond_3
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$4;->this$0:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    invoke-static {v0}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->access$2300(Lcom/nokia/homescreen/apps_menu/MenuGridView;)I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$4;->this$0:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    invoke-static {v0}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->access$2000(Lcom/nokia/homescreen/apps_menu/MenuGridView;)Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;

    move-result-object v0

    invoke-virtual {v0}, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->getIndex()I

    move-result v0

    iget-object v1, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$4;->this$0:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    invoke-static {v1}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->access$2300(Lcom/nokia/homescreen/apps_menu/MenuGridView;)I

    move-result v1

    if-eq v0, v1, :cond_0

    .line 684
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$4;->this$0:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    invoke-static {v0}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->access$2300(Lcom/nokia/homescreen/apps_menu/MenuGridView;)I

    move-result v0

    iget-object v1, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$4;->this$0:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    invoke-static {v1}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->access$2400(Lcom/nokia/homescreen/apps_menu/MenuGridView;)Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    if-eq v0, v1, :cond_0

    .line 685
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$4;->this$0:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    invoke-static {v0}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->access$2500(Lcom/nokia/homescreen/apps_menu/MenuGridView;)V

    goto :goto_0
.end method
