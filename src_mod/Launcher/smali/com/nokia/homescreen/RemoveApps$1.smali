.class Lcom/nokia/homescreen/RemoveApps$1;
.super Landroid/os/Handler;
.source "RemoveApps.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/nokia/homescreen/RemoveApps;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/nokia/homescreen/RemoveApps;


# direct methods
.method constructor <init>(Lcom/nokia/homescreen/RemoveApps;)V
    .locals 0

    .prologue
    .line 89
    iput-object p1, p0, Lcom/nokia/homescreen/RemoveApps$1;->this$0:Lcom/nokia/homescreen/RemoveApps;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 8
    .param p1, "msg"    # Landroid/os/Message;

    .prologue
    .line 91
    iget v4, p1, Landroid/os/Message;->what:I

    packed-switch v4, :pswitch_data_0

    .line 122
    :cond_0
    :goto_0
    return-void

    .line 93
    :pswitch_0
    iget-object v4, p0, Lcom/nokia/homescreen/RemoveApps$1;->this$0:Lcom/nokia/homescreen/RemoveApps;

    invoke-static {v4}, Lcom/nokia/homescreen/RemoveApps;->access$000(Lcom/nokia/homescreen/RemoveApps;)Ljava/util/Set;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Set;->size()I

    move-result v4

    if-eqz v4, :cond_0

    .line 94
    iget-object v4, p0, Lcom/nokia/homescreen/RemoveApps$1;->this$0:Lcom/nokia/homescreen/RemoveApps;

    invoke-static {v4}, Lcom/nokia/homescreen/RemoveApps;->access$000(Lcom/nokia/homescreen/RemoveApps;)Ljava/util/Set;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    .line 95
    .local v2, "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/lang/Integer;>;"
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v3

    .line 96
    .local v3, "pos":I
    iget-object v4, p0, Lcom/nokia/homescreen/RemoveApps$1;->this$0:Lcom/nokia/homescreen/RemoveApps;

    invoke-static {v4}, Lcom/nokia/homescreen/RemoveApps;->access$000(Lcom/nokia/homescreen/RemoveApps;)Ljava/util/Set;

    move-result-object v4

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 97
    iget-object v4, p0, Lcom/nokia/homescreen/RemoveApps$1;->this$0:Lcom/nokia/homescreen/RemoveApps;

    invoke-static {v4}, Lcom/nokia/homescreen/RemoveApps;->access$100(Lcom/nokia/homescreen/RemoveApps;)Ljava/util/List;

    move-result-object v4

    invoke-interface {v4, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/nokia/homescreen/RemoveApps$AppInfo;

    .line 100
    .local v0, "app":Lcom/nokia/homescreen/RemoveApps$AppInfo;
    iget-object v4, p0, Lcom/nokia/homescreen/RemoveApps$1;->this$0:Lcom/nokia/homescreen/RemoveApps;

    invoke-static {v4}, Lcom/nokia/homescreen/RemoveApps;->access$200(Lcom/nokia/homescreen/RemoveApps;)Landroid/content/pm/PackageManager;

    move-result-object v4

    iget-object v5, v0, Lcom/nokia/homescreen/RemoveApps$AppInfo;->appInfo:Landroid/content/pm/ApplicationInfo;

    iget-object v5, v5, Landroid/content/pm/PackageItemInfo;->packageName:Ljava/lang/String;

    iget-object v6, p0, Lcom/nokia/homescreen/RemoveApps$1;->this$0:Lcom/nokia/homescreen/RemoveApps;

    iget-object v6, v6, Lcom/nokia/homescreen/RemoveApps;->mObserver:Lcom/nokia/homescreen/RemoveApps$PackageDeleteObserver;

    const/4 v7, 0x2

    invoke-virtual {v4, v5, v6, v7}, Landroid/content/pm/PackageManager;->deletePackage(Ljava/lang/String;Landroid/content/pm/IPackageDeleteObserver;I)V

    goto :goto_0

    .line 104
    .end local v0    # "app":Lcom/nokia/homescreen/RemoveApps$AppInfo;
    .end local v2    # "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/lang/Integer;>;"
    .end local v3    # "pos":I
    :pswitch_1
    iget-object v4, p0, Lcom/nokia/homescreen/RemoveApps$1;->this$0:Lcom/nokia/homescreen/RemoveApps;

    invoke-static {v4}, Lcom/nokia/homescreen/RemoveApps;->access$000(Lcom/nokia/homescreen/RemoveApps;)Ljava/util/Set;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Set;->size()I

    move-result v4

    if-nez v4, :cond_0

    .line 105
    iget-object v4, p0, Lcom/nokia/homescreen/RemoveApps$1;->this$0:Lcom/nokia/homescreen/RemoveApps;

    iget-object v4, v4, Lcom/nokia/homescreen/RemoveApps;->mProgressDialog:Landroid/app/ProgressDialog;

    invoke-virtual {v4}, Landroid/app/Dialog;->dismiss()V

    .line 107
    new-instance v1, Landroid/app/AlertDialog$Builder;

    iget-object v4, p0, Lcom/nokia/homescreen/RemoveApps$1;->this$0:Lcom/nokia/homescreen/RemoveApps;

    invoke-direct {v1, v4}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 108
    .local v1, "builder":Landroid/app/AlertDialog$Builder;
    const v4, 0x7f0a0039

    invoke-virtual {v1, v4}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    .line 109
    const v4, 0x7f0a003a

    invoke-virtual {v1, v4}, Landroid/app/AlertDialog$Builder;->setMessage(I)Landroid/app/AlertDialog$Builder;

    .line 110
    const v4, 0x7f0a001b

    new-instance v5, Lcom/nokia/homescreen/RemoveApps$1$1;

    invoke-direct {v5, p0}, Lcom/nokia/homescreen/RemoveApps$1$1;-><init>(Lcom/nokia/homescreen/RemoveApps$1;)V

    invoke-virtual {v1, v4, v5}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 117
    const/4 v4, 0x0

    invoke-virtual {v1, v4}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    .line 118
    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    goto/16 :goto_0

    .line 91
    :pswitch_data_0
    .packed-switch 0x3e8
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method
