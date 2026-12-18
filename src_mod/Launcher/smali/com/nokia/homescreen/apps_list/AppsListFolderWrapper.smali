.class public Lcom/nokia/homescreen/apps_list/AppsListFolderWrapper;
.super Landroid/database/CursorWrapper;
.source "AppsListFolderWrapper.java"


# instance fields
.field private minNumItemsWanted:I


# direct methods
.method public constructor <init>(Landroid/database/Cursor;I)V
    .locals 0
    .param p1, "cursor"    # Landroid/database/Cursor;
    .param p2, "itemsWanted"    # I

    .prologue
    .line 21
    invoke-direct {p0, p1}, Landroid/database/CursorWrapper;-><init>(Landroid/database/Cursor;)V

    .line 22
    iput p2, p0, Lcom/nokia/homescreen/apps_list/AppsListFolderWrapper;->minNumItemsWanted:I

    .line 23
    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 2

    .prologue
    .line 27
    iget v0, p0, Lcom/nokia/homescreen/apps_list/AppsListFolderWrapper;->minNumItemsWanted:I

    iget-object v1, p0, Landroid/database/CursorWrapper;->mCursor:Landroid/database/Cursor;

    invoke-interface {v1}, Landroid/database/Cursor;->getCount()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    return v0
.end method

.method public moveToPosition(I)Z
    .locals 1
    .param p1, "position"    # I

    .prologue
    .line 32
    iget-object v0, p0, Landroid/database/CursorWrapper;->mCursor:Landroid/database/Cursor;

    invoke-interface {v0}, Landroid/database/Cursor;->getCount()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    if-gt p1, v0, :cond_0

    .line 33
    iget-object v0, p0, Landroid/database/CursorWrapper;->mCursor:Landroid/database/Cursor;

    invoke-interface {v0, p1}, Landroid/database/Cursor;->moveToPosition(I)Z

    move-result v0

    .line 36
    :goto_0
    return v0

    :cond_0
    iget-object v0, p0, Landroid/database/CursorWrapper;->mCursor:Landroid/database/Cursor;

    invoke-interface {v0}, Landroid/database/Cursor;->moveToLast()Z

    move-result v0

    goto :goto_0
.end method
