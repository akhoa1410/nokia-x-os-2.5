.class public Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$GridAdapter;
.super Landroid/widget/BaseAdapter;
.source "AddWidgetActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/nokia/homescreen/apps_menu/AddWidgetActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "GridAdapter"
.end annotation


# instance fields
.field private final mContext:Landroid/content/Context;

.field private final mModel:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$ItemData;",
            ">;"
        }
    .end annotation
.end field

.field private final mProviders:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lcom/nokia/homescreen/apps_menu/AddWidgetActivity;


# direct methods
.method public constructor <init>(Lcom/nokia/homescreen/apps_menu/AddWidgetActivity;Landroid/content/Context;)V
    .locals 12
    .param p2, "context"    # Landroid/content/Context;

    .prologue
    const/4 v11, 0x1

    const/4 v9, 0x0

    .line 167
    iput-object p1, p0, Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$GridAdapter;->this$0:Lcom/nokia/homescreen/apps_menu/AddWidgetActivity;

    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    .line 168
    iput-object p2, p0, Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$GridAdapter;->mContext:Landroid/content/Context;

    .line 169
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    iput-object v8, p0, Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$GridAdapter;->mProviders:Ljava/util/ArrayList;

    .line 170
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    iput-object v8, p0, Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$GridAdapter;->mModel:Ljava/util/ArrayList;

    .line 173
    invoke-static {p2}, Landroid/appwidget/AppWidgetManager;->getInstance(Landroid/content/Context;)Landroid/appwidget/AppWidgetManager;

    move-result-object v8

    invoke-virtual {v8}, Landroid/appwidget/AppWidgetManager;->getInstalledProviders()Ljava/util/List;

    move-result-object v7

    .line 176
    .local v7, "widgets":Ljava/util/List;, "Ljava/util/List<Landroid/appwidget/AppWidgetProviderInfo;>;"
    invoke-interface {v7}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    .local v3, "i$":Ljava/util/Iterator;
    :cond_0
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/appwidget/AppWidgetProviderInfo;

    .line 177
    .local v1, "desc":Landroid/appwidget/AppWidgetProviderInfo;
    if-eqz v1, :cond_0

    iget-object v8, v1, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    if-eqz v8, :cond_0

    .line 178
    new-instance v4, Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$ItemData;

    invoke-direct {v4, p1, v9}, Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$ItemData;-><init>(Lcom/nokia/homescreen/apps_menu/AddWidgetActivity;Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$1;)V

    .line 179
    .local v4, "item":Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$ItemData;
    const/4 v8, 0x2

    iput v8, v4, Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$ItemData;->type:I

    .line 180
    iput-object v1, v4, Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$ItemData;->provider:Ljava/lang/Object;

    .line 181
    iget-object v8, v1, Landroid/appwidget/AppWidgetProviderInfo;->label:Ljava/lang/String;

    iput-object v8, v4, Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$ItemData;->label:Ljava/lang/String;

    .line 182
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "android.resource://"

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    iget-object v10, v1, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    invoke-virtual {v10}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v10, "/"

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    iget v10, v1, Landroid/appwidget/AppWidgetProviderInfo;->previewImage:I

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v8

    iput-object v8, v4, Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$ItemData;->iconUri:Landroid/net/Uri;

    .line 184
    iget v8, v1, Landroid/appwidget/AppWidgetProviderInfo;->minWidth:I

    iget v10, v1, Landroid/appwidget/AppWidgetProviderInfo;->minHeight:I

    invoke-static {p1, v4, v8, v10}, Lcom/nokia/homescreen/apps_menu/AddWidgetActivity;->access$100(Lcom/nokia/homescreen/apps_menu/AddWidgetActivity;Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$ItemData;II)V

    .line 185
    iget v8, v4, Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$ItemData;->cellWidth:I

    const/4 v10, 0x4

    if-gt v8, v10, :cond_0

    .line 186
    iget-object v8, p0, Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$GridAdapter;->mModel:Ljava/util/ArrayList;

    invoke-virtual {v8, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 192
    .end local v1    # "desc":Landroid/appwidget/AppWidgetProviderInfo;
    .end local v4    # "item":Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$ItemData;
    :cond_1
    invoke-virtual {p2}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v6

    .line 193
    .local v6, "pm":Landroid/content/pm/PackageManager;
    new-instance v2, Landroid/content/Intent;

    const-string v8, "android.intent.action.CREATE_SHORTCUT"

    invoke-direct {v2, v8}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 194
    .local v2, "filter":Landroid/content/Intent;
    const/4 v8, 0x0

    invoke-virtual {v6, v2, v8}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v0

    .line 196
    .local v0, "deeplinks":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ResolveInfo;>;"
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_2
    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_4

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/pm/ResolveInfo;

    .line 197
    .local v1, "desc":Landroid/content/pm/ResolveInfo;
    if-eqz v1, :cond_2

    invoke-static {p1, v1}, Lcom/nokia/homescreen/apps_menu/AddWidgetActivity;->access$200(Lcom/nokia/homescreen/apps_menu/AddWidgetActivity;Landroid/content/pm/ResolveInfo;)Z

    move-result v8

    if-nez v8, :cond_2

    .line 198
    new-instance v4, Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$ItemData;

    invoke-direct {v4, p1, v9}, Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$ItemData;-><init>(Lcom/nokia/homescreen/apps_menu/AddWidgetActivity;Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$1;)V

    .line 199
    .restart local v4    # "item":Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$ItemData;
    const/4 v8, 0x3

    iput v8, v4, Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$ItemData;->type:I

    .line 200
    iput-object v1, v4, Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$ItemData;->provider:Ljava/lang/Object;

    .line 201
    iput v11, v4, Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$ItemData;->cellHeight:I

    .line 202
    iput v11, v4, Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$ItemData;->cellWidth:I

    .line 204
    invoke-virtual {v1, v6}, Landroid/content/pm/ResolveInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object v5

    .line 205
    .local v5, "label":Ljava/lang/CharSequence;
    if-eqz v5, :cond_3

    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v8

    :goto_2
    iput-object v8, v4, Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$ItemData;->label:Ljava/lang/String;

    .line 206
    iget-object v8, p0, Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$GridAdapter;->mModel:Ljava/util/ArrayList;

    invoke-virtual {v8, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_3
    move-object v8, v9

    .line 205
    goto :goto_2

    .line 211
    .end local v1    # "desc":Landroid/content/pm/ResolveInfo;
    .end local v4    # "item":Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$ItemData;
    .end local v5    # "label":Ljava/lang/CharSequence;
    :cond_4
    iget-object v8, p0, Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$GridAdapter;->mModel:Ljava/util/ArrayList;

    new-instance v9, Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$NamesComparator;

    invoke-direct {v9}, Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$NamesComparator;-><init>()V

    invoke-static {v8, v9}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 212
    iget-object v8, p0, Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$GridAdapter;->mProviders:Ljava/util/ArrayList;

    invoke-virtual {v8, v0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 213
    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .prologue
    .line 217
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$GridAdapter;->mModel:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    return v0
.end method

.method public getItem(I)Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$ItemData;
    .locals 1
    .param p1, "index"    # I

    .prologue
    .line 222
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$GridAdapter;->mModel:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge p1, v0, :cond_0

    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$GridAdapter;->mModel:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$ItemData;

    :goto_0
    return-object v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public bridge synthetic getItem(I)Ljava/lang/Object;
    .locals 1
    .param p1, "x0"    # I

    .prologue
    .line 161
    invoke-virtual {p0, p1}, Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$GridAdapter;->getItem(I)Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$ItemData;

    move-result-object v0

    return-object v0
.end method

.method public getItemId(I)J
    .locals 2
    .param p1, "position"    # I

    .prologue
    .line 227
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 8
    .param p1, "index"    # I
    .param p2, "convertView"    # Landroid/view/View;
    .param p3, "parent"    # Landroid/view/ViewGroup;

    .prologue
    const/4 v7, 0x0

    .line 233
    move-object v4, p2

    .line 235
    .local v4, "view":Landroid/view/View;
    if-eqz v4, :cond_0

    invoke-virtual {v4}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v5

    if-nez v5, :cond_2

    .line 236
    :cond_0
    iget-object v5, p0, Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$GridAdapter;->mContext:Landroid/content/Context;

    const-string v6, "layout_inflater"

    invoke-virtual {v5, v6}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/LayoutInflater;

    .line 237
    .local v1, "inflater":Landroid/view/LayoutInflater;
    const v5, 0x7f030020

    invoke-virtual {v1, v5, v7}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v4

    .line 239
    new-instance v0, Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$ViewHolder;

    iget-object v5, p0, Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$GridAdapter;->this$0:Lcom/nokia/homescreen/apps_menu/AddWidgetActivity;

    invoke-direct {v0, v5}, Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$ViewHolder;-><init>(Lcom/nokia/homescreen/apps_menu/AddWidgetActivity;)V

    .line 240
    .local v0, "holder":Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$ViewHolder;
    const v5, 0x7f08004d

    invoke-virtual {v4, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/ImageView;

    iput-object v5, v0, Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$ViewHolder;->iconView:Landroid/widget/ImageView;

    .line 241
    const v5, 0x7f08004e

    invoke-virtual {v4, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/TextView;

    iput-object v5, v0, Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$ViewHolder;->labelView:Landroid/widget/TextView;

    .line 242
    const v5, 0x7f08004f

    invoke-virtual {v4, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/TextView;

    iput-object v5, v0, Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$ViewHolder;->sizeView:Landroid/widget/TextView;

    .line 243
    invoke-virtual {v4, v0}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 249
    .end local v1    # "inflater":Landroid/view/LayoutInflater;
    :goto_0
    iget-object v5, p0, Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$GridAdapter;->mModel:Ljava/util/ArrayList;

    invoke-virtual {v5, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$ItemData;

    .line 250
    .local v2, "item":Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$ItemData;
    if-eqz v2, :cond_1

    .line 251
    iget-object v5, v0, Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$ViewHolder;->iconView:Landroid/widget/ImageView;

    invoke-virtual {v5, v7}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 252
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v5

    iput v5, v0, Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$ViewHolder;->item:I

    .line 253
    new-instance v3, Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$WidgetIconLoader;

    iget-object v5, p0, Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$GridAdapter;->this$0:Lcom/nokia/homescreen/apps_menu/AddWidgetActivity;

    iget-object v6, p0, Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$GridAdapter;->mContext:Landroid/content/Context;

    invoke-direct {v3, v5, v0, v2, v6}, Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$WidgetIconLoader;-><init>(Lcom/nokia/homescreen/apps_menu/AddWidgetActivity;Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$ViewHolder;Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$ItemData;Landroid/content/Context;)V

    .line 254
    .local v3, "loader":Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$WidgetIconLoader;
    const/4 v5, 0x0

    new-array v5, v5, [Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$ViewHolder;

    invoke-virtual {v3, v5}, Landroid/os/AsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    .line 255
    iget-object v5, v2, Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$ItemData;->label:Ljava/lang/String;

    if-eqz v5, :cond_1

    iget-object v5, v0, Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$ViewHolder;->labelView:Landroid/widget/TextView;

    if-eqz v5, :cond_1

    iget-object v5, v0, Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$ViewHolder;->sizeView:Landroid/widget/TextView;

    if-eqz v5, :cond_1

    .line 256
    iget-object v5, v0, Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$ViewHolder;->labelView:Landroid/widget/TextView;

    iget-object v6, v2, Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$ItemData;->label:Ljava/lang/String;

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 257
    iget-object v5, v0, Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$ViewHolder;->sizeView:Landroid/widget/TextView;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    iget v7, v2, Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$ItemData;->cellWidth:I

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "x"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget v7, v2, Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$ItemData;->cellHeight:I

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 261
    .end local v3    # "loader":Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$WidgetIconLoader;
    :cond_1
    return-object v4

    .line 246
    .end local v0    # "holder":Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$ViewHolder;
    .end local v2    # "item":Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$ItemData;
    :cond_2
    invoke-virtual {v4}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$ViewHolder;

    .restart local v0    # "holder":Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$ViewHolder;
    goto :goto_0
.end method
