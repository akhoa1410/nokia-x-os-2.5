.class Lcom/android/settings/widget/BounceViewPager$MyOnPageChangeListener;
.super Ljava/lang/Object;
.source "BounceViewPager.java"

# interfaces
.implements Landroid/support/v4/view/ViewPager$OnPageChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/settings/widget/BounceViewPager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "MyOnPageChangeListener"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/settings/widget/BounceViewPager;


# direct methods
.method private constructor <init>(Lcom/android/settings/widget/BounceViewPager;)V
    .locals 0

    .prologue
    .line 191
    iput-object p1, p0, Lcom/android/settings/widget/BounceViewPager$MyOnPageChangeListener;->this$0:Lcom/android/settings/widget/BounceViewPager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/settings/widget/BounceViewPager;Lcom/android/settings/widget/BounceViewPager$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/android/settings/widget/BounceViewPager;
    .param p2, "x1"    # Lcom/android/settings/widget/BounceViewPager$1;

    .prologue
    .line 191
    invoke-direct {p0, p1}, Lcom/android/settings/widget/BounceViewPager$MyOnPageChangeListener;-><init>(Lcom/android/settings/widget/BounceViewPager;)V

    return-void
.end method


# virtual methods
.method public onPageScrollStateChanged(I)V
    .locals 2
    .param p1, "state"    # I

    .prologue
    .line 215
    iget-object v0, p0, Lcom/android/settings/widget/BounceViewPager$MyOnPageChangeListener;->this$0:Lcom/android/settings/widget/BounceViewPager;

    invoke-static {v0}, Lcom/android/settings/widget/BounceViewPager;->access$700(Lcom/android/settings/widget/BounceViewPager;)Landroid/support/v4/view/ViewPager$OnPageChangeListener;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 216
    iget-object v0, p0, Lcom/android/settings/widget/BounceViewPager$MyOnPageChangeListener;->this$0:Lcom/android/settings/widget/BounceViewPager;

    invoke-static {v0}, Lcom/android/settings/widget/BounceViewPager;->access$700(Lcom/android/settings/widget/BounceViewPager;)Landroid/support/v4/view/ViewPager$OnPageChangeListener;

    move-result-object v0

    invoke-interface {v0, p1}, Landroid/support/v4/view/ViewPager$OnPageChangeListener;->onPageScrollStateChanged(I)V

    .line 218
    :cond_0
    if-nez p1, :cond_1

    .line 219
    iget-object v0, p0, Lcom/android/settings/widget/BounceViewPager$MyOnPageChangeListener;->this$0:Lcom/android/settings/widget/BounceViewPager;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/android/settings/widget/BounceViewPager;->access$802(Lcom/android/settings/widget/BounceViewPager;F)F

    .line 221
    :cond_1
    return-void
.end method

.method public onPageScrolled(IFI)V
    .locals 1
    .param p1, "position"    # I
    .param p2, "positionOffset"    # F
    .param p3, "positionOffsetPixels"    # I

    .prologue
    .line 196
    iget-object v0, p0, Lcom/android/settings/widget/BounceViewPager$MyOnPageChangeListener;->this$0:Lcom/android/settings/widget/BounceViewPager;

    invoke-static {v0}, Lcom/android/settings/widget/BounceViewPager;->access$700(Lcom/android/settings/widget/BounceViewPager;)Landroid/support/v4/view/ViewPager$OnPageChangeListener;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 197
    iget-object v0, p0, Lcom/android/settings/widget/BounceViewPager$MyOnPageChangeListener;->this$0:Lcom/android/settings/widget/BounceViewPager;

    invoke-static {v0}, Lcom/android/settings/widget/BounceViewPager;->access$700(Lcom/android/settings/widget/BounceViewPager;)Landroid/support/v4/view/ViewPager$OnPageChangeListener;

    move-result-object v0

    invoke-interface {v0, p1, p2, p3}, Landroid/support/v4/view/ViewPager$OnPageChangeListener;->onPageScrolled(IFI)V

    .line 200
    :cond_0
    iget-object v0, p0, Lcom/android/settings/widget/BounceViewPager$MyOnPageChangeListener;->this$0:Lcom/android/settings/widget/BounceViewPager;

    invoke-static {v0, p1}, Lcom/android/settings/widget/BounceViewPager;->access$402(Lcom/android/settings/widget/BounceViewPager;I)I

    .line 201
    iget-object v0, p0, Lcom/android/settings/widget/BounceViewPager$MyOnPageChangeListener;->this$0:Lcom/android/settings/widget/BounceViewPager;

    invoke-static {v0, p2}, Lcom/android/settings/widget/BounceViewPager;->access$802(Lcom/android/settings/widget/BounceViewPager;F)F

    .line 202
    iget-object v0, p0, Lcom/android/settings/widget/BounceViewPager$MyOnPageChangeListener;->this$0:Lcom/android/settings/widget/BounceViewPager;

    invoke-static {v0, p1}, Lcom/android/settings/widget/BounceViewPager;->access$002(Lcom/android/settings/widget/BounceViewPager;I)I

    .line 203
    iget-object v0, p0, Lcom/android/settings/widget/BounceViewPager$MyOnPageChangeListener;->this$0:Lcom/android/settings/widget/BounceViewPager;

    invoke-static {v0, p1}, Lcom/android/settings/widget/BounceViewPager;->access$100(Lcom/android/settings/widget/BounceViewPager;I)V

    .line 204
    return-void
.end method

.method public onPageSelected(I)V
    .locals 1
    .param p1, "position"    # I

    .prologue
    .line 208
    iget-object v0, p0, Lcom/android/settings/widget/BounceViewPager$MyOnPageChangeListener;->this$0:Lcom/android/settings/widget/BounceViewPager;

    invoke-static {v0}, Lcom/android/settings/widget/BounceViewPager;->access$700(Lcom/android/settings/widget/BounceViewPager;)Landroid/support/v4/view/ViewPager$OnPageChangeListener;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 209
    iget-object v0, p0, Lcom/android/settings/widget/BounceViewPager$MyOnPageChangeListener;->this$0:Lcom/android/settings/widget/BounceViewPager;

    invoke-static {v0}, Lcom/android/settings/widget/BounceViewPager;->access$700(Lcom/android/settings/widget/BounceViewPager;)Landroid/support/v4/view/ViewPager$OnPageChangeListener;

    move-result-object v0

    invoke-interface {v0, p1}, Landroid/support/v4/view/ViewPager$OnPageChangeListener;->onPageSelected(I)V

    .line 211
    :cond_0
    return-void
.end method
