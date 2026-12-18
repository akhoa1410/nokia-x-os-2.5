.class public Lcom/nokia/homescreen/widgets/WidgetsManager;
.super Ljava/lang/Object;
.source "WidgetsManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/nokia/homescreen/widgets/WidgetsManager$1;,
        Lcom/nokia/homescreen/widgets/WidgetsManager$WidgetProperties;
    }
.end annotation


# static fields
.field private static mAppWidgetHost:Lcom/nokia/homescreen/widgets/LauncherAppWidgetHost;

.field private static mContext:Landroid/content/Context;

.field private static volatile mPending:Lcom/nokia/homescreen/widgets/WidgetsManager$WidgetProperties;


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 247
    return-void
.end method

.method public static createWidgetHost(Landroid/content/Context;Lcom/nokia/homescreen/apps_menu/FolderView;)V
    .locals 3
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "menuGrid"    # Lcom/nokia/homescreen/apps_menu/FolderView;

    .prologue
    .line 42
    sput-object p0, Lcom/nokia/homescreen/widgets/WidgetsManager;->mContext:Landroid/content/Context;

    .line 44
    new-instance v0, Lcom/nokia/homescreen/widgets/LauncherAppWidgetHost;

    sget-object v1, Lcom/nokia/homescreen/widgets/WidgetsManager;->mContext:Landroid/content/Context;

    const v2, 0xf4240

    invoke-direct {v0, v1, v2, p1}, Lcom/nokia/homescreen/widgets/LauncherAppWidgetHost;-><init>(Landroid/content/Context;ILcom/nokia/homescreen/apps_menu/FolderView;)V

    sput-object v0, Lcom/nokia/homescreen/widgets/WidgetsManager;->mAppWidgetHost:Lcom/nokia/homescreen/widgets/LauncherAppWidgetHost;

    .line 45
    invoke-static {}, Lcom/nokia/homescreen/widgets/WidgetsManager;->installPendingWidget()V

    .line 46
    return-void
.end method

