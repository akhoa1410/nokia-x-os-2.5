.class public Lcom/nokia/homescreen/apps_list/AppsListFragment;
.super Landroid/support/v4/app/Fragment;
.source "AppsListFragment.java"

# interfaces
.implements Lcom/nokia/homescreen/IHomescreenPage;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/nokia/homescreen/apps_list/AppsListFragment$AppListCallback;
    }
.end annotation


# instance fields
.field private mAlertDialog:Landroid/app/AlertDialog;

.field private mAppsListAdapter:Lcom/nokia/homescreen/apps_list/AppsListAdapter;

.field private final mBroadcastReceiver:Landroid/content/BroadcastReceiver;

.field private mCallback:Lcom/nokia/homescreen/apps_list/AppsListFragment$AppListCallback;

.field private mContent:Lcom/nokia/homescreen/apps_menu/AppsMenuContent;

.field private mContext:Landroid/content/Context;

.field private mCursor:Landroid/database/Cursor;

.field private mCursorWrapper:Lcom/nokia/homescreen/apps_list/AppsListCursorWrapper;

.field private mExpanded:Z

.field private mHomeNoSpaceDialog:Landroid/app/AlertDialog;

.field private mView:Landroid/widget/ExpandableListView;


# direct methods
.method public constructor <init>()V
    .locals 1

    .prologue
    .line 85
    invoke-direct {p0}, Landroid/support/v4/app/Fragment;-><init>()V

    .line 76
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/nokia/homescreen/apps_list/AppsListFragment;->mCursorWrapper:Lcom/nokia/homescreen/apps_list/AppsListCursorWrapper;

    .line 77
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/nokia/homescreen/apps_list/AppsListFragment;->mExpanded:Z

    .line 92
    new-instance v0, Lcom/nokia/homescreen/apps_list/AppsListFragment$1;

    invoke-direct {v0, p0}, Lcom/nokia/homescreen/apps_list/AppsListFragment$1;-><init>(Lcom/nokia/homescreen/apps_list/AppsListFragment;)V

    iput-object v0, p0, Lcom/nokia/homescreen/apps_list/AppsListFragment;->mBroadcastReceiver:Landroid/content/BroadcastReceiver;

    .line 86
    return-void
.end method

