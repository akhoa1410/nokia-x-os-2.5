.class public Lcom/nokia/homescreen/apps_menu/AppsMenuAdapter;
.super Landroid/support/v4/widget/CursorAdapter;
.source "AppsMenuAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/nokia/homescreen/apps_menu/AppsMenuAdapter$CachedReference;
    }
.end annotation


# instance fields
.field private final mContext:Landroid/content/Context;

.field private mItemListener:Lcom/nokia/homescreen/views/ContentItemView$OnActionListener;

.field private final mItemsCache:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray",
            "<",
            "Lcom/nokia/homescreen/apps_menu/AppsMenuAdapter$CachedReference",
            "<",
            "Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;",
            ">;>;"
        }
    .end annotation
.end field

.field private mStyle:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/database/Cursor;I)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "cursor"    # Landroid/database/Cursor;
    .param p3, "flags"    # I

    .prologue
    .line 69
    invoke-direct {p0, p1, p2, p3}, Landroid/support/v4/widget/CursorAdapter;-><init>(Landroid/content/Context;Landroid/database/Cursor;I)V

    .line 46
    const/4 v0, 0x0

    iput v0, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuAdapter;->mStyle:I

    .line 47
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuAdapter;->mItemListener:Lcom/nokia/homescreen/views/ContentItemView$OnActionListener;

    .line 65
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuAdapter;->mItemsCache:Landroid/util/SparseArray;

    .line 70
    iput-object p1, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuAdapter;->mContext:Landroid/content/Context;

    .line 71
    return-void
.end method


# virtual methods
.method public bindView(Landroid/view/View;Landroid/content/Context;Landroid/database/Cursor;)V
    .locals 0
    .param p1, "view"    # Landroid/view/View;
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "cursor"    # Landroid/database/Cursor;

    .prologue
    .line 185
    return-void
.end method

.method public changeCursor(Landroid/database/Cursor;)V
    .locals 1
    .param p1, "cursor"    # Landroid/database/Cursor;

    .prologue
    .line 76
    const/4 v0, 0x1

    invoke-virtual {p0, p1, v0}, Lcom/nokia/homescreen/apps_menu/AppsMenuAdapter;->changeCursor(Landroid/database/Cursor;Z)V

    .line 77
    return-void
.end method

.method public changeCursor(Landroid/database/Cursor;Z)V
    .locals 3
    .param p1, "cursor"    # Landroid/database/Cursor;
    .param p2, "clearAll"    # Z

    .prologue
    .line 80
    if-eqz p2, :cond_1

    .line 82
    iget-object v2, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuAdapter;->mItemsCache:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->clear()V

    .line 97
    :cond_0
    invoke-super {p0, p1}, Landroid/support/v4/widget/CursorAdapter;->changeCursor(Landroid/database/Cursor;)V

    .line 98
    return-void

    .line 86
    :cond_1
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v2, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuAdapter;->mItemsCache:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v2

    if-ge v0, v2, :cond_0

    .line 87
    iget-object v2, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuAdapter;->mItemsCache:Landroid/util/SparseArray;

    invoke-virtual {v2, v0}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/nokia/homescreen/apps_menu/AppsMenuAdapter$CachedReference;

    .line 88
    .local v1, "reference":Lcom/nokia/homescreen/apps_menu/AppsMenuAdapter$CachedReference;, "Lcom/nokia/homescreen/apps_menu/AppsMenuAdapter$CachedReference<Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;>;"
    invoke-virtual {v1}, Lcom/nokia/homescreen/apps_menu/AppsMenuAdapter$CachedReference;->isInvalid()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 89
    iget-object v2, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuAdapter;->mItemsCache:Landroid/util/SparseArray;

    invoke-virtual {v2, v0}, Landroid/util/SparseArray;->removeAt(I)V

    .line 92
    add-int/lit8 v0, v0, -0x1

    .line 86
    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method public getItem(I)Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    .locals 3
    .param p1, "index"    # I

    .prologue
    const/4 v2, 0x0

    .line 102
    invoke-virtual {p0, p1, v2, v2}, Lcom/nokia/homescreen/apps_menu/AppsMenuAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;

    move-result-object v0

    .line 103
    .local v0, "item":Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;
    const/4 v1, 0x0

    .line 104
    .local v1, "itemStructure":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    if-eqz v0, :cond_0

    .line 105
    invoke-virtual {v0}, Lcom/nokia/homescreen/views/ContentItemView;->getTag()Ljava/lang/Object;

    move-result-object v1

    .end local v1    # "itemStructure":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    check-cast v1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    .line 107
    .restart local v1    # "itemStructure":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    :cond_0
    return-object v1
.end method

