.class public Lcom/nokia/homescreen/apps_menu/items/AppsFolderShortcut;
.super Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;
.source "AppsFolderShortcut.java"


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    .line 28
    invoke-direct {p0, p1}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;-><init>(Landroid/content/Context;)V

    .line 29
    return-void
.end method


# virtual methods
.method public createView()V
    .locals 4

    .prologue
    .line 33
    iget-object v1, p0, Landroid/view/View;->mContext:Landroid/content/Context;

    const-string v2, "layout_inflater"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/LayoutInflater;

    .line 34
    .local v0, "inflater":Landroid/view/LayoutInflater;
    const v1, 0x7f030014

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v1

    iput-object v1, p0, Lcom/nokia/homescreen/views/ContentItemView;->mContentView:Landroid/view/View;

    .line 35
    iget-object v1, p0, Lcom/nokia/homescreen/views/ContentItemView;->mContentView:Landroid/view/View;

    invoke-super {p0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 36
    return-void
.end method

.method public initView()V
    .locals 3

    .prologue
    .line 40
    iget-object v1, p0, Lcom/nokia/homescreen/views/ContentItemView;->mData:Ljava/lang/Object;

    check-cast v1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    iget v1, v1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->id:I

    invoke-virtual {p0, v1}, Landroid/view/View;->setId(I)V

    .line 42
    invoke-virtual {p0}, Lcom/nokia/homescreen/apps_menu/items/AppsFolderShortcut;->setIcon()V

    .line 43
    invoke-virtual {p0}, Lcom/nokia/homescreen/apps_menu/items/AppsFolderShortcut;->setLabel()V

    .line 45
    iget-object v1, p0, Lcom/nokia/homescreen/views/ContentItemView;->mData:Ljava/lang/Object;

    check-cast v1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    iget-object v1, v1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->source:Ljava/lang/String;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/nokia/homescreen/views/ContentItemView;->mData:Ljava/lang/Object;

    check-cast v1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    iget-object v1, v1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->activity:Ljava/lang/String;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/nokia/homescreen/views/ContentItemView;->mData:Ljava/lang/Object;

    check-cast v1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    iget v1, v1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->type:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_0

    .line 46
    const v1, 0x7f08002f

    invoke-virtual {p0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    .line 47
    .local v0, "layout":Landroid/widget/RelativeLayout;
    iget-object v1, p0, Lcom/nokia/homescreen/views/ContentItemView;->mData:Ljava/lang/Object;

    check-cast v1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    iget v1, v1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->color:I

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 49
    .end local v0    # "layout":Landroid/widget/RelativeLayout;
    :cond_0
    return-void
.end method

.method public setIcon()V
    .locals 8

    .prologue
    const/16 v7, 0x8

    const/4 v6, 0x0

    .line 52
    iget-object v3, p0, Lcom/nokia/homescreen/views/ContentItemView;->mContentView:Landroid/view/View;

    const v4, 0x7f080030

    invoke-virtual {v3, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    .line 53
    .local v0, "icon":Landroid/widget/ImageView;
    iget-object v3, p0, Lcom/nokia/homescreen/views/ContentItemView;->mContentView:Landroid/view/View;

    const v4, 0x7f080022

    invoke-virtual {v3, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ImageView;

    .line 55
    .local v2, "smallIcon":Landroid/widget/ImageView;
    iget-object v3, p0, Lcom/nokia/homescreen/views/ContentItemView;->mData:Ljava/lang/Object;

    check-cast v3, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    iget v3, v3, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->type:I

    packed-switch v3, :pswitch_data_0

    .line 82
    :cond_0
    :goto_0
    :pswitch_0
    return-void

    .line 57
    :pswitch_1
    const v3, 0x7f020012

    invoke-virtual {v0, v3}, Landroid/view/View;->setBackgroundResource(I)V

    .line 58
    invoke-virtual {v2, v7}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 59
    invoke-virtual {v0, v6}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_0

    .line 62
    :pswitch_2
    const v3, 0x7f02004d

    invoke-virtual {v0, v3}, Landroid/view/View;->setBackgroundResource(I)V

    .line 63
    invoke-virtual {v2, v7}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 64
    invoke-virtual {v0, v6}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_0

    .line 67
    :pswitch_3
    iget-object v3, p0, Landroid/view/View;->mContext:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f05002a

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getColor(I)I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/view/View;->setBackgroundColor(I)V

    .line 68
    invoke-virtual {v2, v7}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 69
    invoke-virtual {v0, v6}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 70
    iget-object v3, p0, Lcom/nokia/homescreen/views/ContentItemView;->mContentView:Landroid/view/View;

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 71
    iget-object v3, p0, Lcom/nokia/homescreen/views/ContentItemView;->mContentView:Landroid/view/View;

    invoke-virtual {v3, v6}, Landroid/view/View;->setClickable(Z)V

    goto :goto_0

    .line 74
    :pswitch_4
    iget-object v4, p0, Landroid/view/View;->mContext:Landroid/content/Context;

    iget-object v3, p0, Lcom/nokia/homescreen/views/ContentItemView;->mData:Ljava/lang/Object;

    check-cast v3, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    iget-object v5, v3, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->source:Ljava/lang/String;

    iget-object v3, p0, Lcom/nokia/homescreen/views/ContentItemView;->mData:Ljava/lang/Object;

    check-cast v3, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    iget-object v3, v3, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->activity:Ljava/lang/String;

    invoke-static {v4, v5, v3}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->getAppIcon(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    .line 75
    .local v1, "img":Landroid/graphics/drawable/Drawable;
    invoke-virtual {v0, v7}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 76
    if-eqz v2, :cond_0

    if-eqz v1, :cond_0

    .line 77
    invoke-virtual {v2, v6}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 78
    invoke-virtual {v2, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_0

    .line 55
    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_4
        :pswitch_0
        :pswitch_0
        :pswitch_2
        :pswitch_1
        :pswitch_3
    .end packed-switch
.end method

.method public setLabel()V
    .locals 5

    .prologue
    .line 85
    iget-object v3, p0, Lcom/nokia/homescreen/views/ContentItemView;->mContentView:Landroid/view/View;

    const v4, 0x7f080031

    invoke-virtual {v3, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 87
    .local v2, "view":Landroid/widget/TextView;
    if-eqz v2, :cond_1

    .line 88
    const/4 v1, 0x0

    .line 89
    .local v1, "nameToShow":Ljava/lang/String;
    const/4 v4, 0x4

    iget-object v3, p0, Lcom/nokia/homescreen/views/ContentItemView;->mData:Ljava/lang/Object;

    check-cast v3, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    iget v3, v3, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->type:I

    if-ne v4, v3, :cond_2

    .line 90
    iget-object v3, p0, Landroid/view/View;->mContext:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f0a0015

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 98
    :cond_0
    :goto_0
    if-eqz v1, :cond_1

    .line 99
    new-instance v0, Ljava/text/Bidi;

    const/4 v3, -0x2

    invoke-direct {v0, v1, v3}, Ljava/text/Bidi;-><init>(Ljava/lang/String;I)V

    .line 100
    .local v0, "bidi":Ljava/text/Bidi;
    invoke-virtual {v0}, Ljava/text/Bidi;->baseIsLeftToRight()Z

    move-result v3

    if-eqz v3, :cond_4

    sget-object v3, Landroid/text/TextUtils$TruncateAt;->MARQUEE:Landroid/text/TextUtils$TruncateAt;

    :goto_1
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 101
    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 104
    .end local v0    # "bidi":Ljava/text/Bidi;
    .end local v1    # "nameToShow":Ljava/lang/String;
    :cond_1
    return-void

    .line 91
    .restart local v1    # "nameToShow":Ljava/lang/String;
    :cond_2
    const/4 v4, 0x6

    iget-object v3, p0, Lcom/nokia/homescreen/views/ContentItemView;->mData:Ljava/lang/Object;

    check-cast v3, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    iget v3, v3, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->type:I

    if-eq v4, v3, :cond_0

    .line 92
    iget-object v3, p0, Lcom/nokia/homescreen/views/ContentItemView;->mData:Ljava/lang/Object;

    check-cast v3, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    iget-object v3, v3, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->overriding_name:Ljava/lang/String;

    if-eqz v3, :cond_3

    .line 93
    iget-object v3, p0, Lcom/nokia/homescreen/views/ContentItemView;->mData:Ljava/lang/Object;

    check-cast v3, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    iget-object v1, v3, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->overriding_name:Ljava/lang/String;

    goto :goto_0

    .line 94
    :cond_3
    iget-object v3, p0, Lcom/nokia/homescreen/views/ContentItemView;->mData:Ljava/lang/Object;

    check-cast v3, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    iget-object v3, v3, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->name:Ljava/lang/String;

    if-eqz v3, :cond_0

    .line 95
    iget-object v3, p0, Lcom/nokia/homescreen/views/ContentItemView;->mData:Ljava/lang/Object;

    check-cast v3, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    iget-object v1, v3, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->name:Ljava/lang/String;

    goto :goto_0

    .line 100
    .restart local v0    # "bidi":Ljava/text/Bidi;
    :cond_4
    sget-object v3, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    goto :goto_1
.end method
