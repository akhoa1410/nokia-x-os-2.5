.class Lcom/nokia/homescreen/fastlane/FastlanePage$2;
.super Ljava/lang/Object;
.source "FastlanePage.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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
    .line 242
    iput-object p1, p0, Lcom/nokia/homescreen/fastlane/FastlanePage$2;->this$0:Lcom/nokia/homescreen/fastlane/FastlanePage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1
    .param p1, "view"    # Landroid/view/View;

    .prologue
    .line 245
    iget-object v0, p0, Lcom/nokia/homescreen/fastlane/FastlanePage$2;->this$0:Lcom/nokia/homescreen/fastlane/FastlanePage;

    invoke-virtual {v0}, Lcom/nokia/homescreen/fastlane/FastlanePage;->onBackPressed()Z

    .line 246
    return-void
.end method
