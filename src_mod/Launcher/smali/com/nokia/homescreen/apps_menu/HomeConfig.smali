.class public Lcom/nokia/homescreen/apps_menu/HomeConfig;
.super Ljava/lang/Object;
.source "HomeConfig.java"


# static fields
.field private static final CONTENT_URI:Landroid/net/Uri;

.field private static final UX_PROJECTION:[Ljava/lang/String;

.field private static final coreColorArgs:[Ljava/lang/String;

.field private static widgetList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Lcom/nokia/homescreen/apps_menu/items/ItemStructure;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .prologue
    const/4 v4, 0x2

    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 40
    new-array v0, v4, [Ljava/lang/String;

    const-string v1, "appl"

    aput-object v1, v0, v2

    const-string v1, "core_app"

    aput-object v1, v0, v3

    sput-object v0, Lcom/nokia/homescreen/apps_menu/HomeConfig;->coreColorArgs:[Ljava/lang/String;

    .line 44
    const/4 v0, 0x6

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "package_name"

    aput-object v1, v0, v2

    const-string v1, "class_name"

    aput-object v1, v0, v3

    const-string v1, "type"

    aput-object v1, v0, v4

    const/4 v1, 0x3

    const-string v2, "uxtype"

    aput-object v2, v0, v1

    const/4 v1, 0x4

    const-string v2, "bgcolor"

    aput-object v2, v0, v1

    const/4 v1, 0x5

    const-string v2, "uninstallable"

    aput-object v2, v0, v1

    sput-object v0, Lcom/nokia/homescreen/apps_menu/HomeConfig;->UX_PROJECTION:[Ljava/lang/String;

    .line 53
    const-string v0, "content://nokiavariantmanager/com.nokia.homescreen#comp_order"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Lcom/nokia/homescreen/apps_menu/HomeConfig;->CONTENT_URI:Landroid/net/Uri;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .prologue
    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static clearWidgetList()V
    .locals 1

    .prologue
    .line 153
    const/4 v0, 0x0

    sput-object v0, Lcom/nokia/homescreen/apps_menu/HomeConfig;->widgetList:Ljava/util/ArrayList;

    .line 154
    return-void
.end method

.method private static createDeeplinkItem(Landroid/content/Context;Lcom/nokia/homescreen/apps_menu/items/ItemStructure;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/nokia/homescreen/apps_menu/items/ItemStructureDeeplink;
    .locals 5
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "item"    # Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    .param p2, "action"    # Ljava/lang/String;
    .param p3, "uri"    # Ljava/lang/String;
    .param p4, "iconPath"    # Ljava/lang/String;
    .param p5, "name"    # Ljava/lang/String;

    .prologue
    .line 249
    new-instance v2, Landroid/content/Intent;

    invoke-direct {v2}, Landroid/content/Intent;-><init>()V

    .line 250
    .local v2, "dlIntent":Landroid/content/Intent;
    invoke-virtual {v2, p2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 251
    invoke-static {p3}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 253
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 254
    .local v0, "addIntent":Landroid/content/Intent;
    const-string v4, "android.intent.extra.shortcut.INTENT"

    invoke-virtual {v0, v4, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 255
    const-string v4, "android.intent.extra.shortcut.NAME"

    invoke-virtual {v0, v4, p5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 256
    invoke-static {p4}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 257
    .local v1, "bitmap":Landroid/graphics/Bitmap;
    const-string v4, "android.intent.extra.shortcut.ICON"

    invoke-virtual {v0, v4, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 259
    new-instance v3, Lcom/nokia/homescreen/apps_menu/items/ItemStructureDeeplink;

    invoke-direct {v3, p0, v0, v2}, Lcom/nokia/homescreen/apps_menu/items/ItemStructureDeeplink;-><init>(Landroid/content/Context;Landroid/content/Intent;Landroid/content/Intent;)V

    .line 260
    .local v3, "dlItem":Lcom/nokia/homescreen/apps_menu/items/ItemStructureDeeplink;
    iget v4, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->width:I

    iput v4, v3, Lcom/nokia/homescreen/apps_menu/items/ItemStructureDeeplink;->width:I

    .line 261
    iget v4, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->height:I

    iput v4, v3, Lcom/nokia/homescreen/apps_menu/items/ItemStructureDeeplink;->height:I

    .line 262
    iget v4, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->row:I

    iput v4, v3, Lcom/nokia/homescreen/apps_menu/items/ItemStructureDeeplink;->row:I

    .line 263
    iget v4, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posX:I

    iput v4, v3, Lcom/nokia/homescreen/apps_menu/items/ItemStructureDeeplink;->posX:I

    .line 264
    iget v4, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posY:I

    iput v4, v3, Lcom/nokia/homescreen/apps_menu/items/ItemStructureDeeplink;->posY:I

    .line 265
    iget v4, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->color:I

    if-eqz v4, :cond_0

    .line 266
    iget v4, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->color:I

    iput v4, v3, Lcom/nokia/homescreen/apps_menu/items/ItemStructureDeeplink;->color:I

    .line 269
    :cond_0
    return-object v3
.end method

.method public static customizationComplete(Landroid/content/Context;)V
    .locals 1
    .param p0, "context"    # Landroid/content/Context;

    .prologue
    .line 157
    const/4 v0, 0x4

    invoke-static {p0, v0}, Lcom/nokia/homescreen/utils/HomescreenSettings;->SetHomeCustomizationState(Landroid/content/Context;I)V

    .line 159
    const/4 v0, 0x0

    sput-object v0, Lcom/nokia/homescreen/apps_menu/HomeConfig;->widgetList:Ljava/util/ArrayList;

    .line 160
    return-void
.end method

.method public static getHomeItems(Landroid/content/Context;)Ljava/util/ArrayList;
    .locals 14
    .param p0, "context"    # Landroid/content/Context;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/ArrayList",
            "<",
            "Lcom/nokia/homescreen/apps_menu/items/ItemStructure;",
            ">;"
        }
    .end annotation

    .prologue
    const/4 v13, 0x1

    const/4 v2, 0x0

    const/4 v12, 0x0

    .line 72
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 73
    .local v8, "homeContent":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/nokia/homescreen/apps_menu/items/ItemStructure;>;"
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    sput-object v1, Lcom/nokia/homescreen/apps_menu/HomeConfig;->widgetList:Ljava/util/ArrayList;

    .line 75
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 78
    .local v0, "cr":Landroid/content/ContentResolver;
    sget-object v1, Lcom/nokia/homescreen/apps_menu/HomeConfig;->CONTENT_URI:Landroid/net/Uri;

    move-object v3, v2

    move-object v4, v2

    move-object v5, v2

    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v7

    .line 81
    .local v7, "cursor":Landroid/database/Cursor;
    :cond_0
    :goto_0
    invoke-interface {v7}, Landroid/database/Cursor;->moveToNext()Z

    move-result v1

    if-eqz v1, :cond_6

    .line 82
    new-instance v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    const-string v1, ""

    invoke-direct {v2, v1}, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;-><init>(Ljava/lang/String;)V

    .line 83
    .local v2, "item":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    const-string v1, "package_name"

    invoke-static {v7, v1}, Lcom/nokia/homescreen/utils/CursorHelper;->getString(Landroid/database/Cursor;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->source:Ljava/lang/String;

    .line 84
    const-string v1, "class_name"

    invoke-static {v7, v1}, Lcom/nokia/homescreen/utils/CursorHelper;->getString(Landroid/database/Cursor;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->activity:Ljava/lang/String;

    .line 85
    iget-object v1, v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->source:Ljava/lang/String;

    if-eqz v1, :cond_5

    iget-object v1, v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->activity:Ljava/lang/String;

    if-eqz v1, :cond_5

    .line 88
    const-string v1, "collection"

    invoke-static {v7, v1, v12}, Lcom/nokia/homescreen/apps_menu/HomeConfig;->readIntValue(Landroid/database/Cursor;Ljava/lang/String;I)I

    move-result v1

    iput v1, v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->row:I

    .line 89
    const-string v1, "height"

    invoke-static {v7, v1, v13}, Lcom/nokia/homescreen/apps_menu/HomeConfig;->readIntValue(Landroid/database/Cursor;Ljava/lang/String;I)I

    move-result v1

    iput v1, v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->height:I

    .line 90
    const-string v1, "width"

    invoke-static {v7, v1, v13}, Lcom/nokia/homescreen/apps_menu/HomeConfig;->readIntValue(Landroid/database/Cursor;Ljava/lang/String;I)I

    move-result v1

    iput v1, v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->width:I

    .line 91
    const-string v1, "column"

    invoke-static {v7, v1, v12}, Lcom/nokia/homescreen/apps_menu/HomeConfig;->readIntValue(Landroid/database/Cursor;Ljava/lang/String;I)I

    move-result v1

    iput v1, v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posX:I

    .line 92
    const-string v1, "row"

    invoke-static {v7, v1, v12}, Lcom/nokia/homescreen/apps_menu/HomeConfig;->readIntValue(Landroid/database/Cursor;Ljava/lang/String;I)I

    move-result v1

    iput v1, v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posY:I

    .line 93
    const-string v1, "bgcolor"

    invoke-static {v7, v1, v12}, Lcom/nokia/homescreen/apps_menu/HomeConfig;->readIntValue(Landroid/database/Cursor;Ljava/lang/String;I)I

    move-result v1

    iput v1, v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->color:I

    .line 94
    iget v1, v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->system:I

    invoke-static {v7, v1}, Lcom/nokia/homescreen/apps_menu/HomeConfig;->readUiOptions(Landroid/database/Cursor;I)I

    move-result v1

    iput v1, v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->system:I

    .line 96
    const-string v1, "type"

    invoke-static {v7, v1}, Lcom/nokia/homescreen/utils/CursorHelper;->getString(Landroid/database/Cursor;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 97
    .local v9, "type":Ljava/lang/String;
    const-string v1, "widget"

    invoke-virtual {v1, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 98
    const/4 v1, -0x1

    iget v10, v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->row:I

    if-eq v1, v10, :cond_0

    .line 100
    const/4 v1, 0x2

    iput v1, v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->type:I

    .line 101
    sget-object v1, Lcom/nokia/homescreen/apps_menu/HomeConfig;->widgetList:Ljava/util/ArrayList;

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 124
    :cond_1
    :goto_1
    invoke-virtual {v8, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 107
    :cond_2
    const-string v1, "appl"

    invoke-virtual {v1, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 108
    iput v13, v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->type:I

    .line 110
    const-string v1, "folder_name"

    invoke-static {v7, v1}, Lcom/nokia/homescreen/utils/CursorHelper;->getString(Landroid/database/Cursor;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->name:Ljava/lang/String;

    goto :goto_1

    .line 111
    :cond_3
    const-string v1, "weblink"

    invoke-virtual {v1, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 112
    const-string v1, "weblink_action"

    invoke-static {v7, v1}, Lcom/nokia/homescreen/utils/CursorHelper;->getString(Landroid/database/Cursor;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 113
    .local v3, "action":Ljava/lang/String;
    const-string v1, "weblink_uri"

    invoke-static {v7, v1}, Lcom/nokia/homescreen/utils/CursorHelper;->getString(Landroid/database/Cursor;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 114
    .local v4, "uri":Ljava/lang/String;
    const-string v1, "weblink_icon"

    invoke-static {v7, v1}, Lcom/nokia/homescreen/utils/CursorHelper;->getString(Landroid/database/Cursor;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/nokia/variantsettings/VariantSettings;->convertToAbsolutePath(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 116
    .local v5, "iconPath":Ljava/lang/String;
    const-string v1, "weblink_dispname"

    invoke-static {v7, v1}, Lcom/nokia/homescreen/utils/CursorHelper;->getString(Landroid/database/Cursor;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .local v6, "name":Ljava/lang/String;
    move-object v1, p0

    .line 117
    invoke-static/range {v1 .. v6}, Lcom/nokia/homescreen/apps_menu/HomeConfig;->createDeeplinkItem(Landroid/content/Context;Lcom/nokia/homescreen/apps_menu/items/ItemStructure;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/nokia/homescreen/apps_menu/items/ItemStructureDeeplink;

    move-result-object v2

    .line 118
    goto :goto_1

    .end local v3    # "action":Ljava/lang/String;
    .end local v4    # "uri":Ljava/lang/String;
    .end local v5    # "iconPath":Ljava/lang/String;
    .end local v6    # "name":Ljava/lang/String;
    :cond_4
    const-string v1, "folder"

    invoke-virtual {v1, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 119
    const/4 v1, 0x5

    iput v1, v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->type:I

    .line 121
    const-string v1, "folder_name"

    invoke-static {v7, v1}, Lcom/nokia/homescreen/utils/CursorHelper;->getString(Landroid/database/Cursor;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->name:Ljava/lang/String;

    goto :goto_1

    .line 126
    .end local v9    # "type":Ljava/lang/String;
    :cond_5
    const-string v1, "HomeConfig"

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "Error, malformed data row! src="

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    iget-object v11, v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->source:Ljava/lang/String;

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, ", act="

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    iget-object v11, v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->activity:Ljava/lang/String;

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v1, v10}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_0

    .line 130
    .end local v2    # "item":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    :cond_6
    invoke-interface {v7}, Landroid/database/Cursor;->close()V

    .line 132
    return-object v8
.end method

.method public static getWidgetToInstall(Landroid/content/Context;)Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    .locals 3
    .param p0, "context"    # Landroid/content/Context;

    .prologue
    .line 138
    const/4 v0, 0x0

    .line 140
    .local v0, "widget":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    sget-object v1, Lcom/nokia/homescreen/apps_menu/HomeConfig;->widgetList:Ljava/util/ArrayList;

    if-nez v1, :cond_0

    .line 141
    invoke-static {p0}, Lcom/nokia/homescreen/apps_menu/HomeConfig;->getHomeItems(Landroid/content/Context;)Ljava/util/ArrayList;

    .line 144
    :cond_0
    sget-object v1, Lcom/nokia/homescreen/apps_menu/HomeConfig;->widgetList:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lez v1, :cond_1

    .line 145
    sget-object v1, Lcom/nokia/homescreen/apps_menu/HomeConfig;->widgetList:Ljava/util/ArrayList;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object v0

    .end local v0    # "widget":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    check-cast v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    .line 148
    .restart local v0    # "widget":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    :cond_1
    return-object v0
.end method

.method public static readAppUiOptions(Landroid/content/Context;Ljava/lang/String;)I
    .locals 10
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "pkgName"    # Ljava/lang/String;

    .prologue
    .line 188
    const/4 v8, -0x1

    .line 189
    .local v8, "uiOptions":I
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 191
    .local v0, "cr":Landroid/content/ContentResolver;
    const/4 v6, 0x0

    .line 194
    .local v6, "cursor":Landroid/database/Cursor;
    :try_start_0
    sget-object v1, Lcom/nokia/homescreen/apps_menu/HomeConfig;->CONTENT_URI:Landroid/net/Uri;

    sget-object v2, Lcom/nokia/homescreen/apps_menu/HomeConfig;->UX_PROJECTION:[Ljava/lang/String;

    const-string v3, "package_name=? AND type=?"

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/String;

    const/4 v5, 0x0

    aput-object p1, v4, v5

    const/4 v5, 0x1

    const-string v9, "appl"

    aput-object v9, v4, v5

    const/4 v5, 0x0

    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v6

    .line 197
    invoke-interface {v6}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 198
    const/4 v1, 0x0

    invoke-static {v6, v1}, Lcom/nokia/homescreen/apps_menu/HomeConfig;->readUiOptions(Landroid/database/Cursor;I)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-result v8

    .line 203
    :cond_0
    if-eqz v6, :cond_1

    .line 204
    invoke-interface {v6}, Landroid/database/Cursor;->close()V

    .line 208
    :cond_1
    :goto_0
    return v8

    .line 200
    :catch_0
    move-exception v7

    .line 201
    .local v7, "e":Ljava/lang/Exception;
    :try_start_1
    const-string v1, "HomeConfig"

    const-string v2, "Error reading apps"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 203
    if-eqz v6, :cond_1

    .line 204
    invoke-interface {v6}, Landroid/database/Cursor;->close()V

    goto :goto_0

    .line 203
    .end local v7    # "e":Ljava/lang/Exception;
    :catchall_0
    move-exception v1

    if-eqz v6, :cond_2

    .line 204
    invoke-interface {v6}, Landroid/database/Cursor;->close()V

    :cond_2
    throw v1
.end method

.method public static readCoreAppColors(Landroid/content/Context;Ljava/util/HashMap;)V
    .locals 12
    .param p0, "context"    # Landroid/content/Context;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/HashMap",
            "<",
            "Landroid/content/ComponentName;",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 163
    .local p1, "baseUxApps":Ljava/util/HashMap;, "Ljava/util/HashMap<Landroid/content/ComponentName;Ljava/lang/Integer;>;"
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 165
    .local v0, "cr":Landroid/content/ContentResolver;
    invoke-virtual {p1}, Ljava/util/HashMap;->clear()V

    .line 166
    const/4 v9, 0x0

    .line 169
    .local v9, "cursor":Landroid/database/Cursor;
    :try_start_0
    sget-object v1, Lcom/nokia/homescreen/apps_menu/HomeConfig;->CONTENT_URI:Landroid/net/Uri;

    sget-object v2, Lcom/nokia/homescreen/apps_menu/HomeConfig;->UX_PROJECTION:[Ljava/lang/String;

    const-string v3, "type=? AND uxtype=?"

    sget-object v4, Lcom/nokia/homescreen/apps_menu/HomeConfig;->coreColorArgs:[Ljava/lang/String;

    const/4 v5, 0x0

    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v9

    .line 171
    :goto_0
    invoke-interface {v9}, Landroid/database/Cursor;->moveToNext()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 172
    const-string v1, "package_name"

    invoke-static {v9, v1}, Lcom/nokia/homescreen/utils/CursorHelper;->getString(Landroid/database/Cursor;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 173
    .local v11, "source":Ljava/lang/String;
    const-string v1, "class_name"

    invoke-static {v9, v1}, Lcom/nokia/homescreen/utils/CursorHelper;->getString(Landroid/database/Cursor;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 174
    .local v6, "activity":Ljava/lang/String;
    const-string v1, "bgcolor"

    invoke-static {v9, v1}, Lcom/nokia/homescreen/utils/CursorHelper;->getInt(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v7

    .line 175
    .local v7, "bgColor":I
    new-instance v8, Landroid/content/ComponentName;

    invoke-direct {v8, v11, v6}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 176
    .local v8, "cn":Landroid/content/ComponentName;
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p1, v8, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 178
    .end local v6    # "activity":Ljava/lang/String;
    .end local v7    # "bgColor":I
    .end local v8    # "cn":Landroid/content/ComponentName;
    .end local v11    # "source":Ljava/lang/String;
    :catch_0
    move-exception v10

    .line 179
    .local v10, "e":Ljava/lang/Exception;
    :try_start_1
    const-string v1, "HomeConfig"

    const-string v2, "Error reading app colors"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 181
    if-eqz v9, :cond_0

    .line 182
    invoke-interface {v9}, Landroid/database/Cursor;->close()V

    .line 185
    .end local v10    # "e":Ljava/lang/Exception;
    :cond_0
    :goto_1
    return-void

    .line 181
    :cond_1
    if-eqz v9, :cond_0

    .line 182
    invoke-interface {v9}, Landroid/database/Cursor;->close()V

    goto :goto_1

    .line 181
    :catchall_0
    move-exception v1

    if-eqz v9, :cond_2

    .line 182
    invoke-interface {v9}, Landroid/database/Cursor;->close()V

    :cond_2
    throw v1
.end method

.method private static readIntValue(Landroid/database/Cursor;Ljava/lang/String;I)I
    .locals 1
    .param p0, "cursor"    # Landroid/database/Cursor;
    .param p1, "column"    # Ljava/lang/String;
    .param p2, "defaultValue"    # I

    .prologue
    .line 273
    invoke-static {p0, p1}, Lcom/nokia/homescreen/utils/CursorHelper;->getInt(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v0

    .line 274
    .local v0, "value":I
    if-nez v0, :cond_0

    .line 275
    move v0, p2

    .line 277
    :cond_0
    return v0
.end method

.method private static readUiOptions(Landroid/database/Cursor;I)I
    .locals 4
    .param p0, "cursor"    # Landroid/database/Cursor;
    .param p1, "initValue"    # I

    .prologue
    .line 281
    move v0, p1

    .line 283
    .local v0, "uiOptions":I
    const-string v3, "uxtype"

    invoke-static {p0, v3}, Lcom/nokia/homescreen/utils/CursorHelper;->getString(Landroid/database/Cursor;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 284
    .local v2, "uxtype":Ljava/lang/String;
    const-string v3, "core_app"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 285
    and-int/lit8 v0, v0, -0x3

    .line 290
    :cond_0
    :goto_0
    const-string v3, "uninstallable"

    invoke-static {p0, v3}, Lcom/nokia/homescreen/utils/CursorHelper;->getString(Landroid/database/Cursor;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 291
    .local v1, "uninstallOption":Ljava/lang/String;
    const-string v3, "true"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 292
    or-int/lit8 v0, v0, 0x1

    .line 297
    :goto_1
    return v0

    .line 286
    .end local v1    # "uninstallOption":Ljava/lang/String;
    :cond_1
    const-string v3, "pre_installed"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 287
    or-int/lit8 v0, v0, 0x2

    goto :goto_0

    .line 294
    .restart local v1    # "uninstallOption":Ljava/lang/String;
    :cond_2
    and-int/lit8 v0, v0, -0x2

    goto :goto_1
.end method

.method public static setVariantBackground(Landroid/content/Context;)V
    .locals 9
    .param p0, "context"    # Landroid/content/Context;

    .prologue
    .line 212
    const/4 v3, 0x0

    .line 215
    .local v3, "fileName":Ljava/lang/String;
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v6

    const-string v7, "com.nokia.homescreen"

    const-string v8, "homescreen-background"

    invoke-static {v6, v7, v8}, Lcom/nokia/variantsettings/VariantSettings;->getFile(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v3

    .line 222
    if-eqz v3, :cond_0

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_1

    .line 245
    :cond_0
    :goto_0
    return-void

    .line 217
    :catch_0
    move-exception v4

    .line 218
    .local v4, "nnfe":Landroid/content/pm/PackageManager$NameNotFoundException;
    const-string v6, "HomeConfig"

    const-string v7, "Variant configuration not found"

    invoke-static {v6, v7}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 225
    .end local v4    # "nnfe":Landroid/content/pm/PackageManager$NameNotFoundException;
    :cond_1
    const-string v6, "HomeConfig"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "handleVariantBackground(), fileName = "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 226
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 227
    .local v2, "fd":Ljava/io/File;
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v6

    if-eqz v6, :cond_3

    .line 228
    invoke-static {v3}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 229
    .local v0, "bm":Landroid/graphics/Bitmap;
    invoke-static {p0}, Landroid/app/WallpaperManager;->getInstance(Landroid/content/Context;)Landroid/app/WallpaperManager;

    move-result-object v5

    .line 231
    .local v5, "wallpaperMgr":Landroid/app/WallpaperManager;
    if-eqz v0, :cond_2

    invoke-virtual {v5}, Landroid/app/WallpaperManager;->peekDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v6

    if-nez v6, :cond_2

    .line 234
    :try_start_1
    invoke-virtual {v5, v0}, Landroid/app/WallpaperManager;->setBitmap(Landroid/graphics/Bitmap;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    .line 235
    :catch_1
    move-exception v1

    .line 236
    .local v1, "e":Ljava/io/IOException;
    invoke-virtual {v1}, Ljava/io/IOException;->printStackTrace()V

    .line 237
    const-string v6, "HomeConfig"

    const-string v7, "Unable to set system wallpaper bitmap"

    invoke-static {v6, v7}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 240
    .end local v1    # "e":Ljava/io/IOException;
    :cond_2
    const-string v6, "HomeConfig"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Variant config gave background image file that couldn\'t be loaded : "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 243
    .end local v0    # "bm":Landroid/graphics/Bitmap;
    .end local v5    # "wallpaperMgr":Landroid/app/WallpaperManager;
    :cond_3
    const-string v6, "HomeConfig"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Variant config gave background image file that couldn\'t be found : "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0
.end method

.method public static getGridColumns(Landroid/content/Context;)I
    .locals 4
    .param p0, "context"    # Landroid/content/Context;

    .prologue
    const/4 v1, 0x4

    const/4 v2, 0x6

    if-nez p0, :cond_0

    :goto_0
    return v1

    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v3, "nokia_home_grid_columns"

    invoke-static {v0, v3, v1}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    if-ne v0, v2, :cond_1

    move v1, v2

    goto :goto_0

    :cond_1
    goto :goto_0
.end method

.method public static getGridMenuMargin(Landroid/content/Context;)I
    .locals 4
    .param p0, "context"    # Landroid/content/Context;

    .prologue
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-static {p0}, Lcom/nokia/homescreen/apps_menu/HomeConfig;->getGridColumns(Landroid/content/Context;)I

    move-result v1

    const/4 v2, 0x6

    if-ne v1, v2, :cond_1

    const v1, 0x7f07000d

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    mul-int/lit8 v1, v1, 0x2

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->widthPixels:I

    sub-int/2addr v3, v1

    invoke-static {p0}, Lcom/nokia/homescreen/apps_menu/HomeConfig;->getTileCellSize(Landroid/content/Context;)I

    move-result v1

    mul-int/lit8 v1, v1, 0x6

    sub-int/2addr v3, v1

    div-int/lit8 v1, v3, 0x2

    if-gez v1, :cond_0

    const/4 v1, 0x0

    :cond_0
    :goto_0
    return v1

    :cond_1
    const v1, 0x7f07001c

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    goto :goto_0
.end method

.method public static getTileCellSize(Landroid/content/Context;)I
    .locals 5
    .param p0, "context"    # Landroid/content/Context;

    .prologue
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-static {p0}, Lcom/nokia/homescreen/apps_menu/HomeConfig;->getGridColumns(Landroid/content/Context;)I

    move-result v1

    const/4 v2, 0x6

    if-ne v1, v2, :cond_0

    const v1, 0x7f07000d

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    mul-int/lit8 v1, v1, 0x2

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->widthPixels:I

    sub-int/2addr v3, v1

    const v4, 0x7f07001b

    invoke-virtual {v0, v4}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    div-int/lit8 v1, v3, 0x6

    if-lez v1, :cond_0

    :goto_0
    return v1

    :cond_0
    const v1, 0x7f07001e

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    goto :goto_0
.end method

.method public static getTileHalfGap(Landroid/content/Context;)I
    .locals 3
    .param p0, "context"    # Landroid/content/Context;

    .prologue
    invoke-static {p0}, Lcom/nokia/homescreen/apps_menu/HomeConfig;->getGridColumns(Landroid/content/Context;)I

    move-result v0

    const/4 v1, 0x6

    if-ne v0, v1, :cond_1

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    const/high16 v1, 0x3fa00000    # 1.25f

    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    const/4 v1, 0x1

    if-ge v0, v1, :cond_0

    move v0, v1

    :cond_0
    :goto_0
    return v0

    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method
