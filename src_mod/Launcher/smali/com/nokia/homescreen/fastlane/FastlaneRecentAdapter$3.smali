.class Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$3;
.super Ljava/lang/Object;
.source "FastlaneRecentAdapter.java"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;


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

.field final synthetic val$cachedFastlaneItem:Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$CachedFastlaneItem;

.field final synthetic val$view:Landroid/view/View;


# direct methods
.method constructor <init>(Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$CachedFastlaneItem;Landroid/view/View;)V
    .locals 0

    .prologue
    .line 173
    iput-object p1, p0, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$3;->this$0:Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;

    iput-object p2, p0, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$3;->val$cachedFastlaneItem:Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$CachedFastlaneItem;

    iput-object p3, p0, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$3;->val$view:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onGlobalLayout()V
    .locals 3

    .prologue
    .line 176
    iget-object v0, p0, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$3;->this$0:Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;

    invoke-static {v0}, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;->access$200(Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;)Landroid/util/LruCache;

    move-result-object v0

    iget-object v1, p0, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$3;->val$cachedFastlaneItem:Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$CachedFastlaneItem;

    iget-wide v1, v1, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$CachedFastlaneItem;->id:J

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    iget-object v2, p0, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$3;->val$view:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getHeight()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 177
    iget-object v0, p0, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$3;->val$view:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/ViewTreeObserver;->removeOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    .line 178
    return-void
.end method