.method public static findProvider(Ljava/lang/String;Ljava/lang/String;Landroid/content/Context;)Landroid/appwidget/AppWidgetProviderInfo;
    .locals 6
    .param p0, "pckg"    # Ljava/lang/String;
    .param p1, "activity"    # Ljava/lang/String;
    .param p2, "context"    # Landroid/content/Context;

    .prologue
    .line 214
    invoke-static {p2}, Landroid/appwidget/AppWidgetManager;->getInstance(Landroid/content/Context;)Landroid/appwidget/AppWidgetManager;

    move-result-object v5

    invoke-virtual {v5}, Landroid/appwidget/AppWidgetManager;->getInstalledProviders()Ljava/util/List;

    move-result-object v3

    .line 216
    .local v3, "mProviders":Ljava/util/List;, "Ljava/util/List<Landroid/appwidget/AppWidgetProviderInfo;>;"
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .local v1, "i$":Ljava/util/Iterator;
    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/appwidget/AppWidgetProviderInfo;

    .line 217
    .local v2, "info":Landroid/appwidget/AppWidgetProviderInfo;
    iget-object v5, v2, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    invoke-virtual {v5}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v4

    .line 218
    .local v4, "packageName":Ljava/lang/String;
    iget-object v5, v2, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    invoke-virtual {v5}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object v0

    .line 220
    .local v0, "className":Ljava/lang/String;
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    invoke-virtual {v4, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 224
    .end local v0    # "className":Ljava/lang/String;
    .end local v2    # "info":Landroid/appwidget/AppWidgetProviderInfo;
    .end local v4    # "packageName":Ljava/lang/String;
    :goto_0
    return-object v2

    :cond_1
    const/4 v2, 0x0

    goto :goto_0
.end method

.method public static getView(Landroid/content/Context;I)Lcom/nokia/homescreen/widgets/LauncherAppWidgetHostView;
    .locals 4
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "widgetId"    # I

    .prologue
    .line 199
    const/4 v2, 0x0

    .line 201
    .local v2, "view":Lcom/nokia/homescreen/widgets/LauncherAppWidgetHostView;
    invoke-static {p0}, Landroid/appwidget/AppWidgetManager;->getInstance(Landroid/content/Context;)Landroid/appwidget/AppWidgetManager;

    move-result-object v1

    .line 202
    .local v1, "sys":Landroid/appwidget/AppWidgetManager;
    invoke-virtual {v1, p1}, Landroid/appwidget/AppWidgetManager;->getAppWidgetInfo(I)Landroid/appwidget/AppWidgetProviderInfo;

    move-result-object v0

    .line 204
    .local v0, "provider":Landroid/appwidget/AppWidgetProviderInfo;
    if-eqz v0, :cond_0

    .line 205
    sget-object v3, Lcom/nokia/homescreen/widgets/WidgetsManager;->mAppWidgetHost:Lcom/nokia/homescreen/widgets/LauncherAppWidgetHost;

    invoke-virtual {v3, p0, p1, v0}, Landroid/appwidget/AppWidgetHost;->createView(Landroid/content/Context;ILandroid/appwidget/AppWidgetProviderInfo;)Landroid/appwidget/AppWidgetHostView;

    move-result-object v2

    .end local v2    # "view":Lcom/nokia/homescreen/widgets/LauncherAppWidgetHostView;
    check-cast v2, Lcom/nokia/homescreen/widgets/LauncherAppWidgetHostView;

    .line 206
    .restart local v2    # "view":Lcom/nokia/homescreen/widgets/LauncherAppWidgetHostView;
    invoke-virtual {v2, p1, v0}, Lcom/nokia/homescreen/widgets/LauncherAppWidgetHostView;->setAppWidget(ILandroid/appwidget/AppWidgetProviderInfo;)V

    .line 209
    :cond_0
    return-object v2
.end method

.method public static declared-synchronized installPendingWidget()V
    .locals 5

    .prologue
    .line 73
    const-class v2, Lcom/nokia/homescreen/widgets/WidgetsManager;

    monitor-enter v2

    :try_start_0
    sget-object v1, Lcom/nokia/homescreen/widgets/WidgetsManager;->mAppWidgetHost:Lcom/nokia/homescreen/widgets/LauncherAppWidgetHost;

    if-eqz v1, :cond_1

    .line 74
    sget-object v1, Lcom/nokia/homescreen/widgets/WidgetsManager;->mContext:Landroid/content/Context;

    invoke-static {v1}, Lcom/nokia/homescreen/utils/HomescreenSettings;->GetHomeCustomizationState(Landroid/content/Context;)I

    move-result v0

    .line 76
    .local v0, "state":I
    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    const/4 v1, 0x3

    if-ne v0, v1, :cond_1

    .line 78
    :cond_0
    sget-object v1, Lcom/nokia/homescreen/widgets/WidgetsManager;->mContext:Landroid/content/Context;

    invoke-static {v1}, Landroid/support/v4/content/LocalBroadcastManager;->getInstance(Landroid/content/Context;)Landroid/support/v4/content/LocalBroadcastManager;

    move-result-object v1

    new-instance v3, Landroid/content/Intent;

    const-string v4, "com.nokia.homescreen.intent.PENDING_WIDGET_INSTALL"

    invoke-direct {v3, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v3}, Landroid/support/v4/content/LocalBroadcastManager;->sendBroadcast(Landroid/content/Intent;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 81
    :cond_1
    monitor-exit v2

    return-void

    .line 73
    :catchall_0
    move-exception v1

    monitor-exit v2

    throw v1
.end method

.method public static releaseResources()V
    .locals 1

    .prologue
    .line 57
    invoke-static {}, Lcom/nokia/homescreen/widgets/WidgetsManager;->stopAllWidgets()V

    .line 58
    const/4 v0, 0x0

    sput-object v0, Lcom/nokia/homescreen/widgets/WidgetsManager;->mAppWidgetHost:Lcom/nokia/homescreen/widgets/LauncherAppWidgetHost;

    .line 59
    return-void
.end method

.method public static removeHostResources(Landroid/content/Context;)V
    .locals 2
    .param p0, "context"    # Landroid/content/Context;

    .prologue
    .line 63
    sget-object v1, Lcom/nokia/homescreen/widgets/WidgetsManager;->mAppWidgetHost:Lcom/nokia/homescreen/widgets/LauncherAppWidgetHost;

    if-nez v1, :cond_0

    .line 64
    new-instance v0, Landroid/appwidget/AppWidgetHost;

    const v1, 0xf4240

    invoke-direct {v0, p0, v1}, Landroid/appwidget/AppWidgetHost;-><init>(Landroid/content/Context;I)V

    .line 65
    .local v0, "awh":Landroid/appwidget/AppWidgetHost;
    invoke-virtual {v0}, Landroid/appwidget/AppWidgetHost;->deleteHost()V

    .line 69
    .end local v0    # "awh":Landroid/appwidget/AppWidgetHost;
    :goto_0
    return-void

    .line 67
    :cond_0
    sget-object v1, Lcom/nokia/homescreen/widgets/WidgetsManager;->mAppWidgetHost:Lcom/nokia/homescreen/widgets/LauncherAppWidgetHost;

    invoke-virtual {v1}, Landroid/appwidget/AppWidgetHost;->deleteHost()V

    goto :goto_0
.end method

.method public static removeWidget(I)Z
    .locals 1
    .param p0, "widgetId"    # I

    .prologue
    .line 240
    sget-object v0, Lcom/nokia/homescreen/widgets/WidgetsManager;->mAppWidgetHost:Lcom/nokia/homescreen/widgets/LauncherAppWidgetHost;

    if-eqz v0, :cond_0

    .line 241
    sget-object v0, Lcom/nokia/homescreen/widgets/WidgetsManager;->mAppWidgetHost:Lcom/nokia/homescreen/widgets/LauncherAppWidgetHost;

    invoke-virtual {v0, p0}, Landroid/appwidget/AppWidgetHost;->deleteAppWidgetId(I)V

    .line 242
    const/4 v0, 0x1

    .line 244
    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static resumeAllWidgets()V
    .locals 1

    .prologue
    .line 49
    sget-object v0, Lcom/nokia/homescreen/widgets/WidgetsManager;->mAppWidgetHost:Lcom/nokia/homescreen/widgets/LauncherAppWidgetHost;

    invoke-virtual {v0}, Landroid/appwidget/AppWidgetHost;->startListening()V

    .line 50
    return-void
.end method

.method private startInstallSequence(Landroid/appwidget/AppWidgetProviderInfo;Z)V
    .locals 2
    .param p1, "provider"    # Landroid/appwidget/AppWidgetProviderInfo;
    .param p2, "useOverride"    # Z

    .prologue
    .line 113
    sget-object v0, Lcom/nokia/homescreen/widgets/WidgetsManager;->mPending:Lcom/nokia/homescreen/widgets/WidgetsManager$WidgetProperties;

    sget-object v1, Lcom/nokia/homescreen/widgets/WidgetsManager;->mAppWidgetHost:Lcom/nokia/homescreen/widgets/LauncherAppWidgetHost;

    invoke-virtual {v1}, Landroid/appwidget/AppWidgetHost;->allocateAppWidgetId()I

    move-result v1

    iput v1, v0, Lcom/nokia/homescreen/widgets/WidgetsManager$WidgetProperties;->widgetId:I

    .line 114
    sget-object v0, Lcom/nokia/homescreen/widgets/WidgetsManager;->mPending:Lcom/nokia/homescreen/widgets/WidgetsManager$WidgetProperties;

    iput-object p1, v0, Lcom/nokia/homescreen/widgets/WidgetsManager$WidgetProperties;->provider:Landroid/appwidget/AppWidgetProviderInfo;

    .line 115
    sget-object v0, Lcom/nokia/homescreen/widgets/WidgetsManager;->mPending:Lcom/nokia/homescreen/widgets/WidgetsManager$WidgetProperties;

    iput-boolean p2, v0, Lcom/nokia/homescreen/widgets/WidgetsManager$WidgetProperties;->useOverride:Z

    .line 116
    invoke-virtual {p0}, Lcom/nokia/homescreen/widgets/WidgetsManager;->bindWidget()V

    .line 117
    return-void
.end method

.method public static stopAllWidgets()V
    .locals 1

    .prologue
    .line 53
    sget-object v0, Lcom/nokia/homescreen/widgets/WidgetsManager;->mAppWidgetHost:Lcom/nokia/homescreen/widgets/LauncherAppWidgetHost;

    invoke-virtual {v0}, Landroid/appwidget/AppWidgetHost;->stopListening()V

    .line 54
    return-void
.end method

.method private useOverrideValues(Lcom/nokia/homescreen/apps_menu/items/ItemStructure;Lcom/nokia/homescreen/widgets/WidgetsManager$WidgetProperties;)Z
    .locals 2
    .param p1, "item"    # Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    .param p2, "prop"    # Lcom/nokia/homescreen/widgets/WidgetsManager$WidgetProperties;

    .prologue
    const/4 v0, 0x1

    .line 229
    iget-boolean v1, p2, Lcom/nokia/homescreen/widgets/WidgetsManager$WidgetProperties;->useOverride:Z

    if-ne v0, v1, :cond_0

    .line 230
    iget v1, p2, Lcom/nokia/homescreen/widgets/WidgetsManager$WidgetProperties;->row:I

    iput v1, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->row:I

    .line 231
    iget v1, p2, Lcom/nokia/homescreen/widgets/WidgetsManager$WidgetProperties;->posX:I

    iput v1, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posX:I

    .line 232
    iget v1, p2, Lcom/nokia/homescreen/widgets/WidgetsManager$WidgetProperties;->posY:I

    iput v1, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posY:I

    .line 236
    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method


# virtual methods
.method public addWidget()V
    .locals 12

    .prologue
    const/4 v11, 0x0

    const/4 v10, 0x4

    const/4 v9, 0x1

    .line 152
    sget-object v4, Lcom/nokia/homescreen/widgets/WidgetsManager;->mPending:Lcom/nokia/homescreen/widgets/WidgetsManager$WidgetProperties;

    if-eqz v4, :cond_0

    sget-object v4, Lcom/nokia/homescreen/widgets/WidgetsManager;->mPending:Lcom/nokia/homescreen/widgets/WidgetsManager$WidgetProperties;

    iget-object v4, v4, Lcom/nokia/homescreen/widgets/WidgetsManager$WidgetProperties;->provider:Landroid/appwidget/AppWidgetProviderInfo;

    if-eqz v4, :cond_0

    sget-object v4, Lcom/nokia/homescreen/widgets/WidgetsManager;->mPending:Lcom/nokia/homescreen/widgets/WidgetsManager$WidgetProperties;

    iget-object v4, v4, Lcom/nokia/homescreen/widgets/WidgetsManager$WidgetProperties;->provider:Landroid/appwidget/AppWidgetProviderInfo;

    iget-object v4, v4, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    if-nez v4, :cond_1

    .line 153
    :cond_0
    const-string v4, "WidgetsManager"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Unable to add widget: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    sget-object v6, Lcom/nokia/homescreen/widgets/WidgetsManager;->mPending:Lcom/nokia/homescreen/widgets/WidgetsManager$WidgetProperties;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 154
    sput-object v11, Lcom/nokia/homescreen/widgets/WidgetsManager;->mPending:Lcom/nokia/homescreen/widgets/WidgetsManager$WidgetProperties;

    .line 196
    :goto_0
    return-void

    .line 156
    :cond_1
    sget-object v4, Lcom/nokia/homescreen/widgets/WidgetsManager;->mPending:Lcom/nokia/homescreen/widgets/WidgetsManager$WidgetProperties;

    iget-object v4, v4, Lcom/nokia/homescreen/widgets/WidgetsManager$WidgetProperties;->provider:Landroid/appwidget/AppWidgetProviderInfo;

    iget-object v4, v4, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    invoke-virtual {v4}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v2

    .line 157
    .local v2, "source":Ljava/lang/String;
    sget-object v4, Lcom/nokia/homescreen/widgets/WidgetsManager;->mPending:Lcom/nokia/homescreen/widgets/WidgetsManager$WidgetProperties;

    iget-object v4, v4, Lcom/nokia/homescreen/widgets/WidgetsManager$WidgetProperties;->provider:Landroid/appwidget/AppWidgetProviderInfo;

    iget-object v4, v4, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    invoke-virtual {v4}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object v1

    .line 159
    .local v1, "providerName":Ljava/lang/String;
    sget-object v4, Lcom/nokia/homescreen/widgets/WidgetsManager;->mPending:Lcom/nokia/homescreen/widgets/WidgetsManager$WidgetProperties;

    iget-object v4, v4, Lcom/nokia/homescreen/widgets/WidgetsManager$WidgetProperties;->view:Lcom/nokia/homescreen/widgets/LauncherAppWidgetHostView;

    if-nez v4, :cond_2

    .line 160
    sget-object v5, Lcom/nokia/homescreen/widgets/WidgetsManager;->mPending:Lcom/nokia/homescreen/widgets/WidgetsManager$WidgetProperties;

    sget-object v4, Lcom/nokia/homescreen/widgets/WidgetsManager;->mAppWidgetHost:Lcom/nokia/homescreen/widgets/LauncherAppWidgetHost;

    sget-object v6, Lcom/nokia/homescreen/widgets/WidgetsManager;->mContext:Landroid/content/Context;

    sget-object v7, Lcom/nokia/homescreen/widgets/WidgetsManager;->mPending:Lcom/nokia/homescreen/widgets/WidgetsManager$WidgetProperties;

    iget v7, v7, Lcom/nokia/homescreen/widgets/WidgetsManager$WidgetProperties;->widgetId:I

    sget-object v8, Lcom/nokia/homescreen/widgets/WidgetsManager;->mPending:Lcom/nokia/homescreen/widgets/WidgetsManager$WidgetProperties;

    iget-object v8, v8, Lcom/nokia/homescreen/widgets/WidgetsManager$WidgetProperties;->provider:Landroid/appwidget/AppWidgetProviderInfo;

    invoke-virtual {v4, v6, v7, v8}, Landroid/appwidget/AppWidgetHost;->createView(Landroid/content/Context;ILandroid/appwidget/AppWidgetProviderInfo;)Landroid/appwidget/AppWidgetHostView;

    move-result-object v4

    check-cast v4, Lcom/nokia/homescreen/widgets/LauncherAppWidgetHostView;

    iput-object v4, v5, Lcom/nokia/homescreen/widgets/WidgetsManager$WidgetProperties;->view:Lcom/nokia/homescreen/widgets/LauncherAppWidgetHostView;

    .line 162
    sget-object v4, Lcom/nokia/homescreen/widgets/WidgetsManager;->mPending:Lcom/nokia/homescreen/widgets/WidgetsManager$WidgetProperties;

    iget-object v4, v4, Lcom/nokia/homescreen/widgets/WidgetsManager$WidgetProperties;->view:Lcom/nokia/homescreen/widgets/LauncherAppWidgetHostView;

    sget-object v5, Lcom/nokia/homescreen/widgets/WidgetsManager;->mPending:Lcom/nokia/homescreen/widgets/WidgetsManager$WidgetProperties;

    iget v5, v5, Lcom/nokia/homescreen/widgets/WidgetsManager$WidgetProperties;->widgetId:I

    sget-object v6, Lcom/nokia/homescreen/widgets/WidgetsManager;->mPending:Lcom/nokia/homescreen/widgets/WidgetsManager$WidgetProperties;

    iget-object v6, v6, Lcom/nokia/homescreen/widgets/WidgetsManager$WidgetProperties;->provider:Landroid/appwidget/AppWidgetProviderInfo;

    invoke-virtual {v4, v5, v6}, Lcom/nokia/homescreen/widgets/LauncherAppWidgetHostView;->setAppWidget(ILandroid/appwidget/AppWidgetProviderInfo;)V

    .line 165
    :cond_2
    sget-object v4, Lcom/nokia/homescreen/widgets/WidgetsManager;->mContext:Landroid/content/Context;

    invoke-static {v4}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->getInstance(Landroid/content/Context;)Lcom/nokia/homescreen/apps_menu/AppsMenuContent;

    move-result-object v3

    .line 166
    .local v3, "storage":Lcom/nokia/homescreen/apps_menu/AppsMenuContent;
    new-instance v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    const-string v4, ""

    invoke-direct {v0, v4}, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;-><init>(Ljava/lang/String;)V

    .line 167
    .local v0, "item":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    const/4 v4, 0x2

    iput v4, v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->type:I

    .line 168
    const/4 v4, 0x0

    iput v4, v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->parent:I

    .line 169
    iput-object v2, v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->source:Ljava/lang/String;

    .line 170
    iput-object v1, v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->activity:Ljava/lang/String;

    .line 171
    sget-object v4, Lcom/nokia/homescreen/widgets/WidgetsManager;->mPending:Lcom/nokia/homescreen/widgets/WidgetsManager$WidgetProperties;

    iget v4, v4, Lcom/nokia/homescreen/widgets/WidgetsManager$WidgetProperties;->widgetId:I

    iput v4, v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->widgetId:I

    .line 174
    sget-object v4, Lcom/nokia/homescreen/widgets/WidgetsManager;->mContext:Landroid/content/Context;

    sget-object v5, Lcom/nokia/homescreen/widgets/WidgetsManager;->mPending:Lcom/nokia/homescreen/widgets/WidgetsManager$WidgetProperties;

    iget-object v5, v5, Lcom/nokia/homescreen/widgets/WidgetsManager$WidgetProperties;->provider:Landroid/appwidget/AppWidgetProviderInfo;

    iget v5, v5, Landroid/appwidget/AppWidgetProviderInfo;->minWidth:I

    invoke-static {v4, v5}, Lcom/nokia/homescreen/utils/Utils;->getWidgetWidthCells(Landroid/content/Context;I)I

    move-result v4

    iput v4, v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->width:I

    .line 175
    iget v4, v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->width:I

    if-le v4, v10, :cond_3

    .line 177
    iput v10, v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->width:I

    .line 179
    :cond_3
    sget-object v4, Lcom/nokia/homescreen/widgets/WidgetsManager;->mContext:Landroid/content/Context;

    sget-object v5, Lcom/nokia/homescreen/widgets/WidgetsManager;->mPending:Lcom/nokia/homescreen/widgets/WidgetsManager$WidgetProperties;

    iget-object v5, v5, Lcom/nokia/homescreen/widgets/WidgetsManager$WidgetProperties;->provider:Landroid/appwidget/AppWidgetProviderInfo;

    iget v5, v5, Landroid/appwidget/AppWidgetProviderInfo;->minHeight:I

    invoke-static {v4, v5}, Lcom/nokia/homescreen/utils/Utils;->getWidgetHeightCells(Landroid/content/Context;I)I

    move-result v4

    iput v4, v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->height:I

    .line 181
    sget-object v4, Lcom/nokia/homescreen/widgets/WidgetsManager;->mPending:Lcom/nokia/homescreen/widgets/WidgetsManager$WidgetProperties;

    invoke-direct {p0, v0, v4}, Lcom/nokia/homescreen/widgets/WidgetsManager;->useOverrideValues(Lcom/nokia/homescreen/apps_menu/items/ItemStructure;Lcom/nokia/homescreen/widgets/WidgetsManager$WidgetProperties;)Z

    move-result v4

    if-nez v4, :cond_4

    .line 182
    invoke-virtual {v3, v0}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->setPositionForPinnedItem(Lcom/nokia/homescreen/apps_menu/items/ItemStructure;)V

    .line 185
    :cond_4
    sget-object v4, Lcom/nokia/homescreen/widgets/WidgetsManager;->mPending:Lcom/nokia/homescreen/widgets/WidgetsManager$WidgetProperties;

    iget-boolean v4, v4, Lcom/nokia/homescreen/widgets/WidgetsManager$WidgetProperties;->pinned:Z

    if-eqz v4, :cond_5

    .line 186
    invoke-virtual {v3, v0, v9, v9}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->addItem(Lcom/nokia/homescreen/apps_menu/items/ItemStructure;ZI)V

    .line 191
    :goto_1
    sput-object v11, Lcom/nokia/homescreen/widgets/WidgetsManager;->mPending:Lcom/nokia/homescreen/widgets/WidgetsManager$WidgetProperties;

    .line 194
    invoke-static {}, Lcom/nokia/homescreen/widgets/WidgetsManager;->installPendingWidget()V

    goto/16 :goto_0

    .line 188
    :cond_5
    invoke-virtual {v3, v0, v9}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->addItem(Lcom/nokia/homescreen/apps_menu/items/ItemStructure;Z)J

    goto :goto_1
.end method

.method public bindWidget()V
    .locals 8

    .prologue
    .line 120
    sget-object v3, Lcom/nokia/homescreen/widgets/WidgetsManager;->mContext:Landroid/content/Context;

    invoke-static {v3}, Landroid/appwidget/AppWidgetManager;->getInstance(Landroid/content/Context;)Landroid/appwidget/AppWidgetManager;

    move-result-object v2

    .line 121
    .local v2, "sys":Landroid/appwidget/AppWidgetManager;
    sget-object v3, Lcom/nokia/homescreen/widgets/WidgetsManager;->mPending:Lcom/nokia/homescreen/widgets/WidgetsManager$WidgetProperties;

    iget v3, v3, Lcom/nokia/homescreen/widgets/WidgetsManager$WidgetProperties;->widgetId:I

    sget-object v4, Lcom/nokia/homescreen/widgets/WidgetsManager;->mPending:Lcom/nokia/homescreen/widgets/WidgetsManager$WidgetProperties;

    iget-object v4, v4, Lcom/nokia/homescreen/widgets/WidgetsManager$WidgetProperties;->provider:Landroid/appwidget/AppWidgetProviderInfo;

    iget-object v4, v4, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    invoke-virtual {v2, v3, v4}, Landroid/appwidget/AppWidgetManager;->bindAppWidgetIdIfAllowed(ILandroid/content/ComponentName;)Z

    move-result v1

    .line 123
    .local v1, "res":Z
    sget-object v4, Lcom/nokia/homescreen/widgets/WidgetsManager;->mPending:Lcom/nokia/homescreen/widgets/WidgetsManager$WidgetProperties;

    sget-object v3, Lcom/nokia/homescreen/widgets/WidgetsManager;->mAppWidgetHost:Lcom/nokia/homescreen/widgets/LauncherAppWidgetHost;

    sget-object v5, Lcom/nokia/homescreen/widgets/WidgetsManager;->mContext:Landroid/content/Context;

    sget-object v6, Lcom/nokia/homescreen/widgets/WidgetsManager;->mPending:Lcom/nokia/homescreen/widgets/WidgetsManager$WidgetProperties;

    iget v6, v6, Lcom/nokia/homescreen/widgets/WidgetsManager$WidgetProperties;->widgetId:I

    sget-object v7, Lcom/nokia/homescreen/widgets/WidgetsManager;->mPending:Lcom/nokia/homescreen/widgets/WidgetsManager$WidgetProperties;

    iget-object v7, v7, Lcom/nokia/homescreen/widgets/WidgetsManager$WidgetProperties;->provider:Landroid/appwidget/AppWidgetProviderInfo;

    invoke-virtual {v3, v5, v6, v7}, Landroid/appwidget/AppWidgetHost;->createView(Landroid/content/Context;ILandroid/appwidget/AppWidgetProviderInfo;)Landroid/appwidget/AppWidgetHostView;

    move-result-object v3

    check-cast v3, Lcom/nokia/homescreen/widgets/LauncherAppWidgetHostView;

    iput-object v3, v4, Lcom/nokia/homescreen/widgets/WidgetsManager$WidgetProperties;->view:Lcom/nokia/homescreen/widgets/LauncherAppWidgetHostView;

    .line 125
    sget-object v3, Lcom/nokia/homescreen/widgets/WidgetsManager;->mPending:Lcom/nokia/homescreen/widgets/WidgetsManager$WidgetProperties;

    iget-object v3, v3, Lcom/nokia/homescreen/widgets/WidgetsManager$WidgetProperties;->view:Lcom/nokia/homescreen/widgets/LauncherAppWidgetHostView;

    sget-object v4, Lcom/nokia/homescreen/widgets/WidgetsManager;->mPending:Lcom/nokia/homescreen/widgets/WidgetsManager$WidgetProperties;

    iget v4, v4, Lcom/nokia/homescreen/widgets/WidgetsManager$WidgetProperties;->widgetId:I

    sget-object v5, Lcom/nokia/homescreen/widgets/WidgetsManager;->mPending:Lcom/nokia/homescreen/widgets/WidgetsManager$WidgetProperties;

    iget-object v5, v5, Lcom/nokia/homescreen/widgets/WidgetsManager$WidgetProperties;->provider:Landroid/appwidget/AppWidgetProviderInfo;

    invoke-virtual {v3, v4, v5}, Lcom/nokia/homescreen/widgets/LauncherAppWidgetHostView;->setAppWidget(ILandroid/appwidget/AppWidgetProviderInfo;)V

    .line 127
    if-nez v1, :cond_0

    .line 128
    new-instance v0, Landroid/content/Intent;

    const-string v3, "android.appwidget.action.APPWIDGET_BIND"

    invoke-direct {v0, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 129
    .local v0, "intent":Landroid/content/Intent;
    const-string v3, "appWidgetId"

    sget-object v4, Lcom/nokia/homescreen/widgets/WidgetsManager;->mPending:Lcom/nokia/homescreen/widgets/WidgetsManager$WidgetProperties;

    iget v4, v4, Lcom/nokia/homescreen/widgets/WidgetsManager$WidgetProperties;->widgetId:I

    invoke-virtual {v0, v3, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 130
    const-string v3, "appWidgetProvider"

    sget-object v4, Lcom/nokia/homescreen/widgets/WidgetsManager;->mPending:Lcom/nokia/homescreen/widgets/WidgetsManager$WidgetProperties;

    iget-object v4, v4, Lcom/nokia/homescreen/widgets/WidgetsManager$WidgetProperties;->provider:Landroid/appwidget/AppWidgetProviderInfo;

    iget-object v4, v4, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    invoke-virtual {v0, v3, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 131
    sget-object v3, Lcom/nokia/homescreen/widgets/WidgetsManager;->mContext:Landroid/content/Context;

    check-cast v3, Landroid/app/Activity;

    const/4 v4, 0x1

    invoke-virtual {v3, v0, v4}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V

    .line 135
    .end local v0    # "intent":Landroid/content/Intent;
    :goto_0
    return-void

    .line 133
    :cond_0
    invoke-virtual {p0}, Lcom/nokia/homescreen/widgets/WidgetsManager;->configureWidget()V

    goto :goto_0
.end method

.method public configureWidget()V
    .locals 6

    .prologue
    const/4 v4, 0x0

    .line 138
    sget-object v3, Lcom/nokia/homescreen/widgets/WidgetsManager;->mPending:Lcom/nokia/homescreen/widgets/WidgetsManager$WidgetProperties;

    iget-object v3, v3, Lcom/nokia/homescreen/widgets/WidgetsManager$WidgetProperties;->provider:Landroid/appwidget/AppWidgetProviderInfo;

    iget-object v3, v3, Landroid/appwidget/AppWidgetProviderInfo;->configure:Landroid/content/ComponentName;

    if-eqz v3, :cond_1

    .line 139
    new-instance v1, Landroid/content/Intent;

    const-string v3, "android.appwidget.action.APPWIDGET_CONFIGURE"

    invoke-direct {v1, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 140
    .local v1, "intent":Landroid/content/Intent;
    sget-object v3, Lcom/nokia/homescreen/widgets/WidgetsManager;->mPending:Lcom/nokia/homescreen/widgets/WidgetsManager$WidgetProperties;

    iget-object v3, v3, Lcom/nokia/homescreen/widgets/WidgetsManager$WidgetProperties;->provider:Landroid/appwidget/AppWidgetProviderInfo;

    iget-object v3, v3, Landroid/appwidget/AppWidgetProviderInfo;->configure:Landroid/content/ComponentName;

    invoke-virtual {v1, v3}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 141
    const-string v3, "appWidgetId"

    sget-object v5, Lcom/nokia/homescreen/widgets/WidgetsManager;->mPending:Lcom/nokia/homescreen/widgets/WidgetsManager$WidgetProperties;

    iget v5, v5, Lcom/nokia/homescreen/widgets/WidgetsManager$WidgetProperties;->widgetId:I

    invoke-virtual {v1, v3, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 142
    sget-object v3, Lcom/nokia/homescreen/widgets/WidgetsManager;->mContext:Landroid/content/Context;

    invoke-static {v3}, Lcom/nokia/homescreen/utils/HomescreenSettings;->GetHomeCustomizationState(Landroid/content/Context;)I

    move-result v0

    .line 143
    .local v0, "homeState":I
    const/4 v3, 0x4

    if-eq v0, v3, :cond_0

    const/4 v2, 0x1

    .line 144
    .local v2, "silentConfig":Z
    :goto_0
    const-string v3, "useSilentConfiguration"

    invoke-virtual {v1, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 145
    sget-object v3, Lcom/nokia/homescreen/widgets/WidgetsManager;->mContext:Landroid/content/Context;

    check-cast v3, Landroid/app/Activity;

    invoke-virtual {v3, v1, v4}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V

    .line 149
    .end local v0    # "homeState":I
    .end local v1    # "intent":Landroid/content/Intent;
    .end local v2    # "silentConfig":Z
    :goto_1
    return-void

    .restart local v0    # "homeState":I
    .restart local v1    # "intent":Landroid/content/Intent;
    :cond_0
    move v2, v4

    .line 143
    goto :goto_0

    .line 147
    .end local v0    # "homeState":I
    .end local v1    # "intent":Landroid/content/Intent;
    :cond_1
    invoke-virtual {p0}, Lcom/nokia/homescreen/widgets/WidgetsManager;->addWidget()V

    goto :goto_1
.end method

.method public createWidget(Landroid/appwidget/AppWidgetProviderInfo;Z)V
    .locals 2
    .param p1, "provider"    # Landroid/appwidget/AppWidgetProviderInfo;
    .param p2, "pinned"    # Z

    .prologue
    .line 107
    new-instance v0, Lcom/nokia/homescreen/widgets/WidgetsManager$WidgetProperties;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/nokia/homescreen/widgets/WidgetsManager$WidgetProperties;-><init>(Lcom/nokia/homescreen/widgets/WidgetsManager$1;)V

    sput-object v0, Lcom/nokia/homescreen/widgets/WidgetsManager;->mPending:Lcom/nokia/homescreen/widgets/WidgetsManager$WidgetProperties;

    .line 108
    sget-object v0, Lcom/nokia/homescreen/widgets/WidgetsManager;->mPending:Lcom/nokia/homescreen/widgets/WidgetsManager$WidgetProperties;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/nokia/homescreen/widgets/WidgetsManager$WidgetProperties;->pinned:Z

    .line 109
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/nokia/homescreen/widgets/WidgetsManager;->startInstallSequence(Landroid/appwidget/AppWidgetProviderInfo;Z)V

    .line 110
    return-void
.end method

.method public createWidget(Landroid/appwidget/AppWidgetProviderInfo;III)Z
    .locals 3
    .param p1, "provider"    # Landroid/appwidget/AppWidgetProviderInfo;
    .param p2, "row"    # I
    .param p3, "posX"    # I
    .param p4, "posY"    # I

    .prologue
    .line 89
    const/4 v0, 0x0

    .line 90
    .local v0, "created":Z
    sget-object v1, Lcom/nokia/homescreen/widgets/WidgetsManager;->mAppWidgetHost:Lcom/nokia/homescreen/widgets/LauncherAppWidgetHost;

    if-eqz v1, :cond_0

    .line 91
    new-instance v1, Lcom/nokia/homescreen/widgets/WidgetsManager$WidgetProperties;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lcom/nokia/homescreen/widgets/WidgetsManager$WidgetProperties;-><init>(Lcom/nokia/homescreen/widgets/WidgetsManager$1;)V

    sput-object v1, Lcom/nokia/homescreen/widgets/WidgetsManager;->mPending:Lcom/nokia/homescreen/widgets/WidgetsManager$WidgetProperties;

    .line 92
    sget-object v1, Lcom/nokia/homescreen/widgets/WidgetsManager;->mPending:Lcom/nokia/homescreen/widgets/WidgetsManager$WidgetProperties;

    iput p2, v1, Lcom/nokia/homescreen/widgets/WidgetsManager$WidgetProperties;->row:I

    .line 93
    sget-object v1, Lcom/nokia/homescreen/widgets/WidgetsManager;->mPending:Lcom/nokia/homescreen/widgets/WidgetsManager$WidgetProperties;

    iput p3, v1, Lcom/nokia/homescreen/widgets/WidgetsManager$WidgetProperties;->posX:I

    .line 94
    sget-object v1, Lcom/nokia/homescreen/widgets/WidgetsManager;->mPending:Lcom/nokia/homescreen/widgets/WidgetsManager$WidgetProperties;

    iput p4, v1, Lcom/nokia/homescreen/widgets/WidgetsManager$WidgetProperties;->posY:I

    .line 95
    const/4 v1, 0x1

    invoke-direct {p0, p1, v1}, Lcom/nokia/homescreen/widgets/WidgetsManager;->startInstallSequence(Landroid/appwidget/AppWidgetProviderInfo;Z)V

    .line 96
    const/4 v0, 0x1

    .line 98
    :cond_0
    return v0
.end method
