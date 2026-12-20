.class Lcom/android/keyguard/KeyguardSlideView$1;
.super Ljava/lang/Object;
.source "KeyguardSlideView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/keyguard/KeyguardSlideView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/keyguard/KeyguardSlideView;


# direct methods
.method constructor <init>(Lcom/android/keyguard/KeyguardSlideView;)V
    .locals 0

    .prologue
    .line 31
    iput-object p1, p0, Lcom/android/keyguard/KeyguardSlideView$1;->this$0:Lcom/android/keyguard/KeyguardSlideView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .prologue
    .line 34
    iget-object v0, p0, Lcom/android/keyguard/KeyguardSlideView$1;->this$0:Lcom/android/keyguard/KeyguardSlideView;

    invoke-static {v0}, Lcom/android/keyguard/KeyguardSlideView;->access$000(Lcom/android/keyguard/KeyguardSlideView;)Lcom/android/keyguard/KeyguardSecurityCallback;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 35
    iget-object v0, p0, Lcom/android/keyguard/KeyguardSlideView$1;->this$0:Lcom/android/keyguard/KeyguardSlideView;

    invoke-static {v0}, Lcom/android/keyguard/KeyguardSlideView;->access$000(Lcom/android/keyguard/KeyguardSlideView;)Lcom/android/keyguard/KeyguardSecurityCallback;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Lcom/android/keyguard/KeyguardSecurityCallback;->dismiss(ZZ)V

    .line 40
    :goto_0
    return-void

    .line 38
    :cond_0
    const-string v0, "KeyguardSlideView"

    const-string v1, "Couldn\'t dismiss since there is no callback!"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0
.end method
