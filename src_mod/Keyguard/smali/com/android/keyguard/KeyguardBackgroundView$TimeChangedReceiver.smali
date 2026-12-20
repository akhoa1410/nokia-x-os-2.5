.class Lcom/android/keyguard/KeyguardBackgroundView$TimeChangedReceiver;
.super Landroid/content/BroadcastReceiver;
.source "KeyguardBackgroundView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/keyguard/KeyguardBackgroundView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "TimeChangedReceiver"
.end annotation


# instance fields
.field private mBackgroundView:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference",
            "<",
            "Lcom/android/keyguard/KeyguardBackgroundView;",
            ">;"
        }
    .end annotation
.end field

.field private mContext:Landroid/content/Context;


# direct methods
.method public constructor <init>(Lcom/android/keyguard/KeyguardBackgroundView;)V
    .locals 1
    .param p1, "backgroundView"    # Lcom/android/keyguard/KeyguardBackgroundView;

    .prologue
    .line 390
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    .line 391
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/android/keyguard/KeyguardBackgroundView$TimeChangedReceiver;->mBackgroundView:Ljava/lang/ref/WeakReference;

    .line 392
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/android/keyguard/KeyguardBackgroundView$TimeChangedReceiver;->mContext:Landroid/content/Context;

    .line 393
    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 4
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .prologue
    .line 398
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v2

    const-string v3, "android.intent.action.TIMEZONE_CHANGED"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    .line 400
    .local v1, "timezoneChanged":Z
    iget-object v2, p0, Lcom/android/keyguard/KeyguardBackgroundView$TimeChangedReceiver;->mBackgroundView:Ljava/lang/ref/WeakReference;

    invoke-virtual {v2}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/keyguard/KeyguardBackgroundView;

    .line 401
    .local v0, "backgroundView":Lcom/android/keyguard/KeyguardBackgroundView;
    if-eqz v0, :cond_0

    .line 402
    invoke-static {v0}, Lcom/android/keyguard/KeyguardBackgroundView;->access$300(Lcom/android/keyguard/KeyguardBackgroundView;)Landroid/os/Handler;

    move-result-object v2

    new-instance v3, Lcom/android/keyguard/KeyguardBackgroundView$TimeChangedReceiver$1;

    invoke-direct {v3, p0, v1, v0}, Lcom/android/keyguard/KeyguardBackgroundView$TimeChangedReceiver$1;-><init>(Lcom/android/keyguard/KeyguardBackgroundView$TimeChangedReceiver;ZLcom/android/keyguard/KeyguardBackgroundView;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 417
    :goto_0
    return-void

    .line 412
    :cond_0
    :try_start_0
    iget-object v2, p0, Lcom/android/keyguard/KeyguardBackgroundView$TimeChangedReceiver;->mContext:Landroid/content/Context;

    invoke-virtual {v2, p0}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 413
    :catch_0
    move-exception v2

    goto :goto_0
.end method
