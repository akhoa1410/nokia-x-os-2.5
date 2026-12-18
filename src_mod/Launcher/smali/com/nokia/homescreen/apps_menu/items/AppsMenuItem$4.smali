.class Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem$4;
.super Ljava/lang/Object;
.source "AppsMenuItem.java"

# interfaces
.implements Landroid/animation/Animator$AnimatorListener;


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
    .line 297
    iput-object p1, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem$4;->this$0:Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationCancel(Landroid/animation/Animator;)V
    .locals 0
    .param p1, "animation"    # Landroid/animation/Animator;

    .prologue
    .line 311
    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 2
    .param p1, "animation"    # Landroid/animation/Animator;

    .prologue
    .line 306
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem$4;->this$0:Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;

    invoke-virtual {v0}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->initLayout()V

    .line 307
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem$4;->this$0:Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;

    const/16 v1, 0x8

    invoke-static {v0, v1}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->access$100(Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;I)Z

    .line 308
    return-void
.end method

.method public onAnimationRepeat(Landroid/animation/Animator;)V
    .locals 0
    .param p1, "animation"    # Landroid/animation/Animator;

    .prologue
    .line 303
    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
    .locals 0
    .param p1, "animation"    # Landroid/animation/Animator;

    .prologue
    .line 300
    return-void
.end method
