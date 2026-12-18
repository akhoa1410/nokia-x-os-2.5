.class Lcom/nokia/homescreen/apps_menu/FolderView$3;
.super Ljava/lang/Object;
.source "FolderView.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/nokia/homescreen/apps_menu/FolderView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/nokia/homescreen/apps_menu/FolderView;


# direct methods
.method constructor <init>(Lcom/nokia/homescreen/apps_menu/FolderView;)V
    .locals 0

    .prologue
    .line 501
    iput-object p1, p0, Lcom/nokia/homescreen/apps_menu/FolderView$3;->this$0:Lcom/nokia/homescreen/apps_menu/FolderView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLongClick(Landroid/view/View;)Z
    .locals 2
    .param p1, "view"    # Landroid/view/View;

    .prologue
    const/4 v1, 0x1

    .line 504
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/FolderView$3;->this$0:Lcom/nokia/homescreen/apps_menu/FolderView;

    invoke-static {v0}, Lcom/nokia/homescreen/apps_menu/FolderView;->access$100(Lcom/nokia/homescreen/apps_menu/FolderView;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 505
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/FolderView$3;->this$0:Lcom/nokia/homescreen/apps_menu/FolderView;

    invoke-virtual {v0, v1, v1}, Lcom/nokia/homescreen/apps_menu/FolderView;->setEditMode(ZZ)V

    .line 507
    :cond_0
    return v1
.end method
