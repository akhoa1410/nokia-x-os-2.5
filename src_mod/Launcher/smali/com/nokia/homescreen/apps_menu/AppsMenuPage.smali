.class public Lcom/nokia/homescreen/apps_menu/AppsMenuPage;
.super Landroid/support/v4/app/Fragment;
.source "AppsMenuPage.java"

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Lcom/nokia/homescreen/IHomescreenPage;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/nokia/homescreen/apps_menu/AppsMenuPage$BadgesTileLoaderCallbacks;,
        Lcom/nokia/homescreen/apps_menu/AppsMenuPage$PhoneTileLoaderCallbacks;,
        Lcom/nokia/homescreen/apps_menu/AppsMenuPage$EmailTileLoaderCallbacks;,
        Lcom/nokia/homescreen/apps_menu/AppsMenuPage$AlarmTileLoaderCallbacks;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String;


# instance fields
.field private mContext:Landroid/content/Context;

.field private final mLocalContentChangedReceiver:Landroid/content/BroadcastReceiver;

.field private mMenuGrid:Lcom/nokia/homescreen/apps_menu/FolderView;

.field private mPageAppsMenu:Landroid/view/View;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 62
    const-class v0, Lcom/nokia/homescreen/apps_menu/AppsMenuPage;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/nokia/homescreen/apps_menu/AppsMenuPage;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .prologue
    .line 111
    invoke-direct {p0}, Landroid/support/v4/app/Fragment;-><init>()V

    .line 78
    new-instance v0, Lcom/nokia/homescreen/apps_menu/AppsMenuPage$1;

    invoke-direct {v0, p0}, Lcom/nokia/homescreen/apps_menu/AppsMenuPage$1;-><init>(Lcom/nokia/homescreen/apps_menu/AppsMenuPage;)V

    iput-object v0, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuPage;->mLocalContentChangedReceiver:Landroid/content/BroadcastReceiver;

    .line 112
    return-void
.end method

.method static synthetic access$000(Lcom/nokia/homescreen/apps_menu/AppsMenuPage;)Lcom/nokia/homescreen/apps_menu/FolderView;
    .locals 1
    .param p0, "x0"    # Lcom/nokia/homescreen/apps_menu/AppsMenuPage;

    .prologue
    .line 60
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuPage;->mMenuGrid:Lcom/nokia/homescreen/apps_menu/FolderView;

    return-object v0
.end method

.method static synthetic access$100(Lcom/nokia/homescreen/apps_menu/AppsMenuPage;)Landroid/content/Context;
    .locals 1
    .param p0, "x0"    # Lcom/nokia/homescreen/apps_menu/AppsMenuPage;

    .prologue
    .line 60
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuPage;->mContext:Landroid/content/Context;

    return-object v0
.end method

.method private setEditModeChangedListener()V
    .locals 3

    .prologue
    .line 215
    :try_start_0
    invoke-virtual {p0}, Landroid/support/v4/app/Fragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    check-cast v1, Lcom/nokia/homescreen/IEditModeChanged;

    .line 216
    .local v1, "listener":Lcom/nokia/homescreen/IEditModeChanged;
    iget-object v2, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuPage;->mMenuGrid:Lcom/nokia/homescreen/apps_menu/FolderView;

    invoke-virtual {v2, v1}, Lcom/nokia/homescreen/apps_menu/FolderView;->setEditModeChangeListener(Lcom/nokia/homescreen/IEditModeChanged;)V
    :try_end_0
    .catch Ljava/lang/ClassCastException; {:try_start_0 .. :try_end_0} :catch_0

    .line 220
    .end local v1    # "listener":Lcom/nokia/homescreen/IEditModeChanged;
    :goto_0
    return-void

    .line 217
    :catch_0
    move-exception v0

    .line 218
    .local v0, "cce":Ljava/lang/ClassCastException;
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_0
.end method


# virtual methods
.method public addShortcut()Z
    .locals 1

    .prologue
    .line 204
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuPage;->mMenuGrid:Lcom/nokia/homescreen/apps_menu/FolderView;

    invoke-virtual {v0}, Lcom/nokia/homescreen/apps_menu/FolderView;->addShortcut()Z

    move-result v0

    return v0
