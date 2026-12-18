.class Lcom/nokia/homescreen/apps_menu/AppsMenuPage$EmailTileLoaderCallbacks;
.super Ljava/lang/Object;
.source "AppsMenuPage.java"

# interfaces
.implements Landroid/support/v4/app/LoaderManager$LoaderCallbacks;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/nokia/homescreen/apps_menu/AppsMenuPage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "EmailTileLoaderCallbacks"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/support/v4/app/LoaderManager$LoaderCallbacks",
        "<",
        "Ljava/lang/Integer;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/nokia/homescreen/apps_menu/AppsMenuPage;


# direct methods
.method private constructor <init>(Lcom/nokia/homescreen/apps_menu/AppsMenuPage;)V
    .locals 0

    .prologue
    .line 269
    iput-object p1, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuPage$EmailTileLoaderCallbacks;->this$0:Lcom/nokia/homescreen/apps_menu/AppsMenuPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/nokia/homescreen/apps_menu/AppsMenuPage;Lcom/nokia/homescreen/apps_menu/AppsMenuPage$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/nokia/homescreen/apps_menu/AppsMenuPage;
    .param p2, "x1"    # Lcom/nokia/homescreen/apps_menu/AppsMenuPage$1;

    .prologue
    .line 269
    invoke-direct {p0, p1}, Lcom/nokia/homescreen/apps_menu/AppsMenuPage$EmailTileLoaderCallbacks;-><init>(Lcom/nokia/homescreen/apps_menu/AppsMenuPage;)V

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
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .prologue
    .line 273
    new-instance v0, Lcom/nokia/homescreen/apps_menu/loaders/EmailTileLoader;

    iget-object v1, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuPage$EmailTileLoaderCallbacks;->this$0:Lcom/nokia/homescreen/apps_menu/AppsMenuPage;

    invoke-static {v1}, Lcom/nokia/homescreen/apps_menu/AppsMenuPage;->access$100(Lcom/nokia/homescreen/apps_menu/AppsMenuPage;)Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/nokia/homescreen/apps_menu/loaders/EmailTileLoader;-><init>(Landroid/content/Context;)V

    return-object v0
.end method

.method public onLoadFinished(Landroid/support/v4/content/Loader;Ljava/lang/Integer;)V
    .locals 2
    .param p2, "data"    # Ljava/lang/Integer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/support/v4/content/Loader",
            "<",
            "Ljava/lang/Integer;",
            ">;",
            "Ljava/lang/Integer;",
            ")V"
        }
    .end annotation

    .prologue
    .line 278
    .local p1, "loader":Landroid/support/v4/content/Loader;, "Landroid/support/v4/content/Loader<Ljava/lang/Integer;>;"
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuPage$EmailTileLoaderCallbacks;->this$0:Lcom/nokia/homescreen/apps_menu/AppsMenuPage;

    invoke-static {v0}, Lcom/nokia/homescreen/apps_menu/AppsMenuPage;->access$000(Lcom/nokia/homescreen/apps_menu/AppsMenuPage;)Lcom/nokia/homescreen/apps_menu/FolderView;

    move-result-object v0

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/nokia/homescreen/apps_menu/FolderView;->setTileEmail(I)V

    .line 279
    return-void
.end method

.method public bridge synthetic onLoadFinished(Landroid/support/v4/content/Loader;Ljava/lang/Object;)V
    .locals 0
    .param p1, "x0"    # Landroid/support/v4/content/Loader;
    .param p2, "x1"    # Ljava/lang/Object;

    .prologue
    .line 269
    check-cast p2, Ljava/lang/Integer;

    .end local p2    # "x1":Ljava/lang/Object;
    invoke-virtual {p0, p1, p2}, Lcom/nokia/homescreen/apps_menu/AppsMenuPage$EmailTileLoaderCallbacks;->onLoadFinished(Landroid/support/v4/content/Loader;Ljava/lang/Integer;)V

    return-void
.end method

.method public onLoaderReset(Landroid/support/v4/content/Loader;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/support/v4/content/Loader",
            "<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 284
    .local p1, "loader":Landroid/support/v4/content/Loader;, "Landroid/support/v4/content/Loader<Ljava/lang/Integer;>;"
    return-void
.end method
