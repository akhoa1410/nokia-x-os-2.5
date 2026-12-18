.class public Lcom/android/settings/widget/BounceViewPager;
.super Landroid/support/v4/view/ViewPager;
.source "BounceViewPager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/settings/widget/BounceViewPager$1;,
        Lcom/android/settings/widget/BounceViewPager$MyOnPageChangeListener;,
        Lcom/android/settings/widget/BounceViewPager$OverscrollEffect;
    }
.end annotation


# instance fields
.field private mActivePointerId:I

.field private final mCamera:Landroid/graphics/Camera;

.field private mContext:Landroid/content/Context;

.field private mLastMotionX:F

.field private mLastPosition:I

.field private mOverscrollAnimationDuration:I

.field private mOverscrollDistance:I

.field private final mOverscrollEffect:Lcom/android/settings/widget/BounceViewPager$OverscrollEffect;

.field private mScrollListener:Landroid/support/v4/view/ViewPager$OnPageChangeListener;

.field private mScrollPosition:I

.field private mScrollPositionOffset:F

.field private mScrollXOffset:I

.field private mTouchSlop:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    const/4 v1, 0x0

    .line 146
    invoke-direct {p0, p1}, Landroid/support/v4/view/ViewPager;-><init>(Landroid/content/Context;)V

    .line 121
    new-instance v0, Lcom/android/settings/widget/BounceViewPager$OverscrollEffect;

    invoke-direct {v0, p0, v1}, Lcom/android/settings/widget/BounceViewPager$OverscrollEffect;-><init>(Lcom/android/settings/widget/BounceViewPager;Lcom/android/settings/widget/BounceViewPager$1;)V

    iput-object v0, p0, Lcom/android/settings/widget/BounceViewPager;->mOverscrollEffect:Lcom/android/settings/widget/BounceViewPager$OverscrollEffect;

    .line 122
    new-instance v0, Landroid/graphics/Camera;

    invoke-direct {v0}, Landroid/graphics/Camera;-><init>()V

    iput-object v0, p0, Lcom/android/settings/widget/BounceViewPager;->mCamera:Landroid/graphics/Camera;

    .line 189
    const/4 v0, 0x0

    iput v0, p0, Lcom/android/settings/widget/BounceViewPager;->mLastPosition:I

    .line 147
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->setStaticTransformationsEnabled(Z)V

    .line 148
    new-instance v0, Lcom/android/settings/widget/BounceViewPager$MyOnPageChangeListener;

    invoke-direct {v0, p0, v1}, Lcom/android/settings/widget/BounceViewPager$MyOnPageChangeListener;-><init>(Lcom/android/settings/widget/BounceViewPager;Lcom/android/settings/widget/BounceViewPager$1;)V

    invoke-super {p0, v0}, Landroid/support/v4/view/ViewPager;->setOnPageChangeListener(Landroid/support/v4/view/ViewPager$OnPageChangeListener;)V

    .line 149
    iput-object p1, p0, Lcom/android/settings/widget/BounceViewPager;->mContext:Landroid/content/Context;

    .line 150
    invoke-direct {p0}, Lcom/android/settings/widget/BounceViewPager;->init()V

    .line 151
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;

    .prologue
    const/4 v1, 0x0

    .line 138
    invoke-direct {p0, p1, p2}, Landroid/support/v4/view/ViewPager;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 121
    new-instance v0, Lcom/android/settings/widget/BounceViewPager$OverscrollEffect;

    invoke-direct {v0, p0, v1}, Lcom/android/settings/widget/BounceViewPager$OverscrollEffect;-><init>(Lcom/android/settings/widget/BounceViewPager;Lcom/android/settings/widget/BounceViewPager$1;)V

    iput-object v0, p0, Lcom/android/settings/widget/BounceViewPager;->mOverscrollEffect:Lcom/android/settings/widget/BounceViewPager$OverscrollEffect;

    .line 122
    new-instance v0, Landroid/graphics/Camera;

    invoke-direct {v0}, Landroid/graphics/Camera;-><init>()V

    iput-object v0, p0, Lcom/android/settings/widget/BounceViewPager;->mCamera:Landroid/graphics/Camera;

    .line 189
    const/4 v0, 0x0

    iput v0, p0, Lcom/android/settings/widget/BounceViewPager;->mLastPosition:I

    .line 139
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->setStaticTransformationsEnabled(Z)V

    .line 140
    new-instance v0, Lcom/android/settings/widget/BounceViewPager$MyOnPageChangeListener;

    invoke-direct {v0, p0, v1}, Lcom/android/settings/widget/BounceViewPager$MyOnPageChangeListener;-><init>(Lcom/android/settings/widget/BounceViewPager;Lcom/android/settings/widget/BounceViewPager$1;)V

    invoke-super {p0, v0}, Landroid/support/v4/view/ViewPager;->setOnPageChangeListener(Landroid/support/v4/view/ViewPager$OnPageChangeListener;)V

    .line 141
    iput-object p1, p0, Lcom/android/settings/widget/BounceViewPager;->mContext:Landroid/content/Context;

    .line 142
    invoke-direct {p0}, Lcom/android/settings/widget/BounceViewPager;->init()V

    .line 143
    return-void
