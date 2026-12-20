.class public Lcom/nokia/homescreen/LauncherActivity;
.super Landroid/support/v4/app/FragmentActivity;
.source "LauncherActivity.java"

# interfaces
.implements Lcom/nokia/homescreen/IEditModeChanged;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/nokia/homescreen/LauncherActivity$PagerAdapter;
    }
.end annotation


# instance fields
.field private mAdapter:Lcom/nokia/homescreen/LauncherActivity$PagerAdapter;

.field final mHandler:Landroid/os/Handler;

.field private mHasBeenShown:Z

.field private mInActivity:Z

.field private mInEditActivity:Z

.field private mMenu:Landroid/view/Menu;

.field private final mOptionsMenuVisibilityChangedReceiver:Landroid/content/BroadcastReceiver;

.field private mOptionsMenuVisible:Z

.field private mPager:Lcom/nokia/homescreen/HomescreenViewPager;

.field private mPreviousPage:I

.field private mSelectedPage:I

.field private mView:Landroid/view/View;

.field mWaitTxtlayout:Landroid/widget/RelativeLayout;

.field private mWidgetManager:Lcom/nokia/homescreen/widgets/WidgetsManager;


# direct methods
.method public constructor <init>()V
    .locals 1

    .prologue
    const/4 v0, 0x0

    .line 49
    invoke-direct {p0}, Landroid/support/v4/app/FragmentActivity;-><init>()V

    .line 89
    iput-boolean v0, p0, Lcom/nokia/homescreen/LauncherActivity;->mInEditActivity:Z

    .line 90
    iput-boolean v0, p0, Lcom/nokia/homescreen/LauncherActivity;->mInActivity:Z

    .line 91
    iput-boolean v0, p0, Lcom/nokia/homescreen/LauncherActivity;->mHasBeenShown:Z

    .line 94
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lcom/nokia/homescreen/LauncherActivity;->mHandler:Landroid/os/Handler;

    .line 95
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/nokia/homescreen/LauncherActivity;->mOptionsMenuVisible:Z

    .line 546
    new-instance v0, Lcom/nokia/homescreen/LauncherActivity$3;

    invoke-direct {v0, p0}, Lcom/nokia/homescreen/LauncherActivity$3;-><init>(Lcom/nokia/homescreen/LauncherActivity;)V

    iput-object v0, p0, Lcom/nokia/homescreen/LauncherActivity;->mOptionsMenuVisibilityChangedReceiver:Landroid/content/BroadcastReceiver;

    return-void
.end method

.method static synthetic access$000(Lcom/nokia/homescreen/LauncherActivity;)Landroid/view/View;
    .locals 1
    .param p0, "x0"    # Lcom/nokia/homescreen/LauncherActivity;

    .prologue
    .line 49
    iget-object v0, p0, Lcom/nokia/homescreen/LauncherActivity;->mView:Landroid/view/View;

    return-object v0
.end method

.method static synthetic access$100(Lcom/nokia/homescreen/LauncherActivity;)I
    .locals 1
    .param p0, "x0"    # Lcom/nokia/homescreen/LauncherActivity;

    .prologue
    .line 49
    iget v0, p0, Lcom/nokia/homescreen/LauncherActivity;->mSelectedPage:I

    return v0
.end method

.method static synthetic access$102(Lcom/nokia/homescreen/LauncherActivity;I)I
    .locals 0
    .param p0, "x0"    # Lcom/nokia/homescreen/LauncherActivity;
    .param p1, "x1"    # I

    .prologue
    .line 49
    iput p1, p0, Lcom/nokia/homescreen/LauncherActivity;->mSelectedPage:I

    return p1
.end method

.method static synthetic access$200(Lcom/nokia/homescreen/LauncherActivity;)Lcom/nokia/homescreen/HomescreenViewPager;
    .locals 1
    .param p0, "x0"    # Lcom/nokia/homescreen/LauncherActivity;

    .prologue
    .line 49
    iget-object v0, p0, Lcom/nokia/homescreen/LauncherActivity;->mPager:Lcom/nokia/homescreen/HomescreenViewPager;

    return-object v0
.end method

.method static synthetic access$300(Lcom/nokia/homescreen/LauncherActivity;)Lcom/nokia/homescreen/LauncherActivity$PagerAdapter;
    .locals 1
    .param p0, "x0"    # Lcom/nokia/homescreen/LauncherActivity;

    .prologue
    .line 49
    iget-object v0, p0, Lcom/nokia/homescreen/LauncherActivity;->mAdapter:Lcom/nokia/homescreen/LauncherActivity$PagerAdapter;

    return-object v0
.end method

.method static synthetic access$400(Lcom/nokia/homescreen/LauncherActivity;)I
    .locals 1
    .param p0, "x0"    # Lcom/nokia/homescreen/LauncherActivity;

    .prologue
    .line 49
    iget v0, p0, Lcom/nokia/homescreen/LauncherActivity;->mPreviousPage:I

    return v0
.end method

.method static synthetic access$402(Lcom/nokia/homescreen/LauncherActivity;I)I
    .locals 0
    .param p0, "x0"    # Lcom/nokia/homescreen/LauncherActivity;
    .param p1, "x1"    # I

    .prologue
    .line 49
    iput p1, p0, Lcom/nokia/homescreen/LauncherActivity;->mPreviousPage:I

    return p1
.end method

.method static synthetic access$500(Lcom/nokia/homescreen/LauncherActivity;I)V
    .locals 0
    .param p0, "x0"    # Lcom/nokia/homescreen/LauncherActivity;
    .param p1, "x1"    # I

    .prologue
    .line 49
    invoke-direct {p0, p1}, Lcom/nokia/homescreen/LauncherActivity;->resetView(I)V

    return-void
.end method

