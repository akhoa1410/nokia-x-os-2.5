.class Lcom/nokia/homescreen/LauncherActivity$1$1;
.super Ljava/lang/Object;
.source "LauncherActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/nokia/homescreen/LauncherActivity$1;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/nokia/homescreen/LauncherActivity$1;


# direct methods
.method constructor <init>(Lcom/nokia/homescreen/LauncherActivity$1;)V
    .locals 0

    .prologue
    .line 143
    iput-object p1, p0, Lcom/nokia/homescreen/LauncherActivity$1$1;->this$1:Lcom/nokia/homescreen/LauncherActivity$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .prologue
    const/4 v1, -0x2

    .line 146
    new-instance v0, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v0, v1, v1}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    .line 149
    .local v0, "lp":Landroid/widget/RelativeLayout$LayoutParams;
    const/16 v1, 0xd

    const/4 v2, -0x1

    invoke-virtual {v0, v1, v2}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    .line 150
    iget-object v1, p0, Lcom/nokia/homescreen/LauncherActivity$1$1;->this$1:Lcom/nokia/homescreen/LauncherActivity$1;

    iget-object v1, v1, Lcom/nokia/homescreen/LauncherActivity$1;->this$0:Lcom/nokia/homescreen/LauncherActivity;

    invoke-static {v1}, Lcom/nokia/homescreen/LauncherActivity;->access$000(Lcom/nokia/homescreen/LauncherActivity;)Landroid/view/View;

    move-result-object v1

    const/4 v2, 0x4

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 151
    iget-object v1, p0, Lcom/nokia/homescreen/LauncherActivity$1$1;->this$1:Lcom/nokia/homescreen/LauncherActivity$1;

    iget-object v1, v1, Lcom/nokia/homescreen/LauncherActivity$1;->this$0:Lcom/nokia/homescreen/LauncherActivity;

    iget-object v2, p0, Lcom/nokia/homescreen/LauncherActivity$1$1;->this$1:Lcom/nokia/homescreen/LauncherActivity$1;

    iget-object v2, v2, Lcom/nokia/homescreen/LauncherActivity$1;->this$0:Lcom/nokia/homescreen/LauncherActivity;

    invoke-static {v2}, Lcom/nokia/homescreen/LauncherActivity;->access$000(Lcom/nokia/homescreen/LauncherActivity;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v1, v2, v0}, Landroid/app/Activity;->addContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 152
    return-void
.end method
