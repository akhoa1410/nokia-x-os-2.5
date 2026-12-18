.class Lcom/android/settings/NokiaSimPinQueryActivity$CheckSimPin$1;
.super Ljava/lang/Object;
.source "NokiaSimPinQueryActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/settings/NokiaSimPinQueryActivity$CheckSimPin;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/android/settings/NokiaSimPinQueryActivity$CheckSimPin;

.field final synthetic val$result:Z


# direct methods
.method constructor <init>(Lcom/android/settings/NokiaSimPinQueryActivity$CheckSimPin;Z)V
    .locals 0

    .prologue
    .line 311
    iput-object p1, p0, Lcom/android/settings/NokiaSimPinQueryActivity$CheckSimPin$1;->this$1:Lcom/android/settings/NokiaSimPinQueryActivity$CheckSimPin;

    iput-boolean p2, p0, Lcom/android/settings/NokiaSimPinQueryActivity$CheckSimPin$1;->val$result:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .prologue
    .line 313
    iget-object v0, p0, Lcom/android/settings/NokiaSimPinQueryActivity$CheckSimPin$1;->this$1:Lcom/android/settings/NokiaSimPinQueryActivity$CheckSimPin;

    iget-boolean v1, p0, Lcom/android/settings/NokiaSimPinQueryActivity$CheckSimPin$1;->val$result:Z

    invoke-virtual {v0, v1}, Lcom/android/settings/NokiaSimPinQueryActivity$CheckSimPin;->onSimCheckResponse(Z)V

    .line 314
    return-void
.end method
