.class Lcom/nokia/homescreen/fastlane/FastlaneView$2;
.super Ljava/lang/Object;
.source "FastlaneView.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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
    .line 122
    iput-object p1, p0, Lcom/nokia/homescreen/fastlane/FastlaneView$2;->this$0:Lcom/nokia/homescreen/fastlane/FastlaneView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1
    .param p1, "view"    # Landroid/view/View;

    .prologue
    .line 125
    iget-object v0, p0, Lcom/nokia/homescreen/fastlane/FastlaneView$2;->this$0:Lcom/nokia/homescreen/fastlane/FastlaneView;

    invoke-virtual {v0}, Landroid/view/View;->performClick()Z

    .line 126
    return-void
.end method