.method static synthetic access$000(Lcom/nokia/homescreen/apps_list/AppsListFragment;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/nokia/homescreen/apps_list/AppsListFragment;
    .param p1, "x1"    # Ljava/lang/String;

    .prologue
    .line 59
    invoke-direct {p0, p1}, Lcom/nokia/homescreen/apps_list/AppsListFragment;->llog(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$100(Lcom/nokia/homescreen/apps_list/AppsListFragment;)Landroid/database/Cursor;
    .locals 1
    .param p0, "x0"    # Lcom/nokia/homescreen/apps_list/AppsListFragment;

    .prologue
    .line 59
    iget-object v0, p0, Lcom/nokia/homescreen/apps_list/AppsListFragment;->mCursor:Landroid/database/Cursor;

    return-object v0
.end method

.method static synthetic access$1000(Lcom/nokia/homescreen/apps_list/AppsListFragment;)V
    .locals 0
    .param p0, "x0"    # Lcom/nokia/homescreen/apps_list/AppsListFragment;

    .prologue
    .line 59
    invoke-direct {p0}, Lcom/nokia/homescreen/apps_list/AppsListFragment;->launchSearch()V

    return-void
.end method

.method static synthetic access$102(Lcom/nokia/homescreen/apps_list/AppsListFragment;Landroid/database/Cursor;)Landroid/database/Cursor;
    .locals 0
    .param p0, "x0"    # Lcom/nokia/homescreen/apps_list/AppsListFragment;
    .param p1, "x1"    # Landroid/database/Cursor;

    .prologue
    .line 59
    iput-object p1, p0, Lcom/nokia/homescreen/apps_list/AppsListFragment;->mCursor:Landroid/database/Cursor;

    return-object p1
.end method

.method static synthetic access$1102(Lcom/nokia/homescreen/apps_list/AppsListFragment;Landroid/app/AlertDialog;)Landroid/app/AlertDialog;
    .locals 0
    .param p0, "x0"    # Lcom/nokia/homescreen/apps_list/AppsListFragment;
    .param p1, "x1"    # Landroid/app/AlertDialog;

    .prologue
    .line 59
    iput-object p1, p0, Lcom/nokia/homescreen/apps_list/AppsListFragment;->mHomeNoSpaceDialog:Landroid/app/AlertDialog;

    return-object p1
.end method

.method static synthetic access$1202(Lcom/nokia/homescreen/apps_list/AppsListFragment;Landroid/app/AlertDialog;)Landroid/app/AlertDialog;
    .locals 0
    .param p0, "x0"    # Lcom/nokia/homescreen/apps_list/AppsListFragment;
    .param p1, "x1"    # Landroid/app/AlertDialog;

    .prologue
    .line 59
    iput-object p1, p0, Lcom/nokia/homescreen/apps_list/AppsListFragment;->mAlertDialog:Landroid/app/AlertDialog;

    return-object p1
.end method

.method static synthetic access$200(Lcom/nokia/homescreen/apps_list/AppsListFragment;)Lcom/nokia/homescreen/apps_menu/AppsMenuContent;
    .locals 1
    .param p0, "x0"    # Lcom/nokia/homescreen/apps_list/AppsListFragment;

    .prologue
    .line 59
    iget-object v0, p0, Lcom/nokia/homescreen/apps_list/AppsListFragment;->mContent:Lcom/nokia/homescreen/apps_menu/AppsMenuContent;

    return-object v0
.end method

.method static synthetic access$300(Lcom/nokia/homescreen/apps_list/AppsListFragment;)Lcom/nokia/homescreen/apps_list/AppsListCursorWrapper;
    .locals 1
    .param p0, "x0"    # Lcom/nokia/homescreen/apps_list/AppsListFragment;

    .prologue
    .line 59
    iget-object v0, p0, Lcom/nokia/homescreen/apps_list/AppsListFragment;->mCursorWrapper:Lcom/nokia/homescreen/apps_list/AppsListCursorWrapper;

    return-object v0
.end method

.method static synthetic access$302(Lcom/nokia/homescreen/apps_list/AppsListFragment;Lcom/nokia/homescreen/apps_list/AppsListCursorWrapper;)Lcom/nokia/homescreen/apps_list/AppsListCursorWrapper;
    .locals 0
    .param p0, "x0"    # Lcom/nokia/homescreen/apps_list/AppsListFragment;
    .param p1, "x1"    # Lcom/nokia/homescreen/apps_list/AppsListCursorWrapper;

    .prologue
    .line 59
    iput-object p1, p0, Lcom/nokia/homescreen/apps_list/AppsListFragment;->mCursorWrapper:Lcom/nokia/homescreen/apps_list/AppsListCursorWrapper;

    return-object p1
.end method

.method static synthetic access$400(Lcom/nokia/homescreen/apps_list/AppsListFragment;)Lcom/nokia/homescreen/apps_list/AppsListAdapter;
    .locals 1
    .param p0, "x0"    # Lcom/nokia/homescreen/apps_list/AppsListFragment;

    .prologue
    .line 59
    iget-object v0, p0, Lcom/nokia/homescreen/apps_list/AppsListFragment;->mAppsListAdapter:Lcom/nokia/homescreen/apps_list/AppsListAdapter;

    return-object v0
.end method

.method static synthetic access$500(Lcom/nokia/homescreen/apps_list/AppsListFragment;)Landroid/widget/ExpandableListView;
    .locals 1
    .param p0, "x0"    # Lcom/nokia/homescreen/apps_list/AppsListFragment;

    .prologue
    .line 59
    iget-object v0, p0, Lcom/nokia/homescreen/apps_list/AppsListFragment;->mView:Landroid/widget/ExpandableListView;

    return-object v0
.end method

.method static synthetic access$600(Lcom/nokia/homescreen/apps_list/AppsListFragment;)Z
    .locals 1
    .param p0, "x0"    # Lcom/nokia/homescreen/apps_list/AppsListFragment;

    .prologue
    .line 59
    iget-boolean v0, p0, Lcom/nokia/homescreen/apps_list/AppsListFragment;->mExpanded:Z

    return v0
.end method

.method static synthetic access$700(Lcom/nokia/homescreen/apps_list/AppsListFragment;ZI)V
    .locals 0
    .param p0, "x0"    # Lcom/nokia/homescreen/apps_list/AppsListFragment;
    .param p1, "x1"    # Z
    .param p2, "x2"    # I

    .prologue
    .line 59
    invoke-direct {p0, p1, p2}, Lcom/nokia/homescreen/apps_list/AppsListFragment;->handleList(ZI)V

    return-void
.end method

.method static synthetic access$800(Lcom/nokia/homescreen/apps_list/AppsListFragment;)Landroid/content/Context;
    .locals 1
    .param p0, "x0"    # Lcom/nokia/homescreen/apps_list/AppsListFragment;

    .prologue
    .line 59
    iget-object v0, p0, Lcom/nokia/homescreen/apps_list/AppsListFragment;->mContext:Landroid/content/Context;

    return-object v0
.end method

.method static synthetic access$900(Lcom/nokia/homescreen/apps_list/AppsListFragment;Ljava/lang/String;IZ)V
    .locals 0
    .param p0, "x0"    # Lcom/nokia/homescreen/apps_list/AppsListFragment;
    .param p1, "x1"    # Ljava/lang/String;
    .param p2, "x2"    # I
    .param p3, "x3"    # Z

    .prologue
    .line 59
    invoke-direct {p0, p1, p2, p3}, Lcom/nokia/homescreen/apps_list/AppsListFragment;->openFolderPopup(Ljava/lang/String;IZ)V

    return-void
.end method

.method private addToFolder(I)V
    .locals 3

    .prologue
    .line 448
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/nokia/homescreen/apps_list/AppsListFragment;->mContext:Landroid/content/Context;

    const-class v2, Lcom/nokia/homescreen/apps_list/NewFolderActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 449
    const-string v1, "id"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 451
    const/high16 v1, 0x40000000    # 2.0f

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 452
    iget-object v1, p0, Lcom/nokia/homescreen/apps_list/AppsListFragment;->mContext:Landroid/content/Context;

    invoke-virtual {v1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 453
    invoke-virtual {p0}, Landroid/support/v4/app/Fragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    check-cast v0, Lcom/nokia/homescreen/LauncherActivity;

    invoke-virtual {v0}, Lcom/nokia/homescreen/LauncherActivity;->onActivityLaunched()V

    .line 454
    return-void
.end method

.method private checkIfPinnable(Lcom/nokia/homescreen/apps_menu/items/ItemStructure;)Z
    .locals 3
    .param p1, "data"    # Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    .prologue
    .line 468
    const/4 v0, 0x1

    .line 470
    .local v0, "isPinnable":Z
    iget v1, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posX:I

    const/4 v2, -0x1

    if-eq v1, v2, :cond_0

    .line 471
    const/4 v0, 0x0

    .line 476
    :goto_0
    return v0

    .line 473
    :cond_0
    iget-object v1, p0, Lcom/nokia/homescreen/apps_list/AppsListFragment;->mContent:Lcom/nokia/homescreen/apps_menu/AppsMenuContent;

    invoke-virtual {v1, p1}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->pinningAllowed(Lcom/nokia/homescreen/apps_menu/items/ItemStructure;)Z

    move-result v0

    goto :goto_0
.end method

.method private deleteFolder(I)V
    .locals 4
    .param p1, "folderID"    # I

    .prologue
    .line 418
    const/4 v0, 0x0

    .line 420
    .local v0, "message":Ljava/lang/String;
    iget-object v1, p0, Lcom/nokia/homescreen/apps_list/AppsListFragment;->mContent:Lcom/nokia/homescreen/apps_menu/AppsMenuContent;

    invoke-virtual {v1, p1}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->countFolderItems(I)I

    move-result v1

    if-lez v1, :cond_0

    .line 421
    iget-object v1, p0, Lcom/nokia/homescreen/apps_list/AppsListFragment;->mContext:Landroid/content/Context;

    const v2, 0x7f0a002b

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 424
    :cond_0
    new-instance v1, Landroid/app/AlertDialog$Builder;

    iget-object v2, p0, Lcom/nokia/homescreen/apps_list/AppsListFragment;->mContext:Landroid/content/Context;

    invoke-direct {v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const v2, 0x7f0a002a

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const v2, 0x7f0a003c

    new-instance v3, Lcom/nokia/homescreen/apps_list/AppsListFragment$9;

    invoke-direct {v3, p0, p1}, Lcom/nokia/homescreen/apps_list/AppsListFragment$9;-><init>(Lcom/nokia/homescreen/apps_list/AppsListFragment;I)V

    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const v2, 0x7f0a001a

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Lcom/nokia/homescreen/apps_list/AppsListFragment$8;

    invoke-direct {v2, p0}, Lcom/nokia/homescreen/apps_list/AppsListFragment$8;-><init>(Lcom/nokia/homescreen/apps_list/AppsListFragment;)V

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v1

    iput-object v1, p0, Lcom/nokia/homescreen/apps_list/AppsListFragment;->mAlertDialog:Landroid/app/AlertDialog;

    .line 444
    iget-object v1, p0, Lcom/nokia/homescreen/apps_list/AppsListFragment;->mAlertDialog:Landroid/app/AlertDialog;

    invoke-virtual {v1}, Landroid/app/Dialog;->show()V

    .line 445
    return-void
.end method

.method private handleList(ZI)V
    .locals 4
    .param p1, "expand"    # Z
    .param p2, "pos"    # I

    .prologue
    .line 291
    iget-object v2, p0, Lcom/nokia/homescreen/apps_list/AppsListFragment;->mAppsListAdapter:Lcom/nokia/homescreen/apps_list/AppsListAdapter;

    invoke-virtual {v2}, Landroid/widget/CursorTreeAdapter;->getGroupCount()I

    move-result v0

    .line 292
    .local v0, "count":I
    iput-boolean p1, p0, Lcom/nokia/homescreen/apps_list/AppsListFragment;->mExpanded:Z

    .line 294
    const/4 v1, 0x1

    .local v1, "position":I
    :goto_0
    if-gt v1, v0, :cond_1

    .line 295
    const/4 v2, 0x1

    if-ne v2, p1, :cond_0

    .line 296
    iget-object v2, p0, Lcom/nokia/homescreen/apps_list/AppsListFragment;->mView:Landroid/widget/ExpandableListView;

    add-int/lit8 v3, v1, -0x1

    invoke-virtual {v2, v3}, Landroid/widget/ExpandableListView;->expandGroup(I)Z

    .line 294
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 298
    :cond_0
    iget-object v2, p0, Lcom/nokia/homescreen/apps_list/AppsListFragment;->mView:Landroid/widget/ExpandableListView;

    add-int/lit8 v3, v1, -0x1

    invoke-virtual {v2, v3}, Landroid/widget/ExpandableListView;->collapseGroup(I)Z

    goto :goto_1

    .line 300
    :cond_1
    const/4 v2, -0x2

    if-eq v2, p2, :cond_2

    .line 301
    iget-object v2, p0, Lcom/nokia/homescreen/apps_list/AppsListFragment;->mView:Landroid/widget/ExpandableListView;

    invoke-virtual {v2, p2}, Landroid/widget/ExpandableListView;->setSelectedGroup(I)V

    .line 302
    :cond_2
    return-void
.end method

.method private launchSearch()V
    .locals 4

    .prologue
    .line 246
    iget-object v3, p0, Lcom/nokia/homescreen/apps_list/AppsListFragment;->mContext:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    .line 247
    .local v2, "pm":Landroid/content/pm/PackageManager;
    const-string v3, "com.android.quicksearchbox"

    invoke-virtual {v2, v3}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    .line 248
    .local v1, "intent":Landroid/content/Intent;
    if-eqz v1, :cond_0

    .line 250
    :try_start_0
    iget-object v3, p0, Lcom/nokia/homescreen/apps_list/AppsListFragment;->mContext:Landroid/content/Context;

    invoke-virtual {v3, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 251
    invoke-virtual {p0}, Landroid/support/v4/app/Fragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v3

    invoke-static {v3}, Lcom/nokia/homescreen/LauncherActivity;->applyAppOpenTransition(Landroid/content/Context;)V

    check-cast v3, Lcom/nokia/homescreen/LauncherActivity;

    invoke-virtual {v3}, Lcom/nokia/homescreen/LauncherActivity;->onActivityLaunched()V
    :try_end_0
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    .line 256
    :cond_0
    :goto_0
    return-void

    .line 252
    :catch_0
    move-exception v0

    .line 253
    .local v0, "error":Landroid/content/ActivityNotFoundException;
    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/nokia/homescreen/apps_list/AppsListFragment;->llog(Ljava/lang/String;)V

    goto :goto_0
.end method

.method private llog(Ljava/lang/String;)V
    .locals 0
    .param p1, "msg"    # Ljava/lang/String;

    .prologue
    .line 308
    return-void
.end method

.method private openFolderPopup(Ljava/lang/String;IZ)V
    .locals 3

    .prologue
    .line 457
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/nokia/homescreen/apps_list/AppsListFragment;->mContext:Landroid/content/Context;

    const-class v2, Lcom/nokia/homescreen/apps_menu/FolderPopup;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 458
    const-string v1, "id"

    invoke-virtual {v0, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 459
    const-string v1, "name"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 460
    const-string v1, "rename"

    invoke-virtual {v0, v1, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 462
    const/high16 v1, 0x40000000    # 2.0f

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 463
    iget-object v1, p0, Lcom/nokia/homescreen/apps_list/AppsListFragment;->mContext:Landroid/content/Context;

    invoke-virtual {v1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 464
    invoke-virtual {p0}, Landroid/support/v4/app/Fragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    check-cast v0, Lcom/nokia/homescreen/LauncherActivity;

    invoke-virtual {v0}, Lcom/nokia/homescreen/LauncherActivity;->onActivityLaunched()V

    .line 465
    return-void
.end method


# virtual methods
.method public moveToAlphabet(Ljava/lang/String;)V
    .locals 5
    .param p1, "s"    # Ljava/lang/String;

    .prologue
    .line 500
    iget-object v4, p0, Lcom/nokia/homescreen/apps_list/AppsListFragment;->mAppsListAdapter:Lcom/nokia/homescreen/apps_list/AppsListAdapter;

    invoke-virtual {v4}, Landroid/widget/CursorTreeAdapter;->getGroupCount()I

    move-result v1

    .line 502
    .local v1, "count":I
    const/4 v3, 0x0

    .local v3, "position":I
    :goto_0
    if-ge v3, v1, :cond_2

    .line 503
    iget-object v4, p0, Lcom/nokia/homescreen/apps_list/AppsListFragment;->mAppsListAdapter:Lcom/nokia/homescreen/apps_list/AppsListAdapter;

    invoke-virtual {v4, v3}, Landroid/widget/CursorTreeAdapter;->getGroup(I)Landroid/database/Cursor;

    move-result-object v2

    .line 504
    .local v2, "groupData":Landroid/database/Cursor;
    const-string v4, "alphabet"

    invoke-static {v2, v4}, Lcom/nokia/homescreen/utils/CursorHelper;->getString(Landroid/database/Cursor;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 506
    .local v0, "alphabet":Ljava/lang/String;
    if-eqz v0, :cond_3

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v4

    if-eqz v4, :cond_0

    const/4 v4, 0x0

    invoke-virtual {v0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-static {v4}, Ljava/lang/Character;->isLetter(C)Z

    move-result v4

    if-nez v4, :cond_3

    :cond_0
    const/16 v4, 0x23

    invoke-static {v4}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 508
    :cond_1
    iget-object v4, p0, Lcom/nokia/homescreen/apps_list/AppsListFragment;->mView:Landroid/widget/ExpandableListView;

    invoke-virtual {v4, v3}, Landroid/widget/ExpandableListView;->setSelectedGroup(I)V

    .line 512
    .end local v0    # "alphabet":Ljava/lang/String;
    .end local v2    # "groupData":Landroid/database/Cursor;
    :cond_2
    return-void

    .line 502
    .restart local v0    # "alphabet":Ljava/lang/String;
    .restart local v2    # "groupData":Landroid/database/Cursor;
    :cond_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_0
.end method

.method public onActivityCreated(Landroid/os/Bundle;)V
    .locals 4
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    .line 113
    invoke-super {p0, p1}, Landroid/support/v4/app/Fragment;->onActivityCreated(Landroid/os/Bundle;)V

    .line 114
    iget-object v0, p0, Lcom/nokia/homescreen/apps_list/AppsListFragment;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->getInstance(Landroid/content/Context;)Lcom/nokia/homescreen/apps_menu/AppsMenuContent;

    move-result-object v0

    iput-object v0, p0, Lcom/nokia/homescreen/apps_list/AppsListFragment;->mContent:Lcom/nokia/homescreen/apps_menu/AppsMenuContent;

    .line 115
    iget-object v0, p0, Lcom/nokia/homescreen/apps_list/AppsListFragment;->mContent:Lcom/nokia/homescreen/apps_menu/AppsMenuContent;

    invoke-virtual {v0}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->getAlphabets()Landroid/database/Cursor;

    move-result-object v0

    iput-object v0, p0, Lcom/nokia/homescreen/apps_list/AppsListFragment;->mCursor:Landroid/database/Cursor;

    .line 116
    new-instance v0, Lcom/nokia/homescreen/apps_list/AppsListCursorWrapper;

    iget-object v1, p0, Lcom/nokia/homescreen/apps_list/AppsListFragment;->mCursor:Landroid/database/Cursor;

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/nokia/homescreen/apps_list/AppsListCursorWrapper;-><init>(Landroid/database/Cursor;Z)V

    iput-object v0, p0, Lcom/nokia/homescreen/apps_list/AppsListFragment;->mCursorWrapper:Lcom/nokia/homescreen/apps_list/AppsListCursorWrapper;

    .line 118
    new-instance v0, Lcom/nokia/homescreen/apps_list/AppsListAdapter;

    iget-object v1, p0, Lcom/nokia/homescreen/apps_list/AppsListFragment;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/nokia/homescreen/apps_list/AppsListFragment;->mCursorWrapper:Lcom/nokia/homescreen/apps_list/AppsListCursorWrapper;

    iget-object v3, p0, Lcom/nokia/homescreen/apps_list/AppsListFragment;->mContent:Lcom/nokia/homescreen/apps_menu/AppsMenuContent;

    invoke-direct {v0, v1, v2, v3}, Lcom/nokia/homescreen/apps_list/AppsListAdapter;-><init>(Landroid/content/Context;Landroid/database/Cursor;Lcom/nokia/homescreen/apps_menu/AppsMenuContent;)V

    iput-object v0, p0, Lcom/nokia/homescreen/apps_list/AppsListFragment;->mAppsListAdapter:Lcom/nokia/homescreen/apps_list/AppsListAdapter;

    .line 119
    iget-object v0, p0, Lcom/nokia/homescreen/apps_list/AppsListFragment;->mAppsListAdapter:Lcom/nokia/homescreen/apps_list/AppsListAdapter;

    new-instance v1, Lcom/nokia/homescreen/apps_list/AppsListFragment$2;

    invoke-direct {v1, p0}, Lcom/nokia/homescreen/apps_list/AppsListFragment$2;-><init>(Lcom/nokia/homescreen/apps_list/AppsListFragment;)V

    invoke-virtual {v0, v1}, Landroid/widget/BaseExpandableListAdapter;->registerDataSetObserver(Landroid/database/DataSetObserver;)V

    .line 131
    iget-object v0, p0, Lcom/nokia/homescreen/apps_list/AppsListFragment;->mView:Landroid/widget/ExpandableListView;

    iget-object v1, p0, Lcom/nokia/homescreen/apps_list/AppsListFragment;->mAppsListAdapter:Lcom/nokia/homescreen/apps_list/AppsListAdapter;

    invoke-virtual {v0, v1}, Landroid/widget/ExpandableListView;->setAdapter(Landroid/widget/ExpandableListAdapter;)V

    .line 132
    invoke-virtual {p0}, Lcom/nokia/homescreen/apps_list/AppsListFragment;->resetView()V

    .line 133
    return-void
.end method

.method public onActivityResult(IILandroid/content/Intent;)V
    .locals 4
    .param p1, "requestCode"    # I
    .param p2, "resultCode"    # I
    .param p3, "data"    # Landroid/content/Intent;

    .prologue
    const/4 v3, 0x1

    .line 481
    const/4 v2, -0x1

    if-ne p2, v2, :cond_0

    .line 482
    packed-switch p1, :pswitch_data_0

    .line 494
    :cond_0
    :goto_0
    if-ne p1, v3, :cond_1

    .line 495
    invoke-virtual {p0}, Landroid/support/v4/app/Fragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v2

    check-cast v2, Lcom/nokia/homescreen/LauncherActivity;

    invoke-virtual {v2, v3}, Lcom/nokia/homescreen/LauncherActivity;->setPageChangeAllowed(Z)V

    .line 497
    :cond_1
    return-void

    .line 484
    :pswitch_0
    invoke-virtual {p3}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v1

    .line 485
    .local v1, "params":Landroid/os/Bundle;
    if-eqz v1, :cond_0

    .line 486
    const-string v2, "grid_return"

    invoke-virtual {v1, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 487
    .local v0, "alphabetClicked":Ljava/lang/String;
    if-eqz v0, :cond_0

    .line 488
    invoke-virtual {p0, v0}, Lcom/nokia/homescreen/apps_list/AppsListFragment;->moveToAlphabet(Ljava/lang/String;)V

    goto :goto_0

    .line 482
    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
    .end packed-switch
.end method

.method public onAttach(Landroid/app/Activity;)V
    .locals 0
    .param p1, "activity"    # Landroid/app/Activity;

    .prologue
    .line 107
    iput-object p1, p0, Lcom/nokia/homescreen/apps_list/AppsListFragment;->mContext:Landroid/content/Context;

    .line 108
    invoke-super {p0, p1}, Landroid/support/v4/app/Fragment;->onAttach(Landroid/app/Activity;)V

    .line 109
    return-void
.end method

.method public onBackPressed()Z
    .locals 3

    .prologue
    const/4 v1, 0x1

    .line 260
    const/4 v0, 0x1

    .line 261
    .local v0, "headerAdjust":I
    iget-boolean v2, p0, Lcom/nokia/homescreen/apps_list/AppsListFragment;->mExpanded:Z

    if-nez v2, :cond_0

    .line 262
    iget-object v2, p0, Lcom/nokia/homescreen/apps_list/AppsListFragment;->mView:Landroid/widget/ExpandableListView;

    invoke-virtual {v2}, Landroid/widget/AdapterView;->getFirstVisiblePosition()I

    move-result v2

    sub-int/2addr v2, v0

    invoke-direct {p0, v1, v2}, Lcom/nokia/homescreen/apps_list/AppsListFragment;->handleList(ZI)V

    .line 265
    :goto_0
    return v1

    :cond_0
    const/4 v1, 0x0

    goto :goto_0
.end method

.method public onContextItemSelected(Landroid/view/MenuItem;)Z
    .locals 10
    .param p1, "item"    # Landroid/view/MenuItem;

    .prologue
    const/4 v7, 0x1

    .line 356
    invoke-interface {p1}, Landroid/view/MenuItem;->getMenuInfo()Landroid/view/ContextMenu$ContextMenuInfo;

    move-result-object v3

    check-cast v3, Landroid/widget/ExpandableListView$ExpandableListContextMenuInfo;

    .line 357
    .local v3, "info":Landroid/widget/ExpandableListView$ExpandableListContextMenuInfo;
    iget-object v0, v3, Landroid/widget/ExpandableListView$ExpandableListContextMenuInfo;->targetView:Landroid/view/View;

    check-cast v0, Lcom/nokia/homescreen/apps_list/AppsListItem;

    .line 358
    .local v0, "appItem":Lcom/nokia/homescreen/apps_list/AppsListItem;
    const/4 v2, 0x0

    .line 359
    .local v2, "handled":Z
    if-eqz v0, :cond_0

    .line 360
    invoke-virtual {v0}, Lcom/nokia/homescreen/apps_list/AppsListItem;->getData()Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    move-result-object v1

    .line 361
    .local v1, "data":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    if-eqz v1, :cond_0

    .line 362
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v8

    packed-switch v8, :pswitch_data_0

    .line 409
    .end local v1    # "data":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    :cond_0
    :goto_0
    :pswitch_0
    if-eqz v2, :cond_2

    .line 413
    :goto_1
    return v7

    .line 364
    .restart local v1    # "data":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    :pswitch_1
    iget-object v8, p0, Lcom/nokia/homescreen/apps_list/AppsListFragment;->mContext:Landroid/content/Context;

    new-instance v9, Lcom/nokia/homescreen/apps_list/AppsListFragment$7;

    invoke-direct {v9, p0}, Lcom/nokia/homescreen/apps_list/AppsListFragment$7;-><init>(Lcom/nokia/homescreen/apps_list/AppsListFragment;)V

    invoke-static {v8, v9}, Lcom/nokia/homescreen/utils/Utils;->checkHomePageSpace(Landroid/content/Context;Landroid/content/DialogInterface$OnDismissListener;)Landroid/app/AlertDialog;

    move-result-object v8

    iput-object v8, p0, Lcom/nokia/homescreen/apps_list/AppsListFragment;->mHomeNoSpaceDialog:Landroid/app/AlertDialog;

    .line 370
    iget-object v8, p0, Lcom/nokia/homescreen/apps_list/AppsListFragment;->mHomeNoSpaceDialog:Landroid/app/AlertDialog;

    if-nez v8, :cond_1

    .line 371
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4, v7}, Ljava/util/ArrayList;-><init>(I)V

    .line 372
    .local v4, "items":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/nokia/homescreen/apps_menu/items/ItemStructure;>;"
    iput v7, v1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->height:I

    .line 373
    iput v7, v1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->width:I

    .line 374
    iget-object v8, p0, Lcom/nokia/homescreen/apps_list/AppsListFragment;->mContent:Lcom/nokia/homescreen/apps_menu/AppsMenuContent;

    invoke-virtual {v8, v1}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->setPositionForPinnedItem(Lcom/nokia/homescreen/apps_menu/items/ItemStructure;)V

    .line 375
    invoke-virtual {v4, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 376
    iget-object v8, p0, Lcom/nokia/homescreen/apps_list/AppsListFragment;->mContent:Lcom/nokia/homescreen/apps_menu/AppsMenuContent;

    invoke-virtual {v8, v4, v7, v7}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->updateItems(Ljava/util/ArrayList;ZI)V

    .line 377
    iget-object v8, p0, Lcom/nokia/homescreen/apps_list/AppsListFragment;->mCallback:Lcom/nokia/homescreen/apps_list/AppsListFragment$AppListCallback;

    if-eqz v8, :cond_1

    .line 378
    iget-object v8, p0, Lcom/nokia/homescreen/apps_list/AppsListFragment;->mCallback:Lcom/nokia/homescreen/apps_list/AppsListFragment$AppListCallback;

    invoke-interface {v8}, Lcom/nokia/homescreen/apps_list/AppsListFragment$AppListCallback;->MoveToHome()V

    .line 381
    .end local v4    # "items":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/nokia/homescreen/apps_menu/items/ItemStructure;>;"
    :cond_1
    const/4 v2, 0x1

    .line 382
    goto :goto_0

    .line 384
    :pswitch_2
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "package:"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    iget-object v9, v1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->source:Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v5

    .line 385
    .local v5, "packageURI":Landroid/net/Uri;
    new-instance v6, Landroid/content/Intent;

    const-string v8, "android.intent.action.DELETE"

    invoke-direct {v6, v8, v5}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 387
    .local v6, "uninstallIntent":Landroid/content/Intent;
    const/high16 v8, 0x40000000    # 2.0f

    invoke-virtual {v6, v8}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 388
    iget-object v8, p0, Lcom/nokia/homescreen/apps_list/AppsListFragment;->mContext:Landroid/content/Context;

    invoke-virtual {v8, v6}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 389
    const/4 v2, 0x1

    .line 390
    goto :goto_0

    .line 392
    .end local v5    # "packageURI":Landroid/net/Uri;
    .end local v6    # "uninstallIntent":Landroid/content/Intent;
    :pswitch_3
    iget v8, v1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->id:I

    invoke-direct {p0, v8}, Lcom/nokia/homescreen/apps_list/AppsListFragment;->deleteFolder(I)V

    .line 393
    const/4 v2, 0x1

    .line 394
    goto :goto_0

    .line 396
    :pswitch_4
    iget v8, v1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->id:I

    invoke-direct {p0, v8}, Lcom/nokia/homescreen/apps_list/AppsListFragment;->addToFolder(I)V

    .line 397
    const/4 v2, 0x1

    .line 398
    goto :goto_0

    .line 400
    :pswitch_5
    iget-object v8, v1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->name:Ljava/lang/String;

    iget v9, v1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->id:I

    invoke-direct {p0, v8, v9, v7}, Lcom/nokia/homescreen/apps_list/AppsListFragment;->openFolderPopup(Ljava/lang/String;IZ)V

    .line 401
    const/4 v2, 0x1

    .line 402
    goto :goto_0

    .line 413
    .end local v1    # "data":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    :cond_2
    invoke-super {p0, p1}, Landroid/support/v4/app/Fragment;->onContextItemSelected(Landroid/view/MenuItem;)Z

    move-result v7

    goto :goto_1

    .line 362
    :pswitch_data_0
    .packed-switch 0x7f080050
        :pswitch_1
        :pswitch_5
        :pswitch_3
        :pswitch_4
        :pswitch_0
        :pswitch_2
    .end packed-switch
.end method

.method public onCreateContextMenu(Landroid/view/ContextMenu;Landroid/view/View;Landroid/view/ContextMenu$ContextMenuInfo;)V
    .locals 12
    .param p1, "menu"    # Landroid/view/ContextMenu;
    .param p2, "v"    # Landroid/view/View;
    .param p3, "menuInfo"    # Landroid/view/ContextMenu$ContextMenuInfo;

    .prologue
    const/4 v11, 0x5

    const/4 v8, 0x0

    const/4 v7, 0x1

    .line 313
    invoke-super {p0, p1, p2, p3}, Landroid/support/v4/app/Fragment;->onCreateContextMenu(Landroid/view/ContextMenu;Landroid/view/View;Landroid/view/ContextMenu$ContextMenuInfo;)V

    .line 315
    const/4 v1, 0x0

    .line 317
    .local v1, "aMenuInfo":Landroid/widget/ExpandableListView$ExpandableListContextMenuInfo;
    :try_start_0
    move-object v0, p3

    check-cast v0, Landroid/widget/ExpandableListView$ExpandableListContextMenuInfo;

    move-object v1, v0
    :try_end_0
    .catch Ljava/lang/ClassCastException; {:try_start_0 .. :try_end_0} :catch_0

    .line 323
    :goto_0
    if-eqz v1, :cond_0

    iget-wide v9, v1, Landroid/widget/ExpandableListView$ExpandableListContextMenuInfo;->packedPosition:J

    invoke-static {v9, v10}, Landroid/widget/ExpandableListView;->getPackedPositionType(J)I

    move-result v6

    if-ne v6, v7, :cond_0

    .line 324
    iget-object v6, p0, Lcom/nokia/homescreen/apps_list/AppsListFragment;->mContext:Landroid/content/Context;

    check-cast v6, Landroid/app/Activity;

    invoke-virtual {v6}, Landroid/app/Activity;->getMenuInflater()Landroid/view/MenuInflater;

    move-result-object v4

    .line 325
    .local v4, "inflater":Landroid/view/MenuInflater;
    const/high16 v6, 0x7f0b0000

    invoke-virtual {v4, v6, p1}, Landroid/view/MenuInflater;->inflate(ILandroid/view/Menu;)V

    .line 327
    iget-object v6, v1, Landroid/widget/ExpandableListView$ExpandableListContextMenuInfo;->targetView:Landroid/view/View;

    check-cast v6, Lcom/nokia/homescreen/apps_list/AppsListItem;

    check-cast v6, Lcom/nokia/homescreen/apps_list/AppsListItem;

    invoke-virtual {v6}, Lcom/nokia/homescreen/apps_list/AppsListItem;->getData()Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    move-result-object v2

    .line 328
    .local v2, "data":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    if-eqz v2, :cond_0

    .line 329
    const v6, 0x7f080050

    invoke-interface {p1, v6}, Landroid/view/ContextMenu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v5

    .line 330
    .local v5, "item":Landroid/view/MenuItem;
    invoke-direct {p0, v2}, Lcom/nokia/homescreen/apps_list/AppsListFragment;->checkIfPinnable(Lcom/nokia/homescreen/apps_menu/items/ItemStructure;)Z

    move-result v6

    invoke-interface {v5, v6}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 332
    const v6, 0x7f080055

    invoke-interface {p1, v6}, Landroid/view/ContextMenu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v5

    .line 333
    invoke-virtual {v2}, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->hasUninstallOption()Z

    move-result v6

    invoke-interface {v5, v6}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 335
    const v6, 0x7f080052

    invoke-interface {p1, v6}, Landroid/view/ContextMenu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v5

    .line 336
    iget v6, v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->type:I

    if-ne v11, v6, :cond_2

    move v6, v7

    :goto_1
    invoke-interface {v5, v6}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 338
    const v6, 0x7f080053

    invoke-interface {p1, v6}, Landroid/view/ContextMenu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v5

    .line 339
    iget v6, v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->type:I

    if-ne v7, v6, :cond_3

    iget-object v6, p0, Lcom/nokia/homescreen/apps_list/AppsListFragment;->mContent:Lcom/nokia/homescreen/apps_menu/AppsMenuContent;

    invoke-virtual {v6, v2}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->pinningAllowed(Lcom/nokia/homescreen/apps_menu/items/ItemStructure;)Z

    move-result v6

    if-eqz v6, :cond_3

    move v6, v7

    :goto_2
    invoke-interface {v5, v6}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 341
    const v6, 0x7f080054

    invoke-interface {p1, v6}, Landroid/view/ContextMenu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v5

    .line 342
    invoke-interface {v5, v8}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 344
    const v6, 0x7f080051

    invoke-interface {p1, v6}, Landroid/view/ContextMenu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v5

    .line 345
    iget v6, v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->type:I

    if-ne v11, v6, :cond_4

    :goto_3
    invoke-interface {v5, v7}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 349
    .end local v2    # "data":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    .end local v4    # "inflater":Landroid/view/MenuInflater;
    .end local v5    # "item":Landroid/view/MenuItem;
    :cond_0
    invoke-interface {p1}, Landroid/view/ContextMenu;->hasVisibleItems()Z

    move-result v6

    if-nez v6, :cond_1

    .line 350
    invoke-virtual {p0}, Landroid/support/v4/app/Fragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v6

    invoke-virtual {v6, p1}, Landroid/app/Activity;->onContextMenuClosed(Landroid/view/Menu;)V

    .line 352
    :cond_1
    return-void

    .line 319
    :catch_0
    move-exception v3

    .line 320
    .local v3, "e":Ljava/lang/ClassCastException;
    const/4 v1, 0x0

    goto/16 :goto_0

    .end local v3    # "e":Ljava/lang/ClassCastException;
    .restart local v2    # "data":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    .restart local v4    # "inflater":Landroid/view/MenuInflater;
    .restart local v5    # "item":Landroid/view/MenuItem;
    :cond_2
    move v6, v8

    .line 336
    goto :goto_1

    :cond_3
    move v6, v8

    .line 339
    goto :goto_2

    :cond_4
    move v7, v8

    .line 345
    goto :goto_3
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 7
    .param p1, "inflater"    # Landroid/view/LayoutInflater;
    .param p2, "container"    # Landroid/view/ViewGroup;
    .param p3, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    const/4 v6, -0x1

    const/4 v5, 0x0

    .line 137
    new-instance v2, Landroid/widget/FrameLayout;

    iget-object v3, p0, Lcom/nokia/homescreen/apps_list/AppsListFragment;->mContext:Landroid/content/Context;

    invoke-direct {v2, v3}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 139
    .local v2, "root":Landroid/widget/FrameLayout;
    const/high16 v3, -0x1000000

    invoke-virtual {v2, v3}, Landroid/view/View;->setBackgroundColor(I)V

    new-instance v3, Landroid/widget/ExpandableListView;

    iget-object v4, p0, Lcom/nokia/homescreen/apps_list/AppsListFragment;->mContext:Landroid/content/Context;

    invoke-direct {v3, v4}, Landroid/widget/ExpandableListView;-><init>(Landroid/content/Context;)V

    iput-object v3, p0, Lcom/nokia/homescreen/apps_list/AppsListFragment;->mView:Landroid/widget/ExpandableListView;

    .line 140
    iget-object v3, p0, Lcom/nokia/homescreen/apps_list/AppsListFragment;->mView:Landroid/widget/ExpandableListView;

    const/high16 v4, -0x1000000

    invoke-virtual {v3, v4}, Landroid/view/View;->setBackgroundColor(I)V

    invoke-virtual {v3, v4}, Landroid/widget/AbsListView;->setCacheColorHint(I)V

    invoke-virtual {v3, v5}, Landroid/widget/ListView;->setDivider(Landroid/graphics/drawable/Drawable;)V

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/widget/ListView;->setDividerHeight(I)V

    invoke-virtual {v3, v5}, Landroid/widget/ExpandableListView;->setChildDivider(Landroid/graphics/drawable/Drawable;)V

    .line 141
    iget-object v3, p0, Lcom/nokia/homescreen/apps_list/AppsListFragment;->mView:Landroid/widget/ExpandableListView;

    invoke-virtual {v3, v5}, Landroid/widget/ExpandableListView;->setGroupIndicator(Landroid/graphics/drawable/Drawable;)V

    .line 143
    iget-object v3, p0, Lcom/nokia/homescreen/apps_list/AppsListFragment;->mView:Landroid/widget/ExpandableListView;

    new-instance v4, Lcom/nokia/homescreen/apps_list/AppsListFragment$3;

    invoke-direct {v4, p0}, Lcom/nokia/homescreen/apps_list/AppsListFragment$3;-><init>(Lcom/nokia/homescreen/apps_list/AppsListFragment;)V

    invoke-virtual {v3, v4}, Landroid/widget/ExpandableListView;->setOnChildClickListener(Landroid/widget/ExpandableListView$OnChildClickListener;)V

    .line 181
    new-instance v0, Landroid/content/IntentFilter;

    const-string v3, "com.nokia.homescreen.APPS_MENU_CONTENT_CHANGED"

    invoke-direct {v0, v3}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 182
    .local v0, "filter":Landroid/content/IntentFilter;
    iget-object v3, p0, Lcom/nokia/homescreen/apps_list/AppsListFragment;->mContext:Landroid/content/Context;

    invoke-static {v3}, Landroid/support/v4/content/LocalBroadcastManager;->getInstance(Landroid/content/Context;)Landroid/support/v4/content/LocalBroadcastManager;

    move-result-object v3

    iget-object v4, p0, Lcom/nokia/homescreen/apps_list/AppsListFragment;->mBroadcastReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v3, v4, v0}, Landroid/support/v4/content/LocalBroadcastManager;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)V

    .line 184
    iget-object v3, p0, Lcom/nokia/homescreen/apps_list/AppsListFragment;->mView:Landroid/widget/ExpandableListView;

    new-instance v4, Lcom/nokia/homescreen/apps_list/AppsListFragment$4;

    invoke-direct {v4, p0}, Lcom/nokia/homescreen/apps_list/AppsListFragment$4;-><init>(Lcom/nokia/homescreen/apps_list/AppsListFragment;)V

    invoke-virtual {v3, v4}, Landroid/widget/ExpandableListView;->setOnGroupClickListener(Landroid/widget/ExpandableListView$OnGroupClickListener;)V

    .line 198
    iget-object v3, p0, Lcom/nokia/homescreen/apps_list/AppsListFragment;->mView:Landroid/widget/ExpandableListView;

    new-instance v4, Lcom/nokia/homescreen/apps_list/AppsListFragment$5;

    invoke-direct {v4, p0}, Lcom/nokia/homescreen/apps_list/AppsListFragment$5;-><init>(Lcom/nokia/homescreen/apps_list/AppsListFragment;)V

    invoke-virtual {v3, v4}, Landroid/widget/AbsListView;->setRecyclerListener(Landroid/widget/AbsListView$RecyclerListener;)V

    .line 218
    const v3, 0x7f03001d

    invoke-virtual {p1, v3, v5}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    .line 219
    .local v1, "headerView":Landroid/view/View;
    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Landroid/view/View;->setLongClickable(Z)V

    .line 220
    new-instance v3, Lcom/nokia/homescreen/apps_list/AppsListFragment$6;

    invoke-direct {v3, p0}, Lcom/nokia/homescreen/apps_list/AppsListFragment$6;-><init>(Lcom/nokia/homescreen/apps_list/AppsListFragment;)V

    invoke-virtual {v1, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 227
    iget-object v3, p0, Lcom/nokia/homescreen/apps_list/AppsListFragment;->mView:Landroid/widget/ExpandableListView;

    invoke-virtual {v3, v1}, Landroid/widget/ListView;->addHeaderView(Landroid/view/View;)V

    .line 230
    iget-object v3, p0, Lcom/nokia/homescreen/apps_list/AppsListFragment;->mView:Landroid/widget/ExpandableListView;

    invoke-virtual {p0, v3}, Landroid/support/v4/app/Fragment;->registerForContextMenu(Landroid/view/View;)V

    .line 232
    iget-object v3, p0, Lcom/nokia/homescreen/apps_list/AppsListFragment;->mView:Landroid/widget/ExpandableListView;

    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v4, v6, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v3, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 235
    return-object v2
.end method

.method public onDestroy()V
    .locals 2

    .prologue
    .line 240
    iget-object v0, p0, Lcom/nokia/homescreen/apps_list/AppsListFragment;->mContext:Landroid/content/Context;

    invoke-static {v0}, Landroid/support/v4/content/LocalBroadcastManager;->getInstance(Landroid/content/Context;)Landroid/support/v4/content/LocalBroadcastManager;

    move-result-object v0

    iget-object v1, p0, Lcom/nokia/homescreen/apps_list/AppsListFragment;->mBroadcastReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/support/v4/content/LocalBroadcastManager;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 241
    iget-object v0, p0, Lcom/nokia/homescreen/apps_list/AppsListFragment;->mCursorWrapper:Lcom/nokia/homescreen/apps_list/AppsListCursorWrapper;

    invoke-virtual {v0}, Landroid/database/CursorWrapper;->close()V

    .line 242
    invoke-super {p0}, Landroid/support/v4/app/Fragment;->onDestroy()V

    .line 243
    return-void
.end method

.method public resetView()V
    .locals 2

    .prologue
    .line 270
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/nokia/homescreen/apps_list/AppsListFragment;->setEditMode(Z)V

    .line 271
    const/4 v0, 0x1

    const/4 v1, -0x1

    invoke-direct {p0, v0, v1}, Lcom/nokia/homescreen/apps_list/AppsListFragment;->handleList(ZI)V

    .line 272
    return-void
.end method

.method public setCallback(Lcom/nokia/homescreen/apps_list/AppsListFragment$AppListCallback;)V
    .locals 0
    .param p1, "callback"    # Lcom/nokia/homescreen/apps_list/AppsListFragment$AppListCallback;

    .prologue
    .line 89
    iput-object p1, p0, Lcom/nokia/homescreen/apps_list/AppsListFragment;->mCallback:Lcom/nokia/homescreen/apps_list/AppsListFragment$AppListCallback;

    .line 90
    return-void
.end method

.method public setEditMode(Z)V
    .locals 2
    .param p1, "enabled"    # Z

    .prologue
    .line 276
    if-nez p1, :cond_2

    .line 277
    invoke-virtual {p0}, Landroid/support/v4/app/Fragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    .line 278
    .local v0, "activity":Landroid/support/v4/app/FragmentActivity;
    if-eqz v0, :cond_0

    .line 279
    invoke-virtual {v0}, Landroid/app/Activity;->closeContextMenu()V

    .line 281
    :cond_0
    iget-object v1, p0, Lcom/nokia/homescreen/apps_list/AppsListFragment;->mAlertDialog:Landroid/app/AlertDialog;

    if-eqz v1, :cond_1

    .line 282
    iget-object v1, p0, Lcom/nokia/homescreen/apps_list/AppsListFragment;->mAlertDialog:Landroid/app/AlertDialog;

    invoke-virtual {v1}, Landroid/app/Dialog;->dismiss()V

    .line 284
    :cond_1
    iget-object v1, p0, Lcom/nokia/homescreen/apps_list/AppsListFragment;->mHomeNoSpaceDialog:Landroid/app/AlertDialog;

    if-eqz v1, :cond_2

    .line 285
    iget-object v1, p0, Lcom/nokia/homescreen/apps_list/AppsListFragment;->mHomeNoSpaceDialog:Landroid/app/AlertDialog;

    invoke-virtual {v1}, Landroid/app/Dialog;->dismiss()V

    .line 288
    .end local v0    # "activity":Landroid/support/v4/app/FragmentActivity;
    :cond_2
    return-void
.end method

.method public trimMemory(I)V
    .locals 1
    .param p1, "level"    # I

    .prologue
    .line 515
    const/16 v0, 0x3c

    if-lt p1, v0, :cond_0

    iget-object v0, p0, Lcom/nokia/homescreen/apps_list/AppsListFragment;->mAppsListAdapter:Lcom/nokia/homescreen/apps_list/AppsListAdapter;

    if-eqz v0, :cond_0

    .line 516
    iget-object v0, p0, Lcom/nokia/homescreen/apps_list/AppsListFragment;->mAppsListAdapter:Lcom/nokia/homescreen/apps_list/AppsListAdapter;

    invoke-virtual {v0}, Lcom/nokia/homescreen/apps_list/AppsListAdapter;->clearCache()V

    .line 518
    :cond_0
    return-void
.end method
