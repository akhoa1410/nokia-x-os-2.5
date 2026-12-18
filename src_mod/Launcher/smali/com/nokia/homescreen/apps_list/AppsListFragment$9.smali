.class Lcom/nokia/homescreen/apps_list/AppsListFragment$9;
.super Ljava/lang/Object;
.source "AppsListFragment.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/nokia/homescreen/apps_list/AppsListFragment;->deleteFolder(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/nokia/homescreen/apps_list/AppsListFragment;

.field final synthetic val$folderID:I


# direct methods
.method constructor <init>(Lcom/nokia/homescreen/apps_list/AppsListFragment;I)V
    .locals 0

    .prologue
    .line 429
    iput-object p1, p0, Lcom/nokia/homescreen/apps_list/AppsListFragment$9;->this$0:Lcom/nokia/homescreen/apps_list/AppsListFragment;

    iput p2, p0, Lcom/nokia/homescreen/apps_list/AppsListFragment$9;->val$folderID:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2
    .param p1, "dialog"    # Landroid/content/DialogInterface;
    .param p2, "which"    # I

    .prologue
    .line 433
    iget-object v0, p0, Lcom/nokia/homescreen/apps_list/AppsListFragment$9;->this$0:Lcom/nokia/homescreen/apps_list/AppsListFragment;

    invoke-static {v0}, Lcom/nokia/homescreen/apps_list/AppsListFragment;->access$200(Lcom/nokia/homescreen/apps_list/AppsListFragment;)Lcom/nokia/homescreen/apps_menu/AppsMenuContent;

    move-result-object v0

    iget v1, p0, Lcom/nokia/homescreen/apps_list/AppsListFragment$9;->val$folderID:I

    invoke-virtual {v0, v1}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->deleteFolder(I)V

    .line 434
    return-void
.end method
