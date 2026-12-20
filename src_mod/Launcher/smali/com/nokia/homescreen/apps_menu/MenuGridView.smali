.class public Lcom/nokia/homescreen/apps_menu/MenuGridView;
.super Lcom/nokia/homescreen/views/ContentView;
.source "MenuGridView.java"

# interfaces
.implements Landroid/view/View$OnDragListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;
    }
.end annotation


# instance fields
.field private activeItemIndex:I

.field private mAdditionWhenButtons:I

.field private final mAnimationHandler:Landroid/os/Handler;

.field private mAnimationTimer:Ljava/util/Timer;

.field private mDragCurrentX:I

.field private mDragCurrentY:I

.field private final mDragHandler:Landroid/os/Handler;

.field private mDragInPlacePos:Landroid/graphics/Point;

.field private mDragItem:Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

.field private mDragOffset:Landroid/graphics/Point;

.field private mDragTarget:Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;

.field private mDragTimer:Ljava/util/Timer;

.field private mFirstDragLocationGot:Z

.field private mFirstDraw:Z

.field private mMenuMargin:I

.field private mMenuWidth:I

.field private final mPreDrawListener:Landroid/view/ViewTreeObserver$OnPreDrawListener;

.field private mRows:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;",
            ">;"
        }
    .end annotation
.end field

.field private mScroll:Lcom/nokia/homescreen/views/CustomScrollView;

.field private mScrollActiveVisible:Z

.field private mShadow:Landroid/view/View$DragShadowBuilder;

.field private mStatusAreaHeight:I

.field private mTempRow:I

.field private mToBeFocused:Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

.field private mToBeFocusedAfterDrag:Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

.field private mToolBarHeight:I

.field private mTopMargin:I

.field private mUpdate:Z

