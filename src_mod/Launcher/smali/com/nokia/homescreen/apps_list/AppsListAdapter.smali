.class public Lcom/nokia/homescreen/apps_list/AppsListAdapter;
.super Landroid/widget/ResourceCursorTreeAdapter;
.source "AppsListAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/nokia/homescreen/apps_list/AppsListAdapter$CacheLoader;,
        Lcom/nokia/homescreen/apps_list/AppsListAdapter$AppIconLoader;,
        Lcom/nokia/homescreen/apps_list/AppsListAdapter$IconViewHolder;
    }
.end annotation


# static fields
.field private static imageCache:Landroid/util/LruCache;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/LruCache",
            "<",
            "Ljava/lang/Integer;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final ICON_SIZE:I

.field protected mContent:Lcom/nokia/homescreen/apps_menu/AppsMenuContent;

.field protected mContext:Landroid/content/Context;

.field protected mSpecialWrapper:Lcom/nokia/homescreen/apps_list/AppsListCursorWrapper;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 44
    const/4 v0, 0x0

    sput-object v0, Lcom/nokia/homescreen/apps_list/AppsListAdapter;->imageCache:Landroid/util/LruCache;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/database/Cursor;Lcom/nokia/homescreen/apps_menu/AppsMenuContent;)V
    .locals 4
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "c"    # Landroid/database/Cursor;
    .param p3, "content"    # Lcom/nokia/homescreen/apps_menu/AppsMenuContent;

    .prologue
    .line 47
    const v1, 0x7f030015

    const v2, 0x7f030018

    invoke-direct {p0, p1, p2, v1, v2}, Landroid/widget/ResourceCursorTreeAdapter;-><init>(Landroid/content/Context;Landroid/database/Cursor;II)V

    .line 48
    iput-object p1, p0, Lcom/nokia/homescreen/apps_list/AppsListAdapter;->mContext:Landroid/content/Context;

    .line 49
    iput-object p3, p0, Lcom/nokia/homescreen/apps_list/AppsListAdapter;->mContent:Lcom/nokia/homescreen/apps_menu/AppsMenuContent;

    .line 51
    iget-object v1, p0, Lcom/nokia/homescreen/apps_list/AppsListAdapter;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 52
    .local v0, "res":Landroid/content/res/Resources;
    const v1, 0x7f070050

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    iput v1, p0, Lcom/nokia/homescreen/apps_list/AppsListAdapter;->ICON_SIZE:I

    .line 54
    sget-object v1, Lcom/nokia/homescreen/apps_list/AppsListAdapter;->imageCache:Landroid/util/LruCache;

    if-nez v1, :cond_0

    .line 55
    new-instance v1, Lcom/nokia/homescreen/apps_list/AppsListAdapter$1;

    const/high16 v2, 0x400000

    invoke-direct {v1, p0, v2}, Lcom/nokia/homescreen/apps_list/AppsListAdapter$1;-><init>(Lcom/nokia/homescreen/apps_list/AppsListAdapter;I)V

    sput-object v1, Lcom/nokia/homescreen/apps_list/AppsListAdapter;->imageCache:Landroid/util/LruCache;

    .line 61
    new-instance v1, Lcom/nokia/homescreen/apps_list/AppsListAdapter$CacheLoader;

    iget-object v2, p0, Lcom/nokia/homescreen/apps_list/AppsListAdapter;->mContext:Landroid/content/Context;

    iget-object v3, p0, Lcom/nokia/homescreen/apps_list/AppsListAdapter;->mContent:Lcom/nokia/homescreen/apps_menu/AppsMenuContent;

    invoke-virtual {v3}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->getAll()Landroid/database/Cursor;

    move-result-object v3

    invoke-direct {v1, p0, v2, v3}, Lcom/nokia/homescreen/apps_list/AppsListAdapter$CacheLoader;-><init>(Lcom/nokia/homescreen/apps_list/AppsListAdapter;Landroid/content/Context;Landroid/database/Cursor;)V

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Void;

    invoke-virtual {v1, v2}, Landroid/os/AsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    .line 63
    :cond_0
    return-void
.end method

