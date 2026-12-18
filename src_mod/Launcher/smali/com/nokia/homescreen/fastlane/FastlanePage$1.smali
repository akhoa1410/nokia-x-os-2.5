.class Lcom/nokia/homescreen/fastlane/FastlanePage$1;
.super Ljava/lang/Object;
.source "FastlanePage.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/nokia/homescreen/fastlane/FastlanePage;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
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
    .line 163
    iput-object p1, p0, Lcom/nokia/homescreen/fastlane/FastlanePage$1;->this$0:Lcom/nokia/homescreen/fastlane/FastlanePage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2
    .param p1, "view"    # Landroid/view/View;

    .prologue
    .line 166
    iget-object v0, p0, Lcom/nokia/homescreen/fastlane/FastlanePage$1;->this$0:Lcom/nokia/homescreen/fastlane/FastlanePage;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/nokia/homescreen/fastlane/FastlanePage;->setEditMode(Z)V

    .line 167
    return-void
.end method