.end method

.method public addWidget()Z
    .locals 1

    .prologue
    .line 200
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuPage;->mMenuGrid:Lcom/nokia/homescreen/apps_menu/FolderView;

    invoke-virtual {v0}, Lcom/nokia/homescreen/apps_menu/FolderView;->addWidget()Z

    move-result v0

    return v0
.end method

.method public draggingPager()V
    .locals 1

    .prologue
    .line 238
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuPage;->mMenuGrid:Lcom/nokia/homescreen/apps_menu/FolderView;

    invoke-virtual {v0}, Lcom/nokia/homescreen/apps_menu/FolderView;->cancelLongTapHandling()V

    .line 239
    return-void
.end method

.method public onActivityCreated(Landroid/os/Bundle;)V
    .locals 4
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    const/4 v3, 0x0

    .line 116
    invoke-super {p0, p1}, Landroid/support/v4/app/Fragment;->onActivityCreated(Landroid/os/Bundle;)V

    .line 117
    invoke-virtual {p0}, Landroid/support/v4/app/Fragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    invoke-virtual {v1}, Landroid/support/v4/app/FragmentActivity;->getSupportLoaderManager()Landroid/support/v4/app/LoaderManager;

    move-result-object v0

    .line 118
    .local v0, "loader":Landroid/support/v4/app/LoaderManager;
    const/16 v1, 0x6a

    new-instance v2, Lcom/nokia/homescreen/apps_menu/AppsMenuPage$AlarmTileLoaderCallbacks;

    invoke-direct {v2, p0, v3}, Lcom/nokia/homescreen/apps_menu/AppsMenuPage$AlarmTileLoaderCallbacks;-><init>(Lcom/nokia/homescreen/apps_menu/AppsMenuPage;Lcom/nokia/homescreen/apps_menu/AppsMenuPage$1;)V

    invoke-virtual {v0, v1, v3, v2}, Landroid/support/v4/app/LoaderManager;->initLoader(ILandroid/os/Bundle;Landroid/support/v4/app/LoaderManager$LoaderCallbacks;)Landroid/support/v4/content/Loader;

    .line 119
    const/16 v1, 0x64

    new-instance v2, Lcom/nokia/homescreen/apps_menu/AppsMenuPage$PhoneTileLoaderCallbacks;

    invoke-direct {v2, p0, v3}, Lcom/nokia/homescreen/apps_menu/AppsMenuPage$PhoneTileLoaderCallbacks;-><init>(Lcom/nokia/homescreen/apps_menu/AppsMenuPage;Lcom/nokia/homescreen/apps_menu/AppsMenuPage$1;)V

    invoke-virtual {v0, v1, v3, v2}, Landroid/support/v4/app/LoaderManager;->initLoader(ILandroid/os/Bundle;Landroid/support/v4/app/LoaderManager$LoaderCallbacks;)Landroid/support/v4/content/Loader;

    .line 120
    const/16 v1, 0x67

    new-instance v2, Lcom/nokia/homescreen/apps_menu/AppsMenuPage$EmailTileLoaderCallbacks;

    invoke-direct {v2, p0, v3}, Lcom/nokia/homescreen/apps_menu/AppsMenuPage$EmailTileLoaderCallbacks;-><init>(Lcom/nokia/homescreen/apps_menu/AppsMenuPage;Lcom/nokia/homescreen/apps_menu/AppsMenuPage$1;)V

    invoke-virtual {v0, v1, v3, v2}, Landroid/support/v4/app/LoaderManager;->initLoader(ILandroid/os/Bundle;Landroid/support/v4/app/LoaderManager$LoaderCallbacks;)Landroid/support/v4/content/Loader;

    .line 123
    const/16 v1, 0x71

    new-instance v2, Lcom/nokia/homescreen/apps_menu/AppsMenuPage$BadgesTileLoaderCallbacks;

    invoke-direct {v2, p0, v3}, Lcom/nokia/homescreen/apps_menu/AppsMenuPage$BadgesTileLoaderCallbacks;-><init>(Lcom/nokia/homescreen/apps_menu/AppsMenuPage;Lcom/nokia/homescreen/apps_menu/AppsMenuPage$1;)V

    invoke-virtual {v0, v1, v3, v2}, Landroid/support/v4/app/LoaderManager;->initLoader(ILandroid/os/Bundle;Landroid/support/v4/app/LoaderManager$LoaderCallbacks;)Landroid/support/v4/content/Loader;

    .line 124
    return-void
