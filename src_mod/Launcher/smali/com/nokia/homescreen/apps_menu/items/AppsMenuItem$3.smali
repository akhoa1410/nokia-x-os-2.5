.class Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem$3;
.super Ljava/lang/Object;
.source "AppsMenuItem.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->animateSizeChange(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;


# direct methods
.method constructor <init>(Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;)V
    .locals 0

    .prologue
    .line 283
    iput-object p1, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem$3;->this$0:Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 4
    .param p1, "animation"    # Landroid/animation/ValueAnimator;

    .prologue
    .line 285
    iget-object v2, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem$3;->this$0:Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;

    const v3, 0x7f080030

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    .line 286
    .local v0, "icon":Landroid/widget/ImageView;
    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Landroid/widget/RelativeLayout$LayoutParams;

    .line 288
    .local v1, "iconLP":Landroid/widget/RelativeLayout$LayoutParams;
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    iput v2, v1, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .line 289
    invoke-virtual {v0}, Landroid/view/View;->requestLayout()V

    .line 290
    return-void
.end method
