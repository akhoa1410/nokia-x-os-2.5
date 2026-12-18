.class public Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;
.super Landroid/widget/CursorAdapter;
.source "FastlaneRecentAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$InflateItemViewTask;,
        Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$CachedFastlaneItem;,
        Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$FastlaneItemAndId;,
        Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$FastlaneItemCacheInput;,
        Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$FastlaneListener;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String;


# instance fields
.field private final mAnim:Landroid/view/animation/Animation;

.field private final mFastlaneItemCache:Landroid/util/LruCache;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/LruCache",
            "<",
            "Ljava/lang/Long;",
            "Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$CachedFastlaneItem;",
            ">;"
        }
    .end annotation
.end field

.field private final mFastlaneItemHeightCache:Landroid/util/LruCache;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/LruCache",
            "<",
            "Ljava/lang/Long;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private mFastlaneListener:Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$FastlaneListener;

.field private final mInflater:Landroid/view/LayoutInflater;

.field private mIsEditMode:Z

.field private mScrollStateIdle:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 54
    const-class v0, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/database/Cursor;I)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "c"    # Landroid/database/Cursor;
    .param p3, "flags"    # I

    .prologue
    .line 72
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/CursorAdapter;-><init>(Landroid/content/Context;Landroid/database/Cursor;I)V

    .line 58
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;->mIsEditMode:Z

    .line 68
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;->mScrollStateIdle:Z

    .line 69
    iget-object v0, p0, Landroid/widget/CursorAdapter;->mContext:Landroid/content/Context;

    const/high16 v1, 0x7f040000

    invoke-static {v0, v1}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object v0

    iput-object v0, p0, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;->mAnim:Landroid/view/animation/Animation;

    .line 73
    iput-object p1, p0, Landroid/widget/CursorAdapter;->mContext:Landroid/content/Context;

    .line 74
    const-string v0, "layout_inflater"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/LayoutInflater;

    iput-object v0, p0, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;->mInflater:Landroid/view/LayoutInflater;

    .line 75
    new-instance v0, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$1;

    const/high16 v1, 0x300000

    invoke-direct {v0, p0, v1}, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$1;-><init>(Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;I)V

    iput-object v0, p0, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;->mFastlaneItemCache:Landroid/util/LruCache;

    .line 81
    new-instance v0, Landroid/util/LruCache;

    const/16 v1, 0x50

    invoke-direct {v0, v1}, Landroid/util/LruCache;-><init>(I)V

    iput-object v0, p0, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;->mFastlaneItemHeightCache:Landroid/util/LruCache;

    .line 82
    return-void
.end method

.method static synthetic access$000(Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;)Landroid/view/animation/Animation;
    .locals 1
    .param p0, "x0"    # Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;

    .prologue
    .line 52
    iget-object v0, p0, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;->mAnim:Landroid/view/animation/Animation;

    return-object v0
.end method

.method static synthetic access$100(Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;)Landroid/content/Context;
    .locals 1
    .param p0, "x0"    # Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;

    .prologue
    .line 52
    iget-object v0, p0, Landroid/widget/CursorAdapter;->mContext:Landroid/content/Context;

    return-object v0
.end method

.method static synthetic access$1000(Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;Landroid/view/View;)Z
    .locals 1
    .param p0, "x0"    # Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;
    .param p1, "x1"    # Landroid/view/View;

    .prologue
    .line 52
    invoke-direct {p0, p1}, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;->isTemplatedView(Landroid/view/View;)Z

    move-result v0

    return v0
.end method

.method static synthetic access$1100(Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;Landroid/view/View;)V
    .locals 0
    .param p0, "x0"    # Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;
    .param p1, "x1"    # Landroid/view/View;

    .prologue
    .line 52
    invoke-direct {p0, p1}, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;->forceLocaleLayoutRecursive(Landroid/view/View;)V

    return-void
.end method

.method static synthetic access$1200(Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;Landroid/view/View;Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$CachedFastlaneItem;)V
    .locals 0
    .param p0, "x0"    # Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;
    .param p1, "x1"    # Landroid/view/View;
    .param p2, "x2"    # Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$CachedFastlaneItem;

    .prologue
    .line 52
    invoke-direct {p0, p1, p2}, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;->bindFastlaneItemView(Landroid/view/View;Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$CachedFastlaneItem;)V

    return-void
.end method

.method static synthetic access$200(Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;)Landroid/util/LruCache;
    .locals 1
    .param p0, "x0"    # Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;

    .prologue
    .line 52
    iget-object v0, p0, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;->mFastlaneItemHeightCache:Landroid/util/LruCache;

    return-object v0
