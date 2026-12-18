.class Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$2;
.super Ljava/lang/Object;
.source "AppsMenuShortcutPhone.java"

# interfaces
.implements Landroid/view/animation/Animation$AnimationListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;->createAnimation(Landroid/view/View;Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationDirection;IZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;

.field final synthetic val$delayAfterAnimationInMs:I

.field final synthetic val$lastAnim:Z


# direct methods
.method constructor <init>(Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;ZI)V
    .locals 0

    .prologue
    .line 225
    iput-object p1, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$2;->this$0:Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;

    iput-boolean p2, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$2;->val$lastAnim:Z

    iput p3, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$2;->val$delayAfterAnimationInMs:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/view/animation/Animation;)V
    .locals 2
    .param p1, "animation"    # Landroid/view/animation/Animation;

    .prologue
    .line 229
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$2;->this$0:Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;

    invoke-static {v0}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;->access$100(Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;)Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationStates;

    move-result-object v0

    sget-object v1, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationStates;->STATE_NONE:Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationStates;

    if-eq v0, v1, :cond_0

    .line 230
    iget-boolean v0, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$2;->val$lastAnim:Z

    if-eqz v0, :cond_1

    .line 232
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$2;->this$0:Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;

    invoke-static {v0}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;->access$000(Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;)V

    .line 240
    :cond_0
    :goto_0
    return-void

    .line 233
    :cond_1
    iget v0, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$2;->val$delayAfterAnimationInMs:I

    if-lez v0, :cond_0

    .line 235
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$2;->this$0:Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;

    iget v1, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$2;->val$delayAfterAnimationInMs:I

    invoke-static {v0, v1}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;->access$200(Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;I)V

    goto :goto_0
.end method

.method public onAnimationRepeat(Landroid/view/animation/Animation;)V
    .locals 0
    .param p1, "animation"    # Landroid/view/animation/Animation;

    .prologue
    .line 248
    return-void
.end method

.method public onAnimationStart(Landroid/view/animation/Animation;)V
    .locals 0
    .param p1, "animation"    # Landroid/view/animation/Animation;

    .prologue
    .line 244
    return-void
.end method