.method public bridge synthetic getItem(I)Ljava/lang/Object;
    .locals 1
    .param p1, "x0"    # I

    .prologue
    .line 38
    invoke-virtual {p0, p1}, Lcom/nokia/homescreen/apps_menu/AppsMenuAdapter;->getItem(I)Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 1
    .param p1, "x0"    # I
    .param p2, "x1"    # Landroid/view/View;
    .param p3, "x2"    # Landroid/view/ViewGroup;

    .prologue
    .line 38
    invoke-virtual {p0, p1, p2, p3}, Lcom/nokia/homescreen/apps_menu/AppsMenuAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;

    move-result-object v0

    return-object v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;
    .locals 7
    .param p1, "index"    # I
    .param p2, "convertView"    # Landroid/view/View;
    .param p3, "parent"    # Landroid/view/ViewGroup;

    .prologue
    const/4 v6, 0x6

    .line 116
    const/4 v3, 0x0

    .line 117
    .local v3, "view":Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;
    invoke-virtual {p0}, Landroid/support/v4/widget/CursorAdapter;->getCursor()Landroid/database/Cursor;

    move-result-object v0

    .line 119
    .local v0, "cursor":Landroid/database/Cursor;
    if-eqz v0, :cond_2

    invoke-interface {v0, p1}, Landroid/database/Cursor;->moveToPosition(I)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 120
    new-instance v1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    invoke-direct {v1, v0}, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;-><init>(Landroid/database/Cursor;)V

    .line 121
    .local v1, "data":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    iget-object v4, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuAdapter;->mItemsCache:Landroid/util/SparseArray;

    iget v5, v1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->id:I

    invoke-virtual {v4, v5}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/nokia/homescreen/apps_menu/AppsMenuAdapter$CachedReference;

    .line 122
    .local v2, "reference":Lcom/nokia/homescreen/apps_menu/AppsMenuAdapter$CachedReference;, "Lcom/nokia/homescreen/apps_menu/AppsMenuAdapter$CachedReference<Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;>;"
    if-eqz v2, :cond_3

    invoke-virtual {v2}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;

    move-object v3, v4

    .line 124
    :goto_0
    iget v4, v1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->type:I

    if-ne v4, v6, :cond_0

    .line 125
    const/4 v3, 0x0

    .line 128
    :cond_0
    if-nez v3, :cond_2

    .line 129
    const/4 v4, 0x1

    iget v5, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuAdapter;->mStyle:I

    if-ne v4, v5, :cond_4

    .line 130
    new-instance v3, Lcom/nokia/homescreen/apps_menu/items/AppsFolderShortcut;

    .end local v3    # "view":Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;
    iget-object v4, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuAdapter;->mContext:Landroid/content/Context;

    invoke-direct {v3, v4}, Lcom/nokia/homescreen/apps_menu/items/AppsFolderShortcut;-><init>(Landroid/content/Context;)V

    .line 131
    .restart local v3    # "view":Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;
    iget-object v4, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuAdapter;->mItemListener:Lcom/nokia/homescreen/views/ContentItemView$OnActionListener;

    if-eqz v4, :cond_1

    iget v4, v1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->type:I

    if-eq v4, v6, :cond_1

    .line 132
    iget-object v4, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuAdapter;->mItemListener:Lcom/nokia/homescreen/views/ContentItemView$OnActionListener;

    invoke-virtual {v3, v4}, Lcom/nokia/homescreen/views/ContentItemView;->setActionListener(Lcom/nokia/homescreen/views/ContentItemView$OnActionListener;)V

    .line 151
    :cond_1
    :goto_1
    if-eqz v3, :cond_2

    .line 152
    iget-object v4, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuAdapter;->mItemsCache:Landroid/util/SparseArray;

    iget v5, v1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->id:I

    new-instance v6, Lcom/nokia/homescreen/apps_menu/AppsMenuAdapter$CachedReference;

    invoke-direct {v6, v3}, Lcom/nokia/homescreen/apps_menu/AppsMenuAdapter$CachedReference;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v4, v5, v6}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 153
    invoke-virtual {v3, v1}, Lcom/nokia/homescreen/views/ContentItemView;->setData(Ljava/lang/Object;)V

    .line 157
    .end local v1    # "data":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    .end local v2    # "reference":Lcom/nokia/homescreen/apps_menu/AppsMenuAdapter$CachedReference;, "Lcom/nokia/homescreen/apps_menu/AppsMenuAdapter$CachedReference<Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;>;"
    :cond_2
    return-object v3

    .line 122
    .restart local v1    # "data":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    .restart local v2    # "reference":Lcom/nokia/homescreen/apps_menu/AppsMenuAdapter$CachedReference;, "Lcom/nokia/homescreen/apps_menu/AppsMenuAdapter$CachedReference<Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;>;"
    :cond_3
    const/4 v3, 0x0

    goto :goto_0

    .line 135
    :cond_4
    iget v4, v1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->type:I

    const/4 v5, 0x2

    if-ne v4, v5, :cond_5

    .line 136
    new-instance v3, Lcom/nokia/homescreen/apps_menu/items/AppsMenuWidget;

    .end local v3    # "view":Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;
    iget-object v4, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuAdapter;->mContext:Landroid/content/Context;

    invoke-direct {v3, v4}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuWidget;-><init>(Landroid/content/Context;)V

    .restart local v3    # "view":Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;
    goto :goto_1

    .line 137
    :cond_5
    iget v4, v1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->type:I

    const/4 v5, 0x5

    if-ne v4, v5, :cond_6

    .line 138
    new-instance v3, Lcom/nokia/homescreen/apps_menu/items/AppsMenuFolder;

    .end local v3    # "view":Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;
    iget-object v4, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuAdapter;->mContext:Landroid/content/Context;

    invoke-direct {v3, v4}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuFolder;-><init>(Landroid/content/Context;)V

    .restart local v3    # "view":Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;
    goto :goto_1

    .line 139
    :cond_6
    iget v4, v1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->type:I

    const/4 v5, 0x3

    if-ne v4, v5, :cond_7

    .line 140
    new-instance v1, Lcom/nokia/homescreen/apps_menu/items/ItemStructureDeeplink;

    .end local v1    # "data":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    invoke-direct {v1, v0}, Lcom/nokia/homescreen/apps_menu/items/ItemStructureDeeplink;-><init>(Landroid/database/Cursor;)V

    .line 141
    .restart local v1    # "data":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    new-instance v3, Lcom/nokia/homescreen/apps_menu/items/AppsMenuDeeplink;

    .end local v3    # "view":Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;
    iget-object v4, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuAdapter;->mContext:Landroid/content/Context;

    invoke-direct {v3, v4}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuDeeplink;-><init>(Landroid/content/Context;)V

    .restart local v3    # "view":Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;
    goto :goto_1

    .line 142
    :cond_7
    sget-object v4, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->APP_CALENDAR:Landroid/content/ComponentName;

    invoke-virtual {v4}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object v4

    iget-object v5, v1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->activity:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_8

    .line 143
    new-instance v3, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutCalendar;

    .end local v3    # "view":Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;
    iget-object v4, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuAdapter;->mContext:Landroid/content/Context;

    invoke-direct {v3, v4}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutCalendar;-><init>(Landroid/content/Context;)V

    .restart local v3    # "view":Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;
    goto :goto_1

    .line 144
    :cond_8
    sget-object v4, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->APP_PHONE:Landroid/content/ComponentName;

    invoke-virtual {v4}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object v4

    iget-object v5, v1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->activity:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_9

    .line 145
    new-instance v3, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;

    .end local v3    # "view":Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;
    iget-object v4, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuAdapter;->mContext:Landroid/content/Context;

    invoke-direct {v3, v4}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;-><init>(Landroid/content/Context;)V

    .restart local v3    # "view":Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;
    goto :goto_1

    .line 147
    :cond_9
    new-instance v3, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcut;

    .end local v3    # "view":Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;
    iget-object v4, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuAdapter;->mContext:Landroid/content/Context;

    invoke-direct {v3, v4}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcut;-><init>(Landroid/content/Context;)V

    .restart local v3    # "view":Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;
    goto :goto_1
