.class Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$3;
.super Landroid/content/BroadcastReceiver;
.source "AppsMenuShortcutPhone.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;->createScreenStateReceiver()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;


# direct methods
.method constructor <init>(Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;)V
    .locals 0

    .prologue
    .line 278
    iput-object p1, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$3;->this$0:Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 4
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .prologue
    const/4 v3, 0x0

    const/4 v2, 0x1

    .line 281
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    .line 282
    .local v0, "action":Ljava/lang/String;
    const-string v1, "android.intent.action.DREAMING_STARTED"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 284
    iget-object v1, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$3;->this$0:Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;

    invoke-static {v1}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;->access$300(Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 285
    iget-object v1, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$3;->this$0:Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;

    invoke-static {v1, v2}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;->access$302(Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;Z)Z

    .line 286
    iget-object v1, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$3;->this$0:Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;

    invoke-static {v1}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;->access$400(Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;)V

    .line 307
    :cond_0
    :goto_0
    return-void

    .line 288
    :cond_1
    const-string v1, "android.intent.action.DREAMING_STOPPED"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 290
    iget-object v1, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$3;->this$0:Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;

    invoke-static {v1}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;->access$300(Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;)Z

    move-result v1

    if-ne v1, v2, :cond_0

    .line 291
    iget-object v1, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$3;->this$0:Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;

    invoke-static {v1, v3}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;->access$302(Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;Z)Z

    .line 292
    iget-object v1, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$3;->this$0:Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;

    invoke-static {v1}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;->access$400(Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;)V

    goto :goto_0

    .line 294
    :cond_2
    const-string v1, "android.intent.action.SCREEN_ON"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 296
    iget-object v1, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$3;->this$0:Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;

    invoke-static {v1}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;->access$500(Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 297
    iget-object v1, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$3;->this$0:Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;

    invoke-static {v1, v2}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;->access$502(Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;Z)Z

    .line 298
    iget-object v1, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$3;->this$0:Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;

    invoke-static {v1}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;->access$400(Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;)V

    goto :goto_0

    .line 300
    :cond_3
    const-string v1, "android.intent.action.SCREEN_OFF"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 302
    iget-object v1, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$3;->this$0:Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;

    invoke-static {v1}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;->access$500(Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;)Z

    move-result v1

    if-ne v1, v2, :cond_0

    .line 303
    iget-object v1, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$3;->this$0:Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;

    invoke-static {v1, v3}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;->access$502(Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;Z)Z

    .line 304
    iget-object v1, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$3;->this$0:Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;

    invoke-static {v1}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;->access$400(Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;)V

    goto :goto_0
.end method
