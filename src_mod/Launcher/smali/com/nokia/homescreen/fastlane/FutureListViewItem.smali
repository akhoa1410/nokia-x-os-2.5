.class public Lcom/nokia/homescreen/fastlane/FutureListViewItem;
.super Landroid/widget/LinearLayout;
.source "FutureListViewItem.java"


# instance fields
.field private mScrollInfo:Lcom/nokia/homescreen/fastlane/FastlanePage$FastlaneScrollInfo;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    .line 23
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/nokia/homescreen/fastlane/FutureListViewItem;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 24
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;

    .prologue
    .line 26
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Lcom/nokia/homescreen/fastlane/FutureListViewItem;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 27
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;
    .param p3, "defStyle"    # I

    .prologue
    .line 29
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 30
    return-void
.end method


# virtual methods
.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 4
    .param p1, "event"    # Landroid/view/MotionEvent;

    .prologue
    .line 34
    invoke-super {p0, p1}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v2

    .line 35
    .local v2, "ret":Z
    invoke-virtual {p0}, Landroid/view/View;->isPressed()Z

    move-result v1

    .line 36
    .local v1, "pressed":Z
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    .line 37
    .local v0, "action":I
    const/4 v3, 0x3

    if-eq v0, v3, :cond_0

    const/4 v3, 0x1

    if-ne v0, v3, :cond_1

    .line 39
    :cond_0
    const/4 v1, 0x0

    .line 41
    :cond_1
    iget-object v3, p0, Lcom/nokia/homescreen/fastlane/FutureListViewItem;->mScrollInfo:Lcom/nokia/homescreen/fastlane/FastlanePage$FastlaneScrollInfo;

    if-eqz v3, :cond_2

    .line 42
    iget-object v3, p0, Lcom/nokia/homescreen/fastlane/FutureListViewItem;->mScrollInfo:Lcom/nokia/homescreen/fastlane/FastlanePage$FastlaneScrollInfo;

    invoke-interface {v3, v1}, Lcom/nokia/homescreen/fastlane/FastlanePage$FastlaneScrollInfo;->disableScroll(Z)V

    .line 44
    :cond_2
    return v2
.end method

.method setScrollInfoCallback(Lcom/nokia/homescreen/fastlane/FastlanePage$FastlaneScrollInfo;)V
    .locals 0
    .param p1, "cb"    # Lcom/nokia/homescreen/fastlane/FastlanePage$FastlaneScrollInfo;

    .prologue
    .line 48
    iput-object p1, p0, Lcom/nokia/homescreen/fastlane/FutureListViewItem;->mScrollInfo:Lcom/nokia/homescreen/fastlane/FastlanePage$FastlaneScrollInfo;

    .line 49
    return-void
.end method
