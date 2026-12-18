.class public Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem$MenuItemShadowBuilder;
.super Landroid/view/View$DragShadowBuilder;
.source "AppsMenuItem.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "MenuItemShadowBuilder"
.end annotation


# instance fields
.field private mTouch:Landroid/graphics/Point;

.field final synthetic this$0:Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;


# direct methods
.method public constructor <init>(Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;Landroid/view/View;Landroid/graphics/Point;)V
    .locals 1
    .param p2, "view"    # Landroid/view/View;
    .param p3, "touch"    # Landroid/graphics/Point;

    .prologue
    .line 91
    iput-object p1, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem$MenuItemShadowBuilder;->this$0:Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;

    .line 92
    invoke-direct {p0, p2}, Landroid/view/View$DragShadowBuilder;-><init>(Landroid/view/View;)V

    .line 89
    new-instance v0, Landroid/graphics/Point;

    invoke-direct {v0}, Landroid/graphics/Point;-><init>()V

    iput-object v0, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem$MenuItemShadowBuilder;->mTouch:Landroid/graphics/Point;

    .line 93
    iput-object p3, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem$MenuItemShadowBuilder;->mTouch:Landroid/graphics/Point;

    .line 94
    return-void
.end method


# virtual methods
.method public onDrawShadow(Landroid/graphics/Canvas;)V
    .locals 9
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    .prologue
    const/4 v8, 0x1

    const/4 v7, 0x0

    const/4 v6, 0x0

    .line 106
    iget-object v4, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem$MenuItemShadowBuilder;->this$0:Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;

    const v5, 0x7f080034

    invoke-virtual {v4, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    .line 107
    .local v3, "selector":Landroid/view/View;
    if-eqz v3, :cond_0

    .line 108
    const/16 v4, 0x8

    invoke-virtual {v3, v4}, Landroid/view/View;->setVisibility(I)V

    .line 110
    :cond_0
    iget-object v4, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem$MenuItemShadowBuilder;->this$0:Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;

    const v5, 0x7f08002e

    invoke-virtual {v4, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 111
    .local v1, "content":Landroid/view/View;
    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroid/widget/FrameLayout$LayoutParams;

    .line 112
    .local v2, "lp":Landroid/widget/FrameLayout$LayoutParams;
    iget v4, v2, Landroid/view/ViewGroup$LayoutParams;->width:I

    iget v5, v2, Landroid/view/ViewGroup$LayoutParams;->height:I

    invoke-virtual {v1, v6, v6, v4, v5}, Landroid/view/View;->layout(IIII)V

    .line 113
    invoke-virtual {v1, v8}, Landroid/view/View;->setDrawingCacheEnabled(Z)V

    .line 114
    invoke-virtual {v1, v8}, Landroid/view/View;->buildDrawingCache(Z)V

    .line 115
    invoke-virtual {v1}, Landroid/view/View;->getDrawingCache()Landroid/graphics/Bitmap;

    move-result-object v4

    invoke-static {v4}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 116
    .local v0, "bitmap":Landroid/graphics/Bitmap;
    invoke-virtual {v1, v6}, Landroid/view/View;->setDrawingCacheEnabled(Z)V

    .line 117
    if-eqz v0, :cond_1

    .line 118
    const/4 v4, 0x0

    invoke-virtual {p1, v0, v7, v7, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 120
    :cond_1
    return-void
.end method

.method public onProvideShadowMetrics(Landroid/graphics/Point;Landroid/graphics/Point;)V
    .locals 4
    .param p1, "shadowSize"    # Landroid/graphics/Point;
    .param p2, "shadowTouchPoint"    # Landroid/graphics/Point;

    .prologue
    .line 98
    iget-object v2, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem$MenuItemShadowBuilder;->this$0:Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;

    const v3, 0x7f08002e

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 99
    .local v0, "content":Landroid/view/View;
    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Landroid/widget/FrameLayout$LayoutParams;

    .line 100
    .local v1, "lp":Landroid/widget/FrameLayout$LayoutParams;
    iget v2, v1, Landroid/view/ViewGroup$LayoutParams;->width:I

    iget v3, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    invoke-virtual {p1, v2, v3}, Landroid/graphics/Point;->set(II)V

    .line 101
    iget-object v2, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem$MenuItemShadowBuilder;->mTouch:Landroid/graphics/Point;

    iget v2, v2, Landroid/graphics/Point;->x:I

    iget-object v3, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem$MenuItemShadowBuilder;->mTouch:Landroid/graphics/Point;

    iget v3, v3, Landroid/graphics/Point;->y:I

    invoke-virtual {p2, v2, v3}, Landroid/graphics/Point;->set(II)V

    .line 102
    return-void
.end method
