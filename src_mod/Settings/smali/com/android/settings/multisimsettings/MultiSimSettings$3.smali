.class Lcom/android/settings/multisimsettings/MultiSimSettings$3;
.super Landroid/telephony/PhoneStateListener;
.source "MultiSimSettings.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/settings/multisimsettings/MultiSimSettings;->getPhoneStateListener(I)Landroid/telephony/PhoneStateListener;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/settings/multisimsettings/MultiSimSettings;


# direct methods
.method constructor <init>(Lcom/android/settings/multisimsettings/MultiSimSettings;I)V
    .locals 0
    .param p2, "x0"    # I

    .prologue
    .line 296
    iput-object p1, p0, Lcom/android/settings/multisimsettings/MultiSimSettings$3;->this$0:Lcom/android/settings/multisimsettings/MultiSimSettings;

    invoke-direct {p0, p2}, Landroid/telephony/PhoneStateListener;-><init>(I)V

    return-void
.end method


# virtual methods
.method public onCallStateChanged(ILjava/lang/String;)V
    .locals 3
    .param p1, "state"    # I
    .param p2, "incomingNumber"    # Ljava/lang/String;

    .prologue
    .line 299
    const-string v0, "MultiSimSettings"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onCallStateChanged, subscription : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Landroid/telephony/PhoneStateListener;->mSubscription:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " state = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 302
    iget-object v0, p0, Lcom/android/settings/multisimsettings/MultiSimSettings$3;->this$0:Lcom/android/settings/multisimsettings/MultiSimSettings;

    invoke-static {v0}, Lcom/android/settings/multisimsettings/MultiSimSettings;->access$700(Lcom/android/settings/multisimsettings/MultiSimSettings;)[I

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/settings/multisimsettings/MultiSimSettings$3;->this$0:Lcom/android/settings/multisimsettings/MultiSimSettings;

    invoke-static {v0}, Lcom/android/settings/multisimsettings/MultiSimSettings;->access$700(Lcom/android/settings/multisimsettings/MultiSimSettings;)[I

    move-result-object v0

    array-length v0, v0

    iget v1, p0, Landroid/telephony/PhoneStateListener;->mSubscription:I

    if-le v0, v1, :cond_0

    .line 303
    iget-object v0, p0, Lcom/android/settings/multisimsettings/MultiSimSettings$3;->this$0:Lcom/android/settings/multisimsettings/MultiSimSettings;

    invoke-static {v0}, Lcom/android/settings/multisimsettings/MultiSimSettings;->access$700(Lcom/android/settings/multisimsettings/MultiSimSettings;)[I

    move-result-object v0

    iget v1, p0, Landroid/telephony/PhoneStateListener;->mSubscription:I

    aput p1, v0, v1

    .line 304
    iget-object v0, p0, Lcom/android/settings/multisimsettings/MultiSimSettings$3;->this$0:Lcom/android/settings/multisimsettings/MultiSimSettings;

    invoke-static {v0}, Lcom/android/settings/multisimsettings/MultiSimSettings;->access$600(Lcom/android/settings/multisimsettings/MultiSimSettings;)V

    .line 306
    :cond_0
    return-void
.end method
