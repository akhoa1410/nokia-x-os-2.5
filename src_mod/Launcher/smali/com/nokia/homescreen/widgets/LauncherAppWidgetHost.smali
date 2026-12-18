.class public Lcom/nokia/homescreen/widgets/LauncherAppWidgetHost;
.super Landroid/appwidget/AppWidgetHost;
.source "LauncherAppWidgetHost.java"


# instance fields
.field private final mMenuGrid:Lcom/nokia/homescreen/apps_menu/FolderView;


# direct methods
.method public constructor <init>(Landroid/content/Context;ILcom/nokia/homescreen/apps_menu/FolderView;)V
    .locals 0
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "hostId"    # I
    .param p3, "menuGrid"    # Lcom/nokia/homescreen/apps_menu/FolderView;

    .prologue
    .line 24
    invoke-direct {p0, p1, p2}, Landroid/appwidget/AppWidgetHost;-><init>(Landroid/content/Context;I)V

    .line 25
    iput-object p3, p0, Lcom/nokia/homescreen/widgets/LauncherAppWidgetHost;->mMenuGrid:Lcom/nokia/homescreen/apps_menu/FolderView;

    .line 26
    return-void
.end method


# virtual methods
.method protected bridge synthetic onCreateView(Landroid/content/Context;ILandroid/appwidget/AppWidgetProviderInfo;)Landroid/appwidget/AppWidgetHostView;
    .locals 1
    .param p1, "x0"    # Landroid/content/Context;
    .param p2, "x1"    # I
    .param p3, "x2"    # Landroid/appwidget/AppWidgetProviderInfo;

    .prologue
    .line 20
    invoke-virtual {p0, p1, p2, p3}, Lcom/nokia/homescreen/widgets/LauncherAppWidgetHost;->onCreateView(Landroid/content/Context;ILandroid/appwidget/AppWidgetProviderInfo;)Lcom/nokia/homescreen/widgets/LauncherAppWidgetHostView;

    move-result-object v0

    return-object v0
.end method

.method protected onCreateView(Landroid/content/Context;ILandroid/appwidget/AppWidgetProviderInfo;)Lcom/nokia/homescreen/widgets/LauncherAppWidgetHostView;
    .locals 2
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "appWidgetId"    # I
    .param p3, "appWidget"    # Landroid/appwidget/AppWidgetProviderInfo;

    .prologue
    .line 31
    new-instance v0, Lcom/nokia/homescreen/widgets/LauncherAppWidgetHostView;

    invoke-direct {v0, p1}, Lcom/nokia/homescreen/widgets/LauncherAppWidgetHostView;-><init>(Landroid/content/Context;)V

    .line 32
    .local v0, "v":Lcom/nokia/homescreen/widgets/LauncherAppWidgetHostView;
    iget-object v1, p0, Lcom/nokia/homescreen/widgets/LauncherAppWidgetHost;->mMenuGrid:Lcom/nokia/homescreen/apps_menu/FolderView;

    invoke-virtual {v0, v1}, Lcom/nokia/homescreen/widgets/LauncherAppWidgetHostView;->setGrid(Lcom/nokia/homescreen/apps_menu/FolderView;)V

    .line 33
    return-object v0
.end method
