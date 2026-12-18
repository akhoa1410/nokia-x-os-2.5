.class public Lcom/nokia/homescreen/apps_list/NewFolderActivity;
.super Landroid/app/Activity;
.source "NewFolderActivity.java"

# interfaces
.implements Lcom/nokia/homescreen/views/ContentItemView$OnActionListener;


# instance fields
.field private mAdapter:Lcom/nokia/homescreen/apps_menu/AppsMenuAdapter;

.field private mAppId:I

.field private mContext:Landroid/content/Context;

.field private mMenuGrid:Landroid/widget/GridView;

.field private mStorage:Lcom/nokia/homescreen/apps_menu/AppsMenuContent;

.field private newFolderCreated:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    .prologue
    .line 30
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 41
    const/4 v0, -0x1

    iput v0, p0, Lcom/nokia/homescreen/apps_list/NewFolderActivity;->mAppId:I

    .line 42
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/nokia/homescreen/apps_list/NewFolderActivity;->newFolderCreated:Z

    return-void
.end method


# virtual methods
.method public onAction(Landroid/view/View;I)V
    .locals 7

    .prologue
    const v4, 0x7f0a0015

    const/high16 v6, 0x40000000    # 2.0f

    const/4 v5, -0x1

    const/4 v1, 0x1

    .line 91
    check-cast p1, Lcom/nokia/homescreen/apps_menu/items/AppsFolderShortcut;

    .line 92
    invoke-virtual {p1}, Lcom/nokia/homescreen/views/ContentItemView;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    .line 94
    iget v2, v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->type:I

    const/4 v3, 0x6

    if-eq v2, v3, :cond_1

    .line 95
    const/4 v2, 0x5

    iget v3, v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->type:I

    if-ne v2, v3, :cond_2

    iget v2, p0, Lcom/nokia/homescreen/apps_list/NewFolderActivity;->mAppId:I

    if-eq v2, v5, :cond_2

    .line 96
    iget-object v2, p0, Lcom/nokia/homescreen/apps_list/NewFolderActivity;->mStorage:Lcom/nokia/homescreen/apps_menu/AppsMenuContent;

    iget v3, v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->id:I

    iget v4, p0, Lcom/nokia/homescreen/apps_list/NewFolderActivity;->mAppId:I

    invoke-virtual {v2, v3, v4, v1}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->addToFolder(IIZ)V

    .line 98
    new-instance v1, Landroid/content/Intent;

    iget-object v2, p0, Lcom/nokia/homescreen/apps_list/NewFolderActivity;->mContext:Landroid/content/Context;

    const-class v3, Lcom/nokia/homescreen/apps_menu/FolderPopup;

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 99
    const-string v2, "id"

    iget v3, v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->id:I

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 100
    const-string v2, "name"

    iget-object v0, v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->name:Ljava/lang/String;

    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 102
    invoke-virtual {v1, v6}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 103
    iget-object v0, p0, Lcom/nokia/homescreen/apps_list/NewFolderActivity;->mContext:Landroid/content/Context;

    invoke-virtual {v0, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 129
    :cond_0
    :goto_0
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    .line 131
    :cond_1
    return-void

    .line 105
    :cond_2
    const/4 v2, 0x4

    iget v0, v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->type:I

    if-ne v2, v0, :cond_0

    iget v0, p0, Lcom/nokia/homescreen/apps_list/NewFolderActivity;->mAppId:I

    if-eq v0, v5, :cond_0

    iget-boolean v0, p0, Lcom/nokia/homescreen/apps_list/NewFolderActivity;->newFolderCreated:Z

    if-nez v0, :cond_0

    .line 106
    invoke-virtual {p0}, Landroid/view/ContextThemeWrapper;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    move-object v2, v0

    move v0, v1

    .line 110
    :goto_1
    iget-object v3, p0, Lcom/nokia/homescreen/apps_list/NewFolderActivity;->mStorage:Lcom/nokia/homescreen/apps_menu/AppsMenuContent;

    invoke-virtual {v3, v2}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->checkFolderName(Ljava/lang/String;)I

    move-result v3

    if-eqz v3, :cond_3

    .line 111
    add-int/lit8 v0, v0, 0x1

    .line 112
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Landroid/view/ContextThemeWrapper;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_1

    .line 115
    :cond_3
    iget-object v0, p0, Lcom/nokia/homescreen/apps_list/NewFolderActivity;->mStorage:Lcom/nokia/homescreen/apps_menu/AppsMenuContent;

    invoke-virtual {v0, v2}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->createFolder(Ljava/lang/String;)J

    move-result-wide v3

    long-to-int v0, v3

    .line 117
    if-eq v5, v0, :cond_0

    .line 118
    iget-object v3, p0, Lcom/nokia/homescreen/apps_list/NewFolderActivity;->mStorage:Lcom/nokia/homescreen/apps_menu/AppsMenuContent;

    iget v4, p0, Lcom/nokia/homescreen/apps_list/NewFolderActivity;->mAppId:I

    invoke-virtual {v3, v0, v4, v1}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->addToFolder(IIZ)V

    .line 119
    new-instance v3, Landroid/content/Intent;

    iget-object v4, p0, Lcom/nokia/homescreen/apps_list/NewFolderActivity;->mContext:Landroid/content/Context;

    const-class v5, Lcom/nokia/homescreen/apps_menu/FolderPopup;

    invoke-direct {v3, v4, v5}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 120
    const-string v4, "id"

    invoke-virtual {v3, v4, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 121
    const-string v0, "name"

    invoke-virtual {v3, v0, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 123
    invoke-virtual {v3, v6}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 124
    iget-object v0, p0, Lcom/nokia/homescreen/apps_list/NewFolderActivity;->mContext:Landroid/content/Context;

    invoke-virtual {v0, v3}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 126
    iput-boolean v1, p0, Lcom/nokia/homescreen/apps_list/NewFolderActivity;->newFolderCreated:Z

    goto :goto_0
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 6
    .param p1, "state"    # Landroid/os/Bundle;

    .prologue
    .line 46
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 47
    const v3, 0x7f030005

    invoke-virtual {p0, v3}, Landroid/app/Activity;->setContentView(I)V

    .line 48
    iput-object p0, p0, Lcom/nokia/homescreen/apps_list/NewFolderActivity;->mContext:Landroid/content/Context;

    .line 50
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    .line 51
    .local v1, "intent":Landroid/content/Intent;
    if-eqz v1, :cond_0

    .line 52
    invoke-virtual {v1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v2

    .line 53
    .local v2, "params":Landroid/os/Bundle;
    if-eqz v2, :cond_0

    .line 54
    const-string v3, "id"

    invoke-virtual {v2, v3}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v3

    iput v3, p0, Lcom/nokia/homescreen/apps_list/NewFolderActivity;->mAppId:I

    .line 56
    const v3, 0x7f080013

    invoke-virtual {p0, v3}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/GridView;

    iput-object v3, p0, Lcom/nokia/homescreen/apps_list/NewFolderActivity;->mMenuGrid:Landroid/widget/GridView;

    .line 58
    iget-object v3, p0, Lcom/nokia/homescreen/apps_list/NewFolderActivity;->mContext:Landroid/content/Context;

    invoke-static {v3}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->getInstance(Landroid/content/Context;)Lcom/nokia/homescreen/apps_menu/AppsMenuContent;

    move-result-object v3

    iput-object v3, p0, Lcom/nokia/homescreen/apps_list/NewFolderActivity;->mStorage:Lcom/nokia/homescreen/apps_menu/AppsMenuContent;

    .line 59
    iget-object v3, p0, Lcom/nokia/homescreen/apps_list/NewFolderActivity;->mStorage:Lcom/nokia/homescreen/apps_menu/AppsMenuContent;

    invoke-virtual {v3}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->getFolders()Landroid/database/Cursor;

    move-result-object v0

    .line 61
    .local v0, "cursor":Landroid/database/Cursor;
    new-instance v3, Lcom/nokia/homescreen/apps_menu/AppsMenuAdapter;

    iget-object v4, p0, Lcom/nokia/homescreen/apps_list/NewFolderActivity;->mContext:Landroid/content/Context;

    const/4 v5, 0x0

    invoke-direct {v3, v4, v0, v5}, Lcom/nokia/homescreen/apps_menu/AppsMenuAdapter;-><init>(Landroid/content/Context;Landroid/database/Cursor;I)V

    iput-object v3, p0, Lcom/nokia/homescreen/apps_list/NewFolderActivity;->mAdapter:Lcom/nokia/homescreen/apps_menu/AppsMenuAdapter;

    .line 62
    iget-object v3, p0, Lcom/nokia/homescreen/apps_list/NewFolderActivity;->mAdapter:Lcom/nokia/homescreen/apps_menu/AppsMenuAdapter;

    invoke-virtual {v3, p0}, Lcom/nokia/homescreen/apps_menu/AppsMenuAdapter;->setItemActionListener(Lcom/nokia/homescreen/views/ContentItemView$OnActionListener;)V

    .line 63
    iget-object v3, p0, Lcom/nokia/homescreen/apps_list/NewFolderActivity;->mAdapter:Lcom/nokia/homescreen/apps_menu/AppsMenuAdapter;

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Lcom/nokia/homescreen/apps_menu/AppsMenuAdapter;->setStyle(I)V

    .line 65
    iget-object v3, p0, Lcom/nokia/homescreen/apps_list/NewFolderActivity;->mMenuGrid:Landroid/widget/GridView;

    iget-object v4, p0, Lcom/nokia/homescreen/apps_list/NewFolderActivity;->mAdapter:Lcom/nokia/homescreen/apps_menu/AppsMenuAdapter;

    invoke-virtual {v3, v4}, Landroid/widget/GridView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 68
    .end local v0    # "cursor":Landroid/database/Cursor;
    .end local v2    # "params":Landroid/os/Bundle;
    :cond_0
    return-void
.end method

.method protected onDestroy()V
    .locals 2

    .prologue
    .line 72
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 74
    iget-object v0, p0, Lcom/nokia/homescreen/apps_list/NewFolderActivity;->mAdapter:Lcom/nokia/homescreen/apps_menu/AppsMenuAdapter;

    if-eqz v0, :cond_0

    .line 75
    iget-object v0, p0, Lcom/nokia/homescreen/apps_list/NewFolderActivity;->mAdapter:Lcom/nokia/homescreen/apps_menu/AppsMenuAdapter;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/nokia/homescreen/apps_menu/AppsMenuAdapter;->changeCursor(Landroid/database/Cursor;)V

    .line 77
    :cond_0
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1
    .param p1, "event"    # Landroid/view/MotionEvent;

    .prologue
    .line 82
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_0

    .line 84
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    .line 86
    :cond_0
    invoke-super {p0, p1}, Landroid/app/Activity;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    return v0
.end method
