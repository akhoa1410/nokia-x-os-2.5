.class abstract Lcom/android/keyguard/KeyguardSimPersoLockedView$CheckSimPin;
.super Ljava/lang/Thread;
.source "KeyguardSimPersoLockedView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/keyguard/KeyguardSimPersoLockedView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x402
    name = "CheckSimPin"
.end annotation


# instance fields
.field private final mPin:Ljava/lang/String;

.field final synthetic this$0:Lcom/android/keyguard/KeyguardSimPersoLockedView;


# direct methods
.method protected constructor <init>(Lcom/android/keyguard/KeyguardSimPersoLockedView;Ljava/lang/String;)V
    .locals 0
    .param p2, "pin"    # Ljava/lang/String;

    .prologue
    .line 205
    iput-object p1, p0, Lcom/android/keyguard/KeyguardSimPersoLockedView$CheckSimPin;->this$0:Lcom/android/keyguard/KeyguardSimPersoLockedView;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    .line 206
    iput-object p2, p0, Lcom/android/keyguard/KeyguardSimPersoLockedView$CheckSimPin;->mPin:Ljava/lang/String;

    .line 207
    return-void
.end method


# virtual methods
.method abstract onSimCheckResponse(Z)V
.end method

.method public run()V
    .locals 5

    .prologue
    .line 214
    :try_start_0
    iget-object v2, p0, Lcom/android/keyguard/KeyguardSimPersoLockedView$CheckSimPin;->mPin:Ljava/lang/String;

    const/4 v3, 0x0

    const/16 v4, 0x14

    invoke-virtual {v2, v3, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/android/keyguard/KeyguardSimPersoLockedView$CheckSimPin;->mPin:Ljava/lang/String;

    const/16 v4, 0x14

    invoke-virtual {v3, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    invoke-static {v2, v3}, Lcom/nokia/nemo/Nemo;->openSimlock(Ljava/lang/String;I)Z

    move-result v1

    .line 216
    .local v1, "result":Z
    iget-object v2, p0, Lcom/android/keyguard/KeyguardSimPersoLockedView$CheckSimPin;->this$0:Lcom/android/keyguard/KeyguardSimPersoLockedView;

    new-instance v3, Lcom/android/keyguard/KeyguardSimPersoLockedView$CheckSimPin$1;

    invoke-direct {v3, p0, v1}, Lcom/android/keyguard/KeyguardSimPersoLockedView$CheckSimPin$1;-><init>(Lcom/android/keyguard/KeyguardSimPersoLockedView$CheckSimPin;Z)V

    invoke-virtual {v2, v3}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 230
    .end local v1    # "result":Z
    :goto_0
    return-void

    .line 222
    :catch_0
    move-exception v0

    .line 223
    .local v0, "e":Ljava/lang/Exception;
    iget-object v2, p0, Lcom/android/keyguard/KeyguardSimPersoLockedView$CheckSimPin;->this$0:Lcom/android/keyguard/KeyguardSimPersoLockedView;

    new-instance v3, Lcom/android/keyguard/KeyguardSimPersoLockedView$CheckSimPin$2;

    invoke-direct {v3, p0}, Lcom/android/keyguard/KeyguardSimPersoLockedView$CheckSimPin$2;-><init>(Lcom/android/keyguard/KeyguardSimPersoLockedView$CheckSimPin;)V

    invoke-virtual {v2, v3}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    goto :goto_0
.end method
