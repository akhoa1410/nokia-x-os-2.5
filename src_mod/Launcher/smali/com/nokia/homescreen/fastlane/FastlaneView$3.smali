.class Lcom/nokia/homescreen/fastlane/FastlaneView$3;
.super Ljava/lang/Object;
.source "FastlaneView.java"

# interfaces
.implements Landroid/widget/AbsListView$OnScrollListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/nokia/homescreen/fastlane/FastlaneView;->initRecentList()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/nokia/homescreen/fastlane/FastlaneView;


# direct methods
.method constructor <init>(Lcom/nokia/homescreen/fastlane/FastlaneView;)V
    .locals 0

    .prologue
    .line 136
    iput-object p1, p0, Lcom/nokia/homescreen/fastlane/FastlaneView$3;->this$0:Lcom/nokia/homescreen/fastlane/FastlaneView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onScroll(Landroid/widget/AbsListView;III)V
    .locals 0
    .param p1, "view"    # Landroid/widget/AbsListView;
    .param p2, "firstVisibleItem"    # I
    .param p3, "visibleItemCount"    # I
    .param p4, "totalItemCount"    # I

    .prologue
    .line 145
    return-void
.end method

.method public onScrollStateChanged(Landroid/widget/AbsListView;I)V
    .locals 2
    .param p1, "view"    # Landroid/widget/AbsListView;
    .param p2, "scrollState"    # I

    .prologue
    .line 139
    iget-object v0, p0, Lcom/nokia/homescreen/fastlane/FastlaneView$3;->this$0:Lcom/nokia/homescreen/fastlane/FastlaneView;

    invoke-static {v0}, Lcom/nokia/homescreen/fastlane/FastlaneView;->access$000(Lcom/nokia/homescreen/fastlane/FastlaneView;)Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;

    move-result-object v1

    if-nez p2, :cond_0

    const/4 v0, 0x1

    :goto_0
    invoke-virtual {v1, v0}, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;->setScrollStateIdle(Z)V

    .line 140
    return-void

    .line 139
    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method
