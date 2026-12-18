.class Lcom/nokia/homescreen/apps_menu/FolderPopup$1;
.super Ljava/lang/Object;
.source "FolderPopup.java"

# interfaces
.implements Landroid/widget/TextView$OnEditorActionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/nokia/homescreen/apps_menu/FolderPopup;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/nokia/homescreen/apps_menu/FolderPopup;


# direct methods
.method constructor <init>(Lcom/nokia/homescreen/apps_menu/FolderPopup;)V
    .locals 0

    .prologue
    .line 76
    iput-object p1, p0, Lcom/nokia/homescreen/apps_menu/FolderPopup$1;->this$0:Lcom/nokia/homescreen/apps_menu/FolderPopup;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onEditorAction(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .locals 1
    .param p1, "view"    # Landroid/widget/TextView;
    .param p2, "actionId"    # I
    .param p3, "event"    # Landroid/view/KeyEvent;

    .prologue
    .line 79
    const/4 v0, 0x6

    if-ne p2, v0, :cond_0

    .line 80
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/FolderPopup$1;->this$0:Lcom/nokia/homescreen/apps_menu/FolderPopup;

    invoke-static {v0}, Lcom/nokia/homescreen/apps_menu/FolderPopup;->access$000(Lcom/nokia/homescreen/apps_menu/FolderPopup;)V

    .line 81
    const/4 v0, 0x1

    .line 83
    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method
