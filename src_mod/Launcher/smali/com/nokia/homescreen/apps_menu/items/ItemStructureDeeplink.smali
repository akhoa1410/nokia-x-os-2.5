.class public Lcom/nokia/homescreen/apps_menu/items/ItemStructureDeeplink;
.super Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
.source "ItemStructureDeeplink.java"


# instance fields
.field public iconBmp:Landroid/graphics/Bitmap;

.field public iconRes:Landroid/content/Intent$ShortcutIconResource;

.field private mCellSize:I

.field public uri:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/content/Intent;Landroid/content/Intent;)V
    .locals 8
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "data"    # Landroid/content/Intent;
    .param p3, "launchIntent"    # Landroid/content/Intent;

    .prologue
    const/4 v7, 0x0

    .line 41
    const-string v5, "shortcut_packagename"

    invoke-virtual {p2, v5}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "android.intent.extra.shortcut.NAME"

    invoke-virtual {p2, v6}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {p0, v5, v6}, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 44
    const/4 v5, 0x3

    iput v5, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->type:I

    .line 45
    iput v7, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->system:I

    .line 46
    iput v7, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->parent:I

    .line 47
    invoke-static {p1}, Lcom/nokia/homescreen/apps_menu/HomeConfig;->getTileCellSize(Landroid/content/Context;)I

    move-result v5

    iput v5, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructureDeeplink;->mCellSize:I

    .line 48
    invoke-static {p1}, Lcom/nokia/homescreen/utils/Utils;->getDefaultBackgroundColor(Landroid/content/Context;)I

    move-result v5

    iput v5, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->color:I

    .line 50
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v3

    .line 52
    .local v3, "pm":Landroid/content/pm/PackageManager;
    if-eqz p3, :cond_0

    .line 53
    invoke-virtual {p3, v7}, Landroid/content/Intent;->toUri(I)Ljava/lang/String;

    move-result-object v5

    iput-object v5, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructureDeeplink;->uri:Ljava/lang/String;

    .line 54
    invoke-virtual {p3, v3, v7}, Landroid/content/Intent;->resolveActivityInfo(Landroid/content/pm/PackageManager;I)Landroid/content/pm/ActivityInfo;

    move-result-object v2

    .line 55
    .local v2, "info":Landroid/content/pm/ActivityInfo;
    if-eqz v2, :cond_0

    .line 56
    iget-object v5, v2, Landroid/content/pm/PackageItemInfo;->packageName:Ljava/lang/String;

    iput-object v5, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->source:Ljava/lang/String;

    .line 57
    iget-object v5, v2, Landroid/content/pm/PackageItemInfo;->name:Ljava/lang/String;

    iput-object v5, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->activity:Ljava/lang/String;

    .line 61
    .end local v2    # "info":Landroid/content/pm/ActivityInfo;
    :cond_0
    const-string v5, "android.intent.extra.shortcut.ICON"

    invoke-virtual {p2, v5}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v4

    .line 62
    .local v4, "rawBitmap":Landroid/os/Parcelable;
    if-eqz v4, :cond_2

    instance-of v5, v4, Landroid/graphics/Bitmap;

    if-eqz v5, :cond_2

    .line 63
    check-cast v4, Landroid/graphics/Bitmap;

    .end local v4    # "rawBitmap":Landroid/os/Parcelable;
    iput-object v4, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructureDeeplink;->iconBmp:Landroid/graphics/Bitmap;

    .line 75
    :cond_1
    :goto_0
    return-void

    .line 66
    .restart local v4    # "rawBitmap":Landroid/os/Parcelable;
    :cond_2
    const-string v5, "android.intent.extra.shortcut.ICON_RESOURCE"

    invoke-virtual {p2, v5}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v1

    .line 67
    .local v1, "extra":Landroid/os/Parcelable;
    if-eqz v1, :cond_1

    instance-of v5, v1, Landroid/content/Intent$ShortcutIconResource;

    if-eqz v5, :cond_1

    .line 69
    :try_start_0
    check-cast v1, Landroid/content/Intent$ShortcutIconResource;

    .end local v1    # "extra":Landroid/os/Parcelable;
    iput-object v1, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructureDeeplink;->iconRes:Landroid/content/Intent$ShortcutIconResource;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 70
    :catch_0
    move-exception v0

    .line 71
    .local v0, "e":Ljava/lang/Exception;
    const-string v5, "ItemStructureDeeplink"

    const-string v6, "Can\'t extract deeplink icon resource"

    invoke-static {v5, v6}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0
