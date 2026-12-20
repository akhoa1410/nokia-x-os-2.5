.class Lcom/android/keyguard/KeyguardBackgroundView$TimeChangedReceiver$1;
.super Ljava/lang/Object;
.source "KeyguardBackgroundView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/keyguard/KeyguardBackgroundView$TimeChangedReceiver;->onReceive(Landroid/content/Context;Landroid/content/Intent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/keyguard/KeyguardBackgroundView$TimeChangedReceiver;

.field final synthetic val$backgroundView:Lcom/android/keyguard/KeyguardBackgroundView;

.field final synthetic val$timezoneChanged:Z


# direct methods
.method constructor <init>(Lcom/android/keyguard/KeyguardBackgroundView$TimeChangedReceiver;ZLcom/android/keyguard/KeyguardBackgroundView;)V
    .locals 0

    .prologue
    .line 402
    iput-object p1, p0, Lcom/android/keyguard/KeyguardBackgroundView$TimeChangedReceiver$1;->this$0:Lcom/android/keyguard/KeyguardBackgroundView$TimeChangedReceiver;

    iput-boolean p2, p0, Lcom/android/keyguard/KeyguardBackgroundView$TimeChangedReceiver$1;->val$timezoneChanged:Z

    iput-object p3, p0, Lcom/android/keyguard/KeyguardBackgroundView$TimeChangedReceiver$1;->val$backgroundView:Lcom/android/keyguard/KeyguardBackgroundView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .prologue
    .line 404
    iget-boolean v0, p0, Lcom/android/keyguard/KeyguardBackgroundView$TimeChangedReceiver$1;->val$timezoneChanged:Z

    if-eqz v0, :cond_0

    .line 405
    iget-object v0, p0, Lcom/android/keyguard/KeyguardBackgroundView$TimeChangedReceiver$1;->val$backgroundView:Lcom/android/keyguard/KeyguardBackgroundView;

    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/android/keyguard/KeyguardBackgroundView;->access$102(Lcom/android/keyguard/KeyguardBackgroundView;Ljava/util/Calendar;)Ljava/util/Calendar;

    .line 407
    :cond_0
    iget-object v0, p0, Lcom/android/keyguard/KeyguardBackgroundView$TimeChangedReceiver$1;->val$backgroundView:Lcom/android/keyguard/KeyguardBackgroundView;

    invoke-static {v0}, Lcom/android/keyguard/KeyguardBackgroundView;->access$200(Lcom/android/keyguard/KeyguardBackgroundView;)V

    .line 408
    return-void
.end method
