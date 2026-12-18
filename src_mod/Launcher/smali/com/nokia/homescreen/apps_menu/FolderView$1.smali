.class Lcom/nokia/homescreen/apps_menu/FolderView$1;
.super Ljava/lang/Object;
.source "FolderView.java"

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/nokia/homescreen/apps_menu/FolderView;->showNotAvailableDialog()V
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
    .line 406
    iput-object p1, p0, Lcom/nokia/homescreen/apps_menu/FolderView$1;->this$0:Lcom/nokia/homescreen/apps_menu/FolderView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDismiss(Landroid/content/DialogInterface;)V
    .locals 2
    .param p1, "dialog"    # Landroid/content/DialogInterface;

    .prologue
    .line 409
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/FolderView$1;->this$0:Lcom/nokia/homescreen/apps_menu/FolderView;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/nokia/homescreen/apps_menu/FolderView;->access$002(Lcom/nokia/homescreen/apps_menu/FolderView;Landroid/app/AlertDialog;)Landroid/app/AlertDialog;

    .line 410
    return-void
.end method
