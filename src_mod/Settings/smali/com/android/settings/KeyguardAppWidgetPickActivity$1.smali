.class Lcom/android/settings/KeyguardAppWidgetPickActivity$1;
.super Landroid/animation/AnimatorListenerAdapter;
.source "KeyguardAppWidgetPickActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/settings/KeyguardAppWidgetPickActivity;->finishDelayedAndShowLockScreen(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/settings/KeyguardAppWidgetPickActivity;


# direct methods
.method constructor <init>(Lcom/android/settings/KeyguardAppWidgetPickActivity;)V
    .locals 0

    .prologue
    .line 641
    iput-object p1, p0, Lcom/android/settings/KeyguardAppWidgetPickActivity$1;->this$0:Lcom/android/settings/KeyguardAppWidgetPickActivity;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 4
    .param p1, "animation"    # Landroid/animation/Animator;

    .prologue
    .line 643
    iget-object v0, p0, Lcom/android/settings/KeyguardAppWidgetPickActivity$1;->this$0:Lcom/android/settings/KeyguardAppWidgetPickActivity;

    invoke-static {v0}, Lcom/android/settings/KeyguardAppWidgetPickActivity;->access$000(Lcom/android/settings/KeyguardAppWidgetPickActivity;)Landroid/widget/GridView;

    move-result-object v0

    new-instance v1, Lcom/android/settings/KeyguardAppWidgetPickActivity$1$1;

    invoke-direct {v1, p0}, Lcom/android/settings/KeyguardAppWidgetPickActivity$1$1;-><init>(Lcom/android/settings/KeyguardAppWidgetPickActivity$1;)V

    const-wide/16 v2, 0x3e8

    invoke-virtual {v0, v1, v2, v3}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 648
    return-void
.end method
