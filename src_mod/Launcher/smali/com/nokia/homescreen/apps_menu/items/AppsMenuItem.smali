.class public abstract Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;
.super Lcom/nokia/homescreen/views/ContentItemView;
.source "AppsMenuItem.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem$MenuItemShadowBuilder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/nokia/homescreen/views/ContentItemView",
        "<",
        "Lcom/nokia/homescreen/apps_menu/items/ItemStructure;",
        ">;"
    }
.end annotation


# instance fields
.field private isCloseLongClick:Z

.field private isColorLongClick:Z

.field private isSizeLongClick:Z

.field protected mActiveItem:Z

.field protected mAdditionalPizelsWhenButtons:I

.field protected mAnimationDuration:I

.field protected mButtonBoxSizeLargeTile:I

.field protected mButtonBoxSizeSmallTile:I

.field protected mCellSize:I

.field protected mContentBoxSizeLargeTile:I

.field protected mContentBoxSizeSmallTile:I

.field protected mEditMode:Z

.field protected mEditModeDecrease:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 3
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    const/4 v1, 0x0

    .line 71
    invoke-direct {p0, p1}, Lcom/nokia/homescreen/views/ContentItemView;-><init>(Landroid/content/Context;)V

    .line 55
    iput-boolean v1, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->mEditMode:Z

    .line 56
    iput-boolean v1, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->mActiveItem:Z

    .line 66
    iput-boolean v1, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->isSizeLongClick:Z

    .line 67
    iput-boolean v1, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->isCloseLongClick:Z

    .line 68
    iput-boolean v1, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->isColorLongClick:Z

    .line 72
    iget-object v1, p0, Landroid/view/View;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 73
    .local v0, "res":Landroid/content/res/Resources;
    invoke-static {p1}, Lcom/nokia/homescreen/apps_menu/HomeConfig;->getTileCellSize(Landroid/content/Context;)I

    move-result v1

    iput v1, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->mCellSize:I

    .line 74
    const v1, 0x7f070020

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    iput v1, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->mAdditionalPizelsWhenButtons:I

    .line 75
    iget v1, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->mCellSize:I

    mul-int/lit8 v1, v1, 0x1

    iget v2, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->mAdditionalPizelsWhenButtons:I

    add-int/2addr v1, v2

    iput v1, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->mButtonBoxSizeSmallTile:I

    .line 76
    iget v1, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->mCellSize:I

    mul-int/lit8 v1, v1, 0x1

    invoke-static {p1}, Lcom/nokia/homescreen/apps_menu/HomeConfig;->getTileHalfGap(Landroid/content/Context;)I

    move-result v2

    mul-int/lit8 v2, v2, 0x2

    sub-int/2addr v1, v2

    iput v1, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->mContentBoxSizeSmallTile:I

    .line 77
    iget v1, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->mCellSize:I

    mul-int/lit8 v1, v1, 0x2

    iget v2, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->mAdditionalPizelsWhenButtons:I

    add-int/2addr v1, v2

    iput v1, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->mButtonBoxSizeLargeTile:I

    .line 78
    iget v1, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->mCellSize:I

    mul-int/lit8 v1, v1, 0x2

    invoke-static {p1}, Lcom/nokia/homescreen/apps_menu/HomeConfig;->getTileHalfGap(Landroid/content/Context;)I

    move-result v2

    mul-int/lit8 v2, v2, 0x2

    sub-int/2addr v1, v2

    iput v1, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->mContentBoxSizeLargeTile:I

    .line 79
    const/high16 v1, 0x7f060000

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v1

    iput v1, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->mAnimationDuration:I

    .line 80
    const v1, 0x7f070021

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    iput v1, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->mEditModeDecrease:I

    .line 81
    return-void
.end method

.method static synthetic access$000(Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;II)V
    .locals 0
    .param p0, "x0"    # Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;
    .param p1, "x1"    # I
    .param p2, "x2"    # I

    .prologue
    .line 51
    invoke-direct {p0, p1, p2}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->changeResourceSize(II)V

    return-void
