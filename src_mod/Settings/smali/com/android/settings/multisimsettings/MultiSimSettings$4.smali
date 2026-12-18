.class Lcom/android/settings/multisimsettings/MultiSimSettings$4;
.super Landroid/database/ContentObserver;
.source "MultiSimSettings.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/settings/multisimsettings/MultiSimSettings;->registerPreferredSimListener()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/settings/multisimsettings/MultiSimSettings;


# direct methods
.method constructor <init>(Lcom/android/settings/multisimsettings/MultiSimSettings;Landroid/os/Handler;)V
    .locals 0
    .param p2, "x0"    # Landroid/os/Handler;

    .prologue
    .line 313
    iput-object p1, p0, Lcom/android/settings/multisimsettings/MultiSimSettings$4;->this$0:Lcom/android/settings/multisimsettings/MultiSimSettings;

    invoke-direct {p0, p2}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method public onChange(Z)V
    .locals 2
    .param p1, "selfChange"    # Z

    .prologue
    .line 316
    const-string v0, "MultiSimSettings"

    const-string v1, "registerPreferredSimListener, preferred sim changed - update views"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 317
    iget-object v0, p0, Lcom/android/settings/multisimsettings/MultiSimSettings$4;->this$0:Lcom/android/settings/multisimsettings/MultiSimSettings;

    invoke-static {v0}, Lcom/android/settings/multisimsettings/MultiSimSettings;->access$600(Lcom/android/settings/multisimsettings/MultiSimSettings;)V

    .line 318
    return-void
.end method
