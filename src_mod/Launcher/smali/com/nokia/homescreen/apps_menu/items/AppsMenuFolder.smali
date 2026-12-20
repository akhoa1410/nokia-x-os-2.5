.class public Lcom/nokia/homescreen/apps_menu/items/AppsMenuFolder;
.super Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;
.source "AppsMenuFolder.java"


# instance fields
.field private mCellWanted:I

.field private mColsWanted:I

.field private mMarginWanted:I

.field private mSubitems:I

.field private mThumbnailsWanted:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    .line 64
    invoke-direct {p0, p1}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;-><init>(Landroid/content/Context;)V

    .line 65
    return-void
.end method

.method private updateLayout()V
    .locals 24

    .prologue
    .line 152
    const v2, 0x7f08003b

    move-object/from16 v0, p0

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v19

    check-cast v19, Landroid/widget/ImageView;

    .line 154
    .local v19, "resizeBttn":Landroid/widget/ImageView;
    if-eqz v19, :cond_0

    .line 155
    const/4 v2, 0x0

    move-object/from16 v0, v19

    invoke-virtual {v0, v2}, Landroid/view/View;->setRotation(F)V

    .line 156
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/nokia/homescreen/views/ContentItemView;->mData:Ljava/lang/Object;

    check-cast v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    iget v2, v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->width:I

    const/4 v3, 0x2

    if-ne v2, v3, :cond_4

    .line 157
    const v2, 0x7f02004b

    move-object/from16 v0, v19

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 163
    :cond_0
    :goto_0
    const/16 v21, 0x0

    .line 164
    .local v21, "storage":Lcom/nokia/homescreen/apps_menu/AppsMenuContent;
    const/4 v11, 0x0

    .line 168
    .local v11, "content":Landroid/database/Cursor;
    :try_start_0
    move-object/from16 v0, p0

    iget-object v2, v0, Landroid/view/View;->mContext:Landroid/content/Context;

    invoke-static {v2}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->getInstance(Landroid/content/Context;)Lcom/nokia/homescreen/apps_menu/AppsMenuContent;

    move-result-object v21

    .line 170
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/nokia/homescreen/views/ContentItemView;->mData:Ljava/lang/Object;

    check-cast v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    iget v2, v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->id:I

    move-object/from16 v0, p0

    iget v3, v0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuFolder;->mThumbnailsWanted:I

    move-object/from16 v0, v21

    invoke-virtual {v0, v2, v3}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->getFolderItems(II)Landroid/database/Cursor;

    move-result-object v11

    .line 172
    if-eqz v11, :cond_9

    .line 173
    invoke-interface {v11}, Landroid/database/Cursor;->getCount()I

    move-result v2

    move-object/from16 v0, p0

    iput v2, v0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuFolder;->mSubitems:I

    .line 175
    move-object/from16 v0, p0

    iget v2, v0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuFolder;->mSubitems:I

    if-lez v2, :cond_8

    move-object/from16 v0, p0

    invoke-direct {v0, v11}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuFolder;->drawFolderThumbnails(Landroid/database/Cursor;)V

    .line 221
    :cond_8
    invoke-virtual/range {p0 .. p0}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->adjustLayoutInEditMode()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 228
    :cond_9
    if-eqz v11, :cond_6

    .line 229
    invoke-interface {v11}, Landroid/database/Cursor;->close()V

    goto :goto_3

    .line 159
    :cond_4
    const v2, 0x7f020048

    move-object/from16 v0, v19

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setImageResource(I)V

    goto/16 :goto_0

    .line 223
    :catch_0
    move-exception v12

    .line 224
    .local v12, "err":Ljava/lang/Exception;
    :try_start_2
    invoke-virtual {v12}, Ljava/lang/Throwable;->printStackTrace()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 228
    if-eqz v11, :cond_6

    .line 229
    invoke-interface {v11}, Landroid/database/Cursor;->close()V

    .line 232
    .end local v12    # "err":Ljava/lang/Exception;
    :cond_6
    :goto_3
    return-void

    .line 228
    :catchall_0
    move-exception v2

    if-eqz v11, :cond_a

    .line 229
    invoke-interface {v11}, Landroid/database/Cursor;->close()V

    :cond_a
    throw v2
