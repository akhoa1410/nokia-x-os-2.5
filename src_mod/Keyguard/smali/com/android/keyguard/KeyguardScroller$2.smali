.class Lcom/android/keyguard/KeyguardScroller$2;
.super Ljava/lang/Object;
.source "KeyguardScroller.java"

# interfaces
.implements Ljava/lang/Runnable;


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
    .line 757
    iput-object p1, p0, Lcom/android/keyguard/KeyguardScroller$2;->this$0:Lcom/android/keyguard/KeyguardScroller;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .prologue
    const/4 v2, 0x0

    .line 760
    const/4 v1, 0x1

    .line 761
    .local v1, "reset":Z
    iget-object v3, p0, Lcom/android/keyguard/KeyguardScroller$2;->this$0:Lcom/android/keyguard/KeyguardScroller;

    invoke-static {v3}, Lcom/android/keyguard/KeyguardScroller;->access$100(Lcom/android/keyguard/KeyguardScroller;)Lcom/android/keyguard/KeyguardScroller$KeyguardScrollerListener;

    move-result-object v3

    if-eqz v3, :cond_1

    .line 762
    iget-object v3, p0, Lcom/android/keyguard/KeyguardScroller$2;->this$0:Lcom/android/keyguard/KeyguardScroller;

    invoke-static {v3}, Lcom/android/keyguard/KeyguardScroller;->access$500(Lcom/android/keyguard/KeyguardScroller;)Z

    move-result v3

    if-nez v3, :cond_0

    iget-object v3, p0, Lcom/android/keyguard/KeyguardScroller$2;->this$0:Lcom/android/keyguard/KeyguardScroller;

    invoke-static {v3}, Lcom/android/keyguard/KeyguardScroller;->access$600(Lcom/android/keyguard/KeyguardScroller;)Z

    move-result v3

    if-eqz v3, :cond_3

    :cond_0
    move v0, v2

    .line 763
    .local v0, "anyInput":Z
    :goto_0
    iget-object v3, p0, Lcom/android/keyguard/KeyguardScroller$2;->this$0:Lcom/android/keyguard/KeyguardScroller;

    invoke-static {v3}, Lcom/android/keyguard/KeyguardScroller;->access$100(Lcom/android/keyguard/KeyguardScroller;)Lcom/android/keyguard/KeyguardScroller$KeyguardScrollerListener;

    move-result-object v3

    iget-object v4, p0, Lcom/android/keyguard/KeyguardScroller$2;->this$0:Lcom/android/keyguard/KeyguardScroller;

    invoke-static {v4}, Lcom/android/keyguard/KeyguardScroller;->access$600(Lcom/android/keyguard/KeyguardScroller;)Z

    move-result v4

    invoke-interface {v3, v4, v0}, Lcom/android/keyguard/KeyguardScroller$KeyguardScrollerListener;->onKeyguardScrollFinished(ZZ)Z

    move-result v1

    .line 765
    .end local v0    # "anyInput":Z
    :cond_1
    iget-object v3, p0, Lcom/android/keyguard/KeyguardScroller$2;->this$0:Lcom/android/keyguard/KeyguardScroller;

    invoke-static {v3, v2}, Lcom/android/keyguard/KeyguardScroller;->access$502(Lcom/android/keyguard/KeyguardScroller;Z)Z

    .line 766
    iget-object v2, p0, Lcom/android/keyguard/KeyguardScroller$2;->this$0:Lcom/android/keyguard/KeyguardScroller;

    invoke-static {v2}, Lcom/android/keyguard/KeyguardScroller;->access$600(Lcom/android/keyguard/KeyguardScroller;)Z

    move-result v2

    if-nez v2, :cond_2

    if-eqz v1, :cond_2

    .line 767
    iget-object v2, p0, Lcom/android/keyguard/KeyguardScroller$2;->this$0:Lcom/android/keyguard/KeyguardScroller;

    invoke-static {v2}, Lcom/android/keyguard/KeyguardScroller;->access$800(Lcom/android/keyguard/KeyguardScroller;)V

    .line 769
    :cond_2
    return-void

    .line 762
    :cond_3
    iget-object v3, p0, Lcom/android/keyguard/KeyguardScroller$2;->this$0:Lcom/android/keyguard/KeyguardScroller;

    invoke-static {v3}, Lcom/android/keyguard/KeyguardScroller;->access$700(Lcom/android/keyguard/KeyguardScroller;)I

    move-result v3

    if-lez v3, :cond_4

    const/4 v0, 0x1

    goto :goto_0

    :cond_4
    move v0, v2

    goto :goto_0
.end method
