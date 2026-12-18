.class final Lcom/nokia/homescreen/future/NextAlertLoader$ForceLoadContentObserver;
.super Landroid/database/ContentObserver;
.source "NextAlertLoader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/nokia/homescreen/future/NextAlertLoader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "ForceLoadContentObserver"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/nokia/homescreen/future/NextAlertLoader;


# direct methods
.method public constructor <init>(Lcom/nokia/homescreen/future/NextAlertLoader;)V
    .locals 1

    .prologue
    .line 38
    iput-object p1, p0, Lcom/nokia/homescreen/future/NextAlertLoader$ForceLoadContentObserver;->this$0:Lcom/nokia/homescreen/future/NextAlertLoader;

    .line 39
    invoke-static {p1}, Lcom/nokia/homescreen/future/NextAlertLoader;->access$000(Lcom/nokia/homescreen/future/NextAlertLoader;)Landroid/os/Handler;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    .line 40
    return-void
.end method


# virtual methods
.method public deliverSelfNotifications()Z
    .locals 1

    .prologue
    .line 44
    const/4 v0, 0x1

    return v0
.end method

.method public onChange(Z)V
    .locals 1
    .param p1, "selfChange"    # Z

    .prologue
    .line 49
    iget-object v0, p0, Lcom/nokia/homescreen/future/NextAlertLoader$ForceLoadContentObserver;->this$0:Lcom/nokia/homescreen/future/NextAlertLoader;

    invoke-virtual {v0}, Landroid/support/v4/content/Loader;->onContentChanged()V

    .line 50
    return-void
.end method
