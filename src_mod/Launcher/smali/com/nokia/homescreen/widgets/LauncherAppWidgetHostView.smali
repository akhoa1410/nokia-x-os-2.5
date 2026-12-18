.class public Lcom/nokia/homescreen/widgets/LauncherAppWidgetHostView;
.super Landroid/appwidget/AppWidgetHostView;
.source "LauncherAppWidgetHostView.java"


# instance fields
.field private final mLongClickHelper:Lcom/nokia/homescreen/utils/LongClickHelper;

.field private mMenuGrid:Lcom/nokia/homescreen/apps_menu/FolderView;

.field private mTouchInterceptListener:Lcom/nokia/homescreen/apps_menu/items/AppsMenuWidget;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    .line 39
    invoke-direct {p0, p1}, Landroid/appwidget/AppWidgetHostView;-><init>(Landroid/content/Context;)V

    .line 35
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/nokia/homescreen/widgets/LauncherAppWidgetHostView;->mTouchInterceptListener:Lcom/nokia/homescreen/apps_menu/items/AppsMenuWidget;

    .line 40
    new-instance v0, Lcom/nokia/homescreen/utils/LongClickHelper;

    invoke-direct {v0, p0}, Lcom/nokia/homescreen/utils/LongClickHelper;-><init>(Landroid/view/View;)V

    iput-object v0, p0, Lcom/nokia/homescreen/widgets/LauncherAppWidgetHostView;->mLongClickHelper:Lcom/nokia/homescreen/utils/LongClickHelper;

    .line 41
    return-void
.end method

.method private static getPaddingForWidget(Landroid/content/Context;Landroid/content/ComponentName;Landroid/graphics/Rect;)Landroid/graphics/Rect;
    .locals 6
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "component"    # Landroid/content/ComponentName;
    .param p2, "padding"    # Landroid/graphics/Rect;

    .prologue
    const/4 v4, 0x0

    .line 73
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    .line 76
    .local v2, "packageManager":Landroid/content/pm/PackageManager;
    if-nez p2, :cond_0

    .line 77
    new-instance p2, Landroid/graphics/Rect;

    .end local p2    # "padding":Landroid/graphics/Rect;
    invoke-direct {p2, v4, v4, v4, v4}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 83
    .restart local p2    # "padding":Landroid/graphics/Rect;
    :goto_0
    :try_start_0
    invoke-virtual {p1}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    invoke-virtual {v2, v4, v5}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v0

    .line 89
    .local v0, "appInfo":Landroid/content/pm/ApplicationInfo;
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    .line 90
    .local v3, "r":Landroid/content/res/Resources;
    const v4, 0x7f070079

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v4

    iput v4, p2, Landroid/graphics/Rect;->left:I

    .line 91
    const v4, 0x7f07007b

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v4

    iput v4, p2, Landroid/graphics/Rect;->right:I

    .line 92
    const v4, 0x7f07007a

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v4

    iput v4, p2, Landroid/graphics/Rect;->top:I

    .line 93
    const v4, 0x7f07007c

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v4

    iput v4, p2, Landroid/graphics/Rect;->bottom:I

    .line 94
    .end local v0    # "appInfo":Landroid/content/pm/ApplicationInfo;
    .end local v3    # "r":Landroid/content/res/Resources;
    :goto_1
    return-object p2

    .line 79
    :cond_0
    invoke-virtual {p2, v4, v4, v4, v4}, Landroid/graphics/Rect;->set(IIII)V

    goto :goto_0

    .line 84
    :catch_0
    move-exception v1

    .line 86
    .local v1, "e":Landroid/content/pm/PackageManager$NameNotFoundException;
    goto :goto_1
.end method


# virtual methods
.method public cancelLongPress()V
    .locals 1

    .prologue
    .line 135
    invoke-super {p0}, Landroid/view/View;->cancelLongPress()V

    .line 137
    iget-object v0, p0, Lcom/nokia/homescreen/widgets/LauncherAppWidgetHostView;->mLongClickHelper:Lcom/nokia/homescreen/utils/LongClickHelper;

    invoke-virtual {v0}, Lcom/nokia/homescreen/utils/LongClickHelper;->cancelLongPress()V

    .line 138
    return-void
.end method

