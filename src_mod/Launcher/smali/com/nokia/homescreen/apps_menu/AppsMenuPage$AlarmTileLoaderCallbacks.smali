.class Lcom/nokia/homescreen/apps_menu/AppsMenuPage$AlarmTileLoaderCallbacks;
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
    name = "AlarmTileLoaderCallbacks"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/support/v4/app/LoaderManager$LoaderCallbacks",
        "<",
        "Ljava/lang/Long;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/nokia/homescreen/apps_menu/AppsMenuPage;


# direct methods
.method private constructor <init>(Lcom/nokia/homescreen/apps_menu/AppsMenuPage;)V
    .locals 0

    .prologue
    .line 241
    iput-object p1, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuPage$AlarmTileLoaderCallbacks;->this$0:Lcom/nokia/homescreen/apps_menu/AppsMenuPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/nokia/homescreen/apps_menu/AppsMenuPage;Lcom/nokia/homescreen/apps_menu/AppsMenuPage$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/nokia/homescreen/apps_menu/AppsMenuPage;
    .param p2, "x1"    # Lcom/nokia/homescreen/apps_menu/AppsMenuPage$1;

    .prologue
    .line 241
    invoke-direct {p0, p1}, Lcom/nokia/homescreen/apps_menu/AppsMenuPage$AlarmTileLoaderCallbacks;-><init>(Lcom/nokia/homescreen/apps_menu/AppsMenuPage;)V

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
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .prologue
    .line 245
    new-instance v0, Lcom/nokia/homescreen/apps_menu/loaders/AlarmTileLoader;

    iget-object v1, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuPage$AlarmTileLoaderCallbacks;->this$0:Lcom/nokia/homescreen/apps_menu/AppsMenuPage;

    invoke-static {v1}, Lcom/nokia/homescreen/apps_menu/AppsMenuPage;->access$100(Lcom/nokia/homescreen/apps_menu/AppsMenuPage;)Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/nokia/homescreen/apps_menu/loaders/AlarmTileLoader;-><init>(Landroid/content/Context;)V

    return-object v0
.end method

.method public onLoadFinished(Landroid/support/v4/content/Loader;Ljava/lang/Long;)V
    .locals 4
    .param p2, "data"    # Ljava/lang/Long;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/support/v4/content/Loader",
            "<",
            "Ljava/lang/Long;",
            ">;",
            "Ljava/lang/Long;",
            ")V"
        }
    .end annotation

    .prologue
    .line 250
    .local p1, "loader":Landroid/support/v4/content/Loader;, "Landroid/support/v4/content/Loader<Ljava/lang/Long;>;"
    if-eqz p2, :cond_1

    .line 251
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 252
    .local v0, "stringBuilder":Ljava/lang/StringBuilder;
    iget-object v1, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuPage$AlarmTileLoaderCallbacks;->this$0:Lcom/nokia/homescreen/apps_menu/AppsMenuPage;

    invoke-static {v1}, Lcom/nokia/homescreen/apps_menu/AppsMenuPage;->access$100(Lcom/nokia/homescreen/apps_menu/AppsMenuPage;)Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Landroid/text/format/DateFormat;->is24HourFormat(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 253
    const-string v1, "k:mm"

    invoke-virtual {p2}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    invoke-static {v1, v2, v3}, Landroid/text/format/DateFormat;->format(Ljava/lang/CharSequence;J)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    .line 257
    :goto_0
    iget-object v1, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuPage$AlarmTileLoaderCallbacks;->this$0:Lcom/nokia/homescreen/apps_menu/AppsMenuPage;

    invoke-static {v1}, Lcom/nokia/homescreen/apps_menu/AppsMenuPage;->access$000(Lcom/nokia/homescreen/apps_menu/AppsMenuPage;)Lcom/nokia/homescreen/apps_menu/FolderView;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/nokia/homescreen/apps_menu/FolderView;->setTileAlarm(Ljava/lang/String;)V

    .line 261
    .end local v0    # "stringBuilder":Ljava/lang/StringBuilder;
    :goto_1
    return-void

    .line 255
    .restart local v0    # "stringBuilder":Ljava/lang/StringBuilder;
    :cond_0
    const-string v1, "h:mm a"

    invoke-virtual {p2}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    invoke-static {v1, v2, v3}, Landroid/text/format/DateFormat;->format(Ljava/lang/CharSequence;J)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 259
    .end local v0    # "stringBuilder":Ljava/lang/StringBuilder;
    :cond_1
    iget-object v1, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuPage$AlarmTileLoaderCallbacks;->this$0:Lcom/nokia/homescreen/apps_menu/AppsMenuPage;

    invoke-static {v1}, Lcom/nokia/homescreen/apps_menu/AppsMenuPage;->access$000(Lcom/nokia/homescreen/apps_menu/AppsMenuPage;)Lcom/nokia/homescreen/apps_menu/FolderView;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcom/nokia/homescreen/apps_menu/FolderView;->setTileAlarm(Ljava/lang/String;)V

    goto :goto_1
.end method

.method public bridge synthetic onLoadFinished(Landroid/support/v4/content/Loader;Ljava/lang/Object;)V
    .locals 0
    .param p1, "x0"    # Landroid/support/v4/content/Loader;
    .param p2, "x1"    # Ljava/lang/Object;

    .prologue
    .line 241
    check-cast p2, Ljava/lang/Long;

    .end local p2    # "x1":Ljava/lang/Object;
    invoke-virtual {p0, p1, p2}, Lcom/nokia/homescreen/apps_menu/AppsMenuPage$AlarmTileLoaderCallbacks;->onLoadFinished(Landroid/support/v4/content/Loader;Ljava/lang/Long;)V

    return-void
.end method

.method public onLoaderReset(Landroid/support/v4/content/Loader;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/support/v4/content/Loader",
            "<",
            "Ljava/lang/Long;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 266
    .local p1, "arg0":Landroid/support/v4/content/Loader;, "Landroid/support/v4/content/Loader<Ljava/lang/Long;>;"
    return-void
.end method