.end method

.method public constructor <init>(Landroid/database/Cursor;)V
    .locals 4
    .param p1, "dataset"    # Landroid/database/Cursor;

    .prologue
    .line 78
    invoke-direct {p0, p1}, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;-><init>(Landroid/database/Cursor;)V

    .line 80
    const-string v2, "uri"

    invoke-static {p1, v2}, Lcom/nokia/homescreen/utils/CursorHelper;->getString(Landroid/database/Cursor;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructureDeeplink;->uri:Ljava/lang/String;

    .line 82
    const-string v2, "icon_bitmap"

    invoke-static {p1, v2}, Lcom/nokia/homescreen/utils/CursorHelper;->getBlob(Landroid/database/Cursor;Ljava/lang/String;)[B

    move-result-object v1

    .line 83
    .local v1, "rawBitmap":[B
    if-eqz v1, :cond_0

    .line 85
    const/4 v2, 0x0

    :try_start_0
    array-length v3, v1

    invoke-static {v1, v2, v3}, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;

    move-result-object v2

    iput-object v2, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructureDeeplink;->iconBmp:Landroid/graphics/Bitmap;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 95
    :goto_0
    return-void

    .line 86
    :catch_0
    move-exception v0

    .line 87
    .local v0, "e":Ljava/lang/Exception;
    const-string v2, "ItemStructureDeeplink"

    const-string v3, "Can\'t decode shortcut icon"

    invoke-static {v2, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 91
    .end local v0    # "e":Ljava/lang/Exception;
    :cond_0
    new-instance v2, Landroid/content/Intent$ShortcutIconResource;

    invoke-direct {v2}, Landroid/content/Intent$ShortcutIconResource;-><init>()V

    iput-object v2, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructureDeeplink;->iconRes:Landroid/content/Intent$ShortcutIconResource;

    .line 92
    iget-object v2, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructureDeeplink;->iconRes:Landroid/content/Intent$ShortcutIconResource;

    const-string v3, "icon_package"

    invoke-static {p1, v3}, Lcom/nokia/homescreen/utils/CursorHelper;->getString(Landroid/database/Cursor;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, Landroid/content/Intent$ShortcutIconResource;->packageName:Ljava/lang/String;

    .line 93
    iget-object v2, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructureDeeplink;->iconRes:Landroid/content/Intent$ShortcutIconResource;

    const-string v3, "icon_resource"

    invoke-static {p1, v3}, Lcom/nokia/homescreen/utils/CursorHelper;->getString(Landroid/database/Cursor;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, Landroid/content/Intent$ShortcutIconResource;->resourceName:Ljava/lang/String;

    goto :goto_0
.end method


# virtual methods
.method public getLaunchIntent()Landroid/content/Intent;
    .locals 4

    .prologue
    .line 98
    iget-object v1, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructureDeeplink;->uri:Ljava/lang/String;

    if-eqz v1, :cond_0

    .line 100
    :try_start_0
    iget-object v1, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructureDeeplink;->uri:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-static {v1, v2}, Landroid/content/Intent;->parseUri(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object v0

    .line 101
    .local v0, "intent":Landroid/content/Intent;
    const/high16 v1, 0x10000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;
    :try_end_0
    .catch Ljava/net/URISyntaxException; {:try_start_0 .. :try_end_0} :catch_0

    .line 107
    .end local v0    # "intent":Landroid/content/Intent;
    :goto_0
    return-object v0

    .line 103
    :catch_0
    move-exception v1

    .line 106
    :cond_0
    const-string v1, "ItemStructureDeeplink"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Can\'t parse deeplink intent - "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructureDeeplink;->uri:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 107
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public validateInstance()Z
    .locals 3

    .prologue
    .line 111
    const/4 v0, 0x1

    .line 113
    .local v0, "ret":Z
    iget-object v1, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructureDeeplink;->uri:Ljava/lang/String;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->source:Ljava/lang/String;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructureDeeplink;->iconBmp:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructureDeeplink;->iconBmp:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    iget v2, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructureDeeplink;->mCellSize:I

    if-gt v1, v2, :cond_0

    iget-object v1, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructureDeeplink;->iconBmp:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    iget v2, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructureDeeplink;->mCellSize:I

    if-le v1, v2, :cond_1

    .line 117
    :cond_0
    const/4 v0, 0x0

    .line 120
    :cond_1
    return v0
.end method
