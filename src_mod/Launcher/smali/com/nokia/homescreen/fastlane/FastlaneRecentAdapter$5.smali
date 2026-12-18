.class Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$5;
.super Ljava/lang/Object;
.source "FastlaneRecentAdapter.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;->bindView(Landroid/view/View;Landroid/content/Context;Landroid/database/Cursor;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;


# direct methods
.method constructor <init>(Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;)V
    .locals 0

    .prologue
    .line 230
    iput-object p1, p0, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$5;->this$0:Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 5
    .param p1, "v"    # Landroid/view/View;

    .prologue
    .line 233
    iget-object v2, p0, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$5;->this$0:Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;

    invoke-virtual {v2}, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;->isEditMode()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 234
    iget-object v2, p0, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$5;->this$0:Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;

    invoke-static {v2}, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;->access$300(Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;)Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$FastlaneListener;

    move-result-object v2

    const/4 v3, 0x0

    invoke-interface {v2, v3}, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$FastlaneListener;->onEditModeChanged(Z)V

    .line 258
    :cond_0
    :goto_0
    return-void

    .line 244
    :cond_1
    :try_start_0
    invoke-static {}, Landroid/app/ActivityManagerNative;->getDefault()Landroid/app/IActivityManager;

    move-result-object v2

    invoke-interface {v2}, Landroid/app/IActivityManager;->resumeAppSwitches()V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_1

    .line 248
    :goto_1
    const/high16 v2, 0x7f080000

    invoke-virtual {p1, v2}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/PendingIntent;

    .line 249
    .local v1, "intent":Landroid/app/PendingIntent;
    if-eqz v1, :cond_0

    .line 253
    :try_start_1
    invoke-virtual {v1}, Landroid/app/PendingIntent;->send()V

    .line 254
    iget-object v2, p0, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$5;->this$0:Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;

    invoke-static {v2}, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;->access$300(Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;)Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$FastlaneListener;

    move-result-object v2

    invoke-interface {v2}, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter$FastlaneListener;->onActivityLaunched()V
    :try_end_1
    .catch Landroid/app/PendingIntent$CanceledException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    .line 255
    :catch_0
    move-exception v0

    .line 256
    .local v0, "e":Landroid/app/PendingIntent$CanceledException;
    invoke-static {}, Lcom/nokia/homescreen/fastlane/FastlaneRecentAdapter;->access$400()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Sending contentIntent failed: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 245
    .end local v0    # "e":Landroid/app/PendingIntent$CanceledException;
    .end local v1    # "intent":Landroid/app/PendingIntent;
    :catch_1
    move-exception v2

    goto :goto_1
.end method
