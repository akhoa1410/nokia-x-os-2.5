.class Lcom/nokia/homescreen/views/BounceViewPager$OverscrollEffect$1;
.super Ljava/lang/Object;
.source "BounceViewPager.java"

# interfaces
.implements Landroid/animation/Animator$AnimatorListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/nokia/homescreen/views/BounceViewPager$OverscrollEffect;->onRelease()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/nokia/homescreen/views/BounceViewPager$OverscrollEffect;


# direct methods
.method constructor <init>(Lcom/nokia/homescreen/views/BounceViewPager$OverscrollEffect;)V
    .locals 0

    .prologue
    .line 70
    iput-object p1, p0, Lcom/nokia/homescreen/views/BounceViewPager$OverscrollEffect$1;->this$1:Lcom/nokia/homescreen/views/BounceViewPager$OverscrollEffect;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationCancel(Landroid/animation/Animator;)V
    .locals 0
    .param p1, "animation"    # Landroid/animation/Animator;

    .prologue
    .line 87
    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 2
    .param p1, "animation"    # Landroid/animation/Animator;

    .prologue
    .line 82
    iget-object v0, p0, Lcom/nokia/homescreen/views/BounceViewPager$OverscrollEffect$1;->this$1:Lcom/nokia/homescreen/views/BounceViewPager$OverscrollEffect;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/nokia/homescreen/views/BounceViewPager$OverscrollEffect;->access$200(Lcom/nokia/homescreen/views/BounceViewPager$OverscrollEffect;F)V

    .line 83
    return-void
.end method

.method public onAnimationRepeat(Landroid/animation/Animator;)V
    .locals 0
    .param p1, "animation"    # Landroid/animation/Animator;

    .prologue
    .line 78
    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
    .locals 0
    .param p1, "animation"    # Landroid/animation/Animator;

    .prologue
    .line 74
    return-void
.end method
