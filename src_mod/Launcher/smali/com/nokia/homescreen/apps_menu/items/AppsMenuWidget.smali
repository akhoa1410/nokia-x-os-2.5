.class public Lcom/nokia/homescreen/apps_menu/items/AppsMenuWidget;
.super Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;
.source "AppsMenuWidget.java"


# instance fields
.field private mCellSize:I

.field private mWidgetHostView:Lcom/nokia/homescreen/widgets/LauncherAppWidgetHostView;

.field private mWidgetMaxHeight:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    .line 42
    invoke-direct {p0, p1}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;-><init>(Landroid/content/Context;)V

    .line 43
    iget-object v1, p0, Landroid/view/View;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 44
    .local v0, "res":Landroid/content/res/Resources;
    invoke-static {p1}, Lcom/nokia/homescreen/apps_menu/HomeConfig;->getTileCellSize(Landroid/content/Context;)I

    move-result v1

    iput v1, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuWidget;->mCellSize:I

    .line 45
    const v1, 0x7f07004b

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    iput v1, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuWidget;->mWidgetMaxHeight:I

    .line 46
    return-void
.end method

.method private adjustLayoutInEditMode(III)V
    .locals 25
    .param p1, "width"    # I
    .param p2, "height"    # I
    .param p3, "cBoxH"    # I

    .prologue
    .line 224
    move-object/from16 v0, p0

    iget-object v0, v0, Landroid/view/View;->mContext:Landroid/content/Context;

    move-object/from16 v23, v0

    invoke-virtual/range {v23 .. v23}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v18

    .line 226
    .local v18, "res":Landroid/content/res/Resources;
    const v23, 0x7f080039

    move-object/from16 v0, p0

    iget-boolean v0, v0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->mEditMode:Z

    move/from16 v24, v0

    move-object/from16 v0, p0

    move/from16 v1, v23

    move/from16 v2, v24

    invoke-static {v0, v1, v2}, Lcom/nokia/homescreen/utils/Utils;->setVisibility(Landroid/view/View;IZ)V

    .line 227
    const v23, 0x7f080039

    move-object/from16 v0, p0

    move/from16 v1, v23

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/FrameLayout;

    .line 228
    .local v4, "buttonBox":Landroid/widget/FrameLayout;
    const v23, 0x7f080042

    move-object/from16 v0, p0

    move/from16 v1, v23

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v19

    check-cast v19, Landroid/widget/FrameLayout;

    .line 229
    .local v19, "widgetBox":Landroid/widget/FrameLayout;
    const v23, 0x7f08002e

    move-object/from16 v0, p0

    move/from16 v1, v23

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v7

    .line 230
    .local v7, "contentBox":Landroid/view/View;
    move/from16 v14, p1

    .line 231
    .local v14, "contentBoxW":I
    move/from16 v9, p3

    .line 232
    .local v9, "contentBoxH":I
    const/4 v11, 0x0

    .line 233
    .local v11, "contentBoxLeft":I
    const/4 v13, 0x0

    .line 234
    .local v13, "contentBoxTop":I
    const/4 v12, 0x0

    .line 235
    .local v12, "contentBoxRight":I
    const/4 v8, 0x0

    .line 236
    .local v8, "contentBoxBottom":I
    move/from16 v22, p1

    .line 237
    .local v22, "widgetBoxW":I
    move/from16 v20, p2

    .line 238
    .local v20, "widgetBoxH":I
    const/4 v6, 0x0

    .line 239
    .local v6, "buttonBoxW":I
    const/4 v5, 0x0

    .line 240
    .local v5, "buttonBoxH":I
    const v23, 0x7f070020

    move-object/from16 v0, v18

    move/from16 v1, v23

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v3

    .line 241
    .local v3, "activeItemAdditionalPizels":I
    move-object/from16 v0, p0

    iget-boolean v0, v0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->mEditMode:Z

    move/from16 v23, v0

    if-eqz v23, :cond_2

    move-object/from16 v0, p0

    iget-boolean v0, v0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->mActiveItem:Z

    move/from16 v23, v0

    if-nez v23, :cond_2

    .line 242
    const v23, 0x7f070021

    move-object/from16 v0, v18

    move/from16 v1, v23

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v15

    .line 243
    .local v15, "decrease":I
    div-int/lit8 v17, v15, 0x2

    .line 244
    .local v17, "marginInEditMode":I
    sub-int/2addr v14, v15

    .line 245
    sub-int/2addr v9, v15

    .line 246
    move/from16 v11, v17

    .line 247
    move/from16 v13, v17

    .line 248
    move/from16 v12, v17

    .line 249
    move/from16 v8, v17

    .line 250
    move/from16 v22, v14

    .line 251
    move/from16 v20, v9

    .line 252
    move/from16 v6, p1

    .line 253
    move/from16 v5, p2

    .line 262
    .end local v15    # "decrease":I
    .end local v17    # "marginInEditMode":I
    :cond_0
    :goto_0
    new-instance v16, Landroid/widget/FrameLayout$LayoutParams;

    move-object/from16 v0, v16

    invoke-direct {v0, v6, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 263
    .local v16, "lp":Landroid/widget/FrameLayout$LayoutParams;
    new-instance v10, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v10, v14, v9}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 264
    .local v10, "contentBoxLP":Landroid/widget/FrameLayout$LayoutParams;
    iput v11, v10, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    .line 265
    iput v13, v10, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .line 266
    iput v12, v10, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    .line 267
    iput v8, v10, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    .line 268
    invoke-virtual {v7, v10}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 269
    new-instance v21, Landroid/widget/FrameLayout$LayoutParams;

    move-object/from16 v0, v21

    move/from16 v1, v22

    move/from16 v2, v20

    invoke-direct {v0, v1, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 270
    .local v21, "widgetBoxLP":Landroid/widget/FrameLayout$LayoutParams;
    move-object/from16 v0, v19

    move-object/from16 v1, v21

    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 271
    if-eqz v4, :cond_1

    .line 272
    move-object/from16 v0, v16

    invoke-virtual {v4, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 273
    invoke-virtual {v4}, Landroid/view/View;->requestLayout()V

    .line 275
    :cond_1
    invoke-virtual {v7}, Landroid/view/View;->requestLayout()V

    .line 276
    invoke-virtual/range {v19 .. v19}, Landroid/view/View;->requestLayout()V

    .line 277
    return-void

    .line 254
    .end local v10    # "contentBoxLP":Landroid/widget/FrameLayout$LayoutParams;
    .end local v16    # "lp":Landroid/widget/FrameLayout$LayoutParams;
    .end local v21    # "widgetBoxLP":Landroid/widget/FrameLayout$LayoutParams;
    :cond_2
    move-object/from16 v0, p0

    iget-boolean v0, v0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->mEditMode:Z

    move/from16 v23, v0

    if-eqz v23, :cond_0

    move-object/from16 v0, p0

    iget-boolean v0, v0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->mActiveItem:Z

    move/from16 v23, v0

    if-eqz v23, :cond_0

    .line 255
    div-int/lit8 v11, v3, 0x2

    .line 256
    div-int/lit8 v13, v3, 0x2

    .line 257
    div-int/lit8 v12, v3, 0x2

    .line 258
    div-int/lit8 v8, v3, 0x2

    .line 259
    add-int v6, p1, v3

    .line 260
    add-int v5, p2, v3

    goto :goto_0
.end method

.method private setResizeFrame(Z)V
    .locals 3
    .param p1, "enabled"    # Z

    .prologue
    .line 165
    iget-object v1, p0, Lcom/nokia/homescreen/views/ContentItemView;->mContentView:Landroid/view/View;

    const v2, 0x7f080044

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 166
    .local v0, "frame":Landroid/view/View;
    if-eqz v0, :cond_0

    .line 167
    if-eqz p1, :cond_1

    .line 168
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 173
    :cond_0
    :goto_0
    return-void

    .line 170
    :cond_1
    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0
.end method


# virtual methods
.method public activeItem(ZZ)V
    .locals 11
    .param p1, "bEnable"    # Z
    .param p2, "dragging"    # Z

    .prologue
    const/16 v10, 0x8

    const/4 v9, 0x1

    const/4 v8, 0x0

    .line 177
    invoke-super {p0, p1, p2}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->activeItem(ZZ)V

    .line 178
    iget-object v6, p0, Landroid/view/View;->mContext:Landroid/content/Context;

    invoke-static {v6}, Landroid/appwidget/AppWidgetManager;->getInstance(Landroid/content/Context;)Landroid/appwidget/AppWidgetManager;

    move-result-object v4

    .line 179
    .local v4, "sys":Landroid/appwidget/AppWidgetManager;
    iget-object v6, p0, Lcom/nokia/homescreen/views/ContentItemView;->mData:Ljava/lang/Object;

    check-cast v6, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    iget v6, v6, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->widgetId:I

    invoke-virtual {v4, v6}, Landroid/appwidget/AppWidgetManager;->getAppWidgetInfo(I)Landroid/appwidget/AppWidgetProviderInfo;

    move-result-object v2

    .line 181
    .local v2, "provider":Landroid/appwidget/AppWidgetProviderInfo;
    iget-object v6, p0, Lcom/nokia/homescreen/views/ContentItemView;->mContentView:Landroid/view/View;

    const v7, 0x7f080045

    invoke-virtual {v6, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 182
    .local v1, "lButton":Landroid/view/View;
    iget-object v6, p0, Lcom/nokia/homescreen/views/ContentItemView;->mContentView:Landroid/view/View;

    const v7, 0x7f080047

    invoke-virtual {v6, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    .line 183
    .local v3, "rButton":Landroid/view/View;
    iget-object v6, p0, Lcom/nokia/homescreen/views/ContentItemView;->mContentView:Landroid/view/View;

    const v7, 0x7f080049

    invoke-virtual {v6, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    .line 184
    .local v5, "tButton":Landroid/view/View;
    iget-object v6, p0, Lcom/nokia/homescreen/views/ContentItemView;->mContentView:Landroid/view/View;

    const v7, 0x7f08004b

    invoke-virtual {v6, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 185
    .local v0, "bButton":Landroid/view/View;
    if-eqz v2, :cond_3

    if-eqz p1, :cond_3

    .line 187
    iget v6, v2, Landroid/appwidget/AppWidgetProviderInfo;->resizeMode:I

    if-ne v6, v9, :cond_1

    .line 188
    invoke-virtual {v1, v8}, Landroid/view/View;->setVisibility(I)V

    .line 189
    invoke-virtual {v3, v8}, Landroid/view/View;->setVisibility(I)V

    .line 190
    invoke-direct {p0, v9}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuWidget;->setResizeFrame(Z)V

    .line 220
    :cond_0
    :goto_0
    invoke-virtual {p0, v9, v8}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuWidget;->resizing(II)I

    .line 221
    return-void

    .line 192
    :cond_1
    iget v6, v2, Landroid/appwidget/AppWidgetProviderInfo;->resizeMode:I

    const/4 v7, 0x2

    if-ne v6, v7, :cond_2

    .line 193
    invoke-virtual {v5, v8}, Landroid/view/View;->setVisibility(I)V

    .line 194
    invoke-virtual {v0, v8}, Landroid/view/View;->setVisibility(I)V

    .line 195
    invoke-direct {p0, v9}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuWidget;->setResizeFrame(Z)V

    goto :goto_0

    .line 197
    :cond_2
    iget v6, v2, Landroid/appwidget/AppWidgetProviderInfo;->resizeMode:I

    const/4 v7, 0x3

    if-ne v6, v7, :cond_0

    .line 198
    invoke-virtual {v1, v8}, Landroid/view/View;->setVisibility(I)V

    .line 199
    invoke-virtual {v3, v8}, Landroid/view/View;->setVisibility(I)V

    .line 200
    invoke-virtual {v5, v8}, Landroid/view/View;->setVisibility(I)V

    .line 201
    invoke-virtual {v0, v8}, Landroid/view/View;->setVisibility(I)V

    .line 202
    invoke-direct {p0, v9}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuWidget;->setResizeFrame(Z)V

    goto :goto_0

    .line 205
    :cond_3
    if-eqz v1, :cond_4

    .line 206
    invoke-virtual {v1, v10}, Landroid/view/View;->setVisibility(I)V

    .line 208
    :cond_4
    if-eqz v3, :cond_5

    .line 209
    invoke-virtual {v3, v10}, Landroid/view/View;->setVisibility(I)V

    .line 211
    :cond_5
    if-eqz v5, :cond_6

    .line 212
    invoke-virtual {v5, v10}, Landroid/view/View;->setVisibility(I)V

    .line 214
    :cond_6
    if-eqz v0, :cond_7

    .line 215
    invoke-virtual {v0, v10}, Landroid/view/View;->setVisibility(I)V

    .line 217
    :cond_7
    invoke-direct {p0, v8}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuWidget;->setResizeFrame(Z)V

    .line 218
    invoke-virtual {p0}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuWidget;->updateWidgetSize()V

    goto :goto_0
.end method

.method public cancelLongTap()V
    .locals 1

    .prologue
    .line 281
    invoke-super {p0}, Lcom/nokia/homescreen/views/ContentItemView;->cancelLongTap()V

    .line 282
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuWidget;->mWidgetHostView:Lcom/nokia/homescreen/widgets/LauncherAppWidgetHostView;

    if-eqz v0, :cond_0

    .line 283
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuWidget;->mWidgetHostView:Lcom/nokia/homescreen/widgets/LauncherAppWidgetHostView;

    invoke-virtual {v0}, Lcom/nokia/homescreen/widgets/LauncherAppWidgetHostView;->cancelLongPress()V

    .line 285
    :cond_0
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
    const v1, 0x7f03001e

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

.method public dispatchDragEvent(Landroid/view/DragEvent;)Z
    .locals 1
    .param p1, "event"    # Landroid/view/DragEvent;

    .prologue
    .line 303
    const/4 v0, 0x0

    return v0
.end method

.method public getWidgetMaxHeightCells()I
    .locals 4

    .prologue
    .line 49
    iget v0, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuWidget;->mWidgetMaxHeight:I

    int-to-double v0, v0

    iget v2, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuWidget;->mCellSize:I

    int-to-double v2, v2

    div-double/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v0

    double-to-int v0, v0

    return v0
.end method

.method public initView()V
    .locals 9

    .prologue
    const/4 v8, -0x1

    .line 61
    iget-object v5, p0, Lcom/nokia/homescreen/views/ContentItemView;->mData:Ljava/lang/Object;

    check-cast v5, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    iget v5, v5, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->id:I

    invoke-virtual {p0, v5}, Landroid/view/View;->setId(I)V

    .line 63
    iget-object v5, p0, Lcom/nokia/homescreen/views/ContentItemView;->mData:Ljava/lang/Object;

    check-cast v5, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    iget-object v5, v5, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->source:Ljava/lang/String;

    if-eqz v5, :cond_0

    .line 64
    iget-object v6, p0, Landroid/view/View;->mContext:Landroid/content/Context;

    iget-object v5, p0, Lcom/nokia/homescreen/views/ContentItemView;->mData:Ljava/lang/Object;

    check-cast v5, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    iget v5, v5, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->widgetId:I

    invoke-static {v6, v5}, Lcom/nokia/homescreen/widgets/WidgetsManager;->getView(Landroid/content/Context;I)Lcom/nokia/homescreen/widgets/LauncherAppWidgetHostView;

    move-result-object v5

    iput-object v5, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuWidget;->mWidgetHostView:Lcom/nokia/homescreen/widgets/LauncherAppWidgetHostView;

    .line 66
    iget-object v5, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuWidget;->mWidgetHostView:Lcom/nokia/homescreen/widgets/LauncherAppWidgetHostView;

    if-eqz v5, :cond_0

    .line 67
    iget-object v5, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuWidget;->mWidgetHostView:Lcom/nokia/homescreen/widgets/LauncherAppWidgetHostView;

    invoke-virtual {v5, p0}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 68
    iget-object v5, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuWidget;->mWidgetHostView:Lcom/nokia/homescreen/widgets/LauncherAppWidgetHostView;

    invoke-virtual {v5, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 69
    iget-object v5, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuWidget;->mWidgetHostView:Lcom/nokia/homescreen/widgets/LauncherAppWidgetHostView;

    invoke-virtual {v5, p0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 70
    iget-object v5, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuWidget;->mWidgetHostView:Lcom/nokia/homescreen/widgets/LauncherAppWidgetHostView;

    invoke-virtual {v5, p0}, Lcom/nokia/homescreen/widgets/LauncherAppWidgetHostView;->setOnTouchIntercept(Lcom/nokia/homescreen/apps_menu/items/AppsMenuWidget;)V

    .line 72
    iget-object v5, p0, Landroid/view/View;->mContext:Landroid/content/Context;

    invoke-static {v5}, Lcom/nokia/homescreen/apps_menu/HomeConfig;->getTileHalfGap(Landroid/content/Context;)I

    move-result v1

    mul-int/lit8 v4, v1, 0x2

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    iget-object v5, p0, Lcom/nokia/homescreen/views/ContentItemView;->mData:Ljava/lang/Object;

    check-cast v5, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    iget v5, v5, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->width:I

    iget v6, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuWidget;->mCellSize:I

    mul-int/2addr v6, v5

    sub-int/2addr v6, v4

    iget-object v5, p0, Lcom/nokia/homescreen/views/ContentItemView;->mData:Ljava/lang/Object;

    check-cast v5, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    iget v5, v5, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->height:I

    iget v7, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuWidget;->mCellSize:I

    mul-int/2addr v5, v7

    sub-int/2addr v5, v4

    invoke-direct {v2, v6, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 73
    .local v2, "lp":Landroid/widget/FrameLayout$LayoutParams;
    if-lez v1, :cond_gap_w

    invoke-virtual {v2, v1, v1, v1, v1}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    :cond_gap_w
    iget-object v5, p0, Lcom/nokia/homescreen/views/ContentItemView;->mContentView:Landroid/view/View;

    const v6, 0x7f08002e

    invoke-virtual {v5, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    .line 74
    .local v0, "box":Landroid/widget/FrameLayout;
    invoke-virtual {v0, v2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 76
    iget-object v5, p0, Lcom/nokia/homescreen/views/ContentItemView;->mContentView:Landroid/view/View;

    const v6, 0x7f080042

    invoke-virtual {v5, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/FrameLayout;

    .line 77
    .local v3, "widgetBox":Landroid/widget/FrameLayout;
    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v4, v8, v8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v4}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 78
    invoke-virtual {v3}, Landroid/view/ViewGroup;->removeAllViews()V

    .line 80
    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v4, v8, v8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 81
    .local v4, "wlp":Landroid/widget/FrameLayout$LayoutParams;
    iget-object v5, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuWidget;->mWidgetHostView:Lcom/nokia/homescreen/widgets/LauncherAppWidgetHostView;

    invoke-virtual {v3, v5, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 82
    iget-object v5, p0, Lcom/nokia/homescreen/views/ContentItemView;->mContentView:Landroid/view/View;

    const v6, 0x7f080043

    invoke-virtual {v5, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 83
    .local v1, "info":Landroid/view/View;
    const/16 v5, 0x8

    invoke-virtual {v1, v5}, Landroid/view/View;->setVisibility(I)V

    .line 85
    iget-boolean v5, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->mEditMode:Z

    if-eqz v5, :cond_0

    .line 86
    const/4 v5, 0x1

    invoke-virtual {p0, v5}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuWidget;->setEditMode(Z)V

    .line 90
    .end local v0    # "box":Landroid/widget/FrameLayout;
    .end local v1    # "info":Landroid/view/View;
    .end local v2    # "lp":Landroid/widget/FrameLayout$LayoutParams;
    .end local v3    # "widgetBox":Landroid/widget/FrameLayout;
    .end local v4    # "wlp":Landroid/widget/FrameLayout$LayoutParams;
    :cond_0
    return-void
.end method

.method public resizing(II)I
    .locals 1
    .param p1, "direction"    # I
    .param p2, "delta"    # I

    .prologue
    .line 93
    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, v0}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuWidget;->resizing(III)I

    move-result v0

    return v0
.end method

.method public resizing(III)I
    .locals 11
    .param p1, "direction"    # I
    .param p2, "delta"    # I
    .param p3, "autoScrollChange"    # I

    .prologue
    .line 97
    move v6, p2

    .line 98
    .local v6, "realChange":I
    iget-object v9, p0, Lcom/nokia/homescreen/views/ContentItemView;->mData:Ljava/lang/Object;

    check-cast v9, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    iget v9, v9, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->width:I

    iget v10, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuWidget;->mCellSize:I

    mul-int v8, v9, v10

    .line 99
    .local v8, "width":I
    iget-object v9, p0, Lcom/nokia/homescreen/views/ContentItemView;->mData:Ljava/lang/Object;

    check-cast v9, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    iget v9, v9, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->height:I

    iget v10, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuWidget;->mCellSize:I

    mul-int v1, v9, v10

    .line 100
    .local v1, "height":I
    move v0, v1

    .line 101
    .local v0, "contentBoxH":I
    iget-object v9, p0, Landroid/view/View;->mContext:Landroid/content/Context;

    invoke-static {v9}, Landroid/appwidget/AppWidgetManager;->getInstance(Landroid/content/Context;)Landroid/appwidget/AppWidgetManager;

    move-result-object v7

    .line 102
    .local v7, "sys":Landroid/appwidget/AppWidgetManager;
    iget-object v9, p0, Lcom/nokia/homescreen/views/ContentItemView;->mData:Ljava/lang/Object;

    check-cast v9, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    iget v9, v9, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->widgetId:I

    invoke-virtual {v7, v9}, Landroid/appwidget/AppWidgetManager;->getAppWidgetInfo(I)Landroid/appwidget/AppWidgetProviderInfo;

    move-result-object v5

    .line 104
    .local v5, "provider":Landroid/appwidget/AppWidgetProviderInfo;
    if-eqz v5, :cond_3

    .line 105
    iget v9, v5, Landroid/appwidget/AppWidgetProviderInfo;->minResizeWidth:I

    iget v10, v5, Landroid/appwidget/AppWidgetProviderInfo;->minWidth:I

    invoke-static {v9, v10}, Ljava/lang/Math;->min(II)I

    move-result v4

    .line 106
    .local v4, "minWidth":I
    iget v9, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuWidget;->mCellSize:I

    mul-int/lit8 v9, v9, 0x4

    if-le v4, v9, :cond_0

    .line 107
    iget v9, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuWidget;->mCellSize:I

    mul-int/lit8 v4, v9, 0x4

    .line 109
    :cond_0
    iget v9, v5, Landroid/appwidget/AppWidgetProviderInfo;->minResizeHeight:I

    iget v10, v5, Landroid/appwidget/AppWidgetProviderInfo;->minHeight:I

    invoke-static {v9, v10}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 112
    .local v3, "minHeight":I
    add-int/lit8 v4, v4, -0x5

    .line 113
    add-int/lit8 v3, v3, -0x5

    .line 114
    const/4 v9, 0x1

    if-eq p1, v9, :cond_1

    const/4 v9, 0x2

    if-ne p1, v9, :cond_4

    .line 116
    :cond_1
    add-int/2addr v8, p2

    .line 117
    if-ge v8, v4, :cond_2

    .line 118
    add-int v9, p2, v4

    sub-int v6, v9, v8

    .line 119
    move v8, v4

    .line 121
    :cond_2
    iget v9, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuWidget;->mCellSize:I

    mul-int/lit8 v9, v9, 0x4

    if-lt v8, v9, :cond_3

    .line 122
    iget v9, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuWidget;->mCellSize:I

    mul-int/lit8 v9, v9, 0x4

    add-int/2addr v9, p2

    sub-int v6, v9, v8

    .line 123
    iget v9, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuWidget;->mCellSize:I

    mul-int/lit8 v8, v9, 0x4

    .line 151
    .end local v3    # "minHeight":I
    .end local v4    # "minWidth":I
    :cond_3
    :goto_0
    invoke-direct {p0, v8, v1, v0}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuWidget;->adjustLayoutInEditMode(III)V

    .line 152
    return v6

    .line 126
    .restart local v3    # "minHeight":I
    .restart local v4    # "minWidth":I
    :cond_4
    add-int/2addr v1, p2

    .line 127
    if-ge v1, v3, :cond_5

    .line 128
    add-int v9, p2, v3

    sub-int v6, v9, v1

    .line 129
    move v1, v3

    .line 131
    :cond_5
    iget v9, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuWidget;->mWidgetMaxHeight:I

    add-int/lit8 v2, v9, 0x5

    .line 132
    .local v2, "maxHToDrag":I
    if-le v1, v2, :cond_6

    .line 133
    add-int v9, p2, v2

    sub-int v6, v9, v1

    .line 134
    move v1, v2

    .line 136
    :cond_6
    const/4 v9, 0x3

    if-ne p1, v9, :cond_7

    .line 137
    move v0, v1

    goto :goto_0

    .line 139
    :cond_7
    if-lez p3, :cond_8

    .line 142
    add-int v0, v1, p3

    goto :goto_0

    .line 143
    :cond_8
    if-lez p2, :cond_3

    .line 144
    move v0, v1

    goto :goto_0
.end method

.method public setEditMode(Z)V
    .locals 4
    .param p1, "bEnable"    # Z

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 157
    iget-boolean v3, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->mEditMode:Z

    if-eq p1, v3, :cond_1

    move v0, v1

    .line 158
    .local v0, "changed":Z
    :goto_0
    invoke-super {p0, p1}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->setEditMode(Z)V

    .line 159
    if-eqz v0, :cond_0

    .line 160
    invoke-virtual {p0, v1, v2}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuWidget;->resizing(II)I

    .line 162
    :cond_0
    return-void

    .end local v0    # "changed":Z
    :cond_1
    move v0, v2

    .line 157
    goto :goto_0
.end method

.method public updateWidgetSize()V
    .locals 9

    .prologue
    .line 288
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuWidget;->mWidgetHostView:Lcom/nokia/homescreen/widgets/LauncherAppWidgetHostView;

    if-eqz v0, :cond_0

    .line 289
    iget-object v0, p0, Lcom/nokia/homescreen/views/ContentItemView;->mData:Ljava/lang/Object;

    check-cast v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    iget v0, v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->height:I

    iget v1, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuWidget;->mCellSize:I

    mul-int v7, v0, v1

    .line 290
    .local v7, "height":I
    iget-object v0, p0, Lcom/nokia/homescreen/views/ContentItemView;->mData:Ljava/lang/Object;

    check-cast v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    iget v0, v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->width:I

    iget v1, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuWidget;->mCellSize:I

    mul-int v8, v0, v1

    .line 293
    .local v8, "width":I
    iget-object v0, p0, Landroid/view/View;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v6, v0, Landroid/util/DisplayMetrics;->density:F

    .line 294
    .local v6, "density":F
    int-to-float v0, v8

    div-float/2addr v0, v6

    float-to-int v2, v0

    .line 295
    .local v2, "wDp":I
    int-to-float v0, v7

    div-float/2addr v0, v6

    float-to-int v3, v0

    .line 296
    .local v3, "hDp":I
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuWidget;->mWidgetHostView:Lcom/nokia/homescreen/widgets/LauncherAppWidgetHostView;

    const/4 v1, 0x0

    move v4, v2

    move v5, v3

    invoke-virtual/range {v0 .. v5}, Landroid/appwidget/AppWidgetHostView;->updateAppWidgetSize(Landroid/os/Bundle;IIII)V

    .line 298
    .end local v2    # "wDp":I
    .end local v3    # "hDp":I
    .end local v6    # "density":F
    .end local v7    # "height":I
    .end local v8    # "width":I
    :cond_0
    return-void
.end method
