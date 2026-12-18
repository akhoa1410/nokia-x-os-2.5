.class Lcom/android/settings/FastlaneSettings$1;
.super Ljava/lang/Object;
.source "FastlaneSettings.java"

# interfaces
.implements Landroid/view/View$OnKeyListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/settings/FastlaneSettings;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/settings/FastlaneSettings;


# direct methods
.method constructor <init>(Lcom/android/settings/FastlaneSettings;)V
    .locals 0

    .prologue
    .line 191
    iput-object p1, p0, Lcom/android/settings/FastlaneSettings$1;->this$0:Lcom/android/settings/FastlaneSettings;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onKey(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 2
    .param p1, "v"    # Landroid/view/View;
    .param p2, "keyCode"    # I
    .param p3, "event"    # Landroid/view/KeyEvent;

    .prologue
    .line 195
    const/4 v0, 0x4

    if-ne p2, v0, :cond_0

    .line 200
    iget-object v0, p0, Lcom/android/settings/FastlaneSettings$1;->this$0:Lcom/android/settings/FastlaneSettings;

    invoke-virtual {v0}, Landroid/app/Fragment;->getActivity()Landroid/app/Activity;

    move-result-object v0

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/app/Activity;->setResult(I)V

    .line 202
    :cond_0
    const/4 v0, 0x0

    return v0
.end method