.end method

.method public newView(Landroid/content/Context;Landroid/database/Cursor;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 1
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "cursor"    # Landroid/database/Cursor;
    .param p3, "parent"    # Landroid/view/ViewGroup;

    .prologue
    .line 180
    const/4 v0, 0x0

    return-object v0
.end method

.method public setCacheInvalid(Ljava/util/ArrayList;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList",
            "<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 206
    .local p1, "itemIds":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .local v0, "i$":Ljava/util/Iterator;
    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 207
    .local v1, "id":I
    iget-object v3, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuAdapter;->mItemsCache:Landroid/util/SparseArray;

    invoke-virtual {v3, v1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/nokia/homescreen/apps_menu/AppsMenuAdapter$CachedReference;

    .line 208
    .local v2, "reference":Lcom/nokia/homescreen/apps_menu/AppsMenuAdapter$CachedReference;, "Lcom/nokia/homescreen/apps_menu/AppsMenuAdapter$CachedReference<Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;>;"
    if-eqz v2, :cond_0

    .line 211
    invoke-virtual {v2}, Lcom/nokia/homescreen/apps_menu/AppsMenuAdapter$CachedReference;->setInvalid()V

    goto :goto_0

    .line 214
    .end local v1    # "id":I
    .end local v2    # "reference":Lcom/nokia/homescreen/apps_menu/AppsMenuAdapter$CachedReference;, "Lcom/nokia/homescreen/apps_menu/AppsMenuAdapter$CachedReference<Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;>;"
    :cond_1
    return-void
.end method

.method public setItemActionListener(Lcom/nokia/homescreen/views/ContentItemView$OnActionListener;)V
    .locals 0
    .param p1, "listener"    # Lcom/nokia/homescreen/views/ContentItemView$OnActionListener;

    .prologue
    .line 202
    iput-object p1, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuAdapter;->mItemListener:Lcom/nokia/homescreen/views/ContentItemView$OnActionListener;

    .line 203
    return-void
.end method

.method public clearCache()V
    .locals 1

    .prologue
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuAdapter;->mItemsCache:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->clear()V

    return-void
.end method

.method public setStyle(I)V
    .locals 0
    .param p1, "style"    # I

    .prologue
    .line 111
    iput p1, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuAdapter;->mStyle:I

    .line 112
    return-void
.end method