.end method

.method static synthetic access$000(Lcom/android/settings/widget/BounceViewPager;)I
    .locals 1
    .param p0, "x0"    # Lcom/android/settings/widget/BounceViewPager;

    .prologue
    .line 37
    iget v0, p0, Lcom/android/settings/widget/BounceViewPager;->mLastPosition:I

    return v0
.end method

.method static synthetic access$002(Lcom/android/settings/widget/BounceViewPager;I)I
    .locals 0
    .param p0, "x0"    # Lcom/android/settings/widget/BounceViewPager;
    .param p1, "x1"    # I

    .prologue
    .line 37
    iput p1, p0, Lcom/android/settings/widget/BounceViewPager;->mLastPosition:I

    return p1
.end method

.method static synthetic access$100(Lcom/android/settings/widget/BounceViewPager;I)V
    .locals 0
    .param p0, "x0"    # Lcom/android/settings/widget/BounceViewPager;
    .param p1, "x1"    # I

    .prologue
    .line 37
    invoke-direct {p0, p1}, Lcom/android/settings/widget/BounceViewPager;->invalidateVisibleChilds(I)V

    return-void
.end method

.method static synthetic access$300(Lcom/android/settings/widget/BounceViewPager;)I
    .locals 1
    .param p0, "x0"    # Lcom/android/settings/widget/BounceViewPager;

    .prologue
    .line 37
    iget v0, p0, Lcom/android/settings/widget/BounceViewPager;->mOverscrollAnimationDuration:I

    return v0
.end method

.method static synthetic access$400(Lcom/android/settings/widget/BounceViewPager;)I
    .locals 1
    .param p0, "x0"    # Lcom/android/settings/widget/BounceViewPager;

    .prologue
    .line 37
    iget v0, p0, Lcom/android/settings/widget/BounceViewPager;->mScrollPosition:I

    return v0
.end method

.method static synthetic access$402(Lcom/android/settings/widget/BounceViewPager;I)I
    .locals 0
    .param p0, "x0"    # Lcom/android/settings/widget/BounceViewPager;
    .param p1, "x1"    # I

    .prologue
    .line 37
    iput p1, p0, Lcom/android/settings/widget/BounceViewPager;->mScrollPosition:I

    return p1
.end method

.method static synthetic access$700(Lcom/android/settings/widget/BounceViewPager;)Landroid/support/v4/view/ViewPager$OnPageChangeListener;
    .locals 1
    .param p0, "x0"    # Lcom/android/settings/widget/BounceViewPager;

    .prologue
    .line 37
    iget-object v0, p0, Lcom/android/settings/widget/BounceViewPager;->mScrollListener:Landroid/support/v4/view/ViewPager$OnPageChangeListener;

    return-object v0
.end method

.method static synthetic access$802(Lcom/android/settings/widget/BounceViewPager;F)F
    .locals 0
    .param p0, "x0"    # Lcom/android/settings/widget/BounceViewPager;
    .param p1, "x1"    # F

    .prologue
    .line 37
    iput p1, p0, Lcom/android/settings/widget/BounceViewPager;->mScrollPositionOffset:F

    return p1
