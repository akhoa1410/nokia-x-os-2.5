.class Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem$1;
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
    .line 268
    iput-object p1, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem$1;->this$0:Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 3
    .param p1, "animation"    # Landroid/animation/ValueAnimator;

    .prologue
    .line 270
    iget-object v1, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem$1;->this$0:Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;

    const v2, 0x7f08002e

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-static {v1, v2, v0}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->access$000(Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;II)V

    .line 271
    return-void
.end method
