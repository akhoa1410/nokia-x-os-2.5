.class public Lcom/nokia/homescreen/apps_list/AppsListAdapter$CacheLoader;
.super Landroid/os/AsyncTask;
.source "AppsListAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/nokia/homescreen/apps_list/AppsListAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "CacheLoader"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask",
        "<",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        ">;"
    }
.end annotation


# instance fields
.field private context:Landroid/content/Context;

.field private mCursor:Landroid/database/Cursor;

.field final synthetic this$0:Lcom/nokia/homescreen/apps_list/AppsListAdapter;


# direct methods
.method public constructor <init>(Lcom/nokia/homescreen/apps_list/AppsListAdapter;Landroid/content/Context;Landroid/database/Cursor;)V
    .locals 0
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "cursor"    # Landroid/database/Cursor;

    .prologue
    .line 210
    iput-object p1, p0, Lcom/nokia/homescreen/apps_list/AppsListAdapter$CacheLoader;->this$0:Lcom/nokia/homescreen/apps_list/AppsListAdapter;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    .line 211
    iput-object p3, p0, Lcom/nokia/homescreen/apps_list/AppsListAdapter$CacheLoader;->mCursor:Landroid/database/Cursor;

    .line 212
    iput-object p2, p0, Lcom/nokia/homescreen/apps_list/AppsListAdapter$CacheLoader;->context:Landroid/content/Context;

    .line 213
    return-void
.end method


# virtual methods
.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p1, "x0"    # [Ljava/lang/Object;

    .prologue
    .line 206
    check-cast p1, [Ljava/lang/Void;

    .end local p1    # "x0":[Ljava/lang/Object;
    invoke-virtual {p0, p1}, Lcom/nokia/homescreen/apps_list/AppsListAdapter$CacheLoader;->doInBackground([Ljava/lang/Void;)Ljava/lang/Void;

    move-result-object v0

    return-object v0
.end method

.method protected varargs doInBackground([Ljava/lang/Void;)Ljava/lang/Void;
    .locals 10
    .param p1, "params"    # [Ljava/lang/Void;

    .prologue
    .line 222
    const/4 v5, 0x0

    .line 223
    .local v5, "v":Ljava/lang/Void;
    iget-object v6, p0, Lcom/nokia/homescreen/apps_list/AppsListAdapter$CacheLoader;->mCursor:Landroid/database/Cursor;

    if-eqz v6, :cond_2

    iget-object v6, p0, Lcom/nokia/homescreen/apps_list/AppsListAdapter$CacheLoader;->mCursor:Landroid/database/Cursor;

    invoke-interface {v6}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v6

    if-eqz v6, :cond_2

    .line 225
    :cond_0
    iget-object v6, p0, Lcom/nokia/homescreen/apps_list/AppsListAdapter$CacheLoader;->mCursor:Landroid/database/Cursor;

    const-string v7, "activity"

    invoke-static {v6, v7}, Lcom/nokia/homescreen/utils/CursorHelper;->getString(Landroid/database/Cursor;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 226
    .local v0, "activity":Ljava/lang/String;
    iget-object v6, p0, Lcom/nokia/homescreen/apps_list/AppsListAdapter$CacheLoader;->mCursor:Landroid/database/Cursor;

    const-string v7, "source"

    invoke-static {v6, v7}, Lcom/nokia/homescreen/utils/CursorHelper;->getString(Landroid/database/Cursor;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 227
    .local v3, "source":Ljava/lang/String;
    iget-object v6, p0, Lcom/nokia/homescreen/apps_list/AppsListAdapter$CacheLoader;->mCursor:Landroid/database/Cursor;

    const-string v7, "_id"

    invoke-static {v6, v7}, Lcom/nokia/homescreen/utils/CursorHelper;->getInt(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v2

    .line 228
    .local v2, "id":I
    if-eqz v0, :cond_1

    if-eqz v3, :cond_1

    .line 229
    iget-object v6, p0, Lcom/nokia/homescreen/apps_list/AppsListAdapter$CacheLoader;->context:Landroid/content/Context;

    invoke-static {v6, v3, v0}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->getAppIconBitmap(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/graphics/drawable/BitmapDrawable;

    move-result-object v4

    .line 230
    .local v4, "tempDrawable":Landroid/graphics/drawable/BitmapDrawable;
    if-eqz v4, :cond_1

    .line 231
    invoke-virtual {v4}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v6

    iget-object v7, p0, Lcom/nokia/homescreen/apps_list/AppsListAdapter$CacheLoader;->this$0:Lcom/nokia/homescreen/apps_list/AppsListAdapter;

    invoke-static {v7}, Lcom/nokia/homescreen/apps_list/AppsListAdapter;->access$000(Lcom/nokia/homescreen/apps_list/AppsListAdapter;)I

    move-result v7

    iget-object v8, p0, Lcom/nokia/homescreen/apps_list/AppsListAdapter$CacheLoader;->this$0:Lcom/nokia/homescreen/apps_list/AppsListAdapter;

    invoke-static {v8}, Lcom/nokia/homescreen/apps_list/AppsListAdapter;->access$000(Lcom/nokia/homescreen/apps_list/AppsListAdapter;)I

    move-result v8

    const/4 v9, 0x0

    invoke-static {v6, v7, v8, v9}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 232
    .local v1, "bmp":Landroid/graphics/Bitmap;
    invoke-static {}, Lcom/nokia/homescreen/apps_list/AppsListAdapter;->access$100()Landroid/util/LruCache;

    move-result-object v6

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v6, v7, v1}, Landroid/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 235
    .end local v1    # "bmp":Landroid/graphics/Bitmap;
    .end local v4    # "tempDrawable":Landroid/graphics/drawable/BitmapDrawable;
    :cond_1
    iget-object v6, p0, Lcom/nokia/homescreen/apps_list/AppsListAdapter$CacheLoader;->mCursor:Landroid/database/Cursor;

    invoke-interface {v6}, Landroid/database/Cursor;->moveToNext()Z

    move-result v6

    if-nez v6, :cond_0

    .line 237
    .end local v0    # "activity":Ljava/lang/String;
    .end local v2    # "id":I
    .end local v3    # "source":Ljava/lang/String;
    :cond_2
    return-object v5
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0
    .param p1, "x0"    # Ljava/lang/Object;

    .prologue
    .line 206
    check-cast p1, Ljava/lang/Void;

    .end local p1    # "x0":Ljava/lang/Object;
    invoke-virtual {p0, p1}, Lcom/nokia/homescreen/apps_list/AppsListAdapter$CacheLoader;->onPostExecute(Ljava/lang/Void;)V

    return-void
.end method

.method protected onPostExecute(Ljava/lang/Void;)V
    .locals 1
    .param p1, "v"    # Ljava/lang/Void;

    .prologue
    .line 216
    invoke-super {p0, p1}, Landroid/os/AsyncTask;->onPostExecute(Ljava/lang/Object;)V

    .line 217
    iget-object v0, p0, Lcom/nokia/homescreen/apps_list/AppsListAdapter$CacheLoader;->mCursor:Landroid/database/Cursor;

    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    .line 218
    return-void
.end method
