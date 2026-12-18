.class public Lcom/nokia/homescreen/apps_menu/loaders/EmailTileLoader;
.super Lcom/nokia/homescreen/utils/BaseLoaderTemplate;
.source "EmailTileLoader.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/nokia/homescreen/utils/BaseLoaderTemplate",
        "<",
        "Ljava/lang/Integer;",
        ">;"
    }
.end annotation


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
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    .line 28
    invoke-direct {p0, p1}, Lcom/nokia/homescreen/utils/BaseLoaderTemplate;-><init>(Landroid/content/Context;)V

    .line 29
    return-void
.end method


# virtual methods
.method public loadInBackground()Ljava/lang/Integer;
    .locals 9

    .prologue
    const/4 v8, 0x0

    .line 33
    invoke-virtual {p0}, Landroid/support/v4/content/Loader;->getContext()Landroid/content/Context;

    move-result-object v2

    .line 34
    .local v2, "context":Landroid/content/Context;
    const/4 v3, 0x0

    .line 35
    .local v3, "result":I
    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    const-string v5, "lastAccountUsed"

    const-wide/16 v6, -0x1

    invoke-static {v4, v5, v6, v7}, Landroid/provider/Settings$System;->getLong(Landroid/content/ContentResolver;Ljava/lang/String;J)J

    move-result-wide v0

    .line 37
    .local v0, "accountId":J
    const-wide/high16 v4, 0x1000000000000000L

    cmp-long v4, v0, v4

    if-nez v4, :cond_0

    .line 38
    invoke-static {v2, v8}, Lcom/android/emailcommon/provider/Mailbox;->getUnreadCountByMailboxType(Landroid/content/Context;I)I

    move-result v3

    .line 46
    :goto_0
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    return-object v4

    .line 40
    :cond_0
    invoke-static {v2, v0, v1}, Lcom/android/emailcommon/provider/Account;->isValidId(Landroid/content/Context;J)Z

    move-result v4

    if-nez v4, :cond_1

    .line 41
    invoke-static {v2}, Lcom/android/emailcommon/provider/Account;->getDefaultAccountId(Landroid/content/Context;)J

    move-result-wide v0

    .line 43
    :cond_1
    invoke-static {v2, v0, v1, v8}, Lcom/android/emailcommon/provider/Mailbox;->getUnreadCountByAccountAndMailboxType(Landroid/content/Context;JI)I

    move-result v3

    goto :goto_0
.end method

.method public bridge synthetic loadInBackground()Ljava/lang/Object;
    .locals 1

    .prologue
    .line 22
    invoke-virtual {p0}, Lcom/nokia/homescreen/apps_menu/loaders/EmailTileLoader;->loadInBackground()Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method protected registerObservers()V
    .locals 4

    .prologue
    const/4 v3, 0x1

    .line 51
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/loaders/EmailTileLoader;->mObserver:Landroid/support/v4/content/Loader$ForceLoadContentObserver;

    if-nez v0, :cond_0

    .line 52
    new-instance v0, Landroid/support/v4/content/Loader$ForceLoadContentObserver;

    invoke-direct {v0, p0}, Landroid/support/v4/content/Loader$ForceLoadContentObserver;-><init>(Landroid/support/v4/content/Loader;)V

    iput-object v0, p0, Lcom/nokia/homescreen/apps_menu/loaders/EmailTileLoader;->mObserver:Landroid/support/v4/content/Loader$ForceLoadContentObserver;

    .line 53
    invoke-virtual {p0}, Landroid/support/v4/content/Loader;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    sget-object v1, Lcom/android/emailcommon/provider/EmailContent;->CONTENT_URI:Landroid/net/Uri;

    iget-object v2, p0, Lcom/nokia/homescreen/apps_menu/loaders/EmailTileLoader;->mObserver:Landroid/support/v4/content/Loader$ForceLoadContentObserver;

    invoke-virtual {v0, v1, v3, v2}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 55
    invoke-virtual {p0}, Landroid/support/v4/content/Loader;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "lastAccountUsed"

    invoke-static {v1}, Landroid/provider/Settings$System;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    iget-object v2, p0, Lcom/nokia/homescreen/apps_menu/loaders/EmailTileLoader;->mObserver:Landroid/support/v4/content/Loader$ForceLoadContentObserver;

    invoke-virtual {v0, v1, v3, v2}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 58
    :cond_0
    return-void
.end method

.method protected unregisterObservers()V
    .locals 2

    .prologue
    .line 62
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/loaders/EmailTileLoader;->mObserver:Landroid/support/v4/content/Loader$ForceLoadContentObserver;

    if-eqz v0, :cond_0

    .line 63
    invoke-virtual {p0}, Landroid/support/v4/content/Loader;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object v1, p0, Lcom/nokia/homescreen/apps_menu/loaders/EmailTileLoader;->mObserver:Landroid/support/v4/content/Loader$ForceLoadContentObserver;

    invoke-virtual {v0, v1}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V

    .line 65
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/nokia/homescreen/apps_menu/loaders/EmailTileLoader;->mObserver:Landroid/support/v4/content/Loader$ForceLoadContentObserver;

    .line 67
    :cond_0
    return-void
.end method
