.class Lcom/nokia/homescreen/utils/LongClickHelper$CheckForLongPress;
.super Ljava/lang/Object;
.source "LongClickHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/nokia/homescreen/utils/LongClickHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "CheckForLongPress"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/nokia/homescreen/utils/LongClickHelper;


# direct methods
.method constructor <init>(Lcom/nokia/homescreen/utils/LongClickHelper;)V
    .locals 0

    .prologue
    .line 23
    iput-object p1, p0, Lcom/nokia/homescreen/utils/LongClickHelper$CheckForLongPress;->this$0:Lcom/nokia/homescreen/utils/LongClickHelper;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .prologue
    .line 25
    iget-object v0, p0, Lcom/nokia/homescreen/utils/LongClickHelper$CheckForLongPress;->this$0:Lcom/nokia/homescreen/utils/LongClickHelper;

    invoke-static {v0}, Lcom/nokia/homescreen/utils/LongClickHelper;->access$000(Lcom/nokia/homescreen/utils/LongClickHelper;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/nokia/homescreen/utils/LongClickHelper$CheckForLongPress;->this$0:Lcom/nokia/homescreen/utils/LongClickHelper;

    invoke-static {v0}, Lcom/nokia/homescreen/utils/LongClickHelper;->access$000(Lcom/nokia/homescreen/utils/LongClickHelper;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->hasWindowFocus()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/nokia/homescreen/utils/LongClickHelper$CheckForLongPress;->this$0:Lcom/nokia/homescreen/utils/LongClickHelper;

    invoke-static {v0}, Lcom/nokia/homescreen/utils/LongClickHelper;->access$100(Lcom/nokia/homescreen/utils/LongClickHelper;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 27
    iget-object v0, p0, Lcom/nokia/homescreen/utils/LongClickHelper$CheckForLongPress;->this$0:Lcom/nokia/homescreen/utils/LongClickHelper;

    invoke-static {v0}, Lcom/nokia/homescreen/utils/LongClickHelper;->access$000(Lcom/nokia/homescreen/utils/LongClickHelper;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->performLongClick()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 28
    iget-object v0, p0, Lcom/nokia/homescreen/utils/LongClickHelper$CheckForLongPress;->this$0:Lcom/nokia/homescreen/utils/LongClickHelper;

    invoke-static {v0}, Lcom/nokia/homescreen/utils/LongClickHelper;->access$000(Lcom/nokia/homescreen/utils/LongClickHelper;)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setPressed(Z)V

    .line 29
    iget-object v0, p0, Lcom/nokia/homescreen/utils/LongClickHelper$CheckForLongPress;->this$0:Lcom/nokia/homescreen/utils/LongClickHelper;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/nokia/homescreen/utils/LongClickHelper;->access$102(Lcom/nokia/homescreen/utils/LongClickHelper;Z)Z

    .line 32
    :cond_0
    return-void
.end method
