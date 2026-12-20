.class public Lcom/nokia/homescreen/apps_menu/FolderPopup;
.super Landroid/app/Activity;
.source "FolderPopup.java"

# interfaces
.implements Lcom/nokia/homescreen/views/ContentItemView$OnActionListener;


# instance fields
.field private mActionBarVisible:Z

.field private mAdapter:Lcom/nokia/homescreen/apps_menu/AppsMenuAdapter;

.field private mContext:Landroid/content/Context;

.field private mDragDownX:I

.field private mDragDownY:I

.field private mDragOutItem:Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

.field private mDragOutTriggered:Z

.field private mEditbox:Lcom/nokia/homescreen/apps_menu/FolderTitle;

.field private mFolderId:I

.field private mHeader:Landroid/view/View;

.field private mMenuGrid:Landroid/widget/GridView;

.field private mStorage:Lcom/nokia/homescreen/apps_menu/AppsMenuContent;


# direct methods
.method public constructor <init>()V
    .locals 1

    .prologue
    .line 48
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 59
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/nokia/homescreen/apps_menu/FolderPopup;->mEditbox:Lcom/nokia/homescreen/apps_menu/FolderTitle;

    .line 61
    const/4 v0, -0x1

    iput v0, p0, Lcom/nokia/homescreen/apps_menu/FolderPopup;->mFolderId:I

    .line 62
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/nokia/homescreen/apps_menu/FolderPopup;->mActionBarVisible:Z

    return-void
.end method

.method static synthetic access$000(Lcom/nokia/homescreen/apps_menu/FolderPopup;)V
    .locals 0
    .param p0, "x0"    # Lcom/nokia/homescreen/apps_menu/FolderPopup;

    .prologue
    .line 48
    invoke-direct {p0}, Lcom/nokia/homescreen/apps_menu/FolderPopup;->closeEditor()V

    return-void
.end method

