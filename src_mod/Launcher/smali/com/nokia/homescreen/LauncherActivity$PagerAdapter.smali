.class Lcom/nokia/homescreen/LauncherActivity$PagerAdapter;
.super Landroid/support/v4/app/FragmentPagerAdapter;
.source "LauncherActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/nokia/homescreen/LauncherActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "PagerAdapter"
.end annotation


# instance fields
.field private final mPages:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray",
            "<",
            "Landroid/support/v4/app/Fragment;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/support/v4/app/FragmentManager;)V
    .locals 4
    .param p1, "mgr"    # Landroid/support/v4/app/FragmentManager;

    .prologue
    .line 478
    invoke-direct {p0, p1}, Landroid/support/v4/app/FragmentPagerAdapter;-><init>(Landroid/support/v4/app/FragmentManager;)V

    .line 475
    new-instance v2, Landroid/util/SparseArray;

    invoke-direct {v2}, Landroid/util/SparseArray;-><init>()V

    iput-object v2, p0, Lcom/nokia/homescreen/LauncherActivity$PagerAdapter;->mPages:Landroid/util/SparseArray;

    .line 479
    const/4 v0, 0x0

    .local v0, "n":I
    :goto_0
    const/4 v2, 0x3

    if-ge v0, v2, :cond_0

    .line 480
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "android:switcher:2131230731:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Landroid/support/v4/app/FragmentManager;->findFragmentByTag(Ljava/lang/String;)Landroid/support/v4/app/Fragment;

    move-result-object v1

    .line 481
    .local v1, "page":Landroid/support/v4/app/Fragment;
    iget-object v2, p0, Lcom/nokia/homescreen/LauncherActivity$PagerAdapter;->mPages:Landroid/util/SparseArray;

    invoke-virtual {v2, v0, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 479
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 483
    .end local v1    # "page":Landroid/support/v4/app/Fragment;
    :cond_0
    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .prologue
    .line 518
    const/4 v0, 0x3

    return v0
.end method

.method public getItem(I)Landroid/support/v4/app/Fragment;
    .locals 3
    .param p1, "index"    # I

    .prologue
    .line 487
    const/4 v0, 0x0

    .line 489
    .local v0, "page":Landroid/support/v4/app/Fragment;
    iget-object v1, p0, Lcom/nokia/homescreen/LauncherActivity$PagerAdapter;->mPages:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    if-ge p1, v1, :cond_0

    .line 490
    iget-object v1, p0, Lcom/nokia/homescreen/LauncherActivity$PagerAdapter;->mPages:Landroid/util/SparseArray;

    invoke-virtual {v1, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    .end local v0    # "page":Landroid/support/v4/app/Fragment;
    check-cast v0, Landroid/support/v4/app/Fragment;

    .line 495
    .restart local v0    # "page":Landroid/support/v4/app/Fragment;
    :cond_0
    if-nez v0, :cond_1

    .line 496
    packed-switch p1, :pswitch_data_0

    .line 507
    const-string v1, "LauncherActivity"

    const-string v2, "PagerAdapter#getItem() - default branch used!"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 508
    new-instance v0, Landroid/support/v4/app/Fragment;

    .end local v0    # "page":Landroid/support/v4/app/Fragment;
    invoke-direct {v0}, Landroid/support/v4/app/Fragment;-><init>()V

    .line 511
    .restart local v0    # "page":Landroid/support/v4/app/Fragment;
    :goto_0
    iget-object v1, p0, Lcom/nokia/homescreen/LauncherActivity$PagerAdapter;->mPages:Landroid/util/SparseArray;

    invoke-virtual {v1, p1, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 513
    :cond_1
    return-object v0

    .line 498
    :pswitch_0
    new-instance v0, Lcom/nokia/homescreen/fastlane/FastlanePage;

    .end local v0    # "page":Landroid/support/v4/app/Fragment;
    invoke-direct {v0}, Lcom/nokia/homescreen/fastlane/FastlanePage;-><init>()V

    .line 499
    .restart local v0    # "page":Landroid/support/v4/app/Fragment;
    goto :goto_0

    .line 501
    :pswitch_1
    new-instance v0, Lcom/nokia/homescreen/apps_menu/AppsMenuPage;

    .end local v0    # "page":Landroid/support/v4/app/Fragment;
    invoke-direct {v0}, Lcom/nokia/homescreen/apps_menu/AppsMenuPage;-><init>()V

    .line 502
    .restart local v0    # "page":Landroid/support/v4/app/Fragment;
    goto :goto_0

    .line 504
    :pswitch_2
    new-instance v0, Lcom/nokia/homescreen/apps_list/AppsListFragment;

    .end local v0    # "page":Landroid/support/v4/app/Fragment;
    invoke-direct {v0}, Lcom/nokia/homescreen/apps_list/AppsListFragment;-><init>()V

    .line 505
    .restart local v0    # "page":Landroid/support/v4/app/Fragment;
    goto :goto_0

    .line 496
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
        :pswitch_2
    .end packed-switch
.end method
