.class Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$4;
.super Ljava/lang/Object;
.source "FastlaneRecentAdapter.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;->bindView(Landroid/view/View;Landroid/content/Context;Landroid/database/Cursor;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;


# direct methods
.method constructor <init>(Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;)V
    .locals 0

    .prologue
    .line 192
    iput-object p1, p0, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$4;->this$0:Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2
    .param p1, "v"    # Landroid/view/View;

    .prologue
    .line 195
    iget-object v0, p0, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$4;->this$0:Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;

    invoke-virtual {v0}, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;->isEditMode()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 196
    iget-object v0, p0, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$4;->this$0:Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;

    invoke-static {v0}, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;->access$300(Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;)Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$FastlaneListener;

    move-result-object v0

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$FastlaneListener;->onEditModeChanged(Z)V

    .line 198
    :cond_0
    return-void
.end method
