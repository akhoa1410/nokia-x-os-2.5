.class Lcom/nokia/homescreen/LauncherActivity$2$1;
.super Ljava/lang/Object;
.source "LauncherActivity.java"

# interfaces
.implements Lcom/nokia/homescreen/apps_list/AppsListFragment$AppListCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/nokia/homescreen/LauncherActivity$2;->onPageSelected(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/nokia/homescreen/LauncherActivity$2;


# direct methods
.method constructor <init>(Lcom/nokia/homescreen/LauncherActivity$2;)V
    .locals 0

    .prologue
    .line 212
    iput-object p1, p0, Lcom/nokia/homescreen/LauncherActivity$2$1;->this$1:Lcom/nokia/homescreen/LauncherActivity$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public MoveToHome()V
    .locals 2

    .prologue
    .line 215
    iget-object v0, p0, Lcom/nokia/homescreen/LauncherActivity$2$1;->this$1:Lcom/nokia/homescreen/LauncherActivity$2;

    iget-object v0, v0, Lcom/nokia/homescreen/LauncherActivity$2;->this$0:Lcom/nokia/homescreen/LauncherActivity;

    invoke-static {v0}, Lcom/nokia/homescreen/LauncherActivity;->access$200(Lcom/nokia/homescreen/LauncherActivity;)Lcom/nokia/homescreen/HomescreenViewPager;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/support/v4/view/ViewPager;->setCurrentItem(I)V

    .line 216
    return-void
.end method