.method private closeEditor()V
    .locals 8

    .prologue
    const/4 v7, 0x0

    .line 274
    iget-object v4, p0, Lcom/nokia/homescreen/apps_menu/FolderPopup;->mEditbox:Lcom/nokia/homescreen/apps_menu/FolderTitle;

    invoke-virtual {v4}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    .line 275
    .local v1, "name":Ljava/lang/String;
    if-eqz v1, :cond_3

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_3

    iget-object v4, p0, Lcom/nokia/homescreen/apps_menu/FolderPopup;->mEditbox:Lcom/nokia/homescreen/apps_menu/FolderTitle;

    invoke-virtual {v4}, Lcom/nokia/homescreen/apps_menu/FolderTitle;->getTitle()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_3

    .line 276
    move-object v2, v1

    .line 277
    .local v2, "nameToTest":Ljava/lang/String;
    iget v4, p0, Lcom/nokia/homescreen/apps_menu/FolderPopup;->mFolderId:I

    const/4 v5, -0x1

    if-eq v4, v5, :cond_1

    .line 278
    const/4 v3, 0x1

    .line 280
    .local v3, "runningId":I
    :goto_0
    iget-object v4, p0, Lcom/nokia/homescreen/apps_menu/FolderPopup;->mStorage:Lcom/nokia/homescreen/apps_menu/AppsMenuContent;

    invoke-virtual {v4, v2}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->checkFolderName(Ljava/lang/String;)I

    move-result v4

    if-eqz v4, :cond_0

    .line 281
    add-int/lit8 v3, v3, 0x1

    .line 282
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    .line 285
    :cond_0
    iget-object v4, p0, Lcom/nokia/homescreen/apps_menu/FolderPopup;->mStorage:Lcom/nokia/homescreen/apps_menu/AppsMenuContent;

    iget v5, p0, Lcom/nokia/homescreen/apps_menu/FolderPopup;->mFolderId:I

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->renameFolder(ILjava/lang/String;)V

    .line 286
    iget-object v4, p0, Lcom/nokia/homescreen/apps_menu/FolderPopup;->mEditbox:Lcom/nokia/homescreen/apps_menu/FolderTitle;

    invoke-virtual {v4, v2}, Lcom/nokia/homescreen/apps_menu/FolderTitle;->setTitle(Ljava/lang/String;)V

    .line 291
    .end local v2    # "nameToTest":Ljava/lang/String;
    .end local v3    # "runningId":I
    :cond_1
    :goto_1
    iget-object v4, p0, Lcom/nokia/homescreen/apps_menu/FolderPopup;->mEditbox:Lcom/nokia/homescreen/apps_menu/FolderTitle;

    invoke-virtual {v4, v7}, Landroid/widget/EditText;->setSelection(I)V

    .line 292
    iget-object v4, p0, Lcom/nokia/homescreen/apps_menu/FolderPopup;->mEditbox:Lcom/nokia/homescreen/apps_menu/FolderTitle;

    invoke-virtual {v4, v7}, Lcom/nokia/homescreen/apps_menu/FolderTitle;->setCursorVisiblity(Z)V

    .line 294
    iget-object v4, p0, Lcom/nokia/homescreen/apps_menu/FolderPopup;->mEditbox:Lcom/nokia/homescreen/apps_menu/FolderTitle;

    invoke-virtual {v4, v7}, Lcom/nokia/homescreen/apps_menu/FolderTitle;->setEditMode(Z)V

    .line 295
    iget-object v4, p0, Lcom/nokia/homescreen/apps_menu/FolderPopup;->mEditbox:Lcom/nokia/homescreen/apps_menu/FolderTitle;

    invoke-virtual {v4}, Landroid/view/View;->clearFocus()V

    .line 296
    invoke-static {}, Landroid/view/inputmethod/InputMethodManager;->peekInstance()Landroid/view/inputmethod/InputMethodManager;

    move-result-object v0

    .line 297
    .local v0, "imm":Landroid/view/inputmethod/InputMethodManager;
    if-eqz v0, :cond_2

    iget-object v4, p0, Lcom/nokia/homescreen/apps_menu/FolderPopup;->mEditbox:Lcom/nokia/homescreen/apps_menu/FolderTitle;

    invoke-virtual {v0, v4}, Landroid/view/inputmethod/InputMethodManager;->isActive(Landroid/view/View;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 298
    iget-object v4, p0, Lcom/nokia/homescreen/apps_menu/FolderPopup;->mEditbox:Lcom/nokia/homescreen/apps_menu/FolderTitle;

    invoke-virtual {v4}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object v4

    invoke-virtual {v0, v4, v7}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    .line 300
    :cond_2
    return-void

    .line 288
    .end local v0    # "imm":Landroid/view/inputmethod/InputMethodManager;
    :cond_3
    if-eqz v1, :cond_4

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_1

    .line 289
    :cond_4
    iget-object v4, p0, Lcom/nokia/homescreen/apps_menu/FolderPopup;->mEditbox:Lcom/nokia/homescreen/apps_menu/FolderTitle;

    iget-object v5, p0, Lcom/nokia/homescreen/apps_menu/FolderPopup;->mEditbox:Lcom/nokia/homescreen/apps_menu/FolderTitle;

    iget-object v5, v5, Lcom/nokia/homescreen/apps_menu/FolderTitle;->mOldName:Ljava/lang/String;

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1
.end method


# virtual methods
.method private findDragOutItem(II)Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    .locals 5
    .param p1, "rawX"    # I
    .param p2, "rawY"    # I

    .prologue
    const/4 v4, 0x0

    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/FolderPopup;->mMenuGrid:Landroid/widget/GridView;

    if-nez v0, :cond_grid_ok

    return-object v4

    :cond_grid_ok
    const/4 v1, 0x2

    new-array v1, v1, [I

    invoke-virtual {v0, v1}, Landroid/view/View;->getLocationOnScreen([I)V

    const/4 v2, 0x0

    aget v2, v1, v2

    sub-int v2, p1, v2

    const/4 v3, 0x1

    aget v3, v1, v3

    sub-int v3, p2, v3

    invoke-virtual {v0, v2, v3}, Landroid/widget/AbsListView;->pointToPosition(II)I

    move-result v1

    if-ltz v1, :cond_ret_null

    invoke-virtual {v0}, Landroid/widget/AdapterView;->getFirstVisiblePosition()I

    move-result v2

    sub-int/2addr v1, v2

    if-ltz v1, :cond_ret_null

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_ret_null

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_ret_null

    invoke-virtual {v0}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    instance-of v1, v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    if-eqz v1, :cond_ret_null

    check-cast v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    return-object v0

    :cond_ret_null
    return-object v4
.end method

.method private isOutsideFolderCard(II)Z
    .locals 5
    .param p1, "rawX"    # I
    .param p2, "rawY"    # I

    .prologue
    const/4 v4, 0x0

    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/FolderPopup;->mHeader:Landroid/view/View;

    if-nez v0, :cond_hdr_ok

    return v4

    :cond_hdr_ok
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v1, v0, Landroid/view/View;

    if-nez v1, :cond_card_ok

    return v4

    :cond_card_ok
    check-cast v0, Landroid/view/View;

    const/4 v1, 0x2

    new-array v1, v1, [I

    invoke-virtual {v0, v1}, Landroid/view/View;->getLocationOnScreen([I)V

    aget v2, v1, v4

    const/4 v3, 0x1

    aget v1, v1, v3

    if-lt p1, v2, :cond_outside

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v4

    add-int/2addr v2, v4

    if-gt p1, v2, :cond_outside

    if-lt p2, v1, :cond_outside

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v0

    add-int/2addr v1, v0

    if-le p2, v1, :cond_inside

    :cond_outside
    return v3

    :cond_inside
    const/4 v0, 0x0

    return v0
.end method

.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 7
    .param p1, "event"    # Landroid/view/MotionEvent;

    .prologue
    const/4 v6, 0x1

    const/4 v5, 0x0

    if-nez p1, :cond_ev_ok

    return v5

    :cond_ev_ok
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v2

    float-to-int v2, v2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v3

    float-to-int v3, v3

    if-nez v1, :cond_not_down

    iput-boolean v5, p0, Lcom/nokia/homescreen/apps_menu/FolderPopup;->mDragOutTriggered:Z

    iput v2, p0, Lcom/nokia/homescreen/apps_menu/FolderPopup;->mDragDownX:I

    iput v3, p0, Lcom/nokia/homescreen/apps_menu/FolderPopup;->mDragDownY:I

    invoke-direct {p0, v2, v3}, Lcom/nokia/homescreen/apps_menu/FolderPopup;->findDragOutItem(II)Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    move-result-object v4

    iput-object v4, p0, Lcom/nokia/homescreen/apps_menu/FolderPopup;->mDragOutItem:Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    iget-object v4, p0, Lcom/nokia/homescreen/apps_menu/FolderPopup;->mHeader:Landroid/view/View;

    if-eqz v4, :cond_0

    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    invoke-virtual {v4, v0}, Landroid/view/View;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    iget-boolean v4, p0, Lcom/nokia/homescreen/apps_menu/FolderPopup;->mActionBarVisible:Z

    if-eqz v4, :cond_1

    iget v4, v0, Landroid/graphics/Rect;->bottom:I

    if-le v3, v4, :cond_0

    invoke-direct {p0}, Lcom/nokia/homescreen/apps_menu/FolderPopup;->closeEditor()V

    goto :goto_0

    :cond_1
    invoke-virtual {v0, v2, v3}, Landroid/graphics/Rect;->contains(II)Z

    move-result v4

    if-nez v4, :cond_0

    invoke-direct {p0}, Lcom/nokia/homescreen/apps_menu/FolderPopup;->closeEditor()V

    goto :goto_0

    :cond_not_down
    const/4 v4, 0x2

    if-ne v1, v4, :cond_check_up

    iget-object v4, p0, Lcom/nokia/homescreen/apps_menu/FolderPopup;->mDragOutItem:Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    if-eqz v4, :cond_0

    iget-boolean v4, p0, Lcom/nokia/homescreen/apps_menu/FolderPopup;->mDragOutTriggered:Z

    if-nez v4, :cond_0

    iget v4, p0, Lcom/nokia/homescreen/apps_menu/FolderPopup;->mDragDownX:I

    sub-int v4, v2, v4

    invoke-static {v4}, Ljava/lang/Math;->abs(I)I

    move-result v4

    const/16 v0, 0x18

    if-gt v4, v0, :cond_moved

    iget v4, p0, Lcom/nokia/homescreen/apps_menu/FolderPopup;->mDragDownY:I

    sub-int v4, v3, v4

    invoke-static {v4}, Ljava/lang/Math;->abs(I)I

    move-result v4

    if-le v4, v0, :cond_0

    :cond_moved
    invoke-direct {p0, v2, v3}, Lcom/nokia/homescreen/apps_menu/FolderPopup;->isOutsideFolderCard(II)Z

    move-result v4

    if-eqz v4, :cond_0

    iput-boolean v6, p0, Lcom/nokia/homescreen/apps_menu/FolderPopup;->mDragOutTriggered:Z

    invoke-static {p1}, Landroid/view/MotionEvent;->obtain(Landroid/view/MotionEvent;)Landroid/view/MotionEvent;

    move-result-object v0

    if-eqz v0, :cond_skip_cancel

    const/4 v4, 0x3

    invoke-virtual {v0, v4}, Landroid/view/MotionEvent;->setAction(I)V

    invoke-super {p0, v0}, Landroid/app/Activity;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    invoke-virtual {v0}, Landroid/view/MotionEvent;->recycle()V

    :cond_skip_cancel
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/FolderPopup;->mStorage:Lcom/nokia/homescreen/apps_menu/AppsMenuContent;

    if-eqz v0, :cond_skip_extract

    iget-object v4, p0, Lcom/nokia/homescreen/apps_menu/FolderPopup;->mDragOutItem:Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    iget v2, p0, Lcom/nokia/homescreen/apps_menu/FolderPopup;->mFolderId:I

    invoke-virtual {v0, v4, v2}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->extractFromFolderToHome(Lcom/nokia/homescreen/apps_menu/items/ItemStructure;I)Z

    :cond_skip_extract
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/nokia/homescreen/apps_menu/FolderPopup;->mDragOutItem:Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    invoke-virtual {p0, v5, v5}, Landroid/app/Activity;->overridePendingTransition(II)V

    return v6

    :cond_check_up
    if-eq v1, v6, :cond_reset_drag

    const/4 v4, 0x3

    if-ne v1, v4, :cond_0

    :cond_reset_drag
    const/4 v4, 0x0

    iput-object v4, p0, Lcom/nokia/homescreen/apps_menu/FolderPopup;->mDragOutItem:Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    iput-boolean v5, p0, Lcom/nokia/homescreen/apps_menu/FolderPopup;->mDragOutTriggered:Z

    :cond_0
    :goto_0
    invoke-super {p0, p1}, Landroid/app/Activity;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v1

    return v1
.end method

.method public onAction(Landroid/view/View;I)V
    .locals 8
    .param p1, "view"    # Landroid/view/View;
    .param p2, "action"    # I

    .prologue
    .line 168
    move-object v3, p1

    check-cast v3, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;

    .line 169
    .local v3, "item":Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;
    invoke-virtual {v3}, Lcom/nokia/homescreen/views/ContentItemView;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    .line 171
    .local v0, "data":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    iget v5, v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->type:I

    const/4 v6, 0x6

    if-eq v5, v6, :cond_0

    .line 172
    const/4 v5, 0x2

    if-ne v5, p2, :cond_1

    .line 173
    invoke-virtual {p0, p1}, Landroid/app/Activity;->openContextMenu(Landroid/view/View;)V

    .line 196
    :cond_0
    :goto_0
    return-void

    .line 175
    :cond_1
    const/4 v5, 0x1

    if-ne v5, p2, :cond_0

    .line 176
    iget-object v5, v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->source:Ljava/lang/String;

    if-eqz v5, :cond_3

    .line 177
    const/4 v2, 0x0

    .line 178
    .local v2, "intent":Landroid/content/Intent;
    iget-object v5, p0, Lcom/nokia/homescreen/apps_menu/FolderPopup;->mContext:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v4

    .line 179
    .local v4, "pm":Landroid/content/pm/PackageManager;
    iget-object v5, v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->source:Ljava/lang/String;

    invoke-virtual {v4, v5}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v2

    .line 180
    if-eqz v2, :cond_3

    .line 181
    iget-object v5, v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->activity:Ljava/lang/String;

    if-eqz v5, :cond_2

    .line 182
    new-instance v5, Landroid/content/ComponentName;

    iget-object v6, v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->source:Ljava/lang/String;

    iget-object v7, v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->activity:Ljava/lang/String;

    invoke-direct {v5, v6, v7}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v2, v5}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 183
    const/high16 v5, 0x200000

    invoke-virtual {v2, v5}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 186
    :cond_2
    :try_start_0
    iget-object v5, p0, Lcom/nokia/homescreen/apps_menu/FolderPopup;->mContext:Landroid/content/Context;

    invoke-virtual {v5, v2}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    invoke-static {p0}, Lcom/nokia/homescreen/LauncherActivity;->applyAppOpenTransition(Landroid/content/Context;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 193
    .end local v2    # "intent":Landroid/content/Intent;
    .end local v4    # "pm":Landroid/content/pm/PackageManager;
    :cond_3
    :goto_1
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    goto :goto_0

    .line 187
    .restart local v2    # "intent":Landroid/content/Intent;
    .restart local v4    # "pm":Landroid/content/pm/PackageManager;
    :catch_0
    move-exception v1

    .line 188
    .local v1, "error":Ljava/lang/Exception;
    iget-object v5, p0, Lcom/nokia/homescreen/apps_menu/FolderPopup;->mContext:Landroid/content/Context;

    const v6, 0x7f0a0026

    const/4 v7, 0x0

    invoke-static {v5, v6, v7}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v5

    invoke-virtual {v5}, Landroid/widget/Toast;->show()V

    goto :goto_1
.end method

.method public onActionModeFinished(Landroid/view/ActionMode;)V
    .locals 1
    .param p1, "mode"    # Landroid/view/ActionMode;

    .prologue
    .line 143
    invoke-super {p0, p1}, Landroid/app/Activity;->onActionModeFinished(Landroid/view/ActionMode;)V

    .line 144
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/nokia/homescreen/apps_menu/FolderPopup;->mActionBarVisible:Z

    .line 145
    return-void
.end method

.method public onActionModeStarted(Landroid/view/ActionMode;)V
    .locals 1
    .param p1, "mode"    # Landroid/view/ActionMode;

    .prologue
    .line 137
    invoke-super {p0, p1}, Landroid/app/Activity;->onActionModeStarted(Landroid/view/ActionMode;)V

    .line 138
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/nokia/homescreen/apps_menu/FolderPopup;->mActionBarVisible:Z

    .line 139
    return-void
.end method

.method public onContextItemSelected(Landroid/view/MenuItem;)Z
    .locals 12
    .param p1, "item"    # Landroid/view/MenuItem;

    .prologue
    const/4 v8, 0x1

    .line 234
    invoke-interface {p1}, Landroid/view/MenuItem;->getMenuInfo()Landroid/view/ContextMenu$ContextMenuInfo;

    move-result-object v4

    check-cast v4, Landroid/widget/AdapterView$AdapterContextMenuInfo;

    .line 235
    .local v4, "info":Landroid/widget/AdapterView$AdapterContextMenuInfo;
    iget-object v0, v4, Landroid/widget/AdapterView$AdapterContextMenuInfo;->targetView:Landroid/view/View;

    check-cast v0, Lcom/nokia/homescreen/apps_menu/items/AppsFolderShortcut;

    .line 236
    .local v0, "appItem":Lcom/nokia/homescreen/apps_menu/items/AppsFolderShortcut;
    const/4 v3, 0x0

    .line 237
    .local v3, "handled":Z
    if-eqz v0, :cond_0

    .line 238
    invoke-virtual {v0}, Lcom/nokia/homescreen/views/ContentItemView;->getTag()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    .line 239
    .local v2, "data":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    if-eqz v2, :cond_0

    .line 240
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v9

    packed-switch v9, :pswitch_data_0

    .line 267
    .end local v2    # "data":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    :cond_0
    :goto_0
    :pswitch_0
    if-eqz v3, :cond_1

    .line 270
    :goto_1
    return v8

    .line 242
    .restart local v2    # "data":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    :pswitch_1
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5, v8}, Ljava/util/ArrayList;-><init>(I)V

    .line 243
    .local v5, "items":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/nokia/homescreen/apps_menu/items/ItemStructure;>;"
    iput v8, v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->height:I

    .line 244
    iput v8, v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->width:I

    .line 245
    iget-object v9, p0, Lcom/nokia/homescreen/apps_menu/FolderPopup;->mStorage:Lcom/nokia/homescreen/apps_menu/AppsMenuContent;

    invoke-virtual {v9, v2}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->setPositionForPinnedItem(Lcom/nokia/homescreen/apps_menu/items/ItemStructure;)V

    .line 246
    invoke-virtual {v5, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 247
    iget-object v9, p0, Lcom/nokia/homescreen/apps_menu/FolderPopup;->mStorage:Lcom/nokia/homescreen/apps_menu/AppsMenuContent;

    invoke-virtual {v9, v5, v8, v8}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->updateItems(Ljava/util/ArrayList;ZI)V

    .line 248
    const/4 v3, 0x1

    .line 249
    goto :goto_0

    .line 251
    .end local v5    # "items":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/nokia/homescreen/apps_menu/items/ItemStructure;>;"
    :pswitch_2
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "package:"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    iget-object v10, v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->source:Ljava/lang/String;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v6

    .line 252
    .local v6, "packageURI":Landroid/net/Uri;
    new-instance v7, Landroid/content/Intent;

    const-string v9, "android.intent.action.DELETE"

    invoke-direct {v7, v9, v6}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 253
    .local v7, "uninstallIntent":Landroid/content/Intent;
    iget-object v9, p0, Lcom/nokia/homescreen/apps_menu/FolderPopup;->mContext:Landroid/content/Context;

    invoke-virtual {v9, v7}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 254
    const/4 v3, 0x1

    .line 255
    goto :goto_0

    .line 257
    .end local v6    # "packageURI":Landroid/net/Uri;
    .end local v7    # "uninstallIntent":Landroid/content/Intent;
    :pswitch_3
    iget-object v9, p0, Lcom/nokia/homescreen/apps_menu/FolderPopup;->mStorage:Lcom/nokia/homescreen/apps_menu/AppsMenuContent;

    if-eqz v9, :cond_rem_done

    iget v10, p0, Lcom/nokia/homescreen/apps_menu/FolderPopup;->mFolderId:I

    invoke-virtual {v9, v2, v10}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->extractFromFolderToHome(Lcom/nokia/homescreen/apps_menu/items/ItemStructure;I)Z

    iget v10, p0, Lcom/nokia/homescreen/apps_menu/FolderPopup;->mFolderId:I

    invoke-virtual {v9, v10}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->countFolderItems(I)I

    move-result v10

    if-gtz v10, :cond_rem_refresh

    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    goto :goto_0

    :cond_rem_refresh
    iget v10, p0, Lcom/nokia/homescreen/apps_menu/FolderPopup;->mFolderId:I

    const/16 v11, 0x9

    invoke-virtual {v9, v10, v11}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->getFolderItems(II)Landroid/database/Cursor;

    move-result-object v1

    iget-object v9, p0, Lcom/nokia/homescreen/apps_menu/FolderPopup;->mAdapter:Lcom/nokia/homescreen/apps_menu/AppsMenuAdapter;

    if-eqz v9, :cond_rem_done

    invoke-virtual {v9, v1}, Lcom/nokia/homescreen/apps_menu/AppsMenuAdapter;->changeCursor(Landroid/database/Cursor;)V

    :cond_rem_done
    const/4 v3, 0x1

    goto :goto_0

    .line 270
    .end local v1    # "cursor":Landroid/database/Cursor;
    .end local v2    # "data":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    :cond_1
    invoke-super {p0, p1}, Landroid/app/Activity;->onContextItemSelected(Landroid/view/MenuItem;)Z

    move-result v8

    goto :goto_1

    .line 240
    :pswitch_data_0
    .packed-switch 0x7f080050
        :pswitch_1
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_3
        :pswitch_2
    .end packed-switch
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 8
    .param p1, "state"    # Landroid/os/Bundle;

    .prologue
    const v6, 0x7f080013

    const/4 v7, 0x1

    .line 66
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 67
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    .line 68
    .local v1, "intent":Landroid/content/Intent;
    if-eqz v1, :cond_1

    invoke-virtual {v1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v3

    .line 70
    .local v3, "params":Landroid/os/Bundle;
    :goto_0
    if-eqz v3, :cond_2

    .line 71
    iput-object p0, p0, Lcom/nokia/homescreen/apps_menu/FolderPopup;->mContext:Landroid/content/Context;

    .line 72
    const v4, 0x7f030003

    invoke-virtual {p0, v4}, Landroid/app/Activity;->setContentView(I)V

    .line 73
    invoke-virtual {p0, v6}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v4

    invoke-virtual {p0, v4}, Landroid/app/Activity;->registerForContextMenu(Landroid/view/View;)V

    .line 75
    const v4, 0x7f080009

    invoke-virtual {p0, v4}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Lcom/nokia/homescreen/apps_menu/FolderTitle;

    iput-object v4, p0, Lcom/nokia/homescreen/apps_menu/FolderPopup;->mEditbox:Lcom/nokia/homescreen/apps_menu/FolderTitle;

    .line 76
    iget-object v4, p0, Lcom/nokia/homescreen/apps_menu/FolderPopup;->mEditbox:Lcom/nokia/homescreen/apps_menu/FolderTitle;

    new-instance v5, Lcom/nokia/homescreen/apps_menu/FolderPopup$1;

    invoke-direct {v5, p0}, Lcom/nokia/homescreen/apps_menu/FolderPopup$1;-><init>(Lcom/nokia/homescreen/apps_menu/FolderPopup;)V

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    .line 87
    iget-object v5, p0, Lcom/nokia/homescreen/apps_menu/FolderPopup;->mEditbox:Lcom/nokia/homescreen/apps_menu/FolderTitle;

    const v4, 0x7f08000a

    invoke-virtual {p0, v4}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/ImageView;

    invoke-virtual {v5, v4}, Lcom/nokia/homescreen/apps_menu/FolderTitle;->init(Landroid/widget/ImageView;)V

    .line 89
    const-string v4, "id"

    invoke-virtual {v3, v4}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v4

    iput v4, p0, Lcom/nokia/homescreen/apps_menu/FolderPopup;->mFolderId:I

    .line 90
    const-string v4, "name"

    invoke-virtual {v3, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 91
    .local v2, "name":Ljava/lang/String;
    iget-object v4, p0, Lcom/nokia/homescreen/apps_menu/FolderPopup;->mEditbox:Lcom/nokia/homescreen/apps_menu/FolderTitle;

    invoke-virtual {v4, v2}, Lcom/nokia/homescreen/apps_menu/FolderTitle;->setTitle(Ljava/lang/String;)V

    .line 93
    const-string v4, "rename"

    invoke-virtual {v3, v4}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v4

    if-ne v7, v4, :cond_0

    .line 94
    iget-object v4, p0, Lcom/nokia/homescreen/apps_menu/FolderPopup;->mEditbox:Lcom/nokia/homescreen/apps_menu/FolderTitle;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/widget/EditText;->setSelection(I)V

    .line 95
    iget-object v4, p0, Lcom/nokia/homescreen/apps_menu/FolderPopup;->mEditbox:Lcom/nokia/homescreen/apps_menu/FolderTitle;

    invoke-virtual {v4, v7}, Lcom/nokia/homescreen/apps_menu/FolderTitle;->setCursorVisiblity(Z)V

    .line 96
    iget-object v4, p0, Lcom/nokia/homescreen/apps_menu/FolderPopup;->mEditbox:Lcom/nokia/homescreen/apps_menu/FolderTitle;

    invoke-virtual {v4, v7}, Lcom/nokia/homescreen/apps_menu/FolderTitle;->setEditMode(Z)V

    .line 97
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v4

    const/16 v5, 0x24

    invoke-virtual {v4, v5}, Landroid/view/Window;->setSoftInputMode(I)V

    .line 100
    :cond_0
    const v4, 0x7f080008

    invoke-virtual {p0, v4}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v4

    iput-object v4, p0, Lcom/nokia/homescreen/apps_menu/FolderPopup;->mHeader:Landroid/view/View;

    .line 101
    invoke-virtual {p0, v6}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/GridView;

    iput-object v4, p0, Lcom/nokia/homescreen/apps_menu/FolderPopup;->mMenuGrid:Landroid/widget/GridView;

    .line 103
    iget-object v4, p0, Lcom/nokia/homescreen/apps_menu/FolderPopup;->mContext:Landroid/content/Context;

    invoke-static {v4}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->getInstance(Landroid/content/Context;)Lcom/nokia/homescreen/apps_menu/AppsMenuContent;

    move-result-object v4

    iput-object v4, p0, Lcom/nokia/homescreen/apps_menu/FolderPopup;->mStorage:Lcom/nokia/homescreen/apps_menu/AppsMenuContent;

    .line 104
    iget-object v4, p0, Lcom/nokia/homescreen/apps_menu/FolderPopup;->mStorage:Lcom/nokia/homescreen/apps_menu/AppsMenuContent;

    iget v5, p0, Lcom/nokia/homescreen/apps_menu/FolderPopup;->mFolderId:I

    const/16 v6, 0x9

    invoke-virtual {v4, v5, v6}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->getFolderItems(II)Landroid/database/Cursor;

    move-result-object v0

    .line 106
    .local v0, "cursor":Landroid/database/Cursor;
    new-instance v4, Lcom/nokia/homescreen/apps_menu/AppsMenuAdapter;

    iget-object v5, p0, Lcom/nokia/homescreen/apps_menu/FolderPopup;->mContext:Landroid/content/Context;

    const/4 v6, 0x0

    invoke-direct {v4, v5, v0, v6}, Lcom/nokia/homescreen/apps_menu/AppsMenuAdapter;-><init>(Landroid/content/Context;Landroid/database/Cursor;I)V

    iput-object v4, p0, Lcom/nokia/homescreen/apps_menu/FolderPopup;->mAdapter:Lcom/nokia/homescreen/apps_menu/AppsMenuAdapter;

    .line 107
    iget-object v4, p0, Lcom/nokia/homescreen/apps_menu/FolderPopup;->mAdapter:Lcom/nokia/homescreen/apps_menu/AppsMenuAdapter;

    invoke-virtual {v4, v7}, Lcom/nokia/homescreen/apps_menu/AppsMenuAdapter;->setStyle(I)V

    .line 108
    iget-object v4, p0, Lcom/nokia/homescreen/apps_menu/FolderPopup;->mAdapter:Lcom/nokia/homescreen/apps_menu/AppsMenuAdapter;

    invoke-virtual {v4, p0}, Lcom/nokia/homescreen/apps_menu/AppsMenuAdapter;->setItemActionListener(Lcom/nokia/homescreen/views/ContentItemView$OnActionListener;)V

    .line 110
    iget-object v4, p0, Lcom/nokia/homescreen/apps_menu/FolderPopup;->mMenuGrid:Landroid/widget/GridView;

    iget-object v5, p0, Lcom/nokia/homescreen/apps_menu/FolderPopup;->mAdapter:Lcom/nokia/homescreen/apps_menu/AppsMenuAdapter;

    invoke-virtual {v4, v5}, Landroid/widget/GridView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 115
    .end local v0    # "cursor":Landroid/database/Cursor;
    .end local v2    # "name":Ljava/lang/String;
    :goto_1
    return-void

    .line 68
    .end local v3    # "params":Landroid/os/Bundle;
    :cond_1
    const/4 v3, 0x0

    goto/16 :goto_0

    .line 113
    .restart local v3    # "params":Landroid/os/Bundle;
    :cond_2
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    goto :goto_1
.end method

.method public onCreateContextMenu(Landroid/view/ContextMenu;Landroid/view/View;Landroid/view/ContextMenu$ContextMenuInfo;)V
    .locals 10
    .param p1, "menu"    # Landroid/view/ContextMenu;
    .param p2, "v"    # Landroid/view/View;
    .param p3, "menuInfo"    # Landroid/view/ContextMenu$ContextMenuInfo;

    .prologue
    const/4 v7, 0x1

    const/4 v8, 0x0

    .line 200
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onCreateContextMenu(Landroid/view/ContextMenu;Landroid/view/View;Landroid/view/ContextMenu$ContextMenuInfo;)V

    .line 202
    const/4 v1, 0x0

    .line 204
    .local v1, "aMenuInfo":Landroid/widget/AdapterView$AdapterContextMenuInfo;
    :try_start_0
    move-object v0, p3

    check-cast v0, Landroid/widget/AdapterView$AdapterContextMenuInfo;

    move-object v1, v0
    :try_end_0
    .catch Ljava/lang/ClassCastException; {:try_start_0 .. :try_end_0} :catch_0

    .line 210
    :goto_0
    if-eqz v1, :cond_0

    .line 211
    iget-object v6, p0, Lcom/nokia/homescreen/apps_menu/FolderPopup;->mContext:Landroid/content/Context;

    check-cast v6, Landroid/app/Activity;

    invoke-virtual {v6}, Landroid/app/Activity;->getMenuInflater()Landroid/view/MenuInflater;

    move-result-object v4

    .line 212
    .local v4, "inflater":Landroid/view/MenuInflater;
    const/high16 v6, 0x7f0b0000

    invoke-virtual {v4, v6, p1}, Landroid/view/MenuInflater;->inflate(ILandroid/view/Menu;)V

    .line 214
    iget-object v6, v1, Landroid/widget/AdapterView$AdapterContextMenuInfo;->targetView:Landroid/view/View;

    check-cast v6, Lcom/nokia/homescreen/apps_menu/items/AppsFolderShortcut;

    check-cast v6, Lcom/nokia/homescreen/apps_menu/items/AppsFolderShortcut;

    invoke-virtual {v6}, Lcom/nokia/homescreen/views/ContentItemView;->getTag()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    .line 215
    .local v2, "data":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    if-eqz v2, :cond_0

    .line 216
    const v6, 0x7f080050

    invoke-interface {p1, v6}, Landroid/view/ContextMenu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v5

    .line 217
    .local v5, "item":Landroid/view/MenuItem;
    iget v6, v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posX:I

    const/4 v9, -0x1

    if-ne v6, v9, :cond_1

    move v6, v7

    :goto_1
    invoke-interface {v5, v6}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 218
    const v6, 0x7f080055

    invoke-interface {p1, v6}, Landroid/view/ContextMenu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v5

    .line 219
    invoke-virtual {v2}, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->hasUninstallOption()Z

    move-result v6

    invoke-interface {v5, v6}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 220
    const v6, 0x7f080052

    invoke-interface {p1, v6}, Landroid/view/ContextMenu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v5

    .line 221
    invoke-interface {v5, v8}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 222
    const v6, 0x7f080053

    invoke-interface {p1, v6}, Landroid/view/ContextMenu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v5

    .line 223
    invoke-interface {v5, v8}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 224
    const v6, 0x7f080051

    invoke-interface {p1, v6}, Landroid/view/ContextMenu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v5

    .line 225
    invoke-interface {v5, v8}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 226
    const v6, 0x7f080054

    invoke-interface {p1, v6}, Landroid/view/ContextMenu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v5

    .line 227
    iget v6, v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->type:I

    const/4 v9, 0x6

    if-eq v6, v9, :cond_2

    :goto_2
    invoke-interface {v5, v7}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 230
    .end local v2    # "data":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    .end local v4    # "inflater":Landroid/view/MenuInflater;
    .end local v5    # "item":Landroid/view/MenuItem;
    :cond_0
    return-void

    .line 206
    :catch_0
    move-exception v3

    .line 207
    .local v3, "e":Ljava/lang/ClassCastException;
    const/4 v1, 0x0

    goto :goto_0

    .end local v3    # "e":Ljava/lang/ClassCastException;
    .restart local v2    # "data":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    .restart local v4    # "inflater":Landroid/view/MenuInflater;
    .restart local v5    # "item":Landroid/view/MenuItem;
    :cond_1
    move v6, v8

    .line 217
    goto :goto_1

    :cond_2
    move v7, v8

    .line 227
    goto :goto_2
.end method

.method protected onDestroy()V
    .locals 2

    .prologue
    .line 158
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 161
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/FolderPopup;->mAdapter:Lcom/nokia/homescreen/apps_menu/AppsMenuAdapter;

    if-eqz v0, :cond_0

    .line 162
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/FolderPopup;->mAdapter:Lcom/nokia/homescreen/apps_menu/AppsMenuAdapter;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/nokia/homescreen/apps_menu/AppsMenuAdapter;->changeCursor(Landroid/database/Cursor;)V

    .line 164
    :cond_0
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1
    .param p1, "event"    # Landroid/view/MotionEvent;

    .prologue
    .line 149
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_0

    .line 151
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    .line 153
    :cond_0
    invoke-super {p0, p1}, Landroid/app/Activity;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    return v0
.end method