.end method

.method private edgeEffectAllowed()Z
    .locals 4

    .prologue
    const/4 v2, 0x1

    .line 338
    invoke-virtual {p0}, Landroid/support/v4/view/ViewPager;->getAdapter()Landroid/support/v4/view/PagerAdapter;

    move-result-object v0

    .line 339
    .local v0, "adapter":Landroid/support/v4/view/PagerAdapter;
    invoke-virtual {p0}, Landroid/view/View;->getOverScrollMode()I

    move-result v1

    .line 340
    .local v1, "overScrollMode":I
    if-eqz v1, :cond_0

    if-ne v1, v2, :cond_1

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/support/v4/view/PagerAdapter;->getCount()I

    move-result v3

    if-le v3, v2, :cond_1

    :cond_0
    :goto_0
    return v2

    :cond_1
    const/4 v2, 0x0

    goto :goto_0
.end method

.method private init()V
    .locals 2

    .prologue
    .line 154
    iget-object v1, p0, Lcom/android/settings/widget/BounceViewPager;->mContext:Landroid/content/Context;

    invoke-static {v1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v0

    .line 155
    .local v0, "configuration":Landroid/view/ViewConfiguration;
    invoke-virtual {v0}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result v1

    iput v1, p0, Lcom/android/settings/widget/BounceViewPager;->mTouchSlop:I

    .line 156
    invoke-virtual {v0}, Landroid/view/ViewConfiguration;->getScaledOverscrollDistance()I

    move-result v1

    iput v1, p0, Lcom/android/settings/widget/BounceViewPager;->mOverscrollDistance:I

    .line 157
    const/16 v1, 0xfa

    iput v1, p0, Lcom/android/settings/widget/BounceViewPager;->mOverscrollAnimationDuration:I

    .line 158
    return-void
.end method

.method private invalidateVisibleChilds(I)V
    .locals 2
    .param p1, "position"    # I

    .prologue
    .line 182
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 183
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->invalidate()V

    .line 182
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 186
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    .line 187
    return-void
.end method


# virtual methods
.method protected getChildStaticTransformation(Landroid/view/View;Landroid/view/animation/Transformation;)Z
    .locals 12
    .param p1, "child"    # Landroid/view/View;
    .param p2, "t"    # Landroid/view/animation/Transformation;

    .prologue
    const/4 v7, 0x1

    const/high16 v9, 0x3f800000    # 1.0f

    const/4 v6, 0x0

    const/4 v11, 0x0

    const/high16 v8, -0x40800000    # -1.0f

    .line 346
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v10

    if-nez v10, :cond_1

    .line 382
    :cond_0
    :goto_0
    return v6

    .line 349
    :cond_1
    invoke-virtual {p0}, Landroid/support/v4/view/ViewPager;->getCurrentItem()I

    move-result v4

    .line 350
    .local v4, "position":I
    if-eqz v4, :cond_2

    invoke-virtual {p0}, Landroid/support/v4/view/ViewPager;->getAdapter()Landroid/support/v4/view/PagerAdapter;

    move-result-object v10

    invoke-virtual {v10}, Landroid/support/v4/view/PagerAdapter;->getCount()I

    move-result v10

    add-int/lit8 v10, v10, -0x1

    if-ne v4, v10, :cond_3

    :cond_2
    move v2, v7

    .line 353
    .local v2, "isFirstOrLast":Z
    :goto_1
    iget-object v10, p0, Lcom/android/settings/widget/BounceViewPager;->mOverscrollEffect:Lcom/android/settings/widget/BounceViewPager$OverscrollEffect;

    invoke-static {v10}, Lcom/android/settings/widget/BounceViewPager$OverscrollEffect;->access$1000(Lcom/android/settings/widget/BounceViewPager$OverscrollEffect;)Z

    move-result v10

    if-eqz v10, :cond_0

    if-eqz v2, :cond_0

    .line 354
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v6

    div-int/lit8 v6, v6, 0x2

    int-to-float v0, v6

    .line 355
    .local v0, "dx":F
    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v6

    div-int/lit8 v1, v6, 0x2

    .line 358
    .local v1, "dy":I
    iget-object v6, p0, Lcom/android/settings/widget/BounceViewPager;->mOverscrollEffect:Lcom/android/settings/widget/BounceViewPager$OverscrollEffect;

    invoke-static {v6}, Lcom/android/settings/widget/BounceViewPager$OverscrollEffect;->access$1100(Lcom/android/settings/widget/BounceViewPager$OverscrollEffect;)F

    move-result v6

    cmpg-float v6, v6, v11

    if-gez v6, :cond_5

    .line 359
    iget-object v6, p0, Lcom/android/settings/widget/BounceViewPager;->mOverscrollEffect:Lcom/android/settings/widget/BounceViewPager$OverscrollEffect;

    invoke-static {v6}, Lcom/android/settings/widget/BounceViewPager$OverscrollEffect;->access$1100(Lcom/android/settings/widget/BounceViewPager$OverscrollEffect;)F

    move-result v6

    cmpg-float v6, v6, v8

    if-gez v6, :cond_4

    move v6, v8

    :goto_2
    mul-float v3, v8, v6

    .line 368
    .local v3, "overscrollCoefficient":F
    :goto_3
    invoke-virtual {p2}, Landroid/view/animation/Transformation;->getMatrix()Landroid/graphics/Matrix;

    move-result-object v6

    invoke-virtual {v6}, Landroid/graphics/Matrix;->reset()V

    .line 369
    iget v6, p0, Lcom/android/settings/widget/BounceViewPager;->mOverscrollDistance:I

    int-to-float v6, v6

    mul-float v5, v6, v3

    .line 372
    .local v5, "translateX":F
    iget-object v6, p0, Lcom/android/settings/widget/BounceViewPager;->mCamera:Landroid/graphics/Camera;

    invoke-virtual {v6}, Landroid/graphics/Camera;->save()V

    .line 373
    iget-object v6, p0, Lcom/android/settings/widget/BounceViewPager;->mCamera:Landroid/graphics/Camera;

    invoke-virtual {v6, v5, v11, v11}, Landroid/graphics/Camera;->translate(FFF)V

    .line 374
    iget-object v6, p0, Lcom/android/settings/widget/BounceViewPager;->mCamera:Landroid/graphics/Camera;

    invoke-virtual {p2}, Landroid/view/animation/Transformation;->getMatrix()Landroid/graphics/Matrix;

    move-result-object v8

    invoke-virtual {v6, v8}, Landroid/graphics/Camera;->getMatrix(Landroid/graphics/Matrix;)V

    .line 375
    iget-object v6, p0, Lcom/android/settings/widget/BounceViewPager;->mCamera:Landroid/graphics/Camera;

    invoke-virtual {v6}, Landroid/graphics/Camera;->restore()V

    .line 376
    invoke-virtual {p2}, Landroid/view/animation/Transformation;->getMatrix()Landroid/graphics/Matrix;

    move-result-object v6

    neg-float v8, v0

    neg-int v9, v1

    int-to-float v9, v9

    invoke-virtual {v6, v8, v9}, Landroid/graphics/Matrix;->preTranslate(FF)Z

    .line 377
    invoke-virtual {p2}, Landroid/view/animation/Transformation;->getMatrix()Landroid/graphics/Matrix;

    move-result-object v6

    int-to-float v8, v1

    invoke-virtual {v6, v0, v8}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 379
    invoke-virtual {p1}, Landroid/view/View;->invalidate()V

    move v6, v7

    .line 380
    goto :goto_0

    .end local v0    # "dx":F
    .end local v1    # "dy":I
    .end local v2    # "isFirstOrLast":Z
    .end local v3    # "overscrollCoefficient":F
    .end local v5    # "translateX":F
    :cond_3
    move v2, v6

    .line 350
    goto :goto_1

    .line 359
    .restart local v0    # "dx":F
    .restart local v1    # "dy":I
    .restart local v2    # "isFirstOrLast":Z
    :cond_4
    iget-object v6, p0, Lcom/android/settings/widget/BounceViewPager;->mOverscrollEffect:Lcom/android/settings/widget/BounceViewPager$OverscrollEffect;

    invoke-static {v6}, Lcom/android/settings/widget/BounceViewPager$OverscrollEffect;->access$1100(Lcom/android/settings/widget/BounceViewPager$OverscrollEffect;)F

    move-result v6

    goto :goto_2

    .line 363
    :cond_5
    iget-object v6, p0, Lcom/android/settings/widget/BounceViewPager;->mOverscrollEffect:Lcom/android/settings/widget/BounceViewPager$OverscrollEffect;

    invoke-static {v6}, Lcom/android/settings/widget/BounceViewPager$OverscrollEffect;->access$1100(Lcom/android/settings/widget/BounceViewPager$OverscrollEffect;)F

    move-result v6

    cmpl-float v6, v6, v9

    if-lez v6, :cond_6

    move v6, v9

    :goto_4
    mul-float v3, v8, v6

    .restart local v3    # "overscrollCoefficient":F
    goto :goto_3

    .end local v3    # "overscrollCoefficient":F
    :cond_6
    iget-object v6, p0, Lcom/android/settings/widget/BounceViewPager;->mOverscrollEffect:Lcom/android/settings/widget/BounceViewPager$OverscrollEffect;

    invoke-static {v6}, Lcom/android/settings/widget/BounceViewPager$OverscrollEffect;->access$1100(Lcom/android/settings/widget/BounceViewPager$OverscrollEffect;)F

    move-result v6

    goto :goto_4
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 6
    .param p1, "ev"    # Landroid/view/MotionEvent;

    .prologue
    .line 226
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v3

    and-int/lit16 v0, v3, 0xff

    .line 227
    .local v0, "action":I
    sparse-switch v0, :sswitch_data_0

    .line 242
    :goto_0
    invoke-super {p0, p1}, Landroid/support/v4/view/ViewPager;->onInterceptTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v3

    return v3

    .line 229
    :sswitch_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    iput v3, p0, Lcom/android/settings/widget/BounceViewPager;->mLastMotionX:F

    .line 230
    const/4 v3, 0x0

    invoke-virtual {p1, v3}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v3

    iput v3, p0, Lcom/android/settings/widget/BounceViewPager;->mActivePointerId:I

    .line 231
    invoke-virtual {p0}, Landroid/support/v4/view/ViewPager;->getCurrentItem()I

    move-result v3

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v4

    invoke-virtual {p0}, Landroid/support/v4/view/ViewPager;->getPageMargin()I

    move-result v5

    add-int/2addr v4, v5

    mul-int/2addr v3, v4

    iput v3, p0, Lcom/android/settings/widget/BounceViewPager;->mScrollXOffset:I

    goto :goto_0

    .line 235
    :sswitch_1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionIndex()I

    move-result v1

    .line 236
    .local v1, "index":I
    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getX(I)F

    move-result v2

    .line 237
    .local v2, "x":F
    iput v2, p0, Lcom/android/settings/widget/BounceViewPager;->mLastMotionX:F

    .line 238
    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v3

    iput v3, p0, Lcom/android/settings/widget/BounceViewPager;->mActivePointerId:I

    goto :goto_0

    .line 227
    nop

    :sswitch_data_0
    .sparse-switch
        0x0 -> :sswitch_0
        0x5 -> :sswitch_1
    .end sparse-switch
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 22
    .param p1, "ev"    # Landroid/view/MotionEvent;

    .prologue
    .line 247
    const/4 v4, 0x0

    .line 249
    .local v4, "callSuper":Z
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v2

    .line 250
    .local v2, "action":I
    packed-switch v2, :pswitch_data_0

    .line 325
    :cond_0
    :goto_0
    :pswitch_0
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/android/settings/widget/BounceViewPager;->mOverscrollEffect:Lcom/android/settings/widget/BounceViewPager$OverscrollEffect;

    move-object/from16 v19, v0

    invoke-static/range {v19 .. v19}, Lcom/android/settings/widget/BounceViewPager$OverscrollEffect;->access$1000(Lcom/android/settings/widget/BounceViewPager$OverscrollEffect;)Z

    move-result v19

    if-eqz v19, :cond_5

    if-nez v4, :cond_5

    .line 326
    const/16 v19, 0x1

    .line 333
    :goto_1
    return v19

    .line 252
    :pswitch_1
    const/4 v4, 0x1

    .line 253
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getX()F

    move-result v19

    move/from16 v0, v19

    move-object/from16 v1, p0

    iput v0, v1, Lcom/android/settings/widget/BounceViewPager;->mLastMotionX:F

    .line 254
    const/16 v19, 0x0

    move-object/from16 v0, p1

    move/from16 v1, v19

    invoke-virtual {v0, v1}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v19

    move/from16 v0, v19

    move-object/from16 v1, p0

    iput v0, v1, Lcom/android/settings/widget/BounceViewPager;->mActivePointerId:I

    .line 255
    invoke-virtual/range {p0 .. p0}, Landroid/support/v4/view/ViewPager;->getCurrentItem()I

    move-result v19

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getWidth()I

    move-result v20

    invoke-virtual/range {p0 .. p0}, Landroid/support/v4/view/ViewPager;->getPageMargin()I

    move-result v21

    add-int v20, v20, v21

    mul-int v19, v19, v20

    move/from16 v0, v19

    move-object/from16 v1, p0

    iput v0, v1, Lcom/android/settings/widget/BounceViewPager;->mScrollXOffset:I

    goto :goto_0

    .line 259
    :pswitch_2
    const/4 v4, 0x1

    .line 260
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getActionIndex()I

    move-result v7

    .line 261
    .local v7, "index":I
    move-object/from16 v0, p1

    invoke-virtual {v0, v7}, Landroid/view/MotionEvent;->getX(I)F

    move-result v18

    .line 262
    .local v18, "x":F
    move/from16 v0, v18

    move-object/from16 v1, p0

    iput v0, v1, Lcom/android/settings/widget/BounceViewPager;->mLastMotionX:F

    .line 263
    move-object/from16 v0, p1

    invoke-virtual {v0, v7}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v19

    move/from16 v0, v19

    move-object/from16 v1, p0

    iput v0, v1, Lcom/android/settings/widget/BounceViewPager;->mActivePointerId:I

    goto :goto_0

    .line 267
    .end local v7    # "index":I
    .end local v18    # "x":F
    :pswitch_3
    move-object/from16 v0, p0

    iget v0, v0, Lcom/android/settings/widget/BounceViewPager;->mActivePointerId:I

    move/from16 v19, v0

    move-object/from16 v0, p1

    move/from16 v1, v19

    invoke-virtual {v0, v1}, Landroid/view/MotionEvent;->findPointerIndex(I)I

    move-result v3

    .line 269
    .local v3, "activePointerIndex":I
    const/16 v19, -0x1

    move/from16 v0, v19

    if-eq v3, v0, :cond_3

    .line 271
    move-object/from16 v0, p1

    invoke-virtual {v0, v3}, Landroid/view/MotionEvent;->getX(I)F

    move-result v18

    .line 272
    .restart local v18    # "x":F
    move-object/from16 v0, p0

    iget v0, v0, Lcom/android/settings/widget/BounceViewPager;->mLastMotionX:F

    move/from16 v19, v0

    sub-float v6, v19, v18

    .line 273
    .local v6, "deltaX":F
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getWidth()I

    move-result v16

    .line 274
    .local v16, "width":I
    invoke-virtual/range {p0 .. p0}, Landroid/support/v4/view/ViewPager;->getPageMargin()I

    move-result v19

    add-int v17, v16, v19

    .line 275
    .local v17, "widthWithMargin":I
    invoke-virtual/range {p0 .. p0}, Landroid/support/v4/view/ViewPager;->getAdapter()Landroid/support/v4/view/PagerAdapter;

    move-result-object v19

    invoke-virtual/range {v19 .. v19}, Landroid/support/v4/view/PagerAdapter;->getCount()I

    move-result v19

    add-int/lit8 v8, v19, -0x1

    .line 276
    .local v8, "lastItemIndex":I
    invoke-virtual/range {p0 .. p0}, Landroid/support/v4/view/ViewPager;->getCurrentItem()I

    move-result v5

    .line 277
    .local v5, "currentItemIndex":I
    const/16 v19, 0x0

    add-int/lit8 v20, v5, -0x1

    mul-int v20, v20, v17

    invoke-static/range {v19 .. v20}, Ljava/lang/Math;->max(II)I

    move-result v19

    move/from16 v0, v19

    int-to-float v9, v0

    .line 279
    .local v9, "leftBound":F
    add-int/lit8 v19, v5, 0x1

    move/from16 v0, v19

    invoke-static {v0, v8}, Ljava/lang/Math;->min(II)I

    move-result v19

    mul-int v19, v19, v17

    move/from16 v0, v19

    int-to-float v14, v0

    .line 281
    .local v14, "rightBound":F
    move-object/from16 v0, p0

    iget v0, v0, Lcom/android/settings/widget/BounceViewPager;->mScrollXOffset:I

    move/from16 v19, v0

    move/from16 v0, v19

    int-to-float v0, v0

    move/from16 v19, v0

    add-float v15, v19, v6

    .line 282
    .local v15, "scrollX":F
    move-object/from16 v0, p0

    iget v0, v0, Lcom/android/settings/widget/BounceViewPager;->mScrollPositionOffset:F

    move/from16 v19, v0

    const/16 v20, 0x0

    cmpl-float v19, v19, v20

    if-nez v19, :cond_2

    invoke-direct/range {p0 .. p0}, Lcom/android/settings/widget/BounceViewPager;->edgeEffectAllowed()Z

    move-result v19

    if-eqz v19, :cond_2

    .line 283
    cmpg-float v19, v15, v9

    if-gez v19, :cond_1

    .line 284
    const/16 v19, 0x0

    cmpl-float v19, v9, v19

    if-nez v19, :cond_0

    .line 285
    move-object/from16 v0, p0

    iget v0, v0, Lcom/android/settings/widget/BounceViewPager;->mTouchSlop:I

    move/from16 v19, v0

    move/from16 v0, v19

    int-to-float v0, v0

    move/from16 v19, v0

    add-float v11, v6, v19

    .line 286
    .local v11, "over":F
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/android/settings/widget/BounceViewPager;->mOverscrollEffect:Lcom/android/settings/widget/BounceViewPager$OverscrollEffect;

    move-object/from16 v19, v0

    move/from16 v0, v16

    int-to-float v0, v0

    move/from16 v20, v0

    div-float v20, v11, v20

    invoke-virtual/range {v19 .. v20}, Lcom/android/settings/widget/BounceViewPager$OverscrollEffect;->setPull(F)V

    goto/16 :goto_0

    .line 288
    .end local v11    # "over":F
    :cond_1
    cmpl-float v19, v15, v14

    if-lez v19, :cond_0

    .line 289
    mul-int v19, v8, v17

    move/from16 v0, v19

    int-to-float v0, v0

    move/from16 v19, v0

    cmpl-float v19, v14, v19

    if-nez v19, :cond_0

    .line 290
    sub-float v19, v15, v14

    move-object/from16 v0, p0

    iget v0, v0, Lcom/android/settings/widget/BounceViewPager;->mTouchSlop:I

    move/from16 v20, v0

    move/from16 v0, v20

    int-to-float v0, v0

    move/from16 v20, v0

    sub-float v11, v19, v20

    .line 292
    .restart local v11    # "over":F
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/android/settings/widget/BounceViewPager;->mOverscrollEffect:Lcom/android/settings/widget/BounceViewPager$OverscrollEffect;

    move-object/from16 v19, v0

    move/from16 v0, v16

    int-to-float v0, v0

    move/from16 v20, v0

    div-float v20, v11, v20

    invoke-virtual/range {v19 .. v20}, Lcom/android/settings/widget/BounceViewPager$OverscrollEffect;->setPull(F)V

    goto/16 :goto_0

    .line 296
    .end local v11    # "over":F
    :cond_2
    move/from16 v0, v18

    move-object/from16 v1, p0

    iput v0, v1, Lcom/android/settings/widget/BounceViewPager;->mLastMotionX:F

    goto/16 :goto_0

    .line 299
    .end local v5    # "currentItemIndex":I
    .end local v6    # "deltaX":F
    .end local v8    # "lastItemIndex":I
    .end local v9    # "leftBound":F
    .end local v14    # "rightBound":F
    .end local v15    # "scrollX":F
    .end local v16    # "width":I
    .end local v17    # "widthWithMargin":I
    .end local v18    # "x":F
    :cond_3
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/android/settings/widget/BounceViewPager;->mOverscrollEffect:Lcom/android/settings/widget/BounceViewPager$OverscrollEffect;

    move-object/from16 v19, v0

    invoke-static/range {v19 .. v19}, Lcom/android/settings/widget/BounceViewPager$OverscrollEffect;->access$900(Lcom/android/settings/widget/BounceViewPager$OverscrollEffect;)V

    goto/16 :goto_0

    .line 305
    .end local v3    # "activePointerIndex":I
    :pswitch_4
    const/4 v4, 0x1

    .line 306
    const/16 v19, -0x1

    move/from16 v0, v19

    move-object/from16 v1, p0

    iput v0, v1, Lcom/android/settings/widget/BounceViewPager;->mActivePointerId:I

    .line 307
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/android/settings/widget/BounceViewPager;->mOverscrollEffect:Lcom/android/settings/widget/BounceViewPager$OverscrollEffect;

    move-object/from16 v19, v0

    invoke-static/range {v19 .. v19}, Lcom/android/settings/widget/BounceViewPager$OverscrollEffect;->access$900(Lcom/android/settings/widget/BounceViewPager$OverscrollEffect;)V

    goto/16 :goto_0

    .line 311
    :pswitch_5
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getActionIndex()I

    move-result v13

    .line 312
    .local v13, "pointerIndex":I
    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v12

    .line 313
    .local v12, "pointerId":I
    move-object/from16 v0, p0

    iget v0, v0, Lcom/android/settings/widget/BounceViewPager;->mActivePointerId:I

    move/from16 v19, v0

    move/from16 v0, v19

    if-ne v12, v0, :cond_0

    .line 316
    if-nez v13, :cond_4

    const/4 v10, 0x1

    .line 317
    .local v10, "newPointerIndex":I
    :goto_2
    move-object/from16 v0, p1

    invoke-virtual {v0, v10}, Landroid/view/MotionEvent;->getX(I)F

    move-result v19

    move/from16 v0, v19

    move-object/from16 v1, p0

    iput v0, v1, Lcom/android/settings/widget/BounceViewPager;->mLastMotionX:F

    .line 318
    move-object/from16 v0, p1

    invoke-virtual {v0, v10}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v19

    move/from16 v0, v19

    move-object/from16 v1, p0

    iput v0, v1, Lcom/android/settings/widget/BounceViewPager;->mActivePointerId:I

    .line 319
    const/4 v4, 0x1

    .line 320
    goto/16 :goto_0

    .line 316
    .end local v10    # "newPointerIndex":I
    :cond_4
    const/4 v10, 0x0

    goto :goto_2

    .line 329
    .end local v12    # "pointerId":I
    .end local v13    # "pointerIndex":I
    :cond_5
    :try_start_0
    invoke-super/range {p0 .. p1}, Landroid/support/v4/view/ViewPager;->onTouchEvent(Landroid/view/MotionEvent;)Z
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_1

    move-result v19

    goto/16 :goto_1

    .line 330
    :catch_0
    move-exception v19

    .line 333
    :goto_3
    const/16 v19, 0x0

    goto/16 :goto_1

    .line 331
    :catch_1
    move-exception v19

    goto :goto_3

    .line 250
    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_4
        :pswitch_3
        :pswitch_4
        :pswitch_0
        :pswitch_2
        :pswitch_5
    .end packed-switch
.end method

.method public setOnPageChangeListener(Landroid/support/v4/view/ViewPager$OnPageChangeListener;)V
    .locals 0
    .param p1, "listener"    # Landroid/support/v4/view/ViewPager$OnPageChangeListener;

    .prologue
    .line 178
    iput-object p1, p0, Lcom/android/settings/widget/BounceViewPager;->mScrollListener:Landroid/support/v4/view/ViewPager$OnPageChangeListener;

    .line 179
    return-void
.end method
