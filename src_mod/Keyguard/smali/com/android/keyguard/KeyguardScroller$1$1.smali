.class Lcom/android/keyguard/KeyguardScroller$1$1;
.super Ljava/lang/Object;
.source "KeyguardScroller.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/keyguard/KeyguardScroller$1;->onAnimationEnd(Landroid/animation/Animator;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/android/keyguard/KeyguardScroller$1;


# direct methods
.method constructor <init>(Lcom/android/keyguard/KeyguardScroller$1;)V
    .locals 0

    .prologue
    .line 224
    iput-object p1, p0, Lcom/android/keyguard/KeyguardScroller$1$1;->this$1:Lcom/android/keyguard/KeyguardScroller$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .prologue
    .line 227
    iget-object v0, p0, Lcom/android/keyguard/KeyguardScroller$1$1;->this$1:Lcom/android/keyguard/KeyguardScroller$1;

    iget-object v0, v0, Lcom/android/keyguard/KeyguardScroller$1;->this$0:Lcom/android/keyguard/KeyguardScroller;

    invoke-static {v0}, Lcom/android/keyguard/KeyguardScroller;->access$200(Lcom/android/keyguard/KeyguardScroller;)Landroid/animation/ObjectAnimator;

    move-result-object v0

    new-instance v1, Lcom/android/keyguard/KeyguardScroller$SimpleLinearBounce;

    const/high16 v2, 0x3eb00000    # 0.34375f

    invoke-direct {v1, v2}, Lcom/android/keyguard/KeyguardScroller$SimpleLinearBounce;-><init>(F)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 228
    iget-object v0, p0, Lcom/android/keyguard/KeyguardScroller$1$1;->this$1:Lcom/android/keyguard/KeyguardScroller$1;

    iget-object v0, v0, Lcom/android/keyguard/KeyguardScroller$1;->this$0:Lcom/android/keyguard/KeyguardScroller;

    invoke-static {v0}, Lcom/android/keyguard/KeyguardScroller;->access$200(Lcom/android/keyguard/KeyguardScroller;)Landroid/animation/ObjectAnimator;

    move-result-object v0

    const/4 v1, 0x2

    new-array v1, v1, [I

    fill-array-data v1, :array_0

    invoke-virtual {v0, v1}, Landroid/animation/ObjectAnimator;->setIntValues([I)V

    .line 229
    iget-object v0, p0, Lcom/android/keyguard/KeyguardScroller$1$1;->this$1:Lcom/android/keyguard/KeyguardScroller$1;

    iget-object v0, v0, Lcom/android/keyguard/KeyguardScroller$1;->this$0:Lcom/android/keyguard/KeyguardScroller;

    invoke-static {v0}, Lcom/android/keyguard/KeyguardScroller;->access$200(Lcom/android/keyguard/KeyguardScroller;)Landroid/animation/ObjectAnimator;

    move-result-object v0

    const-wide/16 v1, 0x140

    invoke-virtual {v0, v1, v2}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 230
    iget-object v0, p0, Lcom/android/keyguard/KeyguardScroller$1$1;->this$1:Lcom/android/keyguard/KeyguardScroller$1;

    iget-object v0, v0, Lcom/android/keyguard/KeyguardScroller$1;->this$0:Lcom/android/keyguard/KeyguardScroller;

    invoke-static {v0}, Lcom/android/keyguard/KeyguardScroller;->access$200(Lcom/android/keyguard/KeyguardScroller;)Landroid/animation/ObjectAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 231
    return-void

    .line 228
    :array_0
    .array-data 4
        0x0
        0xc
    .end array-data
.end method
