.class Lcom/nokia/homescreen/apps_menu/FolderTitle$1;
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
    .line 87
    iput-object p1, p0, Lcom/nokia/homescreen/apps_menu/FolderTitle$1;->this$0:Lcom/nokia/homescreen/apps_menu/FolderTitle;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1
    .param p1, "v"    # Landroid/view/View;

    .prologue
    .line 90
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/FolderTitle$1;->this$0:Lcom/nokia/homescreen/apps_menu/FolderTitle;

    invoke-virtual {v0}, Lcom/nokia/homescreen/apps_menu/FolderTitle;->clearTitle()V

    .line 91
    return-void
.end method
