.class public Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcut;
.super Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;
.source "AppsMenuShortcut.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcut$1;,
        Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcut$AppIconLoader;,
        Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcut$IconViewHolder;
    }
.end annotation


# instance fields
.field protected mBadgeValue:Ljava/lang/String;

.field protected mCounter:I

.field protected mLabelString:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    const/4 v0, 0x0

    .line 49
    invoke-direct {p0, p1}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;-><init>(Landroid/content/Context;)V

    .line 45
    iput-object v0, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcut;->mLabelString:Ljava/lang/String;

    .line 46
    iput-object v0, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcut;->mBadgeValue:Ljava/lang/String;

    .line 50
    return-void
.end method

.method private setLabel(Z)V
    .locals 8
    .param p1, "smallTile"    # Z

    .prologue
    const/4 v7, 0x0

    const v6, 0x7f070030

    const/4 v5, 0x0

    .line 179
    iget-object v3, p0, Landroid/view/View;->mContext:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    .line 180
    .local v2, "res":Landroid/content/res/Resources;
    const v3, 0x7f080031

    invoke-virtual {p0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 181
    .local v0, "label":Landroid/widget/TextView;
    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Landroid/widget/RelativeLayout$LayoutParams;

    .line 183
    .local v1, "labelLP":Landroid/widget/RelativeLayout$LayoutParams;
    if-eqz p1, :cond_3

    iget-object v3, p0, Landroid/view/View;->mContext:Landroid/content/Context;

    invoke-static {v3}, Lcom/nokia/homescreen/apps_menu/HomeConfig;->getGridColumns(Landroid/content/Context;)I

    move-result v3

    const/4 v4, 0x6

    if-ne v3, v4, :cond_not6_s

    const/16 v3, 0x8

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    goto :goto_1

    :cond_not6_s
    .line 184
    iget-object v3, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcut;->mLabelString:Ljava/lang/String;

    if-eqz v3, :cond_2

    .line 186
    const/4 v3, 0x1

    iget-boolean v4, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->mEditMode:Z

    if-ne v3, v4, :cond_1

    iget-boolean v3, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->mActiveItem:Z

    if-nez v3, :cond_1

    .line 188
    const v3, 0x7f07002a

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v3

    iput v3, v1, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .line 192
    :goto_0
    const v3, 0x7f07002b

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v3

    iput v3, v1, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    .line 193
    const v3, 0x7f070025

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v3

    iput v3, v1, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 194
    invoke-virtual {v2, v6}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v0, v5, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 195
    invoke-virtual {v0, v7, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 196
    iget-object v3, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcut;->mBadgeValue:Ljava/lang/String;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 197
    iget-object v3, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcut;->mBadgeValue:Ljava/lang/String;

    invoke-virtual {p0, v0, v3}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcut;->setEllipsize(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 198
    invoke-virtual {v0, v5}, Landroid/view/View;->setVisibility(I)V

    .line 220
    :cond_0
    :goto_1
    invoke-virtual {v0}, Landroid/view/View;->requestLayout()V

    .line 221
    return-void

    .line 190
    :cond_1
    const v3, 0x7f070029

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v3

    iput v3, v1, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    goto :goto_0

    .line 200
    :cond_2
    const/16 v3, 0x8

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    goto :goto_1

    .line 203
    :cond_3
    const v3, 0x7f070027

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v3

    iput v3, v1, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 204
    const v3, 0x7f07002c

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v3

    iput v3, v1, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .line 205
    invoke-virtual {v2, v6}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v0, v5, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 206
    invoke-virtual {v0, v5}, Landroid/view/View;->setVisibility(I)V

    .line 207
    invoke-virtual {v0, v7, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    iget-object v3, p0, Landroid/view/View;->mContext:Landroid/content/Context;

    invoke-static {v3}, Lcom/nokia/homescreen/apps_menu/HomeConfig;->getGridColumns(Landroid/content/Context;)I

    move-result v3

    const/4 v4, 0x6

    if-ne v3, v4, :cond_not6_l

    const/16 v3, 0x84

    iput v3, v1, Landroid/view/ViewGroup$LayoutParams;->width:I

    const/16 v3, 0x6c

    iput v3, v1, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    const/high16 v3, 0x41900000    # 18.0f

    invoke-virtual {v0, v5, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    :cond_not6_l

    .line 209
    iget-object v3, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcut;->mLabelString:Ljava/lang/String;

    if-eqz v3, :cond_4

    .line 210
    iget-object v3, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcut;->mLabelString:Ljava/lang/String;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 211
    iget-object v3, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcut;->mLabelString:Ljava/lang/String;

    invoke-virtual {p0, v0, v3}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcut;->setEllipsize(Landroid/widget/TextView;Ljava/lang/String;)V

    goto :goto_1

    .line 212
    :cond_4
    iget-object v3, p0, Lcom/nokia/homescreen/views/ContentItemView;->mData:Ljava/lang/Object;

    check-cast v3, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    iget-object v3, v3, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->overriding_name:Ljava/lang/String;

    if-eqz v3, :cond_5

    .line 213
    iget-object v3, p0, Lcom/nokia/homescreen/views/ContentItemView;->mData:Ljava/lang/Object;

    check-cast v3, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    iget-object v3, v3, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->overriding_name:Ljava/lang/String;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 214
    iget-object v3, p0, Lcom/nokia/homescreen/views/ContentItemView;->mData:Ljava/lang/Object;

    check-cast v3, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    iget-object v3, v3, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->overriding_name:Ljava/lang/String;

    invoke-virtual {p0, v0, v3}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcut;->setEllipsize(Landroid/widget/TextView;Ljava/lang/String;)V

    goto :goto_1

    .line 215
    :cond_5
    iget-object v3, p0, Lcom/nokia/homescreen/views/ContentItemView;->mData:Ljava/lang/Object;

    check-cast v3, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    iget-object v3, v3, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->name:Ljava/lang/String;

    if-eqz v3, :cond_0

    .line 216
    iget-object v3, p0, Lcom/nokia/homescreen/views/ContentItemView;->mData:Ljava/lang/Object;

    check-cast v3, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    iget-object v3, v3, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->name:Ljava/lang/String;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 217
    iget-object v3, p0, Lcom/nokia/homescreen/views/ContentItemView;->mData:Ljava/lang/Object;

    check-cast v3, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    iget-object v3, v3, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->name:Ljava/lang/String;

    invoke-virtual {p0, v0, v3}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcut;->setEllipsize(Landroid/widget/TextView;Ljava/lang/String;)V

    goto :goto_1
.end method


# virtual methods
.method public activeItem(ZZ)V
    .locals 0
    .param p1, "bEnable"    # Z
    .param p2, "dragging"    # Z

    .prologue
    .line 135
    invoke-super {p0, p1, p2}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->activeItem(ZZ)V

    .line 136
    invoke-virtual {p0}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcut;->updateLayout()V

    .line 137
    invoke-virtual {p0}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->adjustLayoutInEditMode()V

    .line 138
    return-void
.end method

.method public appendCounterToLabel(I)V
    .locals 6
    .param p1, "counter"    # I

    .prologue
    .line 288
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v1

    const-string v2, "%d"

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v3, v4

    invoke-static {v1, v2, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcut;->mBadgeValue:Ljava/lang/String;

    .line 289
    new-instance v0, Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/nokia/homescreen/views/ContentItemView;->mData:Ljava/lang/Object;

    check-cast v1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    iget-object v1, v1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->name:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 290
    .local v0, "stringBuilder":Ljava/lang/StringBuilder;
    const-string v1, " ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 291
    iget-object v1, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcut;->mBadgeValue:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 292
    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 293
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcut;->setLabel(Ljava/lang/String;)V

    .line 294
    return-void
.end method

.method public appendCounterToLabel(Ljava/lang/String;)V
    .locals 3
    .param p1, "counter"    # Ljava/lang/String;

    .prologue
    .line 301
    iput-object p1, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcut;->mBadgeValue:Ljava/lang/String;

    .line 302
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/nokia/homescreen/views/ContentItemView;->mData:Ljava/lang/Object;

    check-cast v1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    iget-object v1, v1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->name:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 303
    .local v0, "str":Ljava/lang/String;
    invoke-virtual {p0, v0}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcut;->setLabel(Ljava/lang/String;)V

    .line 304
    return-void
.end method

.method public collapse()V
    .locals 1

    .prologue
    .line 86
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->animateSizeChange(Z)V

    .line 87
    return-void
.end method

.method public createView()V
    .locals 4

    .prologue
    .line 54
    iget-object v1, p0, Landroid/view/View;->mContext:Landroid/content/Context;

    const-string v2, "layout_inflater"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/LayoutInflater;

    .line 55
    .local v0, "inflater":Landroid/view/LayoutInflater;
    const v1, 0x7f030016

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v1

    iput-object v1, p0, Lcom/nokia/homescreen/views/ContentItemView;->mContentView:Landroid/view/View;

    .line 56
    iget-object v1, p0, Lcom/nokia/homescreen/views/ContentItemView;->mContentView:Landroid/view/View;

    invoke-super {p0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 57
    return-void
.end method

.method public expand()V
    .locals 1

    .prologue
    .line 81
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->animateSizeChange(Z)V

    .line 82
    return-void
.end method

.method public getIconTopMargin(Z)I
    .locals 3
    .param p1, "smallTile"    # Z

    .prologue
    .line 163
    iget-object v2, p0, Landroid/view/View;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    .line 165
    .local v1, "res":Landroid/content/res/Resources;
    if-eqz p1, :cond_1

    .line 166
    iget-object v2, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcut;->mLabelString:Ljava/lang/String;

    if-eqz v2, :cond_0

    .line 168
    const v2, 0x7f070024

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    .line 175
    .local v0, "margin":I
    :goto_0
    return v0

    .line 170
    .end local v0    # "margin":I
    :cond_0
    const v2, 0x7f070022

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    .restart local v0    # "margin":I
    goto :goto_0

    .line 173
    .end local v0    # "margin":I
    :cond_1
    const v2, 0x7f070023

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    .restart local v0    # "margin":I
    goto :goto_0
.end method

.method public initLayout()V
    .locals 6

    .prologue
    .line 71
    iget-object v3, p0, Landroid/view/View;->mContext:Landroid/content/Context;

    invoke-static {v3}, Lcom/nokia/homescreen/apps_menu/HomeConfig;->getTileCellSize(Landroid/content/Context;)I

    move-result v0

    .line 72
    .local v0, "cell":I
    iget-object v3, p0, Landroid/view/View;->mContext:Landroid/content/Context;

    invoke-static {v3}, Lcom/nokia/homescreen/apps_menu/HomeConfig;->getTileHalfGap(Landroid/content/Context;)I

    move-result v5

    mul-int/lit8 v4, v5, 0x2

    const v3, 0x7f08002e

    invoke-virtual {p0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/RelativeLayout;

    .line 73
    .local v1, "layout":Landroid/widget/RelativeLayout;
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    iget-object v3, p0, Lcom/nokia/homescreen/views/ContentItemView;->mData:Ljava/lang/Object;

    check-cast v3, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    iget v3, v3, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->width:I

    mul-int/2addr v3, v0

    sub-int/2addr v3, v4

    iget-object v4, p0, Lcom/nokia/homescreen/views/ContentItemView;->mData:Ljava/lang/Object;

    check-cast v4, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    iget v4, v4, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->height:I

    mul-int/2addr v4, v0

    mul-int/lit8 v0, v5, 0x2

    sub-int/2addr v4, v0

    invoke-direct {v2, v3, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 74
    .local v2, "lp":Landroid/widget/FrameLayout$LayoutParams;
    if-lez v5, :cond_gap_s

    invoke-virtual {v2, v5, v5, v5, v5}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    :cond_gap_s
    invoke-virtual {v1, v2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 75
    invoke-virtual {p0}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcut;->updateLayout()V

    .line 76
    invoke-virtual {p0}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcut;->setIcon()V

    .line 77
    return-void
.end method

.method public initView()V
    .locals 2

    .prologue
    .line 61
    iget-object v1, p0, Lcom/nokia/homescreen/views/ContentItemView;->mData:Ljava/lang/Object;

    check-cast v1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    iget v1, v1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->id:I

    invoke-virtual {p0, v1}, Landroid/view/View;->setId(I)V

    .line 63
    const v1, 0x7f08002e

    invoke-virtual {p0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    .line 64
    .local v0, "layout":Landroid/widget/RelativeLayout;
    iget-object v1, p0, Lcom/nokia/homescreen/views/ContentItemView;->mData:Ljava/lang/Object;

    check-cast v1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    iget v1, v1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->color:I

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 66
    invoke-virtual {p0}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcut;->initLayout()V

    .line 67
    return-void
.end method

.method public setCounter(I)V
    .locals 7
    .param p1, "counter"    # I

    .prologue
    const v6, 0x7f080033

    const/4 v2, 0x1

    const/4 v3, 0x0

    .line 122
    iput p1, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcut;->mCounter:I

    .line 123
    iget v1, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcut;->mCounter:I

    if-lez v1, :cond_0

    .line 124
    invoke-virtual {p0, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 125
    .local v0, "textView":Landroid/widget/TextView;
    if-eqz v0, :cond_0

    .line 126
    const-string v1, "%d"

    new-array v4, v2, [Ljava/lang/Object;

    iget v5, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcut;->mCounter:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v4, v3

    invoke-static {v1, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 129
    .end local v0    # "textView":Landroid/widget/TextView;
    :cond_0
    iget v1, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcut;->mCounter:I

    if-lez v1, :cond_1

    move v1, v2

    :goto_0
    invoke-static {p0, v6, v1}, Lcom/nokia/homescreen/utils/Utils;->setVisibility(Landroid/view/View;IZ)V

    .line 130
    const v1, 0x7f080030

    iget v4, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcut;->mCounter:I

    if-gtz v4, :cond_2

    :goto_1
    invoke-static {p0, v1, v2}, Lcom/nokia/homescreen/utils/Utils;->setVisibility(Landroid/view/View;IZ)V

    .line 131
    return-void

    :cond_1
    move v1, v3

    .line 129
    goto :goto_0

    :cond_2
    move v2, v3

    .line 130
    goto :goto_1
.end method

.method public setEditMode(Z)V
    .locals 2
    .param p1, "bEnable"    # Z

    .prologue
    .line 142
    iget-boolean v1, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->mEditMode:Z

    if-eq p1, v1, :cond_1

    const/4 v0, 0x1

    .line 143
    .local v0, "changed":Z
    :goto_0
    invoke-super {p0, p1}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->setEditMode(Z)V

    .line 144
    if-eqz v0, :cond_0

    .line 145
    invoke-virtual {p0}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcut;->updateLayout()V

    .line 146
    invoke-virtual {p0}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->adjustLayoutInEditMode()V

    .line 148
    :cond_0
    return-void

    .line 142
    .end local v0    # "changed":Z
    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method

.method protected setEllipsize(Landroid/widget/TextView;Ljava/lang/String;)V
    .locals 2
    .param p1, "view"    # Landroid/widget/TextView;
    .param p2, "text"    # Ljava/lang/String;

    .prologue
    .line 153
    if-nez p2, :cond_0

    .line 154
    sget-object v1, Landroid/text/TextUtils$TruncateAt;->MARQUEE:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 160
    :goto_0
    return-void

    .line 157
    :cond_0
    new-instance v0, Ljava/text/Bidi;

    const/4 v1, -0x2

    invoke-direct {v0, p2, v1}, Ljava/text/Bidi;-><init>(Ljava/lang/String;I)V

    .line 158
    .local v0, "bidi":Ljava/text/Bidi;
    invoke-virtual {v0}, Ljava/text/Bidi;->baseIsLeftToRight()Z

    move-result v1

    if-eqz v1, :cond_1

    sget-object v1, Landroid/text/TextUtils$TruncateAt;->MARQUEE:Landroid/text/TextUtils$TruncateAt;

    :goto_1
    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    goto :goto_0

    :cond_1
    sget-object v1, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    goto :goto_1
.end method

.method public setIcon()V
    .locals 6

    .prologue
    .line 105
    iget v3, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcut;->mCounter:I

    if-nez v3, :cond_0

    .line 106
    const/4 v0, 0x0

    .line 108
    .local v0, "icon":Landroid/widget/ImageView;
    iget-object v3, p0, Lcom/nokia/homescreen/views/ContentItemView;->mContentView:Landroid/view/View;

    const v4, 0x7f080030

    invoke-virtual {v3, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .end local v0    # "icon":Landroid/widget/ImageView;
    check-cast v0, Landroid/widget/ImageView;

    .line 109
    .restart local v0    # "icon":Landroid/widget/ImageView;
    if-eqz v0, :cond_0

    .line 110
    iget-object v3, p0, Lcom/nokia/homescreen/views/ContentItemView;->mData:Ljava/lang/Object;

    check-cast v3, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    iget-object v3, v3, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->name:Ljava/lang/String;

    invoke-virtual {v0, v3}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 111
    new-instance v1, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcut$IconViewHolder;

    const/4 v3, 0x0

    invoke-direct {v1, v3}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcut$IconViewHolder;-><init>(Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcut$1;)V

    .line 112
    .local v1, "iconHolder":Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcut$IconViewHolder;
    iput-object v0, v1, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcut$IconViewHolder;->heldIcon:Landroid/widget/ImageView;

    .line 113
    invoke-virtual {p0, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 115
    new-instance v2, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcut$AppIconLoader;

    iget-object v4, p0, Landroid/view/View;->mContext:Landroid/content/Context;

    iget-object v3, p0, Lcom/nokia/homescreen/views/ContentItemView;->mData:Ljava/lang/Object;

    check-cast v3, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    iget-object v5, v3, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->source:Ljava/lang/String;

    iget-object v3, p0, Lcom/nokia/homescreen/views/ContentItemView;->mData:Ljava/lang/Object;

    check-cast v3, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    iget-object v3, v3, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->activity:Ljava/lang/String;

    invoke-direct {v2, v4, v1, v5, v3}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcut$AppIconLoader;-><init>(Landroid/content/Context;Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcut$IconViewHolder;Ljava/lang/String;Ljava/lang/String;)V

    .line 116
    .local v2, "iconLoader":Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcut$AppIconLoader;
    const/4 v3, 0x0

    new-array v3, v3, [Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcut$IconViewHolder;

    invoke-virtual {v2, v3}, Landroid/os/AsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    .line 119
    .end local v0    # "icon":Landroid/widget/ImageView;
    .end local v1    # "iconHolder":Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcut$IconViewHolder;
    .end local v2    # "iconLoader":Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcut$AppIconLoader;
    :cond_0
    return-void
.end method

.method public setLabel(Ljava/lang/String;)V
    .locals 3
    .param p1, "tileLabel"    # Ljava/lang/String;

    .prologue
    .line 90
    iget-object v1, p0, Lcom/nokia/homescreen/views/ContentItemView;->mContentView:Landroid/view/View;

    const v2, 0x7f080031

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 91
    .local v0, "view":Landroid/widget/TextView;
    if-nez p1, :cond_1

    iget-object v1, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcut;->mLabelString:Ljava/lang/String;

    if-nez v1, :cond_1

    .line 102
    :cond_0
    :goto_0
    return-void

    .line 94
    :cond_1
    if-nez p1, :cond_2

    iget-object v1, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcut;->mLabelString:Ljava/lang/String;

    if-nez v1, :cond_4

    :cond_2
    iget-object v1, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcut;->mLabelString:Ljava/lang/String;

    if-nez v1, :cond_3

    if-nez p1, :cond_4

    :cond_3
    iget-object v1, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcut;->mLabelString:Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 97
    :cond_4
    iput-object p1, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcut;->mLabelString:Ljava/lang/String;

    .line 98
    if-eqz v0, :cond_0

    .line 99
    invoke-virtual {p0}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcut;->updateLayout()V

    goto :goto_0
.end method

.method protected updateLayout()V
    .locals 15

    .prologue
    const v14, 0x7f070003

    const/4 v13, 0x1

    const/4 v12, -0x2

    const/4 v11, 0x0

    const/4 v10, 0x0

    .line 224
    const v9, 0x7f080037

    invoke-virtual {p0, v9}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 225
    .local v0, "availableDim":Landroid/view/View;
    if-eqz v0, :cond_0

    .line 226
    iget-object v9, p0, Lcom/nokia/homescreen/views/ContentItemView;->mData:Ljava/lang/Object;

    check-cast v9, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    iget-boolean v9, v9, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->available:Z

    if-eqz v9, :cond_4

    .line 227
    const/16 v9, 0x8

    invoke-virtual {v0, v9}, Landroid/view/View;->setVisibility(I)V

    .line 232
    :cond_0
    :goto_0
    iget-object v9, p0, Landroid/view/View;->mContext:Landroid/content/Context;

    invoke-virtual {v9}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v8

    .line 233
    .local v8, "res":Landroid/content/res/Resources;
    const v9, 0x7f080033

    invoke-virtual {p0, v9}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    .line 234
    .local v3, "counterView":Landroid/widget/TextView;
    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroid/widget/RelativeLayout$LayoutParams;

    .line 236
    .local v2, "counterLP":Landroid/widget/RelativeLayout$LayoutParams;
    const v9, 0x7f080031

    invoke-virtual {p0, v9}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/TextView;

    .line 237
    .local v6, "label":Landroid/widget/TextView;
    invoke-virtual {v6}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v7

    check-cast v7, Landroid/widget/RelativeLayout$LayoutParams;

    .line 239
    .local v7, "labelLP":Landroid/widget/RelativeLayout$LayoutParams;
    const v9, 0x7f080030

    invoke-virtual {p0, v9}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/ImageView;

    .line 240
    .local v4, "icon":Landroid/widget/ImageView;
    invoke-virtual {v4}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v5

    check-cast v5, Landroid/widget/RelativeLayout$LayoutParams;

    .line 242
    .local v5, "iconLP":Landroid/widget/RelativeLayout$LayoutParams;
    const v9, 0x7f08003b

    invoke-virtual {p0, v9}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    .line 244
    .local v1, "buttonSize":Landroid/widget/ImageView;
    iget-object v9, p0, Lcom/nokia/homescreen/views/ContentItemView;->mData:Ljava/lang/Object;

    check-cast v9, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    iget v9, v9, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->width:I

    if-ne v9, v13, :cond_5

    .line 245
    const v9, 0x7f070065

    invoke-virtual {v8, v9}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v9

    iput v9, v2, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 246
    iput v12, v2, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 247
    const v9, 0x7f070064

    invoke-virtual {v8, v9}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v9

    iput v9, v2, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .line 248
    invoke-virtual {v8, v14}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v9

    invoke-virtual {v3, v10, v9}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 250
    if-eqz v1, :cond_1

    .line 251
    const v9, 0x7f020048

    invoke-virtual {v1, v9}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 252
    invoke-virtual {v1, v11}, Landroid/view/View;->setRotation(F)V

    .line 254
    :cond_1
    const v9, 0x7f070022

    invoke-virtual {v8, v9}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v9

    iput v9, v5, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .line 255
    invoke-direct {p0, v13}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcut;->setLabel(Z)V

    iget-object v9, p0, Landroid/view/View;->mContext:Landroid/content/Context;

    invoke-static {v9}, Lcom/nokia/homescreen/apps_menu/HomeConfig;->getGridColumns(Landroid/content/Context;)I

    move-result v9

    const/4 v12, 0x6

    if-ne v9, v12, :cond_not6_u1

    const/16 v9, 0x30

    iput v9, v5, Landroid/view/ViewGroup$LayoutParams;->width:I

    iput v9, v5, Landroid/view/ViewGroup$LayoutParams;->height:I

    const/16 v9, 0xc

    iput v9, v5, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    invoke-virtual {v4, v5}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/16 v9, 0x38

    iput v9, v2, Landroid/view/ViewGroup$LayoutParams;->width:I

    const/16 v9, 0xc

    iput v9, v2, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    const/high16 v9, 0x42180000    # 38.0f

    invoke-virtual {v3, v10, v9}, Landroid/widget/TextView;->setTextSize(IF)V

    goto :goto_1

    :cond_not6_u1
    .line 256
    iget-object v9, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcut;->mLabelString:Ljava/lang/String;

    if-eqz v9, :cond_2

    .line 258
    const v9, 0x7f070024

    invoke-virtual {v8, v9}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v9

    iput v9, v5, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .line 274
    :cond_2
    :goto_1
    invoke-virtual {v3, v2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 275
    invoke-virtual {v3}, Landroid/view/View;->requestLayout()V

    .line 276
    invoke-virtual {v6, v7}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 277
    invoke-virtual {v6}, Landroid/view/View;->requestLayout()V

    .line 278
    iget-boolean v9, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->mEditMode:Z

    if-eqz v9, :cond_3

    .line 279
    invoke-virtual {p0}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->adjustLayoutInEditMode()V

    .line 281
    :cond_3
    return-void

    .line 229
    .end local v1    # "buttonSize":Landroid/widget/ImageView;
    .end local v2    # "counterLP":Landroid/widget/RelativeLayout$LayoutParams;
    .end local v3    # "counterView":Landroid/widget/TextView;
    .end local v4    # "icon":Landroid/widget/ImageView;
    .end local v5    # "iconLP":Landroid/widget/RelativeLayout$LayoutParams;
    .end local v6    # "label":Landroid/widget/TextView;
    .end local v7    # "labelLP":Landroid/widget/RelativeLayout$LayoutParams;
    .end local v8    # "res":Landroid/content/res/Resources;
    :cond_4
    invoke-virtual {v0, v10}, Landroid/view/View;->setVisibility(I)V

    goto/16 :goto_0

    .line 261
    .restart local v1    # "buttonSize":Landroid/widget/ImageView;
    .restart local v2    # "counterLP":Landroid/widget/RelativeLayout$LayoutParams;
    .restart local v3    # "counterView":Landroid/widget/TextView;
    .restart local v4    # "icon":Landroid/widget/ImageView;
    .restart local v5    # "iconLP":Landroid/widget/RelativeLayout$LayoutParams;
    .restart local v6    # "label":Landroid/widget/TextView;
    .restart local v7    # "labelLP":Landroid/widget/RelativeLayout$LayoutParams;
    .restart local v8    # "res":Landroid/content/res/Resources;
    :cond_5
    const v9, 0x7f070068

    invoke-virtual {v8, v9}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v9

    iput v9, v2, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 262
    iput v12, v2, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 263
    const v9, 0x7f070067

    invoke-virtual {v8, v9}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v9

    iput v9, v2, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .line 264
    invoke-virtual {v8, v14}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v9

    invoke-virtual {v3, v10, v9}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 267
    if-eqz v1, :cond_6

    .line 268
    const v9, 0x7f02004b

    invoke-virtual {v1, v9}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 269
    invoke-virtual {v1, v11}, Landroid/view/View;->setRotation(F)V

    .line 271
    :cond_6
    const v9, 0x7f070023

    invoke-virtual {v8, v9}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v9

    iput v9, v5, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .line 272
    invoke-direct {p0, v10}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcut;->setLabel(Z)V

    iget-object v9, p0, Landroid/view/View;->mContext:Landroid/content/Context;

    invoke-static {v9}, Lcom/nokia/homescreen/apps_menu/HomeConfig;->getGridColumns(Landroid/content/Context;)I

    move-result v9

    const/4 v12, 0x6

    if-ne v9, v12, :cond_not6_u2

    const/16 v9, 0x1a

    iput v9, v5, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    invoke-virtual {v4, v5}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iput v9, v2, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    const/high16 v9, 0x42600000    # 56.0f

    invoke-virtual {v3, v10, v9}, Landroid/widget/TextView;->setTextSize(IF)V

    :cond_not6_u2
    goto :goto_1
.end method