.end method

.method public onAttach(Landroid/app/Activity;)V
    .locals 0
    .param p1, "activity"    # Landroid/app/Activity;

    .prologue
    .line 128
    iput-object p1, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuPage;->mContext:Landroid/content/Context;

    .line 129
    invoke-super {p0, p1}, Landroid/support/v4/app/Fragment;->onAttach(Landroid/app/Activity;)V

    .line 130
    return-void
.end method

.method public onBackPressed()Z
    .locals 3

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 166
    iget-object v2, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuPage;->mMenuGrid:Lcom/nokia/homescreen/apps_menu/FolderView;

    if-eqz v2, :cond_1

    .line 167
    iget-object v2, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuPage;->mMenuGrid:Lcom/nokia/homescreen/apps_menu/FolderView;

    invoke-virtual {v2}, Lcom/nokia/homescreen/apps_menu/FolderView;->isEditMode()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 168
    iget-object v2, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuPage;->mMenuGrid:Lcom/nokia/homescreen/apps_menu/FolderView;

    invoke-virtual {v2, v1, v0}, Lcom/nokia/homescreen/apps_menu/FolderView;->setEditMode(ZZ)V

    .line 176
    :goto_0
    return v0

    .line 171
    :cond_0
    iget-object v2, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuPage;->mMenuGrid:Lcom/nokia/homescreen/apps_menu/FolderView;

    invoke-virtual {v2}, Lcom/nokia/homescreen/apps_menu/FolderView;->getFolderId()I

    move-result v2

    if-eqz v2, :cond_1

    .line 172
    iget-object v2, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuPage;->mMenuGrid:Lcom/nokia/homescreen/apps_menu/FolderView;

    invoke-virtual {v2, v1}, Lcom/nokia/homescreen/apps_menu/FolderView;->setFolderId(I)V

    goto :goto_0

    :cond_1
    move v0, v1

    .line 176
    goto :goto_0
.end method

