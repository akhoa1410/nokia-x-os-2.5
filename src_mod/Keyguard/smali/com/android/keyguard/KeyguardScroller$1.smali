.class Lcom/android/keyguard/KeyguardScroller$1;
.super Ljava/lang/Object;
.source "KeyguardScroller.java"

# interfaces
.implements Landroid/animation/Animator$AnimatorListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/keyguard/KeyguardScroller;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/keyguard/KeyguardScroller;


# direct methods
.method constructor <init>(Lcom/android/keyguard/KeyguardScroller;)V
    .locals 0

    .prologue
    .line 210
    iput-object p1, p0, Lcom/android/keyguard/KeyguardScroller$1;->this$0:Lcom/android/keyguard/KeyguardScroller;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationCancel(Landroid/animation/Animator;)V
    .locals 3
    .param p1, "animation"    # Landroid/animation/Animator;

    .prologue
    .line 254
    const-string v0, "KeyguardScroller"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onAnimationCancel("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 255
    iget-object v0, p0, Lcom/android/keyguard/KeyguardScroller$1;->this$0:Lcom/android/keyguard/KeyguardScroller;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/android/keyguard/KeyguardScroller;->access$402(Lcom/android/keyguard/KeyguardScroller;Z)Z

    .line 256
    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 4
    .param p1, "animation"    # Landroid/animation/Animator;

    .prologue
    const/4 v3, 0x0

    .line 213
    const-string v0, "KeyguardScroller"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onAnimationEnd("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "), mHintAnimation = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/android/keyguard/KeyguardScroller$1;->this$0:Lcom/android/keyguard/KeyguardScroller;

    invoke-static {v2}, Lcom/android/keyguard/KeyguardScroller;->access$000(Lcom/android/keyguard/KeyguardScroller;)Z

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 214
    iget-object v0, p0, Lcom/android/keyguard/KeyguardScroller$1;->this$0:Lcom/android/keyguard/KeyguardScroller;

    invoke-static {v0}, Lcom/android/keyguard/KeyguardScroller;->access$000(Lcom/android/keyguard/KeyguardScroller;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 215
    iget-object v0, p0, Lcom/android/keyguard/KeyguardScroller$1;->this$0:Lcom/android/keyguard/KeyguardScroller;

    invoke-static {v0}, Lcom/android/keyguard/KeyguardScroller;->access$100(Lcom/android/keyguard/KeyguardScroller;)Lcom/android/keyguard/KeyguardScroller$KeyguardScrollerListener;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 216
    iget-object v0, p0, Lcom/android/keyguard/KeyguardScroller$1;->this$0:Lcom/android/keyguard/KeyguardScroller;

    invoke-static {v0}, Lcom/android/keyguard/KeyguardScroller;->access$100(Lcom/android/keyguard/KeyguardScroller;)Lcom/android/keyguard/KeyguardScroller$KeyguardScrollerListener;

    move-result-object v0

    invoke-interface {v0, v3}, Lcom/android/keyguard/KeyguardScroller$KeyguardScrollerListener;->hideText(Z)V

    .line 218
    :cond_0
    iget-object v0, p0, Lcom/android/keyguard/KeyguardScroller$1;->this$0:Lcom/android/keyguard/KeyguardScroller;

    invoke-static {v0, v3}, Lcom/android/keyguard/KeyguardScroller;->access$002(Lcom/android/keyguard/KeyguardScroller;Z)Z

    .line 224
    iget-object v0, p0, Lcom/android/keyguard/KeyguardScroller$1;->this$0:Lcom/android/keyguard/KeyguardScroller;

    invoke-static {v0}, Lcom/android/keyguard/KeyguardScroller;->access$300(Lcom/android/keyguard/KeyguardScroller;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/android/keyguard/KeyguardScroller$1$1;

    invoke-direct {v1, p0}, Lcom/android/keyguard/KeyguardScroller$1$1;-><init>(Lcom/android/keyguard/KeyguardScroller$1;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 247
    :goto_0
    return-void

    .line 235
    :cond_1
    iget-object v0, p0, Lcom/android/keyguard/KeyguardScroller$1;->this$0:Lcom/android/keyguard/KeyguardScroller;

    invoke-static {v0}, Lcom/android/keyguard/KeyguardScroller;->access$100(Lcom/android/keyguard/KeyguardScroller;)Lcom/android/keyguard/KeyguardScroller$KeyguardScrollerListener;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 236
    iget-object v0, p0, Lcom/android/keyguard/KeyguardScroller$1;->this$0:Lcom/android/keyguard/KeyguardScroller;

    invoke-static {v0}, Lcom/android/keyguard/KeyguardScroller;->access$100(Lcom/android/keyguard/KeyguardScroller;)Lcom/android/keyguard/KeyguardScroller$KeyguardScrollerListener;

    move-result-object v0

    invoke-interface {v0, v3}, Lcom/android/keyguard/KeyguardScroller$KeyguardScrollerListener;->onKeyguardScrollerStateChanged(I)V

    .line 238
    iget-object v0, p0, Lcom/android/keyguard/KeyguardScroller$1;->this$0:Lcom/android/keyguard/KeyguardScroller;

    invoke-virtual {v0}, Landroid/view/View;->getScrollY()I

    move-result v0

    if-nez v0, :cond_3

    .line 239
    iget-object v0, p0, Lcom/android/keyguard/KeyguardScroller$1;->this$0:Lcom/android/keyguard/KeyguardScroller;

    invoke-static {v0}, Lcom/android/keyguard/KeyguardScroller;->access$100(Lcom/android/keyguard/KeyguardScroller;)Lcom/android/keyguard/KeyguardScroller$KeyguardScrollerListener;

    move-result-object v0

    const/4 v1, 0x2

    invoke-interface {v0, v1}, Lcom/android/keyguard/KeyguardScroller$KeyguardScrollerListener;->onKeyguardScrollerStateChanged(I)V

    .line 245
    :cond_2
    :goto_1
    iget-object v0, p0, Lcom/android/keyguard/KeyguardScroller$1;->this$0:Lcom/android/keyguard/KeyguardScroller;

    invoke-static {v0, v3}, Lcom/android/keyguard/KeyguardScroller;->access$402(Lcom/android/keyguard/KeyguardScroller;Z)Z

    goto :goto_0

    .line 242
    :cond_3
    iget-object v0, p0, Lcom/android/keyguard/KeyguardScroller$1;->this$0:Lcom/android/keyguard/KeyguardScroller;

    invoke-static {v0}, Lcom/android/keyguard/KeyguardScroller;->access$100(Lcom/android/keyguard/KeyguardScroller;)Lcom/android/keyguard/KeyguardScroller$KeyguardScrollerListener;

    move-result-object v0

    const/4 v1, 0x1

    invoke-interface {v0, v1}, Lcom/android/keyguard/KeyguardScroller$KeyguardScrollerListener;->onKeyguardScrollerStateChanged(I)V

    goto :goto_1
.end method

.method public onAnimationRepeat(Landroid/animation/Animator;)V
    .locals 3
    .param p1, "animation"    # Landroid/animation/Animator;

    .prologue
    .line 250
    const-string v0, "KeyguardScroller"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onAnimationRepeat("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 251
    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
    .locals 3
    .param p1, "animation"    # Landroid/animation/Animator;

    .prologue
    .line 259
    const-string v0, "KeyguardScroller"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onAnimationStart("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 260
    iget-object v0, p0, Lcom/android/keyguard/KeyguardScroller$1;->this$0:Lcom/android/keyguard/KeyguardScroller;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/android/keyguard/KeyguardScroller;->access$402(Lcom/android/keyguard/KeyguardScroller;Z)Z

    .line 261
    return-void
.end method
