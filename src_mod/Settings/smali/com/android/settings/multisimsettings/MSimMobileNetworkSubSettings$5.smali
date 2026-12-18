.class Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings$5;
.super Ljava/lang/Object;
.source "MSimMobileNetworkSubSettings.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;->initFtuPreferences()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;


# direct methods
.method constructor <init>(Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;)V
    .locals 0

    .prologue
    .line 444
    iput-object p1, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings$5;->this$0:Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2
    .param p1, "v"    # Landroid/view/View;

    .prologue
    .line 446
    iget-object v0, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings$5;->this$0:Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/app/Activity;->setResult(I)V

    .line 447
    iget-object v0, p0, Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings$5;->this$0:Lcom/android/settings/multisimsettings/MSimMobileNetworkSubSettings;

    invoke-virtual {v0}, Landroid/app/Activity;->finish()V

    .line 448
    return-void
.end method