.method static synthetic access$602(Lcom/nokia/homescreen/LauncherActivity;Z)Z
    .locals 0
    .param p0, "x0"    # Lcom/nokia/homescreen/LauncherActivity;
    .param p1, "x1"    # Z

    .prologue
    .line 49
    iput-boolean p1, p0, Lcom/nokia/homescreen/LauncherActivity;->mOptionsMenuVisible:Z

    return p1
.end method

.method private configureOptionsMenu()V
    .locals 7

    .prologue
    const/4 v6, 0x1

    const v5, 0x7f080059

    const v4, 0x7f080056

    const/4 v3, 0x0

    .line 271
    iget-object v2, p0, Lcom/nokia/homescreen/LauncherActivity;->mMenu:Landroid/view/Menu;

    if-eqz v2, :cond_0

    .line 272
    iget-boolean v2, p0, Lcom/nokia/homescreen/LauncherActivity;->mOptionsMenuVisible:Z

    if-eqz v2, :cond_5

    .line 273
    iget-object v2, p0, Lcom/nokia/homescreen/LauncherActivity;->mPager:Lcom/nokia/homescreen/HomescreenViewPager;

    invoke-virtual {v2}, Landroid/support/v4/view/ViewPager;->getCurrentItem()I

    move-result v0

    .line 274
    .local v0, "index":I
    if-nez v0, :cond_2

    .line 275
    iget-object v2, p0, Lcom/nokia/homescreen/LauncherActivity;->mAdapter:Lcom/nokia/homescreen/LauncherActivity$PagerAdapter;

    invoke-virtual {v2, v3}, Lcom/nokia/homescreen/LauncherActivity$PagerAdapter;->getItem(I)Landroid/support/v4/app/Fragment;

    move-result-object v1

    check-cast v1, Lcom/nokia/homescreen/fastlane/FastlanePage;

    .line 276
    .local v1, "page":Lcom/nokia/homescreen/fastlane/FastlanePage;
    iget-object v2, p0, Lcom/nokia/homescreen/LauncherActivity;->mMenu:Landroid/view/Menu;

    invoke-interface {v2, v5, v3}, Landroid/view/Menu;->setGroupVisible(IZ)V

    .line 277
    invoke-virtual {v1}, Lcom/nokia/homescreen/fastlane/FastlanePage;->isEditMode()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 278
    iget-object v2, p0, Lcom/nokia/homescreen/LauncherActivity;->mMenu:Landroid/view/Menu;

    invoke-interface {v2, v4, v6}, Landroid/view/Menu;->setGroupVisible(IZ)V

    .line 303
    .end local v0    # "index":I
    .end local v1    # "page":Lcom/nokia/homescreen/fastlane/FastlanePage;
    :cond_0
    :goto_0
    return-void

    .line 281
    .restart local v0    # "index":I
    .restart local v1    # "page":Lcom/nokia/homescreen/fastlane/FastlanePage;
    :cond_1
    iget-object v2, p0, Lcom/nokia/homescreen/LauncherActivity;->mMenu:Landroid/view/Menu;

    invoke-interface {v2, v4, v3}, Landroid/view/Menu;->setGroupVisible(IZ)V

    goto :goto_0

    .line 284
    .end local v1    # "page":Lcom/nokia/homescreen/fastlane/FastlanePage;
    :cond_2
    if-ne v0, v6, :cond_4

    .line 285
    iget-object v2, p0, Lcom/nokia/homescreen/LauncherActivity;->mAdapter:Lcom/nokia/homescreen/LauncherActivity$PagerAdapter;

    invoke-virtual {v2, v6}, Lcom/nokia/homescreen/LauncherActivity$PagerAdapter;->getItem(I)Landroid/support/v4/app/Fragment;

    move-result-object v1

    check-cast v1, Lcom/nokia/homescreen/apps_menu/AppsMenuPage;

    .line 286
    .local v1, "page":Lcom/nokia/homescreen/apps_menu/AppsMenuPage;
    iget-object v2, p0, Lcom/nokia/homescreen/LauncherActivity;->mMenu:Landroid/view/Menu;

    invoke-interface {v2, v4, v3}, Landroid/view/Menu;->setGroupVisible(IZ)V

    .line 287
    invoke-virtual {v1}, Lcom/nokia/homescreen/apps_menu/AppsMenuPage;->showMenu()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 288
    iget-object v2, p0, Lcom/nokia/homescreen/LauncherActivity;->mMenu:Landroid/view/Menu;

    invoke-interface {v2, v5, v6}, Landroid/view/Menu;->setGroupVisible(IZ)V

    goto :goto_0

    .line 291
    :cond_3
    iget-object v2, p0, Lcom/nokia/homescreen/LauncherActivity;->mMenu:Landroid/view/Menu;

    invoke-interface {v2, v5, v3}, Landroid/view/Menu;->setGroupVisible(IZ)V

    goto :goto_0

    .line 295
    .end local v1    # "page":Lcom/nokia/homescreen/apps_menu/AppsMenuPage;
    :cond_4
    iget-object v2, p0, Lcom/nokia/homescreen/LauncherActivity;->mMenu:Landroid/view/Menu;

    invoke-interface {v2, v4, v3}, Landroid/view/Menu;->setGroupVisible(IZ)V

    .line 296
    iget-object v2, p0, Lcom/nokia/homescreen/LauncherActivity;->mMenu:Landroid/view/Menu;

    invoke-interface {v2, v5, v3}, Landroid/view/Menu;->setGroupVisible(IZ)V

    goto :goto_0

    .line 299
    .end local v0    # "index":I
    :cond_5
    iget-object v2, p0, Lcom/nokia/homescreen/LauncherActivity;->mMenu:Landroid/view/Menu;

    invoke-interface {v2, v4, v3}, Landroid/view/Menu;->setGroupVisible(IZ)V

    .line 300
    iget-object v2, p0, Lcom/nokia/homescreen/LauncherActivity;->mMenu:Landroid/view/Menu;

    invoke-interface {v2, v5, v3}, Landroid/view/Menu;->setGroupVisible(IZ)V

    goto :goto_0
