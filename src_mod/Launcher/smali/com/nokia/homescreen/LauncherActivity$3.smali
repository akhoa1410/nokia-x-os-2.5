.class Lcom/nokia/homescreen/LauncherActivity$3;
.super Landroid/content/BroadcastReceiver;
.source "LauncherActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/nokia/homescreen/LauncherActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/nokia/homescreen/LauncherActivity;


# direct methods
.method constructor <init>(Lcom/nokia/homescreen/LauncherActivity;)V
    .locals 0

    .prologue
    .line 546
    iput-object p1, p0, Lcom/nokia/homescreen/LauncherActivity$3;->this$0:Lcom/nokia/homescreen/LauncherActivity;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 4
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .prologue
    .line 549
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    .line 550
    .local v0, "action":Ljava/lang/String;
    const-string v1, "com.nokia.homescreen.CHANGE_OPTIONS_MENU_VISIBILITY"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 551
    iget-object v1, p0, Lcom/nokia/homescreen/LauncherActivity$3;->this$0:Lcom/nokia/homescreen/LauncherActivity;

    const-string v2, "visibility"

    const/4 v3, 0x1

    invoke-virtual {p2, v2, v3}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v2

    invoke-static {v1, v2}, Lcom/nokia/homescreen/LauncherActivity;->access$602(Lcom/nokia/homescreen/LauncherActivity;Z)Z

    .line 552
    iget-object v1, p0, Lcom/nokia/homescreen/LauncherActivity$3;->this$0:Lcom/nokia/homescreen/LauncherActivity;

    invoke-virtual {v1}, Landroid/app/Activity;->invalidateOptionsMenu()V

    .line 558
    :cond_0
    :goto_0
    return-void

    .line 553
    :cond_1
    const-string v1, "com.nokia.homescreen.REMOVE_WAIT_TXT"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 554
    iget-object v1, p0, Lcom/nokia/homescreen/LauncherActivity$3;->this$0:Lcom/nokia/homescreen/LauncherActivity;

    iget-object v1, v1, Lcom/nokia/homescreen/LauncherActivity;->mWaitTxtlayout:Landroid/widget/RelativeLayout;

    invoke-virtual {v1}, Landroid/view/ViewGroup;->removeAllViews()V

    .line 555
    iget-object v1, p0, Lcom/nokia/homescreen/LauncherActivity$3;->this$0:Lcom/nokia/homescreen/LauncherActivity;

    const/4 v2, 0x0

    iput-object v2, v1, Lcom/nokia/homescreen/LauncherActivity;->mWaitTxtlayout:Landroid/widget/RelativeLayout;

    .line 556
    iget-object v1, p0, Lcom/nokia/homescreen/LauncherActivity$3;->this$0:Lcom/nokia/homescreen/LauncherActivity;

    invoke-static {v1}, Lcom/nokia/homescreen/LauncherActivity;->access$000(Lcom/nokia/homescreen/LauncherActivity;)Landroid/view/View;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0
.end method