.end method

.method static synthetic access$100(Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;I)Z
    .locals 1
    .param p0, "x0"    # Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;
    .param p1, "x1"    # I

    .prologue
    .line 51
    invoke-virtual {p0, p1}, Lcom/nokia/homescreen/views/ContentItemView;->onAction(I)Z

    move-result v0

    return v0
.end method

.method static synthetic access$1000(Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;)Ljava/lang/Object;
    .locals 1
    .param p0, "x0"    # Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;

    .prologue
    .line 51
    iget-object v0, p0, Lcom/nokia/homescreen/views/ContentItemView;->mData:Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic access$1100(Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;I)Z
    .locals 1
    .param p0, "x0"    # Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;
    .param p1, "x1"    # I

    .prologue
    .line 51
    invoke-virtual {p0, p1}, Lcom/nokia/homescreen/views/ContentItemView;->onAction(I)Z

    move-result v0

    return v0
.end method

.method static synthetic access$1202(Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;Z)Z
    .locals 0
    .param p0, "x0"    # Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;
    .param p1, "x1"    # Z

    .prologue
    .line 51
    iput-boolean p1, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->isColorLongClick:Z

    return p1
.end method

.method static synthetic access$1300(Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;I)Z
    .locals 1
    .param p0, "x0"    # Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;
    .param p1, "x1"    # I

    .prologue
    .line 51
    invoke-virtual {p0, p1}, Lcom/nokia/homescreen/views/ContentItemView;->onAction(I)Z

    move-result v0

    return v0
.end method

.method static synthetic access$202(Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;Z)Z
    .locals 0
    .param p0, "x0"    # Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;
    .param p1, "x1"    # Z

    .prologue
    .line 51
    iput-boolean p1, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->isCloseLongClick:Z

    return p1
.end method

.method static synthetic access$300(Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;)Z
    .locals 1
    .param p0, "x0"    # Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;

    .prologue
    .line 51
    invoke-direct {p0}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->isLongPress()Z

    move-result v0

    return v0
.end method

.method static synthetic access$400(Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;I)Z
    .locals 1
    .param p0, "x0"    # Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;
    .param p1, "x1"    # I

    .prologue
    .line 51
    invoke-virtual {p0, p1}, Lcom/nokia/homescreen/views/ContentItemView;->onAction(I)Z

    move-result v0

    return v0
.end method

.method static synthetic access$502(Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;Z)Z
    .locals 0
    .param p0, "x0"    # Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;
    .param p1, "x1"    # Z

    .prologue
    .line 51
    iput-boolean p1, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->isSizeLongClick:Z

    return p1
.end method

.method static synthetic access$600(Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;)Ljava/lang/Object;
    .locals 1
    .param p0, "x0"    # Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;

    .prologue
    .line 51
    iget-object v0, p0, Lcom/nokia/homescreen/views/ContentItemView;->mData:Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic access$700(Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;)Ljava/lang/Object;
    .locals 1
    .param p0, "x0"    # Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;

    .prologue
    .line 51
    iget-object v0, p0, Lcom/nokia/homescreen/views/ContentItemView;->mData:Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic access$800(Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;)Ljava/lang/Object;
    .locals 1
    .param p0, "x0"    # Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;

    .prologue
    .line 51
    iget-object v0, p0, Lcom/nokia/homescreen/views/ContentItemView;->mData:Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic access$900(Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;)Ljava/lang/Object;
    .locals 1
    .param p0, "x0"    # Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;

    .prologue
    .line 51
    iget-object v0, p0, Lcom/nokia/homescreen/views/ContentItemView;->mData:Ljava/lang/Object;

    return-object v0
.end method

.method private changeResourceSize(II)V
    .locals 2
    .param p1, "resourceId"    # I
    .param p2, "size"    # I

    .prologue
    .line 220
    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 221
    .local v1, "view":Landroid/view/View;
    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    .line 222
    .local v0, "lp":Landroid/widget/FrameLayout$LayoutParams;
    iput p2, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    iput p2, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 223
    invoke-virtual {v1}, Landroid/view/View;->requestLayout()V

    .line 224
    return-void
