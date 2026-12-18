.class Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutCalendar$3;
.super Ljava/lang/Object;
.source "AppsMenuShortcutCalendar.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutCalendar;->animateSizeChange(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutCalendar;


# direct methods
.method constructor <init>(Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutCalendar;)V
    .locals 0

    .prologue
    .line 95
    iput-object p1, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutCalendar$3;->this$0:Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutCalendar;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 4
    .param p1, "animation"    # Landroid/animation/ValueAnimator;

    .prologue
    .line 97
    iget-object v2, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutCalendar$3;->this$0:Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutCalendar;

    const v3, 0x7f080033

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 98
    .local v1, "counterView":Landroid/widget/TextView;
    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;

    .line 100
    .local v0, "counterLP":Landroid/widget/RelativeLayout$LayoutParams;
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    iput v2, v0, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .line 101
    invoke-virtual {v1}, Landroid/view/View;->requestLayout()V

    .line 102
    return-void
.end method
