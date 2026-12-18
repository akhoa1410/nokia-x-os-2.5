.class Lcom/nokia/homescreen/fastlane/FutureListView$1;
.super Ljava/lang/Object;
.source "FutureListView.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/nokia/homescreen/fastlane/FutureListView;->updateEmptyStatus()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/nokia/homescreen/fastlane/FutureListView;


# direct methods
.method constructor <init>(Lcom/nokia/homescreen/fastlane/FutureListView;)V
    .locals 0

    .prologue
    .line 173
    iput-object p1, p0, Lcom/nokia/homescreen/fastlane/FutureListView$1;->this$0:Lcom/nokia/homescreen/fastlane/FutureListView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1
    .param p1, "v"    # Landroid/view/View;

    .prologue
    .line 176
    iget-object v0, p0, Lcom/nokia/homescreen/fastlane/FutureListView$1;->this$0:Lcom/nokia/homescreen/fastlane/FutureListView;

    invoke-virtual {v0}, Landroid/view/View;->performClick()Z

    .line 177
    return-void
.end method
