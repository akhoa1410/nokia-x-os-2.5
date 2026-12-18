.class Lcom/android/settings/multisimsettings/NokiaToggleButton$1;
.super Ljava/lang/Object;
.source "NokiaToggleButton.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/settings/multisimsettings/NokiaToggleButton;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/settings/multisimsettings/NokiaToggleButton;


# direct methods
.method constructor <init>(Lcom/android/settings/multisimsettings/NokiaToggleButton;)V
    .locals 0

    .prologue
    .line 128
    iput-object p1, p0, Lcom/android/settings/multisimsettings/NokiaToggleButton$1;->this$0:Lcom/android/settings/multisimsettings/NokiaToggleButton;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .prologue
    .line 131
    const-string v0, "NokiaToggleButton"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "updateSimName("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/android/settings/multisimsettings/NokiaToggleButton$1;->this$0:Lcom/android/settings/multisimsettings/NokiaToggleButton;

    invoke-static {v2}, Lcom/android/settings/multisimsettings/NokiaToggleButton;->access$200(Lcom/android/settings/multisimsettings/NokiaToggleButton;)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ") postDelayed High: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/android/settings/multisimsettings/NokiaToggleButton$1;->this$0:Lcom/android/settings/multisimsettings/NokiaToggleButton;

    invoke-static {v2}, Lcom/android/settings/multisimsettings/NokiaToggleButton;->access$300(Lcom/android/settings/multisimsettings/NokiaToggleButton;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 132
    iget-object v0, p0, Lcom/android/settings/multisimsettings/NokiaToggleButton$1;->this$0:Lcom/android/settings/multisimsettings/NokiaToggleButton;

    iget-object v1, p0, Lcom/android/settings/multisimsettings/NokiaToggleButton$1;->this$0:Lcom/android/settings/multisimsettings/NokiaToggleButton;

    invoke-static {v1}, Lcom/android/settings/multisimsettings/NokiaToggleButton;->access$300(Lcom/android/settings/multisimsettings/NokiaToggleButton;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 133
    return-void
.end method
