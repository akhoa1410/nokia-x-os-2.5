.class Lcom/nokia/homescreen/apps_menu/MenuGridView$2;
.super Ljava/lang/Object;
.source "MenuGridView.java"

# interfaces
.implements Lcom/nokia/homescreen/views/CustomScrollView$ScrollViewListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/nokia/homescreen/apps_menu/MenuGridView;->setScroller(Lcom/nokia/homescreen/views/CustomScrollView;)V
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
    .line 135
    iput-object p1, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$2;->this$0:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onScrollChanged(Lcom/nokia/homescreen/views/CustomScrollView;IIII)V
    .locals 2
    .param p1, "scrollView"    # Lcom/nokia/homescreen/views/CustomScrollView;
    .param p2, "x"    # I
    .param p3, "y"    # I
    .param p4, "oldx"    # I
    .param p5, "oldy"    # I

    .prologue
    .line 138
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$2;->this$0:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->access$602(Lcom/nokia/homescreen/apps_menu/MenuGridView;Lcom/nokia/homescreen/apps_menu/items/ItemStructure;)Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    .line 139
    return-void
.end method

.method public onSizeChanged(Lcom/nokia/homescreen/views/CustomScrollView;IIII)V
    .locals 6
    .param p1, "scrollView"    # Lcom/nokia/homescreen/views/CustomScrollView;
    .param p2, "w"    # I
    .param p3, "h"    # I
    .param p4, "oldw"    # I
    .param p5, "oldh"    # I

    .prologue
    const/4 v5, 0x0

    .line 142
    iget-object v3, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$2;->this$0:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    invoke-static {v3}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->access$700(Lcom/nokia/homescreen/apps_menu/MenuGridView;)Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    move-result-object v3

    if-eqz v3, :cond_2

    .line 143
    iget-object v3, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$2;->this$0:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    iget-object v4, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$2;->this$0:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    invoke-static {v4}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->access$700(Lcom/nokia/homescreen/apps_menu/MenuGridView;)Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    move-result-object v4

    iget v4, v4, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->id:I

    invoke-virtual {v3, v4}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->getItemView(I)Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;

    move-result-object v1

    .line 144
    .local v1, "item":Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;
    if-eqz v1, :cond_1

    .line 145
    iget-object v3, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$2;->this$0:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    invoke-static {v3}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->access$700(Lcom/nokia/homescreen/apps_menu/MenuGridView;)Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    move-result-object v3

    iget v3, v3, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->height:I

    iget-object v4, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$2;->this$0:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    invoke-static {v4}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->access$800(Lcom/nokia/homescreen/apps_menu/MenuGridView;)I

    move-result v4

    mul-int v0, v3, v4

    .line 146
    .local v0, "height":I
    invoke-virtual {v1}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->isActive()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 147
    iget-object v3, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$2;->this$0:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    invoke-static {v3}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->access$300(Lcom/nokia/homescreen/apps_menu/MenuGridView;)I

    move-result v3

    add-int/2addr v0, v3

    .line 149
    :cond_0
    new-instance v2, Landroid/graphics/Rect;

    iget-object v3, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$2;->this$0:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    invoke-static {v3}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->access$700(Lcom/nokia/homescreen/apps_menu/MenuGridView;)Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    move-result-object v3

    iget v3, v3, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->width:I

    iget-object v4, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$2;->this$0:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    invoke-static {v4}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->access$900(Lcom/nokia/homescreen/apps_menu/MenuGridView;)I

    move-result v4

    mul-int/2addr v3, v4

    invoke-direct {v2, v5, v5, v3, v0}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 150
    .local v2, "mTempRect":Landroid/graphics/Rect;
    iget-object v3, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$2;->this$0:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    invoke-static {v3}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->access$500(Lcom/nokia/homescreen/apps_menu/MenuGridView;)Lcom/nokia/homescreen/views/CustomScrollView;

    move-result-object v3

    const/4 v4, 0x1

    invoke-virtual {v3, v1, v2, v4}, Landroid/widget/ScrollView;->requestChildRectangleOnScreen(Landroid/view/View;Landroid/graphics/Rect;Z)Z

    .line 152
    .end local v0    # "height":I
    .end local v2    # "mTempRect":Landroid/graphics/Rect;
    :cond_1
    iget-object v3, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$2;->this$0:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    const/4 v4, 0x0

    invoke-static {v3, v4}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->access$702(Lcom/nokia/homescreen/apps_menu/MenuGridView;Lcom/nokia/homescreen/apps_menu/items/ItemStructure;)Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    .line 154
    iget-object v3, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$2;->this$0:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    invoke-virtual {v3}, Landroid/widget/RelativeLayout;->requestLayout()V

    .line 156
    .end local v1    # "item":Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;
    :cond_2
    return-void
.end method
