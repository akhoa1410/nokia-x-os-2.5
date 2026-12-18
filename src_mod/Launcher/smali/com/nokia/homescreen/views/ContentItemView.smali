.class public abstract Lcom/nokia/homescreen/views/ContentItemView;
.super Landroid/widget/FrameLayout;
.source "ContentItemView.java"

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Landroid/view/View$OnLongClickListener;
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/nokia/homescreen/views/ContentItemView$OnActionListener;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Landroid/widget/FrameLayout;",
        "Landroid/view/View$OnClickListener;",
        "Landroid/view/View$OnLongClickListener;",
        "Landroid/view/View$OnTouchListener;"
    }
.end annotation


# instance fields
.field protected mContentView:Landroid/view/View;

.field protected mData:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field

.field protected mListener:Lcom/nokia/homescreen/views/ContentItemView$OnActionListener;

.field private mTouchloc:Landroid/graphics/Point;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    .line 48
    .local p0, "this":Lcom/nokia/homescreen/views/ContentItemView;, "Lcom/nokia/homescreen/views/ContentItemView<TT;>;"
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 41
    new-instance v0, Landroid/graphics/Point;

    invoke-direct {v0}, Landroid/graphics/Point;-><init>()V

    iput-object v0, p0, Lcom/nokia/homescreen/views/ContentItemView;->mTouchloc:Landroid/graphics/Point;

    .line 50
    invoke-virtual {p0}, Lcom/nokia/homescreen/views/ContentItemView;->createView()V

    .line 51
    invoke-virtual {p0}, Lcom/nokia/homescreen/views/ContentItemView;->setClickHandlers()V

    .line 52
    return-void
.end method


# virtual methods
.method public cancelLongTap()V
    .locals 0

    .prologue
    .line 119
    .local p0, "this":Lcom/nokia/homescreen/views/ContentItemView;, "Lcom/nokia/homescreen/views/ContentItemView<TT;>;"
    return-void
.end method

.method public abstract createView()V
.end method

.method public getLoc()Landroid/graphics/Point;
    .locals 1

    .prologue
    .line 65
    .local p0, "this":Lcom/nokia/homescreen/views/ContentItemView;, "Lcom/nokia/homescreen/views/ContentItemView<TT;>;"
    iget-object v0, p0, Lcom/nokia/homescreen/views/ContentItemView;->mTouchloc:Landroid/graphics/Point;

    return-object v0
.end method

.method public getOffset()Landroid/graphics/Point;
    .locals 4

    .prologue
    .line 69
    .local p0, "this":Lcom/nokia/homescreen/views/ContentItemView;, "Lcom/nokia/homescreen/views/ContentItemView<TT;>;"
    new-instance v0, Landroid/graphics/Point;

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    iget-object v2, p0, Lcom/nokia/homescreen/views/ContentItemView;->mTouchloc:Landroid/graphics/Point;

    iget v2, v2, Landroid/graphics/Point;->x:I

    sub-int/2addr v1, v2

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    iget-object v3, p0, Lcom/nokia/homescreen/views/ContentItemView;->mTouchloc:Landroid/graphics/Point;

    iget v3, v3, Landroid/graphics/Point;->y:I

    sub-int/2addr v2, v3

    invoke-direct {v0, v1, v2}, Landroid/graphics/Point;-><init>(II)V

    .line 71
    .local v0, "offset":Landroid/graphics/Point;
    return-object v0
.end method

.method public getTag()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .prologue
    .line 61
    .local p0, "this":Lcom/nokia/homescreen/views/ContentItemView;, "Lcom/nokia/homescreen/views/ContentItemView<TT;>;"
    iget-object v0, p0, Lcom/nokia/homescreen/views/ContentItemView;->mData:Ljava/lang/Object;

    return-object v0
.end method

.method public abstract initView()V
.end method

