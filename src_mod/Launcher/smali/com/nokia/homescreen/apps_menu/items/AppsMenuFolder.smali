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

    .line 176
    const v2, 0x7f080040

    move-object/from16 v0, p0

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v10

    check-cast v10, Landroid/widget/ImageView;

    .line 178
    .local v10, "container":Landroid/widget/ImageView;
    new-instance v17, Landroid/graphics/Paint;

    invoke-direct/range {v17 .. v17}, Landroid/graphics/Paint;-><init>()V

    .line 179
    .local v17, "paint":Landroid/graphics/Paint;
    move-object/from16 v0, p0

    iget v2, v0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuFolder;->mCellWanted:I

    move-object/from16 v0, p0

    iget v3, v0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuFolder;->mCellWanted:I

    sget-object v4, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v2, v3, v4}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v15

    .line 180
    .local v15, "icons":Landroid/graphics/Bitmap;
    new-instance v1, Landroid/graphics/Canvas;

    invoke-direct {v1, v15}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 182
    .local v1, "canvas":Landroid/graphics/Canvas;
    const/16 v16, 0x0

    .local v16, "n":I
    :goto_1
    move-object/from16 v0, p0

    iget v2, v0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuFolder;->mThumbnailsWanted:I

    move/from16 v0, v16

    if-ge v0, v2, :cond_7

    .line 183
    const/4 v8, 0x0

    .line 184
    .local v8, "bmp":Landroid/graphics/Bitmap;
    const/16 v18, 0x0

    .line 185
    .local v18, "path":Ljava/lang/String;
    const/4 v7, 0x0

    .line 186
    .local v7, "activity":Ljava/lang/String;
    const/16 v20, 0x0

    .line 188
    .local v20, "slotFilled":Z
    move/from16 v0, v16

    invoke-interface {v11, v0}, Landroid/database/Cursor;->moveToPosition(I)Z

    .line 189
    const-string v2, "source"

    invoke-static {v11, v2}, Lcom/nokia/homescreen/utils/CursorHelper;->getString(Landroid/database/Cursor;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v18

    .line 190
    const-string v2, "activity"

    invoke-static {v11, v2}, Lcom/nokia/homescreen/utils/CursorHelper;->getString(Landroid/database/Cursor;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 191
    const-string v2, "color"

    invoke-static {v11, v2}, Lcom/nokia/homescreen/utils/CursorHelper;->getInt(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v14

    .line 194
    .local v14, "iconBgColor":I
    if-eqz v7, :cond_5

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v2

    if-eqz v2, :cond_5

    .line 195
    move-object/from16 v0, p0

    iget-object v2, v0, Landroid/view/View;->mContext:Landroid/content/Context;

    move-object/from16 v0, v18

    invoke-static {v2, v0, v7}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->getAppIconBitmap(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/graphics/drawable/BitmapDrawable;

    move-result-object v13

    .line 196
    .local v13, "icon":Landroid/graphics/drawable/BitmapDrawable;
    if-eqz v13, :cond_1

    .line 197
    invoke-virtual {v13}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v2

    const/16 v3, 0x24

    const/16 v4, 0x24

    const/4 v5, 0x0

    invoke-static {v2, v3, v4, v5}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object v8

    .line 198
    const/16 v20, 0x1

    .line 207
    .end local v13    # "icon":Landroid/graphics/drawable/BitmapDrawable;
    :cond_1
    :goto_2
    if-eqz v8, :cond_3

    .line 208
    move-object/from16 v0, p0

    iget v2, v0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuFolder;->mColsWanted:I

    rem-int v2, v16, v2

    mul-int/lit8 v2, v2, 0x30

    move-object/from16 v0, p0

    iget v3, v0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuFolder;->mMarginWanted:I

    add-int v22, v2, v3

    .line 209
    .local v22, "x":I
    move-object/from16 v0, p0

    iget v2, v0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuFolder;->mColsWanted:I

    div-int v2, v16, v2

    mul-int/lit8 v2, v2, 0x30

    move-object/from16 v0, p0

    iget v3, v0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuFolder;->mMarginWanted:I

    add-int v23, v2, v3

    .line 210
    .local v23, "y":I
    if-eqz v18, :cond_2

    if-eqz v7, :cond_2

    const/4 v2, 0x1

    move/from16 v0, v20

    if-ne v2, v0, :cond_2

    .line 211
    new-instance v6, Landroid/graphics/Paint;

    invoke-direct {v6}, Landroid/graphics/Paint;-><init>()V

    .line 213
    .local v6, "backPaint":Landroid/graphics/Paint;
    invoke-virtual {v6, v14}, Landroid/graphics/Paint;->setColor(I)V

    .line 214
    move/from16 v0, v22

    int-to-float v2, v0

    move/from16 v0, v23

    int-to-float v3, v0

    add-int/lit8 v4, v22, 0x24

    int-to-float v4, v4

    add-int/lit8 v5, v23, 0x24

    int-to-float v5, v5

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 216
    .end local v6    # "backPaint":Landroid/graphics/Paint;
    :cond_2
    move/from16 v0, v22

    int-to-float v2, v0

    move/from16 v0, v23

    int-to-float v3, v0

    move-object/from16 v0, v17

    invoke-virtual {v1, v8, v2, v3, v0}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 182
    .end local v22    # "x":I
    .end local v23    # "y":I
    :cond_3
    add-int/lit8 v16, v16, 0x1

    goto/16 :goto_1

    .line 159
    .end local v1    # "canvas":Landroid/graphics/Canvas;
    .end local v7    # "activity":Ljava/lang/String;
    .end local v8    # "bmp":Landroid/graphics/Bitmap;
    .end local v10    # "container":Landroid/widget/ImageView;
    .end local v11    # "content":Landroid/database/Cursor;
    .end local v14    # "iconBgColor":I
    .end local v15    # "icons":Landroid/graphics/Bitmap;
    .end local v16    # "n":I
    .end local v17    # "paint":Landroid/graphics/Paint;
    .end local v18    # "path":Ljava/lang/String;
    .end local v20    # "slotFilled":Z
    .end local v21    # "storage":Lcom/nokia/homescreen/apps_menu/AppsMenuContent;
    :cond_4
    const v2, 0x7f020048

    move-object/from16 v0, v19

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setImageResource(I)V

    goto/16 :goto_0

    .line 202
    .restart local v1    # "canvas":Landroid/graphics/Canvas;
    .restart local v7    # "activity":Ljava/lang/String;
    .restart local v8    # "bmp":Landroid/graphics/Bitmap;
    .restart local v10    # "container":Landroid/widget/ImageView;
    .restart local v11    # "content":Landroid/database/Cursor;
    .restart local v14    # "iconBgColor":I
    .restart local v15    # "icons":Landroid/graphics/Bitmap;
    .restart local v16    # "n":I
    .restart local v17    # "paint":Landroid/graphics/Paint;
    .restart local v18    # "path":Ljava/lang/String;
    .restart local v20    # "slotFilled":Z
    .restart local v21    # "storage":Lcom/nokia/homescreen/apps_menu/AppsMenuContent;
    :cond_5
    const/16 v2, 0x24

    const/16 v3, 0x24

    :try_start_1
    sget-object v4, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v2, v3, v4}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v8

    .line 203
    new-instance v9, Landroid/graphics/Canvas;

    invoke-direct {v9, v8}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 204
    .local v9, "cnv":Landroid/graphics/Canvas;
    move-object/from16 v0, p0

    iget-object v2, v0, Landroid/view/View;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f050018

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v2

    invoke-virtual {v9, v2}, Landroid/graphics/Canvas;->drawColor(I)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_2

    .line 223
    .end local v1    # "canvas":Landroid/graphics/Canvas;
    .end local v7    # "activity":Ljava/lang/String;
    .end local v8    # "bmp":Landroid/graphics/Bitmap;
    .end local v9    # "cnv":Landroid/graphics/Canvas;
    .end local v10    # "container":Landroid/widget/ImageView;
    .end local v14    # "iconBgColor":I
    .end local v15    # "icons":Landroid/graphics/Bitmap;
    .end local v16    # "n":I
    .end local v17    # "paint":Landroid/graphics/Paint;
    .end local v18    # "path":Ljava/lang/String;
    .end local v20    # "slotFilled":Z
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

    .line 219
    .restart local v1    # "canvas":Landroid/graphics/Canvas;
    .restart local v10    # "container":Landroid/widget/ImageView;
    .restart local v15    # "icons":Landroid/graphics/Bitmap;
    .restart local v16    # "n":I
    .restart local v17    # "paint":Landroid/graphics/Paint;
    :cond_7
    :try_start_3
    invoke-virtual {v10, v15}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 221
    .end local v1    # "canvas":Landroid/graphics/Canvas;
    .end local v10    # "container":Landroid/widget/ImageView;
    .end local v15    # "icons":Landroid/graphics/Bitmap;
    .end local v16    # "n":I
    .end local v17    # "paint":Landroid/graphics/Paint;
    :cond_8
    invoke-virtual/range {p0 .. p0}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->adjustLayoutInEditMode()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 228
    :cond_9
    if-eqz v11, :cond_6

    .line 229
    invoke-interface {v11}, Landroid/database/Cursor;->close()V

    goto :goto_3

    .line 228
    :catchall_0
    move-exception v2

    if-eqz v11, :cond_a

    .line 229
    invoke-interface {v11}, Landroid/database/Cursor;->close()V

    :cond_a
    throw v2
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
    const/16 v5, 0x33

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
    const/16 v5, 0xf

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
