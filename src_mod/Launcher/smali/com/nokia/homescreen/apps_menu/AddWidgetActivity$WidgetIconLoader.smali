.class public Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$WidgetIconLoader;
.super Landroid/os/AsyncTask;
.source "AddWidgetActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/nokia/homescreen/apps_menu/AddWidgetActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "WidgetIconLoader"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask",
        "<",
        "Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$ViewHolder;",
        "Ljava/lang/Void;",
        "Landroid/graphics/drawable/Drawable;",
        ">;"
    }
.end annotation


# instance fields
.field private final desc:Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$ItemData;

.field private final imageViewReference:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference",
            "<",
            "Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$ViewHolder;",
            ">;"
        }
    .end annotation
.end field

.field private final mContext:Landroid/content/Context;

.field final synthetic this$0:Lcom/nokia/homescreen/apps_menu/AddWidgetActivity;


# direct methods
.method public constructor <init>(Lcom/nokia/homescreen/apps_menu/AddWidgetActivity;Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$ViewHolder;Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$ItemData;Landroid/content/Context;)V
    .locals 1
    .param p2, "holder"    # Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$ViewHolder;
    .param p3, "item"    # Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$ItemData;
    .param p4, "context"    # Landroid/content/Context;

    .prologue
    .line 311
    iput-object p1, p0, Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$WidgetIconLoader;->this$0:Lcom/nokia/homescreen/apps_menu/AddWidgetActivity;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    .line 312
    iput-object p4, p0, Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$WidgetIconLoader;->mContext:Landroid/content/Context;

    .line 313
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$WidgetIconLoader;->imageViewReference:Ljava/lang/ref/WeakReference;

    .line 314
    iput-object p3, p0, Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$WidgetIconLoader;->desc:Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$ItemData;

    .line 315
    return-void
.end method