.method public onClick(Landroid/view/View;)V
    .locals 4
    .param p1, "v"    # Landroid/view/View;

    .prologue
    if-nez p1, :cond_v_ok

    return-void

    :cond_v_ok
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v1

    const v2, 0x7f08005d

    if-ne v1, v2, :cond_check_applist

    .line 1
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.android.systemui.recent.action.TOGGLE_RECENTS"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 2
    .local v0, "intent":Landroid/content/Intent;
    const-string v1, "com.android.systemui"

    const-string v2, "com.android.systemui.recent.RecentsActivity"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 3
    const/high16 v1, 0x10800000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 4
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    invoke-static {v1}, Lcom/nokia/homescreen/LauncherActivity;->applyAppOpenTransition(Landroid/content/Context;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :cond_check_applist
    invoke-virtual {p1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    if-eqz v0, :cond_0

    const-string v2, "home_applist_btn"

    const-string v3, "id"

    const-string p1, "com.nokia.homescreen"

    invoke-virtual {v0, v2, v3, p1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-lez v0, :cond_0

    if-ne v1, v0, :cond_0

    invoke-virtual {p0}, Landroid/support/v4/app/Fragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    if-eqz v0, :cond_0

    instance-of v1, v0, Lcom/nokia/homescreen/LauncherActivity;

    if-eqz v1, :cond_0

    check-cast v0, Lcom/nokia/homescreen/LauncherActivity;

    invoke-virtual {v0}, Lcom/nokia/homescreen/LauncherActivity;->openAppList()V

    .line 5
    :cond_0
    :goto_0
    return-void

    .line 6
    :catch_0
    move-exception v1

    goto :goto_0
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 6
    .param p1, "state"    # Landroid/os/Bundle;

    .prologue
    .line 134
    invoke-super {p0, p1}, Landroid/support/v4/app/Fragment;->onCreate(Landroid/os/Bundle;)V

    .line 137
    new-instance v0, Landroid/content/IntentFilter;

    const-string v2, "com.nokia.homescreen.APPS_MENU_CONTENT_CHANGED"

    invoke-direct {v0, v2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 138
    .local v0, "filter":Landroid/content/IntentFilter;
    const-string v2, "com.nokia.homescreen.UNINSTALLED_WIDGET_CHECK"

    invoke-virtual {v0, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 139
    iget-object v2, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuPage;->mContext:Landroid/content/Context;

    invoke-static {v2}, Landroid/support/v4/content/LocalBroadcastManager;->getInstance(Landroid/content/Context;)Landroid/support/v4/content/LocalBroadcastManager;

    move-result-object v2

    iget-object v3, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuPage;->mLocalContentChangedReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v2, v3, v0}, Landroid/support/v4/content/LocalBroadcastManager;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)V

    .line 141
    iget-object v2, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuPage;->mContext:Landroid/content/Context;

    invoke-static {v2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v2

    const v3, 0x7f03000a

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-virtual {v2, v3, v4, v5}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v2

    iput-object v2, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuPage;->mPageAppsMenu:Landroid/view/View;

    .line 141
    iget-object v2, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuPage;->mPageAppsMenu:Landroid/view/View;

    const v3, 0x7f08005d

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    if-eqz v2, :cond_recents_skip

    invoke-virtual {v2, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_recents_skip
    iget-object v2, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuPage;->mPageAppsMenu:Landroid/view/View;

    if-eqz v2, :cond_applist_skip

    invoke-virtual {v2}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    if-eqz v3, :cond_applist_skip

    const-string v4, "home_applist_btn"

    const-string v5, "id"

    const-string v0, "com.nokia.homescreen"

    invoke-virtual {v3, v4, v5, v0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v3

    if-lez v3, :cond_applist_skip

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    if-eqz v2, :cond_applist_skip

    invoke-virtual {v2, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_applist_skip
    .line 142
    iget-object v2, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuPage;->mPageAppsMenu:Landroid/view/View;

    const v3, 0x7f080004

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lcom/nokia/homescreen/apps_menu/FolderView;

    iput-object v2, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuPage;->mMenuGrid:Lcom/nokia/homescreen/apps_menu/FolderView;

    .line 143
    invoke-direct {p0}, Lcom/nokia/homescreen/apps_menu/AppsMenuPage;->setEditModeChangedListener()V

    .line 145
    iget-object v2, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuPage;->mContext:Landroid/content/Context;

    iget-object v3, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuPage;->mMenuGrid:Lcom/nokia/homescreen/apps_menu/FolderView;

    invoke-static {v2, v3}, Lcom/nokia/homescreen/widgets/WidgetsManager;->createWidgetHost(Landroid/content/Context;Lcom/nokia/homescreen/apps_menu/FolderView;)V

    .line 146
    new-instance v1, Landroid/content/Intent;

    const-string v2, "com.nokia.homescreen.UNINSTALLED_WIDGET_CHECK"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 147
    .local v1, "intent":Landroid/content/Intent;
    iget-object v2, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuPage;->mContext:Landroid/content/Context;

    invoke-static {v2}, Landroid/support/v4/content/LocalBroadcastManager;->getInstance(Landroid/content/Context;)Landroid/support/v4/content/LocalBroadcastManager;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/support/v4/content/LocalBroadcastManager;->sendBroadcast(Landroid/content/Intent;)Z

    .line 148
    invoke-static {}, Lcom/nokia/homescreen/widgets/WidgetsManager;->resumeAllWidgets()V

    .line 149
    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 2
    .param p1, "inflater"    # Landroid/view/LayoutInflater;
    .param p2, "container"    # Landroid/view/ViewGroup;
    .param p3, "state"    # Landroid/os/Bundle;

    .prologue
    .line 154
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuPage;->mMenuGrid:Lcom/nokia/homescreen/apps_menu/FolderView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/nokia/homescreen/apps_menu/FolderView;->setFolderId(I)V

    .line 155
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuPage;->mPageAppsMenu:Landroid/view/View;

    return-object v0
.end method

.method public onDestroy()V
    .locals 2

    .prologue
    .line 186
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuPage;->mContext:Landroid/content/Context;

    invoke-static {v0}, Landroid/support/v4/content/LocalBroadcastManager;->getInstance(Landroid/content/Context;)Landroid/support/v4/content/LocalBroadcastManager;

    move-result-object v0

    iget-object v1, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuPage;->mLocalContentChangedReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/support/v4/content/LocalBroadcastManager;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 187
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuPage;->mMenuGrid:Lcom/nokia/homescreen/apps_menu/FolderView;

    if-eqz v0, :cond_0

    .line 188
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuPage;->mMenuGrid:Lcom/nokia/homescreen/apps_menu/FolderView;

    invoke-virtual {v0}, Lcom/nokia/homescreen/apps_menu/FolderView;->closeDbCursor()V

    .line 189
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuPage;->mMenuGrid:Lcom/nokia/homescreen/apps_menu/FolderView;

    .line 191
    :cond_0
    invoke-static {}, Lcom/nokia/homescreen/widgets/WidgetsManager;->releaseResources()V

    .line 192
    invoke-super {p0}, Landroid/support/v4/app/Fragment;->onDestroy()V

    .line 193
    return-void
.end method

.method public onResume()V
    .locals 1

    .prologue
    .line 160
    invoke-super {p0}, Landroid/support/v4/app/Fragment;->onResume()V

    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuPage;->mMenuGrid:Lcom/nokia/homescreen/apps_menu/FolderView;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuPage;->mMenuGrid:Lcom/nokia/homescreen/apps_menu/FolderView;

    invoke-virtual {v0}, Lcom/nokia/homescreen/apps_menu/FolderView;->reloadGridConfig()V

    .line 162
    :cond_0
    return-void
.end method

.method public resetView()V
    .locals 1

    .prologue
    .line 224
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuPage;->mMenuGrid:Lcom/nokia/homescreen/apps_menu/FolderView;

    if-eqz v0, :cond_0

    .line 225
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuPage;->mMenuGrid:Lcom/nokia/homescreen/apps_menu/FolderView;

    invoke-virtual {v0}, Lcom/nokia/homescreen/apps_menu/FolderView;->resetView()V

    .line 227
    :cond_0
    return-void
.end method

.method public setAsShortcut(Landroid/os/Bundle;)V
    .locals 1
    .param p1, "extras"    # Landroid/os/Bundle;

    .prologue
    .line 208
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuPage;->mMenuGrid:Lcom/nokia/homescreen/apps_menu/FolderView;

    invoke-virtual {v0, p1}, Lcom/nokia/homescreen/apps_menu/FolderView;->setAsShortcut(Landroid/os/Bundle;)V

    .line 209
    return-void
.end method

.method public setEditMode(Z)V
    .locals 2
    .param p1, "enabled"    # Z

    .prologue
    .line 231
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuPage;->mMenuGrid:Lcom/nokia/homescreen/apps_menu/FolderView;

    if-eqz v0, :cond_0

    .line 232
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuPage;->mMenuGrid:Lcom/nokia/homescreen/apps_menu/FolderView;

    const/4 v1, 0x1

    invoke-virtual {v0, p1, v1}, Lcom/nokia/homescreen/apps_menu/FolderView;->setEditMode(ZZ)V

    .line 234
    :cond_0
    return-void
.end method

.method public showMenu()Z
    .locals 1

    .prologue
    .line 180
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuPage;->mMenuGrid:Lcom/nokia/homescreen/apps_menu/FolderView;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuPage;->mMenuGrid:Lcom/nokia/homescreen/apps_menu/FolderView;

    invoke-virtual {v0}, Lcom/nokia/homescreen/apps_menu/FolderView;->getFolderId()I

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuPage;->mMenuGrid:Lcom/nokia/homescreen/apps_menu/FolderView;

    invoke-virtual {v0}, Lcom/nokia/homescreen/apps_menu/FolderView;->isEditMode()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method
