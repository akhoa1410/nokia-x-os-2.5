.class Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$2$1;
.super Ljava/lang/Object;
.source "FastlaneRecentAdapter.java"

# interfaces
.implements Landroid/view/animation/Animation$AnimationListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$2;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$2;


# direct methods
.method constructor <init>(Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$2;)V
    .locals 0

    .prologue
    .line 133
    iput-object p1, p0, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$2$1;->this$1:Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/view/animation/Animation;)V
    .locals 2
    .param p1, "animation"    # Landroid/view/animation/Animation;

    .prologue
    .line 141
    iget-object v0, p0, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$2$1;->this$1:Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$2;

    iget-object v0, v0, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$2;->val$view:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setHasTransientState(Z)V

    .line 142
    return-void
.end method

.method public onAnimationRepeat(Landroid/view/animation/Animation;)V
    .locals 0
    .param p1, "animation"    # Landroid/view/animation/Animation;

    .prologue
    .line 146
    return-void
.end method

.method public onAnimationStart(Landroid/view/animation/Animation;)V
    .locals 2
    .param p1, "animation"    # Landroid/view/animation/Animation;

    .prologue
    .line 136
    iget-object v0, p0, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$2$1;->this$1:Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$2;

    iget-object v0, v0, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$2;->val$view:Landroid/view/View;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/view/View;->setHasTransientState(Z)V

    .line 137
    return-void
.end method