.end method

.method static synthetic access$300(Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;)Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$FastlaneListener;
    .locals 1
    .param p0, "x0"    # Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;

    .prologue
    .line 52
    iget-object v0, p0, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;->mFastlaneListener:Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$FastlaneListener;

    return-object v0
.end method

.method static synthetic access$400()Ljava/lang/String;
    .locals 1

    .prologue
    .line 52
    sget-object v0, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$800(Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;)Landroid/content/Context;
    .locals 1
    .param p0, "x0"    # Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;

    .prologue
    .line 52
    iget-object v0, p0, Landroid/widget/CursorAdapter;->mContext:Landroid/content/Context;

    return-object v0
.end method

.method static synthetic access$900(Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;)Landroid/util/LruCache;
    .locals 1
    .param p0, "x0"    # Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;

    .prologue
    .line 52
    iget-object v0, p0, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;->mFastlaneItemCache:Landroid/util/LruCache;

    return-object v0
.end method

.method private bindFastlaneItemView(Landroid/view/View;Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$CachedFastlaneItem;)V
    .locals 10
    .param p1, "view"    # Landroid/view/View;
    .param p2, "cachedFastlaneItem"    # Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$CachedFastlaneItem;

    .prologue
    const/16 v6, 0x8

    const/4 v7, 0x0

    .line 115
    move-object v2, p1

    check-cast v2, Landroid/widget/FrameLayout;

    .line 116
    .local v2, "itemFrameLayout":Landroid/widget/FrameLayout;
    const v8, 0x7f08001b

    invoke-virtual {p1, v8}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 117
    .local v1, "dummy":Landroid/view/View;
    const-string v8, "ItemView"

    invoke-virtual {v2, v8}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v3

    .line 118
    .local v3, "itemView":Landroid/view/View;
    const v8, 0x7f08001d

    invoke-virtual {p1, v8}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    .line 121
    .local v5, "removeBtn":Landroid/view/View;
    if-eqz v3, :cond_0

    .line 123
    invoke-virtual {v2, v3}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 125
    :cond_0
    invoke-virtual {v1, v6}, Landroid/view/View;->setVisibility(I)V

    .line 126
    iget-boolean v8, p0, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;->mIsEditMode:Z

    if-eqz v8, :cond_1

    iget v8, p2, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$CachedFastlaneItem;->category:I

    const/4 v9, 0x3

    if-eq v8, v9, :cond_1

    move v6, v7

    :cond_1
    invoke-virtual {v5, v6}, Landroid/view/View;->setVisibility(I)V

    .line 129
    new-instance v6, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$2;

    invoke-direct {v6, p0, p1}, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$2;-><init>(Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;Landroid/view/View;)V

    invoke-virtual {v5, v6}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 162
    iget-boolean v6, p2, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$CachedFastlaneItem;->itemCachingSucceeded:Z

    if-eqz v6, :cond_3

    .line 163
    iget-object v0, p2, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$CachedFastlaneItem;->itemView:Landroid/view/View;

    .line 164
    .local v0, "cachedItemView":Landroid/view/View;
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v4

    check-cast v4, Landroid/widget/FrameLayout;

    .line 165
    .local v4, "parent":Landroid/widget/FrameLayout;
    if-eqz v4, :cond_2

    .line 167
    invoke-virtual {v4, v0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 169
    :cond_2
    invoke-virtual {v2, v0, v7}, Landroid/view/ViewGroup;->addView(Landroid/view/View;I)V

    .line 170
    invoke-virtual {v0, v7}, Landroid/view/View;->setVisibility(I)V

    .line 171
    const/high16 v6, 0x7f080000

    iget-object v7, p2, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$CachedFastlaneItem;->contentIntent:Landroid/app/PendingIntent;

    invoke-virtual {p1, v6, v7}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    .line 172
    invoke-virtual {p1}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v6

    new-instance v7, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$3;

    invoke-direct {v7, p0, p2, p1}, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$3;-><init>(Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$CachedFastlaneItem;Landroid/view/View;)V

    invoke-virtual {v6, v7}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    .line 181
    .end local v0    # "cachedItemView":Landroid/view/View;
    .end local v4    # "parent":Landroid/widget/FrameLayout;
    :cond_3
    return-void
.end method

.method private forceLocaleLayoutRecursive(Landroid/view/View;)V
    .locals 4
    .param p1, "view"    # Landroid/view/View;

    .prologue
    .line 98
    instance-of v3, p1, Landroid/view/ViewGroup;

    if-eqz v3, :cond_0

    .line 99
    invoke-virtual {p1}, Landroid/view/View;->forceRtlSupport()V

    move-object v3, p1

    .line 100
    check-cast v3, Landroid/view/ViewGroup;

    invoke-virtual {v3}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    .line 101
    .local v1, "childCount":I
    const/4 v2, 0x0

    .local v2, "idx":I
    :goto_0
    if-ge v2, v1, :cond_0

    move-object v3, p1

    .line 102
    check-cast v3, Landroid/view/ViewGroup;

    invoke-virtual {v3, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 103
    .local v0, "child":Landroid/view/View;
    invoke-virtual {v0}, Landroid/view/View;->forceRtlSupport()V

    .line 104
    const/4 v3, 0x3

    invoke-virtual {v0, v3}, Landroid/view/View;->setLayoutDirection(I)V

    .line 105
    invoke-direct {p0, v0}, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;->forceLocaleLayoutRecursive(Landroid/view/View;)V

    .line 101
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 108
    .end local v0    # "child":Landroid/view/View;
    .end local v1    # "childCount":I
    .end local v2    # "idx":I
    :cond_0
    return-void
.end method

.method private isTemplatedView(Landroid/view/View;)Z
    .locals 1
    .param p1, "view"    # Landroid/view/View;

    .prologue
    .line 111
    const v0, 0x10202a8

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private startInflateItemViewTask(Landroid/database/Cursor;Landroid/view/View;)V
    .locals 5
    .param p1, "cursor"    # Landroid/database/Cursor;
    .param p2, "view"    # Landroid/view/View;

    .prologue
    .line 295
    new-instance v0, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$FastlaneItemCacheInput;

    const/4 v3, 0x0

    invoke-direct {v0, v3}, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$FastlaneItemCacheInput;-><init>(Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$1;)V

    .line 296
    .local v0, "flItemCacheInput":Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$FastlaneItemCacheInput;
    const-string v3, "fastlane_item"

    invoke-interface {p1, v3}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    .line 297
    .local v1, "flItemColumn":I
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getBlob(I)[B

    move-result-object v3

    iput-object v3, v0, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$FastlaneItemCacheInput;->blob:[B

    .line 298
    const-string v3, "_id"

    invoke-interface {p1, v3}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v3

    invoke-interface {p1, v3}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v3

    iput-wide v3, v0, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$FastlaneItemCacheInput;->id:J

    .line 301
    new-instance v2, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$InflateItemViewTask;

    invoke-direct {v2, p0, p2}, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$InflateItemViewTask;-><init>(Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;Landroid/view/View;)V

    .line 302
    .local v2, "inflateItemViewTask":Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$InflateItemViewTask;
    const/4 v3, 0x1

    new-array v3, v3, [Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$FastlaneItemCacheInput;

    const/4 v4, 0x0

    aput-object v0, v3, v4

    invoke-virtual {v2, v3}, Landroid/os/AsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    .line 303
    return-void
.end method


# virtual methods
.method public bindView(Landroid/view/View;Landroid/content/Context;Landroid/database/Cursor;)V
    .locals 11
    .param p1, "view"    # Landroid/view/View;
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "cursor"    # Landroid/database/Cursor;

    .prologue
    .line 185
    const-string v9, "_id"

    invoke-interface {p3, v9}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v9

    invoke-interface {p3, v9}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v9

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    .line 188
    .local v4, "id":Ljava/lang/Long;
    const v9, 0x7f08001d

    invoke-virtual {p1, v9}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v8

    .line 189
    .local v8, "removeBtn":Landroid/view/View;
    invoke-virtual {v8, v4}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 191
    const v9, 0x7f08001c

    invoke-virtual {p1, v9}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 192
    .local v1, "dimming":Landroid/view/View;
    new-instance v9, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$4;

    invoke-direct {v9, p0}, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$4;-><init>(Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;)V

    invoke-virtual {v1, v9}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 201
    iget-boolean v9, p0, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;->mIsEditMode:Z

    if-eqz v9, :cond_0

    const/4 v9, 0x0

    :goto_0
    invoke-virtual {v1, v9}, Landroid/view/View;->setVisibility(I)V

    .line 203
    iget-object v9, p0, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;->mFastlaneItemCache:Landroid/util/LruCache;

    invoke-virtual {v9, v4}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$CachedFastlaneItem;

    .line 204
    .local v0, "cachedFastlaneItem":Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$CachedFastlaneItem;
    if-eqz v0, :cond_1

    .line 205
    invoke-direct {p0, p1, v0}, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;->bindFastlaneItemView(Landroid/view/View;Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$CachedFastlaneItem;)V

    .line 230
    :goto_1
    new-instance v9, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$5;

    invoke-direct {v9, p0}, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$5;-><init>(Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;)V

    invoke-virtual {p1, v9}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 260
    return-void

    .line 201
    .end local v0    # "cachedFastlaneItem":Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$CachedFastlaneItem;
    :cond_0
    const/16 v9, 0x8

    goto :goto_0

    .restart local v0    # "cachedFastlaneItem":Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$CachedFastlaneItem;
    :cond_1
    move-object v5, p1

    .line 207
    check-cast v5, Landroid/widget/FrameLayout;

    .line 208
    .local v5, "itemFrameLayout":Landroid/widget/FrameLayout;
    const-string v9, "ItemView"

    invoke-virtual {v5, v9}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v6

    .line 209
    .local v6, "itemView":Landroid/view/View;
    const v9, 0x7f08001b

    invoke-virtual {p1, v9}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    .line 211
    .local v2, "dummy":Landroid/view/View;
    iget-object v9, p0, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;->mFastlaneItemHeightCache:Landroid/util/LruCache;

    invoke-virtual {v9, v4}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    .line 212
    .local v3, "height":Ljava/lang/Integer;
    if-eqz v3, :cond_2

    .line 214
    new-instance v7, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v9, -0x1

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v10

    invoke-direct {v7, v9, v10}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 215
    .local v7, "lp":Landroid/widget/FrameLayout$LayoutParams;
    invoke-virtual {v2, v7}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 221
    .end local v7    # "lp":Landroid/widget/FrameLayout$LayoutParams;
    :cond_2
    iget-boolean v9, p0, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;->mScrollStateIdle:Z

    if-nez v9, :cond_4

    .line 222
    if-eqz v6, :cond_3

    .line 223
    const/16 v9, 0x8

    invoke-virtual {v6, v9}, Landroid/view/View;->setVisibility(I)V

    .line 225
    :cond_3
    const/4 v9, 0x0

    invoke-virtual {v2, v9}, Landroid/view/View;->setVisibility(I)V

    .line 227
    :cond_4
    invoke-direct {p0, p3, p1}, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;->startInflateItemViewTask(Landroid/database/Cursor;Landroid/view/View;)V

    goto :goto_1
.end method

.method public clearCache()V
    .locals 1

    .prologue
    .line 291
    iget-object v0, p0, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;->mFastlaneItemCache:Landroid/util/LruCache;

    invoke-virtual {v0}, Landroid/util/LruCache;->evictAll()V

    .line 292
    return-void
.end method

.method public isEditMode()Z
    .locals 1

    .prologue
    .line 276
    iget-boolean v0, p0, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;->mIsEditMode:Z

    return v0
.end method

.method public isEnabled(I)Z
    .locals 1
    .param p1, "position"    # I

    .prologue
    .line 268
    const/4 v0, 0x0

    return v0
.end method

.method public newView(Landroid/content/Context;Landroid/database/Cursor;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 4
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "cursor"    # Landroid/database/Cursor;
    .param p3, "parent"    # Landroid/view/ViewGroup;

    .prologue
    .line 92
    iget-object v1, p0, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;->mInflater:Landroid/view/LayoutInflater;

    const v2, 0x7f03000c

    const/4 v3, 0x0

    invoke-virtual {v1, v2, p3, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    .line 93
    .local v0, "view":Landroid/view/View;
    const v1, 0x7f020010

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundResource(I)V

    .line 94
    return-object v0
.end method

.method public setEditMode(Z)V
    .locals 0
    .param p1, "mode"    # Z

    .prologue
    .line 272
    iput-boolean p1, p0, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;->mIsEditMode:Z

    .line 273
    return-void
.end method

.method public setFastlaneListener(Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$FastlaneListener;)V
    .locals 0
    .param p1, "listener"    # Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$FastlaneListener;

    .prologue
    .line 280
    iput-object p1, p0, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;->mFastlaneListener:Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$FastlaneListener;

    .line 281
    return-void
.end method

.method public setScrollStateIdle(Z)V
    .locals 0
    .param p1, "scrollStateIdle"    # Z

    .prologue
    .line 284
    iput-boolean p1, p0, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;->mScrollStateIdle:Z

    .line 285
    return-void
.end method
