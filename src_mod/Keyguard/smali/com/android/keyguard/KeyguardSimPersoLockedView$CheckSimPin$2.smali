.class Lcom/android/keyguard/KeyguardSimPersoLockedView$CheckSimPin$2;
.super Ljava/lang/Object;
.source "KeyguardSimPersoLockedView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/keyguard/KeyguardSimPersoLockedView$CheckSimPin;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/android/keyguard/KeyguardSimPersoLockedView$CheckSimPin;


# direct methods
.method constructor <init>(Lcom/android/keyguard/KeyguardSimPersoLockedView$CheckSimPin;)V
    .locals 0

    .prologue
    .line 223
    iput-object p1, p0, Lcom/android/keyguard/KeyguardSimPersoLockedView$CheckSimPin$2;->this$1:Lcom/android/keyguard/KeyguardSimPersoLockedView$CheckSimPin;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .prologue
    .line 226
    iget-object v0, p0, Lcom/android/keyguard/KeyguardSimPersoLockedView$CheckSimPin$2;->this$1:Lcom/android/keyguard/KeyguardSimPersoLockedView$CheckSimPin;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/keyguard/KeyguardSimPersoLockedView$CheckSimPin;->onSimCheckResponse(Z)V

    .line 227
    return-void
.end method
