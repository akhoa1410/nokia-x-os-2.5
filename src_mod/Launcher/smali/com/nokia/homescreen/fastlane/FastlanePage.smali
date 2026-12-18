.class public Lcom/nokia/homescreen/fastlane/FastlanePage;
.super Landroid/support/v4/app/Fragment;
.source "FastlanePage.java"

# interfaces
.implements Lcom/nokia/homescreen/IHomescreenPage;
.implements Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$FastlaneListener;
.implements Lcom/nokia/homescreen/fastlane/FutureListView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/nokia/homescreen/fastlane/FastlanePage$RecentItemsLoaderCallbacks;,
        Lcom/nokia/homescreen/fastlane/FastlanePage$NextAlarmLoaderCallbacks;,
        Lcom/nokia/homescreen/fastlane/FastlanePage$FutureEventsLoaderCallbacks;,
        Lcom/nokia/homescreen/fastlane/FastlanePage$FastlaneScrollInfo;
    }
.end annotation


# static fields
.field static final TAG:Ljava/lang/String;


# instance fields
.field private mContext:Landroid/content/Context;

.field private mDimmedFuture:Landroid/view/View;

.field private mFastlaneView:Lcom/nokia/homescreen/fastlane/FastlaneView;

.field private mFutureAdapter:Lcom/nokia/homescreen/fastlane/FutureAdapter;

.field private mFutureList:Lcom/nokia/homescreen/fastlane/FutureListView;

.field private mIs24Hour:Z

.field private final mOnClickListener:Landroid/view/View$OnClickListener;

.field private final mOnLongClickListener:Landroid/view/View$OnLongClickListener;

.field private mRecentAdapter:Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 52
    const-class v0, Lcom/nokia/homescreen/fastlane/FastlanePage;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/nokia/homescreen/fastlane/FastlanePage;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .prologue
    .line 70
    invoke-direct {p0}, Landroid/support/v4/app/Fragment;-><init>()V

    .line 242
    new-instance v0, Lcom/nokia/homescreen/fastlane/FastlanePage$2;

    invoke-direct {v0, p0}, Lcom/nokia/homescreen/fastlane/FastlanePage$2;-><init>(Lcom/nokia/homescreen/fastlane/FastlanePage;)V

    iput-object v0, p0, Lcom/nokia/homescreen/fastlane/FastlanePage;->mOnClickListener:Landroid/view/View$OnClickListener;

    .line 249
    new-instance v0, Lcom/nokia/homescreen/fastlane/FastlanePage$3;

    invoke-direct {v0, p0}, Lcom/nokia/homescreen/fastlane/FastlanePage$3;-><init>(Lcom/nokia/homescreen/fastlane/FastlanePage;)V

    iput-object v0, p0, Lcom/nokia/homescreen/fastlane/FastlanePage;->mOnLongClickListener:Landroid/view/View$OnLongClickListener;

    .line 71
    return-void
.end method

.method static synthetic access$000(Lcom/nokia/homescreen/fastlane/FastlanePage;)Landroid/content/Context;
    .locals 1
    .param p0, "x0"    # Lcom/nokia/homescreen/fastlane/FastlanePage;

    .prologue
    .line 49
    iget-object v0, p0, Lcom/nokia/homescreen/fastlane/FastlanePage;->mContext:Landroid/content/Context;

    return-object v0
.end method

.method static synthetic access$100(Lcom/nokia/homescreen/fastlane/FastlanePage;)Lcom/nokia/homescreen/fastlane/FutureAdapter;
    .locals 1
    .param p0, "x0"    # Lcom/nokia/homescreen/fastlane/FastlanePage;

    .prologue
    .line 49
    iget-object v0, p0, Lcom/nokia/homescreen/fastlane/FastlanePage;->mFutureAdapter:Lcom/nokia/homescreen/fastlane/FutureAdapter;

    return-object v0
.end method

.method static synthetic access$200(Lcom/nokia/homescreen/fastlane/FastlanePage;)Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;
    .locals 1
    .param p0, "x0"    # Lcom/nokia/homescreen/fastlane/FastlanePage;

    .prologue
    .line 49
    iget-object v0, p0, Lcom/nokia/homescreen/fastlane/FastlanePage;->mRecentAdapter:Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;

    return-object v0
.end method

