.class Lcom/nokia/homescreen/LauncherActivity$1;
.super Landroid/widget/TextView;
.source "LauncherActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/nokia/homescreen/LauncherActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field mFlag:Z

.field private mRunnable:Ljava/lang/Runnable;

.field final synthetic this$0:Lcom/nokia/homescreen/LauncherActivity;


# direct methods
.method constructor <init>(Lcom/nokia/homescreen/LauncherActivity;Landroid/content/Context;)V
    .locals 1
    .param p2, "x0"    # Landroid/content/Context;

    .prologue
    .line 140
    iput-object p1, p0, Lcom/nokia/homescreen/LauncherActivity$1;->this$0:Lcom/nokia/homescreen/LauncherActivity;

    invoke-direct {p0, p2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 141
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/nokia/homescreen/LauncherActivity$1;->mFlag:Z

    .line 143
    new-instance v0, Lcom/nokia/homescreen/LauncherActivity$1$1;

    invoke-direct {v0, p0}, Lcom/nokia/homescreen/LauncherActivity$1$1;-><init>(Lcom/nokia/homescreen/LauncherActivity$1;)V

    iput-object v0, p0, Lcom/nokia/homescreen/LauncherActivity$1;->mRunnable:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 2
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    .prologue
    .line 156
    invoke-super {p0, p1}, Landroid/widget/TextView;->onDraw(Landroid/graphics/Canvas;)V

    .line 161
    iget-boolean v0, p0, Lcom/nokia/homescreen/LauncherActivity$1;->mFlag:Z

    if-nez v0, :cond_0

    .line 162
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/nokia/homescreen/LauncherActivity$1;->mFlag:Z

    .line 163
    iget-object v0, p0, Lcom/nokia/homescreen/LauncherActivity$1;->this$0:Lcom/nokia/homescreen/LauncherActivity;

    iget-object v0, v0, Lcom/nokia/homescreen/LauncherActivity;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/nokia/homescreen/LauncherActivity$1;->mRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 164
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/nokia/homescreen/LauncherActivity$1;->mRunnable:Ljava/lang/Runnable;

    .line 166
    :cond_0
    return-void
.end method
