.class public Lcom/nokia/homescreen/apps_list/AlphabetGrid;
.super Landroid/app/Activity;
.source "AlphabetGrid.java"


# instance fields
.field private mAdapter:Landroid/widget/SimpleCursorAdapter;

.field private mAlphabetGrid:Landroid/widget/GridView;

.field private mContext:Landroid/content/Context;

.field private mStorage:Lcom/nokia/homescreen/apps_menu/AppsMenuContent;


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 27
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method


# virtual methods
.method public OnAlphabetClick(Landroid/view/View;)V
    .locals 5
    .param p1, "v"    # Landroid/view/View;

    .prologue
    .line 76
    move-object v0, p1

    check-cast v0, Landroid/widget/TextView;

    .line 77
    .local v0, "alphabet":Landroid/widget/TextView;
    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    .line 78
    .local v1, "clicked":Ljava/lang/CharSequence;
    new-instance v2, Landroid/content/Intent;

    invoke-direct {v2}, Landroid/content/Intent;-><init>()V

    .line 79
    .local v2, "resultIntent":Landroid/content/Intent;
    const-string v3, "grid_return"

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 80
    const/4 v3, -0x1

    invoke-virtual {p0, v3, v2}, Landroid/app/Activity;->setResult(ILandroid/content/Intent;)V

    .line 81
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    .line 82
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 11
    .param p1, "state"    # Landroid/os/Bundle;

    .prologue
    const/4 v1, 0x1

    const/4 v6, 0x0

    .line 39
    const/4 v7, 0x0

    .line 40
    .local v7, "cursor":Landroid/database/Cursor;
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v8

    .line 41
    .local v8, "intent":Landroid/content/Intent;
    if-eqz v8, :cond_1

    invoke-virtual {v8}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v9

    .line 42
    .local v9, "params":Landroid/os/Bundle;
    :goto_0
    const/4 v10, 0x1

    .line 44
    .local v10, "visibleOnly":Z
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 45
    iput-object p0, p0, Lcom/nokia/homescreen/apps_list/AlphabetGrid;->mContext:Landroid/content/Context;

    .line 47
    const v0, 0x7f030002

    invoke-virtual {p0, v0}, Landroid/app/Activity;->setContentView(I)V

    .line 48
    if-eqz v9, :cond_0

    .line 49
    const-string v0, "visible_only"

    invoke-virtual {v9, v0}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v10

    .line 52
    :cond_0
    const v0, 0x7f080007

    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/GridView;

    iput-object v0, p0, Lcom/nokia/homescreen/apps_list/AlphabetGrid;->mAlphabetGrid:Landroid/widget/GridView;

    .line 53
    iget-object v0, p0, Lcom/nokia/homescreen/apps_list/AlphabetGrid;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->getInstance(Landroid/content/Context;)Lcom/nokia/homescreen/apps_menu/AppsMenuContent;

    move-result-object v0

    iput-object v0, p0, Lcom/nokia/homescreen/apps_list/AlphabetGrid;->mStorage:Lcom/nokia/homescreen/apps_menu/AppsMenuContent;

    .line 54
    if-ne v1, v10, :cond_2

    .line 55
    iget-object v0, p0, Lcom/nokia/homescreen/apps_list/AlphabetGrid;->mStorage:Lcom/nokia/homescreen/apps_menu/AppsMenuContent;

    invoke-virtual {v0}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->getAlphabets()Landroid/database/Cursor;

    move-result-object v7

    .line 59
    :goto_1
    new-instance v3, Lcom/nokia/homescreen/apps_list/AppsListCursorWrapper;

    invoke-direct {v3, v7, v6}, Lcom/nokia/homescreen/apps_list/AppsListCursorWrapper;-><init>(Landroid/database/Cursor;Z)V

    .line 60
    .local v3, "wrapped":Lcom/nokia/homescreen/apps_list/AppsListCursorWrapper;
    invoke-virtual {v3, v1}, Lcom/nokia/homescreen/apps_list/AppsListCursorWrapper;->setReturnSpecialCharSymbol(Z)V

    .line 62
    new-array v4, v1, [Ljava/lang/String;

    const-string v0, "alphabet"

    aput-object v0, v4, v6

    .line 63
    .local v4, "cols":[Ljava/lang/String;
    new-array v5, v1, [I

    const v0, 0x7f080025

    aput v0, v5, v6

    .line 65
    .local v5, "views":[I
    new-instance v0, Landroid/widget/SimpleCursorAdapter;

    iget-object v1, p0, Lcom/nokia/homescreen/apps_list/AlphabetGrid;->mContext:Landroid/content/Context;

    const v2, 0x7f03000f

    invoke-direct/range {v0 .. v6}, Landroid/widget/SimpleCursorAdapter;-><init>(Landroid/content/Context;ILandroid/database/Cursor;[Ljava/lang/String;[II)V

    iput-object v0, p0, Lcom/nokia/homescreen/apps_list/AlphabetGrid;->mAdapter:Landroid/widget/SimpleCursorAdapter;

    .line 66
    iget-object v0, p0, Lcom/nokia/homescreen/apps_list/AlphabetGrid;->mAlphabetGrid:Landroid/widget/GridView;

    iget-object v1, p0, Lcom/nokia/homescreen/apps_list/AlphabetGrid;->mAdapter:Landroid/widget/SimpleCursorAdapter;

    invoke-virtual {v0, v1}, Landroid/widget/GridView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 67
    return-void

    .line 41
    .end local v3    # "wrapped":Lcom/nokia/homescreen/apps_list/AppsListCursorWrapper;
    .end local v4    # "cols":[Ljava/lang/String;
    .end local v5    # "views":[I
    .end local v9    # "params":Landroid/os/Bundle;
    .end local v10    # "visibleOnly":Z
    :cond_1
    const/4 v9, 0x0

    goto :goto_0

    .line 57
    .restart local v9    # "params":Landroid/os/Bundle;
    .restart local v10    # "visibleOnly":Z
    :cond_2
    iget-object v0, p0, Lcom/nokia/homescreen/apps_list/AlphabetGrid;->mStorage:Lcom/nokia/homescreen/apps_menu/AppsMenuContent;

    invoke-virtual {v0}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->getAlphabetsNonVisible()Landroid/database/Cursor;

    move-result-object v7

    goto :goto_1
.end method

.method public onDestroy()V
    .locals 2

    .prologue
    .line 71
    iget-object v0, p0, Lcom/nokia/homescreen/apps_list/AlphabetGrid;->mAdapter:Landroid/widget/SimpleCursorAdapter;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/CursorAdapter;->changeCursor(Landroid/database/Cursor;)V

    .line 72
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 73
    return-void
.end method
