.class Lcom/nokia/homescreen/apps_menu/FolderView$2;
.super Ljava/lang/Object;
.source "FolderView.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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
    .line 494
    iput-object p1, p0, Lcom/nokia/homescreen/apps_menu/FolderView$2;->this$0:Lcom/nokia/homescreen/apps_menu/FolderView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3
    .param p1, "view"    # Landroid/view/View;

    .prologue
    .line 497
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/FolderView$2;->this$0:Lcom/nokia/homescreen/apps_menu/FolderView;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lcom/nokia/homescreen/apps_menu/FolderView;->setEditMode(ZZ)V

    .line 498
    return-void
.end method
