.class Lcom/nokia/homescreen/apps_menu/FolderTitle$2;
.super Ljava/lang/Object;
.source "FolderTitle.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/nokia/homescreen/apps_menu/FolderTitle;->init(Landroid/widget/ImageView;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/nokia/homescreen/apps_menu/FolderTitle;


# direct methods
.method constructor <init>(Lcom/nokia/homescreen/apps_menu/FolderTitle;)V
    .locals 0

    .prologue
    .line 97
    iput-object p1, p0, Lcom/nokia/homescreen/apps_menu/FolderTitle$2;->this$0:Lcom/nokia/homescreen/apps_menu/FolderTitle;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2
    .param p1, "v"    # Landroid/view/View;

    .prologue
    const/4 v1, 0x1

    .line 100
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/FolderTitle$2;->this$0:Lcom/nokia/homescreen/apps_menu/FolderTitle;

    invoke-virtual {v0, v1}, Lcom/nokia/homescreen/apps_menu/FolderTitle;->setEditMode(Z)V

    .line 101
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/FolderTitle$2;->this$0:Lcom/nokia/homescreen/apps_menu/FolderTitle;

    invoke-virtual {v0, v1}, Lcom/nokia/homescreen/apps_menu/FolderTitle;->setCursorVisiblity(Z)V

    .line 102
    return-void
.end method