.method public getDescendantFocusability()I
    .locals 1

    .prologue
    .line 142
    const/high16 v0, 0x60000

    return v0
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 2
    .param p1, "ev"    # Landroid/view/MotionEvent;

    .prologue
    const/4 v0, 0x1

    .line 101
    iget-object v1, p0, Lcom/nokia/homescreen/widgets/LauncherAppWidgetHostView;->mLongClickHelper:Lcom/nokia/homescreen/utils/LongClickHelper;

    invoke-virtual {v1}, Lcom/nokia/homescreen/utils/LongClickHelper;->hasPerformedLongPress()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 102
    iget-object v1, p0, Lcom/nokia/homescreen/widgets/LauncherAppWidgetHostView;->mLongClickHelper:Lcom/nokia/homescreen/utils/LongClickHelper;

    invoke-virtual {v1}, Lcom/nokia/homescreen/utils/LongClickHelper;->cancelLongPress()V

    .line 130
    :cond_0
    :goto_0
    return v0

    .line 108
    :cond_1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v1

    packed-switch v1, :pswitch_data_0

    .line 130
    :goto_1
    :pswitch_0
    const/4 v0, 0x0

    goto :goto_0

    .line 110
    :pswitch_1
    iget-object v1, p0, Lcom/nokia/homescreen/widgets/LauncherAppWidgetHostView;->mMenuGrid:Lcom/nokia/homescreen/apps_menu/FolderView;

    invoke-virtual {v1}, Lcom/nokia/homescreen/apps_menu/FolderView;->isEditMode()Z

    move-result v1

    if-nez v1, :cond_0

    .line 113
    iget-object v0, p0, Lcom/nokia/homescreen/widgets/LauncherAppWidgetHostView;->mTouchInterceptListener:Lcom/nokia/homescreen/apps_menu/items/AppsMenuWidget;

    if-eqz v0, :cond_2

    .line 114
    iget-object v0, p0, Lcom/nokia/homescreen/widgets/LauncherAppWidgetHostView;->mTouchInterceptListener:Lcom/nokia/homescreen/apps_menu/items/AppsMenuWidget;

    iget-object v1, p0, Lcom/nokia/homescreen/widgets/LauncherAppWidgetHostView;->mTouchInterceptListener:Lcom/nokia/homescreen/apps_menu/items/AppsMenuWidget;

    invoke-virtual {v0, v1, p1}, Lcom/nokia/homescreen/views/ContentItemView;->onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z

    .line 116
    :cond_2
    iget-object v0, p0, Lcom/nokia/homescreen/widgets/LauncherAppWidgetHostView;->mMenuGrid:Lcom/nokia/homescreen/apps_menu/FolderView;

    invoke-virtual {v0}, Lcom/nokia/homescreen/apps_menu/FolderView;->disableMultitouchScroll()V

    .line 117
    iget-object v0, p0, Lcom/nokia/homescreen/widgets/LauncherAppWidgetHostView;->mLongClickHelper:Lcom/nokia/homescreen/utils/LongClickHelper;

    invoke-virtual {v0}, Lcom/nokia/homescreen/utils/LongClickHelper;->postCheckForLongPress()V

    goto :goto_1

    .line 125
    :pswitch_2
    iget-object v0, p0, Lcom/nokia/homescreen/widgets/LauncherAppWidgetHostView;->mLongClickHelper:Lcom/nokia/homescreen/utils/LongClickHelper;

    invoke-virtual {v0}, Lcom/nokia/homescreen/utils/LongClickHelper;->cancelLongPress()V

    goto :goto_1

    .line 108
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_2
        :pswitch_0
        :pswitch_2
        :pswitch_0
        :pswitch_2
    .end packed-switch
.end method

.method public setAppWidget(ILandroid/appwidget/AppWidgetProviderInfo;)V
    .locals 6
    .param p1, "appWidgetId"    # I
    .param p2, "info"    # Landroid/appwidget/AppWidgetProviderInfo;

    .prologue
    .line 45
    invoke-super {p0, p1, p2}, Landroid/appwidget/AppWidgetHostView;->setAppWidget(ILandroid/appwidget/AppWidgetProviderInfo;)V

    .line 47
    invoke-super {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 51
    .local v0, "context":Landroid/content/Context;
    if-eqz p2, :cond_0

    if-eqz v0, :cond_0

    .line 53
    iget-object v2, p2, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    const/4 v3, 0x0

    invoke-static {v0, v2, v3}, Lcom/nokia/homescreen/widgets/LauncherAppWidgetHostView;->getPaddingForWidget(Landroid/content/Context;Landroid/content/ComponentName;Landroid/graphics/Rect;)Landroid/graphics/Rect;

    move-result-object v1

    .line 54
    .local v1, "padding":Landroid/graphics/Rect;
    iget v2, v1, Landroid/graphics/Rect;->left:I

    iget v3, v1, Landroid/graphics/Rect;->top:I

    iget v4, v1, Landroid/graphics/Rect;->right:I

    iget v5, v1, Landroid/graphics/Rect;->bottom:I

    invoke-virtual {p0, v2, v3, v4, v5}, Landroid/view/View;->setPadding(IIII)V

    .line 56
    .end local v1    # "padding":Landroid/graphics/Rect;
    :cond_0
    return-void
.end method

.method public setGrid(Lcom/nokia/homescreen/apps_menu/FolderView;)V
    .locals 0
    .param p1, "menuGrid"    # Lcom/nokia/homescreen/apps_menu/FolderView;

    .prologue
    .line 146
    iput-object p1, p0, Lcom/nokia/homescreen/widgets/LauncherAppWidgetHostView;->mMenuGrid:Lcom/nokia/homescreen/apps_menu/FolderView;

    .line 147
    return-void
.end method

.method public setOnTouchIntercept(Lcom/nokia/homescreen/apps_menu/items/AppsMenuWidget;)V
    .locals 0
    .param p1, "listener"    # Lcom/nokia/homescreen/apps_menu/items/AppsMenuWidget;

    .prologue
    .line 59
    iput-object p1, p0, Lcom/nokia/homescreen/widgets/LauncherAppWidgetHostView;->mTouchInterceptListener:Lcom/nokia/homescreen/apps_menu/items/AppsMenuWidget;

    .line 60
    return-void
.end method