.method protected onAction(I)Z
    .locals 2
    .param p1, "action"    # I

    .prologue
    .line 100
    .local p0, "this":Lcom/nokia/homescreen/views/ContentItemView;, "Lcom/nokia/homescreen/views/ContentItemView<TT;>;"
    const/4 v0, 0x0

    .line 101
    .local v0, "onActionCalled":Z
    iget-object v1, p0, Lcom/nokia/homescreen/views/ContentItemView;->mListener:Lcom/nokia/homescreen/views/ContentItemView$OnActionListener;

    if-eqz v1, :cond_0

    .line 102
    iget-object v1, p0, Lcom/nokia/homescreen/views/ContentItemView;->mListener:Lcom/nokia/homescreen/views/ContentItemView$OnActionListener;

    invoke-interface {v1, p0, p1}, Lcom/nokia/homescreen/views/ContentItemView$OnActionListener;->onAction(Landroid/view/View;I)V

    .line 103
    const/4 v0, 0x1

    .line 105
    :cond_0
    return v0
.end method

.method public onClick(Landroid/view/View;)V
    .locals 1
    .param p1, "view"    # Landroid/view/View;

    .prologue
    .line 109
    .local p0, "this":Lcom/nokia/homescreen/views/ContentItemView;, "Lcom/nokia/homescreen/views/ContentItemView<TT;>;"
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/nokia/homescreen/views/ContentItemView;->onAction(I)Z

    .line 110
    invoke-virtual {p0}, Lcom/nokia/homescreen/views/ContentItemView;->cancelLongTap()V

    .line 111
    return-void
.end method

.method public onLongClick(Landroid/view/View;)Z
    .locals 1
    .param p1, "v"    # Landroid/view/View;

    .prologue
    .line 115
    .local p0, "this":Lcom/nokia/homescreen/views/ContentItemView;, "Lcom/nokia/homescreen/views/ContentItemView<TT;>;"
    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Lcom/nokia/homescreen/views/ContentItemView;->onAction(I)Z

    move-result v0

    return v0
.end method

.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 2
    .param p1, "v"    # Landroid/view/View;
    .param p2, "event"    # Landroid/view/MotionEvent;

    .prologue
    .line 91
    .local p0, "this":Lcom/nokia/homescreen/views/ContentItemView;, "Lcom/nokia/homescreen/views/ContentItemView<TT;>;"
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_0

    .line 92
    iget-object v0, p0, Lcom/nokia/homescreen/views/ContentItemView;->mTouchloc:Landroid/graphics/Point;

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    float-to-int v1, v1

    iput v1, v0, Landroid/graphics/Point;->x:I

    .line 93
    iget-object v0, p0, Lcom/nokia/homescreen/views/ContentItemView;->mTouchloc:Landroid/graphics/Point;

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    float-to-int v1, v1

    iput v1, v0, Landroid/graphics/Point;->y:I

    .line 96
    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public setActionListener(Lcom/nokia/homescreen/views/ContentItemView$OnActionListener;)V
    .locals 0
    .param p1, "listener"    # Lcom/nokia/homescreen/views/ContentItemView$OnActionListener;

    .prologue
    .line 81
    .local p0, "this":Lcom/nokia/homescreen/views/ContentItemView;, "Lcom/nokia/homescreen/views/ContentItemView<TT;>;"
    iput-object p1, p0, Lcom/nokia/homescreen/views/ContentItemView;->mListener:Lcom/nokia/homescreen/views/ContentItemView$OnActionListener;

    .line 82
    return-void
.end method

.method protected setClickHandlers()V
    .locals 1

    .prologue
    .line 85
    .local p0, "this":Lcom/nokia/homescreen/views/ContentItemView;, "Lcom/nokia/homescreen/views/ContentItemView<TT;>;"
    iget-object v0, p0, Lcom/nokia/homescreen/views/ContentItemView;->mContentView:Landroid/view/View;

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 86
    iget-object v0, p0, Lcom/nokia/homescreen/views/ContentItemView;->mContentView:Landroid/view/View;

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 87
    iget-object v0, p0, Lcom/nokia/homescreen/views/ContentItemView;->mContentView:Landroid/view/View;

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 88
    return-void
.end method

.method public setData(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .prologue
    .line 55
    .local p0, "this":Lcom/nokia/homescreen/views/ContentItemView;, "Lcom/nokia/homescreen/views/ContentItemView<TT;>;"
    .local p1, "data":Ljava/lang/Object;, "TT;"
    iput-object p1, p0, Lcom/nokia/homescreen/views/ContentItemView;->mData:Ljava/lang/Object;

    .line 56
    invoke-virtual {p0}, Lcom/nokia/homescreen/views/ContentItemView;->initView()V

    .line 57
    return-void
.end method