.end method

.method private isLongPress()Z
    .locals 1

    .prologue
    .line 324
    iget-boolean v0, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->isSizeLongClick:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->isCloseLongClick:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->isColorLongClick:Z

    if-eqz v0, :cond_1

    :cond_0
    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private removeSoundEffects()V
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 328
    const v1, 0x7f08003c

    invoke-virtual {p0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 329
    .local v0, "toolButton":Landroid/view/View;
    if-eqz v0, :cond_0

    .line 330
    invoke-virtual {v0, v2}, Landroid/view/View;->setSoundEffectsEnabled(Z)V

    .line 332
    :cond_0
    const v1, 0x7f08003a

    invoke-virtual {p0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 333
    if-eqz v0, :cond_1

    .line 334
    invoke-virtual {v0, v2}, Landroid/view/View;->setSoundEffectsEnabled(Z)V

    .line 336
    :cond_1
    const v1, 0x7f08003e

    invoke-virtual {p0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 337
    if-eqz v0, :cond_2

    .line 338
    invoke-virtual {v0, v2}, Landroid/view/View;->setSoundEffectsEnabled(Z)V

    .line 340
    :cond_2
    return-void
.end method

.method private setButtonClickHandlers()V
    .locals 2

    .prologue
    .line 343
    const v1, 0x7f08003c

    invoke-virtual {p0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 344
    .local v0, "button":Landroid/view/View;
    if-eqz v0, :cond_0

    .line 345
    new-instance v1, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem$5;

    invoke-direct {v1, p0}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem$5;-><init>(Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 355
    new-instance v1, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem$6;

    invoke-direct {v1, p0}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem$6;-><init>(Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 367
    new-instance v1, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem$7;

    invoke-direct {v1, p0}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem$7;-><init>(Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 378
    :cond_0
    const v1, 0x7f08003a

    invoke-virtual {p0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 379
    if-eqz v0, :cond_1

    .line 380
    new-instance v1, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem$8;

    invoke-direct {v1, p0}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem$8;-><init>(Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 390
    new-instance v1, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem$9;

    invoke-direct {v1, p0}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem$9;-><init>(Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 412
    new-instance v1, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem$10;

    invoke-direct {v1, p0}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem$10;-><init>(Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 422
    :cond_1
    const v1, 0x7f08003e

    invoke-virtual {p0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 423
    if-eqz v0, :cond_2

    .line 424
    new-instance v1, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem$11;

    invoke-direct {v1, p0}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem$11;-><init>(Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 434
    new-instance v1, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem$12;

    invoke-direct {v1, p0}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem$12;-><init>(Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 446
    new-instance v1, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem$13;

    invoke-direct {v1, p0}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem$13;-><init>(Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 456
    :cond_2
    return-void
.end method

.method private setButtonsVisibility(Z)V
    .locals 5
    .param p1, "visible"    # Z

    .prologue
    const v4, 0x7f08003e

    const v3, 0x7f08003a

    const/4 v2, 0x1

    const/4 v1, 0x0

    .line 136
    const v0, 0x7f08003c

    invoke-static {p0, v0, p1}, Lcom/nokia/homescreen/utils/Utils;->setVisibility(Landroid/view/View;IZ)V

    .line 137
    iget-object v0, p0, Lcom/nokia/homescreen/views/ContentItemView;->mData:Ljava/lang/Object;

    check-cast v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    iget v0, v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->type:I

    if-ne v0, v2, :cond_0

    iget-object v0, p0, Lcom/nokia/homescreen/views/ContentItemView;->mData:Ljava/lang/Object;

    check-cast v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    iget-boolean v0, v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->available:Z

    if-eqz v0, :cond_4

    .line 138
    :cond_0
    iget-object v0, p0, Lcom/nokia/homescreen/views/ContentItemView;->mData:Ljava/lang/Object;

    check-cast v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    iget v0, v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->type:I

    if-eq v0, v2, :cond_1

    iget-object v0, p0, Lcom/nokia/homescreen/views/ContentItemView;->mData:Ljava/lang/Object;

    check-cast v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    iget v0, v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->type:I

    const/4 v1, 0x5

    if-eq v0, v1, :cond_1

    iget-object v0, p0, Lcom/nokia/homescreen/views/ContentItemView;->mData:Ljava/lang/Object;

    check-cast v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    iget v0, v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->type:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_2

    :cond_1
    iget-object v0, p0, Lcom/nokia/homescreen/views/ContentItemView;->mData:Ljava/lang/Object;

    check-cast v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    iget v0, v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->parent:I

    if-nez v0, :cond_2

    .line 140
    invoke-static {p0, v3, p1}, Lcom/nokia/homescreen/utils/Utils;->setVisibility(Landroid/view/View;IZ)V

    .line 142
    :cond_2
    iget-object v0, p0, Lcom/nokia/homescreen/views/ContentItemView;->mData:Ljava/lang/Object;

    check-cast v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    invoke-virtual {v0}, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->hasColorButton()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 143
    invoke-static {p0, v4, p1}, Lcom/nokia/homescreen/utils/Utils;->setVisibility(Landroid/view/View;IZ)V

    .line 149
    :cond_3
    :goto_0
    return-void

    .line 146
    :cond_4
    invoke-static {p0, v3, v1}, Lcom/nokia/homescreen/utils/Utils;->setVisibility(Landroid/view/View;IZ)V

    .line 147
    invoke-static {p0, v4, v1}, Lcom/nokia/homescreen/utils/Utils;->setVisibility(Landroid/view/View;IZ)V

    goto :goto_0
.end method


# virtual methods
.method public activeItem(ZZ)V
    .locals 2
    .param p1, "bEnable"    # Z
    .param p2, "dragging"    # Z

    .prologue
    .line 152
    iget-boolean v0, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->mActiveItem:Z

    if-eq p1, v0, :cond_2

    .line 153
    if-eqz p1, :cond_0

    .line 154
    invoke-virtual {p0}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->setButtons()V

    .line 158
    :cond_0
    if-nez p2, :cond_1

    .line 159
    invoke-direct {p0, p1}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->setButtonsVisibility(Z)V

    .line 161
    :cond_1
    const v1, 0x7f080036

    if-nez p1, :cond_3

    const/4 v0, 0x1

    :goto_0
    invoke-static {p0, v1, v0}, Lcom/nokia/homescreen/utils/Utils;->setVisibility(Landroid/view/View;IZ)V

    .line 162
    iput-boolean p1, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->mActiveItem:Z

    .line 164
    :cond_2
    return-void

    .line 161
    :cond_3
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public adjustLayoutInEditMode()V
    .locals 15

    .prologue
    const v14, 0x7f080039

    .line 174
    iget-boolean v13, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->mEditMode:Z

    invoke-static {p0, v14, v13}, Lcom/nokia/homescreen/utils/Utils;->setVisibility(Landroid/view/View;IZ)V

    .line 175
    invoke-virtual {p0, v14}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    .line 176
    .local v0, "buttonBox":Landroid/widget/FrameLayout;
    const v13, 0x7f08002e

    invoke-virtual {p0, v13}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    .line 177
    .local v3, "contentBox":Landroid/view/View;
    iget v14, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->mCellSize:I

    iget-object v13, p0, Lcom/nokia/homescreen/views/ContentItemView;->mData:Ljava/lang/Object;

    check-cast v13, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    iget v13, v13, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->width:I

    mul-int v10, v14, v13

    .line 178
    .local v10, "contentBoxW":I
    iget v14, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->mCellSize:I

    iget-object v13, p0, Lcom/nokia/homescreen/views/ContentItemView;->mData:Ljava/lang/Object;

    check-cast v13, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    iget v13, v13, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->height:I

    mul-int v5, v14, v13

    .line 179
    .local v5, "contentBoxH":I
    const/4 v7, 0x0

    .line 180
    .local v7, "contentBoxLeft":I
    const/4 v9, 0x0

    .line 181
    .local v9, "contentBoxTop":I
    const/4 v8, 0x0

    .line 182
    .local v8, "contentBoxRight":I
    const/4 v4, 0x0

    .line 183
    .local v4, "contentBoxBottom":I
    const/4 v2, 0x0

    .line 184
    .local v2, "buttonBoxW":I
    const/4 v1, 0x0

    .line 185
    .local v1, "buttonBoxH":I
    iget-boolean v13, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->mEditMode:Z

    if-eqz v13, :cond_2

    iget-boolean v13, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->mActiveItem:Z

    if-nez v13, :cond_2

    .line 186
    iget v13, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->mEditModeDecrease:I

    div-int/lit8 v12, v13, 0x2

    .line 187
    .local v12, "marginInEditMode":I
    iget v13, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->mEditModeDecrease:I

    sub-int/2addr v10, v13

    .line 188
    iget v13, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->mEditModeDecrease:I

    sub-int/2addr v5, v13

    .line 189
    move v7, v12

    .line 190
    move v9, v12

    .line 191
    move v8, v12

    .line 192
    move v4, v12

    .line 193
    iget v14, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->mCellSize:I

    iget-object v13, p0, Lcom/nokia/homescreen/views/ContentItemView;->mData:Ljava/lang/Object;

    check-cast v13, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    iget v13, v13, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->width:I

    mul-int v2, v14, v13

    .line 194
    iget v14, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->mCellSize:I

    iget-object v13, p0, Lcom/nokia/homescreen/views/ContentItemView;->mData:Ljava/lang/Object;

    check-cast v13, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    iget v13, v13, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->height:I

    mul-int v1, v14, v13

    .line 201
    .end local v12    # "marginInEditMode":I
    :cond_0
    :goto_0
    new-instance v11, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v11, v2, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 202
    .local v11, "lp":Landroid/widget/FrameLayout$LayoutParams;
    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v6, v10, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 203
    .local v6, "contentBoxLP":Landroid/widget/FrameLayout$LayoutParams;
    iput v7, v6, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    .line 204
    iput v9, v6, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .line 205
    iput v8, v6, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    .line 206
    iput v4, v6, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    .line 207
    invoke-virtual {v3, v6}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 208
    if-eqz v0, :cond_1

    .line 209
    invoke-virtual {v0, v11}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 210
    invoke-virtual {v0}, Landroid/view/View;->requestLayout()V

    .line 212
    :cond_1
    invoke-virtual {v3}, Landroid/view/View;->requestLayout()V

    .line 213
    return-void

    .line 195
    .end local v6    # "contentBoxLP":Landroid/widget/FrameLayout$LayoutParams;
    .end local v11    # "lp":Landroid/widget/FrameLayout$LayoutParams;
    :cond_2
    iget-boolean v13, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->mEditMode:Z

    if-eqz v13, :cond_gap

    iget-boolean v13, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->mActiveItem:Z

    if-eqz v13, :cond_0

    .line 196
    iget v13, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->mAdditionalPizelsWhenButtons:I

    div-int/lit8 v7, v13, 0x2

    .line 197
    iget v13, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->mAdditionalPizelsWhenButtons:I

    div-int/lit8 v9, v13, 0x2

    .line 198
    iget v14, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->mCellSize:I

    iget-object v13, p0, Lcom/nokia/homescreen/views/ContentItemView;->mData:Ljava/lang/Object;

    check-cast v13, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    iget v13, v13, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->width:I

    mul-int/2addr v13, v14

    iget v14, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->mAdditionalPizelsWhenButtons:I

    add-int v2, v13, v14

    .line 199
    iget v14, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->mCellSize:I

    iget-object v13, p0, Lcom/nokia/homescreen/views/ContentItemView;->mData:Ljava/lang/Object;

    check-cast v13, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    iget v13, v13, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->height:I

    mul-int/2addr v13, v14

    iget v14, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->mAdditionalPizelsWhenButtons:I

    add-int v1, v13, v14

    goto :goto_0

    :cond_gap
    move-object/from16 v13, p0

    iget-object v13, v13, Landroid/view/View;->mContext:Landroid/content/Context;

    invoke-static {v13}, Lcom/nokia/homescreen/apps_menu/HomeConfig;->getTileHalfGap(Landroid/content/Context;)I

    move-result v13

    if-lez v13, :cond_0

    move v7, v13

    move v9, v13

    move v8, v13

    move v4, v13

    mul-int/lit8 v14, v13, 0x2

    sub-int/2addr v10, v14

    sub-int/2addr v5, v14

    goto :goto_0
.end method

.method public animateSizeChange(Z)V
    .locals 14
    .param p1, "enlarge"    # Z

    .prologue
    .line 236
    const/4 v5, 0x0

    .line 237
    .local v5, "iconTopMargin":Landroid/animation/ValueAnimator;
    const/4 v8, 0x0

    .line 238
    .local v8, "sizeButtonRotateAnim":Landroid/animation/ObjectAnimator;
    const v10, 0x7f08003b

    invoke-virtual {p0, v10}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v9

    .line 240
    .local v9, "sizeIcon":Landroid/view/View;
    const v10, 0x7f080031

    invoke-virtual {p0, v10}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/TextView;

    .line 241
    .local v6, "label":Landroid/widget/TextView;
    new-instance v7, Landroid/animation/AnimatorSet;

    invoke-direct {v7}, Landroid/animation/AnimatorSet;-><init>()V

    .line 242
    .local v7, "resizer":Landroid/animation/AnimatorSet;
    const v10, 0x7f080033

    invoke-virtual {p0, v10}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 243
    .local v2, "counterView":Landroid/view/View;
    const v10, 0x7f080030

    invoke-virtual {p0, v10}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/ImageView;

    .line 245
    .local v4, "icon":Landroid/widget/ImageView;
    const/16 v10, 0x8

    invoke-virtual {v6, v10}, Landroid/view/View;->setVisibility(I)V

    .line 246
    if-eqz p1, :cond_4

    .line 247
    if-eqz v9, :cond_0

    .line 248
    invoke-virtual {v9}, Landroid/view/View;->getRotation()F

    move-result v3

    .line 249
    .local v3, "currentRotation":F
    const-string v10, "rotation"

    const/4 v11, 0x2

    new-array v11, v11, [F

    const/4 v12, 0x0

    aput v3, v11, v12

    const/4 v12, 0x1

    const/high16 v13, 0x43340000    # 180.0f

    add-float/2addr v13, v3

    aput v13, v11, v12

    invoke-static {v9, v10, v11}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v8

    .line 251
    .end local v3    # "currentRotation":F
    :cond_0
    const/4 v10, 0x2

    new-array v10, v10, [I

    const/4 v11, 0x0

    iget v12, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->mContentBoxSizeSmallTile:I

    aput v12, v10, v11

    const/4 v11, 0x1

    iget v12, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->mContentBoxSizeLargeTile:I

    aput v12, v10, v11

    invoke-static {v10}, Landroid/animation/ValueAnimator;->ofInt([I)Landroid/animation/ValueAnimator;

    move-result-object v1

    .line 252
    .local v1, "contentBox":Landroid/animation/ValueAnimator;
    const/4 v10, 0x2

    new-array v10, v10, [I

    const/4 v11, 0x0

    iget v12, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->mButtonBoxSizeSmallTile:I

    aput v12, v10, v11

    const/4 v11, 0x1

    iget v12, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->mButtonBoxSizeLargeTile:I

    aput v12, v10, v11

    invoke-static {v10}, Landroid/animation/ValueAnimator;->ofInt([I)Landroid/animation/ValueAnimator;

    move-result-object v0

    .line 253
    .local v0, "buttonBox":Landroid/animation/ValueAnimator;
    if-eqz v4, :cond_1

    .line 254
    const/4 v10, 0x2

    new-array v10, v10, [I

    const/4 v11, 0x0

    const/4 v12, 0x1

    invoke-virtual {p0, v12}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->getIconTopMargin(Z)I

    move-result v12

    aput v12, v10, v11

    const/4 v11, 0x1

    const/4 v12, 0x0

    invoke-virtual {p0, v12}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->getIconTopMargin(Z)I

    move-result v12

    aput v12, v10, v11

    invoke-static {v10}, Landroid/animation/ValueAnimator;->ofInt([I)Landroid/animation/ValueAnimator;

    move-result-object v5

    .line 267
    :cond_1
    :goto_0
    iget v10, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->mAnimationDuration:I

    int-to-long v10, v10

    invoke-virtual {v1, v10, v11}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 268
    new-instance v10, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem$1;

    invoke-direct {v10, p0}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem$1;-><init>(Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;)V

    invoke-virtual {v1, v10}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 273
    iget v10, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->mAnimationDuration:I

    int-to-long v10, v10

    invoke-virtual {v0, v10, v11}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 274
    new-instance v10, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem$2;

    invoke-direct {v10, p0}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem$2;-><init>(Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;)V

    invoke-virtual {v0, v10}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 279
    invoke-virtual {v7, v1}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    move-result-object v10

    invoke-virtual {v10, v0}, Landroid/animation/AnimatorSet$Builder;->with(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    .line 280
    if-eqz v5, :cond_2

    .line 281
    invoke-virtual {v7, v1}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    move-result-object v10

    invoke-virtual {v10, v5}, Landroid/animation/AnimatorSet$Builder;->with(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    .line 282
    iget v10, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->mAnimationDuration:I

    int-to-long v10, v10

    invoke-virtual {v5, v10, v11}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 283
    new-instance v10, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem$3;

    invoke-direct {v10, p0}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem$3;-><init>(Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;)V

    invoke-virtual {v5, v10}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 293
    :cond_2
    if-eqz v8, :cond_3

    .line 294
    invoke-virtual {v7, v1}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    move-result-object v10

    invoke-virtual {v10, v8}, Landroid/animation/AnimatorSet$Builder;->with(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    .line 295
    iget v10, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->mAnimationDuration:I

    int-to-long v10, v10

    invoke-virtual {v8, v10, v11}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 297
    :cond_3
    new-instance v10, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem$4;

    invoke-direct {v10, p0}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem$4;-><init>(Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;)V

    invoke-virtual {v7, v10}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 313
    invoke-virtual {v7}, Landroid/animation/AnimatorSet;->start()V

    .line 314
    return-void

    .line 257
    .end local v0    # "buttonBox":Landroid/animation/ValueAnimator;
    .end local v1    # "contentBox":Landroid/animation/ValueAnimator;
    :cond_4
    if-eqz v9, :cond_5

    .line 258
    invoke-virtual {v9}, Landroid/view/View;->getRotation()F

    move-result v3

    .line 259
    .restart local v3    # "currentRotation":F
    const-string v10, "rotation"

    const/4 v11, 0x2

    new-array v11, v11, [F

    const/4 v12, 0x0

    aput v3, v11, v12

    const/4 v12, 0x1

    const/high16 v13, 0x43340000    # 180.0f

    sub-float v13, v3, v13

    aput v13, v11, v12

    invoke-static {v9, v10, v11}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v8

    .line 261
    .end local v3    # "currentRotation":F
    :cond_5
    const/4 v10, 0x2

    new-array v10, v10, [I

    const/4 v11, 0x0

    iget v12, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->mContentBoxSizeLargeTile:I

    aput v12, v10, v11

    const/4 v11, 0x1

    iget v12, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->mContentBoxSizeSmallTile:I

    aput v12, v10, v11

    invoke-static {v10}, Landroid/animation/ValueAnimator;->ofInt([I)Landroid/animation/ValueAnimator;

    move-result-object v1

    .line 262
    .restart local v1    # "contentBox":Landroid/animation/ValueAnimator;
    const/4 v10, 0x2

    new-array v10, v10, [I

    const/4 v11, 0x0

    iget v12, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->mButtonBoxSizeLargeTile:I

    aput v12, v10, v11

    const/4 v11, 0x1

    iget v12, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->mButtonBoxSizeSmallTile:I

    aput v12, v10, v11

    invoke-static {v10}, Landroid/animation/ValueAnimator;->ofInt([I)Landroid/animation/ValueAnimator;

    move-result-object v0

    .line 263
    .restart local v0    # "buttonBox":Landroid/animation/ValueAnimator;
    if-eqz v4, :cond_1

    .line 264
    const/4 v10, 0x2

    new-array v10, v10, [I

    const/4 v11, 0x0

    const/4 v12, 0x0

    invoke-virtual {p0, v12}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->getIconTopMargin(Z)I

    move-result v12

    aput v12, v10, v11

    const/4 v11, 0x1

    const/4 v12, 0x1

    invoke-virtual {p0, v12}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->getIconTopMargin(Z)I

    move-result v12

    aput v12, v10, v11

    invoke-static {v10}, Landroid/animation/ValueAnimator;->ofInt([I)Landroid/animation/ValueAnimator;

    move-result-object v5

    goto/16 :goto_0
.end method

.method public collapse()V
    .locals 0

    .prologue
    .line 320
    return-void
.end method

.method public dragEnded()V
    .locals 2

    .prologue
    .line 128
    const/4 v1, 0x1

    invoke-direct {p0, v1}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->setButtonsVisibility(Z)V

    .line 129
    const v1, 0x7f080034

    invoke-virtual {p0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 130
    .local v0, "selector":Landroid/view/View;
    if-eqz v0, :cond_0

    .line 131
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 133
    :cond_0
    return-void
.end method

.method public expand()V
    .locals 0

    .prologue
    .line 317
    return-void
.end method

.method public getIconTopMargin(Z)I
    .locals 1
    .param p1, "smallTile"    # Z

    .prologue
    .line 230
    const/4 v0, 0x0

    return v0
.end method

.method public getShadow(Landroid/graphics/Point;)Landroid/view/View$DragShadowBuilder;
    .locals 1
    .param p1, "touch"    # Landroid/graphics/Point;

    .prologue
    .line 124
    new-instance v0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem$MenuItemShadowBuilder;

    invoke-direct {v0, p0, p0, p1}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem$MenuItemShadowBuilder;-><init>(Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;Landroid/view/View;Landroid/graphics/Point;)V

    return-object v0
.end method

.method public initLayout()V
    .locals 0

    .prologue
    .line 227
    return-void
.end method

.method public isActive()Z
    .locals 1

    .prologue
    .line 216
    iget-boolean v0, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->mActiveItem:Z

    return v0
.end method

.method public setButtons()V
    .locals 2

    .prologue
    .line 459
    const v1, 0x7f080038

    invoke-virtual {p0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewStub;

    .line 460
    .local v0, "stub":Landroid/view/ViewStub;
    if-eqz v0, :cond_0

    .line 461
    invoke-virtual {v0}, Landroid/view/ViewStub;->inflate()Landroid/view/View;

    .line 463
    :cond_0
    invoke-direct {p0}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->setButtonClickHandlers()V

    .line 464
    invoke-direct {p0}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->removeSoundEffects()V

    .line 465
    return-void
.end method

.method public setEditMode(Z)V
    .locals 0
    .param p1, "bEnable"    # Z

    .prologue
    .line 167
    iput-boolean p1, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->mEditMode:Z

    .line 168
    return-void
.end method
