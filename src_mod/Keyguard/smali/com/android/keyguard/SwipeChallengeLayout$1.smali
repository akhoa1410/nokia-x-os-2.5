.class Lcom/android/keyguard/SwipeChallengeLayout$1;
.super Ljava/lang/Object;
.source "SwipeChallengeLayout.java"

# interfaces
.implements Landroid/animation/Animator$AnimatorListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/keyguard/SwipeChallengeLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/keyguard/SwipeChallengeLayout;


# direct methods
.method constructor <init>(Lcom/android/keyguard/SwipeChallengeLayout;)V
    .locals 0

    .prologue
    .line 170
    iput-object p1, p0, Lcom/android/keyguard/SwipeChallengeLayout$1;->this$0:Lcom/android/keyguard/SwipeChallengeLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationCancel(Landroid/animation/Animator;)V
    .locals 0
    .param p1, "animation"    # Landroid/animation/Animator;

    .prologue
    .line 183
    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 3
    .param p1, "animation"    # Landroid/animation/Animator;

    .prologue
    const/4 v2, 0x1

    .line 173
    iget-object v0, p0, Lcom/android/keyguard/SwipeChallengeLayout$1;->this$0:Lcom/android/keyguard/SwipeChallengeLayout;

    invoke-static {v0, v2}, Lcom/android/keyguard/SwipeChallengeLayout;->access$002(Lcom/android/keyguard/SwipeChallengeLayout;Z)Z

    .line 174
    iget-object v0, p0, Lcom/android/keyguard/SwipeChallengeLayout$1;->this$0:Lcom/android/keyguard/SwipeChallengeLayout;

    iget-object v0, v0, Lcom/android/keyguard/SwipeChallengeLayout;->mCallback:Lcom/android/keyguard/KeyguardSecurityCallback;

    if-eqz v0, :cond_0

    .line 175
    iget-object v0, p0, Lcom/android/keyguard/SwipeChallengeLayout$1;->this$0:Lcom/android/keyguard/SwipeChallengeLayout;

    iget-object v0, v0, Lcom/android/keyguard/SwipeChallengeLayout;->mCallback:Lcom/android/keyguard/KeyguardSecurityCallback;

    const/4 v1, 0x0

    invoke-interface {v0, v2, v1}, Lcom/android/keyguard/KeyguardSecurityCallback;->dismiss(ZZ)V

    .line 177
    :cond_0
    return-void
.end method

.method public onAnimationRepeat(Landroid/animation/Animator;)V
    .locals 0
    .param p1, "animation"    # Landroid/animation/Animator;

    .prologue
    .line 180
    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
    .locals 2
    .param p1, "animation"    # Landroid/animation/Animator;

    .prologue
    .line 186
    iget-object v0, p0, Lcom/android/keyguard/SwipeChallengeLayout$1;->this$0:Lcom/android/keyguard/SwipeChallengeLayout;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/android/keyguard/SwipeChallengeLayout;->access$002(Lcom/android/keyguard/SwipeChallengeLayout;Z)Z

    .line 187
    return-void
.end method
