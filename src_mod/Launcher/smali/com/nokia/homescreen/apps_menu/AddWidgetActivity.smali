.class public Lcom/nokia/homescreen/apps_menu/AddWidgetActivity;
.super Landroid/app/Activity;
.source "AddWidgetActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$WidgetIconLoader;,
        Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$NamesComparator;,
        Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$GridAdapter;,
        Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$ViewHolder;,
        Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$ItemData;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 60
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 306
    return-void
.end method

.method static synthetic access$100(Lcom/nokia/homescreen/apps_menu/AddWidgetActivity;Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$ItemData;II)V
    .locals 0
    .param p0, "x0"    # Lcom/nokia/homescreen/apps_menu/AddWidgetActivity;
    .param p1, "x1"    # Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$ItemData;
    .param p2, "x2"    # I
    .param p3, "x3"    # I

    .prologue
    .line 60
    invoke-direct {p0, p1, p2, p3}, Lcom/nokia/homescreen/apps_menu/AddWidgetActivity;->calculateMinSize(Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$ItemData;II)V

    return-void
.end method

.method static synthetic access$200(Lcom/nokia/homescreen/apps_menu/AddWidgetActivity;Landroid/content/pm/ResolveInfo;)Z
    .locals 1
    .param p0, "x0"    # Lcom/nokia/homescreen/apps_menu/AddWidgetActivity;
    .param p1, "x1"    # Landroid/content/pm/ResolveInfo;

    .prologue
    .line 60
    invoke-direct {p0, p1}, Lcom/nokia/homescreen/apps_menu/AddWidgetActivity;->isHiddenDeeplink(Landroid/content/pm/ResolveInfo;)Z

    move-result v0

    return v0
.end method

.method private calculateMinSize(Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$ItemData;II)V
    .locals 1
    .param p1, "desc"    # Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$ItemData;
    .param p2, "width"    # I
    .param p3, "height"    # I

    .prologue
    .line 272
    invoke-static {p0, p2}, Lcom/nokia/homescreen/utils/Utils;->getWidgetWidthCells(Landroid/content/Context;I)I

    move-result v0

    iput v0, p1, Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$ItemData;->cellWidth:I

    .line 273
    invoke-static {p0, p3}, Lcom/nokia/homescreen/utils/Utils;->getWidgetHeightCells(Landroid/content/Context;I)I

    move-result v0

    iput v0, p1, Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$ItemData;->cellHeight:I

    .line 274
    return-void
.end method

.method private isHiddenDeeplink(Landroid/content/pm/ResolveInfo;)Z
    .locals 5
    .param p1, "resolveInfo"    # Landroid/content/pm/ResolveInfo;

    .prologue
    .line 277
    iget-object v1, p1, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    .line 278
    .local v1, "info":Landroid/content/pm/ActivityInfo;
    iget-object v2, v1, Landroid/content/pm/PackageItemInfo;->packageName:Ljava/lang/String;

    .line 280
    .local v2, "pkg":Ljava/lang/String;
    const/4 v0, 0x0

    .line 282
    .local v0, "hidden":Z
    sget-object v3, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->APP_SETTINGS:Landroid/content/ComponentName;

    invoke-virtual {v3}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 285
    const/4 v0, 0x1

    .line 294
    :cond_0
    :goto_0
    return v0

    .line 286
    :cond_1
    sget-object v3, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->APP_CONTACTS:Landroid/content/ComponentName;

    invoke-virtual {v3}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 287
    const-string v3, "com.android.contacts.ContactShortcut"

    iget-object v4, v1, Landroid/content/pm/PackageItemInfo;->name:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 290
    const/4 v0, 0x1

    goto :goto_0
.end method


