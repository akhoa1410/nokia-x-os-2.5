.class Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$2$2;
.super Ljava/util/TimerTask;
.source "FastlaneRecentAdapter.java"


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

.field final synthetic val$v:Landroid/view/View;


# direct methods
.method constructor <init>(Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$2;Landroid/view/View;)V
    .locals 0

    .prologue
    .line 150
    iput-object p1, p0, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$2$2;->this$1:Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$2;

    iput-object p2, p0, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$2$2;->val$v:Landroid/view/View;

    invoke-direct {p0}, Ljava/util/TimerTask;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .prologue
    .line 153
    iget-object v0, p0, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$2$2;->this$1:Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$2;

    iget-object v0, v0, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$2;->this$0:Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;

    invoke-static {v0}, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;->access$100(Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;)Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    sget-object v1, Lcom/nokia/fastlane/FastlaneContract;->CONTENT_URI:Landroid/net/Uri;

    const-string v2, "_id = ?"

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/String;

    const/4 v4, 0x0

    iget-object v5, p0, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$2$2;->val$v:Landroid/view/View;

    invoke-virtual {v5}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v3, v4

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/ContentResolver;->delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I

    .line 157
    return-void
.end method
