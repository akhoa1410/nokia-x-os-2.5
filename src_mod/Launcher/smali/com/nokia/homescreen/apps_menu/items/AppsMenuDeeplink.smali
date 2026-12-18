.class public Lcom/nokia/homescreen/apps_menu/items/AppsMenuDeeplink;
.super Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcut;
.source "AppsMenuDeeplink.java"


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    .line 33
    invoke-direct {p0, p1}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcut;-><init>(Landroid/content/Context;)V

    .line 34
    return-void
.end method


# virtual methods
.method public createView()V
    .locals 4

    .prologue
    .line 39
    iget-object v1, p0, Landroid/view/View;->mContext:Landroid/content/Context;

    const-string v2, "layout_inflater"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/LayoutInflater;

    .line 40
    .local v0, "inflater":Landroid/view/LayoutInflater;
    const v1, 0x7f030019

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v1

    iput-object v1, p0, Lcom/nokia/homescreen/views/ContentItemView;->mContentView:Landroid/view/View;

    .line 41
    iget-object v1, p0, Lcom/nokia/homescreen/views/ContentItemView;->mContentView:Landroid/view/View;

    invoke-super {p0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 42
    return-void
.end method

.method public setIcon()V
    .locals 10

    .prologue
    .line 47
    iget-object v0, p0, Lcom/nokia/homescreen/views/ContentItemView;->mData:Ljava/lang/Object;

    check-cast v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructureDeeplink;

    .line 49
    .local v0, "desc":Lcom/nokia/homescreen/apps_menu/items/ItemStructureDeeplink;
    const/4 v2, 0x0

    .line 51
    .local v2, "img":Landroid/graphics/drawable/Drawable;
    iget-object v8, p0, Lcom/nokia/homescreen/views/ContentItemView;->mContentView:Landroid/view/View;

    const v9, 0x7f080030

    invoke-virtual {v8, v9}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/ImageView;

    .line 53
    .local v3, "imgView":Landroid/widget/ImageView;
    if-eqz v3, :cond_1

    .line 54
    iget-object v8, v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructureDeeplink;->iconBmp:Landroid/graphics/Bitmap;

    if-eqz v8, :cond_2

    .line 55
    new-instance v2, Landroid/graphics/drawable/BitmapDrawable;

    .end local v2    # "img":Landroid/graphics/drawable/Drawable;
    iget-object v8, p0, Landroid/view/View;->mContext:Landroid/content/Context;

    invoke-virtual {v8}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v8

    iget-object v9, v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructureDeeplink;->iconBmp:Landroid/graphics/Bitmap;

    invoke-direct {v2, v8, v9}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    .line 72
    .restart local v2    # "img":Landroid/graphics/drawable/Drawable;
    :cond_0
    :goto_0
    if-eqz v2, :cond_1

    .line 73
    const/4 v8, 0x0

    invoke-virtual {v3, v8}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 74
    invoke-virtual {v3, v2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 75
    iget-object v8, p0, Lcom/nokia/homescreen/views/ContentItemView;->mData:Ljava/lang/Object;

    check-cast v8, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    iget-object v8, v8, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->name:Ljava/lang/String;

    invoke-virtual {v3, v8}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 78
    :cond_1
    return-void

    .line 57
    :cond_2
    iget-object v8, v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructureDeeplink;->iconRes:Landroid/content/Intent$ShortcutIconResource;

    if-eqz v8, :cond_0

    .line 58
    iget-object v8, p0, Landroid/view/View;->mContext:Landroid/content/Context;

    invoke-virtual {v8}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v5

    .line 59
    .local v5, "pm":Landroid/content/pm/PackageManager;
    iget-object v8, v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructureDeeplink;->iconRes:Landroid/content/Intent$ShortcutIconResource;

    iget-object v4, v8, Landroid/content/Intent$ShortcutIconResource;->packageName:Ljava/lang/String;

    .line 60
    .local v4, "packageName":Ljava/lang/String;
    iget-object v8, v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructureDeeplink;->iconRes:Landroid/content/Intent$ShortcutIconResource;

    iget-object v6, v8, Landroid/content/Intent$ShortcutIconResource;->resourceName:Ljava/lang/String;

    .line 63
    .local v6, "resourceName":Ljava/lang/String;
    :try_start_0
    invoke-virtual {v5, v4}, Landroid/content/pm/PackageManager;->getResourcesForApplication(Ljava/lang/String;)Landroid/content/res/Resources;

    move-result-object v7

    .line 64
    .local v7, "resources":Landroid/content/res/Resources;
    if-eqz v7, :cond_0

    .line 65
    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-virtual {v7, v6, v8, v9}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 66
    .local v1, "id":I
    invoke-virtual {v7, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v2

    goto :goto_0

    .line 68
    .end local v1    # "id":I
    .end local v7    # "resources":Landroid/content/res/Resources;
    :catch_0
    move-exception v8

    goto :goto_0
.end method

.method protected updateLayout()V
    .locals 4

    .prologue
    .line 84
    const v2, 0x7f080031

    invoke-virtual {p0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 85
    .local v0, "label":Landroid/widget/TextView;
    if-eqz v0, :cond_0

    .line 86
    iget-object v2, p0, Landroid/view/View;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    .line 87
    .local v1, "res":Landroid/content/res/Resources;
    const/4 v2, 0x0

    const v3, 0x7f070030

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v0, v2, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 88
    iget-object v2, p0, Lcom/nokia/homescreen/views/ContentItemView;->mData:Ljava/lang/Object;

    check-cast v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    iget-object v2, v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->name:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v2, p0, Lcom/nokia/homescreen/views/ContentItemView;->mData:Ljava/lang/Object;

    check-cast v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    iget v2, v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->width:I

    const/4 v3, 0x1

    if-ne v2, v3, :cond_0

    iget-object v2, p0, Landroid/view/View;->mContext:Landroid/content/Context;

    invoke-static {v2}, Lcom/nokia/homescreen/apps_menu/HomeConfig;->getGridColumns(Landroid/content/Context;)I

    move-result v2

    const/4 v3, 0x6

    if-ne v2, v3, :cond_0

    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 91
    .end local v1    # "res":Landroid/content/res/Resources;
    :cond_0
    invoke-virtual {p0}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->adjustLayoutInEditMode()V

    .line 92
    return-void
.end method