# virtual methods
.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 6
    .param p1, "requestCode"    # I
    .param p2, "resultCode"    # I
    .param p3, "data"    # Landroid/content/Intent;

    .prologue
    const/4 v4, 0x1

    .line 137
    const/16 v3, 0x64

    if-ne p1, v3, :cond_1

    .line 138
    const/4 v3, -0x1

    if-ne p2, v3, :cond_0

    .line 139
    const-string v3, "android.intent.extra.shortcut.INTENT"

    invoke-virtual {p3, v3}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v1

    check-cast v1, Landroid/content/Intent;

    .line 140
    .local v1, "launchIntent":Landroid/content/Intent;
    new-instance v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructureDeeplink;

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v0, v3, p3, v1}, Lcom/nokia/homescreen/apps_menu/items/ItemStructureDeeplink;-><init>(Landroid/content/Context;Landroid/content/Intent;Landroid/content/Intent;)V

    .line 142
    .local v0, "item":Lcom/nokia/homescreen/apps_menu/items/ItemStructureDeeplink;
    invoke-virtual {v0}, Lcom/nokia/homescreen/apps_menu/items/ItemStructureDeeplink;->validateInstance()Z

    move-result v3

    if-ne v4, v3, :cond_2

    .line 143
    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->getInstance(Landroid/content/Context;)Lcom/nokia/homescreen/apps_menu/AppsMenuContent;

    move-result-object v2

    .line 144
    .local v2, "storage":Lcom/nokia/homescreen/apps_menu/AppsMenuContent;
    invoke-virtual {v2, v0}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->setPositionForPinnedItem(Lcom/nokia/homescreen/apps_menu/items/ItemStructure;)V

    .line 145
    invoke-virtual {v2, v0, v4, v4}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->addItem(Lcom/nokia/homescreen/apps_menu/items/ItemStructure;ZI)V

    .line 150
    .end local v0    # "item":Lcom/nokia/homescreen/apps_menu/items/ItemStructureDeeplink;
    .end local v1    # "launchIntent":Landroid/content/Intent;
    .end local v2    # "storage":Lcom/nokia/homescreen/apps_menu/AppsMenuContent;
    :cond_0
    :goto_0
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    .line 152
    :cond_1
    return-void

    .line 147
    .restart local v0    # "item":Lcom/nokia/homescreen/apps_menu/items/ItemStructureDeeplink;
    .restart local v1    # "launchIntent":Landroid/content/Intent;
    :cond_2
    const-string v3, "AddWidgetActivity"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Can\'t add shorcut: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->name:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "/"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->source:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0
.end method

.method public onBackPressed()V
    .locals 1

    .prologue
    .line 267
    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Landroid/app/Activity;->setResult(I)V

    .line 268
    invoke-super {p0}, Landroid/app/Activity;->onBackPressed()V

    .line 269
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 3
    .param p1, "state"    # Landroid/os/Bundle;

    .prologue
    .line 78
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 79
    const v2, 0x7f030001

    invoke-virtual {p0, v2}, Landroid/app/Activity;->setContentView(I)V

    .line 82
    const v2, 0x7f080004

    invoke-virtual {p0, v2}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/GridView;

    .line 83
    .local v1, "grid":Landroid/widget/GridView;
    new-instance v0, Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$GridAdapter;

    invoke-direct {v0, p0, p0}, Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$GridAdapter;-><init>(Lcom/nokia/homescreen/apps_menu/AddWidgetActivity;Landroid/content/Context;)V

    .line 85
    .local v0, "adapter":Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$GridAdapter;
    invoke-virtual {v1, v0}, Landroid/widget/GridView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 86
    new-instance v2, Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$1;

    invoke-direct {v2, p0, v0}, Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$1;-><init>(Lcom/nokia/homescreen/apps_menu/AddWidgetActivity;Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$GridAdapter;)V

    invoke-virtual {v1, v2}, Landroid/widget/AdapterView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 123
    new-instance v2, Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$2;

    invoke-direct {v2, p0}, Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$2;-><init>(Lcom/nokia/homescreen/apps_menu/AddWidgetActivity;)V

    invoke-virtual {v1, v2}, Landroid/widget/AbsListView;->setRecyclerListener(Landroid/widget/AbsListView$RecyclerListener;)V

    .line 132
    return-void
.end method
