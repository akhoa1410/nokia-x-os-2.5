.class Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$2;
.super Ljava/lang/Object;
.source "FastlaneRecentAdapter.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;->bindFastlaneItemView(Landroid/view/View;Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$CachedFastlaneItem;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;

.field final synthetic val$view:Landroid/view/View;


# direct methods
.method constructor <init>(Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;Landroid/view/View;)V
    .locals 0

    .prologue
    .line 129
    iput-object p1, p0, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$2;->this$0:Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;

    iput-object p2, p0, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$2;->val$view:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4
    .param p1, "v"    # Landroid/view/View;

    .prologue
    .line 132
    iget-object v1, p0, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$2;->this$0:Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;

    invoke-static {v1}, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;->access$000(Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;)Landroid/view/animation/Animation;

    move-result-object v1

    new-instance v2, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$2$1;

    invoke-direct {v2, p0}, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$2$1;-><init>(Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$2;)V

    invoke-virtual {v1, v2}, Landroid/view/animation/Animation;->setAnimationListener(Landroid/view/animation/Animation$AnimationListener;)V

    .line 148
    iget-object v1, p0, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$2;->val$view:Landroid/view/View;

    iget-object v2, p0, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$2;->this$0:Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;

    invoke-static {v2}, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;->access$000(Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;)Landroid/view/animation/Animation;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    .line 149
    new-instance v0, Ljava/util/Timer;

    invoke-direct {v0}, Ljava/util/Timer;-><init>()V

    .line 150
    .local v0, "timer":Ljava/util/Timer;
    new-instance v1, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$2$2;

    invoke-direct {v1, p0, p1}, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$2$2;-><init>(Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$2;Landroid/view/View;)V

    const-wide/16 v2, 0xfa

    invoke-virtual {v0, v1, v2, v3}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;J)V

    .line 159
    return-void
.end method
