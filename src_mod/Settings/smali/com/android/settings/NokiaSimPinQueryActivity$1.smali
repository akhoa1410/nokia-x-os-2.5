.class Lcom/android/settings/NokiaSimPinQueryActivity$1;
.super Ljava/util/TimerTask;
.source "NokiaSimPinQueryActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/settings/NokiaSimPinQueryActivity;->setWrongCode()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/settings/NokiaSimPinQueryActivity;


# direct methods
.method constructor <init>(Lcom/android/settings/NokiaSimPinQueryActivity;)V
    .locals 0

    .prologue
    .line 159
    iput-object p1, p0, Lcom/android/settings/NokiaSimPinQueryActivity$1;->this$0:Lcom/android/settings/NokiaSimPinQueryActivity;

    invoke-direct {p0}, Ljava/util/TimerTask;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .prologue
    .line 162
    iget-object v0, p0, Lcom/android/settings/NokiaSimPinQueryActivity$1;->this$0:Lcom/android/settings/NokiaSimPinQueryActivity;

    invoke-static {v0}, Lcom/android/settings/NokiaSimPinQueryActivity;->access$000(Lcom/android/settings/NokiaSimPinQueryActivity;)V

    .line 163
    return-void
.end method
