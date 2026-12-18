.class public Lcom/nokia/homescreen/apps_menu/loaders/PhoneTileLoader;
.super Lcom/nokia/homescreen/utils/BaseLoaderTemplate;
.source "PhoneTileLoader.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/nokia/homescreen/utils/BaseLoaderTemplate",
        "<",
        "Ljava/lang/Integer;",
        ">;"
    }
.end annotation


# static fields
.field private static final PROJECTION:[Ljava/lang/String;


# instance fields
.field private mObserver:Landroid/support/v4/content/Loader$ForceLoadContentObserver;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/support/v4/content/Loader",
            "<",
            "Ljava/lang/Integer;",
            ">.Force",
            "LoadContentObserver;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .prologue
    .line 22
    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "_id"

    aput-object v2, v0, v1

    sput-object v0, Lcom/nokia/homescreen/apps_menu/loaders/PhoneTileLoader;->PROJECTION:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 0
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    .line 27
    invoke-direct {p0, p1}, Lcom/nokia/homescreen/utils/BaseLoaderTemplate;-><init>(Landroid/content/Context;)V

    .line 28
    return-void
.end method


# virtual methods
.method public loadInBackground()Ljava/lang/Integer;
    .locals 8

    .prologue
    const/4 v4, 0x0

    .line 32
    const/4 v7, 0x0

    .line 33
    .local v7, "data":I
    invoke-virtual {p0}, Landroid/support/v4/content/Loader;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    sget-object v1, Landroid/provider/CallLog$Calls;->CONTENT_URI:Landroid/net/Uri;

    sget-object v2, Lcom/nokia/homescreen/apps_menu/loaders/PhoneTileLoader;->PROJECTION:[Ljava/lang/String;

    const-string v3, "new =1 AND type = 3"

    move-object v5, v4

    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v6

    .line 37
    .local v6, "cursor":Landroid/database/Cursor;
    if-eqz v6, :cond_0

    .line 39
    :try_start_0
    invoke-interface {v6}, Landroid/database/Cursor;->getCount()I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-result v7

    .line 41
    invoke-interface {v6}, Landroid/database/Cursor;->close()V

    .line 44
    :cond_0
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0

    .line 41
    :catchall_0
    move-exception v0

    invoke-interface {v6}, Landroid/database/Cursor;->close()V

    throw v0
.end method

.method public bridge synthetic loadInBackground()Ljava/lang/Object;
    .locals 1

    .prologue
    .line 20
    invoke-virtual {p0}, Lcom/nokia/homescreen/apps_menu/loaders/PhoneTileLoader;->loadInBackground()Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method protected registerObservers()V
    .locals 4

    .prologue
    .line 49
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/loaders/PhoneTileLoader;->mObserver:Landroid/support/v4/content/Loader$ForceLoadContentObserver;

    if-nez v0, :cond_0

    .line 50
    new-instance v0, Landroid/support/v4/content/Loader$ForceLoadContentObserver;

    invoke-direct {v0, p0}, Landroid/support/v4/content/Loader$ForceLoadContentObserver;-><init>(Landroid/support/v4/content/Loader;)V

    iput-object v0, p0, Lcom/nokia/homescreen/apps_menu/loaders/PhoneTileLoader;->mObserver:Landroid/support/v4/content/Loader$ForceLoadContentObserver;

    .line 51
    invoke-virtual {p0}, Landroid/support/v4/content/Loader;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    sget-object v1, Landroid/provider/CallLog$Calls;->CONTENT_URI:Landroid/net/Uri;

    const/4 v2, 0x1

    iget-object v3, p0, Lcom/nokia/homescreen/apps_menu/loaders/PhoneTileLoader;->mObserver:Landroid/support/v4/content/Loader$ForceLoadContentObserver;

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 54
    :cond_0
    return-void
.end method

.method protected unregisterObservers()V
    .locals 2

    .prologue
    .line 58
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/loaders/PhoneTileLoader;->mObserver:Landroid/support/v4/content/Loader$ForceLoadContentObserver;

    if-eqz v0, :cond_0

    .line 59
    invoke-virtual {p0}, Landroid/support/v4/content/Loader;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object v1, p0, Lcom/nokia/homescreen/apps_menu/loaders/PhoneTileLoader;->mObserver:Landroid/support/v4/content/Loader$ForceLoadContentObserver;

    invoke-virtual {v0, v1}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V

    .line 61
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/nokia/homescreen/apps_menu/loaders/PhoneTileLoader;->mObserver:Landroid/support/v4/content/Loader$ForceLoadContentObserver;

    .line 63
    :cond_0
    return-void
.end method
