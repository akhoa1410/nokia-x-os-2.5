.class Lcom/nokia/glancescreen/GlanceScreenView$GlanceIconLoaderTask;
.super Landroid/os/AsyncTask;
.source "GlanceScreenView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/nokia/glancescreen/GlanceScreenView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "GlanceIconLoaderTask"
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
.field final synthetic this$0:Lcom/nokia/glancescreen/GlanceScreenView;


# direct methods
.method private constructor <init>(Lcom/nokia/glancescreen/GlanceScreenView;)V
    .locals 0

    .prologue
    .line 241
    iput-object p1, p0, Lcom/nokia/glancescreen/GlanceScreenView$GlanceIconLoaderTask;->this$0:Lcom/nokia/glancescreen/GlanceScreenView;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/nokia/glancescreen/GlanceScreenView;Lcom/nokia/glancescreen/GlanceScreenView$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/nokia/glancescreen/GlanceScreenView;
    .param p2, "x1"    # Lcom/nokia/glancescreen/GlanceScreenView$1;

    .prologue
    .line 241
    invoke-direct {p0, p1}, Lcom/nokia/glancescreen/GlanceScreenView$GlanceIconLoaderTask;-><init>(Lcom/nokia/glancescreen/GlanceScreenView;)V

    return-void
.end method