.method static synthetic access$300(Lcom/nokia/homescreen/fastlane/FastlanePage;)Lcom/nokia/homescreen/fastlane/FastlaneView;
    .locals 1
    .param p0, "x0"    # Lcom/nokia/homescreen/fastlane/FastlanePage;

    .prologue
    .line 49
    iget-object v0, p0, Lcom/nokia/homescreen/fastlane/FastlanePage;->mFastlaneView:Lcom/nokia/homescreen/fastlane/FastlaneView;

    return-object v0
.end method

.method private getShowFuture(Ljava/lang/String;)Z
    .locals 4
    .param p1, "packageName"    # Ljava/lang/String;

    .prologue
    const/4 v1, 0x1

    .line 281
    iget-object v2, p0, Lcom/nokia/homescreen/fastlane/FastlanePage;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 282
    .local v0, "cr":Landroid/content/ContentResolver;
    const-string v2, "fastlane_show_notifications"

    invoke-static {v0, v2, v1}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v2

    if-ne v2, v1, :cond_0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "fastlane_notification_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2, v1}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v2

    if-ne v2, v1, :cond_0

    :goto_0
    return v1

    :cond_0
    const/4 v1, 0x0

    goto :goto_0
.end method


# virtual methods
.method public clearFastlane()V
    .locals 4

    .prologue
    .line 266
    iget-object v0, p0, Lcom/nokia/homescreen/fastlane/FastlanePage;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    sget-object v1, Lcom/nokia/homescreen/fastlane/provider/FastlaneDatabaseHelper;->CONTENT_URI:Landroid/net/Uri;

    const-string v2, "category!=3"

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/ContentResolver;->delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I

    .line 269
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/nokia/homescreen/fastlane/FastlanePage;->setEditMode(Z)V

    .line 270
    return-void
.end method

.method public isEditMode()Z
    .locals 1

    .prologue
    .line 262
    iget-object v0, p0, Lcom/nokia/homescreen/fastlane/FastlanePage;->mRecentAdapter:Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/nokia/homescreen/fastlane/FastlanePage;->mRecentAdapter:Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;

    invoke-virtual {v0}, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;->isEditMode()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public onActivityCreated(Landroid/os/Bundle;)V
    .locals 4
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    const/4 v3, 0x0

    .line 182
    invoke-super {p0, p1}, Landroid/support/v4/app/Fragment;->onActivityCreated(Landroid/os/Bundle;)V

    .line 183
    invoke-virtual {p0}, Landroid/support/v4/app/Fragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    invoke-virtual {v1}, Landroid/support/v4/app/FragmentActivity;->getSupportLoaderManager()Landroid/support/v4/app/LoaderManager;

    move-result-object v0

    .line 184
    .local v0, "lm":Landroid/support/v4/app/LoaderManager;
    const/4 v1, 0x0

    new-instance v2, Lcom/nokia/homescreen/fastlane/FastlanePage$NextAlarmLoaderCallbacks;

    invoke-direct {v2, p0, v3}, Lcom/nokia/homescreen/fastlane/FastlanePage$NextAlarmLoaderCallbacks;-><init>(Lcom/nokia/homescreen/fastlane/FastlanePage;Lcom/nokia/homescreen/fastlane/FastlanePage$1;)V

    invoke-virtual {v0, v1, v3, v2}, Landroid/support/v4/app/LoaderManager;->initLoader(ILandroid/os/Bundle;Landroid/support/v4/app/LoaderManager$LoaderCallbacks;)Landroid/support/v4/content/Loader;

    .line 185
    const/4 v1, 0x1

    new-instance v2, Lcom/nokia/homescreen/fastlane/FastlanePage$FutureEventsLoaderCallbacks;

    invoke-direct {v2, p0, v3}, Lcom/nokia/homescreen/fastlane/FastlanePage$FutureEventsLoaderCallbacks;-><init>(Lcom/nokia/homescreen/fastlane/FastlanePage;Lcom/nokia/homescreen/fastlane/FastlanePage$1;)V

    invoke-virtual {v0, v1, v3, v2}, Landroid/support/v4/app/LoaderManager;->initLoader(ILandroid/os/Bundle;Landroid/support/v4/app/LoaderManager$LoaderCallbacks;)Landroid/support/v4/content/Loader;

    .line 186
    const/4 v1, 0x2

    new-instance v2, Lcom/nokia/homescreen/fastlane/FastlanePage$RecentItemsLoaderCallbacks;

    invoke-direct {v2, p0, v3}, Lcom/nokia/homescreen/fastlane/FastlanePage$RecentItemsLoaderCallbacks;-><init>(Lcom/nokia/homescreen/fastlane/FastlanePage;Lcom/nokia/homescreen/fastlane/FastlanePage$1;)V

    invoke-virtual {v0, v1, v3, v2}, Landroid/support/v4/app/LoaderManager;->initLoader(ILandroid/os/Bundle;Landroid/support/v4/app/LoaderManager$LoaderCallbacks;)Landroid/support/v4/content/Loader;

    .line 187
    return-void
