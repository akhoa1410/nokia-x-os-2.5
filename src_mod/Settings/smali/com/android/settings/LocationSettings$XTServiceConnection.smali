.class Lcom/android/settings/LocationSettings$XTServiceConnection;
.super Ljava/lang/Object;
.source "LocationSettings.java"

# interfaces
.implements Landroid/content/ServiceConnection;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/settings/LocationSettings;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "XTServiceConnection"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/settings/LocationSettings;


# direct methods
.method private constructor <init>(Lcom/android/settings/LocationSettings;)V
    .locals 0

    .prologue
    .line 150
    iput-object p1, p0, Lcom/android/settings/LocationSettings$XTServiceConnection;->this$0:Lcom/android/settings/LocationSettings;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/settings/LocationSettings;Lcom/android/settings/LocationSettings$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/android/settings/LocationSettings;
    .param p2, "x1"    # Lcom/android/settings/LocationSettings$1;

    .prologue
    .line 150
    invoke-direct {p0, p1}, Lcom/android/settings/LocationSettings$XTServiceConnection;-><init>(Lcom/android/settings/LocationSettings;)V

    return-void
.end method


# virtual methods
.method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .locals 5
    .param p1, "name"    # Landroid/content/ComponentName;
    .param p2, "service"    # Landroid/os/IBinder;

    .prologue
    .line 153
    iget-object v2, p0, Lcom/android/settings/LocationSettings$XTServiceConnection;->this$0:Lcom/android/settings/LocationSettings;

    invoke-static {p2}, Lcom/android/location/XT/IXTSrv$Stub;->asInterface(Landroid/os/IBinder;)Lcom/android/location/XT/IXTSrv;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/android/settings/LocationSettings;->access$302(Lcom/android/settings/LocationSettings;Lcom/android/location/XT/IXTSrv;)Lcom/android/location/XT/IXTSrv;

    .line 154
    const-string v2, "LocationSettings"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "onServiceConnected, service="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/android/settings/LocationSettings$XTServiceConnection;->this$0:Lcom/android/settings/LocationSettings;

    invoke-static {v4}, Lcom/android/settings/LocationSettings;->access$300(Lcom/android/settings/LocationSettings;)Lcom/android/location/XT/IXTSrv;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 156
    :try_start_0
    iget-object v2, p0, Lcom/android/settings/LocationSettings$XTServiceConnection;->this$0:Lcom/android/settings/LocationSettings;

    invoke-static {v2}, Lcom/android/settings/LocationSettings;->access$300(Lcom/android/settings/LocationSettings;)Lcom/android/location/XT/IXTSrv;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 157
    iget-object v2, p0, Lcom/android/settings/LocationSettings$XTServiceConnection;->this$0:Lcom/android/settings/LocationSettings;

    invoke-static {v2}, Lcom/android/settings/LocationSettings;->access$300(Lcom/android/settings/LocationSettings;)Lcom/android/location/XT/IXTSrv;

    move-result-object v2

    const/4 v3, 0x0

    invoke-interface {v2, v3}, Lcom/android/location/XT/IXTSrv;->getText(I)Ljava/lang/String;

    move-result-object v0

    .line 158
    .local v0, "izatMenuTitle":Ljava/lang/String;
    iget-object v2, p0, Lcom/android/settings/LocationSettings$XTServiceConnection;->this$0:Lcom/android/settings/LocationSettings;

    invoke-static {v2}, Lcom/android/settings/LocationSettings;->access$300(Lcom/android/settings/LocationSettings;)Lcom/android/location/XT/IXTSrv;

    move-result-object v2

    const/4 v3, 0x1

    invoke-interface {v2, v3}, Lcom/android/location/XT/IXTSrv;->getText(I)Ljava/lang/String;

    move-result-object v1

    .line 159
    .local v1, "izatSubtitle":Ljava/lang/String;
    iget-object v2, p0, Lcom/android/settings/LocationSettings$XTServiceConnection;->this$0:Lcom/android/settings/LocationSettings;

    invoke-static {v2}, Lcom/android/settings/LocationSettings;->access$000(Lcom/android/settings/LocationSettings;)Landroid/preference/CheckBoxPreference;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 160
    iget-object v2, p0, Lcom/android/settings/LocationSettings$XTServiceConnection;->this$0:Lcom/android/settings/LocationSettings;

    invoke-static {v2}, Lcom/android/settings/LocationSettings;->access$000(Lcom/android/settings/LocationSettings;)Landroid/preference/CheckBoxPreference;

    move-result-object v2

    invoke-static {v0}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/preference/Preference;->setTitle(Ljava/lang/CharSequence;)V

    .line 161
    iget-object v2, p0, Lcom/android/settings/LocationSettings$XTServiceConnection;->this$0:Lcom/android/settings/LocationSettings;

    invoke-static {v2}, Lcom/android/settings/LocationSettings;->access$000(Lcom/android/settings/LocationSettings;)Landroid/preference/CheckBoxPreference;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/preference/Preference;->setSummary(Ljava/lang/CharSequence;)V

    .line 163
    :cond_0
    iget-object v2, p0, Lcom/android/settings/LocationSettings$XTServiceConnection;->this$0:Lcom/android/settings/LocationSettings;

    invoke-static {v2}, Lcom/android/settings/LocationSettings;->access$400(Lcom/android/settings/LocationSettings;)V

    .line 164
    iget-object v2, p0, Lcom/android/settings/LocationSettings$XTServiceConnection;->this$0:Lcom/android/settings/LocationSettings;

    invoke-static {v2}, Lcom/android/settings/LocationSettings;->access$300(Lcom/android/settings/LocationSettings;)Lcom/android/location/XT/IXTSrv;

    move-result-object v2

    iget-object v3, p0, Lcom/android/settings/LocationSettings$XTServiceConnection;->this$0:Lcom/android/settings/LocationSettings;

    invoke-static {v3}, Lcom/android/settings/LocationSettings;->access$500(Lcom/android/settings/LocationSettings;)Lcom/android/location/XT/IXTSrvCb;

    move-result-object v3

    invoke-interface {v2, v3}, Lcom/android/location/XT/IXTSrv;->registerCallback(Lcom/android/location/XT/IXTSrvCb;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 170
    .end local v0    # "izatMenuTitle":Ljava/lang/String;
    .end local v1    # "izatSubtitle":Ljava/lang/String;
    :cond_1
    :goto_0
    return-void

    .line 166
    :catch_0
    move-exception v2

    goto :goto_0
.end method

.method public onServiceDisconnected(Landroid/content/ComponentName;)V
    .locals 2
    .param p1, "name"    # Landroid/content/ComponentName;

    .prologue
    .line 174
    iget-object v0, p0, Lcom/android/settings/LocationSettings$XTServiceConnection;->this$0:Lcom/android/settings/LocationSettings;

    invoke-static {v0}, Lcom/android/settings/LocationSettings;->access$300(Lcom/android/settings/LocationSettings;)Lcom/android/location/XT/IXTSrv;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 176
    :try_start_0
    iget-object v0, p0, Lcom/android/settings/LocationSettings$XTServiceConnection;->this$0:Lcom/android/settings/LocationSettings;

    invoke-static {v0}, Lcom/android/settings/LocationSettings;->access$300(Lcom/android/settings/LocationSettings;)Lcom/android/location/XT/IXTSrv;

    move-result-object v0

    iget-object v1, p0, Lcom/android/settings/LocationSettings$XTServiceConnection;->this$0:Lcom/android/settings/LocationSettings;

    invoke-static {v1}, Lcom/android/settings/LocationSettings;->access$500(Lcom/android/settings/LocationSettings;)Lcom/android/location/XT/IXTSrvCb;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/android/location/XT/IXTSrv;->unregisterCallback(Lcom/android/location/XT/IXTSrvCb;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 183
    :goto_0
    iget-object v0, p0, Lcom/android/settings/LocationSettings$XTServiceConnection;->this$0:Lcom/android/settings/LocationSettings;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/android/settings/LocationSettings;->access$302(Lcom/android/settings/LocationSettings;Lcom/android/location/XT/IXTSrv;)Lcom/android/location/XT/IXTSrv;

    .line 185
    :cond_0
    return-void

    .line 177
    :catch_0
    move-exception v0

    goto :goto_0
.end method