.end method

.method private drawFolderThumbnails(Landroid/database/Cursor;)V
    .locals 15
    .param p1, "cursor"    # Landroid/database/Cursor;

    .prologue
    if-nez p1, :cond_cur_ok

    return-void

    :cond_cur_ok
    const v0, 0x7f080040

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    if-nez v0, :cond_iv_ok

    return-void

    :cond_iv_ok
    iget v1, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuFolder;->mCellWanted:I

    if-gtz v1, :cond_cell_ok

    return-void

    :cond_cell_ok
    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v1, v1, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v2

    if-nez v2, :cond_bmp_ok

    return-void

    :cond_bmp_ok
    new-instance v3, Landroid/graphics/Canvas;

    invoke-direct {v3, v2}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    new-instance v4, Landroid/graphics/Paint;

    const/4 v5, 0x3

    invoke-direct {v4, v5}, Landroid/graphics/Paint;-><init>(I)V

    iget v5, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuFolder;->mColsWanted:I

    if-gtz v5, :cond_cols_ok

    const/4 v5, 0x2

    :cond_cols_ok
    iget v6, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuFolder;->mThumbnailsWanted:I

    if-gtz v6, :cond_want_ok

    const/4 v6, 0x4

    :cond_want_ok
    # Save bitmap/container in high locals? Keep all inside v0..v14!
    # v0=container, v1=cell, v2=bitmap, v3=canvas, v4=paint, v5=cols, v6=wanted
    # Loop n in v7
    const/4 v7, 0x0

    :goto_slot
    if-ge v7, v6, :cond_draw_done

    move-object/from16 v8, p1

    invoke-interface {v8, v7}, Landroid/database/Cursor;->moveToPosition(I)Z

    move-result v9

    if-eqz v9, :cond_draw_done

    # Compute rows = (wanted + cols - 1) / cols, gap = 3px (crisp WP 8.1 thin divider)
    add-int v9, v6, v5

    add-int/lit8 v9, v9, -0x1

    div-int/2addr v9, v5

    if-gtz v9, :cond_rows_ok

    const/4 v9, 0x2

    :cond_rows_ok
    # slotBaseW = (cell - (cols - 1) * 3) / cols -> store in v10
    add-int/lit8 v10, v5, -0x1

    mul-int/lit8 v10, v10, 0x3

    sub-int v10, v1, v10

    div-int/2addr v10, v5

    # slotBaseH = (cell - (rows - 1) * 3) / rows -> store in v11
    add-int/lit8 v11, v9, -0x1

    mul-int/lit8 v11, v11, 0x3

    sub-int v11, v1, v11

    div-int/2addr v11, v9

    # col = n % cols -> v12, row = n / cols -> v13
    rem-int v12, v7, v5

    div-int v13, v7, v5

    # x = col * (slotBaseW + 3), w = (col == cols - 1) ? (cell - x) : slotBaseW
    add-int/lit8 v14, v10, 0x3

    mul-int/2addr v14, v12

    # Save rect in android.graphics.RectF? Better compute using Paint/drawRect directly with floats!
    # Check if last column -> store actual width in v10
    add-int/lit8 v8, v5, -0x1

    if-ne v12, v8, :cond_w_ok

    sub-int v10, v1, v14

    :cond_w_ok
    # y = row * (slotBaseH + 3) -> store in v12
    add-int/lit8 v8, v11, 0x3

    mul-int/2addr v8, v13

    move v12, v8

    # Check if last row -> store actual height in v11
    add-int/lit8 v8, v9, -0x1

    if-ne v13, v8, :cond_h_ok

    sub-int v11, v1, v12

    :cond_h_ok
    # Now: v14=x, v12=y, v10=w, v11=h; v13/v9/v8 are free!
    # Build RectF for tile background fill
    new-instance v8, Landroid/graphics/Rect;

    add-int v9, v14, v10

    add-int v13, v12, v11

    invoke-direct {v8, v14, v12, v9, v13}, Landroid/graphics/Rect;-><init>(IIII)V

    # Read tile color from cursor
    move-object/from16 v9, p1

    const-string v13, "color"

    invoke-static {v9, v13}, Lcom/nokia/homescreen/utils/CursorHelper;->getInt(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v13

    invoke-virtual {v4, v13}, Landroid/graphics/Paint;->setColor(I)V

    invoke-virtual {v3, v8, v4}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    # Read source & activity to draw crisp centered app icon
    move-object/from16 v9, p1

    const-string v13, "source"

    invoke-static {v9, v13}, Lcom/nokia/homescreen/utils/CursorHelper;->getString(Landroid/database/Cursor;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    move-object/from16 v13, p1

    const-string v8, "activity"

    invoke-static {v13, v8}, Lcom/nokia/homescreen/utils/CursorHelper;->getString(Landroid/database/Cursor;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    if-eqz v13, :cond_slot_next

    invoke-virtual {v13}, Ljava/lang/String;->length()I

    move-result v8

    if-lez v8, :cond_slot_next

    iget-object v8, p0, Landroid/view/View;->mContext:Landroid/content/Context;

    invoke-static {v8, v9, v13}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->getAppIconBitmap(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/graphics/drawable/BitmapDrawable;

    move-result-object v8

    if-eqz v8, :cond_slot_next

    invoke-virtual {v8}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v8

    if-eqz v8, :cond_slot_next

    # Compute crisp centered icon size = 60% of min(w, h)
    if-ge v10, v11, :cond_use_h

    move v9, v10

    goto :goto_sz

    :cond_use_h
    move v9, v11

    :goto_sz
    mul-int/lit8 v9, v9, 0x3

    div-int/lit8 v9, v9, 0x5

    const/16 v13, 0x8

    if-ge v9, v13, :cond_min_ok

    const/16 v9, 0x8

    :cond_min_ok
    # ix = x + (w - iconSize) / 2 -> v14, iy = y + (h - iconSize) / 2 -> v12
    sub-int v10, v10, v9

    div-int/lit8 v10, v10, 0x2

    add-int/2addr v14, v10

    sub-int v11, v11, v9

    div-int/lit8 v11, v11, 0x2

    add-int/2addr v12, v11

    new-instance v10, Landroid/graphics/Rect;

    add-int v11, v14, v9

    add-int v13, v12, v9

    invoke-direct {v10, v14, v12, v11, v13}, Landroid/graphics/Rect;-><init>(IIII)V

    const/4 v9, 0x0

    invoke-virtual {v3, v8, v9, v10, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    :cond_slot_next
    add-int/lit8 v7, v7, 0x1

    goto/16 :goto_slot

    :cond_draw_done
    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    return-void
.end method


# virtual methods
.method public activeItem(ZZ)V
    .locals 0
    .param p1, "bEnable"    # Z
    .param p2, "dragging"    # Z

    .prologue
    .line 128
    invoke-super {p0, p1, p2}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->activeItem(ZZ)V

    .line 129
    invoke-direct {p0}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuFolder;->updateLayout()V

    .line 130
    return-void
.end method

.method public animateSizeChange(Z)V
    .locals 2
    .param p1, "enlarge"    # Z

    .prologue
    .line 140
    invoke-virtual {p0}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuFolder;->initLayout()V

    .line 141
    const v1, 0x7f08003b

    invoke-virtual {p0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    .line 143
    .local v0, "resizeBttn":Landroid/widget/ImageView;
    if-eqz v0, :cond_0

    .line 145
    const/high16 v1, -0x3ccc0000    # -180.0f

    invoke-virtual {v0, v1}, Landroid/view/View;->setRotation(F)V

    .line 147
    :cond_0
    invoke-super {p0, p1}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->animateSizeChange(Z)V

    .line 148
    return-void
.end method

.method public collapse()V
    .locals 1

    .prologue
    .line 123
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuFolder;->animateSizeChange(Z)V

    .line 124
    return-void
.end method

.method public createView()V
    .locals 4

    .prologue
    .line 69
    iget-object v1, p0, Landroid/view/View;->mContext:Landroid/content/Context;

    const-string v2, "layout_inflater"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/LayoutInflater;

    .line 70
    .local v0, "inflater":Landroid/view/LayoutInflater;
    const v1, 0x7f03001b

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v1

    iput-object v1, p0, Lcom/nokia/homescreen/views/ContentItemView;->mContentView:Landroid/view/View;

    .line 72
    iget-object v1, p0, Lcom/nokia/homescreen/views/ContentItemView;->mContentView:Landroid/view/View;

    invoke-super {p0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 73
    return-void
.end method

.method public expand()V
    .locals 1

    .prologue
    .line 118
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuFolder;->animateSizeChange(Z)V

    .line 119
    return-void
.end method

.method public initLayout()V
    .locals 8

    .prologue
    const/4 v7, 0x2

    .line 83
    iget-object v5, p0, Landroid/view/View;->mContext:Landroid/content/Context;

    invoke-static {v5}, Lcom/nokia/homescreen/apps_menu/HomeConfig;->getTileCellSize(Landroid/content/Context;)I

    move-result v1

    .line 84
    .local v1, "cell":I
    iget-object v5, p0, Landroid/view/View;->mContext:Landroid/content/Context;

    invoke-static {v5}, Lcom/nokia/homescreen/apps_menu/HomeConfig;->getTileHalfGap(Landroid/content/Context;)I

    move-result v6

    mul-int/lit8 v5, v6, 0x2

    iget-object v0, p0, Lcom/nokia/homescreen/views/ContentItemView;->mData:Ljava/lang/Object;

    check-cast v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    iget v0, v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->width:I

    mul-int/2addr v0, v1

    sub-int/2addr v0, v5

    iput v0, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuFolder;->mCellWanted:I

    .line 85
    const v5, 0x7f08002e

    invoke-virtual {p0, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/FrameLayout;

    .line 86
    .local v2, "layout":Landroid/widget/FrameLayout;
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    iget v5, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuFolder;->mCellWanted:I

    iget v0, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuFolder;->mCellWanted:I

    invoke-direct {v3, v5, v0}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 87
    .local v3, "lp":Landroid/widget/FrameLayout$LayoutParams;
    if-lez v6, :cond_gap_f

    invoke-virtual {v3, v6, v6, v6, v6}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    :cond_gap_f
    invoke-virtual {v2, v3}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 89
    iget-object v5, p0, Lcom/nokia/homescreen/views/ContentItemView;->mContentView:Landroid/view/View;

    const v6, 0x7f080031

    invoke-virtual {v5, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    .line 90
    .local v4, "view":Landroid/widget/TextView;
    iget-object v5, p0, Lcom/nokia/homescreen/views/ContentItemView;->mData:Ljava/lang/Object;

    check-cast v5, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    iget v5, v5, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->width:I

    if-ne v5, v7, :cond_3

    .line 91
    const/4 v5, 0x3

    iput v5, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuFolder;->mColsWanted:I

    .line 92
    const/4 v5, 0x6

    iput v5, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuFolder;->mThumbnailsWanted:I

    .line 93
    const/4 v5, 0x0

    iput v5, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuFolder;->mMarginWanted:I

    iget-object v5, p0, Landroid/view/View;->mContext:Landroid/content/Context;

    invoke-static {v5}, Lcom/nokia/homescreen/apps_menu/HomeConfig;->getGridColumns(Landroid/content/Context;)I

    move-result v5

    const/4 v6, 0x6

    if-ne v5, v6, :cond_not6_f2

    const/16 v5, 0x8

    iput v5, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuFolder;->mMarginWanted:I

    :cond_not6_f2
    .line 94
    if-eqz v4, :cond_1

    .line 95
    iget-object v5, p0, Lcom/nokia/homescreen/views/ContentItemView;->mData:Ljava/lang/Object;

    check-cast v5, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    iget-object v5, v5, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->name:Ljava/lang/String;

    if-eqz v5, :cond_0

    .line 98
    new-instance v0, Ljava/text/Bidi;

    iget-object v5, p0, Lcom/nokia/homescreen/views/ContentItemView;->mData:Ljava/lang/Object;

    check-cast v5, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    iget-object v5, v5, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->name:Ljava/lang/String;

    const/4 v6, -0x2

    invoke-direct {v0, v5, v6}, Ljava/text/Bidi;-><init>(Ljava/lang/String;I)V

    .line 99
    .local v0, "bidi":Ljava/text/Bidi;
    invoke-virtual {v0}, Ljava/text/Bidi;->baseIsLeftToRight()Z

    move-result v5

    if-eqz v5, :cond_2

    sget-object v5, Landroid/text/TextUtils$TruncateAt;->MARQUEE:Landroid/text/TextUtils$TruncateAt;

    :goto_0
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 101
    .end local v0    # "bidi":Ljava/text/Bidi;
    :cond_0
    iget-object v5, p0, Lcom/nokia/homescreen/views/ContentItemView;->mData:Ljava/lang/Object;

    check-cast v5, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    iget-object v5, v5, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->name:Ljava/lang/String;

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 102
    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Landroid/view/View;->setVisibility(I)V

    iget-object v5, p0, Landroid/view/View;->mContext:Landroid/content/Context;

    invoke-static {v5}, Lcom/nokia/homescreen/apps_menu/HomeConfig;->getGridColumns(Landroid/content/Context;)I

    move-result v5

    const/4 v6, 0x6

    if-ne v5, v6, :cond_1

    const/4 v5, 0x0

    const/high16 v6, 0x41900000    # 18.0f

    invoke-virtual {v4, v5, v6}, Landroid/widget/TextView;->setTextSize(IF)V

    invoke-virtual {v4}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v5

    check-cast v5, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v6, 0x6c

    iput v6, v5, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    invoke-virtual {v4, v5}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 113
    :cond_1
    :goto_1
    invoke-direct {p0}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuFolder;->updateLayout()V

    .line 114
    return-void

    .line 99
    .restart local v0    # "bidi":Ljava/text/Bidi;
    :cond_2
    sget-object v5, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    goto :goto_0

    .line 106
    .end local v0    # "bidi":Ljava/text/Bidi;
    :cond_3
    iput v7, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuFolder;->mColsWanted:I

    .line 107
    const/4 v5, 0x4

    iput v5, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuFolder;->mThumbnailsWanted:I

    .line 108
    const/4 v5, 0x0

    iput v5, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuFolder;->mMarginWanted:I

    iget-object v5, p0, Landroid/view/View;->mContext:Landroid/content/Context;

    invoke-static {v5}, Lcom/nokia/homescreen/apps_menu/HomeConfig;->getGridColumns(Landroid/content/Context;)I

    move-result v5

    const/4 v6, 0x6

    if-ne v5, v6, :cond_not6_f1

    const/4 v5, 0x4

    iput v5, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuFolder;->mMarginWanted:I

    :cond_not6_f1

    .line 109
    if-eqz v4, :cond_1

    .line 110
    const/16 v5, 0x8

    invoke-virtual {v4, v5}, Landroid/view/View;->setVisibility(I)V

    goto :goto_1
.end method

.method public initView()V
    .locals 1

    .prologue
    .line 77
    iget-object v0, p0, Lcom/nokia/homescreen/views/ContentItemView;->mData:Ljava/lang/Object;

    check-cast v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    iget v0, v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->id:I

    invoke-virtual {p0, v0}, Landroid/view/View;->setId(I)V

    .line 78
    invoke-virtual {p0}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuFolder;->initLayout()V

    .line 79
    return-void
.end method

.method public setEditMode(Z)V
    .locals 0
    .param p1, "bEnable"    # Z

    .prologue
    .line 134
    invoke-super {p0, p1}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->setEditMode(Z)V

    .line 135
    invoke-direct {p0}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuFolder;->updateLayout()V

    .line 136
    return-void
.end method
