.class public Lcom/nokia/homescreen/apps_menu/FolderView;
.super Landroid/widget/LinearLayout;
.source "FolderView.java"

# interfaces
.implements Landroid/view/View$OnDragListener;
.implements Lcom/nokia/homescreen/views/ContentView$OnItemActionListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/nokia/homescreen/apps_menu/FolderView$AutoScroller;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String;

.field private static mTileAlarm:Ljava/lang/String;

.field private static mTileBadges:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field private static mTileMissedCalls:I

.field private static mTileNewEmails:I


# instance fields
.field private mActiveItem:Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

.field private mAdapter:Lcom/nokia/homescreen/apps_menu/AppsMenuAdapter;

.field private mAppNotAvailableDialog:Landroid/app/AlertDialog;

.field private mAutoScroller:Lcom/nokia/homescreen/apps_menu/FolderView$AutoScroller;

.field private mCellSize:I

.field private mContext:Landroid/content/Context;

.field private mDragId:I

.field private mDragPrevX:I

.field private mDragPrevY:I

.field private mDragStartPoint:Landroid/graphics/Point;

.field private mEditMode:Z

.field private mEditModeChangeListener:Lcom/nokia/homescreen/IEditModeChanged;

.field private mFolderId:I

.field private mGridView:Lcom/nokia/homescreen/apps_menu/MenuGridView;

.field private mNoSpaceDialog:Landroid/app/AlertDialog;

.field private final mOutsideClick:Landroid/view/View$OnClickListener;

.field private final mOutsideLongClick:Landroid/view/View$OnLongClickListener;

.field private mResizeXChange:I

.field private mResizeYChange:I

.field private mResizedWidget:Lcom/nokia/homescreen/apps_menu/items/AppsMenuWidget;

.field private mScroll:Lcom/nokia/homescreen/views/CustomScrollView;