# virtual methods
.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p1, "x0"    # [Ljava/lang/Object;

    .prologue
    .line 241
    check-cast p1, [Ljava/lang/Void;

    .end local p1    # "x0":[Ljava/lang/Object;
    invoke-virtual {p0, p1}, Lcom/nokia/glancescreen/GlanceScreenView$GlanceIconLoaderTask;->doInBackground([Ljava/lang/Void;)Ljava/lang/Void;

    move-result-object v0

    return-object v0
.end method

.method protected varargs doInBackground([Ljava/lang/Void;)Ljava/lang/Void;
    .locals 18
    .param p1, "params"    # [Ljava/lang/Void;

    .prologue
    .line 245
    const-string v2, "GlanceScreenView"

    const-string v4, "Starting to refresh glance notification icons in GlanceIconLoaderTask"

    invoke-static {v2, v4}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 246
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/nokia/glancescreen/GlanceScreenView$GlanceIconLoaderTask;->this$0:Lcom/nokia/glancescreen/GlanceScreenView;

    invoke-static {v2}, Lcom/nokia/glancescreen/GlanceScreenView;->access$000(Lcom/nokia/glancescreen/GlanceScreenView;)Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    .line 248
    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    .line 252
    .local v12, "glanceIconEntries":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/nokia/glancescreen/GlanceScreenView$GlanceIconEntry;>;"
    :try_start_0
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/nokia/glancescreen/GlanceScreenView$GlanceIconLoaderTask;->this$0:Lcom/nokia/glancescreen/GlanceScreenView;

    invoke-static {v2}, Lcom/nokia/glancescreen/GlanceScreenView;->access$200(Lcom/nokia/glancescreen/GlanceScreenView;)Landroid/app/INotificationManager;

    move-result-object v2

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/nokia/glancescreen/GlanceScreenView$GlanceIconLoaderTask;->this$0:Lcom/nokia/glancescreen/GlanceScreenView;

    invoke-static {v4}, Lcom/nokia/glancescreen/GlanceScreenView;->access$100(Lcom/nokia/glancescreen/GlanceScreenView;)Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v2, v4}, Landroid/app/INotificationManager;->getActiveNotificationsLight(Ljava/lang/String;)[Landroid/service/notification/StatusBarNotification;

    move-result-object v7

    .line 254
    .local v7, "activeNotifications":[Landroid/service/notification/StatusBarNotification;
    if-nez v7, :cond_0

    .line 255
    const-string v2, "GlanceScreenView"

    const-string v4, "getActiveNotificationsLight returned null!"

    invoke-static {v2, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 256
    const/4 v2, 0x0

    .line 291
    .end local v7    # "activeNotifications":[Landroid/service/notification/StatusBarNotification;
    :goto_0
    return-object v2

    .line 258
    .restart local v7    # "activeNotifications":[Landroid/service/notification/StatusBarNotification;
    :cond_0
    const-string v2, "GlanceScreenView"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Got "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    array-length v5, v7

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " active notifications"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 259
    new-instance v17, Ljava/util/ArrayList;

    invoke-direct/range {v17 .. v17}, Ljava/util/ArrayList;-><init>()V

    .line 260
    .local v17, "tmpEntries":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/nokia/glancescreen/GlanceScreenView$GlanceIconEntry;>;"
    move-object v8, v7

    .local v8, "arr$":[Landroid/service/notification/StatusBarNotification;
    array-length v14, v8

    .local v14, "len$":I
    const/4 v13, 0x0

    .local v13, "i$":I
    :goto_1
    if-ge v13, v14, :cond_1

    aget-object v16, v8, v13

    .line 261
    .local v16, "statusBarNotification":Landroid/service/notification/StatusBarNotification;
    invoke-virtual/range {p0 .. p0}, Landroid/os/AsyncTask;->isCancelled()Z

    move-result v2

    if-eqz v2, :cond_6

    .line 271
    .end local v16    # "statusBarNotification":Landroid/service/notification/StatusBarNotification;
    :cond_1
    invoke-static/range {v17 .. v17}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 272
    invoke-virtual/range {v17 .. v17}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v13

    .local v13, "i$":Ljava/util/Iterator;
    :cond_2
    :goto_2
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/nokia/glancescreen/GlanceScreenView$GlanceIconEntry;

    .line 273
    .local v11, "entry":Lcom/nokia/glancescreen/GlanceScreenView$GlanceIconEntry;
    invoke-virtual/range {p0 .. p0}, Landroid/os/AsyncTask;->isCancelled()Z
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    move-result v2

    if-eqz v2, :cond_9

    .line 282
    .end local v7    # "activeNotifications":[Landroid/service/notification/StatusBarNotification;
    .end local v8    # "arr$":[Landroid/service/notification/StatusBarNotification;
    .end local v11    # "entry":Lcom/nokia/glancescreen/GlanceScreenView$GlanceIconEntry;
    .end local v13    # "i$":Ljava/util/Iterator;
    .end local v14    # "len$":I
    .end local v17    # "tmpEntries":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/nokia/glancescreen/GlanceScreenView$GlanceIconEntry;>;"
    :cond_3
    :goto_3
    invoke-virtual {v12}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v13

    .restart local v13    # "i$":Ljava/util/Iterator;
    :cond_4
    :goto_4
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/nokia/glancescreen/GlanceScreenView$GlanceIconEntry;

    .line 283
    .restart local v11    # "entry":Lcom/nokia/glancescreen/GlanceScreenView$GlanceIconEntry;
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/nokia/glancescreen/GlanceScreenView$GlanceIconLoaderTask;->this$0:Lcom/nokia/glancescreen/GlanceScreenView;

    invoke-static {v2}, Lcom/nokia/glancescreen/GlanceScreenView;->access$000(Lcom/nokia/glancescreen/GlanceScreenView;)Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v4, 0x7

    if-ge v2, v4, :cond_5

    invoke-virtual/range {p0 .. p0}, Landroid/os/AsyncTask;->isCancelled()Z

    move-result v2

    if-eqz v2, :cond_a

    .line 291
    .end local v11    # "entry":Lcom/nokia/glancescreen/GlanceScreenView$GlanceIconEntry;
    :cond_5
    const/4 v2, 0x0

    goto :goto_0

    .line 262
    .restart local v7    # "activeNotifications":[Landroid/service/notification/StatusBarNotification;
    .restart local v8    # "arr$":[Landroid/service/notification/StatusBarNotification;
    .local v13, "i$":I
    .restart local v14    # "len$":I
    .restart local v16    # "statusBarNotification":Landroid/service/notification/StatusBarNotification;
    .restart local v17    # "tmpEntries":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/nokia/glancescreen/GlanceScreenView$GlanceIconEntry;>;"
    :cond_6
    const/4 v3, 0x0

    .line 263
    .local v3, "icon":I
    :try_start_1
    invoke-virtual/range {v16 .. v16}, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;

    move-result-object v15

    .line 264
    .local v15, "notification":Landroid/app/Notification;
    if-eqz v15, :cond_7

    iget v3, v15, Landroid/app/Notification;->icon:I

    .line 265
    :cond_7
    if-eqz v3, :cond_8

    .line 266
    new-instance v1, Lcom/nokia/glancescreen/GlanceScreenView$GlanceIconEntry;

    invoke-virtual/range {v16 .. v16}, Landroid/service/notification/StatusBarNotification;->getPackageName()Ljava/lang/String;

    move-result-object v2

    iget-wide v4, v15, Landroid/app/Notification;->when:J

    iget v6, v15, Landroid/app/Notification;->iconLevel:I

    invoke-direct/range {v1 .. v6}, Lcom/nokia/glancescreen/GlanceScreenView$GlanceIconEntry;-><init>(Ljava/lang/String;IJI)V

    .line 267
    .local v1, "iconEntry":Lcom/nokia/glancescreen/GlanceScreenView$GlanceIconEntry;
    move-object/from16 v0, v17

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 260
    .end local v1    # "iconEntry":Lcom/nokia/glancescreen/GlanceScreenView$GlanceIconEntry;
    :cond_8
    add-int/lit8 v13, v13, 0x1

    goto :goto_1

    .line 274
    .end local v3    # "icon":I
    .end local v15    # "notification":Landroid/app/Notification;
    .end local v16    # "statusBarNotification":Landroid/service/notification/StatusBarNotification;
    .restart local v11    # "entry":Lcom/nokia/glancescreen/GlanceScreenView$GlanceIconEntry;
    .local v13, "i$":Ljava/util/Iterator;
    :cond_9
    invoke-virtual {v12, v11}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    .line 275
    invoke-virtual {v12, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_2

    .line 278
    .end local v7    # "activeNotifications":[Landroid/service/notification/StatusBarNotification;
    .end local v8    # "arr$":[Landroid/service/notification/StatusBarNotification;
    .end local v11    # "entry":Lcom/nokia/glancescreen/GlanceScreenView$GlanceIconEntry;
    .end local v13    # "i$":Ljava/util/Iterator;
    .end local v14    # "len$":I
    .end local v17    # "tmpEntries":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/nokia/glancescreen/GlanceScreenView$GlanceIconEntry;>;"
    :catch_0
    move-exception v10

    .line 279
    .local v10, "e":Landroid/os/RemoteException;
    const-string v2, "GlanceScreenView"

    const-string v4, "Getting active notifications failed in GlanceIconLoaderTask!"

    invoke-static {v2, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_3

    .line 284
    .end local v10    # "e":Landroid/os/RemoteException;
    .restart local v11    # "entry":Lcom/nokia/glancescreen/GlanceScreenView$GlanceIconEntry;
    .restart local v13    # "i$":Ljava/util/Iterator;
    :cond_a
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/nokia/glancescreen/GlanceScreenView$GlanceIconLoaderTask;->this$0:Lcom/nokia/glancescreen/GlanceScreenView;

    invoke-static {v2}, Lcom/nokia/glancescreen/GlanceScreenView;->access$100(Lcom/nokia/glancescreen/GlanceScreenView;)Landroid/content/Context;

    move-result-object v2

    iget-object v4, v11, Lcom/nokia/glancescreen/GlanceScreenView$GlanceIconEntry;->mPkg:Ljava/lang/String;

    iget v5, v11, Lcom/nokia/glancescreen/GlanceScreenView$GlanceIconEntry;->mIcon:I

    invoke-static {v2, v4, v5}, Landroid/app/IconMetaData;->getIcon(Landroid/content/Context;Ljava/lang/String;I)Landroid/graphics/drawable/Drawable;

    move-result-object v9

    .line 285
    .local v9, "drawable":Landroid/graphics/drawable/Drawable;
    if-eqz v9, :cond_4

    .line 286
    iget v2, v11, Lcom/nokia/glancescreen/GlanceScreenView$GlanceIconEntry;->mIconLevel:I

    invoke-virtual {v9, v2}, Landroid/graphics/drawable/Drawable;->setLevel(I)Z

    .line 287
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/nokia/glancescreen/GlanceScreenView$GlanceIconLoaderTask;->this$0:Lcom/nokia/glancescreen/GlanceScreenView;

    invoke-static {v2}, Lcom/nokia/glancescreen/GlanceScreenView;->access$000(Lcom/nokia/glancescreen/GlanceScreenView;)Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_4
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0
    .param p1, "x0"    # Ljava/lang/Object;

    .prologue
    .line 241
    check-cast p1, Ljava/lang/Void;

    .end local p1    # "x0":Ljava/lang/Object;
    invoke-virtual {p0, p1}, Lcom/nokia/glancescreen/GlanceScreenView$GlanceIconLoaderTask;->onPostExecute(Ljava/lang/Void;)V

    return-void
.end method

.method protected onPostExecute(Ljava/lang/Void;)V
    .locals 2
    .param p1, "result"    # Ljava/lang/Void;

    .prologue
    .line 296
    const-string v0, "GlanceScreenView"

    const-string v1, "Finished refreshing glance notification icons in GlanceIconLoaderTask"

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 297
    iget-object v0, p0, Lcom/nokia/glancescreen/GlanceScreenView$GlanceIconLoaderTask;->this$0:Lcom/nokia/glancescreen/GlanceScreenView;

    invoke-static {v0}, Lcom/nokia/glancescreen/GlanceScreenView;->access$300(Lcom/nokia/glancescreen/GlanceScreenView;)Lcom/nokia/glancescreen/GridAdapter;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 298
    iget-object v0, p0, Lcom/nokia/glancescreen/GlanceScreenView$GlanceIconLoaderTask;->this$0:Lcom/nokia/glancescreen/GlanceScreenView;

    invoke-static {v0}, Lcom/nokia/glancescreen/GlanceScreenView;->access$300(Lcom/nokia/glancescreen/GlanceScreenView;)Lcom/nokia/glancescreen/GridAdapter;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/BaseAdapter;->notifyDataSetChanged()V

    .line 300
    :cond_0
    return-void
.end method
