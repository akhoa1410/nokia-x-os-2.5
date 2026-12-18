.class public Lcom/nokia/homescreen/apps_list/AppsListAdapter$AppIconLoader;
.super Landroid/os/AsyncTask;
.source "AppsListAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/nokia/homescreen/apps_list/AppsListAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "AppIconLoader"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask",
        "<",
        "Lcom/nokia/homescreen/apps_list/AppsListAdapter$IconViewHolder;",
        "Ljava/lang/Void;",
        "Landroid/graphics/Bitmap;",
        ">;"
    }
.end annotation


# instance fields
.field private context:Landroid/content/Context;

.field private final imageViewReference:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference",
            "<",
            "Lcom/nokia/homescreen/apps_list/AppsListAdapter$IconViewHolder;",
            ">;"
        }
    .end annotation
.end field

.field private final mActivity:Ljava/lang/String;

.field private final mId:I

.field private final mSource:Ljava/lang/String;

.field final synthetic this$0:Lcom/nokia/homescreen/apps_list/AppsListAdapter;


# direct methods
.method public constructor <init>(Lcom/nokia/homescreen/apps_list/AppsListAdapter;Landroid/content/Context;Lcom/nokia/homescreen/apps_list/AppsListAdapter$IconViewHolder;Ljava/lang/String;Ljava/lang/String;I)V
    .locals 1
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "img"    # Lcom/nokia/homescreen/apps_list/AppsListAdapter$IconViewHolder;
    .param p4, "source"    # Ljava/lang/String;
    .param p5, "activity"    # Ljava/lang/String;
    .param p6, "id"    # I

    .prologue
    .line 178
    iput-object p1, p0, Lcom/nokia/homescreen/apps_list/AppsListAdapter$AppIconLoader;->this$0:Lcom/nokia/homescreen/apps_list/AppsListAdapter;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    .line 179
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p3}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/nokia/homescreen/apps_list/AppsListAdapter$AppIconLoader;->imageViewReference:Ljava/lang/ref/WeakReference;

    .line 180
    iput-object p4, p0, Lcom/nokia/homescreen/apps_list/AppsListAdapter$AppIconLoader;->mSource:Ljava/lang/String;

    .line 181
    iput-object p5, p0, Lcom/nokia/homescreen/apps_list/AppsListAdapter$AppIconLoader;->mActivity:Ljava/lang/String;

    .line 182
    iput p6, p0, Lcom/nokia/homescreen/apps_list/AppsListAdapter$AppIconLoader;->mId:I

    .line 183
    iput-object p2, p0, Lcom/nokia/homescreen/apps_list/AppsListAdapter$AppIconLoader;->context:Landroid/content/Context;

    .line 184
    return-void
.end method


# virtual methods
.method protected varargs doInBackground([Lcom/nokia/homescreen/apps_list/AppsListAdapter$IconViewHolder;)Landroid/graphics/Bitmap;
    .locals 6
    .param p1, "params"    # [Lcom/nokia/homescreen/apps_list/AppsListAdapter$IconViewHolder;

    .prologue
    .line 196
    iget-object v2, p0, Lcom/nokia/homescreen/apps_list/AppsListAdapter$AppIconLoader;->context:Landroid/content/Context;

    iget-object v3, p0, Lcom/nokia/homescreen/apps_list/AppsListAdapter$AppIconLoader;->mSource:Ljava/lang/String;

    iget-object v4, p0, Lcom/nokia/homescreen/apps_list/AppsListAdapter$AppIconLoader;->mActivity:Ljava/lang/String;

    invoke-static {v2, v3, v4}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->getAppIconBitmap(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/graphics/drawable/BitmapDrawable;

    move-result-object v1

    .line 197
    .local v1, "tempDrawable":Landroid/graphics/drawable/BitmapDrawable;
    if-eqz v1, :cond_0

    .line 198
    invoke-virtual {v1}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v2

    iget-object v3, p0, Lcom/nokia/homescreen/apps_list/AppsListAdapter$AppIconLoader;->this$0:Lcom/nokia/homescreen/apps_list/AppsListAdapter;

    invoke-static {v3}, Lcom/nokia/homescreen/apps_list/AppsListAdapter;->access$000(Lcom/nokia/homescreen/apps_list/AppsListAdapter;)I

    move-result v3

    iget-object v4, p0, Lcom/nokia/homescreen/apps_list/AppsListAdapter$AppIconLoader;->this$0:Lcom/nokia/homescreen/apps_list/AppsListAdapter;

    invoke-static {v4}, Lcom/nokia/homescreen/apps_list/AppsListAdapter;->access$000(Lcom/nokia/homescreen/apps_list/AppsListAdapter;)I

    move-result v4

    const/4 v5, 0x0

    invoke-static {v2, v3, v4, v5}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 199
    .local v0, "bmp":Landroid/graphics/Bitmap;
    invoke-static {}, Lcom/nokia/homescreen/apps_list/AppsListAdapter;->access$100()Landroid/util/LruCache;

    move-result-object v2

    iget v3, p0, Lcom/nokia/homescreen/apps_list/AppsListAdapter$AppIconLoader;->mId:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3, v0}, Landroid/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 202
    .end local v0    # "bmp":Landroid/graphics/Bitmap;
    :goto_0
    return-object v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p1, "x0"    # [Ljava/lang/Object;

    .prologue
    .line 171
    check-cast p1, [Lcom/nokia/homescreen/apps_list/AppsListAdapter$IconViewHolder;

    .end local p1    # "x0":[Ljava/lang/Object;
    invoke-virtual {p0, p1}, Lcom/nokia/homescreen/apps_list/AppsListAdapter$AppIconLoader;->doInBackground([Lcom/nokia/homescreen/apps_list/AppsListAdapter$IconViewHolder;)Landroid/graphics/Bitmap;

    move-result-object v0

    return-object v0
.end method

.method protected onPostExecute(Landroid/graphics/Bitmap;)V
    .locals 3
    .param p1, "result"    # Landroid/graphics/Bitmap;

    .prologue
    .line 187
    invoke-super {p0, p1}, Landroid/os/AsyncTask;->onPostExecute(Ljava/lang/Object;)V

    .line 188
    iget-object v1, p0, Lcom/nokia/homescreen/apps_list/AppsListAdapter$AppIconLoader;->imageViewReference:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/nokia/homescreen/apps_list/AppsListAdapter$IconViewHolder;

    .line 189
    .local v0, "imageView":Lcom/nokia/homescreen/apps_list/AppsListAdapter$IconViewHolder;
    if-eqz v0, :cond_0

    const/4 v1, 0x1

    iget-boolean v2, v0, Lcom/nokia/homescreen/apps_list/AppsListAdapter$IconViewHolder;->valid:Z

    if-ne v1, v2, :cond_0

    .line 190
    iget-object v1, v0, Lcom/nokia/homescreen/apps_list/AppsListAdapter$IconViewHolder;->heldIcon:Landroid/widget/ImageView;

    invoke-virtual {v1, p1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 192
    :cond_0
    return-void
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0
    .param p1, "x0"    # Ljava/lang/Object;

    .prologue
    .line 171
    check-cast p1, Landroid/graphics/Bitmap;

    .end local p1    # "x0":Ljava/lang/Object;
    invoke-virtual {p0, p1}, Lcom/nokia/homescreen/apps_list/AppsListAdapter$AppIconLoader;->onPostExecute(Landroid/graphics/Bitmap;)V

    return-void
.end method