# virtual methods
.method protected varargs doInBackground([Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$ViewHolder;)Landroid/graphics/drawable/Drawable;
    .locals 17
    .param p1, "params"    # [Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$ViewHolder;

    .prologue
    .line 328
    const/4 v4, 0x0

    .line 329
    .local v4, "drawable":Landroid/graphics/drawable/Drawable;
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$WidgetIconLoader;->desc:Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$ItemData;

    iget v14, v14, Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$ItemData;->type:I

    const/4 v15, 0x2

    if-ne v14, v15, :cond_1

    .line 331
    :try_start_0
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$WidgetIconLoader;->mContext:Landroid/content/Context;

    invoke-virtual {v14}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v14

    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$WidgetIconLoader;->desc:Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$ItemData;

    iget-object v15, v15, Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$ItemData;->iconUri:Landroid/net/Uri;

    invoke-virtual {v14, v15}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v13

    .line 332
    .local v13, "stream":Ljava/io/InputStream;
    if-eqz v13, :cond_0

    .line 333
    invoke-static {v13}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 334
    .local v2, "bmp":Landroid/graphics/Bitmap;
    invoke-virtual {v13}, Ljava/io/InputStream;->close()V

    .line 335
    if-eqz v2, :cond_0

    .line 336
    new-instance v5, Landroid/graphics/drawable/BitmapDrawable;

    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$WidgetIconLoader;->this$0:Lcom/nokia/homescreen/apps_menu/AddWidgetActivity;

    invoke-virtual {v14}, Landroid/view/ContextThemeWrapper;->getResources()Landroid/content/res/Resources;

    move-result-object v14

    invoke-direct {v5, v14, v2}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2

    .end local v4    # "drawable":Landroid/graphics/drawable/Drawable;
    .local v5, "drawable":Landroid/graphics/drawable/Drawable;
    move-object v4, v5

    .end local v2    # "bmp":Landroid/graphics/Bitmap;
    .end local v5    # "drawable":Landroid/graphics/drawable/Drawable;
    .end local v13    # "stream":Ljava/io/InputStream;
    .restart local v4    # "drawable":Landroid/graphics/drawable/Drawable;
    :cond_0
    :goto_0
    move-object v14, v4

    .line 378
    :goto_1
    return-object v14

    .line 339
    :catch_0
    move-exception v7

    .line 341
    .local v7, "err":Ljava/io/FileNotFoundException;
    :try_start_1
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$WidgetIconLoader;->mContext:Landroid/content/Context;

    invoke-virtual {v14}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v10

    .line 342
    .local v10, "pm":Landroid/content/pm/PackageManager;
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$WidgetIconLoader;->desc:Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$ItemData;

    iget-object v11, v14, Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$ItemData;->provider:Ljava/lang/Object;

    check-cast v11, Landroid/appwidget/AppWidgetProviderInfo;

    .line 343
    .local v11, "provider":Landroid/appwidget/AppWidgetProviderInfo;
    if-eqz v11, :cond_0

    .line 344
    iget-object v14, v11, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    invoke-virtual {v14}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v10, v14}, Landroid/content/pm/PackageManager;->getApplicationIcon(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    :try_end_1
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_1 .. :try_end_1} :catch_1

    move-result-object v4

    goto :goto_0

    .line 346
    .end local v10    # "pm":Landroid/content/pm/PackageManager;
    .end local v11    # "provider":Landroid/appwidget/AppWidgetProviderInfo;
    :catch_1
    move-exception v6

    .line 347
    .local v6, "e":Landroid/content/pm/PackageManager$NameNotFoundException;
    const-string v14, "AddWidgetActivity"

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    const-string v16, "Can\'t take application icon. "

    invoke-virtual/range {v15 .. v16}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v15

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$WidgetIconLoader;->desc:Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$ItemData;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$ItemData;->provider:Ljava/lang/Object;

    move-object/from16 v16, v0

    invoke-virtual/range {v15 .. v16}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v15

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v15

    invoke-static {v14, v15}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 349
    .end local v6    # "e":Landroid/content/pm/PackageManager$NameNotFoundException;
    .end local v7    # "err":Ljava/io/FileNotFoundException;
    :catch_2
    move-exception v7

    .line 350
    .local v7, "err":Ljava/io/IOException;
    const-string v14, "AddWidgetActivity"

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    const-string v16, "Preview image is invalid. "

    invoke-virtual/range {v15 .. v16}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v15

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$WidgetIconLoader;->desc:Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$ItemData;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$ItemData;->iconUri:Landroid/net/Uri;

    move-object/from16 v16, v0

    invoke-virtual/range {v15 .. v16}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v15

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v15

    invoke-static {v14, v15}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 353
    .end local v7    # "err":Ljava/io/IOException;
    :cond_1
    const/4 v12, 0x0

    .line 354
    .local v12, "resources":Landroid/content/res/Resources;
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$WidgetIconLoader;->mContext:Landroid/content/Context;

    invoke-virtual {v14}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v10

    .line 355
    .restart local v10    # "pm":Landroid/content/pm/PackageManager;
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$WidgetIconLoader;->desc:Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$ItemData;

    iget-object v11, v14, Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$ItemData;->provider:Ljava/lang/Object;

    check-cast v11, Landroid/content/pm/ResolveInfo;

    .line 357
    .local v11, "provider":Landroid/content/pm/ResolveInfo;
    if-eqz v11, :cond_2

    iget-object v14, v11, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    if-nez v14, :cond_3

    .line 358
    :cond_2
    const/4 v14, 0x0

    goto/16 :goto_1

    .line 361
    :cond_3
    :try_start_2
    iget-object v9, v11, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    .line 362
    .local v9, "info":Landroid/content/pm/ActivityInfo;
    iget-object v14, v9, Landroid/content/pm/ComponentInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    invoke-virtual {v10, v14}, Landroid/content/pm/PackageManager;->getResourcesForApplication(Landroid/content/pm/ApplicationInfo;)Landroid/content/res/Resources;

    move-result-object v12

    .line 364
    if-eqz v12, :cond_0

    .line 365
    invoke-virtual {v9}, Landroid/content/pm/ComponentInfo;->getIconResource()I

    move-result v8

    .line 366
    .local v8, "iconId":I
    if-eqz v8, :cond_0

    .line 367
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$WidgetIconLoader;->mContext:Landroid/content/Context;

    const-string v15, "activity"

    invoke-virtual {v14, v15}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/ActivityManager;

    .line 370
    .local v1, "activityManager":Landroid/app/ActivityManager;
    invoke-virtual {v1}, Landroid/app/ActivityManager;->getLauncherLargeIconDensity()I

    move-result v3

    .line 371
    .local v3, "density":I
    invoke-virtual {v12, v8, v3}, Landroid/content/res/Resources;->getDrawableForDensity(II)Landroid/graphics/drawable/Drawable;
    :try_end_2
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_2 .. :try_end_2} :catch_3

    move-result-object v4

    goto/16 :goto_0

    .line 374
    .end local v1    # "activityManager":Landroid/app/ActivityManager;
    .end local v3    # "density":I
    .end local v8    # "iconId":I
    .end local v9    # "info":Landroid/content/pm/ActivityInfo;
    :catch_3
    move-exception v6

    .line 375
    .restart local v6    # "e":Landroid/content/pm/PackageManager$NameNotFoundException;
    const-string v14, "AddWidgetActivity"

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    const-string v16, "Preview image is invalid. "

    invoke-virtual/range {v15 .. v16}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v15

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$WidgetIconLoader;->desc:Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$ItemData;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$ItemData;->provider:Ljava/lang/Object;

    move-object/from16 v16, v0

    invoke-virtual/range {v15 .. v16}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v15

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v15

    invoke-static {v14, v15}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_0
.end method

.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p1, "x0"    # [Ljava/lang/Object;

    .prologue
    .line 306
    check-cast p1, [Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$ViewHolder;

    .end local p1    # "x0":[Ljava/lang/Object;
    invoke-virtual {p0, p1}, Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$WidgetIconLoader;->doInBackground([Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$ViewHolder;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    return-object v0
.end method

.method protected onPostExecute(Landroid/graphics/drawable/Drawable;)V
    .locals 3
    .param p1, "result"    # Landroid/graphics/drawable/Drawable;

    .prologue
    .line 319
    invoke-super {p0, p1}, Landroid/os/AsyncTask;->onPostExecute(Ljava/lang/Object;)V

    .line 320
    iget-object v1, p0, Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$WidgetIconLoader;->imageViewReference:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$ViewHolder;

    .line 321
    .local v0, "imageView":Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$ViewHolder;
    if-eqz v0, :cond_0

    iget v1, v0, Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$ViewHolder;->item:I

    iget-object v2, p0, Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$WidgetIconLoader;->desc:Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$ItemData;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    if-ne v1, v2, :cond_0

    .line 322
    iget-object v1, v0, Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$ViewHolder;->iconView:Landroid/widget/ImageView;

    invoke-virtual {v1, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 324
    :cond_0
    return-void
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0
    .param p1, "x0"    # Ljava/lang/Object;

    .prologue
    .line 306
    check-cast p1, Landroid/graphics/drawable/Drawable;

    .end local p1    # "x0":Ljava/lang/Object;
    invoke-virtual {p0, p1}, Lcom/nokia/homescreen/apps_menu/AddWidgetActivity$WidgetIconLoader;->onPostExecute(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method