.field private mWidgetResizeMoveDownAmount:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 6
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;

    .prologue
    const/4 v5, 0x1

    const/4 v3, 0x0

    const/4 v2, -0x1

    .line 94
    invoke-direct {p0, p1, p2}, Lcom/nokia/homescreen/views/ContentView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 70
    iput v2, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mDragCurrentX:I

    .line 71
    iput v2, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mDragCurrentY:I

    .line 72
    iput v2, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mTempRow:I

    .line 74
    iput v3, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mStatusAreaHeight:I

    .line 80
    iput-boolean v3, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mFirstDragLocationGot:Z

    .line 81
    iput v2, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->activeItemIndex:I

    .line 82
    new-instance v2, Landroid/graphics/Point;

    invoke-direct {v2}, Landroid/graphics/Point;-><init>()V

    iput-object v2, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mDragOffset:Landroid/graphics/Point;

    .line 83
    iput-boolean v3, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mScrollActiveVisible:Z

    .line 90
    iput-boolean v5, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mFirstDraw:Z

    .line 114
    new-instance v2, Lcom/nokia/homescreen/apps_menu/MenuGridView$1;

    invoke-direct {v2, p0}, Lcom/nokia/homescreen/apps_menu/MenuGridView$1;-><init>(Lcom/nokia/homescreen/apps_menu/MenuGridView;)V

    iput-object v2, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mPreDrawListener:Landroid/view/ViewTreeObserver$OnPreDrawListener;

    .line 666
    new-instance v2, Lcom/nokia/homescreen/apps_menu/MenuGridView$4;

    invoke-direct {v2, p0}, Lcom/nokia/homescreen/apps_menu/MenuGridView$4;-><init>(Lcom/nokia/homescreen/apps_menu/MenuGridView;)V

    iput-object v2, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mDragHandler:Landroid/os/Handler;

    .line 848
    new-instance v2, Lcom/nokia/homescreen/apps_menu/MenuGridView$6;

    invoke-direct {v2, p0}, Lcom/nokia/homescreen/apps_menu/MenuGridView$6;-><init>(Lcom/nokia/homescreen/apps_menu/MenuGridView;)V

    iput-object v2, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mAnimationHandler:Landroid/os/Handler;

    .line 95
    invoke-virtual {p0, p0}, Landroid/view/View;->setOnDragListener(Landroid/view/View$OnDragListener;)V

    .line 96
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mRows:Ljava/util/ArrayList;

    .line 98
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 99
    .local v0, "res":Landroid/content/res/Resources;
    const-string v2, "status_bar_height"

    const-string v3, "dimen"

    const-string v4, "android"

    invoke-virtual {v0, v2, v3, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 100
    .local v1, "resourceId":I
    if-lez v1, :cond_0

    .line 101
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    iput v2, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mStatusAreaHeight:I

    .line 103
    :cond_0
    const-string v2, "expandable_option_panel_toolbar_height"

    const-string v3, "dimen"

    const-string v4, "android"

    invoke-virtual {v0, v2, v3, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 104
    if-lez v1, :cond_1

    .line 105
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    iput v2, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mToolBarHeight:I

    .line 107
    :cond_1
    invoke-static {p1}, Lcom/nokia/homescreen/apps_menu/HomeConfig;->getGridMenuMargin(Landroid/content/Context;)I

    move-result v2

    iput v2, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mMenuMargin:I

    .line 108
    const v2, 0x7f070020

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    iput v2, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mAdditionWhenButtons:I

    .line 109
    const v2, 0x7f07001b

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    iput v2, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mMenuWidth:I

    .line 110
    const v2, 0x7f07000d

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    iput v2, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mTopMargin:I

    .line 111
    invoke-virtual {p0, v5}, Landroid/view/ViewGroup;->setChildrenDrawingOrderEnabled(Z)V

    .line 112
    return-void
.end method

.method static synthetic access$000(Lcom/nokia/homescreen/apps_menu/MenuGridView;)Z
    .locals 1
    .param p0, "x0"    # Lcom/nokia/homescreen/apps_menu/MenuGridView;

    .prologue
    .line 42
    iget-boolean v0, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mScrollActiveVisible:Z

    return v0
.end method

.method static synthetic access$100(Lcom/nokia/homescreen/apps_menu/MenuGridView;)I
    .locals 1
    .param p0, "x0"    # Lcom/nokia/homescreen/apps_menu/MenuGridView;

    .prologue
    .line 42
    iget v0, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->activeItemIndex:I

    return v0
.end method

.method static synthetic access$1400(Lcom/nokia/homescreen/apps_menu/MenuGridView;)Landroid/os/Handler;
    .locals 1
    .param p0, "x0"    # Lcom/nokia/homescreen/apps_menu/MenuGridView;

    .prologue
    .line 42
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mDragHandler:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$1502(Lcom/nokia/homescreen/apps_menu/MenuGridView;Landroid/graphics/Point;)Landroid/graphics/Point;
    .locals 0
    .param p0, "x0"    # Lcom/nokia/homescreen/apps_menu/MenuGridView;
    .param p1, "x1"    # Landroid/graphics/Point;

    .prologue
    .line 42
    iput-object p1, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mDragInPlacePos:Landroid/graphics/Point;

    return-object p1
.end method

.method static synthetic access$1600(Lcom/nokia/homescreen/apps_menu/MenuGridView;)I
    .locals 1
    .param p0, "x0"    # Lcom/nokia/homescreen/apps_menu/MenuGridView;

    .prologue
    .line 42
    iget v0, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mDragCurrentX:I

    return v0
.end method

.method static synthetic access$1700(Lcom/nokia/homescreen/apps_menu/MenuGridView;)I
    .locals 1
    .param p0, "x0"    # Lcom/nokia/homescreen/apps_menu/MenuGridView;

    .prologue
    .line 42
    iget v0, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mDragCurrentY:I

    return v0
.end method

.method static synthetic access$1800(Lcom/nokia/homescreen/apps_menu/MenuGridView;)Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    .locals 1
    .param p0, "x0"    # Lcom/nokia/homescreen/apps_menu/MenuGridView;

    .prologue
    .line 42
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mDragItem:Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    return-object v0
.end method

.method static synthetic access$1900(Lcom/nokia/homescreen/apps_menu/MenuGridView;)V
    .locals 0
    .param p0, "x0"    # Lcom/nokia/homescreen/apps_menu/MenuGridView;

    .prologue
    .line 42
    invoke-direct {p0}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->findDragTarget()V

    return-void
.end method

.method static synthetic access$200(Lcom/nokia/homescreen/apps_menu/MenuGridView;)I
    .locals 1
    .param p0, "x0"    # Lcom/nokia/homescreen/apps_menu/MenuGridView;

    .prologue
    .line 42
    iget v0, p0, Lcom/nokia/homescreen/views/ContentView;->mCellSize:I

    return v0
.end method

.method static synthetic access$2000(Lcom/nokia/homescreen/apps_menu/MenuGridView;)Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;
    .locals 1
    .param p0, "x0"    # Lcom/nokia/homescreen/apps_menu/MenuGridView;

    .prologue
    .line 42
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mDragTarget:Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;

    return-object v0
.end method

.method static synthetic access$2100(Lcom/nokia/homescreen/apps_menu/MenuGridView;Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;ZI)Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;
    .locals 1
    .param p0, "x0"    # Lcom/nokia/homescreen/apps_menu/MenuGridView;
    .param p1, "x1"    # Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;
    .param p2, "x2"    # Z
    .param p3, "x3"    # I

    .prologue
    .line 42
    invoke-direct {p0, p1, p2, p3}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->insertTempRow(Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;ZI)Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$2200(Lcom/nokia/homescreen/apps_menu/MenuGridView;Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;)V
    .locals 0
    .param p0, "x0"    # Lcom/nokia/homescreen/apps_menu/MenuGridView;
    .param p1, "x1"    # Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;

    .prologue
    .line 42
    invoke-direct {p0, p1}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->setDragTarget(Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;)V

    return-void
.end method

.method static synthetic access$2300(Lcom/nokia/homescreen/apps_menu/MenuGridView;)I
    .locals 1
    .param p0, "x0"    # Lcom/nokia/homescreen/apps_menu/MenuGridView;

    .prologue
    .line 42
    iget v0, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mTempRow:I

    return v0
.end method

.method static synthetic access$2302(Lcom/nokia/homescreen/apps_menu/MenuGridView;I)I
    .locals 0
    .param p0, "x0"    # Lcom/nokia/homescreen/apps_menu/MenuGridView;
    .param p1, "x1"    # I

    .prologue
    .line 42
    iput p1, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mTempRow:I

    return p1
.end method

.method static synthetic access$2400(Lcom/nokia/homescreen/apps_menu/MenuGridView;)Ljava/util/ArrayList;
    .locals 1
    .param p0, "x0"    # Lcom/nokia/homescreen/apps_menu/MenuGridView;

    .prologue
    .line 42
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mRows:Ljava/util/ArrayList;

    return-object v0
.end method

.method static synthetic access$2500(Lcom/nokia/homescreen/apps_menu/MenuGridView;)V
    .locals 0
    .param p0, "x0"    # Lcom/nokia/homescreen/apps_menu/MenuGridView;

    .prologue
    .line 42
    invoke-direct {p0}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->removeTempRow()V

    return-void
.end method

.method static synthetic access$2600(Lcom/nokia/homescreen/apps_menu/MenuGridView;Z)V
    .locals 0
    .param p0, "x0"    # Lcom/nokia/homescreen/apps_menu/MenuGridView;
    .param p1, "x1"    # Z

    .prologue
    .line 42
    invoke-direct {p0, p1}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->placeItems(Z)V

    return-void
.end method

.method static synthetic access$2700(Lcom/nokia/homescreen/apps_menu/MenuGridView;)Landroid/os/Handler;
    .locals 1
    .param p0, "x0"    # Lcom/nokia/homescreen/apps_menu/MenuGridView;

    .prologue
    .line 42
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mAnimationHandler:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$2800(Lcom/nokia/homescreen/apps_menu/MenuGridView;)Landroid/util/SparseArray;
    .locals 1
    .param p0, "x0"    # Lcom/nokia/homescreen/apps_menu/MenuGridView;

    .prologue
    .line 42
    iget-object v0, p0, Lcom/nokia/homescreen/views/ContentView;->mAssignedPos:Landroid/util/SparseArray;

    return-object v0
.end method

.method static synthetic access$2900(Lcom/nokia/homescreen/apps_menu/MenuGridView;)Ljava/util/Timer;
    .locals 1
    .param p0, "x0"    # Lcom/nokia/homescreen/apps_menu/MenuGridView;

    .prologue
    .line 42
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mAnimationTimer:Ljava/util/Timer;

    return-object v0
.end method

.method static synthetic access$2902(Lcom/nokia/homescreen/apps_menu/MenuGridView;Ljava/util/Timer;)Ljava/util/Timer;
    .locals 0
    .param p0, "x0"    # Lcom/nokia/homescreen/apps_menu/MenuGridView;
    .param p1, "x1"    # Ljava/util/Timer;

    .prologue
    .line 42
    iput-object p1, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mAnimationTimer:Ljava/util/Timer;

    return-object p1
.end method

.method static synthetic access$300(Lcom/nokia/homescreen/apps_menu/MenuGridView;)I
    .locals 1
    .param p0, "x0"    # Lcom/nokia/homescreen/apps_menu/MenuGridView;

    .prologue
    .line 42
    iget v0, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mAdditionWhenButtons:I

    return v0
.end method

.method static synthetic access$3000(Lcom/nokia/homescreen/apps_menu/MenuGridView;)I
    .locals 1
    .param p0, "x0"    # Lcom/nokia/homescreen/apps_menu/MenuGridView;

    .prologue
    .line 42
    iget v0, p0, Lcom/nokia/homescreen/views/ContentView;->mCellSize:I

    return v0
.end method

.method static synthetic access$3100(Lcom/nokia/homescreen/apps_menu/MenuGridView;)I
    .locals 1
    .param p0, "x0"    # Lcom/nokia/homescreen/apps_menu/MenuGridView;

    .prologue
    .line 42
    iget v0, p0, Lcom/nokia/homescreen/views/ContentView;->mCellSize:I

    return v0
.end method

.method static synthetic access$3202(Lcom/nokia/homescreen/apps_menu/MenuGridView;Z)Z
    .locals 0
    .param p0, "x0"    # Lcom/nokia/homescreen/apps_menu/MenuGridView;
    .param p1, "x1"    # Z

    .prologue
    .line 42
    iput-boolean p1, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mUpdate:Z

    return p1
.end method

.method static synthetic access$3300(Lcom/nokia/homescreen/apps_menu/MenuGridView;)I
    .locals 1
    .param p0, "x0"    # Lcom/nokia/homescreen/apps_menu/MenuGridView;

    .prologue
    .line 42
    iget v0, p0, Lcom/nokia/homescreen/views/ContentView;->mCellSize:I

    return v0
.end method

.method static synthetic access$3400(Lcom/nokia/homescreen/apps_menu/MenuGridView;)I
    .locals 1
    .param p0, "x0"    # Lcom/nokia/homescreen/apps_menu/MenuGridView;

    .prologue
    .line 42
    iget v0, p0, Lcom/nokia/homescreen/views/ContentView;->mCellSize:I

    return v0
.end method

.method static synthetic access$3500(Lcom/nokia/homescreen/apps_menu/MenuGridView;)Landroid/util/SparseArray;
    .locals 1
    .param p0, "x0"    # Lcom/nokia/homescreen/apps_menu/MenuGridView;

    .prologue
    .line 42
    iget-object v0, p0, Lcom/nokia/homescreen/views/ContentView;->mAssignedPos:Landroid/util/SparseArray;

    return-object v0
.end method

.method static synthetic access$3600(Lcom/nokia/homescreen/apps_menu/MenuGridView;)I
    .locals 1
    .param p0, "x0"    # Lcom/nokia/homescreen/apps_menu/MenuGridView;

    .prologue
    .line 42
    iget v0, p0, Lcom/nokia/homescreen/views/ContentView;->mCellSize:I

    return v0
.end method

.method static synthetic access$3700(Lcom/nokia/homescreen/apps_menu/MenuGridView;)I
    .locals 1
    .param p0, "x0"    # Lcom/nokia/homescreen/apps_menu/MenuGridView;

    .prologue
    .line 42
    iget v0, p0, Lcom/nokia/homescreen/views/ContentView;->mCellSize:I

    return v0
.end method

.method static synthetic access$3800(Lcom/nokia/homescreen/apps_menu/MenuGridView;)Landroid/util/SparseArray;
    .locals 1
    .param p0, "x0"    # Lcom/nokia/homescreen/apps_menu/MenuGridView;

    .prologue
    .line 42
    iget-object v0, p0, Lcom/nokia/homescreen/views/ContentView;->mAssignedPos:Landroid/util/SparseArray;

    return-object v0
.end method

.method static synthetic access$3900(Lcom/nokia/homescreen/apps_menu/MenuGridView;)I
    .locals 1
    .param p0, "x0"    # Lcom/nokia/homescreen/apps_menu/MenuGridView;

    .prologue
    .line 42
    iget v0, p0, Lcom/nokia/homescreen/views/ContentView;->mCellSize:I

    return v0
.end method

.method static synthetic access$400(Lcom/nokia/homescreen/apps_menu/MenuGridView;)I
    .locals 1
    .param p0, "x0"    # Lcom/nokia/homescreen/apps_menu/MenuGridView;

    .prologue
    .line 42
    iget v0, p0, Lcom/nokia/homescreen/views/ContentView;->mCellSize:I

    return v0
.end method

.method static synthetic access$4000(Lcom/nokia/homescreen/apps_menu/MenuGridView;)I
    .locals 1
    .param p0, "x0"    # Lcom/nokia/homescreen/apps_menu/MenuGridView;

    .prologue
    .line 42
    iget v0, p0, Lcom/nokia/homescreen/views/ContentView;->mCellSize:I

    return v0
.end method

.method static synthetic access$4100(Lcom/nokia/homescreen/apps_menu/MenuGridView;)I
    .locals 1
    .param p0, "x0"    # Lcom/nokia/homescreen/apps_menu/MenuGridView;

    .prologue
    .line 42
    iget v0, p0, Lcom/nokia/homescreen/views/ContentView;->mCellSize:I

    return v0
.end method

.method static synthetic access$4200(Lcom/nokia/homescreen/apps_menu/MenuGridView;)I
    .locals 1
    .param p0, "x0"    # Lcom/nokia/homescreen/apps_menu/MenuGridView;

    .prologue
    .line 42
    iget v0, p0, Lcom/nokia/homescreen/views/ContentView;->mCellSize:I

    return v0
.end method

.method static synthetic access$4300(Lcom/nokia/homescreen/apps_menu/MenuGridView;)I
    .locals 1
    .param p0, "x0"    # Lcom/nokia/homescreen/apps_menu/MenuGridView;

    .prologue
    .line 42
    iget v0, p0, Lcom/nokia/homescreen/views/ContentView;->mCellSize:I

    return v0
.end method

.method static synthetic access$4400(Lcom/nokia/homescreen/apps_menu/MenuGridView;)I
    .locals 1
    .param p0, "x0"    # Lcom/nokia/homescreen/apps_menu/MenuGridView;

    .prologue
    .line 42
    iget v0, p0, Lcom/nokia/homescreen/views/ContentView;->mCellSize:I

    return v0
.end method

.method static synthetic access$4500(Lcom/nokia/homescreen/apps_menu/MenuGridView;)I
    .locals 1
    .param p0, "x0"    # Lcom/nokia/homescreen/apps_menu/MenuGridView;

    .prologue
    .line 42
    iget v0, p0, Lcom/nokia/homescreen/views/ContentView;->mCellSize:I

    return v0
.end method

.method static synthetic access$4600(Lcom/nokia/homescreen/apps_menu/MenuGridView;)I
    .locals 1
    .param p0, "x0"    # Lcom/nokia/homescreen/apps_menu/MenuGridView;

    .prologue
    .line 42
    iget v0, p0, Lcom/nokia/homescreen/views/ContentView;->mCellSize:I

    return v0
.end method

.method static synthetic access$500(Lcom/nokia/homescreen/apps_menu/MenuGridView;)Lcom/nokia/homescreen/views/CustomScrollView;
    .locals 1
    .param p0, "x0"    # Lcom/nokia/homescreen/apps_menu/MenuGridView;

    .prologue
    .line 42
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mScroll:Lcom/nokia/homescreen/views/CustomScrollView;

    return-object v0
.end method

.method static synthetic access$600(Lcom/nokia/homescreen/apps_menu/MenuGridView;)Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    .locals 1
    .param p0, "x0"    # Lcom/nokia/homescreen/apps_menu/MenuGridView;

    .prologue
    .line 42
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mToBeFocused:Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    return-object v0
.end method

.method static synthetic access$602(Lcom/nokia/homescreen/apps_menu/MenuGridView;Lcom/nokia/homescreen/apps_menu/items/ItemStructure;)Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    .locals 0
    .param p0, "x0"    # Lcom/nokia/homescreen/apps_menu/MenuGridView;
    .param p1, "x1"    # Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    .prologue
    .line 42
    iput-object p1, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mToBeFocused:Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    return-object p1
.end method

.method static synthetic access$700(Lcom/nokia/homescreen/apps_menu/MenuGridView;)Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    .locals 1
    .param p0, "x0"    # Lcom/nokia/homescreen/apps_menu/MenuGridView;

    .prologue
    .line 42
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mToBeFocusedAfterDrag:Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    return-object v0
.end method

.method static synthetic access$702(Lcom/nokia/homescreen/apps_menu/MenuGridView;Lcom/nokia/homescreen/apps_menu/items/ItemStructure;)Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    .locals 0
    .param p0, "x0"    # Lcom/nokia/homescreen/apps_menu/MenuGridView;
    .param p1, "x1"    # Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    .prologue
    .line 42
    iput-object p1, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mToBeFocusedAfterDrag:Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    return-object p1
.end method

.method static synthetic access$800(Lcom/nokia/homescreen/apps_menu/MenuGridView;)I
    .locals 1
    .param p0, "x0"    # Lcom/nokia/homescreen/apps_menu/MenuGridView;

    .prologue
    .line 42
    iget v0, p0, Lcom/nokia/homescreen/views/ContentView;->mCellSize:I

    return v0
.end method

.method static synthetic access$900(Lcom/nokia/homescreen/apps_menu/MenuGridView;)I
    .locals 1
    .param p0, "x0"    # Lcom/nokia/homescreen/apps_menu/MenuGridView;

    .prologue
    .line 42
    iget v0, p0, Lcom/nokia/homescreen/views/ContentView;->mCellSize:I

    return v0
.end method

.method private arrangeItems(Z)V
    .locals 10
    .param p1, "animate"    # Z

    .prologue
    .line 708
    if-eqz p1, :cond_5

    .line 709
    iget-boolean v8, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mUpdate:Z

    if-eqz v8, :cond_4

    .line 710
    iget-object v8, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mAnimationTimer:Ljava/util/Timer;

    if-eqz v8, :cond_0

    .line 711
    iget-object v8, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mAnimationTimer:Ljava/util/Timer;

    invoke-virtual {v8}, Ljava/util/Timer;->cancel()V

    .line 712
    const/4 v8, 0x0

    iput-object v8, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mAnimationTimer:Ljava/util/Timer;

    .line 714
    :cond_0
    const/4 v5, 0x0

    .line 715
    .local v5, "offset":I
    iget-object v8, p0, Lcom/nokia/homescreen/views/ContentView;->mAssignedPos:Landroid/util/SparseArray;

    invoke-virtual {v8}, Landroid/util/SparseArray;->clear()V

    .line 717
    iget-object v8, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mRows:Ljava/util/ArrayList;

    invoke-virtual {v8}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    .local v2, "i$":Ljava/util/Iterator;
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;

    .line 718
    .local v6, "row":Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;
    invoke-virtual {v6}, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->removeEmptyRows()V

    .line 719
    invoke-virtual {v6, v5}, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->arrange(I)V

    .line 720
    invoke-virtual {v6}, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->getHeight()I

    move-result v8

    add-int/2addr v5, v8

    goto :goto_0

    .line 723
    .end local v6    # "row":Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;
    :cond_1
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v7

    .line 724
    .local v7, "size":I
    const/4 v4, 0x0

    .local v4, "n":I
    :goto_1
    if-ge v4, v7, :cond_3

    .line 725
    invoke-virtual {p0, v4}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;

    .line 726
    .local v3, "item":Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;
    if-eqz v3, :cond_2

    .line 727
    invoke-virtual {v3}, Lcom/nokia/homescreen/views/ContentItemView;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    .line 728
    .local v0, "data":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    iget-object v8, p0, Lcom/nokia/homescreen/views/ContentView;->mAssignedPos:Landroid/util/SparseArray;

    iget v9, v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->id:I

    invoke-virtual {v8, v9}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Point;

    .line 729
    .local v1, "dest":Landroid/graphics/Point;
    if-eqz v1, :cond_2

    .line 730
    invoke-direct {p0, v3}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->modifyIfActiveItem(Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;)V

    .line 731
    iget v8, v1, Landroid/graphics/Point;->x:I

    iget v9, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mMenuMargin:I

    add-int/2addr v8, v9

    iput v8, v1, Landroid/graphics/Point;->x:I

    .line 732
    iget v8, v1, Landroid/graphics/Point;->y:I

    iget v9, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mTopMargin:I

    add-int/2addr v8, v9

    iput v8, v1, Landroid/graphics/Point;->y:I

    .line 724
    .end local v0    # "data":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    .end local v1    # "dest":Landroid/graphics/Point;
    :cond_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 736
    .end local v3    # "item":Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;
    :cond_3
    invoke-virtual {p0}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->startAnimation()V

    .line 737
    const/4 v8, 0x0

    iput-boolean v8, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mUpdate:Z

    .line 742
    .end local v2    # "i$":Ljava/util/Iterator;
    .end local v4    # "n":I
    .end local v5    # "offset":I
    .end local v7    # "size":I
    :cond_4
    :goto_2
    return-void

    .line 740
    :cond_5
    const/4 v8, 0x1

    invoke-direct {p0, v8}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->placeItems(Z)V

    goto :goto_2
.end method

.method private autoScroll(I)Z
    .locals 8
    .param p1, "y"    # I

    .prologue
    const/4 v7, 0x1

    const/4 v6, 0x0

    .line 463
    const/4 v2, 0x0

    .line 464
    .local v2, "retVal":Z
    iget-object v3, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mScroll:Lcom/nokia/homescreen/views/CustomScrollView;

    const/4 v4, -0x1

    invoke-virtual {v3, v4}, Landroid/view/View;->canScrollVertically(I)Z

    move-result v1

    .line 465
    .local v1, "canScrollUp":Z
    iget-object v3, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mScroll:Lcom/nokia/homescreen/views/CustomScrollView;

    invoke-virtual {v3, v7}, Landroid/view/View;->canScrollVertically(I)Z

    move-result v0

    .line 466
    .local v0, "canScrollDown":Z
    iget-object v3, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mScroll:Lcom/nokia/homescreen/views/CustomScrollView;

    invoke-virtual {v3}, Landroid/view/View;->getScrollY()I

    move-result v3

    sub-int v3, p1, v3

    const/16 v4, 0x32

    if-ge v3, v4, :cond_2

    .line 468
    if-eqz v1, :cond_1

    .line 469
    iget v3, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mTempRow:I

    if-eqz v3, :cond_0

    .line 470
    iget-object v3, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mRows:Ljava/util/ArrayList;

    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;

    iget-object v4, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mDragItem:Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    iget v4, v4, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->height:I

    invoke-direct {p0, v3, v7, v4}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->insertTempRow(Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;ZI)Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->setDragTarget(Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;)V

    .line 471
    invoke-direct {p0, v6}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->placeItems(Z)V

    .line 473
    :cond_0
    iget-object v3, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mScroll:Lcom/nokia/homescreen/views/CustomScrollView;

    invoke-virtual {v3, v6}, Lcom/nokia/homescreen/views/CustomScrollView;->startAutoScroll(Z)V

    .line 474
    const/4 v2, 0x1

    .line 487
    :cond_1
    :goto_0
    return v2

    .line 477
    :cond_2
    iget-object v3, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mScroll:Lcom/nokia/homescreen/views/CustomScrollView;

    invoke-virtual {v3}, Landroid/view/View;->getHeight()I

    move-result v3

    iget-object v4, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mScroll:Lcom/nokia/homescreen/views/CustomScrollView;

    invoke-virtual {v4}, Landroid/view/View;->getScrollY()I

    move-result v4

    add-int/2addr v3, v4

    add-int/lit8 v3, v3, -0x32

    if-le p1, v3, :cond_1

    .line 479
    if-eqz v0, :cond_1

    .line 480
    iget v4, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mTempRow:I

    iget-object v3, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mRows:Ljava/util/ArrayList;

    iget-object v5, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mRows:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v5

    add-int/lit8 v5, v5, -0x1

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;

    invoke-virtual {v3}, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->getIndex()I

    move-result v3

    if-eq v4, v3, :cond_3

    .line 481
    iget-object v3, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mRows:Ljava/util/ArrayList;

    iget-object v4, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mRows:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    add-int/lit8 v4, v4, -0x1

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;

    iget-object v4, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mDragItem:Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    iget v4, v4, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->height:I

    invoke-direct {p0, v3, v6, v4}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->insertTempRow(Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;ZI)Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->setDragTarget(Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;)V

    .line 483
    :cond_3
    iget-object v3, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mScroll:Lcom/nokia/homescreen/views/CustomScrollView;

    invoke-virtual {v3, v7}, Lcom/nokia/homescreen/views/CustomScrollView;->startAutoScroll(Z)V

    .line 484
    const/4 v2, 0x1

    goto :goto_0
.end method

.method private buildFormations()V
    .locals 7

    .prologue
    .line 239
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v4

    .line 240
    .local v4, "size":I
    iget-object v5, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mRows:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->clear()V

    .line 242
    const/4 v2, 0x0

    .local v2, "n":I
    :goto_0
    if-ge v2, v4, :cond_2

    .line 243
    invoke-virtual {p0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;

    .line 244
    .local v1, "menuItem":Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;
    if-eqz v1, :cond_1

    .line 245
    invoke-virtual {v1}, Lcom/nokia/homescreen/views/ContentItemView;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    .line 246
    .local v0, "item":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    if-eqz v0, :cond_1

    .line 248
    :goto_1
    iget-object v5, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mRows:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v5

    iget v6, v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->row:I

    if-gt v5, v6, :cond_0

    .line 249
    iget-object v5, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mRows:Ljava/util/ArrayList;

    new-instance v6, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;

    invoke-direct {v6, p0}, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;-><init>(Lcom/nokia/homescreen/apps_menu/MenuGridView;)V

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 252
    :cond_0
    iget-object v5, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mRows:Ljava/util/ArrayList;

    iget v6, v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->row:I

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;

    .line 253
    .local v3, "row":Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;
    invoke-virtual {v3, v0}, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->add(Lcom/nokia/homescreen/apps_menu/items/ItemStructure;)V

    .line 254
    iget v5, v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->row:I

    invoke-virtual {v3, v5}, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->setIndex(I)V

    .line 242
    .end local v0    # "item":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    .end local v3    # "row":Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;
    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 258
    .end local v1    # "menuItem":Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;
    :cond_2
    return-void
.end method

.method private findDragTarget()V
    .locals 7

    .prologue
    .line 491
    iget-object v4, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mDragItem:Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    if-eqz v4, :cond_2

    .line 492
    const/4 v2, 0x0

    .line 493
    .local v2, "target":Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;
    iget v3, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mDragCurrentY:I

    .line 494
    .local v3, "tempY":I
    iget-object v4, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mRows:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .local v0, "i$":Ljava/util/Iterator;
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;

    .line 495
    .local v1, "row":Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;
    invoke-virtual {v1}, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->getHeight()I

    move-result v4

    if-ge v3, v4, :cond_3

    .line 496
    move-object v2, v1

    .line 501
    .end local v1    # "row":Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;
    :cond_0
    if-nez v2, :cond_1

    .line 504
    iget v4, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mTempRow:I

    iget-object v5, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mRows:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v5

    add-int/lit8 v5, v5, -0x1

    if-eq v4, v5, :cond_4

    .line 505
    iget-object v4, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mRows:Ljava/util/ArrayList;

    iget-object v5, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mRows:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v5

    add-int/lit8 v5, v5, -0x1

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;

    const/4 v5, 0x0

    iget-object v6, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mDragItem:Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    iget v6, v6, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->height:I

    invoke-direct {p0, v4, v5, v6}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->insertTempRow(Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;ZI)Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;

    move-result-object v2

    .line 511
    :cond_1
    :goto_1
    invoke-direct {p0, v2}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->setDragTarget(Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;)V

    .line 513
    .end local v0    # "i$":Ljava/util/Iterator;
    .end local v2    # "target":Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;
    .end local v3    # "tempY":I
    :cond_2
    return-void

    .line 499
    .restart local v0    # "i$":Ljava/util/Iterator;
    .restart local v1    # "row":Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;
    .restart local v2    # "target":Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;
    .restart local v3    # "tempY":I
    :cond_3
    invoke-virtual {v1}, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->getHeight()I

    move-result v4

    sub-int/2addr v3, v4

    goto :goto_0

    .line 507
    .end local v1    # "row":Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;
    :cond_4
    iget-object v4, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mRows:Ljava/util/ArrayList;

    iget-object v5, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mRows:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v5

    add-int/lit8 v5, v5, -0x1

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    .end local v2    # "target":Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;
    check-cast v2, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;

    .restart local v2    # "target":Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;
    goto :goto_1
.end method

.method private insertRow(Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;I)V
    .locals 4
    .param p1, "newFormation"    # Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;
    .param p2, "insertTo"    # I

    .prologue
    .line 312
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 314
    .local v2, "updated":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;>;"
    const/4 v0, 0x0

    .local v0, "n":I
    :goto_0
    if-ge v0, p2, :cond_0

    .line 315
    iget-object v3, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mRows:Ljava/util/ArrayList;

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 314
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 318
    :cond_0
    invoke-virtual {v2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 320
    move v0, p2

    :goto_1
    iget-object v3, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mRows:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v0, v3, :cond_1

    .line 321
    iget-object v3, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mRows:Ljava/util/ArrayList;

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;

    .line 322
    .local v1, "row":Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;
    add-int/lit8 v3, v0, 0x1

    invoke-virtual {v1, v3}, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->setIndex(I)V

    .line 323
    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 320
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 325
    .end local v1    # "row":Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;
    :cond_1
    iput-object v2, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mRows:Ljava/util/ArrayList;

    .line 326
    return-void
.end method

.method private insertTempRow(Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;ZI)Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;
    .locals 4
    .param p1, "target"    # Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;
    .param p2, "beforeTarget"    # Z
    .param p3, "height"    # I

    .prologue
    .line 346
    move-object v2, p1

    .line 347
    .local v2, "retRow":Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;
    if-eqz p2, :cond_2

    .line 348
    invoke-virtual {p1}, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->getIndex()I

    move-result v1

    .line 353
    .local v1, "newRowIndex":I
    :goto_0
    iget v3, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mTempRow:I

    if-eq v1, v3, :cond_1

    .line 354
    invoke-direct {p0}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->removeTempRow()V

    .line 356
    if-eqz p2, :cond_3

    .line 357
    invoke-virtual {p1}, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->getIndex()I

    move-result v1

    .line 362
    :goto_1
    iget-object v3, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mRows:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-le v1, v3, :cond_0

    .line 363
    iget-object v3, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mRows:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v1

    .line 365
    :cond_0
    new-instance v0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;

    invoke-direct {v0, p0}, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;-><init>(Lcom/nokia/homescreen/apps_menu/MenuGridView;)V

    .line 366
    .local v0, "newRow":Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;
    iget v3, p0, Lcom/nokia/homescreen/views/ContentView;->mCellSize:I

    mul-int/2addr v3, p3

    invoke-static {v0, v3}, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->access$1002(Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;I)I

    .line 367
    invoke-static {v0, v1}, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->access$1102(Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;I)I

    .line 368
    const/4 v3, 0x1

    invoke-static {v0, v3}, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->access$1202(Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;Z)Z

    .line 369
    invoke-direct {p0, v0, v1}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->insertRow(Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;I)V

    .line 370
    iput v1, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mTempRow:I

    .line 371
    const/4 v3, 0x0

    invoke-direct {p0, v3}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->placeItems(Z)V

    .line 372
    move-object v2, v0

    .line 374
    .end local v0    # "newRow":Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;
    :cond_1
    return-object v2

    .line 351
    .end local v1    # "newRowIndex":I
    :cond_2
    invoke-virtual {p1}, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->getIndex()I

    move-result v3

    add-int/lit8 v1, v3, 0x1

    .restart local v1    # "newRowIndex":I
    goto :goto_0

    .line 360
    :cond_3
    invoke-virtual {p1}, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->getIndex()I

    move-result v3

    add-int/lit8 v1, v3, 0x1

    goto :goto_1
.end method

.method private insertWhenDrageEnded()V
    .locals 11

    .prologue
    const/4 v10, 0x0

    const/4 v9, -0x1

    const/4 v8, 0x1

    .line 408
    iget-object v4, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mDragTimer:Ljava/util/Timer;

    if-eqz v4, :cond_0

    .line 409
    iget-object v4, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mDragTimer:Ljava/util/Timer;

    invoke-virtual {v4}, Ljava/util/Timer;->cancel()V

    .line 411
    :cond_0
    iget-object v4, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mDragItem:Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    if-eqz v4, :cond_3

    .line 413
    iget v4, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mDragCurrentY:I

    if-eq v4, v9, :cond_8

    .line 414
    iget v4, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mTempRow:I

    iget-object v5, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mDragTarget:Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;

    invoke-virtual {v5}, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->getIndex()I

    move-result v5

    if-ne v4, v5, :cond_4

    iget-object v4, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mDragTarget:Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;

    invoke-virtual {v4}, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->getIndex()I

    move-result v5

    iget-object v4, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mRows:Ljava/util/ArrayList;

    iget-object v6, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mRows:Ljava/util/ArrayList;

    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v6

    add-int/lit8 v6, v6, -0x1

    invoke-virtual {v4, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;

    invoke-virtual {v4}, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->getIndex()I

    move-result v4

    if-ne v5, v4, :cond_4

    .line 417
    iget-object v4, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mDragTarget:Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;

    iget-object v5, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mDragItem:Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    iget v6, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mDragCurrentX:I

    iget v7, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mDragCurrentY:I

    invoke-virtual {v4, v5, v6, v7, v8}, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->insert(Lcom/nokia/homescreen/apps_menu/items/ItemStructure;IIZ)I

    .line 449
    :cond_1
    :goto_0
    invoke-direct {p0}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->removeTempRow()V

    .line 451
    iget-object v4, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mDragItem:Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    iget v4, v4, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->id:I

    invoke-virtual {p0, v4}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->getItemView(I)Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;

    move-result-object v0

    .line 452
    .local v0, "item":Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;
    if-eqz v0, :cond_2

    .line 453
    invoke-virtual {v0}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->dragEnded()V

    .line 455
    :cond_2
    invoke-direct {p0, v10}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->placeItems(Z)V

    .line 456
    iget-object v4, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mDragItem:Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    iput-object v4, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mToBeFocusedAfterDrag:Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    .line 457
    const/4 v4, 0x0

    iput-object v4, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mDragItem:Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    .line 458
    iput v9, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mDragCurrentY:I

    iput v9, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mDragCurrentX:I

    .line 460
    .end local v0    # "item":Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;
    :cond_3
    return-void

    .line 419
    :cond_4
    iget-object v4, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mDragTarget:Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;

    iget-object v5, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mDragItem:Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    iget v6, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mDragCurrentX:I

    iget v7, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mDragCurrentY:I

    invoke-virtual {v4, v5, v6, v7, v10}, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->insert(Lcom/nokia/homescreen/apps_menu/items/ItemStructure;IIZ)I

    move-result v2

    .line 420
    .local v2, "retVal":I
    if-eq v2, v8, :cond_1

    .line 421
    iget-object v4, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mDragTarget:Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;

    invoke-virtual {v4}, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->getIndex()I

    move-result v1

    .line 422
    .local v1, "newTargetIndex":I
    const/4 v4, 0x3

    if-ne v2, v4, :cond_6

    .line 423
    if-lez v1, :cond_5

    .line 424
    add-int/lit8 v1, v1, -0x1

    .line 425
    iget-object v4, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mRows:Ljava/util/ArrayList;

    invoke-virtual {v4, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;

    invoke-direct {p0, v4}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->setDragTarget(Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;)V

    .line 427
    :cond_5
    iget-object v4, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mDragTarget:Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;

    iget-object v5, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mDragItem:Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    iget v6, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mDragCurrentX:I

    iget v7, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mDragCurrentY:I

    invoke-virtual {v4, v5, v6, v7, v8}, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->insert(Lcom/nokia/homescreen/apps_menu/items/ItemStructure;IIZ)I

    goto :goto_0

    .line 428
    :cond_6
    const/4 v4, 0x2

    if-ne v2, v4, :cond_1

    .line 429
    iget-object v4, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mRows:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    add-int/lit8 v4, v4, -0x1

    if-ge v1, v4, :cond_7

    .line 430
    add-int/lit8 v1, v1, 0x1

    .line 431
    iget-object v4, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mRows:Ljava/util/ArrayList;

    invoke-virtual {v4, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;

    invoke-direct {p0, v4}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->setDragTarget(Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;)V

    .line 432
    iget-object v4, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mDragTarget:Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;

    iget-object v5, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mDragItem:Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    iget v6, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mDragCurrentX:I

    invoke-virtual {v4, v5, v6}, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->insertToTop(Lcom/nokia/homescreen/apps_menu/items/ItemStructure;I)V

    goto :goto_0

    .line 434
    :cond_7
    iget-object v4, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mDragTarget:Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;

    iget-object v5, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mDragItem:Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    iget v6, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mDragCurrentX:I

    iget v7, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mDragCurrentY:I

    invoke-virtual {v4, v5, v6, v7, v8}, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->insert(Lcom/nokia/homescreen/apps_menu/items/ItemStructure;IIZ)I

    goto :goto_0

    .line 442
    .end local v1    # "newTargetIndex":I
    .end local v2    # "retVal":I
    :cond_8
    iget-object v4, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mRows:Ljava/util/ArrayList;

    iget-object v5, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mDragItem:Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    iget v5, v5, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->row:I

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;

    .line 443
    .local v3, "row":Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;
    iget-object v4, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mDragItem:Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    invoke-virtual {v3, v4}, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->add(Lcom/nokia/homescreen/apps_menu/items/ItemStructure;)V

    .line 444
    invoke-static {v3}, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->access$1200(Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 445
    invoke-static {v3, v10}, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->access$1202(Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;Z)Z

    .line 446
    iput v9, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mTempRow:I

    goto/16 :goto_0
.end method

.method private modifyIfActiveItem(Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;)V
    .locals 5
    .param p1, "item"    # Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;

    .prologue
    .line 757
    invoke-virtual {p1}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->isActive()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 758
    invoke-virtual {p1}, Lcom/nokia/homescreen/views/ContentItemView;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    .line 759
    .local v0, "desc":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    if-eqz v0, :cond_1

    .line 760
    iget-object v2, p0, Lcom/nokia/homescreen/views/ContentView;->mAssignedPos:Landroid/util/SparseArray;

    iget v3, v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->id:I

    invoke-virtual {v2, v3}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Point;

    .line 761
    .local v1, "dest":Landroid/graphics/Point;
    if-eqz v1, :cond_1

    .line 762
    iget v2, v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posX:I

    if-nez v2, :cond_2

    .line 763
    iget v2, v1, Landroid/graphics/Point;->x:I

    iget v3, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mMenuMargin:I

    sub-int/2addr v2, v3

    iput v2, v1, Landroid/graphics/Point;->x:I

    .line 767
    :goto_0
    iget v2, v1, Landroid/graphics/Point;->y:I

    iget v3, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mAdditionWhenButtons:I

    div-int/lit8 v3, v3, 0x2

    sub-int/2addr v2, v3

    iput v2, v1, Landroid/graphics/Point;->y:I

    .line 768
    iget v2, v1, Landroid/graphics/Point;->y:I

    iget v3, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mTopMargin:I

    add-int/2addr v2, v3

    if-gez v2, :cond_0

    .line 769
    iget v2, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mTopMargin:I

    neg-int v2, v2

    iput v2, v1, Landroid/graphics/Point;->y:I

    .line 771
    :cond_0
    iget v2, v1, Landroid/graphics/Point;->x:I

    iget v3, v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->width:I

    iget v4, p0, Lcom/nokia/homescreen/views/ContentView;->mCellSize:I

    mul-int/2addr v3, v4

    add-int/2addr v2, v3

    iget v3, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mAdditionWhenButtons:I

    div-int/lit8 v3, v3, 0x2

    add-int/2addr v2, v3

    iget v3, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mMenuWidth:I

    iget v4, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mMenuMargin:I

    add-int/2addr v3, v4

    if-le v2, v3, :cond_1

    .line 772
    iget v2, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mMenuWidth:I

    iget v3, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mMenuMargin:I

    add-int/2addr v2, v3

    iget v3, v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->width:I

    iget v4, p0, Lcom/nokia/homescreen/views/ContentView;->mCellSize:I

    mul-int/2addr v3, v4

    iget v4, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mAdditionWhenButtons:I

    add-int/2addr v3, v4

    sub-int/2addr v2, v3

    iput v2, v1, Landroid/graphics/Point;->x:I

    .line 777
    .end local v0    # "desc":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    .end local v1    # "dest":Landroid/graphics/Point;
    :cond_1
    return-void

    .line 765
    .restart local v0    # "desc":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    .restart local v1    # "dest":Landroid/graphics/Point;
    :cond_2
    iget v2, v1, Landroid/graphics/Point;->x:I

    iget v3, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mAdditionWhenButtons:I

    div-int/lit8 v3, v3, 0x2

    sub-int/2addr v2, v3

    iput v2, v1, Landroid/graphics/Point;->x:I

    goto :goto_0
.end method

.method private placeItems(Z)V
    .locals 14
    .param p1, "removeEmptyRows"    # Z

    .prologue
    const/16 v13, 0x8

    const/4 v12, 0x0

    .line 807
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v8

    .line 810
    .local v8, "size":I
    iget-object v9, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mAnimationTimer:Ljava/util/Timer;

    if-eqz v9, :cond_0

    .line 811
    iget-object v9, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mAnimationTimer:Ljava/util/Timer;

    invoke-virtual {v9}, Ljava/util/Timer;->cancel()V

    .line 812
    const/4 v9, 0x0

    iput-object v9, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mAnimationTimer:Ljava/util/Timer;

    .line 814
    :cond_0
    const/4 v6, 0x0

    .line 815
    .local v6, "offset":I
    iget-object v9, p0, Lcom/nokia/homescreen/views/ContentView;->mAssignedPos:Landroid/util/SparseArray;

    invoke-virtual {v9}, Landroid/util/SparseArray;->clear()V

    .line 816
    iget-object v9, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mRows:Ljava/util/ArrayList;

    invoke-virtual {v9}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    .local v2, "i$":Ljava/util/Iterator;
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;

    .line 817
    .local v7, "row":Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;
    if-eqz p1, :cond_1

    .line 818
    invoke-virtual {v7}, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->removeEmptyRows()V

    .line 820
    :cond_1
    invoke-virtual {v7, v6}, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->arrange(I)V

    .line 821
    invoke-virtual {v7}, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->getHeight()I

    move-result v9

    add-int/2addr v6, v9

    goto :goto_0

    .line 824
    .end local v7    # "row":Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;
    :cond_2
    const/4 v5, 0x0

    .local v5, "n":I
    :goto_1
    if-ge v5, v8, :cond_5

    .line 825
    invoke-virtual {p0, v5}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;

    .line 826
    .local v3, "item":Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;
    if-eqz v3, :cond_3

    .line 827
    invoke-direct {p0, v3}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->modifyIfActiveItem(Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;)V

    .line 828
    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    check-cast v4, Landroid/widget/RelativeLayout$LayoutParams;

    .line 829
    .local v4, "lp":Landroid/widget/RelativeLayout$LayoutParams;
    if-eqz v4, :cond_3

    .line 830
    invoke-virtual {v3}, Lcom/nokia/homescreen/views/ContentItemView;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    .line 831
    .local v0, "data":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    iget-object v9, p0, Lcom/nokia/homescreen/views/ContentView;->mAssignedPos:Landroid/util/SparseArray;

    iget v10, v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->id:I

    invoke-virtual {v9, v10}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Point;

    .line 832
    .local v1, "dest":Landroid/graphics/Point;
    if-eqz v1, :cond_4

    .line 833
    iget v9, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mMenuMargin:I

    iget v10, v1, Landroid/graphics/Point;->x:I

    add-int/2addr v9, v10

    iget v10, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mTopMargin:I

    iget v11, v1, Landroid/graphics/Point;->y:I

    add-int/2addr v10, v11

    invoke-virtual {v4, v9, v10, v12, v12}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    .line 834
    invoke-virtual {v3, v4}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 835
    invoke-virtual {v3}, Landroid/view/View;->getVisibility()I

    move-result v9

    if-ne v9, v13, :cond_3

    .line 836
    invoke-virtual {v3, v12}, Landroid/view/View;->setVisibility(I)V

    .line 824
    .end local v0    # "data":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    .end local v1    # "dest":Landroid/graphics/Point;
    .end local v4    # "lp":Landroid/widget/RelativeLayout$LayoutParams;
    :cond_3
    :goto_2
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 840
    .restart local v0    # "data":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    .restart local v1    # "dest":Landroid/graphics/Point;
    .restart local v4    # "lp":Landroid/widget/RelativeLayout$LayoutParams;
    :cond_4
    invoke-virtual {v3, v13}, Landroid/view/View;->setVisibility(I)V

    goto :goto_2

    .line 845
    .end local v0    # "data":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    .end local v1    # "dest":Landroid/graphics/Point;
    .end local v3    # "item":Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;
    .end local v4    # "lp":Landroid/widget/RelativeLayout$LayoutParams;
    :cond_5
    iput-boolean v12, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mUpdate:Z

    .line 846
    return-void
.end method

.method private removeRow(I)V
    .locals 3
    .param p1, "index"    # I

    .prologue
    iget-object v2, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mRows:Ljava/util/ArrayList;

    if-eqz v2, :cond_ret

    if-ltz p1, :cond_ret

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge p1, v2, :cond_ret

    .line 330
    add-int/lit8 v0, p1, 0x1

    .local v0, "n":I
    :goto_0
    iget-object v2, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mRows:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v0, v2, :cond_0

    .line 331
    iget-object v2, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mRows:Ljava/util/ArrayList;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;

    .line 332
    .local v1, "temp":Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;
    if-eqz v1, :cond_next_row

    add-int/lit8 v2, v0, -0x1

    invoke-virtual {v1, v2}, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->setIndex(I)V

    :cond_next_row
    .line 330
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 334
    .end local v1    # "temp":Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;
    :cond_0
    iget-object v2, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mRows:Ljava/util/ArrayList;

    invoke-virtual {v2, p1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    :cond_ret
    .line 335
    return-void
.end method

.method private removeTempRow()V
    .locals 2

    .prologue
    const/4 v1, -0x1

    .line 338
    iget v0, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mTempRow:I

    if-eq v0, v1, :cond_0

    .line 339
    iget v0, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mTempRow:I

    invoke-direct {p0, v0}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->removeRow(I)V

    .line 340
    iput v1, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mTempRow:I

    .line 342
    :cond_0
    return-void
.end method

.method private setDragTarget(Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;)V
    .locals 1
    .param p1, "newTarget"    # Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;

    .prologue
    .line 388
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->setDragTarget(Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;Z)V

    .line 389
    return-void
.end method

.method private setDragTarget(Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;Z)V
    .locals 2
    .param p1, "newTarget"    # Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;
    .param p2, "firstTarget"    # Z

    .prologue
    .line 392
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mDragTarget:Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;

    if-eqz v0, :cond_0

    .line 393
    if-nez p2, :cond_0

    invoke-virtual {p1}, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->getIndex()I

    move-result v0

    iget-object v1, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mDragTarget:Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;

    invoke-virtual {v1}, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->getIndex()I

    move-result v1

    if-eq v0, v1, :cond_0

    .line 395
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mDragTarget:Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;

    invoke-virtual {v0}, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->returnToOriginal()V

    .line 396
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->placeItems(Z)V

    .line 399
    :cond_0
    if-nez p2, :cond_1

    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mDragTarget:Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;

    if-eqz v0, :cond_1

    invoke-virtual {p1}, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->getIndex()I

    move-result v0

    iget-object v1, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mDragTarget:Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;

    invoke-virtual {v1}, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->getIndex()I

    move-result v1

    if-eq v0, v1, :cond_2

    .line 401
    :cond_1
    invoke-virtual {p1}, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->initPositions()V

    .line 402
    invoke-virtual {p1}, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->storeCurrentFormation()V

    .line 404
    :cond_2
    iput-object p1, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mDragTarget:Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;

    .line 405
    return-void
.end method


# virtual methods
.method protected arrangeItems()V
    .locals 2

    .prologue
    .line 698
    const/4 v1, 0x0

    :try_start_0
    invoke-direct {p0, v1}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->arrangeItems(Z)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 705
    :goto_0
    return-void

    .line 699
    :catch_0
    move-exception v0

    .line 702
    .local v0, "err":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    .line 703
    invoke-super {p0}, Lcom/nokia/homescreen/views/ContentView;->arrangeItems()V

    goto :goto_0
.end method

.method public changePos(Lcom/nokia/homescreen/apps_menu/items/ItemStructure;II)V
    .locals 8
    .param p1, "desc"    # Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    .param p2, "deltaX"    # I
    .param p3, "deltaY"    # I

    .prologue
    const/4 v7, 0x0

    .line 897
    iget v5, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->id:I

    invoke-virtual {p0, v5}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->getItemView(I)Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;

    move-result-object v3

    .line 898
    .local v3, "item":Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;
    if-eqz v3, :cond_2

    .line 899
    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    check-cast v4, Landroid/widget/RelativeLayout$LayoutParams;

    .line 900
    .local v4, "lp":Landroid/widget/RelativeLayout$LayoutParams;
    iget-object v5, p0, Lcom/nokia/homescreen/views/ContentView;->mAssignedPos:Landroid/util/SparseArray;

    iget v6, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->id:I

    invoke-virtual {v5, v6}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Point;

    .line 901
    .local v0, "dest":Landroid/graphics/Point;
    if-eqz v0, :cond_2

    .line 902
    iget v5, v0, Landroid/graphics/Point;->x:I

    sub-int v1, v5, p2

    .line 903
    .local v1, "destX":I
    iget v5, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mMenuMargin:I

    add-int/2addr v5, v1

    if-gez v5, :cond_0

    iget v5, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mMenuMargin:I

    neg-int v1, v5

    .line 904
    :cond_0
    iget v5, v0, Landroid/graphics/Point;->y:I

    sub-int v2, v5, p3

    .line 905
    .local v2, "destY":I
    if-gez v2, :cond_1

    const/4 v2, 0x0

    .line 906
    :cond_1
    iget v5, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mMenuMargin:I

    add-int/2addr v5, v1

    iget v6, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mTopMargin:I

    add-int/2addr v6, v2

    invoke-virtual {v4, v5, v6, v7, v7}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    .line 907
    invoke-virtual {v3, v4}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 910
    .end local v0    # "dest":Landroid/graphics/Point;
    .end local v1    # "destX":I
    .end local v2    # "destY":I
    .end local v4    # "lp":Landroid/widget/RelativeLayout$LayoutParams;
    :cond_2
    return-void
.end method

.method protected getChildDrawingOrder(II)I
    .locals 2
    .param p1, "childCount"    # I
    .param p2, "i"    # I

    .prologue
    .line 781
    iget v0, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->activeItemIndex:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    if-ltz v0, :cond_reset

    if-ge v0, p1, :cond_reset

    if-ltz p2, :cond_0

    if-ge p2, p1, :cond_0

    .line 782
    add-int/lit8 v1, p1, -0x1

    if-ne p2, v1, :cond_1

    .line 784
    move p2, v0

    .line 789
    :cond_0
    :goto_0
    return p2

    .line 785
    :cond_1
    if-lt p2, v0, :cond_0

    .line 786
    add-int/lit8 v1, p2, 0x1

    if-ge v1, p1, :cond_0

    move p2, v1

    goto :goto_0

    :cond_reset
    iput v1, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->activeItemIndex:I

    goto :goto_0
.end method

.method public getItemView(I)Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;
    .locals 4
    .param p1, "id"    # I

    .prologue
    .line 793
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    .line 795
    .local v2, "size":I
    const/4 v1, 0x0

    .local v1, "n":I
    :goto_0
    if-ge v1, v2, :cond_1

    .line 796
    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;

    .line 797
    .local v0, "item":Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;
    invoke-virtual {v0}, Lcom/nokia/homescreen/views/ContentItemView;->getTag()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    iget v3, v3, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->id:I

    if-ne v3, p1, :cond_0

    .line 801
    .end local v0    # "item":Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;
    :goto_1
    return-object v0

    .line 795
    .restart local v0    # "item":Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;
    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 801
    .end local v0    # "item":Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;
    :cond_1
    const/4 v0, 0x0

    goto :goto_1
.end method

.method public itemPinned(I)V
    .locals 2
    .param p1, "itemId"    # I

    .prologue
    .line 227
    invoke-virtual {p0}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->refresh()V

    .line 228
    const/4 v1, -0x1

    if-eq p1, v1, :cond_0

    .line 229
    invoke-virtual {p0, p1}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->getItemView(I)Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;

    move-result-object v0

    .line 230
    .local v0, "item":Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;
    if-eqz v0, :cond_0

    .line 231
    iget-object v1, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mScroll:Lcom/nokia/homescreen/views/CustomScrollView;

    invoke-virtual {v1, v0, v0}, Landroid/widget/ScrollView;->requestChildFocus(Landroid/view/View;Landroid/view/View;)V

    .line 234
    .end local v0    # "item":Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;
    :cond_0
    return-void
.end method

.method public onAction(Landroid/view/View;I)V
    .locals 7
    .param p1, "view"    # Landroid/view/View;
    .param p2, "action"    # I

    .prologue
    const/4 v6, 0x0

    .line 914
    move-object v2, p1

    check-cast v2, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;

    .line 915
    .local v2, "item":Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;
    invoke-virtual {v2}, Lcom/nokia/homescreen/views/ContentItemView;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    .line 917
    .local v0, "data":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    packed-switch p2, :pswitch_data_0

    .line 932
    invoke-super {p0, p1, p2}, Lcom/nokia/homescreen/views/ContentView;->onAction(Landroid/view/View;I)V

    .line 935
    :goto_0
    return-void

    .line 919
    :pswitch_0
    invoke-virtual {p0, v0}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->tileResized(Lcom/nokia/homescreen/apps_menu/items/ItemStructure;)V

    goto :goto_0

    .line 923
    :pswitch_1
    iget v4, v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->height:I

    iget v5, p0, Lcom/nokia/homescreen/views/ContentView;->mCellSize:I

    mul-int v1, v4, v5

    .line 924
    .local v1, "height":I
    invoke-virtual {v2}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->isActive()Z

    move-result v4

    if-eqz v4, :cond_0

    .line 925
    iget v4, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mAdditionWhenButtons:I

    add-int/2addr v1, v4

    .line 927
    :cond_0
    new-instance v3, Landroid/graphics/Rect;

    iget v4, v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->width:I

    iget v5, p0, Lcom/nokia/homescreen/views/ContentView;->mCellSize:I

    mul-int/2addr v4, v5

    invoke-direct {v3, v6, v6, v4, v1}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 928
    .local v3, "mTempRect":Landroid/graphics/Rect;
    iget-object v4, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mScroll:Lcom/nokia/homescreen/views/CustomScrollView;

    invoke-virtual {v4, v2, v3, v6}, Landroid/widget/ScrollView;->requestChildRectangleOnScreen(Landroid/view/View;Landroid/graphics/Rect;Z)Z

    goto :goto_0

    .line 917
    :pswitch_data_0
    .packed-switch 0x7
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method public onDrag(Landroid/view/View;Landroid/view/DragEvent;)Z
    .locals 13
    .param p1, "grid"    # Landroid/view/View;
    .param p2, "event"    # Landroid/view/DragEvent;

    .prologue
    const/4 v11, 0x5

    .line 517
    const/4 v6, 0x0

    .line 519
    .local v6, "retVal":Z
    :try_start_0
    invoke-virtual {p2}, Landroid/view/DragEvent;->getAction()I

    move-result v9

    packed-switch v9, :pswitch_data_0

    .line 663
    :cond_0
    :goto_0
    return v6

    .line 522
    :pswitch_0
    iget-object v9, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mDragItem:Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    if-nez v9, :cond_8

    .line 523
    iget-object v9, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mShadow:Landroid/view/View$DragShadowBuilder;

    if-eqz v9, :cond_1

    .line 524
    iget-object v9, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mShadow:Landroid/view/View$DragShadowBuilder;

    invoke-virtual {v9}, Landroid/view/View$DragShadowBuilder;->getView()Landroid/view/View;

    move-result-object v9

    check-cast v9, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;

    check-cast v9, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;

    invoke-virtual {v9}, Lcom/nokia/homescreen/views/ContentItemView;->getOffset()Landroid/graphics/Point;

    move-result-object v9

    iput-object v9, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mDragOffset:Landroid/graphics/Point;

    .line 526
    :cond_1
    invoke-virtual {p2}, Landroid/view/DragEvent;->getClipDescription()Landroid/content/ClipDescription;

    move-result-object v0

    .line 527
    .local v0, "clip":Landroid/content/ClipDescription;
    if-eqz v0, :cond_4

    .line 528
    invoke-virtual {v0}, Landroid/content/ClipDescription;->getLabel()Ljava/lang/CharSequence;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    .line 529
    .local v4, "label":Ljava/lang/String;
    const-string v9, "widgetResize"

    invoke-virtual {v4, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-nez v9, :cond_4

    .line 530
    invoke-virtual {v0}, Landroid/content/ClipDescription;->getLabel()Ljava/lang/CharSequence;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 531
    .local v2, "id":I
    invoke-virtual {p0, v2}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->getItemView(I)Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;

    move-result-object v5

    .line 532
    .local v5, "menuItem":Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;
    if-eqz v5, :cond_7

    .line 533
    invoke-virtual {v5}, Lcom/nokia/homescreen/views/ContentItemView;->getTag()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    iput-object v9, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mDragItem:Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    .line 534
    iget-object v9, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mDragItem:Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    if-eqz v9, :cond_3

    .line 535
    iget-object v9, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mRows:Ljava/util/ArrayList;

    iget-object v10, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mDragItem:Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    iget v10, v10, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->row:I

    invoke-virtual {v9, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;

    .line 536
    .local v7, "row":Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;
    if-eqz v7, :cond_3

    .line 537
    move-object v8, v7

    .line 538
    .local v8, "target":Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;
    iget-object v9, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mDragItem:Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    invoke-virtual {v7, v9}, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->remove(Lcom/nokia/homescreen/apps_menu/items/ItemStructure;)V

    .line 539
    invoke-static {v7}, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->access$1300(Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;)Ljava/util/ArrayList;

    move-result-object v9

    invoke-virtual {v9}, Ljava/util/ArrayList;->size()I

    move-result v9

    if-nez v9, :cond_5

    .line 540
    invoke-virtual {v7}, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->setTemp()V

    .line 541
    invoke-virtual {v7}, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->getIndex()I

    move-result v9

    iput v9, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mTempRow:I

    .line 548
    :cond_2
    :goto_1
    const/4 v9, 0x0

    invoke-direct {p0, v9}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->placeItems(Z)V

    .line 549
    const/4 v9, 0x1

    invoke-direct {p0, v8, v9}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->setDragTarget(Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;Z)V

    .line 556
    .end local v7    # "row":Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;
    .end local v8    # "target":Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;
    :cond_3
    :goto_2
    new-instance v3, Landroid/content/Intent;

    const-string v9, "com.nokia.homescreen.CHANGE_OPTIONS_MENU_VISIBILITY"

    invoke-direct {v3, v9}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 557
    .local v3, "intent":Landroid/content/Intent;
    const-string v9, "visibility"

    const/4 v10, 0x0

    invoke-virtual {v3, v9, v10}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 558
    iget-object v9, p0, Landroid/view/View;->mContext:Landroid/content/Context;

    invoke-static {v9}, Landroid/support/v4/content/LocalBroadcastManager;->getInstance(Landroid/content/Context;)Landroid/support/v4/content/LocalBroadcastManager;

    move-result-object v9

    invoke-virtual {v9, v3}, Landroid/support/v4/content/LocalBroadcastManager;->sendBroadcast(Landroid/content/Intent;)Z

    .line 559
    const/4 v6, 0x1

    .line 562
    .end local v2    # "id":I
    .end local v3    # "intent":Landroid/content/Intent;
    .end local v4    # "label":Ljava/lang/String;
    .end local v5    # "menuItem":Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;
    :cond_4
    const/4 v9, 0x0

    iput-object v9, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mDragInPlacePos:Landroid/graphics/Point;

    .line 563
    const/4 v9, 0x0

    iput-boolean v9, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mFirstDragLocationGot:Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto/16 :goto_0

    .line 658
    .end local v0    # "clip":Landroid/content/ClipDescription;
    :catch_0
    move-exception v1

    .line 661
    .local v1, "err":Ljava/lang/Exception;
    invoke-virtual {v1}, Ljava/lang/Throwable;->printStackTrace()V

    goto/16 :goto_0

    .line 542
    .end local v1    # "err":Ljava/lang/Exception;
    .restart local v0    # "clip":Landroid/content/ClipDescription;
    .restart local v2    # "id":I
    .restart local v4    # "label":Ljava/lang/String;
    .restart local v5    # "menuItem":Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;
    .restart local v7    # "row":Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;
    .restart local v8    # "target":Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;
    :cond_5
    :try_start_1
    iget-object v9, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mDragItem:Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    invoke-virtual {v7, v9}, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->isEmptyRowInEnd(Lcom/nokia/homescreen/apps_menu/items/ItemStructure;)Z

    move-result v9

    if-eqz v9, :cond_6

    .line 543
    const/4 v9, 0x0

    iget-object v10, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mDragItem:Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    iget v10, v10, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->height:I

    invoke-direct {p0, v7, v9, v10}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->insertTempRow(Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;ZI)Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;

    move-result-object v8

    goto :goto_1

    .line 544
    :cond_6
    iget-object v9, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mDragItem:Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    invoke-virtual {v7, v9}, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->isEmptyRowInStart(Lcom/nokia/homescreen/apps_menu/items/ItemStructure;)Z

    move-result v9

    if-eqz v9, :cond_2

    .line 545
    invoke-virtual {v7}, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->removeEmptyRows()V

    .line 546
    const/4 v9, 0x1

    iget-object v10, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mDragItem:Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    iget v10, v10, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->height:I

    invoke-direct {p0, v7, v9, v10}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->insertTempRow(Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;ZI)Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;

    move-result-object v8

    goto :goto_1

    .line 553
    .end local v7    # "row":Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;
    .end local v8    # "target":Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;
    :cond_7
    const-string v9, "MenuGridView"

    const-string v10, "Error: onDrag, mDragItem == null"

    invoke-static {v9, v10}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2

    .line 565
    .end local v0    # "clip":Landroid/content/ClipDescription;
    .end local v2    # "id":I
    .end local v4    # "label":Ljava/lang/String;
    .end local v5    # "menuItem":Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;
    :cond_8
    const-string v9, "MenuGridView"

    const-string v10, "ACTION_DRAG_STARTED, mDragItem!=null!"

    invoke-static {v9, v10}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_0

    .line 571
    :pswitch_1
    iget-object v9, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mDragOffset:Landroid/graphics/Point;

    if-eqz v9, :cond_off_end_skip

    iget-object v9, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mDragOffset:Landroid/graphics/Point;

    iget-object v10, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mDragOffset:Landroid/graphics/Point;

    const/4 v11, 0x0

    iput v11, v10, Landroid/graphics/Point;->y:I

    iput v11, v9, Landroid/graphics/Point;->x:I

    :cond_off_end_skip
    const/4 v9, 0x0

    iput-object v9, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mShadow:Landroid/view/View$DragShadowBuilder;

    .line 573
    iget-object v9, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mDragItem:Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    if-eqz v9, :cond_9

    .line 577
    invoke-direct {p0}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->insertWhenDrageEnded()V

    .line 578
    const/4 v6, 0x1

    .line 580
    :cond_9
    iget-object v9, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mScroll:Lcom/nokia/homescreen/views/CustomScrollView;

    invoke-virtual {v9}, Lcom/nokia/homescreen/views/CustomScrollView;->stopAutoScroll()V

    .line 582
    new-instance v3, Landroid/content/Intent;

    const-string v9, "com.nokia.homescreen.CHANGE_OPTIONS_MENU_VISIBILITY"

    invoke-direct {v3, v9}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 583
    .restart local v3    # "intent":Landroid/content/Intent;
    const-string v9, "visibility"

    const/4 v10, 0x1

    invoke-virtual {v3, v9, v10}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 584
    iget-object v9, p0, Landroid/view/View;->mContext:Landroid/content/Context;

    invoke-static {v9}, Landroid/support/v4/content/LocalBroadcastManager;->getInstance(Landroid/content/Context;)Landroid/support/v4/content/LocalBroadcastManager;

    move-result-object v9

    invoke-virtual {v9, v3}, Landroid/support/v4/content/LocalBroadcastManager;->sendBroadcast(Landroid/content/Intent;)Z

    goto/16 :goto_0

    .line 588
    .end local v3    # "intent":Landroid/content/Intent;
    :pswitch_2
    const/4 v9, 0x0

    iput-boolean v9, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mFirstDragLocationGot:Z

    goto/16 :goto_0

    .line 593
    :pswitch_3
    invoke-virtual {p2}, Landroid/view/DragEvent;->getX()F

    move-result v9

    float-to-int v9, v9

    iget-object v10, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mDragOffset:Landroid/graphics/Point;

    if-eqz v10, :cond_loc_no_ox

    iget v10, v10, Landroid/graphics/Point;->x:I

    add-int/2addr v9, v10

    :cond_loc_no_ox
    iput v9, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mDragCurrentX:I

    .line 594
    invoke-virtual {p2}, Landroid/view/DragEvent;->getY()F

    move-result v9

    float-to-int v9, v9

    iget-object v10, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mDragOffset:Landroid/graphics/Point;

    if-eqz v10, :cond_loc_no_oy

    iget v10, v10, Landroid/graphics/Point;->y:I

    add-int/2addr v9, v10

    :cond_loc_no_oy
    iput v9, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mDragCurrentY:I

    .line 597
    iget-object v9, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mDragItem:Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    if-eqz v9, :cond_0

    invoke-virtual {p2}, Landroid/view/DragEvent;->getX()F

    move-result v9

    float-to-int v9, v9

    invoke-virtual {p2}, Landroid/view/DragEvent;->getY()F

    move-result v10

    float-to-int v10, v10

    invoke-direct {p0, v9, v10}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->findMergeTarget(II)Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    move-result-object v9

    if-eqz v9, :cond_no_merge_hover

    iget-object v9, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mDragTimer:Ljava/util/Timer;

    if-eqz v9, :cond_cancel_hover_done

    iget-object v9, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mDragTimer:Ljava/util/Timer;

    invoke-virtual {v9}, Ljava/util/Timer;->cancel()V

    :cond_cancel_hover_done
    iget-object v9, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mScroll:Lcom/nokia/homescreen/views/CustomScrollView;

    if-eqz v9, :cond_scroll_hover_done

    iget-object v9, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mScroll:Lcom/nokia/homescreen/views/CustomScrollView;

    invoke-virtual {v9}, Lcom/nokia/homescreen/views/CustomScrollView;->stopAutoScroll()V

    :cond_scroll_hover_done
    const/4 v6, 0x1

    goto/16 :goto_0

    :cond_no_merge_hover
    .line 598
    iget-boolean v9, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mFirstDragLocationGot:Z

    if-eqz v9, :cond_c

    .line 599
    iget-object v9, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mDragInPlacePos:Landroid/graphics/Point;

    if-eqz v9, :cond_a

    iget-object v9, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mDragInPlacePos:Landroid/graphics/Point;

    iget v9, v9, Landroid/graphics/Point;->x:I

    iget v10, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mDragCurrentX:I

    sub-int/2addr v9, v10

    invoke-static {v9}, Ljava/lang/Math;->abs(I)I

    move-result v9

    if-gt v9, v11, :cond_a

    iget-object v9, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mDragInPlacePos:Landroid/graphics/Point;

    iget v9, v9, Landroid/graphics/Point;->y:I

    iget v10, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mDragCurrentY:I

    sub-int/2addr v9, v10

    invoke-static {v9}, Ljava/lang/Math;->abs(I)I

    move-result v9

    if-le v9, v11, :cond_0

    .line 602
    :cond_a
    new-instance v9, Landroid/graphics/Point;

    iget v10, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mDragCurrentX:I

    iget v11, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mDragCurrentY:I

    invoke-direct {v9, v10, v11}, Landroid/graphics/Point;-><init>(II)V

    iput-object v9, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mDragInPlacePos:Landroid/graphics/Point;

    .line 604
    iget-object v9, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mDragTimer:Ljava/util/Timer;

    if-eqz v9, :cond_b

    .line 605
    iget-object v9, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mDragTimer:Ljava/util/Timer;

    invoke-virtual {v9}, Ljava/util/Timer;->cancel()V

    .line 607
    :cond_b
    invoke-virtual {p2}, Landroid/view/DragEvent;->getY()F

    move-result v9

    float-to-int v9, v9

    invoke-direct {p0, v9}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->autoScroll(I)Z

    move-result v9

    if-nez v9, :cond_0

    .line 608
    iget-object v9, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mScroll:Lcom/nokia/homescreen/views/CustomScrollView;

    invoke-virtual {v9}, Lcom/nokia/homescreen/views/CustomScrollView;->stopAutoScroll()V

    .line 609
    const/4 v6, 0x1

    .line 612
    new-instance v9, Ljava/util/Timer;

    invoke-direct {v9}, Ljava/util/Timer;-><init>()V

    iput-object v9, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mDragTimer:Ljava/util/Timer;

    .line 613
    iget-object v9, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mDragTimer:Ljava/util/Timer;

    new-instance v10, Lcom/nokia/homescreen/apps_menu/MenuGridView$3;

    invoke-direct {v10, p0}, Lcom/nokia/homescreen/apps_menu/MenuGridView$3;-><init>(Lcom/nokia/homescreen/apps_menu/MenuGridView;)V

    const-wide/16 v11, 0x64

    invoke-virtual {v9, v10, v11, v12}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;J)V

    goto/16 :goto_0

    .line 623
    :cond_c
    new-instance v9, Landroid/graphics/Point;

    iget v10, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mDragCurrentX:I

    iget v11, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mDragCurrentY:I

    invoke-direct {v9, v10, v11}, Landroid/graphics/Point;-><init>(II)V

    iput-object v9, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mDragInPlacePos:Landroid/graphics/Point;

    .line 624
    const/4 v9, 0x1

    iput-boolean v9, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mFirstDragLocationGot:Z

    goto/16 :goto_0

    .line 630
    :pswitch_4
    invoke-virtual {p2}, Landroid/view/DragEvent;->getX()F

    move-result v9

    float-to-int v9, v9

    iget-object v10, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mDragOffset:Landroid/graphics/Point;

    if-eqz v10, :cond_drop_no_ox

    iget v10, v10, Landroid/graphics/Point;->x:I

    add-int/2addr v9, v10

    :cond_drop_no_ox
    iput v9, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mDragCurrentX:I

    .line 631
    invoke-virtual {p2}, Landroid/view/DragEvent;->getY()F

    move-result v9

    float-to-int v9, v9

    iget-object v10, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mDragOffset:Landroid/graphics/Point;

    if-eqz v10, :cond_drop_no_oy

    iget v10, v10, Landroid/graphics/Point;->y:I

    add-int/2addr v9, v10

    :cond_drop_no_oy
    iput v9, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mDragCurrentY:I

    invoke-virtual {p2}, Landroid/view/DragEvent;->getX()F

    move-result v9

    float-to-int v9, v9

    invoke-virtual {p2}, Landroid/view/DragEvent;->getY()F

    move-result v10

    float-to-int v10, v10

    invoke-direct {p0, v9, v10}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->findMergeTarget(II)Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    move-result-object v9

    if-eqz v9, :cond_normal_drop

    iget-object v10, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mDragTimer:Ljava/util/Timer;

    if-eqz v10, :cond_drop_timer_done

    iget-object v10, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mDragTimer:Ljava/util/Timer;

    invoke-virtual {v10}, Ljava/util/Timer;->cancel()V

    :cond_drop_timer_done
    iget-object v10, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mDragItem:Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    invoke-direct {p0, v10, v9}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mergeItemsIntoFolder(Lcom/nokia/homescreen/apps_menu/items/ItemStructure;Lcom/nokia/homescreen/apps_menu/items/ItemStructure;)Z

    move-result v10

    if-eqz v10, :cond_normal_drop

    iget-object v9, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mScroll:Lcom/nokia/homescreen/views/CustomScrollView;

    if-eqz v9, :cond_drop_scroll_done

    iget-object v9, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mScroll:Lcom/nokia/homescreen/views/CustomScrollView;

    invoke-virtual {v9}, Lcom/nokia/homescreen/views/CustomScrollView;->stopAutoScroll()V

    :cond_drop_scroll_done
    const/4 v6, 0x1

    goto/16 :goto_0

    :cond_normal_drop
    .line 633
    invoke-direct {p0}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->findDragTarget()V

    .line 634
    invoke-direct {p0}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->insertWhenDrageEnded()V

    .line 635
    const/4 v6, 0x1

    .line 636
    goto/16 :goto_0

    .line 639
    :pswitch_5
    invoke-virtual {p2}, Landroid/view/DragEvent;->getX()F

    move-result v9

    float-to-int v9, v9

    iput v9, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mDragCurrentX:I

    .line 640
    invoke-virtual {p2}, Landroid/view/DragEvent;->getY()F

    move-result v9

    float-to-int v9, v9

    iput v9, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mDragCurrentY:I

    .line 642
    iget-object v9, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mDragTimer:Ljava/util/Timer;

    if-eqz v9, :cond_d

    .line 643
    iget-object v9, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mDragTimer:Ljava/util/Timer;

    invoke-virtual {v9}, Ljava/util/Timer;->cancel()V

    .line 645
    :cond_d
    iget-object v9, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mDragItem:Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    if-eqz v9, :cond_0

    iget-object v9, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mRows:Ljava/util/ArrayList;

    if-eqz v9, :cond_0

    invoke-virtual {v9}, Ljava/util/ArrayList;->size()I

    move-result v9

    if-lez v9, :cond_0

    iget-object v9, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mScroll:Lcom/nokia/homescreen/views/CustomScrollView;

    if-eqz v9, :cond_0

    iget v9, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mDragCurrentY:I

    iget v10, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mStatusAreaHeight:I

    if-gt v9, v10, :cond_f

    .line 646
    iget v10, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mTempRow:I

    iget-object v9, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mRows:Ljava/util/ArrayList;

    const/4 v11, 0x0

    invoke-virtual {v9, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;

    invoke-virtual {v9}, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->getIndex()I

    move-result v9

    if-eq v10, v9, :cond_e

    .line 647
    iget-object v9, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mRows:Ljava/util/ArrayList;

    const/4 v10, 0x0

    invoke-virtual {v9, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;

    const/4 v10, 0x1

    iget-object v11, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mDragItem:Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    iget v11, v11, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->height:I

    invoke-direct {p0, v9, v10, v11}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->insertTempRow(Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;ZI)Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;

    move-result-object v9

    invoke-direct {p0, v9}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->setDragTarget(Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;)V

    .line 649
    :cond_e
    iget-object v9, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mScroll:Lcom/nokia/homescreen/views/CustomScrollView;

    const/4 v10, 0x0

    invoke-virtual {v9, v10}, Lcom/nokia/homescreen/views/CustomScrollView;->startAutoScroll(Z)V

    goto/16 :goto_0

    .line 650
    :cond_f
    iget v9, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mDragCurrentY:I

    iget-object v10, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mScroll:Lcom/nokia/homescreen/views/CustomScrollView;

    invoke-virtual {v10}, Landroid/view/View;->getHeight()I

    move-result v10

    if-lt v9, v10, :cond_0

    .line 651
    iget v10, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mTempRow:I

    iget-object v9, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mRows:Ljava/util/ArrayList;

    iget-object v11, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mRows:Ljava/util/ArrayList;

    invoke-virtual {v11}, Ljava/util/ArrayList;->size()I

    move-result v11

    add-int/lit8 v11, v11, -0x1

    invoke-virtual {v9, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;

    invoke-virtual {v9}, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->getIndex()I

    move-result v9

    if-eq v10, v9, :cond_10

    .line 652
    iget-object v9, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mRows:Ljava/util/ArrayList;

    iget-object v10, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mRows:Ljava/util/ArrayList;

    invoke-virtual {v10}, Ljava/util/ArrayList;->size()I

    move-result v10

    add-int/lit8 v10, v10, -0x1

    invoke-virtual {v9, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;

    const/4 v10, 0x0

    iget-object v11, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mDragItem:Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    iget v11, v11, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->height:I

    invoke-direct {p0, v9, v10, v11}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->insertTempRow(Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;ZI)Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;

    move-result-object v9

    invoke-direct {p0, v9}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->setDragTarget(Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;)V

    .line 654
    :cond_10
    iget-object v9, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mScroll:Lcom/nokia/homescreen/views/CustomScrollView;

    const/4 v10, 0x1

    invoke-virtual {v9, v10}, Lcom/nokia/homescreen/views/CustomScrollView;->startAutoScroll(Z)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto/16 :goto_0

    .line 519
    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_3
        :pswitch_4
        :pswitch_1
        :pswitch_2
        :pswitch_5
    .end packed-switch
.end method

.method public onMeasure(II)V
    .locals 4
    .param p1, "widthMeasure"    # I
    .param p2, "heightMeasure"    # I

    .prologue
    .line 213
    invoke-super {p0, p1, p2}, Lcom/nokia/homescreen/views/ContentView;->onMeasure(II)V

    .line 216
    iget-object v2, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mDragItem:Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    if-nez v2, :cond_0

    iget-object v2, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mToBeFocusedAfterDrag:Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    if-eqz v2, :cond_1

    .line 217
    :cond_0
    iget-object v2, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mRows:Ljava/util/ArrayList;

    iget-object v3, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mRows:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;

    .line 218
    .local v0, "lastRow":Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;
    invoke-virtual {v0}, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->getBaseline()I

    move-result v2

    invoke-virtual {v0}, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->getHeight()I

    move-result v3

    add-int/2addr v2, v3

    invoke-virtual {p0}, Landroid/view/View;->getSuggestedMinimumHeight()I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 220
    .local v1, "newHeight":I
    iget v2, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mToolBarHeight:I

    add-int/2addr v1, v2

    .line 221
    invoke-virtual {p0}, Landroid/view/View;->getMeasuredWidthAndState()I

    move-result v2

    invoke-virtual {p0, v2, v1}, Landroid/view/View;->setMeasuredDimension(II)V

    .line 223
    .end local v0    # "lastRow":Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;
    .end local v1    # "newHeight":I
    :cond_1
    return-void
.end method

.method public reloadGridConfig()V
    .locals 2

    .prologue
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/nokia/homescreen/apps_menu/HomeConfig;->getGridColumns(Landroid/content/Context;)I

    move-result v1

    iput v1, p0, Lcom/nokia/homescreen/views/ContentView;->mColumns:I

    invoke-static {v0}, Lcom/nokia/homescreen/apps_menu/HomeConfig;->getTileCellSize(Landroid/content/Context;)I

    move-result v1

    iput v1, p0, Lcom/nokia/homescreen/views/ContentView;->mCellSize:I

    invoke-static {v0}, Lcom/nokia/homescreen/apps_menu/HomeConfig;->getGridMenuMargin(Landroid/content/Context;)I

    move-result v1

    iput v1, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mMenuMargin:I

    return-void
.end method

.method public refresh()V
    .locals 2

    .prologue
    .line 197
    invoke-super {p0}, Lcom/nokia/homescreen/views/ContentView;->refresh()V

    .line 198
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mDragItem:Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    .line 199
    const/4 v1, -0x1

    iput v1, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->activeItemIndex:I

    .line 200
    iget-object v1, p0, Lcom/nokia/homescreen/views/ContentView;->mAdapter:Lcom/nokia/homescreen/apps_menu/AppsMenuAdapter;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Landroid/support/v4/widget/CursorAdapter;->getCount()I

    move-result v1

    if-lez v1, :cond_0

    .line 201
    invoke-direct {p0}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->buildFormations()V

    .line 202
    invoke-virtual {p0}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->arrangeItems()V

    .line 204
    :cond_0
    iget-boolean v1, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mFirstDraw:Z

    if-eqz v1, :cond_1

    .line 205
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.nokia.homescreen.REMOVE_WAIT_TXT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 206
    .local v0, "intent":Landroid/content/Intent;
    iget-object v1, p0, Landroid/view/View;->mContext:Landroid/content/Context;

    invoke-static {v1}, Landroid/support/v4/content/LocalBroadcastManager;->getInstance(Landroid/content/Context;)Landroid/support/v4/content/LocalBroadcastManager;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/support/v4/content/LocalBroadcastManager;->sendBroadcast(Landroid/content/Intent;)Z

    .line 207
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mFirstDraw:Z

    .line 209
    .end local v0    # "intent":Landroid/content/Intent;
    :cond_1
    return-void
.end method

.method public resizeScroll(Lcom/nokia/homescreen/apps_menu/items/ItemStructure;I)I
    .locals 10
    .param p1, "changedItem"    # Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    .param p2, "amount"    # I

    .prologue
    const/4 v9, 0x0

    .line 282
    iget-object v6, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mScroll:Lcom/nokia/homescreen/views/CustomScrollView;

    invoke-virtual {v6}, Landroid/view/View;->getScrollY()I

    move-result v5

    .line 283
    .local v5, "origPos":I
    iget-object v6, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mScroll:Lcom/nokia/homescreen/views/CustomScrollView;

    invoke-virtual {v6}, Landroid/view/View;->getScrollY()I

    .line 284
    iget-object v6, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mScroll:Lcom/nokia/homescreen/views/CustomScrollView;

    invoke-virtual {v6, v9, p2}, Landroid/view/View;->scrollBy(II)V

    .line 285
    if-gez p2, :cond_1

    .line 287
    iget-object v6, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mScroll:Lcom/nokia/homescreen/views/CustomScrollView;

    const/4 v7, -0x1

    invoke-virtual {v6, v7}, Landroid/view/View;->canScrollVertically(I)Z

    move-result v6

    if-nez v6, :cond_1

    .line 288
    iget v6, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mWidgetResizeMoveDownAmount:I

    add-int/2addr v6, p2

    iput v6, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mWidgetResizeMoveDownAmount:I

    .line 290
    const/4 v4, 0x0

    .local v4, "n":I
    :goto_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v6

    if-ge v4, v6, :cond_1

    .line 291
    invoke-virtual {p0, v4}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;

    .line 292
    .local v2, "item":Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;
    if-eqz v2, :cond_0

    .line 293
    invoke-virtual {v2}, Lcom/nokia/homescreen/views/ContentItemView;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    .line 294
    .local v0, "data":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    iget v6, v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->row:I

    iget v7, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->row:I

    if-lt v6, v7, :cond_0

    iget v6, v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->id:I

    iget v7, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->id:I

    if-eq v6, v7, :cond_0

    .line 295
    iget-object v6, p0, Lcom/nokia/homescreen/views/ContentView;->mAssignedPos:Landroid/util/SparseArray;

    iget v7, v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->id:I

    invoke-virtual {v6, v7}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Point;

    .line 296
    .local v1, "dest":Landroid/graphics/Point;
    if-eqz v1, :cond_0

    .line 297
    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    check-cast v3, Landroid/widget/RelativeLayout$LayoutParams;

    .line 298
    .local v3, "lp":Landroid/widget/RelativeLayout$LayoutParams;
    if-eqz v3, :cond_0

    .line 299
    iget v6, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mMenuMargin:I

    iget v7, v1, Landroid/graphics/Point;->x:I

    add-int/2addr v6, v7

    iget v7, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mTopMargin:I

    iget v8, v1, Landroid/graphics/Point;->y:I

    add-int/2addr v7, v8

    iget v8, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mWidgetResizeMoveDownAmount:I

    sub-int/2addr v7, v8

    invoke-virtual {v3, v6, v7, v9, v9}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    .line 290
    .end local v0    # "data":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    .end local v1    # "dest":Landroid/graphics/Point;
    .end local v3    # "lp":Landroid/widget/RelativeLayout$LayoutParams;
    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 307
    .end local v2    # "item":Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;
    .end local v4    # "n":I
    :cond_1
    iget-object v6, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mScroll:Lcom/nokia/homescreen/views/CustomScrollView;

    invoke-virtual {v6}, Landroid/view/View;->getScrollY()I

    move-result v6

    sub-int v6, v5, v6

    return v6
.end method

.method public saveEntryAction()V
    .locals 1

    .prologue
    .line 188
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mDragItem:Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    if-eqz v0, :cond_0

    .line 190
    invoke-direct {p0}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->insertWhenDrageEnded()V

    .line 193
    :cond_0
    return-void
.end method

.method public setActiveItem(Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;ZZ)V
    .locals 6
    .param p1, "item"    # Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;
    .param p2, "longTap"    # Z
    .param p3, "pinned"    # Z

    .prologue
    .line 165
    const/4 v4, 0x0

    invoke-direct {p0, v4}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->placeItems(Z)V

    .line 166
    if-eqz p1, :cond_2

    .line 167
    invoke-virtual {p1}, Lcom/nokia/homescreen/views/ContentItemView;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    .line 168
    .local v0, "desc":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    if-eqz v0, :cond_3

    .line 169
    if-nez p2, :cond_0

    if-nez p3, :cond_0

    .line 170
    const/4 v4, 0x1

    iput-boolean v4, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mScrollActiveVisible:Z

    .line 171
    invoke-virtual {p0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v4

    iget-object v5, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mPreDrawListener:Landroid/view/ViewTreeObserver$OnPreDrawListener;

    invoke-virtual {v4, v5}, Landroid/view/ViewTreeObserver;->addOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    .line 173
    :cond_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3

    .line 174
    .local v3, "size":I
    const/4 v2, 0x0

    .local v2, "n":I
    :goto_0
    if-ge v2, v3, :cond_3

    .line 175
    invoke-virtual {p0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;

    .line 176
    .local v1, "menuItem":Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;
    invoke-virtual {v1}, Lcom/nokia/homescreen/views/ContentItemView;->getTag()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    iget v4, v4, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->id:I

    iget v5, v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->id:I

    if-ne v4, v5, :cond_1

    .line 177
    iput v2, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->activeItemIndex:I

    .line 174
    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 182
    .end local v0    # "desc":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    .end local v1    # "menuItem":Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;
    .end local v2    # "n":I
    .end local v3    # "size":I
    :cond_2
    const/4 v4, -0x1

    iput v4, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->activeItemIndex:I

    .line 184
    :cond_3
    return-void
.end method

.method public setScroller(Lcom/nokia/homescreen/views/CustomScrollView;)V
    .locals 2
    .param p1, "scroll"    # Lcom/nokia/homescreen/views/CustomScrollView;

    .prologue
    .line 133
    iput-object p1, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mScroll:Lcom/nokia/homescreen/views/CustomScrollView;

    .line 135
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mScroll:Lcom/nokia/homescreen/views/CustomScrollView;

    new-instance v1, Lcom/nokia/homescreen/apps_menu/MenuGridView$2;

    invoke-direct {v1, p0}, Lcom/nokia/homescreen/apps_menu/MenuGridView$2;-><init>(Lcom/nokia/homescreen/apps_menu/MenuGridView;)V

    invoke-virtual {v0, v1}, Lcom/nokia/homescreen/views/CustomScrollView;->setScrollViewListener(Lcom/nokia/homescreen/views/CustomScrollView$ScrollViewListener;)V

    .line 158
    return-void
.end method

.method public setShadow(Landroid/view/View$DragShadowBuilder;)V
    .locals 0
    .param p1, "shadow"    # Landroid/view/View$DragShadowBuilder;

    .prologue
    .line 161
    iput-object p1, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mShadow:Landroid/view/View$DragShadowBuilder;

    .line 162
    return-void
.end method

.method public startAnimation()V
    .locals 6

    .prologue
    .line 745
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mAnimationTimer:Ljava/util/Timer;

    if-nez v0, :cond_0

    .line 746
    new-instance v0, Ljava/util/Timer;

    invoke-direct {v0}, Ljava/util/Timer;-><init>()V

    iput-object v0, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mAnimationTimer:Ljava/util/Timer;

    .line 747
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mAnimationTimer:Ljava/util/Timer;

    new-instance v1, Lcom/nokia/homescreen/apps_menu/MenuGridView$5;

    invoke-direct {v1, p0}, Lcom/nokia/homescreen/apps_menu/MenuGridView$5;-><init>(Lcom/nokia/homescreen/apps_menu/MenuGridView;)V

    const-wide/16 v2, 0x0

    const-wide/16 v4, 0xf

    invoke-virtual/range {v0 .. v5}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;JJ)V

    .line 754
    :cond_0
    return-void
.end method

.method public tileResized(Lcom/nokia/homescreen/apps_menu/items/ItemStructure;)V
    .locals 4
    .param p1, "data"    # Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    .prologue
    const/4 v3, 0x1

    .line 261
    iget v1, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->row:I

    .line 262
    .local v1, "changedRowIndex":I
    iget-object v2, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mRows:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;

    .line 264
    .local v0, "changedRow":Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;
    invoke-virtual {v0, p1}, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->tileResized(Lcom/nokia/homescreen/apps_menu/items/ItemStructure;)V

    .line 265
    iput-boolean v3, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mUpdate:Z

    .line 266
    invoke-direct {p0, v3}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->arrangeItems(Z)V

    .line 267
    return-void
.end method

.method public widgetResized(Lcom/nokia/homescreen/apps_menu/items/ItemStructure;)V
    .locals 4
    .param p1, "changedItem"    # Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    .prologue
    const/4 v3, 0x1

    .line 270
    iget-object v1, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mRows:Ljava/util/ArrayList;

    iget v2, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->row:I

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;

    .line 272
    .local v0, "row":Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;
    if-eqz v0, :cond_0

    .line 273
    invoke-virtual {v0, p1}, Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;->widgetResized(Lcom/nokia/homescreen/apps_menu/items/ItemStructure;)V

    .line 274
    iput-object p1, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mToBeFocused:Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    .line 275
    iput-boolean v3, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mUpdate:Z

    .line 276
    invoke-direct {p0, v3}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->arrangeItems(Z)V

    .line 278
    :cond_0
    const/4 v1, 0x0

    iput v1, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mWidgetResizeMoveDownAmount:I

    .line 279
    return-void
.end method

.method private findMergeTarget(II)Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    .locals 10
    .param p1, "dropX"    # I
    .param p2, "dropY"    # I

    .prologue
    const/4 v3, 0x0

    iget-object v4, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mDragItem:Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    if-eqz v4, :cond_ret_null

    # Only allow dragging an app shortcut (type = 1) to merge
    iget v4, v4, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->type:I

    const/4 v5, 0x1

    if-eq v4, v5, :cond_scan_start

    return-object v3

    :cond_scan_start
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_loop
    if-ge v1, v0, :cond_ret_null

    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    if-eqz v2, :cond_next

    invoke-virtual {v2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v3

    instance-of v4, v3, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    if-eqz v4, :cond_next

    check-cast v3, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    # Skip self and invalid IDs
    iget v4, v3, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->id:I

    if-lez v4, :cond_next

    iget-object v5, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mDragItem:Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    if-eqz v5, :cond_ret_null

    iget v5, v5, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->id:I

    if-lez v5, :cond_ret_null

    if-eq v4, v5, :cond_next

    # Accept only app shortcut (type = 1) or existing folder (type = 5)
    iget v4, v3, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->type:I

    const/4 v5, 0x1

    if-eq v4, v5, :cond_type_ok

    const/4 v5, 0x5

    if-eq v4, v5, :cond_type_ok

    goto :cond_next

    :cond_type_ok
    invoke-virtual {v2}, Landroid/view/View;->getWidth()I

    move-result v6

    invoke-virtual {v2}, Landroid/view/View;->getHeight()I

    move-result v7

    if-lez v6, :cond_next

    if-lez v7, :cond_next

    # Actual left/top including any active translation animation
    invoke-virtual {v2}, Landroid/view/View;->getLeft()I

    move-result v4

    invoke-virtual {v2}, Landroid/view/View;->getTranslationX()F

    move-result v5

    float-to-int v5, v5

    add-int/2addr v4, v5

    invoke-virtual {v2}, Landroid/view/View;->getTop()I

    move-result v5

    invoke-virtual {v2}, Landroid/view/View;->getTranslationY()F

    move-result v8

    float-to-int v8, v8

    add-int/2addr v5, v8

    # Inner 50% x 50% center drop zone (25% margin on each edge)
    ushr-int/lit8 v8, v6, 0x2

    ushr-int/lit8 v9, v7, 0x2

    add-int/2addr v4, v8

    if-lt p1, v4, :cond_next

    sub-int/2addr v4, v8

    add-int/2addr v4, v6

    sub-int/2addr v4, v8

    if-gt p1, v4, :cond_next

    add-int/2addr v5, v9

    if-lt p2, v5, :cond_next

    sub-int/2addr v5, v9

    add-int/2addr v5, v7

    sub-int/2addr v5, v9

    if-gt p2, v5, :cond_next

    return-object v3

    :cond_next
    add-int/lit8 v1, v1, 0x1

    goto :goto_loop

    :cond_ret_null
    const/4 v3, 0x0

    return-object v3
.end method

.method private mergeItemsIntoFolder(Lcom/nokia/homescreen/apps_menu/items/ItemStructure;Lcom/nokia/homescreen/apps_menu/items/ItemStructure;)Z
    .locals 6
    .param p1, "dragItem"    # Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    .param p2, "targetItem"    # Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    .prologue
    const/4 v0, 0x0

    if-eqz p1, :cond_ret_false

    if-eqz p2, :cond_ret_false

    iget-object v1, p0, Landroid/view/View;->mContext:Landroid/content/Context;

    if-eqz v1, :cond_ret_false

    iget v3, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->type:I

    const/4 v4, 0x1

    if-eq v3, v4, :cond_drag_ok

    return v0

    :cond_drag_ok
    iget v5, p2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->type:I

    if-eq v5, v4, :cond_target_ok

    const/4 v3, 0x5

    if-eq v5, v3, :cond_target_ok

    return v0

    :cond_target_ok
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v2

    const-string v3, "vi"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_en_name

    const-string v2, "Th\u01b0 m\u1ee5c"

    goto :goto_name_ready

    :cond_en_name
    const-string v2, "Folder"

    :goto_name_ready
    invoke-static {v1}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->getInstance(Landroid/content/Context;)Lcom/nokia/homescreen/apps_menu/AppsMenuContent;

    move-result-object v0

    if-nez v0, :cond_storage_ok

    const/4 v0, 0x0

    return v0

    :cond_storage_ok
    iget v3, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->id:I

    iget v4, p2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->id:I

    if-lez v3, :cond_ret_false

    if-lez v4, :cond_ret_false

    if-eq v3, v4, :cond_ret_false

    invoke-virtual {v0, v3, v4, v5, v2}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->mergeIntoFolder(IIILjava/lang/String;)I

    move-result v1

    if-gtz v1, :cond_merge_ok

    const/4 v0, 0x0

    return v0

    :cond_merge_ok
    # CRITICAL FC FIX: reset activeItemIndex & drag state BEFORE removeView
    # so ViewGroup.dispatchDraw/getChildDrawingOrder never accesses a null slot
    const/4 v2, -0x1

    iput v2, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->activeItemIndex:I

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mDragItem:Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    iput-object v1, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mDragTarget:Lcom/nokia/homescreen/apps_menu/MenuGridView$Formation;

    iput v2, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mDragCurrentX:I

    iput v2, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mDragCurrentY:I

    iget-object v1, p0, Lcom/nokia/homescreen/apps_menu/MenuGridView;->mDragOffset:Landroid/graphics/Point;

    if-eqz v1, :cond_no_off_rst

    const/4 v2, 0x0

    iput v2, v1, Landroid/graphics/Point;->x:I

    iput v2, v1, Landroid/graphics/Point;->y:I

    const/4 v2, -0x1

    :cond_no_off_rst
    # Remove merged app views BEFORE notifyChanged so updatePositions cannot resurrect them
    iput v2, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posX:I

    iput v2, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posY:I

    invoke-virtual {p0, v3}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->getItemView(I)Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;

    move-result-object v3

    if-eqz v3, :cond_no_drag_view

    invoke-virtual {p0, v3}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_no_drag_view
    const/4 v3, 0x1

    if-ne v5, v3, :cond_not_shortcut_target

    iput v2, p2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posX:I

    iput v2, p2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posY:I

    invoke-virtual {p0, v4}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->getItemView(I)Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;

    move-result-object v3

    if-eqz v3, :cond_not_shortcut_target

    invoke-virtual {p0, v3}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_not_shortcut_target
    invoke-direct {p0}, Lcom/nokia/homescreen/apps_menu/MenuGridView;->removeTempRow()V

    # Reason 3, itemId -1 -> clears adapter cache so folder preview thumbnail rebuilds immediately
    const/4 v3, 0x3

    invoke-virtual {v0, v3, v2}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->notifyChanged(II)V

    const/4 v0, 0x1

    return v0

    :cond_ret_false
    const/4 v0, 0x0

    return v0
.end method
