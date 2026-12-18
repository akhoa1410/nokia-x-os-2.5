.class Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcut$AppIconLoader;
.super Landroid/os/AsyncTask;
.source "AppsMenuShortcut.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcut;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "AppIconLoader"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask",
        "<",
        "Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcut$IconViewHolder;",
        "Ljava/lang/Void;",
        "Landroid/graphics/drawable/Drawable;",
        ">;"
    }
.end annotation


# instance fields
.field private final context:Landroid/content/Context;

.field private final imageViewReference:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference",
            "<",
            "Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcut$IconViewHolder;",
            ">;"
        }
    .end annotation
.end field

.field private final mActivity:Ljava/lang/String;

.field private final mSource:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcut$IconViewHolder;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "img"    # Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcut$IconViewHolder;
    .param p3, "source"    # Ljava/lang/String;
    .param p4, "activity"    # Ljava/lang/String;

    .prologue
    .line 316
    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    .line 317
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcut$AppIconLoader;->imageViewReference:Ljava/lang/ref/WeakReference;

    .line 318
    iput-object p3, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcut$AppIconLoader;->mSource:Ljava/lang/String;

    .line 319
    iput-object p4, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcut$AppIconLoader;->mActivity:Ljava/lang/String;

    .line 320
    iput-object p1, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcut$AppIconLoader;->context:Landroid/content/Context;

    .line 321
    return-void
.end method


# virtual methods
.method protected varargs doInBackground([Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcut$IconViewHolder;)Landroid/graphics/drawable/Drawable;
    .locals 3
    .param p1, "params"    # [Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcut$IconViewHolder;

    .prologue
    .line 335
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcut$AppIconLoader;->context:Landroid/content/Context;

    iget-object v1, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcut$AppIconLoader;->mSource:Ljava/lang/String;

    iget-object v2, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcut$AppIconLoader;->mActivity:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->getAppNormalIcon(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    return-object v0
.end method

.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p1, "x0"    # [Ljava/lang/Object;

    .prologue
    .line 310
    check-cast p1, [Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcut$IconViewHolder;

    .end local p1    # "x0":[Ljava/lang/Object;
    invoke-virtual {p0, p1}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcut$AppIconLoader;->doInBackground([Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcut$IconViewHolder;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    return-object v0
.end method

.method protected onPostExecute(Landroid/graphics/drawable/Drawable;)V
    .locals 3
    .param p1, "result"    # Landroid/graphics/drawable/Drawable;

    .prologue
    .line 325
    invoke-super {p0, p1}, Landroid/os/AsyncTask;->onPostExecute(Ljava/lang/Object;)V

    .line 326
    iget-object v1, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcut$AppIconLoader;->imageViewReference:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcut$IconViewHolder;

    .line 327
    .local v0, "imageView":Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcut$IconViewHolder;
    if-eqz v0, :cond_0

    .line 328
    iget-object v1, v0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcut$IconViewHolder;->heldIcon:Landroid/widget/ImageView;

    invoke-virtual {v1, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 329
    iget-object v1, v0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcut$IconViewHolder;->heldIcon:Landroid/widget/ImageView;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 331
    :cond_0
    return-void
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0
    .param p1, "x0"    # Ljava/lang/Object;

    .prologue
    .line 310
    check-cast p1, Landroid/graphics/drawable/Drawable;

    .end local p1    # "x0":Ljava/lang/Object;
    invoke-virtual {p0, p1}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcut$AppIconLoader;->onPostExecute(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method
