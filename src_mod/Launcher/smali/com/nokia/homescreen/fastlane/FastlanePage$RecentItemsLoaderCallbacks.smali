.class Lcom/nokia/homescreen/fastlane/FastlanePage$RecentItemsLoaderCallbacks;
.super Ljava/lang/Object;
.source "FastlanePage.java"

# interfaces
.implements Landroid/support/v4/app/LoaderManager$LoaderCallbacks;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/nokia/homescreen/fastlane/FastlanePage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "RecentItemsLoaderCallbacks"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/support/v4/app/LoaderManager$LoaderCallbacks",
        "<",
        "Landroid/database/Cursor;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/nokia/homescreen/fastlane/FastlanePage;


# direct methods
.method private constructor <init>(Lcom/nokia/homescreen/fastlane/FastlanePage;)V
    .locals 0

    .prologue
    .line 109
    iput-object p1, p0, Lcom/nokia/homescreen/fastlane/FastlanePage$RecentItemsLoaderCallbacks;->this$0:Lcom/nokia/homescreen/fastlane/FastlanePage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/nokia/homescreen/fastlane/FastlanePage;Lcom/nokia/homescreen/fastlane/FastlanePage$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/nokia/homescreen/fastlane/FastlanePage;
    .param p2, "x1"    # Lcom/nokia/homescreen/fastlane/FastlanePage$1;

    .prologue
    .line 109
    invoke-direct {p0, p1}, Lcom/nokia/homescreen/fastlane/FastlanePage$RecentItemsLoaderCallbacks;-><init>(Lcom/nokia/homescreen/fastlane/FastlanePage;)V

    return-void
.end method


# virtual methods
.method public onCreateLoader(ILandroid/os/Bundle;)Landroid/support/v4/content/Loader;
    .locals 7
    .param p1, "id"    # I
    .param p2, "args"    # Landroid/os/Bundle;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Landroid/os/Bundle;",
            ")",
            "Landroid/support/v4/content/Loader",
            "<",
            "Landroid/database/Cursor;",
            ">;"
        }
    .end annotation

    .prologue
    const/4 v3, 0x0

    .line 114
    const-string v4, "app_available=1"

    .line 115
    .local v4, "selection":Ljava/lang/String;
    new-instance v0, Landroid/support/v4/content/CursorLoader;

    iget-object v1, p0, Lcom/nokia/homescreen/fastlane/FastlanePage$RecentItemsLoaderCallbacks;->this$0:Lcom/nokia/homescreen/fastlane/FastlanePage;

    invoke-static {v1}, Lcom/nokia/homescreen/fastlane/FastlanePage;->access$000(Lcom/nokia/homescreen/fastlane/FastlanePage;)Landroid/content/Context;

    move-result-object v1

    sget-object v2, Lcom/nokia/homescreen/fastlane/provider/FastlaneDatabaseHelper;->CONTENT_URI:Landroid/net/Uri;

    const-string v6, "category ASC, timestamp DESC"

    move-object v5, v3

    invoke-direct/range {v0 .. v6}, Landroid/support/v4/content/CursorLoader;-><init>(Landroid/content/Context;Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method public onLoadFinished(Landroid/support/v4/content/Loader;Landroid/database/Cursor;)V
    .locals 3
    .param p2, "data"    # Landroid/database/Cursor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/support/v4/content/Loader",
            "<",
            "Landroid/database/Cursor;",
            ">;",
            "Landroid/database/Cursor;",
            ")V"
        }
    .end annotation

    .prologue
    .line 123
    .local p1, "loader":Landroid/support/v4/content/Loader;, "Landroid/support/v4/content/Loader<Landroid/database/Cursor;>;"
    iget-object v1, p0, Lcom/nokia/homescreen/fastlane/FastlanePage$RecentItemsLoaderCallbacks;->this$0:Lcom/nokia/homescreen/fastlane/FastlanePage;

    invoke-static {v1}, Lcom/nokia/homescreen/fastlane/FastlanePage;->access$200(Lcom/nokia/homescreen/fastlane/FastlanePage;)Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;

    move-result-object v1

    invoke-virtual {v1, p2}, Landroid/widget/CursorAdapter;->swapCursor(Landroid/database/Cursor;)Landroid/database/Cursor;

    .line 124
    iget-object v1, p0, Lcom/nokia/homescreen/fastlane/FastlanePage$RecentItemsLoaderCallbacks;->this$0:Lcom/nokia/homescreen/fastlane/FastlanePage;

    invoke-static {v1}, Lcom/nokia/homescreen/fastlane/FastlanePage;->access$200(Lcom/nokia/homescreen/fastlane/FastlanePage;)Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/BaseAdapter;->isEmpty()Z

    move-result v0

    .line 125
    .local v0, "empty":Z
    iget-object v1, p0, Lcom/nokia/homescreen/fastlane/FastlanePage$RecentItemsLoaderCallbacks;->this$0:Lcom/nokia/homescreen/fastlane/FastlanePage;

    invoke-static {v1}, Lcom/nokia/homescreen/fastlane/FastlanePage;->access$300(Lcom/nokia/homescreen/fastlane/FastlanePage;)Lcom/nokia/homescreen/fastlane/FastlaneView;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/nokia/homescreen/fastlane/FastlaneView;->setEmptyRecentViewVisible(Z)V

    .line 126
    if-eqz v0, :cond_0

    .line 127
    iget-object v1, p0, Lcom/nokia/homescreen/fastlane/FastlanePage$RecentItemsLoaderCallbacks;->this$0:Lcom/nokia/homescreen/fastlane/FastlanePage;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcom/nokia/homescreen/fastlane/FastlanePage;->setEditMode(Z)V

    .line 129
    :cond_0
    return-void
.end method

.method public bridge synthetic onLoadFinished(Landroid/support/v4/content/Loader;Ljava/lang/Object;)V
    .locals 0
    .param p1, "x0"    # Landroid/support/v4/content/Loader;
    .param p2, "x1"    # Ljava/lang/Object;

    .prologue
    .line 109
    check-cast p2, Landroid/database/Cursor;

    .end local p2    # "x1":Ljava/lang/Object;
    invoke-virtual {p0, p1, p2}, Lcom/nokia/homescreen/fastlane/FastlanePage$RecentItemsLoaderCallbacks;->onLoadFinished(Landroid/support/v4/content/Loader;Landroid/database/Cursor;)V

    return-void
.end method

.method public onLoaderReset(Landroid/support/v4/content/Loader;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/support/v4/content/Loader",
            "<",
            "Landroid/database/Cursor;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 133
    .local p1, "loader":Landroid/support/v4/content/Loader;, "Landroid/support/v4/content/Loader<Landroid/database/Cursor;>;"
    iget-object v0, p0, Lcom/nokia/homescreen/fastlane/FastlanePage$RecentItemsLoaderCallbacks;->this$0:Lcom/nokia/homescreen/fastlane/FastlanePage;

    invoke-static {v0}, Lcom/nokia/homescreen/fastlane/FastlanePage;->access$200(Lcom/nokia/homescreen/fastlane/FastlanePage;)Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/CursorAdapter;->swapCursor(Landroid/database/Cursor;)Landroid/database/Cursor;

    .line 134
    return-void
.end method
