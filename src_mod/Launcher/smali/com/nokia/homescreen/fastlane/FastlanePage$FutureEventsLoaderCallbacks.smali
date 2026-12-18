.class Lcom/nokia/homescreen/fastlane/FastlanePage$FutureEventsLoaderCallbacks;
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
    name = "FutureEventsLoaderCallbacks"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/support/v4/app/LoaderManager$LoaderCallbacks",
        "<",
        "Ljava/util/List",
        "<",
        "Lcom/nokia/homescreen/future/FutureEventData;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/nokia/homescreen/fastlane/FastlanePage;


# direct methods
.method private constructor <init>(Lcom/nokia/homescreen/fastlane/FastlanePage;)V
    .locals 0

    .prologue
    .line 73
    iput-object p1, p0, Lcom/nokia/homescreen/fastlane/FastlanePage$FutureEventsLoaderCallbacks;->this$0:Lcom/nokia/homescreen/fastlane/FastlanePage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/nokia/homescreen/fastlane/FastlanePage;Lcom/nokia/homescreen/fastlane/FastlanePage$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/nokia/homescreen/fastlane/FastlanePage;
    .param p2, "x1"    # Lcom/nokia/homescreen/fastlane/FastlanePage$1;

    .prologue
    .line 73
    invoke-direct {p0, p1}, Lcom/nokia/homescreen/fastlane/FastlanePage$FutureEventsLoaderCallbacks;-><init>(Lcom/nokia/homescreen/fastlane/FastlanePage;)V

    return-void
.end method


# virtual methods
.method public onCreateLoader(ILandroid/os/Bundle;)Landroid/support/v4/content/Loader;
    .locals 2
    .param p1, "loaderId"    # I
    .param p2, "args"    # Landroid/os/Bundle;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Landroid/os/Bundle;",
            ")",
            "Landroid/support/v4/content/Loader",
            "<",
            "Ljava/util/List",
            "<",
            "Lcom/nokia/homescreen/future/FutureEventData;",
            ">;>;"
        }
    .end annotation

    .prologue
    .line 77
    new-instance v0, Lcom/nokia/homescreen/future/FutureEventsLoader;

    iget-object v1, p0, Lcom/nokia/homescreen/fastlane/FastlanePage$FutureEventsLoaderCallbacks;->this$0:Lcom/nokia/homescreen/fastlane/FastlanePage;

    invoke-static {v1}, Lcom/nokia/homescreen/fastlane/FastlanePage;->access$000(Lcom/nokia/homescreen/fastlane/FastlanePage;)Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/nokia/homescreen/future/FutureEventsLoader;-><init>(Landroid/content/Context;)V

    return-object v0
.end method

.method public bridge synthetic onLoadFinished(Landroid/support/v4/content/Loader;Ljava/lang/Object;)V
    .locals 0
    .param p1, "x0"    # Landroid/support/v4/content/Loader;
    .param p2, "x1"    # Ljava/lang/Object;

    .prologue
    .line 73
    check-cast p2, Ljava/util/List;

    .end local p2    # "x1":Ljava/lang/Object;
    invoke-virtual {p0, p1, p2}, Lcom/nokia/homescreen/fastlane/FastlanePage$FutureEventsLoaderCallbacks;->onLoadFinished(Landroid/support/v4/content/Loader;Ljava/util/List;)V

    return-void
.end method

.method public onLoadFinished(Landroid/support/v4/content/Loader;Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/support/v4/content/Loader",
            "<",
            "Ljava/util/List",
            "<",
            "Lcom/nokia/homescreen/future/FutureEventData;",
            ">;>;",
            "Ljava/util/List",
            "<",
            "Lcom/nokia/homescreen/future/FutureEventData;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 82
    .local p1, "loader":Landroid/support/v4/content/Loader;, "Landroid/support/v4/content/Loader<Ljava/util/List<Lcom/nokia/homescreen/future/FutureEventData;>;>;"
    .local p2, "data":Ljava/util/List;, "Ljava/util/List<Lcom/nokia/homescreen/future/FutureEventData;>;"
    iget-object v0, p0, Lcom/nokia/homescreen/fastlane/FastlanePage$FutureEventsLoaderCallbacks;->this$0:Lcom/nokia/homescreen/fastlane/FastlanePage;

    invoke-static {v0}, Lcom/nokia/homescreen/fastlane/FastlanePage;->access$100(Lcom/nokia/homescreen/fastlane/FastlanePage;)Lcom/nokia/homescreen/fastlane/FutureAdapter;

    move-result-object v0

    invoke-virtual {v0, p2}, Lcom/nokia/homescreen/fastlane/FutureAdapter;->setFutureEvents(Ljava/util/List;)V

    .line 83
    return-void
.end method

.method public onLoaderReset(Landroid/support/v4/content/Loader;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/support/v4/content/Loader",
            "<",
            "Ljava/util/List",
            "<",
            "Lcom/nokia/homescreen/future/FutureEventData;",
            ">;>;)V"
        }
    .end annotation

    .prologue
    .line 88
    .local p1, "loader":Landroid/support/v4/content/Loader;, "Landroid/support/v4/content/Loader<Ljava/util/List<Lcom/nokia/homescreen/future/FutureEventData;>;>;"
    return-void
.end method
