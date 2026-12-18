.class Lcom/android/settings/NokiaSimPinQueryActivity$2;
.super Ljava/lang/Object;
.source "NokiaSimPinQueryActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/settings/NokiaSimPinQueryActivity;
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
    .line 171
    iput-object p1, p0, Lcom/android/settings/NokiaSimPinQueryActivity$2;->this$0:Lcom/android/settings/NokiaSimPinQueryActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .prologue
    .line 173
    iget-object v0, p0, Lcom/android/settings/NokiaSimPinQueryActivity$2;->this$0:Lcom/android/settings/NokiaSimPinQueryActivity;

    invoke-static {v0}, Lcom/android/settings/NokiaSimPinQueryActivity;->access$100(Lcom/android/settings/NokiaSimPinQueryActivity;)V

    .line 174
    return-void
.end method