.end method

.method private resetView(I)V
    .locals 2
    .param p1, "position"    # I

    .prologue
    .line 436
    iget-object v1, p0, Lcom/nokia/homescreen/LauncherActivity;->mAdapter:Lcom/nokia/homescreen/LauncherActivity$PagerAdapter;

    invoke-virtual {v1, p1}, Lcom/nokia/homescreen/LauncherActivity$PagerAdapter;->getItem(I)Landroid/support/v4/app/Fragment;

    move-result-object v0

    check-cast v0, Lcom/nokia/homescreen/IHomescreenPage;

    .line 437
    .local v0, "currentPage":Lcom/nokia/homescreen/IHomescreenPage;
    invoke-interface {v0}, Lcom/nokia/homescreen/IHomescreenPage;->resetView()V

    .line 438
    return-void
.end method

.method private setCurrentPage(IZ)V
    .locals 1
    .param p1, "position"    # I
    .param p2, "smoothScroll"    # Z

    .prologue
    .line 431
    iget-object v0, p0, Lcom/nokia/homescreen/LauncherActivity;->mPager:Lcom/nokia/homescreen/HomescreenViewPager;

    if-eqz v0, :cond_set_done

    if-nez p1, :cond_pos_ok

    invoke-virtual {v0}, Lcom/nokia/homescreen/HomescreenViewPager;->isFastlaneDisabled()Z

    move-result v0

    if-eqz v0, :cond_pos_ok_reload

    const/4 p1, 0x1

    :cond_pos_ok_reload
    iget-object v0, p0, Lcom/nokia/homescreen/LauncherActivity;->mPager:Lcom/nokia/homescreen/HomescreenViewPager;

    :cond_pos_ok
    invoke-virtual {v0, p1, p2}, Landroid/support/v4/view/ViewPager;->setCurrentItem(IZ)V

    .line 432
    invoke-direct {p0, p1}, Lcom/nokia/homescreen/LauncherActivity;->resetView(I)V

    :cond_set_done
    .line 433
    return-void
.end method

.method private setEditMode(Z)V
    .locals 3
    .param p1, "enabled"    # Z

    .prologue
    .line 383
    iget-object v1, p0, Lcom/nokia/homescreen/LauncherActivity;->mAdapter:Lcom/nokia/homescreen/LauncherActivity$PagerAdapter;

    iget-object v2, p0, Lcom/nokia/homescreen/LauncherActivity;->mPager:Lcom/nokia/homescreen/HomescreenViewPager;

    invoke-virtual {v2}, Landroid/support/v4/view/ViewPager;->getCurrentItem()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/nokia/homescreen/LauncherActivity$PagerAdapter;->getItem(I)Landroid/support/v4/app/Fragment;

    move-result-object v0

    check-cast v0, Lcom/nokia/homescreen/IHomescreenPage;

    .line 384
    .local v0, "currentPage":Lcom/nokia/homescreen/IHomescreenPage;
    invoke-interface {v0, p1}, Lcom/nokia/homescreen/IHomescreenPage;->setEditMode(Z)V

    .line 385
    return-void
.end method


# virtual methods
.method public onActivityLaunched()V
    .locals 1

    .prologue
    .line 401
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/nokia/homescreen/LauncherActivity;->mInActivity:Z

    .line 402
    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 5
    .param p1, "requestCode"    # I
    .param p2, "resultCode"    # I
    .param p3, "data"    # Landroid/content/Intent;

    .prologue
    const/4 v3, 0x1

    const/4 v0, 0x0

    .line 442
    invoke-super {p0, p1, p2, p3}, Landroid/support/v4/app/FragmentActivity;->onActivityResult(IILandroid/content/Intent;)V

    .line 443
    const/4 v2, -0x1

    if-ne p2, v2, :cond_2

    .line 445
    iput-boolean v0, p0, Lcom/nokia/homescreen/LauncherActivity;->mInEditActivity:Z

    .line 447
    invoke-static {p0}, Lcom/nokia/homescreen/utils/HomescreenSettings;->GetHomeCustomizationState(Landroid/content/Context;)I

    move-result v1

    .line 448
    .local v1, "homeState":I
    const/4 v2, 0x4

    if-ne v1, v2, :cond_0

    move v0, v3

    .line 449
    .local v0, "editMode":Z
    :cond_0
    invoke-direct {p0, v0}, Lcom/nokia/homescreen/LauncherActivity;->setEditMode(Z)V

    .line 450
    packed-switch p1, :pswitch_data_0

    .line 472
    .end local v0    # "editMode":Z
    .end local v1    # "homeState":I
    :cond_1
    :goto_0
    return-void

    .line 452
    .restart local v0    # "editMode":Z
    .restart local v1    # "homeState":I
    :pswitch_0
    iget-object v2, p0, Lcom/nokia/homescreen/LauncherActivity;->mWidgetManager:Lcom/nokia/homescreen/widgets/WidgetsManager;

    invoke-virtual {v2}, Lcom/nokia/homescreen/widgets/WidgetsManager;->configureWidget()V

    goto :goto_0

    .line 455
    :pswitch_1
    iget-object v2, p0, Lcom/nokia/homescreen/LauncherActivity;->mWidgetManager:Lcom/nokia/homescreen/widgets/WidgetsManager;

    invoke-virtual {v2}, Lcom/nokia/homescreen/widgets/WidgetsManager;->addWidget()V

    goto :goto_0

    .line 459
    :pswitch_2
    iget-object v2, p0, Lcom/nokia/homescreen/LauncherActivity;->mAdapter:Lcom/nokia/homescreen/LauncherActivity$PagerAdapter;

    invoke-virtual {v2, v3}, Lcom/nokia/homescreen/LauncherActivity$PagerAdapter;->getItem(I)Landroid/support/v4/app/Fragment;

    move-result-object v2

    check-cast v2, Lcom/nokia/homescreen/apps_menu/AppsMenuPage;

    invoke-virtual {p3}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v4

    invoke-virtual {v2, v4}, Lcom/nokia/homescreen/apps_menu/AppsMenuPage;->setAsShortcut(Landroid/os/Bundle;)V

    .line 461
    iget-object v2, p0, Lcom/nokia/homescreen/LauncherActivity;->mPager:Lcom/nokia/homescreen/HomescreenViewPager;

    invoke-virtual {v2, v3}, Landroid/support/v4/view/ViewPager;->setCurrentItem(I)V

    goto :goto_0

    .line 464
    .end local v0    # "editMode":Z
    .end local v1    # "homeState":I
    :cond_2
    const/4 v2, 0x2

    if-ne p2, v2, :cond_3

    .line 466
    iput-boolean v0, p0, Lcom/nokia/homescreen/LauncherActivity;->mInEditActivity:Z

    .line 467
    invoke-direct {p0, v3}, Lcom/nokia/homescreen/LauncherActivity;->setEditMode(Z)V

    goto :goto_0

    .line 468
    :cond_3
    if-nez p2, :cond_1

    .line 469
    iput-boolean v0, p0, Lcom/nokia/homescreen/LauncherActivity;->mInEditActivity:Z

    .line 470
    invoke-direct {p0, v0}, Lcom/nokia/homescreen/LauncherActivity;->setEditMode(Z)V

    goto :goto_0

    .line 450
    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
        :pswitch_2
    .end packed-switch
