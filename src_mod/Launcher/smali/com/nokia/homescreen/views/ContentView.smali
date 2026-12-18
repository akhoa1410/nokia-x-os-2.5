.class public Lcom/nokia/homescreen/views/ContentView;
.super Landroid/widget/RelativeLayout;
.source "ContentView.java"

# interfaces
.implements Lcom/nokia/homescreen/views/ContentItemView$OnActionListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/nokia/homescreen/views/ContentView$OnItemActionListener;
    }
.end annotation


# instance fields
.field protected mAdapter:Lcom/nokia/homescreen/apps_menu/AppsMenuAdapter;

.field protected mAssignedPos:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray",
            "<",
            "Landroid/graphics/Point;",
            ">;"
        }
    .end annotation
.end field

.field protected mCellSize:I

.field protected mColumns:I

.field protected mListener:Lcom/nokia/homescreen/views/ContentView$OnItemActionListener;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 3
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;

    .prologue
    const/4 v2, 0x0

    .line 48
    invoke-direct {p0, p1, p2}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 50
    invoke-static {p1}, Lcom/nokia/homescreen/apps_menu/HomeConfig;->getGridColumns(Landroid/content/Context;)I

    move-result v1

    iput v1, p0, Lcom/nokia/homescreen/views/ContentView;->mColumns:I

    .line 52
    sget-object v1, Lcom/nokia/homescreen/R$styleable;->ContentView:[I

    invoke-virtual {p1, p2, v1, v2, v2}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object v0

    .line 53
    .local v0, "styled":Landroid/content/res/TypedArray;
    invoke-virtual {v0, v2, v2}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v1

    if-eqz v1, :cond_0

    invoke-static {p1}, Lcom/nokia/homescreen/apps_menu/HomeConfig;->getTileCellSize(Landroid/content/Context;)I

    move-result v1

    :cond_0
    iput v1, p0, Lcom/nokia/homescreen/views/ContentView;->mCellSize:I

    .line 54
    invoke-virtual {v0}, Landroid/content/res/TypedArray;->recycle()V

    .line 56
    new-instance v1, Landroid/util/SparseArray;

    invoke-direct {v1}, Landroid/util/SparseArray;-><init>()V

    iput-object v1, p0, Lcom/nokia/homescreen/views/ContentView;->mAssignedPos:Landroid/util/SparseArray;

    .line 57
    return-void
.end method


# virtual methods
.method protected arrangeItems()V
    .locals 20

    .prologue
    .line 107
    invoke-virtual/range {p0 .. p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v12

    .line 108
    .local v12, "size":I
    move-object/from16 v0, p0

    iget v0, v0, Lcom/nokia/homescreen/views/ContentView;->mColumns:I

    move/from16 v16, v0

    move/from16 v0, v16

    new-array v3, v0, [I

    .line 110
    .local v3, "columns":[I
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/nokia/homescreen/views/ContentView;->mAssignedPos:Landroid/util/SparseArray;

    move-object/from16 v16, v0

    invoke-virtual/range {v16 .. v16}, Landroid/util/SparseArray;->clear()V

    .line 112
    const/4 v11, 0x0

    .local v11, "n":I
    :goto_0
    if-ge v11, v12, :cond_0

    .line 113
    move-object/from16 v0, p0

    invoke-virtual {v0, v11}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    .line 114
    .local v5, "item":Landroid/view/View;
    const/16 v16, 0x0

    const/16 v17, 0x0

    move/from16 v0, v16

    move/from16 v1, v17

    invoke-virtual {v5, v0, v1}, Landroid/view/View;->measure(II)V

    .line 116
    invoke-virtual {v5}, Landroid/view/View;->getMeasuredWidth()I

    move-result v13

    .line 117
    .local v13, "w":I
    invoke-virtual {v5}, Landroid/view/View;->getMeasuredHeight()I

    move-result v4

    .line 118
    .local v4, "h":I
    int-to-double v0, v13

    move-wide/from16 v16, v0

    move-object/from16 v0, p0

    iget v0, v0, Lcom/nokia/homescreen/views/ContentView;->mCellSize:I

    move/from16 v18, v0

    move/from16 v0, v18

    int-to-double v0, v0

    move-wide/from16 v18, v0

    div-double v16, v16, v18

    invoke-static/range {v16 .. v17}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v16

    move-wide/from16 v0, v16

    double-to-int v0, v0

    move/from16 v16, v0

    move-object/from16 v0, p0

    iget v0, v0, Lcom/nokia/homescreen/views/ContentView;->mColumns:I

    move/from16 v17, v0

    invoke-static/range {v16 .. v17}, Ljava/lang/Math;->min(II)I

    move-result v6

    .line 120
    .local v6, "len":I
    if-gtz v13, :cond_1

    .line 149
    .end local v4    # "h":I
    .end local v5    # "item":Landroid/view/View;
    .end local v6    # "len":I
    .end local v13    # "w":I
    :cond_0
    return-void

    .line 125
    .restart local v4    # "h":I
    .restart local v5    # "item":Landroid/view/View;
    .restart local v6    # "len":I
    .restart local v13    # "w":I
    :cond_1
    invoke-static {v3}, Lcom/nokia/homescreen/utils/Utils;->min([I)I

    move-result v7

    .line 126
    .local v7, "level_min":I
    const v16, 0x7fffffff

    move/from16 v0, v16

    invoke-static {v3, v7, v0}, Lcom/nokia/homescreen/utils/Utils;->replace([III)[I

    move-result-object v16

    invoke-static/range {v16 .. v16}, Lcom/nokia/homescreen/utils/Utils;->min([I)I

    move-result v8

    .line 128
    .local v8, "level_next":I
    const/4 v2, 0x0

    .local v2, "col":I
    :goto_1
    move-object/from16 v0, p0

    iget v0, v0, Lcom/nokia/homescreen/views/ContentView;->mColumns:I

    move/from16 v16, v0

    move/from16 v0, v16

    if-ge v2, v0, :cond_4

    .line 129
    aget v16, v3, v2

    move/from16 v0, v16

    if-ne v0, v7, :cond_3

    .line 130
    add-int v16, v2, v6

    move-object/from16 v0, p0

    iget v0, v0, Lcom/nokia/homescreen/views/ContentView;->mColumns:I

    move/from16 v17, v0

    move/from16 v0, v16

    move/from16 v1, v17

    if-gt v0, v1, :cond_2

    invoke-static {v3, v2, v6}, Lcom/nokia/homescreen/utils/Utils;->sum([III)I

    move-result v16

    mul-int v17, v6, v7

    move/from16 v0, v16

    move/from16 v1, v17

    if-ne v0, v1, :cond_2

    .line 131
    move-object/from16 v0, p0

    iget v0, v0, Lcom/nokia/homescreen/views/ContentView;->mCellSize:I

    move/from16 v16, v0

    mul-int v14, v2, v16

    .line 132
    .local v14, "x":I
    move v15, v7

    .line 134
    .local v15, "y":I
    invoke-virtual {v5}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v9

    check-cast v9, Landroid/widget/RelativeLayout$LayoutParams;

    .line 135
    .local v9, "lp":Landroid/widget/RelativeLayout$LayoutParams;
    const/16 v16, 0x0

    const/16 v17, 0x0

    move/from16 v0, v16

    move/from16 v1, v17

    invoke-virtual {v9, v14, v15, v0, v1}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    .line 137
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/nokia/homescreen/views/ContentView;->mAssignedPos:Landroid/util/SparseArray;

    move-object/from16 v16, v0

    invoke-virtual {v5}, Landroid/view/View;->getId()I

    move-result v17

    new-instance v18, Landroid/graphics/Point;

    move-object/from16 v0, v18

    invoke-direct {v0, v14, v15}, Landroid/graphics/Point;-><init>(II)V

    invoke-virtual/range {v16 .. v18}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 139
    const/4 v10, 0x0

    .local v10, "m":I
    :goto_2
    if-ge v10, v6, :cond_4

    .line 140
    add-int v16, v2, v10

    aget v17, v3, v16

    add-int v17, v17, v4

    aput v17, v3, v16

    .line 139
    add-int/lit8 v10, v10, 0x1

    goto :goto_2

    .line 144
    .end local v9    # "lp":Landroid/widget/RelativeLayout$LayoutParams;
    .end local v10    # "m":I
    .end local v14    # "x":I
    .end local v15    # "y":I
    :cond_2
    aput v8, v3, v2

    .line 128
    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 147
    :cond_4
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/nokia/homescreen/views/ContentView;->mAssignedPos:Landroid/util/SparseArray;

    move-object/from16 v16, v0

    invoke-virtual/range {v16 .. v16}, Landroid/util/SparseArray;->size()I

    move-result v16

    move/from16 v0, v16

    if-le v0, v11, :cond_1

    .line 112
    add-int/lit8 v11, v11, 0x1

    goto/16 :goto_0
.end method

.method public getColumns()I
    .locals 1

    .prologue
    iget v0, p0, Lcom/nokia/homescreen/views/ContentView;->mColumns:I

    return v0
.end method

.method public onAction(Landroid/view/View;I)V
    .locals 1
    .param p1, "view"    # Landroid/view/View;
    .param p2, "action"    # I

    .prologue
    .line 157
    iget-object v0, p0, Lcom/nokia/homescreen/views/ContentView;->mListener:Lcom/nokia/homescreen/views/ContentView$OnItemActionListener;

    if-eqz v0, :cond_0

    .line 158
    iget-object v0, p0, Lcom/nokia/homescreen/views/ContentView;->mListener:Lcom/nokia/homescreen/views/ContentView$OnItemActionListener;

    invoke-interface {v0, p1, p2}, Lcom/nokia/homescreen/views/ContentView$OnItemActionListener;->onItemAction(Landroid/view/View;I)V

    .line 160
    :cond_0
    return-void
.end method

.method public onMeasure(II)V
    .locals 2
    .param p1, "widthMeasure"    # I
    .param p2, "heightMeasure"    # I

    .prologue
    .line 98
    invoke-super {p0, p1, p2}, Landroid/widget/RelativeLayout;->onMeasure(II)V

    .line 100
    iget v0, p0, Lcom/nokia/homescreen/views/ContentView;->mCellSize:I

    if-nez v0, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v0

    if-lez v0, :cond_0

    .line 101
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v0

    iget v1, p0, Lcom/nokia/homescreen/views/ContentView;->mColumns:I

    div-int/2addr v0, v1

    iput v0, p0, Lcom/nokia/homescreen/views/ContentView;->mCellSize:I

    .line 102
    invoke-virtual {p0}, Lcom/nokia/homescreen/views/ContentView;->arrangeItems()V

    .line 104
    :cond_0
    return-void
.end method

.method public refresh()V
    .locals 12

    .prologue
    const/4 v11, -0x2

    const/4 v10, 0x0

    const/4 v9, 0x0

    .line 71
    invoke-virtual {p0}, Landroid/view/ViewGroup;->removeAllViews()V

    .line 73
    iget-object v7, p0, Lcom/nokia/homescreen/views/ContentView;->mAdapter:Lcom/nokia/homescreen/apps_menu/AppsMenuAdapter;

    invoke-virtual {v7}, Landroid/support/v4/widget/CursorAdapter;->getCount()I

    move-result v6

    .line 74
    .local v6, "size":I
    if-nez v6, :cond_1

    .line 75
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v7

    const-string v8, "layout_inflater"

    invoke-virtual {v7, v8}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/LayoutInflater;

    .line 76
    .local v0, "inflater":Landroid/view/LayoutInflater;
    const v7, 0x7f030010

    invoke-virtual {v0, v7, v10, v9}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v4

    .line 77
    .local v4, "msg":Landroid/view/View;
    invoke-virtual {p0, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 94
    .end local v0    # "inflater":Landroid/view/LayoutInflater;
    .end local v4    # "msg":Landroid/view/View;
    :cond_0
    return-void

    .line 80
    :cond_1
    const/4 v5, 0x0

    .local v5, "n":I
    :goto_0
    if-ge v5, v6, :cond_0

    .line 81
    iget-object v7, p0, Lcom/nokia/homescreen/views/ContentView;->mAdapter:Lcom/nokia/homescreen/apps_menu/AppsMenuAdapter;

    invoke-virtual {v7, v5, v10, v10}, Lcom/nokia/homescreen/apps_menu/AppsMenuAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;

    move-result-object v1

    .line 82
    .local v1, "item":Lcom/nokia/homescreen/views/ContentItemView;, "Lcom/nokia/homescreen/views/ContentItemView<*>;"
    new-instance v3, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v3, v11, v11}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    .line 84
    .local v3, "lp":Landroid/widget/RelativeLayout$LayoutParams;
    iget-object v7, p0, Lcom/nokia/homescreen/views/ContentView;->mAssignedPos:Landroid/util/SparseArray;

    if-eqz v7, :cond_2

    .line 85
    iget-object v7, p0, Lcom/nokia/homescreen/views/ContentView;->mAssignedPos:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/view/View;->getId()I

    move-result v8

    invoke-virtual {v7, v8}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/Point;

    .line 86
    .local v2, "loc":Landroid/graphics/Point;
    if-eqz v2, :cond_2

    .line 87
    iget v7, v2, Landroid/graphics/Point;->x:I

    iget v8, v2, Landroid/graphics/Point;->y:I

    invoke-virtual {v3, v7, v8, v9, v9}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    .line 90
    .end local v2    # "loc":Landroid/graphics/Point;
    :cond_2
    invoke-virtual {p0, v1, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 91
    invoke-virtual {v1, p0}, Lcom/nokia/homescreen/views/ContentItemView;->setActionListener(Lcom/nokia/homescreen/views/ContentItemView$OnActionListener;)V

    .line 80
    add-int/lit8 v5, v5, 0x1

    goto :goto_0
.end method

.method public setAdapter(Lcom/nokia/homescreen/apps_menu/AppsMenuAdapter;)V
    .locals 0
    .param p1, "adapter"    # Lcom/nokia/homescreen/apps_menu/AppsMenuAdapter;

    .prologue
    .line 60
    iput-object p1, p0, Lcom/nokia/homescreen/views/ContentView;->mAdapter:Lcom/nokia/homescreen/apps_menu/AppsMenuAdapter;

    .line 61
    return-void
.end method

.method public setOnItemActionListener(Lcom/nokia/homescreen/views/ContentView$OnItemActionListener;)V
    .locals 0
    .param p1, "listener"    # Lcom/nokia/homescreen/views/ContentView$OnItemActionListener;

    .prologue
    .line 152
    iput-object p1, p0, Lcom/nokia/homescreen/views/ContentView;->mListener:Lcom/nokia/homescreen/views/ContentView$OnItemActionListener;

    .line 153
    return-void
.end method
