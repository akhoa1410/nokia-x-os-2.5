.class Lcom/nokia/homescreen/apps_menu/MenuGridView$1;
.super Ljava/lang/Object;
.source "MenuGridView.java"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnPreDrawListener;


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
    .line 114
    iput-object p1, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$1;->this$0:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPreDraw()Z
    .locals 7

    .prologue
    const/4 v6, 0x0

    .line 116
    iget-object v4, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$1;->this$0:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    invoke-virtual {v4}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v4

    invoke-virtual {v4, p0}, Landroid/view/ViewTreeObserver;->removeOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    .line 117
    iget-object v4, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$1;->this$0:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    invoke-static {v4}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->access$000(Lcom/nokia/homescreen/apps_menu/MenuGridView;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 118
    iget-object v4, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$1;->this$0:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    iget-object v5, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$1;->this$0:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    invoke-static {v5}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->access$100(Lcom/nokia/homescreen/apps_menu/MenuGridView;)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;

    .line 119
    .local v2, "item":Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;
    if-eqz v2, :cond_0

    .line 120
    invoke-virtual {v2}, Lcom/nokia/homescreen/views/ContentItemView;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    .line 121
    .local v0, "desc":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    if-eqz v0, :cond_0

    .line 122
    iget v4, v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->height:I

    iget-object v5, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$1;->this$0:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    invoke-static {v5}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->access$200(Lcom/nokia/homescreen/apps_menu/MenuGridView;)I

    move-result v5

    mul-int/2addr v4, v5

    iget-object v5, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$1;->this$0:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    invoke-static {v5}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->access$300(Lcom/nokia/homescreen/apps_menu/MenuGridView;)I

    move-result v5

    add-int v1, v4, v5

    .line 123
    .local v1, "height":I
    new-instance v3, Landroid/graphics/Rect;

    iget v4, v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->width:I

    iget-object v5, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$1;->this$0:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    invoke-static {v5}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->access$400(Lcom/nokia/homescreen/apps_menu/MenuGridView;)I

    move-result v5

    mul-int/2addr v4, v5

    invoke-direct {v3, v6, v6, v4, v1}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 124
    .local v3, "mTempRect":Landroid/graphics/Rect;
    iget-object v4, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView$1;->this$0:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    invoke-static {v4}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->access$500(Lcom/nokia/homescreen/apps_menu/MenuGridView;)Lcom/nokia/homescreen/views/CustomScrollView;

    move-result-object v4

    invoke-virtual {v4, v2, v3, v6}, Landroid/widget/ScrollView;->requestChildRectangleOnScreen(Landroid/view/View;Landroid/graphics/Rect;Z)Z

    .line 128
    .end local v0    # "desc":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    .end local v1    # "height":I
    .end local v2    # "item":Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;
    .end local v3    # "mTempRect":Landroid/graphics/Rect;
    :cond_0
    const/4 v4, 0x1

    return v4
.end method