.end method

.method public onBackPressed()V
    .locals 3

    .prologue
    .line 350
    iget-object v2, p0, Lcom/nokia/homescreen/LauncherActivity;->mPager:Lcom/nokia/homescreen/HomescreenViewPager;

    invoke-virtual {v2}, Landroid/support/v4/view/ViewPager;->getCurrentItem()I

    move-result v1

    .line 353
    .local v1, "page":I
    iget-object v2, p0, Lcom/nokia/homescreen/LauncherActivity;->mAdapter:Lcom/nokia/homescreen/LauncherActivity$PagerAdapter;

    invoke-virtual {v2, v1}, Lcom/nokia/homescreen/LauncherActivity$PagerAdapter;->getItem(I)Landroid/support/v4/app/Fragment;

    move-result-object v0

    check-cast v0, Lcom/nokia/homescreen/IHomescreenPage;

    .line 354
    .local v0, "currentPage":Lcom/nokia/homescreen/IHomescreenPage;
    invoke-interface {v0}, Lcom/nokia/homescreen/IHomescreenPage;->onBackPressed()Z

    .line 355
    return-void
.end method

.method public onContextMenuClosed(Landroid/view/Menu;)V
    .locals 1
    .param p1, "menu"    # Landroid/view/Menu;

    .prologue
    .line 245
    invoke-super {p0, p1}, Landroid/app/Activity;->onContextMenuClosed(Landroid/view/Menu;)V

    .line 246
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/nokia/homescreen/LauncherActivity;->setPageChangeAllowed(Z)V

    .line 247
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 8

    .prologue
    const/4 v7, 0x0

    const/4 v1, 0x1

    const/4 v6, -0x2

    const/4 v5, 0x0

    const/4 v2, -0x1

    .line 116
    invoke-super {p0, p1}, Landroid/support/v4/app/FragmentActivity;->onCreate(Landroid/os/Bundle;)V

    .line 120
    invoke-static {p0}, Lcom/nokia/homescreen/RemoveApps;->invalidatePreferences(Landroid/content/Context;)V

    .line 123
    invoke-static {}, Lcom/nokia/homescreen/RemoveApps;->isTimeToRemoveApps()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 124
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.nokia.REMOVE_APPS"

    invoke-direct {v0, v1, v7}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 125
    const/high16 v1, 0x10000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 126
    invoke-virtual {p0, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    .line 128
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    .line 234
    :goto_0
    return-void

    .line 132
    :cond_0
    const/16 v0, 0x1e

    invoke-virtual {p0, v0}, Landroid/app/Activity;->requestWindowFeature(I)Z

    .line 133
    invoke-virtual {p0, v5, v5}, Landroid/app/Activity;->overridePendingTransition(II)V

    .line 135
    new-instance v0, Landroid/content/IntentFilter;

    const-string v3, "com.nokia.homescreen.CHANGE_OPTIONS_MENU_VISIBILITY"

    invoke-direct {v0, v3}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 136
    const-string v3, "com.nokia.homescreen.REMOVE_WAIT_TXT"

    invoke-virtual {v0, v3}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 137
    invoke-static {p0}, Landroid/support/v4/content/LocalBroadcastManager;->getInstance(Landroid/content/Context;)Landroid/support/v4/content/LocalBroadcastManager;

    move-result-object v3

    iget-object v4, p0, Lcom/nokia/homescreen/LauncherActivity;->mOptionsMenuVisibilityChangedReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v3, v4, v0}, Landroid/support/v4/content/LocalBroadcastManager;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)V

    .line 140
    new-instance v0, Lcom/nokia/homescreen/LauncherActivity$1;

    invoke-direct {v0, p0, p0}, Lcom/nokia/homescreen/LauncherActivity$1;-><init>(Lcom/nokia/homescreen/LauncherActivity;Landroid/content/Context;)V

    .line 168
    const v3, 0x7f0a0005

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(I)V

    .line 169
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 170
    const/high16 v3, 0x41d80000    # 27.0f

    invoke-virtual {v0, v5, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 171
    new-instance v3, Landroid/widget/RelativeLayout;

    invoke-direct {v3, p0}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    iput-object v3, p0, Lcom/nokia/homescreen/LauncherActivity;->mWaitTxtlayout:Landroid/widget/RelativeLayout;

    .line 172
    new-instance v3, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v3, v6, v6}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    .line 175
    const/16 v4, 0xd

    invoke-virtual {v3, v4, v2}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    .line 176
    invoke-virtual {v0, v3}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 177
    iget-object v3, p0, Lcom/nokia/homescreen/LauncherActivity;->mWaitTxtlayout:Landroid/widget/RelativeLayout;

    invoke-virtual {v3, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 178
    iget-object v0, p0, Lcom/nokia/homescreen/LauncherActivity;->mWaitTxtlayout:Landroid/widget/RelativeLayout;

    invoke-virtual {p0, v0}, Landroid/app/Activity;->setContentView(Landroid/view/View;)V

    .line 179
    const v0, 0x1020002

    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->invalidate()V

    .line 185
    new-instance v0, Landroid/content/Intent;

    const-class v3, Lcom/nokia/homescreen/fastlane/notification_service/FastlaneNotificationService;

    invoke-direct {v0, p0, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 186
    invoke-virtual {p0, v0}, Landroid/content/ContextWrapper;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    .line 188
    const v0, 0x7f030004

    invoke-static {p0, v0, v7}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/nokia/homescreen/LauncherActivity;->mView:Landroid/view/View;

    .line 189
    iget-object v0, p0, Lcom/nokia/homescreen/LauncherActivity;->mView:Landroid/view/View;

    const v3, 0x7f08000b

    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/nokia/homescreen/HomescreenViewPager;

    iput-object v0, p0, Lcom/nokia/homescreen/LauncherActivity;->mPager:Lcom/nokia/homescreen/HomescreenViewPager;

    .line 190
    new-instance v0, Lcom/nokia/homescreen/widgets/WidgetsManager;

    invoke-direct {v0}, Lcom/nokia/homescreen/widgets/WidgetsManager;-><init>()V

    iput-object v0, p0, Lcom/nokia/homescreen/LauncherActivity;->mWidgetManager:Lcom/nokia/homescreen/widgets/WidgetsManager;

    .line 191
    new-instance v0, Lcom/nokia/homescreen/LauncherActivity$PagerAdapter;

    invoke-virtual {p0}, Landroid/support/v4/app/FragmentActivity;->getSupportFragmentManager()Landroid/support/v4/app/FragmentManager;

    move-result-object v3

    invoke-direct {v0, v3}, Lcom/nokia/homescreen/LauncherActivity$PagerAdapter;-><init>(Landroid/support/v4/app/FragmentManager;)V

    iput-object v0, p0, Lcom/nokia/homescreen/LauncherActivity;->mAdapter:Lcom/nokia/homescreen/LauncherActivity$PagerAdapter;

    .line 192
    iget-object v0, p0, Lcom/nokia/homescreen/LauncherActivity;->mPager:Lcom/nokia/homescreen/HomescreenViewPager;

    iget-object v3, p0, Lcom/nokia/homescreen/LauncherActivity;->mAdapter:Lcom/nokia/homescreen/LauncherActivity$PagerAdapter;

    invoke-virtual {v0, v3}, Landroid/support/v4/view/ViewPager;->setAdapter(Landroid/support/v4/view/PagerAdapter;)V

    .line 193
    iget-object v0, p0, Lcom/nokia/homescreen/LauncherActivity;->mPager:Lcom/nokia/homescreen/HomescreenViewPager;

    const/4 v3, 0x2

    invoke-virtual {v0, v3}, Landroid/support/v4/view/ViewPager;->setOffscreenPageLimit(I)V

    .line 195
    if-eqz p1, :cond_3

    const-string v0, "MySelectedPage"

    invoke-virtual {p1, v0, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v0

    .line 196
    :goto_1
    if-ltz v0, :cond_1

    const/4 v2, 0x3

    if-lt v0, v2, :cond_2

    :cond_1
    move v0, v1

    .line 199
    :cond_2
    iget-object v2, p0, Lcom/nokia/homescreen/LauncherActivity;->mPager:Lcom/nokia/homescreen/HomescreenViewPager;

    if-nez v0, :cond_init_page_ok

    invoke-virtual {v2}, Lcom/nokia/homescreen/HomescreenViewPager;->isFastlaneDisabled()Z

    move-result v2

    if-eqz v2, :cond_init_page_reload

    move v0, v1

    :cond_init_page_reload
    iget-object v2, p0, Lcom/nokia/homescreen/LauncherActivity;->mPager:Lcom/nokia/homescreen/HomescreenViewPager;

    :cond_init_page_ok
    invoke-virtual {v2, v0}, Landroid/support/v4/view/ViewPager;->setCurrentItem(I)V

    .line 200
    iput v0, p0, Lcom/nokia/homescreen/LauncherActivity;->mSelectedPage:I

    .line 201
    iput v1, p0, Lcom/nokia/homescreen/LauncherActivity;->mPreviousPage:I

    .line 202
    iget-object v0, p0, Lcom/nokia/homescreen/LauncherActivity;->mPager:Lcom/nokia/homescreen/HomescreenViewPager;

    new-instance v1, Lcom/nokia/homescreen/LauncherActivity$2;

    invoke-direct {v1, p0}, Lcom/nokia/homescreen/LauncherActivity$2;-><init>(Lcom/nokia/homescreen/LauncherActivity;)V

    invoke-virtual {v0, v1}, Lcom/nokia/homescreen/views/BounceViewPager;->setOnPageChangeListener(Landroid/support/v4/view/ViewPager$OnPageChangeListener;)V

    goto/16 :goto_0

    :cond_3
    move v0, v2

    .line 195
    goto :goto_1
.end method

.method public onCreateContextMenu(Landroid/view/ContextMenu;Landroid/view/View;Landroid/view/ContextMenu$ContextMenuInfo;)V
    .locals 1
    .param p1, "menu"    # Landroid/view/ContextMenu;
    .param p2, "v"    # Landroid/view/View;
    .param p3, "menuInfo"    # Landroid/view/ContextMenu$ContextMenuInfo;

    .prologue
    .line 238
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onCreateContextMenu(Landroid/view/ContextMenu;Landroid/view/View;Landroid/view/ContextMenu$ContextMenuInfo;)V

    .line 240
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/nokia/homescreen/LauncherActivity;->setPageChangeAllowed(Z)V

    .line 241
    return-void
.end method

.method public onCreateOptionsMenu(Landroid/view/Menu;)Z
    .locals 2
    .param p1, "menu"    # Landroid/view/Menu;

    .prologue
    .line 255
    invoke-virtual {p0}, Landroid/app/Activity;->getMenuInflater()Landroid/view/MenuInflater;

    move-result-object v0

    .line 256
    .local v0, "inflater":Landroid/view/MenuInflater;
    const v1, 0x7f0b0001

    invoke-virtual {v0, v1, p1}, Landroid/view/MenuInflater;->inflate(ILandroid/view/Menu;)V

    .line 257
    iput-object p1, p0, Lcom/nokia/homescreen/LauncherActivity;->mMenu:Landroid/view/Menu;

    .line 258
    const/4 v1, 0x1

    return v1
.end method

.method protected onDestroy()V
    .locals 2

    .prologue
    .line 377
    invoke-super {p0}, Landroid/support/v4/app/FragmentActivity;->onDestroy()V

    .line 379
    invoke-static {p0}, Landroid/support/v4/content/LocalBroadcastManager;->getInstance(Landroid/content/Context;)Landroid/support/v4/content/LocalBroadcastManager;

    move-result-object v0

    iget-object v1, p0, Lcom/nokia/homescreen/LauncherActivity;->mOptionsMenuVisibilityChangedReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/support/v4/content/LocalBroadcastManager;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 380
    return-void
.end method

.method public onEditModeChanged(IZZ)V
    .locals 1
    .param p1, "page"    # I
    .param p2, "inEditMode"    # Z
    .param p3, "invalidateOptions"    # Z

    .prologue
    .line 525
    iget-object v0, p0, Lcom/nokia/homescreen/LauncherActivity;->mPager:Lcom/nokia/homescreen/HomescreenViewPager;

    invoke-virtual {v0, p1, p2}, Lcom/nokia/homescreen/HomescreenViewPager;->onEditModeChanged(IZ)V

    .line 526
    if-eqz p3, :cond_0

    .line 527
    invoke-virtual {p0}, Landroid/app/Activity;->invalidateOptionsMenu()V

    .line 529
    :cond_0
    return-void
.end method

.method protected onNewIntent(Landroid/content/Intent;)V
    .locals 7
    .param p1, "intent"    # Landroid/content/Intent;

    .prologue
    const/4 v4, 0x1

    const/4 v3, 0x0

    .line 406
    const-string v5, "android.intent.action.MAIN"

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 409
    invoke-static {}, Lcom/nokia/homescreen/RemoveApps;->isTimeToRemoveApps()Z

    move-result v5

    if-eqz v5, :cond_1

    .line 428
    :cond_0
    :goto_0
    return-void

    .line 417
    :cond_1
    const-string v5, "activity_is_resumed"

    invoke-virtual {p1, v5, v3}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    .line 418
    .local v0, "isActivityResumed":Z
    if-eqz v0, :cond_4

    iget-boolean v5, p0, Lcom/nokia/homescreen/LauncherActivity;->mHasBeenShown:Z

    if-eqz v5, :cond_4

    iget-boolean v5, p0, Lcom/nokia/homescreen/LauncherActivity;->mInActivity:Z

    if-nez v5, :cond_4

    move v2, v4

    .line 419
    .local v2, "toMainPage":Z
    :goto_1
    if-eqz v2, :cond_5

    move v1, v3

    .line 421
    .local v1, "longPressHome":Z
    :goto_2
    if-nez v2, :cond_2

    if-eqz v1, :cond_6

    .line 423
    :cond_2
    if-nez v1, :cond_3

    move v3, v4

    :cond_3
    invoke-direct {p0, v4, v3}, Lcom/nokia/homescreen/LauncherActivity;->setCurrentPage(IZ)V

    goto :goto_0

    .end local v1    # "longPressHome":Z
    .end local v2    # "toMainPage":Z
    :cond_4
    move v2, v3

    .line 418
    goto :goto_1

    .line 419
    .restart local v2    # "toMainPage":Z
    :cond_5
    const-string v5, "com.nokia.homescreen.MainPage"

    invoke-virtual {p1, v5, v3}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v1

    goto :goto_2

    .line 425
    .restart local v1    # "longPressHome":Z
    :cond_6
    invoke-direct {p0, v3}, Lcom/nokia/homescreen/LauncherActivity;->setEditMode(Z)V

    goto :goto_0
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .locals 3
    .param p1, "item"    # Landroid/view/MenuItem;

    .prologue
    const/4 v2, 0x1

    .line 307
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v1

    packed-switch v1, :pswitch_data_0

    .line 344
    :cond_0
    :goto_0
    :pswitch_0
    invoke-super {p0, p1}, Landroid/app/Activity;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    move-result v1

    return v1

    .line 309
    :pswitch_1
    iget-boolean v1, p0, Lcom/nokia/homescreen/LauncherActivity;->mInEditActivity:Z

    if-nez v1, :cond_0

    .line 310
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.FASTLANE_SETTINGS"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 311
    .local v0, "intent":Landroid/content/Intent;
    const/4 v1, 0x4

    invoke-virtual {p0, v0, v1}, Landroid/support/v4/app/FragmentActivity;->startActivityForResult(Landroid/content/Intent;I)V

    .line 312
    iput-boolean v2, p0, Lcom/nokia/homescreen/LauncherActivity;->mInEditActivity:Z

    goto :goto_0

    .line 317
    .end local v0    # "intent":Landroid/content/Intent;
    :pswitch_2
    iget-object v1, p0, Lcom/nokia/homescreen/LauncherActivity;->mAdapter:Lcom/nokia/homescreen/LauncherActivity$PagerAdapter;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcom/nokia/homescreen/LauncherActivity$PagerAdapter;->getItem(I)Landroid/support/v4/app/Fragment;

    move-result-object v1

    check-cast v1, Lcom/nokia/homescreen/fastlane/FastlanePage;

    invoke-virtual {v1}, Lcom/nokia/homescreen/fastlane/FastlanePage;->clearFastlane()V

    goto :goto_0

    .line 320
    :pswitch_3
    iget-boolean v1, p0, Lcom/nokia/homescreen/LauncherActivity;->mInEditActivity:Z

    if-nez v1, :cond_0

    .line 321
    iget-object v1, p0, Lcom/nokia/homescreen/LauncherActivity;->mAdapter:Lcom/nokia/homescreen/LauncherActivity$PagerAdapter;

    invoke-virtual {v1, v2}, Lcom/nokia/homescreen/LauncherActivity$PagerAdapter;->getItem(I)Landroid/support/v4/app/Fragment;

    move-result-object v1

    check-cast v1, Lcom/nokia/homescreen/apps_menu/AppsMenuPage;

    invoke-virtual {v1}, Lcom/nokia/homescreen/apps_menu/AppsMenuPage;->addWidget()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 322
    iput-boolean v2, p0, Lcom/nokia/homescreen/LauncherActivity;->mInEditActivity:Z

    goto :goto_0

    .line 328
    :pswitch_4
    iget-boolean v1, p0, Lcom/nokia/homescreen/LauncherActivity;->mInEditActivity:Z

    if-nez v1, :cond_0

    .line 329
    iget-object v1, p0, Lcom/nokia/homescreen/LauncherActivity;->mAdapter:Lcom/nokia/homescreen/LauncherActivity$PagerAdapter;

    invoke-virtual {v1, v2}, Lcom/nokia/homescreen/LauncherActivity$PagerAdapter;->getItem(I)Landroid/support/v4/app/Fragment;

    move-result-object v1

    check-cast v1, Lcom/nokia/homescreen/apps_menu/AppsMenuPage;

    invoke-virtual {v1}, Lcom/nokia/homescreen/apps_menu/AppsMenuPage;->addShortcut()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 330
    iput-boolean v2, p0, Lcom/nokia/homescreen/LauncherActivity;->mInEditActivity:Z

    goto :goto_0

    .line 336
    :pswitch_5
    iget-boolean v1, p0, Lcom/nokia/homescreen/LauncherActivity;->mInEditActivity:Z

    if-nez v1, :cond_0

    .line 337
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.android.settings.WALLPAPER_HOME_SETTINGS"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 338
    .restart local v0    # "intent":Landroid/content/Intent;
    const/4 v1, 0x5

    invoke-virtual {p0, v0, v1}, Landroid/support/v4/app/FragmentActivity;->startActivityForResult(Landroid/content/Intent;I)V

    .line 339
    iput-boolean v2, p0, Lcom/nokia/homescreen/LauncherActivity;->mInEditActivity:Z

    goto :goto_0

    .line 307
    :pswitch_data_0
    .packed-switch 0x7f080057
        :pswitch_1
        :pswitch_2
        :pswitch_0
        :pswitch_4
        :pswitch_3
        :pswitch_5
    .end packed-switch
.end method

.method public onPrepareOptionsMenu(Landroid/view/Menu;)Z
    .locals 1
    .param p1, "menu"    # Landroid/view/Menu;

    .prologue
    .line 263
    invoke-super {p0, p1}, Landroid/app/Activity;->onPrepareOptionsMenu(Landroid/view/Menu;)Z

    .line 264
    invoke-direct {p0}, Lcom/nokia/homescreen/LauncherActivity;->configureOptionsMenu()V

    .line 265
    const/4 v0, 0x1

    return v0
.end method

.method public onRestoreInstanceState(Landroid/os/Bundle;)V
    .locals 0
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    .line 112
    return-void
.end method

.method protected onResume()V
    .locals 3

    .prologue
    const/4 v2, 0x1

    .line 389
    invoke-super {p0}, Landroid/support/v4/app/FragmentActivity;->onResume()V

    .line 390
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/nokia/homescreen/LauncherActivity;->mInActivity:Z

    .line 391
    iput-boolean v2, p0, Lcom/nokia/homescreen/LauncherActivity;->mHasBeenShown:Z

    iget-object v0, p0, Lcom/nokia/homescreen/LauncherActivity;->mPager:Lcom/nokia/homescreen/HomescreenViewPager;

    if-eqz v0, :cond_resume_fl_done

    invoke-virtual {v0}, Lcom/nokia/homescreen/HomescreenViewPager;->refreshFastlaneSetting()V

    invoke-virtual {v0}, Lcom/nokia/homescreen/HomescreenViewPager;->isFastlaneDisabled()Z

    move-result v1

    if-eqz v1, :cond_resume_fl_done

    invoke-virtual {v0}, Landroid/support/v4/view/ViewPager;->getCurrentItem()I

    move-result v1

    if-nez v1, :cond_resume_fl_done

    const/4 v1, 0x0

    invoke-virtual {v0, v2, v1}, Landroid/support/v4/view/ViewPager;->setCurrentItem(IZ)V

    iput v2, p0, Lcom/nokia/homescreen/LauncherActivity;->mSelectedPage:I

    :cond_resume_fl_done
    .line 394
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.stk.idle_screen"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 395
    .local v0, "idleScreenIntent":Landroid/content/Intent;
    const-string v1, "SCREEN_IDLE"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 397
    invoke-virtual {p0, v0}, Landroid/content/ContextWrapper;->sendBroadcast(Landroid/content/Intent;)V

    .line 398
    return-void
.end method

.method public onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 2
    .param p1, "outState"    # Landroid/os/Bundle;

    .prologue
    .line 102
    const-string v0, "MySelectedPage"

    iget v1, p0, Lcom/nokia/homescreen/LauncherActivity;->mSelectedPage:I

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 103
    return-void
.end method

.method protected onStart()V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 367
    invoke-super {p0}, Landroid/support/v4/app/FragmentActivity;->onStart()V

    .line 368
    iget-boolean v0, p0, Lcom/nokia/homescreen/LauncherActivity;->mInEditActivity:Z

    if-eqz v0, :cond_0

    .line 370
    invoke-direct {p0, v1}, Lcom/nokia/homescreen/LauncherActivity;->setEditMode(Z)V

    .line 371
    iput-boolean v1, p0, Lcom/nokia/homescreen/LauncherActivity;->mInEditActivity:Z

    .line 373
    :cond_0
    return-void
.end method

.method protected onStop()V
    .locals 1

    .prologue
    .line 359
    invoke-super {p0}, Landroid/support/v4/app/FragmentActivity;->onStop()V

    .line 360
    iget-boolean v0, p0, Lcom/nokia/homescreen/LauncherActivity;->mInEditActivity:Z

    if-nez v0, :cond_0

    .line 361
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/nokia/homescreen/LauncherActivity;->setEditMode(Z)V

    .line 363
    :cond_0
    return-void
.end method

.method public onTrimMemory(I)V
    .locals 3
    .param p1, "level"    # I

    .prologue
    const/4 v1, 0x0

    .line 533
    invoke-super {p0, p1}, Landroid/app/Activity;->onTrimMemory(I)V

    .line 535
    iget-object v0, p0, Lcom/nokia/homescreen/LauncherActivity;->mAdapter:Lcom/nokia/homescreen/LauncherActivity$PagerAdapter;

    invoke-virtual {v0, v1}, Lcom/nokia/homescreen/LauncherActivity$PagerAdapter;->getItem(I)Landroid/support/v4/app/Fragment;

    move-result-object v0

    check-cast v0, Lcom/nokia/homescreen/fastlane/FastlanePage;

    invoke-virtual {v0, p1}, Lcom/nokia/homescreen/fastlane/FastlanePage;->trimMemory(I)V

    .line 536
    iget-object v0, p0, Lcom/nokia/homescreen/LauncherActivity;->mAdapter:Lcom/nokia/homescreen/LauncherActivity$PagerAdapter;

    const/4 v2, 0x2

    invoke-virtual {v0, v2}, Lcom/nokia/homescreen/LauncherActivity$PagerAdapter;->getItem(I)Landroid/support/v4/app/Fragment;

    move-result-object v0

    check-cast v0, Lcom/nokia/homescreen/apps_list/AppsListFragment;

    invoke-virtual {v0, p1}, Lcom/nokia/homescreen/apps_list/AppsListFragment;->trimMemory(I)V

    .line 540
    const/16 v0, 0xa

    if-eq p1, v0, :cond_0

    const/16 v0, 0xf

    if-eq p1, v0, :cond_0

    const/16 v0, 0x50

    if-ne p1, v0, :cond_1

    :cond_0
    const/4 v0, 0x1

    :goto_0
    invoke-static {p0, v0}, Lcom/nokia/homescreen/RemoveApps;->setLowMemoryReason(Landroid/content/Context;Z)V

    .line 544
    return-void

    :cond_1
    move v0, v1

    .line 540
    goto :goto_0
.end method

.method public static applyAppOpenTransition(Landroid/content/Context;)V
    .locals 3
    .param p0, "ctx"    # Landroid/content/Context;

    .prologue
    if-eqz p0, :cond_ret

    instance-of v0, p0, Landroid/app/Activity;

    if-eqz v0, :cond_ret

    :try_start_0
    check-cast p0, Landroid/app/Activity;

    const v0, 0x7f040002

    const v1, 0x7f040003

    invoke-virtual {p0, v0, v1}, Landroid/app/Activity;->overridePendingTransition(II)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :cond_ret
    :goto_0
    return-void

    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method public openAppList()V
    .locals 2

    .prologue
    iget-object v0, p0, Lcom/nokia/homescreen/LauncherActivity;->mPager:Lcom/nokia/homescreen/HomescreenViewPager;

    if-eqz v0, :cond_0

    const/4 v0, 0x2

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Lcom/nokia/homescreen/LauncherActivity;->setCurrentPage(IZ)V

    :cond_0
    return-void
.end method

.method public setPageChangeAllowed(Z)V
    .locals 1
    .param p1, "allowed"    # Z

    .prologue
    .line 250
    iget-object v0, p0, Lcom/nokia/homescreen/LauncherActivity;->mPager:Lcom/nokia/homescreen/HomescreenViewPager;

    invoke-virtual {v0, p1}, Lcom/nokia/homescreen/HomescreenViewPager;->setPageChangeAllowed(Z)V

    .line 251
    return-void
.end method
