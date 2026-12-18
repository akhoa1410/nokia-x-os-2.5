.class Lcom/nokia/homescreen/views/BounceViewPager$MyOnPageChangeListener;
.super Ljava/lang/Object;
.source "BounceViewPager.java"

# interfaces
.implements Landroid/support/v4/view/ViewPager$OnPageChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/nokia/homescreen/views/BounceViewPager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "MyOnPageChangeListener"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/nokia/homescreen/views/BounceViewPager;


# direct methods
.method private constructor <init>(Lcom/nokia/homescreen/views/BounceViewPager;)V
    .locals 0

    .prologue
    .line 190
    iput-object p1, p0, Lcom/nokia/homescreen/views/BounceViewPager$MyOnPageChangeListener;->this$0:Lcom/nokia/homescreen/views/BounceViewPager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/nokia/homescreen/views/BounceViewPager;Lcom/nokia/homescreen/views/BounceViewPager$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/nokia/homescreen/views/BounceViewPager;
    .param p2, "x1"    # Lcom/nokia/homescreen/views/BounceViewPager$1;

    .prologue
    .line 190
    invoke-direct {p0, p1}, Lcom/nokia/homescreen/views/BounceViewPager$MyOnPageChangeListener;-><init>(Lcom/nokia/homescreen/views/BounceViewPager;)V

    return-void
.end method


# virtual methods
.method public onPageScrollStateChanged(I)V
    .locals 2
    .param p1, "state"    # I

    .prologue
    .line 214
    iget-object v0, p0, Lcom/nokia/homescreen/views/BounceViewPager$MyOnPageChangeListener;->this$0:Lcom/nokia/homescreen/views/BounceViewPager;

    invoke-static {v0}, Lcom/nokia/homescreen/views/BounceViewPager;->access$700(Lcom/nokia/homescreen/views/BounceViewPager;)Landroid/support/v4/view/ViewPager$OnPageChangeListener;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 215
    iget-object v0, p0, Lcom/nokia/homescreen/views/BounceViewPager$MyOnPageChangeListener;->this$0:Lcom/nokia/homescreen/views/BounceViewPager;

    invoke-static {v0}, Lcom/nokia/homescreen/views/BounceViewPager;->access$700(Lcom/nokia/homescreen/views/BounceViewPager;)Landroid/support/v4/view/ViewPager$OnPageChangeListener;

    move-result-object v0

    invoke-interface {v0, p1}, Landroid/support/v4/view/ViewPager$OnPageChangeListener;->onPageScrollStateChanged(I)V

    .line 217
    :cond_0
    if-nez p1, :cond_1

    .line 218
    iget-object v0, p0, Lcom/nokia/homescreen/views/BounceViewPager$MyOnPageChangeListener;->this$0:Lcom/nokia/homescreen/views/BounceViewPager;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/nokia/homescreen/views/BounceViewPager;->access$802(Lcom/nokia/homescreen/views/BounceViewPager;F)F

    .line 220
    :cond_1
    return-void
.end method

.method public onPageScrolled(IFI)V
    .locals 1
    .param p1, "position"    # I
    .param p2, "positionOffset"    # F
    .param p3, "positionOffsetPixels"    # I

    .prologue
    .line 195
    iget-object v0, p0, Lcom/nokia/homescreen/views/BounceViewPager$MyOnPageChangeListener;->this$0:Lcom/nokia/homescreen/views/BounceViewPager;

    invoke-static {v0}, Lcom/nokia/homescreen/views/BounceViewPager;->access$700(Lcom/nokia/homescreen/views/BounceViewPager;)Landroid/support/v4/view/ViewPager$OnPageChangeListener;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 196
    iget-object v0, p0, Lcom/nokia/homescreen/views/BounceViewPager$MyOnPageChangeListener;->this$0:Lcom/nokia/homescreen/views/BounceViewPager;

    invoke-static {v0}, Lcom/nokia/homescreen/views/BounceViewPager;->access$700(Lcom/nokia/homescreen/views/BounceViewPager;)Landroid/support/v4/view/ViewPager$OnPageChangeListener;

    move-result-object v0

    invoke-interface {v0, p1, p2, p3}, Landroid/support/v4/view/ViewPager$OnPageChangeListener;->onPageScrolled(IFI)V

    .line 199
    :cond_0
    iget-object v0, p0, Lcom/nokia/homescreen/views/BounceViewPager$MyOnPageChangeListener;->this$0:Lcom/nokia/homescreen/views/BounceViewPager;

    invoke-static {v0, p1}, Lcom/nokia/homescreen/views/BounceViewPager;->access$402(Lcom/nokia/homescreen/views/BounceViewPager;I)I

    .line 200
    iget-object v0, p0, Lcom/nokia/homescreen/views/BounceViewPager$MyOnPageChangeListener;->this$0:Lcom/nokia/homescreen/views/BounceViewPager;

    invoke-static {v0, p2}, Lcom/nokia/homescreen/views/BounceViewPager;->access$802(Lcom/nokia/homescreen/views/BounceViewPager;F)F

    .line 201
    iget-object v0, p0, Lcom/nokia/homescreen/views/BounceViewPager$MyOnPageChangeListener;->this$0:Lcom/nokia/homescreen/views/BounceViewPager;

    invoke-static {v0, p1}, Lcom/nokia/homescreen/views/BounceViewPager;->access$002(Lcom/nokia/homescreen/views/BounceViewPager;I)I

    .line 202
    iget-object v0, p0, Lcom/nokia/homescreen/views/BounceViewPager$MyOnPageChangeListener;->this$0:Lcom/nokia/homescreen/views/BounceViewPager;

    invoke-static {v0, p1}, Lcom/nokia/homescreen/views/BounceViewPager;->access$100(Lcom/nokia/homescreen/views/BounceViewPager;I)V

    .line 203
    return-void
.end method

.method public onPageSelected(I)V
    .locals 1
    .param p1, "position"    # I

    .prologue
    .line 207
    iget-object v0, p0, Lcom/nokia/homescreen/views/BounceViewPager$MyOnPageChangeListener;->this$0:Lcom/nokia/homescreen/views/BounceViewPager;

    invoke-static {v0}, Lcom/nokia/homescreen/views/BounceViewPager;->access$700(Lcom/nokia/homescreen/views/BounceViewPager;)Landroid/support/v4/view/ViewPager$OnPageChangeListener;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 208
    iget-object v0, p0, Lcom/nokia/homescreen/views/BounceViewPager$MyOnPageChangeListener;->this$0:Lcom/nokia/homescreen/views/BounceViewPager;

    invoke-static {v0}, Lcom/nokia/homescreen/views/BounceViewPager;->access$700(Lcom/nokia/homescreen/views/BounceViewPager;)Landroid/support/v4/view/ViewPager$OnPageChangeListener;

    move-result-object v0

    invoke-interface {v0, p1}, Landroid/support/v4/view/ViewPager$OnPageChangeListener;->onPageSelected(I)V

    .line 210
    :cond_0
    return-void
.end method
