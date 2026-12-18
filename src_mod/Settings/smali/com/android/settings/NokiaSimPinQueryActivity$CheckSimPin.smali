.class abstract Lcom/android/settings/NokiaSimPinQueryActivity$CheckSimPin;
.super Ljava/lang/Thread;
.source "NokiaSimPinQueryActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/settings/NokiaSimPinQueryActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x402
    name = "CheckSimPin"
.end annotation


# instance fields
.field private final mPin:Ljava/lang/String;

.field final synthetic this$0:Lcom/android/settings/NokiaSimPinQueryActivity;


# direct methods
.method protected constructor <init>(Lcom/android/settings/NokiaSimPinQueryActivity;Ljava/lang/String;)V
    .locals 0
    .param p2, "pin"    # Ljava/lang/String;

    .prologue
    .line 300
    iput-object p1, p0, Lcom/android/settings/NokiaSimPinQueryActivity$CheckSimPin;->this$0:Lcom/android/settings/NokiaSimPinQueryActivity;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    .line 301
    iput-object p2, p0, Lcom/android/settings/NokiaSimPinQueryActivity$CheckSimPin;->mPin:Ljava/lang/String;

    .line 302
    return-void
.end method


# virtual methods
.method abstract onSimCheckResponse(Z)V
.end method

.method public run()V
    .locals 5

    .prologue
    .line 309
    :try_start_0
    const-string v2, "NokiaSimPinQueryActivity"

    const-string v3, "call openSimLock"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 310
    iget-object v2, p0, Lcom/android/settings/NokiaSimPinQueryActivity$CheckSimPin;->mPin:Ljava/lang/String;

    const/4 v3, 0x0

    const/16 v4, 0x14

    invoke-virtual {v2, v3, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/android/settings/NokiaSimPinQueryActivity$CheckSimPin;->mPin:Ljava/lang/String;

    const/16 v4, 0x14

    invoke-virtual {v3, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    invoke-static {v2, v3}, Lcom/nokia/nemo/Nemo;->openSimlock(Ljava/lang/String;I)Z

    move-result v1

    .line 311
    .local v1, "result":Z
    iget-object v2, p0, Lcom/android/settings/NokiaSimPinQueryActivity$CheckSimPin;->this$0:Lcom/android/settings/NokiaSimPinQueryActivity;

    invoke-static {v2}, Lcom/android/settings/NokiaSimPinQueryActivity;->access$300(Lcom/android/settings/NokiaSimPinQueryActivity;)Landroid/os/Handler;

    move-result-object v2

    new-instance v3, Lcom/android/settings/NokiaSimPinQueryActivity$CheckSimPin$1;

    invoke-direct {v3, p0, v1}, Lcom/android/settings/NokiaSimPinQueryActivity$CheckSimPin$1;-><init>(Lcom/android/settings/NokiaSimPinQueryActivity$CheckSimPin;Z)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 323
    .end local v1    # "result":Z
    :goto_0
    return-void

    .line 316
    :catch_0
    move-exception v0

    .line 317
    .local v0, "e":Ljava/lang/Exception;
    iget-object v2, p0, Lcom/android/settings/NokiaSimPinQueryActivity$CheckSimPin;->this$0:Lcom/android/settings/NokiaSimPinQueryActivity;

    invoke-static {v2}, Lcom/android/settings/NokiaSimPinQueryActivity;->access$300(Lcom/android/settings/NokiaSimPinQueryActivity;)Landroid/os/Handler;

    move-result-object v2

    new-instance v3, Lcom/android/settings/NokiaSimPinQueryActivity$CheckSimPin$2;

    invoke-direct {v3, p0}, Lcom/android/settings/NokiaSimPinQueryActivity$CheckSimPin$2;-><init>(Lcom/android/settings/NokiaSimPinQueryActivity$CheckSimPin;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_0
.end method
