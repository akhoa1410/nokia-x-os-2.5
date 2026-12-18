.class Lcom/nokia/homescreen/fastlane/FutureListView$AdapterDataSetObserver;
.super Landroid/database/DataSetObserver;
.source "FutureListView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/nokia/homescreen/fastlane/FutureListView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "AdapterDataSetObserver"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/nokia/homescreen/fastlane/FutureListView;


# direct methods
.method private constructor <init>(Lcom/nokia/homescreen/fastlane/FutureListView;)V
    .locals 0

    .prologue
    .line 117
    iput-object p1, p0, Lcom/nokia/homescreen/fastlane/FutureListView$AdapterDataSetObserver;->this$0:Lcom/nokia/homescreen/fastlane/FutureListView;

    invoke-direct {p0}, Landroid/database/DataSetObserver;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/nokia/homescreen/fastlane/FutureListView;Lcom/nokia/homescreen/fastlane/FutureListView$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/nokia/homescreen/fastlane/FutureListView;
    .param p2, "x1"    # Lcom/nokia/homescreen/fastlane/FutureListView$1;

    .prologue
    .line 117
    invoke-direct {p0, p1}, Lcom/nokia/homescreen/fastlane/FutureListView$AdapterDataSetObserver;-><init>(Lcom/nokia/homescreen/fastlane/FutureListView;)V

    return-void
.end method


# virtual methods
.method public onChanged()V
    .locals 1

    .prologue
    .line 121
    iget-object v0, p0, Lcom/nokia/homescreen/fastlane/FutureListView$AdapterDataSetObserver;->this$0:Lcom/nokia/homescreen/fastlane/FutureListView;

    invoke-static {v0}, Lcom/nokia/homescreen/fastlane/FutureListView;->access$100(Lcom/nokia/homescreen/fastlane/FutureListView;)V

    .line 122
    return-void
.end method

.method public onInvalidated()V
    .locals 1

    .prologue
    .line 126
    iget-object v0, p0, Lcom/nokia/homescreen/fastlane/FutureListView$AdapterDataSetObserver;->this$0:Lcom/nokia/homescreen/fastlane/FutureListView;

    invoke-static {v0}, Lcom/nokia/homescreen/fastlane/FutureListView;->access$100(Lcom/nokia/homescreen/fastlane/FutureListView;)V

    .line 127
    return-void
.end method
