.class public Lcom/nokia/homescreen/fastlane/FutureListView;
.super Landroid/widget/LinearLayout;
.source "FutureListView.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/nokia/homescreen/fastlane/FutureListView$AdapterDataSetObserver;,
        Lcom/nokia/homescreen/fastlane/FutureListView$OnItemClickListener;
    }
.end annotation


# instance fields
.field private mAdapter:Landroid/widget/Adapter;

.field mDataSetObserver:Lcom/nokia/homescreen/fastlane/FutureListView$AdapterDataSetObserver;

.field private mEmptyView:Landroid/view/View;

.field mOnItemClickListener:Lcom/nokia/homescreen/fastlane/FutureListView$OnItemClickListener;

.field private mRecycleBin:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    .line 45
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 42
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/nokia/homescreen/fastlane/FutureListView;->mRecycleBin:Ljava/util/List;

    .line 46
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;

    .prologue
    .line 49
    invoke-direct {p0, p1, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 42
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/nokia/homescreen/fastlane/FutureListView;->mRecycleBin:Ljava/util/List;

    .line 50
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;
    .param p3, "defStyle"    # I

    .prologue
    .line 53
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 42
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/nokia/homescreen/fastlane/FutureListView;->mRecycleBin:Ljava/util/List;

    .line 54
    return-void
.end method

.method static synthetic access$100(Lcom/nokia/homescreen/fastlane/FutureListView;)V
    .locals 0
    .param p0, "x0"    # Lcom/nokia/homescreen/fastlane/FutureListView;

    .prologue
    .line 26
    invoke-direct {p0}, Lcom/nokia/homescreen/fastlane/FutureListView;->refreshItems()V

    return-void
.end method

.method private generateDefaultLayoutParams(Landroid/view/View;I)Landroid/view/ViewGroup$LayoutParams;
    .locals 3
    .param p1, "v"    # Landroid/view/View;
    .param p2, "position"    # I

    .prologue
    .line 188
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    return-object v0
.end method

.method private refreshItems()V
    .locals 10

    .prologue
    .line 137
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v5

    .line 138
    .local v5, "size":I
    add-int/lit8 v3, v5, -0x1

    .local v3, "i":I
    :goto_0
    if-ltz v3, :cond_0

    .line 139
    iget-object v8, p0, Lcom/nokia/homescreen/fastlane/FutureListView;->mRecycleBin:Ljava/util/List;

    invoke-virtual {p0, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v9

    invoke-interface {v8, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 138
    add-int/lit8 v3, v3, -0x1

    goto :goto_0

    .line 141
    :cond_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->removeAllViews()V

    .line 142
    iget-object v8, p0, Lcom/nokia/homescreen/fastlane/FutureListView;->mAdapter:Landroid/widget/Adapter;

    if-eqz v8, :cond_4

    .line 143
    iget-object v8, p0, Lcom/nokia/homescreen/fastlane/FutureListView;->mAdapter:Landroid/widget/Adapter;

    invoke-interface {v8}, Landroid/widget/Adapter;->getCount()I

    move-result v2

    .line 144
    .local v2, "count":I
    const/4 v3, 0x0

    :goto_1
    if-ge v3, v2, :cond_4

    .line 145
    iget-object v8, p0, Lcom/nokia/homescreen/fastlane/FutureListView;->mRecycleBin:Ljava/util/List;

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v0

    .line 146
    .local v0, "binSize":I
    if-lez v0, :cond_1

    iget-object v8, p0, Lcom/nokia/homescreen/fastlane/FutureListView;->mRecycleBin:Ljava/util/List;

    add-int/lit8 v9, v0, -0x1

    invoke-interface {v8, v9}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/view/View;

    move-object v1, v8

    .line 148
    .local v1, "convertView":Landroid/view/View;
    :goto_2
    iget-object v8, p0, Lcom/nokia/homescreen/fastlane/FutureListView;->mAdapter:Landroid/widget/Adapter;

    invoke-interface {v8, v3, v1, p0}, Landroid/widget/Adapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v6

    .line 149
    .local v6, "v":Landroid/view/View;
    invoke-virtual {v6, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 150
    invoke-virtual {v6}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v7

    .line 152
    .local v7, "vlp":Landroid/view/ViewGroup$LayoutParams;
    if-nez v7, :cond_2

    .line 153
    invoke-direct {p0, v6, v3}, Lcom/nokia/homescreen/fastlane/FutureListView;->generateDefaultLayoutParams(Landroid/view/View;I)Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    check-cast v4, Landroid/widget/LinearLayout$LayoutParams;

    .line 159
    .local v4, "lp":Landroid/widget/LinearLayout$LayoutParams;
    :goto_3
    invoke-virtual {p0, v6, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 144
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 146
    .end local v1    # "convertView":Landroid/view/View;
    .end local v4    # "lp":Landroid/widget/LinearLayout$LayoutParams;
    .end local v6    # "v":Landroid/view/View;
    .end local v7    # "vlp":Landroid/view/ViewGroup$LayoutParams;
    :cond_1
    const/4 v1, 0x0

    goto :goto_2

    .line 154
    .restart local v1    # "convertView":Landroid/view/View;
    .restart local v6    # "v":Landroid/view/View;
    .restart local v7    # "vlp":Landroid/view/ViewGroup$LayoutParams;
    :cond_2
    invoke-virtual {p0, v7}, Landroid/widget/LinearLayout;->checkLayoutParams(Landroid/view/ViewGroup$LayoutParams;)Z

    move-result v8

    if-nez v8, :cond_3

    .line 155
    invoke-virtual {p0, v7}, Landroid/widget/LinearLayout;->generateLayoutParams(Landroid/view/ViewGroup$LayoutParams;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    .restart local v4    # "lp":Landroid/widget/LinearLayout$LayoutParams;
    goto :goto_3

    .end local v4    # "lp":Landroid/widget/LinearLayout$LayoutParams;
    :cond_3
    move-object v4, v7

    .line 157
    check-cast v4, Landroid/widget/LinearLayout$LayoutParams;

    .restart local v4    # "lp":Landroid/widget/LinearLayout$LayoutParams;
    goto :goto_3

    .line 162
    .end local v0    # "binSize":I
    .end local v1    # "convertView":Landroid/view/View;
    .end local v2    # "count":I
    .end local v4    # "lp":Landroid/widget/LinearLayout$LayoutParams;
    .end local v6    # "v":Landroid/view/View;
    .end local v7    # "vlp":Landroid/view/ViewGroup$LayoutParams;
    :cond_4
    invoke-direct {p0}, Lcom/nokia/homescreen/fastlane/FutureListView;->updateEmptyStatus()V

    .line 163
    return-void
.end method

.method private updateEmptyStatus()V
    .locals 3

    .prologue
    const/16 v2, 0x8

    const/4 v1, 0x0

    .line 166
    iget-object v0, p0, Lcom/nokia/homescreen/fastlane/FutureListView;->mEmptyView:Landroid/view/View;

    if-nez v0, :cond_0

    .line 168
    invoke-virtual {p0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 185
    :goto_0
    return-void

    .line 171
    :cond_0
    iget-object v0, p0, Lcom/nokia/homescreen/fastlane/FutureListView;->mAdapter:Landroid/widget/Adapter;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/nokia/homescreen/fastlane/FutureListView;->mAdapter:Landroid/widget/Adapter;

    invoke-interface {v0}, Landroid/widget/Adapter;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 172
    :cond_1
    iget-object v0, p0, Lcom/nokia/homescreen/fastlane/FutureListView;->mEmptyView:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 173
    iget-object v0, p0, Lcom/nokia/homescreen/fastlane/FutureListView;->mEmptyView:Landroid/view/View;

    new-instance v1, Lcom/nokia/homescreen/fastlane/FutureListView$1;

    invoke-direct {v1, p0}, Lcom/nokia/homescreen/fastlane/FutureListView$1;-><init>(Lcom/nokia/homescreen/fastlane/FutureListView;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 179
    invoke-virtual {p0, v2}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    .line 181
    :cond_2
    iget-object v0, p0, Lcom/nokia/homescreen/fastlane/FutureListView;->mEmptyView:Landroid/view/View;

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 182
    invoke-virtual {p0, v1}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0
.end method


# virtual methods
.method public getVisibleEmptyViewHeight()I
    .locals 3

    .prologue
    .line 194
    const/4 v0, -0x1

    .line 195
    .local v0, "height":I
    iget-object v2, p0, Lcom/nokia/homescreen/fastlane/FutureListView;->mEmptyView:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getVisibility()I

    move-result v1

    .line 196
    .local v1, "visibility":I
    if-nez v1, :cond_0

    .line 197
    iget-object v2, p0, Lcom/nokia/homescreen/fastlane/FutureListView;->mEmptyView:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getHeight()I

    move-result v0

    .line 199
    :cond_0
    return v0
.end method

.method public onClick(Landroid/view/View;)V
    .locals 6
    .param p1, "v"    # Landroid/view/View;

    .prologue
    .line 204
    iget-object v0, p0, Lcom/nokia/homescreen/fastlane/FutureListView;->mOnItemClickListener:Lcom/nokia/homescreen/fastlane/FutureListView$OnItemClickListener;

    if-eqz v0, :cond_0

    .line 205
    invoke-virtual {p0, p1}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result v3

    .line 206
    .local v3, "position":I
    if-gez v3, :cond_1

    .line 208
    const-string v0, "FutureView"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onClick cannot find view v="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 227
    .end local v3    # "position":I
    :cond_0
    :goto_0
    return-void

    .line 211
    .restart local v3    # "position":I
    :cond_1
    iget-object v0, p0, Lcom/nokia/homescreen/fastlane/FutureListView;->mAdapter:Landroid/widget/Adapter;

    if-eqz v0, :cond_0

    .line 212
    iget-object v0, p0, Lcom/nokia/homescreen/fastlane/FutureListView;->mAdapter:Landroid/widget/Adapter;

    invoke-interface {v0}, Landroid/widget/Adapter;->getCount()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    if-le v3, v0, :cond_2

    .line 214
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "The content of the adapter has changed but ListView did not receive a notification. Make sure the content of your adapter is not modified from a background thread, but only from the UI thread. [in FutureView("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Landroid/view/View;->getId()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ") with Adapter("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/nokia/homescreen/fastlane/FutureListView;->mAdapter:Landroid/widget/Adapter;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ")]"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 222
    :cond_2
    iget-object v0, p0, Lcom/nokia/homescreen/fastlane/FutureListView;->mOnItemClickListener:Lcom/nokia/homescreen/fastlane/FutureListView$OnItemClickListener;

    iget-object v1, p0, Lcom/nokia/homescreen/fastlane/FutureListView;->mAdapter:Landroid/widget/Adapter;

    invoke-interface {v1, v3}, Landroid/widget/Adapter;->getItemId(I)J

    move-result-wide v4

    move-object v1, p0

    move-object v2, p1

    invoke-interface/range {v0 .. v5}, Lcom/nokia/homescreen/fastlane/FutureListView$OnItemClickListener;->onItemClick(Lcom/nokia/homescreen/fastlane/FutureListView;Landroid/view/View;IJ)V

    goto :goto_0
.end method

.method public setAdapter(Landroid/widget/Adapter;)V
    .locals 2
    .param p1, "adapter"    # Landroid/widget/Adapter;

    .prologue
    .line 106
    iget-object v0, p0, Lcom/nokia/homescreen/fastlane/FutureListView;->mAdapter:Landroid/widget/Adapter;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/nokia/homescreen/fastlane/FutureListView;->mDataSetObserver:Lcom/nokia/homescreen/fastlane/FutureListView$AdapterDataSetObserver;

    if-eqz v0, :cond_0

    .line 107
    iget-object v0, p0, Lcom/nokia/homescreen/fastlane/FutureListView;->mAdapter:Landroid/widget/Adapter;

    iget-object v1, p0, Lcom/nokia/homescreen/fastlane/FutureListView;->mDataSetObserver:Lcom/nokia/homescreen/fastlane/FutureListView$AdapterDataSetObserver;

    invoke-interface {v0, v1}, Landroid/widget/Adapter;->unregisterDataSetObserver(Landroid/database/DataSetObserver;)V

    .line 109
    :cond_0
    iput-object p1, p0, Lcom/nokia/homescreen/fastlane/FutureListView;->mAdapter:Landroid/widget/Adapter;

    .line 110
    iget-object v0, p0, Lcom/nokia/homescreen/fastlane/FutureListView;->mAdapter:Landroid/widget/Adapter;

    if-eqz v0, :cond_1

    .line 111
    new-instance v0, Lcom/nokia/homescreen/fastlane/FutureListView$AdapterDataSetObserver;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/nokia/homescreen/fastlane/FutureListView$AdapterDataSetObserver;-><init>(Lcom/nokia/homescreen/fastlane/FutureListView;Lcom/nokia/homescreen/fastlane/FutureListView$1;)V

    iput-object v0, p0, Lcom/nokia/homescreen/fastlane/FutureListView;->mDataSetObserver:Lcom/nokia/homescreen/fastlane/FutureListView$AdapterDataSetObserver;

    .line 112
    iget-object v0, p0, Lcom/nokia/homescreen/fastlane/FutureListView;->mAdapter:Landroid/widget/Adapter;

    iget-object v1, p0, Lcom/nokia/homescreen/fastlane/FutureListView;->mDataSetObserver:Lcom/nokia/homescreen/fastlane/FutureListView$AdapterDataSetObserver;

    invoke-interface {v0, v1}, Landroid/widget/Adapter;->registerDataSetObserver(Landroid/database/DataSetObserver;)V

    .line 114
    :cond_1
    invoke-direct {p0}, Lcom/nokia/homescreen/fastlane/FutureListView;->refreshItems()V

    .line 115
    return-void
.end method

.method public setEmptyView(Landroid/view/View;)V
    .locals 0
    .param p1, "emptyView"    # Landroid/view/View;

    .prologue
    .line 132
    iput-object p1, p0, Lcom/nokia/homescreen/fastlane/FutureListView;->mEmptyView:Landroid/view/View;

    .line 133
    invoke-direct {p0}, Lcom/nokia/homescreen/fastlane/FutureListView;->updateEmptyStatus()V

    .line 134
    return-void
.end method

.method public setOnItemClickListener(Lcom/nokia/homescreen/fastlane/FutureListView$OnItemClickListener;)V
    .locals 0
    .param p1, "listener"    # Lcom/nokia/homescreen/fastlane/FutureListView$OnItemClickListener;

    .prologue
    .line 84
    iput-object p1, p0, Lcom/nokia/homescreen/fastlane/FutureListView;->mOnItemClickListener:Lcom/nokia/homescreen/fastlane/FutureListView$OnItemClickListener;

    .line 85
    return-void
.end method
