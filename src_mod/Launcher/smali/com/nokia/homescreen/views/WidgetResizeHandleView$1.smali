.class Lcom/nokia/homescreen/views/WidgetResizeHandleView$1;
.super Landroid/view/View$DragShadowBuilder;
.source "WidgetResizeHandleView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/nokia/homescreen/views/WidgetResizeHandleView;->onTouchEvent(Landroid/view/MotionEvent;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/nokia/homescreen/views/WidgetResizeHandleView;


# direct methods
.method constructor <init>(Lcom/nokia/homescreen/views/WidgetResizeHandleView;Landroid/view/View;)V
    .locals 0
    .param p2, "x0"    # Landroid/view/View;

    .prologue
    .line 52
    iput-object p1, p0, Lcom/nokia/homescreen/views/WidgetResizeHandleView$1;->this$0:Lcom/nokia/homescreen/views/WidgetResizeHandleView;

    invoke-direct {p0, p2}, Landroid/view/View$DragShadowBuilder;-><init>(Landroid/view/View;)V

    return-void
.end method


# virtual methods
.method public onDrawShadow(Landroid/graphics/Canvas;)V
    .locals 0
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    .prologue
    .line 58
    return-void
.end method

.method public onProvideShadowMetrics(Landroid/graphics/Point;Landroid/graphics/Point;)V
    .locals 1
    .param p1, "shadowSize"    # Landroid/graphics/Point;
    .param p2, "shadowTouchPoint"    # Landroid/graphics/Point;

    .prologue
    const/4 v0, 0x0

    .line 54
    invoke-virtual {p1, v0, v0}, Landroid/graphics/Point;->set(II)V

    .line 55
    invoke-virtual {p2, v0, v0}, Landroid/graphics/Point;->set(II)V

    .line 56
    return-void
.end method
