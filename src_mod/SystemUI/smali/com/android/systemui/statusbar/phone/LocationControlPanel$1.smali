.class Lcom/android/systemui/statusbar/phone/LocationControlPanel$1;
.super Ljava/lang/Object;
.source "LocationControlPanel.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/statusbar/phone/LocationControlPanel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/systemui/statusbar/phone/LocationControlPanel;


# direct methods
.method constructor <init>(Lcom/android/systemui/statusbar/phone/LocationControlPanel;)V
    .locals 0

    .prologue
    .line 63
    iput-object p1, p0, Lcom/android/systemui/statusbar/phone/LocationControlPanel$1;->this$0:Lcom/android/systemui/statusbar/phone/LocationControlPanel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4
    .param p1, "v"    # Landroid/view/View;

    .prologue
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/LocationControlPanel$1;->this$0:Lcom/android/systemui/statusbar/phone/LocationControlPanel;

    iget-object v1, v0, Lcom/android/systemui/statusbar/phone/ControlPanelItem;->mContext:Landroid/content/Context;

    invoke-static {v1}, Lcom/android/internal/view/RotationPolicy;->isRotationLocked(Landroid/content/Context;)Z

    move-result v2

    xor-int/lit8 v3, v2, 0x1

    invoke-static {v1, v3}, Lcom/android/internal/view/RotationPolicy;->setRotationLock(Landroid/content/Context;Z)V

    # Update UI immediately to avoid race with RotationPolicy's AsyncTask write
    invoke-virtual {v0, v2}, Lcom/android/systemui/statusbar/phone/ControlPanelItem;->setSelected(Z)V

    invoke-static {v0}, Lcom/android/systemui/statusbar/phone/LocationControlPanel;->access$000(Lcom/android/systemui/statusbar/phone/LocationControlPanel;)Landroid/widget/ToggleButton;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/widget/ToggleButton;->setChecked(Z)V

    return-void
.end method
