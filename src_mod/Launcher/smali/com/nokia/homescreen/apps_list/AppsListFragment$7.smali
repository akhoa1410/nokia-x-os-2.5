.class Lcom/nokia/homescreen/apps_list/AppsListFragment$7;
.super Ljava/lang/Object;
.source "AppsListFragment.java"

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/nokia/homescreen/apps_list/AppsListFragment;->onContextItemSelected(Landroid/view/MenuItem;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/nokia/homescreen/apps_list/AppsListFragment;


# direct methods
.method constructor <init>(Lcom/nokia/homescreen/apps_list/AppsListFragment;)V
    .locals 0

    .prologue
    .line 364
    iput-object p1, p0, Lcom/nokia/homescreen/apps_list/AppsListFragment$7;->this$0:Lcom/nokia/homescreen/apps_list/AppsListFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDismiss(Landroid/content/DialogInterface;)V
    .locals 2
    .param p1, "dialog"    # Landroid/content/DialogInterface;

    .prologue
    .line 367
    iget-object v0, p0, Lcom/nokia/homescreen/apps_list/AppsListFragment$7;->this$0:Lcom/nokia/homescreen/apps_list/AppsListFragment;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/nokia/homescreen/apps_list/AppsListFragment;->access$1102(Lcom/nokia/homescreen/apps_list/AppsListFragment;Landroid/app/AlertDialog;)Landroid/app/AlertDialog;

    .line 368
    return-void
.end method
