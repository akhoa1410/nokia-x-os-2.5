.class public Lcom/nokia/homescreen/apps_list/AppsListCursorWrapper;
.super Landroid/database/CursorWrapper;
.source "AppsListCursorWrapper.java"


# instance fields
.field private mPos:I

.field private mReturnSpecialCharSymbol:Z

.field private mShownPositions:[I


# direct methods
.method public constructor <init>(Landroid/database/Cursor;Z)V
    .locals 1
    .param p1, "cursor"    # Landroid/database/Cursor;
    .param p2, "showSpecials"    # Z

    .prologue
    .line 36
    invoke-direct {p0, p1}, Landroid/database/CursorWrapper;-><init>(Landroid/database/Cursor;)V

    .line 32
    const/4 v0, -0x1

    iput v0, p0, Lcom/nokia/homescreen/apps_list/AppsListCursorWrapper;->mPos:I

    .line 33
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/nokia/homescreen/apps_list/AppsListCursorWrapper;->mReturnSpecialCharSymbol:Z

    .line 38
    const/4 v0, 0x1

    if-ne v0, p2, :cond_0

    .line 39
    invoke-direct {p0}, Lcom/nokia/homescreen/apps_list/AppsListCursorWrapper;->filterLetters()V

    .line 43
    :goto_0
    return-void

    .line 41
    :cond_0
    invoke-direct {p0}, Lcom/nokia/homescreen/apps_list/AppsListCursorWrapper;->filterSpecials()V

    goto :goto_0
.end method

.method private filterLetters()V
    .locals 9

    .prologue
    const/4 v6, 0x0

    .line 75
    invoke-super {p0}, Landroid/database/CursorWrapper;->getCount()I

    move-result v4

    .line 76
    .local v4, "origCount":I
    new-array v5, v4, [I

    .line 77
    .local v5, "tempPositions":[I
    const/4 v1, 0x0

    .line 79
    .local v1, "count":I
    const/4 v7, 0x1

    invoke-super {p0}, Landroid/database/CursorWrapper;->moveToFirst()Z

    move-result v8

    if-ne v7, v8, :cond_3

    .line 81
    :cond_0
    iget-object v7, p0, Landroid/database/CursorWrapper;->mCursor:Landroid/database/Cursor;

    const-string v8, "tlit_name"

    invoke-static {v7, v8}, Lcom/nokia/homescreen/utils/CursorHelper;->getString(Landroid/database/Cursor;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 83
    .local v0, "alphabet":Ljava/lang/String;
    if-eqz v0, :cond_2

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v7

    if-lez v7, :cond_2

    invoke-virtual {v0, v6}, Ljava/lang/String;->charAt(I)C

    move-result v3

    .line 85
    .local v3, "initialChar":C
    :goto_0
    invoke-static {v3}, Ljava/lang/Character;->isLetter(C)Z

    move-result v7

    if-nez v7, :cond_1

    .line 86
    invoke-super {p0}, Landroid/database/CursorWrapper;->getPosition()I

    move-result v7

    aput v7, v5, v1

    .line 87
    add-int/lit8 v1, v1, 0x1

    .line 89
    :cond_1
    invoke-super {p0}, Landroid/database/CursorWrapper;->moveToNext()Z

    move-result v7

    if-nez v7, :cond_0

    .line 91
    new-array v6, v1, [I

    iput-object v6, p0, Lcom/nokia/homescreen/apps_list/AppsListCursorWrapper;->mShownPositions:[I

    .line 92
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_1
    if-ge v2, v1, :cond_3

    .line 93
    iget-object v6, p0, Lcom/nokia/homescreen/apps_list/AppsListCursorWrapper;->mShownPositions:[I

    aget v7, v5, v2

    aput v7, v6, v2

    .line 92
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .end local v2    # "i":I
    .end local v3    # "initialChar":C
    :cond_2
    move v3, v6

    .line 83
    goto :goto_0

    .line 96
    .end local v0    # "alphabet":Ljava/lang/String;
    :cond_3
    return-void
.end method

.method private filterSpecials()V
    .locals 8

    .prologue
    const/4 v5, 0x0

    .line 50
    const/4 v3, 0x0

    .line 51
    .local v3, "specialInitialFound":Z
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 53
    .local v4, "tempPositions":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    const/4 v6, 0x1

    invoke-super {p0}, Landroid/database/CursorWrapper;->moveToFirst()Z

    move-result v7

    if-ne v6, v7, :cond_4

    .line 55
    :cond_0
    iget-object v6, p0, Landroid/database/CursorWrapper;->mCursor:Landroid/database/Cursor;

    const-string v7, "alphabet"

    invoke-static {v6, v7}, Lcom/nokia/homescreen/utils/CursorHelper;->getString(Landroid/database/Cursor;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 56
    .local v0, "alphabet":Ljava/lang/String;
    if-eqz v0, :cond_1

    .line 57
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v6

    if-lez v6, :cond_2

    invoke-virtual {v0, v5}, Ljava/lang/String;->charAt(I)C

    move-result v2

    .line 58
    .local v2, "initialChar":C
    :goto_0
    invoke-static {v2}, Ljava/lang/Character;->isLetter(C)Z

    move-result v6

    if-eqz v6, :cond_3

    .line 59
    invoke-super {p0}, Landroid/database/CursorWrapper;->getPosition()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 65
    .end local v2    # "initialChar":C
    :cond_1
    :goto_1
    invoke-super {p0}, Landroid/database/CursorWrapper;->moveToNext()Z

    move-result v6

    if-nez v6, :cond_0

    .line 67
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v5

    new-array v5, v5, [I

    iput-object v5, p0, Lcom/nokia/homescreen/apps_list/AppsListCursorWrapper;->mShownPositions:[I

    .line 68
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_2
    iget-object v5, p0, Lcom/nokia/homescreen/apps_list/AppsListCursorWrapper;->mShownPositions:[I

    array-length v5, v5

    if-ge v1, v5, :cond_4

    .line 69
    iget-object v6, p0, Lcom/nokia/homescreen/apps_list/AppsListCursorWrapper;->mShownPositions:[I

    invoke-virtual {v4, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    aput v5, v6, v1

    .line 68
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .end local v1    # "i":I
    :cond_2
    move v2, v5

    .line 57
    goto :goto_0

    .line 60
    .restart local v2    # "initialChar":C
    :cond_3
    if-nez v3, :cond_1

    .line 61
    const/4 v3, 0x1

    .line 62
    invoke-super {p0}, Landroid/database/CursorWrapper;->getPosition()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    goto :goto_1

    .line 72
    .end local v0    # "alphabet":Ljava/lang/String;
    .end local v2    # "initialChar":C
    :cond_4
    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .prologue
    .line 100
    iget-object v0, p0, Lcom/nokia/homescreen/apps_list/AppsListCursorWrapper;->mShownPositions:[I

    array-length v0, v0

    return v0
.end method

.method public getPosition()I
    .locals 1

    .prologue
    .line 165
    iget v0, p0, Lcom/nokia/homescreen/apps_list/AppsListCursorWrapper;->mPos:I

    return v0
.end method

.method public getString(I)Ljava/lang/String;
    .locals 3
    .param p1, "columnIndex"    # I

    .prologue
    .line 170
    iget-object v1, p0, Landroid/database/CursorWrapper;->mCursor:Landroid/database/Cursor;

    invoke-interface {v1, p1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 171
    .local v0, "check":Ljava/lang/String;
    const/4 v1, 0x1

    iget-boolean v2, p0, Lcom/nokia/homescreen/apps_list/AppsListCursorWrapper;->mReturnSpecialCharSymbol:Z

    if-ne v1, v2, :cond_1

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    invoke-static {v1}, Ljava/lang/Character;->isLetter(C)Z

    move-result v1

    if-nez v1, :cond_1

    .line 173
    :cond_0
    const-string v0, "#"

    .line 176
    .end local v0    # "check":Ljava/lang/String;
    :cond_1
    return-object v0
.end method

.method public final isAfterLast()Z
    .locals 3

    .prologue
    const/4 v0, 0x1

    .line 157
    invoke-virtual {p0}, Lcom/nokia/homescreen/apps_list/AppsListCursorWrapper;->getCount()I

    move-result v1

    if-nez v1, :cond_1

    .line 160
    :cond_0
    :goto_0
    return v0

    :cond_1
    iget v1, p0, Lcom/nokia/homescreen/apps_list/AppsListCursorWrapper;->mPos:I

    invoke-virtual {p0}, Lcom/nokia/homescreen/apps_list/AppsListCursorWrapper;->getCount()I

    move-result v2

    if-eq v1, v2, :cond_0

    const/4 v0, 0x0

    goto :goto_0
.end method

.method public final isBeforeFirst()Z
    .locals 3

    .prologue
    const/4 v0, 0x1

    .line 149
    invoke-virtual {p0}, Lcom/nokia/homescreen/apps_list/AppsListCursorWrapper;->getCount()I

    move-result v1

    if-nez v1, :cond_1

    .line 152
    :cond_0
    :goto_0
    return v0

    :cond_1
    iget v1, p0, Lcom/nokia/homescreen/apps_list/AppsListCursorWrapper;->mPos:I

    const/4 v2, -0x1

    if-eq v1, v2, :cond_0

    const/4 v0, 0x0

    goto :goto_0
.end method

.method public final isFirst()Z
    .locals 1

    .prologue
    .line 138
    iget v0, p0, Lcom/nokia/homescreen/apps_list/AppsListCursorWrapper;->mPos:I

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/nokia/homescreen/apps_list/AppsListCursorWrapper;->getCount()I

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public final isLast()Z
    .locals 3

    .prologue
    .line 143
    invoke-virtual {p0}, Lcom/nokia/homescreen/apps_list/AppsListCursorWrapper;->getCount()I

    move-result v0

    .line 144
    .local v0, "cnt":I
    iget v1, p0, Lcom/nokia/homescreen/apps_list/AppsListCursorWrapper;->mPos:I

    add-int/lit8 v2, v0, -0x1

    if-ne v1, v2, :cond_0

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    :goto_0
    return v1

    :cond_0
    const/4 v1, 0x0

    goto :goto_0
.end method

.method public final move(I)Z
    .locals 1
    .param p1, "offset"    # I

    .prologue
    .line 113
    iget v0, p0, Lcom/nokia/homescreen/apps_list/AppsListCursorWrapper;->mPos:I

    add-int/2addr v0, p1

    invoke-virtual {p0, v0}, Lcom/nokia/homescreen/apps_list/AppsListCursorWrapper;->moveToPosition(I)Z

    move-result v0

    return v0
.end method

.method public final moveToFirst()Z
    .locals 1

    .prologue
    .line 118
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/nokia/homescreen/apps_list/AppsListCursorWrapper;->moveToPosition(I)Z

    move-result v0

    return v0
.end method

.method public final moveToLast()Z
    .locals 1

    .prologue
    .line 123
    invoke-virtual {p0}, Lcom/nokia/homescreen/apps_list/AppsListCursorWrapper;->getCount()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p0, v0}, Lcom/nokia/homescreen/apps_list/AppsListCursorWrapper;->moveToPosition(I)Z

    move-result v0

    return v0
.end method

.method public final moveToNext()Z
    .locals 1

    .prologue
    .line 128
    iget v0, p0, Lcom/nokia/homescreen/apps_list/AppsListCursorWrapper;->mPos:I

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p0, v0}, Lcom/nokia/homescreen/apps_list/AppsListCursorWrapper;->moveToPosition(I)Z

    move-result v0

    return v0
.end method

.method public moveToPosition(I)Z
    .locals 2
    .param p1, "pos"    # I

    .prologue
    .line 105
    iget-object v1, p0, Lcom/nokia/homescreen/apps_list/AppsListCursorWrapper;->mShownPositions:[I

    aget v1, v1, p1

    invoke-super {p0, v1}, Landroid/database/CursorWrapper;->moveToPosition(I)Z

    move-result v0

    .line 106
    .local v0, "moved":Z
    if-eqz v0, :cond_0

    .line 107
    iput p1, p0, Lcom/nokia/homescreen/apps_list/AppsListCursorWrapper;->mPos:I

    .line 108
    :cond_0
    return v0
.end method

.method public final moveToPrevious()Z
    .locals 1

    .prologue
    .line 133
    iget v0, p0, Lcom/nokia/homescreen/apps_list/AppsListCursorWrapper;->mPos:I

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p0, v0}, Lcom/nokia/homescreen/apps_list/AppsListCursorWrapper;->moveToPosition(I)Z

    move-result v0

    return v0
.end method

.method public setReturnSpecialCharSymbol(Z)V
    .locals 0
    .param p1, "returnSpecialChar"    # Z

    .prologue
    .line 46
    iput-boolean p1, p0, Lcom/nokia/homescreen/apps_list/AppsListCursorWrapper;->mReturnSpecialCharSymbol:Z

    .line 47
    return-void
.end method
