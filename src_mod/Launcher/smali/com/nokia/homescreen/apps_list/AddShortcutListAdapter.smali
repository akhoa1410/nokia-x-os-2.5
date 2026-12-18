.class public Lcom/nokia/homescreen/apps_list/AddShortcutListAdapter;
.super Lcom/nokia/homescreen/apps_list/AppsListAdapter;
.source "AddShortcutListAdapter.java"


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/database/Cursor;Lcom/nokia/homescreen/apps_menu/AppsMenuContent;)V
    .locals 0
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "c"    # Landroid/database/Cursor;
    .param p3, "content"    # Lcom/nokia/homescreen/apps_menu/AppsMenuContent;

    .prologue
    .line 29
    invoke-direct {p0, p1, p2, p3}, Lcom/nokia/homescreen/apps_list/AppsListAdapter;-><init>(Landroid/content/Context;Landroid/database/Cursor;Lcom/nokia/homescreen/apps_menu/AppsMenuContent;)V

    .line 30
    return-void
.end method


# virtual methods
.method protected getChildrenCursor(Landroid/database/Cursor;)Landroid/database/Cursor;
    .locals 5
    .param p1, "groupCursor"    # Landroid/database/Cursor;

    .prologue
    const/4 v2, 0x0

    .line 34
    const/4 v1, 0x0

    .line 35
    .local v1, "childCursor":Landroid/database/Cursor;
    const-string v3, "alphabet"

    invoke-static {p1, v3}, Lcom/nokia/homescreen/utils/CursorHelper;->getString(Landroid/database/Cursor;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 37
    .local v0, "alphabet":Ljava/lang/String;
    if-eqz v0, :cond_2

    .line 38
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_0

    invoke-virtual {v0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    .line 40
    .local v2, "toTest":C
    :cond_0
    invoke-static {v2}, Ljava/lang/Character;->isLetter(C)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 41
    iget-object v3, p0, Lcom/nokia/homescreen/apps_list/AppsListAdapter;->mContent:Lcom/nokia/homescreen/apps_menu/AppsMenuContent;

    invoke-virtual {v3, v0}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->getChildrenNonVisible(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    move-object v3, v1

    .line 51
    .end local v2    # "toTest":C
    :goto_0
    return-object v3

    .line 45
    .restart local v2    # "toTest":C
    :cond_1
    iget-object v3, p0, Lcom/nokia/homescreen/apps_list/AppsListAdapter;->mContent:Lcom/nokia/homescreen/apps_menu/AppsMenuContent;

    invoke-virtual {v3}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->getAllNonVisible()Landroid/database/Cursor;

    move-result-object v1

    .line 46
    new-instance v3, Lcom/nokia/homescreen/apps_list/AppsListCursorWrapper;

    const/4 v4, 0x1

    invoke-direct {v3, v1, v4}, Lcom/nokia/homescreen/apps_list/AppsListCursorWrapper;-><init>(Landroid/database/Cursor;Z)V

    iput-object v3, p0, Lcom/nokia/homescreen/apps_list/AppsListAdapter;->mSpecialWrapper:Lcom/nokia/homescreen/apps_list/AppsListCursorWrapper;

    .line 47
    iget-object v3, p0, Lcom/nokia/homescreen/apps_list/AppsListAdapter;->mSpecialWrapper:Lcom/nokia/homescreen/apps_list/AppsListCursorWrapper;

    goto :goto_0

    .line 51
    .end local v2    # "toTest":C
    :cond_2
    const/4 v3, 0x0

    goto :goto_0
.end method