.end method

.method public onActivityLaunched()V
    .locals 1

    .prologue
    .line 211
    invoke-virtual {p0}, Landroid/support/v4/app/Fragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    check-cast v0, Lcom/nokia/homescreen/LauncherActivity;

    invoke-virtual {v0}, Lcom/nokia/homescreen/LauncherActivity;->onActivityLaunched()V

    .line 212
    return-void
.end method

.method public onBackPressed()Z
    .locals 2

    .prologue
    const/4 v0, 0x0

    .line 227
    invoke-virtual {p0}, Lcom/nokia/homescreen/fastlane/FastlanePage;->isEditMode()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 228
    invoke-virtual {p0, v0}, Lcom/nokia/homescreen/fastlane/FastlanePage;->setEditMode(Z)V

    .line 229
    const/4 v0, 0x1

    .line 232
    :cond_0
    return v0
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 4
    .param p1, "state"    # Landroid/os/Bundle;

    .prologue
    .line 139
    invoke-super {p0, p1}, Landroid/support/v4/app/Fragment;->onCreate(Landroid/os/Bundle;)V

    .line 140
    invoke-virtual {p0}, Landroid/support/v4/app/Fragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    iput-object v0, p0, Lcom/nokia/homescreen/fastlane/FastlanePage;->mContext:Landroid/content/Context;

    .line 142
    new-instance v0, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;

    iget-object v1, p0, Lcom/nokia/homescreen/fastlane/FastlanePage;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-direct {v0, v1, v2, v3}, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;-><init>(Landroid/content/Context;Landroid/database/Cursor;I)V

    iput-object v0, p0, Lcom/nokia/homescreen/fastlane/FastlanePage;->mRecentAdapter:Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;

    .line 144
    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 7
    .param p1, "inflater"    # Landroid/view/LayoutInflater;
    .param p2, "container"    # Landroid/view/ViewGroup;
    .param p3, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    .line 148
    const v2, 0x7f03000b

    const/4 v3, 0x0

    invoke-virtual {p1, v2, p2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v1

    .line 150
    .local v1, "view":Landroid/view/View;
    const v2, 0x7f080003

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lcom/nokia/homescreen/fastlane/FastlaneView;

    iput-object v2, p0, Lcom/nokia/homescreen/fastlane/FastlanePage;->mFastlaneView:Lcom/nokia/homescreen/fastlane/FastlaneView;

    .line 152
    new-instance v2, Lcom/nokia/homescreen/fastlane/FutureAdapter;

    iget-object v3, p0, Lcom/nokia/homescreen/fastlane/FastlanePage;->mContext:Landroid/content/Context;

    iget-object v4, p0, Lcom/nokia/homescreen/fastlane/FastlanePage;->mFastlaneView:Lcom/nokia/homescreen/fastlane/FastlaneView;

    const-string v5, "com.nokia.alarmclock"

    invoke-direct {p0, v5}, Lcom/nokia/homescreen/fastlane/FastlanePage;->getShowFuture(Ljava/lang/String;)Z

    move-result v5

    const-string v6, "com.android.calendar"

    invoke-direct {p0, v6}, Lcom/nokia/homescreen/fastlane/FastlanePage;->getShowFuture(Ljava/lang/String;)Z

    move-result v6

    invoke-direct {v2, v3, v4, v5, v6}, Lcom/nokia/homescreen/fastlane/FutureAdapter;-><init>(Landroid/content/Context;Lcom/nokia/homescreen/fastlane/FastlanePage$FastlaneScrollInfo;ZZ)V

    iput-object v2, p0, Lcom/nokia/homescreen/fastlane/FastlanePage;->mFutureAdapter:Lcom/nokia/homescreen/fastlane/FutureAdapter;

    .line 154
    invoke-virtual {p0}, Landroid/support/v4/app/Fragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v2

    invoke-static {v2}, Landroid/text/format/DateFormat;->is24HourFormat(Landroid/content/Context;)Z

    move-result v2

    iput-boolean v2, p0, Lcom/nokia/homescreen/fastlane/FastlanePage;->mIs24Hour:Z

    .line 156
    const v2, 0x7f030011

    const/4 v3, 0x0

    invoke-virtual {p1, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 157
    .local v0, "v":Landroid/view/View;
    const v2, 0x7f080028

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lcom/nokia/homescreen/fastlane/FutureListView;

    iput-object v2, p0, Lcom/nokia/homescreen/fastlane/FastlanePage;->mFutureList:Lcom/nokia/homescreen/fastlane/FutureListView;

    .line 158
    iget-object v2, p0, Lcom/nokia/homescreen/fastlane/FastlanePage;->mFutureList:Lcom/nokia/homescreen/fastlane/FutureListView;

    iget-object v3, p0, Lcom/nokia/homescreen/fastlane/FastlanePage;->mFutureAdapter:Lcom/nokia/homescreen/fastlane/FutureAdapter;

    invoke-virtual {v2, v3}, Lcom/nokia/homescreen/fastlane/FutureListView;->setAdapter(Landroid/widget/Adapter;)V

    .line 159
    iget-object v2, p0, Lcom/nokia/homescreen/fastlane/FastlanePage;->mFutureList:Lcom/nokia/homescreen/fastlane/FutureListView;

    const v3, 0x7f080029

    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/nokia/homescreen/fastlane/FutureListView;->setEmptyView(Landroid/view/View;)V

    .line 160
    iget-object v2, p0, Lcom/nokia/homescreen/fastlane/FastlanePage;->mFutureList:Lcom/nokia/homescreen/fastlane/FutureListView;

    invoke-virtual {v2, p0}, Lcom/nokia/homescreen/fastlane/FutureListView;->setOnItemClickListener(Lcom/nokia/homescreen/fastlane/FutureListView$OnItemClickListener;)V

    .line 162
    const v2, 0x7f08002a

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    iput-object v2, p0, Lcom/nokia/homescreen/fastlane/FastlanePage;->mDimmedFuture:Landroid/view/View;

    .line 163
    iget-object v2, p0, Lcom/nokia/homescreen/fastlane/FastlanePage;->mDimmedFuture:Landroid/view/View;

    new-instance v3, Lcom/nokia/homescreen/fastlane/FastlanePage$1;

    invoke-direct {v3, p0}, Lcom/nokia/homescreen/fastlane/FastlanePage$1;-><init>(Lcom/nokia/homescreen/fastlane/FastlanePage;)V

    invoke-virtual {v2, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 170
    iget-object v2, p0, Lcom/nokia/homescreen/fastlane/FastlanePage;->mFastlaneView:Lcom/nokia/homescreen/fastlane/FastlaneView;

    invoke-virtual {v2, v0}, Lcom/nokia/homescreen/fastlane/FastlaneView;->setFutureView(Landroid/view/View;)V

    .line 172
    iget-object v2, p0, Lcom/nokia/homescreen/fastlane/FastlanePage;->mFastlaneView:Lcom/nokia/homescreen/fastlane/FastlaneView;

    iget-object v3, p0, Lcom/nokia/homescreen/fastlane/FastlanePage;->mRecentAdapter:Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;

    invoke-virtual {v2, v3}, Lcom/nokia/homescreen/fastlane/FastlaneView;->setRecentListAdapter(Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;)V

    .line 173
    iget-object v2, p0, Lcom/nokia/homescreen/fastlane/FastlanePage;->mFastlaneView:Lcom/nokia/homescreen/fastlane/FastlaneView;

    invoke-virtual {v2, p0}, Lcom/nokia/homescreen/fastlane/FastlaneView;->setFastlaneListener(Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$FastlaneListener;)V

    .line 174
    iget-object v2, p0, Lcom/nokia/homescreen/fastlane/FastlanePage;->mFastlaneView:Lcom/nokia/homescreen/fastlane/FastlaneView;

    iget-object v3, p0, Lcom/nokia/homescreen/fastlane/FastlanePage;->mOnClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {v2, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 175
    iget-object v2, p0, Lcom/nokia/homescreen/fastlane/FastlanePage;->mFastlaneView:Lcom/nokia/homescreen/fastlane/FastlaneView;

    iget-object v3, p0, Lcom/nokia/homescreen/fastlane/FastlanePage;->mOnLongClickListener:Landroid/view/View$OnLongClickListener;

    invoke-virtual {v2, v3}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 177
    return-object v1
.end method

.method public onEditModeChanged(Z)V
    .locals 3
    .param p1, "mode"    # Z

    .prologue
    .line 205
    sget-object v0, Lcom/nokia/homescreen/fastlane/FastlanePage;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onEditModeChanged, mode: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 206
    invoke-virtual {p0}, Lcom/nokia/homescreen/fastlane/FastlanePage;->isEditMode()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    invoke-virtual {p0, v0}, Lcom/nokia/homescreen/fastlane/FastlanePage;->setEditMode(Z)V

    .line 207
    return-void

    .line 206
    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public onItemClick(Lcom/nokia/homescreen/fastlane/FutureListView;Landroid/view/View;IJ)V
    .locals 2
    .param p1, "parent"    # Lcom/nokia/homescreen/fastlane/FutureListView;
    .param p2, "view"    # Landroid/view/View;
    .param p3, "position"    # I
    .param p4, "id"    # J

    .prologue
    .line 274
    iget-object v1, p0, Lcom/nokia/homescreen/fastlane/FastlanePage;->mFutureAdapter:Lcom/nokia/homescreen/fastlane/FutureAdapter;

    invoke-virtual {v1, p3}, Lcom/nokia/homescreen/fastlane/FutureAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/nokia/homescreen/fastlane/FutureAdapter$ItemHolder;

    .line 275
    .local v0, "itemHolder":Lcom/nokia/homescreen/fastlane/FutureAdapter$ItemHolder;, "Lcom/nokia/homescreen/fastlane/FutureAdapter$ItemHolder<*>;"
    if-eqz v0, :cond_0

    .line 276
    iget-object v1, p0, Lcom/nokia/homescreen/fastlane/FastlanePage;->mContext:Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/nokia/homescreen/fastlane/FutureAdapter$ItemHolder;->onItemClick(Landroid/content/Context;)V

    .line 278
    :cond_0
    return-void
.end method

.method public onPause()V
    .locals 1

    .prologue
    .line 216
    invoke-super {p0}, Landroid/support/v4/app/Fragment;->onPause()V

    .line 220
    invoke-virtual {p0}, Lcom/nokia/homescreen/fastlane/FastlanePage;->isEditMode()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 221
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/nokia/homescreen/fastlane/FastlanePage;->setEditMode(Z)V

    .line 223
    :cond_0
    return-void
.end method

.method public onResume()V
    .locals 4

    .prologue
    .line 191
    invoke-super {p0}, Landroid/support/v4/app/Fragment;->onResume()V

    .line 194
    iget-boolean v0, p0, Lcom/nokia/homescreen/fastlane/FastlanePage;->mIs24Hour:Z

    .line 195
    .local v0, "oldIs24Hour":Z
    invoke-virtual {p0}, Landroid/support/v4/app/Fragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    invoke-static {v1}, Landroid/text/format/DateFormat;->is24HourFormat(Landroid/content/Context;)Z

    move-result v1

    iput-boolean v1, p0, Lcom/nokia/homescreen/fastlane/FastlanePage;->mIs24Hour:Z

    .line 196
    iget-object v1, p0, Lcom/nokia/homescreen/fastlane/FastlanePage;->mFutureAdapter:Lcom/nokia/homescreen/fastlane/FutureAdapter;

    const-string v2, "com.nokia.alarmclock"

    invoke-direct {p0, v2}, Lcom/nokia/homescreen/fastlane/FastlanePage;->getShowFuture(Ljava/lang/String;)Z

    move-result v2

    const-string v3, "com.android.calendar"

    invoke-direct {p0, v3}, Lcom/nokia/homescreen/fastlane/FastlanePage;->getShowFuture(Ljava/lang/String;)Z

    move-result v3

    invoke-virtual {v1, v2, v3}, Lcom/nokia/homescreen/fastlane/FutureAdapter;->setEnabled(ZZ)Z

    move-result v1

    if-nez v1, :cond_0

    iget-boolean v1, p0, Lcom/nokia/homescreen/fastlane/FastlanePage;->mIs24Hour:Z

    if-eq v0, v1, :cond_0

    .line 199
    iget-object v1, p0, Lcom/nokia/homescreen/fastlane/FastlanePage;->mFutureAdapter:Lcom/nokia/homescreen/fastlane/FutureAdapter;

    invoke-virtual {v1}, Landroid/widget/BaseAdapter;->notifyDataSetChanged()V

    .line 201
    :cond_0
    return-void
.end method

.method public resetView()V
    .locals 1

    .prologue
    .line 320
    iget-object v0, p0, Lcom/nokia/homescreen/fastlane/FastlanePage;->mFastlaneView:Lcom/nokia/homescreen/fastlane/FastlaneView;

    if-eqz v0, :cond_0

    .line 321
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/nokia/homescreen/fastlane/FastlanePage;->setEditMode(Z)V

    .line 322
    iget-object v0, p0, Lcom/nokia/homescreen/fastlane/FastlanePage;->mFastlaneView:Lcom/nokia/homescreen/fastlane/FastlaneView;

    invoke-virtual {v0}, Lcom/nokia/homescreen/fastlane/FastlaneView;->resetView()V

    .line 324
    :cond_0
    return-void
.end method

.method public setEditMode(Z)V
    .locals 8
    .param p1, "enabled"    # Z

    .prologue
    const/4 v5, 0x0

    const/4 v7, -0x1

    .line 290
    iget-object v6, p0, Lcom/nokia/homescreen/fastlane/FastlanePage;->mRecentAdapter:Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;

    if-nez v6, :cond_0

    .line 316
    :goto_0
    return-void

    .line 295
    :cond_0
    iget-object v6, p0, Lcom/nokia/homescreen/fastlane/FastlanePage;->mRecentAdapter:Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;

    invoke-virtual {v6, p1}, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;->setEditMode(Z)V

    .line 296
    iget-object v6, p0, Lcom/nokia/homescreen/fastlane/FastlanePage;->mFastlaneView:Lcom/nokia/homescreen/fastlane/FastlaneView;

    invoke-virtual {v6, p1}, Lcom/nokia/homescreen/fastlane/FastlaneView;->setEditMode(Z)V

    .line 298
    iget-object v6, p0, Lcom/nokia/homescreen/fastlane/FastlanePage;->mFutureList:Lcom/nokia/homescreen/fastlane/FutureListView;

    invoke-virtual {v6}, Landroid/view/View;->getHeight()I

    move-result v2

    .line 300
    .local v2, "height":I
    iget-object v6, p0, Lcom/nokia/homescreen/fastlane/FastlanePage;->mFutureList:Lcom/nokia/homescreen/fastlane/FutureListView;

    invoke-virtual {v6}, Lcom/nokia/homescreen/fastlane/FutureListView;->getVisibleEmptyViewHeight()I

    move-result v1

    .line 302
    .local v1, "emptyHeight":I
    if-eq v7, v1, :cond_1

    .line 303
    move v2, v1

    .line 306
    :cond_1
    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v4, v7, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 307
    .local v4, "lp":Landroid/widget/FrameLayout$LayoutParams;
    iget-object v6, p0, Lcom/nokia/homescreen/fastlane/FastlanePage;->mDimmedFuture:Landroid/view/View;

    invoke-virtual {v6, v4}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 308
    iget-object v6, p0, Lcom/nokia/homescreen/fastlane/FastlanePage;->mDimmedFuture:Landroid/view/View;

    if-eqz p1, :cond_2

    :goto_1
    invoke-virtual {v6, v5}, Landroid/view/View;->setVisibility(I)V

    .line 311
    :try_start_0
    invoke-virtual {p0}, Landroid/support/v4/app/Fragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v3

    check-cast v3, Lcom/nokia/homescreen/IEditModeChanged;

    .line 312
    .local v3, "listener":Lcom/nokia/homescreen/IEditModeChanged;
    const/4 v5, 0x0

    const/4 v6, 0x1

    invoke-interface {v3, v5, p1, v6}, Lcom/nokia/homescreen/IEditModeChanged;->onEditModeChanged(IZZ)V
    :try_end_0
    .catch Ljava/lang/ClassCastException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 313
    .end local v3    # "listener":Lcom/nokia/homescreen/IEditModeChanged;
    :catch_0
    move-exception v0

    .line 314
    .local v0, "cce":Ljava/lang/ClassCastException;
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_0

    .line 308
    .end local v0    # "cce":Ljava/lang/ClassCastException;
    :cond_2
    const/16 v5, 0x8

    goto :goto_1
.end method

.method public trimMemory(I)V
    .locals 1
    .param p1, "level"    # I

    .prologue
    .line 237
    const/16 v0, 0x3c

    if-lt p1, v0, :cond_0

    iget-object v0, p0, Lcom/nokia/homescreen/fastlane/FastlanePage;->mRecentAdapter:Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;

    if-eqz v0, :cond_0

    .line 238
    iget-object v0, p0, Lcom/nokia/homescreen/fastlane/FastlanePage;->mRecentAdapter:Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;

    invoke-virtual {v0}, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;->clearCache()V

    .line 240
    :cond_0
    return-void
.end method
