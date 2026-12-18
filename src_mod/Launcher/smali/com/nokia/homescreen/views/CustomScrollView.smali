.class public Lcom/nokia/homescreen/views/CustomScrollView;
.super Landroid/widget/ScrollView;
.source "CustomScrollView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/nokia/homescreen/views/CustomScrollView$SmoothScroller;,
        Lcom/nokia/homescreen/views/CustomScrollView$ScrollViewListener;
    }
.end annotation


# instance fields
.field private mDisableMultitouchScroll:Z

.field private mSmoothScroller:Lcom/nokia/homescreen/views/CustomScrollView$SmoothScroller;

.field private scrollViewListener:Lcom/nokia/homescreen/views/CustomScrollView$ScrollViewListener;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    .line 34
    invoke-direct {p0, p1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 28
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/nokia/homescreen/views/CustomScrollView;->scrollViewListener:Lcom/nokia/homescreen/views/CustomScrollView$ScrollViewListener;

    .line 31
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/nokia/homescreen/views/CustomScrollView;->mDisableMultitouchScroll:Z

    .line 35
    invoke-direct {p0}, Lcom/nokia/homescreen/views/CustomScrollView;->init()V

    .line 36
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;

    .prologue
    .line 44
    invoke-direct {p0, p1, p2}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 28
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/nokia/homescreen/views/CustomScrollView;->scrollViewListener:Lcom/nokia/homescreen/views/CustomScrollView$ScrollViewListener;

    .line 31
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/nokia/homescreen/views/CustomScrollView;->mDisableMultitouchScroll:Z

    .line 45
    invoke-direct {p0}, Lcom/nokia/homescreen/views/CustomScrollView;->init()V

    .line 46
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;
    .param p3, "defStyle"    # I

    .prologue
    .line 39
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 28
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/nokia/homescreen/views/CustomScrollView;->scrollViewListener:Lcom/nokia/homescreen/views/CustomScrollView$ScrollViewListener;

    .line 31
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/nokia/homescreen/views/CustomScrollView;->mDisableMultitouchScroll:Z

    .line 40
    invoke-direct {p0}, Lcom/nokia/homescreen/views/CustomScrollView;->init()V

    .line 41
    return-void
.end method

.method private checkTouchEvent(Landroid/view/MotionEvent;)V
    .locals 1
    .param p1, "ev"    # Landroid/view/MotionEvent;

    .prologue
    .line 191
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    packed-switch v0, :pswitch_data_0

    .line 204
    :cond_0
    :goto_0
    :pswitch_0
    return-void

    .line 195
    :pswitch_1
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/nokia/homescreen/views/CustomScrollView;->mDisableMultitouchScroll:Z

    goto :goto_0

    .line 198
    :pswitch_2
    iget-boolean v0, p0, Lcom/nokia/homescreen/views/CustomScrollView;->mDisableMultitouchScroll:Z

    if-eqz v0, :cond_0

    .line 200
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Landroid/widget/ScrollView;->requestDisallowInterceptTouchEvent(Z)V

    goto :goto_0

    .line 191
    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_1
        :pswitch_0
        :pswitch_1
        :pswitch_0
        :pswitch_2
    .end packed-switch
.end method

.method private init()V
    .locals 4

    .prologue
    const/4 v3, 0x1

    .line 52
    iput-boolean v3, p0, Landroid/widget/ScrollView;->mAlwaysInterceptScroll:Z

    .line 54
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v2

    .line 55
    .local v2, "parent":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    const-string v3, "mScroller"

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    .line 56
    .local v1, "field":Ljava/lang/reflect/Field;
    if-eqz v1, :cond_0

    .line 57
    const/4 v3, 0x1

    invoke-virtual {v1, v3}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V

    .line 58
    new-instance v3, Lcom/nokia/homescreen/views/CustomScrollView$SmoothScroller;

    invoke-direct {v3, p0}, Lcom/nokia/homescreen/views/CustomScrollView$SmoothScroller;-><init>(Landroid/view/ViewGroup;)V

    iput-object v3, p0, Lcom/nokia/homescreen/views/CustomScrollView;->mSmoothScroller:Lcom/nokia/homescreen/views/CustomScrollView$SmoothScroller;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 63
    .end local v1    # "field":Ljava/lang/reflect/Field;
    .end local v2    # "parent":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    :cond_0
    :goto_0
    return-void

    .line 60
    :catch_0
    move-exception v0

    .line 61
    .local v0, "err":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_0
.end method


# virtual methods
.method public disableMultitouchScroll()V
    .locals 1

    .prologue
    .line 175
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/nokia/homescreen/views/CustomScrollView;->mDisableMultitouchScroll:Z

    .line 176
    return-void
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1
    .param p1, "ev"    # Landroid/view/MotionEvent;

    .prologue
    .line 180
    invoke-direct {p0, p1}, Lcom/nokia/homescreen/views/CustomScrollView;->checkTouchEvent(Landroid/view/MotionEvent;)V

    .line 181
    invoke-super {p0, p1}, Landroid/widget/ScrollView;->onInterceptTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    return v0
.end method

.method protected onScrollChanged(IIII)V
    .locals 6
    .param p1, "x"    # I
    .param p2, "y"    # I
    .param p3, "oldx"    # I
    .param p4, "oldy"    # I

    .prologue
    .line 71
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onScrollChanged(IIII)V

    .line 72
    iget-object v0, p0, Lcom/nokia/homescreen/views/CustomScrollView;->scrollViewListener:Lcom/nokia/homescreen/views/CustomScrollView$ScrollViewListener;

    if-eqz v0, :cond_0

    .line 73
    iget-object v0, p0, Lcom/nokia/homescreen/views/CustomScrollView;->scrollViewListener:Lcom/nokia/homescreen/views/CustomScrollView$ScrollViewListener;

    move-object v1, p0

    move v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    invoke-interface/range {v0 .. v5}, Lcom/nokia/homescreen/views/CustomScrollView$ScrollViewListener;->onScrollChanged(Lcom/nokia/homescreen/views/CustomScrollView;IIII)V

    .line 75
    :cond_0
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 6
    .param p1, "w"    # I
    .param p2, "h"    # I
    .param p3, "oldw"    # I
    .param p4, "oldh"    # I

    .prologue
    .line 79
    invoke-super {p0, p1, p2, p3, p4}, Landroid/widget/ScrollView;->onSizeChanged(IIII)V

    .line 80
    iget-object v0, p0, Lcom/nokia/homescreen/views/CustomScrollView;->scrollViewListener:Lcom/nokia/homescreen/views/CustomScrollView$ScrollViewListener;

    if-eqz v0, :cond_0

    .line 81
    iget-object v0, p0, Lcom/nokia/homescreen/views/CustomScrollView;->scrollViewListener:Lcom/nokia/homescreen/views/CustomScrollView$ScrollViewListener;

    move-object v1, p0

    move v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    invoke-interface/range {v0 .. v5}, Lcom/nokia/homescreen/views/CustomScrollView$ScrollViewListener;->onSizeChanged(Lcom/nokia/homescreen/views/CustomScrollView;IIII)V

    .line 83
    :cond_0
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1
    .param p1, "ev"    # Landroid/view/MotionEvent;

    .prologue
    .line 186
    invoke-direct {p0, p1}, Lcom/nokia/homescreen/views/CustomScrollView;->checkTouchEvent(Landroid/view/MotionEvent;)V

    .line 187
    invoke-super {p0, p1}, Landroid/widget/ScrollView;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    return v0
.end method

.method public setScrollViewListener(Lcom/nokia/homescreen/views/CustomScrollView$ScrollViewListener;)V
    .locals 0
    .param p1, "scrollViewListener"    # Lcom/nokia/homescreen/views/CustomScrollView$ScrollViewListener;

    .prologue
    .line 66
    iput-object p1, p0, Lcom/nokia/homescreen/views/CustomScrollView;->scrollViewListener:Lcom/nokia/homescreen/views/CustomScrollView$ScrollViewListener;

    .line 67
    return-void
.end method

.method public startAutoScroll(Z)V
    .locals 3
    .param p1, "down"    # Z

    .prologue
    .line 91
    iget-object v2, p0, Lcom/nokia/homescreen/views/CustomScrollView;->mSmoothScroller:Lcom/nokia/homescreen/views/CustomScrollView$SmoothScroller;

    if-eqz v2, :cond_1

    .line 92
    const/4 v1, 0x0

    .line 93
    .local v1, "scrollTo":I
    if-eqz p1, :cond_0

    .line 94
    const/4 v2, 0x0

    invoke-virtual {p0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 95
    .local v0, "child":Landroid/view/View;
    if-eqz v0, :cond_0

    .line 96
    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v1

    .line 99
    .end local v0    # "child":Landroid/view/View;
    :cond_0
    iget-object v2, p0, Lcom/nokia/homescreen/views/CustomScrollView;->mSmoothScroller:Lcom/nokia/homescreen/views/CustomScrollView$SmoothScroller;

    invoke-virtual {v2, v1, p1}, Lcom/nokia/homescreen/views/CustomScrollView$SmoothScroller;->scroll(IZ)V

    .line 101
    .end local v1    # "scrollTo":I
    :cond_1
    return-void
.end method

.method public stopAutoScroll()V
    .locals 2

    .prologue
    .line 104
    iget-object v0, p0, Lcom/nokia/homescreen/views/CustomScrollView;->mSmoothScroller:Lcom/nokia/homescreen/views/CustomScrollView$SmoothScroller;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 105
    return-void
.end method
