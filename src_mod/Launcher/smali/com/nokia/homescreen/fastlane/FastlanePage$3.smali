.class Lcom/nokia/homescreen/fastlane/FastlanePage$3;
.super Ljava/lang/Object;
.source "FastlanePage.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/nokia/homescreen/fastlane/FastlanePage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/nokia/homescreen/fastlane/FastlanePage;


# direct methods
.method constructor <init>(Lcom/nokia/homescreen/fastlane/FastlanePage;)V
    .locals 0

    .prologue
    .line 249
    iput-object p1, p0, Lcom/nokia/homescreen/fastlane/FastlanePage$3;->this$0:Lcom/nokia/homescreen/fastlane/FastlanePage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLongClick(Landroid/view/View;)Z
    .locals 2
    .param p1, "view"    # Landroid/view/View;

    .prologue
    const/4 v0, 0x1

    .line 252
    iget-object v1, p0, Lcom/nokia/homescreen/fastlane/FastlanePage$3;->this$0:Lcom/nokia/homescreen/fastlane/FastlanePage;

    invoke-virtual {v1}, Lcom/nokia/homescreen/fastlane/FastlanePage;->isEditMode()Z

    move-result v1

    if-nez v1, :cond_0

    .line 253
    iget-object v1, p0, Lcom/nokia/homescreen/fastlane/FastlanePage$3;->this$0:Lcom/nokia/homescreen/fastlane/FastlanePage;

    invoke-virtual {v1, v0}, Lcom/nokia/homescreen/fastlane/FastlanePage;->setEditMode(Z)V

    .line 257
    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method