.field private mStorage:Lcom/nokia/homescreen/apps_menu/AppsMenuContent;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 68
    const-class v0, Lcom/nokia/homescreen/apps_menu/FolderView;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/nokia/homescreen/apps_menu/FolderView;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    const/4 v1, -0x1

    const/4 v0, 0x0

    .line 105
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 78
    iput v1, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mFolderId:I

    .line 81
    iput-boolean v0, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mEditMode:Z

    .line 91
    iput v1, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mDragId:I

    .line 99
    iput v0, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mResizeXChange:I

    .line 100
    iput v0, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mResizeYChange:I

    .line 494
    new-instance v0, Lcom/nokia/homescreen/apps_menu/FolderView$2;

    invoke-direct {v0, p0}, Lcom/nokia/homescreen/apps_menu/FolderView$2;-><init>(Lcom/nokia/homescreen/apps_menu/FolderView;)V

    iput-object v0, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mOutsideClick:Landroid/view/View$OnClickListener;

    .line 501
    new-instance v0, Lcom/nokia/homescreen/apps_menu/FolderView$3;

    invoke-direct {v0, p0}, Lcom/nokia/homescreen/apps_menu/FolderView$3;-><init>(Lcom/nokia/homescreen/apps_menu/FolderView;)V

    iput-object v0, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mOutsideLongClick:Landroid/view/View$OnLongClickListener;

    .line 107
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 5
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;

    .prologue
    const/4 v2, -0x1

    const/4 v4, 0x0

    .line 110
    invoke-direct {p0, p1, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 78
    iput v2, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mFolderId:I

    .line 81
    iput-boolean v4, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mEditMode:Z

    .line 91
    iput v2, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mDragId:I

    .line 99
    iput v4, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mResizeXChange:I

    .line 100
    iput v4, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mResizeYChange:I

    .line 494
    new-instance v2, Lcom/nokia/homescreen/apps_menu/FolderView$2;

    invoke-direct {v2, p0}, Lcom/nokia/homescreen/apps_menu/FolderView$2;-><init>(Lcom/nokia/homescreen/apps_menu/FolderView;)V

    iput-object v2, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mOutsideClick:Landroid/view/View$OnClickListener;

    .line 501
    new-instance v2, Lcom/nokia/homescreen/apps_menu/FolderView$3;

    invoke-direct {v2, p0}, Lcom/nokia/homescreen/apps_menu/FolderView$3;-><init>(Lcom/nokia/homescreen/apps_menu/FolderView;)V

    iput-object v2, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mOutsideLongClick:Landroid/view/View$OnLongClickListener;

    .line 113
    iput-object p1, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mContext:Landroid/content/Context;

    .line 114
    iget-object v2, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mContext:Landroid/content/Context;

    invoke-static {v2}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->getInstance(Landroid/content/Context;)Lcom/nokia/homescreen/apps_menu/AppsMenuContent;

    move-result-object v2

    iput-object v2, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mStorage:Lcom/nokia/homescreen/apps_menu/AppsMenuContent;

    .line 116
    iget-object v2, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mContext:Landroid/content/Context;

    const-string v3, "layout_inflater"

    invoke-virtual {v2, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/LayoutInflater;

    .line 117
    .local v0, "inflater":Landroid/view/LayoutInflater;
    const v2, 0x7f030013

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3, v4}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v1

    .line 119
    .local v1, "view":Landroid/view/View;
    const v2, 0x7f08002d

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lcom/nokia/homescreen/views/CustomScrollView;

    iput-object v2, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mScroll:Lcom/nokia/homescreen/views/CustomScrollView;

    .line 121
    const v2, 0x7f080013

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lcom/nokia/homescreen/apps_menu/MenuGridView;

    iput-object v2, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mGridView:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    .line 122
    iget-object v2, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mGridView:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    iget-object v3, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mOutsideClick:Landroid/view/View$OnClickListener;

    invoke-virtual {v2, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 123
    iget-object v2, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mGridView:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    iget-object v3, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mOutsideLongClick:Landroid/view/View$OnLongClickListener;

    invoke-virtual {v2, v3}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 125
    iget-object v2, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mGridView:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    iget-object v3, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mScroll:Lcom/nokia/homescreen/views/CustomScrollView;

    invoke-virtual {v2, v3}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->setScroller(Lcom/nokia/homescreen/views/CustomScrollView;)V

    .line 126
    iget-object v2, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mContext:Landroid/content/Context;

    invoke-static {v2}, Lcom/nokia/homescreen/apps_menu/HomeConfig;->getTileCellSize(Landroid/content/Context;)I

    move-result v2

    iput v2, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mCellSize:I

    .line 127
    invoke-virtual {p0, p0}, Landroid/view/View;->setOnDragListener(Landroid/view/View$OnDragListener;)V

    .line 128
    invoke-super {p0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 129
    return-void
.end method

.method static synthetic access$002(Lcom/nokia/homescreen/apps_menu/FolderView;Landroid/app/AlertDialog;)Landroid/app/AlertDialog;
    .locals 0
    .param p0, "x0"    # Lcom/nokia/homescreen/apps_menu/FolderView;
    .param p1, "x1"    # Landroid/app/AlertDialog;

    .prologue
    .line 66
    iput-object p1, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mAppNotAvailableDialog:Landroid/app/AlertDialog;

    return-object p1
.end method

.method static synthetic access$100(Lcom/nokia/homescreen/apps_menu/FolderView;)Z
    .locals 1
    .param p0, "x0"    # Lcom/nokia/homescreen/apps_menu/FolderView;

    .prologue
    .line 66
    iget-boolean v0, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mEditMode:Z

    return v0
.end method

.method static synthetic access$202(Lcom/nokia/homescreen/apps_menu/FolderView;Landroid/app/AlertDialog;)Landroid/app/AlertDialog;
    .locals 0
    .param p0, "x0"    # Lcom/nokia/homescreen/apps_menu/FolderView;
    .param p1, "x1"    # Landroid/app/AlertDialog;

    .prologue
    .line 66
    iput-object p1, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mNoSpaceDialog:Landroid/app/AlertDialog;

    return-object p1
.end method

.method static synthetic access$300(Lcom/nokia/homescreen/apps_menu/FolderView;)Lcom/nokia/homescreen/apps_menu/items/AppsMenuWidget;
    .locals 1
    .param p0, "x0"    # Lcom/nokia/homescreen/apps_menu/FolderView;

    .prologue
    .line 66
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mResizedWidget:Lcom/nokia/homescreen/apps_menu/items/AppsMenuWidget;

    return-object v0
.end method

.method static synthetic access$400(Lcom/nokia/homescreen/apps_menu/FolderView;)I
    .locals 1
    .param p0, "x0"    # Lcom/nokia/homescreen/apps_menu/FolderView;

    .prologue
    .line 66
    iget v0, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mResizeYChange:I

    return v0
.end method

.method static synthetic access$402(Lcom/nokia/homescreen/apps_menu/FolderView;I)I
    .locals 0
    .param p0, "x0"    # Lcom/nokia/homescreen/apps_menu/FolderView;
    .param p1, "x1"    # I

    .prologue
    .line 66
    iput p1, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mResizeYChange:I

    return p1
.end method

.method static synthetic access$500(Lcom/nokia/homescreen/apps_menu/FolderView;)Lcom/nokia/homescreen/apps_menu/MenuGridView;
    .locals 1
    .param p0, "x0"    # Lcom/nokia/homescreen/apps_menu/FolderView;

    .prologue
    .line 66
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mGridView:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    return-object v0
.end method

.method private getItemCount()I
    .locals 1

    .prologue
    .line 238
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mAdapter:Lcom/nokia/homescreen/apps_menu/AppsMenuAdapter;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mAdapter:Lcom/nokia/homescreen/apps_menu/AppsMenuAdapter;

    invoke-virtual {v0}, Landroid/support/v4/widget/CursorAdapter;->getCount()I

    move-result v0

    if-lez v0, :cond_0

    .line 239
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mGridView:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    .line 241
    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private getTileView(Landroid/content/ComponentName;)Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcut;
    .locals 5
    .param p1, "component"    # Landroid/content/ComponentName;

    .prologue
    .line 615
    const/4 v2, 0x0

    .local v2, "n":I
    :goto_0
    invoke-direct {p0}, Lcom/nokia/homescreen/apps_menu/FolderView;->getItemCount()I

    move-result v3

    if-ge v2, v3, :cond_1

    .line 616
    iget-object v3, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mGridView:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    invoke-virtual {v3, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;

    .line 617
    .local v1, "item":Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;
    if-eqz v1, :cond_0

    .line 618
    invoke-virtual {v1}, Lcom/nokia/homescreen/views/ContentItemView;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    .line 619
    .local v0, "data":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    iget v3, v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->type:I

    const/4 v4, 0x1

    if-ne v3, v4, :cond_0

    iget-object v3, v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->activity:Ljava/lang/String;

    if-eqz v3, :cond_0

    iget-object v3, v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->activity:Ljava/lang/String;

    invoke-virtual {p1}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 621
    check-cast v1, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcut;

    .line 625
    .end local v0    # "data":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    .end local v1    # "item":Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;
    :goto_1
    return-object v1

    .line 615
    .restart local v1    # "item":Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;
    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 625
    .end local v1    # "item":Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;
    :cond_1
    const/4 v1, 0x0

    goto :goto_1
.end method

.method private homePageHasSpace()Z
    .locals 2

    .prologue
    .line 531
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mContext:Landroid/content/Context;

    new-instance v1, Lcom/nokia/homescreen/apps_menu/FolderView$4;

    invoke-direct {v1, p0}, Lcom/nokia/homescreen/apps_menu/FolderView$4;-><init>(Lcom/nokia/homescreen/apps_menu/FolderView;)V

    invoke-static {v0, v1}, Lcom/nokia/homescreen/utils/Utils;->checkHomePageSpace(Landroid/content/Context;Landroid/content/DialogInterface$OnDismissListener;)Landroid/app/AlertDialog;

    move-result-object v0

    iput-object v0, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mNoSpaceDialog:Landroid/app/AlertDialog;

    .line 537
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mNoSpaceDialog:Landroid/app/AlertDialog;

    if-nez v0, :cond_0

    .line 538
    const/4 v0, 0x1

    .line 540
    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private launchItem(Lcom/nokia/homescreen/apps_menu/items/ItemStructure;Landroid/graphics/Rect;)V
    .locals 6

    .prologue
    const/4 v5, 0x2

    const/4 v4, 0x0

    .line 416
    .line 417
    iget v0, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->type:I

    packed-switch v0, :pswitch_data_0

    .line 472
    :cond_0
    :goto_0
    :pswitch_0
    return-void

    .line 419
    :pswitch_1
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mContext:Landroid/content/Context;

    const-class v2, Lcom/nokia/homescreen/apps_menu/FolderPopup;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 421
    const/high16 v1, 0x40000000    # 2.0f

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 422
    const-string v1, "id"

    iget v2, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->id:I

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 423
    const-string v1, "name"

    iget-object v2, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->name:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 424
    iget-object v1, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mContext:Landroid/content/Context;

    invoke-virtual {v1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    .line 428
    :pswitch_2
    iget-boolean v0, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->available:Z

    if-eqz v0, :cond_3

    .line 429
    iget-object v0, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->source:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 430
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 431
    iget-object v1, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->source:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 432
    if-eqz v0, :cond_0

    .line 433
    iget v1, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->type:I

    if-eq v1, v5, :cond_2

    iget-object v1, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->activity:Ljava/lang/String;

    if-eqz v1, :cond_2

    .line 434
    sget v1, Lcom/nokia/homescreen/apps_menu/FolderView;->mTileMissedCalls:I

    if-lez v1, :cond_1

    iget-object v1, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->source:Ljava/lang/String;

    sget-object v2, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->APP_PHONE:Landroid/content/ComponentName;

    invoke-virtual {v2}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 438
    const-string v1, "vnd.android.cursor.dir/calls"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 440
    :cond_1
    new-instance v1, Landroid/content/ComponentName;

    iget-object v2, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->source:Ljava/lang/String;

    iget-object v3, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->activity:Ljava/lang/String;

    invoke-direct {v1, v2, v3}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 442
    :cond_2
    const/high16 v1, 0x10200000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 446
    :try_start_0
    iget-object v1, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mContext:Landroid/content/Context;

    invoke-virtual {v1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    invoke-static {v1}, Lcom/nokia/homescreen/LauncherActivity;->applyAppOpenTransition(Landroid/content/Context;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 447
    :catch_0
    move-exception v0

    .line 448
    iget v0, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->type:I

    if-eq v0, v5, :cond_0

    .line 449
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mContext:Landroid/content/Context;

    const v1, 0x7f0a0026

    invoke-static {v0, v1, v4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto :goto_0

    .line 456
    :cond_3
    invoke-direct {p0}, Lcom/nokia/homescreen/apps_menu/FolderView;->showNotAvailableDialog()V

    goto/16 :goto_0

    .line 460
    :pswitch_3
    check-cast p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructureDeeplink;

    invoke-virtual {p1}, Lcom/nokia/homescreen/apps_menu/items/ItemStructureDeeplink;->getLaunchIntent()Landroid/content/Intent;

    move-result-object v0

    .line 461
    if-eqz v0, :cond_0

    .line 462
    invoke-virtual {v0, p2}, Landroid/content/Intent;->setSourceBounds(Landroid/graphics/Rect;)V

    .line 464
    :try_start_1
    iget-object v1, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mContext:Landroid/content/Context;

    invoke-virtual {v1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    invoke-static {v1}, Lcom/nokia/homescreen/LauncherActivity;->applyAppOpenTransition(Landroid/content/Context;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto/16 :goto_0

    .line 465
    :catch_1
    move-exception v1

    .line 466
    sget-object v1, Lcom/nokia/homescreen/apps_menu/FolderView;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Unable to launch. intent="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 467
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mContext:Landroid/content/Context;

    const v1, 0x7f0a0030

    invoke-static {v0, v1, v4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto/16 :goto_0

    .line 417
    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_2
        :pswitch_2
        :pswitch_3
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method private setActiveItem(Lcom/nokia/homescreen/apps_menu/items/ItemStructure;Z)V
    .locals 1
    .param p1, "desc"    # Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    .param p2, "longTap"    # Z

    .prologue
    .line 246
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Lcom/nokia/homescreen/apps_menu/FolderView;->setActiveItem(Lcom/nokia/homescreen/apps_menu/items/ItemStructure;ZZ)V

    .line 247
    return-void
.end method

.method private setActiveItem(Lcom/nokia/homescreen/apps_menu/items/ItemStructure;ZZ)V
    .locals 4
    .param p1, "desc"    # Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    .param p2, "longTap"    # Z
    .param p3, "pinned"    # Z

    .prologue
    const/4 v3, 0x0

    .line 250
    iget-object v1, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mActiveItem:Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    if-eqz v1, :cond_1

    if-eqz p1, :cond_0

    iget-object v1, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mActiveItem:Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    iget v1, v1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->id:I

    iget v2, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->id:I

    if-eq v1, v2, :cond_1

    .line 251
    :cond_0
    iget-object v1, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mGridView:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    iget-object v2, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mActiveItem:Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    iget v2, v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->id:I

    invoke-virtual {v1, v2}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->getItemView(I)Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;

    move-result-object v0

    .line 252
    .local v0, "item":Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;
    if-eqz v0, :cond_1

    .line 253
    invoke-virtual {v0, v3, v3}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->activeItem(ZZ)V

    .line 254
    iget-object v1, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mGridView:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    const/4 v2, 0x0

    invoke-virtual {v1, v2, p2, p3}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->setActiveItem(Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;ZZ)V

    .line 257
    .end local v0    # "item":Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;
    :cond_1
    if-eqz p1, :cond_2

    .line 258
    iget-object v1, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mGridView:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    iget v2, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->id:I

    invoke-virtual {v1, v2}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->getItemView(I)Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;

    move-result-object v0

    .line 259
    .restart local v0    # "item":Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;
    if-eqz v0, :cond_2

    .line 260
    const/4 v1, 0x1

    invoke-virtual {v0, v1, p2}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->activeItem(ZZ)V

    .line 261
    iget-object v1, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mGridView:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    invoke-virtual {v1, v0, p2, p3}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->setActiveItem(Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;ZZ)V

    .line 264
    .end local v0    # "item":Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;
    :cond_2
    iput-object p1, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mActiveItem:Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    .line 265
    return-void
.end method

.method private showNotAvailableDialog()V
    .locals 3

    .prologue
    .line 402
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const v1, 0x7f0a0002

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const v1, 0x7f0a0001

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(I)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const v1, 0x104000a

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/nokia/homescreen/apps_menu/FolderView$1;

    invoke-direct {v1, p0}, Lcom/nokia/homescreen/apps_menu/FolderView$1;-><init>(Lcom/nokia/homescreen/apps_menu/FolderView;)V

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    iput-object v0, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mAppNotAvailableDialog:Landroid/app/AlertDialog;

    .line 412
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mAppNotAvailableDialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    .line 413
    return-void
.end method

.method private switchColor(Lcom/nokia/homescreen/apps_menu/items/ItemStructure;)V
    .locals 2
    .param p1, "data"    # Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    .prologue
    .line 396
    if-eqz p1, :cond_0

    .line 397
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mContext:Landroid/content/Context;

    iget v1, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->color:I

    invoke-static {v0, v1}, Lcom/nokia/homescreen/utils/Utils;->getNextUserBackgroundColor(Landroid/content/Context;I)I

    move-result v0

    iput v0, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->color:I

    .line 399
    :cond_0
    return-void
.end method

.method private updatePositions()V
    .locals 5

    .prologue
    .line 297
    iget-boolean v4, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mEditMode:Z

    if-eqz v4, :cond_2

    .line 299
    iget-object v4, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mGridView:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    invoke-virtual {v4}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->saveEntryAction()V

    .line 300
    invoke-direct {p0}, Lcom/nokia/homescreen/apps_menu/FolderView;->getItemCount()I

    move-result v3

    .line 301
    .local v3, "size":I
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, v3}, Ljava/util/ArrayList;-><init>(I)V

    .line 303
    .local v1, "items":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/nokia/homescreen/apps_menu/items/ItemStructure;>;"
    const/4 v2, 0x0

    .local v2, "n":I
    :goto_0
    if-ge v2, v3, :cond_1

    .line 304
    iget-object v4, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mGridView:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    invoke-virtual {v4, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;

    .line 305
    .local v0, "item":Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;
    if-eqz v0, :cond_0

    .line 306
    invoke-virtual {v0}, Lcom/nokia/homescreen/views/ContentItemView;->getTag()Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 303
    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 309
    .end local v0    # "item":Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;
    :cond_1
    iget-object v4, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mStorage:Lcom/nokia/homescreen/apps_menu/AppsMenuContent;

    invoke-virtual {v4, v1}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->updatePositions(Ljava/util/ArrayList;)V

    .line 311
    .end local v1    # "items":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/nokia/homescreen/apps_menu/items/ItemStructure;>;"
    .end local v2    # "n":I
    .end local v3    # "size":I
    :cond_2
    return-void
.end method

.method private updateTiles()V
    .locals 1

    .prologue
    .line 606
    sget v0, Lcom/nokia/homescreen/apps_menu/FolderView;->mTileMissedCalls:I

    invoke-virtual {p0, v0}, Lcom/nokia/homescreen/apps_menu/FolderView;->setTilePhone(I)V

    .line 607
    invoke-virtual {p0}, Lcom/nokia/homescreen/apps_menu/FolderView;->setTileCalendar()V

    .line 608
    sget v0, Lcom/nokia/homescreen/apps_menu/FolderView;->mTileNewEmails:I

    invoke-virtual {p0, v0}, Lcom/nokia/homescreen/apps_menu/FolderView;->setTileEmail(I)V

    .line 609
    sget-object v0, Lcom/nokia/homescreen/apps_menu/FolderView;->mTileAlarm:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/nokia/homescreen/apps_menu/FolderView;->setTileAlarm(Ljava/lang/String;)V

    .line 610
    sget-object v0, Lcom/nokia/homescreen/apps_menu/FolderView;->mTileBadges:Ljava/util/ArrayList;

    invoke-virtual {p0, v0}, Lcom/nokia/homescreen/apps_menu/FolderView;->setTileBadges(Ljava/util/ArrayList;)V

    .line 611
    return-void
.end method

.method private widgetResizeEnded()V
    .locals 14

    .prologue
    .line 728
    iget-object v10, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mResizedWidget:Lcom/nokia/homescreen/apps_menu/items/AppsMenuWidget;

    if-eqz v10, :cond_5

    .line 729
    const/4 v1, 0x0

    .line 730
    .local v1, "deltaYCells":I
    const/4 v0, 0x0

    .line 731
    .local v0, "deltaXCells":I
    iget-object v10, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mAutoScroller:Lcom/nokia/homescreen/apps_menu/FolderView$AutoScroller;

    if-eqz v10, :cond_0

    .line 732
    iget-object v10, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mAutoScroller:Lcom/nokia/homescreen/apps_menu/FolderView$AutoScroller;

    invoke-virtual {v10}, Lcom/nokia/homescreen/apps_menu/FolderView$AutoScroller;->stop()V

    .line 733
    const/4 v10, 0x0

    iput-object v10, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mAutoScroller:Lcom/nokia/homescreen/apps_menu/FolderView$AutoScroller;

    .line 735
    :cond_0
    iget-object v10, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mDragStartPoint:Landroid/graphics/Point;

    if-eqz v10, :cond_1

    .line 736
    iget v10, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mResizeYChange:I

    int-to-float v10, v10

    iget v11, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mCellSize:I

    int-to-float v11, v11

    div-float/2addr v10, v11

    invoke-static {v10}, Ljava/lang/Math;->round(F)I

    move-result v1

    .line 737
    iget v10, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mResizeXChange:I

    int-to-float v10, v10

    iget v11, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mCellSize:I

    int-to-float v11, v11

    div-float/2addr v10, v11

    invoke-static {v10}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 739
    :cond_1
    iget-object v10, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mResizedWidget:Lcom/nokia/homescreen/apps_menu/items/AppsMenuWidget;

    invoke-virtual {v10}, Lcom/nokia/homescreen/views/ContentItemView;->getTag()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    .line 740
    .local v2, "desc":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    iget-object v10, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mContext:Landroid/content/Context;

    invoke-static {v10}, Landroid/appwidget/AppWidgetManager;->getInstance(Landroid/content/Context;)Landroid/appwidget/AppWidgetManager;

    move-result-object v8

    .line 741
    .local v8, "sys":Landroid/appwidget/AppWidgetManager;
    iget v10, v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->widgetId:I

    invoke-virtual {v8, v10}, Landroid/appwidget/AppWidgetManager;->getAppWidgetInfo(I)Landroid/appwidget/AppWidgetProviderInfo;

    move-result-object v7

    .line 742
    .local v7, "provider":Landroid/appwidget/AppWidgetProviderInfo;
    iget v6, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mCellSize:I

    .line 743
    .local v6, "minWidth":I
    iget v5, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mCellSize:I

    .line 744
    .local v5, "minHeight":I
    if-eqz v7, :cond_2

    .line 745
    iget v10, v7, Landroid/appwidget/AppWidgetProviderInfo;->minResizeWidth:I

    iget v11, v7, Landroid/appwidget/AppWidgetProviderInfo;->minWidth:I

    invoke-static {v10, v11}, Ljava/lang/Math;->min(II)I

    move-result v6

    .line 746
    iget v10, v7, Landroid/appwidget/AppWidgetProviderInfo;->minResizeHeight:I

    iget v11, v7, Landroid/appwidget/AppWidgetProviderInfo;->minHeight:I

    invoke-static {v10, v11}, Ljava/lang/Math;->min(II)I

    move-result v5

    .line 748
    :cond_2
    int-to-double v10, v6

    iget v12, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mCellSize:I

    int-to-double v12, v12

    div-double/2addr v10, v12

    invoke-static {v10, v11}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v10

    double-to-int v9, v10

    .line 749
    .local v9, "widthMinCells":I
    const/4 v10, 0x4

    if-le v9, v10, :cond_3

    .line 750
    const/4 v9, 0x4

    .line 752
    :cond_3
    int-to-double v10, v5

    iget v12, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mCellSize:I

    int-to-double v12, v12

    div-double/2addr v10, v12

    invoke-static {v10, v11}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v10

    double-to-int v4, v10

    .line 753
    .local v4, "heightMinCells":I
    iget-object v10, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mResizedWidget:Lcom/nokia/homescreen/apps_menu/items/AppsMenuWidget;

    invoke-virtual {v10}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuWidget;->getWidgetMaxHeightCells()I

    move-result v3

    .line 754
    .local v3, "heightMaxCells":I
    iget v10, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mDragId:I

    packed-switch v10, :pswitch_data_0

    .line 816
    :cond_4
    :goto_0
    :pswitch_0
    iget-object v10, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mGridView:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    invoke-virtual {v10, v2}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->widgetResized(Lcom/nokia/homescreen/apps_menu/items/ItemStructure;)V

    .line 817
    const/4 v10, 0x0

    iput-object v10, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mDragStartPoint:Landroid/graphics/Point;

    .line 818
    const/4 v10, -0x1

    iput v10, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mDragId:I

    .line 820
    const/4 v10, 0x0

    invoke-direct {p0, v2, v10}, Lcom/nokia/homescreen/apps_menu/FolderView;->setActiveItem(Lcom/nokia/homescreen/apps_menu/items/ItemStructure;Z)V

    .line 821
    iget-object v10, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mResizedWidget:Lcom/nokia/homescreen/apps_menu/items/AppsMenuWidget;

    invoke-virtual {v10}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuWidget;->updateWidgetSize()V

    .line 822
    const/4 v10, 0x0

    iput-object v10, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mResizedWidget:Lcom/nokia/homescreen/apps_menu/items/AppsMenuWidget;

    .line 823
    const/4 v10, 0x0

    iput v10, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mResizeXChange:I

    .line 824
    const/4 v10, 0x0

    iput v10, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mResizeYChange:I

    .line 826
    .end local v0    # "deltaXCells":I
    .end local v1    # "deltaYCells":I
    .end local v2    # "desc":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    .end local v3    # "heightMaxCells":I
    .end local v4    # "heightMinCells":I
    .end local v5    # "minHeight":I
    .end local v6    # "minWidth":I
    .end local v7    # "provider":Landroid/appwidget/AppWidgetProviderInfo;
    .end local v8    # "sys":Landroid/appwidget/AppWidgetManager;
    .end local v9    # "widthMinCells":I
    :cond_5
    return-void

    .line 756
    .restart local v0    # "deltaXCells":I
    .restart local v1    # "deltaYCells":I
    .restart local v2    # "desc":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    .restart local v3    # "heightMaxCells":I
    .restart local v4    # "heightMinCells":I
    .restart local v5    # "minHeight":I
    .restart local v6    # "minWidth":I
    .restart local v7    # "provider":Landroid/appwidget/AppWidgetProviderInfo;
    .restart local v8    # "sys":Landroid/appwidget/AppWidgetManager;
    .restart local v9    # "widthMinCells":I
    :pswitch_1
    iget v10, v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->width:I

    add-int/2addr v10, v0

    iput v10, v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->width:I

    .line 757
    iget v10, v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->width:I

    if-ge v10, v9, :cond_6

    .line 758
    sub-int v10, v0, v9

    iget v11, v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->width:I

    sub-int v0, v10, v11

    .line 759
    iput v9, v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->width:I

    .line 761
    :cond_6
    iget v10, v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->width:I

    const/4 v11, 0x4

    if-le v10, v11, :cond_7

    .line 762
    const/4 v0, 0x0

    .line 763
    const/4 v10, 0x4

    iput v10, v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->width:I

    .line 765
    :cond_7
    if-lez v0, :cond_8

    .line 767
    iget v10, v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posX:I

    if-lez v10, :cond_4

    .line 768
    iget v10, v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posX:I

    sub-int/2addr v10, v0

    iput v10, v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posX:I

    .line 769
    iget v10, v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posX:I

    if-gez v10, :cond_4

    const/4 v10, 0x0

    iput v10, v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posX:I

    goto :goto_0

    .line 773
    :cond_8
    iget v10, v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posX:I

    sub-int/2addr v10, v0

    iput v10, v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posX:I

    .line 774
    iget v10, v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posX:I

    iget v11, v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->width:I

    add-int/2addr v10, v11

    const/4 v11, 0x4

    if-le v10, v11, :cond_9

    .line 776
    iget v10, v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posX:I

    iget v11, v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posX:I

    iget v12, v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->width:I

    add-int/2addr v11, v12

    add-int/lit8 v11, v11, -0x4

    sub-int/2addr v10, v11

    iput v10, v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posX:I

    .line 778
    :cond_9
    iget v10, v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posX:I

    if-gez v10, :cond_4

    const/4 v10, 0x0

    iput v10, v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posX:I

    goto :goto_0

    .line 783
    :pswitch_2
    iget v10, v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->width:I

    add-int/2addr v10, v0

    iput v10, v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->width:I

    .line 784
    iget v10, v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->width:I

    if-ge v10, v9, :cond_a

    .line 785
    iput v9, v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->width:I

    .line 787
    :cond_a
    iget v10, v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->width:I

    const/4 v11, 0x4

    if-le v10, v11, :cond_b

    .line 788
    const/4 v10, 0x4

    iput v10, v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->width:I

    .line 790
    :cond_b
    iget v10, v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posX:I

    iget v11, v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->width:I

    add-int/2addr v10, v11

    const/4 v11, 0x4

    if-le v10, v11, :cond_4

    .line 792
    iget v10, v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posX:I

    iget v11, v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posX:I

    iget v12, v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->width:I

    add-int/2addr v11, v12

    add-int/lit8 v11, v11, -0x4

    sub-int/2addr v10, v11

    iput v10, v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posX:I

    .line 793
    iget v10, v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posX:I

    if-gez v10, :cond_4

    const/4 v10, 0x0

    iput v10, v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posX:I

    goto/16 :goto_0

    .line 798
    :pswitch_3
    iget v10, v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->height:I

    add-int/2addr v10, v1

    iput v10, v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->height:I

    .line 799
    iget v10, v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->height:I

    if-ge v10, v4, :cond_c

    .line 800
    iput v4, v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->height:I

    goto/16 :goto_0

    .line 801
    :cond_c
    iget v10, v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->height:I

    if-le v10, v3, :cond_4

    .line 802
    iput v3, v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->height:I

    goto/16 :goto_0

    .line 807
    :pswitch_4
    iget v10, v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->height:I

    add-int/2addr v10, v1

    iput v10, v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->height:I

    .line 808
    iget v10, v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->height:I

    if-ge v10, v4, :cond_d

    .line 809
    iput v4, v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->height:I

    goto/16 :goto_0

    .line 810
    :cond_d
    iget v10, v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->height:I

    if-le v10, v3, :cond_4

    .line 811
    iput v3, v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->height:I

    goto/16 :goto_0

    .line 754
    nop

    :pswitch_data_0
    .packed-switch 0x7f080045
        :pswitch_1
        :pswitch_0
        :pswitch_2
        :pswitch_0
        :pswitch_3
        :pswitch_0
        :pswitch_4
    .end packed-switch
.end method


# virtual methods
.method public addShortcut()Z
    .locals 3

    .prologue
    .line 561
    invoke-direct {p0}, Lcom/nokia/homescreen/apps_menu/FolderView;->homePageHasSpace()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 563
    invoke-direct {p0}, Lcom/nokia/homescreen/apps_menu/FolderView;->updatePositions()V

    .line 565
    new-instance v1, Landroid/content/Intent;

    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mContext:Landroid/content/Context;

    const-class v2, Lcom/nokia/homescreen/apps_menu/AddShortcutActivity;

    invoke-direct {v1, v0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 566
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mContext:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    const/4 v2, 0x2

    invoke-virtual {v0, v1, v2}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V

    .line 567
    const/4 v0, 0x1

    .line 570
    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public addWidget()Z
    .locals 3

    .prologue
    .line 545
    invoke-direct {p0}, Lcom/nokia/homescreen/apps_menu/FolderView;->homePageHasSpace()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 547
    invoke-direct {p0}, Lcom/nokia/homescreen/apps_menu/FolderView;->updatePositions()V

    .line 549
    new-instance v1, Landroid/content/Intent;

    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mContext:Landroid/content/Context;

    const-class v2, Lcom/nokia/homescreen/apps_menu/AddWidgetActivity;

    invoke-direct {v1, v0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 552
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mContext:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    const/4 v2, 0x3

    invoke-virtual {v0, v1, v2}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V

    .line 553
    const/4 v0, 0x1

    .line 556
    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public cancelLongTapHandling()V
    .locals 3

    .prologue
    .line 476
    const/4 v1, 0x0

    .local v1, "n":I
    :goto_0
    invoke-direct {p0}, Lcom/nokia/homescreen/apps_menu/FolderView;->getItemCount()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 477
    iget-object v2, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mGridView:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    invoke-virtual {v2, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;

    .line 478
    .local v0, "item":Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;
    if-eqz v0, :cond_0

    .line 479
    invoke-virtual {v0}, Lcom/nokia/homescreen/views/ContentItemView;->cancelLongTap()V

    .line 476
    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 482
    .end local v0    # "item":Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;
    :cond_1
    return-void
.end method

.method public closeDbCursor()V
    .locals 2

    .prologue
    .line 199
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mAdapter:Lcom/nokia/homescreen/apps_menu/AppsMenuAdapter;

    if-eqz v0, :cond_0

    .line 200
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mAdapter:Lcom/nokia/homescreen/apps_menu/AppsMenuAdapter;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/nokia/homescreen/apps_menu/AppsMenuAdapter;->changeCursor(Landroid/database/Cursor;)V

    .line 202
    :cond_0
    return-void
.end method

.method public disableMultitouchScroll()V
    .locals 1

    .prologue
    .line 724
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mScroll:Lcom/nokia/homescreen/views/CustomScrollView;

    invoke-virtual {v0}, Lcom/nokia/homescreen/views/CustomScrollView;->disableMultitouchScroll()V

    .line 725
    return-void
.end method

.method public getFolderId()I
    .locals 1

    .prologue
    .line 205
    iget v0, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mFolderId:I

    return v0
.end method

.method public isEditMode()Z
    .locals 1

    .prologue
    .line 232
    iget-boolean v0, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mEditMode:Z

    return v0
.end method

.method public menuContentChanged(II)V
    .locals 12
    .param p1, "reason"    # I
    .param p2, "itemId"    # I

    .prologue
    const/4 v11, 0x7

    const/4 v9, 0x3

    const/4 v10, -0x1

    const/4 v7, 0x0

    const/4 v6, 0x1

    .line 140
    const/16 v5, 0x9

    if-eq p1, v5, :cond_0

    const/16 v5, 0xa

    if-eq p1, v5, :cond_0

    .line 143
    invoke-direct {p0}, Lcom/nokia/homescreen/apps_menu/FolderView;->updatePositions()V

    .line 146
    :cond_0
    if-eq p1, v6, :cond_1

    const/4 v5, 0x5

    if-eq p1, v5, :cond_1

    if-eq p1, v9, :cond_1

    const/4 v5, 0x4

    if-eq p1, v5, :cond_1

    const/16 v5, 0x8

    if-eq p1, v5, :cond_1

    if-eq p1, v11, :cond_1

    const/4 v5, 0x6

    if-eq p1, v5, :cond_1

    const/16 v5, 0x9

    if-ne p1, v5, :cond_6

    .line 155
    :cond_1
    iget-object v5, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mStorage:Lcom/nokia/homescreen/apps_menu/AppsMenuContent;

    iget v8, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mFolderId:I

    invoke-virtual {v5, v8}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->getAll(I)Landroid/database/Cursor;

    move-result-object v2

    .line 159
    .local v2, "content":Landroid/database/Cursor;
    const/4 v1, 0x0

    .line 160
    .local v1, "clearCache":Z
    if-eqz v2, :cond_6

    .line 161
    if-eq p1, v11, :cond_2

    if-ne p1, v9, :cond_3

    .line 162
    :cond_2
    if-ne p2, v10, :cond_7

    .line 164
    const/4 v1, 0x1

    .line 171
    :cond_3
    :goto_0
    iget-object v5, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mAdapter:Lcom/nokia/homescreen/apps_menu/AppsMenuAdapter;

    invoke-virtual {v5, v2, v1}, Lcom/nokia/homescreen/apps_menu/AppsMenuAdapter;->changeCursor(Landroid/database/Cursor;Z)V

    .line 173
    iget-object v5, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mGridView:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    invoke-virtual {v5}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->refresh()V

    .line 174
    invoke-direct {p0}, Lcom/nokia/homescreen/apps_menu/FolderView;->updateTiles()V

    .line 175
    iget-object v8, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mContext:Landroid/content/Context;

    iget-object v5, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mGridView:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    invoke-virtual {v5}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v5

    const/16 v9, 0x64

    if-lt v5, v9, :cond_8

    move v5, v6

    :goto_1
    invoke-static {v8, v5}, Lcom/nokia/homescreen/utils/HomescreenSettings;->updateHomepageFullState(Landroid/content/Context;Z)V

    .line 177
    iget-boolean v5, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mEditMode:Z

    if-eqz v5, :cond_9

    invoke-interface {v2}, Landroid/database/Cursor;->getCount()I

    move-result v5

    if-lez v5, :cond_9

    move v5, v6

    :goto_2
    invoke-virtual {p0, v5, v6}, Lcom/nokia/homescreen/apps_menu/FolderView;->setEditMode(ZZ)V

    .line 178
    if-ne v6, p1, :cond_a

    .line 179
    iget-object v5, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mGridView:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    invoke-virtual {v5, p2}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->itemPinned(I)V

    .line 180
    iget-boolean v5, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mEditMode:Z

    if-eqz v5, :cond_6

    if-eq p2, v10, :cond_6

    .line 181
    iget-object v5, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mGridView:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    invoke-virtual {v5, p2}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->getItemView(I)Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;

    move-result-object v0

    .line 182
    .local v0, "changedItem":Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;
    if-eqz v0, :cond_6

    .line 183
    invoke-virtual {v0}, Lcom/nokia/homescreen/views/ContentItemView;->getTag()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    .line 184
    .local v3, "desc":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    if-eqz v3, :cond_4

    .line 185
    const/4 v5, 0x0

    invoke-direct {p0, v5, v7, v6}, Lcom/nokia/homescreen/apps_menu/FolderView;->setActiveItem(Lcom/nokia/homescreen/apps_menu/items/ItemStructure;ZZ)V

    .line 186
    invoke-direct {p0, v3, v7, v6}, Lcom/nokia/homescreen/apps_menu/FolderView;->setActiveItem(Lcom/nokia/homescreen/apps_menu/items/ItemStructure;ZZ)V

    .line 188
    :cond_4
    iget-boolean v5, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mEditMode:Z

    if-eqz v5, :cond_5

    invoke-interface {v2}, Landroid/database/Cursor;->getCount()I

    move-result v5

    if-lez v5, :cond_5

    move v7, v6

    :cond_5
    invoke-virtual {p0, v7, v6}, Lcom/nokia/homescreen/apps_menu/FolderView;->setEditMode(ZZ)V

    .line 196
    .end local v0    # "changedItem":Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;
    .end local v1    # "clearCache":Z
    .end local v2    # "content":Landroid/database/Cursor;
    .end local v3    # "desc":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    :cond_6
    :goto_3
    return-void

    .line 166
    .restart local v1    # "clearCache":Z
    .restart local v2    # "content":Landroid/database/Cursor;
    :cond_7
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 167
    .local v4, "refs":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 168
    iget-object v5, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mAdapter:Lcom/nokia/homescreen/apps_menu/AppsMenuAdapter;

    invoke-virtual {v5, v4}, Lcom/nokia/homescreen/apps_menu/AppsMenuAdapter;->setCacheInvalid(Ljava/util/ArrayList;)V

    goto :goto_0

    .end local v4    # "refs":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    :cond_8
    move v5, v7

    .line 175
    goto :goto_1

    :cond_9
    move v5, v7

    .line 177
    goto :goto_2

    .line 192
    :cond_a
    iget-boolean v5, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mEditMode:Z

    if-eqz v5, :cond_b

    invoke-interface {v2}, Landroid/database/Cursor;->getCount()I

    move-result v5

    if-lez v5, :cond_b

    move v7, v6

    :cond_b
    invoke-virtual {p0, v7, v6}, Lcom/nokia/homescreen/apps_menu/FolderView;->setEditMode(ZZ)V

    goto :goto_3
.end method

.method public onDrag(Landroid/view/View;Landroid/view/DragEvent;)Z
    .locals 10

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 911
    .line 912
    invoke-virtual {p2}, Landroid/view/DragEvent;->getAction()I

    move-result v0

    packed-switch v0, :pswitch_data_0

    .line 1002
    :cond_0
    :goto_0
    return v1

    .line 916
    :pswitch_0
    invoke-virtual {p2}, Landroid/view/DragEvent;->getClipDescription()Landroid/content/ClipDescription;

    move-result-object v0

    .line 917
    if-eqz v0, :cond_9

    .line 918
    invoke-virtual {v0}, Landroid/content/ClipDescription;->getLabel()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 919
    const-string v3, "widgetResize"

    invoke-virtual {v0, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_8

    .line 920
    const-string v2, "widgetResize"

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mDragId:I

    .line 921
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mGridView:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    iget-object v2, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mActiveItem:Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    iget v2, v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->id:I

    invoke-virtual {v0, v2}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->getItemView(I)Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;

    move-result-object v0

    check-cast v0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuWidget;

    iput-object v0, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mResizedWidget:Lcom/nokia/homescreen/apps_menu/items/AppsMenuWidget;

    move v0, v1

    :goto_1
    move v1, v0

    .line 924
    goto :goto_0

    .line 928
    :pswitch_1
    invoke-virtual {p2}, Landroid/view/DragEvent;->getX()F

    move-result v0

    float-to-int v5, v0

    .line 929
    invoke-virtual {p2}, Landroid/view/DragEvent;->getY()F

    move-result v0

    float-to-int v6, v0

    .line 930
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mResizedWidget:Lcom/nokia/homescreen/apps_menu/items/AppsMenuWidget;

    if-eqz v0, :cond_0

    .line 931
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mDragStartPoint:Landroid/graphics/Point;

    if-nez v0, :cond_1

    .line 932
    new-instance v0, Landroid/graphics/Point;

    invoke-virtual {p2}, Landroid/view/DragEvent;->getX()F

    move-result v3

    float-to-int v3, v3

    invoke-virtual {p2}, Landroid/view/DragEvent;->getY()F

    move-result v4

    float-to-int v4, v4

    invoke-direct {v0, v3, v4}, Landroid/graphics/Point;-><init>(II)V

    iput-object v0, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mDragStartPoint:Landroid/graphics/Point;

    .line 933
    iput v5, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mDragPrevX:I

    .line 934
    iput v6, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mDragPrevY:I

    .line 936
    :cond_1
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mResizedWidget:Lcom/nokia/homescreen/apps_menu/items/AppsMenuWidget;

    invoke-virtual {v0}, Lcom/nokia/homescreen/views/ContentItemView;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    .line 937
    iget v3, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mDragId:I

    packed-switch v3, :pswitch_data_1

    .line 987
    :goto_2
    :pswitch_2
    iput v5, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mDragPrevX:I

    .line 988
    iput v6, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mDragPrevY:I

    goto :goto_0

    .line 939
    :pswitch_3
    iget v3, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mResizeXChange:I

    iget v4, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mDragPrevX:I

    add-int/2addr v3, v4

    sub-int/2addr v3, v5

    iput v3, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mResizeXChange:I

    .line 940
    iget-object v3, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mResizedWidget:Lcom/nokia/homescreen/apps_menu/items/AppsMenuWidget;

    iget v4, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mResizeXChange:I

    invoke-virtual {v3, v1, v4}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuWidget;->resizing(II)I

    move-result v3

    .line 941
    iget-object v4, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mGridView:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    invoke-virtual {v4, v0, v3, v2}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->changePos(Lcom/nokia/homescreen/apps_menu/items/ItemStructure;II)V

    goto :goto_2

    .line 945
    :pswitch_4
    iget v0, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mResizeXChange:I

    add-int/2addr v0, v5

    iget v2, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mDragPrevX:I

    sub-int/2addr v0, v2

    iput v0, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mResizeXChange:I

    .line 946
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mResizedWidget:Lcom/nokia/homescreen/apps_menu/items/AppsMenuWidget;

    const/4 v2, 0x2

    iget v3, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mResizeXChange:I

    invoke-virtual {v0, v2, v3}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuWidget;->resizing(II)I

    goto :goto_2

    .line 952
    :pswitch_5
    const/16 v3, 0xf

    if-ge v6, v3, :cond_3

    .line 953
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mAutoScroller:Lcom/nokia/homescreen/apps_menu/FolderView$AutoScroller;

    if-nez v0, :cond_2

    .line 954
    new-instance v0, Lcom/nokia/homescreen/apps_menu/FolderView$AutoScroller;

    invoke-direct {v0, p0}, Lcom/nokia/homescreen/apps_menu/FolderView$AutoScroller;-><init>(Lcom/nokia/homescreen/apps_menu/FolderView;)V

    iput-object v0, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mAutoScroller:Lcom/nokia/homescreen/apps_menu/FolderView$AutoScroller;

    .line 956
    :cond_2
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mAutoScroller:Lcom/nokia/homescreen/apps_menu/FolderView$AutoScroller;

    invoke-virtual {v0, v2}, Lcom/nokia/homescreen/apps_menu/FolderView$AutoScroller;->start(Z)V

    goto :goto_2

    .line 958
    :cond_3
    iget-object v3, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mAutoScroller:Lcom/nokia/homescreen/apps_menu/FolderView$AutoScroller;

    if-eqz v3, :cond_7

    .line 959
    iget-object v3, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mAutoScroller:Lcom/nokia/homescreen/apps_menu/FolderView$AutoScroller;

    invoke-virtual {v3}, Lcom/nokia/homescreen/apps_menu/FolderView$AutoScroller;->stop()V

    .line 960
    iget-object v3, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mAutoScroller:Lcom/nokia/homescreen/apps_menu/FolderView$AutoScroller;

    invoke-virtual {v3}, Lcom/nokia/homescreen/apps_menu/FolderView$AutoScroller;->getAutoScrolledChange()I

    move-result v4

    .line 961
    iget-object v3, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mAutoScroller:Lcom/nokia/homescreen/apps_menu/FolderView$AutoScroller;

    invoke-virtual {v3}, Lcom/nokia/homescreen/apps_menu/FolderView$AutoScroller;->getGridScrolledChange()I

    move-result v3

    .line 963
    :goto_3
    iget v7, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mResizeYChange:I

    iget v8, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mDragPrevY:I

    add-int/2addr v7, v8

    sub-int/2addr v7, v6

    iput v7, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mResizeYChange:I

    .line 964
    iget-object v7, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mResizedWidget:Lcom/nokia/homescreen/apps_menu/items/AppsMenuWidget;

    const/4 v8, 0x3

    iget v9, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mResizeYChange:I

    invoke-virtual {v7, v8, v9}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuWidget;->resizing(II)I

    move-result v7

    .line 965
    iget-object v8, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mGridView:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    add-int/2addr v4, v7

    add-int/2addr v3, v4

    invoke-virtual {v8, v0, v2, v3}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->changePos(Lcom/nokia/homescreen/apps_menu/items/ItemStructure;II)V

    goto :goto_2

    .line 971
    :pswitch_6
    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v0

    add-int/lit8 v0, v0, -0xf

    if-le v6, v0, :cond_5

    .line 972
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mAutoScroller:Lcom/nokia/homescreen/apps_menu/FolderView$AutoScroller;

    if-nez v0, :cond_4

    .line 973
    new-instance v0, Lcom/nokia/homescreen/apps_menu/FolderView$AutoScroller;

    invoke-direct {v0, p0}, Lcom/nokia/homescreen/apps_menu/FolderView$AutoScroller;-><init>(Lcom/nokia/homescreen/apps_menu/FolderView;)V

    iput-object v0, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mAutoScroller:Lcom/nokia/homescreen/apps_menu/FolderView$AutoScroller;

    .line 975
    :cond_4
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mAutoScroller:Lcom/nokia/homescreen/apps_menu/FolderView$AutoScroller;

    invoke-virtual {v0, v1}, Lcom/nokia/homescreen/apps_menu/FolderView$AutoScroller;->start(Z)V

    goto/16 :goto_2

    .line 977
    :cond_5
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mAutoScroller:Lcom/nokia/homescreen/apps_menu/FolderView$AutoScroller;

    if-eqz v0, :cond_6

    .line 978
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mAutoScroller:Lcom/nokia/homescreen/apps_menu/FolderView$AutoScroller;

    invoke-virtual {v0}, Lcom/nokia/homescreen/apps_menu/FolderView$AutoScroller;->stop()V

    .line 979
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mAutoScroller:Lcom/nokia/homescreen/apps_menu/FolderView$AutoScroller;

    invoke-virtual {v0}, Lcom/nokia/homescreen/apps_menu/FolderView$AutoScroller;->getAutoScrolledChange()I

    move-result v2

    .line 981
    :cond_6
    iget v0, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mResizeYChange:I

    add-int/2addr v0, v6

    iget v3, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mDragPrevY:I

    sub-int/2addr v0, v3

    iput v0, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mResizeYChange:I

    .line 982
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mResizedWidget:Lcom/nokia/homescreen/apps_menu/items/AppsMenuWidget;

    const/4 v3, 0x4

    iget v4, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mResizeYChange:I

    invoke-virtual {v0, v3, v4, v2}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuWidget;->resizing(III)I

    goto/16 :goto_2

    .line 993
    :pswitch_7
    invoke-direct {p0}, Lcom/nokia/homescreen/apps_menu/FolderView;->widgetResizeEnded()V

    goto/16 :goto_0

    .line 998
    :pswitch_8
    invoke-direct {p0}, Lcom/nokia/homescreen/apps_menu/FolderView;->widgetResizeEnded()V

    goto/16 :goto_0

    :cond_7
    move v3, v2

    move v4, v2

    goto :goto_3

    :cond_8
    move v0, v2

    goto/16 :goto_1

    :cond_9
    move v1, v2

    goto/16 :goto_0

    .line 912
    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_1
        :pswitch_7
        :pswitch_8
    .end packed-switch

    .line 937
    :pswitch_data_1
    .packed-switch 0x7f080045
        :pswitch_3
        :pswitch_2
        :pswitch_4
        :pswitch_2
        :pswitch_5
        :pswitch_2
        :pswitch_6
    .end packed-switch
.end method

.method public onItemAction(Landroid/view/View;I)V
    .locals 18
    .param p1, "view"    # Landroid/view/View;
    .param p2, "action"    # I

    .prologue
    .line 315
    move-object/from16 v6, p1

    check-cast v6, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;

    .line 316
    .local v6, "item":Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;
    invoke-virtual {v6}, Lcom/nokia/homescreen/views/ContentItemView;->getTag()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    .line 318
    .local v3, "data":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    packed-switch p2, :pswitch_data_0

    .line 393
    :cond_0
    :goto_0
    :pswitch_0
    return-void

    .line 320
    :pswitch_1
    move-object/from16 v0, p0

    iget-boolean v13, v0, Lcom/nokia/homescreen/apps_menu/FolderView;->mEditMode:Z

    if-nez v13, :cond_1

    .line 321
    const/4 v13, 0x2

    new-array v10, v13, [I

    .line 322
    .local v10, "pos":[I
    move-object/from16 v0, p1

    invoke-virtual {v0, v10}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 323
    new-instance v1, Landroid/graphics/Rect;

    const/4 v13, 0x0

    aget v13, v10, v13

    const/4 v14, 0x1

    aget v14, v10, v14

    const/4 v15, 0x0

    aget v15, v10, v15

    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getWidth()I

    move-result v16

    add-int v15, v15, v16

    const/16 v16, 0x1

    aget v16, v10, v16

    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getHeight()I

    move-result v17

    add-int v16, v16, v17

    move/from16 v0, v16

    invoke-direct {v1, v13, v14, v15, v0}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 324
    .local v1, "bounds":Landroid/graphics/Rect;
    move-object/from16 v0, p0

    invoke-direct {v0, v3, v1}, Lcom/nokia/homescreen/apps_menu/FolderView;->launchItem(Lcom/nokia/homescreen/apps_menu/items/ItemStructure;Landroid/graphics/Rect;)V

    goto :goto_0

    .line 327
    .end local v1    # "bounds":Landroid/graphics/Rect;
    .end local v10    # "pos":[I
    :cond_1
    const/4 v13, 0x0

    move-object/from16 v0, p0

    invoke-direct {v0, v3, v13}, Lcom/nokia/homescreen/apps_menu/FolderView;->setActiveItem(Lcom/nokia/homescreen/apps_menu/items/ItemStructure;Z)V

    goto :goto_0

    .line 332
    :pswitch_2
    move-object/from16 v0, p0

    iget-boolean v13, v0, Lcom/nokia/homescreen/apps_menu/FolderView;->mEditMode:Z

    if-nez v13, :cond_2

    .line 333
    const/4 v13, 0x1

    const/4 v14, 0x0

    move-object/from16 v0, p0

    invoke-virtual {v0, v13, v14}, Lcom/nokia/homescreen/apps_menu/FolderView;->setEditMode(ZZ)V

    .line 337
    :cond_2
    const/4 v13, 0x1

    move-object/from16 v0, p0

    invoke-direct {v0, v3, v13}, Lcom/nokia/homescreen/apps_menu/FolderView;->setActiveItem(Lcom/nokia/homescreen/apps_menu/items/ItemStructure;Z)V

    .line 338
    new-instance v2, Landroid/content/ClipData$Item;

    const-string v13, ""

    invoke-direct {v2, v13}, Landroid/content/ClipData$Item;-><init>(Ljava/lang/CharSequence;)V

    .line 339
    .local v2, "clipItem":Landroid/content/ClipData$Item;
    new-instance v4, Landroid/content/ClipData;

    iget v13, v3, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->id:I

    invoke-static {v13}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v13

    const/4 v14, 0x0

    new-array v14, v14, [Ljava/lang/String;

    invoke-direct {v4, v13, v14, v2}, Landroid/content/ClipData;-><init>(Ljava/lang/CharSequence;[Ljava/lang/String;Landroid/content/ClipData$Item;)V

    .line 340
    .local v4, "dragData":Landroid/content/ClipData;
    invoke-virtual {v6}, Lcom/nokia/homescreen/views/ContentItemView;->getLoc()Landroid/graphics/Point;

    move-result-object v13

    invoke-virtual {v6, v13}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->getShadow(Landroid/graphics/Point;)Landroid/view/View$DragShadowBuilder;

    move-result-object v12

    .line 341
    .local v12, "shadow":Landroid/view/View$DragShadowBuilder;
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/nokia/homescreen/apps_menu/FolderView;->mGridView:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    invoke-virtual {v13, v12}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->setShadow(Landroid/view/View$DragShadowBuilder;)V

    .line 342
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/nokia/homescreen/apps_menu/FolderView;->mGridView:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    const/4 v14, 0x0

    const/4 v15, 0x0

    invoke-virtual {v13, v4, v12, v14, v15}, Landroid/view/View;->startDrag(Landroid/content/ClipData;Landroid/view/View$DragShadowBuilder;Ljava/lang/Object;I)Z

    move-result v5

    .line 343
    .local v5, "dragStarted":Z
    if-nez v5, :cond_0

    .line 344
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/nokia/homescreen/apps_menu/FolderView;->mGridView:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    iget v14, v3, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->id:I

    invoke-virtual {v13, v14}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->getItemView(I)Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;

    move-result-object v9

    .line 345
    .local v9, "menuItem":Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;
    if-eqz v9, :cond_0

    .line 346
    invoke-virtual {v9}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->dragEnded()V

    goto/16 :goto_0

    .line 353
    .end local v2    # "clipItem":Landroid/content/ClipData$Item;
    .end local v4    # "dragData":Landroid/content/ClipData;
    .end local v5    # "dragStarted":Z
    .end local v9    # "menuItem":Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;
    .end local v12    # "shadow":Landroid/view/View$DragShadowBuilder;
    :pswitch_3
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/nokia/homescreen/apps_menu/FolderView;->mAdapter:Lcom/nokia/homescreen/apps_menu/AppsMenuAdapter;

    if-eqz v13, :cond_3

    .line 354
    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    .line 355
    .local v11, "refs":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    iget v13, v3, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->id:I

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-virtual {v11, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 356
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/nokia/homescreen/apps_menu/FolderView;->mAdapter:Lcom/nokia/homescreen/apps_menu/AppsMenuAdapter;

    invoke-virtual {v13, v11}, Lcom/nokia/homescreen/apps_menu/AppsMenuAdapter;->setCacheInvalid(Ljava/util/ArrayList;)V

    .line 359
    .end local v11    # "refs":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    :cond_3
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/nokia/homescreen/apps_menu/FolderView;->mActiveItem:Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    if-eqz v13, :cond_4

    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/nokia/homescreen/apps_menu/FolderView;->mActiveItem:Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    iget v13, v13, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->id:I

    iget v14, v3, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->id:I

    if-ne v13, v14, :cond_4

    .line 361
    const/4 v13, 0x0

    move-object/from16 v0, p0

    iput-object v13, v0, Lcom/nokia/homescreen/apps_menu/FolderView;->mActiveItem:Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    .line 363
    :cond_4
    iget v13, v3, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->type:I

    const/4 v14, 0x1

    if-ne v13, v14, :cond_5

    .line 364
    new-instance v7, Ljava/util/ArrayList;

    const/4 v13, 0x1

    invoke-direct {v7, v13}, Ljava/util/ArrayList;-><init>(I)V

    .line 365
    .local v7, "items":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/nokia/homescreen/apps_menu/items/ItemStructure;>;"
    const/4 v13, -0x1

    iput v13, v3, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posX:I

    .line 366
    const/4 v13, -0x1

    iput v13, v3, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posY:I

    .line 367
    const/4 v13, 0x0

    iput v13, v3, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->row:I

    .line 368
    invoke-virtual {v7, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 369
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/nokia/homescreen/apps_menu/FolderView;->mStorage:Lcom/nokia/homescreen/apps_menu/AppsMenuContent;

    const/4 v14, 0x1

    invoke-virtual {v13, v7, v14}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->updateItems(Ljava/util/ArrayList;Z)V

    goto/16 :goto_0

    .line 371
    .end local v7    # "items":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/nokia/homescreen/apps_menu/items/ItemStructure;>;"
    :cond_5
    iget v13, v3, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->type:I

    const/4 v14, 0x2

    if-ne v13, v14, :cond_6

    .line 372
    iget v13, v3, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->widgetId:I

    invoke-static {v13}, Lcom/nokia/homescreen/widgets/WidgetsManager;->removeWidget(I)Z

    .line 373
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/nokia/homescreen/apps_menu/FolderView;->mStorage:Lcom/nokia/homescreen/apps_menu/AppsMenuContent;

    iget v14, v3, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->id:I

    const/4 v15, 0x1

    invoke-virtual {v13, v14, v15}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->removeItem(IZ)V

    goto/16 :goto_0

    .line 375
    :cond_6
    iget v13, v3, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->type:I

    const/4 v14, 0x3

    if-ne v13, v14, :cond_7

    .line 376
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/nokia/homescreen/apps_menu/FolderView;->mStorage:Lcom/nokia/homescreen/apps_menu/AppsMenuContent;

    iget v14, v3, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->id:I

    const/4 v15, 0x1

    invoke-virtual {v13, v14, v15}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->removeItem(IZ)V

    goto/16 :goto_0

    .line 378
    :cond_7
    iget v13, v3, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->type:I

    const/4 v14, 0x5

    if-ne v13, v14, :cond_0

    .line 380
    invoke-direct/range {p0 .. p0}, Lcom/nokia/homescreen/apps_menu/FolderView;->updatePositions()V

    .line 381
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/nokia/homescreen/apps_menu/FolderView;->mStorage:Lcom/nokia/homescreen/apps_menu/AppsMenuContent;

    iget v14, v3, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->id:I

    invoke-virtual {v13, v14}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->removeFolder(I)V

    goto/16 :goto_0

    .line 386
    :pswitch_4
    move-object/from16 v0, p0

    invoke-direct {v0, v3}, Lcom/nokia/homescreen/apps_menu/FolderView;->switchColor(Lcom/nokia/homescreen/apps_menu/items/ItemStructure;)V

    .line 387
    const v13, 0x7f08002e

    invoke-virtual {v6, v13}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v8

    check-cast v8, Landroid/widget/RelativeLayout;

    .line 388
    .local v8, "layout":Landroid/widget/RelativeLayout;
    iget v13, v3, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->color:I

    invoke-virtual {v8, v13}, Landroid/view/View;->setBackgroundColor(I)V

    .line 389
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/nokia/homescreen/apps_menu/FolderView;->mStorage:Lcom/nokia/homescreen/apps_menu/AppsMenuContent;

    const/4 v14, 0x1

    invoke-virtual {v13, v3, v14}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->updateItemUserColor(Lcom/nokia/homescreen/apps_menu/items/ItemStructure;Z)V

    goto/16 :goto_0

    .line 318
    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_2
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_3
        :pswitch_0
        :pswitch_0
        :pswitch_4
    .end packed-switch
.end method

.method public requestDisallowInterceptTouchEvent(Z)V
    .locals 0
    .param p1, "disallowIntercept"    # Z

    .prologue
    .line 487
    if-eqz p1, :cond_0

    .line 489
    invoke-virtual {p0}, Lcom/nokia/homescreen/apps_menu/FolderView;->cancelLongTapHandling()V

    .line 491
    :cond_0
    invoke-super {p0, p1}, Landroid/view/ViewGroup;->requestDisallowInterceptTouchEvent(Z)V

    .line 492
    return-void
.end method

.method public resetView()V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 716
    const/4 v0, 0x1

    invoke-virtual {p0, v1, v0}, Lcom/nokia/homescreen/apps_menu/FolderView;->setEditMode(ZZ)V

    .line 717
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mScroll:Lcom/nokia/homescreen/views/CustomScrollView;

    invoke-virtual {v0, v1, v1}, Landroid/widget/ScrollView;->scrollTo(II)V

    .line 718
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mAppNotAvailableDialog:Landroid/app/AlertDialog;

    if-eqz v0, :cond_0

    .line 719
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mAppNotAvailableDialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->cancel()V

    .line 721
    :cond_0
    return-void
.end method

.method public reloadGridConfig()V
    .locals 2

    .prologue
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mGridView:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mContext:Landroid/content/Context;

    if-nez v0, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/nokia/homescreen/apps_menu/HomeConfig;->getGridColumns(Landroid/content/Context;)I

    move-result v0

    iget-object v1, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mGridView:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    invoke-virtual {v1}, Lcom/nokia/homescreen/views/ContentView;->getColumns()I

    move-result v1

    if-eq v0, v1, :cond_0

    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/nokia/homescreen/apps_menu/HomeConfig;->getTileCellSize(Landroid/content/Context;)I

    move-result v0

    iput v0, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mCellSize:I

    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mGridView:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    invoke-virtual {v0}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->reloadGridConfig()V

    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mAdapter:Lcom/nokia/homescreen/apps_menu/AppsMenuAdapter;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mAdapter:Lcom/nokia/homescreen/apps_menu/AppsMenuAdapter;

    invoke-virtual {v0}, Lcom/nokia/homescreen/apps_menu/AppsMenuAdapter;->clearCache()V

    :cond_2
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mGridView:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    invoke-virtual {v0}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->refresh()V

    invoke-direct {p0}, Lcom/nokia/homescreen/apps_menu/FolderView;->updateTiles()V

    iget-boolean v0, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mEditMode:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    invoke-virtual {p0, v0, v0}, Lcom/nokia/homescreen/apps_menu/FolderView;->setEditMode(ZZ)V

    goto :goto_0
.end method

.method public setAsShortcut(Landroid/os/Bundle;)V
    .locals 7
    .param p1, "extras"    # Landroid/os/Bundle;

    .prologue
    const/4 v5, 0x0

    const/4 v6, 0x1

    .line 580
    if-eqz p1, :cond_0

    .line 581
    const-string v4, "_id"

    invoke-virtual {p1, v4, v5}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v1

    .line 582
    .local v1, "id":I
    const-string v4, "type"

    invoke-virtual {p1, v4, v5}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v3

    .line 586
    .local v3, "type":I
    if-lez v1, :cond_0

    if-eqz v3, :cond_0

    .line 587
    new-instance v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    const-string v4, ""

    invoke-direct {v0, v4}, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;-><init>(Ljava/lang/String;)V

    .line 588
    .local v0, "data":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2, v6}, Ljava/util/ArrayList;-><init>(I)V

    .line 590
    .local v2, "items":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/nokia/homescreen/apps_menu/items/ItemStructure;>;"
    iput v1, v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->id:I

    .line 591
    iput v3, v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->type:I

    .line 592
    const-string v4, "source"

    const-string v5, ""

    invoke-virtual {p1, v4, v5}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->source:Ljava/lang/String;

    .line 593
    const-string v4, "name"

    const-string v5, ""

    invoke-virtual {p1, v4, v5}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->name:Ljava/lang/String;

    .line 594
    const-string v4, "tlit_name"

    const-string v5, ""

    invoke-virtual {p1, v4, v5}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->tlit_name:Ljava/lang/String;

    .line 595
    const-string v4, "activity"

    const-string v5, ""

    invoke-virtual {p1, v4, v5}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->activity:Ljava/lang/String;

    .line 596
    iput v6, v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->height:I

    .line 597
    iput v6, v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->width:I

    .line 598
    iget-object v4, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mStorage:Lcom/nokia/homescreen/apps_menu/AppsMenuContent;

    invoke-virtual {v4, v0}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->setPositionForPinnedItem(Lcom/nokia/homescreen/apps_menu/items/ItemStructure;)V

    .line 599
    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 600
    iget-object v4, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mStorage:Lcom/nokia/homescreen/apps_menu/AppsMenuContent;

    invoke-virtual {v4, v2, v6, v6}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->updateItems(Ljava/util/ArrayList;ZI)V

    .line 603
    .end local v0    # "data":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    .end local v1    # "id":I
    .end local v2    # "items":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/nokia/homescreen/apps_menu/items/ItemStructure;>;"
    .end local v3    # "type":I
    :cond_0
    return-void
.end method

.method public setEditMode(ZZ)V
    .locals 5
    .param p1, "enabled"    # Z
    .param p2, "invalidateOptions"    # Z

    .prologue
    .line 269
    iget-boolean v2, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mEditMode:Z

    if-eqz v2, :cond_1

    if-nez p1, :cond_1

    .line 270
    iget-object v2, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mNoSpaceDialog:Landroid/app/AlertDialog;

    if-eqz v2, :cond_0

    .line 271
    iget-object v2, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mNoSpaceDialog:Landroid/app/AlertDialog;

    invoke-virtual {v2}, Landroid/app/Dialog;->dismiss()V

    .line 273
    :cond_0
    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-direct {p0, v2, v3}, Lcom/nokia/homescreen/apps_menu/FolderView;->setActiveItem(Lcom/nokia/homescreen/apps_menu/items/ItemStructure;Z)V

    .line 274
    invoke-direct {p0}, Lcom/nokia/homescreen/apps_menu/FolderView;->updatePositions()V

    .line 277
    :cond_1
    iput-boolean p1, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mEditMode:Z

    .line 279
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    invoke-direct {p0}, Lcom/nokia/homescreen/apps_menu/FolderView;->getItemCount()I

    move-result v2

    if-ge v0, v2, :cond_3

    .line 280
    iget-object v2, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mGridView:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    invoke-virtual {v2, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;

    .line 281
    .local v1, "item":Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;
    if-eqz v1, :cond_2

    .line 282
    invoke-virtual {v1, p1}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->setEditMode(Z)V

    .line 283
    invoke-virtual {v1}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->isActive()Z

    move-result v2

    if-nez v2, :cond_2

    .line 284
    const v2, 0x7f080036

    invoke-static {v1, v2, p1}, Lcom/nokia/homescreen/utils/Utils;->setVisibility(Landroid/view/View;IZ)V

    .line 279
    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 289
    .end local v1    # "item":Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;
    :cond_3
    iget-object v2, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mEditModeChangeListener:Lcom/nokia/homescreen/IEditModeChanged;

    if-eqz v2, :cond_4

    .line 290
    iget-object v2, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mEditModeChangeListener:Lcom/nokia/homescreen/IEditModeChanged;

    const/4 v3, 0x1

    iget-boolean v4, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mEditMode:Z

    invoke-interface {v2, v3, v4, p2}, Lcom/nokia/homescreen/IEditModeChanged;->onEditModeChanged(IZZ)V

    .line 294
    :cond_4
    return-void
.end method

.method public setEditModeChangeListener(Lcom/nokia/homescreen/IEditModeChanged;)V
    .locals 0
    .param p1, "listener"    # Lcom/nokia/homescreen/IEditModeChanged;

    .prologue
    .line 133
    iput-object p1, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mEditModeChangeListener:Lcom/nokia/homescreen/IEditModeChanged;

    .line 134
    return-void
.end method

.method public setFolderId(I)V
    .locals 6
    .param p1, "id"    # I

    .prologue
    const/4 v5, 0x0

    .line 209
    iget-object v3, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mStorage:Lcom/nokia/homescreen/apps_menu/AppsMenuContent;

    invoke-virtual {v3}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->dbExists()Z

    move-result v1

    .line 211
    .local v1, "dbExists":Z
    iget v3, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mFolderId:I

    if-eq p1, v3, :cond_2

    .line 212
    iput p1, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mFolderId:I

    .line 214
    iget-object v3, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mAdapter:Lcom/nokia/homescreen/apps_menu/AppsMenuAdapter;

    if-eqz v3, :cond_0

    .line 215
    iget-object v3, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mAdapter:Lcom/nokia/homescreen/apps_menu/AppsMenuAdapter;

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Lcom/nokia/homescreen/apps_menu/AppsMenuAdapter;->changeCursor(Landroid/database/Cursor;)V

    .line 218
    :cond_0
    iget-object v3, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mStorage:Lcom/nokia/homescreen/apps_menu/AppsMenuContent;

    invoke-virtual {v3, p1}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->getAll(I)Landroid/database/Cursor;

    move-result-object v0

    .line 219
    .local v0, "content":Landroid/database/Cursor;
    new-instance v3, Lcom/nokia/homescreen/apps_menu/AppsMenuAdapter;

    iget-object v4, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mContext:Landroid/content/Context;

    invoke-direct {v3, v4, v0, v5}, Lcom/nokia/homescreen/apps_menu/AppsMenuAdapter;-><init>(Landroid/content/Context;Landroid/database/Cursor;I)V

    iput-object v3, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mAdapter:Lcom/nokia/homescreen/apps_menu/AppsMenuAdapter;

    .line 220
    const v3, 0x7f080013

    invoke-virtual {p0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lcom/nokia/homescreen/views/ContentView;

    .line 221
    .local v2, "grid":Lcom/nokia/homescreen/views/ContentView;
    iget-object v3, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mAdapter:Lcom/nokia/homescreen/apps_menu/AppsMenuAdapter;

    invoke-virtual {v2, v3}, Lcom/nokia/homescreen/views/ContentView;->setAdapter(Lcom/nokia/homescreen/apps_menu/AppsMenuAdapter;)V

    .line 222
    invoke-virtual {v2, p0}, Lcom/nokia/homescreen/views/ContentView;->setOnItemActionListener(Lcom/nokia/homescreen/views/ContentView$OnItemActionListener;)V

    .line 223
    if-eqz v1, :cond_1

    .line 224
    iget-object v3, p0, Lcom/nokia/homescreen/apps_menu/FolderView;->mGridView:Lcom/nokia/homescreen/apps_menu/MenuGridView;

    invoke-virtual {v3}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->refresh()V

    .line 225
    invoke-direct {p0}, Lcom/nokia/homescreen/apps_menu/FolderView;->updateTiles()V

    .line 227
    :cond_1
    const/4 v3, 0x1

    invoke-virtual {p0, v5, v3}, Lcom/nokia/homescreen/apps_menu/FolderView;->setEditMode(ZZ)V

    .line 229
    .end local v0    # "content":Landroid/database/Cursor;
    .end local v2    # "grid":Lcom/nokia/homescreen/views/ContentView;
    :cond_2
    return-void
.end method

.method public setTileAlarm(Ljava/lang/String;)V
    .locals 2
    .param p1, "timer"    # Ljava/lang/String;

    .prologue
    .line 666
    sget-object v1, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->APP_CLOCK:Landroid/content/ComponentName;

    invoke-direct {p0, v1}, Lcom/nokia/homescreen/apps_menu/FolderView;->getTileView(Landroid/content/ComponentName;)Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcut;

    move-result-object v0

    .line 667
    .local v0, "tile":Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcut;
    if-eqz v0, :cond_0

    .line 668
    if-eqz p1, :cond_1

    .line 669
    invoke-virtual {v0, p1}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcut;->appendCounterToLabel(Ljava/lang/String;)V

    .line 674
    :cond_0
    :goto_0
    sput-object p1, Lcom/nokia/homescreen/apps_menu/FolderView;->mTileAlarm:Ljava/lang/String;

    .line 675
    return-void

    .line 671
    :cond_1
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcut;->setLabel(Ljava/lang/String;)V

    goto :goto_0
.end method

.method public setTileBadges(Ljava/util/ArrayList;)V
    .locals 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList",
            "<",
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;>;)V"
        }
    .end annotation

    .prologue
    .line 680
    .local p1, "container":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/String;>;>;"
    if-eqz p1, :cond_3

    .line 682
    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    .local v4, "i$":Ljava/util/Iterator;
    :cond_0
    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_2

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/HashMap;

    .line 684
    .local v5, "node":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/String;>;"
    const-string v9, "source"

    invoke-virtual {v5, v9}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .line 685
    .local v6, "source":Ljava/lang/String;
    const-string v9, "activity"

    invoke-virtual {v5, v9}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 686
    .local v0, "act":Ljava/lang/String;
    const-string v9, "badge"

    invoke-virtual {v5, v9}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 688
    .local v1, "badgeValue":Ljava/lang/String;
    if-eqz v6, :cond_0

    if-eqz v0, :cond_0

    .line 689
    new-instance v2, Landroid/content/ComponentName;

    invoke-direct {v2, v6, v0}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 690
    .local v2, "cn":Landroid/content/ComponentName;
    invoke-direct {p0, v2}, Lcom/nokia/homescreen/apps_menu/FolderView;->getTileView(Landroid/content/ComponentName;)Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcut;

    move-result-object v7

    .line 695
    .local v7, "tile":Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcut;
    if-eqz v7, :cond_0

    if-eqz v1, :cond_0

    .line 696
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v9

    if-lez v9, :cond_1

    .line 698
    :try_start_0
    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v8

    .line 699
    .local v8, "value":I
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v9

    const-string v10, "%d"

    const/4 v11, 0x1

    new-array v11, v11, [Ljava/lang/Object;

    const/4 v12, 0x0

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    aput-object v13, v11, v12

    invoke-static {v9, v10, v11}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v1

    .line 703
    .end local v8    # "value":I
    :goto_1
    invoke-virtual {v7, v1}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcut;->appendCounterToLabel(Ljava/lang/String;)V

    goto :goto_0

    .line 700
    :catch_0
    move-exception v3

    .line 701
    .local v3, "ex":Ljava/lang/NumberFormatException;
    sget-object v9, Lcom/nokia/homescreen/apps_menu/FolderView;->TAG:Ljava/lang/String;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "Couldn\'t convert \'"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, "\' to Integer!"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 705
    .end local v3    # "ex":Ljava/lang/NumberFormatException;
    :cond_1
    const/4 v9, 0x0

    invoke-virtual {v7, v9}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcut;->setLabel(Ljava/lang/String;)V

    goto :goto_0

    .line 711
    .end local v0    # "act":Ljava/lang/String;
    .end local v1    # "badgeValue":Ljava/lang/String;
    .end local v2    # "cn":Landroid/content/ComponentName;
    .end local v5    # "node":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/String;>;"
    .end local v6    # "source":Ljava/lang/String;
    .end local v7    # "tile":Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcut;
    :cond_2
    sput-object p1, Lcom/nokia/homescreen/apps_menu/FolderView;->mTileBadges:Ljava/util/ArrayList;

    .line 713
    .end local v4    # "i$":Ljava/util/Iterator;
    :cond_3
    return-void
.end method

.method public setTileCalendar()V
    .locals 5

    .prologue
    .line 642
    sget-object v3, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->APP_CALENDAR:Landroid/content/ComponentName;

    invoke-direct {p0, v3}, Lcom/nokia/homescreen/apps_menu/FolderView;->getTileView(Landroid/content/ComponentName;)Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcut;

    move-result-object v1

    .line 643
    .local v1, "tile":Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcut;
    if-eqz v1, :cond_0

    .line 644
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v2

    .line 645
    .local v2, "today":Ljava/util/Calendar;
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v3

    iget-object v0, v3, Landroid/content/res/Configuration;->locale:Ljava/util/Locale;

    .line 647
    .local v0, "local":Ljava/util/Locale;
    const/4 v3, 0x5

    invoke-virtual {v2, v3}, Ljava/util/Calendar;->get(I)I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcut;->setCounter(I)V

    .line 648
    const/4 v3, 0x7

    const/4 v4, 0x2

    invoke-virtual {v2, v3, v4, v0}, Ljava/util/Calendar;->getDisplayName(IILjava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcut;->setLabel(Ljava/lang/String;)V

    .line 650
    .end local v0    # "local":Ljava/util/Locale;
    .end local v2    # "today":Ljava/util/Calendar;
    :cond_0
    return-void
.end method

.method public setTileEmail(I)V
    .locals 2
    .param p1, "newEmails"    # I

    .prologue
    .line 653
    sget-object v1, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->APP_EMAIL:Landroid/content/ComponentName;

    invoke-direct {p0, v1}, Lcom/nokia/homescreen/apps_menu/FolderView;->getTileView(Landroid/content/ComponentName;)Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcut;

    move-result-object v0

    .line 654
    .local v0, "tile":Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcut;
    if-eqz v0, :cond_0

    .line 655
    if-lez p1, :cond_1

    .line 656
    invoke-virtual {v0, p1}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcut;->appendCounterToLabel(I)V

    .line 662
    :cond_0
    :goto_0
    sput p1, Lcom/nokia/homescreen/apps_menu/FolderView;->mTileNewEmails:I

    .line 663
    return-void

    .line 659
    :cond_1
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcut;->setLabel(Ljava/lang/String;)V

    goto :goto_0
.end method

.method public setTilePhone(I)V
    .locals 2
    .param p1, "missedCalls"    # I

    .prologue
    .line 629
    sget-object v1, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->APP_PHONE:Landroid/content/ComponentName;

    invoke-direct {p0, v1}, Lcom/nokia/homescreen/apps_menu/FolderView;->getTileView(Landroid/content/ComponentName;)Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcut;

    move-result-object v0

    .line 630
    .local v0, "tile":Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcut;
    if-eqz v0, :cond_0

    .line 631
    if-lez p1, :cond_1

    .line 632
    invoke-virtual {v0, p1}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcut;->appendCounterToLabel(I)V

    .line 638
    :cond_0
    :goto_0
    sput p1, Lcom/nokia/homescreen/apps_menu/FolderView;->mTileMissedCalls:I

    .line 639
    return-void

    .line 635
    :cond_1
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcut;->setLabel(Ljava/lang/String;)V

    goto :goto_0
.end method
