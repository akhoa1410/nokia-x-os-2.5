.class Lcom/android/settings/NokiaSimPinQueryActivity$3;
.super Lcom/android/settings/NokiaSimPinQueryActivity$CheckSimPin;
.source "NokiaSimPinQueryActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/settings/NokiaSimPinQueryActivity;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/settings/NokiaSimPinQueryActivity;


# direct methods
.method constructor <init>(Lcom/android/settings/NokiaSimPinQueryActivity;Ljava/lang/String;)V
    .locals 0
    .param p2, "x0"    # Ljava/lang/String;

    .prologue
    .line 259
    iput-object p1, p0, Lcom/android/settings/NokiaSimPinQueryActivity$3;->this$0:Lcom/android/settings/NokiaSimPinQueryActivity;

    invoke-direct {p0, p1, p2}, Lcom/android/settings/NokiaSimPinQueryActivity$CheckSimPin;-><init>(Lcom/android/settings/NokiaSimPinQueryActivity;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method onSimCheckResponse(Z)V
    .locals 3
    .param p1, "result"    # Z

    .prologue
    .line 261
    const/4 v1, 0x1

    if-ne p1, v1, :cond_0

    .line 262
    const-string v1, "NokiaSimPinQueryActivity"

    const-string v2, "finish()"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 263
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 264
    .local v0, "returnIntent":Landroid/content/Intent;
    iget-object v1, p0, Lcom/android/settings/NokiaSimPinQueryActivity$3;->this$0:Lcom/android/settings/NokiaSimPinQueryActivity;

    const/4 v2, -0x1

    invoke-virtual {v1, v2, v0}, Landroid/app/Activity;->setResult(ILandroid/content/Intent;)V

    .line 265
    iget-object v1, p0, Lcom/android/settings/NokiaSimPinQueryActivity$3;->this$0:Lcom/android/settings/NokiaSimPinQueryActivity;

    invoke-virtual {v1}, Landroid/app/Activity;->finish()V

    .line 269
    .end local v0    # "returnIntent":Landroid/content/Intent;
    :goto_0
    return-void

    .line 267
    :cond_0
    iget-object v1, p0, Lcom/android/settings/NokiaSimPinQueryActivity$3;->this$0:Lcom/android/settings/NokiaSimPinQueryActivity;

    invoke-static {v1}, Lcom/android/settings/NokiaSimPinQueryActivity;->access$200(Lcom/android/settings/NokiaSimPinQueryActivity;)V

    goto :goto_0
.end method