.method static synthetic access$000(Lcom/nokia/homescreen/apps_list/AppsListAdapter;)I
    .locals 1
    .param p0, "x0"    # Lcom/nokia/homescreen/apps_list/AppsListAdapter;

    .prologue
    .line 36
    iget v0, p0, Lcom/nokia/homescreen/apps_list/AppsListAdapter;->ICON_SIZE:I

    return v0
.end method

.method static synthetic access$100()Landroid/util/LruCache;
    .locals 1

    .prologue
    .line 36
    sget-object v0, Lcom/nokia/homescreen/apps_list/AppsListAdapter;->imageCache:Landroid/util/LruCache;

    return-object v0
.end method


# virtual methods
.method protected bindChildView(Landroid/view/View;Landroid/content/Context;Landroid/database/Cursor;Z)V
    .locals 14
    .param p1, "view"    # Landroid/view/View;
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "cursor"    # Landroid/database/Cursor;
    .param p4, "isLastChild"    # Z

    .prologue
    .line 114
    move-object v8, p1

    check-cast v8, Lcom/nokia/homescreen/apps_list/AppsListItem;

    .line 116
    .local v8, "appItem":Lcom/nokia/homescreen/apps_list/AppsListItem;
    if-eqz v8, :cond_0

    .line 117
    new-instance v10, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    move-object/from16 v0, p3

    invoke-direct {v10, v0}, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;-><init>(Landroid/database/Cursor;)V

    .line 119
    .local v10, "data":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    if-eqz v10, :cond_0

    .line 120
    invoke-virtual {v8, v10}, Lcom/nokia/homescreen/apps_list/AppsListItem;->setData(Lcom/nokia/homescreen/apps_menu/items/ItemStructure;)V

    .line 121
    const v2, 0x7f080023

    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v13

    check-cast v13, Landroid/widget/TextView;

    .line 122
    .local v13, "tv":Landroid/widget/TextView;
    const v2, 0x7f080022

    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v12

    check-cast v12, Landroid/widget/ImageView;

    .line 123
    .local v12, "iv":Landroid/widget/ImageView;
    const v2, 0x7f08002f

    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v9

    .line 125
    .local v9, "bg":Landroid/view/View;
    iget v2, v10, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->type:I

    sparse-switch v2, :sswitch_data_0

    .line 158
    .end local v9    # "bg":Landroid/view/View;
    .end local v10    # "data":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    .end local v12    # "iv":Landroid/widget/ImageView;
    .end local v13    # "tv":Landroid/widget/TextView;
    :cond_0
    :goto_0
    return-void

    .line 127
    .restart local v9    # "bg":Landroid/view/View;
    .restart local v10    # "data":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    .restart local v12    # "iv":Landroid/widget/ImageView;
    .restart local v13    # "tv":Landroid/widget/TextView;
    :sswitch_0
    iget v2, v10, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->color:I

    invoke-virtual {v9, v2}, Landroid/view/View;->setBackgroundColor(I)V

    .line 128
    iget-object v2, v10, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->overriding_name:Ljava/lang/String;

    if-eqz v2, :cond_1

    .line 129
    iget-object v2, v10, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->overriding_name:Ljava/lang/String;

    invoke-virtual {v13, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 133
    :goto_1
    const/4 v2, 0x0

    invoke-virtual {v12, v2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 134
    const/4 v2, 0x0

    invoke-virtual {v12, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 135
    new-instance v4, Lcom/nokia/homescreen/apps_list/AppsListAdapter$IconViewHolder;

    invoke-direct {v4, p0}, Lcom/nokia/homescreen/apps_list/AppsListAdapter$IconViewHolder;-><init>(Lcom/nokia/homescreen/apps_list/AppsListAdapter;)V

    .line 136
    .local v4, "iconHolder":Lcom/nokia/homescreen/apps_list/AppsListAdapter$IconViewHolder;
    iput-object v12, v4, Lcom/nokia/homescreen/apps_list/AppsListAdapter$IconViewHolder;->heldIcon:Landroid/widget/ImageView;

    .line 137
    invoke-virtual {v8, v4}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 139
    const/4 v11, 0x0

    .line 140
    .local v11, "iconPlaceholder":Landroid/graphics/Bitmap;
    sget-object v2, Lcom/nokia/homescreen/apps_list/AppsListAdapter;->imageCache:Landroid/util/LruCache;

    iget v3, v10, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->id:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    .end local v11    # "iconPlaceholder":Landroid/graphics/Bitmap;
    check-cast v11, Landroid/graphics/Bitmap;

    .line 141
    .restart local v11    # "iconPlaceholder":Landroid/graphics/Bitmap;
    if-nez v11, :cond_2

    .line 142
    new-instance v1, Lcom/nokia/homescreen/apps_list/AppsListAdapter$AppIconLoader;

    iget-object v3, p0, Lcom/nokia/homescreen/apps_list/AppsListAdapter;->mContext:Landroid/content/Context;

    iget-object v5, v10, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->source:Ljava/lang/String;

    iget-object v6, v10, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->activity:Ljava/lang/String;

    iget v7, v10, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->id:I

    move-object v2, p0

    invoke-direct/range {v1 .. v7}, Lcom/nokia/homescreen/apps_list/AppsListAdapter$AppIconLoader;-><init>(Lcom/nokia/homescreen/apps_list/AppsListAdapter;Landroid/content/Context;Lcom/nokia/homescreen/apps_list/AppsListAdapter$IconViewHolder;Ljava/lang/String;Ljava/lang/String;I)V

    .line 143
    .local v1, "iconLoader":Lcom/nokia/homescreen/apps_list/AppsListAdapter$AppIconLoader;
    const/4 v2, 0x0

    new-array v2, v2, [Lcom/nokia/homescreen/apps_list/AppsListAdapter$IconViewHolder;

    invoke-virtual {v1, v2}, Landroid/os/AsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    goto :goto_0

    .line 131
    .end local v1    # "iconLoader":Lcom/nokia/homescreen/apps_list/AppsListAdapter$AppIconLoader;
    .end local v4    # "iconHolder":Lcom/nokia/homescreen/apps_list/AppsListAdapter$IconViewHolder;
    .end local v11    # "iconPlaceholder":Landroid/graphics/Bitmap;
    :cond_1
    iget-object v2, v10, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->name:Ljava/lang/String;

    invoke-virtual {v13, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1

    .line 145
    .restart local v4    # "iconHolder":Lcom/nokia/homescreen/apps_list/AppsListAdapter$IconViewHolder;
    .restart local v11    # "iconPlaceholder":Landroid/graphics/Bitmap;
    :cond_2
    invoke-virtual {v12, v11}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    goto :goto_0

    .line 150
    .end local v4    # "iconHolder":Lcom/nokia/homescreen/apps_list/AppsListAdapter$IconViewHolder;
    .end local v11    # "iconPlaceholder":Landroid/graphics/Bitmap;
    :sswitch_1
    iget-object v2, v10, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->name:Ljava/lang/String;

    invoke-virtual {v13, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 151
    const v2, 0x7f020012

    invoke-virtual {v9, v2}, Landroid/view/View;->setBackgroundResource(I)V

    .line 152
    const/4 v2, 0x0

    invoke-virtual {v12, v2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 153
    const/4 v2, 0x4

    invoke-virtual {v12, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_0

    .line 125
    :sswitch_data_0
    .sparse-switch
        0x1 -> :sswitch_0
        0x5 -> :sswitch_1
    .end sparse-switch
.end method

.method protected bindGroupView(Landroid/view/View;Landroid/content/Context;Landroid/database/Cursor;Z)V
    .locals 4
    .param p1, "view"    # Landroid/view/View;
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "cursor"    # Landroid/database/Cursor;
    .param p4, "isExpanded"    # Z

    .prologue
    const/4 v2, 0x0

    .line 97
    const-string v3, "alphabet"

    invoke-static {p3, v3}, Lcom/nokia/homescreen/utils/CursorHelper;->getString(Landroid/database/Cursor;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 98
    .local v0, "alphabet":Ljava/lang/String;
    const v3, 0x7f080032

    invoke-virtual {p1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 100
    .local v1, "divider":Landroid/widget/TextView;
    if-eqz v0, :cond_1

    .line 101
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_0

    invoke-virtual {v0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    .line 103
    .local v2, "toTest":C
    :cond_0
    invoke-static {v2}, Ljava/lang/Character;->isLetter(C)Z

    move-result v3

    if-nez v3, :cond_1

    .line 104
    const-string v0, "#"

    .line 108
    .end local v2    # "toTest":C
    :cond_1
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 109
    return-void
.end method

.method public clearCache()V
    .locals 1

    .prologue
    .line 161
    sget-object v0, Lcom/nokia/homescreen/apps_list/AppsListAdapter;->imageCache:Landroid/util/LruCache;

    if-eqz v0, :cond_0

    .line 162
    sget-object v0, Lcom/nokia/homescreen/apps_list/AppsListAdapter;->imageCache:Landroid/util/LruCache;

    invoke-virtual {v0}, Landroid/util/LruCache;->evictAll()V

    .line 164
    :cond_0
    return-void
.end method

.method protected getChildrenCursor(Landroid/database/Cursor;)Landroid/database/Cursor;
    .locals 5
    .param p1, "groupCursor"    # Landroid/database/Cursor;

    .prologue
    const/4 v2, 0x0

    .line 76
    const-string v3, "alphabet"

    invoke-static {p1, v3}, Lcom/nokia/homescreen/utils/CursorHelper;->getString(Landroid/database/Cursor;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 78
    .local v0, "alphabet":Ljava/lang/String;
    if-eqz v0, :cond_2

    .line 79
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_0

    invoke-virtual {v0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    .line 81
    .local v2, "toTest":C
    :cond_0
    invoke-static {v2}, Ljava/lang/Character;->isLetter(C)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 82
    iget-object v3, p0, Lcom/nokia/homescreen/apps_list/AppsListAdapter;->mContent:Lcom/nokia/homescreen/apps_menu/AppsMenuContent;

    invoke-virtual {v3, v0}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->getChildren(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v3

    .line 91
    .end local v2    # "toTest":C
    :goto_0
    return-object v3

    .line 85
    .restart local v2    # "toTest":C
    :cond_1
    iget-object v3, p0, Lcom/nokia/homescreen/apps_list/AppsListAdapter;->mContent:Lcom/nokia/homescreen/apps_menu/AppsMenuContent;

    invoke-virtual {v3}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->getAll()Landroid/database/Cursor;

    move-result-object v1

    .line 86
    .local v1, "childCursor":Landroid/database/Cursor;
    new-instance v3, Lcom/nokia/homescreen/apps_list/AppsListCursorWrapper;

    const/4 v4, 0x1

    invoke-direct {v3, v1, v4}, Lcom/nokia/homescreen/apps_list/AppsListCursorWrapper;-><init>(Landroid/database/Cursor;Z)V

    iput-object v3, p0, Lcom/nokia/homescreen/apps_list/AppsListAdapter;->mSpecialWrapper:Lcom/nokia/homescreen/apps_list/AppsListCursorWrapper;

    .line 87
    iget-object v3, p0, Lcom/nokia/homescreen/apps_list/AppsListAdapter;->mSpecialWrapper:Lcom/nokia/homescreen/apps_list/AppsListCursorWrapper;

    goto :goto_0

    .line 91
    .end local v1    # "childCursor":Landroid/database/Cursor;
    .end local v2    # "toTest":C
    :cond_2
    const/4 v3, 0x0

    goto :goto_0
.end method

.method public newChildView(Landroid/content/Context;Landroid/database/Cursor;ZLandroid/view/ViewGroup;)Landroid/view/View;
    .locals 2
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "cursor"    # Landroid/database/Cursor;
    .param p3, "isLastChild"    # Z
    .param p4, "parent"    # Landroid/view/ViewGroup;

    .prologue
    .line 68
    new-instance v0, Lcom/nokia/homescreen/apps_list/AppsListItem;

    iget-object v1, p0, Lcom/nokia/homescreen/apps_list/AppsListAdapter;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/nokia/homescreen/apps_list/AppsListItem;-><init>(Landroid/content/Context;)V

    .line 69
    .local v0, "view":Lcom/nokia/homescreen/apps_list/AppsListItem;
    new-instance v1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    invoke-direct {v1, p2}, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;-><init>(Landroid/database/Cursor;)V

    invoke-virtual {v0, v1}, Lcom/nokia/homescreen/apps_list/AppsListItem;->setData(Lcom/nokia/homescreen/apps_menu/items/ItemStructure;)V

    .line 71
    return-object v0
.end method
