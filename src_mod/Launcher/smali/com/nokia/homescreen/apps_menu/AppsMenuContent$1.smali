.class Lcom/nokia/homescreen/apps_menu/AppsMenuContent$1;
.super Ljava/lang/Object;
.source "AppsMenuContent.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/nokia/homescreen/apps_menu/AppsMenuContent;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/nokia/homescreen/apps_menu/AppsMenuContent;


# direct methods
.method constructor <init>(Lcom/nokia/homescreen/apps_menu/AppsMenuContent;)V
    .locals 0

    .prologue
    .line 2472
    iput-object p1, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent$1;->this$0:Lcom/nokia/homescreen/apps_menu/AppsMenuContent;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .prologue
    .line 2475
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent$1;->this$0:Lcom/nokia/homescreen/apps_menu/AppsMenuContent;

    invoke-static {v0}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->access$000(Lcom/nokia/homescreen/apps_menu/AppsMenuContent;)V

    .line 2476
    return-void
.end method
